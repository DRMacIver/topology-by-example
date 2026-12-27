/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.MarkedHomogeneity
public import TopologyByExample.Theorems.CantorSymmetries

/-!
# Large stabilisers for marked parameter spaces

A nonzero mark gives symmetries supported away from the ordinary
Mandelbrot set. One can require every point of a finite set to be
fixed in addition to the entire intersection with the Mandelbrot set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

variable {z : ℂ} {S : Set ℂ}

/-- A clopen Cantor space of exterior points in any perfect part
containing the marked boundary, avoiding a specified finite subset. -/
theorem exists_isClopen_cantor_of_marked_frontier_subset (hz : z ≠ 0)
    (ha : frontier (markedMandelbrotSet z) ⊆ S) (hb : S ⊆ markedMandelbrotSet z)
    (hp : Perfect S) {T : Set S} (ht : T.Finite) :
    ∃ W : Set S, IsClopen W ∧ (∀ b ∈ W, b.val ∉ mandelbrotSet ∧ b ∉ T) ∧
      Nonempty (W ≃ₜ (ℕ → Bool)) := by
  have : LocallyCompactSpace S := hp.isClosed.locallyCompactSpace
  obtain ⟨c, hc, hn⟩ := exists_exterior_frontier_markedMandelbrotSet hz
  let x : S := ⟨c, ha hc⟩
  obtain ⟨U, ho, hu, htd⟩ := exists_open_totallyDisconnected_of_subset_quadraticSectionLocus
    (differentiable_const z) hb (x := x) hn
  have he : IsOpen ((Subtype.val : S → ℂ) ⁻¹' mandelbrotSetᶜ) :=
    (isClosed_markedMandelbrotSet 0).isOpen_compl.preimage continuous_subtypeVal
  obtain ⟨W, hw, hs, hf⟩ := exists_isClopen_cantor_sdiff_finite (ho.inter he)
    ⟨x, hu, hn⟩ (fun A h ↦ htd A (h.trans inter_subset_left))
    (fun y _ ↦ not_isOpen_singleton_of_preperfect hp.preperfect y) ht
  exact ⟨W, hw, fun _ h ↦ ⟨(hs h).1.2, (hs h).2⟩, hf⟩

/-- All countable groups embed in the stabiliser of the whole part in
the Mandelbrot set together with any specified finite set. -/
theorem exists_injective_action_of_marked_frontier_subset (hz : z ≠ 0)
    (ha : frontier (markedMandelbrotSet z) ⊆ S) (hb : S ⊆ markedMandelbrotSet z)
    (hp : Perfect S) {T : Set S} (ht : T.Finite) (G : Type*) [Group G] [Countable G] :
    ∃ F : G →* (S ≃ₜ S), Injective F ∧
      ∀ g b, b.val ∈ mandelbrotSet ∨ b ∈ T → F g b = b := by
  obtain ⟨W, hw, hs, he⟩ := exists_isClopen_cantor_of_marked_frontier_subset hz ha hb hp ht
  obtain ⟨F, hf, hh⟩ := exists_injective_action_of_isClopen_cantor hw he G
  exact ⟨F, hf, fun g b h ↦ hh g b fun h' ↦ h.elim (hs b h').1 (hs b h').2⟩

/-- The homeomorphism group of each such subspace is uncountable and
nonabelian and has elements of infinite order. -/
theorem homeomorphism_group_of_marked_frontier_subset (hz : z ≠ 0)
    (ha : frontier (markedMandelbrotSet z) ⊆ S) (hb : S ⊆ markedMandelbrotSet z)
    (hp : Perfect S) :
    ¬CountableHomeomorphismGroup S ∧ ¬AbelianHomeomorphismGroup S ∧
      ¬TorsionHomeomorphismGroup S := by
  obtain ⟨W, hw, -, he⟩ :=
    exists_isClopen_cantor_of_marked_frontier_subset hz ha hb hp finite_empty
  exact ⟨not_countableHomeomorphismGroup_of_isClopen_cantor hw he,
    not_abelianHomeomorphismGroup_of_isClopen_cantor hw he,
    not_torsionHomeomorphismGroup_of_isClopen_cantor hw he⟩

/-- In particular every point stabiliser is nontrivial. -/
theorem nontrivial_stabilisers_of_marked_frontier_subset (hz : z ≠ 0)
    (ha : frontier (markedMandelbrotSet z) ⊆ S) (hb : S ⊆ markedMandelbrotSet z)
    (hp : Perfect S) (x : S) : ∃ e : S ≃ₜ S, e x = x ∧ e ≠ Homeomorph.refl S := by
  obtain ⟨F, hf, hh⟩ := exists_injective_action_of_marked_frontier_subset hz ha hb hp
    (finite_singleton x) (Equiv.Perm (Fin 2))
  let g := Equiv.swap (0 : Fin 2) 1
  refine ⟨F g, hh g x (Or.inr rfl), ?_⟩
  have hn : g ≠ 1 := by decide
  exact fun h ↦ hn (hf (h.trans F.map_one.symm))

end TopologyByExample
