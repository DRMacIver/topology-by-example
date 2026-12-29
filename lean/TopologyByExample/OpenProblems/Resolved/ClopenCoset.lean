/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Spaces.TinyBundle014
import TopologyByExample.Theorems.Banach.HomeomorphismGroup
import TopologyByExample.Theorems.SparseTwin042

/-!
# Compact coset spaces with large cellularity

On a strongly locally homogeneous compact Hausdorff space, evaluation at
a point is an open map from the compact-open homeomorphism group.
Indeed any open condition on a homeomorphism still holds after composing it
with an arbitrary homeomorphism supported in a sufficiently small neighbourhood
of the point. When the action is transitive, the space is thus a coset space.

This is a standard argument (L. R. Ford, Trans. Amer. Math. Soc. 77 (1954); Arhangel'skii
and Tkachenko, Topological Groups and Related Structures, Proposition 3.5.14 and
Theorem 3.5.15).

Apply this to the zero-dimensional homogeneous row spaces, whose cellularities
range over all infinite cardinals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace TopologyByExample.Banach
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ClopenCoset

open QagtPartQ2 HomogeneousCellularity Solutions.ClopenTranslationSwap

attribute [local instance] homeomorphTopology isTopologicalGroup_homeomorph

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- An open condition in the compact-open topology persists after a sufficiently
local change near a specified point. -/
private theorem local_change (x : X) (g : X ≃ₜ X)
    (S : Set C(X, X)) (ho : IsOpen S) (hg : g.toContinuousMap ∈ S) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ h : X ≃ₜ X, (∀ z ∉ U, h z = z) → (g * h).toContinuousMap ∈ S := by
  rw [ContinuousMap.compactOpen_eq] at ho
  induction ho with
  | basic S hs =>
    obtain ⟨K, hk, W, hw, rfl⟩ := hs
    by_cases hx : x ∈ K
    · refine ⟨g ⁻¹' W, hw.preimage g.continuous, hg hx, ?_⟩
      intro h hh z hz
      change g (h z) ∈ W
      by_contra hn
      have he := h.injective (hh (h z) hn)
      exact hn (he.symm ▸ hg hz)
    · refine ⟨Kᶜ, hk.isClosed.isOpen_compl, hx, ?_⟩
      intro h hh z hz
      change g (h z) ∈ W
      rw [hh z (not_not.mpr hz)]
      exact hg hz
  | univ => exact ⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _⟩
  | inter S T _ _ hs ht =>
    obtain ⟨U, hu, hx, hf⟩ := hs hg.1
    obtain ⟨V, hv, hy, hk⟩ := ht hg.2
    exact ⟨U ∩ V, hu.inter hv, ⟨hx, hy⟩, fun h hh ↦
      ⟨hf h (fun z hz ↦ hh z fun h' ↦ hz h'.1), hk h (fun z hz ↦ hh z fun h' ↦ hz h'.2)⟩⟩
  | sUnion S _ hs =>
    obtain ⟨T, ht, hg'⟩ := mem_sUnion.mp hg
    obtain ⟨U, hu, hx, hf⟩ := hs T ht hg'
    exact ⟨U, hu, hx, fun h hh ↦ mem_sUnion.mpr ⟨T, ht, hf h hh⟩⟩

private theorem open_eval [StronglyLocallyHomogeneousSpace X] (x : X) :
    IsOpenMap (fun g : X ≃ₜ X ↦ g x) := by
  intro S hs
  obtain ⟨T, ht, rfl⟩ := Banach.isEmbedding_toContinuousMap.isInducing.isOpen_iff.mp hs
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨g, hg, rfl⟩
  obtain ⟨U, hu, hx, hf⟩ := local_change x g T ht hg
  obtain ⟨V, hv, hy, hsub, hV⟩ := StronglyLocallyHomogeneousSpace.out x U hu hx
  refine ⟨g '' V, ?_, g.isOpenMap V hv, mem_image_of_mem _ hy⟩
  rintro _ ⟨y, hy', rfl⟩
  obtain ⟨h, hh, he⟩ := hV x hy y hy'
  exact ⟨g * h, hf h (fun z hz ↦ he z fun hz' ↦ hz (hsub hz')), congrArg g hh⟩

/-- Evaluation displays a nonempty homogeneous strongly locally homogeneous compact
Hausdorff space as a quotient by a closed point stabilizer. -/
public theorem coset [CompactSpace X] [StronglyLocallyHomogeneousSpace X]
    (x : X) (h : ∀ a b : X, ∃ g : X ≃ₜ X, g a = b) : IsCompactCosetSpace X := by
  let q : (X ≃ₜ X) → X := fun g ↦ g x
  let H : Subgroup (X ≃ₜ X) :=
    { carrier := {g | g x = x}
      one_mem' := rfl
      mul_mem' := by
        intro a b ha hb
        exact (congrArg a hb).trans ha
      inv_mem' := by
        intro a ha
        exact (congrArg a.symm ha.symm).trans (a.symm_apply_apply _) }
  have hc : Continuous q :=
    (show Continuous (fun f : C(X, X) ↦ f x) from continuous_eval_const x).comp
      Banach.isEmbedding_toContinuousMap.continuous
  refine ⟨inferInstance, inferInstance, X ≃ₜ X, inferInstance, inferInstance, H, q,
    inferInstance, Banach.isEmbedding_toContinuousMap.t2Space,
    isClosed_singleton.preimage hc, (open_eval x).isQuotientMap hc (h x), ?_⟩
  intro a b
  change a x = b x ↔ a.symm (b x) = x
  exact ⟨fun he ↦ he ▸ a.symm_apply_apply _, fun he ↦ (congrArg a he.symm).trans
    (a.apply_symm_apply _)⟩

/-- TBE-OP-0606. Compact coset spaces can have cellularity above the continuum. -/
public theorem not_op0606 : ¬ArhangelskiiCompactCosetSpaceCellularityLeC := by
  intro h
  let κ := Order.succ continuum.{0}
  have hk : ℵ₀ ≤ κ := aleph0_le_continuum.trans (Order.le_succ _)
  have := zeroDimensionalSpace_rowSpace hk
  have := stronglyLocallyHomogeneousSpace_of_zeroDimensional (homogeneousSpace_rowSpace hk).out
  have hc := h (RowSpace κ) (coset (RowSpace.allBlank κ) (homogeneousSpace_rowSpace hk).out)
  rw [topCellularity_rowSpace hk] at hc
  exact (Order.lt_succ _).not_ge hc

end TopologyByExample.OpenProblems.Resolved.ClopenCoset
