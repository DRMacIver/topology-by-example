/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovClopen
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Analysis.Real.Cardinality

/-!
# The countably supported part of a Katětov extension

Every sequence in the original discrete set clusters, and all its
cluster points have countable neighbourhoods. Keep just the part of
the extension with countable neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.CountableTraces

open KatetovExtension

/-- The isolated points on disjoint infinite columns. -/
abbrev Ground := WithDiscreteTopology (ℝ × ℕ)

/-- The points admitting a countable open neighbourhood. -/
def supported : Set (KatetovExtension Ground) :=
  {y | ∃ U, IsOpen U ∧ y ∈ U ∧ U.Countable}

/-- The subspace of points with countable support. -/
abbrev Space := ↥supported

theorem open_singleton (x : Ground) : IsOpen ({base x} : Set (KatetovExtension Ground)) := by
  simpa only [image_singleton] using embedding.isOpenMap _ (isOpen_discrete ({x} : Set Ground))

/-- The old points all remain in the subspace. -/
def old (x : Ground) : Space :=
  ⟨base x, {base x}, open_singleton x, mem_singleton _, countable_singleton _⟩

theorem old_injective : Injective old :=
  fun _ _ h ↦ base.inj (congrArg Subtype.val h)

theorem nontrivial : Nontrivial Space := old_injective.nontrivial

theorem nonempty : Nonempty Space := Nonempty.map old inferInstance

theorem old_open (x : Ground) : IsOpen ({old x} : Set Space) := by
  have he : Subtype.val ⁻¹' {base x} = ({old x} : Set Space) :=
    Set.ext fun _ ↦ ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  exact he ▸ (open_singleton x).preimage continuous_subtypeVal

theorem old_dense : DenseRange old := by
  intro y
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
  exact KatetovExtension.dense y.val

theorem denseIsolated : DenseIsolatedPoints Space := by
  refine (show Dense (range old) from old_dense).mono ?_
  rintro _ ⟨x, rfl⟩
  exact old_open x

theorem locallyCountable : LocallyCountableSpace Space := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hu, hx, hc⟩ := x.property
  exact ⟨_, (hu.preimage continuous_subtypeVal).mem_nhds hx, hc.preimage Subtype.val_injective⟩

theorem smallDiagonal : SmallDiagonal Space :=
  SmallDiagonal.of_injective continuous_subtypeVal Subtype.val_injective
    KatetovExtension.smallDiagonal

private theorem cluster (u : ℕ → Ground) :
    ∃ y, MapClusterPt y atTop (base ∘ u) := by
  obtain ⟨y, hy⟩ := (FeeblyCompactSpace.of_quasiHClosed quasiHClosed)
    (fun n ↦ {base (u n)}) (fun n ↦ open_singleton _) (fun _ ↦ singleton_nonempty _)
  refine ⟨y, mapClusterPt_iff_frequently.mpr fun V hv ↦ (hy _ hv).mono ?_⟩
  rintro n ⟨_, hx, rfl⟩
  exact hx

theorem trace_range {u : ℕ → Ground} {p : KatetovTrace Ground}
    (h : MapClusterPt (added p) atTop (base ∘ u)) : range u ∈ p.sets := by
  by_contra hn
  have he := p.exterior (isOpen_discrete _) hn
  obtain ⟨n, hx⟩ := (mapClusterPt_iff_frequently.mp h _
    ((open_insert he).mem_nhds (mem_insert _ _))).exists
  have hh : ∀ k, u k ≠ u n := by simpa using hx
  exact hh n rfl

theorem tip_supported {p : KatetovTrace Ground} {A : Set Ground}
    (h : A ∈ p.sets) (ha : A.Countable) : added p ∈ supported :=
  ⟨_, open_insert h, mem_insert _ _, (ha.image _).insert _⟩

theorem tip_of_injection (u : ℕ → Ground) (hi : Injective u) :
    ∃ p : KatetovTrace Ground, range u ∈ p.sets := by
  obtain ⟨x | p, h⟩ := cluster u
  · have hf := mapClusterPt_iff_frequently.mp h _
      ((open_singleton x).mem_nhds (mem_singleton _))
    refine False.elim ((Nat.frequently_atTop_iff_infinite.mp hf) (Set.Subsingleton.finite ?_))
    exact fun i ha j hb ↦ hi (base.inj ((Eq.trans ha) (Eq.symm hb)))
  exact ⟨p, trace_range h⟩

theorem countablyPracompact : CountablyPracompactSpace Space := by
  refine ⟨range old, old_dense, fun u hu ↦ ?_⟩
  choose v hv using hu
  obtain ⟨y, hy⟩ := cluster v
  have hm : y ∈ supported := by
    cases y with
    | base x => exact (old x).property
    | added p => exact tip_supported (trace_range hy) (countable_range _)
  refine ⟨⟨y, hm⟩, IsInducing.subtypeVal.mapClusterPt_iff.mp ?_⟩
  rw [show u = old ∘ v from (funext hv).symm, MapClusterPt, map_map]
  exact hy

end TopologyByExample.CountableTraces
