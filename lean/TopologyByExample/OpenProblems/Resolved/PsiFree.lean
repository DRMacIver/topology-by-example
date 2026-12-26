/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Theorems.MarkovFree

/-!
# The free topological group on the space of a maximal almost disjoint family

Let `X` be the space of an infinite maximal almost disjoint family of sets of natural numbers. It
is the union of countably many closed discrete subspaces, and the singletons form a network that is
a union of countably many discrete families.

If the identity of a topological group is a `G_δ` point, then a decreasing sequence of symmetric
neighbourhoods `V n` with `V (n + 1) * V (n + 1) ⊆ V n` and trivial intersection exists. The
maximality of the family shows that no such sequence can exist in a topological group with a
continuous injection from `X`. So the points of the free topological group on `X` are not `G_δ`
sets. But the points of a regular `T₁` space with a `σ`-discrete network, and the points of a
countable union of closed metrizable subspaces, are `G_δ` sets.

This refutes TBE-OP-3253 and TBE-OP-3936, from Chapter 7 of *Topological Groups and Related
Structures* by Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace Filter
open scoped Pointwise
open TopologyByExample.OpenProblems TopologyByExample.PsiSpace
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.PsiFree

section Closeness

variable {𝒜 : Set (Set ℕ)} (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜)
  (E : ℕ → PsiSpace 𝒜 → PsiSpace 𝒜 → Prop) (hrefl : ∀ n x, E n x x)
  (hsymm : ∀ n x y, E n x y → E n y x) (htrans : ∀ n x y z, E (n + 1) x y → E (n + 1) y z → E n x z)
  (hnhds : ∀ n x, ∀ᶠ y in 𝓝 x, E n x y)

include hrefl htrans in
private theorem anti {m n : ℕ} (h : m ≤ n) {x y : PsiSpace 𝒜} (hxy : E n x y) : E m x y := by
  induction n, h using Nat.le_induction with
  | base => exact hxy
  | succ n _ ih => exact ih (htrans n x y y hxy (hrefl _ _))

include hnhds in
private theorem finite_far (A : 𝒜) (m : ℕ) : {n ∈ A.val | ¬ E m (point A) (nat n)}.Finite := by
  obtain ⟨F, hF⟩ := mem_nhds_point_iff.1 (hnhds m (point A))
  refine F.finite_toSet.subset fun n hn ↦ ?_
  by_contra hnF
  exact hn.2 (hF (inl_mem_basic_iff.2 ⟨hn.1, hnF⟩))

include h𝒜 hrefl hsymm htrans hnhds in
/-- Some subsequence of a sequence of added points is eventually close to an added point. -/
private theorem step (q : ℕ → 𝒜) (C : Set ℕ) (hC : ∀ k, ((q k).val \ C).Infinite) :
    ∃ (B : 𝒜) (ψ : ℕ → ℕ), StrictMono ψ ∧ (∃ n ∈ B.val, n ∉ C) ∧
      ∀ m, ∀ᶠ k in atTop, E m (point B) (point (q (ψ k))) := by
  have h1 (k : ℕ) : ∃ᶠ n in atTop, n ∈ (q k).val \ C ∧ E k (point (q k)) (nat n) := by
    rw [Nat.frequently_atTop_iff_infinite]
    refine ((hC k).sdiff (finite_far E hnhds (q k) k)).mono fun n hn ↦ ?_
    refine ⟨hn.1, ?_⟩
    by_contra h
    exact hn.2 ⟨hn.1.1, h⟩
  obtain ⟨φ, hφ, h2⟩ := extraction_forall_of_frequently h1
  obtain ⟨B, hB, hinf⟩ := h𝒜.meets_infinite (range φ) (infinite_range_of_injective hφ.injective)
  have h3 : ∃ᶠ k in atTop, φ k ∈ B := by
    rw [Nat.frequently_atTop_iff_infinite]
    refine Infinite.of_image φ (hinf.mono ?_)
    rintro _ ⟨hn, k, rfl⟩
    exact ⟨k, hn, rfl⟩
  obtain ⟨ψ, hψ, h4⟩ := extraction_of_frequently_atTop h3
  refine ⟨⟨B, hB⟩, ψ, hψ, ⟨φ (ψ 0), h4 0, (h2 _).1.2⟩, fun m ↦ ?_⟩
  have h5 : ∀ᶠ k in atTop, E (m + 1) (point ⟨B, hB⟩) (nat (φ (ψ k))) := by
    have := (((finite_far E hnhds ⟨B, hB⟩ (m + 1)).preimage
      (hφ.comp hψ).injective.injOn).compl_mem_cofinite)
    rw [Nat.cofinite_eq_atTop] at this
    filter_upwards [this] with k hk
    by_contra h
    exact hk ⟨h4 k, h⟩
  filter_upwards [h5, eventually_ge_atTop (m + 1)] with k hk hkm
  exact htrans _ _ _ _ hk
    (hsymm _ _ _ (anti E hrefl htrans (hkm.trans (hψ.id_le k)) (h2 (ψ k)).2))

