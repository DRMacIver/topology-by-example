/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Choice
public import TopologyByExample.Forcing.Model.OrdinalSequence
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Choice functions and well-orderability in transitive ZF models

An internal choice function on the nonempty subsets of A turns taking an unused
point of A into a *unique* step. The Hartogs bound rules out a sequence which
continues making fresh choices forever. Neither the recursion nor the bound
assumes a well-order of A. This comparison is specific to transitive ZF models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- Every family of nonempty sets in the model admits a choice function there. -/
def ChoiceFunctionsIn (M : Set ZFSet.{u}) : Prop :=
  ∀ A ∈ M, (∀ x ∈ A, ∃ y, y ∈ x) →
    ∃ f ∈ M, ∃ B ∈ M, ZFSet.IsFunc A B f ∧ ∀ x ∈ A, apply f x ∈ x

variable {M : Set ZFSet.{u}} [TransitiveZF M]

theorem satisfies_choiceFunctions_iff : Satisfies M choiceFunctions ↔ ChoiceFunctionsIn M := by
  unfold Satisfies choiceFunctions
  rw [realize_all]
  refine forall_congr' fun A ↦ imp_congr_right fun hA ↦ ?_
  rw [realize_imp, realize_ball_of_transitive trans (by exact hA)]
  apply imp_congr
  · refine forall_congr' fun x ↦ imp_congr_right fun hx ↦ ?_
    exact ⟨fun ⟨y, _, h⟩ ↦ ⟨y, h⟩, fun ⟨y, h⟩ ↦ ⟨y, trans (trans hA hx) h, h⟩⟩
  refine exists_congr fun f ↦ and_congr_right fun hf ↦ exists_congr fun B ↦
    and_congr_right fun hb ↦ ?_
  rw [realize_and, realize_isFunc trans (by exact hA) (by exact hb) (by exact hf)]
  refine and_congr_right fun hfn ↦ ?_
  rw [realize_ball_of_transitive trans (by exact hA)]
  refine forall_congr' fun x ↦ imp_congr_right fun hx ↦ ?_
  rw [realize_bex_of_transitive trans (by exact trans hA hx)]
  constructor
  · rintro ⟨y, hy, h⟩
    rw [show bex 3 (isPair 2 1 0) = edge 3 1 0 from rfl, realize_edge (by exact hf)] at h
    have he : apply f x = y := apply_eq_of_mem (isFunction_of_isFunc hfn) h
    exact he.symm ▸ hy
  intro h
  refine ⟨_, h, ?_⟩
  rw [show bex 3 (isPair 2 1 0) = edge 3 1 0 from rfl, realize_edge (by exact hf)]
  exact pair_apply_mem_of_isFunc hfn hx

theorem ChoiceIn.functions (h : ChoiceIn M) : ChoiceFunctionsIn M := by
  intro A hA hn
  have hu := sUnion_mem hA
  have hw : WellOrderableIn M (ZFSet.sUnion A) := h hu
  obtain ⟨f, hf, hfn, hs⟩ := hw.select hA hu (P := fun x y ↦ y ∈ x) (by zfdef)
    fun x hx ↦ by
      obtain ⟨y, hy⟩ := hn x hx
      exact ⟨y, ZFSet.mem_sUnion.mpr ⟨x, hx, hy⟩, hy⟩
  exact ⟨f, hf, _, hu, hfn, hs⟩

