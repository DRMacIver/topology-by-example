/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Tactic
import Mathlib.Topology.Separation.Regular

/-!
# Homeomorphism groups of locally connected rim-compact spaces

We show that the homeomorphism group of a space `X` is a topological group in the compact-open
topology if homeomorphisms which are close to the identity in this topology, and their inverses, map
a small neighbourhood of a point into a given neighbourhood of the point.

The second condition can be verified with compact boundaries. Suppose that a compact set `C`
separates the space into two open sets `G` and `G'`, and that `N` is a connected neighbourhood of a
point of `G` whose closure does not meet `C`. If `h` is close to the identity, then `N` does not
meet `h(C)`, and so `N` is contained in `h(G)`.

As an application, the homeomorphism group of a locally connected Hausdorff space `X` is a
topological group in the compact-open topology if every point of `X` has a neighbourhood base of
open sets with compact boundaries. For locally compact spaces this is due to R. Arens.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Squeeze

/-- The neighbourhoods of the identity in the compact-open topology. -/
@[expose] public def idNhds (X : Type*) [TopologicalSpace X] : Filter (X ≃ₜ X) :=
  @nhds (X ≃ₜ X) (compactOpenHomeoTopology X) (Homeomorph.refl X)

variable {X : Type*} [TopologicalSpace X]

/-- Homeomorphisms close to the identity map a compact set into a given neighbourhood. -/
public theorem eventually_mapsTo {K U : Set X} (hK : IsCompact K) (hU : IsOpen U) (h : K ⊆ U) :
    ∀ᶠ h : X ≃ₜ X in idNhds X, MapsTo h K U := by
  let t : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hc : Continuous fun h : X ≃ₜ X ↦ h.toContinuousMap := continuous_induced_dom
  exact ((ContinuousMap.isOpen_setOfPred_mapsTo hK hU).preimage hc).mem_nhds
    (show MapsTo (Homeomorph.refl X) K U from h)

