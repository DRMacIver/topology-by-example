/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Sequences
public import TopologyByExample.Spaces.CubeBeta.Layers.Limits
public import TopologyByExample.Spaces.CubeBeta.Layers.Structure
public import TopologyByExample.Spaces.CubeBeta.Layers.Profile
public import TopologyByExample.Spaces.CubeBeta.Layers.OrbitBounds
public import TopologyByExample.Spaces.CubeBeta.Layers.Pieces
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.Disconnectedness

/-!
# A coherent pseudoradial space with infinitely many orbits under CH

Use the clopen coordinates indexed by subsets of the naturals and all
countably infinite domains. The compact upper space is βℕ itself.
Coherence and the orbit count are unconditional.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Coherence of the compact fibre construction

An ultrafilter carried by a compact subset of the core either contains
a single level, where it has a unique limit, or contains the top and
full points at arbitrarily high levels as a tail. In the latter case
a limit of the total assignments specializes to each other limit of the
ultrafilter. This property survives the addition of private leaves in
the form needed for coherence.
-/

section

open Set Filter Topology Function

namespace Core

open Piece

variable {P : Setup} {K : Set (Core P)} {f : Ultrafilter (Core P)}

private theorem high (hs : P.style = .fiber) {x : Core P} (hx : f.toFilter ≤ 𝓝 x)
    (h : ∀ n, row P n ∉ f) (k : ℤ) : {y | Above k y} ∈ f := by
  cases x with
  | tip t => exact hx ((above_open k).mem_nhds (x := tip t) trivial)
  | node n p =>
    have ht : trim P n (k + 1) ∈ f := hx ((trim_open hs n (k + 1)).mem_nhds
      (x := node n p) (Or.inl rfl))
    refine mem_of_superset (inter_mem ht (Ultrafilter.compl_mem_iff_notMem.mpr (h n))) ?_
    rintro (⟨m, q⟩ | t) ⟨hm, hn⟩
    · have : k + 1 ≤ m := Or.resolve_left hm (by rintro rfl; exact hn (mem_range_self q))
      exact show k < m by omega
    trivial

private theorem full_domains (hs : P.style = .fiber) (hk : IsCompact K)
    (hf : K ∈ f) {x : Core P} (hx : f.toFilter ≤ 𝓝 x) (h : ∀ n, row P n ∉ f) :
    {y : Core P | y.piece.dom = univ} ∈ f := by
  obtain ⟨k, hb⟩ := (finite_jointLevels hs hk).bddAbove
  refine mem_of_superset (inter_mem hf (high hs hx h k)) ?_
  rintro (⟨m, q⟩ | t) ⟨hm, hn⟩
  · exact q.valid.resolve_left fun hq ↦ (show k < m from hn).not_ge (hb ⟨q, hm, hq⟩)
  rfl

private theorem upper_limit (hs : P.style = .fiber) {v : Core P → P.T}
    (hv : ∀ y, y.piece ≤ full (v y)) {t : P.T} (ht : (f.map v).toFilter ≤ 𝓝 t)
    {x : Core P} (hx : f.toFilter ≤ 𝓝 x) : tip t ⤳ x := by
  have hp : x.piece ≤ full t := by
    apply compatible_full.mp
    rintro ⟨b, hb, _, hn⟩
    have hm : cyl x.piece {b} ∈ f :=
      hx ((cyl_open _ _).mem_nhds (x := x) (match_self (by simpa)))
    have hu : band (full t) {b} ∈ f.map v :=
      ht ((band_open _ _).mem_nhds (match_full t {b}))
    obtain ⟨y, hy, hw⟩ := Filter.nonempty_of_mem (inter_mem hm (Ultrafilter.mem_map.mp hu))
    have he := (Match.up hy (hv y)).symm.trans hw
    exact hn (he b (Finset.mem_singleton_self _)).2.2
  cases x with
  | tip u =>
    rw [full_injective (full_maximal (show full u ≤ full t from hp))]
  | node n p =>
    exact specializes_iff_forall_open.mpr fun U ho h' ↦ (rules ho).fiber hs n p h' t hp

