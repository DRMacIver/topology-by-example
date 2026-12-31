/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin014

/-!
# Deleting torsion generators against a finite set of guards

Partition the discarded points by the order of a nonzero multiple witnessing
the obstruction. At each fixed order the guard coefficients are independent
over the integers, by dividing any alleged relation by the order repeatedly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.MixedGroups

variable {G : Type} [AddCommGroup G]

/-- A block of independent cyclic summands. -/
def Direct (X : Finset G) : Prop :=
  ∀ c : G → ℤ, (∑ x ∈ X, c x • x) = 0 → ∀ x ∈ X, c x • x = 0

/-- No relation with the guard set uses nonzero multiples of the new points. -/
def FreeOver (A Y : Finset G) : Prop :=
  ∀ (b : A → ℤ) (c : G → ℤ),
    (∑ a : A, b a • a.val) + ∑ y ∈ Y, c y • y = 0 → ∀ y ∈ Y, c y • y = 0

theorem independent_of_dvd {I J : Type} [Fintype I] (v : I → J → ℤ) {d : ℕ} (hd : 1 < d)
    (hv : ∀ c : I → ℤ, ∑ i, c i • v i = 0 → ∀ i, (d : ℤ) ∣ c i) :
    LinearIndependent ℤ v := by
  rw [Fintype.linearIndependent_iff]
  intro c hc i
  generalize hn : (c i).natAbs = n
  induction n using Nat.strong_induction_on generalizing c with
  | ind n ih =>
    by_contra hi
    choose a ha using hv c hc
    have hdi : (d : ℤ) ≠ 0 := by omega
    have hai : a i ≠ 0 := by rw [ha] at hi; exact right_ne_zero_of_mul hi
    have hsum : ∑ j, a j • v j = 0 := by
      have hm : (d : ℤ) • (∑ j, a j • v j) = 0 := by
        simpa only [Finset.smul_sum, smul_smul, ← ha] using hc
      exact (smul_eq_zero.mp hm).resolve_left hdi
    have hlt : (a i).natAbs < n := by
      rw [← hn, ha, Int.natAbs_mul, Int.natAbs_natCast]
      exact lt_mul_of_one_lt_left (Int.natAbs_pos.mpr hai) hd
    exact hai (ih _ hlt a hsum rfl)


variable [DecidableEq G]

theorem exists_maximal_free (A X : Finset G) :
    ∃ Y ⊆ X, FreeOver A Y ∧ ∀ x ∈ X, x ∉ Y →
      ∃ (b : A → ℤ) (c : G → ℤ), c x • x ≠ 0 ∧
        (∑ a : A, b a • a.val) + ∑ z ∈ insert x Y, c z • z = 0 := by
  classical
  let F := X.powerset.filter (FreeOver A)
  have hnil : ∅ ∈ F := Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (Finset.empty_subset _),
    fun _ _ _ y hy ↦ (Finset.notMem_empty y hy).elim⟩
  obtain ⟨Y, hY, hmax⟩ := F.exists_mem_eq_sup ⟨_, hnil⟩ Finset.card
  obtain ⟨hYX, hfree⟩ := Finset.mem_filter.mp hY
  replace hYX := Finset.mem_powerset.mp hYX
  refine ⟨Y, hYX, hfree, fun x hx hxY ↦ ?_⟩
  have hnot : ¬ FreeOver A (insert x Y) := by
    intro h
    have hmem : insert x Y ∈ F :=
      Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (Finset.insert_subset hx hYX), h⟩
    have hle := Finset.le_sup (s := F) (f := Finset.card) hmem
    rw [hmax, Finset.card_insert_of_notMem hxY] at hle
    omega
  unfold FreeOver at hnot
  push Not at hnot
  obtain ⟨b, c, hsum, z, hz, hne⟩ := hnot
  refine ⟨b, c, ?_, hsum⟩
  intro hcx
  rcases Finset.mem_insert.mp hz with rfl | hz
  · exact hne hcx
  · rw [Finset.sum_insert hxY, hcx, zero_add] at hsum
    exact hne (hfree b c hsum z hz)


