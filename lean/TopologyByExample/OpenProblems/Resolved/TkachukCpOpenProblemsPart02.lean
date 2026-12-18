/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster, Lucas Wiman
-/
module

import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Fintype.Order
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.ContinuousMap.Bounded.Basic
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.TietzeExtension
public import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems
public import Mathlib.Order.CompletePartialOrder
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.NatEmbedding
import Mathlib.Topology.Order.Separable
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.Theorems.Consolidated.TbeOp0442
public import TopologyByExample.Theorems.Consolidated.TbeOp0838Part02

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02`

Consolidated from 35 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SigmaTightness/Construction.lean
section _Consolidated_001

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
        simp only [hx, ↓reduceIte, add_lt_add_iff_left, Nat.one_lt_ofNat, bump]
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
    (marked a prev i).val i = true := by classical simp only [marked, mem_insert_iff, mem_range,
        Subtype.exists, mem_Iio, Bool.decide_or, decide_true, Bool.true_or]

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
    · simp only [face, dite_eq_ite, Bool.ite_false_right, hk, decide_true, Bool.true_and, v]
    · simp only [face, hk, ↓reduceDIte]
      exact (hbound (e j).val k ((ha (mem_image_of_mem bound (e j).property)).trans_lt
        (lt_of_not_ge hk))).symm
  obtain ⟨f, hf, hfb, hfx, hfj⟩ := (spec a).2.2.2 s.card m v
  refine ⟨f, hf, ?_, fun x hx ↦ ?_⟩
  · rwa [← eval_eq a f hfb, ← eval_eq a g (spec a).2.2.1]
  · obtain ⟨j, hj⟩ := e.surjective (⟨x, hx⟩ : s)
    simpa only [gt_iff_lt, one_div, hv, hj] using hfj j

end TopologyByExample.OpenProblems.Solutions.SigmaTightness

end
end _Consolidated_001

-- Source: TbeOp0306/Oscillation.lean
section _Consolidated_002

/-!
# Countable tests and oscillation

One continuous function of a real variable can take both values zero and
one on every member of a countable collection of sets unbounded above.
We apply this observation to a countable list of tests for a family of
continuous maps defined on Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.AnalyticHost

private theorem closed_range {f : ℕ → ℝ} (hf : ∀ n : ℕ, (n : ℝ) ≤ f n) :
    IsClosed (range f) := by
  refine isClosed_iff_frequently.mpr fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_gt x
  have hp : ∃ᶠ y in 𝓝 x, y ∈ f '' Iio n := by
    apply (hx.and_eventually (gt_mem_nhds hn)).mono
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    exact ⟨i, show i < n by exact_mod_cast ((hf i).trans_lt hi), rfl⟩
  exact image_subset_range _ _ (isClosed_iff_frequently.mp
    ((finite_Iio n).image f).isClosed _ hp)

/-- Simultaneous oscillation on a sequence of subsets unbounded above. -/
private theorem oscillate_seq (D : ℕ → Set ℝ) (h : ∀ n, ¬ BddAbove (D n)) :
    ∃ g : C(ℝ, ℝ), ∀ n, (∃ x ∈ D n, g x = 0) ∧ ∃ y ∈ D n, g y = 1 := by
  have step (n : ℕ) (l : ℝ) :
      ∃ x ∈ D n, ∃ y ∈ D n, (n : ℝ) ≤ x ∧ l < x ∧ x < y := by
    obtain ⟨x, hx, h₁⟩ := not_bddAbove_iff.mp (h n) (max (n : ℝ) l)
    obtain ⟨y, hy, h₂⟩ := not_bddAbove_iff.mp (h n) x
    exact ⟨x, hx, y, hy, (max_lt_iff.mp h₁).1.le, (max_lt_iff.mp h₁).2, h₂⟩
  choose x hx y hy h₀ h₁ h₂ using step
  let a : ℕ → ℝ := Nat.rec (motive := fun _ ↦ ℝ) 0 y
  let p := fun n ↦ x n (a n)
  let q := fun n ↦ y n (a n)
  have hap (n : ℕ) : a n < p n := h₁ n _
  have hpq (n : ℕ) : p n < q n := h₂ n _
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ (hap n).trans (hpq n)
  have disj : Disjoint (range p) (range q) := by
    rw [disjoint_left]
    rintro _ ⟨n, rfl⟩ ⟨m, hm⟩
    rcases lt_or_ge m n with hmn | hnm
    · exact ((ha.monotone hmn).trans_lt (hap n)).ne hm
    · exact ((hpq n).trans_le (ha.monotone (Nat.succ_le_succ hnm))).ne hm.symm
  obtain ⟨g, hg, hg', -⟩ := exists_continuous_zero_one_of_isClosed
    (closed_range (f := p) fun n ↦ h₀ n _) (closed_range (f := q) fun n ↦
      (h₀ n _).trans (hpq n).le) disj
  exact ⟨g, fun n ↦ ⟨⟨p n, hx n _, hg (mem_range_self _)⟩, q n, hy n _, hg' (mem_range_self _)⟩⟩

/-- Use the same scalar function for all the unbounded tests. -/
public theorem oscillate {I X : Type} [Countable I] (D : I → Set X) (h : X → ℝ) :
    ∃ g : C(ℝ, ℝ), ∀ i, ¬ BddAbove (h '' D i) →
      (∃ x ∈ D i, g (h x) = 0) ∧ ∃ y ∈ D i, g (h y) = 1 := by
  let J := {i : I // ¬ BddAbove (h '' D i)}
  cases isEmpty_or_nonempty J with
  | inl he => exact ⟨0, fun i hi ↦ (he.false ⟨i, hi⟩).elim⟩
  | inr hn =>
    obtain ⟨f, hf⟩ := exists_surjective_nat J
    obtain ⟨g, hg⟩ := oscillate_seq (fun n ↦ h '' D (f n).val) fun n ↦ (f n).property
    refine ⟨g, fun i hi ↦ ?_⟩
    obtain ⟨n, hn'⟩ := hf ⟨i, hi⟩
    have hs := hg n
    rw [hn'] at hs
    obtain ⟨⟨_, ⟨x, hx, rfl⟩, h₀⟩, _, ⟨y, hy, rfl⟩, h₁⟩ := hs
    exact ⟨⟨x, hx, h₀⟩, y, hy, h₁⟩

/-- A test is a finite list of basic opens marked low or high. -/
public abbrev Test := Finset (countableBasis (ℕ → ℕ) × Bool)

/-- Only countably many tests are needed. -/
public theorem countable_test : Countable Test := by
  have := (countable_countableBasis (ℕ → ℕ)).to_subtype
  infer_instance

/-- The low and high sets overlap, but neither contains both 0 and a number above 3/4. -/
@[expose] public def mark (d : Bool) (x : ℝ) : Prop := if d then x < 3 / 4 else 1 / 4 < x

/-- All points in a basic open of the test have values with the indicated mark. -/
@[expose] public def passes (u : (ℕ → ℕ) → ℝ) (T : Test) : Prop :=
  ∀ t ∈ T, ∀ p ∈ t.1.val, mark t.2 (u p)

/-- The test covers the compact box below a given parameter. -/
@[expose] public def covers (T : Test) (a : ℕ → ℕ) : Prop :=
  ∀ p ≤ a, ∃ t ∈ T, p ∈ t.1.val

/-- For any compact box, some test covers the box and is passed by the given function. -/
public theorem exists_test {u : (ℕ → ℕ) → ℝ} (hu : Continuous u) (a : ℕ → ℕ) :
    ∃ T : Test, covers T a ∧ passes u T := by
  let J := {t : countableBasis (ℕ → ℕ) × Bool // ∀ p ∈ t.1.val, mark t.2 (u p)}
  have hc : IsCompact (Iic a) := isCompact_pi_infinite fun i ↦ (finite_Iic (a i)).isCompact
  have hsub : Iic a ⊆ ⋃ t : J, t.val.1.val := by
    intro p _
    have hm : ∃ d, IsOpen {p | mark d (u p)} ∧ mark d (u p) := by
      by_cases h : u p < 3 / 4
      · exact ⟨true, isOpen_lt hu continuous_const, h⟩
      · exact ⟨false, isOpen_lt continuous_const hu, show 1 / 4 < u p by linarith⟩
    obtain ⟨d, ho, hd⟩ := hm
    obtain ⟨B, hb, hp, hs⟩ :=
      (isBasis_countableBasis _).exists_subset_of_mem_open (a := p) hd ho
    exact mem_iUnion.mpr ⟨⟨(⟨B, hb⟩, d), fun _ h ↦ hs h⟩, hp⟩
  obtain ⟨L, hl⟩ := hc.elim_finite_subcover (fun t : J ↦ t.val.1.val)
    (fun t ↦ (isBasis_countableBasis _).isOpen t.val.1.property) hsub
  classical
  refine ⟨L.image Subtype.val, fun p hp ↦ ?_, fun t ht ↦ ?_⟩
  · obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hl hp)
    exact ⟨i.val, Finset.mem_image_of_mem _ hi, hm⟩
  · obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp ht
    exact i.property

end TopologyByExample.OpenProblems.AnalyticHost

end _Consolidated_002

-- Source: TbeOp0442/Cardinals.lean
section _Consolidated_003

/-!
# Cardinal bounds from discrete sets and open neighbourhoods

A singleton cover bounds the spread by the hereditary Lindelöf degree.
For the upper bound, recursively choosing uncovered points would give
a right-separated sequence of length `ω₂`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo
noncomputable section

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]

private def CoverBound (Y : Type) [TopologicalSpace Y] (κ : Cardinal) : Prop :=
  ∀ U : Set (Set Y), (∀ u ∈ U, IsOpen u) → ⋃₀ U = Set.univ →
    ∃ V ⊆ U, #V ≤ κ ∧ ⋃₀ V = Set.univ

private theorem coverBound_mk (Y : Type) [TopologicalSpace Y] : CoverBound Y #Y := by
  intro U _ hU
  choose f hf hx using sUnion_eq_univ_iff.mp hU
  exact ⟨range f, range_subset_iff.mpr hf, mk_range_le,
    sUnion_eq_univ_iff.mpr fun x ↦ ⟨f x, mem_range_self x, hx x⟩⟩

private theorem discrete_le (D : Set Y) (hd : IsDiscrete D) : #D ≤ topLindelofDegree D := by
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  change #D ≤ sInf {κ | CoverBound D κ}
  refine le_csInf ⟨_, coverBound_mk D⟩ fun κ hκ ↦ ?_
  let U := range (fun x : D ↦ ({x} : Set D))
  have hc : ⋃₀ U = Set.univ :=
    sUnion_eq_univ_iff.mpr fun x ↦ ⟨{x}, mem_range_self x, rfl⟩
  obtain ⟨V, hv, hle, he⟩ := hκ U (fun _ _ ↦ isOpen_discrete _) hc
  have hsingle (x : D) : {x} ∈ V := by
    obtain ⟨u, hu, hx⟩ := sUnion_eq_univ_iff.mp he x
    obtain ⟨y, rfl⟩ := hv hu
    rw [show x = y from hx]
    exact hu
  let e : D → V := fun x ↦ ⟨{x}, hsingle x⟩
  have hi : Function.Injective e := fun _ _ h ↦ singleton_injective (congrArg Subtype.val h)
  exact (mk_le_of_injective hi).trans hle

/-- Spread is bounded by hereditary Lindelöf degree, also for empty or finite spaces. -/
theorem spread_le_hL : topSpread Y ≤ topHereditaryLindelof Y := by
  have hb : BddAbove (range (fun D : Set Y ↦ topLindelofDegree D)) := by
    refine ⟨#Y, ?_⟩
    rintro _ ⟨D, rfl⟩
    exact (show topLindelofDegree D ≤ #D from csInf_le' (coverBound_mk D)).trans
      (mk_set_le _)
  refine csSup_le' ?_
  rintro _ ⟨D, hd, rfl⟩
  exact (discrete_le D hd).trans (le_ciSup hb D)

/-- An embedded discrete family witnesses a lower bound on spread. -/
theorem le_spread (D : Set Y) (hd : IsDiscrete D) : #D ≤ topSpread Y := by
  refine le_csSup ⟨#Y, ?_⟩ ⟨D, hd, rfl⟩
  rintro _ ⟨s, -, rfl⟩
  exact mk_set_le _

/-- Transport the lower bound on spread through a homeomorphism. -/
theorem spread_le_of_homeomorph (h : Y ≃ₜ Z) : topSpread Y ≤ topSpread Z := by
  refine csSup_le' ?_
  rintro _ ⟨s, hs, rfl⟩
  let e : s → h '' s := fun x ↦ ⟨h x.val, mem_image_of_mem _ x.property⟩
  have hi : Function.Injective e := fun _ _ he ↦
    Subtype.ext (h.injective (congrArg Subtype.val he))
  exact (mk_le_of_injective hi).trans (le_spread _ (hs.image h.isInducing))

/-- No sequence of points with open neighbourhoods of length `ω₂` is
right-separated. -/
def Hit (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ (f : Omega2 → Y) (U : Omega2 → Set Y), (∀ i, IsOpen (U i)) → (∀ i, f i ∈ U i) →
    ∃ i j, i < j ∧ f j ∈ U i

/-- The absence of long right-separated sequences bounds the hereditary
Lindelöf degree. -/
theorem hL_le_of_hit (hh : Hit Y) : topHereditaryLindelof Y ≤ ℵ₁ := by
  refine ciSup_le' fun D ↦ csInf_le' ?_
  intro U ho hc
  choose u hu hx using sUnion_eq_univ_iff.mp hc
  choose V hv he using fun x ↦ isOpen_induced_iff.mp (ho (u x) (hu x))
  by_contra hn
  have next (i : Omega2) (g : ∀ j, j < i → D) :
      ∃ x : D, ∀ j (h : j < i), x ∉ u (g j h) := by
    by_contra! ha
    let v := fun j : Iio i ↦ u (g j.val j.property)
    refine hn ⟨range v, range_subset_iff.mpr fun j ↦ hu _, mk_range_le.trans (mk_Iio_le _),
      sUnion_eq_univ_iff.mpr fun x ↦ ?_⟩
    obtain ⟨j, hj, hy⟩ := ha x
    exact ⟨_, mem_range_self (⟨j, hj⟩ : Iio i), hy⟩
  let step (i) (g) := (next i g).choose
  let f : Omega2 → D := wellFounded_lt.fix step
  obtain ⟨i, j, hij, ht⟩ := hh (fun i ↦ (f i).val) (fun i ↦ V (f i)) (fun i ↦ hv _)
    (fun i ↦ show f i ∈ Subtype.val ⁻¹' V (f i) by rw [he]; exact hx _)
  have ht' : f j ∈ u (f i) := by rw [← he]; exact ht
  have eq : f j = step j (fun k _ ↦ f k) := wellFounded_lt.fix_eq step j
  rw [eq] at ht'
  exact (next j (fun k _ ↦ f k)).choose_spec i hij ht'

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0442

end
end _Consolidated_003

-- Source: TbeOp0442/Plane.lean
section _Consolidated_004

/-!
# Copies of the plane with line-valued transition maps

Use the whole plane for each copy. For a finite family of scalar tests,
the segment joining a minimum to a maximum on the test points sees all
the tested values. Tietze extension then supplies a single continuous
line-valued map preserving them. A countable dense family of such maps
suffices to meet open conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo
noncomputable section

/-- The parameter space for each copy. -/
abbrev Plane := ℝ × ℝ

/-- Parametrization of the line through two points, possibly coincident. -/
def along (v w : Plane) (t : ℝ) : Plane := v + t • (w - v)

/-- A map taking values on one line. -/
def OnLine (u : Plane → Plane) : Prop :=
  ∃ v w : Plane, ∀ x, ∃ t, u x = along v w t

/-- Continuous maps of the plane with collinear images. -/
abbrev LineMap := ↥{u : C(Plane, Plane) | OnLine u}

private theorem zero_onLine : OnLine (fun _ ↦ 0) :=
  ⟨0, 0, fun _ ↦ ⟨0, by simp only [along, sub_self, smul_zero, add_zero]⟩⟩

local instance : Nonempty LineMap := ⟨⟨⟨_, continuous_const⟩, zero_onLine⟩⟩

/-- A fixed countable family, to be indexed by the coloring. -/
def sample (n : ℕ) : LineMap := (exists_dense_seq LineMap).choose n

/-- A single member of the countable family meets any finitely many open
conditions jointly met by some line-valued continuous map. -/
theorem sample_hits {ι : Type} (s : Finset ι) (t : ι → Plane) (U : ι → Set Plane)
    (u : LineMap) (h : ∀ x ∈ s, IsOpen (U x) ∧ u.val (t x) ∈ U x) :
    ∃ n, ∀ x ∈ s, (sample n).val (t x) ∈ U x := by
  let V := fun x ↦ {v : LineMap | v.val (t x) ∈ U x}
  have ho : IsOpen (⋂ x ∈ s, V x) := by
    refine isOpen_biInter_finset fun x hx ↦ ?_
    exact (h x hx).1.preimage ((continuous_eval_const (t x)).comp continuous_subtypeVal)
  have hd : DenseRange sample := (exists_dense_seq LineMap).choose_spec
  obtain ⟨n, hn⟩ := hd.exists_mem_open ho
    ⟨u, mem_iInter₂.mpr fun x hx ↦ (h x hx).2⟩
  exact ⟨n, fun x hx ↦ mem_iInter₂.mp hn x hx⟩

/-- A continuous real function on the plane can be preserved at finitely
many points by precomposition with a map into a line. -/
theorem scalar_tests (f : Plane → ℝ) (hf : Continuous f) (s : Finset Plane) :
    ∃ u : LineMap, ∀ x ∈ s, f (u.val x) = f x := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | hs
  · exact ⟨sample 0, by simp⟩
  obtain ⟨v, -, hv⟩ := s.exists_min_image f hs
  obtain ⟨w, -, hw⟩ := s.exists_max_image f hs
  have hc : Continuous (along v w) := by unfold along; fun_prop
  have h (x : s) : ∃ t, f (along v w t) = f x := by
    apply intermediate_value_univ (0 : ℝ) 1 (hf.comp hc)
    simp only [Function.comp_apply, along, zero_smul, add_zero, one_smul, add_sub_cancel]
    exact ⟨hv _ x.property, hw _ x.property⟩
  choose a ha using h
  have : DiscreteTopology s := isDiscrete_iff_discreteTopology.mp s.finite_toSet.isDiscrete
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq s.finite_toSet.isClosed
    (⟨a, continuous_of_discreteTopology⟩ : C(s, ℝ))
  refine ⟨⟨⟨along v w ∘ g, hc.comp g.continuous⟩, v, w, fun x ↦ ⟨g x, rfl⟩⟩,
    fun x hx ↦ ?_⟩
  have he : g x = a ⟨x, hx⟩ := ContinuousMap.congr_fun hg ⟨x, hx⟩
  change f (along v w (g x)) = f x
  rw [he]
  exact ha ⟨x, hx⟩

variable (c : Omega2 → Omega2 → ℕ)

/-- Coordinate `j` on the plane indexed by `i`. -/
def coord (i j : Omega2) : Plane → Plane :=
  if i = j then id else if i < j then (sample (c i j)).val else fun _ ↦ 0

theorem coord_self (i) : coord c i i = id := by simp only [coord, ↓reduceIte]

theorem coord_above {i j} (h : i < j) : coord c i j = (sample (c i j)).val := by
  simp only [coord, h.ne, ↓reduceIte, h, mem_ofPred_eq]

theorem coord_below {i j} (h : j < i) : coord c i j = fun _ ↦ 0 := by
  simp only [coord, h.ne', ↓reduceIte, h.not_gt]

theorem coord_continuous (i j) : Continuous (coord c i j) := by
  rcases lt_trichotomy i j with h | rfl | h
  · rw [coord_above c h]
    exact (sample _).val.continuous
  · rw [coord_self]
    exact continuous_id
  · rw [coord_below c h]
    exact continuous_const

theorem coord_onLine {i j} (h : i ≠ j) : OnLine (coord c i j) := by
  rcases h.lt_or_gt with hh | hh
  · rw [coord_above c hh]
    exact (sample _).property
  · rw [coord_below c hh]
    exact zero_onLine

/-- Applying a coordinate map to a line-valued map still gives a line-valued map. -/
def composed (i j : Omega2) (u : LineMap) : LineMap := by
  refine ⟨⟨coord c i j ∘ u.val, (coord_continuous c i j).comp u.val.continuous⟩, ?_⟩
  change OnLine (coord c i j ∘ u.val)
  by_cases h : i = j
  · rw [h, coord_self]
    exact u.property
  · obtain ⟨v, w, he⟩ := coord_onLine c h
    exact ⟨v, w, fun t ↦ he (u.val t)⟩

/-- The union of the copies of the plane, with the subspace topology from the product. -/
def carrier : Set (Omega2 → Plane) :=
  {x | ∃ (i : Omega2) (t : Plane), ∀ j, x j = coord c i j t}

/-- The point parametrized by `t` on the `i`-th copy of the plane. -/
def point (i : Omega2) (t : Plane) : carrier c :=
  ⟨fun j ↦ coord c i j t, i, t, fun _ ↦ rfl⟩

theorem point_continuous (i) : Continuous (point c i) :=
  (continuous_pi fun j ↦ coord_continuous c i j).subtype_mk _

theorem point_exists (x : carrier c) : ∃ i t, point c i t = x := by
  obtain ⟨i, t, he⟩ := x.property
  exact ⟨i, t, Subtype.ext (funext fun j ↦ (he j).symm)⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0442

end
end _Consolidated_004

-- Source: TbeOp0838/Control.lean
section _Consolidated_005

/-!
# Continuous maps on dense subspaces of products

A real-valued continuous map on a dense subspace has countable support. Where all
countable projections are full this gives an extension to the product. A second
application, to a clopen partition of the dense family of functions, only needs
continuity along paths whose traces in the indicated coordinates are realized.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

variable {J A E : Type} [TopologicalSpace A] [SecondCountableTopology A]
  [TopologicalSpace E] {ρ : E → J → A} {u : E → ℝ}

/-- Open neighborhoods of function values can be enforced by matching points of
ambient open sets on the specified coordinates. -/
def Controls (ρ : E → J → A) (u : E → ℝ) (D : Set J) : Prop :=
  ∀ x U, U ∈ 𝓝 (u x) → ∃ V : Set (J → A), IsOpen V ∧ ρ x ∈ V ∧
    ∀ y z, z ∈ V → EqOn (ρ y) z D → u y ∈ U

theorem exists_controls (hr : IsInducing ρ) (hd : DenseRange ρ) (hu : Continuous u) :
    ∃ D : Set J, D.Countable ∧ Controls ρ u D := by
  obtain ⟨B, hb, -, hB⟩ := exists_countable_basis ℝ
  have := hb.to_subtype
  choose V hv hvu using fun b : B ↦
    hr.isOpen_iff.mp ((hB.isOpen b.property).preimage hu)
  choose S hs hs' using fun b ↦ support_open (hv b)
  refine ⟨⋃ b, S b, countable_iUnion hs, ?_⟩
  intro x U hU
  obtain ⟨W, hw, hcw, hwU⟩ := exists_mem_nhds_isClosed_subset hU
  obtain ⟨b, hb', hx, hbw⟩ := hB.mem_nhds_iff.mp hw
  let a : B := ⟨b, hb'⟩
  have hxa : ρ x ∈ V a := by
    change x ∈ ρ ⁻¹' V a
    rw [hvu]
    exact hx
  refine ⟨V a, hv a, hxa, fun y z hz he ↦ hwU ?_⟩
  have hcl := hs' a z hz (ρ y) (he.mono (subset_iUnion S a))
  by_contra hno
  obtain ⟨P, hp, heq⟩ := hr.isOpen_iff.mp (hcw.isOpen_compl.preimage hu)
  have hy : ρ y ∈ P := by
    change y ∈ ρ ⁻¹' P
    rw [heq]
    exact hno
  obtain ⟨t, ht, hv'⟩ := hd.exists_mem_open (hp.inter (hv a))
    (mem_closure_iff.mp hcl P hp hy)
  have htb : t ∈ ρ ⁻¹' V a := hv'
  have htp : t ∈ ρ ⁻¹' P := ht
  rw [heq] at htp
  rw [hvu] at htb
  exact htp (hbw htb)

omit [SecondCountableTopology A] [TopologicalSpace E] in
theorem Controls.eq {D : Set J} (h : Controls ρ u D) {x y} (e : EqOn (ρ x) (ρ y) D) :
    u x = u y := by
  by_contra hne
  obtain ⟨_, -, hy, hv⟩ := h y {u x}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hne))
  exact hv x _ hy e rfl

omit [SecondCountableTopology A] [TopologicalSpace E] in
/-- A choice of representatives need not itself be continuous. Matching a continuous
map on the controlling coordinates suffices for continuity after applying u. -/
theorem Controls.comp {D : Set J} (h : Controls ρ u D) {T : Type} [TopologicalSpace T]
    (v : T → E) {z : T → J → A} (hz : Continuous z)
    (he : ∀ t, EqOn (ρ (v t)) (z t) D) : Continuous (u ∘ v) := by
  classical
  refine continuous_iff_continuousAt.mpr fun t U hU ↦ ?_
  obtain ⟨V, hv, ht, hv'⟩ := h (v t) U hU
  let g := fun b ↦ D.piecewise (z b) (ρ (v t))
  have hc : Continuous g := by
    refine continuous_pi fun j ↦ ?_
    by_cases hj : j ∈ D
    · simpa only [g, Function.comp_def, piecewise_eq_of_mem _ _ _ hj] using
        (continuous_apply j).comp hz
    simp only [g, piecewise_eq_of_notMem _ _ _ hj, continuous_const]
  have hg : g t = ρ (v t) := by
    funext j
    by_cases hj : j ∈ D
    · exact (piecewise_eq_of_mem _ _ _ hj).trans (he t hj).symm
    exact piecewise_eq_of_notMem _ _ _ hj
  change (u ∘ v) ⁻¹' U ∈ 𝓝 t
  refine mem_of_superset (hc.continuousAt.preimage_mem_nhds
    (hv.mem_nhds (hg.symm ▸ ht))) ?_
  intro b hb
  exact hv' (v b) _ hb fun j hj ↦ (he b hj).trans (piecewise_eq_of_mem _ _ _ hj).symm

/-- Projecting onto every countable subproduct ensures extension to the full product. -/
theorem exists_extension (hr : IsInducing ρ) (hd : DenseRange ρ)
    (hall : ∀ D : Set J, D.Countable → ∀ z : J → A, ∃ x : E, EqOn (ρ x) z D)
    (hu : Continuous u) :
    ∃ (D : Set J) (H : (J → A) → ℝ), D.Countable ∧ Continuous H ∧
      (∀ x, H (ρ x) = u x) ∧ ∀ x y, EqOn x y D → H x = H y := by
  obtain ⟨D, hc, h⟩ := exists_controls hr hd hu
  choose v hv using hall D hc
  refine ⟨D, u ∘ v, hc, h.comp v continuous_id hv, fun x ↦ h.eq (hv _), ?_⟩
  exact fun x y e ↦ h.eq ((hv x).trans (e.trans (hv y).symm))

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end
end _Consolidated_005

-- Source: WeakPoints.lean
section _Consolidated_006

/-!
# Pseudocompactness of the weak P-points of the natural number remainder

The OK ultrafilter extending the row filter can be pushed through disjoint selections
from any given sequence of infinite sets of natural numbers. Each neighborhood of the
resulting weak P-point meets arbitrarily late selected rows in infinitely many points.
This forces a continuous real function on the weak P-points to be bounded.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.WeakPoints

open Set Filter Topology TopologicalSpace Function LinkedFilters LinkedMatrix StoneCechRemainder

private abbrev W := {p : StoneCechRemainder // SpecialPoints.IsWeakPPoint p}

private theorem map_ok {ι : Type} {u : Ultrafilter Ground} (h : IsOKUltrafilter ι u)
    {e : Ground → ℕ} (he : Injective e) : IsOKUltrafilter ι (u.map e) := by
  intro U hU
  obtain ⟨V, hV, hVU⟩ := h (fun n ↦ e ⁻¹' U n) hU
  refine ⟨fun x ↦ e '' V x, fun x ↦ ?_, fun E hE ↦ ?_⟩
  · change e ⁻¹' (e '' V x) ∈ u
    simpa only [he.preimage_image] using hV x
  · apply ((hVU E hE).image e).subset
    rintro z ⟨hzV, hzU⟩
    obtain ⟨i, hi⟩ := hE
    obtain ⟨a, _, rfl⟩ := mem_iInter₂.mp hzV i hi
    refine ⟨a, ⟨mem_iInter₂.mpr fun j hj ↦ ?_, hzU⟩, rfl⟩
    obtain ⟨y, hy, ha⟩ := mem_iInter₂.mp hzV j hj
    simpa only [he ha] using hy

private theorem select_rows (A : ℕ → Set ℕ) (hA : ∀ n, (A n).Infinite) :
    ∃ e : Ground → ℕ, Injective e ∧ ∀ z, e z ∈ A z.1 := by
  classical
  let d : Ground ≃ ℕ := Classical.choice (Cardinal.eq.mp
    ((Cardinal.mk_eq_aleph0 Ground).trans Cardinal.mk_nat.symm))
  have H (n k : ℕ) : ∃ j ∈ A (d.symm n).1, k < j := by
    obtain ⟨j, hj, h⟩ := (hA (d.symm n).1).exists_notMem_finset (Finset.range (k+1))
    exact ⟨j, hj, by simpa only [Finset.mem_range, not_lt, Nat.succ_le_iff] using h⟩
  choose next hnext hlt using H
  let v : ℕ → ℕ := Nat.rec (next 0 0) fun n x ↦ next (n+1) x
  have hmono : StrictMono v := strictMono_nat_of_lt_succ fun n ↦ hlt _ _
  have hv (n : ℕ) : v n ∈ A (d.symm n).1 := by
    cases n with
    | zero => exact hnext _ _
    | succ n => exact hnext _ _
  exact ⟨v ∘ d, hmono.injective.comp d.injective, fun z ↦ by simpa using hv (d z)⟩

private theorem row_point (A : ℕ → Set ℕ) (hA : ∀ n, (A n).Infinite) :
    ∃ p : W, (∀ C : Set ℕ, (∀ n, A n ⊆ C) → C ∈ p.val.val) ∧
      ∀ B ∈ p.val.val, ∀ N : ℕ, ∃ r ≥ N, (B ∩ A r).Infinite := by
  classical
  obtain ⟨e, he, heA⟩ := select_rows A hA
  obtain ⟨u, hu, hOK⟩ := exists_row_ok_ultrafilter
  have hfree : (u.map e : Filter ℕ) ≤ cofinite := by
    intro s hs
    change e ⁻¹' s ∈ u
    apply hu
    apply rowFilter_le_cofinite
    exact mem_cofinite.mpr (by
      simpa only [preimage_compl] using (mem_cofinite.mp hs).preimage he.injOn)
  let p : StoneCechRemainder := ⟨u.map e, by
    rintro ⟨n, hn⟩
    have h := hfree (finite_singleton n).compl_mem_cofinite
    rw [← hn] at h
    simp at h⟩
  let : Uncountable Index := Cardinal.aleph0_lt_mk_iff.mp
    (by rw [cardinal_index]; exact Cardinal.aleph0_lt_continuum)
  have hp : SpecialPoints.IsOKPoint Index p := (map_ok hOK he).isOKPoint
  refine ⟨⟨p, hp.isWeakPPoint⟩, fun C hc ↦ ?_, fun B hB N ↦ ?_⟩
  · change e ⁻¹' C ∈ u
    exact mem_of_superset univ_mem fun z _ ↦ hc _ (heA z)
  · change e ⁻¹' B ∈ u at hB
    by_contra! hfin
    let T : Set Ground := e ⁻¹' B ∩ {z | N ≤ z.1}
    have hT : T ∈ u := inter_mem hB (hu (row_tail_mem N))
    apply (compl_notMem hT) (hu (row_finite_compl_mem ?_))
    intro r
    by_cases hr : N ≤ r
    · apply ((hfin r hr).preimage (f := fun v : Node ↦ e (r,v))
        (he.comp (Prod.mk_right_injective r)).injOn).subset
      exact fun v hv ↦ ⟨hv.1, heA (r,v)⟩
    · apply finite_empty.subset
      exact fun _ hv ↦ hr hv.2

private theorem weak_in_basic {A : Set ℕ} (hA : A.Infinite) : ∃ p : W, A ∈ p.val.val := by
  obtain ⟨p, h, _⟩ := row_point (fun _ ↦ A) (fun _ ↦ hA)
  exact ⟨p, h A fun _ ↦ Subset.rfl⟩

private theorem has_basic (p : W) {U : Set W} (hU : U ∈ 𝓝 p) :
    ∃ B ∈ p.val.val, ∀ w : W, B ∈ w.val.val → w ∈ U := by
  have h := (isTopologicalBasis_basic.induced ((↑) : W → StoneCechRemainder)).mem_nhds_iff.mp hU
  obtain ⟨_, ⟨_, ⟨B, rfl⟩, rfl⟩, hp, h⟩ := h
  exact ⟨B, hp, fun _ hw ↦ h hw⟩

private theorem bounded_above (f : C(W, ℝ)) : BddAbove (range f) := by
  by_contra hn
  have H (n : ℕ) : ∃ A : Set ℕ, A.Infinite ∧ ∀ w : W, A ∈ w.val.val → (n : ℝ) < f w := by
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := not_bddAbove_iff.mp hn n
    obtain ⟨A, hA, h⟩ := has_basic x ((isOpen_lt continuous_const f.continuous).mem_nhds hx)
    exact ⟨A, fun hfin ↦ notMem_of_finite x.val hfin hA, h⟩
  choose A hAi hA using H
  obtain ⟨p, _, hp⟩ := row_point A hAi
  obtain ⟨N, hN⟩ := exists_nat_gt (f p)
  obtain ⟨B, hB, hBound⟩ := has_basic p
    ((isOpen_lt f.continuous continuous_const).mem_nhds hN)
  obtain ⟨r, hr, hrinf⟩ := hp B hB N
  obtain ⟨w, hw⟩ := weak_in_basic hrinf
  exact (hBound w (inter_mem_iff.mp hw).1).not_ge
    (((Nat.cast_le.mpr hr).trans (hA r w (inter_mem_iff.mp hw).2).le))


private theorem weak_pseudocompact : PseudocompactSpace W := by
  refine ⟨fun f ↦ ⟨bounded_above f, ?_⟩⟩
  obtain ⟨b, hb⟩ := bounded_above (-f)
  refine ⟨-b, ?_⟩
  rintro _ ⟨x, rfl⟩
  have H : -f x ≤ b := hb (mem_range_self (f := ⇑(-f)) x)
  linarith

private theorem weak_infinite : Infinite W := by
  choose f hf using fun n ↦ weak_in_basic (infinite_natPairColumn n)
  apply Infinite.of_injective f
  intro n m heq
  by_contra hne
  have hm : natPairColumn m ∈ (f n).val.val := heq ▸ hf m
  have hh := inter_mem (hf n) hm
  rw [(disjoint_natPairColumn hne).inter_eq] at hh
  exact empty_notMem _ hh

/-- The subspace of weak P-points in the catalogue model of the remainder. -/
abbrev CW := {p : BetaNatRemainder // IsWeakPPoint p}

/-- The catalogue model of the weak P-points is infinite and pseudocompact. -/
theorem catalogue_properties : PseudocompactSpace CW ∧ Infinite CW := by
  let P (B : Set (Ultrafilter ℕ)) : Prop :=
    PseudocompactSpace {p : B // IsWeakPPoint p} ∧ Infinite {p : B // IsWeakPPoint p}
  let source : Set (Ultrafilter ℕ) := (range pure)ᶜ
  let target : Set (Ultrafilter ℕ) := {u | SetTheory.IsFreeUltrafilter u}
  have H : P source := ⟨weak_pseudocompact, weak_infinite⟩
  have heq : source = target := by
    ext u
    constructor
    · intro hu
      rcases u.le_cofinite_or_eq_pure with h | ⟨n, hn⟩
      · exact h
      · exact (hu ⟨n, hn.symm⟩).elim
    · intro hu
      rintro ⟨n, hn⟩
      have h := hu (finite_singleton n).compl_mem_cofinite
      rw [← hn] at h
      simp only [Ultrafilter.coe_pure, mem_pure, mem_compl_iff, mem_singleton_iff,
          not_true_eq_false] at h
  exact (heq ▸ H : P target)

/-- Some countable subset of the weak P-points of the natural number remainder
admits no continuous extender on bounded real-valued functions. -/
theorem disproved :
    ¬ TkachukCpOpenProblems.WeakPPointsBetaNatRemainderCountableContinuousExtender := by
  intro h
  have hfin := TbeOp2318.proved_continuousExtender CW inferInstance catalogue_properties.1 h
  exact (not_finite_iff_infinite.mpr catalogue_properties.2) hfin

/-- The same countable-subspace obstruction excludes linear continuous extenders. -/
theorem disproved_linear :
    ¬ TkachukCpOpenProblems.WeakPPointsBetaNatRemainderCountableLinearExtender := by
  intro h
  apply disproved
  intro A hA
  obtain ⟨φ, hφ⟩ := h A hA
  exact ⟨φ, hφ.1⟩

end TopologyByExample.OpenProblems.Solutions.WeakPoints

end
end _Consolidated_006

-- Source: CpBetaOmegaOne/Basic.lean
section _Consolidated_007

/-!
# Indicator functions on the space of ultrafilters on `ω₁`

Notation for the counterexample to submetacompactness of `C_p(βω₁)`. Here `βω₁` is the space
`Ultrafilter OmegaOne` of ultrafilters on the set of countable ordinals with its Stone topology,
a compact Hausdorff space (the same type as `TopologyByExample.StoneCechOmegaOne.Space`).

* `chi A`: the indicator function of the clopen set `{p | A ∈ p}`, an element of `C_p(βω₁)`;
* `tail`: the ultrafilters containing no initial segment `Iio α` (the uniform ultrafilters);
* `rank p`: for `p ∉ tail`, the least `β` with `Iio β ∈ p`, so that `Iio β ∈ p ↔ rank p ≤ β`;
* `vanish`: the closed set of functions vanishing on `tail`;
* `neOneBelow b`: the open set of functions different from `1` at some principal ultrafilter
  `pure i` with `i < b`.

The sets `neOneBelow b` together with the complement of `vanish` cover `C_p(βω₁)`
(`sUnion_cover`). These are standard facts, written up here by the agents.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

/-- The space `βω₁` of ultrafilters on the countable ordinals. -/
abbrev BetaOmegaOne : Type := Ultrafilter OmegaOne

/-- The indicator function of the clopen set `{p | A ∈ p}` of `βω₁`, as an element of
`C_p(βω₁)`. -/
noncomputable def chi (A : Set OmegaOne) : CpSpace BetaOmegaOne := by
  classical
  exact ⟨fun p ↦ if A ∈ p then 1 else 0, continuous_const.if (fun p hp ↦ by
    rw [IsClopen.frontier_eq ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩] at hp
    exact hp.elim) continuous_const⟩

/-- The value of `chi A` at `p` is `1` if `A ∈ p` and `0` otherwise. -/
theorem chi_apply (A : Set OmegaOne) (p : BetaOmegaOne) [Decidable (A ∈ p)] :
    (chi A).val p = if A ∈ p then 1 else 0 := by
  simp only [chi]; congr

/-- The uniform ultrafilters: those containing no initial segment `Iio α`. -/
def tail : Set BetaOmegaOne := {p | ∀ α, Iio α ∉ p}

/-- For an ultrafilter outside `tail`, the least `β` with `Iio β ∈ p`. -/
noncomputable def rank (p : BetaOmegaOne) : OmegaOne := by
  classical
  exact if h : ∃ β, Iio β ∈ p then wellFounded_lt.min {β | Iio β ∈ p} h
    else Classical.arbitrary _

/-- Outside `tail`, an initial segment `Iio β` belongs to `p` exactly when `rank p ≤ β`. -/
theorem mem_iff_rank_le {p : BetaOmegaOne} (hp : p ∉ tail) {β : OmegaOne} :
    Iio β ∈ p ↔ rank p ≤ β := by
  have h : ∃ β, Iio β ∈ p := by simpa only [tail, mem_ofPred_eq, not_forall, not_not] using hp
  simp only [rank, h, ↓reduceDIte]
  exact ⟨fun hβ ↦ not_lt.1 (wellFounded_lt.not_lt_min {β | Iio β ∈ p} (x := β) hβ),
    fun hle ↦ mem_of_superset (wellFounded_lt.min_mem {β | Iio β ∈ p} h) (Iio_subset_Iio hle)⟩

/-- The functions vanishing on `tail`. -/
def vanish : Set (CpSpace BetaOmegaOne) := {g | ∀ p ∈ tail, g.val p = 0}

/-- The functions different from `1` at some `pure i` with `i < b`. -/
def neOneBelow (b : OmegaOne) : Set (CpSpace BetaOmegaOne) :=
  {g | ∃ i < b, g.val (pure i) ≠ 1}

/-- The functions vanishing on `tail` form a closed set. -/
theorem isClosed_vanish : IsClosed vanish := by
  simp only [vanish, ofPred_forall]
  exact isClosed_biInter fun p _ ↦ isClosed_eq (TbeOp3534.continuous_eval p) continuous_const

/-- Each `neOneBelow b` is open. -/
theorem isOpen_neOneBelow (b : OmegaOne) : IsOpen (neOneBelow b) := by
  have : neOneBelow b = ⋃ i ∈ Iio b, {g | g.val (pure i) ≠ 1} := by
    ext g; simp only [neOneBelow, ne_eq, mem_ofPred_eq, mem_Iio, mem_iUnion, exists_prop]
  rw [this]
  exact isOpen_biUnion fun i _ ↦ isOpen_ne_fun (TbeOp3534.continuous_eval _) continuous_const

/-- The indicator of a bounded set vanishes on `tail`. -/
theorem chi_mem_vanish {A : Set OmegaOne} {c : OmegaOne} (hA : A ⊆ Iio c) : chi A ∈ vanish := by
  classical
  intro p hp
  have : A ∉ p := fun h ↦ hp c (mem_of_superset h hA)
  rw [chi_apply]; simp only [this, ↓reduceIte]

/-- The value of `chi A` at the principal ultrafilter `pure i`. -/
theorem chi_apply_pure (A : Set OmegaOne) (i : OmegaOne) [Decidable (i ∈ A)] :
    (chi A).val (pure i) = if i ∈ A then 1 else 0 := by
  classical
  rw [chi_apply]; simp only [Ultrafilter.mem_pure]

/-- The indicator of `Iio α` is different from `1` at some `pure i`, `i < ℓ`, iff `α < ℓ`. -/
theorem chi_Iio_mem_neOneBelow_iff {α ℓ : OmegaOne} : chi (Iio α) ∈ neOneBelow ℓ ↔ α < ℓ := by
  classical
  simp only [neOneBelow]
  constructor
  · rintro ⟨i, hi, hne⟩
    rw [chi_apply_pure] at hne
    exact (not_lt.1 fun h ↦ hne (by simp only [mem_Iio, h, ↓reduceIte])).trans_lt hi
  · exact fun h ↦ ⟨α, h, by rw [chi_apply_pure]; simp⟩

/-- An ultrafilter containing every final segment, hence in `tail`. -/
theorem tail_nonempty : tail.Nonempty := by
  refine ⟨Ultrafilter.of atTop, fun α hα ↦ ?_⟩
  have h2 : Ici α ∈ Ultrafilter.of (atTop : Filter OmegaOne) :=
    Ultrafilter.of_le _ (Ici_mem_atTop α)
  simpa only [Iio_inter_Ici, lt_self_iff_false, not_false_eq_true, Ico_eq_empty,
      empty_notMem] using inter_mem hα h2

/-- The sets `neOneBelow b` and the complement of `vanish` cover `C_p(βω₁)`. -/
theorem sUnion_cover : ⋃₀ (range neOneBelow ∪ {vanishᶜ}) = univ := by
  refine eq_univ_of_forall fun g ↦ ?_
  by_cases hg : g ∈ vanish
  · by_contra hcov
    have h1 : ∀ i, g.val (pure i) = 1 := fun i ↦ by
      obtain ⟨b, hb⟩ := exists_gt i
      by_contra hne
      exact hcov ⟨neOneBelow b, Or.inl ⟨b, rfl⟩, i, hb, hne⟩
    have : g.val = fun _ ↦ 1 := denseRange_pure.equalizer g.property continuous_const (funext h1)
    obtain ⟨p, hp⟩ := tail_nonempty
    have := hg p hp
    simp_all
  · exact ⟨vanishᶜ, Or.inr rfl, hg⟩

end TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

end
end _Consolidated_007

-- Source: TbeOp0843/Basic.lean
section _Consolidated_008

/-!
# Finite witnesses for a pointwise function space homeomorphism

Our tests draw on Okunev's method as developed in M. Krupski's paper
*On the t-equivalence relation* (arXiv:1207.6699, §2). We compare with the image of zero,
allowing a homeomorphism that need not preserve zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp3534

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0843

noncomputable section

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B]

/-- A neighborhood of the zero function with the same tolerance on every coordinate. -/
def small (R : Set B) (δ : ℝ) : Set (CpSpace B) :=
  {g | ∀ y ∈ R, |g.val y| < δ}

/-- The origin of a pointwise function space. -/
def zero (B : Type) [TopologicalSpace B] : CpSpace B := ⟨fun _ ↦ 0, continuous_const⟩

/-- A test failing the desired bound at a point of the target. -/
def bad (e : CpSpace B ≃ₜ CpSpace A) (g : CpSpace B) : Set A :=
  {a | 1 < |(e g).val a - (e (zero B)).val a|}

/-- The coordinates in `R` control the reading at `a`. -/
def Witness (e : CpSpace B ≃ₜ CpSpace A) (δ : ℝ) (a : A) (R : Set B) : Prop :=
  ∀ g ∈ small R δ, a ∉ bad e g

variable {e : CpSpace B ≃ₜ CpSpace A} {δ : ℝ} {a : A}

theorem Witness.mono {R S : Set B} (h : Witness e δ a R) (hRS : R ⊆ S) :
    Witness e δ a S := fun g hg ↦ h g fun y hy ↦ hg y (hRS hy)

theorem isOpen_bad (e : CpSpace B ≃ₜ CpSpace A) (g : CpSpace B) : IsOpen (bad e g) :=
  isOpen_lt continuous_const ((e g).property.sub (e (zero B)).property).abs

theorem isOpen_small (R : Finset B) (δ : ℝ) : IsOpen (small (R : Set B) δ) := by
  have h : small (R : Set B) δ = ⋂ y ∈ R, {g : CpSpace B | |g.val y| < δ} := by
    ext g
    simp only [small, SetLike.mem_coe, mem_ofPred_eq, mem_iInter]
  rw [h]
  exact isOpen_biInter_finset fun y _ ↦ isOpen_lt (continuous_eval y).abs continuous_const

/-- Finite coordinates determine membership locally, when exact agreement is available. -/
theorem finite_agreement {U : Set (CpSpace B)} (ho : IsOpen U) {f : CpSpace B} (hf : f ∈ U) :
    ∃ D : Finset B, ∀ g : CpSpace B, (∀ y ∈ D, g.val y = f.val y) → g ∈ U := by
  obtain ⟨D, _, hD, h⟩ := exists_finset_of_isOpen ho hf
  exact ⟨D, fun g hg ↦ h g (fun y hy ↦ (hg y hy).symm ▸ (hD y hy).2)⟩

/-- Every point has a finite witness with a tolerance from a countable family. -/
theorem has_witness (e : CpSpace B ≃ₜ CpSpace A) (a : A) :
    ∃ (m : ℕ) (D : Finset B), Witness e (1 / ((m : ℝ) + 1)) a (↑D) := by
  let U := {g : CpSpace B | |(e g).val a - (e (zero B)).val a| < 1}
  have ho : IsOpen U := isOpen_lt
    (((continuous_eval a).comp e.continuous).sub continuous_const).abs continuous_const
  obtain ⟨D, u, hu, hD⟩ :=
    exists_finset_of_isOpen ho (f := zero B) (by simp [U])
  have h : (⋂ y ∈ D, u y) ∈ 𝓝 (0 : ℝ) :=
    (isOpen_biInter_finset fun y hy ↦ (hu y hy).1).mem_nhds
      (mem_iInter₂.mpr fun y hy ↦ (hu y hy).2)
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp h
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hr
  refine ⟨m, D, fun g hg ↦ ?_⟩
  have hgU : g ∈ U := hD g fun y hy ↦ mem_iInter₂.mp (hb (show g.val y ∈ Metric.ball 0 r by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero]
    exact (hg y hy).trans hm)) y hy
  change |(e g).val a - (e (zero B)).val a| < 1 at hgU
  exact not_lt_of_ge hgU.le

/-- A finite set and a closed set it misses can be separated by a continuous real function. -/
theorem cutoff [T35Space B] (D : Finset B) (U : Set B) (hU : IsOpen U) (hD : ↑D ⊆ U) :
    ∃ v : B → ℝ, Continuous v ∧ (∀ x, v x ∈ Icc (0 : ℝ) 1) ∧ (∀ x ∈ D, v x = 0) ∧
      ∀ x ∉ U, v x = 1 := by
  choose! f hf h0 h1 using fun d (hd : d ∈ D) ↦
    CompletelyRegularSpace.completely_regular_isOpen d U hU (hD hd)
  refine ⟨fun x ↦ ∏ d ∈ D, (f d x : ℝ),
    continuous_finsetProd _ fun d hd ↦ continuous_subtypeVal.comp (hf d hd), ?_, ?_, ?_⟩
  · intro x
    exact ⟨Finset.prod_nonneg fun d _ ↦ (f d x).property.1,
      Finset.prod_le_one₀ (fun d _ ↦ (f d x).property.1) fun d _ ↦ (f d x).property.2⟩
  · intro x hx
    exact Finset.prod_eq_zero hx (by simp only [h0 x hx, Icc.coe_zero])
  · intro x hx
    exact Finset.prod_eq_one fun d hd ↦ by simp only [h1 d hd (show x ∈ Uᶜ from hx), Pi.one_apply,
        Icc.coe_one]

/-- For a fixed finite set of input readings there is a finite set of target points
outside whose arbitrary open neighborhood a single test can be made to fail. -/
theorem finite_control [T35Space A] (e : CpSpace B ≃ₜ CpSpace A) (hδ : 0 < δ)
    (R : Finset B) :
    ∃ D : Finset A, ∀ U : Set A, IsOpen U → ↑D ⊆ U →
      ∃ g ∈ small (R : Set B) δ, ∀ b ∉ U, b ∈ bad e g := by
  obtain ⟨D, hD⟩ := finite_agreement (e.isOpenMap _ (isOpen_small R δ))
    (show e (zero B) ∈ e '' small (R : Set B) δ from
      ⟨zero B, fun _ _ ↦ by simpa only [zero, abs_zero] using hδ, rfl⟩)
  refine ⟨D, fun U hU hDU ↦ ?_⟩
  obtain ⟨v, hv, _, hz, ho⟩ := cutoff D U hU hDU
  let g : CpSpace A := ⟨fun x ↦ (e (zero B)).val x + 2 * v x,
    (e (zero B)).property.add (continuous_const.mul hv)⟩
  obtain ⟨f, hf, hfg⟩ := hD g (fun x hx ↦ by simp only [hz x hx, mul_zero, add_zero, g])
  refine ⟨f, hf, fun b hb ↦ ?_⟩
  change 1 < |(e f).val b - (e (zero B)).val b|
  rw [hfg]
  simp only [ho b hb, mul_one, add_sub_cancel_left, Nat.abs_ofNat, Nat.one_lt_ofNat, g]

/-- At a failed test, one can force a reading in any prescribed neighborhood of
a finite set of extra coordinates. -/
theorem force_extra [T35Space B] (hδ : 0 < δ) {R : Finset B}
    (hR : ¬ Witness e δ a (↑R)) :
    ∃ J : Finset B, Disjoint J R ∧ ∀ W : Set B, IsOpen W → ↑J ⊆ W →
      ∃ g : CpSpace B, a ∈ bad e g ∧ ∀ b ∉ W, |g.val b| < δ := by
  classical
  unfold Witness at hR
  push Not at hR
  obtain ⟨f, hf, hfa⟩ := hR
  have ho : IsOpen {g : CpSpace B | a ∈ bad e g} := isOpen_lt continuous_const
    (((continuous_eval a).comp e.continuous).sub continuous_const).abs
  obtain ⟨D, hd⟩ := finite_agreement ho (f := f) hfa
  refine ⟨D \ R, Finset.disjoint_left.mpr (fun _ h ↦ (Finset.mem_sdiff.mp h).2), fun W hW hDW ↦ ?_⟩
  let U := W ∪ {z | |f.val z| < δ}
  obtain ⟨v, hv, vb, h0, h1⟩ := cutoff D U
    (hW.union (isOpen_lt f.property.abs continuous_const)) (by
      intro z hz
      by_cases h : z ∈ R
      · exact Or.inr (hf z h)
      · exact Or.inl (hDW (Finset.mem_sdiff.mpr ⟨hz, h⟩)))
  let g : CpSpace B := ⟨fun x ↦ f.val x * (1 - v x), f.property.mul (continuous_const.sub hv)⟩
  refine ⟨g, hd g (fun x hx ↦ by simp only [h0 x hx, sub_zero, mul_one, g]), fun b hb ↦ ?_⟩
  by_cases h : |f.val b| < δ
  · change |f.val b * (1 - v b)| < δ
    rw [abs_mul, abs_of_nonneg (sub_nonneg.mpr (vb b).2)]
    exact lt_of_le_of_lt (mul_le_of_le_one_right (abs_nonneg _) (sub_le_self _ (vb b).1)) h
  · have hn : b ∉ U := fun h' ↦ h (h'.resolve_left hb)
    simpa [g, h1 b hn] using hδ

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0843

end
end _Consolidated_008

-- Source: TbeOp3534/Main.lean
section _Consolidated_009

/-!
# An orthocompact `C_p(X)` is metacompact

For a Tychonoff space `X`, if `C_p(X)` is orthocompact (every open cover has an open
interior-preserving refinement) then `C_p(X)` is metacompact.

For finite `X` the space `C_p(X)` is a subspace of a finite power of `ℝ`, hence metrizable, hence
paracompact and so metacompact. For infinite `X`, refine a given open cover by the rational boxes
it contains, indexed by finite sets `s` of triples; these index sets inject into `X` by some `t`.
Cut each chosen member `U_s` of the cover down to the sets `U_s ∩ {h | |h (t s)| < n}` and take an
interior-preserving open refinement `𝒱` of this cover; grouping the members of `𝒱` according to the
index `s` they were assigned gives an open refinement `W_s` of the original cover. A point `f` lies
in only finitely many `W_s`: the intersection of the members of `𝒱` containing `f` is open, so it
contains every function agreeing with `f` on some finite set `F`, and complete regularity then
forces `t s ∈ F` whenever `f ∈ W_s`.

This answers, as it is stated in the problem catalogue, the metacompactness part of Open Problem
4.5.9 of V. V. Tkachuk, *A `C_p`-Theory Problem Book. Topological and Function Spaces* (Springer,
2011); the book itself was not read. No published source recording the answer was found. The
argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and
by Lean. Not claimed as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3534

variable {X : Type*} [TopologicalSpace X]

/-- For finite `X`, the space `C_p(X)` is metacompact, being metrizable. -/
theorem metacompactSpace_of_finite [Finite X] : MetacompactSpace (CpSpace X) := by
  have : TopologicalSpace.PseudoMetrizableSpace (CpSpace X) :=
    TopologicalSpace.PseudoMetrizableSpace.subtype (X := X → ℝ) {f | Continuous f}
  let := TopologicalSpace.pseudoMetrizableSpacePseudoMetric (CpSpace X)
  infer_instance

/-- For an infinite Tychonoff space `X`, an orthocompact `C_p(X)` is metacompact. -/
theorem metacompactSpace_of_isOrthocompact_of_infinite [T35Space X] [Infinite X]
    (hX : IsOrthocompact (CpSpace X)) : MetacompactSpace (CpSpace X) := by
  classical
  refine ⟨fun 𝒰 h𝒰o h𝒰 ↦ ?_⟩
  obtain ⟨t, ht⟩ := exists_injective_finset (X := X)
  -- The member of the cover chosen for each rational box it contains (`∅` otherwise).
  let U : Finset (X × ℚ × ℚ) → Set (CpSpace X) := fun s ↦
    if hs : ∃ U ∈ 𝒰, cpBox s ⊆ U then hs.choose else ∅
  have hUo : ∀ s, IsOpen (U s) := by
    intro s
    simp only [U]
    split_ifs with hs
    exacts [h𝒰o _ hs.choose_spec.1, isOpen_empty]
  have hUmem : ∀ s, U s ∈ 𝒰 ∨ U s = ∅ := by
    intro s
    simp only [U]
    split_ifs with hs
    exacts [Or.inl hs.choose_spec.1, Or.inr rfl]
  have hUcov : ∀ f : CpSpace X, ∃ s, f ∈ U s := by
    intro f
    obtain ⟨V, hV, hfV⟩ := mem_sUnion.1 (h𝒰 ▸ mem_univ f)
    obtain ⟨s, hfs, hsV⟩ := exists_cpBox_subset (h𝒰o V hV) hfV
    have hs : ∃ U ∈ 𝒰, cpBox s ⊆ U := ⟨V, hV, hsV⟩
    refine ⟨s, ?_⟩
    simp only [U, dite_eq_left hs]
    exact hs.choose_spec.2 hfs
  -- The auxiliary cover, bounding the value at the point `t s`.
  let C : Finset (X × ℚ × ℚ) × ℕ → Set (CpSpace X) := fun p ↦
    U p.1 ∩ {h | |h.val (t p.1)| < p.2}
  have hCo : ∀ p, IsOpen (C p) := fun p ↦
    (hUo _).inter (isOpen_lt (continuous_eval _).abs continuous_const)
  have hCcov : ⋃₀ range C = univ := by
    refine eq_univ_of_forall fun f ↦ ?_
    obtain ⟨s, hs⟩ := hUcov f
    obtain ⟨n, hn⟩ := exists_nat_gt |f.val (t s)|
    exact mem_sUnion.2 ⟨C (s, n), mem_range_self _, hs, hn⟩
  obtain ⟨𝒱, h𝒱, h𝒱cov, h𝒱int⟩ := hX (range C) (by rintro _ ⟨p, rfl⟩; exact hCo p) hCcov
  have hσ : ∀ V : 𝒱, ∃ p, (V : Set (CpSpace X)) ⊆ C p := by
    rintro ⟨V, hV⟩
    obtain ⟨_, ⟨_, ⟨p, rfl⟩, hVp⟩⟩ := h𝒱 V hV
    exact ⟨p, hVp⟩
  choose σ hσ using hσ
  let W : Finset (X × ℚ × ℚ) → Set (CpSpace X) := fun s ↦
    ⋃ (V : 𝒱) (_ : (σ V).1 = s), (V : Set (CpSpace X))
  have hWU : ∀ s, W s ⊆ U s := by
    intro s
    refine iUnion₂_subset fun V hV ↦ ?_
    rw [← hV]
    exact (hσ V).trans inter_subset_left
  refine ⟨range W, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact isOpen_iUnion fun V ↦ isOpen_iUnion fun _ ↦ (h𝒱 V V.property).1
  · refine eq_univ_of_forall fun f ↦ ?_
    obtain ⟨V, hV, hfV⟩ := mem_sUnion.1 (h𝒱cov ▸ mem_univ f)
    exact mem_sUnion.2 ⟨W (σ ⟨V, hV⟩).1, mem_range_self _, mem_iUnion₂.2 ⟨⟨V, hV⟩, rfl, hfV⟩⟩
  · intro f
    -- The members of `𝒱` containing `f` have open intersection `O`.
    have hO : IsOpen (⋂₀ {V ∈ 𝒱 | f ∈ V}) := h𝒱int _ (sep_subset _ _)
    have hfO : f ∈ ⋂₀ {V ∈ 𝒱 | f ∈ V} := mem_sInter.2 fun V hV ↦ hV.2
    obtain ⟨F, u, hu, hFu⟩ := exists_finset_of_isOpen hO hfO
    have key : ∀ s, f ∈ W s → t s ∈ F := by
      intro s hs
      obtain ⟨V, hVs, hfV⟩ := mem_iUnion₂.1 hs
      by_contra hts
      obtain ⟨h, hhF, hh⟩ := exists_eqOn_le f F hts (σ V).2
      have hhO := hFu h fun x hx ↦ (hhF x hx) ▸ (hu x hx).2
      have hhC : h ∈ C (σ V) := hσ V (mem_sInter.1 hhO V ⟨V.property, hfV⟩)
      have hlt := hhC.2
      simp only [mem_ofPred_eq, hVs] at hlt
      linarith
    refine (((F.finite_toSet.preimage ht.injOn).image
      fun s ↦ (⟨W s, s, rfl⟩ : range W))).subset ?_
    rintro ⟨_, s, rfl⟩ hf
    exact ⟨s, key s hf, rfl⟩
  · rintro _ ⟨s, rfl⟩
    rcases hUmem s with hs | hs
    · exact ⟨U s, hs, hWU s⟩
    · obtain ⟨V, hV, -⟩ := mem_sUnion.1
        (h𝒰 ▸ mem_univ (⟨fun _ ↦ 0, continuous_const⟩ : CpSpace X))
      exact ⟨V, hV, (hWU s).trans (hs ▸ empty_subset V)⟩

/-- For a Tychonoff space `X`, an orthocompact `C_p(X)` is metacompact. -/
theorem metacompactSpace_of_isOrthocompact [T35Space X] (hX : IsOrthocompact (CpSpace X)) :
    MetacompactSpace (CpSpace X) := by
  cases finite_or_infinite X
  · exact metacompactSpace_of_finite
  · exact metacompactSpace_of_isOrthocompact_of_infinite hX

end TopologyByExample.OpenProblems.Solutions.TbeOp3534

end
end _Consolidated_009

-- Source: CodedFanFunctions.lean
section _Consolidated_010

/-!
# A non-σ-bounded space X with Kσδ pointwise function space

These are negative answers to Tkachuk, *A Cp-Theory Problem Book*, Vol. 2,
Open Problems 4.1.4 (Kσδ version), 4.1.6 and 4.1.7.
A function is encoded by its value at the non-isolated point and deviations
from that value at all other points, with each real number mapped into
the open interval. The tests of CodedFanTests characterize exactly the
range of this embedding. Taking preimages under its Stone–Čech extension
gives the required presentation in the Stone–Čech compactification.

Codex (OpenAI GPT-6) wrote this file under the direction of Evgenii Pavlov,
adapting the interval calculations and Stone–Čech argument from TbeOp0640
written by Antigravity (Google Gemini 4 Neon) under the same direction.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CodedFans

private def tau (t : ℝ) : ℝ := t / (1 + |t|)

private def tauInv (v : ℝ) : ℝ := v / (1 - |v|)

private lemma tau_abs_lt_one (t : ℝ) : |tau t| < 1 := by
  have hpos : 0 < 1 + |t| := by positivity
  rw [tau, abs_div, abs_of_pos hpos, div_lt_one hpos]
  linarith

private lemma tau_mem_Icc (t : ℝ) : tau t ∈ Icc (-1 : ℝ) 1 := by
  have h := abs_lt.mp (tau_abs_lt_one t)
  exact ⟨le_of_lt h.1, le_of_lt h.2⟩

private lemma tauInv_tau (t : ℝ) : tauInv (tau t) = t := by
  have hpos : 0 < 1 + |t| := by positivity
  have habs : |tau t| = |t| / (1 + |t|) := by
    rw [tau, abs_div, abs_of_pos hpos]
  rw [tauInv, habs, tau]
  have h1 : 1 - |t| / (1 + |t|) = 1 / (1 + |t|) := by field_simp; ring
  rw [h1]
  field_simp

private lemma abs_tau_le_inv {t : ℝ} {j : ℕ} (h : |t| ≤ 1 / ((j : ℝ) + 1)) :
    |tau t| ≤ 1 / ((j : ℝ) + 2) := by
  have hpos1 : 0 < 1 + |t| := by positivity
  have hpos2 : 0 < (j : ℝ) + 2 := by positivity
  have hpos3 : 0 < (j : ℝ) + 1 := by positivity
  rw [tau, abs_div, abs_of_pos hpos1, div_le_div_iff₀ hpos1 hpos2]
  have h1 : |t| * ((j : ℝ) + 1) ≤ 1 := by rwa [le_div_iff₀ hpos3] at h
  linarith

private lemma abs_tauInv_le_of_abs_le {v : ℝ} {j : ℕ} (h : |v| ≤ 1 / ((j : ℝ) + 2)) :
    |tauInv v| ≤ 1 / ((j : ℝ) + 1) := by
  have hpos2 : 0 < (j : ℝ) + 2 := by positivity
  have hpos1 : 0 < (j : ℝ) + 1 := by positivity
  have hv1 : |v| < 1 := by
    have : 1 / ((j : ℝ) + 2) < 1 := by
      rw [div_lt_one hpos2]
      linarith
    exact lt_of_le_of_lt h this
  have hden : 0 < 1 - |v| := by linarith
  rw [tauInv, abs_div, abs_of_pos hden, div_le_div_iff₀ hden hpos1]
  have h1 : |v| * ((j : ℝ) + 2) ≤ 1 := by rwa [le_div_iff₀ hpos2] at h
  linarith

private def piFun (z : ↥Good) (x : XSpace) : ℝ :=
  match x.val with
  | none => tauInv (z.val.1 : ℝ)
  | some α => tauInv (z.val.1 : ℝ) + tauInv (z.val.2 α : ℝ)

private lemma continuous_piFun (z : ↥Good) : Continuous (piFun z) := by
  rw [continuous_iff_continuousAt]
  intro x
  rcases x with ⟨o⟩
  cases o with
  | some α =>
    have hnhds : ({⟨some α⟩} : Set XSpace) ∈ 𝓝 (⟨some α⟩ : XSpace) :=
      (isOpen_singleton_some α).mem_nhds rfl
    rw [ContinuousAt, tendsto_iff_forall_eventually_mem]
    intro U hU
    filter_upwards [hnhds] with y hy
    rw [mem_singleton_iff.mp hy]
    exact mem_of_mem_nhds hU
  | none =>
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    rcases exists_nat_one_div_lt hε with ⟨j, hj⟩
    let V : Set XSpace :=
      {y : XSpace | match y.val with | none => True | some α => α ∉ large z.val j}
    have hVopen : IsOpen V := by
      rw [isOpen_XSpace_iff]
      intro _
      refine inIdeal_mono ?_ (z.property.2.2 j)
      intro α hα
      exact not_not.mp hα
    have hVnhds : V ∈ 𝓝 (⟨none⟩ : XSpace) := hVopen.mem_nhds trivial
    filter_upwards [hVnhds] with y hy
    rcases y with ⟨o⟩
    cases o with
    | none => simpa only [dist_self] using hε
    | some α =>
      have hdist : dist (piFun z ⟨some α⟩) (piFun z ⟨none⟩) = |tauInv (z.val.2 α : ℝ)| := by
        simp only [piFun, Real.dist_eq, add_sub_cancel_left]
      rw [hdist]
      have hle : |(z.val.2 α : ℝ)| ≤ 1 / ((j : ℝ) + 2) := le_of_not_gt hy
      exact lt_of_le_of_lt (abs_tauInv_le_of_abs_le hle) hj

private def piMap (z : ↥Good) : CpSpace XSpace :=
  ⟨piFun z, continuous_piFun z⟩

private lemma continuous_piMap : Continuous piMap := by
  refine Continuous.subtype_mk (continuous_pi fun x => ?_) _
  have hc_cont : Continuous (fun z : ↥Good => tauInv (z.val.1 : ℝ)) := by
    refine Continuous.div (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal))
      (continuous_const.sub (continuous_abs.comp
        (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)))) ?_
    intro z
    exact ne_of_gt (sub_pos.mpr (z.property.1))
  rcases x with ⟨o⟩
  cases o with
  | none => exact hc_cont
  | some α =>
    refine hc_cont.add ?_
    refine Continuous.div
      (continuous_subtypeVal.comp ((continuous_apply α).comp
        (continuous_snd.comp continuous_subtypeVal)))
      (continuous_const.sub (continuous_abs.comp
        (continuous_subtypeVal.comp ((continuous_apply α).comp
          (continuous_snd.comp continuous_subtypeVal))))) ?_
    intro z
    exact ne_of_gt (sub_pos.mpr (z.property.2.1 α))

private def compress (u : ℝ) : Icc (-1 : ℝ) 1 := ⟨tau u, tau_mem_Icc _⟩

private def encode (f : CpSpace XSpace) : Cube :=
  (compress (f.val ⟨none⟩), fun α => compress (f.val ⟨some α⟩ - f.val ⟨none⟩))

private lemma continuous_encode : Continuous encode := by
  have hc : Continuous compress := by
    refine Continuous.subtype_mk ?_ _
    exact continuous_id.div (continuous_const.add continuous_abs) (fun x => by positivity)
  have ev (x : XSpace) : Continuous (fun f : CpSpace XSpace => f.val x) :=
    (continuous_apply _).comp continuous_subtypeVal
  exact (hc.comp (ev ⟨none⟩)).prodMk (continuous_pi fun α =>
    hc.comp ((ev ⟨some α⟩).sub (ev ⟨none⟩)))

private lemma encode_mem (f : CpSpace XSpace) : encode f ∈ Good := by
  have hideal_tol : ∀ j : ℕ,
      InIdeal {α : Gamma | 1 / ((j : ℝ) + 1) < |f.val ⟨some α⟩ - f.val ⟨none⟩|} := by
    intro j
    let U : Set XSpace := {x : XSpace | |f.val x - f.val ⟨none⟩| < 1 / ((j : ℝ) + 1)}
    have hUopen : IsOpen U :=
      isOpen_lt (continuous_abs.comp (f.property.sub continuous_const)) continuous_const
    have hUnone : (⟨none⟩ : XSpace) ∈ U := by
      simp only [U, mem_ofPred_eq, sub_self, abs_zero]
      positivity
    have hI := (isOpen_XSpace_iff.mp hUopen) hUnone
    refine inIdeal_mono (fun α hα => ?_) hI
    simp only [mem_ofPred_eq, U, not_lt]
    exact le_of_lt hα
  refine ⟨tau_abs_lt_one _, fun _ => tau_abs_lt_one _, fun j => ?_⟩
  refine inIdeal_mono ?_ (hideal_tol j)
  intro α hα
  exact lt_of_not_ge fun hle => (not_le.mpr hα) (abs_tau_le_inv hle)

private lemma decode_encode (f : CpSpace XSpace) : piMap ⟨encode f, encode_mem f⟩ = f := by
  apply Subtype.ext
  funext x
  rcases x with ⟨o⟩
  cases o <;> simp only [piMap, piFun, encode, compress, tauInv_tau, add_sub_cancel]

/-- The cube tests pull back to the Stone–Čech compactification. -/
theorem cp_isKSigmaDelta : IsKSigmaDeltaSpace (CpSpace XSpace) := by
  obtain ⟨E, hE, heq⟩ := good_presentation
  refine ⟨inferInstanceAs (T35Space {f : XSpace → ℝ // Continuous f}), ?_⟩
  let β : StoneCech (CpSpace XSpace) → Cube := stoneCechExtend continuous_encode
  have hβ : Continuous β := continuous_stoneCechExtend continuous_encode
  have hunit (f : CpSpace XSpace) : β (stoneCechUnit f) = encode f :=
    stoneCechExtend_stoneCechUnit continuous_encode f
  refine ⟨fun n m => β ⁻¹' (E n m), fun n m => ((hE n m).isClosed.preimage hβ).isCompact, ?_⟩
  ext p
  simp only [mem_range, mem_iInter, mem_iUnion, mem_preimage]
  constructor
  · rintro ⟨f, rfl⟩ n
    rw [hunit]
    have hf := encode_mem f
    rw [heq] at hf
    exact mem_iUnion.mp (mem_iInter.mp hf n)
  · intro hp
    have hg : β p ∈ Good := by
      rw [heq]
      exact mem_iInter.mpr fun n => mem_iUnion.mpr (hp n)
    let z : ↥Good := ⟨β p, hg⟩
    refine ⟨piMap z, ?_⟩
    by_contra hne
    obtain ⟨V, U, hV, hU, hzV, hpU, hd⟩ := t2_separation hne
    have hopen : IsOpen (piMap ⁻¹' (stoneCechUnit ⁻¹' V)) :=
      (hV.preimage continuous_stoneCechUnit).preimage continuous_piMap
    rw [isOpen_induced_iff] at hopen
    obtain ⟨W, hW, he⟩ := hopen
    have hz : β p ∈ W := by
      have : z ∈ Subtype.val ⁻¹' W := he ▸ hzV
      exact this
    have hO : IsOpen (U ∩ β ⁻¹' W) := hU.inter (hW.preimage hβ)
    obtain ⟨f, hf⟩ := denseRange_stoneCechUnit.exists_mem_open hO ⟨p, hpU, hz⟩
    have hw : encode f ∈ W := hunit f ▸ (show β (stoneCechUnit f) ∈ W from hf.2)
    have hmem : (⟨encode f, encode_mem f⟩ : ↥Good) ∈ Subtype.val ⁻¹' W := hw
    rw [he] at hmem
    have hfv : stoneCechUnit (piMap ⟨encode f, encode_mem f⟩) ∈ V := hmem
    rw [decode_encode] at hfv
    exact Set.disjoint_left.mp hd hfv hf.1

/-- The Kσδ property of the pointwise function space does not imply σ-compactness. -/
theorem op0440 : ¬ TkachukCpOpenProblems.CpKSigmaDeltaImpliesSigmaCompact := by
  intro h
  exact not_sigmaCompactSpace_XSpace (h XSpace inferInstance cp_isKSigmaDelta)

/-- Taking the function space itself as a frame need not give σ-boundedness. -/
theorem op1458 : ¬ TkachukCpOpenProblems.CpKSigmaDeltaFramedImpliesSigmaBounded := by
  intro h
  exact not_isSigmaBounded_XSpace
    (h XSpace inferInstance ⟨{f : XSpace → ℝ | Continuous f}, Subset.rfl, cp_isKSigmaDelta⟩)

/-- For the Lindelöf framed variant even the original example of Leiderman
(Theorem 2 and Example 2, as formalized for 0640) suffices. -/
theorem op1104 : ¬ TkachukCpOpenProblems.LindelofCpKAnalyticFramedImpliesSigmaCompact := by
  intro h
  apply TbeOp0640.disproved
  intro X t hX hL hc
  exact h X hX hL ⟨{f : X → ℝ | Continuous f}, Subset.rfl, hc⟩

end TopologyByExample.OpenProblems.Solutions.CodedFans

end
end _Consolidated_010

-- Source: TbeOp0639/Selection.lean
section _Consolidated_011

/-!
# Closed selections on the space of a bounding scale

To approximate a fixed function on tuples of levels we allow the extra coordinate
`⊤` to denote the end of the well-order. Near that end a single approximation
may suffice. Otherwise we select a family of approximations whose intervals of
transition from small to large errors are strictly separated. The column limits
rule out accumulation along a cofinal set of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Order
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0639

open X TbeOp1454

local instance : T2Space (CpSpace X) :=
  inferInstanceAs (T2Space {f : X → ℝ // Continuous f})

/-- Absolute error with respect to a given function. -/
def err (z f : CpSpace X) (x : X) := |f.val x - z.val x|

theorem err_continuous (z f : CpSpace X) : Continuous (err z f) :=
  (f.property.sub z.property).abs

theorem eval_continuous (z : CpSpace X) (x : X) : Continuous (fun f => err z f x) :=
  ((continuous_cpEval x).sub continuous_const).abs

/-- Thin the indices so that each lies above the bounds attached to all earlier ones. -/
theorem separated_indices (a : Index) (b : Index → Index) :
    ∃ s : Index → Index, (∀ i, a < s i) ∧ (∀ i, i ≤ s i) ∧
      ∀ i j, i < j → b (s i) < s j := by
  have hex (i : Index) (p : Iio i → Index) :
      ∃ x, a < x ∧ i ≤ x ∧ ∀ j : Iio i, b (p j) < x := by
    obtain ⟨y, hy⟩ := bound (cardinal_initial_boundingIndex i) (b ∘ p)
    exact ⟨max (succ a) (max i y), (lt_succ a).trans_le (le_max_left _ _),
      (le_max_left _ _).trans (le_max_right _ _),
      fun j => (hy j).trans_le ((le_max_right _ _).trans (le_max_right _ _))⟩
  let s : Index → Index :=
    wellFounded_lt.fix fun i old => (hex i fun j => old j.val j.property).choose
  have h (i) : a < s i ∧ i ≤ s i ∧ ∀ j : Iio i, b (s j) < s i := by
    have he : s i = (hex i fun j => s j).choose := by
      unfold s
      rw [WellFounded.fix_eq]
    rw [he]
    exact (hex i _).choose_spec
  exact ⟨s, fun i => (h i).1, fun i => (h i).2.1, fun i j hij => (h j).2.2 ⟨i, hij⟩⟩

variable {z : CpSpace X} {r t : ℝ}

/-- If the error is large at late column limits, it cannot stay small on an ordinal tail. -/
theorem exists_large {g : CpSpace X} (hrt : r < t) (a : Index)
    (hh : ∀ᶠ n in atTop, t ≤ err z g (tip n)) :
    ∃ i, a < i ∧ r < err z g (level i) := by
  by_contra! hc
  obtain ⟨d, hrd, hdt⟩ := exists_between hrt
  have ho : IsOpen {x | err z g x < d} := isOpen_lt (err_continuous _ _) continuous_const
  have ht := tips_in_closure ho ((eventually_gt_atTop a).mono fun i hi => (hc i hi).trans_lt hrd)
  obtain ⟨n, hn, hn'⟩ := (ht.and hh).exists
  have hle : err z g (tip n) ≤ d := closure_minimal
    (fun {_} hx => le_of_lt hx) (isClosed_le (err_continuous _ _) continuous_const) hn
  exact hdt.not_ge (hn'.trans hle)

/-- Each separated family is closed. At a putative limit, find the first level after
`a` at which the error exceeds `r`. Testing there and just below leaves at most one choice. -/
theorem closed_range (hrt : r < t) {a : Index} {m : ℕ} {s b : Index → Index}
    (hs : ∀ i, a < s i) (hb : ∀ i j, i < j → b i < s j)
    (f : Index → CpSpace X)
    (hlo : ∀ i j, a < j → j ≤ s i → err z (f i) (level j) < r)
    (hhi : ∀ i j, b i < j → t ≤ err z (f i) (level j))
    (htip : ∀ i n, m ≤ n → t ≤ err z (f i) (tip n)) : IsClosed (range f) := by
  apply isClosed_of_closure_subset
  intro g hg
  have ht : ∀ᶠ n in atTop, t ≤ err z g (tip n) := by
    filter_upwards [eventually_ge_atTop m] with n hn
    refine closure_minimal ?_ (isClosed_le continuous_const (eval_continuous z (tip n))) hg
    rintro _ ⟨i, rfl⟩
    exact htip i n hn
  let S := {j | a < j ∧ r < err z g (level j)}
  have hS : S.Nonempty := exists_large hrt a ht
  let j := wellFounded_lt.min S hS
  obtain ⟨haj, hj⟩ := (show j ∈ S from wellFounded_lt.min_mem S hS)
  obtain ⟨l, hlj, hl⟩ := exists_Ioc_subset_of_mem_nhds
    ((isOpen_lt continuous_const ((err_continuous z g).comp level_continuous)).mem_nhds hj)
    ⟨a, haj⟩
  have hle (u) (hu : a < u) (huj : u < j) : err z g (level u) ≤ r :=
    not_lt.mp fun he => wellFounded_lt.not_lt_min S ⟨hu, he⟩ huj
  have hbound (u) (hu : a < u) (huj : u < j) : u ≤ l :=
    not_lt.mp fun h => (hle u hu huj).not_gt (hl ⟨h, huj.le⟩)
  have hj' : succ a < j := by
    apply lt_of_le_of_ne (succ_le_iff.mpr haj)
    rintro he
    have hlo' : err z g (level (succ a)) ≤ r := by
      refine closure_minimal ?_ (isClosed_le (eval_continuous z _) continuous_const) hg
      rintro _ ⟨i, rfl⟩
      exact (hlo i _ (lt_succ _) (succ_le_iff.mpr (hs i))).le
    exact hj.not_ge (he ▸ hlo')
  have hal := (lt_succ a).trans_le (hbound _ (lt_succ a) hj')
  let U := {u | r < err z u (level j)} ∩ {u | err z u (level l) < t}
  have ho : IsOpen U := (isOpen_lt continuous_const (eval_continuous z _)).inter
    (isOpen_lt (eval_continuous z _) continuous_const)
  have hu : g ∈ U := ⟨hj, (hle l hal hlj).trans_lt hrt⟩
  have hnear (i) (hi : f i ∈ U) : s i ≤ l ∧ l ≤ b i := by
    have hsj : s i < j := not_le.mp fun he => hi.1.not_ge (hlo i j haj he).le
    exact ⟨hbound _ (hs i) hsj, not_lt.mp fun h => hi.2.not_ge (hhi i _ h)⟩
  obtain ⟨_, hi, i, rfl⟩ := mem_closure_iff.1 hg U ho hu
  have hsub : range f ∩ U ⊆ {f i} := by
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    rcases lt_trichotomy i k with h | rfl | h
    · exact ((hb _ _ h).not_ge ((hnear k hk).1.trans (hnear i hi).2)).elim
    · exact rfl
    exact ((hb _ _ h).not_ge ((hnear i hi).1.trans (hnear k hk).2)).elim
  have he : g ∈ ({f i} : Set (CpSpace X)) := closure_minimal hsub isClosed_singleton
    (ho.closure_inter ⟨hg, hu⟩)
  exact ⟨i, (mem_singleton_iff.mp he).symm⟩

/-- A closed choice covering arbitrary finite sets from a fixed part and a tail. -/
theorem closed_selection {P : Set (CpSpace X)} (hrt : r < t) {a : Index} {m : ℕ}
    (h : ∀ i : Index, ∃ f ∈ P,
      (∀ j, a < j → j ≤ i → err z f (level j) < r) ∧
      (∀ᶠ j in atTop, t ≤ err z f (level j)) ∧
      ∀ n, m ≤ n → t ≤ err z f (tip n)) :
    ∃ B ⊆ P, IsClosed B ∧
      ∀ i : Index, ∃ f ∈ B, ∀ j, a < j → j ≤ i → err z f (level j) < r := by
  choose f hf hlo hhi ht using h
  choose b hb using fun i => eventually_atTop.mp (hhi i)
  obtain ⟨s, hs, his, hsep⟩ := separated_indices a b
  refine ⟨range (f ∘ s), range_subset_iff.mpr (fun i => hf _), ?_, ?_⟩
  · exact closed_range hrt hs (b := b ∘ s) (m := m) hsep _ (fun i => hlo _)
      (fun i j h => hb _ j h.le) (fun i => ht _)
  exact fun i => ⟨f (s i), mem_range_self (f := f ∘ s) i,
    fun j haj hji => hlo _ _ haj (hji.trans (his i))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0639

end
end _Consolidated_011

-- Source: TbeOp0306/Resolution.lean
section _Consolidated_012

/-!
# Obtaining a bounded resolution from an arbitrary embedding

Each cutoff is used to convert oscillation of a scalar function into incompatible
values of the ambient tests. Its code in Baire space certifies that all tests
covering the box below the code have bounded image under the function to dominate.
We combine the codes and the bounds using countably many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.AnalyticHost

/-- A monotone family of pointwise bounds cofinal for all continuous real functions. -/
@[expose] public def HasResolution (X : Type) [TopologicalSpace X] : Prop :=
  ∃ B : (ℕ → ℕ) → X → ℕ, Monotone B ∧
    ∀ h : X → ℝ, Continuous h → ∃ a, ∀ x, h x ≤ (B a x : ℝ)

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem combine (D : ℕ → Test → Set X)
    (hcover : ∀ (x : X) (p : ℕ → ℕ → ℕ), ∃ j T, x ∈ D j T ∧ covers T (p j))
    (hbound : ∀ h : X → ℝ, Continuous h → ∀ j, ∃ p : ℕ → ℕ,
      ∀ T, covers T p → BddAbove (h '' D j T)) : HasResolution X := by
  have := countable_test
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat (ℕ × (ℕ ⊕ Test))
  let param := fun (a : ℕ → ℕ) j k ↦ a (c (j, .inl k))
  let num := fun (a : ℕ → ℕ) j T ↦ a (c (j, .inr T))
  let bounds := fun (a : ℕ → ℕ) x ↦
    {m | ∃ j T, x ∈ D j T ∧ covers T (param a j) ∧ num a j T = m}
  have hne (a : ℕ → ℕ) (x : X) : (bounds a x).Nonempty := by
    obtain ⟨j, T, hx, ht⟩ := hcover x (param a)
    exact ⟨_, j, T, hx, ht, rfl⟩
  refine ⟨fun a x ↦ sInf (bounds a x), ?_, fun h hh ↦ ?_⟩
  · intro a b hab x
    apply le_csInf (hne b x)
    rintro _ ⟨j, T, hx, ht, rfl⟩
    have hp : param a j ≤ param b j := fun k ↦ hab _
    have ha : num a j T ∈ bounds a x := ⟨j, T, hx, fun p h ↦ ht p (h.trans hp), rfl⟩
    exact (Nat.sInf_le ha).trans (hab _)
  · choose p hp using hbound h hh
    have hb (j : ℕ) (T : Test) : ∃ n : ℕ, covers T (p j) → ∀ x ∈ D j T, h x ≤ (n : ℝ) := by
      by_cases ht : covers T (p j)
      · obtain ⟨r, hr⟩ := hp j T ht
        obtain ⟨n, hn⟩ := exists_nat_gt r
        exact ⟨n, fun _ x hx ↦ (hr (mem_image_of_mem h hx)).trans hn.le⟩
      · exact ⟨0, fun h' ↦ (ht h').elim⟩
    choose n hn using hb
    let data : ℕ × (ℕ ⊕ Test) → ℕ := fun t ↦ Sum.elim (p t.1) (n t.1) t.2
    let a := extend c data (fun _ ↦ 0)
    have ha (j : ℕ) : param a j = p j := funext fun k ↦ hc.extend_apply data _ (j, .inl k)
    have hb' (j : ℕ) (T : Test) : num a j T = n j T := hc.extend_apply data _ (j, .inr T)
    refine ⟨a, fun x ↦ ?_⟩
    obtain ⟨j, T, hx, ht, he⟩ := Nat.sInf_mem (hne a x)
    rw [ha] at ht
    rw [hb'] at he
    exact (hn j T ht x hx).trans_eq (congrArg Nat.cast he)

/-- Construct a bounded resolution using host separators, without extending the
evaluation functions through the embedding. -/
public theorem resolution [T35Space Y] {q : (ℕ → ℕ) → Y} (hq : Continuous q)
    (hs : Surjective q) {e : CpSpace X → Y} (he : IsEmbedding e)
    {v : ℕ → X → ℝ} (hv : ∀ j, Continuous (v j)) (hsep : Separates v) :
    HasResolution X := by
  choose u F hu hlow hhigh using evaluation_test he
  let D := fun j T ↦ {x | (1 ≤ v j x ∧ ∀ y ∈ F x, y ≠ x → v j y = 0) ∧
    passes (u x ∘ q) T}
  refine combine D ?_ ?_
  · intro x p
    obtain ⟨j, hj⟩ := hsep x (F x)
    obtain ⟨T, ht, hp⟩ := exists_test ((hu x).comp hq) (p j)
    exact ⟨j, T, ⟨hj, hp⟩, ht⟩
  · intro h hh j
    have := countable_test
    obtain ⟨g, hg⟩ := oscillate (D j) h
    let f : CpSpace X := ⟨fun x ↦ v j x * g (h x), (hv j).mul (g.continuous.comp hh)⟩
    obtain ⟨p, hp⟩ := hs (e f)
    refine ⟨p, fun T ht ↦ ?_⟩
    by_contra hnb
    obtain ⟨⟨x, ⟨⟨-, hcut⟩, hx⟩, h₀⟩, y, ⟨⟨hy, -⟩, hy'⟩, h₁⟩ := hg T hnb
    have hhi : 3 / 4 < u x (e f) := by
      refine hhigh x f fun z hz ↦ ?_
      by_cases hzx : z = x
      · subst z
        simp only [h₀, mul_zero, f]
      · simp only [hcut z hz hzx, zero_mul, f]
    have hlo := hlow y f (by simpa only [h₁, mul_one, f] using hy)
    obtain ⟨t, hT, hpt⟩ := ht p le_rfl
    have hx' := hx t hT p hpt
    have hy'' := hy' t hT p hpt
    cases hd : t.2
    · norm_num [mark, hd, hp, hlo] at hy''
    · exact hhi.not_gt (by simpa only [mark, hd, ↓reduceIte, comp_apply, hp] using hx')

end TopologyByExample.OpenProblems.AnalyticHost

end _Consolidated_012

-- Source: TbeOp0442/Separation.lean
section _Consolidated_013

/-!
# A discrete family in the square of the pointwise function space

Each coordinate projection is a pair of continuous real functions.
Restricted to the matching copy of the plane, this pair takes the
vertices of a triangle to a noncollinear triple. All other coordinates
on that copy have collinear images.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo
noncomputable section

private def area (p q r : Plane) : ℝ :=
  (q.1 - p.1) * (r.2 - p.2) - (q.2 - p.2) * (r.1 - p.1)

private theorem area_eq_zero {u : Plane → Plane} (h : OnLine u) (p q r : Plane) :
    area (u p) (u q) (u r) = 0 := by
  obtain ⟨v, w, h⟩ := h
  obtain ⟨a, ha⟩ := h p
  obtain ⟨b, hb⟩ := h q
  obtain ⟨d, hd⟩ := h r
  rw [ha, hb, hd]
  simp only [area, along, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    Prod.fst_sub, Prod.snd_sub, smul_eq_mul]
  ring

variable (c : Omega2 → Omega2 → ℕ)

private abbrev Pairs := CpSpace (carrier c) × CpSpace (carrier c)

private def proj (i : Omega2) : Pairs c :=
  (⟨fun x ↦ (x.val i).1, ((continuous_apply i).comp continuous_subtypeVal).fst⟩,
   ⟨fun x ↦ (x.val i).2, ((continuous_apply i).comp continuous_subtypeVal).snd⟩)

private def readPair (i : Omega2) (g : Pairs c) (p : Plane) : Plane :=
  (g.1.val (point c i p), g.2.val (point c i p))

private def test (i : Omega2) (g : Pairs c) : ℝ :=
  area (readPair c i g 0) (readPair c i g (1, 0)) (readPair c i g (0, 1))

private theorem test_continuous (i : Omega2) : Continuous (test c i) := by
  have hd (p : Plane) : Continuous fun g ↦ readPair c i g p :=
    ((TbeOp3534.continuous_eval _).comp continuous_fst).prodMk
      ((TbeOp3534.continuous_eval _).comp continuous_snd)
  unfold test area
  exact (((hd _).fst.sub (hd _).fst).mul ((hd _).snd.sub (hd _).snd)).sub
    (((hd _).snd.sub (hd _).snd).mul ((hd _).fst.sub (hd _).fst))

private theorem test_ne_zero (i j) : test c i (proj c j) ≠ 0 ↔ i = j := by
  have he : readPair c i (proj c j) = coord c i j := rfl
  unfold test
  rw [he]
  by_cases h : i = j
  · subst j
    rw [coord_self]
    norm_num [area]
  · rw [area_eq_zero (coord_onLine c h)]
    simp only [ne_eq, not_true_eq_false, h]

/-- The square contains a discrete set of size `ℵ₂`, for every coloring. -/
theorem spread_square : ℵ₁ < topSpread (CpSpace (carrier c) × CpSpace (carrier c)) := by
  have hi : Function.Injective (proj c) := by
    intro i j h
    apply (test_ne_zero c i j).mp
    rw [← h]
    exact (test_ne_zero c i i).mpr rfl
  have hd : IsDiscrete (range (proj c)) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    refine ⟨{g | test c i g ≠ 0}, isOpen_ne_fun (test_continuous c i) continuous_const,
      eq_singleton_iff_unique_mem.mpr ⟨⟨(test_ne_zero c i i).mpr rfl,
      mem_range_self _⟩, ?_⟩⟩
    rintro _ ⟨h, j, rfl⟩
    exact congrArg (proj c) ((test_ne_zero c i j).mp h).symm
  refine lt_of_lt_of_le ?_ (le_spread _ hd)
  have he := mk_range_eq_of_injective hi
  rw [lift_id, lift_id, mk_omega2] at he
  exact he.symm ▸ Order.lt_succ _

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0442

end
end _Consolidated_013

-- Source: TbeOp0442/Supports.lean
section _Consolidated_014

/-!
# Finite tests for pointwise neighbourhoods

Around each test point, choose an auxiliary point on a line where
the scalar function has the same value. A product neighbourhood of this
auxiliary point imposes conditions on just finitely many coordinates.
The sets `V x j` below are unrestricted on the other coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo
noncomputable section

/-- A member of a fixed countable basis. -/
abbrev Basic (Y : Type) [TopologicalSpace Y] [SecondCountableTopology Y] :=
  ↥(countableBasis Y)

theorem basic_subset {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]
    {x : Y} {U : Set Y} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ B : Basic Y, x ∈ B.val ∧ B.val ⊆ U := by
  obtain ⟨V, hv, hx, hs⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open hx ho
  exact ⟨⟨V, hv⟩, hx, hs⟩

variable {c : Omega2 → Omega2 → ℕ}

private theorem cylinder (f : CpSpace (carrier c)) (B : Basic ℝ) (x : carrier c)
    (h : f.val x ∈ B.val) :
    ∃ (s : Finset Omega2) (V : Omega2 → Set Plane),
      (∀ j, IsOpen (V j) ∧ x.val j ∈ V j) ∧
      ∀ y : carrier c, (∀ j ∈ s, y.val j ∈ V j) → f.val y ∈ B.val := by
  classical
  have ho : IsOpen (f.val ⁻¹' B.val) := (isOpen_of_mem_countableBasis B.property).preimage
    f.property
  obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp ho
  have hx : x.val ∈ O := show x ∈ Subtype.val ⁻¹' O by rw [he]; exact h
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp hO _ hx
  refine ⟨s, fun j ↦ if j ∈ s then u j else Set.univ, ?_, ?_⟩
  · intro j
    by_cases hj : j ∈ s
    · simpa only [hj, ↓reduceIte] using hu j hj
    · simp only [hj, ↓reduceIte, isOpen_univ, mem_univ, and_self]
  · intro y hy
    change y ∈ f.val ⁻¹' B.val
    rw [← he]
    refine hs (fun j hj ↦ ?_)
    simpa only [show j ∈ s from hj, ↓reduceIte] using hy j hj

/-- Data for transferring finitely many pointwise tests to earlier planes. -/
structure Tests (f : CpSpace (carrier c)) (U : Set (CpSpace (carrier c))) where
  /-- Finite index set of tests. -/
  F : Finset (carrier c)
  /-- Index of the plane containing each test point. -/
  i : F → Omega2
  /-- Plane parameter at each test point. -/
  t : F → Plane
  /-- Scalar test neighbourhood. -/
  B : F → Basic ℝ
  /-- The original function passes its tests. -/
  mem : ∀ x, f.val (point c (i x) (t x)) ∈ (B x).val
  /-- Passing the tests suffices for membership in the given neighbourhood. -/
  suffices_mem : ∀ g : CpSpace (carrier c),
    (∀ x, g.val (point c (i x) (t x)) ∈ (B x).val) → g ∈ U
  /-- One line-valued map for each plane. -/
  u : Omega2 → LineMap
  /-- Finite set containing all row indices and all cylinder supports. -/
  s : Finset Omega2
  /-- All tested planes are in the support. -/
  rows : ∀ x, i x ∈ s
  /-- Open coordinate restrictions around the auxiliary points. -/
  V : F → Omega2 → Set Plane
  /-- The chosen auxiliary points lie in the respective open sets. -/
  hit : ∀ x j, IsOpen (V x j) ∧ coord c (i x) j ((u (i x)).val (t x)) ∈ V x j
  /-- The cylinder on the support forces the scalar test. -/
  transfer : ∀ x (y : carrier c), (∀ j ∈ s, y.val j ∈ V x j) → f.val y ∈ (B x).val

theorem tests_exist (f : CpSpace (carrier c)) (U : Set (CpSpace (carrier c)))
    (ho : IsOpen U) (hf : f ∈ U) : Nonempty (Tests f U) := by
  classical
  obtain ⟨F, w, hw, hsub⟩ := TbeOp3534.exists_finset_of_isOpen ho hf
  choose i t he using fun x : F ↦ point_exists c x.val
  choose B hm hb using fun x : F ↦ basic_subset (hw _ x.property).1 (hw _ x.property).2
  have hmem (x : F) : f.val (point c (i x) (t x)) ∈ (B x).val := by
    rw [he]
    exact hm x
  choose u hu using fun j ↦ scalar_tests _ (f.property.comp (point_continuous c j))
    (Finset.univ.image t)
  have aux (x : F) : f.val (point c (i x) ((u (i x)).val (t x))) ∈ (B x).val := by
    have eq := hu (i x) (t x) (Finset.mem_image_of_mem t (Finset.mem_univ x))
    dsimp only [Function.comp_apply] at eq
    rw [eq]
    exact hmem x
  choose S V hV hY using fun x ↦ cylinder f (B x) _ (aux x)
  let s := (Finset.univ.image i) ∪ Finset.univ.biUnion S
  refine ⟨⟨F, i, t, B, hmem, ?_, u, s, ?_, V, hV, ?_⟩⟩
  · intro g hg
    refine hsub g fun x hx ↦ hb ⟨x, hx⟩ ?_
    simpa only [he] using hg ⟨x, hx⟩
  · exact fun x ↦ Finset.mem_union_left _ (Finset.mem_image_of_mem i (Finset.mem_univ x))
  · intro x y hy
    exact hY x y fun j hj ↦ hy j
      (Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨x, Finset.mem_univ _, hj⟩))

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0442

end
end _Consolidated_014

-- Source: BoundedExtender.lean
section _Consolidated_015

/-!
# Extenders on bounded continuous functions

This file proves the bounded-domain implications in Tkachuk's original Problems 4.10.3
and 4.10.11, complementing the declarations for the full function spaces. On a discrete
copy of the natural numbers the tail indicators converge pointwise to zero. After extension
the resulting differences give an infinite locally finite family of nonempty open sets,
which pseudocompactness excludes. Compare Mykhaylyuk, *Continuous extension of functions
from countable sets*, Theorem 2.3 and Corollary 2.4 in the arXiv version.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.BoundedExtender

open Set Filter Topology TopologicalSpace

/-- Bounded continuous functions with the topology of pointwise convergence. -/
abbrev Domain (A : Type*) [TopologicalSpace A] :=
  {g : CpSpace A // BddAbove (range g.val) ∧ BddBelow (range g.val)}

/-- An operator continuous for both pointwise topologies which extends each bounded
continuous function on the given subspace. -/
def HasExtender {X : Type*} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ E : Domain A → CpSpace X, Continuous E ∧ ∀ g a, (E g).val a.val = g.val.val a

private theorem impossible_tails {X : Type*} [TopologicalSpace X] [CompletelyRegularSpace X]
    [PseudocompactSpace X] (a : ℕ → X) (g : ℕ → X → ℝ) (hg : ∀ n, Continuous (g n))
    (hz : ∀ x, Tendsto (fun n ↦ g n x) atTop (𝓝 0))
    (ha : ∀ n m, n < m → g n (a m) = 1) : False := by
  let U (n : ℕ) : Set X := ⋂ k ∈ Finset.range n, {x | 1 / 2 < g k x}
  have ho (n : ℕ) : IsOpen (U n) :=
    isOpen_biInter_finset fun k _ ↦ isOpen_lt continuous_const (hg k)
  have hne (n : ℕ) : (U n).Nonempty :=
    ⟨a n, mem_iInter₂.mpr fun k hk ↦ by
      change (1 / 2 : ℝ) < g k (a n)
      rw [ha _ _ (Finset.mem_range.mp hk)]
      norm_num⟩
  have hl : LocallyFinite U := by
    intro x
    obtain ⟨k, hk⟩ := ((hz x).eventually_lt_const (show (0 : ℝ) < 1 / 2 by norm_num)).exists
    let V := {y | g k y < 1 / 2}
    refine ⟨V, (isOpen_lt (hg k) continuous_const).mem_nhds hk, (finite_Iic k).subset ?_⟩
    intro n hn
    change n ≤ k
    by_contra! hgt
    obtain ⟨y, hy, hy'⟩ := hn
    have h := mem_iInter₂.mp hy k (Finset.mem_range.mpr hgt)
    exact (show g k y < 1 / 2 from hy').not_gt h
  apply Set.infinite_univ (α := ℕ)
  exact (finite_nonempty_locallyFinite_open hl ho).subset fun n _ ↦ hne n

/-- An infinite pseudocompact Hausdorff completely regular space cannot have
pointwise-continuous extension operators for bounded functions on all countable subsets. -/
theorem finite_of_bounded_extenders {X : Type} [TopologicalSpace X] [T35Space X]
    [PseudocompactSpace X] (h : ∀ A : Set X, A.Countable → HasExtender A) : Finite X := by
  classical
  by_contra hfin
  let : Infinite X := not_finite_iff_infinite.mp hfin
  obtain ⟨u, hu⟩ := exists_topology_isEmbedding_nat X
  let e := hu.toHomeomorph
  let : DiscreteTopology (range u) := e.symm.isEmbedding.discreteTopology
  let v (n : ℕ) : Domain (range u) :=
    ⟨⟨fun a ↦ if n < e.symm a then 1 else 0, continuous_of_discreteTopology⟩,
      ⟨1, by
        rintro _ ⟨a, rfl⟩
        change (if n < e.symm a then (1 : ℝ) else 0) ≤ 1
        split_ifs <;> norm_num⟩,
      ⟨0, by
        rintro _ ⟨a, rfl⟩
        change 0 ≤ (if n < e.symm a then (1 : ℝ) else 0)
        split_ifs <;> norm_num⟩⟩
  let z : Domain (range u) := ⟨⟨fun _ ↦ 0, continuous_const⟩,
    ⟨0, by rintro _ ⟨a, rfl⟩; rfl⟩, ⟨0, by rintro _ ⟨a, rfl⟩; rfl⟩⟩
  have hv : Tendsto v atTop (𝓝 z) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro a
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop (e.symm a)] with n hn
    exact (ite_eq_right hn.not_gt).symm
  obtain ⟨E, hE, hext⟩ := h (range u) (countable_range u)
  let g (n : ℕ) (x : X) := (E (v n)).val x - (E z).val x
  have hg (n : ℕ) : Continuous (g n) := (E (v n)).property.sub (E z).property
  apply impossible_tails u g hg
  · intro x
    have H : Continuous fun f : CpSpace X ↦ f.val x :=
      (continuous_apply x).comp continuous_subtypeVal
    simpa only [Function.comp_apply, sub_self, g] using
      (((H.comp hE).continuousAt.tendsto.comp hv).sub
      (tendsto_const_nhds (x := (E z).val x)))
  · intro n m hnm
    change (E (v n)).val (e m).val - (E z).val (e m).val = _
    rw [hext, hext]
    simp only [Homeomorph.symm_apply_apply, hnm, ↓reduceIte, sub_zero, v, z]

/-- The countable-subspace extender property fails for the weak P-points even
when only bounded real input functions are required. -/
theorem not_bounded_extenders_weak_points :
    ¬ ∀ A : Set WeakPoints.CW, A.Countable → HasExtender A := by
  intro h
  have := WeakPoints.catalogue_properties.1
  exact (not_finite_iff_infinite.mpr WeakPoints.catalogue_properties.2)
    (finite_of_bounded_extenders h)

end TopologyByExample.OpenProblems.Solutions.BoundedExtender

end
end _Consolidated_015

-- Source: CpBetaOmegaOne/Core.lean
section _Consolidated_016

/-!
# `C_p(βω₁)` is not submetacompact

The open cover of `C_p(βω₁)` by the sets `neOneBelow b` and the complement of `vanish` has no
sequence of covering open refinements in which each point lies in finitely many members of some
refinement.

Given such refinements `𝒱 n`, choose for every `α` and `n` a member `V α n` containing the indicator
`f α = chi (Iio α)`; it lies in some `neOneBelow (ℓ α n)` with `α < ℓ α n`, and contains every
function agreeing with `f α` on a finite set `E α n` of ultrafilters. The ranks of the non-uniform
ultrafilters in `E α n` form a finite set of countable ordinals, which is thinned out by
`exists_thinning`. A recursion along `ℕ`, visiting every layer infinitely often, then produces a
bounded set `A ⊆ ω₁` whose indicator agrees with `f α_j` on `E α_j n_j` for infinitely many indices
`α_j` in each layer, with pairwise distinct members `V α_j n_j`.

This follows the method of A. Dow, H. Junnila and J. Pelant, *Weak covering properties of weak
topologies*, Proc. London Math. Soc. (3) 75 (1997), 349–368, Example 2.8 (read in the authors'
manuscript), which shows that a closed subspace of this function space is not even weakly
submetacompact. The simplification used here, which exploits that each refinement covers the space
(no `Δ`-system or almost disjoint family is needed), was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not claimed
as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

open TkachukCpOpenProblems

/-- For an ultrafilter `p` containing a set `B`, membership of `A` and of `A'` in `p` agree
whenever `A` and `A'` agree on `B`. -/
theorem mem_iff_of_inter_eq {p : BetaOmegaOne} {A A' B : Set OmegaOne} (hB : B ∈ p)
    (h : A ∩ B = A' ∩ B) : A ∈ p ↔ A' ∈ p := by
  rw [← inter_mem_iff_left hB, h, inter_mem_iff_left hB]
  where inter_mem_iff_left {s t : Set OmegaOne} (ht : t ∈ p) : s ∩ t ∈ p ↔ s ∈ p :=
    ⟨fun hs ↦ mem_of_superset hs inter_subset_left, fun hs ↦ inter_mem hs ht⟩

/-- The space `C_p(βω₁)` is not submetacompact. -/
theorem not_isSubmetacompact : ¬ IsSubmetacompact (CpSpace BetaOmegaOne) := by
  classical
  intro H
  obtain ⟨𝒱, h𝒱, hfin⟩ := H (range neOneBelow ∪ {vanishᶜ}) (by
    rintro U (⟨b, rfl⟩ | hU)
    · exact isOpen_neOneBelow b
    · rw [mem_singleton_iff.1 hU]; exact isClosed_vanish.isOpen_compl) sUnion_cover
  have hV : ∀ (α : OmegaOne) (n : ℕ), ∃ V ∈ 𝒱 n, chi (Iio α) ∈ V := fun α n ↦
    mem_sUnion.1 ((h𝒱 n).2 ▸ mem_univ _)
  choose V hV𝒱 hfV using hV
  have hℓ : ∀ α n, ∃ ℓ, V α n ⊆ neOneBelow ℓ := fun α n ↦ by
    obtain ⟨-, U, hU, hVU⟩ := (h𝒱 n).1 _ (hV𝒱 α n)
    rcases hU with ⟨ℓ, rfl⟩ | hU
    · exact ⟨ℓ, hVU⟩
    · rw [mem_singleton_iff.1 hU] at hVU
      exact absurd (chi_mem_vanish (c := α) subset_rfl) (hVU (hfV α n))
  choose ℓ hℓ using hℓ
  have hαℓ : ∀ α n, α < ℓ α n := fun α n ↦ chi_Iio_mem_neOneBelow_iff.1 (hℓ α n (hfV α n))
  have hE : ∀ α n, ∃ E : Finset BetaOmegaOne, ∀ h : CpSpace BetaOmegaOne,
      (∀ p ∈ E, h.val p = (chi (Iio α)).val p) → h ∈ V α n := fun α n ↦ by
    obtain ⟨F, u, hu, hFu⟩ :=
      TbeOp3534.exists_finset_of_isOpen ((h𝒱 n).1 _ (hV𝒱 α n)).1 (hfV α n)
    exact ⟨F, fun h hh ↦ hFu h fun x hx ↦ (hh x hx) ▸ (hu x hx).2⟩
  choose E hE using hE
  let L : ℕ → OmegaOne → Finset OmegaOne := fun n α ↦ ((E α n).filter (· ∉ tail)).image rank
  choose γ hγ using fun n ↦ exists_thinning (L n)
  obtain ⟨b₀, -, hb₀⟩ := OmegaOne.exists_gt_and_forall_gt (γ 0) γ
  let sch : ℕ → ℕ := fun j ↦ (Nat.unpair j).1
  choose a ha haL using fun j b ↦ hγ (sch j) b b
  have hnext : ∀ j b, ∃ c, b < c ∧ a j b < c ∧ ℓ (a j b) (sch j) < c ∧
      ∀ x ∈ L (sch j) (a j b), x < c := fun j b ↦ by
    obtain ⟨u, hu⟩ := ((L (sch j) (a j b)).finite_toSet.insert b |>.insert (a j b)
      |>.insert (ℓ (a j b) (sch j))).bddAbove
    obtain ⟨c, hc⟩ := exists_gt u
    exact ⟨c, (hu (by simp)).trans_lt hc, (hu (by simp)).trans_lt hc, (hu (by simp)).trans_lt hc,
      fun x hx ↦ (hu (by simp only [mem_insert_iff, SetLike.mem_coe, hx, or_true])).trans_lt hc⟩
  choose nxt hnxt using hnext
  let b : ℕ → OmegaOne := fun j ↦ Nat.rec b₀ (fun j bj ↦ nxt j bj) j
  have hbs : ∀ j, b (j + 1) = nxt j (b j) := fun _ ↦ rfl
  let α : ℕ → OmegaOne := fun j ↦ a j (b j)
  have hbα : ∀ j, b j < α j := fun j ↦ ha j (b j)
  have hαb : ∀ j, α j < b (j + 1) := fun j ↦ hbs j ▸ (hnxt j (b j)).2.1
  have hℓb : ∀ j, ℓ (α j) (sch j) < b (j + 1) := fun j ↦ hbs j ▸ (hnxt j (b j)).2.2.1
  have hLb : ∀ j, ∀ x ∈ L (sch j) (α j), x < b (j + 1) := fun j ↦ hbs j ▸ (hnxt j (b j)).2.2.2
  have hbmono : StrictMono b := strictMono_nat_of_lt_succ fun j ↦ (hbα j).trans (hαb j)
  have hb0 : ∀ j, b₀ ≤ b j := fun j ↦ hbmono.monotone (Nat.zero_le j)
  obtain ⟨c, -, hc⟩ := OmegaOne.exists_gt_and_forall_gt b₀ b
  let A : Set OmegaOne := {x | x < b₀ ∨ ∃ j, b j ≤ x ∧ x < α j}
  have hAc : A ⊆ Iio c := by
    rintro x (hx | ⟨j, -, hx⟩)
    · exact hx.trans (hc 0)
    · exact (hx.trans (hαb j)).trans (hc (j + 1))
  have hblock : ∀ j, A ∩ Ico (b j) (b (j + 1)) = Iio (α j) ∩ Ico (b j) (b (j + 1)) := by
    intro j; ext x
    simp only [A, mem_inter_iff, mem_ofPred_eq, mem_Iio, mem_Ico]
    constructor
    · rintro ⟨hx | ⟨i, hi1, hi2⟩, h1, h2⟩
      · exact absurd (hx.trans_le (hb0 j)) (not_lt.2 h1)
      · have hij : i = j := by
          refine le_antisymm (not_lt.1 fun h ↦ ?_) (not_lt.1 fun h ↦ ?_)
          · exact absurd ((hbmono.monotone h).trans hi1) (not_le.2 h2)
          · exact absurd ((hbmono.monotone h).trans h1) (not_le.2 (hi2.trans (hαb i)))
        exact ⟨hij ▸ hi2, h1, h2⟩
    · rintro ⟨hx, h1, h2⟩
      exact ⟨Or.inr ⟨j, h1, hx⟩, h1, h2⟩
  have hg : ∀ j, chi A ∈ V (α j) (sch j) := by
    intro j
    refine hE _ _ _ fun p hp ↦ ?_
    rw [chi_apply, chi_apply]
    congr 1
    refine propext ?_
    by_cases hP : p ∈ tail
    · exact iff_of_false (fun h ↦ hP c (mem_of_superset h hAc)) (hP _)
    · have hx : rank p ∈ L (sch j) (α j) :=
        Finset.mem_image_of_mem _ (Finset.mem_filter.2 ⟨hp, hP⟩)
      rw [mem_iff_rank_le hP]
      by_cases hxγ : rank p ≤ γ (sch j)
      · have hxb : rank p ≤ b₀ := hxγ.trans (hb₀ _).le
        refine iff_of_true (mem_of_superset ((mem_iff_rank_le hP).2 hxb) fun x hx ↦ Or.inl hx) ?_
        exact hxb.trans ((hb0 j).trans (hbα j).le)
      · have hjx : b j < rank p := haL j (b j) _ hx (not_le.1 hxγ)
        have hB : Ico (b j) (b (j + 1)) ∈ p := by
          rw [← Iio_inter_Ici]
          refine inter_mem ((mem_iff_rank_le hP).2 (hLb j _ hx).le) ?_
          rw [← compl_Iio]
          exact Ultrafilter.compl_mem_iff_notMem.2 fun h ↦
            (not_le.2 hjx) ((mem_iff_rank_le hP).1 h)
        exact (mem_iff_of_inter_eq hB (hblock j)).trans (mem_iff_rank_le hP)
  obtain ⟨n, hn⟩ := hfin (chi A)
  let S : Set ℕ := {j | sch j = n}
  have hS : S.Infinite := by
    refine Set.infinite_of_injective_forall_mem (f := fun m ↦ Nat.pair n m) ?_ fun m ↦ ?_
    · intro m m' h
      simpa only [Nat.unpair_pair] using congrArg (fun k ↦ (Nat.unpair k).2) h
    · simp only [mem_ofPred_eq, Nat.unpair_pair, S, sch]
  have hinj : InjOn (fun j ↦ V (α j) n) S := by
    have key : ∀ j ∈ S, ∀ l ∈ S, j < l → V (α j) n ≠ V (α l) n := by
      intro j hj l hl hjl heq
      have h1 : chi (Iio (α l)) ∈ neOneBelow (ℓ (α j) n) := hℓ _ _ (heq ▸ hfV (α l) n)
      have h2 := chi_Iio_mem_neOneBelow_iff.1 h1
      have h3 : ℓ (α j) n < b (j + 1) := hj ▸ hℓb j
      exact absurd (h2.trans (h3.trans_le ((hbmono.monotone hjl).trans (hbα l).le)))
        (lt_irrefl _)
    intro j hj l hl heq
    rcases lt_trichotomy j l with h | h | h
    · exact absurd heq (key j hj l hl h)
    · exact h
    · exact absurd heq.symm (key l hl j hj h)
  refine (hS.image hinj).not_finite (hn.subset ?_)
  rintro _ ⟨j, hj, rfl⟩
  exact ⟨hV𝒱 _ _, hj ▸ hg j⟩

end TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

end
end _Consolidated_016

-- Source: TbeOp0843/Character.lean
section _Consolidated_017

/-!
# Character estimates from finite witnesses

Classify points by the least number of coordinates needed for one fixed
tolerance. A finite induction on the number of coordinates remaining gives
small local bases relative to each class.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp3534

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0843

noncomputable section

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B] {κ : Cardinal.{0}}

/-- At each point the relative topology has a base with at most κ members.
The neighborhoods in the family are given as ambient open sets. -/
def CharacterBound (S : Set A) (κ : Cardinal.{0}) : Prop :=
  ∀ a ∈ S, ∃ I : Type, #I ≤ κ ∧ ∃ V : I → Set A, (∀ i, IsOpen (V i) ∧ a ∈ V i) ∧
    ∀ O : Set A, IsOpen O → a ∈ O → ∃ i, V i ∩ S ⊆ O

/-- A finite test with room for `t` extra coordinates. The smaller the neighborhood
of `R`, the more restrictive the test. -/
def Controls (e : CpSpace B ≃ₜ CpSpace A) (δ : ℝ) (a : A) (κ : Cardinal.{0})
    (R : Finset B) (t : ℕ) : Prop :=
  ∃ I : Type, #I ≤ κ ∧ ∃ V : I → Set A, (∀ i, IsOpen (V i) ∧ a ∈ V i) ∧
    ∀ O : Set A, IsOpen O → a ∈ O → ∃ (i : I) (U : Set B), IsOpen U ∧ ↑R ⊆ U ∧
      ∀ b ∈ V i, ∀ L : Finset B, L.card ≤ t → Witness e δ b (U ∪ ↑L) → b ∈ O

/-- A finite collection of choices of size at most an infinite cardinal κ
can be made simultaneously within the same bound. -/
theorem mk_choices {J : Type} [Finite J] (hk : ℵ₀ ≤ κ) {I : J → Type}
    (hI : ∀ j, #(I j) ≤ κ) : #((j : J) → I j) ≤ κ := by
  have := Fintype.ofFinite J
  rw [mk_pi]
  refine (Cardinal.prod_le_prod _ (fun _ ↦ κ) hI).trans ?_
  rw [prod_const, lift_id, lift_id, mk_fintype, power_natCast]
  exact power_nat_le hk

variable {e : CpSpace B ≃ₜ CpSpace A} {δ : ℝ} {a : A}

/-- With no extra coordinates, separate the finitely many possibilities left
by openness of the homeomorphism. -/
theorem controls_zero [T35Space A] (hk : ℵ₀ ≤ κ) (hδ : 0 < δ)
    (R : Finset B) : Controls e δ a κ R 0 := by
  obtain ⟨D, hD⟩ := finite_control e hδ R
  obtain ⟨K, hk', hc, hsub⟩ := exists_mem_nhds_isClosed_subset
    (show ((D : Set A) \ {a})ᶜ ∈ 𝓝 a from
      D.finite_toSet.sdiff.isClosed.isOpen_compl.mem_nhds (by simp))
  refine ⟨Unit, mk_le_aleph0.trans hk, fun _ ↦ interior K,
    fun _ ↦ ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr hk'⟩, fun O hO ha ↦ ?_⟩
  obtain ⟨g, hg, h⟩ := hD (Kᶜ ∪ O) (hc.isOpen_compl.union hO) (by
    intro x hx
    by_cases he : x = a
    · exact Or.inr (he.symm ▸ ha)
    · exact Or.inl fun hK ↦ hsub hK ⟨hx, he⟩)
  refine ⟨(), {y | |g.val y| < δ}, isOpen_lt g.property.abs continuous_const,
    fun y hy ↦ hg y hy, fun b hb L hL hw ↦ ?_⟩
  have hl : L = ∅ := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hL)
  subst L
  by_contra hn
  exact hw g (by simp [small]) (h b fun ht ↦ ht.elim (fun hh ↦ hh (interior_subset hb)) hn)

private theorem shrink {x : B} [RegularSpace B] {U : Set B} (ho : IsOpen U) (h : x ∈ U) :
    ∃ W : Set B, IsOpen W ∧ x ∈ W ∧ closure W ⊆ U := by
  obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds h)
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hk,
    (closure_minimal interior_subset hc).trans hs⟩

