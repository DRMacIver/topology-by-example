/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosure.Tails
public import TopologyByExample.Theorems.LayerBases

/-!
# Countably closed sets with a common adherent point

A continuous surjection from a compactum onto a Hausdorff
space admits a point adhering simultaneously to the preimages
of any countable family of dense sets. Apply this to the
Stone–Čech extension of a dense sequence in the cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

/-- Pullbacks of countably many dense sets have a common adherent point. -/
theorem common_adherent {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space Y] [Nonempty Y] {f : X → Y} (hf : Continuous f)
    (hs : Surjective f) {D : ℕ → Set Y} (hd : ∀ i, Dense (D i)) :
    ∃ x, ∀ i, x ∈ closure (f ⁻¹' D i) := by
  let Z : ℕ → Set X := Nat.rec univ fun i S ↦ closure (S ∩ f ⁻¹' D i)
  have hc (i : ℕ) : IsClosed (Z i) := by
    cases i with
    | zero => exact isClosed_univ
    | succ => exact isClosed_closure
  have hm (i : ℕ) : Z (i+1) ⊆ Z i := closure_minimal inter_subset_left (hc i)
  have he (i : ℕ) : f '' Z i = univ := by
    induction i with
    | zero => exact image_univ.trans hs.range_eq
    | succ i ih =>
      have h : D i ⊆ f '' Z (i+1) := by
        intro y hy
        obtain ⟨x,hx,rfl⟩ := show y ∈ f '' Z i by rw [ih]; exact mem_univ _
        exact ⟨x,subset_closure ⟨hx,hy⟩,rfl⟩
      exact eq_univ_of_forall fun y ↦
        closure_minimal h ((hc (i+1)).isCompact.image hf).isClosed (hd i y)
  have hn (i : ℕ) : (Z i).Nonempty :=
    (image_nonempty.mp (by rw [he i]; exact univ_nonempty))
  obtain ⟨x,hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    Z hm hn (hc 0).isCompact hc
  exact ⟨x,fun i ↦ closure_mono (inter_subset_right (s := Z i)) (mem_iInter.mp hx (i+1))⟩

namespace Tails

/-- Cantor cube tails pulled back to the Stone–Čech compactification. -/
theorem beta_rows :
    ∃ H : ℕ → Set (Ultrafilter ℕ), Pairwise (fun i j ↦ Disjoint (H i) (H j)) ∧
      (∀ i, ∀ S ⊆ H i, S.Countable → closure S ⊆ H i) ∧
      ∃ x, ∀ i, x ∈ closure (H i) := by
  have := separable
  obtain ⟨s,hs⟩ := exists_dense_seq Cube
  let f := Ultrafilter.extend s
  have hf : Continuous f := continuous_ultrafilter_extend s
  have hu : Surjective f := by
    have hm : range s ⊆ range f := by
      rintro _ ⟨n,rfl⟩
      exact ⟨pure n,congrFun (ultrafilter_extend_extends s) n⟩
    exact fun x ↦ closure_minimal hm (isCompact_range hf).isClosed (hs x)
  refine ⟨fun i ↦ f ⁻¹' tail i,fun _ _ he ↦ (disjoint he).preimage f,?_,
    common_adherent hf hu dense⟩
  intro i S hm hc x hx
  exact countably_closed i (image_subset_iff.mpr hm) (hc.image f)
    (image_closure_subset_closure_image hf (mem_image_of_mem f hx))

end Tails

end TopologyByExample.SpreadClosure
