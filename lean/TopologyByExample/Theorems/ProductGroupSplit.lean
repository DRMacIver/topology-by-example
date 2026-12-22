/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProductGroup
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import all TopologyByExample.Theorems.CountableActionsProduct
import all TopologyByExample.Theorems.CountableActionsSplit

/-!
# Splitting over a hyperconnected factor with totally disconnected orbits

A homeomorphism permutes the hyperconnected fibres over the Hausdorff
factor. Each point of a fibre therefore traces a continuous map from the
connected parameter space to a single orbit. If the orbits are totally
disconnected, this map is constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups.ProductAction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product homeomorphism acts coordinatewise if the first factor is
hyperconnected with totally disconnected orbits and the second is
connected Hausdorff. -/
theorem splits_of_totallyDisconnected_orbits [Nonempty X] [PreirreducibleSpace X]
    [ConnectedSpace Y] [T2Space Y]
    (h : ∀ x : X, IsTotallyDisconnected {z | ∃ e : X ≃ₜ X, e x = z})
    (e : X × Y ≃ₜ X × Y) :
    ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), e = f.prodCongr g := by
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b⟩ := (inferInstance : Nonempty Y)
  let f := HyperconnectedProduct.first e a
  refine ⟨f b, HyperconnectedProduct.second e a, Homeomorph.ext ?_⟩
  rintro ⟨x, y⟩
  have hc : Continuous (fun t ↦ f t x) :=
    continuous_fst.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
  have hs : (range (fun t ↦ f t x)).Subsingleton := by
    apply h x _ _ (isPreconnected_range hc)
    rintro _ ⟨t, rfl⟩
    exact ⟨f t, rfl⟩
  exact Prod.ext (hs (mem_range_self y) (mem_range_self b))
    (HyperconnectedProduct.snd_eq e x a y)

/-- The extra point of a closed extension is fixed, and the other
homeomorphism orbits lie in the embedded copy of the original space. -/
theorem closedExtension_totallyDisconnected_orbits
    (h : ∀ x : X, IsTotallyDisconnected {z | ∃ e : X ≃ₜ X, e x = z})
    (x : ClosedExtension X) :
    IsTotallyDisconnected {z | ∃ e : ClosedExtension X ≃ₜ ClosedExtension X, e x = z} := by
  intro t ht ht'
  cases x with
  | point =>
    apply (show ({ClosedExtension.point} : Set (ClosedExtension X)).Subsingleton from
      subsingleton_singleton).anti
    intro z hz
    obtain ⟨e, rfl⟩ := ht hz
    exact closedExtension_fixes_point e
  | coe x =>
    apply (ClosedExtension.isEmbedding_some.isTotallyDisconnected_image.mpr (h x)) t _ ht'
    intro z hz
    obtain ⟨e, rfl⟩ := ht hz
    refine ⟨closedExtensionHomeoEquiv e x, ⟨closedExtensionHomeoEquiv e, rfl⟩, ?_⟩
    exact congrArg (fun k : ClosedExtension X ≃ₜ ClosedExtension X ↦ k (ClosedExtension.some x))
      (closedExtensionHomeoEquiv.symm_apply_apply e)

section Regular

variable [ConnectedSpace Y] [T2Space Y] [RegularSpace Y]
  [CompactOpenHomeoGroup X] [CompactOpenHomeoGroup Y]

/-- For a hyperconnected space with totally disconnected orbits, taking
the product with a connected regular Hausdorff space preserves the
compact-open group property shared by the two factors. -/
theorem compactOpen_of_totallyDisconnected_orbits [Nonempty X] [PreirreducibleSpace X]
    (h : ∀ x : X, IsTotallyDisconnected {z | ∃ e : X ≃ₜ X, e x = z}) :
    CompactOpenHomeoGroup (X × Y) :=
  compactOpen_of_split (splits_of_totallyDisconnected_orbits h)

/-- The closed extension of a space with totally disconnected orbits
may serve as the hyperconnected factor. -/
theorem closedExtension_compactOpen_of_orbits
    (h : ∀ x : X, IsTotallyDisconnected {z | ∃ e : X ≃ₜ X, e x = z}) :
    CompactOpenHomeoGroup (ClosedExtension X × Y) := by
  have : CompactOpenHomeoGroup (ClosedExtension X) :=
    closedExtension_compactOpenHomeoGroup_iff.mpr inferInstance
  exact compactOpen_of_totallyDisconnected_orbits (closedExtension_totallyDisconnected_orbits h)

/-- Closed extensions of totally disconnected spaces have totally
disconnected orbits. -/
theorem closedExtension_compactOpen_of_totallyDisconnected [TotallyDisconnectedSpace X] :
    CompactOpenHomeoGroup (ClosedExtension X × Y) :=
  closedExtension_compactOpen_of_orbits fun _ ↦ isTotallyDisconnected_of_totallyDisconnectedSpace _

/-- A T₀ Alexandrov factor also forces coordinatewise actions after
taking its closed extension. -/
theorem closedExtension_compactOpen_of_alexandrov [AlexandrovDiscrete X] [T0Space X] :
    CompactOpenHomeoGroup (ClosedExtension X × Y) := by
  have : CompactOpenHomeoGroup (ClosedExtension X) :=
    closedExtension_compactOpenHomeoGroup_iff.mpr inferInstance
  exact compactOpen_of_split SplitProduct.alexandrov_splits

end Regular

/-- Multiplying a closed extension by a connected compact Hausdorff
space preserves the compact-open group property if the original space
is totally disconnected or T₀ Alexandrov. -/
theorem closedExtension_compactOpen_of_compact [CompactOpenHomeoGroup X]
    [PreconnectedSpace Y] [CompactSpace Y] [T2Space Y]
    (h : TotallyDisconnectedSpace X ∨ (T0Space X ∧ AlexandrovDiscrete X)) :
    CompactOpenHomeoGroup (ClosedExtension X × Y) := by
  cases isEmpty_or_nonempty Y with
  | inl => exact discrete_compactOpenHomeoGroup
  | inr hne =>
    have : ConnectedSpace Y := ⟨hne⟩
    have : CompactOpenHomeoGroup Y := compact_t2_compactOpenHomeoGroup
    rcases h with ht | ⟨ht, ha⟩
    · exact closedExtension_compactOpen_of_totallyDisconnected
    · exact closedExtension_compactOpen_of_alexandrov

end TopologyByExample.HomeoGroups.ProductAction