theorem common_limit (hs : P.style = .fiber) : CommonLimit (Core P) := by
  intro K hk f hf
  obtain ⟨x, _, hx⟩ := hk.ultrafilter_le_nhds' f hf
  by_cases h : ∃ n, row P n ∈ f
  · obtain ⟨n, hn⟩ := h
    exact ⟨x, hx, fun y hy ↦ (unique_row_limit hs hn hx hy) ▸ specializes_rfl⟩
  push Not at h
  have := P.compact hs
  choose v hv using fun y : Core P ↦ y.piece.choose_full
  obtain ⟨t, _, ht⟩ := isCompact_univ.ultrafilter_le_nhds' (f.map v) univ_mem
  refine ⟨tip t, le_nhds_iff.mpr ?_, fun _ hy ↦ upper_limit hs hv ht hy⟩
  intro U hu ho
  obtain ⟨F, k, hh⟩ := tip_tail ho hu
  have hm : band (full t) F ∈ f.map v := ht ((band_open _ _).mem_nhds (match_full t F))
  filter_upwards [full_domains hs hk hf hx h, high hs hx h (k - 1), Ultrafilter.mem_map.mp hm]
    with y hd ha hy
  have he := hh _ hy
  have hv' := eq_full (p := y.piece) hd (hv y)
  cases y with
  | tip u => exact (congrArg tip (full_injective hv')).symm ▸ he.1
  | node m q =>
    have : k - 1 < m := ha
    rw [show q = full (v (node m q)) from hv']
    exact he.2 m (by omega)

end Core

theorem coherent {P : Setup} (hs : P.style = .fiber) : CoherentSpace (Space P) :=
  Leaves.coherent (Core.common_limit hs)

end

/-! ## Orbit counts for invariant subspaces and the fibre construction

In the fibre case the upper subspace consists of precisely the nonisolated
points with nonclosed singletons. Consequently its orbits bound the number
of ambient orbits from below. We apply this to the Stone–Čech compactification
of the natural numbers.
-/

section

open Filter Set Topology Function Cardinal

open Piece Core Leaves

variable {P : Setup}

theorem top_intrinsic (hs : P.style = .fiber) (x : Space P) :
    x ∈ range (fun t : P.T ↦ (old (tip t) : Space P)) ↔ ¬IsOpen {x} ∧ ¬IsClosed {x} := by
  constructor
  · rintro ⟨t, rfl⟩
    refine ⟨fun h ↦ added_open.mpr h _ rfl, fun h ↦ ?_⟩
    have ht : tip t ⤳ node 0 (full t) :=
      specializes_iff_forall_open.mpr fun U ho hu ↦ (rules ho).fiber hs _ _ hu t le_rfl
    have he : (old (node 0 (full t)) : Space P) = old (tip t) :=
      (ht.map old_embedding.continuous).mem_closed h rfl
    cases he
  rintro ⟨ho, hc⟩
  cases x with
  | hub => exact (ho open_hub).elim
  | leaf r i => exact (ho (open_leaf r i)).elim
  | old y =>
    cases y with
    | tip t => exact mem_range_self _
    | node n p =>
      have h := (old_embedding (R := joints P)).isClosedMap _ (node_closed hs n p)
      exact (hc (by simpa using h)).elim

theorem fiber_orbit_bound (hs : P.style = .fiber) : #(Orbits P.T) ≤ #(Orbits (Space P)) := by
  apply orbit_bound top_embedding
  intro e x
  rw [top_intrinsic hs x, top_intrinsic hs (e x), iso_invariant e x]
  have hc : IsClosed {x} ↔ IsClosed {e x} := by
    constructor
    · intro h
      simpa using e.isClosedMap _ h
    intro h
    simpa using e.symm.isClosedMap _ h
  rw [hc]

end

section

open Filter Set Topology Function Cardinal

open TopologicalSpace

/-- The countably infinite domains on an infinite set. -/
def infiniteDomains (B : Type) [Infinite B] : Domains B where
  family := {D | D.Countable ∧ D.Infinite}
  small _ hd := hd.1
  extend D hd := by
    obtain ⟨A, _, hc, hi⟩ := (infinite_univ (α := B)).exists_subset_countable_infinite
    exact ⟨D ∪ A, ⟨hd.union hc, hi.mono subset_union_right⟩, subset_union_left⟩
  union_mem _ ha he _ h := by
    obtain ⟨D, hd⟩ := he
    exact ⟨ha.sUnion fun _ hx ↦ (h hx).1, (h hd).2.mono (subset_sUnion_of_mem hd)⟩

/-- The standard clopens of βℕ. -/
def basic (A : Set ℕ) : Clopens (Ultrafilter ℕ) :=
  ⟨{t | A ∈ t}, ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩

theorem basic_embedding : IsEmbedding (code basic) :=
  embedding_code fun t u h ↦ by ext A; exact h A

/-- The parameters for the coherent example. -/
def coherentSetup : Setup where
  B := Set ℕ
  size := by rw [mk_set, mk_nat, two_power_aleph0]
  d := infiniteDomains _
  T := range (code basic)
  still u t hu := by
    have := StoneCechNaturals.extremallyDisconnected
    have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
    let e := basic_embedding.toHomeomorph.symm
    have h := (e.continuous.tendsto t).comp hu
    exact (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ h).mono fun _ he ↦
      e.injective he
  style := .fiber
  compact _ := basic_embedding.toHomeomorph.compactSpace

/-- The coherent example, with βℕ as its upper part. -/
abbrev CoherentExample := Space coherentSetup

theorem coherent_orbits : 𝔠 < #(Orbits CoherentExample) :=
  beta_orbits.trans_le ((orbit_bound basic_embedding.toHomeomorph.isEmbedding
    (fun e y ↦ iff_of_true (basic_embedding.toHomeomorph.surjective y)
      (basic_embedding.toHomeomorph.surjective (e y)))).trans
    (fiber_orbit_bound (P := coherentSetup) rfl))

theorem coherent_example (hch : Cardinal.continuum.{0} = aleph 1) :
    Profile CoherentExample ∧ CoherentSpace CoherentExample ∧
      ¬FinitelyManyOrbitsSpace CoherentExample := by
  refine ⟨profile hch ⟨_, basic_embedding.toHomeomorph.isEmbedding⟩, coherent rfl, fun h ↦ ?_⟩
  have : Finite (Orbits CoherentExample) := h.out
  exact coherent_orbits.not_ge (mk_le_aleph0.trans aleph0_le_continuum)

theorem coherent_pseudo_iff :
    RadialMore.Pseudo CoherentExample ↔ Cardinal.continuum.{0} = aleph 1 :=
  pseudo_iff_ch (P := coherentSetup) (basic_embedding.toHomeomorph (pure 0))

end

end TopologyByExample.CubeBeta.Layers
