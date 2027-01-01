/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLadders.Club
public import TopologyByExample.Spaces.LadderSystemOrdinalExamples
public import TopologyByExample.Spaces.LadderSystemProfile

/-!
# The first size of a failure of the W-game

An α₁ compact Hausdorff Fréchet–Urysohn space need not be W even
when each smaller subspace is W. The first size can be ℵ₁ in ZFC
and ℵ₂ in the presence of a square sequence. The compacta have
empty third derivative.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Order TopologicalSpace OnePoint

namespace TopologyByExample.LadderSystems

open DowkerAlephTwo SquareSequence Alpha.Choice

/-- A failure on the whole space undetectable on any strictly
smaller subspace. -/
def FirstWFailure (X : Type) [TopologicalSpace X] : Prop :=
  ¬WSpace X ∧ ∀ P : Set X, #P < #X → WSpace P

/-- Start with bounded cuts but no global cuts on a ladder system.
The cardinal hypotheses ensure all smaller subsets are bounded. -/
theorem Ladders.first_failure {Γ T : Type} [LinearOrder Γ]
    {S : Set Γ} (L : Ladders S) (tag : ℕ → T) {κ : Cardinal}
    (hc : ℵ₀ < κ) (he : Order.cof Γ = κ) (hs : #S = κ ∧ #(Γ × T) = κ)
    (hb : L.SeparatesInitial tag) (hn : ¬(L.system tag).Separated Set.univ) :
    let X := OnePoint (L.system tag).Space
    #X = κ ∧ CompactSpace X ∧ T2Space X ∧ cbDerivedSetIter 3 (Set.univ : Set X) = ∅ ∧
      FrechetUrysohnSpace X ∧ Alpha.Space .one X ∧
      (∀ P : Set X, P.Countable → SecondCountableTopology P) ∧
      FirstWFailure X ∧ ¬History (∞ : X) := by
  let A := L.system tag
  have : T2Space A.Space := A.t2
  have hh : ℵ₀ < Order.cof Γ := hc.trans_eq he.symm
  obtain ⟨hp, ht, ho⟩ := hb.profile hh
  have hm : #(OnePoint A.Space) = κ := by
    change #(Option A.Space) = κ
    rw [mk_option, A.size_of_equal hc.le hs, Cardinal.add_one_eq hc.le]
  refine ⟨hm, inferInstance, inferInstance, A.third_onePoint, ht, ho, hp,
    ⟨mt A.onePoint_w_iff.mp hn, ?_⟩, mt A.history_iff.mp hn⟩
  exact fun P ha ↦ hb.small_w hh _ (ha.trans_eq (hm.trans he.symm))

/-- All countable restrictions admit a strategy. Even at the new
point alone there is no global strategy for answering offers. -/
theorem first_w_failure :
    let X := OnePoint (firstLadders.system id).Space
    #X = ℵ₁ ∧ CompactSpace X ∧ T2Space X ∧ cbDerivedSetIter 3 (Set.univ : Set X) = ∅ ∧
      FrechetUrysohnSpace X ∧ Alpha.Space .one X ∧
      (∀ P : Set X, P.Countable → SecondCountableTopology P) ∧
      FirstWFailure X ∧ ¬History (∞ : X) :=
  firstLadders.first_failure id aleph0_lt_aleph_one
    ((Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord) first_size_ranked
    (firstLadders.separatesInitial_of_countable id countable_Iio_omega1)
    (first_unseparated id)

/-- Under square the failure can be postponed past size ℵ₁. -/
theorem second_w_failure (h : SquareOmegaOne) :
    let X := OnePoint ((secondLadders h).system id).Space
    #X = aleph 2 ∧ CompactSpace X ∧ T2Space X ∧ cbDerivedSetIter 3 (Set.univ : Set X) = ∅ ∧
      FrechetUrysohnSpace X ∧ Alpha.Space .one X ∧
      (∀ P : Set X, P.Countable → SecondCountableTopology P) ∧
      FirstWFailure X ∧ ¬History (∞ : X) :=
  (secondLadders h).first_failure id (aleph0_lt_cof_omega2.trans_eq
    (show Order.cof Omega2 = aleph 2 from by rw [cof_omega2, succ_aleph, one_add_one_eq_two]))
    (by rw [cof_omega2, succ_aleph, one_add_one_eq_two]) (second_size h) (second_initial h)
    (second_unseparated h)

end TopologyByExample.LadderSystems
