/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VanDouwenSubspaces
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Density and compactness in subspaces of van Douwen's space

A subspace is dense exactly when it meets infinitely many branches in infinite sets.
The dense subspaces split into two disjoint dense sets. In every other subspace all
but finitely many points are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.VanDouwen

open MADSlicing

variable {d : LabelledFamily} {S : Set (Space d)}

/-- The infinite traces on the branches detect density. -/
theorem dense_iff_positive : Dense S ↔ Positive d.family S := by
  refine ⟨fun hs ↦ ?_, dense_of_positive d⟩
  by_contra hn
  have hf : (support d.family S).Finite := not_infinite.mp hn
  refine hn ((positive_univ d.maximal.toIsAlmostDisjointFamily d.infinite).mono_almost ?_)
  refine (hf.image d.label).subset fun x hx ↦ ?_
  obtain ⟨A, ha, hi, he⟩ := exists_supported_label_of_mem_closure d (hs x) hx.2
  exact ⟨A, ⟨ha, hi⟩, he⟩

/-- Outside the labels of a finite cover, the points of a non-dense
subspace are isolated. -/
theorem finite_nonisolated_of_not_dense (hs : ¬ Dense S) :
    {x : S | ¬ IsOpen ({x} : Set S)}.Finite := by
  obtain ⟨F, hf, ha, he⟩ := finite_cover_of_not_dense hs
  have hf' : (Subtype.val ⁻¹' (d.label '' F : Set (Space d)) : Set S).Finite :=
    (hf.image d.label).preimage Subtype.val_injective.injOn
  refine hf'.subset ?_
  intro x hx
  by_contra h
  let T : Set (Space d) := ⋃ A ∈ F, insert (d.label A) (A \ {x.val})
  have hc : IsClosed T := hf.isClosed_biUnion fun A hA ↦
    isClosed_insert_label d (ha hA) sdiff_subset
  have eq : ({x} : Set S) = Subtype.val ⁻¹' Tᶜ := by
    ext y
    constructor
    · rintro rfl hy
      obtain ⟨A, hA, hy⟩ := mem_iUnion₂.mp hy
      exact hy.elim (fun e ↦ h ⟨A, hA, e.symm⟩) fun ha ↦ ha.2 rfl
    · intro hy
      obtain ⟨A, hA, hmem⟩ := mem_iUnion₂.mp (he y.property)
      by_contra hne
      exact hy (mem_iUnion₂.mpr ⟨A, hA, hmem.imp_right fun h' ↦
        ⟨h', fun e ↦ hne (Subtype.ext e)⟩⟩)
  exact hx (eq ▸ hc.isOpen_compl.preimage continuous_subtypeVal)

/-- Precisely the non-dense subspaces are Hausdorff. -/
theorem t2Space_iff_not_dense : T2Space S ↔ ¬ Dense S := by
  refine ⟨fun ht hs ↦ ?_, t2Space_of_not_dense⟩
  have := hyperconnected_of_dense hs
  have := infinite_of_dense hs
  exact not_subsingleton S subsingleton_of_preirreducibleSpace_of_t2Space

/-- The full compact space is the only subspace without a KC square. -/
theorem kcSquare_iff_proper : KCSquare S ↔ S ≠ univ := by
  refine ⟨fun hk h ↦ ?_, kcSquare_of_ne_univ⟩
  subst S
  have : CompactSpace (univ : Set (Space d)) := isCompact_iff_compactSpace.mp isCompact_univ
  exact (t2Space_iff_not_dense (S := (univ : Set (Space d)))).mp
    t2Space_of_compactSpace_of_kcSquare dense_univ

/-- In a dense proper subspace every compact set has empty interior. -/
theorem nowhereLocallyCompact_of_dense (hp : S ≠ univ) (hs : Dense S) :
    NowhereLocallyCompactSpace S := by
  have := hyperconnected_of_dense hs
  have := kcSquare_of_ne_univ hp
  constructor
  intro K hk
  by_contra hn
  have hc := (kcSquare_iff.mp (kcSquare_of_ne_univ hp) K hk).1
  have he : K = univ := by
    rw [← hc.closure_eq]
    exact ((isOpen_interior.dense (ne_empty_iff_nonempty.mp hn)).mono interior_subset).closure_eq
  have : CompactSpace S := ⟨he ▸ hk⟩
  exact t2Space_iff_not_dense.mp t2Space_of_compactSpace_of_kcSquare hs

/-- Every dense subspace has a partition into two dense sets. -/
theorem dense_partition (hs : Dense S) : ∃ T : Set S, Dense T ∧ Dense Tᶜ := by
  have := infinite_of_dense hs
  let b : ℕ ≃ S := Classical.choice inferInstance
  let e : ℕ → ℕ := fun n ↦ (b n).val
  have hi : Injective e := Subtype.val_injective.comp b.injective
  have hr : range e = S := by
    change range (Subtype.val ∘ b) = S
    rw [range_comp, b.surjective.range_eq, image_univ, Subtype.range_val]
  have ha := d.maximal.toIsAlmostDisjointFamily
  have hm : (pullbackFamily d.family S e).Infinite :=
    (dense_iff_positive.mp hs).image (preimage_injOn_support ha hi hr)
  obtain ⟨U, hu, hv⟩ := exists_positive_compl (almostDisjoint_pullbackFamily ha hi hr) hm
  have step (V : Set ℕ) (hv : Positive (pullbackFamily d.family S e) V) :
      Dense (b '' V) := by
    rw [← hs.isDenseInducing_val.dense_image, image_image]
    exact dense_of_positive d ((positive_pullbackFamily_iff ha hi hr V).mp hv)
  exact ⟨_, step U hu, by simpa only [b.image_compl] using step Uᶜ hv⟩

/-- The two dense pieces are connected and infinite. -/
theorem not_biconnected_of_dense (hs : Dense S) : ¬ BiconnectedSpace S := by
  have := hyperconnected_of_dense hs
  have := infinite_of_dense hs
  obtain ⟨T, ht, hc⟩ := dense_partition hs
  have step (U : Set S) (hu : Dense U) : IsPreconnected U ∧ ¬ U.Subsingleton := by
    refine ⟨IsPreirreducible.isPreconnected ?_, fun h ↦ ?_⟩
    · rw [← isPreirreducible_iff_closure, hu.closure_eq]
      exact PreirreducibleSpace.isPreirreducible_univ
    have he := hu.closure_eq
    rw [h.finite.isClosed.closure_eq] at he
    exact infinite_univ (he ▸ h.finite)
  exact not_biconnectedSpace_of_partition (step _ ht).1 (step _ hc).1 disjoint_compl_right
    (union_compl_self _) (step _ ht).2 (step _ hc).2

end TopologyByExample.VanDouwen
