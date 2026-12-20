local s,id=GetID()
function s.initial_effect(c)
	-- +300 ATK to Traptrix monsters
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_FIELD)
	e1:SetCode(EFFECT_UPDATE_ATTACK)
	e1:SetRange(LOCATION_ALL)
	e1:SetTargetRange(LOCATION_MZONE,0)
	e1:SetTarget(function(e,tc) return tc:IsSetCard(0x108a) end)
	e1:SetValue(300)
	c:RegisterEffect(e1)
	-- +300 DEF to Traptrix monsters
	local e2=e1:Clone()
	e2:SetCode(EFFECT_UPDATE_DEFENSE)
	c:RegisterEffect(e2)
	-- Once per turn: Draw 1 & Gain 300 LP when Normal Trap is activated
	local e3=Effect.CreateEffect(c)
	e3:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e3:SetCode(EVENT_CHAIN_SOLVED)
	e3:SetRange(LOCATION_ALL)
	e3:SetCountLimit(1)
	e3:SetCondition(s.trapcon)
	e3:SetOperation(s.drop)
	c:RegisterEffect(e3)
	-- Shares the same once-per-turn limit when a Set Spell/Trap returns to hand
	local e4=Effect.CreateEffect(c)
	e4:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e4:SetCode(EVENT_TO_HAND)
	e4:SetRange(LOCATION_ALL)
	e4:SetCountLimit(1)
	e4:SetCondition(s.retcon)
	e4:SetOperation(s.drop)
	c:RegisterEffect(e4)
end
function s.trapcon(e,tp,eg,ep,ev,re,r,rp)
	return rp==tp and re:IsActiveType(TYPE_TRAP) and re:GetActiveType()==TYPE_TRAP and re:IsHasType(EFFECT_TYPE_ACTIVATE)
end
function s.retfilter(c,tp)
	return c:IsPreviousControler(tp) and c:IsPreviousLocation(LOCATION_SZONE) and c:IsPreviousPosition(POS_FACEDOWN)
end
function s.retcon(e,tp,eg,ep,ev,re,r,rp)
	return eg:IsExists(s.retfilter,1,nil,tp)
end
function s.drop(e,tp,eg,ep,ev,re,r,rp)
	Duel.Hint(HINT_CARD,0,id)
	Duel.Draw(tp,1,REASON_EFFECT)
	Duel.Recover(tp,300,REASON_EFFECT)
end
