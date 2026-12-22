/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotionFork
import all TopologyByExample.Theorems.ArtinianAttachmentProduct
import TopologyByExample.Theorems.ArtinianEnds
import TopologyByExample.Theorems.LeafBundle025

/-!
# One or two marked terminal arms on a product

Attach terminal arms over a closed first coordinate at the generic level.
The number of arms and the number of links respectively determine
collectionwise Hausdorffness and the existence of a marked cut.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {P : X → Prop} {A B H D C : Prop}


open ChainAttachment

/-- Simultaneous tests for the new terminal arms over a marked product. -/
structure ArmTests (X Y E : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E]
    (M : X × Y → Prop) (Q : E → Prop) (H D C : Prop) : Prop extends Agreement E (X × Y) where
  /-- Both choices have closed tips. -/
  closed : HasClosedPoint E
  /-- With one link a connected product acquires a cut. -/
  cuts : HasCutPoint E ↔ PreconnectedSpace (X × Y) ∧ C
  /-- Two arms obstruct separation of a pair of tips. -/
  collectionwise : CollectionwiseHausdorffSpace E ↔ H
  /-- Either choice prevents pseudonormality. -/
  pseudo : ¬PseudonormalSpace E
  /-- Extremal disconnectedness also fails. -/
  extremal : ¬ExtremallyDisconnected E
  /-- Effect on the dimension bound. -/
  dimension : DimAtMostOneSpace E ↔ DimAtMostOneSpace (X × Y) ∧ UltraconnectedSpace Y
  /-- The same closed-point and cut tests apply to the marked points. -/
  marked : Marks Q True True H D (PreconnectedSpace (X × Y) ∧ C)
  /-- Restriction of the group action. -/
  extended : Extension M Q
  /-- Even enlarged fibres cannot restore pseudonormality. -/
  conflict : Conflict Q

variable [Finite X]

private theorem arm_dimension [Nonempty (closedPoints X)] {b : Y} (hb : ∀ y, b ⤳ y)
    {n : ℕ} {m : Fin (n + 1)} (hm : m < ⊤) :
    DimAtMostOneSpace (ChainAttachment (mark (F := X) b) m) ↔
      DimAtMostOneSpace (X × Y) ∧ UltraconnectedSpace Y := by
  refine ⟨fun h ↦ ⟨⟨dimension_restrict h.out⟩, ultra_of_dimension hb hm h⟩, ?_⟩
  rintro ⟨hd, _⟩
  exact ⟨(dimension_iff_of_marks (marks_disjoint hb) (marks_ultra hb) le_rfl).mpr hd.out⟩

variable [T0Space X] [Nontrivial X] [Infinite Y] [ArtinianSpace Y] [T0Space Y]

/-- Choose collectionwise Hausdorffness and, in the connected case, a
cut point independently, with terminal arms over the marked product. -/
theorem product_arms (f : Motion P A B H D C) (hm : B) (g : Y ≃ₜ Y)
    (h : InitialChain Y (Nat.card X)) (hy : ¬HasClosedPoint Y)
    {m : Fin 3} (ht : m < ⊤) (L : Prop) :
    ∃ E : Type u, ∃ _ : TopologicalSpace E, ∃ Q : E → Prop,
      ArmTests X Y E (stripes P g) Q L D (m = 0) := by
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  have : ArtinianSpace (X × Y) := ArtinianSpace.prod
  have : Nonempty (closedPoints X) := finite_closed_nonempty
  have : CollectionwiseHausdorffSpace Y := collectionwiseHausdorff_of_no_closed_point hy
  obtain ⟨b, hb⟩ := (ArtinianEnds.End.generic_of_initial h).out
  let a := mark (F := X) b
  have hn : ¬HasClosedPoint (X × Y) := product_no_closed hy
  obtain ⟨w, -⟩ := product_tests f g h
  have hi : ∃ i, stripes P g (a i) := by
    obtain ⟨_, x, _, _, _, hx, _, _, hx'⟩ := f.low
    exact ⟨⟨x, hx⟩, Or.inl (hx' hm)⟩
  have hg : g b ⤳ b := by simpa using (hb (g.symm b)).map g.continuous
  have he : g b = b := (hg.antisymm (hb _)).eq
  have hd : (∀ i, stripes P g (a i)) = D := by
    rw [← propext f.kernel]
    exact propext ⟨fun hh x hx ↦ (hh ⟨x, hx⟩).resolve_right (not_not.mpr he),
      fun hh i ↦ Or.inl (hh _ i.property)⟩
  by_cases hL : L
  · rw [show L = True from eq_true hL]
    let E := ChainAttachment a m
    obtain ⟨hm', he', hc⟩ := terminal_marks hn product_no_cut ht
      (marks_incomparable b) (marks_permuted h hb) w hi
    rw [hd] at hm'
    have ha : Agreement E (X × Y) := agreement (preserves_of_no_closed ht hn)
      (marks_incomparable b) (marks_permuted h hb)
    refine ⟨E, inferInstance, _, ha, new_closed ht, ?_,
      iff_of_true (collectionwise hn) trivial, not_pseudonormal ht, ?_, arm_dimension hb ht,
      hm', he', hc⟩
    · constructor
      · intro hx
        exact ⟨ha.algebraic.connected.mp hx.toPreconnectedSpace,
          (Fin.zero_le m).eq_or_lt.elim Eq.symm fun h' ↦
            (ChainAttachment.no_cut h' hn product_no_cut hx).elim⟩
      rintro ⟨_, h'⟩
      exact ChainAttachment.hasCutPoint h' ht
    intro hx
    have := (ed_mark_iff hb).mp hx
    obtain ⟨x, _, hnc, _⟩ := f.high
    exact hnc (isClosed_discrete _)
  rw [show L = False from eq_false hL]
  let E := ForkArms.Space a m
  obtain ⟨hm', he', hc⟩ := fork_marks hn product_no_cut ht
    (marks_incomparable b) (marks_permuted h hb) w hi
  rw [hd] at hm'
  have ha : Agreement E (X × Y) := ForkArms.agreement hn ht
    (marks_incomparable b) (marks_permuted h hb)
  refine ⟨E, inferInstance, _, ha, new_closed ht, ?_,
    iff_of_false (ForkArms.not_collectionwise hn ht) id, not_pseudonormal ht,
    ForkArms.not_extremal, ?_, hm', he', hc⟩
  · constructor
    · intro hx
      have hh := ha.algebraic.connected.mp hx.toPreconnectedSpace
      exact ⟨hh, (ForkArms.has_cut_iff hn product_no_cut).mp hx⟩
    rintro ⟨_, h'⟩
    exact (ForkArms.has_cut_iff hn product_no_cut).mpr h'
  have hu := ForkArms.dimension (a := a) (m := m) (d := 1) le_rfl
  exact Iff.trans ⟨fun h ↦ ⟨hu.mp h.out⟩, fun h ↦ ⟨hu.mpr h.out⟩⟩
    (arm_dimension (m := (1 : Fin 4)) hb (by decide))

end TopologyByExample.MarkedFibres.Moving