include h𝒜 hrefl hsymm htrans hnhds in
private theorem no_closeness (hi : 𝒜.Infinite) (hsep : ∀ x y, (∀ n, E n x y) → x = y) : False := by
  have := hi.to_subtype
  let q := Infinite.natEmbedding 𝒜
  obtain ⟨A, ψ, hψ, -, hA⟩ := step h𝒜 E hrefl hsymm htrans hnhds q ∅
    fun k ↦ by simpa using h𝒜.infinite_members _ (q k).property
  have hne : ∀ᶠ k in atTop, q (ψ k) ≠ A := by
    have := (finite_singleton A).preimage (q.injective.comp hψ.injective).injOn
    have := this.compl_mem_cofinite
    rwa [Nat.cofinite_eq_atTop] at this
  obtain ⟨N, hN⟩ := eventually_atTop.1 hne
  obtain ⟨B, χ, hχ, ⟨n, hnB, hnA⟩, hB⟩ := step h𝒜 E hrefl hsymm htrans hnhds
    (fun k ↦ q (ψ (k + N))) A.val fun k ↦ by
      have h := hN (k + N) (by omega)
      refine ((h𝒜.infinite_members _ (q (ψ (k + N))).property).sdiff
        (h𝒜.finite_inter (q (ψ (k + N))).property A.property (Subtype.coe_injective.ne h))).mono ?_
      exact fun n hn ↦ ⟨hn.1, fun h ↦ hn.2 ⟨hn.1, h⟩⟩
  have : (point B : PsiSpace 𝒜) = point A := by
    refine hsep _ _ fun m ↦ ?_
    have h1 : Tendsto (fun k ↦ χ k + N) atTop atTop :=
      tendsto_atTop_mono (fun k ↦ Nat.le_add_right _ N) hχ.tendsto_atTop
    obtain ⟨k, h2, h3⟩ := ((hB (m + 1)).and (h1.eventually (hA (m + 1)))).exists
    exact htrans _ _ _ _ h2 (hsymm _ _ _ h3)
  have hBA : B = A := by simpa using this
  exact hnA (hBA ▸ hnB)

end Closeness

