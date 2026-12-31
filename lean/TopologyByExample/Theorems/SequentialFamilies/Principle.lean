/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialFamilies.SeparableCover

/-!
# A filling principle for perfectly normal countably compact spaces

Let `v` be a family of `ℵ₁` sets of natural numbers, and call a set *positive* if it meets every
member of `v` in an infinite set. The family is *sequential* if `ℕ` is positive, one of the two
parts of a positive set is positive, every decreasing sequence of positive sets has a positive
pseudo-intersection, and in each positive set `B` there are countably many infinite sets such that
every subset of `B` which meets all of them in infinite sets is positive.

Suppose that every sequential family has an infinite pseudo-intersection. Then every countably
compact perfectly normal space is compact. For if the space is not compact, it contains a sequence
`d` and an increasing sequence of `ω₁` open sets which covers the closure of `d`, while no member
of it does. The closed complements of the open sets are countable intersections of neighbourhoods,
and the traces of these neighbourhoods on `d` form a sequential family. A pseudo-intersection has a
cluster point outside all the open sets.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample

/-- The set `A` meets every member of the family `v` in an infinite set. -/
@[expose] def IsPositive (v : OmegaOne → Set ℕ) (A : Set ℕ) : Prop :=
  ∀ a, (A ∩ v a).Infinite

/-- A family of `ℵ₁` sets of natural numbers whose positive sets are determined by sequences, as
for the traces of the neighbourhoods of closed sets on a countable set. -/
structure IsSequentialFamily (v : OmegaOne → Set ℕ) : Prop where
  univ : IsPositive v univ
  split : ∀ A X, IsPositive v A → IsPositive v (A ∩ X) ∨ IsPositive v (A \ X)
  decreasing : ∀ A : ℕ → Set ℕ, Antitone A → (∀ n, IsPositive v (A n)) →
    ∃ B, IsPositive v B ∧ ∀ n, (B \ A n).Finite
  sequences : ∀ B, IsPositive v B → ∃ E : ℕ → Set ℕ, (∀ i, E i ⊆ B ∧ (E i).Infinite) ∧
    ∀ C ⊆ B, (∀ i, (C ∩ E i).Infinite) → IsPositive v C

/-- Every sequential family has an infinite pseudo-intersection. -/
@[expose] def SequentialFamiliesFilled : Prop :=
  ∀ v, IsSequentialFamily v → ∃ B : Set ℕ, B.Infinite ∧ ∀ a, (B \ v a).Finite

namespace SequentialFamily

variable {X : Type*} [TopologicalSpace X]

