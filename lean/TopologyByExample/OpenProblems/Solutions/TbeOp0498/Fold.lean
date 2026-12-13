/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0498.Base

/-!
# Folding the interval coordinate on the pseudo-arc

The two endpoint components in opposite truncations are disjoint by hereditary
indecomposability. Relative clopen neighborhoods of them support a continuous
fold of the interval coordinate, as in the obstruction of Illanes.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0498

open TopologyByExample.PseudoArcConstruction

private def component (L : Set Space) (x : L) :=
  (Subtype.val : L → Space) '' connectedComponent x

private theorem compact_component {L : Set Space} (hL : IsClosed L) (x : L) :
    IsCompact (component L x) := by
  have : CompactSpace L := isCompact_iff_compactSpace.mp hL.isCompact
  exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal

private theorem avoid {L K : Set Space} (hL : IsClosed L) (x : L)
    (hK : IsClosed K) (h : Disjoint K (component L x)) :
    ∃ A : Set Space, IsClosed A ∧ x.val ∈ A ∧ A ⊆ L ∧
      frontier A ⊆ frontier L ∧ Disjoint K A := by
  have : CompactSpace L := isCompact_iff_compactSpace.mp hL.isCompact
  have hd : Disjoint ((Subtype.val : L → Space) ⁻¹' K) (connectedComponent x) :=
    disjoint_left.mpr fun y hy hc => disjoint_left.mp h hy ⟨y, hc, rfl⟩
  rw [connectedComponent_eq_iInter_isClopen] at hd
  obtain ⟨I, hI⟩ := (hK.preimage
    (show Continuous (Subtype.val : L → Space) from continuous_subtypeVal)).isCompact
    |>.elim_finite_subfamily_closed (fun s : {s : Set L // IsClopen s ∧ x ∈ s} => s.val)
      (fun s : {s : Set L // IsClopen s ∧ x ∈ s} => s.property.1.1) hd
  let V := ⋂ s ∈ I, s.val
  have hv : IsClopen V := isClopen_biInter_finset fun s _ => s.property.1
  have hx : x ∈ V := mem_iInter₂.mpr fun s _ => s.property.2
  let A := (Subtype.val : L → Space) '' V
  have ha : IsClosed A := hL.isClosedMap_subtypeVal V hv.1
  have hl : A ⊆ L := by rintro _ ⟨y, _, rfl⟩; exact y.property
  refine ⟨A, ha, ⟨x, hx, rfl⟩, hl, ?_, disjoint_left.mpr ?_⟩
  · obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp hv.2
    intro y hy
    refine ⟨subset_closure (hl (ha.frontier_subset hy)), fun hi => hy.2 ?_⟩
    have hs : U ∩ interior L ⊆ A :=
      fun z hz => ⟨⟨z, interior_subset hz.2⟩, he ▸ hz.1, rfl⟩
    refine interior_maximal hs (hu.inter isOpen_interior) ⟨?_, hi⟩
    obtain ⟨z, hz, rfl⟩ := ha.frontier_subset hy
    exact show z ∈ Subtype.val ⁻¹' U by rwa [he]
  · rintro _ hy ⟨z, hz, rfl⟩
    exact disjoint_left.mp hI hy hz

private theorem opposite_pieces {L R : Set Space} (hL : IsClosed L) (hR : IsClosed R)
    (hp : p ∈ L) (hq : q ∈ R) (hpr : p ∉ R) (hql : q ∉ L) :
    ∃ A B : Set Space, IsClosed A ∧ IsClosed B ∧ p ∈ A ∧ q ∈ B ∧ A ⊆ L ∧ B ⊆ R ∧
      frontier A ⊆ frontier L ∧ frontier B ⊆ frontier R ∧ Disjoint A B := by
  let x : L := ⟨p, hp⟩
  let y : R := ⟨q, hq⟩
  have hcx := compact_component hL x
  have hcy := compact_component hR y
  have h : Disjoint (component R y) (component L x) := by
    refine disjoint_left.mpr fun z hz hw => ?_
    rcases hasNestedSubcontinua _ _ hcy
      (isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
      hcx (isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
      ⟨z, hz, hw⟩ with h | h
    · obtain ⟨w, _, he⟩ := h (show q ∈ component R y from ⟨y, mem_connectedComponent, rfl⟩)
      exact hql (he ▸ w.property)
    · obtain ⟨w, _, he⟩ := h (show p ∈ component L x from ⟨x, mem_connectedComponent, rfl⟩)
      exact hpr (he ▸ w.property)
  obtain ⟨A, ha, hpa, hal, hfa, hd⟩ := avoid hL x hcy.isClosed h
  obtain ⟨B, hb, hqb, hbr, hfb, hab⟩ := avoid hR y ha hd.symm
  exact ⟨A, B, ha, hb, hpa, hqb, hal, hbr, hfa, hfb, hab⟩

/-- The outer arms of the fold are increasing, the middle arm decreasing.
The formulas meet along the two specified levels. -/
theorem fold (u : Space → ℝ) (hu : Continuous u) (hp : u p = 0) (hq : u q = 1)
    (a : ℝ) (ha : 0 < a) (ha' : a < 1 - a) :
    ∃ v : Space → ℝ, Continuous v ∧ v p = 0 ∧ v q = 3 - 4 * a ∧
      ∀ x, (v x = u x ∧ u x ≤ 1 - a) ∨ v x = 2 - 2 * a - u x ∨
        (v x = 2 - 4 * a + u x ∧ a ≤ u x) := by
  classical
  let L := {x | u x ≤ 1 - a}
  let R := {x | a ≤ u x}
  have hl : IsClosed L := isClosed_le hu continuous_const
  have hr : IsClosed R := isClosed_le continuous_const hu
  obtain ⟨A, B, hA, hB, hpa, hqb, hal, hbr, hfa, hfb, hab⟩ :=
    opposite_pieces hl hr (by change u p ≤ 1 - a; linarith)
      (by change a ≤ u q; linarith) (by change ¬ a ≤ u p; linarith)
      (by change ¬ u q ≤ 1 - a; linarith)
  let w := B.piecewise (fun x => 2 - 4 * a + u x) (fun x => 2 - 2 * a - u x)
  have hw : Continuous w := by
    refine continuous_piecewise ?_ (continuous_const.add hu).continuousOn
      (continuous_const.sub hu).continuousOn
    intro x hx
    have h : a ≤ u x := hr.frontier_subset (hfb hx)
    have he : u x = a := le_antisymm (le_of_not_gt fun h' => (hfb hx).2
      (interior_maximal (fun _ h => le_of_lt h) (isOpen_lt continuous_const hu) h')) h
    linarith
  let v := A.piecewise u w
  have hv : Continuous v := by
    refine continuous_piecewise ?_ hu.continuousOn hw.continuousOn
    intro x hx
    have h : u x ≤ 1 - a := hl.frontier_subset (hfa hx)
    have he : u x = 1 - a := le_antisymm h (le_of_not_gt fun h' => (hfa hx).2
      (interior_maximal (fun _ h => le_of_lt h) (isOpen_lt hu continuous_const) h'))
    have hx' := disjoint_left.mp hab (hA.frontier_subset hx)
    simp only [w, piecewise_eq_of_notMem _ _ _ hx']
    linarith
  refine ⟨v, hv, by simp [v, hpa, hp], ?_, ?_⟩
  · have hn : q ∉ A := disjoint_right.mp hab hqb
    simp [v, hn, w, hqb, hq]
    ring
  · intro x
    by_cases hx : x ∈ A
    · exact Or.inl ⟨by simp [v, hx], hal hx⟩
    by_cases hy : x ∈ B
    · exact Or.inr (Or.inr ⟨by simp [v, w, hx, hy], hbr hy⟩)
    · exact Or.inr (Or.inl (by simp [v, w, hx, hy]))

end TopologyByExample.OpenProblems.Solutions.TbeOp0498
