/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Incidence
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Bounded and divergent finite multiplicities

Replace isolated point n by r(n) + 1 copies. If the number of copies
tends to infinity then α₁.₅ in the new compactum forces α₁ in the old
one. With boundedly many copies all five properties remain unchanged.
Thus for nondecreasing r this gives an exact formula, independently of
the original almost disjoint family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Copies

open PsiPartitions Orthogonal

variable (r : ℕ → ℕ)

private def code : ℕ ≃ Σ n, Fin (r n + 1) := by
  have : Infinite (Σ n, Fin (r n + 1)) :=
    Infinite.of_injective (fun n : ℕ ↦ (⟨n, 0⟩ : Σ n, Fin (r n + 1)))
      (fun _ _ h ↦ congrArg Sigma.fst h)
  exact nonempty_equiv_of_countable.some

private def slot (n : ℕ) (j : Fin (r n + 1)) := (code r).symm ⟨n, j⟩

private theorem exists_slot {m n : ℕ} (h : (code r m).1 = n) :
    ∃ j, slot r n j = m := by
  subst n
  exact ⟨(code r m).2, (code r).symm_apply_apply m⟩

/-- A ground projection with one original point and r(n) further copies
over each n. -/
def weighted : Copies where
  base n := (code r n).1
  surj n := ⟨slot r n 0, by simp [slot]⟩
  finite n := (finite_range (slot r n)).subset fun _ h ↦ exists_slot r h

/-- There are exactly r(n) + 1 slots over n. -/
theorem slots (n : ℕ) : Nonempty (Fin (r n + 1) ≃ ((weighted r).base ⁻¹' {n})) := by
  let f (j : Fin (r n + 1)) : (weighted r).base ⁻¹' {n} :=
    ⟨slot r n j, by simp [weighted, slot]⟩
  refine ⟨Equiv.ofBijective f ⟨?_, ?_⟩⟩
  · intro j k h
    have h' : slot r n j = slot r n k := congrArg Subtype.val h
    exact sigma_mk_injective (β := fun n ↦ Fin (r n + 1)) ((code r).symm.injective h')
  intro z
  obtain ⟨j, hj⟩ := exists_slot r (n := n) (m := z.val) z.property
  exact ⟨j, Subtype.ext hj⟩

variable {I : Type} (A : Data I) {r : ℕ → ℕ}

/-- With a bounded number of slots, even α₁.₅ is invariant. -/
theorem weighted_bounded (hr : BddAbove (range r)) {k : Kind} :
    Space k (OnePoint ((weighted r).expand A).Space) ↔ Space k (OnePoint A.Space) := by
  obtain ⟨m, hm⟩ := hr
  apply (weighted r).bounded A (m := m + 1)
  exact fun n ↦ ⟨(slots r n).some.symm.toEmbedding.trans
    (Fin.castLEEmb (Nat.succ_le_succ (hm (mem_range_self n))))⟩

/-- With diverging multiplicities the disjoint selection problem for the
expanded traces forces a common almost union for every original matrix. -/
theorem one_of_divergent (hr : Tendsto r atTop atTop)
    (h : Space .half (OnePoint ((weighted r).expand A).Space)) : Space .one (OnePoint A.Space) := by
  let F := range A.trace
  apply (Psi.space_iff_selects A.almostDisjoint (converges_iff F)).mpr
  intro s hs _
  let t (i : ℕ) := (⋃ j ∈ Iic i, s j) ∩ {n | i ≤ r n}
  have small (i : ℕ) : {n | ¬i ≤ r n}.Finite := by
    have hu := hr.eventually (eventually_ge_atTop i)
    rw [← Nat.cofinite_eq_atTop] at hu
    exact hu
  have ht : @Rows ℕ (topology F) 0 t := by
    intro i
    refine ⟨to_countable _, ((hs i).2.1.sdiff (small i)).mono ?_,
      (converges_iff F _).mpr ?_⟩
    · exact fun n hn ↦ ⟨mem_iUnion₂.mpr ⟨i, mem_Iic.mpr le_rfl, hn.1⟩, not_not.mp hn.2⟩
    intro a ha
    have hfin (j) : (s j ∩ a).Finite := (converges_iff F _).mp (hs j).2.2 a ha
    apply ((finite_Iic i).biUnion (fun j _ ↦ hfin j)).subset
    intro n hn
    obtain ⟨j, hj, hnj⟩ := mem_iUnion₂.mp hn.1.1
    exact mem_iUnion₂.mpr ⟨j, hj, hnj, hn.2⟩
  have hslot (n : ℕ) : Nonempty ({i | n ∈ t i} ↪ ((weighted r).base ⁻¹' {n})) := by
    let e : {i | n ∈ t i} ↪ Fin (r n + 1) :=
      ⟨fun i ↦ ⟨i.val, Nat.lt_succ_of_le i.property.2⟩,
        fun _ _ he ↦ Subtype.ext (congrArg Fin.val he)⟩
    exact ⟨e.trans (slots r n).some.toEmbedding⟩
  obtain ⟨B, hb, hc, hi, hl, hcap⟩ := ((weighted r).half_iff A).mp h t ht hslot
  change {i | (t i \ B).Finite}.Infinite at hcap
  refine ⟨B, hb.trans (iUnion_subset fun i ↦ inter_subset_left.trans ?_), hc, hi, hl, ?_⟩
  · exact iUnion₂_subset fun j _ ↦ subset_iUnion s j
  intro j
  obtain ⟨i, hB, hij⟩ := hcap.exists_gt j
  refine ((small i).union (show (t i \ B).Finite from hB)).subset fun n hn ↦ ?_
  by_cases he : i ≤ r n
  · exact .inr ⟨⟨mem_iUnion₂.mpr ⟨j, hij.le, hn.1⟩, he⟩, hn.2⟩
  exact .inl he

/-- The exact α₁.₅ criterion for diverging multiplicities. -/
theorem weighted_divergent (hr : Tendsto r atTop atTop) :
    Space .half (OnePoint ((weighted r).expand A).Space) ↔ Space .one (OnePoint A.Space) :=
  ⟨one_of_divergent A hr, fun h ↦ one_half (((weighted r).unchanged A (by simp)).mpr h)⟩

/-- For every nondecreasing weight, either all five α-properties stay
unchanged or the first two become equivalent to the old α₁. -/
theorem weighted_half (hr : Monotone r) :
    Space .half (OnePoint ((weighted r).expand A).Space) ↔
      Space .one (OnePoint A.Space) ∨
        (BddAbove (range r) ∧ Space .half (OnePoint A.Space)) := by
  by_cases hb : BddAbove (range r)
  · rw [weighted_bounded A hb]
    exact ⟨fun h ↦ .inr ⟨hb, h⟩, fun h ↦ h.elim one_half And.right⟩
  have ht : Tendsto r atTop atTop := by
    refine tendsto_atTop.mpr fun m ↦ ?_
    obtain ⟨n, hn⟩ : ∃ n, m < r n := by
      by_contra! h
      exact hb ⟨m, by rintro _ ⟨j, rfl⟩; exact h j⟩
    exact (eventually_ge_atTop n).mono fun j hj ↦ hn.le.trans (hr hj)
  simp only [weighted_divergent A ht, hb, false_and, or_false]

end TopologyByExample.Alpha.Copies
