/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Tactic

/-!
# A countable Hausdorff space receiving every countable Hausdorff space

There is a countable Hausdorff space `R` such that every countable Hausdorff space admits a
continuous injection into `R`. Hence no nondegenerate countable Hausdorff space has only constant
continuous maps into `R`, which answers a question of Iliadis and Tzannes in the negative.

Points of a countable Hausdorff space `x₀, x₁, …` get neighbourhoods `N (j, l)`, `j ≤ l`, disjoint
for fixed `l` and nested in a coherent way. The point `x_n` is coded by a finite table
recording in which of the sets `N (·, l)` the points `x₀, …, x_n` lie.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.UniversalCountableHausdorff

/-- The relation "the `m`-th point lies in the `i`-th set of level `k`" recorded by a finite table.
For `m ≤ k` it holds for `i = m` only, and need not be recorded. -/
private def Rel (S : Finset (ℕ × ℕ × ℕ)) (m k i : ℕ) : Prop := (m ≤ k ∧ i = m) ∨ (m, k, i) ∈ S

/-- A coherent finite table for the points with index at most `n`. -/
private structure IsCode (n : ℕ) (S : Finset (ℕ × ℕ × ℕ)) : Prop where
  supp : ∀ m k i, (m, k, i) ∈ S → i ≤ k ∧ k < m ∧ m ≤ n
  uniq : ∀ m k i j, Rel S m k i → Rel S m k j → i = j
  trans : ∀ m k l i j, k < l → Rel S m l j → Rel S j k i → Rel S m k i

/-- The universal countable Hausdorff space. -/
@[ext] private structure R : Type where
  /-- The index of the coded point. -/
  n : ℕ
  /-- The table. -/
  S : Finset (ℕ × ℕ × ℕ)
  code : IsCode n S

private instance : Countable R := by
  refine Function.Injective.countable (f := fun r : R ↦ (r.n, r.S)) fun r s h ↦ ?_
  exact R.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

/-- The initial segment relation between tables. -/
private def Init (s u : R) : Prop :=
  s.n ≤ u.n ∧ ∀ m k i, m ≤ s.n → ((m, k, i) ∈ s.S ↔ (m, k, i) ∈ u.S)

private theorem Init.refl (s : R) : Init s s := ⟨le_rfl, fun _ _ _ _ ↦ Iff.rfl⟩

private theorem Init.trans {s u v : R} (h : Init s u) (h' : Init u v) : Init s v :=
  ⟨h.1.trans h'.1, fun m k i hm ↦ (h.2 m k i hm).trans (h'.2 m k i (hm.trans h.1))⟩