section Group

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private theorem exists_closeness (h : IsGδ ({1} : Set G)) :
    ∃ V : ℕ → Set G, (∀ n, V n ∈ 𝓝 1) ∧ (∀ n, (V n)⁻¹ = V n) ∧
      (∀ n, V (n + 1) * V (n + 1) ⊆ V n) ∧ ⋂ n, V n = {1} := by
  obtain ⟨U, hU, hU1⟩ := isGδ_iff_eq_iInter_nat.1 h
  have hU' (n) : U n ∈ 𝓝 (1 : G) :=
    (hU n).mem_nhds (mem_iInter.1 (hU1 ▸ mem_singleton (1 : G)) n)
  have hs (n : ℕ) (W : {W : Set G // W ∈ 𝓝 1}) :
      ∃ W' : {W : Set G // W ∈ 𝓝 1}, W'.val⁻¹ = W'.val ∧ W'.val * W'.val ⊆ W.val ∩ U n := by
    obtain ⟨W', h1, -, h2, h3⟩ := exists_closed_nhds_one_inv_eq_mul_subset
      (inter_mem W.property (hU' n))
    exact ⟨⟨W', h1⟩, h2, h3⟩
  choose s hs1 hs2 using hs
  let V : ℕ → {W : Set G // W ∈ 𝓝 1} := fun n ↦ n.rec (s 0 ⟨univ, univ_mem⟩) fun n W ↦ s n W
  have hV (n) : V (n + 1) = s n (V n) := rfl
  refine ⟨fun n ↦ (V n).val, fun n ↦ (V n).property, fun n ↦ ?_, fun n ↦ ?_, ?_⟩
  · cases n with
    | zero => exact hs1 _ _
    | succ n => exact hs1 _ _
  · exact (hs2 n (V n)).trans inter_subset_left
  · refine Subset.antisymm (fun x hx ↦ ?_)
      (singleton_subset_iff.2 (mem_iInter.2 fun n ↦ mem_of_mem_nhds (V n).property))
    rw [hU1]
    refine mem_iInter.2 fun n ↦ (hs2 n (V n)).trans inter_subset_right ?_
    exact ⟨x, mem_iInter.1 hx (n + 1), 1, mem_of_mem_nhds (V (n + 1)).property, mul_one x⟩

private theorem not_isGδ {𝒜 : Set (Set ℕ)} (hi : 𝒜.Infinite) (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜)
    {f : PsiSpace 𝒜 → G} (hf : Continuous f) (hinj : Injective f) : ¬ IsGδ ({1} : Set G) := by
  intro h
  obtain ⟨V, h1, h2, h3, h4⟩ := exists_closeness h
  refine no_closeness h𝒜 (fun n x y ↦ (f x)⁻¹ * f y ∈ V n) (fun n x ↦ ?_) (fun n x y hxy ↦ ?_)
    (fun n x y z hxy hyz ↦ ?_) (fun n x ↦ ?_) hi fun x y hxy ↦ ?_
  · simpa using mem_of_mem_nhds (h1 n)
  · rw [← h2 n]
    simpa using hxy
  · exact h3 n ⟨_, hxy, _, hyz, by group⟩
  · have : Continuous fun y ↦ (f x)⁻¹ * f y := by fun_prop
    exact this.continuousAt.eventually_mem (by simpa using h1 n)
  · have : (f x)⁻¹ * f y ∈ ⋂ n, V n := mem_iInter.2 hxy
    rw [h4, mem_singleton_iff, inv_mul_eq_one] at this
    exact hinj this

end Group

section Points

variable {Y : Type*} [TopologicalSpace Y]

private theorem isGδ_of_network [RegularSpace Y] [T1Space Y] (h : HasSigmaDiscreteNetwork Y)
    (x : Y) : IsGδ ({x} : Set Y) := by
  obtain ⟨ι, N, hN, hnet⟩ := h
  let B (n : ℕ) : Set Y := ⋃ i : {i // x ∉ closure (N n i)}, N n i
  have hx (n) : x ∉ closure (B n) := by
    obtain ⟨O, hO, hxO, hO'⟩ := hN n x
    rw [mem_closure_iff_nhds]
    push Not
    by_cases h : ∃ i, x ∉ closure (N n i) ∧ (O ∩ N n i).Nonempty
    · obtain ⟨i, hi, hi'⟩ := h
      refine ⟨O ∩ (closure (N n i))ᶜ,
        inter_mem (hO.mem_nhds hxO) (isClosed_closure.isOpen_compl.mem_nhds hi), ?_⟩
      rw [eq_empty_iff_forall_notMem]
      rintro y ⟨⟨hyO, hy⟩, hyB⟩
      obtain ⟨j, hj⟩ := mem_iUnion.1 hyB
      have := hO' i j hi' ⟨y, hyO, hj⟩
      subst this
      exact hy (subset_closure hj)
    · push Not at h
      refine ⟨O, hO.mem_nhds hxO, ?_⟩
      rw [eq_empty_iff_forall_notMem]
      rintro y ⟨hyO, hyB⟩
      obtain ⟨j, hj⟩ := mem_iUnion.1 hyB
      exact (h j j.property).subset ⟨hyO, hj⟩
  have : ({x} : Set Y) = ⋂ n, (closure (B n))ᶜ := by
    refine Subset.antisymm (singleton_subset_iff.2 (mem_iInter.2 hx)) fun y hy ↦ ?_
    by_contra hne
    obtain ⟨W, hW, hWc, hWx⟩ := exists_mem_nhds_isClosed_subset
      (isOpen_compl_singleton.mem_nhds (show y ∈ ({x} : Set Y)ᶜ from hne))
    obtain ⟨M, hM, hyM, hMW⟩ := hnet (interior W) isOpen_interior y (mem_interior_iff_mem_nhds.2 hW)
    obtain ⟨n, i, rfl⟩ := mem_iUnion.1 hM
    refine mem_iInter.1 hy n (subset_closure (mem_iUnion.2 ⟨⟨i, fun h ↦ ?_⟩, hyM⟩))
    exact hWx (closure_minimal (hMW.trans interior_subset) hWc h) rfl
  rw [this]
  exact .iInter_of_isOpen fun n ↦ isClosed_closure.isOpen_compl

private theorem isGδ_of_sigmaClosedMetrizable [T1Space Y] (h : IsSigmaClosedMetrizable Y)
    (x : Y) : IsGδ ({x} : Set Y) := by
  obtain ⟨F, hF, hF'⟩ := h
  have key (n : ℕ) : IsGδ ({x} ∪ (F n)ᶜ) := by
    have := (hF' n).2
    have h1 : IsGδ ((↑) ⁻¹' {x} : Set (F n)) := by
      let := metrizableSpaceMetric (F n)
      exact (isClosed_singleton.preimage continuous_subtypeVal).isGδ
    obtain ⟨O, hO, hO'⟩ := isGδ_iff_eq_iInter_nat.1 h1
    choose P hP hP' using fun m ↦ isOpen_induced_iff.1 (hO m)
    have : {x} ∪ (F n)ᶜ = ⋂ m, (P m ∪ (F n)ᶜ) := by
      rw [← iInter_union]
      ext y
      by_cases hy : y ∈ F n
      · have h2 : (⟨y, hy⟩ : F n) ∈ ((↑) ⁻¹' {x} : Set (F n)) ↔ ∀ m, y ∈ P m := by
          rw [hO', mem_iInter]
          exact forall_congr' fun m ↦ by rw [← hP' m]; rfl
        simpa [hy] using h2
      · simp [hy]
    rw [this]
    exact .iInter_of_isOpen fun m ↦ (hP m).union (hF' n).1.isOpen_compl
  have : ({x} : Set Y) = ⋂ n, ({x} ∪ (F n)ᶜ) := by
    rw [← union_iInter, ← compl_iUnion, hF]
    simp
  rw [this]
  exact .iInter key

end Points

section Space

variable {𝒜 : Set (Set ℕ)}

private theorem hasSigmaDiscreteNetwork : HasSigmaDiscreteNetwork (PsiSpace 𝒜) := by
  refine ⟨fun n ↦ {x : PsiSpace 𝒜 // n.casesOn (x ∈ addedPoints) fun k ↦ x = nat k},
    fun n x ↦ {x.val}, fun n x ↦ ?_, fun U _ x hx ↦ ?_⟩
  · cases n with
    | zero =>
      cases x with
      | nat m =>
        refine ⟨{nat m}, isOpen_singleton_nat m, rfl, ?_⟩
        rintro ⟨i, hi⟩ ⟨j, hj⟩ ⟨y, h1, h2⟩ ⟨z, h3, h4⟩
        simp_all
      | point A =>
        refine ⟨basic A ∅, isOpen_basic A ∅, mem_basic A ∅, ?_⟩
        rintro ⟨_, i, rfl⟩ ⟨_, j, rfl⟩ ⟨y, h1, h2⟩ ⟨z, h3, h4⟩
        obtain rfl := h2
        obtain rfl := h4
        rw [inr_mem_basic_iff] at h1 h3
        simp_all
    | succ k =>
      refine ⟨univ, isOpen_univ, trivial, ?_⟩
      rintro ⟨i, rfl⟩ ⟨j, rfl⟩ - -
      rfl
  · refine ⟨{x}, ?_, rfl, singleton_subset_iff.2 hx⟩
    cases x with
    | nat m => exact mem_iUnion.2 ⟨m + 1, ⟨nat m, rfl⟩, rfl⟩
    | point A => exact mem_iUnion.2 ⟨0, ⟨point A, A, rfl⟩, rfl⟩

private theorem isSigmaClosedMetrizable : IsSigmaClosedMetrizable (PsiSpace 𝒜) := by
  refine ⟨fun n ↦ n.casesOn addedPoints fun k ↦ {nat k}, ?_, fun n ↦ ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | nat m => exact mem_iUnion.2 ⟨m + 1, rfl⟩
    | point A => exact mem_iUnion.2 ⟨0, A, rfl⟩
  · cases n with
    | zero => exact ⟨isClosed_addedPoints, inferInstanceAs (MetrizableSpace addedPoints)⟩
    | succ k => exact ⟨isClosed_singleton, inferInstanceAs (MetrizableSpace ({nat k} : Set _))⟩

private instance : T35Space MADPsiSpace := inferInstance

private theorem isMarkov : IsMarkovFreeTopGroup MADPsiSpace (FreeTopGroup MADPsiSpace)
    FreeTopGroup.ι := by
  obtain ⟨h1, h2, h3, h4⟩ := FreeTopGroup.markov (X := MADPsiSpace)
  exact ⟨h1, h2, h3.isEmbedding, fun H _ _ _ _ f hf ↦ h4 H f hf⟩

private theorem not_isGδ_one : ¬ IsGδ ({1} : Set (FreeTopGroup MADPsiSpace)) :=
  not_isGδ infinite_infiniteMADFamily maximal_infiniteMADFamily
    FreeTopGroup.isClosedEmbedding_ι.continuous FreeTopGroup.isClosedEmbedding_ι.injective

end Space

/-- TBE-OP-3253 is false: the free topological group on the space of an infinite maximal almost
disjoint family has no `σ`-discrete network, but the space has one. -/
public theorem op3253 :
    ¬ ArhangelskiiTkachenkoGroups2.SigmaDiscreteNetworkPreservedByFreeGroup := fun h ↦
  not_isGδ_one (isGδ_of_network (h _ _ _ inferInstance hasSigmaDiscreteNetwork isMarkov) 1)

/-- TBE-OP-3936 is false: the free topological group on the space of an infinite maximal almost
disjoint family is not a countable union of closed metrizable subspaces, but the space is. -/
public theorem op3936 :
    ¬ ArhangelskiiTkachenkoGroups2.SigmaClosedMetrizableFreeGroupSigmaClosedMetrizable := fun h ↦
  not_isGδ_one (isGδ_of_sigmaClosedMetrizable
    (h _ _ _ inferInstance isSigmaClosedMetrizable isMarkov) 1)

end TopologyByExample.OpenProblems.Resolved.PsiFree
