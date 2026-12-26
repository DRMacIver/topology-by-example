/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Guide
import all TopologyByExample.Forcing.Examples.PFAModelCore

/-!
# Iterations with a filtered guide keep the property

If a guide takes only triples of names for posets which are forced to keep an iterable property,
then all stages of the iteration keep the property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

variable {φ : ZFFormula} {M : CTM.{u}} {κ f g W A L o : ZFSet.{u}}

/-- The condition in the clause for the guide, in terms of generic extensions. -/
theorem forces_keepF_iff (P : ForcingPoset M.carrier) (h1 : P.one = ∅) (hW : W ∈ M.carrier)
    (hA : A ∈ M.carrier) (hL : L ∈ M.carrier) (ho : o ∈ M.carrier)
    (hA' : IsName P.P A) (hL' : IsName P.P L) (ho' : IsName P.P o) :
    Realize M.carrier (forcesF (keepF.{u} φ)) (envCons P.P (envCons P.le (envCons ∅
      (envCons A (envCons L (envCons o (envCons (check ∅ W) fun _ ↦ ∅))))))) ↔
      ∀ K (hK : IsGeneric P K),
        ForcesAt φ (M.extend P hK).carrier (val K A) (val K L) (val K o) W ∅ := by
  have h0 := TransitiveModel.empty_mem M.carrier
  have h0P : ∅ ∈ P.P := h1 ▸ P.one_mem_P
  let ρ := envCons A (envCons L (envCons o (envCons (check ∅ W) fun _ ↦ ∅)))
  have hm (i : ℕ) : ρ i ∈ M.carrier := by
    rcases i with _ | _ | _ | _ | i
    exacts [hA, hL, ho, check_mem h0 hW, h0]
  have hn (i : ℕ) : IsName P.P (ρ i) := by
    rcases i with _ | _ | _ | _ | i
    exacts [hA', hL', ho', isName_check h0P W, isName_empty P.P]
  rw [realize_forcesF P _ hm, forces_iff_forall_generic M P _ h0P hm hn]
  refine forall_congr' fun K ↦ forall_congr' fun hK ↦ ?_
  have h0K : ∅ ∈ K := h1 ▸ hK.one_mem
  rw [forall_prop_of_true h0K]
  refine (realize_keepF φ (T := (M.extend P hK).carrier) fun i ↦ ⟨ρ i, hm i, hn i, rfl⟩).trans ?_
  refine iff_of_eq ?_
  change ForcesAt φ _ _ _ _ (val K (check ∅ W)) (val K ∅) = _
  rw [val_check h0K, val_empty]
  rfl

/-- A poset with the given values keeps the property. -/
theorem keeps_of_forcesAt {N : CTM.{u}} (Q : ForcingPoset N.carrier) (hW : W ∈ N.carrier)
    (hP : Q.P = A) (hle : Q.le = L) (hone : Q.one = o) :
    ForcesAt φ N.carrier A L o W ∅ ↔ Keeps φ W N Q := by
  subst hP hle hone
  exact forcesAt_iff N Q hW

/-- **All stages keep the property.** -/
theorem IsIterable.holds_guided (hφ : IsIterable.{u} φ) (hκ : κ ∈ M.carrier)
    (hκo : ZFSet.IsOrdinal κ) (hf : f ∈ M.carrier) (hF : IsFunction f) (hg : g ∈ M.carrier)
    (hW : W ∈ M.carrier) (h : Holds φ M.carrier W)
    (hall : ∀ β ∈ κ, ∀ y, ZFSet.pair β y ∈ g → y = ∅ ∨ (ZFSet.pair β y ∈ f ∧
      AllowedBy (keepF.{u} φ) M.carrier β g κ f (guideEnv (check ∅ W))))
    {β : ZFSet.{u}} (hβ : β ∈ insert κ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (pfaIterSpec M hκ hκo hg) hβ) G) :
    Holds φ (M.extend _ hG).carrier W := by
  let S := pfaIterSpec M hκ hκo hg
  refine hφ.iterate M κ S W hW h (pfaIterSpec_allProper M hκ hκo hg)
    (fun γ hγ K hK H hH hKW ↦ ?_) β hβ G hG
  let P := csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)
  let Q := csIterStageQ M S hγ
  have hWK : W ∈ (M.extend P hK).carrier := subset_genericExtension _ hK.one_mem hW
  have hKe : Keeps φ W (M.extend P hK) (Q.eval hK) := by
    by_cases hs : PFAStageGood M.carrier g γ P.P P.le
    · obtain ⟨hgF, A, L, o, hm, hgood⟩ := hs
      have he := pfaStageGood_eq hgF hm hgood
      obtain ⟨-, -, -, hA', hL', ho', -⟩ := hgood
      obtain ⟨hA, hL, ho⟩ := triple_components_mem hg hm
      rcases hall γ hγ _ hm with h' | ⟨hmf, h'⟩
      · have : ({ZFSet.pair A L} : ZFSet.{u}) ∈ ZFSet.pair (ZFSet.pair A L) o :=
          ZFSet.mem_pair.mpr (.inl rfl)
        exact (ZFSet.notMem_empty _ (h' ▸ this)).elim
      obtain ⟨A', L', o', hm', hR⟩ := (allowedBy_iff hκ hκo hg hf hγ).mp h'
      obtain ⟨h12, rfl⟩ := ZFSet.pair_inj.mp (hF.2 _ _ _ hm' hmf)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h12
      have := (forces_keepF_iff P rfl hW hA hL ho hA' hL' ho').mp hR K hK
      refine (keeps_of_forcesAt (Q.eval hK) hWK ?_ ?_ ?_).mp this
      · rw [Q.eval_P hK, csIterStageQ_QP]
        exact congrArg (val K) he.1
      · rw [Q.eval_le hK, csIterStageQ_Qle]
        exact congrArg (val K) he.2.1
      · rw [Q.eval_one hK, csIterStageQ_Qone]
        exact congrArg (val K) he.2.2.1
    · refine keeps_of_trivial _ _ ?_ hKW
      rw [Q.eval_P hK, csIterStageQ_QP]
      exact (congrArg (val K) (pfaStageNotGood_eq hs).1).trans (val_check hK.one_mem {∅})
  exact hKe H hH

end TopologyByExample.Forcing
