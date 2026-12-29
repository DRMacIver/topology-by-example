/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Stage

/-!
# Normalizing the order of a sequence

Pass to an infinite fibre of the least positive multiple having one and
translate. The remaining multiples have finite fibres by minimality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.MixedGroups

variable {G : Type} [AddCommGroup G]

/-- An injective sequence that takes no value repeatedly under any
integer multiplication except those killing the entire sequence. -/
structure Regular (m : ℕ) (s : ℕ → G) : Prop where
  inj : Injective s
  kill : ∀ i, m • s i = 0
  finite : ∀ q : ℤ, ¬ (m : ℤ) ∣ q → ∀ y : G, {i | q • s i = y}.Finite

theorem Regular.translate {m : ℕ} {s : ℕ → G} (h : Regular m s) {x : G} (hx : m • x = 0) :
    Regular m (fun n ↦ s n - x) where
  inj := fun _ _ he ↦ h.inj (sub_left_inj.mp he)
  kill := fun i ↦ by rw [smul_sub, hx, h.kill, sub_zero]
  finite := by
    intro q hq y
    apply (h.finite q hq (y + q • x)).subset
    intro i hi
    exact sub_eq_iff_eq_add.mp ((smul_sub q (s i) x).symm.trans hi)

/-- Remaindering a coefficient modulo an annihilator preserves its action. -/
theorem emod_smul {m : ℕ} {x : G} (hx : m • x = 0) (q : ℤ) :
    (q % (m : ℤ)) • x = q • x := by
  rw [Int.emod_def, sub_smul, mul_comm (m : ℤ), mul_smul, natCast_zsmul, hx, smul_zero,
    sub_zero]

theorem regular_subsequence (s : ℕ → G) (hs : Injective s) :
    ∃ (φ : ℕ ↪ ℕ) (a : G) (m : ℕ), Regular m (fun n ↦ s (φ n) - a) := by
  classical
  let P (m : ℕ) := 0 < m ∧ ∃ y : G, {i | m • s i = y}.Infinite
  by_cases h : ∃ m, P m
  · let m := Nat.find h
    obtain ⟨hm, y, hy⟩ := Nat.find_spec h
    let φ := hy.natEmbedding
    let a := s (φ 0)
    have ha (i : ℕ) : m • (s (φ i) - a) = 0 := by
      rw [smul_sub, sub_eq_zero]
      exact Eq.trans (φ i).property (φ 0).property.symm
    refine ⟨φ.trans (.subtype _), a, m, ⟨fun _ _ he ↦ φ.injective
      (Subtype.ext (hs (sub_left_inj.mp he))), ha, ?_⟩⟩
    intro q hq z
    let k := (q % (m : ℤ)).toNat
    have hk : (k : ℤ) = q % (m : ℤ) :=
      Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))
    have hpos : 0 < k := by
      have hn : q % (m : ℤ) ≠ 0 := mt Int.dvd_of_emod_eq_zero hq
      omega
    have hlt : k < m := by
      have := Int.emod_lt_of_pos q (show 0 < (m : ℤ) by omega)
      omega
    have hf : {i | k • s i = z + k • a}.Finite :=
      by_contra fun hn ↦ (Nat.find_min h hlt) ⟨hpos, _, hn⟩
    apply (hf.preimage (φ.trans (.subtype _)).injective.injOn).subset
    intro i hi
    change k • s (φ i) = z + k • a
    rw [← sub_eq_iff_eq_add, ← smul_sub, ← natCast_zsmul, hk, emod_smul (ha i)]
    exact hi
  · refine ⟨.refl _, 0, 0, ?_⟩
    simp only [Embedding.refl_apply, sub_zero]
    refine ⟨hs, fun _ ↦ zero_smul _ _, fun q hq z ↦ ?_⟩
    have hq0 : q ≠ 0 := by simpa using hq
    have hf (y : G) : {i | q.natAbs • s i = y}.Finite :=
      by_contra fun hn ↦ h ⟨_, Int.natAbs_pos.mpr hq0, _, hn⟩
    rcases le_total 0 q with hn | hn
    · simpa only [← natCast_zsmul, Int.natCast_natAbs, abs_of_nonneg hn] using hf z
    · simpa only [← natCast_zsmul, Int.natCast_natAbs, abs_of_nonpos hn, neg_smul,
        neg_inj] using hf (-z)


