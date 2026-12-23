/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.GeneralLayer025
public import TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.Consolidated.GeneralLayer025
import TopologyByExample.Theorems.TinyBundle047
import Mathlib.Order.Filter.Curry

/-!
# Cardinal arithmetic refuting the two-column principle

The two-column principle fails if the bounding number equals the continuum, in particular under
the continuum hypothesis, and it fails if `2 ^ ℵ₁ > 𝔠`.

Suppose that `𝔟 = 𝔠`, and let `L` be the filter of all sets of pairs of integers almost all of
whose columns are cofinite. List the sets of pairs as `E v`, `v < 𝔠`, and choose functions
`l i ≤ h i ≤ k i` by recursion so that `l i` is eventually above `k j` for `j < i`, and so that
both strips `A i = {(n, m) | l i n ≤ m < h i n}` and `B i = {(n, m) | h i n ≤ m < k i n}` leave
each `E v ∉ L` with `v < i`. Distinct strips are almost disjoint. If the sets `A (u S)` and
`B (u S)` were independent, then all patterns on finitely many further sets would be realised in
the finite set `A (u S) ∩ A (u T)`, which is impossible.

If `2 ^ ℵ₁ > 𝔠`, then the pieces of an increasing cover as in the principle are countable, so the
continuum hypothesis holds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set Filter

namespace TopologyByExample.CompactHausdorff.Cohen

open CardinalCharacteristics

