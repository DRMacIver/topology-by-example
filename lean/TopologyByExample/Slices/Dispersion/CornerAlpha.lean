/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Corner

/-!
# Simultaneous convergence on the modified cubes

The ordinary topology suffices for amalgamating countably many converging sets
because the coarsening preserves convergence of the cofinite filter on a set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.PilotCorner

variable {r : Rule}

/-- A converging set still converges for the ordinary topology. -/
theorem converges_down {x : Space r} {s : Set (Space r)}
    (hs : ∀ U ∈ 𝓝 x, (s \ U).Finite) (V : Set Cube) (hv : V ∈ 𝓝 (down x)) :
    (s \ down ⁻¹' V).Finite := by
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hv
  by_contra h
  let e := Set.Infinite.natEmbedding (s \ down ⁻¹' V) h
  let u (i : ℕ) : Space r := e i
  have hu (i : ℕ) : down (u i) ∈ Wᶜ := fun h ↦ (e i).property.2 (hw h)
  obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq (down ∘ u)
  have hyw : y ∈ Wᶜ :=
    ho.isClosed_compl.mem_of_tendsto hy (.of_forall fun i ↦ hu (φ i))
  let T := insert y (range ((down ∘ u) ∘ φ))
  have hclosed : IsClosed (down (r := r) ⁻¹' T) :=
    closed_down hy.isCompact_insert_range.isClosed
      (small_of_countable ((countable_range _).insert _))
  have hT : T ⊆ Wᶜ := insert_subset hyw (range_subset_iff.mpr fun i ↦ hu (φ i))
  have hn : x ∈ (down ⁻¹' T)ᶜ := fun h ↦ hT h hx
  have hi : Function.Injective u := Subtype.val_injective.comp e.injective
  refine infinite_range_of_injective (hi.comp hφ.injective)
    ((hs _ (hclosed.isOpen_compl.mem_nhds hn)).subset ?_)
  rintro _ ⟨i, rfl⟩
  exact ⟨(e (φ i)).property.1, fun h ↦ h (Or.inr (mem_range_self i))⟩

/-- The α₁ amalgamation statement, expanded at the level of converging sets. -/
theorem alphaOne (x : Space r) (s : ℕ → Set (Space r))
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ ∀ U ∈ 𝓝 x, (s n \ U).Finite) :
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧
      (∀ U ∈ 𝓝 x, (A \ U).Finite) ∧ ∀ n, (s n \ A).Finite := by
  obtain ⟨U, hu⟩ := (𝓝 (down x)).exists_antitone_basis
  let A := ⋃ n, s n ∩ down ⁻¹' U n
  have ha : A ⊆ ⋃ n, s n := iUnion_mono fun _ ↦ inter_subset_left
  have hfin (n : ℕ) : (s n \ A).Finite := by
    refine (converges_down (hs n).2.2 _ (hu.mem n)).subset ?_
    exact fun _ h ↦ ⟨h.1, fun h' ↦ h.2 (mem_iUnion.mpr ⟨n, h.1, h'⟩)⟩
  refine ⟨A, ha, (countable_iUnion fun n ↦ (hs n).1).mono ha,
    ((hs 0).2.1.sdiff (hfin 0)).mono
      (fun _ hz ↦ by by_contra k; exact hz.2 ⟨hz.1, k⟩), ?_, hfin⟩
  intro V hv
  have hm : up r ⁻¹' V ∈ 𝓝 (down x) := continuous_up.continuousAt.preimage_mem_nhds hv
  obtain ⟨N, hn⟩ := hu.mem_iff.mp hm
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ V) fun n _ ↦
    (hs n).2.2 V hv).subset ?_
  rintro z ⟨hz, hzv⟩
  obtain ⟨n, hzn, hzu⟩ := mem_iUnion.mp hz
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge (fun h ↦ hzv (hn (hu.antitone h hzu))), hzn, hzv⟩

end TopologyByExample.PilotCorner
