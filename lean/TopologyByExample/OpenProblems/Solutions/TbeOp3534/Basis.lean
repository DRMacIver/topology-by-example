/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# Rational boxes and finite supports in `C_p(X)`

Auxiliary facts about the pointwise function space `C_p(X)` used for Tkachuk's question whether an
orthocompact `C_p(X)` must be metacompact: open sets of `C_p(X)` depend on finitely many
coordinates, the rational boxes `cpBox s` (indexed by finite sets of triples in `X × ℚ × ℚ`) refine
every open set, a Tychonoff space admits functions agreeing with a given one on a finite set and
large at a point outside it, and for infinite `X` the index set of rational boxes injects into `X`.

These are standard facts, written up here by the agents.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3534

variable {X : Type*} [TopologicalSpace X]

/-- Evaluation at a point is continuous on `C_p(X)`. -/
theorem continuous_eval (x : X) : Continuous fun h : CpSpace X ↦ h.val x :=
  (continuous_apply x).comp
    (continuous_subtypeVal : Continuous (Subtype.val : {f : X → ℝ // Continuous f} → X → ℝ))

/-- The rational box in `C_p(X)` determined by a finite set of triples `(x, a, b)`: the functions
`h` with `a < h x < b` for every triple. -/
def cpBox (s : Finset (X × ℚ × ℚ)) : Set (CpSpace X) :=
  {h | ∀ p ∈ s, (p.2.1 : ℝ) < h.val p.1 ∧ h.val p.1 < p.2.2}

/-- An open set of `C_p(X)` contains, around each of its points, a set of functions determined by
their values on a finite set. -/
theorem exists_finset_of_isOpen {O : Set (CpSpace X)} (hO : IsOpen O) {f : CpSpace X}
    (hf : f ∈ O) : ∃ (F : Finset X) (u : X → Set ℝ), (∀ x ∈ F, IsOpen (u x) ∧ f.val x ∈ u x) ∧
      ∀ h : CpSpace X, (∀ x ∈ F, h.val x ∈ u x) → h ∈ O := by
  obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
  obtain ⟨F, u, hu, hFu⟩ := isOpen_pi_iff.1 hO' f.val hf
  exact ⟨F, u, hu, fun h hh ↦ hFu fun x hx ↦ hh x hx⟩

/-- The rational boxes form a network for the topology of `C_p(X)`: every open set contains a
rational box around each of its points. -/
theorem exists_cpBox_subset {U : Set (CpSpace X)} (hU : IsOpen U) {f : CpSpace X}
    (hf : f ∈ U) : ∃ s, f ∈ cpBox s ∧ cpBox s ⊆ U := by
  classical
  obtain ⟨F, u, hu, hFu⟩ := exists_finset_of_isOpen hU hf
  have key : ∀ x ∈ F, ∃ q : ℚ × ℚ, (q.1 : ℝ) < f.val x ∧ f.val x < q.2 ∧
      Ioo (q.1 : ℝ) q.2 ⊆ u x := by
    intro x hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hu x hx).1 _ (hu x hx).2
    obtain ⟨a, ha₁, ha₂⟩ := exists_rat_btwn (show f.val x - ε < f.val x by linarith)
    obtain ⟨b, hb₁, hb₂⟩ := exists_rat_btwn (show f.val x < f.val x + ε by linarith)
    refine ⟨(a, b), ha₂, hb₁, fun y hy ↦ hball ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [hy.1, hy.2]
  choose! q hq₁ hq₂ hq₃ using key
  refine ⟨F.image fun x ↦ (x, q x), ?_, ?_⟩
  · simp only [cpBox, Finset.mem_image, mem_ofPred_eq, forall_exists_index, and_imp]
    rintro _ x hx rfl
    exact ⟨hq₁ x hx, hq₂ x hx⟩
  · intro h hh
    refine hFu h fun x hx ↦ hq₃ x hx ?_
    have h' := hh (x, q x) (Finset.mem_image_of_mem _ hx)
    exact ⟨h'.1, h'.2⟩

/-- In `C_p(X)` for a Tychonoff space `X`, a function can be modified away from a finite set to
take an arbitrarily large value at a given point outside it. -/
theorem exists_eqOn_le [T35Space X] (f : CpSpace X) (F : Finset X) {x : X} (hx : x ∉ F)
    (c : ℝ) : ∃ h : CpSpace X, (∀ y ∈ F, h.val y = f.val y) ∧ c ≤ |h.val x| := by
  obtain ⟨φ, hφ, hφx, hφF⟩ := CompletelyRegularSpace.completely_regular x (F : Set X)
    F.finite_toSet.isClosed (by simpa using hx)
  let g : X → ℝ := fun y ↦ 1 - (φ y : ℝ)
  have hg : Continuous g := continuous_const.sub (continuous_subtypeVal.comp hφ)
  refine ⟨⟨fun y ↦ f.val y + (c - f.val x) * g y, f.property.add (continuous_const.mul hg)⟩,
    fun y hy ↦ ?_, ?_⟩
  · have : (φ y : ℝ) = 1 := by simpa using congrArg Subtype.val (hφF hy)
    simp [g, this]
  · simp only [g, hφx, Set.Icc.coe_zero, sub_zero, mul_one, add_sub_cancel]
    exact le_abs_self c

omit [TopologicalSpace X] in
/-- For an infinite space `X` there is an injection from the finite sets of triples
`(x, a, b) : X × ℚ × ℚ` into `X`. -/
theorem exists_injective_finset [Infinite X] :
    ∃ t : Finset (X × ℚ × ℚ) → X, Function.Injective t := by
  have h1 : #(X × ℚ × ℚ) = #X := by
    simp only [mk_prod, lift_id, lift_uzero, Cardinal.mkRat, aleph0_mul_aleph0, lift_aleph0]
    exact Cardinal.mul_eq_left (aleph0_le_mk X) (aleph0_le_mk X) aleph0_ne_zero
  have h2 : #(Finset (X × ℚ × ℚ)) ≤ #X := by rw [mk_finset_of_infinite, h1]
  obtain ⟨t⟩ := h2
  exact ⟨t, t.injective⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3534
