/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedBalogh
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
import all TopologyByExample.Spaces.MarkedBalogh

/-!
# Point-countable neighbourhood assignments and the D-property

Close singletons under the countably many indices of neighbourhoods
containing a given point. Well-order the resulting countable pieces
and use the greedy closed discrete kernel argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

namespace PointCountableAssignment

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem hull (V : X → Set X) (hc : ∀ x, {y | x ∈ V y}.Countable) (x : X) :
    ∃ C : Set X, C.Countable ∧ x ∈ C ∧ ∀ a ∈ C, ∀ b, a ∈ V b → b ∈ C := by
  let S : ℕ → Set X := Nat.rec {x} (fun _ T ↦ ⋃ a ∈ T, {b | a ∈ V b})
  have hs (n) : (S n).Countable := by
    induction n with
    | zero => exact countable_singleton x
    | succ k ih => exact ih.biUnion fun a _ ↦ hc a
  refine ⟨⋃ n, S n, countable_iUnion hs, mem_iUnion.mpr ⟨0, rfl⟩, fun a ha b hab ↦ ?_⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp ha
  exact mem_iUnion.mpr ⟨k + 1, mem_iUnion₂.mpr ⟨a, hk, hab⟩⟩

private theorem ordering [T1Space X] (V : X → Set X) (hv : ∀ x, x ∈ V x ∧ IsOpen (V x))
    (hc : ∀ x, {y | x ∈ V y}.Countable) :
    ∃ r : X → X → Prop, WellFounded r ∧
      ∀ x, ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ ∀ y ∈ U, y ≠ x → r x y := by
  classical
  let _ : LinearOrder X := linearOrderOfSTO WellOrderingRel
  have wf : WellFounded ((· < ·) : X → X → Prop) := IsWellOrder.wf (r := WellOrderingRel)
  choose C hC hmem hcl using hull V hc
  choose f hf using fun x ↦ countable_iff_exists_injOn.mp (hC x)
  let A (x : X) := {a | x ∈ C a}
  have hA (x : X) : (A x).Nonempty := ⟨x, hmem x⟩
  let b (x : X) := wf.min (A x) (hA x)
  have hb (x) : x ∈ C (b x) := wf.min_mem (A x) (hA x)
  let key (x) := (b x, f (b x) x)
  let r := InvImage (Prod.Lex ((· < ·) : X → X → Prop) (· < ·)) key
  have hwr : WellFounded r := InvImage.wf key (wf.prod_lex wellFounded_lt)
  refine ⟨r, hwr, fun x ↦ ?_⟩
  let B := {y | y ∈ C (b x) ∧ f (b x) y < f (b x) x}
  have hfin : B.Finite := by
    refine Set.Finite.of_finite_image (f := f (b x)) ?_ ((hf (b x)).mono fun _ h ↦ h.1)
    exact (finite_Iio _).subset (image_subset_iff.mpr fun _ h ↦ h.2)
  refine ⟨V x \ B, ⟨(hv x).1, fun h ↦ lt_irrefl _ h.2⟩,
    (hv x).2.sdiff hfin.isClosed, fun y hy hne ↦ ?_⟩
  have hle : b x ≤ b y := le_of_not_gt (wf.not_lt_min (A x)
    (show b y ∈ A x from hcl _ y (hb y) x hy.1))
  change Prod.Lex _ _ (b x, f (b x) x) (b y, f (b y) y)
  rcases hle.eq_or_lt with he | hl
  · have hy' : y ∈ C (b x) := he.symm ▸ hb y
    rw [← he]
    apply Prod.Lex.right
    exact lt_of_le_of_ne (le_of_not_gt fun h ↦ hy.2 ⟨hy', h⟩)
      fun hh ↦ hne (hf _ hy' (hb x) hh.symm)
  exact Prod.Lex.left _ _ hl

/-- A T₁ space with a point-countable neighbourhood assignment is a D-space. -/
theorem vanDouwen [T1Space X] (V : X → Set X) (hv : ∀ x, x ∈ V x ∧ IsOpen (V x))
    (hc : ∀ x, {y | x ∈ V y}.Countable) : VanDouwenDSpace X := by
  intro N hn
  obtain ⟨r, wf, ho⟩ := ordering V hv hc
  choose U hu hou hr using ho
  let W (x) := N x ∩ U x
  let D : Set X := {x | wf.fix (C := fun _ ↦ Prop)
    (fun y previous ↦ ∀ z, ∀ h : r z y, previous z h → y ∉ W z) x}
  have hd (x) : x ∈ D ↔ ∀ z, r z x → z ∈ D → x ∉ W z := by
    simp only [D, mem_ofPred_eq]
    rw [WellFounded.fix_eq]
  have cover (x) : ∃ z ∈ D, x ∈ W z := by
    by_cases hx : x ∈ D
    · exact ⟨x, hx, (hn x).1, hu x⟩
    rw [hd] at hx
    push Not at hx
    obtain ⟨z, _, hz, h⟩ := hx
    exact ⟨z, hz, h⟩
  have cd : IsClosed D ∧ IsDiscrete D := by
    apply isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
    intro x hx
    obtain ⟨z, hz, h⟩ := cover x
    have ho' : IsOpen (W z) := (hn z).2.inter (hou z)
    have aux (y) (hy : y ∈ W z) (hdy : y ∈ D) : y = z := by
      by_contra hne
      exact (hd y).mp hdy z (hr z y hy.2 hne) hz hy
    by_cases he : x = z
    · obtain ⟨y, ⟨hy, hdy⟩, hne⟩ := accPt_iff_nhds.mp hx _ (ho'.mem_nhds h)
      exact hne ((aux y hy hdy).trans he.symm)
    obtain ⟨y, ⟨⟨hy, hne⟩, hdy⟩, _⟩ := accPt_iff_nhds.mp hx _
      ((ho'.sdiff (isClosed_singleton (x := z))).mem_nhds ⟨h, he⟩)
    exact hne (aux y hy hdy)
  refine ⟨D, cd.1, cd.2, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨z, hz, h⟩ := cover x
  exact mem_iUnion₂.mpr ⟨z, hz, h.1⟩

end PointCountableAssignment

namespace MarkedBalogh

/-- The neighbourhoods given by the marks form a point-countable assignment. -/
theorem vanDouwen : VanDouwenDSpace Space := by
  apply PointCountableAssignment.vanDouwen (fun x ↦ patch x.index (1 + x.height))
  · exact fun x ↦ ⟨by simp [patch, system.own], op _ _⟩
  intro x
  apply ((system.support x.index).biUnion fun a _ ↦
    countable_range (fun n : ℕ ↦ (⟨a, n⟩ : Space))).mono
  rintro ⟨a, n⟩ h
  exact mem_iUnion₂.mpr ⟨a, h.1.ne', n, rfl⟩

end MarkedBalogh

end TopologyByExample
