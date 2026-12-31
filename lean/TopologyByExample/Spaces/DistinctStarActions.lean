/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FanOfDistinctStars
public import TopologyByExample.Theorems.InvariantFibreTests
public import TopologyByExample.Theorems.FanHomeomorphisms

/-!
# The compact-open group on the fan of distinct stars

The stars are connected components, and their cardinalities distinguish
them. Fixing the index of every star forces the two remaining points to be
fixed by unique sequential limits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

open OnePoint Cardinal

namespace TopologyByExample.DistinctStarFan

open IsolatedFibres SequentialFan

/-- Compact subsets of the compactified sequential fan are closed. -/
local instance baseKC : KCSpace Base := TailCleanup2MainClosures.onePoint_sequentialFan_kcSpace

/-- Every closure point on the base is the limit of a sequence. -/
local instance baseFrechet : FrechetUrysohnSpace Base :=
  TailCleanup2MainClosures.onePoint_sequentialFan_frechetUrysohnSpace

/-- The KC property applied to singletons. -/
local instance baseT1 : T1Space Base :=
  ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩

/-- Choose one point in each fibre. -/
private noncomputable def sectionMap (i : Base) : Space := mk i (Classical.arbitrary (Fibre i))

private theorem continuous_sectionMap : Continuous sectionMap :=
  continuous_section (fun i ↦ Classical.arbitrary (Fibre i))

/-- Nonempty since it contains the vertex. -/
instance : Nonempty Space := ⟨sectionMap vertex⟩

theorem compact : CompactSpace Space := inferInstance

theorem kc : KCSpace Space := kcSpace singleton_ends

theorem frechet : FrechetUrysohnSpace Space := inferInstance

theorem not_t2 : ¬T2Space Space := by
  intro h
  have hne : sectionMap vertex ≠ sectionMap ∞ :=
    fun he ↦ coe_ne_infty vertex (congrArg base he)
  obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := t2_separation hne
  have hv' := OpcSequentialFan.isOpen_iff.mp (hv.preimage continuous_sectionMap)
  obtain ⟨m, hm⟩ := hv'.1 hq
  have hu' := OpcSequentialFan.isOpen_iff.mp (hu.preimage continuous_sectionMap)
  obtain ⟨n, hn⟩ := (hu'.2 hp m).exists_notMem
  exact disjoint_left.mp hd (by simpa using hn : sectionMap (grid m n) ∈ U) (hm m n le_rfl)

private theorem base_scattered : ScatteredSpace Base := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro A hA
  by_cases h : ∃ m n, grid m n ∈ A
  · obtain ⟨m, n, hn⟩ := h
    exact ⟨_, hn, _, (open_grid m n).mem_nhds rfl, inter_subset_left⟩
  have hs : A ⊆ ({∞, (vertex : Base)} : Set Base) := by
    intro i hi
    induction i using OnePoint.rec with
    | infty => exact Or.inl rfl
    | coe a =>
      rcases eq_vertex_or_exists_pt a with rfl | ⟨m, n, rfl⟩
      · exact Or.inr rfl
      exact (h ⟨m, n, hi⟩).elim
  have hf := (Set.toFinite _).subset hs
  obtain ⟨i, hi⟩ := hA
  refine ⟨i, hi, _, (hf.sdiff (t := {i})).isClosed.isOpen_compl.mem_nhds
    (fun h ↦ h.2 rfl), ?_⟩
  exact fun _ h ↦ Classical.byContradiction fun hn ↦ h.1 ⟨h.2, hn⟩

private theorem same_base (e : Space ≃ₜ Space) {x y : Space} (he : x.base = y.base) :
    (e x).base = (e y).base := by
  have := base_scattered
  obtain ⟨i, a⟩ := x
  obtain ⟨j, b⟩ := y
  change i = j at he
  subst j
  have hp := isPreconnected_range (continuous_base.comp (e.continuous.comp (continuous_mk i)))
  exact hp.subsingleton (mem_range_self a) (mem_range_self b)

private theorem fibre_card (e : Space ≃ₜ Space) (x : Space) :
    #(Fibre x.base) = #(Fibre (e x).base) := by
  have hr : e '' (range (mk x.base : Fibre x.base → Space)) =
      range (mk (e x).base : Fibre (e x).base → Space) := by
    rw [range_mk, range_mk]
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact same_base e (show base z = base x from hz)
    · intro hy
      refine ⟨e.symm y, ?_, e.apply_symm_apply _⟩
      have he := same_base e.symm (show base y = base (e x) from hy)
      rw [e.symm_apply_apply] at he
      exact he
  have hcard := congrArg (fun A : Set Space ↦ #A) hr
  rw [mk_image_eq_of_injOn _ _ e.injective.injOn, mk_range_eq _ (inj_mk _),
    mk_range_eq _ (inj_mk _)] at hcard
  exact hcard

/-- Every homeomorphism fixes the index of every star, then both limits. -/
theorem fixed_base (e : Space ≃ₜ Space) (x : Space) : (e x).base = x.base := by
  have ht (i : Base) (hi : IsOpen ({i} : Set Base)) (y : Space) (hy : y.base = i) :
      (e y).base = i := by
    induction i using OnePoint.rec with
    | infty =>
      obtain ⟨m, hm⟩ := (OpcSequentialFan.isOpen_iff.mp hi).1 rfl
      exact (coe_ne_infty _ (hm m 0 le_rfl)).elim
    | coe a =>
      rcases eq_vertex_or_exists_pt a with rfl | ⟨m, n, rfl⟩
      · obtain ⟨n, hn⟩ := ((OpcSequentialFan.isOpen_iff.mp hi).2 rfl 0).exists_notMem
        have hne : (pt 0 n : Base) ≠ (vertex : Base) := fun h ↦
          pt_ne_vertex _ _ (OnePoint.coe_injective h)
        exact (hn hne).elim
      · apply index_of_card
        change y.base = grid m n at hy
        rw [← hy]
        exact fibre_card e y
  obtain ⟨u, hu, h⟩ := mem_closure_iff_seq_limit.mp (OpcSequentialFan.denseIsolatedPoints x.base)
  have he : (base ∘ e ∘ sectionMap) ∘ u = u :=
    funext fun n ↦ ht (u n) (hu n) _ rfl
  have hm := ((continuous_base.comp (e.continuous.comp continuous_sectionMap)).tendsto
    x.base).comp h
  rw [he] at hm
  have : UniqueSequentialLimitsSpace Base := uniqueSequentialLimitsSpace_of_kcSpace
  exact (same_base e (show x.base = (sectionMap x.base).base from rfl)).trans
    (UniqueSequentialLimitsSpace.eq_of_tendsto hm h)

/-- Compact-open composition and inversion are continuous. -/
theorem group : CompactOpenHomeoGroup Space :=
  IsolatedFibres.compactOpenHomeoGroup singleton_ends fixed_base

end TopologyByExample.DistinctStarFan
