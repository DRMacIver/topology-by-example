/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InductiveCompactaDiscreteLimits
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# A family of `2 ^ 𝔠` spaces whose proper subproducts are countably compact

Take a family of `2 ^ 𝔠` pairwise Rudin–Keisler incomparable weak P-points `u i` on the natural
numbers and one of the indices, `o`. For a free ultrafilter `p` let `B p` be the set of the limits
along `p` of the sequences in `βℕ` whose terms have pairwise disjoint clopen neighbourhoods. The
space of the index `o` is the union of `ℕ` and all `B (u i)` with `i ≠ o`; the space of another
index `i` is the complement of `B (u i)` in `βℕ`. These spaces have only the points of `ℕ` in
common, so the diagonal sequence of `ℕ` has no cluster point in the product. If the index `i` is
left out, every sequence in the product of the other spaces has a subsequence which converges along
`u i`. This settles a problem of W. W. Comfort (TBE-OP-0961): `2 ^ 𝔠` is the optimal number of
factors in the theorem that a product is countably compact if all its subproducts of at most
`2 ^ 𝔠` factors are.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.IncomparablePoints

/-- A sequence in `βℕ` has a constant subsequence, or one whose terms have pairwise disjoint clopen
neighbourhoods. -/
theorem exists_subsequence (t : ℕ → Ultrafilter ℕ) : ∃ φ : ℕ → ℕ, Function.Injective φ ∧
    ((∃ c, ∀ n, t (φ n) = c) ∨ ∃ O : ℕ → Set ℕ, (∀ n, O n ∈ t (φ n)) ∧
      Pairwise fun m n ↦ Disjoint (O m) (O n)) := by
  classical
  rcases (range t).finite_or_infinite with hf | hi
  · have h1 : ∃ c, (t ⁻¹' {c}).Infinite := by
      by_contra! h
      have h2 : (⋃ c ∈ range t, t ⁻¹' {c}).Finite := hf.biUnion fun c _ ↦ h c
      refine Set.infinite_univ (h2.subset fun n _ ↦ mem_iUnion₂.2 ⟨t n, mem_range_self n, rfl⟩)
    obtain ⟨c, hc⟩ := h1
    let e := hc.natEmbedding
    exact ⟨fun n ↦ (e n).val, fun m n h ↦ e.injective (Subtype.ext h),
      Or.inl ⟨c, fun n ↦ (e n).property⟩⟩
  · have : Infinite (range t) := hi.to_subtype
    obtain ⟨f, hf⟩ := exists_topology_isEmbedding_nat (range t)
    choose φ hφ using fun n ↦ (f n).property
    have hZ (n : ℕ) : ∃ Z ∈ t (φ n), ∀ k, Z ∈ t (φ k) → k = n := by
      obtain ⟨V, hV, hVn⟩ := hf.isInducing.isOpen_iff.1 (isOpen_discrete ({n} : Set ℕ))
      obtain ⟨V', hV', rfl⟩ := isOpen_induced_iff.1 hV
      have hn : (f n).val ∈ V' := by
        have : n ∈ f ⁻¹' (Subtype.val ⁻¹' V') := hVn ▸ rfl
        exact this
      obtain ⟨_, ⟨Z, rfl⟩, hnZ, hZV⟩ :=
        ultrafilterBasis_is_basis.exists_subset_of_mem_open hn hV'
      refine ⟨Z, (hφ n).symm ▸ hnZ, fun k hk ↦ ?_⟩
      have h1 : k ∈ f ⁻¹' (Subtype.val ⁻¹' V') := hZV ((hφ k) ▸ hk)
      rw [hVn] at h1
      exact h1
    choose Z hZ hZn using hZ
    refine ⟨φ, fun m n h ↦ (hZn m n (h ▸ hZ m)).symm, Or.inr
      ⟨fun n ↦ Z n ∩ ⋂ k ∈ Finset.range n, (Z k)ᶜ, fun n ↦ ?_, ?_⟩⟩
    · exact inter_mem (hZ n) ((biInter_finset_mem _).2 fun k hk ↦
        Ultrafilter.compl_mem_iff_notMem.2 fun h ↦ (Finset.mem_range.1 hk).ne (hZn k n h).symm)
    · have key {m n : ℕ} (hmn : m < n) : Disjoint (Z m ∩ ⋂ k ∈ Finset.range m, (Z k)ᶜ)
          (Z n ∩ ⋂ k ∈ Finset.range n, (Z k)ᶜ) :=
        disjoint_left.2 fun a ha ha' ↦ mem_iInter₂.1 ha'.2 m (Finset.mem_range.2 hmn) ha.1
      intro m n hmn
      rcases lt_or_gt_of_ne hmn with h | h
      · exact key h
      · exact (key h).symm

/-- The points of the space of the index `i`. -/
@[expose] def factor {I : Type} [DecidableEq I] (u : I → Ultrafilter ℕ) (o i : I) :
    Set (Ultrafilter ℕ) :=
  if i = o then range pure ∪ ⋃ j ∈ ({o}ᶜ : Set I), discreteLimits (u j)
  else (discreteLimits (u i))ᶜ

variable {I : Type} [DecidableEq I] {u : I → Ultrafilter ℕ} {o : I}

theorem factor_self : factor u o o = range pure ∪ ⋃ j ∈ ({o}ᶜ : Set I), discreteLimits (u j) :=
  ite_eq_left rfl

theorem factor_of_ne {i : I} (h : i ≠ o) : factor u o i = (discreteLimits (u i))ᶜ := ite_eq_right h

theorem pure_mem_factor (hu : ∀ i, (u i : Filter ℕ) ≤ cofinite) (i : I) (n : ℕ) :
    pure n ∈ factor u o i := by
  by_cases h : i = o
  · rw [h, factor_self]
    exact Or.inl (mem_range_self n)
  · rw [factor_of_ne h]
    exact pure_notMem_discreteLimits (hu i) n

/-- The full product is not countably compact. -/
theorem not_countablyCompactSpace_factor (hu : ∀ i, (u i : Filter ℕ) ≤ cofinite) :
    ¬ CountablyCompactSpace (∀ i, factor u o i) := by
  intro hc
  obtain ⟨y, -, hy⟩ := isCountablyCompact_iff_seq_clusterPt.1 hc.isCountablyCompact_univ
    (fun n i ↦ ⟨pure n, pure_mem_factor hu i n⟩) (by simp)
  obtain ⟨q, hq, hqy⟩ := mapClusterPt_iff_ultrafilter.1 hy
  have h1 (i : I) : q ∈ factor u o i := by
    have h3 : Continuous fun z : ∀ i, factor u o i ↦ (z i).val :=
      continuous_subtypeVal.comp (continuous_apply i)
    have h2 : q = (y i).val := tendsto_nhds_unique (Ultrafilter.tendsto_pure_self q)
      ((h3.tendsto y).comp hqy)
    exact h2 ▸ (y i).property
  have h2 := h1 o
  rw [factor_self] at h2
  rcases h2 with ⟨n, rfl⟩ | h2
  · exact lt_irrefl n (Ultrafilter.mem_pure.1 (hq (Ioi_mem_atTop n)))
  · obtain ⟨j, hj, hqj⟩ := mem_iUnion₂.1 h2
    have h3 := h1 j
    rw [factor_of_ne hj] at h3
    exact h3 hqj

/-- A proper subproduct is countably compact. -/
theorem countablyCompactSpace_factor (hu : ∀ i, (u i : Filter ℕ) ≤ cofinite ∧ WeakP (u i))
    (hinc : ∀ i j, i ≠ j → ∀ f : ℕ → ℕ, (u i).map f ≠ u j) {J : Set I} (hJ : J ≠ Set.univ) :
    CountablyCompactSpace (∀ i : J, factor u o i.val) := by
  obtain ⟨a, ha⟩ := (ne_univ_iff_exists_notMem J).1 hJ
  refine ⟨isCountablyCompact_iff_seq_clusterPt.2 fun t _ ↦ ?_⟩
  -- a subsequence which is good for the index `o`
  obtain ⟨φ, hφ, hφo⟩ : ∃ φ : ℕ → ℕ, Function.Injective φ ∧ ∀ (ho : o ∈ J) (x : Ultrafilter ℕ),
      Tendsto (fun n ↦ (t (φ n) ⟨o, ho⟩).val) (u a) (𝓝 x) → x ∈ factor u o o := by
    by_cases ho : o ∈ J
    · obtain ⟨φ, hφ, h⟩ := exists_subsequence fun n ↦ (t n ⟨o, ho⟩).val
      refine ⟨φ, hφ, fun _ x hx ↦ ?_⟩
      rcases h with ⟨c, hc⟩ | ⟨O, hO, hdis⟩
      · have h1 : x = c := tendsto_nhds_unique hx (by simp only [hc, tendsto_const_nhds])
        rw [h1, ← hc 0]
        exact (t (φ 0) ⟨o, ho⟩).property
      · rw [factor_self]
        have hao : a ≠ o := fun h ↦ ha (h ▸ ho)
        exact Or.inr (mem_iUnion₂.2 ⟨a, hao, _, O, hx, hO, hdis⟩)
    · exact ⟨id, Function.injective_id, fun h ↦ (ho h).elim⟩
  have hlim (i : J) : ∃ x : factor u o i.val, Tendsto (fun n ↦ t (φ n) i) (u a) (𝓝 x) := by
    obtain ⟨x, -, hx⟩ := isCompact_univ.ultrafilter_le_nhds
      ((u a).map fun n ↦ (t (φ n) i).val) (by simp)
    have hx' : Tendsto (fun n ↦ (t (φ n) i).val) (u a) (𝓝 x) := hx
    suffices h : x ∈ factor u o i.val from ⟨⟨x, h⟩, tendsto_subtype_rng.2 hx'⟩
    obtain ⟨i, hi⟩ := i
    by_cases hio : i = o
    · subst hio
      exact hφo hi x hx'
    · have hia : a ≠ i := fun h ↦ ha (h ▸ hi)
      rw [factor_of_ne hio]
      refine fun hxi ↦ not_eventually_ne (hu i).2 (hinc a i hia) hxi hx' ?_
      refine Eventually.of_forall fun n h ↦ ?_
      have h1 : (t (φ n) ⟨i, hi⟩).val ∈ (discreteLimits (u i))ᶜ :=
        (factor_of_ne (u := u) hio).subset (t (φ n) ⟨i, hi⟩).property
      exact h1 (h ▸ hxi)
  choose x hx using hlim
  refine ⟨x, trivial, mapClusterPt_iff_ultrafilter.2 ⟨(u a).map φ, ?_, ?_⟩⟩
  · rw [← Nat.cofinite_eq_atTop]
    exact (map_mono (hu a).1).trans hφ.tendsto_cofinite
  · exact tendsto_pi_nhds.2 hx

/-- **TBE-OP-0961.** There is a family of `2 ^ 𝔠` Tychonoff spaces all of whose proper subproducts
are countably compact while the product is not. -/
theorem op0961 : PearlTopologyProceedings1.PearlC07CountablyCompactProductOptimalTestCard := by
  classical
  obtain ⟨u, hu, hinc⟩ := exists_family
  let o : LinkedFilters.Stage → Bool := fun _ ↦ false
  refine ⟨LinkedFilters.Stage → Bool, fun i ↦ factor u o i, fun i ↦ inferInstance, ?_,
    fun i ↦ inferInstance, fun J hJ ↦ countablyCompactSpace_factor hu hinc hJ,
    not_countablyCompactSpace_factor fun i ↦ (hu i).1⟩
  rw [← power_def, mk_bool, BernsteinRecursion.cardinal_index]

end TopologyByExample.OpenProblems.Resolved.IncomparablePoints

end
