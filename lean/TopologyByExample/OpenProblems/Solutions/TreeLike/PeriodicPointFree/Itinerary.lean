/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Constructions

/-!
# Itinerary spaces

For a self-map `g` of a space `Z` and an observable `o : Z → K`, the itinerary of a point `z` is
the sequence `t ↦ o (g^[t] z)` in `ℕ → K`. Itineraries intertwine `g` with the shift
(`itin_comp`), and the itinerary map is continuous when `g` and `o` are (`continuous_itin`).
The itinerary space `ItinSpace g o` is the closure of the set of itineraries; it is invariant
under the shift (`shift_mapsTo`), and it is compact, Hausdorff, metrizable or totally
disconnected whenever `K` is.
On it we get the restricted shift `itinShift` and the itinerary map `itinMap : C(Z, ItinSpace g o)`
with `itinShift ∘ itinMap = itinMap ∘ g` (`itinShift_comp_itinMap`). For metrizable `K`, points
of the itinerary space are exactly the limits of sequences of itineraries
(`mem_ItinSpace_iff_seq`), and convergence is coordinatewise (`tendsto_seq_iff`); for
coordinates in a discrete space this means each coordinate is eventually constant
(`tendsto_seq_iff_eventually_eq`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.TreeLike.PeriodicPointFree

open Filter Topology

variable {Z K : Type*} [TopologicalSpace K]

/-- The itinerary of `z`: the observations `o (g^[t] z)` along the orbit of `z`. -/
def itin (g : Z → Z) (o : Z → K) (z : Z) : ℕ → K := fun t ↦ o (g^[t] z)

/-- The itinerary map is continuous when the map and the observable are. -/
theorem continuous_itin [TopologicalSpace Z] {g : Z → Z} {o : Z → K}
    (hg : Continuous g) (ho : Continuous o) :
    Continuous (itin g o) :=
  continuous_pi fun t ↦ ho.comp (hg.iterate t)

/-- The (one-sided) shift on sequences. -/
def shiftMap : C(ℕ → K, ℕ → K) where
  toFun κ t := κ (t + 1)
  continuous_toFun := continuous_pi fun t ↦ continuous_apply (t + 1)

@[simp] lemma shiftMap_apply (κ : ℕ → K) (t : ℕ) : shiftMap κ t = κ (t + 1) := rfl

/-- Itineraries intertwine the map with the shift. -/
theorem itin_comp (g : Z → Z) (o : Z → K) (z : Z) :
    itin g o (g z) = shiftMap (itin g o z) := by
  funext t
  simp [itin, Function.iterate_succ_apply]

/-- The itinerary space: the closure of the set of all itineraries. -/
def ItinSpace (g : Z → Z) (o : Z → K) : Set (ℕ → K) := closure (Set.range (itin g o))

/-- Itineraries lie in the itinerary space. -/
lemma itin_mem_ItinSpace (g : Z → Z) (o : Z → K) (z : Z) : itin g o z ∈ ItinSpace g o :=
  subset_closure (Set.mem_range_self z)

/-- The itinerary space is closed. -/
lemma isClosed_ItinSpace (g : Z → Z) (o : Z → K) : IsClosed (ItinSpace g o) :=
  isClosed_closure

/-- The shift maps the itinerary space into itself. -/
theorem shift_mapsTo (g : Z → Z) (o : Z → K) :
    Set.MapsTo shiftMap (ItinSpace g o) (ItinSpace g o) := by
  refine Set.MapsTo.closure ?_ shiftMap.continuous
  rintro _ ⟨z, rfl⟩
  rw [← itin_comp]
  exact Set.mem_range_self _

/-- The shift restricted to the itinerary space. -/
def itinShift (g : Z → Z) (o : Z → K) : C(ItinSpace g o, ItinSpace g o) where
  toFun κ := ⟨shiftMap κ.val, shift_mapsTo g o κ.property⟩
  continuous_toFun := (shiftMap.continuous.comp continuous_subtypeVal).subtype_mk _

@[simp] lemma itinShift_val (g : Z → Z) (o : Z → K) (κ : ItinSpace g o) :
    (itinShift g o κ).val = shiftMap κ.val := rfl

/-- The itinerary map, into the itinerary space. -/
def itinMap [TopologicalSpace Z] {g : Z → Z} {o : Z → K}
    (hg : Continuous g) (ho : Continuous o) :
    C(Z, ItinSpace g o) where
  toFun z := ⟨itin g o z, itin_mem_ItinSpace g o z⟩
  continuous_toFun := (continuous_itin hg ho).subtype_mk _

@[simp] lemma itinMap_val [TopologicalSpace Z] {g : Z → Z} {o : Z → K}
    (hg : Continuous g) (ho : Continuous o)
    (z : Z) : (itinMap hg ho z).val = itin g o z := rfl

/-- The restricted shift and the itinerary map intertwine `g`. -/
theorem itinShift_comp_itinMap [TopologicalSpace Z] {g : Z → Z} {o : Z → K}
    (hg : Continuous g) (ho : Continuous o)
    (z : Z) : itinShift g o (itinMap hg ho z) = itinMap hg ho (g z) :=
  Subtype.ext (itin_comp g o z).symm

/-- The itinerary map has dense range. -/
lemma denseRange_itinMap [TopologicalSpace Z] {g : Z → Z} {o : Z → K}
    (hg : Continuous g) (ho : Continuous o) :
    DenseRange (itinMap hg ho) := by
  rw [DenseRange, Subtype.dense_iff, ← Set.range_comp]
  exact subset_rfl

instance [CompactSpace K] (g : Z → Z) (o : Z → K) : CompactSpace (ItinSpace g o) :=
  isCompact_iff_compactSpace.mp (isClosed_ItinSpace g o).isCompact

instance [T2Space K] (g : Z → Z) (o : Z → K) : T2Space (ItinSpace g o) := inferInstance

/-- A countable power of a metrizable space is metrizable. -/
theorem metrizableSpace_nat_pi [TopologicalSpace.MetrizableSpace K] :
    TopologicalSpace.MetrizableSpace (ℕ → K) := by
  let := TopologicalSpace.metrizableSpaceMetric K
  let := PiCountable.metricSpace (F := fun _ : ℕ ↦ K)
  infer_instance

instance [TopologicalSpace.MetrizableSpace K] (g : Z → Z) (o : Z → K) :
    TopologicalSpace.MetrizableSpace (ItinSpace g o) :=
  have := metrizableSpace_nat_pi (K := K)
  inferInstance

/-- Convergence of sequences of sequences is coordinatewise. -/
theorem tendsto_seq_iff {ι : Type*} {l : Filter ι} {κs : ι → ℕ → K} {κ : ℕ → K} :
    Tendsto κs l (𝓝 κ) ↔ ∀ t, Tendsto (fun i ↦ κs i t) l (𝓝 (κ t)) :=
  tendsto_pi_nhds

/-- In a discrete coordinate space, convergence means each coordinate is eventually constant. -/
theorem tendsto_seq_iff_eventually_eq [DiscreteTopology K] {ι : Type*} {l : Filter ι}
    {κs : ι → ℕ → K} {κ : ℕ → K} :
    Tendsto κs l (𝓝 κ) ↔ ∀ t, ∀ᶠ i in l, κs i t = κ t := by
  simp [tendsto_pi_nhds, nhds_discrete, tendsto_pure]

instance [TotallyDisconnectedSpace K] (g : Z → Z) (o : Z → K) :
    TotallyDisconnectedSpace (ItinSpace g o) := inferInstance

/-- Convergence in `Bool` means eventual equality. -/
theorem tendsto_bool_iff {ι : Type*} {l : Filter ι} {f : ι → Bool} {b : Bool} :
    Tendsto f l (𝓝 b) ↔ ∀ᶠ i in l, f i = b := by
  simp [nhds_discrete, tendsto_pure]

/-- If sequences with values in `E × Bool` converge, then each `Bool` coordinate is eventually
equal to that of the limit. -/
theorem eventually_snd_eq_of_tendsto {E : Type*} [TopologicalSpace E] {ι : Type*}
    {l : Filter ι} {κs : ι → ℕ → E × Bool} {κ : ℕ → E × Bool} (h : Tendsto κs l (𝓝 κ))
    (t : ℕ) : ∀ᶠ i in l, (κs i t).snd = (κ t).snd :=
  tendsto_bool_iff.mp ((continuous_snd.tendsto _).comp (tendsto_pi_nhds.mp h t))

/-- For metrizable `K`, the points of the itinerary space are the limits of sequences of
itineraries. -/
theorem mem_ItinSpace_iff_seq [TopologicalSpace.MetrizableSpace K] {g : Z → Z} {o : Z → K}
    {κ : ℕ → K} :
    κ ∈ ItinSpace g o ↔ ∃ z : ℕ → Z, Tendsto (fun i ↦ itin g o (z i)) atTop (𝓝 κ) := by
  rw [ItinSpace, mem_closure_iff_seq_limit]
  constructor
  · rintro ⟨x, hx, hlim⟩
    choose z hz using hx
    exact ⟨z, by simpa [hz] using hlim⟩
  · rintro ⟨z, hz⟩
    exact ⟨_, fun i ↦ Set.mem_range_self (z i), hz⟩

end TopologyByExample.TreeLike.PeriodicPointFree