omit [DecidableEq G] in
theorem independent_pivots {I : Type} [Finite I] {A X : Finset G} (hX : Direct X)
    (x : I → G) (hxX : ∀ i, x i ∈ X)
    (b : I → A → ℤ) (c : I → G → ℤ) {d : ℕ} (hd : 1 < d)
    (horder : ∀ i, addOrderOf (c i (x i) • x i) = d)
    (hrest : ∀ i j, i ≠ j → c i (x j) = 0)
    (hsum : ∀ i, (∑ a : A, b i a • a.val) + ∑ y ∈ X, c i y • y = 0) :
    LinearIndependent ℤ b := by
  let := Fintype.ofFinite I
  apply independent_of_dvd b hd
  intro u hu i
  have hA : ∑ i, u i • (∑ a : A, b i a • a.val) = 0 := by
    simp_rw [Finset.smul_sum, smul_smul]
    rw [Finset.sum_comm]
    apply Finset.sum_eq_zero
    intro a _
    rw [← Finset.sum_smul]
    have hcoord : ∑ i, u i * b i a = 0 := by simpa [Finset.sum_apply] using congrFun hu a
    rw [hcoord, zero_smul]
  have htotal := Finset.sum_eq_zero (s := Finset.univ)
    (fun i _ ↦ show u i • ((∑ a : A, b i a • a.val) + ∑ y ∈ X, c i y • y) = 0
      by rw [hsum, smul_zero])
  simp only [smul_add, Finset.sum_add_distrib, hA, zero_add] at htotal
  simp_rw [Finset.smul_sum, smul_smul] at htotal
  rw [Finset.sum_comm] at htotal
  simp_rw [← Finset.sum_smul] at htotal
  have hi := hX (fun y ↦ ∑ j, u j * c j y) htotal _ (hxX i)
  rw [Finset.sum_eq_single i, ← smul_smul] at hi
  · rw [← horder i, addOrderOf_dvd_iff_zsmul_eq_zero]
    exact hi
  · intro j _ hji
    rw [hrest j i hji, mul_zero]
  · simp


/-- Discard at most a constant times the number of guards from a block
of independent elements killed by the same positive integer. -/
theorem torsion_deletion {m : ℕ} (hm : 0 < m) (A X : Finset G) (hX : Direct X)
    (hkill : ∀ x ∈ X, m • x = 0) :
    ∃ Y ⊆ X, (X \ Y).card ≤ A.card * m ∧ FreeOver A Y := by
  classical
  obtain ⟨Y, hYX, hfree, hmax⟩ := exists_maximal_free A X
  refine ⟨Y, hYX, ?_, hfree⟩
  let D := X \ Y
  have hx (x : D) := Finset.mem_sdiff.mp x.property
  choose b c hne hsum using fun x : D ↦ hmax x.val (hx x).1 (hx x).2
  let d (x : D) := addOrderOf (c x x.val • x.val)
  have hd (x : D) : 1 < d x ∧ d x ≤ m := by
    have hdvd : d x ∣ m := addOrderOf_dvd_iff_nsmul_eq_zero.mpr (by
      rw [smul_comm, hkill _ (hx x).1, smul_zero])
    refine ⟨?_, Nat.le_of_dvd hm hdvd⟩
    have hp := Nat.pos_of_dvd_of_pos hdvd hm
    by_contra! h
    have he : d x = 1 := by omega
    have hzero := addOrderOf_nsmul_eq_zero (c x x.val • x.val)
    change d x • _ = 0 at hzero
    rw [he, one_smul] at hzero
    exact hne x hzero
  let C (x : D) (y : G) := if y ∈ insert x.val Y then c x y else 0
  have hC (x : D) : (∑ a : A, b x a • a.val) + ∑ z ∈ X, C x z • z = 0 := by
    rw [← Finset.sum_subset (Finset.insert_subset (hx x).1 hYX)
      (f := fun z ↦ C x z • z) (fun z _ hz ↦ by simp only [C, ite_eq_right hz, zero_smul])]
    refine Eq.trans ?_ (hsum x)
    congr 1
    exact Finset.sum_congr rfl fun z hz ↦ by simp only [C, ite_eq_left hz]
  suffices (Finset.univ : Finset D).card ≤ A.card * (Finset.Icc 1 m).card by
    simpa [D] using this
  refine Finset.card_le_mul_card_image_of_maps_to (f := d)
    (fun x _ ↦ Finset.mem_Icc.mpr ⟨(hd x).1.le, (hd x).2⟩) _ (fun k _ ↦ ?_)
  let S := Finset.univ.filter fun x : D ↦ d x = k
  by_cases hS : S.Nonempty
  · obtain ⟨u, hu⟩ := hS
    have hk : 1 < k := (Finset.mem_filter.mp hu).2 ▸ (hd u).1
    have hi : LinearIndependent ℤ (fun i : S ↦ b i.val) := by
      refine independent_pivots hX (fun i ↦ i.val.val) (fun i ↦ (hx i.val).1)
        _ (fun i ↦ C i.val) hk ?_ ?_ (fun i ↦ hC i.val)
      · intro i
        simpa [C, d] using (Finset.mem_filter.mp i.property).2
      · intro i j hij
        have hval : j.val.val ≠ i.val.val :=
          fun he ↦ hij (Subtype.ext (Subtype.ext he.symm))
        simp [C, hval, (hx j.val).2]
    simpa only [Fintype.card_coe, Module.finrank_fintype_fun_eq_card] using
      hi.fintype_card_le_finrank
  · rw [show (Finset.univ.filter fun x : D ↦ d x = k) = ∅ from
        Finset.not_nonempty_iff_eq_empty.mp hS]
    simp