open Wallace Wallace.FiniteCombinatorics Wallace.FusionSchedule

/-- Short relations are trivial modulo the prescribed exponent. -/
def Short (m M : ℕ) (X : Finset G) : Prop :=
  ∀ c : G → ℤ, (∀ x ∈ X, (c x).natAbs ≤ M) → ∑ x ∈ X, c x • x = 0 →
    ∀ x ∈ X, (m : ℤ) ∣ c x

theorem Regular.select {m : ℕ} {s : ℕ → G} (h : Regular m s)
    {S : Set ℕ} (hS : S.Infinite) (M N : ℕ) :
    ∃ X : Finset G, (X : Set G) ⊆ s '' S ∧ X.card = N ∧ Short m M X := by
  classical
  induction N with
  | zero => exact ⟨∅, by simp, rfl, fun _ _ _ x hx ↦ (Finset.notMem_empty _ hx).elim⟩
  | succ N ih =>
    obtain ⟨Y, hY, hc, hs⟩ := ih
    let Q := (boundedIntFinset M).filter (fun q ↦ ¬ (m : ℤ) ∣ q)
    let T := (coefficientPatterns M Y).image (fun c ↦ -(∑ y : Y, c y • y.val))
    let E := ⋃ q ∈ Q, ⋃ z ∈ T, {n | q • s n = z}
    have hE : E.Finite := Q.finite_toSet.biUnion fun q hq ↦ T.finite_toSet.biUnion
      fun z _ ↦ h.finite q (Finset.mem_filter.mp hq).2 z
    obtain ⟨n, hn, hn'⟩ := hS.exists_notMem_finite
      (hE.union (Y.finite_toSet.preimage h.inj.injOn))
    have hny : s n ∉ Y := fun hy ↦ hn' (Or.inr hy)
    refine ⟨insert (s n) Y, ?_, by rw [Finset.card_insert_of_notMem hny, hc], ?_⟩
    · rw [Finset.coe_insert]
      exact insert_subset (mem_image_of_mem _ hn) hY
    intro c hb he
    rw [Finset.sum_insert hny] at he
    have hbc (y : G) (hy : y ∈ Y) := hb y (Finset.mem_insert_of_mem hy)
    have hd : (m : ℤ) ∣ c (s n) := by
      by_contra hd
      have hq : c (s n) ∈ Q := Finset.mem_filter.mpr
        ⟨mem_boundedIntFinset_iff.mpr (hb _ (Finset.mem_insert_self _ _)), hd⟩
      have ht : -(∑ y ∈ Y, c y • y) ∈ T := Finset.mem_image.mpr
        ⟨fun y ↦ c y.val, mem_coefficientPatterns_iff.mpr (fun y ↦ hbc _ y.property), by
          rw [Finset.sum_coe_sort Y (fun y ↦ c y • y)]⟩
      exact hn' (Or.inl (mem_iUnion₂.mpr ⟨_, hq, mem_iUnion₂.mpr
        ⟨_, ht, eq_neg_of_add_eq_zero_left he⟩⟩))
    have hz : c (s n) • s n = 0 :=
      addOrderOf_dvd_iff_zsmul_eq_zero.mp ((Int.natCast_dvd_natCast.mpr
        (addOrderOf_dvd_iff_nsmul_eq_zero.mpr (h.kill n))).trans hd)
    rw [hz, zero_add] at he
    intro y hy
    rcases Finset.mem_insert.mp hy with rfl | hy
    · exact hd
    · exact hs c hbc he y hy