/-- An infinite family of disjoint pairs of sets, two of whose first members have finite
intersection, is not independent. -/
private theorem not_independent {J : Type*} [Infinite J] {A B : J → Set ℕ}
    (hd : ∀ i, Disjoint (A i) (B i)) {s t : J} (hst : (A s ∩ A t).Finite) :
    ¬∀ F G : Finset J, Disjoint F G → ∃ n, (∀ i ∈ F, n ∈ A i) ∧ ∀ i ∈ G, n ∈ B i := by
  classical
  intro h
  have := hst.to_subtype
  have : Infinite {i : J // i ∉ ({s, t} : Finset J)} := by
    have := (Finset.finite_toSet ({s, t} : Finset J)).infinite_compl
    exact this.to_subtype
  obtain ⟨g⟩ : Nonempty ((A s ∩ A t : Set ℕ) ↪ {i : J // i ∉ ({s, t} : Finset J)}) := by
    rw [← Cardinal.lift_mk_le']
    exact ((Cardinal.lift_lt_aleph0.mpr (Cardinal.lt_aleph0_of_finite _)).trans_le
      (Cardinal.aleph0_le_lift.mpr (Cardinal.aleph0_le_mk _))).le
  have := Fintype.ofFinite (A s ∩ A t : Set ℕ)
  obtain ⟨n, hF, hG⟩ := h
    ({s, t} ∪ (Finset.univ.filter fun p : (A s ∩ A t : Set ℕ) ↦ p.val ∈ B (g p)).image
      fun p ↦ (g p).val)
    ((Finset.univ.filter fun p : (A s ∩ A t : Set ℕ) ↦ p.val ∉ B (g p)).image fun p ↦ (g p).val) (by
      rw [Finset.disjoint_left]
      intro i hi hi'
      obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hi'
      rcases Finset.mem_union.mp hi with hi | hi
      · exact (g p).property hi
      · obtain ⟨q, hq, hqp⟩ := Finset.mem_image.mp hi
        rw [g.injective (Subtype.ext hqp)] at hq
        exact (Finset.mem_filter.mp hp).2 (Finset.mem_filter.mp hq).2)
  have hn : n ∈ A s ∩ A t := ⟨hF s (by simp), hF t (by simp)⟩
  by_cases hB : n ∈ B (g ⟨n, hn⟩)
  · exact disjoint_left.mp (hd _) (hF _ (Finset.mem_union_right _ (Finset.mem_image.mpr
      ⟨⟨n, hn⟩, by simpa using hB, rfl⟩))) hB
  · exact hB (hG _ (Finset.mem_image.mpr ⟨⟨n, hn⟩, by simpa using hB, rfl⟩))

/-- The filter of sets almost all of whose columns are cofinite. -/
private def columnFilter : Filter ℕ :=
  ((atTop : Filter ℕ).curry (atTop : Filter ℕ)).map fun p ↦ Nat.pair p.1 p.2

private theorem mem_columnFilter {E : Set ℕ} :
    E ∈ columnFilter ↔ ∀ᶠ n in atTop, ∀ᶠ m in atTop, Nat.pair n m ∈ E := Iff.rfl

private theorem notMem_columnFilter {E : Set ℕ} :
    E ∉ columnFilter ↔ ∃ᶠ n in atTop, ∃ᶠ m in atTop, Nat.pair n m ∉ E := by
  simp only [mem_columnFilter, not_eventually]

private instance : columnFilter.NeBot := by
  rw [neBot_iff, ne_eq, ← empty_mem_iff_bot, mem_columnFilter]
  exact fun h ↦ h.exists.elim fun n hn ↦ hn.exists.elim fun m hm ↦ hm

/-- The strip between two functions. -/
private def strip (l h : ℕ → ℕ) : Set ℕ :=
  {x | l x.unpair.1 ≤ x.unpair.2 ∧ x.unpair.2 < h x.unpair.1}

private theorem pair_mem_strip {l h : ℕ → ℕ} {n m : ℕ} :
    Nat.pair n m ∈ strip l h ↔ l n ≤ m ∧ m < h n := by
  simp [strip]

/-- Fewer than `𝔟` functions, indexed by a type, have an eventual upper bound. -/
private theorem exists_bound {J : Type} (hJ : #J < boundingNumber) (f : J → ℕ → ℕ) :
    ∃ g, ∀ j, f j ≤ᶠ[atTop] g := by
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (mk_range_le.trans_lt hJ : #(range f) < _)
  exact ⟨g, fun j ↦ hg _ (mem_range_self j)⟩

/-- There is a strip above `l` leaving each of fewer than `𝔟` sets outside the filter. -/
private theorem exists_strip {J : Type} (hJ : #J < boundingNumber) (E : J → Set ℕ)
    (hE : ∀ j, E j ∉ columnFilter) (l : ℕ → ℕ) :
    ∃ h, l ≤ h ∧ ∀ j, ¬strip l h ⊆ E j := by
  have hg (j : J) (n : ℕ) : ∃ m, (∃ᶠ m in atTop, Nat.pair n m ∉ E j) →
      l n ≤ m ∧ Nat.pair n m ∉ E j := by
    by_cases h : ∃ᶠ m in atTop, Nat.pair n m ∉ E j
    · obtain ⟨m, hm, hm'⟩ := frequently_atTop.mp h (l n)
      exact ⟨m, fun _ ↦ ⟨hm, hm'⟩⟩
    · exact ⟨0, fun h' ↦ (h h').elim⟩
  choose g hg using hg
  obtain ⟨h, hh⟩ := exists_bound hJ g
  refine ⟨fun n ↦ max (l n) (h n + 1), fun n ↦ le_max_left _ _, fun j hj ↦ ?_⟩
  obtain ⟨n, hn, hn'⟩ := ((notMem_columnFilter.mp (hE j)).and_eventually (hh j)).exists
  obtain ⟨h₁, h₂⟩ := hg j n hn
  exact h₂ (hj (pair_mem_strip.mpr ⟨h₁, lt_max_of_lt_right (Nat.lt_succ_of_le hn')⟩))

private theorem finite_inter_strip {l h l' h' : ℕ → ℕ} (H : h ≤ᶠ[atTop] l') :
    (strip l h ∩ strip l' h').Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp H
  refine (((finite_Iio N).biUnion fun n _ ↦ (finite_Iio (h n)).image (Nat.pair n))).subset ?_
  rintro x ⟨hx, hx'⟩
  have hlt : x.unpair.1 < N := by
    by_contra! hc
    exact ((hx.2.trans_le (hN _ hc)).trans_le hx'.1).false
  exact mem_iUnion₂.mpr ⟨_, hlt, _, hx.2, Nat.pair_unpair x⟩

/-- For a well-ordered list of sets with initial segments shorter than `𝔟` there are almost
disjoint pairs of disjoint sets leaving all earlier sets which are not in the filter. -/
private theorem exists_columns {K : Type} [LinearOrder K] [WellFoundedLT K]
    (hK : ∀ i : K, #(Iio i) < boundingNumber) (E : K → Set ℕ) :
    ∃ A B : K → Set ℕ, (∀ i, Disjoint (A i) (B i)) ∧ (∀ i j, i ≠ j → (A i ∩ A j).Finite) ∧
      ∀ v i, v < i → E v ∉ columnFilter → ¬A i ⊆ E v ∧ ¬B i ⊆ E v := by
  classical
  let P (i : K) (old : ∀ j, j < i → (ℕ → ℕ) × (ℕ → ℕ) × (ℕ → ℕ))
      (x : (ℕ → ℕ) × (ℕ → ℕ) × (ℕ → ℕ)) : Prop :=
    (∀ j hj, (old j hj).2.2 ≤ᶠ[atTop] x.1) ∧ x.1 ≤ x.2.1 ∧ x.2.1 ≤ x.2.2 ∧
      ∀ v < i, E v ∉ columnFilter → ¬strip x.1 x.2.1 ⊆ E v ∧ ¬strip x.2.1 x.2.2 ⊆ E v
  have hP (i old) : ∃ x, P i old x := by
    obtain ⟨l, hl⟩ := exists_bound (hK i) fun j ↦ (old j.val j.property).2.2
    let J : Type := {j : Iio i // E j ∉ columnFilter}
    have hJ : #J < boundingNumber := (mk_subtype_le _).trans_lt (hK i)
    obtain ⟨h, hlh, hh⟩ := exists_strip hJ (fun j ↦ E j.val) (fun j ↦ j.property) l
    obtain ⟨k, hhk, hk⟩ := exists_strip hJ (fun j ↦ E j.val) (fun j ↦ j.property) h
    exact ⟨(l, h, k), fun j hj ↦ hl ⟨j, hj⟩, hlh, hhk,
      fun v hv hE ↦ ⟨hh ⟨⟨v, hv⟩, hE⟩, hk ⟨⟨v, hv⟩, hE⟩⟩⟩
  choose step hstep using hP
  let x : K → (ℕ → ℕ) × (ℕ → ℕ) × (ℕ → ℕ) := wellFounded_lt.fix step
  have hx (i : K) : P i (fun j _ ↦ x j) (x i) := by
    have : x i = step i fun j _ ↦ x j := WellFounded.fix_eq _ _ _
    rw [this]
    exact hstep i _
  refine ⟨fun i ↦ strip (x i).1 (x i).2.1, fun i ↦ strip (x i).2.1 (x i).2.2, fun i ↦ ?_,
    fun i j hij ↦ ?_, fun v i hv ↦ (hx i).2.2.2 v hv⟩
  · exact disjoint_left.mpr fun n hn hn' ↦ (hn.2.trans_le hn'.1).false
  · wlog hlt : i < j generalizing i j
    · rw [inter_comm]
      exact this j i hij.symm (hij.lt_or_gt.resolve_left hlt)
    · exact finite_inter_strip (((hx i).2.2.1 : (x i).2.1 ≤ (x i).2.2).eventuallyLE.trans
        ((hx j).1 i hlt))

/-- An increasing cover by sets, with fewer indices needed than the regular size of the whole set,
has a member containing any given small set. -/
private theorem exists_subset_of_directed_cover {I X : Type} [LinearOrder I] {D : I → Set X}
    (hD : Monotone D) (hcov : ∀ x, ∃ i, x ∈ D i) (hreg : (#X).IsRegular)
    (hlt : ∀ i, #(D i) < #X) {S : Set X} (hS : #S < #X) : ∃ i, S ⊆ D i := by
  by_contra! h
  choose f hf using hcov
  have hall : (⋃ s : S, D (f s)) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, hs, hsx⟩ := not_subset.mp (h (f x))
    exact mem_iUnion.mpr ⟨⟨s, hs⟩, hD (le_of_not_ge fun hle ↦ hsx (hD hle (hf s))) (hf x)⟩
  have := card_iUnion_lt_iff_forall_of_isRegular hreg hS |>.mpr fun s ↦ hlt (f s)
  rw [hall, mk_univ] at this
  exact this.false

/-- The increasing cover given by the two-column principle: its members have at most `𝔠`
subsets. -/
private theorem Hypothesis.exists_cover (h : Hypothesis) :
    ∃ (I : Type) (_ : LinearOrder I) (D : I → Set (Set ℕ)), Monotone D ∧ (∀ E, ∃ i, E ∈ D i) ∧
      (∀ i, 2 ^ #(D i) ≤ 𝔠) ∧ TwoColumns I := by
  obtain ⟨I, hI, C, hC, ⟨e⟩, hT⟩ := h
  refine ⟨I, hI, fun i ↦ {E | ∀ j ≥ i, E ∈ C j}, fun i j hij E hE k hk ↦ hE k (hij.trans hk), hC,
    fun i ↦ ?_, hT⟩
  have h₁ : #(Set (C i)) ≤ 𝔠 := by
    have := mk_le_of_injective (f := fun S : Set (C i) ↦ e ⟨i, S⟩) fun S T hST ↦
      eq_of_heq (Sigma.mk.inj (e.injective hST)).2
    simpa using this
  rw [mk_set] at h₁
  have h₂ : {E | ∀ j ≥ i, E ∈ C j} ⊆ C i := fun E hE ↦ hE i le_rfl
  exact (power_le_power_left two_ne_zero (mk_le_mk_of_subset h₂)).trans h₁

/-- If the bounding number is the continuum, then the two-column principle fails. -/
theorem not_hypothesis_of_boundingNumber_eq_continuum (hb : boundingNumber = 𝔠) :
    ¬Hypothesis := by
  classical
  intro h
  obtain ⟨I, hI, D, hD, hcov, hpow, hT⟩ := h.exists_cover
  have hX : #(Set ℕ) = 𝔠 := by simp
  have hreg : (#(Set ℕ)).IsRegular := by
    rw [hX, ← hb]
    exact isRegular_boundingNumber
  have hlt (i : I) : #(D i) < #(Set ℕ) := hX ▸ (cantor _).trans_le (hpow i)
  let K : Type := (𝔠 : Cardinal.{0}).ord.ToType
  have hK (i : K) : #(Iio i) < 𝔠 := by
    simpa only [K, mk_ord_toType] using mk_Iio_lt i (by simp [K])
  obtain ⟨e⟩ : Nonempty (K ≃ Set ℕ) := Cardinal.eq.mp (by rw [hX, mk_ord_toType])
  obtain ⟨A, B, hAB, hA, hE⟩ := exists_columns (fun i ↦ (hK i).trans_eq hb.symm) e
  -- The first set in the list which is not in the `i`th member of the cover.
  have hne (i : I) : {v : K | e v ∉ D i}.Nonempty := by
    by_contra hc
    refine (hlt i).ne ?_
    rw [eq_univ_of_forall (s := D i) fun E ↦ ?_, mk_univ]
    by_contra hE
    exact hc ⟨e.symm E, by simpa using hE⟩
  let φ (i : I) : K := wellFounded_lt.min _ (hne i)
  have hφ (v : K) : ∃ i, ∀ j ≥ i, v < φ j := by
    obtain ⟨i, hi⟩ := exists_subset_of_directed_cover hD hcov hreg hlt (S := e '' Iic v) (by
      refine mk_image_le.trans_lt ?_
      rw [hX, ← insert_Iio]
      exact mk_insert_le.trans_lt (add_lt_of_lt aleph0_le_continuum (hK v)
        (one_lt_aleph0.trans_le aleph0_le_continuum)))
    refine ⟨i, fun j hj ↦ lt_of_not_ge fun hle ↦ ?_⟩
    exact wellFounded_lt.min_mem _ (hne j) (hD hj (hi (mem_image_of_mem e hle)))
  obtain ⟨u, hu⟩ := hT (fun i ↦ A (φ i)) (fun i ↦ B (φ i)) columnFilter inferInstance
    fun E hE' ↦ by
      by_contra hEL
      obtain ⟨i, hi⟩ := hφ (e.symm E)
      obtain ⟨j, hj, hjE⟩ := hE' i
      have := hE (e.symm E) (φ j) (hi j hj) (by simpa using hEL)
      rw [Equiv.apply_symm_apply] at this
      exact hjE.elim this.1 this.2
  have hinj : φ (u ∅) ≠ φ (u Set.univ) := fun heq ↦ by
    obtain ⟨n, h₁, h₂⟩ := hu {∅} {Set.univ} (by simp)
    have h₃ := h₁ ∅ (by simp)
    have h₄ := h₂ Set.univ (by simp)
    rw [heq] at h₃
    exact disjoint_left.mp (hAB _) h₃ h₄
  exact not_independent (A := fun S ↦ A (φ (u S))) (B := fun S ↦ B (φ (u S))) (fun S ↦ hAB _)
    (hA _ _ hinj) hu

/-- The continuum hypothesis refutes the two-column principle. -/
theorem not_hypothesis_of_ch (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬Hypothesis :=
  not_hypothesis_of_boundingNumber_eq_continuum
    (boundingNumber_le_continuum.antisymm (hCH.trans_le aleph_one_le_boundingNumber))

/-- If the tower number is the continuum, then the two-column principle fails. -/
theorem not_hypothesis_of_towerNumber_eq_continuum (ht : towerNumber = 𝔠) : ¬Hypothesis :=
  not_hypothesis_of_boundingNumber_eq_continuum
    (boundingNumber_le_continuum.antisymm (ht.ge.trans towerNumber_le_boundingNumber))

/-- If there are more than `𝔠` sets of countable ordinals, then the two-column principle fails. -/
theorem not_hypothesis_of_continuum_lt_two_power_aleph_one
    (h : (𝔠 : Cardinal.{0}) < 2 ^ (ℵ₁ : Cardinal.{0})) : ¬Hypothesis := by
  intro hH
  obtain ⟨I, hI, D, hD, hcov, hpow, -⟩ := hH.exists_cover
  have hcount (i : I) : #(D i) ≤ ℵ₀ := by
    by_contra! hc
    exact ((hpow i).trans_lt h).not_ge
      (power_le_power_left two_ne_zero (aleph_one_le_iff.mpr hc))
  refine not_hypothesis_of_ch (le_antisymm ?_ aleph_one_le_continuum) hH
  obtain ⟨S, hS⟩ := le_mk_iff_exists_set.mp
    (aleph_one_le_continuum.trans_eq (by simp : 𝔠 = #(Set ℕ)))
  choose f hf using hcov
  have hall : (⋃ s : S, D (f s)) = Set.univ := by
    refine eq_univ_of_forall fun E ↦ ?_
    have : ¬S ⊆ D (f E) := fun hsub ↦
      ((mk_le_mk_of_subset hsub).trans (hcount _)).not_gt (hS ▸ aleph0_lt_aleph_one)
    obtain ⟨s, hs, hsE⟩ := not_subset.mp this
    exact mem_iUnion.mpr ⟨⟨s, hs⟩, hD (le_of_not_ge fun hle ↦ hsE (hD hle (hf s))) (hf E)⟩
  calc 𝔠 = #(Set ℕ) := by simp
    _ = #(⋃ s : S, D (f s)) := by rw [hall, mk_univ]
    _ ≤ #S * ⨆ s : S, #(D (f s)) := mk_iUnion_le _
    _ ≤ ℵ₁ * ℵ₀ := mul_le_mul' hS.le (ciSup_le' fun s ↦ hcount _)
    _ = ℵ₁ := mul_aleph0_eq aleph0_lt_aleph_one.le

end TopologyByExample.CompactHausdorff.Cohen
