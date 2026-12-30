/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Space

/-!
# Two disjoint open sets accumulating at the same point

Look at the first difference along a countable list of bits.
Every point is in the closure of both parity classes of the
first difference from its code.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

namespace Data

variable {Y : Type} (D : Data Y) [TopologicalSpace Y]

/-- Every point can be approached through two disjoint open sets. -/
theorem split_open (x : D.Space) :
    ∃ U V : Set D.Space, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ x ∈ closure U ∩ closure V := by
  let e := Infinite.natEmbedding OmegaOne
  let A (n : ℕ) := (fun y ↦ D.code y (e n)) ⁻¹' {D.code x (e n)}
  have hc (n) : IsClopen (A n) :=
    (isClopen_discrete _).preimage ((continuous_apply _).comp D.continuous_code)
  let B (n : ℕ) := (⋂ i ∈ Finset.range n, A i) ∩ (A n)ᶜ
  have ho (n) : IsOpen (B n) :=
    (isOpen_biInter_finset fun i _ ↦ (hc i).isOpen).inter (hc n).isClosed.isOpen_compl
  have hd {n m} (h : n < m) : Disjoint (B n) (B m) :=
    disjoint_left.mpr fun _ hn hm ↦ hn.2 (mem_iInter₂.mp hm.1 n (Finset.mem_range.mpr h))
  let U (b : ℕ) := ⋃ n : ℕ, B (2 * n + b)
  have hu (b) : IsOpen (U b) := isOpen_iUnion fun _ ↦ ho _
  have hl (b) : x ∈ closure (U b) := by
    refine mem_closure_iff.mpr fun V hv hx ↦ ?_
    obtain ⟨F,W,-,hm,hs⟩ := D.rectangle hv hx
    obtain ⟨m,h⟩ := (F.finite_toSet.preimage e.injective.injOn).bddAbove
    let n := 2 * (m + 1) + b
    have hn : e n ∉ F := fun h' ↦ (show m < n by unfold n; omega).not_ge (h h')
    let g (a : OmegaOne) := if a = e n then !(D.code x a) else D.code x a
    let G := insert (e n) ((Finset.range n).image e)
    obtain ⟨r,hr⟩ := (SouslinDowker.ofBinary D.tree).onto ⊥
    change D.tree.height r = ⊥ at hr
    obtain ⟨s,-,hf⟩ := D.force_bits (F ∪ G) g r
      (fun _ _ ha ↦ (not_lt_of_ge bot_le (hr ▸ ha)).elim)
    obtain ⟨z,hz,he⟩ := D.presentation.full s (D.colour x)
    have he' : D.colour z = D.colour x := he
    refine ⟨z,hs z (fun a ha ↦ ?_) (he'.symm ▸ hm),
      mem_iUnion.mpr ⟨m + 1,mem_iInter₂.mpr (fun i hi ↦ ?_),?_⟩⟩
    · exact (hf z hz a (Finset.mem_union_left _ ha)).trans
        (ite_eq_right (show a ≠ e n from fun h' ↦ hn (h' ▸ ha)))
    · have hi' : e i ≠ e n := e.injective.ne (Finset.mem_range.mp hi).ne
      exact (hf z hz (e i) (Finset.mem_union_right _
        (Finset.mem_insert_of_mem (Finset.mem_image_of_mem e hi)))).trans (ite_eq_right hi')
    have ht : D.code z (e n) = g (e n) :=
      hf z hz _ (Finset.mem_union_right _ (Finset.mem_insert_self _ _))
    change D.code z (e n) ≠ D.code x (e n)
    rw [ht]
    simp [g]
  refine ⟨U 0,U 1,hu 0,hu 1,?_,hl 0,hl 1⟩
  refine disjoint_iUnion_left.mpr fun n ↦ disjoint_iUnion_right.mpr fun m ↦ ?_
  rcases lt_or_gt_of_ne (show 2 * n + 0 ≠ 2 * m + 1 by omega) with h | h
  · exact hd h
  exact (hd h).symm

end Data

end TopologyByExample.ProjectiveTree
