/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.SigmaTightness.Support

/-!
# Finite tests on compact faces of the Σ-product

Fix a dense subspace of the function space and a member g. At each countable ordinal α pick a
fresh coordinate above all earlier bounds and mark it true. For every finite tuple on the face
ending at α there is a function in the dense subspace close to g on that tuple and larger than
g + 1 at the marked point. The open sets of tuples on which a fixed function works cover a
compact finite power of the face. For each arity and accuracy, finitely many functions suffice.

The countable union of the resulting coordinate supports is bounded in ω₁. Future stages change
only coordinates above this bound. The single point marking all chosen coordinates then
witnesses the same inequalities at every stage. This compactness argument removes the need to
enumerate all finite subsets of the Σ-product in ω₁ steps.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.SigmaTightness

/-- Agreement below a coordinate bound determines the function. -/
abbrev Bound (f : CpSpace X) (b : I) :=
  ∀ x y : X, EqOn x.val y.val (Iic b) → f.val x = f.val y

/-- The two function values are close at the given point. -/
abbrev closeAt (f g : CpSpace X) (m : ℕ) (x : X) :=
  dist (f.val x) (g.val x) < 1 / ((m : ℝ) + 1)

private theorem finite_choices (D : Set (CpSpace X)) (hd : Dense D) (g : CpSpace X)
    (a i : I) (hi : a < i) (x : X) (hx : x.val i = true) (n m : ℕ) :
    ∃ G : Finset {f : D // g.val x + 1 < f.val.val x},
      ∀ v : Fin n → (Iic a → Bool), ∃ f ∈ G, ∀ j, closeAt f.val.val g m (face a (v j)) := by
  classical
  let Z := Fin n → (Iic a → Bool)
  let H := {f : D // g.val x + 1 < f.val.val x}
  let U (f : H) : Set Z := ⋂ j, {v | closeAt f.val.val g m (face a (v j))}
  have ho (f : H) : IsOpen (U f) := by
    refine isOpen_iInter_of_finite fun j ↦ isOpen_lt ?_ continuous_const
    exact ((f.val.val.property.comp (continuous_face a)).comp (continuous_apply j)).dist
      ((g.property.comp (continuous_face a)).comp (continuous_apply j))
  have cover (v : Z) : ∃ f : H, v ∈ U f := by
    let V : Set (CpSpace X) := {f | g.val x + 1 < f.val x} ∩
      ⋂ j, {f | closeAt f g m (face a (v j))}
    have ev (z : X) : Continuous (fun f : CpSpace X ↦ f.val z) :=
      (continuous_apply z).comp continuous_subtypeVal
    have hV : IsOpen V := (isOpen_lt continuous_const (ev x)).inter
      (isOpen_iInter_of_finite fun j ↦ isOpen_lt ((ev _).dist continuous_const) continuous_const)
    let bump (t : Bool) : ℝ := if t = true then 2 else 0
    let g' : CpSpace X := ⟨fun z ↦ g.val z + bump (z.val i),
      g.property.add ((continuous_of_discreteTopology (f := bump)).comp
        ((continuous_apply i).comp continuous_subtypeVal))⟩
    have hg' : g' ∈ V := by
      constructor
      · change g.val x + 1 < g.val x + bump (x.val i)
        simp [bump, hx]
      · apply mem_iInter.mpr
        intro j
        change closeAt g' g m (face a (v j))
        have hpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
        simpa [closeAt, g', face, hi.not_ge, bump] using hpos
    obtain ⟨f, hfD, hf⟩ := hd.exists_mem_open hV ⟨g', hg'⟩
    exact ⟨⟨⟨f, hfD⟩, hf.1⟩, mem_iInter.mpr fun j ↦ mem_iInter.mp hf.2 j⟩
  obtain ⟨G, hG⟩ := isCompact_univ.elim_finite_subcover U ho
    (fun v _ ↦ mem_iUnion.mpr (cover v))
  refine ⟨G, fun v ↦ ?_⟩
  obtain ⟨f, hfG, hf⟩ := mem_iUnion₂.mp (hG (mem_univ v))
  exact ⟨f, hfG, mem_iInter.mp hf⟩

/-- Compact finite powers of each face reduce all finite tests to countably many functions. -/
theorem stage (D : Set (CpSpace X)) (hd : Dense D) (g : CpSpace X)
    (u : CpSpace X → I) (a i : I) (hi : a < i) (x : X) (hx : x.val i = true) :
    ∃ b : I, i ≤ b ∧ u g ≤ b ∧ ∀ n m (v : Fin n → (Iic a → Bool)),
      ∃ f ∈ D, u f ≤ b ∧ g.val x + 1 < f.val x ∧
        ∀ j, closeAt f g m (face a (v j)) := by
  classical
  choose G hG using finite_choices D hd g a i hi x hx
  let H := {f : D // g.val x + 1 < f.val.val x}
  have hcount : (⋃ n, ⋃ m, (G n m : Set H)).Countable :=
    countable_iUnion fun n ↦ countable_iUnion fun m ↦ (G n m).finite_toSet.countable
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (hcount.image (fun f : H ↦ u f.val.val))
  refine ⟨max (max i (u g)) c, (le_max_left ..).trans (le_max_left ..),
    (le_max_right ..).trans (le_max_left ..), fun n m v ↦ ?_⟩
  obtain ⟨f, hf, hfc⟩ := hG n m v
  exact ⟨f.val.val, f.val.property, (hc (mem_image_of_mem _
    (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨m, hf⟩⟩))).trans (le_max_right ..), f.property, hfc⟩


/-- The point carrying all earlier marked coordinates as well as the current marker. -/
private def marked (a : I) (prev : (j : I) → j < a → I × I) (i : I) : X := by
  classical
  let J := insert i (range fun j : Iio a ↦ (prev j.val j.property).1)
  haveI : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact ⟨fun j ↦ decide (j ∈ J), by
    apply ((countable_range (fun j : Iio a ↦ (prev j.val j.property).1)).insert i).mono
    intro j hj
    exact of_decide_eq_true hj⟩

private theorem marked_self (a : I) (prev : (j : I) → j < a → I × I) (i : I) :
    (marked a prev i).val i = true := by classical simp [marked]

/-- A single ambient point whose extended evaluation oscillates in every finite-coordinate
neighbourhood of the specified member of a dense subspace. -/
theorem exists_bad_point (D : Set (CpSpace X)) (hd : Dense D) (g : CpSpace X)
    (u : CpSpace X → I) (hu : ∀ f, Bound f (u f)) :
    ∃ p : Cube, ∀ (s : Finset X) (m : ℕ),
      ∃ f ∈ D, g.val (truncate (u g) p) + 1 < f.val (truncate (u f) p) ∧
        ∀ x ∈ s, closeAt f g m x := by
  classical
  let R (a i b : I) (x : X) := i ≤ b ∧ u g ≤ b ∧ ∀ n m (v : Fin n → (Iic a → Bool)),
    ∃ f ∈ D, u f ≤ b ∧ g.val x + 1 < f.val x ∧ ∀ j, closeAt f g m (face a (v j))
  have step (a : I) (prev : (j : I) → j < a → I × I) :
      ∃ z : I × I, (∀ j (hj : j < a), (prev j hj).2 < z.1) ∧
        R a z.1 z.2 (marked a prev z.1) := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable
      (countable_range (fun j : Iio a ↦ (prev j.val j.property).2))
    obtain ⟨i, hi⟩ := exists_gt (max c a)
    have hai : a < i := (le_max_right ..).trans_lt hi
    obtain ⟨b, hb⟩ := stage D hd g u a i hai (marked a prev i) (marked_self ..)
    exact ⟨(i, b), fun j hj ↦ (hc (mem_range_self (⟨j, hj⟩ : Iio a))).trans_lt
      ((le_max_left ..).trans_lt hi), hb⟩
  let build (a : I) (prev : (j : I) → j < a → I × I) := (step a prev).choose
  let z : I → I × I := wellFounded_lt.fix build
  have spec (a : I) :
      (∀ j < a, (z j).2 < (z a).1) ∧ R a (z a).1 (z a).2
        (marked a (fun j _ ↦ z j) (z a).1) := by
    have h := (step a (fun j _ ↦ z j)).choose_spec
    have hz : z a = build a (fun j _ ↦ z j) := WellFounded.fix_eq _ _ _
    convert h using 1 <;> rw [hz]
  let p : Cube := fun i ↦ decide (i ∈ range fun j ↦ (z j).1)
  have same (a : I) (j : I) (hj : j ≤ (z a).2) :
      (marked a (fun k _ ↦ z k) (z a).1).val j = p j := by
    simp only [marked, p, mem_insert_iff, mem_range, Subtype.exists]
    congr 1
    apply propext
    constructor
    · rintro (h | ⟨k, _, hk⟩)
      · exact ⟨a, h.symm⟩
      · exact ⟨k, hk⟩
    · rintro ⟨k, rfl⟩
      rcases lt_trichotomy k a with h | rfl | h
      · exact Or.inr ⟨k, h, rfl⟩
      · exact Or.inl rfl
      · exact False.elim (((spec k).1 a h).not_ge hj)
  have eval_eq (a : I) (f : CpSpace X) (hf : u f ≤ (z a).2) :
      f.val (marked a (fun j _ ↦ z j) (z a).1) = f.val (truncate (u f) p) :=
    hu f _ _ fun j hj ↦ (same a j (hj.trans hf)).trans (truncate_of_le p hj).symm
  refine ⟨p, fun s m ↦ ?_⟩
  choose bound hbound using mem_face
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (s.finite_toSet.countable.image bound)
  let e := s.equivFin.symm
  let v (j : Fin s.card) (k : Iic a) := (e j).val.val k
  have hv (j) : face a (v j) = (e j).val := by
    apply Subtype.ext
    funext k
    by_cases hk : k ≤ a
    · simp [face, v, hk]
    · simp only [face, hk, ↓reduceDIte]
      exact (hbound (e j).val k ((ha (mem_image_of_mem bound (e j).property)).trans_lt
        (lt_of_not_ge hk))).symm
  obtain ⟨f, hf, hfb, hfx, hfj⟩ := (spec a).2.2.2 s.card m v
  refine ⟨f, hf, ?_, fun x hx ↦ ?_⟩
  · rwa [← eval_eq a f hfb, ← eval_eq a g (spec a).2.2.1]
  · obtain ⟨j, hj⟩ := e.surjective (⟨x, hx⟩ : s)
    simpa [hv, hj] using hfj j

end TopologyByExample.OpenProblems.Solutions.SigmaTightness