private theorem Init.eq {s s' v : R} (h : Init s v) (h' : Init s' v) (e : s.n = s'.n) :
    s = s' := by
  refine R.ext e (Finset.ext fun ⟨m, k, i⟩ ↦ ?_)
  constructor
  · intro hs
    have hm := (s.code.supp _ _ _ hs).2.2
    exact (h'.2 m k i (e ▸ hm)).2 ((h.2 m k i hm).1 hs)
  · intro hs
    have hm := (s'.code.supp _ _ _ hs).2.2
    exact (h.2 m k i (e ▸ hm)).2 ((h'.2 m k i hm).1 hs)

/-- The basic neighbourhoods. -/
private def nbhd (s : R) (k : ℕ) : Set R := {u | Init s u ∧ Rel u.S u.n k s.n}

private theorem mem_nbhd (s : R) {k : ℕ} (h : s.n ≤ k) : s ∈ nbhd s k :=
  ⟨Init.refl s, Or.inl ⟨h, rfl⟩⟩

private theorem nbhd_subset {s u : R} {k l : ℕ} (hu : u ∈ nbhd s k) (hkl : k < l) :
    nbhd u l ⊆ nbhd s k := by
  intro v hv
  refine ⟨hu.1.trans hv.1, v.code.trans _ _ _ _ _ hkl hv.2 ?_⟩
  exact hu.2.imp id (hv.1.2 _ _ _ le_rfl).1

private instance : TopologicalSpace R where
  IsOpen O := ∀ s ∈ O, ∃ k, s.n ≤ k ∧ nbhd s k ⊆ O
  isOpen_univ := fun s _ ↦ ⟨s.n, le_rfl, subset_univ _⟩
  isOpen_inter := by
    rintro O O' h h' s ⟨hs, hs'⟩
    obtain ⟨k, hk, hO⟩ := h s hs
    obtain ⟨k', hk', hO'⟩ := h' s hs'
    refine ⟨max k k' + 1, by omega, subset_inter ?_ ?_⟩
    · exact (nbhd_subset (mem_nbhd s hk) (by omega)).trans hO
    · exact (nbhd_subset (mem_nbhd s hk') (by omega)).trans hO'
  isOpen_sUnion := by
    rintro 𝒪 h s ⟨O, hO, hs⟩
    obtain ⟨k, hk, hO'⟩ := h O hO s hs
    exact ⟨k, hk, hO'.trans (subset_sUnion_of_mem hO)⟩

private theorem isOpen_iff {O : Set R} : IsOpen O ↔ ∀ s ∈ O, ∃ k, s.n ≤ k ∧ nbhd s k ⊆ O :=
  Iff.rfl

private theorem isOpen_nbhd (s : R) (k : ℕ) : IsOpen (nbhd s k) := by
  rw [isOpen_iff]
  intro u hu
  exact ⟨max k u.n + 1, by omega, nbhd_subset hu (by omega)⟩

private instance : T2Space R := by
  constructor
  intro s s' hne
  refine ⟨nbhd s (max s.n s'.n), nbhd s' (max s.n s'.n), isOpen_nbhd _ _,
    isOpen_nbhd _ _, mem_nbhd _ (le_max_left _ _), mem_nbhd _ (le_max_right _ _), ?_⟩
  rw [Set.disjoint_left]
  intro v hv hv'
  exact hne (hv.1.eq hv'.1 (v.code.uniq _ _ _ _ hv.2 hv'.2))

private theorem isCode_empty (n : ℕ) : IsCode n ∅ where
  supp := by simp
  uniq := by simp [Rel]
  trans := by
    intro m k l i j hkl h h'
    simp only [Rel, Finset.notMem_empty, or_false] at h h' ⊢
    obtain ⟨-, rfl⟩ := h
    exact h'

section Map

variable {X : Type} [TopologicalSpace X]

/-- The coherent system of neighbourhoods, obtained by shrinking disjoint neighbourhoods. -/
private def sys (D : ℕ → ℕ → Set X) (x : ℕ → X) (l j : ℕ) : Set X :=
  D l j ∩ ⋂ k : Fin l, ⋂ i : Fin (k.val + 1), {y | x j ∈ sys D x k i → y ∈ sys D x k i}
termination_by l
decreasing_by exact k.isLt

private theorem isOpen_sys (D : ℕ → ℕ → Set X) (x : ℕ → X) (hD : ∀ l j, IsOpen (D l j)) (l : ℕ) :
    ∀ j, IsOpen (sys D x l j) := by
  induction l using Nat.strong_induction_on with
  | _ l ih =>
    intro j
    rw [sys]
    refine (hD l j).inter (isOpen_iInter_of_finite fun k ↦ isOpen_iInter_of_finite fun i ↦ ?_)
    by_cases h : x j ∈ sys D x k i
    · simpa [h] using ih k k.isLt i
    · simp [h]

omit [TopologicalSpace X] in
private theorem mem_sys (D : ℕ → ℕ → Set X) (x : ℕ → X) (l j : ℕ) (h : x j ∈ D l j) :
    x j ∈ sys D x l j := by
  rw [sys]
  exact ⟨h, mem_iInter.2 fun k ↦ mem_iInter.2 fun i ↦ fun h ↦ h⟩

omit [TopologicalSpace X] in
private theorem sys_subset (D : ℕ → ℕ → Set X) (x : ℕ → X) (l j : ℕ) : sys D x l j ⊆ D l j := by
  rw [sys]
  exact inter_subset_left

omit [TopologicalSpace X] in
private theorem sys_trans (D : ℕ → ℕ → Set X) (x : ℕ → X) {k l i j : ℕ} (hkl : k < l)
    (hi : i ≤ k) {y : X} (hy : y ∈ sys D x l j) (hj : x j ∈ sys D x k i) : y ∈ sys D x k i := by
  rw [sys] at hy
  exact mem_iInter.1 (mem_iInter.1 hy.2 ⟨k, hkl⟩) ⟨i, Nat.lt_succ_of_le hi⟩ hj

open Classical in
private theorem exists_injection_of_denumerable [T2Space X] (x : ℕ ≃ X) :
    ∃ f : X → R, Continuous f ∧ Function.Injective f := by
  -- disjoint neighbourhoods of the first points
  have hD (l : ℕ) : ∃ D : ℕ → Set X, (∀ j, IsOpen (D j)) ∧ (∀ j, x j ∈ D j) ∧
      ∀ i j, i ≤ l → j ≤ l → ∀ y, y ∈ D i → y ∈ D j → i = j := by
    obtain ⟨U, hU, hd⟩ := ((finite_Iic l).image x).t2_separation
    refine ⟨fun j ↦ U (x j), fun j ↦ (hU _).2, fun j ↦ (hU _).1, fun i j hi hj y hy hy' ↦ ?_⟩
    by_contra hne
    exact Set.disjoint_left.1 (hd (mem_image_of_mem x hi) (mem_image_of_mem x hj)
      (x.injective.ne hne)) hy hy'
  choose D hDo hDm hDd using hD
  let N := sys D x
  have hNo : ∀ l j, IsOpen (N l j) := fun l ↦ isOpen_sys D x hDo l
  have hNm : ∀ l j, x j ∈ N l j := fun l j ↦ mem_sys D x l j (hDm l j)
  have hNd : ∀ l i j, i ≤ l → j ≤ l → ∀ y, y ∈ N l i → y ∈ N l j → i = j :=
    fun l i j hi hj y hy hy' ↦
      hDd l i j hi hj y (sys_subset D x l i hy) (sys_subset D x l j hy')
  let S (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
    (Finset.range (n + 1) ×ˢ Finset.range (n + 1) ×ˢ Finset.range (n + 1)).filter
      fun t ↦ t.2.2 ≤ t.2.1 ∧ t.2.1 < t.1 ∧ x t.1 ∈ N t.2.1 t.2.2
  have hS (n m k i : ℕ) : (m, k, i) ∈ S n ↔ m ≤ n ∧ i ≤ k ∧ k < m ∧ x m ∈ N k i := by
    simp only [S, Finset.mem_filter, Finset.mem_product, Finset.mem_range]
    constructor
    · rintro ⟨h1, h2, h3, h4⟩; exact ⟨by omega, h2, h3, h4⟩
    · rintro ⟨h1, h2, h3, h4⟩; exact ⟨by omega, h2, h3, h4⟩
  have hR (n m k i : ℕ) (h : Rel (S n) m k i) : i ≤ k ∧ x m ∈ N k i := by
    rcases h with ⟨h, rfl⟩ | h
    · exact ⟨h, hNm _ _⟩
    · rw [hS] at h; exact ⟨h.2.1, h.2.2.2⟩
  have hR' (n m k i : ℕ) (hm : m ≤ n) (hi : i ≤ k) (h : x m ∈ N k i) : Rel (S n) m k i := by
    rcases le_or_gt m k with hmk | hmk
    · exact Or.inl ⟨hmk, hNd k i m hi hmk _ h (hNm _ _)⟩
    · exact Or.inr ((hS n m k i).2 ⟨hm, hi, hmk, h⟩)
  have code (n : ℕ) : IsCode n (S n) := by
    refine ⟨fun m k i h ↦ ?_, fun m k i j h h' ↦ ?_, fun m k l i j hkl h h' ↦ ?_⟩
    · rw [hS] at h; exact ⟨h.2.1, h.2.2.1, h.1⟩
    · have h1 := hR _ _ _ _ h
      have h2 := hR _ _ _ _ h'
      exact hNd k i j h1.1 h2.1 _ h1.2 h2.2
    · have h2 := hR _ _ _ _ h'
      rcases le_or_gt m n with hm | hm
      · exact hR' _ _ _ _ hm h2.1 (sys_trans D x hkl h2.1 (hR _ _ _ _ h).2 h2.2)
      · rcases h with ⟨-, rfl⟩ | h
        · exact h'
        · rw [hS] at h; omega
  let φ (n : ℕ) : R := ⟨n, S n, code n⟩
  refine ⟨fun y ↦ φ (x.symm y), ?_, fun y z h ↦ ?_⟩
  · refine continuous_def.2 fun O hO ↦ isOpen_iff_forall_mem_open.2 fun y hy ↦ ?_
    obtain ⟨n, rfl⟩ := x.surjective y
    obtain ⟨k, hk, hkO⟩ := isOpen_iff.1 hO _ hy
    simp only [Equiv.symm_apply_apply] at hk hkO
    change n ≤ k at hk
    refine ⟨N k n, fun z hz ↦ hkO ?_, hNo k n, hNm k n⟩
    obtain ⟨m, rfl⟩ := x.surjective z
    change φ (x.symm (x m)) ∈ _
    rw [Equiv.symm_apply_apply]
    have hnm : n ≤ m := by
      by_contra hmn
      have := hNd k n m hk (by omega) _ hz (hNm k m)
      omega
    refine ⟨⟨hnm, fun a b c ha ↦ ?_⟩, hR' m m k n le_rfl hk hz⟩
    change a ≤ n at ha
    change (a, b, c) ∈ S n ↔ (a, b, c) ∈ S m
    rw [hS, hS]
    have := ha.trans hnm
    tauto
  · have : x.symm y = x.symm z := congrArg (R.n) h
    exact x.symm.injective this

end Map

/-- It is not true that for every countable Hausdorff space `R` there is a nondegenerate countable
Hausdorff space with only constant continuous maps into `R`. -/
public theorem op4441 : ¬ HoustonAndNadlerContinua.IliadisCountableHausdorffRMonolithicSpace := by
  intro h
  obtain ⟨X, _, _, _, _, hX⟩ := h R inferInstance inferInstance
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  rcases finite_or_infinite X with hf | hi
  · classical
    let f : X → R := fun x ↦ if x = a then ⟨0, ∅, isCode_empty 0⟩ else ⟨1, ∅, isCode_empty 1⟩
    have := hX f continuous_of_discreteTopology a b
    simp only [f, ite_true, ite_eq_right hab.symm] at this
    exact zero_ne_one (congrArg (R.n) this)
  · obtain ⟨e⟩ := nonempty_denumerable X
    obtain ⟨f, hf, hinj⟩ := exists_injection_of_denumerable (Denumerable.eqv X).symm
    exact hab (hinj (hX f hf a b))

end TopologyByExample.OpenProblems.Resolved.UniversalCountableHausdorff
