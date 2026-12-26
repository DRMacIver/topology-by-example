/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.LocallyCompactRegular
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CWFixedCategorySeparation
public import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Topology.Baire.BaireMeasurable
import all TopologyByExample.Theorems.PolishSpacesExclusionsV3

/-!
# Escaping paths obstruct the fixed-point property

Suppose a sequence of closed sets eventually contains every compact
set. A ray whose successive segments avoid the corresponding closed sets
yields a fixed-point-free self-map. The parameter assigned to each point
of the ray is strictly later than every visit of the ray to that point.

In a locally path connected space the ray can be built whenever some
nonempty open set misses the interiors of all the closed sets. At each
stage the path component of the current point in the open set left over
is open, so the next closed set can be avoided too. For locally compact
σ-compact Hausdorff spaces the nested components of the complements
of a compact exhaustion give a stronger compactness conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- No point in a meagre R₁ space can have a compact neighbourhood. -/
theorem nowhereLocallyCompact_of_isMeagre_univ {X : Type*} [TopologicalSpace X] [R1Space X]
    (hm : IsMeagre (univ : Set X)) : NowhereLocallyCompactSpace X := by
  constructor
  intro K hk
  by_contra hn
  have : Nonempty (interior K) := (ne_empty_iff_nonempty.mp hn).to_subtype
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : LocallyCompactSpace (interior K) :=
    (IsOpenEmbedding.inclusion interior_subset
      (isOpen_interior.preimage continuous_subtypeVal)).locallyCompactSpace
  apply not_isMeagre_of_isOpen (isOpen_univ (X := interior K)) univ_nonempty
  exact hm.preimage_of_isOpenMap continuous_subtypeVal isOpen_interior.isOpenMap_subtypeVal

/-- An R₁ space is Baire if its points with compact neighbourhoods are dense. -/
theorem baireSpace_of_dense_compact_nhds {X : Type*} [TopologicalSpace X] [R1Space X]
    (h : Dense {x : X | ∃ K ∈ 𝓝 x, IsCompact K}) : BaireSpace X := by
  refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr fun U hu hne ↦ ?_⟩
  obtain ⟨x, hx, K, hxK, hK⟩ := dense_iff_inter_open.mp h U hu hne
  let V := U ∩ interior K
  have hv : IsOpen V := hu.inter isOpen_interior
  have hs : V ⊆ K := inter_subset_right.trans interior_subset
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : LocallyCompactSpace V :=
    (IsOpenEmbedding.inclusion hs (hv.preimage continuous_subtypeVal)).locallyCompactSpace
  have : Nonempty V := ⟨⟨x, hx, mem_interior_iff_mem_nhds.mpr hxK⟩⟩
  obtain ⟨y, hy⟩ := (dense_iInter_of_isOpen (fun n ↦ (ho n).preimage
    (continuous_subtypeVal (p := (· ∈ V)))) (fun n ↦
      (hd n).preimage hv.isOpenMap_subtypeVal)).nonempty
  exact ⟨y.val, y.property.1, mem_iInter.mpr fun n ↦ mem_iInter.mp hy n⟩

namespace FixedPointProperty

/-- A nonnegative continuous function exceeding the time parameter on
each segment of a concatenated ray precludes a fixed point. -/
theorem not_of_path_majorant {X : Type*} [TopologicalSpace X]
    {x : ℕ → X} (p : ∀ n, Path (x n) (x (n + 1))) {g : X → ℝ} (hg : Continuous g)
    (hg0 : ∀ z, 0 ≤ g z) (hge : ∀ n, ∀ z ∈ range (p n), (n : ℝ) + 1 ≤ g z) :
    ¬ FixedPointProperty X := by
  intro h
  obtain ⟨γ, hγ, hγp⟩ := PolishSpaces.exists_concatenated_ray p
  obtain ⟨z, hz⟩ := h.out (γ ∘ g) (hγ.comp hg)
  have hmem := hγp (g z) (hg0 z)
  change γ (g z) = z at hz
  rw [hz] at hmem
  exact (Nat.lt_floor_add_one (g z)).not_ge (hge _ z hmem)

section EscapingPaths

variable {X : Type*} [TopologicalSpace X] [CompletelyRegularSpace X]
  [CompactlyCoherentSpace X]

/-- Paths making up a ray and avoiding the respective sets of a closed
sequence that eventually contains every compact set preclude the
fixed-point property. -/
theorem not_of_escaping_paths {F : ℕ → Set X} (hc : ∀ n, IsClosed (F n))
    (ha : ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, K ⊆ F n)
    {x : ℕ → X} (p : ∀ n, Path (x n) (x (n + 1))) (hp : ∀ n t, p n t ∉ F n) :
    ¬ FixedPointProperty X := by
  obtain ⟨g, hg, hg0, hge⟩ := exists_continuous_majorant_of_absorbs_compact
    hc ha (fun n ↦ isCompact_range (p n).continuous)
    (fun n ↦ disjoint_left.mpr (by rintro _ hy ⟨t, rfl⟩; exact hp n t hy))
    (w := fun n ↦ (n : ℝ) + 1) (fun n ↦ add_nonneg (Nat.cast_nonneg _) zero_le_one)
  exact not_of_path_majorant p hg hg0 hge

