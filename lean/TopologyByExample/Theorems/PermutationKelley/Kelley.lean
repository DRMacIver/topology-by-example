/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PermutationKelley.Partition
public import TopologyByExample.Theorems.PermutationKelley.Threads

/-!
# The property of Kelley from a finite invariant partition

This is the varying-map argument of Robbie A. Beane, *Inverse limits of permutation
maps*, Theorem 4.20 (2008), formulated with Vietoris neighborhoods. It is enough for
each map to permute a common finite marked set and to be piecewise monotone between
marked points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

attribute [local instance] TopologicalSpace.vietoris

/-- The property of Kelley, formulated for the Vietoris topology on all subsets.
For any open family containing a subcontinuum, the union of the subcontinua in the
family is a neighborhood of that subcontinuum. -/
def HasKelleyProperty (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ K : Set X, IsCompact K → IsConnected K → ∀ 𝒰 : Set (Set X), IsOpen 𝒰 → K ∈ 𝒰 →
    ∃ V : Set X, IsOpen V ∧ K ⊆ V ∧ ∀ y ∈ V,
      ∃ L : Set X, L ∈ 𝒰 ∧ IsCompact L ∧ IsConnected L ∧ y ∈ L

namespace PermutationKelley

open SequentialInverseLimit

variable {C : Set I} {f : ℕ → C(I, I)}

/-- An interval inverse limit with a common finite marked partition has the property
of Kelley. The bonding maps may vary with the stage. -/
theorem kelley_of_marked (hc : C.Finite) (hm : ∀ n, MarkedMap C (f n)) :
    HasKelleyProperty (Space f) := by
  intro K hcompact hconnected 𝒰 hu hk
  let P := fun i ↦ coord f i '' K
  have hp (i) : IsCompact (P i) := hcompact.image (coord f i).continuous
  have hn (i) : IsConnected (P i) := hconnected.image _ (coord f i).continuous.continuousOn
  have he (i) : f i '' P (i + 1) = P i :=
    bonding_projection_image (X := fun _ ↦ I) f K i
  obtain ⟨m, hstab⟩ := stabilize hc (f := fun i ↦ f i) hm P he
  obtain ⟨n, hmn, U, ho, hsub, hctrl⟩ :=
    vietoris_projection_neighborhood (X := fun _ ↦ I) f hcompact hu hk m
  obtain ⟨V, hv, hkv, hgood⟩ := exists_good_neighborhood hc (hp n) (hn n) ho hsub
  refine ⟨coord f n ⁻¹' V, hv.preimage (coord f n).continuous,
    image_subset_iff.mp hkv, fun y hy ↦ ?_⟩
  obtain ⟨hg, hsub'⟩ := hgood _ hy
  obtain ⟨L, hl, hlc, hyl, hproj⟩ :=
    exists_lift (f := f) hm P (fun i ↦ (hp i).isClosed) (fun i ↦ (hn i).isPreconnected)
      he y (m := n) (fun i hni ↦ hstab i (hmn.trans hni)) hg
  exact ⟨L, hctrl L ((subset_hull _ _).trans hproj.symm.subset)
    (hproj.subset.trans hsub'), hl, hlc, hyl⟩

/-- Beane's permutation-map theorem, including the case of two vertices. Each stage
may use a different permutation of the same equally spaced partition. -/
theorem permutation_sequence {n : ℕ} (hn : 2 ≤ n) (p : ℕ → Equiv.Perm (Fin n))
    (h : ∀ i, Interpolates (p i) (f i)) :
    Nontrivial (Space f) ∧ HasKelleyProperty (Space f) := by
  have hs (i : ℕ) : Surjective (f i) := (h i).surjective hn (f i).continuous
  exact ⟨(surjective_projection (X := fun _ ↦ I) f hs 0).nontrivial,
    kelley_of_marked (finite_range (vertex hn)) (fun i ↦ (h i).marked hn)⟩

end PermutationKelley
end TopologyByExample