omit [DecidableEq G] in
/-- For a torsion block we may keep the guards exactly fixed. -/
theorem exact_extension {A Y : Finset G} (hfree : FreeOver A Y)
    (old : G →+ UnitAddCircle) :
    ∃ next : G →+ UnitAddCircle, (∀ x ∈ A, next x = old x) ∧ (∀ y ∈ Y, next y = 0) := by
  classical
  let f : A ⊕ Y → G := Sum.elim Subtype.val Subtype.val
  let t : A ⊕ Y → UnitAddCircle := Sum.elim (old ∘ Subtype.val) (fun _ ↦ 0)
  have hrel (a : A ⊕ Y → ℤ) (ha : ∑ i, a i • f i = 0) : ∑ i, a i • t i = 0 := by
    let c (y : G) := if hy : y ∈ Y then a (.inr ⟨y, hy⟩) else 0
    have hy : ∑ y ∈ Y, c y • y = ∑ y : Y, a (.inr y) • y.val := by
      rw [← Finset.sum_coe_sort Y (fun y ↦ c y • y)]
      exact Finset.sum_congr rfl fun y _ ↦ by simp [c]
    rw [Fintype.sum_sum_type] at ha ⊢
    change (∑ x : A, a (.inl x) • x.val) + ∑ y : Y, a (.inr y) • y.val = 0 at ha
    rw [← hy] at ha
    have hY := Finset.sum_eq_zero (hfree (a ∘ Sum.inl) c ha)
    rw [hY, add_zero] at ha
    have h := congrArg old ha
    simpa [t] using h
  let e := Fintype.equivFin (A ⊕ Y)
  have h : Wallace.RespectsRelations (f ∘ e.symm) (t ∘ e.symm) := by
    rw [Wallace.respectsRelations_iff]
    intro a ha
    rw [← e.sum_comp] at ha ⊢
    simp only [Function.comp_apply, Equiv.symm_apply_apply] at ha ⊢
    exact hrel (a ∘ e) ha
  obtain ⟨next, hnext⟩ := Wallace.exists_character_of_respectsRelations _ _ h
  refine ⟨next, fun x hx ↦ ?_, fun y hy ↦ ?_⟩
  · simpa [f, t] using hnext (e (.inl ⟨x, hx⟩))
  · simpa [f, t] using hnext (e (.inr ⟨y, hy⟩))

end TopologyByExample.OpenProblems.Resolved.MixedGroups
