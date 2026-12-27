/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Recursion

/-!
# Covering relative closures at singular cardinals

Apply stationary separation to the marks escaping earlier stages. Normality
shrinks the expansion so that each σ-compact piece of the original open set
meets at most countably many of its members. The power of the argument is
that the marks are taken at the successor of the cover bound.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

variable {X J : Type} [LinearOrder J] [WellFoundedLT J] {κ : Cardinal.{0}}

/-- Countable cofinality cuts form a stationary set in an order of uncountable
cofinality. -/
theorem stationary_cuts [NoMaxOrder J] (hc : ℵ₀ < cof J) :
    IsStationary {a : J | CountableLimit a} := by
  have : Nonempty J := cof_ne_zero_iff.mp (aleph0_pos.trans hc).ne'
  intro C hC
  have step (x : J) : ∃ y ∈ C, x < y := by
    obtain ⟨z, hz⟩ := exists_gt x
    obtain ⟨y, hy, h⟩ := hC.isCofinal z
    exact ⟨y, hy, hz.trans_le h⟩
  choose g hg hlt using step
  let f : ℕ → J := Nat.rec (g (Classical.arbitrary J)) fun _ y ↦ g y
  have hbound : (upperBounds (range f)).Nonempty := by
    by_contra hn
    have hf : IsCofinal (range f) := by
      intro a
      by_contra! h
      exact hn ⟨a, fun x hx ↦ (h x hx).le⟩
    exact hc.not_ge ((cof_le hf).trans (mk_range_le.trans_eq mk_nat))
  let a := wellFounded_lt.min _ hbound
  have ha : IsLUB (range f) a :=
    ⟨wellFounded_lt.min_mem _ hbound, fun _ h ↦ le_of_not_gt (wellFounded_lt.not_lt_min _ h)⟩
  have hfa (n) : f n < a := (hlt _).trans_le (ha.1 (mem_range_self (n+1)))
  refine ⟨a, ⟨fun n ↦ ⟨f n, hfa n⟩, ?_⟩, hC.isLUB_mem
    (range_subset_iff.mpr ?_) (range_nonempty _) ha⟩
  · intro b hb
    obtain ⟨_, ⟨n, rfl⟩, hn, -⟩ := ha.exists_between hb
    exact ⟨n, hn⟩
  · rintro (_|n) <;> exact hg _

variable [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
  [CountablyTightSpace X] {Y Z : Set X} {M : J → Set (Set J)}

/-- A covering matrix and diamond at the successor preserve the cover bound
when taking the relative closure of an open set. -/
theorem Capturing.closure_cover [NoMaxOrder J] {μ : Cardinal.{0}} (hm : Capturing κ M μ)
    (hμ : ℵ₀ ≤ μ) (hμκ : μ < κ) (hκ : ℵ₁ < κ)
    (ih : Below Y κ) (hi : ∀ a : J, #(Iio a) ≤ κ) (hj : κ < cof J)
    (hd : ∀ S : Set J, IsStationary S → (∀ a ∈ S, CountableLimit a) → LabelDiamond S)
    (hy : IsOpen Y) (ho : IsOpen Z) (hzy : Z ⊆ Y) (hz : Covered Z κ Z) :
    Covered Y κ (Y ∩ closure Z) := by
  classical
  by_contra hn
  obtain ⟨y, U, hu, hmiss, hc⟩ := hm.marks hκ ih hi hy
    (by
      obtain ⟨I, hI, K, hk, he⟩ := hz
      exact ⟨I, hI, K, fun i ↦ ⟨(hk i).1, (hk i).2.trans hzy⟩, he⟩) hn
  choose P hp hσ hyp hpu using fun a ↦ sigma_neighbourhood (hu a).1 (hu a).2.2.1
  have ht (a : J) : #{b | y b ∈ P a} ≤ μ := by
    obtain ⟨K, hk, he⟩ := hσ a
    have hsub (n) := (subset_iUnion K n).trans
      (he.subset.trans ((hpu a).trans (hu a).2.1))
    refine (mk_le_mk_of_subset ?_).trans (family_bound hμ (mk_nat.trans_le hμ)
      (F := fun n ↦ {b | y b ∈ K n}) fun n ↦
        hm.compact_trace (fun a ↦ (hu a).1) hmiss hc (hk n) (hsub n))
    intro b hb
    obtain ⟨n, h⟩ := mem_iUnion.mp (he.symm.subset hb)
    exact mem_iUnion.mpr ⟨n, h⟩
  have hcf := (aleph0_lt_aleph_one.trans hκ).trans hj
  obtain ⟨A, ha, hA, hf⟩ := free_earlier_lt
    ((hμ.trans_lt hμκ).trans_eq (mk_ord_toType κ).symm) ((mk_ord_toType κ).trans_lt hj)
    (stationary_cuts hcf) (T := fun a ↦ {b | y b ∈ P a}) fun a _ ↦
      (ht a).trans_lt (hμκ.trans_eq (mk_ord_toType κ).symm)
  have his : IsolatedMarks A y := by
    intro a h
    refine ⟨P a, hp a, hyp a, fun b hb h' ↦ ?_⟩
    exact le_antisymm (le_of_not_gt fun hlt ↦ hmiss a b hlt (hpu a h'))
      (le_of_not_gt fun hlt ↦ hf a h b hb hlt h')
  obtain ⟨S, -, hs, O, hO, hyo, hdis⟩ :=
    separate_marks (hcf.le.trans (cof_le_cardinalMk J)) (hd _ hA fun _ h ↦ ha h) hA his
  obtain ⟨V, hv, hyv, hk⟩ := shrink_marks_sigma hO hyo hdis
  have hfree : Disjoint Z (closure (y '' S)) := by
    apply Disjoint.closure_right _ ho
    apply disjoint_left.mpr
    rintro _ h ⟨a, -, rfl⟩
    exact (hu a).2.2.2.2 h
  obtain ⟨I, hI, K, hK, he⟩ := hz
  let T (i) := {a | a ∈ S ∧ (K i ∩ V a).Nonempty}
  have hct (i) : (T i).Countable := by
    obtain ⟨W, -, hσ, hkw, hwz⟩ := sigma_enlarge ho (hK i).1 (hK i).2
    have hn : W ∩ closure (y '' S) ⊆ y '' S :=
      fun _ h ↦ (disjoint_left.mp hfree (hwz h.1) h.2).elim
    apply (hk W hσ hn).mono
    rintro a ⟨ha, x, hx, hxv⟩
    exact ⟨ha, x, hkw hx, hxv⟩
  have hsub : S ⊆ ⋃ i, T i := by
    intro a ha
    obtain ⟨x, hx, hz⟩ := mem_closure_iff.mp (hu a).2.2.2.1 _ (hv a) (hyv a ha)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (he hz)
    exact mem_iUnion.mpr ⟨i, ha, x, hi, hx⟩
  exact hj.not_ge ((cof_le hs.isCofinal).trans ((mk_le_mk_of_subset hsub).trans
    (family_bound (aleph0_lt_aleph_one.trans hκ).le hI fun i ↦
      (le_aleph0_iff_set_countable.mpr (hct i)).trans (aleph0_lt_aleph_one.trans hκ).le)))

end TopologyByExample.TightReflection