/-- If a compact set separates the space, then the inverses of homeomorphisms close to the identity
map a connected set on one side of it into this side. -/
public theorem eventually_symm_mapsTo {G G' C N : Set X} {x : X} (hG : IsOpen G)
    (hG' : IsOpen G') (hd : Disjoint G G') (hC : IsCompact C)
    (hcov : ∀ y, y ∈ G ∨ y ∈ G' ∨ y ∈ C) (hx : x ∈ G) (hN : N ∈ 𝓝 x) (hNc : IsPreconnected N)
    (hNC : Disjoint (closure N) C) : ∀ᶠ h : X ≃ₜ X in idNhds X, MapsTo h.symm N G := by
  filter_upwards [eventually_mapsTo hC isClosed_closure.isOpen_compl
      (disjoint_left.1 hNC.symm), eventually_mapsTo (isCompact_singleton (x := x))
      (isOpen_interior (s := N)) (singleton_subset_iff.2 (mem_interior_iff_mem_nhds.2 hN))]
    with h h1 h2
  refine hNc.subset_left_of_subset_union (hG.preimage h.symm.continuous)
    (hG'.preimage h.symm.continuous) (hd.preimage h.symm) (fun y hy ↦ ?_) ⟨h x, ?_, ?_⟩
  · rcases hcov (h.symm y) with h3 | h3 | h3
    · exact .inl h3
    · exact .inr h3
    · refine absurd (subset_closure hy) ?_
      have h4 := h1 h3
      rwa [h.apply_symm_apply] at h4
  · exact interior_subset (h2 rfl)
  · change h.symm (h x) ∈ G
    rwa [h.symm_apply_apply]

/-- Local control of the inverses gives control on compact sets. -/
public theorem eventually_symm_of_local {K T : Set X} (hK : IsCompact K)
    (h : ∀ y ∈ K, ∃ N ∈ 𝓝 y, ∀ᶠ h : X ≃ₜ X in idNhds X, MapsTo h.symm N T) :
    ∀ᶠ h : X ≃ₜ X in idNhds X, MapsTo h.symm K T := by
  refine hK.induction_on (p := fun S ↦ ∀ᶠ h : X ≃ₜ X in idNhds X, MapsTo h.symm S T)
    (.of_forall fun h ↦ mapsTo_empty _ _) (fun S S' hS h' ↦ h'.mono fun h h1 ↦ h1.mono_left hS)
    (fun S S' h1 h2 ↦ (h1.and h2).mono fun h h3 ↦ h3.1.union h3.2) fun y hy ↦ ?_
  obtain ⟨N, hN, h1⟩ := h y hy
  exact ⟨N, mem_nhdsWithin_of_mem_nhds hN, h1⟩

theorem exists_open {K U : Set X} (hK : IsCompact K)
    (h : ∀ y ∈ K, ∃ N ∈ 𝓝 y, ∀ᶠ h : X ≃ₜ X in idNhds X, MapsTo h N U) :
    ∃ W, IsOpen W ∧ K ⊆ W ∧ ∀ᶠ h : X ≃ₜ X in idNhds X, MapsTo h W U := by
  refine hK.induction_on (p := fun S ↦ ∃ W, IsOpen W ∧ S ⊆ W ∧
      ∀ᶠ h : X ≃ₜ X in idNhds X, MapsTo h W U)
    ⟨∅, isOpen_empty, subset_rfl, .of_forall fun h ↦ mapsTo_empty _ _⟩ ?_ ?_ fun y hy ↦ ?_
  · rintro S S' hS ⟨W, h1, h2, h3⟩
    exact ⟨W, h1, hS.trans h2, h3⟩
  · rintro S S' ⟨W, h1, h2, h3⟩ ⟨W', h4, h5, h6⟩
    exact ⟨W ∪ W', h1.union h4, union_subset_union h2 h5,
      (h3.and h6).mono fun h h7 ↦ h7.1.union h7.2⟩
  · obtain ⟨N, hN, h1⟩ := h y hy
    exact ⟨interior N, mem_nhdsWithin_of_mem_nhds (interior_mem_nhds.2 hN), interior N,
      isOpen_interior, subset_rfl, h1.mono fun h h2 ↦ h2.mono_left interior_subset⟩

/-- The homeomorphism group is a topological group if homeomorphisms close to the identity and their
inverses map small neighbourhoods into given neighbourhoods. -/
public theorem compactOpenHomeoGroup_of_control
    (hE : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ W ∈ 𝓝 x, ∀ᶠ h : X ≃ₜ X in idNhds X, MapsTo h W U)
    (hI : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ W ∈ 𝓝 x, ∀ᶠ h : X ≃ₜ X in idNhds X, MapsTo h.symm W U) : CompactOpenHomeoGroup X := by
  let t : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hc : Continuous fun h : X ≃ₜ X ↦ h.toContinuousMap := continuous_induced_dom
  have ht (g : X ≃ₜ X) : Tendsto (fun g' : X ≃ₜ X ↦ g'.trans g.symm) (𝓝 g) (idNhds X) := by
    have h1 : Continuous fun g' : X ≃ₜ X ↦ g'.trans g.symm := continuous_induced_rng.2
      ((ContinuousMap.continuous_postcomp g.symm.toContinuousMap).comp hc)
    have h2 := h1.tendsto g
    rwa [show g.trans g.symm = Homeomorph.refl X from Homeomorph.ext g.symm_apply_apply] at h2
  refine ⟨continuous_induced_rng.2 ?_, continuous_induced_rng.2 ?_⟩
  · refine ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_
    refine isOpen_iff_mem_nhds.2 fun ⟨f, g⟩ hfg ↦ ?_
    obtain ⟨W, hW, hKW, h1⟩ := exists_open (hK.image f.continuous)
      (U := g ⁻¹' U) fun y hy ↦ hE y _ (hU.preimage g.continuous) (by
        obtain ⟨x, hx, rfl⟩ := hy
        exact hfg hx)
    have h2 : ∀ᶠ f' : X ≃ₜ X in 𝓝 f, MapsTo f' K W :=
      ((ContinuousMap.isOpen_setOfPred_mapsTo hK hW).preimage hc).mem_nhds
        (image_subset_iff.1 hKW)
    refine mem_of_superset (prod_mem_nhds h2 ((ht g).eventually h1)) ?_
    rintro ⟨f', g'⟩ ⟨h3, h4⟩ x hx
    have h5 : g (g.symm (g' (f' x))) ∈ U := h4 (h3 hx)
    rwa [g.apply_symm_apply] at h5
  · refine ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_
    refine isOpen_iff_mem_nhds.2 fun f hf ↦ ?_
    have h1 := eventually_symm_of_local (T := U) (hK.image f.symm.continuous) fun y hy ↦
      hI y U hU (by
        obtain ⟨x, hx, rfl⟩ := hy
        exact hf hx)
    refine ((ht f).eventually h1).mono fun f' h2 x hx ↦ ?_
    have h3 : f'.symm (f (f.symm x)) ∈ U := h2 ⟨x, hx, rfl⟩
    rwa [f.apply_symm_apply] at h3

section RimCompact

variable [T2Space X]

/-- The inverses of homeomorphisms close to the identity map a small neighbourhood of a point into a
given compact neighbourhood. -/
public theorem exists_symm_of_isCompact [LocallyConnectedSpace X] {x : X} {K : Set X}
    (hK : IsCompact K) (hx : K ∈ 𝓝 x) : ∃ W ∈ 𝓝 x, ∀ᶠ h : X ≃ₜ X in idNhds X,
      MapsTo h.symm W K := by
  have hxK := mem_interior_iff_mem_nhds.2 hx
  have h1 : closure (interior K) ⊆ K := closure_minimal interior_subset hK.isClosed
  have hC : IsCompact (frontier (interior K)) :=
    hK.of_isClosed_subset isClosed_frontier (sdiff_subset.trans h1)
  obtain ⟨V, V', hV, hV', hxV, hCV, hd⟩ := SeparatedNhds.of_isCompact_isCompact
    (isCompact_singleton (x := x)) hC
    (disjoint_singleton_left.2 fun h ↦ h.2 (by rwa [interior_interior]))
  have hN : connectedComponentIn V x ∈ 𝓝 x :=
    hV.connectedComponentIn.mem_nhds (mem_connectedComponentIn (hxV rfl))
  have hdN : Disjoint (closure (connectedComponentIn V x)) (frontier (interior K)) :=
    ((hd.mono_left (connectedComponentIn_subset V x)).closure_left hV').mono_right hCV
  have hcov (y : X) : y ∈ interior K ∨ y ∈ (closure (interior K))ᶜ ∨
      y ∈ frontier (interior K) := by
    by_cases h3 : y ∈ interior K
    · exact .inl h3
    by_cases h4 : y ∈ closure (interior K)
    · exact .inr (.inr ⟨h4, fun h ↦ h3 (interior_subset h)⟩)
    · exact .inr (.inl h4)
  exact ⟨_, hN, (eventually_symm_mapsTo isOpen_interior isClosed_closure.isOpen_compl
    (disjoint_compl_right.mono_left subset_closure) hC hcov hxK hN
    isPreconnected_connectedComponentIn hdN).mono fun h h2 ↦ h2.mono_right interior_subset⟩

theorem regularSpace (hrim : ∀ x : X, ∀ U ∈ 𝓝 x,
    ∃ G, IsOpen G ∧ x ∈ G ∧ G ⊆ U ∧ IsCompact (frontier G)) : RegularSpace X := by
  refine .of_exists_mem_nhds_isClosed_subset fun x U hU ↦ ?_
  obtain ⟨G, hG, hxG, hGU, hc⟩ := hrim x U hU
  obtain ⟨V, V', hV, hV', hxV, hGV', hd⟩ := SeparatedNhds.of_isCompact_isCompact
    (isCompact_singleton (x := x)) hc
    (disjoint_singleton_left.2 fun h ↦ h.2 (hG.interior_eq.symm ▸ hxG))
  refine ⟨closure (V ∩ G), mem_of_superset ((hV.inter hG).mem_nhds ⟨hxV rfl, hxG⟩)
    subset_closure, isClosed_closure, fun y hy ↦ hGU ?_⟩
  by_contra hyG
  have h1 : y ∈ frontier G := ⟨closure_mono inter_subset_right hy, fun h ↦ hyG (interior_subset h)⟩
  exact disjoint_left.1 (hd.closure_left hV') (closure_mono inter_subset_left hy) (hGV' h1)

variable [LocallyConnectedSpace X]

theorem exists_connected (hrim : ∀ x : X, ∀ U ∈ 𝓝 x,
    ∃ G, IsOpen G ∧ x ∈ G ∧ G ⊆ U ∧ IsCompact (frontier G)) {x : X} {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ G, IsOpen G ∧ x ∈ G ∧ closure G ⊆ U ∧ IsPreconnected G ∧ IsCompact (frontier G) := by
  have := regularSpace hrim
  obtain ⟨C, hC, hCc, hCU⟩ := exists_mem_nhds_isClosed_subset hU
  obtain ⟨G, hG, hxG, hGC, hc⟩ := hrim x C hC
  have h0 : IsOpen (connectedComponentIn G x) := hG.connectedComponentIn
  have hsub : connectedComponentIn G x ⊆ G := connectedComponentIn_subset G x
  refine ⟨connectedComponentIn G x, h0, mem_connectedComponentIn hxG,
    (closure_minimal (hsub.trans hGC) hCc).trans hCU, isPreconnected_connectedComponentIn,
    hc.of_isClosed_subset isClosed_frontier fun y hy ↦ ⟨closure_mono hsub hy.1, fun hyG ↦ ?_⟩⟩
  rw [hG.interior_eq] at hyG
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.1 hy.1 _ hG.connectedComponentIn
    (mem_connectedComponentIn hyG)
  have h1 : connectedComponentIn G x = connectedComponentIn G y :=
    (connectedComponentIn_eq hz').trans (connectedComponentIn_eq hz).symm
  refine hy.2 ?_
  rw [h0.interior_eq, h1]
  exact mem_connectedComponentIn hyG

/-- The homeomorphism group of a locally connected Hausdorff space is a topological group in the
compact-open topology if every point has a base of open neighbourhoods with compact boundaries. -/
public theorem compactOpenHomeoGroup_of_rimCompact (hrim : ∀ x : X, ∀ U ∈ 𝓝 x,
    ∃ G, IsOpen G ∧ x ∈ G ∧ G ⊆ U ∧ IsCompact (frontier G)) : CompactOpenHomeoGroup X := by
  have hcov (G : Set X) (y : X) : y ∈ G ∨ y ∈ (closure G)ᶜ ∨ y ∈ frontier G := by
    by_cases h1 : y ∈ G
    · exact .inl h1
    by_cases h2 : y ∈ closure G
    · exact .inr (.inr ⟨h2, fun h ↦ h1 (interior_subset h)⟩)
    · exact .inr (.inl h2)
  have hdis (G : Set X) : Disjoint G (closure G)ᶜ :=
    disjoint_compl_right.mono_left subset_closure
  refine compactOpenHomeoGroup_of_control (fun x U hU hx ↦ ?_) fun x U hU hx ↦ ?_
  · obtain ⟨V, hV, hxV, hVU, -, hVc⟩ := exists_connected hrim (hU.mem_nhds hx)
    obtain ⟨G, hG, hxG, hGV, hGp, hGc⟩ := exists_connected hrim (hV.mem_nhds hxV)
    have h1 : ∀ᶠ h : X ≃ₜ X in idNhds X, MapsTo h.symm (frontier V) (closure G)ᶜ := by
      refine eventually_symm_of_local hVc fun y hy ↦ ?_
      have hyG : y ∉ closure G := fun h ↦ hy.2 (hV.interior_eq.symm ▸ hGV h)
      obtain ⟨N, hN, hyN, hNG, hNp, -⟩ := exists_connected hrim
        (isClosed_frontier.isOpen_compl.mem_nhds fun h : y ∈ frontier G ↦ hyG h.1)
      refine ⟨N, hN.mem_nhds hyN, eventually_symm_mapsTo isClosed_closure.isOpen_compl hG
        (hdis G).symm hGc (fun z ↦ ?_) hyG (hN.mem_nhds hyN) hNp (disjoint_left.2 hNG)⟩
      rcases hcov G z with h | h | h
      · exact .inr (.inl h)
      · exact .inl h
      · exact .inr (.inr h)
    refine ⟨G, hG.mem_nhds hxG, ?_⟩
    filter_upwards [h1, eventually_mapsTo (isCompact_singleton (x := x)) hV
      (singleton_subset_iff.2 hxV)] with h h2 h3
    refine image_subset_iff.1 (Subset.trans ?_ (subset_closure.trans hVU))
    refine (hGp.image h h.continuous.continuousOn).subset_left_of_subset_union hV
      isClosed_closure.isOpen_compl (hdis V) ?_ ⟨h x, ⟨x, hxG, rfl⟩, h3 rfl⟩
    rintro _ ⟨y, hy, rfl⟩
    rcases hcov V (h y) with h4 | h4 | h4
    · exact .inl h4
    · exact .inr h4
    · refine absurd (subset_closure hy) ?_
      have h5 := h2 h4
      rwa [h.symm_apply_apply] at h5
  · obtain ⟨G, hG, hxG, hGU, -, hGc⟩ := exists_connected hrim (hU.mem_nhds hx)
    obtain ⟨N, hN, hxN, hNG, hNp, -⟩ := exists_connected hrim
      (isClosed_frontier.isOpen_compl.mem_nhds fun h : x ∈ frontier G ↦
        h.2 (hG.interior_eq.symm ▸ hxG))
    refine ⟨N, hN.mem_nhds hxN, ?_⟩
    filter_upwards [eventually_symm_mapsTo hG isClosed_closure.isOpen_compl (hdis G) hGc
      (hcov G) hxG (hN.mem_nhds hxN) hNp (disjoint_left.2 hNG)] with h h1
    exact h1.mono_right (subset_closure.trans hGU)

end RimCompact

end TopologyByExample.OpenProblems.Resolved.Squeeze