/-- In a locally path connected completely regular k-space with the fixed-point
property, if a sequence of closed sets eventually contains every compact
set then the union of their interiors is dense. -/
theorem dense_iUnion_interior_of_absorbs_compact [LocallyPathConnectedSpace X]
    [FixedPointProperty X] {F : ℕ → Set X} (hc : ∀ n, IsClosed (F n))
    (ha : ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, K ⊆ F n) :
    Dense (⋃ n, interior (F n)) := by
  classical
  refine dense_iff_inter_open.mpr fun U ho hne ↦ ?_
  by_contra hd
  have avoid (n : ℕ) {V : Set X} (hv : IsOpen V) (hvu : V ⊆ U) (hn : V.Nonempty) :
      (V \ F n).Nonempty := by
    by_contra h
    have hs : V ⊆ F n := fun y hy ↦ of_not_not fun h' ↦ h ⟨y, hy, h'⟩
    obtain ⟨y, hy⟩ := hn
    exact hd ⟨y, hvu hy, mem_iUnion.mpr ⟨n, interior_maximal hs hv hy⟩⟩
  let S (n : ℕ) := ↥(U \ F n)
  have step (n : ℕ) (z : S n) : ∃ w : S (n + 1), JoinedIn (U \ F n) z.val w.val := by
    obtain ⟨w, hw, hw'⟩ := avoid (n + 1) ((ho.sdiff (hc n)).pathComponentIn z.val)
      (pathComponentIn_subset.trans sdiff_subset) ⟨_, mem_pathComponentIn_self z.property⟩
    exact ⟨⟨w, (pathComponentIn_subset hw).1, hw'⟩, hw⟩
  choose f hf using step
  obtain ⟨z₀, hz₀⟩ := avoid 0 ho Subset.rfl hne
  let z : ∀ n, S n := Nat.rec (motive := S) ⟨z₀, hz₀⟩ f
  exact not_of_escaping_paths hc ha (x := fun n ↦ (z n).val)
    (fun n ↦ (hf n (z n)).somePath) (fun n t ↦ ((hf n (z n)).somePath_mem t).2) inferInstance

end EscapingPaths

/-- A locally compact, locally path connected, σ-compact Hausdorff space
with the fixed-point property is compact. -/
theorem compactSpace_of_sigmaCompact {X : Type*} [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [LocallyPathConnectedSpace X] [SigmaCompactSpace X]
    [FixedPointProperty X] : CompactSpace X := by
  by_contra hnc
  have : PreconnectedSpace X := PolishSpaces.fixedPointProperty_preconnected
  obtain ⟨x⟩ := PolishSpaces.nonempty_of_fixedPointProperty (X := X)
  let E := CompactExhaustion.choice X
  obtain ⟨m, hm⟩ := E.exists_mem x
  let F (n : ℕ) := E (m + n)
  have hc (n : ℕ) : IsCompact (F n) := E.isCompact _
  have hmono : Monotone F := fun _ _ h ↦ E.subset (Nat.add_le_add_left h m)
  have hi (n : ℕ) : F n ⊆ interior (F (n + 1)) := E.subset_interior_succ (m + n)
  have hn (n : ℕ) : (F n).Nonempty := ⟨x, E.subset (Nat.le_add_right m n) hm⟩
  have ha (K : Set X) (hK : IsCompact K) : ∀ᶠ n in atTop, K ⊆ F n := by
    obtain ⟨k, hk⟩ := E.exists_superset_of_isCompact hK
    filter_upwards [eventually_ge_atTop k] with n hn
    exact hk.trans (E.subset (hn.trans (Nat.le_add_left n m)))
  obtain ⟨U, hu, hsub⟩ :=
    PolishSpaces.exists_nested_unbounded_components hnc F hc hmono hi hn
  choose z hz using fun n ↦ (hu n).2.1.nonempty
  have hj (n : ℕ) : JoinedIn (U n) (z n) (z (n + 1)) :=
    ((hu n).1.isConnected_iff_isPathConnected.mp (hu n).2.1).joinedIn
      _ (hz n) _ (hsub n (hz (n + 1)))
  exact not_of_escaping_paths (fun n ↦ (hc n).isClosed) ha (fun n ↦ (hj n).somePath)
    (fun n t ↦ (hu n).2.2 ((hj n).somePath_mem t)) inferInstance

end FixedPointProperty

end TopologyByExample