/-- The points all of whose neighbourhoods contain infinitely many terms of the sequence `d` with
indices in `A`. -/
private def Lim (d : ℕ → X) (A : Set ℕ) : Set X := {x | ∀ O ∈ 𝓝 x, (A ∩ d ⁻¹' O).Infinite}

private theorem isClosed_lim (d : ℕ → X) (A : Set ℕ) : IsClosed (Lim d A) := by
  refine isClosed_iff_nhds.mpr fun x hx O hO ↦ ?_
  obtain ⟨y, hy, hyA⟩ := hx _ (interior_mem_nhds.mpr hO)
  exact (hyA _ (isOpen_interior.mem_nhds hy)).mono
    (inter_subset_inter_right _ (preimage_mono interior_subset))

private theorem lim_mono (d : ℕ → X) {A B : Set ℕ} (h : A ⊆ B) : Lim d A ⊆ Lim d B :=
  fun _ hx O hO ↦ (hx O hO).mono (inter_subset_inter_left _ h)

private theorem lim_subset_closure (d : ℕ → X) (A : Set ℕ) : Lim d A ⊆ closure (range d) :=
  fun _ hx ↦ mem_closure_iff_nhds.mpr fun O hO ↦
    let ⟨n, _, hn⟩ := (hx O hO).nonempty
    ⟨d n, hn, n, rfl⟩

/-- A sequence of indices going to infinity has a cluster point in the limit set. -/
private theorem exists_lim [CountablyCompactSpace X] (d : ℕ → X) {A : Set ℕ} {φ : ℕ → ℕ}
    (hφ : StrictMono φ) (hA : ∀ n, φ n ∈ A) :
    ∃ x ∈ Lim d A, MapClusterPt x atTop (d ∘ φ) := by
  obtain ⟨x, -, hx⟩ := isClosed_univ.isCountablyCompact.seq_clusterPt (d ∘ φ)
    (Eventually.of_forall fun _ ↦ mem_univ _)
  refine ⟨x, fun O hO ↦ ?_, hx⟩
  have h := Nat.frequently_atTop_iff_infinite.mp (mapClusterPt_iff_frequently.mp hx O hO)
  refine (h.image hφ.injective.injOn).mono ?_
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨hA n, hn⟩

variable {d : ℕ → X} {U : OmegaOne → Set X}

/-- The limit set of `A` is contained in no `U a`. -/
private def Large (U : OmegaOne → Set X) (d : ℕ → X) (A : Set ℕ) : Prop := ∀ a, ¬ Lim d A ⊆ U a

/-- Below a decreasing sequence of large sets there are countably many convergent sequences whose
limits lie together in no `U a`. -/
private theorem exists_sequences [CountablyCompactSpace X] [FirstCountableTopology X]
    (hperf : ∀ s : Set X, IsClosed s → IsGδ s) (hU : ∀ a, IsOpen (U a)) (hm : Monotone U)
    (hd : closure (range d) ⊆ ⋃ a, U a) {A : ℕ → Set ℕ} (hA : Antitone A)
    (hl : ∀ n, Large U d (A n)) : ∃ (e : ℕ → X) (φ : ℕ → ℕ → ℕ), (∀ i, StrictMono (φ i)) ∧
      (∀ i n, φ i n ∈ A n) ∧ (∀ i, Tendsto (d ∘ φ i) atTop (𝓝 (e i))) ∧
      ∀ a, ¬ closure (range e) ⊆ U a := by
  obtain ⟨S, hSE, hSc, hS⟩ := exists_countable hperf hU hm (E := ⋂ n, Lim d (A n))
    ((iInter_subset _ 0).trans ((lim_subset_closure d _).trans hd)) fun a h ↦ by
      have hne := (isClosed_univ (X := X)).isCountablyCompact
      have hcl n : IsClosed (Lim d (A n) \ U a) := (isClosed_lim d _).sdiff (hU a)
      choose x hx hxU using fun n ↦ not_subset.mp (hl n a)
      obtain ⟨z, -, hz⟩ := hne.seq_clusterPt x (Eventually.of_forall fun _ ↦ mem_univ _)
      have hmem n : z ∈ Lim d (A n) \ U a := (hcl n).mem_of_mapClusterPt hz <|
        (eventually_ge_atTop n).mono fun k hk ↦ ⟨lim_mono d (hA hk) (hx k), hxU k⟩
      exact (hmem 0).2 (h (mem_iInter.mpr fun n ↦ (hmem n).1))
  have hne : S.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    rintro rfl
    exact hS ⊥ (by simp)
  obtain ⟨e, rfl⟩ := hSc.exists_eq_range hne
  have h i : ∃ φ : ℕ → ℕ, StrictMono φ ∧ (∀ n, φ n ∈ A n) ∧
      Tendsto (d ∘ φ) atTop (𝓝 (e i)) := by
    obtain ⟨W, hW⟩ := (𝓝 (e i)).exists_antitone_basis
    obtain ⟨φ, hφ, h⟩ := extraction_forall_of_frequently (P := fun n k ↦ k ∈ A n ∩ d ⁻¹' W n)
      fun n ↦ Nat.frequently_atTop_iff_infinite.mpr
        (mem_iInter.mp (hSE ⟨i, rfl⟩) n _ (hW.mem n))
    exact ⟨φ, hφ, fun n ↦ (h n).1, hW.tendsto fun n ↦ (h n).2⟩
  choose φ h1 h2 h3 using h
  exact ⟨e, φ, h1, h2, h3, hS⟩

/-- A set which meets the convergent sequences in infinite sets is large. -/
private theorem large_of_meets {e : ℕ → X} {φ : ℕ → ℕ → ℕ}
    (ht : ∀ i, Tendsto (d ∘ φ i) atTop (𝓝 (e i))) (he : ∀ a, ¬ closure (range e) ⊆ U a)
    {C : Set ℕ} (hC : ∀ i, (φ i ⁻¹' C).Infinite) (hφ : ∀ i, StrictMono (φ i)) :
    Large U d C := fun a h ↦ by
  refine he a ((closure_minimal ?_ (isClosed_lim d C)).trans h)
  rintro _ ⟨i, rfl⟩ O hO
  have h1 : ∃ᶠ n in atTop, φ i n ∈ C ∧ d (φ i n) ∈ O :=
    (Nat.frequently_atTop_iff_infinite.mpr (hC i)).and_eventually (ht i hO)
  refine ((Nat.frequently_atTop_iff_infinite.mp h1).image (hφ i).injective.injOn).mono ?_
  rintro _ ⟨n, hn, rfl⟩
  exact hn

/-- If the positive sets are the large ones, then the family is sequential. -/
private theorem isSequentialFamily [CountablyCompactSpace X] [FirstCountableTopology X]
    (hperf : ∀ s : Set X, IsClosed s → IsGδ s) (hU : ∀ a, IsOpen (U a)) (hm : Monotone U)
    (hd : closure (range d) ⊆ ⋃ a, U a) (h0 : Large U d univ) {v : OmegaOne → Set ℕ}
    (hv : ∀ A, IsPositive v A ↔ Large U d A) : IsSequentialFamily v where
  univ := (hv _).mpr h0
  split A Y h := by
    rw [hv] at h
    by_contra! hn
    simp only [hv, Large, not_forall, not_not] at hn
    obtain ⟨⟨a, ha⟩, b, hb⟩ := hn
    refine h (max a b) fun x hx ↦ ?_
    by_contra hxU
    have h1 : x ∉ Lim d (A ∩ Y) := fun h ↦ hxU (hm (le_max_left a b) (ha h))
    have h2 : x ∉ Lim d (A \ Y) := fun h ↦ hxU (hm (le_max_right a b) (hb h))
    simp only [Lim, mem_ofPred_eq, not_forall, not_infinite] at h1 h2
    obtain ⟨O, hO, h1⟩ := h1
    obtain ⟨O', hO', h2⟩ := h2
    refine hx _ (inter_mem hO hO') ((h1.union h2).subset fun k hk ↦ ?_)
    by_cases hkY : k ∈ Y
    · exact .inl ⟨⟨hk.1, hkY⟩, hk.2.1⟩
    · exact .inr ⟨⟨hk.1, hkY⟩, hk.2.2⟩
  decreasing A hA h := by
    obtain ⟨e, φ, hφ, hφA, ht, he⟩ := exists_sequences hperf hU hm hd hA fun n ↦ (hv _).mp (h n)
    refine ⟨{k | ∃ i n, i ≤ n ∧ φ i n = k}, (hv _).mpr (large_of_meets ht he (fun i ↦ ?_) hφ),
      fun m ↦ ?_⟩
    · exact (Ici_infinite i).mono fun n hn ↦ ⟨i, n, hn, rfl⟩
    · refine (((finite_Iio m).prod (finite_Iio m)).image fun p ↦ φ p.1 p.2).subset ?_
      rintro _ ⟨⟨i, n, hin, rfl⟩, hm'⟩
      have hnm : n < m := not_le.mp fun h ↦ hm' (hA h (hφA i n))
      exact ⟨(i, n), ⟨hin.trans_lt hnm, hnm⟩, rfl⟩
  sequences B h := by
    obtain ⟨e, φ, hφ, hφA, ht, he⟩ := exists_sequences hperf hU hm hd (A := fun _ ↦ B)
      antitone_const fun _ ↦ (hv _).mp h
    refine ⟨fun i ↦ range (φ i), fun i ↦ ⟨?_, infinite_range_of_injective (hφ i).injective⟩,
      fun C _ hC ↦ (hv _).mpr (large_of_meets ht he (fun i ↦ ?_) hφ)⟩
    · rintro _ ⟨n, rfl⟩
      exact hφA i n
    · refine fun hf ↦ hC i ((hf.image (φ i)).subset ?_)
      rintro _ ⟨hk, n, rfl⟩
      exact ⟨n, hk, rfl⟩

end SequentialFamily

open SequentialFamily

/-- **The filling principle and perfectly normal spaces.** If every sequential family has an
infinite pseudo-intersection, then every countably compact perfectly normal space is compact. -/
theorem SequentialFamiliesFilled.compactSpace (hP : SequentialFamiliesFilled) {X : Type*}
    [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] : CompactSpace X := by
  have hperf (s : Set X) (hs : IsClosed s) : IsGδ s := hs.isGδ
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  suffices LindelofSpace X from LindelofSpace.compactSpace
  by_contra hL
  obtain ⟨d, U, hoften, hU, hmU, hd, h0⟩ := exists_separable_obstruction hL
  have hlim : closure (range d) ⊆ Lim d univ := by
    refine closure_minimal ?_ (isClosed_lim d _)
    rintro _ ⟨k, rfl⟩ O hO
    refine (hoften k).mono ?_
    intro l hl
    change d l = d k at hl
    exact ⟨mem_univ _, show d l ∈ O from hl.symm ▸ mem_of_mem_nhds hO⟩
  have h0 : Large U d univ := fun a h ↦ h0 a (hlim.trans h)
  choose W hWo hWa hWK hKW using fun a ↦
    exists_decreasing_neighbourhoods (isClosed_closure.sdiff (hU a))
  obtain ⟨s, hs⟩ : ∃ s : OmegaOne → OmegaOne × ℕ, Function.Surjective s := by
    have : Nonempty (OmegaOne ≃ OmegaOne × ℕ) := by
      rw [← Cardinal.eq, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
        OmegaOne.mk_eq_aleph_one, Cardinal.mk_nat,
        Cardinal.mul_aleph0_eq (Cardinal.aleph0_le_aleph 1)]
    exact ⟨this.some, this.some.surjective⟩
  let v (a : OmegaOne) : Set ℕ := d ⁻¹' W (s a).1 (s a).2
  -- a set almost contained in all neighbourhoods of the set for `a` has a limit there
  have hcluster {A : Set ℕ} {a : OmegaOne} (h : ∀ n, (A ∩ d ⁻¹' W a n).Infinite) :
      ∃ x ∈ Lim d A, x ∈ closure (range d) \ U a := by
    obtain ⟨φ, hφ, h⟩ := extraction_forall_of_frequently
      (P := fun n k ↦ k ∈ A ∩ d ⁻¹' W a n) fun n ↦ Nat.frequently_atTop_iff_infinite.mpr (h n)
    obtain ⟨x, hx, hc⟩ := exists_lim d hφ fun n ↦ (h n).1
    exact ⟨x, hx, hKW a x fun n ↦ isClosed_closure.mem_of_mapClusterPt hc <|
      (eventually_ge_atTop n).mono fun k hk ↦ subset_closure (hWa a hk (h k).2)⟩
  have hv A : IsPositive v A ↔ Large U d A := by
    constructor
    · intro h a hsub
      obtain ⟨x, hx, hxU⟩ := hcluster (A := A) (a := a) fun n ↦ by
        obtain ⟨b, hb⟩ := hs (a, n)
        simpa [v, hb] using h b
      exact hxU.2 (hsub hx)
    · intro h a
      obtain ⟨x, hx, hxU⟩ := not_subset.mp (h (s a).1)
      exact hx _ ((hWo _ _).mem_nhds (hWK _ _ ⟨lim_subset_closure d A hx, hxU⟩))
  obtain ⟨B, hBi, hB⟩ := hP v (isSequentialFamily hperf hU hmU hd h0 hv)
  obtain ⟨φ, hφ, hφB⟩ := extraction_forall_of_frequently (P := fun _ k ↦ k ∈ B)
    fun _ ↦ Nat.frequently_atTop_iff_infinite.mpr hBi
  obtain ⟨x, hx, hc⟩ := exists_lim d hφ hφB
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hd (lim_subset_closure d B hx))
  refine (hKW a x fun n ↦ isClosed_closure.mem_of_mapClusterPt hc ?_).2 ha
  obtain ⟨b, hb⟩ := hs (a, n)
  have hf := hB b
  simp only [v, hb] at hf
  have := hφ.injective.tendsto_cofinite.eventually hf.compl_mem_cofinite
  rw [Nat.cofinite_eq_atTop] at this
  refine this.mono fun k hk ↦ subset_closure ?_
  by_contra hn
  exact hk ⟨hφB k, hn⟩

end TopologyByExample
