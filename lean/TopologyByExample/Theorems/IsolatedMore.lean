/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.KatetovSubspace
public import TopologyByExample.Spaces.NestedRectangles
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
public import TopologyByExample.Theorems.GridProperties

/-!
# Isolated points and right rays

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.IsolatedMore

/-- Every irrational is isolated. -/
theorem michael : HasIsolatedPoint MichaelLine := by
  refine ⟨MichaelLine.toReal.symm (Real.sqrt 2), MichaelLine.isOpen_singleton ?_⟩
  simpa using irrational_sqrt_two

/-- The outer copy consists of isolated points. -/
theorem circles : HasIsolatedPoint ConcentricCircles :=
  ⟨_, AlexandroffDuplicate.isOpen_singleton_outer (1 : Circle)⟩

/-- The principal ultrafilter at zero is isolated. -/
theorem stone : HasIsolatedPoint (Ultrafilter ℕ) := by
  refine ⟨pure 0, ?_⟩
  have he : ({pure 0} : Set (Ultrafilter ℕ)) = {u | {0} ∈ u} := by
    ext u
    exact ⟨by rintro rfl; exact Ultrafilter.mem_pure.mpr rfl,
      KatetovSubspace.eq_pure_of_singleton_mem⟩
  rw [he]
  exact ultrafilter_isOpen_basic _

/-- Continuous injections from nontrivial connected T₁ spaces miss isolated points. -/
private theorem nonisolated {A X : Type*} [TopologicalSpace A] [T1Space A]
    [PreconnectedSpace A] [Nontrivial A] [TopologicalSpace X] {f : A → X}
    (hc : Continuous f) (hi : Function.Injective f) (a : A) : ¬IsOpen ({f a} : Set X) := by
  intro ho
  have h := ho.preimage hc
  rw [show f ⁻¹' {f a} = {a} from Set.ext fun _ ↦ hi.eq_iff] at h
  obtain ⟨b, hb⟩ := exists_ne a
  exact hb (isPreconnected_univ.subset_isClopen ⟨isClosed_singleton, h⟩
    ⟨a, mem_univ _, rfl⟩ (mem_univ b))

/-- The usual connected interval maps continuously and bijectively onto this space. -/
theorem overlapping : ¬HasIsolatedPoint OverlappingInterval := by
  rintro ⟨x, hx⟩
  have : Nontrivial (Icc (-1 : ℝ) 1) := by
    exact ⟨⟨⟨-1, by norm_num⟩, ⟨1, by norm_num⟩, fun he ↦ by
      have := congrArg Subtype.val he
      norm_num at this⟩⟩
  have : PreconnectedSpace (Icc (-1 : ℝ) 1) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
  exact nonisolated OverlappingInterval.continuous_ofIcc
    OverlappingInterval.toIcc.symm.injective (OverlappingInterval.toIcc x) hx

/-- The parameter space has no isolated points. -/
theorem fan : ¬HasIsolatedPoint PuncturedKnasterKuratowskiFan := by
  rintro ⟨x, hx⟩
  have h := KnasterKuratowski.paramsHomeomorph.isOpenMap _ hx
  rw [image_singleton] at h
  exact KnasterKuratowski.not_isOpen_singleton_params _ h

open OpenExtension in
/-- Neither a point of the indiscrete pair nor the new point can be isolated. -/
theorem extension : ¬HasIsolatedPoint (OpenExtension (WithTopology Bool ⊤)) := by
  rintro ⟨x, hx⟩
  obtain ⟨ha, hb⟩ := isOpen_iff.mp hx
  cases x with
  | point =>
    exact some_ne_point (WithTopology.toTopology ⊤ false)
      (show OpenExtension.some _ ∈ ({point} : Set (OpenExtension (WithTopology Bool ⊤))) from
        (hb rfl).symm ▸ mem_univ _)
  | coe x =>
    rw [show OpenExtension.some ⁻¹' {OpenExtension.some x} =
        {x} from
      Set.ext fun _ ↦ some_injective.eq_iff] at ha
    rcases (IndiscreteTopology.isOpen_iff _).mp ha with h | h
    · exact (singleton_nonempty x).ne_empty h
    · have : Nontrivial (WithTopology Bool ⊤) :=
        ⟨⟨WithTopology.toTopology ⊤ false, WithTopology.toTopology ⊤ true, by simp⟩⟩
      exact Set.singleton_ne_univ _ h

private theorem upper {X : Type*} [LinearOrder X] [Nontrivial X]
    (hg : ∀ a x : X, a < x → IsTop x → ∃ y, a < y ∧ y < x) :
    ¬HasIsolatedPoint (WithUpper X) := by
  rintro ⟨x, hx⟩
  rcases IsUpper.exists_Ioi_subset_of_mem_nhds (hx.mem_nhds (mem_singleton x)) with
    ⟨a, ha, hs⟩ | he
  · have ht : IsTop x := by
      intro y
      by_contra! hy
      exact hy.ne (show y = x from hs (ha.trans hy)).symm
    obtain ⟨y, hy, hyx⟩ := hg a x ha ht
    exact hyx.ne (hs hy)
  · have : Nontrivial (WithUpper X) := inferInstanceAs (Nontrivial X)
    exact singleton_ne_univ _ he

/-- In a dense nontrivial order no open final ray is a singleton. -/
theorem denseOrder {X : Type*} [LinearOrder X] [Nontrivial X] [DenselyOrdered X] :
    ¬HasIsolatedPoint (WithUpper X) :=
  upper fun _ _ h _ ↦ exists_between h

/-- The last point of the convergent ordinal has no predecessor. -/
theorem omega : ¬HasIsolatedPoint (WithUpper (WithTop ℕ)) := by
  apply upper
  intro a x h hx
  rw [hx.eq_top] at h ⊢
  lift a to ℕ using h.ne
  exact ⟨↑(a + 1), WithTop.coe_lt_coe.mpr a.lt_succ_self, WithTop.coe_lt_top _⟩

open RightOrderSourceRepresentatives in
/-- The final reversed natural has an immediate predecessor. -/
theorem joined : HasIsolatedPoint (WithUpper JoinedOrder) := by
  let a : WithUpper JoinedOrder := toLex (Sum.inr (OrderDual.toDual 1))
  let b : WithUpper JoinedOrder := toLex (Sum.inr (OrderDual.toDual 0))
  have he : Ioi a = {b} := by
    ext y
    constructor
    · intro h
      change Sum.Lex (· < ·) (· < ·)
        (Sum.inr (OrderDual.toDual 1) : WithTop ℕ ⊕ ℕᵒᵈ) y at h
      cases h with
      | inr h =>
        have he := Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ h)
        exact congrArg (fun n : ℕ ↦
          (toLex (Sum.inr (OrderDual.toDual n)) : WithUpper JoinedOrder)) he
    · rintro rfl
      exact Sum.Lex.inr (show (OrderDual.toDual 1 : ℕᵒᵈ) < OrderDual.toDual 0 from
        Nat.zero_lt_one)
  exact ⟨b, he ▸ isOpen_Ioi⟩

