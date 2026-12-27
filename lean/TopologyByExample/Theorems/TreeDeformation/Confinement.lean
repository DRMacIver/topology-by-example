/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeDeformation.Baire
public import TopologyByExample.Theorems.TreeDeformation.Tracks
import Mathlib.Tactic.Linarith

/-!
# Confinement near a cutting region

Suppose the boundary of an open set lies in a controlled patch. A track
starting in that patch and ending on the open side can leave the closed side
of its target only close to the patch. Closedness of the confinement condition
extends this from the dense controlled points to the full patch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.TreeDeformation

namespace Motion

variable {X : Type*} [MetricSpace X] {M : Motion X} {S U : Set X}

/-- The closed region in which a controlled track must lie. -/
def region (M : Motion X) (p : X) (U : Set X) :=
  closure U ∪ Metric.closedBall p (2 * M.δ)

lemma region_closed (M : Motion X) (p : X) (U : Set X) : IsClosed (M.region p U) :=
  isClosed_closure.union Metric.isClosed_closedBall

lemma Patch.controlled_subset (P : M.Patch S) (hu : IsOpen U)
    (he : Uᶜ ∩ closure U ⊆ P.O) {q : X} (hq : q ∈ M.controlled P.n)
    (hqo : q ∈ P.O) (hfq : M.f q ∈ U) : M.arc q ⊆ M.region P.p U := by
  obtain ⟨t, h₁, h₂⟩ := hq
  have hdis : Disjoint (M.after q t) (Uᶜ ∩ closure U) :=
    Set.disjoint_left.mpr fun x hx hx' =>
      (P.small x (he hx') q hqo).not_ge (h₂ x hx)
  have hsub := stay (M.after_preconnected q t) hu (M.end_after q t) hfq hdis
  rintro _ ⟨u, rfl⟩
  rcases le_total u t with hut | htu
  · right
    rw [Metric.mem_closedBall]
    linarith [dist_triangle (M.γ q u) q P.p, P.near q hqo, h₁ _ ⟨u, hut, rfl⟩]
  · exact Or.inl (subset_closure (hsub ⟨u, htu, rfl⟩))

lemma Patch.confinement [CompactSpace X] (P : M.Patch S) (h : Split X)
    (hu : IsOpen U) (he : Uᶜ ∩ closure U ⊆ P.O)
    {x : X} (hx : x ∈ S) (hxo : x ∈ P.O) (hfx : M.f x ∈ U) :
    M.arc x ⊆ M.region P.p U := by
  let D := {q | M.arc q ⊆ M.region P.p U}
  have hd : IsClosed D := M.closed_tracks h (M.region_closed P.p U)
  by_contra hn
  have h₁ : IsOpen (P.O ∩ (M.f ⁻¹' U) ∩ Dᶜ) :=
    (P.isOpen.inter (hu.preimage M.cont)).inter hd.isOpen_compl
  obtain ⟨q, ⟨⟨hqo, hfq⟩, hqd⟩, hq⟩ := mem_closure_iff.mp (P.adherent x hx hxo) _
    h₁ ⟨⟨hxo, hfx⟩, hn⟩
  exact hqd (P.controlled_subset hu he hq hqo hfq)

/-- A point close to the patch has its image away from the boundary. -/
lemma image_off {p : X} (he : ∀ x ∈ Uᶜ ∩ closure U, dist x p < M.δ)
    {x : X} (hx : dist x p ≤ 12 * M.δ) :
    M.f x ∉ Uᶜ ∩ closure U := by
  intro h
  linarith [he _ h, M.apart x, dist_triangle_right x (M.f x) p, M.pos]

end Motion

end TopologyByExample.TreeDeformation
