/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompactLimits
public import TopologyByExample.Theorems.VectorQuotient
public import TopologyByExample.Theorems.OrbitIntersections
import all TopologyByExample.Theorems.OrbitIntersections

/-!
# Compact witnesses for ultrafilters in finite dimension

An ultrafilter has only finitely many limits in the Kolmogorov quotient
of a finite-dimensional R₀ space. Local compactness lets us remove the
unwanted limits while retaining a compact member of the ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace SeparationQuotient

namespace TopologyByExample.Alpha.CapturesLimits

variable {X : Type*} [TopologicalSpace X]

/-- A bound on covering dimension bounds simultaneous filter limits in a T₁ space. -/
theorem finite_limits [T1Space X] [FiniteDimensionalSpace X]
    (f : Filter X) [f.NeBot] : {y | f ≤ 𝓝 y}.Finite := by
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  by_contra h
  change {y | f ≤ 𝓝 y}.Infinite at h
  let e := h.natEmbedding {y | f ≤ 𝓝 y}
  let z (i : Fin (n + 2)) := (e i.val).val
  have hz : Function.Injective z := Subtype.val_injective.comp
    (e.injective.comp Fin.val_injective)
  obtain ⟨V, ho, hm, hne⟩ := OrbitIntersections.dimension hn z hz
  have hi : (⋂ i, V i) ∈ f := iInter_mem.mpr fun i ↦
    (show f ≤ 𝓝 (z i) from (e i.val).property) ((ho i).mem_nhds (hm i))
  obtain ⟨y, hy⟩ := Filter.nonempty_of_mem hi
  exact hne ⟨y, mem_iInter.mp hy⟩

/-- In finite dimension a compact neighbourhood can exclude every limit
distinguishable from the prescribed one. -/
theorem isolate [R0Space X] [FiniteDimensionalSpace X] [LocallyCompactSpace X]
    (x : X) (p : Filter X) [p.NeBot] :
    ∃ K ∈ 𝓝 x, IsCompact K ∧ ∀ y ∈ K, p ≤ 𝓝 y → Inseparable y x := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have := KolmogorovQuotient.finiteDimensional_iff.mpr (inferInstance : FiniteDimensionalSpace X)
  let f := Filter.map mk (p : Filter X)
  let D := {y | f ≤ 𝓝 y} \ {mk x}
  have hd : IsOpen Dᶜ := ((finite_limits f).sdiff (t := {mk x})).isClosed.isOpen_compl
  have ho := hd.preimage (continuous_mk (X := X))
  obtain ⟨K, hm, hs, hk⟩ := LocallyCompactSpace.local_compact_nhds x _
    (ho.mem_nhds (show mk x ∉ D from fun h ↦ h.2 rfl))
  refine ⟨K, hm, hk, fun y hy h ↦ ?_⟩
  have hmy : f ≤ 𝓝 (mk y) := (Filter.map_mono h).trans continuous_mk.continuousAt
  have he : mk y = mk x := by_contra fun hne ↦ hs hy ⟨hmy, hne⟩
  exact mk_eq_mk.mp he

/-- The constant sequence of isolating compact neighbourhoods suffices. -/
theorem of_dimension [R0Space X] [FiniteDimensionalSpace X] [LocallyCompactSpace X] :
    CapturesLimits X := by
  apply of_single
  intro x p hp
  obtain ⟨K, hm, hk, hl⟩ := isolate x p.toFilter
  exact ⟨K, hp hm, hk, fun y hy h ↦ (hl y hy h).specializes⟩

end TopologyByExample.Alpha.CapturesLimits