/-- Choice on the nonempty subsets of one particular set well-orders that set. -/
theorem wellOrderable_of_choiceFunction {A f : ZFSet.{u}} (ha : A ∈ M) (hf : f ∈ M)
    (h : ∀ x ∈ powersetIn M A, x ≠ ∅ → apply f x ∈ x) : WellOrderableIn M A := by
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha'⟩
  · exact ⟨_, ha, ZFSet.isOrdinal_empty, hasSurjectionIn_refl ha⟩
  obtain ⟨κ, hk, ho, hno⟩ := exists_ordinal_not_hasInjectionIn ha
  have ham := trans ha ha'
  let Step (_ r y : ZFSet.{u}) := (A \ ran r = ∅ ∧ y = a) ∨
    (A \ ran r ≠ ∅ ∧ y = apply f (A \ ran r))
  have hd : Definable3 M Step := by unfold Step; zfdef
  obtain ⟨g, hg, hstep⟩ := exists_ord_seq_of_unique hk ho ha ha' hd
    (fun _ _ _ _ _ _ _ _ _ h k ↦ by
      rcases h with ⟨h, rfl⟩ | ⟨h, rfl⟩ <;> rcases k with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · rfl
      · exact (k h).elim
      · exact (h k).elim
      rfl)
    (fun _ _ r hr _ _ ↦ by
      by_cases he : A \ ran r = ∅
      · exact ⟨a, ha', .inl ⟨he, rfl⟩⟩
      have hs := h _ ((mem_powersetIn ha).mpr ⟨sdiff_mem ha (ran_mem hr),
        fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩) he
      exact ⟨_, (ZFSet.mem_sdiff.mp hs).1, .inr ⟨he, rfl⟩⟩)
  obtain ⟨hg, hgn⟩ := (mem_funsIn hk ha).mp hg
  refine ⟨κ, hk, ho, g, hg, hgn, fun b hb ↦ ?_⟩
  by_contra hn
  have hfresh : ∀ i ∈ κ, apply g i ∉ ran (restrict g i) := by
    intro i hi
    have hr := restrict_mem hg (trans hk hi)
    have he : A \ ran (restrict g i) ≠ ∅ := by
      have hmiss : b ∉ ran (restrict g i) := by
        intro h
        obtain ⟨j, hj⟩ := mem_ran.mp h
        obtain ⟨hp, hji⟩ := pair_mem_restrict.mp hj
        exact hn ⟨j, ho.isTransitive _ hi hji, hp⟩
      have hmem := ZFSet.mem_sdiff.mpr ⟨hb, hmiss⟩
      exact fun e ↦ ZFSet.notMem_empty b (e ▸ hmem)
    have ht := (hstep i hi).resolve_left (fun h ↦ he h.1)
    rw [ht.2]
    exact (ZFSet.mem_sdiff.mp (h _ ((mem_powersetIn ha).mpr
      ⟨sdiff_mem ha (ran_mem hr), fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩) he)).2
  refine hno ⟨g, hg, isInjection_of_apply_inj hgn fun i hi j hj e ↦ ?_⟩
  rcases (ho.mem hi).mem_trichotomous (ho.mem hj) with h | h | h
  · exact (hfresh j hj (mem_ran.mpr ⟨i, pair_mem_restrict.mpr
      ⟨(pair_mem_iff_apply_eq hgn hi).mpr e, h⟩⟩)).elim
  · exact h
  exact (hfresh i hi (mem_ran.mpr ⟨j, pair_mem_restrict.mpr
    ⟨(pair_mem_iff_apply_eq hgn hj).mpr e.symm, h⟩⟩)).elim

theorem ChoiceFunctionsIn.wellOrder (h : ChoiceFunctionsIn M) : ChoiceIn M := by
  intro A ha
  let B := powersetIn M A \ {∅}
  have hb : B ∈ M := sdiff_mem (powersetIn_mem ha) (singleton_mem (empty_mem M))
  obtain ⟨f, hf, _, _, -, hp⟩ := h B hb fun x hx ↦
    (ZFSet.eq_empty_or_nonempty x).resolve_left
      (fun e ↦ (ZFSet.mem_sdiff.mp hx).2 (ZFSet.mem_singleton.mpr e))
  exact wellOrderable_of_choiceFunction ha hf fun x hx hn ↦
    hp _ (ZFSet.mem_sdiff.mpr ⟨hx, fun h ↦ hn (ZFSet.mem_singleton.mp h)⟩)

theorem choiceFunctions_iff_choice : ChoiceFunctionsIn M ↔ ChoiceIn M :=
  ⟨ChoiceFunctionsIn.wellOrder, ChoiceIn.functions⟩

/-- Both named versions have the same truth value in this class of models. -/
theorem satisfies_choiceFunctions_iff_zfcChoice :
    Satisfies M choiceFunctions ↔ Satisfies M zfcChoice :=
  satisfies_choiceFunctions_iff.trans
    (choiceFunctions_iff_choice.trans (satisfies_zfcChoice_iff TransitiveZF.trans).symm)

end TopologyByExample.Forcing