/-- One step of the character induction. Failure of control by `R` gives finitely
many alternatives for an additional coordinate. -/
theorem controls_succ [T35Space B] (hk : ℵ₀ ≤ κ) (hδ : 0 < δ)
    (hB : CharacterBound (univ : Set B) κ) {R : Finset B} {t : ℕ}
    (hR : ¬ Witness e δ a (↑R)) [DecidableEq B]
    (ih : ∀ y ∉ R, Controls e δ a κ (insert y R) t) :
    Controls e δ a κ R (t + 1) := by
  classical
  obtain ⟨J, hdj, hJ⟩ := force_extra hδ hR
  choose I hI V hV h using fun j : J ↦ ih j.val (Finset.disjoint_left.mp hdj j.property)
  choose P hP W hW hb using fun j : J ↦ hB j.val (mem_univ _)
  let U (p : ∀ j, P j) := ⋃ j, W j (p j)
  choose g hg hg' using fun p ↦ hJ (U p) (isOpen_iUnion fun j ↦ (hW j (p j)).1)
    (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, (hW _ _).2⟩)
  refine ⟨((j : J) → I j) × ((j : J) → P j), ?_,
    fun z ↦ bad e (g z.2) ∩ ⋂ j, V j (z.1 j), ?_, ?_⟩
  · rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le hk (mk_choices hk hI) (mk_choices hk hP)
  · exact fun z ↦ ⟨(isOpen_bad _ _).inter (isOpen_iInter_of_finite fun j ↦ (hV j _).1),
      hg _, mem_iInter.mpr fun j ↦ (hV j _).2⟩
  intro O hO ha
  choose i N ho hs hn using fun j ↦ h j O hO ha
  have aux (j : J) : ∃ p : P j, W j p ⊆ N j ∧ closure (W j p) ⊆ (↑R : Set B)ᶜ := by
    obtain ⟨T, ht, hj, hc⟩ := shrink ((ho j).inter R.finite_toSet.isClosed.isOpen_compl)
      (show j.val ∈ N j ∩ (↑R : Set B)ᶜ from
        ⟨hs j (Finset.mem_insert_self ..), Finset.disjoint_left.mp hdj j.property⟩)
    obtain ⟨p, hp⟩ := hb j T ht hj
    rw [inter_univ] at hp
    exact ⟨p, hp.trans (subset_closure.trans (hc.trans inter_subset_left)),
      (closure_mono hp).trans (hc.trans inter_subset_right)⟩
  choose p hp hc using aux
  let T := ⋂ j, N j \ closure (W j (p j))
  refine ⟨(i, p), T, isOpen_iInter_of_finite fun j ↦ (ho j).sdiff isClosed_closure, ?_, ?_⟩
  · intro y hy
    exact mem_iInter.mpr fun j ↦ ⟨hs j (Finset.mem_insert_of_mem hy), fun h' ↦ hc j h' hy⟩
  intro b hb' L hL hw
  have hm : ∃ x ∈ L, x ∈ U p := by
    by_contra! hno
    apply hw (g p) _ hb'.1
    rintro x (hx | hx)
    · exact hg' _ _ fun hu ↦ by
        obtain ⟨j, hj⟩ := mem_iUnion.mp hu
        exact (mem_iInter.mp hx j).2 (subset_closure hj)
    · exact hg' _ _ (hno x hx)
  obtain ⟨x, hx, hxU⟩ := hm
  obtain ⟨j, hj⟩ := mem_iUnion.mp hxU
  apply hn j b (mem_iInter.mp hb'.2 j) (L.erase x)
  · have hpos := Finset.card_pos.mpr (show L.Nonempty from ⟨x, hx⟩)
    rw [Finset.card_erase_of_mem hx]
    omega
  · apply hw.mono
    rintro y (hy | hy)
    · exact Or.inl (mem_iInter.mp hy j).1
    by_cases he : y = x
    · exact Or.inl (he.symm ▸ hp j hj)
    · exact Or.inr (Finset.mem_erase.mpr ⟨he, hy⟩)

/-- Points with a common tolerance and minimal witness size. -/
def Stratum (e : CpSpace B ≃ₜ CpSpace A) (δ : ℝ) (n : ℕ) : Set A :=
  {a | (∃ F : Finset B, F.card = n ∧ Witness e δ a (↑F)) ∧
    ∀ R : Finset B, R.card < n → ¬ Witness e δ a (↑R)}

theorem mem_stratum (e : CpSpace B ≃ₜ CpSpace A) (a : A) :
    ∃ m n : ℕ, a ∈ Stratum e (1 / ((m : ℝ) + 1)) n := by
  classical
  obtain ⟨m, F, hf⟩ := has_witness e a
  have h : ∃ n : ℕ, ∃ D : Finset B, D.card = n ∧ Witness e (1 / ((m : ℝ) + 1)) a (↑D) :=
    ⟨_, F, rfl, hf⟩
  exact ⟨m, Nat.find h, Nat.find_spec h, fun R hr hw ↦ Nat.find_min h hr ⟨R, rfl, hw⟩⟩

/-- The bound on character of the original space transfers to each stratum. -/
theorem character_stratum [T35Space A] [T35Space B] (e : CpSpace B ≃ₜ CpSpace A)
    (hk : ℵ₀ ≤ κ) (hδ : 0 < δ) (hB : CharacterBound (univ : Set B) κ) (n : ℕ) :
    CharacterBound (Stratum e δ n) κ := by
  classical
  intro a ha
  have aux (t : ℕ) (R : Finset B) (hr : R.card + t = n) : Controls e δ a κ R t := by
    induction t generalizing R with
    | zero => exact controls_zero hk hδ R
    | succ t ih =>
      apply controls_succ hk hδ hB (ha.2 R (by omega))
      intro y hy
      apply ih
      rw [Finset.card_insert_of_notMem hy]
      omega
  obtain ⟨I, hi, V, hv, h⟩ := aux n ∅ (by simp only [Finset.card_empty, zero_add])
  refine ⟨I, hi, V, hv, fun O ho hO ↦ ?_⟩
  obtain ⟨i, U, -, -, ht⟩ := h O ho hO
  refine ⟨i, ?_⟩
  rintro b ⟨hb, ⟨⟨F, hf, hw⟩, -⟩⟩
  exact ht b hb F hf.le (hw.mono subset_union_right)

/-- The usual bound on character by finite coordinate tests. -/
theorem character_cp (X : Type) [TopologicalSpace X] (hk : ℵ₀ ≤ κ) (hx : #X ≤ κ) :
    CharacterBound (univ : Set (CpSpace X)) κ := by
  classical
  intro a _
  let I := {s : Finset (X × ℚ × ℚ) // a ∈ cpBox s}
  refine ⟨I, (mk_subtype_le _).trans ?_, fun s ↦ cpBox s.val, ?_, ?_⟩
  · rcases finite_or_infinite X with h | h
    · exact mk_le_aleph0.trans hk
    · obtain ⟨f, hf⟩ := exists_injective_finset (X := X)
      exact (mk_le_of_injective hf).trans hx
  · intro s
    refine ⟨?_, s.property⟩
    have he : cpBox s.val = ⋂ t ∈ s.val, (fun g : CpSpace X ↦ g.val t.1) ⁻¹'
        Ioo (t.2.1 : ℝ) t.2.2 := by ext g; simp only [cpBox, mem_ofPred_eq, Prod.forall,
            mem_iInter, mem_preimage, mem_Ioo]
    change IsOpen (cpBox s.val)
    rw [he]
    exact isOpen_biInter_finset fun t _ ↦ isOpen_Ioo.preimage (continuous_eval t.1)
  · intro O hO ha
    obtain ⟨s, hs, h⟩ := exists_cpBox_subset hO ha
    exact ⟨⟨s, hs⟩, inter_subset_left.trans h⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0843

end
end _Consolidated_017

-- Source: TbeOp0843/Compact.lean
section _Consolidated_018

/-!
# Transfer of σ-compactness under t-equivalence

An ultrafilter on points with witnesses in a compact family of tuples has a
limit. Pass first to a limit tuple, then use the finite control lemma to
obtain a limit point for which that tuple is a witness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp3534

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0843

noncomputable section

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B]

/-- An ultrafilter containing every neighborhood of a finite set converges. -/
theorem has_limit (p : Ultrafilter A) (D : Finset A)
    (h : ∀ U, IsOpen U → (↑D : Set A) ⊆ U → U ∈ p) :
    ∃ a : A, (p : Filter A) ≤ 𝓝 a := by
  by_contra! hn
  have aux (d : D) : ∃ U : Set A, d.val ∈ U ∧ IsOpen U ∧ U ∉ p := by
    by_contra! h'
    exact hn d.val ((nhds_basis_opens _).ge_iff.mpr fun U hU ↦ h' U hU.1 hU.2)
  choose U hu ho hm using aux
  have ev : ∀ᶠ x in (p : Filter A), ∀ d, x ∉ U d :=
    eventually_all.mpr fun d ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hm d)
  have ev' : ∀ᶠ x in (p : Filter A), x ∈ ⋃ d, U d :=
    h _ (isOpen_iUnion ho) fun d hd ↦ mem_iUnion.mpr ⟨⟨d, hd⟩, hu _⟩
  obtain ⟨x, hx, hx'⟩ := (ev.and ev').exists
  obtain ⟨d, hd⟩ := mem_iUnion.mp hx'
  exact hx d hd

/-- Points with a witness in a restricted family of tuples. -/
def supported (e : CpSpace B ≃ₜ CpSpace A) (δ : ℝ) {n : ℕ} (K : Set (Fin n → B)) : Set A :=
  {a | ∃ z ∈ K, Witness e δ a (range z)}

theorem compact_supported [T35Space A] [Nonempty B] (e : CpSpace B ≃ₜ CpSpace A)
    {δ : ℝ} (hδ : 0 < δ) {n : ℕ} {K : Set (Fin n → B)} (hK : IsCompact K) :
    IsCompact (supported e δ K) := by
  classical
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro p hp
  choose! w hK' hw using fun a (ha : a ∈ supported e δ K) ↦
    show ∃ z ∈ K, Witness e δ a (range z) from ha
  have ev : ∀ᶠ a in (p : Filter A), a ∈ supported e δ K := hp
  have hmap : K ∈ Ultrafilter.map w p := Ultrafilter.mem_map.mpr (ev.mono hK')
  obtain ⟨z, hz, hz'⟩ := isCompact_iff_ultrafilter_le_nhds'.mp hK _ hmap
  rw [Ultrafilter.coe_map] at hz'
  have hwz : Tendsto w (p : Filter A) (𝓝 z) := hz'
  have ht (g : CpSpace B) (hg : g ∈ small (range z) δ) :
      ∀ᶠ b in (p : Filter A), b ∉ bad e g := by
    have aux : ∀ᶠ b in (p : Filter A), ∀ j, |g.val (w b j)| < δ :=
      eventually_all.mpr fun j ↦ (tendsto_pi_nhds.mp hwz j).eventually
        ((isOpen_lt g.property.abs continuous_const).mem_nhds (hg _ (mem_range_self j)))
    filter_upwards [ev, aux] with b hb hb'
    apply hw b hb g
    rintro _ ⟨j, rfl⟩
    exact hb' j
  obtain ⟨D, hD⟩ := finite_control e hδ (Finset.univ.image z)
  obtain ⟨a, ha⟩ := has_limit p D (by
    intro U hu hd
    obtain ⟨g, hg, hg'⟩ := hD U hu hd
    have hs : g ∈ small (range z) δ := by simpa only [Finset.coe_image, Finset.coe_univ,
        image_univ] using hg
    exact (ht g hs).mono fun b hb ↦ by_contra fun hn ↦ hb (hg' b hn))
  refine ⟨a, ⟨z, hz, fun g hg hbad ↦ ?_⟩, ha⟩
  have he : ∀ᶠ b in (p : Filter A), b ∈ bad e g := ha ((isOpen_bad e g).mem_nhds hbad)
  obtain ⟨b, hb, hb'⟩ := (he.and (ht g hg)).exists
  exact hb' hb

/-- A homeomorphism of pointwise function spaces transfers σ-compactness
between the underlying spaces. -/
theorem sigma_of_homeo [T35Space A] [Nonempty B] [SigmaCompactSpace B]
    (e : CpSpace B ≃ₜ CpSpace A) : SigmaCompactSpace A := by
  classical
  let S (i : ℕ × ℕ × ℕ) := supported e (1 / ((i.1 : ℝ) + 1))
    (compactCovering (Fin i.2.1 → B) i.2.2)
  have he : ⋃ i, S i = Set.univ := by
    refine eq_univ_of_forall fun a ↦ ?_
    obtain ⟨m, F, hw⟩ := has_witness e a
    let z (j : Fin F.card) := (F.equivFin.symm j).val
    obtain ⟨k, hk⟩ := exists_mem_compactCovering z
    refine mem_iUnion.mpr ⟨(m, F.card, k), z, hk, hw.mono ?_⟩
    intro x hx
    exact ⟨F.equivFin ⟨x, hx⟩, by simp only [Equiv.symm_apply_apply, z]⟩
  refine ⟨he ▸ isSigmaCompact_iUnion S fun i ↦ ?_⟩
  exact (compact_supported e (by positivity) (isCompact_compactCovering _ _)).isSigmaCompact

/-- On a finite T₁ space every real function is continuous. -/
theorem sigma_of_finite (X : Type) [TopologicalSpace X] [T1Space X] [Finite X] :
    SigmaCompactSpace (CpSpace X) := by
  let f (g : X → ℝ) : CpSpace X := ⟨g, continuous_of_discreteTopology⟩
  have hf : Continuous f := continuous_id.subtype_mk _
  have hs : Surjective f := fun g ↦ ⟨g.val, rfl⟩
  exact ⟨by rw [← hs.range_eq, ← image_univ]; exact isSigmaCompact_univ.image hf⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0843

end
end _Consolidated_018

-- Source: TbeOp3534.lean
section _Consolidated_019

/-!
# Orthocompactness of `C_p(X)` implies metacompactness

For every Tychonoff space `X`, if `C_p(X)` is orthocompact then `C_p(X)` is metacompact
(`TopologyByExample.OpenProblems.Solutions.TbeOp3534.metacompactSpace_of_isOrthocompact`). This
answers positively, as it is stated in the problem catalogue, the metacompactness part of Open
Problem 4.5.9 of V. V. Tkachuk, *A `C_p`-Theory Problem Book. Topological and Function Spaces*
(Springer, 2011); the book itself was not read. No published source recording the answer was
found. The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. Not claimed as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3534

open TkachukCpOpenProblems

/-- If `C_p(X)` is orthocompact for a Tychonoff space `X`, then `C_p(X)` is metacompact. -/
theorem proved : CpOrthocompactImpliesMetacompact :=
  fun _ _ _ hX ↦ metacompactSpace_of_isOrthocompact hX

end TopologyByExample.OpenProblems.Solutions.TbeOp3534

end
end _Consolidated_019

-- Source: TbeOp0639/Cover.lean
section _Consolidated_020

/-!
# Covering finite tuples of levels

The order compactification of the set of levels gives a finite cover at each precision.
To cover a tuple with some entries at the end, fix its other entries. A diagonal argument
makes the neighbourhood of those entries and the threshold on the column limits uniform.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Order
open scoped Cardinal
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0639

open X

/-- For intervals ending at arbitrarily prescribed levels, keep one lower bound and one
parameter while letting the right endpoint increase. -/
theorem uniform_intervals {D : Type} (hD : #D < CardinalCharacteristics.boundingNumber)
    (P : D → Index → Index → Prop)
    (hmono : ∀ d a b a' b', P d a b → a ≤ a' → b' ≤ b → P d a' b')
    (h : ∀ b : Index, ⊥ < b → ∃ d a, a < b ∧ P d a b) :
    ∃ d a, ∀ b, P d a b := by
  by_contra! hc
  choose f hf using hc
  choose u hu using fun a => bound hD fun d => f d a
  let v : ℕ → Index := fun n => Nat.rec ⊥ (fun _ x => max (succ x) (u x)) n
  have hv (n : ℕ) : v n < v (n+1) := (lt_succ _).trans_le (le_max_left _ _)
  have huv (n : ℕ) : u (v n) ≤ v (n+1) := le_max_right _ _
  obtain ⟨b, hb⟩ := sequence_sup v
  obtain ⟨d, a, hab, hp⟩ := h b ((hv 0).trans_le (hb.1 (mem_range_self 1)))
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (lt_isLUB_iff hb).mp hab
  exact hf d (v n) (hmono d a b _ _ hp hn.le
    ((hu _ d).le.trans ((huv n).trans (hb.1 (mem_range_self (n+1))))))

/-- A neighbourhood of a finite set `F`, cut out by finitely many lower endpoints. -/
def patch {q : Index} (F : Finset Index) (p : Finset (Iio q)) : Set Index :=
  ⋃ i ∈ F, Iic i ∩ ⋂ a ∈ p, {j | a.val < i → a.val < j}

theorem open_patch {q : Index} (F : Finset Index) (p : Finset (Iio q)) :
    IsOpen (patch F p) := by
  unfold patch
  refine isOpen_iUnion fun i => isOpen_iUnion fun _ =>
    (open_initial i).inter (isOpen_biInter_finset fun a _ => ?_)
  by_cases h : a.val < i
  · simpa only [h, forall_const, Ioi] using (isOpen_Ioi (a := a.val))
  simp only [h, IsEmpty.forall_iff, ofPred_true, isOpen_univ]

theorem mem_patch {q i : Index} {F : Finset Index} (p : Finset (Iio q)) (hi : i ∈ F) :
    i ∈ patch F p :=
  mem_iUnion₂.mpr ⟨i, hi, self_mem_Iic, mem_iInter₂.mpr fun _ _ h => h⟩

theorem exists_patch {q : Index} {F : Finset Index} (hq : ∀ i ∈ F, i ≤ q)
    {U : Set Index} (ho : IsOpen U) (hu : ∀ i ∈ F, i ∈ U) :
    ∃ p : Finset (Iio q), patch F p ⊆ U := by
  classical
  have hex (i : F) :
      ∃ p : Finset (Iio q), ∀ j ≤ i.val, (∀ a ∈ p, a.val < i.val → a.val < j) → j ∈ U := by
    by_cases h : ∃ l, l < i.val
    · obtain ⟨l, hl, hs⟩ := exists_Ioc_subset_of_mem_nhds
        (ho.mem_nhds (hu _ i.property)) h
      let a : Iio q := ⟨l, hl.trans_le (hq _ i.property)⟩
      exact ⟨{a}, fun j hj ha => hs ⟨ha a (Finset.mem_singleton_self _) hl, hj⟩⟩
    refine ⟨∅, fun j hj _ => ?_⟩
    rw [hj.eq_or_lt.resolve_right (fun hp => h ⟨j, hp⟩)]
    exact hu _ i.property
  choose p hp using hex
  refine ⟨F.attach.biUnion p, ?_⟩
  intro j hj
  obtain ⟨i, hi, hji, h⟩ := mem_iUnion₂.mp hj
  exact hp ⟨i, hi⟩ j hji fun a ha =>
    mem_iInter₂.mp h a (Finset.mem_biUnion.mpr ⟨⟨i, hi⟩, Finset.mem_attach _ _, ha⟩)

theorem parameter_bound (q : Index) :
    #(Finset (Iio q) × ℕ) < CardinalCharacteristics.boundingNumber := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
  apply Cardinal.mul_lt_of_lt aleph0_lt_boundingNumber.le _ aleph0_lt_boundingNumber
  rcases finite_or_infinite (Iio q) with h | h
  · exact Cardinal.mk_le_aleph0.trans_lt aleph0_lt_boundingNumber
  rw [Cardinal.mk_finset_of_infinite]
  exact cardinal_initial_boundingIndex q

local instance : T2Space (CpSpace X) :=
  inferInstanceAs (T2Space {f : X → ℝ // Continuous f})

variable {z : CpSpace X} {r t s : ℝ} {P : Set (CpSpace X)}

/-- A closed selection works on all finite subsets of some open neighbourhood of the
specified levels together with an entire tail. -/
theorem cover_near (hrt : r < t) (hts : t < s)
    (hP : ∀ G : Finset Index, ∃ f ∈ P, ∀ j ∈ G, err z f (level j) < r)
    (F : Finset Index) :
    ∃ (V : Set Index) (a : Index) (B : Set (CpSpace X)),
      IsOpen V ∧ (∀ i ∈ F, i ∈ V) ∧ B ⊆ P ∧ IsClosed B ∧
      ∀ b : Index, ∃ f ∈ B, ∀ j ≤ b, j ∈ V ∨ a < j → err z f (level j) < s := by
  classical
  have ho (f) : IsOpen {i | err z f (level i) < r} :=
    isOpen_lt ((err_continuous _ _).comp level_continuous) continuous_const
  by_cases he : ∃ f ∈ P, (∀ i ∈ F, err z f (level i) < r) ∧
      ∀ᶠ i in atTop, err z f (level i) < s
  · obtain ⟨f, hf, hF, ht⟩ := he
    obtain ⟨a, ha⟩ := eventually_atTop.mp ht
    refine ⟨_, a, {f}, ho f, hF, singleton_subset_iff.mpr hf, isClosed_singleton, ?_⟩
    refine fun b => ⟨f, rfl, fun j _ hj => ?_⟩
    exact hj.elim (fun h => lt_trans h (hrt.trans hts)) (fun h => ha _ h.le)
  obtain ⟨q, hq⟩ := F.exists_le
  let Q (p : Finset (Iio q)) := {f ∈ P | ∀ i ∈ patch F p, err z f (level i) < r}
  let H (d : Finset (Iio q) × ℕ) (a b : Index) :=
    ∃ f ∈ Q d.1, (∀ j, a < j → j ≤ b → err z f (level j) < r) ∧
      (∀ᶠ j in atTop, t ≤ err z f (level j)) ∧ ∀ n, d.2 ≤ n → t ≤ err z f (tip n)
  have hmono : ∀ d a b a' b', H d a b → a ≤ a' → b' ≤ b → H d a' b' := by
    rintro d a b a' b' ⟨f, hf, hlow, hh⟩ ha hb
    exact ⟨f, hf, fun j hj hj' => hlow _ (ha.trans_lt hj) (hj'.trans hb), hh⟩
  have hex (b : Index) (hb : ⊥ < b) : ∃ d a, a < b ∧ H d a b := by
    obtain ⟨f, hf, h⟩ := hP (insert b F)
    have hF (i) (hi : i ∈ F) := h i (Finset.mem_insert_of_mem hi)
    obtain ⟨p, hp⟩ := exists_patch hq (ho f) hF
    obtain ⟨a, ha, hlo⟩ := exists_Ioc_subset_of_mem_nhds
      ((ho f).mem_nhds (h b (Finset.mem_insert_self _ _))) ⟨⊥, hb⟩
    have hh := (tail_dichotomy ((err_continuous z f).comp level_continuous) hts).resolve_left
      (fun htail => he ⟨f, hf, hF, htail⟩)
    have ht := tips_in_closure (isOpen_lt continuous_const (err_continuous z f)) hh
    obtain ⟨m, hm⟩ := eventually_atTop.mp ht
    refine ⟨(p, m), a, ha, f, ⟨hf, fun _ hi => hp hi⟩, fun j h1 h2 => hlo ⟨h1, h2⟩,
      hh.mono fun _ hj => hj.le, fun n hn => ?_⟩
    exact closure_minimal (fun {_} hx => le_of_lt hx)
      (isClosed_le continuous_const (err_continuous z f)) (hm n hn)
  obtain ⟨⟨p, m⟩, a, h⟩ := uniform_intervals (parameter_bound q) H hmono hex
  obtain ⟨B, hB, hc, hcov⟩ := closed_selection (P := Q p) (z := z) (m := m) (a := a) hrt h
  refine ⟨patch F p, a, B, open_patch _ _, fun _ hi => mem_patch _ hi,
    fun _ hf => (hB hf).1, hc, ?_⟩
  intro b
  obtain ⟨f, hf, hl⟩ := hcov b
  refine ⟨f, hf, fun j hj h' => lt_trans ?_ (hrt.trans hts)⟩
  exact h'.elim ((hB hf).2 j) fun h1 => hl j h1 hj

/-- At a fixed precision a single closed selection covers all tuples of a fixed length. -/
theorem cover_tuples (hrt : r < t) (hts : t < s)
    (hP : ∀ G : Finset Index, ∃ f ∈ P, ∀ j ∈ G, err z f (level j) < r) (k : ℕ) :
    ∃ B ⊆ P, IsClosed B ∧
      ∀ x : Fin k → Index, ∃ f ∈ B, ∀ i, err z f (level (x i)) < s := by
  classical
  let proj : WithTop Index → Index := WithTop.untopD ⊥
  let F (x : Fin k → WithTop Index) := Finset.univ.image (proj ∘ x)
  choose V a B ho hv hb hc hcov using fun x => cover_near hrt hts hP (F x)
  let W (x : Fin k → WithTop Index) :=
    WithTop.some '' V x ∪ Ioi (a x : WithTop Index)
  have hw (x) : IsOpen (W x) :=
    (WithTop.isOpenEmbedding_coe.isOpenMap _ (ho x)).union isOpen_Ioi
  let U (x : Fin k → WithTop Index) := ⋂ i, (fun y : Fin k → WithTop Index => y i) ⁻¹' W x
  have hu (x) : IsOpen (U x) := isOpen_iInter_of_finite fun i =>
    (hw x).preimage (continuous_apply i)
  have hx (x : Fin k → WithTop Index) : x ∈ U x := by
    apply mem_iInter.mpr
    intro i
    have hmem : proj (x i) ∈ V x := hv x _ (Finset.mem_image_of_mem _ (Finset.mem_univ i))
    change x i ∈ W x
    generalize x i = y at hmem ⊢
    cases y with
    | top => exact Or.inr (WithTop.coe_lt_top _)
    | coe j => exact Or.inl ⟨j, hmem, rfl⟩
  obtain ⟨L, hL⟩ := isCompact_univ.elim_finite_subcover U hu
    (fun x _ => mem_iUnion.mpr ⟨x, hx x⟩)
  refine ⟨⋃ x ∈ L, B x, iUnion₂_subset fun x _ => hb x,
    isClosed_biUnion_finset (fun x _ => hc x), ?_⟩
  intro y
  obtain ⟨x, hxL, he⟩ := mem_iUnion₂.mp (hL (mem_univ (WithTop.some ∘ y)))
  obtain ⟨b, hb⟩ := (finite_range y).bddAbove
  obtain ⟨f, hf, h⟩ := hcov x b
  refine ⟨f, mem_iUnion₂.mpr ⟨x, hxL, hf⟩, fun i => h _ (hb (mem_range_self i)) ?_⟩
  have hmem : (y i : WithTop Index) ∈ W x := mem_iInter.mp he i
  rcases hmem with ⟨j, hj, heq⟩ | hlt
  · exact Or.inl (WithTop.coe_injective heq ▸ hj)
  exact Or.inr (WithTop.coe_lt_coe.mp hlt)

end TopologyByExample.OpenProblems.Solutions.TbeOp0639

end
end _Consolidated_020

-- Source: TbeOp0306/Christensen.lean
section _Consolidated_021

/-!
# Monotone resolutions of compact subsets of a metric space

We prove the direction of the compact-resolution criterion of Christensen that
is needed here. If a subset of a metric space admits a monotone family of closed
subsets cofinal for closed subsets of the ambient space lying inside it, then
it is a Gδ. We then apply the criterion to the remainder of a metrizable image,
as in the bounded-resolution argument of Ferrando, Kąkol and Śliwa.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.AnalyticHost

variable {M : Type} [MetricSpace M]

private theorem closed_shrinking (x : M) (K : ℕ → Set M) (hk : ∀ n, IsClosed (K n))
    (hsub : ∀ n, K n ⊆ Metric.ball x (1 / ((n : ℝ) + 1))) :
    IsClosed (insert x (⋃ n, K n)) := by
  refine isClosed_iff_frequently.mpr fun y hy ↦ ?_
  by_cases h : y = x
  · exact h.symm ▸ mem_insert _ _
  let r := dist y x / 2
  have hr : 0 < r := half_pos (dist_pos.mpr h)
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds hr))
  have ho : {z | r < dist z x} ∈ 𝓝 y :=
    (isOpen_lt continuous_const (continuous_id.dist continuous_const)).mem_nhds
      (show r < dist y x from half_lt_self (dist_pos.mpr h))
  have hf : ∃ᶠ z in 𝓝 y, z ∈ ⋃ n ∈ Iio N, K n := by
    apply (hy.and_eventually ho).mono
    rintro z ⟨hz, hz'⟩
    change r < dist z x at hz'
    rcases hz with rfl | hz
    · simp only [dist_self, hr.not_gt] at hz'
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz
    refine mem_iUnion₂.mpr ⟨n, show n < N from lt_of_not_ge fun hle ↦ ?_, hn⟩
    exact hz'.not_ge ((Metric.mem_ball.mp (hsub n hn)).le.trans (hN n hle).le)
  have hc := (finite_Iio N).isClosed_biUnion fun n _ ↦ hk n
  obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp (isClosed_iff_frequently.mp hc _ hf)
  exact mem_insert_of_mem _ (mem_iUnion.mpr ⟨i, hi⟩)

private def initial (n : ℕ) (p : ℕ → ℕ) : Fin n → ℕ := fun i ↦ p i

private theorem bound_along_branch (p a : ℕ → ℕ → ℕ)
    (hp : ∀ n, initial n (p (n + 1)) = initial n (p n))
    (ha : ∀ n, initial n (a n) = initial n (p n)) :
    ∃ b : ℕ → ℕ, ∀ n, a n ≤ b := by
  have hbound (k : ℕ) : ∃ N, ∀ n, a n k ≤ N := by
    obtain ⟨L, hL⟩ := ((finite_Iic k).image (fun n ↦ a n k)).exists_le
    refine ⟨max L (p (k + 1) k), fun n ↦ ?_⟩
    rcases le_or_gt n k with h | h
    · exact (hL _ (mem_image_of_mem _ h)).trans (le_max_left _ _)
    have he : p n k = p (k + 1) k := by
      induction n, h using Nat.le_induction with
      | base => rfl
      | succ n hn ih => exact (congrFun (hp n) ⟨k, hn⟩).trans ih
    exact ((congrFun (ha n) ⟨k, h⟩).trans he).le.trans (le_max_right _ _)
  choose b hb using hbound
  exact ⟨b, fun n k ↦ hb k n⟩

variable (R : Set M) (C : (ℕ → ℕ) → Set M)

/-- A prescribed initial segment still allows all closed subsets locally. -/
private def good {n : ℕ} (s : Fin n → ℕ) : Set M :=
  {x | ∃ V, IsOpen V ∧ x ∈ V ∧ ∀ D : Set M, IsClosed D → D ⊆ R ∩ V →
    ∃ p, initial n p = s ∧ D ⊆ C p}

private theorem good_open {n : ℕ} (s : Fin n → ℕ) : IsOpen (good R C s) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro x ⟨V, ho, hx, h⟩
  exact ⟨V, fun _ hy ↦ ⟨V, ho, hy, h⟩, ho, hx⟩

private def nextGood {n : ℕ} (s : Fin n → ℕ) : Set M :=
  {x | ∃ p, initial n p = s ∧ x ∈ good R C (initial (n + 1) p)}

private theorem next_open {n : ℕ} (s : Fin n → ℕ) : IsOpen (nextGood R C s) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro x ⟨p, hp, hx⟩
  exact ⟨_, fun _ hy ↦ ⟨p, hp, hy⟩, good_open R C (initial (n + 1) p), hx⟩

private theorem good_step {x : M} (hx : x ∈ R) {n : ℕ} (s : Fin n → ℕ)
    (h : x ∈ good R C s) : x ∈ nextGood R C s := by
  classical
  obtain ⟨V, hv, hxv, hV⟩ := h
  by_contra hn
  have bad (k : ℕ) : ∃ D : Set M, IsClosed D ∧
      D ⊆ R ∩ (V ∩ Metric.ball x (1 / ((k : ℝ) + 1))) ∧
      ∀ p, initial n p = s → p n = k → ¬ D ⊆ C p := by
    by_contra! hbad
    let p : ℕ → ℕ := fun i ↦ if hi : i < n then s ⟨i, hi⟩ else k
    have hp : initial n p = s := by ext i; simp only [initial, Fin.is_lt, ↓reduceDIte, Fin.eta, p]
    refine hn ⟨p, hp, _, hv.inter Metric.isOpen_ball,
      ⟨hxv, Metric.mem_ball_self (show 0 < 1 / ((k : ℝ) + 1) by positivity)⟩, ?_⟩
    intro D hd hs
    obtain ⟨q, hq, he, hsub⟩ := hbad D hd hs
    refine ⟨q, ?_, hsub⟩
    funext i
    rcases lt_or_eq_of_le (Nat.le_of_lt_succ i.isLt) with hi | hi
    · exact congrFun (hq.trans hp.symm) ⟨i, hi⟩
    · simpa [initial, hi, p] using he
  choose K hk hs hbad using bad
  have hc := closed_shrinking x K hk fun k _ h ↦ (hs k h).2.2
  obtain ⟨p, hp, hsub⟩ := hV _ hc (by
    rintro _ (rfl | hy)
    · exact ⟨hx, hxv⟩
    · obtain ⟨k, hk'⟩ := mem_iUnion.mp hy
      exact ⟨(hs k hk').1, (hs k hk').2.1⟩)
  exact hbad (p n) p hp rfl fun y hy ↦ hsub (mem_insert_of_mem _ (mem_iUnion.mpr ⟨p n, hy⟩))

private theorem follow {x : M} (h₀ : x ∈ good R C (initial 0 0))
    (hstep : ∀ n (s : Fin n → ℕ), x ∈ good R C s → x ∈ nextGood R C s) :
    ∃ p : ℕ → ℕ → ℕ, (∀ n, x ∈ good R C (initial n (p n))) ∧
      ∀ n, initial n (p (n + 1)) = initial n (p n) := by
  classical
  have step (n : ℕ) (a : ℕ → ℕ) :
      ∃ p, x ∈ good R C (initial n a) →
        initial n p = initial n a ∧ x ∈ good R C (initial (n + 1) p) := by
    by_cases ha : x ∈ good R C (initial n a)
    · obtain ⟨p, hp⟩ := hstep n _ ha
      exact ⟨p, fun _ ↦ hp⟩
    · exact ⟨a, fun h ↦ (ha h).elim⟩
  choose f hf using step
  let p := Nat.rec (motive := fun _ ↦ ℕ → ℕ) 0 f
  have hp (n : ℕ) : x ∈ good R C (initial n (p n)) := by
    induction n with
    | zero => exact h₀
    | succ n ih => exact (hf n (p n) ih).2
  exact ⟨p, hp, fun n ↦ (hf n (p n) (hp n)).1⟩

/-- A monotone family of closed sets, cofinal for all closed subsets of the remainder,
makes the remainder a Gδ. -/
public theorem isGδ_of_cofinal (hclosed : ∀ a, IsClosed (C a)) (hsub : ∀ a, C a ⊆ R)
    (hmono : Monotone C)
    (hcof : ∀ D : Set M, IsClosed D → D ⊆ R → ∃ a, D ⊆ C a) : IsGδ R := by
  classical
  have he : R = closure R ∩ ⋂ n, ⋂ s : Fin n → ℕ,
      ((good R C s)ᶜ ∪ nextGood R C s) := by
    ext x
    constructor
    · intro hx
      refine ⟨subset_closure hx, mem_iInter₂.mpr fun n s ↦ ?_⟩
      exact or_iff_not_imp_left.mpr fun h ↦ good_step R C hx s (not_not.mp h)
    · rintro ⟨hx, hs⟩
      have h₀ : x ∈ good R C (initial 0 0) := by
        refine ⟨univ, isOpen_univ, mem_univ _, fun D hd hr ↦ ?_⟩
        obtain ⟨a, ha⟩ := hcof D hd (hr.trans inter_subset_left)
        exact ⟨a, Subsingleton.elim _ _, ha⟩
      obtain ⟨p, hp, hp'⟩ := follow R C h₀ fun n s h ↦
        (mem_iInter₂.mp hs n s).resolve_left fun h' ↦ h' h
      have near (n : ℕ) : ∃ a, initial n a = initial n (p n) ∧
          ∃ y ∈ C a, dist x y < 1 / ((n : ℝ) + 1) := by
        obtain ⟨V, hv, hxv, hv'⟩ := hp n
        have hn := Metric.ball_mem_nhds x (show 0 < 1 / ((n : ℝ) + 1) by positivity)
        obtain ⟨y, ⟨hy, hdist⟩, hyr⟩ := mem_closure_iff_nhds.mp hx _
          (inter_mem (hv.mem_nhds hxv) hn)
        obtain ⟨a, ha, hm⟩ := hv' {y} isClosed_singleton (singleton_subset_iff.mpr ⟨hyr, hy⟩)
        exact ⟨a, ha, y, hm rfl, by rw [dist_comm]; exact hdist⟩
      choose a ha y hy hd using near
      obtain ⟨b, hb⟩ := bound_along_branch p a hp' ha
      apply hsub b
      rw [← (hclosed b).closure_eq]
      refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      exact ⟨y n, hmono (hb n) (hy n), (hd n).trans hn⟩
  rw [he]
  exact isClosed_closure.isGδ.inter (IsGδ.iInter fun _ ↦ IsGδ.iInter fun s ↦
    (good_open R C s).isClosed_compl.isGδ.union (next_open R C s).isGδ)

variable {X : Type} [TopologicalSpace X]

private theorem range_in_compact [CompactSpace M] (hr : HasResolution X)
    {f : X → M} (hf : Continuous f) : IsSigmaCompact (range f) := by
  obtain ⟨B, hB, hdom⟩ := hr
  let K := fun a ↦ {y : M | ∀ x, 1 ≤ dist (f x) y * B a x}
  have hc (a) : IsClosed (K a) := by
    unfold K
    rw [ofPred_forall]
    exact isClosed_iInter fun x ↦ isClosed_le continuous_const
      ((continuous_const.dist continuous_id).mul continuous_const)
  have hs (a) : K a ⊆ (range f)ᶜ := by
    rintro _ hy ⟨x, rfl⟩
    have := hy x
    norm_num at this
  have hm : Monotone K := by
    intro a b hab y hy x
    exact (hy x).trans (mul_le_mul_of_nonneg_left (by exact_mod_cast hB hab x) dist_nonneg)
  have hg : IsGδ (range f)ᶜ := by
    refine isGδ_of_cofinal _ K hc hs hm fun D hd hD ↦ ?_
    rcases D.eq_empty_or_nonempty with h | hn
    · exact ⟨0, by rw [h]; exact empty_subset _⟩
    have hp (x : X) : 0 < Metric.infDist (f x) D := by
      rw [← Metric.infDist_pos_iff_notMem_closure hn, hd.closure_eq]
      exact fun h ↦ hD h (mem_range_self _)
    have hcont : Continuous (fun x ↦ 1 / Metric.infDist (f x) D) :=
      continuous_const.div ((Metric.continuous_infDist_pt D).comp hf) fun x ↦ (hp x).ne'
    obtain ⟨a, ha⟩ := hdom _ hcont
    refine ⟨a, fun y hy x ↦ ?_⟩
    rw [mul_comm]
    exact ((div_le_iff₀ (hp x)).mp (ha x)).trans
      (mul_le_mul_of_nonneg_left (Metric.infDist_le_dist_of_mem hy) (by positivity))
  obtain ⟨U, hU, he⟩ := hg.eq_iInter_nat
  refine ⟨fun n ↦ (U n)ᶜ, fun n ↦ (hU n).isClosed_compl.isCompact, ?_⟩
  rw [← compl_iInter, ← he, compl_compl]

/-- Every continuous image in a second-countable metrizable space is σ-compact. -/
public theorem sigma_image {Y : Type} [TopologicalSpace Y] [MetrizableSpace Y]
    [SecondCountableTopology Y] (hr : HasResolution X) {f : X → Y} (hf : Continuous f) :
    IsSigmaCompact (range f) := by
  let := metrizableSpaceMetric Y
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := Y)
  let := metrizableSpaceMetric (ℕ → unitInterval)
  rw [he.isSigmaCompact_iff, ← range_comp]
  exact range_in_compact hr (he.continuous.comp hf)

end TopologyByExample.OpenProblems.AnalyticHost

end _Consolidated_021

-- Source: TbeOp0442/Transfer.lean
section _Consolidated_022

/-!
# Matching a finite list of tests by a matrix of colors

Above a common bound γ, label the moving indices by positions in a
finite tuple. A test is recorded by its label and two basic open sets,
one in the plane and one in the real line. A matrix of colors ensures
that the later function passes the earlier tests with the same record.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo
noncomputable section

/-- A fixed index below the bound or a position in the tuple above it. -/
abbrev Label (γ : Omega2) (k : ℕ) := Iio γ ⊕ Fin k

/-- The finite record of a neighbourhood, including the matrix to request. -/
abbrev Pattern (γ : Omega2) (k : ℕ) :=
  (Fin k → Fin k → ℕ) × Finset (Label γ k × Basic Plane × Basic ℝ)

variable {c : Omega2 → Omega2 → ℕ} {γ : Omega2} {k : ℕ}
variable {f : CpSpace (carrier c)} {U : Set (CpSpace (carrier c))}

/-- Resolve an index by looking up its position in the moving tuple if needed. -/
def labelIndex (a : Fin k → Omega2) : Label γ k → Omega2 :=
  Sum.elim Subtype.val a

/-- Every point on the indicated patch of every recorded plane meets
the corresponding scalar constraint. -/
def Passes (P : Pattern γ k) (a : Fin k → Omega2) (g : CpSpace (carrier c)) : Prop :=
  ∀ z ∈ P.2, ∀ t ∈ z.2.1.val, g.val (point c (labelIndex a z.1) t) ∈ z.2.2.val

/-- A pattern transfers membership in `U` to a scalar function on a later
tuple when its matrix is realized between the two tuples. -/
def Transfers (P : Pattern γ k) (a : Fin k → Omega2) (f : CpSpace (carrier c))
    (U : Set (CpSpace (carrier c))) : Prop :=
  (∀ g : CpSpace (carrier c), Passes P a g → g ∈ U) ∧
  ∀ b : Fin k → Omega2, (∀ i, γ ≤ b i) → (∀ i j, b i < a j) →
    (∀ i j, c (b i) (a j) = P.1 i j) → Passes P b f

private theorem matrix_for (T : Tests f U) (a : Fin k → Omega2) :
    ∃ H : Fin k → Fin k → ℕ, ∀ i j (x : T.F), T.i x = a i →
      (sample (H i j)).val (T.t x) ∈ T.V x (a j) := by
  classical
  have aux (i j : Fin k) : ∃ n, ∀ x : T.F, T.i x = a i →
      (sample n).val (T.t x) ∈ T.V x (a j) := by
    let s := Finset.univ.filter (fun x ↦ T.i x = a i)
    have h (x) (hx : x ∈ s) : IsOpen (T.V x (a j)) ∧
        (composed c (a i) (a j) (T.u (a i))).val (T.t x) ∈ T.V x (a j) := by
      rw [← (Finset.mem_filter.mp hx).2]
      exact T.hit x _
    obtain ⟨n, hn⟩ := sample_hits s T.t (fun x ↦ T.V x (a j)) _ h
    exact ⟨n, fun x hx ↦ hn x (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hx⟩)⟩
  choose H hH using aux
  exact ⟨H, hH⟩

private theorem patch_for (T : Tests f U) (a : Fin k → Omega2)
    (hi : ∀ j ∈ T.s, j < γ ∨ j ∈ range a) (ha : ∀ j, γ ≤ a j)
    (H : Fin k → Fin k → ℕ)
    (hH : ∀ i j (x : T.F), T.i x = a i → (sample (H i j)).val (T.t x) ∈ T.V x (a j))
    (x : T.F) (r : Label γ k) (hr : labelIndex a r = T.i x) :
    ∃ W : Basic Plane, T.t x ∈ W.val ∧
      ∀ b : Fin k → Omega2, (∀ i, γ ≤ b i) → (∀ i j, b i < a j) →
        (∀ i j, c (b i) (a j) = H i j) →
        ∀ t ∈ W.val, f.val (point c (labelIndex b r) t) ∈ (T.B x).val := by
  rcases r with j | i
  · have ho := (isOpen_of_mem_countableBasis (T.B x).property).preimage
      (f.property.comp (point_continuous c (T.i x)))
    obtain ⟨W, ht, hw⟩ := basic_subset ho (show T.t x ∈ _ from T.mem x)
    refine ⟨W, ht, fun b _ _ _ t h ↦ ?_⟩
    rw [show labelIndex b (.inl j) = T.i x from hr]
    exact hw h
  · change a i = T.i x at hr
    let V (j : Fin k) := (sample (H i j)).val ⁻¹' T.V x (a j)
    have ho : IsOpen (⋂ j, V j) := isOpen_iInter_of_finite fun j ↦
      (T.hit x (a j)).1.preimage (sample (H i j)).val.continuous
    have ht : T.t x ∈ ⋂ j, V j := mem_iInter.mpr fun j ↦ hH i j x hr.symm
    obtain ⟨W, ht, hw⟩ := basic_subset ho ht
    refine ⟨W, ht, fun b hb hlt hc t h ↦ T.transfer x _ fun j hj ↦ ?_⟩
    change coord c (b i) j t ∈ T.V x j
    rcases hi j hj with he | ⟨l, rfl⟩
    · have hx := (T.hit x j).2
      rw [← hr, coord_below c (he.trans_le (ha i))] at hx
      rw [coord_below c (he.trans_le (hb i))]
      exact hx
    · rw [coord_above c (hlt i l), hc]
      exact mem_iInter.mp (hw h) l

/-- The recorded matrix and patches suffice both to enforce this neighbourhood
and to meet earlier neighbourhoods having the same record. -/
theorem transfers_exist (T : Tests f U) (a : Fin k → Omega2)
    (hi : ∀ j ∈ T.s, j < γ ∨ j ∈ range a) (ha : ∀ j, γ ≤ a j) :
    ∃ P : Pattern γ k, Transfers P a f U := by
  classical
  obtain ⟨H, hH⟩ := matrix_for T a
  have aux (x : T.F) : ∃ r : Label γ k, labelIndex a r = T.i x := by
    rcases hi _ (T.rows x) with h | ⟨i, hi⟩
    · exact ⟨.inl ⟨_, h⟩, rfl⟩
    · exact ⟨.inr i, hi⟩
  choose r hr using aux
  choose W ht hw using fun x ↦ patch_for T a hi ha H hH x (r x) (hr x)
  let pack (x : T.F) := (r x, W x, T.B x)
  refine ⟨⟨H, Finset.univ.image pack⟩, ?_, ?_⟩
  · intro g hg
    refine T.suffices_mem g fun x ↦ ?_
    rw [← hr x]
    exact hg _ (Finset.mem_image_of_mem pack (Finset.mem_univ x)) _ (ht x)
  · intro b hb hlt hc z hz
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hz
    exact hw x b hb hlt hc

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0442

end
end _Consolidated_022

-- Source: CpBetaOmegaOne/Reductions.lean
section _Consolidated_023

/-!
# `C_p(βω₁)` is neither metacompact nor orthocompact

A metacompact space is submetacompact (repeat one point-finite refinement in every layer), so
`C_p(βω₁)` is not metacompact. Since an orthocompact `C_p(X)` over a Tychonoff space is
metacompact (`TbeOp3534.metacompactSpace_of_isOrthocompact`), `C_p(βω₁)` is not orthocompact
either, and orthocompactness is invariant under homeomorphisms, so no space homeomorphic to it,
such as the subspace `univ`, is orthocompact. These reductions are standard, written up here by
the agents.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

open TkachukCpOpenProblems

/-- A metacompact space is submetacompact. -/
theorem isSubmetacompact_of_metacompactSpace {Z : Type*} [TopologicalSpace Z]
    [MetacompactSpace Z] : IsSubmetacompact Z := by
  intro 𝒰 h𝒰 hcov
  obtain ⟨𝒱, hopen, hcov', hfin, href⟩ :=
    MetacompactSpace.pointFinite_refinement 𝒰 h𝒰 hcov
  refine ⟨fun _ ↦ 𝒱, fun _ ↦ ⟨fun V hV ↦ ⟨hopen V hV, href V hV⟩, hcov'⟩, fun z ↦ ⟨0, ?_⟩⟩
  have := (hfin z).image (Subtype.val : 𝒱 → Set Z)
  refine this.subset fun V hV ↦ ⟨⟨V, hV.1⟩, hV.2, rfl⟩

/-- Orthocompactness is invariant under homeomorphisms. -/
theorem isOrthocompact_of_homeomorph {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    (e : Y ≃ₜ Z) (hY : IsOrthocompact Y) : IsOrthocompact Z := by
  intro 𝒰 h𝒰 hcov
  obtain ⟨𝒱, h𝒱, hcov', hint⟩ := hY (preimage e '' 𝒰)
    (by rintro _ ⟨U, hU, rfl⟩; exact (h𝒰 U hU).preimage e.continuous)
    (by
      refine eq_univ_of_forall fun y ↦ ?_
      obtain ⟨U, hU, hy⟩ := mem_sUnion.1 (hcov ▸ mem_univ (e y))
      exact ⟨_, ⟨U, hU, rfl⟩, hy⟩)
  refine ⟨preimage e.symm '' 𝒱, ?_, ?_, ?_⟩
  · rintro _ ⟨V, hV, rfl⟩
    obtain ⟨hVo, _, ⟨U, hU, rfl⟩, hVU⟩ := h𝒱 V hV
    exact ⟨hVo.preimage e.symm.continuous, U, hU, fun z hz ↦ by simpa using hVU hz⟩
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨V, hV, hz⟩ := mem_sUnion.1 (hcov' ▸ mem_univ (e.symm z))
    exact ⟨_, ⟨V, hV, rfl⟩, hz⟩
  · intro 𝒲 h𝒲
    have : ⋂₀ 𝒲 = e.symm ⁻¹' ⋂₀ {V ∈ 𝒱 | e.symm ⁻¹' V ∈ 𝒲} := by
      ext z
      simp only [mem_sInter, mem_preimage, mem_ofPred_eq]
      refine ⟨fun h V hV ↦ h _ hV.2, fun h W hW ↦ ?_⟩
      obtain ⟨V, hV, rfl⟩ := h𝒲 hW
      exact h V ⟨hV, hW⟩
    rw [this]
    exact (hint {V ∈ 𝒱 | e.symm ⁻¹' V ∈ 𝒲} fun V hV ↦ hV.1).preimage e.symm.continuous

/-- The space `C_p(βω₁)` is not orthocompact. -/
theorem not_isOrthocompact : ¬ IsOrthocompact (CpSpace BetaOmegaOne) := fun h ↦ by
  have := TbeOp3534.metacompactSpace_of_isOrthocompact h
  exact not_isSubmetacompact isSubmetacompact_of_metacompactSpace

end TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

end
end _Consolidated_023

-- Source: TbeOp0843/Baire.lean
section _Consolidated_024

/-!
# Detecting the size of a space by a countable cover of its function space

Pull back the cover to bounded continuous functions with the uniform metric.
One member is dense on a uniform ball. In the ambient product its closure
therefore contains perturbations at each single coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp3534

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0843

noncomputable section

open scoped BoundedContinuousFunction

variable {X ι : Type} [TopologicalSpace X] [T35Space X] [Countable ι]

/-- Approximate a change of a single coordinate on a finite set while preserving
the corresponding uniform bound. -/
theorem bump [DecidableEq X] (a : X →ᵇ ℝ) (x : X) (F : Finset X) {r : ℝ} (hr : 0 < r) :
    ∃ b : X →ᵇ ℝ, dist b a ≤ r ∧ ∀ y ∈ F, b y = update a x (a x + r) y := by
  obtain ⟨v, hv, h0, h1⟩ := CompletelyRegularSpace.completely_regular
    x (↑(F.erase x)) (F.erase x).finite_toSet.isClosed (by simp)
  let f : C(X, ℝ) := ⟨fun y ↦ a y + r * (1 - (v y : ℝ)),
    a.continuous.add (continuous_const.mul
      (continuous_const.sub (continuous_subtypeVal.comp hv)))⟩
  have hf (y : X) : dist (f y) (a y) ≤ r := by
    change dist (a y + r * (1 - (v y : ℝ))) (a y) ≤ r
    rw [Real.dist_eq, add_sub_cancel_left,
      abs_of_nonneg (mul_nonneg hr.le (sub_nonneg.mpr (v y).property.2))]
    exact mul_le_of_le_one_right hr.le (sub_le_self _ (v y).property.1)
  obtain ⟨C, hC⟩ := a.map_bounded'
  let b := BoundedContinuousFunction.mkOfBound f (r + C + r) fun y z ↦
    (dist_triangle4 (f y) (a y) (a z) (f z)).trans
      (add_le_add (add_le_add (hf y) (hC y z)) (by rw [dist_comm]; exact hf z))
  refine ⟨b, (BoundedContinuousFunction.dist_le hr.le).mpr hf, fun y hy ↦ ?_⟩
  change a y + r * (1 - (v y : ℝ)) = _
  by_cases h : y = x
  · subst y
    simp only [h0, Icc.coe_zero, sub_zero, mul_one, update_self]
  · simp [h, h1 (show y ∈ (↑(F.erase x) : Set X) from Finset.mem_erase.mpr ⟨h, hy⟩)]

/-- A member of a countable cover has all single-coordinate perturbations
of a fixed size at one of its points in its product closure. -/
theorem spikes [DecidableEq X] (S : ι → Set (CpSpace X)) (cover : ∀ f, ∃ i, f ∈ S i) :
    ∃ i, ∃ a ∈ S i, ∃ r : ℝ, 0 < r ∧
      ∀ x, update a.val x (a.val x + r) ∈ closure (Subtype.val '' S i) := by
  let view (b : X →ᵇ ℝ) : CpSpace X := ⟨b, b.continuous⟩
  have : Nonempty (X →ᵇ ℝ) := ⟨BoundedContinuousFunction.const X 0⟩
  obtain ⟨i, c, hc⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun i ↦ closure (view ⁻¹' S i)) (fun _ ↦ isClosed_closure) (by
      refine eq_univ_of_forall fun f ↦ ?_
      obtain ⟨i, hi⟩ := cover (view f)
      exact mem_iUnion.mpr ⟨i, subset_closure hi⟩)
  obtain ⟨a, ha, hai⟩ := mem_closure_iff.mp (interior_subset hc) _ isOpen_interior hc
  obtain ⟨ε, hε, he⟩ := Metric.isOpen_iff.mp isOpen_interior a ha
  refine ⟨i, view a, hai, ε / 2, half_pos hε, fun x ↦ mem_closure_iff.mpr ?_⟩
  intro O ho hx
  obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.mp ho _ hx
  obtain ⟨b, hb, hb'⟩ := bump a x F (half_pos hε)
  have hbc : b ∈ closure (view ⁻¹' S i) :=
    interior_subset (he (Metric.mem_ball.mpr (hb.trans_lt (half_lt_self hε))))
  have hi : (⇑b) ∈ closure (Subtype.val '' S i) := by
    apply closure_mono _ (image_closure_subset_closure_image
      BoundedContinuousFunction.continuous_coe ⟨b, hbc, rfl⟩)
    rintro _ ⟨d, hd, rfl⟩
    exact ⟨view d, hd, rfl⟩
  exact mem_closure_iff.mp hi O ho (hF (fun y hy ↦ (hb' y hy).symm ▸ (hu y hy).2))

/-- A bound on character on the members of a countable cover bounds the
number of coordinates. -/
theorem mk_le_of_cover {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (S : ι → Set (CpSpace X)) (h : ∀ i, CharacterBound (S i) κ)
    (cover : ∀ f, ∃ i, f ∈ S i) : #X ≤ κ := by
  classical
  obtain ⟨i, a, ha, r, hr, hsp⟩ := spikes S cover
  obtain ⟨I, hI, V, hV, hbase⟩ := h i a ha
  choose W hW he using fun j ↦ isOpen_induced_iff.mp (hV j).1
  choose F u hu hF using fun j ↦ isOpen_pi_iff.mp (hW j) a.val
    ((he j).symm.subset (hV j).2)
  have hsub : (univ : Set X) ⊆ ⋃ j, (↑(F j) : Set X) := by
    intro x _
    obtain ⟨j, hj⟩ := hbase {f | f.val x < a.val x + r / 2}
      (isOpen_lt (continuous_eval x) continuous_const) (by simp [hr])
    refine mem_iUnion.mpr ⟨j, ?_⟩
    by_contra hx
    have hw : update a.val x (a.val x + r) ∈ W j := by
      apply hF j
      intro y hy
      rw [update_of_ne (show y ≠ x from fun e ↦ hx (e ▸ hy))]
      exact (hu j y hy).2
    obtain ⟨_, ⟨hw', hgt⟩, b, hb, rfl⟩ := mem_closure_iff.mp (hsp x)
      (W j ∩ {f | a.val x + r / 2 < f x})
      ((hW j).inter (isOpen_lt continuous_const (_root_.continuous_apply x)))
      ⟨hw, by simpa using half_lt_self hr⟩
    have hlt : b.val x < a.val x + r / 2 := hj ⟨(he j).subset hw', hb⟩
    exact not_lt_of_ge hlt.le hgt
  have := mk_le_mk_of_subset hsub
  rw [mk_univ] at this
  exact this.trans ((mk_iUnion_le _).trans (mul_le_of_le hk hI
    (ciSup_le' fun j ↦ mk_le_aleph0.trans hk)))

/-- If the function space is σ-compact, closedness of the compact sets in the
ambient product makes the single-coordinate perturbations continuous. The space
is then discrete and a diagonal argument proves finiteness. -/
theorem finite_of_sigma [SigmaCompactSpace (CpSpace X)] : Finite X := by
  classical
  obtain ⟨i, a, -, r, hr, hsp⟩ :=
    spikes (compactCovering (CpSpace X)) exists_mem_compactCovering
  have hc := ((isCompact_compactCovering (CpSpace X) i).image continuous_subtypeVal).isClosed
  have : DiscreteTopology X := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    have hx := hc.closure_eq.subset (hsp x)
    obtain ⟨b, -, hb⟩ := hx
    have he : {x} = {y | a.val y + r / 2 < b.val y} := by
      ext y
      by_cases hy : y = x
      · subst y
        simpa only [mem_singleton_iff, hb, mem_ofPred_eq, update_self, add_lt_add_iff_left,
            half_lt_self_iff, true_iff] using half_lt_self hr
      · simp only [mem_singleton_iff, hy, hb, mem_ofPred_eq, ne_eq, not_false_eq_true,
          update_of_ne, add_lt_iff_neg_left, false_iff, not_lt, (half_pos hr).le]
    rw [he]
    exact isOpen_lt (a.property.add continuous_const) b.property
  by_contra hn
  have := not_finite_iff_infinite.mp hn
  let e := Infinite.natEmbedding X
  choose B hB using fun n ↦ ((isCompact_compactCovering (CpSpace X) n).image
    (continuous_eval (e n))).bddAbove
  let f : CpSpace X := ⟨extend e (fun n ↦ B n + 1) (fun _ ↦ 0), continuous_of_discreteTopology⟩
  obtain ⟨n, hn⟩ := exists_mem_compactCovering f
  have ht : f.val (e n) ≤ B n := hB n ⟨f, hn, rfl⟩
  exact one_pos.not_ge (show (1 : ℝ) ≤ 0 by simpa [f, e.injective.extend_apply] using ht)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0843

end
end _Consolidated_024

-- Source: TbeOp0639.lean
section _Consolidated_025

/-!
# A Whyburn function space of uncountable tightness

For TBE-OP-0639 (Bella and Yaschenko, Tkachuk's problem book, volume 2, 4.2.1),
use the space of a bounding scale from `Space`. Its level points witness the failure
of the Lindelöf property. Countable tightness of the pointwise function space would
imply this property by `lindelofSpace_of_countablyTight_cp`.

To approximate a function in the closure of a set, at each precision take a closed
selection covering all tuples of levels up to a prescribed length, with uniform
control on a growing finite part of the grid and its column limits. A different
function differs somewhere on the grid and so has a neighbourhood missing all
sufficiently late selections.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0639

open X TbeOp1454 TkachukCpOpenProblems

/-- The finite part of the grid and its column limits checked at stage `n`. -/
def sample (n : ℕ) : Finset X := by
  classical
  exact ((Finset.range n).image tip) ∪
    ((Finset.range n ×ˢ Finset.range n).image fun p => cell p.1 p.2)

theorem cell_eventually (i j : ℕ) : ∀ᶠ n in atTop, cell i j ∈ sample n := by
  classical
  filter_upwards [eventually_gt_atTop i, eventually_gt_atTop j] with n hi hj
  exact Finset.mem_union_right _ (Finset.mem_image.mpr
    ⟨(i, j), Finset.mem_product.mpr ⟨Finset.mem_range.mpr hi, Finset.mem_range.mpr hj⟩, rfl⟩)

theorem sample_eventually (x : X) :
    ∀ᶠ n in atTop, x ∈ sample n ∨ x ∈ range level := by
  classical
  cases x with
  | cell i j => exact (cell_eventually i j).mono fun _ h => Or.inl h
  | tip i =>
    filter_upwards [eventually_gt_atTop i] with n hi
    exact Or.inl (Finset.mem_union_left _
      (Finset.mem_image_of_mem tip (Finset.mem_range.mpr hi)))
  | level a => exact Eventually.of_forall fun _ => Or.inr (mem_range_self _)

/-- The prescribed errors tend to zero. -/
def tol (n : ℕ) := (1 : ℝ) / (n + 1 : ℝ)

theorem tol_pos (n) : 0 < tol n := by unfold tol; positivity

theorem tol_small {ε : ℝ} (h : 0 < ε) : ∀ᶠ n in atTop, tol n < ε :=
  tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds h)

variable {A : Set (CpSpace X)} {z : CpSpace X}

theorem approx_finite (hz : z ∈ closure A) {r : ℝ} (hr : 0 < r) (D : Finset X) :
    ∃ f ∈ A, ∀ x ∈ D, err z f x < r := by
  let U := ⋂ x ∈ D, {f | err z f x < r}
  have ho : IsOpen U := isOpen_biInter_finset fun x _ =>
    isOpen_lt (eval_continuous _ _) continuous_const
  have hu : z ∈ U := mem_iInter₂.mpr fun x _ => by simp only [err, mem_ofPred_eq, sub_self,
      abs_zero, hr]
  obtain ⟨f, hf, ha⟩ := mem_closure_iff.mp hz U ho hu
  exact ⟨f, ha, mem_iInter₂.mp hf⟩

/-- A closed choice at one precision. -/
theorem stage (hz : z ∈ closure A) (k : ℕ) :
    ∃ B ⊆ A, IsClosed B ∧ (∀ f ∈ B, ∀ x ∈ sample k, err z f x < tol k) ∧
      ∀ F : Finset Index, F.card ≤ k → ∃ f ∈ B, ∀ i ∈ F, err z f (level i) < tol k := by
  classical
  obtain ⟨t, ht, hts⟩ := exists_between (tol_pos k)
  obtain ⟨r, hr, hrt⟩ := exists_between ht
  let P := {f ∈ A | ∀ x ∈ sample k, err z f x < r}
  have hP (G : Finset Index) : ∃ f ∈ P, ∀ j ∈ G, err z f (level j) < r := by
    obtain ⟨f, hf, h⟩ := approx_finite hz hr (sample k ∪ G.image level)
    exact ⟨f, ⟨hf, fun x hx => h x (Finset.mem_union_left _ hx)⟩,
      fun j hj => h _ (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hj))⟩
  obtain ⟨B, hb, hc, h⟩ := cover_tuples hrt hts hP k
  refine ⟨B, fun _ hf => (hb hf).1, hc, fun f hf x hx =>
    ((hb hf).2 _ hx).trans (hrt.trans hts), ?_⟩
  intro F hF
  let e : F → Fin k := Fin.castLE hF ∘ F.equivFin
  have he : Function.Injective e := (Fin.castLE_injective hF).comp F.equivFin.injective
  obtain ⟨f, hf, h'⟩ := h (Function.extend e Subtype.val (fun _ => ⊥))
  refine ⟨f, hf, fun i hi => ?_⟩
  have h'' := h' (e ⟨i, hi⟩)
  rwa [he.extend_apply] at h''

/-- Simultaneous approximation on each finite set gives pointwise closure. -/
theorem closure_of_approx
    (h : ∀ D : Finset X, ∀ n, ∃ f ∈ A, ∀ x ∈ D, err z f x < tol n) :
    z ∈ closure A := by
  classical
  choose f hf he using h
  let g : Finset X × ℕ → CpSpace X := fun p => f p.1 p.2
  refine mem_closure_of_tendsto (b := atTop) (f := g) (tendsto_cpSpace ?_)
    (Eventually.of_forall fun _ => hf _ _)
  intro x
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨n, hn⟩ := eventually_atTop.mp (tol_small hε)
  filter_upwards [eventually_ge_atTop (({x} : Finset X), n)] with p hp
  rw [Real.dist_eq]
  exact (he p.1 p.2 x (hp.1 (Finset.mem_singleton_self x))).trans (hn _ hp.2)

/-- The dense grid distinguishes any two continuous functions. -/
theorem exists_cell {g : CpSpace X} (h : g ≠ z) :
    ∃ i j, 0 < err z g (cell i j) := by
  by_contra! hle
  have he (i j) : g.val (cell i j) = z.val (cell i j) :=
    sub_eq_zero.mp (abs_eq_zero.mp ((hle i j).antisymm (abs_nonneg _)))
  have hc := isClosed_eq g.property z.property
  apply h
  apply Subtype.ext
  funext x
  cases x with
  | cell i j => exact he i j
  | tip i => exact hc.mem_of_tendsto (tendsto_tip i) (Eventually.of_forall (he i))
  | level a => exact hc.mem_of_tendsto (tendsto_graph a) (Eventually.of_forall fun n => he n _)

/-- The pointwise function space of the scale space is Whyburn. -/
theorem whyburn : IsWhyburnSpace (CpSpace X) := by
  classical
  rintro A z ⟨hz, hza⟩
  choose B hb hc hs ht using stage hz
  have hu : (⋃ n, B n) ⊆ A := iUnion_subset hb
  refine ⟨_, hu, eq_singleton_iff_unique_mem.mpr ⟨⟨?_, fun h => hza (hu h)⟩, ?_⟩⟩
  · apply closure_of_approx
    intro D n
    let p : X → Index
      | level i => i
      | _ => ⊥
    have hD := (eventually_all_finset D).mpr fun x _ => sample_eventually x
    obtain ⟨k, hk, htol, hcard⟩ := (hD.and ((tol_small (tol_pos n)).and
      (eventually_ge_atTop D.card))).exists
    obtain ⟨f, hf, h⟩ := ht k (D.image p) (Finset.card_image_le.trans hcard)
    refine ⟨f, mem_iUnion.mpr ⟨k, hf⟩, fun x hx => lt_trans ?_ htol⟩
    rcases hk x hx with h' | ⟨i, rfl⟩
    · exact hs k f hf _ h'
    exact h (p (level i)) (Finset.mem_image_of_mem _ hx)
  · rintro g ⟨hg, hn⟩
    by_contra hne
    obtain ⟨i, j, h⟩ := exists_cell hne
    obtain ⟨r, hr, he⟩ := exists_between h
    obtain ⟨k, hk⟩ := eventually_atTop.mp ((cell_eventually i j).and (tol_small hr))
    let U := {f | r < err z f (cell i j)}
    have ho : IsOpen U := isOpen_lt continuous_const (eval_continuous z _)
    have hsub : (⋃ n, B n) ∩ U ⊆ ⋃ n ∈ Finset.range k, B n := by
      rintro f ⟨hB, hf⟩
      obtain ⟨n, hfn⟩ := mem_iUnion.mp hB
      refine mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr ?_, hfn⟩
      by_contra! hkn
      exact hf.not_ge ((hs n f hfn _ (hk n hkn).1).trans (hk n hkn).2).le
    have hmem := closure_minimal hsub (isClosed_biUnion_finset fun n _ => hc n)
      (ho.closure_inter ⟨hg, he⟩)
    obtain ⟨n, _, hgn⟩ := mem_iUnion₂.mp hmem
    exact hn (mem_iUnion.mpr ⟨n, hgn⟩)

/-- TBE-OP-0639 has a negative answer in ZFC. -/
theorem disproof : ¬CpWhyburnImpliesCountablyTight :=
  fun h => not_countablyTight (h X inferInstance whyburn)

end TopologyByExample.OpenProblems.Solutions.TbeOp0639

end
end _Consolidated_025

-- Source: TbeOp0306/Cosmic.lean
section _Consolidated_026

/-!
# From σ-compact metrizable images to σ-compactness

For the cosmic-space implication of Okunev, *On analyticity in cosmic spaces*,
Theorem 1.5, we give a direct argument. Start with a continuous injection into a
metrizable space. A compact piece whose preimage cannot be covered by countably
many compacta gives a closed noncompact set, hence a countable cozero cover with
no finite subcover there. For each finite selection the joint metrizable image
supplies a smaller compact piece missing the selection. All coordinates chosen in
this countably branching construction form one metrizable image. A countable
compact cover of it can be defeated one member at a time along a branch.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.AnalyticHost

variable {X : Type} [TopologicalSpace X]

/-- Subsets covered by countably many compact subsets of the original space. -/
private def Small (s : Set X) : Prop := ∃ t, IsSigmaCompact t ∧ s ⊆ t

private theorem Small.mono {s t : Set X} (ht : Small t) (h : s ⊆ t) : Small s := by
  obtain ⟨u, hu, htu⟩ := ht
  exact ⟨u, hu, h.trans htu⟩

private theorem Small.union {s t : Set X} (hs : Small s) (ht : Small t) :
    Small (s ∪ t) := by
  obtain ⟨a, ⟨A, ha, rfl⟩, hsa⟩ := hs
  obtain ⟨b, ⟨B, hb, rfl⟩, htb⟩ := ht
  exact ⟨_, ⟨fun n ↦ A n ∪ B n, fun n ↦ (ha n).union (hb n), iUnion_union_distrib _ _⟩,
    union_subset_union hsa htb⟩

private theorem small_of_cover {I : Type} [Countable I] {s : Set X} (U : I → Set X)
    (hc : s ⊆ ⋃ i, U i) (hs : ∀ i, Small (U i)) : Small s := by
  choose V hv hsub using hs
  exact ⟨_, isSigmaCompact_iUnion V hv, hc.trans (iUnion_mono hsub)⟩

private theorem kernel (hl : ∀ s : Set X, IsLindelof s) {s : Set X} (hs : ¬ Small s) :
    ∃ K : Set X, IsClosed K ∧ ¬ IsCompact K ∧
      ∀ x ∈ K, ∀ U, IsOpen U → x ∈ U → ¬ Small (s ∩ U) := by
  let I := {U : Set X // IsOpen U ∧ Small (s ∩ U)}
  let W := ⋃ i : I, i.val
  have ho : IsOpen W := isOpen_iUnion fun i ↦ i.property.1
  refine ⟨Wᶜ, ho.isClosed_compl, fun hk ↦ hs ?_, ?_⟩
  · obtain ⟨J, hj, hc⟩ := isLindelof_iff_countable_subcover.mp (hl W) (fun i : I ↦ i.val)
      (fun i ↦ i.property.1) (Subset.rfl)
    have := hj.to_subtype
    have hw : Small (s ∩ W) := by
      refine small_of_cover (fun j : J ↦ s ∩ j.val.val) ?_ fun j ↦ j.val.property.2
      rintro x ⟨hx, hxw⟩
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc hxw)
      exact mem_iUnion.mpr ⟨⟨i, hi⟩, hx, hxi⟩
    have hk' : Small Wᶜ := ⟨_, hk.isSigmaCompact, Subset.rfl⟩
    refine (hw.union hk').mono fun x hx ↦ ?_
    exact or_iff_not_imp_right.mpr fun h ↦ ⟨hx, not_not.mp h⟩
  · intro x hx U hu hxu h
    exact hx (mem_iUnion.mpr ⟨⟨U, hu, h⟩, hxu⟩)

variable [T35Space X]

private theorem cover (hl : ∀ s : Set X, IsLindelof s) {s : Set X} (hs : ¬ Small s) :
    ∃ g : ℕ → C(X, ℝ), (∀ x, ∃ i, 1 / 2 < g i x) ∧
      ∀ F : Finset ℕ, ¬ Small (s ∩ {x | ∀ i ∈ F, g i x ≤ 1 / 2}) := by
  classical
  obtain ⟨K, hk, hnc, hlarge⟩ := kernel hl hs
  rw [isCompact_iff_finite_subcover] at hnc
  push Not at hnc
  obtain ⟨ι, U, ho, hc, hn⟩ := hnc
  have hne : K.Nonempty := by
    by_contra! h
    exact hn ∅ (by simp only [h, Finset.notMem_empty, iUnion_of_empty, iUnion_empty, Std.le_refl])
  obtain ⟨x₀, hx₀⟩ := hne
  obtain ⟨i₀, -⟩ := mem_iUnion.mp (hc hx₀)
  have aux (x : X) : ∃ i, x ∈ U i ∪ Kᶜ := by
    by_cases hx : x ∈ K
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
      exact ⟨i, Or.inl hi⟩
    · exact ⟨i₀, Or.inr hx⟩
  choose i hi using aux
  have bump (x : X) : ∃ f : C(X, ℝ), f x = 1 ∧ ∀ y ∈ K, y ∉ U (i x) → f y = 0 := by
    obtain ⟨f, hf, h₁, h₀⟩ := separator x ((ho (i x)).union hk.isOpen_compl).isClosed_compl
      (fun h ↦ h (hi x))
    exact ⟨⟨f, hf⟩, h₁, fun y hy hy' ↦ h₀ y fun h ↦ (h.resolve_left hy') hy⟩
  choose f hf hzero using bump
  let V := fun x ↦ {y | 1 / 2 < f x y}
  have hv : univ ⊆ ⋃ x, V x := fun x _ ↦ mem_iUnion.mpr
    ⟨x, show 1 / 2 < f x x by rw [hf]; norm_num⟩
  obtain ⟨D, hd, hdv⟩ := isLindelof_iff_countable_subcover.mp (hl univ) V
    (fun x ↦ isOpen_lt continuous_const (f x).continuous) hv
  obtain ⟨y, hy, -⟩ := mem_iUnion₂.mp (hdv (mem_univ x₀))
  obtain ⟨d, he⟩ := hd.exists_eq_range ⟨y, hy⟩
  refine ⟨f ∘ d, fun x ↦ ?_, fun F ↦ ?_⟩
  · obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (hdv (mem_univ x))
    obtain ⟨j, rfl⟩ := show z ∈ range d from he ▸ hz
    exact ⟨j, hx⟩
  · obtain ⟨x, hx, hmiss⟩ := Set.not_subset.mp (hn (F.image (i ∘ d)))
    let W := ⋂ j ∈ F, {z | f (d j) z < 1 / 2}
    have hw : IsOpen W := isOpen_biInter_finset fun j _ ↦
      isOpen_lt (f (d j)).continuous continuous_const
    have hxw : x ∈ W := by
      refine mem_iInter₂.mpr fun j hj ↦ ?_
      have h : x ∉ U (i (d j)) :=
        fun h ↦ hmiss (mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem _ hj, h⟩)
      change f (d j) x < 1 / 2
      rw [hzero _ _ hx h]
      norm_num
    refine fun h ↦ hlarge x hx W hw hxw (h.mono ?_)
    rintro z ⟨hz, hzw⟩
    exact ⟨hz, fun j hj ↦ le_of_lt (mem_iInter₂.mp hzw j hj)⟩

private abbrev M := ℕ → ℝ

private def nodes (r : X → M) : Set (Set M) :=
  {K | IsCompact K ∧ K ⊆ range r ∧ ¬ Small (r ⁻¹' K)}

variable {r : X → ℕ → ℝ}

omit [T35Space X] in
private theorem start (hr : Continuous r) (h : HasResolution X)
    (hn : ¬ SigmaCompactSpace X) : (nodes r).Nonempty := by
  obtain ⟨K, hk, he⟩ := sigma_image h hr
  by_contra hm
  have hs : Small (univ : Set X) := by
    refine small_of_cover (fun n ↦ r ⁻¹' K n) (fun x _ ↦ ?_) fun i ↦ ?_
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (show r x ∈ ⋃ i, K i from he.symm ▸ mem_range_self x)
      exact mem_iUnion.mpr ⟨i, hi⟩
    · by_contra h'
      exact hm ⟨K i, hk i, he ▸ subset_iUnion K i, h'⟩
  obtain ⟨t, ht, hs'⟩ := hs
  exact hn (isSigmaCompact_univ_iff.mp (eq_univ_of_univ_subset hs' ▸ ht))

/-- A compact part of a countable-coordinate metric image with large preimage
contains a smaller such part avoiding any prescribed finite selection of the cover. -/
private theorem children (hl : ∀ s : Set X, IsLindelof s) (hr : Continuous r)
    (hir : Injective r) (h : HasResolution X) (P : nodes r) :
    ∃ g : ℕ → C(X, ℝ), (∀ x, ∃ i, 1 / 2 < g i x) ∧
      ∀ F : Finset ℕ, ∃ Q : nodes r, Q.val ⊆ P.val ∧
        ∀ x, r x ∈ Q.val → ∀ i ∈ F, g i x ≤ 1 / 2 := by
  obtain ⟨g, hg, hmiss⟩ := cover hl P.property.2.2
  let v := fun x ↦ (r x, fun i ↦ g i x)
  have hv : Continuous v := hr.prodMk (continuous_pi fun i ↦ (g i).continuous)
  obtain ⟨K, hk, he⟩ := sigma_image h hv
  refine ⟨g, hg, fun F ↦ ?_⟩
  let Z := {z : M × M | z.1 ∈ P.val ∧ ∀ i : F, z.2 i ≤ 1 / 2}
  have hz : IsClosed Z := by
    unfold Z
    rw [ofPred_and, ofPred_forall]
    exact (P.property.1.isClosed.preimage continuous_fst).inter
      (isClosed_iInter fun i ↦ isClosed_le
        ((continuous_apply i.val).comp continuous_snd) continuous_const)
  let U := fun n ↦ Prod.fst '' (K n ∩ Z)
  have hex : ∃ n, ¬ Small (r ⁻¹' U n) := by
    by_contra! hall
    apply hmiss F
    refine small_of_cover (fun n ↦ r ⁻¹' U n) ?_ hall
    rintro x ⟨hx, hx'⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show v x ∈ ⋃ n, K n from he.symm ▸ mem_range_self x)
    exact mem_iUnion.mpr ⟨n, v x, ⟨hn, hx, fun i ↦ hx' i.val i.property⟩, rfl⟩
  obtain ⟨n, hn⟩ := hex
  have hsub : U n ⊆ P.val := by
    rintro _ ⟨z, ⟨-, hz'⟩, rfl⟩
    exact hz'.1
  refine ⟨⟨U n, ((hk n).inter_right hz).image continuous_fst,
    hsub.trans P.property.2.1, hn⟩, hsub, ?_⟩
  rintro x ⟨z, ⟨hzk, hzz⟩, hzx⟩ i hi
  obtain ⟨y, rfl⟩ := show z ∈ range v from he ▸ mem_iUnion.mpr ⟨n, hzk⟩
  have heq : y = x := hir hzx
  subst y
  exact hzz.2 ⟨i, hi⟩

/-- An injective countable family of real coordinates and the Lindelöf property
of every subset suffice to lift σ-compactness from the metric images. -/
public theorem sigma_of_resolution (hl : ∀ s : Set X, IsLindelof s)
    (hr : Continuous r) (hir : Injective r) (h : HasResolution X) : SigmaCompactSpace X := by
  classical
  by_contra hn
  obtain ⟨K₀, hk₀⟩ := start hr h hn
  choose g hg hstep using children hl hr hir h
  choose child hsub hmiss using hstep
  let node := fun s : List (Finset ℕ) ↦ s.foldr (fun F P ↦ child P F) ⟨K₀, hk₀⟩
  let f := fun (x : X) (t : List (Finset ℕ) × ℕ) ↦ g (node t.1) t.2 x
  have hf : Continuous f := continuous_pi fun t ↦ (g _ _).continuous
  obtain ⟨L, hL, he⟩ := sigma_image h hf
  have hex (n : ℕ) (s : List (Finset ℕ)) :
      ∃ F : Finset ℕ, ∀ x, f x ∈ L n → ∃ i ∈ F, 1 / 2 < g (node s) i x := by
    let U := fun i ↦ {v : List (Finset ℕ) × ℕ → ℝ | 1 / 2 < v (s, i)}
    have hc : L n ⊆ ⋃ i, U i := by
      intro v hv
      obtain ⟨x, rfl⟩ := show v ∈ range f from he ▸ mem_iUnion.mpr ⟨n, hv⟩
      obtain ⟨i, hi⟩ := hg (node s) x
      exact mem_iUnion.mpr ⟨i, hi⟩
    obtain ⟨F, hF⟩ := (hL n).elim_finite_subcover U
      (fun i ↦ isOpen_lt continuous_const (continuous_apply _)) hc
    refine ⟨F, fun x hx ↦ ?_⟩
    obtain ⟨i, hi, hv⟩ := mem_iUnion₂.mp (hF hx)
    exact ⟨i, hi, hv⟩
  choose F hF using hex
  let b := Nat.rec (motive := fun _ ↦ List (Finset ℕ)) [] fun n s ↦ F n s :: s
  let t := fun n ↦ (node (b n)).val
  have hc (n) : IsCompact (t n) := (node (b n)).property.1
  have hne (n) : (t n).Nonempty := by
    by_contra! hempty
    apply (node (b n)).property.2.2
    exact ⟨∅, isSigmaCompact_empty, by change r ⁻¹' t n ⊆ ∅; simp [hempty]⟩
  have ht (n) : t (n + 1) ⊆ t n := hsub (node (b n)) (F n (b n))
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    t ht hne (hc 0) fun n ↦ (hc n).isClosed
  obtain ⟨x, rfl⟩ := (node (b 0)).property.2.1 (mem_iInter.mp hz 0)
  obtain ⟨n, hn'⟩ := mem_iUnion.mp (show f x ∈ ⋃ n, L n from he.symm ▸ mem_range_self x)
  obtain ⟨i, hi, hlt⟩ := hF n (b n) x hn'
  exact hlt.not_ge (hmiss (node (b n)) (F n (b n)) x (mem_iInter.mp hz (n + 1)) i hi)

end TopologyByExample.OpenProblems.AnalyticHost

end _Consolidated_026

-- Source: TbeOp0442/Matching.lean
section _Consolidated_027

/-!
# Finding an earlier neighbourhood which contains a later function

At each index of cofinality `ω₁` the part of its finite support below the
index has a strict bound below it. Press down these bounds to a common γ.
The rest of the support lies above every prescribed ordinal arbitrarily
often, even after restricting to one of the ℵ₁ possible patterns. Apply
the matrix coloring to these remaining coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo
noncomputable section

open Order

private theorem small_finset (X : Type) (h : #X ≤ ℵ₁) : #(Finset X) ≤ ℵ₁ := by
  cases finite_or_infinite X
  · exact mk_le_aleph0.trans aleph0_lt_aleph_one.le
  · rwa [mk_finset_of_infinite]

private theorem small_patterns (γ) : #(Σ k, Pattern γ k) ≤ ℵ₁ := by
  have h := aleph0_lt_aleph_one.{0}.le
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans (mul_le_of_le h (mk_nat.le.trans h)
    (ciSup_le' fun k ↦ ?_))
  unfold Pattern
  rw [mk_prod, lift_id, lift_id]
  refine mul_le_of_le h (mk_le_aleph0.trans h) (small_finset _ ?_)
  rw [mk_prod, lift_id, lift_id]
  refine mul_le_of_le h ?_ (mk_le_aleph0.trans h)
  unfold Label
  rw [mk_sum, lift_id, lift_id]
  exact add_le_of_le h (mk_Iio_le γ) (mk_le_aleph0.trans h)

/-- The coordinates at and above the current index give a tuple. -/
private theorem tuple (α : Omega2) (s : Finset Omega2) :
    ∃ (k : ℕ) (a : Fin k → Omega2), Function.Injective a ∧
      (∀ j, α ≤ a j) ∧ ∀ y ∈ s, y < α ∨ y ∈ range a := by
  let t := s.filter (α ≤ ·)
  let e := t.equivFin.symm
  refine ⟨t.card, fun j ↦ (e j).val, Subtype.val_injective.comp e.injective,
    fun j ↦ (Finset.mem_filter.mp (e j).property).2, fun y hy ↦ ?_⟩
  rcases lt_or_ge y α with h | h
  · exact Or.inl h
  · let z : t := ⟨y, Finset.mem_filter.mpr ⟨hy, h⟩⟩
    exact Or.inr ⟨e.symm z, congrArg Subtype.val (e.apply_symm_apply z)⟩

variable {c : Omega2 → Omega2 → ℕ} (f : Omega2 → CpSpace (carrier c))
  (U : Omega2 → Set (CpSpace (carrier c)))

private def Valid (γ α : Omega2) (P : Σ k, Pattern γ k) : Prop :=
  γ ≤ α ∧ ∃ a : Fin P.1 → Omega2, Function.Injective a ∧ (∀ j, α ≤ a j) ∧
    Transfers P.2 a (f α) (U α)

private theorem high_patterns (T : ∀ i, Tests (f i) (U i)) :
    ∃ γ, ∀ ξ, ∃ α > ξ, ∃ P, Valid f U γ α P := by
  classical
  have aux (i) (hi : i ∈ E) : ∃ d < i, ∀ x ∈ (T i).s, x < i → x < d := by
    let t := (T i).s.filter (· < i)
    obtain ⟨d, hd, hs⟩ := exists_bound_of_mem_E hi t.finite_toSet.countable
      (fun _ h ↦ (Finset.mem_filter.mp h).2)
    exact ⟨d, hd, fun x hx h ↦ hs x (Finset.mem_filter.mpr ⟨hx, h⟩)⟩
  choose! d hd hs using aux
  obtain ⟨γ, hγ⟩ := exists_cofinal_fiber hd
  refine ⟨γ, fun ξ ↦ ?_⟩
  obtain ⟨α, hα, he, hξ⟩ := hγ ξ
  have hγα : γ ≤ α := he ▸ (hd α hα).le
  obtain ⟨k, a, ha, hb, ht⟩ := tuple α (T α).s
  have h : ∀ j ∈ (T α).s, j < γ ∨ j ∈ range a := by
    intro j hj
    exact (ht j hj).imp_left fun hlt ↦ (hs α hα j hj hlt).trans_eq he
  obtain ⟨P, hp⟩ := transfers_exist (T α) a h (fun j ↦ hγα.trans (hb j))
  exact ⟨α, hξ, ⟨k, P⟩, hγα, a, ha, hb, hp⟩

private theorem repeat_pattern (T : ∀ i, Tests (f i) (U i)) :
    ∃ γ P, ∀ ξ, ∃ α > ξ, Valid f U γ α P := by
  obtain ⟨γ, hγ⟩ := high_patterns f U T
  choose g hg P hP using hγ
  have h : lift.{0} #(Σ k, Pattern γ k) < lift.{0} (cof Omega2) := by
    rw [lift_id, lift_id, cof_omega2]
    exact (small_patterns γ).trans_lt (lt_succ _)
  have hu : IsStationary (⋃ q, P ⁻¹' {q}) :=
    IsStationary.univ.mono fun x _ ↦ mem_iUnion.mpr ⟨P x, rfl⟩
  obtain ⟨q, hq⟩ := (isStationary_iUnion_iff aleph0_lt_cof_omega2.ne' h).mp hu
  refine ⟨γ, q, fun ξ ↦ ?_⟩
  obtain ⟨η, he, hη⟩ := hq.isCofinal ξ
  exact ⟨g η, hη.trans_lt (hg η), (show P η = q from he) ▸ hP η⟩

/-- The matrix coloring rules out a right-separated sequence of scalar
functions of length `ω₂`. -/
theorem hit_of_matrix (hc : MatrixColor c) : Hit (CpSpace (carrier c)) := by
  classical
  intro f U ho hf
  let T := fun i ↦ (tests_exist (f i) (U i) (ho i) (hf i)).some
  obtain ⟨γ, ⟨k, P⟩, h⟩ := repeat_pattern f U T
  let S := {α | Valid f U γ α ⟨k, P⟩}
  choose! a ha hb ht using fun α (hα : α ∈ S) ↦ hα.2
  have high (ξ) : ∃ α ∈ S, ξ < α ∧ ∀ i, ξ < a α i := by
    obtain ⟨α, hξ, hα⟩ := h ξ
    exact ⟨α, hα, hξ, fun i ↦ hξ.trans_le (hb α hα i)⟩
  obtain ⟨α, hα, β, hβ, hlt, hblock, hcol⟩ := hc k S a high ha P.1
  exact ⟨α, β, hlt, (ht α hα).1 _ ((ht β hβ).2 (a α)
    (fun i ↦ hα.1.trans (hb α hα i)) hblock hcol)⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0442

end
end _Consolidated_027

-- Source: TbeOp1448.lean
section _Consolidated_028

/-!
# TBE-OP-1448: `C_p(X)` need not be submetacompact for compact `X`

Problem TBE-OP-1448 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Special Features of Function
Spaces*, Springer 2014, Open Problem 4.5.28; the book was not available to us, and only the
catalogue's statement was read) asks whether `C_p(X)` is submetacompact for every compact Hausdorff
space `X`.

The answer is no. The witness is `βω₁`, the space of ultrafilters on the countable ordinals. Example
2.8 of A. Dow, H. Junnila and J. Pelant, *Weak covering properties of weak topologies*, Proc. London
Math. Soc. (3) 75 (1997), 349–368 (read in the authors' manuscript), shows that the function space
of a compact quotient of `βω₁` (homeomorphic to a closed subspace of `C_p(βω₁)`) is not even
`σ`-relatively metacompact, that is, weakly submetacompact; a submetacompact space is weakly
submetacompact, since each layer of a submetacompact refinement covers the space. The proof here
(`CpBetaOmegaOne.not_isSubmetacompact`) is a simplification of their argument proposed by an AI
model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents and
by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems
open TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1448

/-- A compact Hausdorff space whose function space is not submetacompact. -/
theorem disproved : ¬ CompactCpSubmetacompact := fun h ↦
  not_isSubmetacompact (h BetaOmegaOne inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp1448

end
end _Consolidated_028

-- Source: TbeOp2748.lean
section _Consolidated_029

/-!
# TBE-OP-2748: `C_p(X)` need not be orthocompact for compact `X`

Problem TBE-OP-2748 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Topological and Function Spaces*,
Springer 2011, Open Problem 4.5.10 (orthocompact); the book was not available to us, and only the
catalogue's statement was read) asks whether `C_p(X)` is orthocompact for every compact Hausdorff
space `X`.

The answer is no. The witness is `βω₁`, the space of ultrafilters on the countable ordinals. Its
function space is not submetacompact (`CpBetaOmegaOne.not_isSubmetacompact`, a simplification of
Example 2.8 of A. Dow, H. Junnila and J. Pelant, *Weak covering properties of weak topologies*,
Proc. London Math. Soc. (3) 75 (1997), 349–368, read in the authors' manuscript), hence not
metacompact; and an orthocompact `C_p(X)` over a Tychonoff space is metacompact
(`TbeOp3534.metacompactSpace_of_isOrthocompact`, TBE-OP-3534). Both arguments were proposed by
an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the
agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems
open TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2748

/-- A compact Hausdorff space whose function space is not orthocompact. -/
theorem disproved : ¬ CompactCpOrthocompact := fun h ↦
  not_isOrthocompact (h BetaOmegaOne inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp2748

end
end _Consolidated_029

-- Source: TbeOp3894.lean
section _Consolidated_030

/-!
# TBE-OP-3894: `C_p(X)` need not be hereditarily orthocompact for compact `X`

Problem TBE-OP-3894 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Topological and Function Spaces*,
Springer 2011, Open Problem 4.5.10 (hereditarily orthocompact); the book was not available to us,
and only the catalogue's statement was read) asks whether `C_p(X)` is hereditarily orthocompact for
every compact Hausdorff space `X`.

The answer is no. The witness is `βω₁`, the space of ultrafilters on the countable ordinals. Its
function space is not submetacompact (`CpBetaOmegaOne.not_isSubmetacompact`, a simplification of
Example 2.8 of A. Dow, H. Junnila and J. Pelant, *Weak covering properties of weak topologies*,
Proc. London Math. Soc. (3) 75 (1997), 349–368, read in the authors' manuscript), hence not
metacompact; and an orthocompact `C_p(X)` over a Tychonoff space is metacompact
(`TbeOp3534.metacompactSpace_of_isOrthocompact`, TBE-OP-3534). Both arguments were proposed by
an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the
agents and by Lean. Not claimed as new; not checked by a human. Already the whole space, viewed as
the subspace `univ`, fails to be orthocompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems
open TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3894

/-- A compact Hausdorff space whose function space is not hereditarily orthocompact. -/
theorem disproved : ¬ CompactCpHereditarilyOrthocompact := fun h ↦
  not_isOrthocompact (isOrthocompact_of_homeomorph (Homeomorph.Set.univ _)
    (h BetaOmegaOne inferInstance inferInstance inferInstance Set.univ))

end TopologyByExample.OpenProblems.Solutions.TbeOp3894

end
end _Consolidated_030

-- Source: TbeOp0306.lean
section _Consolidated_031

/-!
# Analytic hosts for pointwise function spaces

Tkachuk, Vol. 2, Open Problems 4.1.1–4.1.3. A topological embedding of
`Cₚ(X)` in an analytic Tychonoff space yields countable point-separating
coordinates, hereditary Lindelöfness and a monotone family of pointwise bounds.
The implication from such bounds to σ-compactness uses the results of Ferrando,
Kąkol and Śliwa, *Bounded resolutions for spaces Cₚ(X) and a characterization
in terms of X*, Theorems 13 and 15, and Okunev, *On analyticity in cosmic
spaces*, Theorem 1.5. We prove the needed implications in the supporting modules.
Both proposed embeddings over Baire space consequently fail.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.AnalyticHost

open TkachukCpOpenProblems

/-- An analytic host for the pointwise function space forces σ-compactness. -/
public theorem sigmaCompact_of_analytic_host : CpEmbedsInAnalyticImpliesSigmaCompact := by
  rintro X _ hX ⟨Y, tY, e, ⟨hy, q, hq, hs⟩, he⟩
  obtain ⟨S, r, hr, hrs⟩ := parameter hq hs he
  obtain ⟨v, hv, hsep⟩ := cutoffs hr hrs
  let t := fun (x : X) (j : ℕ) ↦ v j x
  have ht : Continuous t := continuous_pi hv
  have hi : Injective t := by
    intro x y heq
    by_contra h
    obtain ⟨j, hj, hz⟩ := hsep x {y}
    have he' : v j x = v j y := congrFun heq j
    rw [he', hz y (Finset.mem_singleton_self _) (Ne.symm h)] at hj
    norm_num at hj
  exact sigma_of_resolution (all_lindelof hr hrs) ht hi (resolution hq hs he hv hsep)

/-- Baire space is not σ-compact. -/
public theorem no_cp_irrationals_host : ¬ CpIrrationalsEmbedsInAnalytic :=
  fun h ↦ TopologyByExample.BaireSpace.not_sigmaCompactSpace
    (sigmaCompact_of_analytic_host (ℕ → ℕ) inferInstance h)

/-- Evaluation along the constant sequences maps the first function space onto
the countable power of the real line, ruling out its σ-compactness. -/
public theorem no_iterated_cp_irrationals_host : ¬ CpCpIrrationalsEmbedsInAnalytic := by
  intro h
  have ht : T35Space (CpSpace (ℕ → ℕ)) := by unfold CpSpace; infer_instance
  have hc : SigmaCompactSpace (CpSpace (ℕ → ℕ)) := sigmaCompact_of_analytic_host _ ht h
  let f := fun (g : CpSpace (ℕ → ℕ)) (n : ℕ) ↦ g.val (fun _ ↦ n)
  have hf : Continuous f := continuous_pi fun _ ↦ continuous_eval _
  have hs : Surjective f := fun a ↦
    ⟨⟨fun p ↦ a (p 0), (continuous_of_discreteTopology (f := a)).comp (continuous_apply 0)⟩, rfl⟩
  have hR := isSigmaCompact_range hf
  rw [hs.range_eq, isSigmaCompact_univ_iff, sigmaCompactSpace_pi_nat_iff] at hR
  have hu : IsCompact (univ : Set ℝ) := isCompact_univ
  obtain ⟨M, hM⟩ := hu.bddAbove
  exact (lt_add_one M).not_ge (hM (mem_univ _))

end TopologyByExample.OpenProblems.AnalyticHost

end _Consolidated_031

-- Source: TbeOp0838/Missing.lean
section _Consolidated_032

/-!
# Missing countable projections of a dense zero-dimensional subspace

A connected family starting at one member of the subspace and ending beyond a
clopen separator cannot be entirely represented, even after projecting to
a suitable countable set. For functions on our row set, we vary a single
evaluation by changing the point of the cube at which an extension is evaluated.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

/-- A connected family crossing a clopen separation must miss some projection. -/
theorem missing_projection {J E T : Type} [TopologicalSpace E] [ZeroDimensionalSpace E]
    [TopologicalSpace T] [PreconnectedSpace T]
    {ρ : E → J → ℝ} (hr : IsInducing ρ) (hd : DenseRange ρ)
    (f : E) (p : J) (hf : ρ f p < 1)
    {G : T → J → ℝ} (hg : Continuous G) (a b : T)
    (ha : G a = ρ f) (hb : 1 < G b p) :
    ∃ (D : Set J) (t : T), D.Countable ∧ ∀ y, ¬EqOn (ρ y) (G t) D := by
  classical
  obtain ⟨C, hc, hfc, hc'⟩ :=
    isTopologicalBasis_isClopen.exists_subset_of_mem_open
      (show f ∈ {y | ρ y p < 1} from hf)
      (isOpen_lt ((continuous_apply p).comp hr.continuous) continuous_const)
  have hcl : IsClopen C := hc
  let u := C.indicator (fun _ ↦ (1 : ℝ))
  have hu : Continuous u := hcl.continuous_indicator continuous_const
  obtain ⟨D, hD, h⟩ := exists_controls hr hd hu
  by_contra! hno
  choose v hv using fun t ↦ hno (insert p D) t (hD.insert p)
  have hv' (t) : EqOn (ρ (v t)) (G t) D := (hv t).mono (subset_insert _ _)
  have hcv := h.comp v hg hv'
  let W := v ⁻¹' C
  have hw : IsClopen W := by
    have he : W = (u ∘ v) ⁻¹' {1} := by
      ext t
      simp only [mem_preimage, comp_apply, indicator, mem_singleton_iff, ite_eq_left_iff,
          zero_ne_one, imp_false, Decidable.not_not, W, u]
    have he' : W = (u ∘ v) ⁻¹' {0}ᶜ := by
      ext t
      simp only [mem_preimage, preimage_compl, mem_compl_iff, comp_apply, indicator,
          mem_singleton_iff, ite_eq_right_iff, one_ne_zero, imp_false, Decidable.not_not, W, u]
    exact ⟨he ▸ isClosed_singleton.preimage hcv,
      he' ▸ isClosed_singleton.isOpen_compl.preimage hcv⟩
  have haw : a ∈ W := by
    have eq : u (v a) = u f := h.eq (ha ▸ hv' a)
    by_contra hna
    simp only [indicator_of_notMem (show v a ∉ C from hna), hfc, indicator_of_mem, zero_ne_one,
        u] at eq
  have hbw : v b ∈ C := show b ∈ W by rw [hw.eq_univ ⟨a, haw⟩]; trivial
  have hlt : ρ (v b) p < 1 := hc' hbw
  rw [hv b (mem_insert p D)] at hlt
  exact hb.asymm hlt

/-- Evaluating the members of a dense family in Cₚ(X) gives a dense subspace of ℝˣ.
Finite prescriptions extend from finite closed subsets of the ambient cube. -/
theorem dense_evaluations {X : Set Cube} {D : Set (CpSpace X)} (hd : Dense D) :
    DenseRange (fun f : D ↦ (f.val.val : X → ℝ)) := by
  let j := fun f : CpSpace X ↦ (f.val : X → ℝ)
  have hj : DenseRange j := by
    refine denseRange_of_finite j fun F z ↦ ?_
    let e : F → Cube := fun x ↦ x.val.val
    have he : IsClosedEmbedding e :=
      continuous_of_discreteTopology.isClosedEmbedding
        (fun _ _ h ↦ Subtype.ext (Subtype.ext h))
    obtain ⟨g, hg⟩ := ContinuousMap.exists_extension' he
      (⟨fun x ↦ z x.val, continuous_of_discreteTopology⟩ : C(F, ℝ))
    refine ⟨⟨fun x ↦ g x.val, g.continuous.comp continuous_subtypeVal⟩, fun x hx ↦ ?_⟩
    exact congrFun hg ⟨x, hx⟩
  exact hj.comp hd.denseRange_subtypeVal continuous_subtypeVal

/-- Extend a continuous function on the row set, retaining countable support. -/
theorem extend_rows {x : Index → Cube} (h : FullRows x) (f : CpSpace (range x)) :
    ∃ (F : Set Index) (H : Cube → ℝ), F.Countable ∧ Continuous H ∧
      (∀ j, H (x j) = f.val (rangeFactorization x j)) ∧
      ∀ u v, EqOn u v F → H u = H v := by
  have hall : ∀ S : Set Index, S.Countable → ∀ z : Cube,
      ∃ r : range x, EqOn r.val z S := by
    intro S hs z
    obtain ⟨a, ha⟩ := h S hs z
    exact ⟨rangeFactorization x a, ha⟩
  have hd : DenseRange (Subtype.val : range x → Cube) :=
    denseRange_of_finite _ fun F ↦ hall F F.finite_toSet.countable
  obtain ⟨F, H, hF, hc, he, hr⟩ := exists_extension IsInducing.subtypeVal hd hall f.property
  exact ⟨F, H, hF, hc, fun j ↦ he (rangeFactorization x j), hr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end
end _Consolidated_032

-- Source: TbeOp0838/Changes.lean
section _Consolidated_033

/-!
# One obstruction for each countable support

Changing one row, only in columns at or above a prescribed ordinal, gives a
vector which no member of the dense family realizes on a countable set.
The countable support also includes all columns needed by the function.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

/-- Data for testing a continuous function against a modified matrix. -/
structure Test (x : Index → Cube) (i : Index) where
  /-- A countable set controlling the function and the missing projection. -/
  U : Set Index
  /-- The extension of a member of the dense family to the cube. -/
  f : Cube → ℝ
  /-- The matrix after modifying a row. -/
  y : Index → Cube
  count : U.Countable
  self : i ∈ U
  cont : Continuous f
  control : ∀ u v, EqOn u v U → f u = f v
  rows : ∀ k, k < i → y k = x k
  columns : ∀ k, EqOn (y k) (x k) (Iio i)

variable {x : Index → Cube} {D : Set (CpSpace (range x))}

/-- Pick a function with well-separated values on the designated pair. -/
private theorem pick_function (hd : Dense D) (a b : range x) (hne : a ≠ b) :
    ∃ f : D, f.val.val a < 1 ∧ 1 < f.val.val b := by
  classical
  have ho : IsOpen {z : range x → ℝ | z a < 1 ∧ 1 < z b} :=
    (isOpen_lt (continuous_apply a) continuous_const).inter
      (isOpen_lt continuous_const (continuous_apply b))
  exact (dense_evaluations hd).exists_mem_open ho
    ⟨fun k ↦ if k = a then 0 else 2, by simp [hne.symm]⟩

/-- The clopen obstruction can be realized by altering only one row. -/
private theorem make_test (hx : RowData x) (hd : Dense D) [ZeroDimensionalSpace D]
    (i : Index) :
    ∃ w : Test x i,
      (∃ f : D, ∀ k, w.f (x k) = f.val.val (rangeFactorization x k)) ∧
      ∀ g : D, ¬∀ k ∈ w.U, g.val.val (rangeFactorization x k) = w.f (w.y k) := by
  classical
  obtain ⟨a, b, hia, hne, hab⟩ := hx.pairs i
  let p := rangeFactorization x a
  obtain ⟨f, hfa, hfb⟩ := pick_function hd p (rangeFactorization x b)
    (fun h ↦ hne (congrArg Subtype.val h))
  obtain ⟨F, H, hF, hc, he, hs⟩ := extend_rows hx.full f.val
  -- Use the entire connected cube as parameter, keeping the low coordinates fixed.
  let r (t : Cube) := (Iio i).piecewise (x a) t
  have hr : Continuous r := by
    refine continuous_pi fun j ↦ ?_
    by_cases h : j ∈ Iio i
    · simp only [r, piecewise_eq_of_mem _ _ _ h, continuous_const]
    simpa only [r, piecewise_eq_of_notMem _ _ _ h] using continuous_apply j
  have hra : r (x a) = x a := piecewise_same _ _
  have hrb : r (x b) = x b := by
    funext j
    by_cases h : j ∈ Iio i
    · exact (piecewise_eq_of_mem _ _ _ h).trans (hab h)
    exact piecewise_eq_of_notMem _ _ _ h
  let G (t : Cube) (k : range x) := if k = p then H (r t) else f.val.val k
  have hg : Continuous G := by
    refine continuous_pi fun k ↦ ?_
    by_cases h : k = p
    · simpa only [G, ite_eq_left h, Function.comp_def] using hc.comp hr
    simp only [G, ite_eq_right h, continuous_const]
  have ha : G (x a) = f.val.val := by
    funext k
    by_cases h : k = p
    · rw [h]
      simp only [G, ↓reduceIte, hra, he, p]
    exact ite_eq_right h
  have hb : 1 < G (x b) p := by
    simpa only [G, ↓reduceIte, hrb, he] using hfb
  let ρ := fun z : D ↦ z.val.val
  have hind : IsInducing (fun f : CpSpace (range x) ↦ f.val) := ⟨rfl⟩
  have hρ : IsInducing ρ := hind.comp IsInducing.subtypeVal
  obtain ⟨A, t, hA, hmiss⟩ := missing_projection hρ (dense_evaluations hd)
    f p hfa hg (x a) (x b) ha hb
  -- Representatives of rows need not be unique. The changed row must represent p.
  let key (k : range x) := if k = p then a else k.property.choose
  have hkey (k : range x) : rangeFactorization x (key k) = k := by
    by_cases h : k = p
    · simp only [h, key, ↓reduceIte, p]
    simp only [key, ite_eq_right h]
    exact Subtype.ext k.property.choose_spec
  let y := fun k ↦ if k = a then r t else x k
  let U := insert i (F ∪ key '' A)
  have hU : U.Countable := (hF.union (hA.image key)).insert i
  have low (k) (hk : k < i) : y k = x k := ite_eq_right (hk.trans_le hia).ne
  have fixed (k) : EqOn (y k) (x k) (Iio i) := by
    intro j hj
    by_cases h : k = a
    · simp only [h, y, ↓reduceIte, r, piecewise_eq_of_mem _ _ _ hj]
    simp only [y, ite_eq_right h]
  have ctl (u v) (h : EqOn u v U) : H u = H v :=
    hs u v (h.mono (subset_union_left.trans (subset_insert _ _)))
  refine ⟨⟨U, H, y, hU, mem_insert _ _, hc, ctl, low, fixed⟩, ⟨f, he⟩, ?_⟩
  intro g hg'
  apply hmiss g
  intro k hk
  have h : ρ g (rangeFactorization x (key k)) = H (y (key k)) :=
    hg' _ (mem_insert_of_mem _ (Or.inr (mem_image_of_mem key hk)))
  rw [hkey] at h
  rw [h]
  by_cases hkp : k = p
  · simp only [hkp, G, key, ↓reduceIte, y]
  have hka : key k ≠ a := fun h ↦ hkp ((hkey k).symm.trans (congrArg _ h))
  simp only [y, ite_eq_right hka, he, hkey, G, ite_eq_right hkp]

/-- Distinct tests would have to avoid every cross realization. -/
theorem exists_incompatible (hx : RowData x) (hd : Dense D) [ZeroDimensionalSpace D] :
    ∃ w : ∀ i, Test x i,
      ∀ i j, ¬∀ k ∈ (w i).U, (w j).f (x k) = (w i).f ((w i).y k) := by
  choose w hf hmiss using make_test hx hd
  refine ⟨w, fun i j h ↦ ?_⟩
  obtain ⟨f, he⟩ := hf j
  exact hmiss i f fun k hk ↦ (he k).symm.trans (h k hk)

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end
end _Consolidated_033

-- Source: TbeOp0838/Match.lean
section _Consolidated_034

/-!
# A common type for the tests

Use one set of coordinates for the root and a second for the enumerated
petals. After thinning, the continuous functions read in these coordinates
are the same, as are the prescribed values on the root rows and the matrix
on the petals. A cross realization therefore matches every required value.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

open Cardinal

private theorem functions_small {A B : Type} [Countable A] (h : #B ≤ 𝔠) :
    #(A → B) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right h).trans ((power_le_power_left continuum_ne_zero
    mk_le_aleph0).trans continuum_power_aleph0.le)

/-- A continuous function on a countable cube is determined by countably many values. -/
private theorem thin_cube {A : Type} [Countable A] {T : Set Index} (ht : #T = L)
    (H : Index → (A → I) → ℝ) (hc : ∀ i, Continuous (H i)) :
    ∃ S ⊆ T, #S = L ∧ ∀ i ∈ S, ∀ j ∈ S, H i = H j := by
  obtain ⟨z, hz⟩ := exists_dense_seq (A → I)
  obtain ⟨_, h⟩ := thin ht (fun i ↦ H i ∘ z)
    ((functions_small mk_real.le).trans_lt continuum_lt_L)
  refine ⟨_, inter_subset_left, h, fun i hi j hj ↦ hz.equalizer (hc i) (hc j) ?_⟩
  exact Eq.trans hi.2 (Eq.symm hj.2)

variable {A : Type}

/-- Extend values from a tuple of distinct indices by zero elsewhere. -/
private noncomputable def fill (b : A → Index) (z : A → I) (k : Index) : I := by
  classical
  exact if h : k ∈ range b then z h.choose else 0

private theorem continuous_fill (b : A → Index) : Continuous (fill b) := by
  classical
  refine continuous_pi fun k ↦ ?_
  by_cases h : k ∈ range b
  · simp only [fill, dite_eq_left h]
    exact continuous_apply _
  simp only [fill, dite_eq_right h, continuous_const]

private theorem fill_eq (b : A → Index) (z : Cube) :
    EqOn (fill b (z ∘ b)) z (range b) := by
  intro k hk
  rw [fill, dite_eq_left hk]
  exact congrArg z hk.choose_spec

/-- Two tests agree across their supports after applying the strong coloring. -/
theorem match_tests {x : Index → Cube} (hx : RowData x) (w : ∀ i, Test x i) :
    ∃ i j, ∀ k ∈ (w i).U, (w j).f (x k) = (w i).f ((w i).y k) := by
  classical
  obtain ⟨T, R, P, hp, a, ht, hr, hR, ha, hm⟩ :=
    hx.patterns (fun i ↦ (w i).U) (fun i ↦ (w i).count) (fun i ↦ (w i).self)
  have := hr.to_subtype
  let b : Index → R ⊕ P → Index := fun i ↦ Sum.elim Subtype.val (a i)
  let H (i : Index) := (w i).f ∘ fill (b i)
  have he (i : Index) (hi : i ∈ T) (z : Cube) : H i (z ∘ b i) = (w i).f z := by
    refine (w i).control _ _ ((fill_eq _ _).mono ?_)
    rw [(ha i hi).1]
    rintro k (hk | ⟨s, rfl⟩)
    · exact ⟨Sum.inl ⟨k, hk⟩, rfl⟩
    · exact ⟨Sum.inr s, rfl⟩
  obtain ⟨S, hs, hS, hH⟩ := thin_cube ht H fun i ↦
    (w i).cont.comp (continuous_fill (b i))
  -- Fix the values on the root rows.
  let root (i : Index) (r : R) := (w i).f (x r)
  obtain ⟨v, hv⟩ := thin hS root ((functions_small mk_real.le).trans_lt continuum_lt_L)
  -- On the petal, only the matrix of the modified rows is needed.
  let matrix (i : Index) (s t : P) := (w i).y (a i s) (a i t)
  obtain ⟨m, hm'⟩ := thin hv matrix
    ((functions_small (functions_small mk_unitInterval.le)).trans_lt continuum_lt_L)
  obtain ⟨i, hi, j, hj, -, hcross⟩ :=
    hm _ ((inter_subset_left.trans inter_subset_left).trans hs) hm' m
  have hit := hs hi.1.1
  have hjt := hs hj.1.1
  have him : matrix i = m := hi.2
  have hiv : root i = v := hi.1.2
  have hjv : root j = v := hj.1.2
  refine ⟨i, j, ?_⟩
  rw [(ha i hit).1]
  rintro k (hk | ⟨s, rfl⟩)
  · rw [(w i).rows k (hR i hit k hk)]
    exact congrFun (hjv.trans hiv.symm) ⟨k, hk⟩
  rw [← he j hjt, ← he i hit, hH j hj.1.1 i hi.1.1]
  apply congrArg (H i)
  funext t
  cases t with
  | inl r => exact ((w i).columns _ (hR i hit r r.property)).symm
  | inr t => exact (hcross s t).2.trans (congrFun (congrFun him s) t).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end
end _Consolidated_034

-- Source: TbeOp0838.lean
section _Consolidated_035

/-!
# A function space with no dense zero-dimensional subspace

For Tkachuk's *A Cₚ-Theory Problem Book*, volume 1, Problem 4.3.1, take the
subspace of a cube consisting of the rows of an interval-valued matrix. Below
the diagonal each countable projection can be prescribed arbitrarily, so every
real-valued continuous function on the row set extends to the cube with
countable support. Above the diagonal a strong coloring based on ordinal walks
realizes countable matrices between the disjoint parts of pairs of supports.

A clopen neighborhood in a dense zero-dimensional family would force a missing
countable projection. One such obstruction for each row pair would give a family
of tests. Thinning and the strong coloring produce a member of the family that
realizes a forbidden projection.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

/-- The row set in a cube of weight the third successor of the continuum gives
a counterexample in ZFC. -/
public theorem disproved : ¬ TkachukCpOpenProblems.CpHasDenseZeroDimensionalSubspace := by
  obtain ⟨x, hx⟩ := exists_rows
  intro h
  obtain ⟨D, hd, hz⟩ := h (range x) inferInstance
  obtain ⟨w, hmiss⟩ := exists_incompatible hx hd
  obtain ⟨i, j, he⟩ := match_tests hx w
  exact hmiss i j he

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end _Consolidated_035
