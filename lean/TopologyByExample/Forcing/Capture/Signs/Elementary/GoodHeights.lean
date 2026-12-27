/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.ForcingModel
public import TopologyByExample.Forcing.Capture.Signs.Elementary.GoodParameters
public import TopologyByExample.Forcing.Boolean.Elementary.Height

/-!
# Heights of models with a generic pattern after ccc forcing

Supply a name for the club and include it with the other parameters
in a model carrying a generic pattern. Its ccc lift contains the
club. Hence the common height of the original, prepared and lifted
models belongs to the club.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GuidedIter

open TransitiveModel Elementary CapturePatterns

variable {M : CTM.{u}} {D θ A B C σ : ZFSet.{u}} {hD : D ∈ M.carrier}
  {G H : Set ZFSet.{u}} {hg : IsGeneric (prep hD true) G}
  {P : ForcingPoset (M.extend _ hg).carrier}

/-- Include an arbitrary parameter of the prepared ground and an
arbitrary parameter of a further forcing extension. -/
theorem exists_goodModel_forcing (hh : IsGeneric P H)
    (hσ : σ ∈ M.carrier) (hst : IsStationaryIn M.carrier σ)
    (ha : A ∈ (M.extend _ hg).carrier) (hb : B ∈ ((M.extend _ hg).extend _ hh).carrier) :
    ∃ θ, ∃ a : GoodModel M hD hg θ, a.height ∈ σ ∧ ForcingModel P θ a.K ∧ A ∈ a.K ∧
      B ∈ genericSubmodel P a.K H := by
  obtain ⟨τ, ht, hn, rfl⟩ := hb
  have hp := pair_mem (pair_mem P.P_mem P.le_mem) (pair_mem P.one_mem (powersetIn_mem P.P_mem))
  obtain ⟨θ, a, hd, hu⟩ := exists_goodModel_mem hg hσ hst (pair_mem hp (pair_mem ha ht))
  obtain ⟨hp', hu'⟩ := a.hK.unpair hu
  obtain ⟨hp₁, hp₂⟩ := a.hK.unpair hp'
  obtain ⟨hp, hl⟩ := a.hK.unpair hp₁
  obtain ⟨ho, hw⟩ := a.hK.unpair hp₂
  obtain ⟨ha', ht'⟩ := a.hK.unpair hu'
  exact ⟨θ, a, hd, ⟨a.hK.toElemModel, hp, hl, ho, a.hK.member hw⟩, ha',
    (mem_genericSubmodel_iff P hh.one_mem).mpr ⟨τ, ht', hn, rfl⟩⟩

/-- A ccc lift has the original height. -/
theorem GoodModel.height_after (a : GoodModel M hD hg θ) (hm : ForcingModel P θ a.K)
    (hc : HasCCC (M.extend _ hg).carrier P) (hh : IsGeneric P H) :
    genericSubmodel P a.K H ∩ aleph1In ((M.extend _ hg).extend _ hh).carrier = a.height :=
  (hm.height_eq hc hh).trans a.height_eq

/-- After forcing with a ccc order, the heights of models carrying
generic patterns and containing the prescribed parameters still meet
every club. -/
theorem exists_goodModel_club (hc : HasCCC (M.extend _ hg).carrier P) (hh : IsGeneric P H)
    (hσ : σ ∈ M.carrier) (hst : IsStationaryIn M.carrier σ)
    (ha : A ∈ (M.extend _ hg).carrier) (hb : B ∈ ((M.extend _ hg).extend _ hh).carrier)
    (hc' : C ∈ ((M.extend _ hg).extend _ hh).carrier)
    (hC : IsClubIn ((M.extend _ hg).extend _ hh).carrier C) :
    ∃ θ, ∃ a : GoodModel M hD hg θ, a.height ∈ σ ∧ ForcingModel P θ a.K ∧ A ∈ a.K ∧
      B ∈ genericSubmodel P a.K H ∧ a.height ∈ C := by
  obtain ⟨θ, a, hd, hm, ha', hbc⟩ := exists_goodModel_forcing hh hσ hst ha (pair_mem hb hc')
  have hk := hm.lift_countable hc hh a.hK.countable
  obtain ⟨hb', hc''⟩ := hk.unpair hbc
  exact ⟨θ, a, hd, hm, ha', hb', a.height_after hm hc hh ▸ hk.height_mem_club hc'' hC⟩

end TopologyByExample.Forcing.GuidedIter