open NestedRectangles

private theorem side {r : ℝ} (hr : 0 < r) {g : ℝ → ℝ × ℝ}
    (hc : Continuous g) (hi : Function.Injective g)
    (hg : ∀ t, |t| ≤ r → g t ∈ nestedRectangles) (t : ℝ) (ht : |t| ≤ r) :
    ¬IsOpen ({⟨g t, hg t ht⟩} : Set NestedRectangles) := by
  have h : -r < r := neg_lt_self hr
  have : Nontrivial (Icc (-r) r) :=
    ⟨⟨⟨-r, left_mem_Icc.mpr h.le⟩, ⟨r, right_mem_Icc.mpr h.le⟩,
      fun he ↦ h.ne (congrArg Subtype.val he)⟩⟩
  have : PreconnectedSpace (Icc (-r) r) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
  let f : Icc (-r) r → NestedRectangles := fun x ↦ ⟨g x, hg x (abs_le.mpr x.property)⟩
  exact nonisolated (f := f) ((hc.comp continuous_subtypeVal).subtype_mk _)
    (fun _ _ he ↦ Subtype.ext (hi (congrArg Subtype.val he))) ⟨t, abs_le.mp ht⟩

/-- Every point lies on a nondegenerate segment. -/
theorem nested : ¬HasIsolatedPoint NestedRectangles := by
  rintro ⟨⟨⟨x, y⟩, hp⟩, ho⟩
  rcases hp with hl | hp
  · exact side (r := |y| + 1) (by positivity) (g := fun t ↦ (x, t)) (by fun_prop)
      (fun _ _ he ↦ congrArg Prod.snd he) (fun _ _ ↦ Or.inl hl) y (by linarith) ho
  obtain ⟨n, hn⟩ := mem_iUnion.mp hp
  rcases hn with ⟨hx, hy⟩ | ⟨hy, hx⟩
  · exact side (r := (n : ℝ) + 1) (by positivity) (g := fun t ↦ (x, t)) (by fun_prop)
      (fun _ _ he ↦ congrArg Prod.snd he)
      (fun _ ht ↦ Or.inr (mem_iUnion.mpr ⟨n, Or.inl ⟨hx, ht⟩⟩)) y hy ho
  · exact side (halfWidth_pos n) (g := fun t ↦ (t, y)) (by fun_prop)
      (fun _ _ he ↦ congrArg Prod.fst he)
      (fun _ ht ↦ Or.inr (mem_iUnion.mpr ⟨n, Or.inr ⟨hy, ht⟩⟩)) x hx ho

/-- No point is isolated in the upper topology on the unit interval. -/
theorem unit : ¬HasIsolatedPoint (WithUpper (Icc (0 : ℝ) 1)) := denseOrder

/-- The same argument works on the rational unit interval. -/
theorem rat : ¬HasIsolatedPoint (WithUpper (Icc (0 : ℚ) 1)) := by
  have : Nontrivial (Icc (0 : ℚ) 1) :=
    ⟨⟨⟨0, by norm_num⟩, ⟨1, by norm_num⟩, fun he ↦ by
      have := congrArg Subtype.val he
      norm_num at this⟩⟩
  exact denseOrder

end TopologyByExample.IsolatedMore
