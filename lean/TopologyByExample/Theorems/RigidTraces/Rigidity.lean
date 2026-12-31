/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Diagonal
public import TopologyByExample.Theorems.BooleanLuzin.Category
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Rigidity simultaneously on every dense set of branches

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open BooleanLuzin

/-- The trace topology on any chosen set of branches. -/
abbrev Lift (S : Set Branch) := Space direction S

variable {S T : Set Branch} {Z : Type*} [TopologicalSpace Z]

theorem pi_weight (hd : Dense S) : CountablePiWeight (Lift S) :=
  countablePiWeight direction CountablePiWeight.of_second hd

theorem separable (hd : Dense S) : SeparableSpace (Lift S) := by
  have := pi_weight hd
  exact CountablePiWeight.separable

/-- Projection of a nonempty open patch is somewhere dense. -/
theorem patch (hd : Dense S) {W : Set (Lift S)} (ho : IsOpen W) (hn : W.Nonempty) :
    (interior (closure (project '' W))).Nonempty := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨U, hu, hm, hs⟩ := (model direction S).isOpen_iff.mp ho x hx
  have h : U ∩ S ⊆ project '' W := by
    intro t ht
    exact ⟨⟨⟨t, ht.2⟩⟩, hs (mem_trace hu ht.1), rfl⟩
  exact (Filter.nonempty_of_mem hm).mono
    (interior_maximal ((hd.open_subset_closure_inter hu).trans (closure_mono h)) hu)

variable {e : Z → Lift S} {g : Z → Lift T}

/-- Every test accepted at a point is met in ordinary coordinates
on any open piece containing the point. -/
theorem hits (hd : Dense S) (he : IsOpenEmbedding e) {U : Set Branch}
    (ho : IsOpen U) {z : Z} (hm : U ∈ direction.point (project (e z))) :
    ((project ∘ e) ⁻¹' U).Nonempty := by
  obtain ⟨V, hv, hx, hs⟩ := (model direction S).isOpen_iff.mp he.isOpen_range _ (mem_range_self z)
  obtain ⟨t, ⟨ht, ht'⟩, hS⟩ := hd.inter_open_nonempty _ (ho.inter hv)
    (Filter.nonempty_of_mem (inter_mem hm hx))
  obtain ⟨w, hw⟩ := hs (show (⟨⟨t, hS⟩⟩ : Lift S) ∈ _ from mem_trace hv ht')
  exact ⟨w, show project (e w) ∈ U by rw [hw]; exact ht⟩

/-- Recording an open embedding on a dense sequence gives the two
compatibility conditions, at every point of the source. -/
theorem compatible (hs : Dense S) (ht : Dense T)
    (he : IsOpenEmbedding e) (hg : IsOpenEmbedding g) {d : ℕ → Z} (hd : DenseRange d)
    (z : Z) : Compatible (project ∘ e ∘ d, project ∘ g ∘ d)
      (direction.point (project (e z))) (direction.point (project (g z))) := by
  constructor
  · intro U ho hm
    let V := (project ∘ e) ⁻¹' U
    have hV := ho.preimage (continuous_project.comp he.continuous)
    have hn : V.Nonempty := hits hs he ho hm
    have hw := patch ht (hg.isOpenMap V hV) (hn.image _)
    apply hw.mono
    apply interior_mono
    refine closure_minimal ?_ isClosed_closure
    rw [image_image]
    refine (image_mono ((show Dense (range d) from hd).open_subset_closure_inter hV)).trans ?_
    refine (image_closure_subset_closure_image
      (continuous_project.comp hg.continuous)).trans (closure_mono ?_)
    rintro _ ⟨_, ⟨hw, n, rfl⟩, rfl⟩
    exact ⟨n, hw, rfl⟩
  intro V ho hm
  have h := ((model direction T).isOpen_trace ho).preimage hg.continuous
  obtain ⟨W, hw, hW⟩ := he.isInducing.isOpen_iff.mp h
  have hx : e z ∈ W := show z ∈ e ⁻¹' W from hW.symm ▸ hm
  obtain ⟨U, hu, hU, hsub⟩ := (model direction S).isOpen_iff.mp hw _ hx
  refine ⟨U, hU, hu, fun n hn ↦ ?_⟩
  have hmem : d n ∈ e ⁻¹' W := hsub (mem_trace hu hn)
  rw [hW] at hmem
  exact BooleanLuzin.mem_closure hmem

/-- Two open embeddings into possibly different lifts of dense sets
must agree pointwise after projection. -/
theorem agree (hs : Dense S) (ht : Dense T)
    (he : IsOpenEmbedding e) (hg : IsOpenEmbedding g) (z : Z) :
    project (e z) = project (g z) := by
  have := separable hs
  have := he.separableSpace
  have : Nonempty Z := ⟨z⟩
  exact direction_unique (compatible hs ht he hg (denseRange_denseSeq Z) z)
    (compatible ht hs hg he (denseRange_denseSeq Z) z)

/-- Every homeomorphism between open pieces of lifts of dense sets
must be the identity on its underlying branches. -/
theorem open_pieces (hs : Dense S) (ht : Dense T) {U : Set (Lift S)} {V : Set (Lift T)}
    (hu : IsOpen U) (hv : IsOpen V) (f : U ≃ₜ V) (x : U) :
    project x.val = project (f x).val :=
  agree hs ht hu.isOpenEmbedding_subtypeVal
    (hv.isOpenEmbedding_subtypeVal.comp f.isOpenEmbedding) x

/-- The lift of every dense set is rigid, using the very same choice
of direction at each point for all these lifts. -/
theorem rigid (hs : Dense S) : RigidSpace (Lift S) := by
  refine ⟨fun f ↦ ?_⟩
  ext x
  exact project_injective (agree hs hs f.isOpenEmbedding .id x)

/-- One assignment of shell ultrafilters makes every homeomorphism between
open pieces of lifts of dense sets the identity, so all the lifts are rigid. -/
theorem simultaneous_rigidity :
    (∀ x : Branch, ∃ r : Free, ∃ p : Choice x r, direction.point x = p.point) ∧
      (∀ S T : Set Branch, Dense S → Dense T →
        ∀ (U : Set (Lift S)) (V : Set (Lift T)), IsOpen U → IsOpen V →
          ∀ (f : U ≃ₜ V) (x : U), project x.val = project (f x).val) ∧
      ∀ S : Set Branch, Dense S → RigidSpace (Lift S) :=
  ⟨fun x ↦ ⟨prescription x, choice x _, rfl⟩,
    fun _ _ hs ht _ _ hu hv f x ↦ open_pieces hs ht hu hv f x, fun _ hs ↦ rigid hs⟩

end TopologyByExample.RigidTraces
