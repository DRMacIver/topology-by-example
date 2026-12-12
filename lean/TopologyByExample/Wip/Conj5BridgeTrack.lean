/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgeGlue

/-!
# Connected subsets of a union of two closed pieces

Continuous maps on the pieces have a connected joint image on a connected
set as long as they agree at the identifications in that set. When both
pieces are totally disconnected, every nondegenerate connected set
must contain the images of at least two distinct labels.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

namespace Join

variable {A B K W : Type} [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace W]
  {a : K → A} {b : K → B} (J : Join a b W) {C : Set W}

/-- Position in the union of the two points with matching label. -/
def port (k : K) := J.left (a k)

theorem port_right (k : K) : J.port k = J.right (b k) :=
  (J.eq_iff _ _).2 ⟨k, rfl, rfl⟩

theorem cases (x : W) : (∃ u, J.left u = x) ∨ ∃ v, J.right v = x :=
  show x ∈ range J.left ∪ range J.right by rw [J.cover]; trivial

variable {P : Type} [TopologicalSpace P]

/-- Joint image by the two maps on the indicated subset. -/
def track (C : Set W) (f : A → P) (g : B → P) : Set P :=
  (f '' (J.left ⁻¹' C)) ∪ (g '' (J.right ⁻¹' C))

omit [TopologicalSpace P] in
theorem port_mem_track (f : A → P) (g : B → P) {k : K} (hk : J.port k ∈ C) :
    f (a k) ∈ J.track C f g := Or.inl ⟨_, hk, rfl⟩

/-- Pasting only needs agreement on the labels that are present. -/
theorem track_preconnected (hc : IsPreconnected C) {f : A → P} {g : B → P}
    (hf : Continuous f) (hg : Continuous g)
    (he : ∀ k, J.port k ∈ C → f (a k) = g (b k)) :
    IsPreconnected (J.track C f g) := by
  let lift := fun S : Set P ↦ (J.left '' (f ⁻¹' S)) ∪ (J.right '' (g ⁻¹' S))
  have closed {S} (hs : IsClosed S) : IsClosed (lift S) :=
    (J.hl.isClosedMap _ (hs.preimage hf)).union (J.hr.isClosedMap _ (hs.preimage hg))
  have hit {S} (hs : (J.track C f g ∩ S).Nonempty) : (C ∩ lift S).Nonempty := by
    rcases hs with ⟨_, (⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩), h⟩
    · exact ⟨_, hx, Or.inl ⟨x, h, rfl⟩⟩
    · exact ⟨_, hy, Or.inr ⟨y, h, rfl⟩⟩
  apply isPreconnected_closed_iff.mpr
  intro S T hs ht hcov hS hT
  have cover' : C ⊆ lift S ∪ lift T := by
    intro w hw
    rcases J.cases w with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · rcases hcov (Or.inl ⟨x, hw, rfl⟩) with h | h
      · exact Or.inl (Or.inl ⟨x, h, rfl⟩)
      · exact Or.inr (Or.inl ⟨x, h, rfl⟩)
    · rcases hcov (Or.inr ⟨y, hw, rfl⟩) with h | h
      · exact Or.inl (Or.inr ⟨y, h, rfl⟩)
      · exact Or.inr (Or.inr ⟨y, h, rfl⟩)
  obtain ⟨w, hw, hwS, hwT⟩ := isPreconnected_closed_iff.mp hc _ _ (closed hs) (closed ht)
    cover' (hit hS) (hit hT)
  rcases hwS with ⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩
  · rcases hwT with ⟨z, hz, heq⟩ | ⟨y, hy, heq⟩
    · obtain rfl := J.hl.injective heq
      exact ⟨_, Or.inl ⟨_, hw, rfl⟩, hx, hz⟩
    obtain ⟨k, rfl, rfl⟩ := (J.eq_iff _ _).mp heq.symm
    exact ⟨_, J.port_mem_track f g hw, hx, (he k hw).symm ▸ (show g (b k) ∈ T from hy)⟩
  · rcases hwT with ⟨x, hx, heq⟩ | ⟨z, hz, heq⟩
    · obtain ⟨k, rfl, rfl⟩ := (J.eq_iff _ _).mp heq
      rw [← J.port_right] at hw
      exact ⟨_, J.port_mem_track f g hw, (he k hw).symm ▸ (show g (b k) ∈ S from hy), hx⟩
    obtain rfl := J.hr.injective heq
    exact ⟨_, Or.inr ⟨_, hw, rfl⟩, hy, hz⟩

/-- Every nondegenerate connected subset contains the images of two distinct labels. -/
theorem two_ports [TotallyDisconnectedSpace A] [TotallyDisconnectedSpace B]
    (hc : IsPreconnected C) (hn : C.Nontrivial) : (J.port ⁻¹' C).Nontrivial := by
  have hleft : IsTotallyDisconnected (range J.left) := by
    rw [← image_univ, J.hl.isEmbedding.isTotallyDisconnected_image]
    exact fun _ _ h ↦ h.subsingleton
  have hright : IsTotallyDisconnected (range J.right) := by
    rw [← image_univ, J.hr.isEmbedding.isTotallyDisconnected_image]
    exact fun _ _ h ↦ h.subsingleton
  have hl : (C ∩ range J.left).Nonempty := by
    by_contra h
    exact hn.not_subsingleton (hright _ (fun z hz ↦ (J.cases z).resolve_left
      (fun hm ↦ h ⟨z, hz, hm⟩)) hc)
  have hr : (C ∩ range J.right).Nonempty := by
    by_contra h
    exact hn.not_subsingleton (hleft _ (fun z hz ↦ (J.cases z).resolve_right
      (fun hm ↦ h ⟨z, hz, hm⟩)) hc)
  obtain ⟨_, hw, ⟨x, rfl⟩, y, heq⟩ := isPreconnected_closed_iff.mp hc _ _ J.hl.isClosed_range
    J.hr.isClosed_range (by rw [J.cover]; exact subset_univ _) hl hr
  obtain ⟨k, rfl, rfl⟩ := (J.eq_iff _ _).mp heq.symm
  have hk : J.port k ∈ C := hw
  by_contra! hs
  have ht := (J.track_preconnected hc (f := id) (g := fun _ ↦ a k)
    continuous_id continuous_const (fun l hl ↦ congrArg a (hs hl hk))).subsingleton
  have hu := (J.track_preconnected hc (f := fun _ ↦ b k) (g := id)
    continuous_const continuous_id (fun l hl ↦ congrArg b (hs hk hl))).subsingleton
  have hsub : C ⊆ {J.port k} := by
    intro z hz
    rcases J.cases z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact congrArg J.left (show x = a k from
        ht (Or.inl ⟨x, hz, rfl⟩) (Or.inl ⟨a k, hk, rfl⟩))
    · rw [mem_singleton_iff, J.port_right]
      exact congrArg J.right (show y = b k from
        hu (Or.inr ⟨y, hz, rfl⟩) (Or.inl ⟨a k, hk, rfl⟩))
  exact hn.not_subsingleton (fun _ hx _ hy ↦ (mem_singleton_iff.mp (hsub hx)).trans
    (mem_singleton_iff.mp (hsub hy)).symm)

end Join

end TopologyByExample.Conj5Bridge
