/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.PathDispersion

/-!
# A rigid space with a dispersion point and two closed points

Adjoin an apex to the rigid tree layer. Its neighborhoods contain every node
except possibly the root. The root is not isolated, so these neighborhoods are
dense. The root and apex are incomparable for specialization, ruling out a path
between them.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.RigidTreeExtensions

open RigidTreeLayer

/-- The tree with a point in the closure of every non-root singleton. -/
inductive SplitTree
  /-- An ordinary node of the tree. -/
  | node (x : X)
  /-- The additional dispersion point. -/
  | apex

namespace SplitTree

instance : Nonempty SplitTree := ⟨apex⟩

/-- The empty list is the root of the ordinary tree. -/
def root : X := []

/-- The layer is open and the apex can omit at most the root. -/
instance : TopologicalSpace SplitTree where
  IsOpen U := IsOpen (node ⁻¹' U) ∧ (apex ∈ U → ∀ x, x ≠ root → node x ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hs ht :=
    ⟨hs.1.inter ht.1, fun h x hx ↦ ⟨hs.2 h.1 x hx, ht.2 h.2 x hx⟩⟩
  isOpen_sUnion S hS := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro ⟨U, hU, hu⟩ x hx
      exact ⟨U, hU, (hS U hU).2 hu x hx⟩

/-- The original topology on the nodes is unchanged. -/
theorem node_embedding : IsOpenEmbedding node := by
  have hc : Continuous node := continuous_def.mpr fun _ hu ↦ hu.1
  apply IsOpenEmbedding.of_continuous_injective_isOpenMap hc (fun _ _ h ↦ node.inj h)
  intro U hu
  refine ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ (show Function.Injective node from fun _ _ h ↦ node.inj h)]
  · rintro ⟨_, _, h⟩
    cases h

private theorem nodes : range node = {apex}ᶜ := by
  ext z
  cases z <;> simp

private theorem apex_closed : IsClosed {apex} :=
  isOpen_compl_iff.mp (nodes ▸ node_embedding.isOpen_range)

private theorem root_closed : IsClosed {node root} := by
  apply isOpen_compl_iff.mp
  refine ⟨?_, fun _ _ hx h ↦ hx (node.inj h)⟩
  rw [preimage_compl, show node ⁻¹' {node root} = {root} by ext; simp]
  exact isClosed_singleton.isOpen_compl

private theorem meet {U V : Set SplitTree} (ha : apex ∈ U) (hu : IsOpen U)
    (hv : IsOpen V) (hne : V.Nonempty) : (U ∩ V).Nonempty := by
  by_contra h
  have hsub : V ⊆ {node root} := by
    rintro (_ | _) hz
    · by_contra hn
      exact h ⟨_, hu.2 ha _ (fun e ↦ hn (congrArg node e)), hz⟩
    · exact (h ⟨apex, ha, hz⟩).elim
  have he : V = {node root} := hne.subset_singleton_iff.mp hsub
  have ho := hv.preimage node_embedding.continuous
  rw [he] at ho
  exact not_isOpen_singleton root (by simpa [Set.preimage] using ho)

/-- Every neighborhood of the apex is dense, which rules out a separation. -/
instance preconnected : PreconnectedSpace SplitTree := by
  constructor
  intro U V hU hV hcov hneU hneV
  rcases hcov (mem_univ apex) with ha | ha
  · obtain ⟨x, hx⟩ := meet ha hU hV (hneV.mono inter_subset_right)
    exact ⟨x, mem_univ _, hx⟩
  · obtain ⟨x, hx, hy⟩ := meet ha hV hU (hneU.mono inter_subset_right)
    exact ⟨x, mem_univ _, hy, hx⟩

/-- Removing the apex leaves precisely the totally disconnected tree layer. -/
theorem complement : IsTotallyDisconnected ({apex}ᶜ : Set SplitTree) :=
  nodes ▸ node_embedding.isEmbedding.isTotallyDisconnected_range.mpr inferInstance

/-- The apex is a dispersion point. -/
instance dispersion : HasDispersionPoint SplitTree where
  exists_point := ⟨apex, complement⟩

/-- The root and the apex cannot have disjoint open neighborhoods. -/
theorem not_normal : ¬NormalSpace SplitTree := by
  intro h
  obtain ⟨U, V, hU, hV, ha, hr, hd⟩ := normal_separation apex_closed root_closed (by simp)
  obtain ⟨x, hx, hy⟩ := meet (ha rfl) hU hV ⟨node root, hr rfl⟩
  exact Set.disjoint_left.mp hd hx hy

/-- The root is incomparable with the dispersion point for specialization. -/
theorem not_pathConnected : ¬PathPreconnectedSpace SplitTree := by
  intro h
  rcases specializes_or_of_dispersion complement (node root) with ha | hr
  · exact specializes_iff_forall_open.mp ha _ apex_closed.isOpen_compl (by simp) rfl
  · exact specializes_iff_forall_open.mp hr _ root_closed.isOpen_compl (by simp) rfl

private theorem eq_apex_of_specializes {a b : SplitTree} (hs : a ⤳ b) (hne : a ≠ b) :
    b = apex := by
  cases b with
  | apex => rfl
  | node y =>
    cases a with
    | apex =>
      exact (specializes_iff_forall_open.mp hs _ apex_closed.isOpen_compl (by simp) rfl).elim
    | node x =>
      have hxy := node_embedding.isEmbedding.isInducing.specializes_iff.mp hs
      exact (hne (congrArg node hxy.eq)).elim

/-- The apex is distinguished by being in the closure of another singleton. -/
theorem fixes_apex (h : SplitTree ≃ₜ SplitTree) : h apex = apex := by
  obtain ⟨x, hx⟩ := exists_ne root
  have hs : node x ⤳ apex := specializes_iff_forall_open.mpr fun _ hu ha ↦ hu.2 ha _ hx
  exact eq_apex_of_specializes (hs.map h.continuous) (h.injective.ne (by simp))

/-- Each self-homeomorphism fixes the apex and acts trivially on the ordinary tree. -/
instance rigid : RigidSpace SplitTree := by
  constructor
  intro h
  have hnode (x : X) : ∃ y, node y = h (node x) := by
    change h (node x) ∈ range node
    rw [nodes]
    exact fun e ↦ (show node x ≠ apex by simp) (h.injective (e.trans (fixes_apex h).symm))
  choose f hf using hnode
  have hc : Continuous f := by
    apply node_embedding.isEmbedding.continuous_iff.mpr
    rw [show node ∘ f = h ∘ node from funext hf]
    exact h.continuous.comp node_embedding.continuous
  have hi : Function.Injective f := by
    intro x y he
    exact node.inj (h.injective ((hf x).symm.trans ((congrArg node he).trans (hf y))))
  apply Homeomorph.ext
  rintro (x | _)
  · exact (hf x).symm.trans (congrArg node (apply_eq_self hc hi x))
  · exact fixes_apex h

end SplitTree

end TopologyByExample.RigidTreeExtensions