theorem Regular.good {m : ℕ} {s : ℕ → G} (h : Regular m s)
    {S : Set ℕ} (hS : S.Infinite) (l : ℕ) :
    ∃ X : Finset G, (X : Set G) ⊆ s '' S ∧ X.card = blockSize l ∧ Good m l X := by
  obtain ⟨X, hX, hc, hs⟩ := h.select hS (max m (stageIndependenceBound l)) (blockSize l)
  have hk (x : G) (hx : x ∈ X) : m • x = 0 := by
    obtain ⟨n, _, rfl⟩ := hX hx
    exact h.kill n
  refine ⟨X, hX, hc, ?_⟩
  unfold Good
  split
  · rename_i h0
    subst m
    intro c hb he x hx
    simpa using hs c (fun y hy ↦ (hb _ hy).trans (le_max_right _ _)) he x hx
  · rename_i h0
    refine ⟨?_, hk⟩
    intro c he x hx
    let v (y : G) := c y % (m : ℤ)
    have hb (y : G) (_ : y ∈ X) : (v y).natAbs ≤ max m (stageIndependenceBound l) := by
      have := Int.emod_lt_of_pos (c y) (show 0 < (m : ℤ) by omega)
      have := Int.emod_nonneg (c y) (show (m : ℤ) ≠ 0 by omega)
      unfold v
      omega
    have hv : ∑ y ∈ X, v y • y = 0 :=
      (Finset.sum_congr rfl (fun y hy ↦ emod_smul (hk y hy) (c y))).trans he
    rw [← emod_smul (hk x hx)]
    exact addOrderOf_dvd_iff_zsmul_eq_zero.mp ((Int.natCast_dvd_natCast.mpr
      (addOrderOf_dvd_iff_nsmul_eq_zero.mpr (hk x hx))).trans (hs v hb hv x hx))


open Wallace.TriangularPreprocess

variable [DecidableEq G]

/-- A sequence satisfying all the finite conditions in the schedule. -/
def Prepared (m : ℕ) (s : ℕ → G) : Prop :=
  Injective s ∧ ∀ l, Good m l ((blockPositions blockSize blockSize_pos l).image s)

theorem Regular.prepare {m : ℕ} {s : ℕ → G} (h : Regular m s) :
    ∃ φ : ℕ ↪ ℕ, Prepared m (s ∘ φ) := by
  let L := blockOf blockSize blockSize_pos
  let B := blockPositions blockSize blockSize_pos
  have hB (n : ℕ) : n ∈ B (L n) := mem_blockPositions_blockOf _ _ n
  have hI (l : ℕ) : (range (Nat.pair l)).Infinite :=
    infinite_range_of_injective fun _ _ he ↦ (Nat.pair_eq_pair.mp he).2
  choose X hX hc hg using fun l ↦ h.good (hI l) l
  let e (l : ℕ) : B l ≃ X l :=
    Finset.equivOfCardEq ((blockPositions_card _ _ l).trans (hc l).symm)
  let u (n : ℕ) := (e (L n) ⟨n, hB n⟩).val
  have hu (l n : ℕ) (hn : n ∈ B l) : u n = (e l ⟨n, hn⟩).val := by
    have he : L n = l := (mem_blockPositions_iff _ _).mp hn
    subst l
    rfl
  choose φ hp hφ using fun n ↦ hX (L n) (e (L n) ⟨n, hB n⟩).property
  have hf : Injective φ := by
    intro a b hab
    obtain ⟨i, hi⟩ := hp a
    obtain ⟨j, hj⟩ := hp b
    have he := (Nat.pair_eq_pair.mp (hi.trans (hab.trans hj.symm))).1
    have hb : b ∈ B (L a) := he.symm ▸ hB b
    have h' : u a = u b := (hφ a).symm.trans ((congrArg s hab).trans (hφ b))
    rw [hu _ _ hb] at h'
    exact congrArg Subtype.val ((e _).injective (Subtype.ext h'))
  refine ⟨⟨φ, hf⟩, h.inj.comp hf, fun l ↦ ?_⟩
  have hcomp : s ∘ (⟨φ, hf⟩ : ℕ ↪ ℕ) = u := funext hφ
  have him : (B l).image u = X l := by
    ext x
    constructor
    · intro hx
      obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hx
      rw [hu _ _ hn]
      exact (e l _).property
    · intro hx
      obtain ⟨n, hn⟩ := (e l).surjective ⟨x, hx⟩
      exact Finset.mem_image.mpr ⟨_, n.property,
        (hu _ _ n.property).trans (congrArg Subtype.val hn)⟩
  rw [hcomp, him]
  exact hg l

end TopologyByExample.OpenProblems.Resolved.MixedGroups
