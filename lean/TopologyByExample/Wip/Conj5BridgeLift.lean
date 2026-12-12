/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgePair

/-!
# Transferring common intersections through the two pieces

Every nondegenerate connected set passes through two different labels.
Their positions in the original space differ by construction. Common marked
points therefore lift back to common labels, and any dispersion subset of
the marked set lifts to a dispersion set. The labels where two continuous
maps into a totally disconnected space disagree yield further dispersion
sets if the maps distinguish the matched labels.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

variable {L R Y K A B W : Type} [TopologicalSpace L] [TopologicalSpace R]
  [TopologicalSpace Y] [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace W]
  [TotallyDisconnectedSpace A] [TotallyDisconnectedSpace B]
  {l : K → L} {r : K → R} (F : Strip A L l) (G : Strip B R r)
  (J : Join F.mark G.mark W) {q : R → Y} {a : L → R}

include J in
/-- A continuous rule to a totally disconnected space can fail to agree across
the identifications only on a dispersion set, provided it distinguishes the labels. -/
theorem exceptions_disperse {Z : Type} [TopologicalSpace Z] [TotallyDisconnectedSpace Z]
    {p : L → Z} {s : R → Z} (hp : Continuous p) (hs : Continuous s)
    (hi : Function.Injective (s ∘ r)) :
    IsTotallyDisconnected (J.port '' {k | p (l k) ≠ s (r k)})ᶜ := by
  intro C hC hc
  apply not_nontrivial_iff.mp
  intro hn
  have he (k) (hk : J.port k ∈ C) : (p ∘ F.π) (F.mark k) = (s ∘ G.π) (G.mark k) := by
    rw [Function.comp_apply, F.at_mark, Function.comp_apply, G.at_mark]
    exact by_contra fun h ↦ hC hk ⟨k, h, rfl⟩
  have ht :=
    (J.track_preconnected hc (hp.comp F.continuous) (hs.comp G.continuous) he).subsingleton
  obtain ⟨i, h₁, j, h₂, hij⟩ := J.two_ports hc hn
  apply hij
  apply hi
  simp only [Function.comp_apply]
  rw [← G.at_mark i, ← G.at_mark j]
  have aux (k) (h : J.port k ∈ C) :
      s (G.π (G.mark k)) ∈ J.track C (p ∘ F.π) (s ∘ G.π) := by
    rw [J.port_right] at h
    exact Or.inr ⟨G.mark k, h, rfl⟩
  exact ht (aux i h₁) (aux j h₂)

include J in
/-- Singleton marked fibers and distinct base points for the labels let us lift common
marked points and preserve dispersion for subsets of the marked set. -/
theorem shared_join {T : Set Y} (hm : Shared T) (hq : Continuous q) (ha : Continuous a)
    (hin : Function.Injective (q ∘ a ∘ l))
    (he : ∀ k, q (a (l k)) = q (r k)) (hs : T ⊆ range (q ∘ a ∘ l))
    (hu : ∀ y ∈ T, (q ⁻¹' {y}).Subsingleton ∧ ((q ∘ a) ⁻¹' {y}).Subsingleton) :
    Shared (J.port '' ((q ∘ a ∘ l) ⁻¹' T)) ∧
      ∀ S : Set Y, S ⊆ T → IsTotallyDisconnected Sᶜ →
        IsTotallyDisconnected (J.port '' ((q ∘ a ∘ l) ⁻¹' T ∩ (q ∘ a ∘ l) ⁻¹' S))ᶜ := by
  let f := q ∘ a ∘ F.π
  let g := q ∘ G.π
  have hf (k) : f (F.mark k) = q (a (l k)) := by simp only [f, Function.comp_apply, F.at_mark]
  have hg (k) : g (G.mark k) = q (r k) := by simp only [g, Function.comp_apply, G.at_mark]
  have proj {C : Set W} (hc : IsPreconnected C) (hn : C.Nontrivial) :
      IsPreconnected (J.track C f g) ∧ (J.track C f g).Nontrivial := by
    refine ⟨J.track_preconnected hc (hq.comp (ha.comp F.continuous)) (hq.comp G.continuous)
      (fun k _ ↦ (hf k).trans ((he k).trans (hg k).symm)), ?_⟩
    obtain ⟨i, hi, j, hj, hij⟩ := J.two_ports hc hn
    refine ⟨_, J.port_mem_track f g hi, _, J.port_mem_track f g hj, ?_⟩
    rw [hf, hf]
    exact fun eq ↦ hij (hin eq)
  have lift {C : Set W} {k} (ht : q (a (l k)) ∈ T) (hx : q (a (l k)) ∈ J.track C f g) :
      J.port k ∈ C := by
    obtain ⟨hr, hl⟩ := hu _ ht
    rcases hx with ⟨x, hx, hy⟩ | ⟨y, hy, hz⟩
    · have hπ : F.π x = l k := hl hy rfl
      obtain rfl := F.unique k x hπ
      exact hx
    have hπ : G.π y = r k := hr hz (he k).symm
    rw [J.port_right]
    exact (G.unique k y hπ) ▸ (show J.right y ∈ C from hy)
  constructor
  · intro C D hc hn hd hm'
    obtain ⟨hC, hCn⟩ := proj hc hn
    obtain ⟨hD, hDn⟩ := proj hd hm'
    obtain ⟨y, ⟨⟨hy, hy'⟩, hyt⟩, z, ⟨⟨hz, hz'⟩, hzt⟩, hyz⟩ := hm _ _ hC hCn hD hDn
    obtain ⟨i, rfl⟩ := hs hyt
    obtain ⟨j, rfl⟩ := hs hzt
    refine ⟨J.port i, ⟨⟨lift hyt hy, lift hyt hy'⟩, i, hyt, rfl⟩,
      J.port j, ⟨⟨lift hzt hz, lift hzt hz'⟩, j, hzt, rfl⟩, fun h ↦ ?_⟩
    exact hyz ((hf i).symm.trans ((congrArg f (J.hl.injective h)).trans (hf j)))
  · intro S hST hS C hC hc
    apply not_nontrivial_iff.mp
    intro hn
    obtain ⟨ht, htn⟩ := proj hc hn
    have hsub : J.track C f g ⊆ Sᶜ := by
      intro y hy hyS
      obtain ⟨k, rfl⟩ := hs (hST hyS)
      exact hC (lift (hST hyS) hy) ⟨k, ⟨hST hyS, hyS⟩, rfl⟩
    exact htn.not_subsingleton (hS _ hsub ht)

end TopologyByExample.Conj5Bridge
