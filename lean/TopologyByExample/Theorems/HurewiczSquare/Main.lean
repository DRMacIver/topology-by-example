/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Algebra.Ring.BooleanRing
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
public import Mathlib.MeasureTheory.MeasurableSpace.Card
public import Mathlib.MeasureTheory.Measure.Haar.Unique
public import Mathlib.MeasureTheory.Measure.Prod
public import Mathlib.MeasureTheory.Measure.Regular
public import Mathlib.MeasureTheory.Measure.Typeclasses.Finite
public import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
public import Mathlib.Topology.Instances.CantorSet
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.ContinuousSelections
public import TopologyByExample.Theorems.LuzinSets
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.SelectionBasic
public import TopologyByExample.Theorems.SparseTwin009

/-!
# `TopologyByExample.Theorems.HurewiczSquare.Main`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.HurewiczSquare.Admissibility
section _Consolidated_001

/-!
# Adjoining points to a countable system of pair constraints

A countable history imposes conull restrictions on individual points, independent pairs,
and prescribed correlated pairs. Fubini gives conull sections at almost every new point.
Testing both directions also controls pairs of points chosen at different stages.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter MeasureTheory Topology
namespace TopologyByExample.HurewiczSquare

variable {Y T F : Type*} [MeasurableSpace Y] [MeasurableSpace F]

/-- The forward and reverse ordered pairs both belong to a constraint. -/
def Both (R : Set (Y × Y)) (a b : Y) : Prop := (a, b) ∈ R ∧ (b, a) ∈ R

/-- An individual's sections are conull in both directions. -/
def FullAt (μ : Measure Y) (R : Set (Y × Y)) (a : Y) : Prop :=
  ∀ᵐ b ∂μ, Both R a b

/-- The tests that are independent of the previously selected points. -/
structure FullPairs (μ : Measure Y) (ν : Measure F) (edge : T → F → Y × Y)
    (R : Set (Y × Y)) : Prop where
  /-- Both orders of an independent pair are allowed almost surely. -/
  independent : ∀ᵐ p ∂μ.prod μ, Both R p.1 p.2
  /-- A repeated point is allowed almost surely. -/
  diagonal : ∀ᵐ a ∂μ, Both R a a
  /-- Each prescribed correlated pair is allowed almost surely in both orders. -/
  graph : ∀ t, ∀ᵐ z ∂ν, Both R (edge t z).1 (edge t z).2

/-- All previously chosen points have conull sections and satisfy old constraints pairwise. -/
structure Compatible (μ : Measure Y) (P : Set Y) (R : Set (Y × Y)) : Prop where
  /-- Each ordered pair of old points is allowed. -/
  pair_mem : ∀ a ∈ P, ∀ b ∈ P, Both R a b
  /-- Every old point has conull sections in both directions. -/
  full : ∀ a ∈ P, FullAt μ R a

/-- The new points lie in the current reservoir and preserve compatibility. -/
def Admissible (μ : Measure Y) (P W Q : Set Y) (rels : Set (Set (Y × Y))) : Prop :=
  Q ⊆ W ∧ ∀ R ∈ rels, Compatible μ (P ∪ Q) R

variable {μ : Measure Y} {ν : Measure F} {edge : T → F → Y × Y}
  {P W Q : Set Y} {rels : Set (Set (Y × Y))}

/-- Compatibility passes to subsets of the points already chosen. -/
theorem compatible_mono {A B : Set Y} {R : Set (Y × Y)} (h : Compatible μ B R)
    (hAB : A ⊆ B) : Compatible μ A R :=
  ⟨fun a ha b hb ↦ h.pair_mem a (hAB ha) b (hAB hb), fun a ha ↦ h.full a (hAB ha)⟩

omit [MeasurableSpace Y] in
private theorem both_comm {R : Set (Y × Y)} {a b : Y} (h : Both R a b) : Both R b a :=
  ⟨h.2, h.1⟩

/-- A fair marginal draw can be adjoined to countable compatible history almost surely. -/
theorem ae_admissible_singleton [SFinite μ] (hP : P.Countable) (hW : W ∈ ae μ)
    (hR : rels.Countable)
    (hl : ∀ R ∈ rels, FullPairs μ ν edge R) (hc : ∀ R ∈ rels, Compatible μ P R) :
    ∀ᵐ x ∂μ, Admissible μ P W {x} rels := by
  have all (R) (hr : R ∈ rels) : ∀ᵐ x ∂μ, Compatible μ (P ∪ {x}) R := by
    have hsec := Measure.ae_ae_of_ae_prod (hl R hr).independent
    have hold : ∀ᵐ x ∂μ, ∀ p ∈ P, Both R p x :=
      (ae_ball_iff hP).2 ((hc R hr).full)
    filter_upwards [hsec, hold, (hl R hr).diagonal] with x hx hpx hd
    constructor
    · intro a ha b hb
      rcases ha with ha|ha <;> rcases hb with hb|hb
      · exact (hc R hr).pair_mem a ha b hb
      · rcases mem_singleton_iff.mp hb with rfl
        exact hpx a ha
      · rcases mem_singleton_iff.mp ha with rfl
        exact both_comm (hpx b hb)
      · rcases mem_singleton_iff.mp ha with rfl
        rcases mem_singleton_iff.mp hb with rfl
        exact hd
    · intro a ha
      rcases ha with ha|ha
      · exact (hc R hr).full a ha
      · rcases mem_singleton_iff.mp ha with rfl
        exact hx
  filter_upwards [hW, (ae_ball_iff hR).2 all] with x hx hall
  exact ⟨singleton_subset_iff.mpr hx, hall⟩

/-- Two individually admissible points can be added together once their cross-pair is allowed. -/
theorem admissible_pair_of {a b : Y} (ha : Admissible μ P W {a} rels)
    (hb : Admissible μ P W {b} rels) (hab : ∀ R ∈ rels, Both R a b) :
    Admissible μ P W {a, b} rels := by
  constructor
  · exact insert_subset (ha.1 (mem_singleton a)) hb.1
  intro R hr
  have h₁ := ha.2 R hr
  have h₂ := hb.2 R hr
  constructor
  · intro p hp q hq
    rcases hp with hp|hp
    · rcases hq with hq|hq
      · exact h₁.pair_mem p (Or.inl hp) q (Or.inl hq)
      · rcases hq with he|he
        · subst q
          exact h₁.pair_mem p (Or.inl hp) a (Or.inr (mem_singleton a))
        · exact h₂.pair_mem p (Or.inl hp) q (Or.inr he)
    · rcases hp with he|he
      · subst p
        rcases hq with hq|hq
        · exact h₁.pair_mem a (Or.inr (mem_singleton a)) q (Or.inl hq)
        · rcases hq with hq|hq
          · subst q
            exact h₁.pair_mem a (Or.inr (mem_singleton a)) a (Or.inr (mem_singleton a))
          · rcases mem_singleton_iff.mp hq with rfl
            exact hab R hr
      · rcases mem_singleton_iff.mp he with rfl
        rcases hq with hq|hq
        · exact h₂.pair_mem _ (Or.inr (mem_singleton _)) q (Or.inl hq)
        · rcases hq with hq|hq
          · subst q
            exact both_comm (hab R hr)
          · exact h₂.pair_mem _ (Or.inr (mem_singleton _)) q (Or.inr hq)
  · intro p hp
    rcases hp with hp|hp
    · exact h₁.full p (Or.inl hp)
    · rcases hp with hp|hp
      · subst p
        exact h₁.full a (Or.inr (mem_singleton a))
      · exact h₂.full p (Or.inr hp)

/-- Adjoining a jointly sampled pair only uses conullity of the two marginals and the cross-pair. -/
theorem ae_admissible_pair {L : Type*} {l : Filter L} {a b : L → Y}
    (hs : ∀ᵐ x ∂μ, Admissible μ P W {x} rels)
    (ha : Tendsto a l (ae μ)) (hb : Tendsto b l (ae μ)) (hR : rels.Countable)
    (hc : ∀ R ∈ rels, ∀ᶠ z in l, Both R (a z) (b z)) [CountableInterFilter l] :
    ∀ᶠ z in l, Admissible μ P W {a z, b z} rels := by
  filter_upwards [ha.eventually hs, hb.eventually hs, (eventually_countable_ball hR).2 hc]
    with z h1 h2 h3
  exact admissible_pair_of h1 h2 h3

end TopologyByExample.HurewiczSquare

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.HurewiczSquare.Targets
section _Consolidated_002

/-!
# Menger targets for sums in the Cantor group

Gap lengths code Baire space by infinitely supported binary sequences. This coding
carries an unbounded Menger family to a family of target sums. A continuous unbounded
image of the square is obtained by decoding the sums on one clopen component.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.CardinalCharacteristics TopologyByExample.SelectionPrinciples
open TopologyByExample.ScaleSets

namespace TopologyByExample.HurewiczSquare

/-- The positions of the ones in the binary code prescribed by a sequence of gaps. -/
private def marks (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => f 0
  | n + 1 => marks f n + 1 + f (n + 1)

private theorem strictMono_marks (f : ℕ → ℕ) : StrictMono (marks f) := by
  apply strictMono_nat_of_lt_succ
  intro n
  simp only [marks]
  omega

private theorem continuous_marks_coord (n : ℕ) : Continuous (fun f ↦ marks f n) := by
  induction n with
  | zero => exact continuous_apply 0
  | succ n ih => exact (ih.add continuous_const).add (continuous_apply (n + 1))

/-- Number of zeros before the first one and between successive ones. -/
def gap (x : infiniteSupport) : ℕ → ℕ
  | 0 => supportEnum x 0
  | n + 1 => supportEnum x (n + 1) - (supportEnum x n + 1)

/-- The gap decoder is continuous on the complement of finite support. -/
theorem continuous_gap : Continuous gap := by
  apply continuous_pi
  intro n
  cases n with
  | zero => exact (continuous_apply 0).comp continuous_supportEnum
  | succ n =>
    exact ((continuous_apply (n + 1)).comp continuous_supportEnum).sub
      (((continuous_apply n).comp continuous_supportEnum).add continuous_const)

private def encode (f : ℕ → ℕ) : ℕ → Bool := rangeCode (marks f)

private theorem encode_mem (f : ℕ → ℕ) : encode f ∈ infiniteSupport :=
  rangeCode_notMem_finiteSupport (strictMono_marks f)

private theorem continuous_encode : Continuous encode := by
  classical
  apply continuous_pi
  intro k
  let check (a : Fin (k + 1) → ℕ) : Bool := decide (∃ i, a i = k)
  have hc := (continuous_of_discreteTopology (f := check)).comp
    (continuous_pi fun i : Fin (k + 1) ↦ continuous_marks_coord i.val)
  apply hc.congr
  intro f
  apply Bool.eq_iff_iff.mpr
  simp only [Function.comp_apply, check, encode, rangeCode, decide_eq_true_eq, mem_range]
  constructor
  · rintro ⟨i, hi⟩
    exact ⟨i.val, hi⟩
  · rintro ⟨i, hi⟩
    have hik : i ≤ marks f i := (strictMono_marks f).id_le i
    exact ⟨⟨i, by omega⟩, hi⟩

private theorem gap_encode (f : ℕ → ℕ) : gap ⟨encode f, encode_mem f⟩ = f := by
  have h : supportEnum ⟨encode f, encode_mem f⟩ = marks f :=
    supportEnum_rangeCode (strictMono_marks f)
  funext n
  cases n with
  | zero => simp only [gap, h, marks]
  | succ n =>
    simp only [gap, h, marks]
    omega

/-- There is a Menger target family of infinite-support sequences with unbounded gaps. -/
theorem exists_menger_unbounded_gap :
    ∃ S : Set (ℕ → Bool), S ⊆ infiniteSupport ∧ Menger S ∧
      IsUnbounded (gap '' (Subtype.val ⁻¹' S)) := by
  classical
  obtain ⟨A, _, _, hM, hH⟩ := exists_cantor_menger_not_hurewicz_cardinal_d
  let : ZeroDimensionalSpace A :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  rw [hurewicz_iff_continuous_images_bounded] at hH
  push Not at hH
  obtain ⟨f, hf, hu⟩ := hH
  let t : A → (ℕ → Bool) := encode ∘ f
  let S := range t
  have hS : S ⊆ infiniteSupport := by
    rintro _ ⟨x, rfl⟩
    exact encode_mem _
  let : ZeroDimensionalSpace S :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  refine ⟨S, hS, menger_of_continuous_surjective (Set.rangeFactorization t)
    ((continuous_encode.comp hf).subtype_mk _) Set.rangeFactorization_surjective hM, ?_⟩
  intro hb
  apply hu
  obtain ⟨g, hg⟩ := hb
  refine ⟨g, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact hg _ ⟨⟨t x, encode_mem _⟩, mem_range_self x, gap_encode _⟩

/-- A continuous Baire-space image witnessing failure of Hurewicz selection on the square.
Only the component with ordered tags (false, true) is used to realize the prescribed sums. -/
theorem exists_unbounded_square_image {X : Set (Bool × (ℕ → Bool))} {S : Set (ℕ → Bool)}
    (hu : IsUnbounded (gap '' (Subtype.val ⁻¹' S)))
    (havoid : ∀ a b, (false, a) ∈ X → (true, b) ∈ X →
      (fun n ↦ Bool.xor (a n) (b n)) ∈ infiniteSupport)
    (hrealize : ∀ d ∈ S, ∃ a b, (false, a) ∈ X ∧ (true, b) ∈ X ∧
      (fun n ↦ Bool.xor (a n) (b n)) = d) :
    ∃ f : (X × X) → ℕ → ℕ, Continuous f ∧ IsUnbounded (range f) := by
  let gate (q : Bool × Bool × Bool × Bool) : Bool :=
    if q.1 = false ∧ q.2.1 = true then Bool.xor q.2.2.1 q.2.2.2 else true
  let code (p : X × X) (n : ℕ) : Bool :=
    gate (p.1.val.1, p.2.val.1, p.1.val.2 n, p.2.val.2 n)
  have hc : Continuous code := by
    apply continuous_pi
    intro n
    apply (continuous_of_discreteTopology (f := gate)).comp
    fun_prop
  have hinf (p : X × X) : code p ∈ infiniteSupport := by
    by_cases h : p.1.val.1 = false ∧ p.2.val.1 = true
    · have h₁ : (false, p.1.val.2) ∈ X := by simpa only [← h.1] using p.1.property
      have h₂ : (true, p.2.val.2) ∈ X := by simpa only [← h.2] using p.2.property
      simpa only [code, gate, ite_eq_left h] using havoid _ _ h₁ h₂
    · change (support (code p)).Infinite
      have hfull : support (code p) = univ := by
        apply eq_univ_of_forall
        intro n
        change (if p.1.val.1 = false ∧ p.2.val.1 = true then _ else true) = true
        rw [ite_eq_right h]
      rw [hfull]
      exact infinite_univ
  let liftCode (p : X × X) : infiniteSupport := ⟨code p, hinf p⟩
  refine ⟨gap ∘ liftCode, continuous_gap.comp (hc.subtype_mk _), ?_⟩
  rintro ⟨g, hg⟩
  apply hu
  refine ⟨g, ?_⟩
  rintro _ ⟨d, hd, rfl⟩
  obtain ⟨a, b, ha, hb, he⟩ := hrealize _ hd
  let p : X × X := (⟨(false, a), ha⟩, ⟨(true, b), hb⟩)
  have hp : liftCode p = d := by
    apply Subtype.ext
    simpa only [liftCode, code, gate, p, true_and, ite_true] using he
  exact hg _ ⟨p, congrArg gap hp⟩

/-- A space with a continuous unbounded image in Baire space is not Hurewicz. -/
theorem not_hurewicz_of_unbounded_image {Z : Type} [TopologicalSpace Z]
    (f : Z → ℕ → ℕ) (hf : Continuous f) (hu : IsUnbounded (range f)) :
    ¬ Hurewicz Z :=
  fun h ↦ hu (h.isEventuallyBounded_range hf)

/-- Realizing all target sums in one component of the square precludes Hurewicz selection. -/
theorem not_hurewicz_square_of_target_sums
    {X : Set (Bool × (ℕ → Bool))} {S : Set (ℕ → Bool)}
    (hu : IsUnbounded (gap '' (Subtype.val ⁻¹' S)))
    (havoid : ∀ a b, (false, a) ∈ X → (true, b) ∈ X →
      (fun n ↦ Bool.xor (a n) (b n)) ∈ infiniteSupport)
    (hrealize : ∀ d ∈ S, ∃ a b, (false, a) ∈ X ∧ (true, b) ∈ X ∧
      (fun n ↦ Bool.xor (a n) (b n)) = d) :
    ¬ Hurewicz (X × X) := by
  obtain ⟨f, hf, hfu⟩ := exists_unbounded_square_image hu havoid hrealize
  exact not_hurewicz_of_unbounded_image f hf hfu

end TopologyByExample.HurewiczSquare

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.HurewiczSquare.Fibers
section _Consolidated_003

/-!
# Selections on Menger families of measure spaces

Partition the rows into infinitely many sequences and apply Menger selection to the
parameters of large compact fiber sets. One term per row then covers almost every point
of every fiber.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter MeasureTheory Topology
open scoped ENNReal
namespace TopologyByExample.HurewiczSquare

open SelectionPrinciples

/-- A selection from rows that increase to the entire parameter space. -/
theorem menger_array {B : Type*} [TopologicalSpace B] (hB : Menger B)
    (V : ℕ → ℕ → Set B) (ho : ∀ n m, IsOpen (V n m)) (hm : ∀ n, Monotone (V n))
    (hc : ∀ n x, ∃ m, x ∈ V n m) : ∃ g : ℕ → ℕ, ∀ x, ∃ n, x ∈ V n (g n) := by
  classical
  by_cases hu : ∃ n m, V n m = univ
  · obtain ⟨n, m, h⟩ := hu
    exact ⟨fun _ ↦ m, fun x ↦ ⟨n, h ▸ mem_univ x⟩⟩
  have hrow (n : ℕ) : IsOpenCover (range (V n)) := by
    refine ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩
    · intro x
      obtain ⟨m, hx⟩ := hc n x
      exact ⟨_, mem_range_self m, hx⟩
    · rintro ⟨m, h⟩
      exact hu ⟨n, m, h⟩
    · rintro _ ⟨m, rfl⟩
      exact ho n m
  obtain ⟨F, hF, hcover⟩ := hB (fun n ↦ range (V n)) hrow
  let idx (n : ℕ) (s : Set B) := if h : s ∈ range (V n) then h.choose else 0
  refine ⟨fun n ↦ (F n).sup (idx n), fun x ↦ ?_⟩
  obtain ⟨s, hs, hx⟩ := hcover.covers x
  obtain ⟨n, hn⟩ := mem_iUnion.mp hs
  have h := hF n hn
  have heq : V n (idx n s) = s := by
    dsimp only [idx]
    rw [dite_eq_left h]
    exact h.choose_spec
  exact ⟨n, hm n (Finset.le_sup (f := idx n) hn) (show x ∈ V n (idx n s) from heq.symm ▸ hx)⟩

variable {B F : Type*} [TopologicalSpace B] [TopologicalSpace F]
  [T2Space F] [MeasurableSpace F] [OpensMeasurableSpace F]
  (μ : Measure F) [IsFiniteMeasure μ] [Measure.InnerRegularCompactLTTop μ]

/-- Menger parameters permit a row choice which is conull in every fiber. -/
theorem menger_fiber_selection (hB : Menger B) (U : ℕ → ℕ → Set (B × F))
    (ho : ∀ n m, IsOpen (U n m)) (hm : ∀ n, Monotone (U n))
    (h : ∀ n x, ∀ᵐ y ∂μ, ∃ m, (x, y) ∈ U n m) :
    ∃ g : ℕ → ℕ, ∀ x, ∀ᵐ y ∂μ, ∃ n, (x, y) ∈ U n (g n) := by
  classical
  let good (ε : ℝ≥0∞) (n m : ℕ) : Set B := {x | ∃ K : Set F, IsCompact K ∧ μ Kᶜ < ε ∧
    ∀ y ∈ K, (x, y) ∈ U n m}
  have hopen (ε n m) : IsOpen (good ε n m) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨K, hK, hμ, hsub⟩
    obtain ⟨V, W, hVo, _, hx, hW, hVW⟩ :=
      generalized_tube_lemma (isCompact_singleton (x := x)) hK (ho n m)
        (by rintro ⟨a, b⟩ ⟨ha, hb⟩; obtain rfl : a = x := ha; exact hsub b hb)
    exact Filter.mem_of_superset (hVo.mem_nhds (hx (mem_singleton x)))
      (fun a ha ↦ ⟨K, hK, hμ, fun b hb ↦ hVW ⟨ha, hW hb⟩⟩)
  have hmono (ε n) : Monotone (good ε n) := fun i j hij x ⟨K, hK, hμ, hsub⟩ ↦
    ⟨K, hK, hμ, fun y hy ↦ hm n hij (hsub y hy)⟩
  have hall (ε : ℝ≥0∞) (he : ε ≠ 0) (n : ℕ) (x : B) : ∃ m, x ∈ good ε n m := by
    let S (m : ℕ) : Set F := (fun y ↦ (x, y)) ⁻¹' U n m
    have hS (m : ℕ) : IsOpen (S m) := (ho n m).preimage (continuous_const.prodMk continuous_id)
    have hc : ⋃ m, S m =ᵐ[μ] univ := by
      filter_upwards [h n x] with y hy
      exact ⟨fun _ ↦ trivial, fun _ ↦ mem_iUnion.mpr hy⟩
    obtain ⟨K, hKsub, hK, hμ⟩ := (isOpen_iUnion hS).measurableSet.exists_isCompact_sdiff_lt
      (measure_ne_top μ _) he
    have hdiff : (⋃ m, S m) \ K =ᵐ[μ] Kᶜ := by
      filter_upwards [hc] with y hy
      change (y ∈ (⋃ m, S m) ∧ y ∉ K) ↔ (y ∉ K)
      have hy' : y ∈ ⋃ m, S m := hy.mpr trivial
      simp [hy']
    obtain ⟨m, hmK⟩ := hK.elim_directed_cover S hS hKsub
      (Monotone.directed_le (fun _ _ hij ↦ preimage_mono (hm n hij)))
    exact ⟨m, K, hK, (measure_congr hdiff) ▸ hμ, fun _ hy ↦ hmK hy⟩
  obtain ⟨δ, hpos, hsum⟩ :=
    ENNReal.exists_pos_sum_of_countable' (show (∞ : ℝ≥0∞) ≠ 0 by simp) ℕ
  choose f hf using fun k ↦ menger_array hB (fun i ↦ good (δ k) (Nat.pair k i))
    (fun i ↦ hopen _ _) (fun i ↦ hmono _ _) (fun i ↦ hall _ (hpos k).ne' _)
  let g (n : ℕ) := f n.unpair.1 n.unpair.2
  refine ⟨g, fun x ↦ ?_⟩
  choose i hi using fun k ↦ hf k x
  choose K _ hμ hK using hi
  have hfin := (tsum_le_tsum (fun k ↦ (hμ k).le)).trans_lt hsum
  have he := ae_eventually_notMem (μ := μ) (s := fun k ↦ (K k)ᶜ) hfin.ne
  filter_upwards [he] with y hy
  obtain ⟨k, hk⟩ := hy.exists
  refine ⟨Nat.pair k (i k), ?_⟩
  simpa [g] using hK k y (not_not.mp hk)

end TopologyByExample.HurewiczSquare

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.HurewiczSquare.SquareArrays
section _Consolidated_004

/-!
# Choosing from open covers of the square

If every admissible finite extension is covered in each row, five requirements on the
selected union can be met on separate blocks of rows. They account for independent
draws, repeated points, correlated draws, pairs with an old point, and old pairs.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter MeasureTheory Topology
namespace TopologyByExample.HurewiczSquare

open SelectionPrinciples

variable {Y : Type*} [TopologicalSpace Y]

/-- Increasing rows of open subsets of a square. -/
structure SquareArray (Y : Type*) [TopologicalSpace Y] where
  /-- The open entries, indexed first by row, then by column. -/
  U : ℕ → ℕ → Set (Y × Y)
  /-- Every entry is open. -/
  op : ∀ n m, IsOpen (U n m)
  /-- Each row increases with the column index. -/
  mono : ∀ n, Monotone (U n)

namespace SquareArray
variable (A : SquareArray Y)

/-- The union of the chosen entries, one per row. -/
def selected (g : ℕ → ℕ) : Set (Y × Y) := ⋃ n, A.U n (g n)

/-- Each selected pair and its reverse fit into one term of a row when both are covered. -/
theorem both_of_cover (n : ℕ) (a b : Y) (h : ∃ m, (a, b) ∈ A.U n m)
    (h' : ∃ m, (b, a) ∈ A.U n m) : ∃ m, Both (A.U n m) a b := by
  obtain ⟨i, hi⟩ := h
  obtain ⟨j, hj⟩ := h'
  exact ⟨max i j, A.mono n (le_max_left _ _) hi, A.mono n (le_max_right _ _) hj⟩

/-- Draws parameterized by a Menger space can be selected in all parameter fibers at once. -/
theorem select_map {B F : Type*} [TopologicalSpace B] [TopologicalSpace F] [T2Space F]
    [MeasurableSpace F] [OpensMeasurableSpace F]
    (μ : Measure F) [IsFiniteMeasure μ] [Measure.InnerRegularCompactLTTop μ]
    (hB : Menger B) (f : B × F → Y × Y) (hf : Continuous f) (r : ℕ → ℕ)
    (h : ∀ n b, ∀ᵐ z ∂μ, ∃ m, Both (A.U (r n) m) (f (b, z)).1 (f (b, z)).2) :
    ∃ g : ℕ → ℕ, ∀ b, ∀ᵐ z ∂μ,
      Both (⋃ n, A.U (r n) (g n)) (f (b, z)).1 (f (b, z)).2 := by
  let V (n m : ℕ) := (f ⁻¹' A.U (r n) m) ∩ ((Prod.swap ∘ f) ⁻¹' A.U (r n) m)
  have ho (n m) : IsOpen (V n m) :=
    ((A.op _ _).preimage hf).inter ((A.op _ _).preimage (continuous_swap.comp hf))
  have hm (n) : Monotone (V n) := fun _ _ hij ↦
    inter_subset_inter (preimage_mono (A.mono _ hij)) (preimage_mono (A.mono _ hij))
  obtain ⟨g, hg⟩ := menger_fiber_selection μ hB V ho hm h
  refine ⟨g, fun b ↦ ?_⟩
  filter_upwards [hg b] with z hz
  obtain ⟨n, h1, h2⟩ := hz
  exact ⟨mem_iUnion.mpr ⟨n, h1⟩, mem_iUnion.mpr ⟨n, h2⟩⟩

/-- Countably many monotone requirements on a selected union can use disjoint blocks of rows. -/
theorem select_many {ι : Type*} [Countable ι] (req : ι → Set (Y × Y) → Prop)
    (mono : ∀ i {S T}, S ⊆ T → req i S → req i T)
    (h : ∀ i (r : ℕ → ℕ), ∃ g : ℕ → ℕ, req i (⋃ n, A.U (r n) (g n))) :
    ∃ g : ℕ → ℕ, ∀ i, req i (A.selected g) := by
  classical
  cases isEmpty_or_nonempty ι with
  | inl _ => exact ⟨fun _ ↦ 0, isEmptyElim⟩
  | inr hi =>
    let := hi
    obtain ⟨e, he⟩ := exists_surjective_nat ι
    choose g hg using fun k ↦ h (e k) (Nat.pair k)
    let f (n : ℕ) := g n.unpair.1 n.unpair.2
    refine ⟨f, fun i ↦ ?_⟩
    obtain ⟨k, rfl⟩ := he i
    apply mono _ ?_ (hg k)
    apply iUnion_subset
    intro n p hp
    exact mem_iUnion.mpr ⟨Nat.pair k n, by simpa [f] using hp⟩

end SquareArray
end TopologyByExample.HurewiczSquare

open Set Filter MeasureTheory Topology
namespace TopologyByExample.HurewiczSquare

open SelectionPrinciples

variable {Y T F : Type*} [TopologicalSpace Y] [MeasurableSpace Y]
    [TopologicalSpace T] [TopologicalSpace F] [MeasurableSpace F]
    {μ : Measure Y} {ν : Measure F} {edge : T → F → Y × Y}
    {P W : Set Y} {rels : Set (Set (Y × Y))}

namespace SquareArray

/-- Every finite extension that is still possible is covered, including pairs with older points. -/
def Valid (A : SquareArray Y) (μ : Measure Y) (P W : Set Y)
    (rels : Set (Set (Y × Y))) : Prop :=
  ∀ Q : Set Y, Q.Finite → Admissible μ P W Q rels →
    ∀ a ∈ P ∪ Q, ∀ b ∈ P ∪ Q, ∀ n, ∃ m, (a, b) ∈ A.U n m

/-- An admissible pair and its reversal occur together in some entry of each increasing row. -/
theorem Valid.both {A : SquareArray Y} (v : A.Valid μ P W rels)
    {Q : Set Y} (hf : Q.Finite) (hq : Admissible μ P W Q rels)
    {a b : Y} (ha : a ∈ P ∪ Q) (hb : b ∈ P ∪ Q) (n : ℕ) :
    ∃ m, Both (A.U n m) a b :=
  A.both_of_cover n a b (v Q hf hq a ha b hb n) (v Q hf hq b hb a ha n)

/-- The five requirements to preserve upon retaining a selected union. -/
inductive Test where
  | independent | diagonal | graph | mixed | pinned
  deriving DecidableEq, Fintype

/-- The property of a relation required by one of the five tests. -/
def Test.holds (μ : Measure Y) (ν : Measure F) (edge : T → F → Y × Y) (P : Set Y)
    (i : Test) (R : Set (Y × Y)) : Prop :=
  match i with
  | .independent => ∀ᵐ z ∂μ.prod μ, Both R z.1 z.2
  | .diagonal => ∀ᵐ z ∂μ, Both R z z
  | .graph => ∀ t, ∀ᵐ z ∂ν, Both R (edge t z).1 (edge t z).2
  | .mixed => ∀ p ∈ P, FullAt μ R p
  | .pinned => ∀ a ∈ P, ∀ b ∈ P, Both R a b

omit [TopologicalSpace Y] [TopologicalSpace T] [TopologicalSpace F] in
/-- Enlarging a relation preserves every test. -/
theorem Test.holds_mono (i : Test) {A B : Set (Y × Y)} (h : A ⊆ B)
    (hs : i.holds μ ν edge P A) : i.holds μ ν edge P B := by
  have mono {a b : Y} (h1 : Both A a b) : Both B a b := ⟨h h1.1, h h1.2⟩
  cases i with
  | independent => exact hs.mono fun _ ↦ mono
  | diagonal => exact hs.mono fun _ ↦ mono
  | graph => exact fun t ↦ (hs t).mono fun _ ↦ mono
  | mixed => exact fun p hp ↦ (hs p hp).mono fun _ ↦ mono
  | pinned => exact fun a ha b hb ↦ mono (hs a ha b hb)

variable [T2Space Y] [SecondCountableTopology Y] [BorelSpace Y] [IsFiniteMeasure μ]
    [T2Space F] [OpensMeasurableSpace F] [IsFiniteMeasure ν]
    [Measure.InnerRegularCompactLTTop μ] [Measure.InnerRegularCompactLTTop (μ.prod μ)]
    [Measure.InnerRegularCompactLTTop ν]

/-- One choice from each row meets all five tests for a valid array. -/
theorem choose_valid (A : SquareArray Y) (v : A.Valid μ P W rels)
    (hP : P.Countable) (hW : W ∈ ae μ) (hR : rels.Countable)
    (hl : ∀ R ∈ rels, FullPairs μ ν edge R) (hc : ∀ R ∈ rels, Compatible μ P R)
    (hT : Menger T) (he : Continuous (Function.uncurry edge))
    (hfst : ∀ t, Tendsto (fun z ↦ (edge t z).1) (ae ν) (ae μ))
    (hsnd : ∀ t, Tendsto (fun z ↦ (edge t z).2) (ae ν) (ae μ)) :
    ∃ g, FullPairs μ ν edge (A.selected g) ∧ Compatible μ P (A.selected g) := by
  classical
  let : Countable P := hP.to_subtype
  have hs := ae_admissible_singleton hP hW hR hl hc
  have h2 {a b : Y} (h : Admissible μ P W {a, b} rels) (n : ℕ) :
      ∃ m, Both (A.U n m) a b :=
    v.both ((finite_singleton _).insert _) h
      (Or.inr (mem_insert _ _)) (Or.inr (mem_insert_of_mem _ (mem_singleton _))) n
  have h1 {a : Y} (h : Admissible μ P W {a} rels) (n : ℕ) :
      ∃ m, Both (A.U n m) a a :=
    v.both (finite_singleton _) h (Or.inr (mem_singleton _)) (Or.inr (mem_singleton _)) n
  have hempty : Admissible μ P W ∅ rels := ⟨empty_subset _, by simpa using hc⟩
  have step (i : Test) (r : ℕ → ℕ) :
      ∃ g : ℕ → ℕ, i.holds μ ν edge P (⋃ n, A.U (r n) (g n)) := by
    cases i with
    | independent =>
      have hpair := ae_admissible_pair hs Measure.quasiMeasurePreserving_fst.tendsto_ae
        Measure.quasiMeasurePreserving_snd.tendsto_ae hR (fun R hr ↦ (hl R hr).independent)
      obtain ⟨g, hg⟩ := A.select_map (μ.prod μ) (menger_of_countable (X := Unit))
        (fun z : Unit × (Y × Y) ↦ z.2) continuous_snd r (fun n _ ↦
          hpair.mono fun _ hy ↦ h2 hy (r n))
      exact ⟨g, hg ()⟩
    | diagonal =>
      obtain ⟨g, hg⟩ := A.select_map μ (menger_of_countable (X := Unit))
        (fun z : Unit × Y ↦ (z.2, z.2)) (continuous_snd.prodMk continuous_snd) r
        (fun n _ ↦ hs.mono fun _ hy ↦ h1 hy (r n))
      exact ⟨g, hg ()⟩
    | graph =>
      apply A.select_map ν hT (Function.uncurry edge) he r
      intro n t
      have ht := ae_admissible_pair hs (hfst t) (hsnd t) hR (fun R hr ↦ (hl R hr).graph t)
      exact ht.mono fun _ hy ↦ h2 hy (r n)
    | mixed =>
      obtain ⟨g, hg⟩ := A.select_map μ (menger_of_countable (X := P))
        (fun z : P × Y ↦ (z.1.val, z.2))
        ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd) r
        (fun n p ↦ hs.mono fun z hz ↦
          v.both (finite_singleton z) hz (Or.inl p.property) (Or.inr (mem_singleton z)) (r n))
      exact ⟨g, fun p hp ↦ hg ⟨p, hp⟩⟩
    | pinned =>
      let f (p : P × P) : Y × Y := (p.1.val, p.2.val)
      have hf : Continuous f :=
        (continuous_subtypeVal.comp continuous_fst).prodMk
          (continuous_subtypeVal.comp continuous_snd)
      let V (n m : ℕ) := (f ⁻¹' A.U (r n) m) ∩ ((Prod.swap ∘ f) ⁻¹' A.U (r n) m)
      obtain ⟨g, hg⟩ := menger_array (menger_of_countable (X := P × P)) V
        (fun n m ↦ ((A.op _ _).preimage hf).inter ((A.op _ _).preimage (continuous_swap.comp hf)))
        (fun n _ _ hij ↦ inter_subset_inter (preimage_mono (A.mono _ hij))
          (preimage_mono (A.mono _ hij)))
        (fun n p ↦ v.both finite_empty hempty (Or.inl p.1.property) (Or.inl p.2.property) (r n))
      refine ⟨g, fun a ha b hb ↦ ?_⟩
      obtain ⟨n, h1, h2⟩ := hg (⟨a, ha⟩, ⟨b, hb⟩)
      exact ⟨mem_iUnion.mpr ⟨n, h1⟩, mem_iUnion.mpr ⟨n, h2⟩⟩
  obtain ⟨g, hg⟩ := A.select_many (fun i ↦ Test.holds μ ν edge P i)
    (fun i _ _ h ↦ i.holds_mono h) step
  exact ⟨g, ⟨hg .independent, hg .diagonal, hg .graph⟩, ⟨hg .pinned, hg .mixed⟩⟩

end SquareArray
end TopologyByExample.HurewiczSquare

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.HurewiczSquare.Recursion
section _Consolidated_005

/-!
# A transfinite construction of a Menger square

Every countable stage realizes a prescribed correlated pair. A finite extension can
rule out an array as a cover of the final square. In the other case we choose one entry
per row and retain their union as a constraint on all future pairs.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter MeasureTheory Topology
namespace TopologyByExample.HurewiczSquare

open SelectionPrinciples

variable {Y T F : Type*} [TopologicalSpace Y] [MeasurableSpace Y]
    [TopologicalSpace T] [TopologicalSpace F] [MeasurableSpace F]
    {μ : Measure Y} {ν : Measure F} {edge : T → F → Y × Y}
    {P W : Set Y} {rels : Set (Set (Y × Y))}

/-- Finite points and one new constraint supplied by a countable stage. -/
structure SquareStage (μ : Measure Y) (ν : Measure F) (edge : T → F → Y × Y) where
  /-- The points chosen at this stage. -/
  take : Set Y
  /-- Only finitely many points are chosen at this stage. -/
  finite_take : take.Finite
  /-- The new constraint on subsequent pairs. -/
  relation : Set (Y × Y)
  /-- The new constraint satisfies the three distributional tests. -/
  large : FullPairs μ ν edge relation

/-- A certificate for one stage of the construction. -/
structure CorrectStage (A : SquareArray Y) (t : T) (P W : Set Y)
    (rels : Set (Set (Y × Y))) (s : SquareStage μ ν edge) : Prop where
  /-- The new points avoid all current marginal exclusions. -/
  allowed : s.take ⊆ W
  /-- The chosen points include an edge with the requested parameter. -/
  realizes : ∃ z, (edge t z).1 ∈ s.take ∧ (edge t z).2 ∈ s.take
  /-- The enlarged point set satisfies all earlier constraints. -/
  old : ∀ R ∈ rels, Compatible μ (P ∪ s.take) R
  /-- The enlarged point set satisfies the new constraint. -/
  fresh : Compatible μ (P ∪ s.take) s.relation
  /-- Either a row misses an actual pair or the new constraint is a selected union. -/
  decides : (∃ a ∈ P ∪ s.take, ∃ b ∈ P ∪ s.take, ∃ n, ∀ m, (a, b) ∉ A.U n m) ∨
    ∃ g, s.relation = A.selected g

variable [T2Space Y] [SecondCountableTopology Y] [BorelSpace Y] [IsFiniteMeasure μ]
    [T2Space F] [OpensMeasurableSpace F] [IsFiniteMeasure ν] [NeZero ν]
    [Measure.InnerRegularCompactLTTop μ] [Measure.InnerRegularCompactLTTop (μ.prod μ)]
    [Measure.InnerRegularCompactLTTop ν]

/-- One stage realizes its target and either witnesses row failure or retains a selected union. -/
theorem exists_correct_stage (A : SquareArray Y) (t : T) (hP : P.Countable)
    (hW : W ∈ ae μ) (hR : rels.Countable)
    (hl : ∀ R ∈ rels, FullPairs μ ν edge R) (hc : ∀ R ∈ rels, Compatible μ P R)
    (hT : Menger T) (he : Continuous (Function.uncurry edge))
    (hfst : ∀ t, Tendsto (fun z ↦ (edge t z).1) (ae ν) (ae μ))
    (hsnd : ∀ t, Tendsto (fun z ↦ (edge t z).2) (ae ν) (ae μ)) :
    ∃ s : SquareStage μ ν edge, CorrectStage A t P W rels s := by
  classical
  have hs := ae_admissible_singleton hP hW hR hl hc
  obtain ⟨z, hz⟩ := (ae_admissible_pair hs (hfst t) (hsnd t) hR
    (fun R hr ↦ (hl R hr).graph t)).exists
  let E : Set Y := {(edge t z).1, (edge t z).2}
  have hE : E.Finite := (finite_singleton _).insert _
  have h₁ : (edge t z).1 ∈ E := mem_insert _ _
  have h₂ : (edge t z).2 ∈ E := mem_insert_of_mem _ (mem_singleton _)
  by_cases hv : A.Valid μ (P ∪ E) W rels
  · obtain ⟨g, hg, hold⟩ := A.choose_valid hv (hP.union hE.countable) hW hR hl hz.2 hT he hfst hsnd
    exact ⟨⟨E, hE, A.selected g, hg⟩, hz.1, ⟨z, h₁, h₂⟩, hz.2, hold, Or.inr ⟨g, rfl⟩⟩
  · unfold SquareArray.Valid at hv
    push Not at hv
    obtain ⟨Q, hQ, hq, a, ha, b, hb, n, hn⟩ := hv
    have heq : P ∪ (E ∪ Q) = (P ∪ E) ∪ Q := union_assoc .. |>.symm
    have hg : FullPairs μ ν edge univ :=
      ⟨Eventually.of_forall (fun _ ↦ ⟨trivial, trivial⟩),
       Eventually.of_forall (fun _ ↦ ⟨trivial, trivial⟩),
       fun _ ↦ Eventually.of_forall (fun _ ↦ ⟨trivial, trivial⟩)⟩
    exact ⟨⟨E ∪ Q, hE.union hQ, univ, hg⟩, union_subset hz.1 hq.1,
      ⟨z, Or.inl h₁, Or.inl h₂⟩, heq ▸ hq.2,
      ⟨fun _ _ _ _ ↦ ⟨trivial, trivial⟩,
       fun _ _ ↦ Eventually.of_forall fun _ ↦ ⟨trivial, trivial⟩⟩,
      Or.inl ⟨a, heq.symm ▸ ha, b, heq.symm ▸ hb, n, hn⟩⟩

end TopologyByExample.HurewiczSquare

open Set Filter MeasureTheory Topology
namespace TopologyByExample.HurewiczSquare

open SelectionPrinciples

variable {Y T F : Type*} [TopologicalSpace Y] [MeasurableSpace Y]
    [TopologicalSpace T] [TopologicalSpace F] [MeasurableSpace F]
    {μ : Measure Y} {ν : Measure F} {edge : T → F → Y × Y}

private def past {a : OmegaOne} (s : ∀ b, b < a → SquareStage μ ν edge) : Set Y :=
  ⋃ i : Iio a, (s i i.property).take

private def seen (base : Set (Y × Y)) {a : OmegaOne}
    (s : ∀ b, b < a → SquareStage μ ν edge) : Set (Set (Y × Y)) :=
  insert base (range (fun i : Iio a ↦ (s i i.property).relation))

omit [TopologicalSpace Y] [TopologicalSpace T] [TopologicalSpace F] in
private theorem past_countable {a : OmegaOne} (s : ∀ b, b < a → SquareStage μ ν edge) :
    (past s).Countable := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact countable_iUnion fun i ↦ (s i i.property).finite_take.countable

variable [T2Space Y] [SecondCountableTopology Y] [BorelSpace Y] [IsFiniteMeasure μ]
    [T2Space F] [OpensMeasurableSpace F] [IsFiniteMeasure ν] [NeZero ν]
    [Measure.InnerRegularCompactLTTop μ] [Measure.InnerRegularCompactLTTop (μ.prod μ)]
    [Measure.InnerRegularCompactLTTop ν]

/-- Process all arrays, parametrized edges, and null exclusions through the countable ordinals. -/
theorem build_square (A : OmegaOne → SquareArray Y) (t : OmegaOne → T)
    (N : OmegaOne → Set Y) (hN : ∀ a, μ (N a) = 0)
    (base : Set (Y × Y)) (hlbase : FullPairs μ ν edge base)
    (hT : Menger T) (he : Continuous (Function.uncurry edge))
    (hfst : ∀ d, Tendsto (fun z ↦ (edge d z).1) (ae ν) (ae μ))
    (hsnd : ∀ d, Tendsto (fun z ↦ (edge d z).2) (ae ν) (ae μ)) :
    ∃ X : Set Y, (∀ a, (X ∩ N a).Countable) ∧
      (∀ a, ∃ z, (edge (t a) z).1 ∈ X ∧ (edge (t a) z).2 ∈ X) ∧
      (∀ p ∈ X, ∀ q ∈ X, (p, q) ∈ base) ∧
      ∀ a, (∀ p ∈ X, ∀ q ∈ X, ∀ n, ∃ m, (p, q) ∈ (A a).U n m) →
        ∃ g, ∀ p ∈ X, ∀ q ∈ X, (p, q) ∈ (A a).selected g := by
  classical
  let W (a : OmegaOne) : Set Y := {y | ∀ b ≤ a, y ∉ N b}
  have hw (a : OmegaOne) : W a ∈ ae μ := by
    change ∀ᵐ y ∂μ, ∀ b ∈ Iic a, y ∉ N b
    apply (ae_ball_iff ?_).mpr
    · exact fun b _ ↦ ae_iff.mpr (by simpa using hN b)
    · exact (OmegaOne.countable_Iio (Order.succ a)).mono
        (fun _ h ↦ lt_of_le_of_lt h (Order.lt_succ a))
  let step (a : OmegaOne) (s : ∀ b, b < a → SquareStage μ ν edge) : SquareStage μ ν edge := by
    let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    by_cases hc : ∀ R ∈ seen base s, Compatible μ (past s) R
    · have hr : (seen base s).Countable := (countable_range _).insert _
      have hl : ∀ R ∈ seen base s, FullPairs μ ν edge R := by
        rintro R (h|⟨i, rfl⟩)
        · exact h ▸ hlbase
        · exact (s i i.property).large
      exact (exists_correct_stage (A a) (t a) (past_countable s) (hw a) hr hl hc
        hT he hfst hsnd).choose
    · exact ⟨∅, finite_empty, base, hlbase⟩
  let s : OmegaOne → SquareStage μ ν edge := wellFounded_lt.fix step
  let P (a : OmegaOne) := past (a := a) (fun b _ ↦ s b)
  let H (a : OmegaOne) := seen base (a := a) (fun b _ ↦ s b)
  let G (a : OmegaOne) := CorrectStage (A a) (t a) (P a) (W a) (H a) (s a)
  have inc {i k : OmegaOne} (h : i ≤ k) : (s i).take ⊆ P k ∪ (s k).take := by
    rcases h.lt_or_eq with h|rfl
    · exact fun _ hx ↦ Or.inl (mem_iUnion.mpr ⟨⟨i, h⟩, hx⟩)
    · exact subset_union_right
  have know {i k : OmegaOne} (h : i ≤ k) (hk : G k) :
      Compatible μ (P k ∪ (s k).take) (s i).relation := by
    rcases h.lt_or_eq with h|rfl
    · exact hk.old _ (Or.inr ⟨⟨i, h⟩, rfl⟩)
    · exact hk.fresh
  have good (a : OmegaOne) : G a := by
    refine wellFounded_lt.induction (C := G) a fun a ih ↦ ?_
    have previous (R) (hr : R ∈ H a) (b c : Iio a) :
        ∃ k : Iio a, b.val ≤ k.val ∧ c.val ≤ k.val ∧
          Compatible μ (P k ∪ (s k).take) R := by
      rcases hr with hr|⟨i, hi⟩
      · let k : Iio a := ⟨max b.val c.val,
          max_lt (show b.val < a from b.property) (show c.val < a from c.property)⟩
        exact ⟨k, le_max_left .., le_max_right ..,
          (ih k k.property).old R (Or.inl hr)⟩
      · let k : Iio a := ⟨max i.val (max b.val c.val),
          max_lt (show i.val < a from i.property)
            (max_lt (show b.val < a from b.property) (show c.val < a from c.property))⟩
        exact ⟨k, (le_max_left ..).trans (le_max_right ..),
          (le_max_right ..).trans (le_max_right ..),
          hi ▸ know (le_max_left ..) (ih k k.property)⟩
    have hc : ∀ R ∈ H a, Compatible μ (P a) R := by
      intro R hr
      constructor
      · intro x hx y hy
        obtain ⟨b, hb⟩ := mem_iUnion.mp hx
        obtain ⟨c, hc⟩ := mem_iUnion.mp hy
        obtain ⟨k, hbk, hck, hk⟩ := previous R hr b c
        exact hk.pair_mem x (inc hbk hb) y (inc hck hc)
      · intro x hx
        obtain ⟨b, hb⟩ := mem_iUnion.mp hx
        obtain ⟨k, hbk, _, hk⟩ := previous R hr b b
        exact hk.full x (inc hbk hb)
    have heq : s a = step a (fun b _ ↦ s b) := wellFounded_lt.fix_eq _ _
    change CorrectStage _ _ _ _ _ _
    rw [heq]
    dsimp only [step]
    rw [dite_eq_left hc]
    exact Classical.choose_spec _
  let X := ⋃ a, (s a).take
  have htake (a : OmegaOne) : (s a).take ⊆ X := subset_iUnion (fun b ↦ (s b).take) a
  have hp (a : OmegaOne) : P a ∪ (s a).take ⊆ X :=
    union_subset (iUnion_subset (fun i : Iio a ↦ htake i)) (htake a)
  refine ⟨X, ?_, ?_, ?_, ?_⟩
  · intro a
    apply (past_countable (a := a) (fun b _ ↦ s b)).mono
    rintro y ⟨hy, hyN⟩
    obtain ⟨b, hb⟩ := mem_iUnion.mp hy
    rcases lt_or_ge b a with h|h
    · exact mem_iUnion.mpr ⟨⟨b, h⟩, hb⟩
    · exact False.elim ((good b).allowed hb a h hyN)
  · intro a
    obtain ⟨z, hl, hr⟩ := (good a).realizes
    exact ⟨z, htake a hl, htake a hr⟩
  · intro x hx y hy
    obtain ⟨b, hb⟩ := mem_iUnion.mp hx
    obtain ⟨c, hc⟩ := mem_iUnion.mp hy
    let k := max b c
    exact (((good k).old base (Or.inl rfl)).pair_mem x (inc (le_max_left ..) hb)
      y (inc (le_max_right ..) hc)).1
  · intro a hcover
    have nogap : ¬ ∃ x ∈ P a ∪ (s a).take, ∃ y ∈ P a ∪ (s a).take,
        ∃ n, ∀ m, (x, y) ∉ (A a).U n m := by
      rintro ⟨x, hx, y, hy, n, hn⟩
      obtain ⟨m, hm⟩ := hcover x (hp a hx) y (hp a hy) n
      exact hn m hm
    obtain ⟨g, hg⟩ := (good a).decides.resolve_left nogap
    refine ⟨g, fun x hx y hy ↦ ?_⟩
    obtain ⟨b, hb⟩ := mem_iUnion.mp hx
    obtain ⟨c, hc⟩ := mem_iUnion.mp hy
    let k := max a (max b c)
    rw [← hg]
    exact ((know (le_max_left ..) (good k)).pair_mem x
      (inc ((le_max_left ..).trans (le_max_right ..)) hb) y
      (inc ((le_max_right ..).trans (le_max_right ..)) hc)).1

end TopologyByExample.HurewiczSquare

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.HurewiczSquare.Haar
section _Consolidated_006

/-!
# Correlated pairs in the Cantor group

Haar measure is invariant under translations and vanishes on countable sets.
Two tagged copies give the marginal measure. Translation by a prescribed infinite-
support sequence realizes an allowed opposite-tag pair almost surely.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set MeasureTheory Filter Topology Function
open TopologyByExample.ScaleSets
namespace TopologyByExample.HurewiczSquare

/-- The space of binary sequences with the product topology. -/
abbrev BinarySeq := ℕ → Bool
/-- Two disjoint clopen copies of Cantor space. -/
abbrev TaggedSeq := Bool × BinarySeq

/-- The coupled draw realizes a prescribed XOR. -/
def drawPair (S : Set BinarySeq) (d : S) (z : BinarySeq) : TaggedSeq × TaggedSeq :=
  ((false, z), (true, fun n ↦ Bool.xor (z n) (d.val n)))

/-- Opposite tagged points must have infinitely supported XOR. -/
def allowedPairs : Set (TaggedSeq × TaggedSeq) :=
  {z | z.1.1 = z.2.1 ∨ (fun n ↦ Bool.xor (z.1.2 n) (z.2.2 n)) ∈ infiniteSupport}

/-- The Boolean ring structure realizes addition as exclusive or. -/
local instance binaryRing : NonUnitalCommRing Bool :=
  GeneralizedBooleanAlgebra.toNonUnitalCommRing
local instance : IsTopologicalAddGroup Bool :=
  { continuous_add := continuous_of_discreteTopology,
    continuous_neg := continuous_of_discreteTopology }

private theorem xor_eq_add (a b : Bool) : Bool.xor a b = a + b := by
  cases a <;> cases b <;> rfl

private theorem xor_seq (a b : BinarySeq) : (fun n ↦ Bool.xor (a n) (b n)) = a + b := by
  funext n
  change Bool.xor (a n) (b n) = a n + b n
  exact xor_eq_add _ _

private theorem coin_noAtoms : NullSingletonClass (Measure.addHaar : Measure BinarySeq) := by
  let : (𝓝[≠] (0 : BinarySeq)).NeBot := by
    refine ⟨fun h ↦ ?_⟩
    let : DiscreteTopology BinarySeq :=
      discreteTopology_iff_isOpen_singleton_zero.mpr ((isOpen_singleton_iff_punctured_nhds _).mpr h)
    exact Infinite.not_finite (finite_of_compact_of_discrete (X := BinarySeq))
  infer_instance

/-- Haar measure on the Cantor group and the sum of its copies on the two tags satisfy
the sampling tests for all targets with infinite support. -/
theorem exists_sampling_laws (S : Set BinarySeq) (hS : S ⊆ infiniteSupport) :
    ∃ (μ : Measure TaggedSeq) (ν : Measure BinarySeq), IsFiniteMeasure μ ∧
      IsFiniteMeasure ν ∧ NeZero ν ∧ FullPairs μ ν (drawPair S) allowedPairs ∧
      (∀ d, Tendsto (fun z ↦ (drawPair S d z).1) (ae ν) (ae μ)) ∧
      (∀ d, Tendsto (fun z ↦ (drawPair S d z).2) (ae ν) (ae μ)) := by
  let ν : Measure BinarySeq := Measure.addHaar
  let : NullSingletonClass ν := coin_noAtoms
  let tag (j : Bool) (z : BinarySeq) : TaggedSeq := (j, z)
  have htag (j) : Measurable (tag j) := measurable_const.prodMk measurable_id
  let μ := ν.map (tag false) + ν.map (tag true)
  have htag₀ : Tendsto (tag false) (ae ν) (ae μ) :=
    (ν.tendsto_ae_map (htag false).aemeasurable).mono_right (ae_mono (Measure.le_add_right le_rfl))
  have htag₁ : Tendsto (tag true) (ae ν) (ae μ) :=
    (ν.tendsto_ae_map (htag true).aemeasurable).mono_right (ae_mono (Measure.le_add_left le_rfl))
  have hshift (a : BinarySeq) : Tendsto (fun b : BinarySeq ↦ b + a) (ae ν) (ae ν) :=
    (measurePreserving_add_right ν a).quasiMeasurePreserving.tendsto_ae
  have hinf : ∀ᵐ z ∂ν, z ∈ infiniteSupport := countable_finiteSupport.ae_notMem _
  have hm : MeasurableSet infiniteSupport := countable_finiteSupport.measurableSet.compl
  have hsection (a : TaggedSeq) : ∀ᵐ b ∂μ, b.2 + a.2 ∈ infiniteSupport := by
    apply ae_add_measure_iff.mpr
    have aux (j) : ∀ᵐ b ∂(ν.map (tag j)), b.2 + a.2 ∈ infiniteSupport :=
      (ae_map_iff (htag j).aemeasurable (hm.preimage (measurable_snd.add_const _))).2
        ((hshift a.2).eventually hinf)
    exact ⟨aux false, aux true⟩
  have hp : ∀ᵐ p ∂μ.prod μ, p.2.2 + p.1.2 ∈ infiniteSupport := by
    apply (Measure.ae_prod_iff_ae_ae (hm.preimage
      ((measurable_snd.comp measurable_snd).add (measurable_snd.comp measurable_fst)))).2
    exact Eventually.of_forall hsection
  refine ⟨μ, ν, inferInstance, inferInstance, inferInstance, ⟨?_, ?_, ?_⟩,
    fun _ ↦ htag₀, ?_⟩
  · filter_upwards [hp] with p h
    have hs : p.1.2 + p.2.2 ∈ infiniteSupport := add_comm p.1.2 p.2.2 ▸ h
    exact ⟨Or.inr (by simpa only [xor_seq] using hs), Or.inr (by simpa only [xor_seq] using h)⟩
  · exact Eventually.of_forall (fun _ ↦ ⟨Or.inl rfl, Or.inl rfl⟩)
  · intro d
    apply Eventually.of_forall
    intro z
    have h₁ : (fun n ↦ Bool.xor (z n) (Bool.xor (z n) (d.val n))) = d.val := by
      funext n
      simp
    have h₂ : (fun n ↦ Bool.xor (Bool.xor (z n) (d.val n)) (z n)) = d.val := by
      funext n
      cases z n <;> cases d.val n <;> rfl
    exact ⟨Or.inr (h₁ ▸ hS d.property), Or.inr (h₂ ▸ hS d.property)⟩
  · intro d
    have he : (fun z ↦ (drawPair S d z).2) = (tag true ∘ fun b ↦ b + d.val) := by
      funext z
      exact Prod.ext rfl (xor_seq z d.val)
    rw [he]
    exact htag₁.comp (hshift d.val)

end TopologyByExample.HurewiczSquare

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.HurewiczSquare.Covers
section _Consolidated_007

/-!
# Countable tasks and the covering properties of the resulting set

Under CH the countable ordinals enumerate null Borel sets, open arrays, and targets.
Meeting each null set countably bounds all continuous Baire-space images of the factor.
The array selections yield Menger selections for arbitrary open covers of its square.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function Cardinal MeasureTheory
open scoped Cardinal

namespace TopologyByExample.HurewiczSquare.Tasks

/-- Under CH every nonempty type of size at most continuum is covered by countable ordinals. -/
theorem enumerate_of_le {A : Type} [Nonempty A] (hCH : continuum.{0} = aleph 1)
    (hA : #A ≤ 𝔠) : ∃ e : OmegaOne → A, Surjective e := by
  have h : #A ≤ #OmegaOne := by rwa [OrdinalCardinalities.omegaOne, ← hCH]
  obtain ⟨j⟩ := h
  exact ⟨invFun j, (leftInverse_invFun j.injective).surjective⟩

/-- The Borel null sets in a countably generated measurable space can be enumerated under CH. -/
theorem enumerate_null {Y : Type} [m : MeasurableSpace Y] [MeasurableSpace.CountablyGenerated Y]
    (μ : Measure Y) (hCH : continuum.{0} = aleph 1) :
    ∃ N : OmegaOne → Set Y, (∀ a, MeasurableSet (N a) ∧ μ (N a) = 0) ∧
      ∀ B : Set Y, MeasurableSet B → μ B = 0 → ∃ a, N a = B := by
  let Borel := {s : Set Y | MeasurableSet s}
  let Null := {s : Set Y | MeasurableSet s ∧ μ s = 0}
  have : Nonempty Null := ⟨⟨∅, MeasurableSet.empty, measure_empty⟩⟩
  have hb : #Borel ≤ 𝔠 := by
    obtain ⟨g, hc, heq⟩ := MeasurableSpace.CountablyGenerated.isCountablyGenerated (α := Y)
    change #{s : Set Y | @MeasurableSet Y m s} ≤ 𝔠
    rw [heq]
    exact MeasurableSpace.cardinal_measurableSet_le_continuum
      (hc.le_aleph0.trans aleph0_lt_continuum.le)
  obtain ⟨e, he⟩ := enumerate_of_le (A := Null) hCH
    ((mk_le_mk_of_subset (show Null ⊆ Borel from fun _ hz ↦ hz.1)).trans hb)
  refine ⟨fun a ↦ (e a).val, fun a ↦ (e a).property, fun s hs hn ↦ ?_⟩
  obtain ⟨a, ha⟩ := he ⟨s, hs, hn⟩
  exact ⟨a, congrArg Subtype.val ha⟩

end TopologyByExample.HurewiczSquare.Tasks

open Set Filter MeasureTheory Topology
open scoped ENNReal
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.HurewiczSquare.Unary

/-- Meeting each measurable null set countably bounds every continuous Baire-space image. -/
theorem bounded_images {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y]
    [OpensMeasurableSpace Y] (μ : Measure Y) [IsFiniteMeasure μ] {X : Set Y}
    (hn : ∀ N : Set Y, MeasurableSet N → μ N = 0 → (X ∩ N).Countable)
    (f : X → ℕ → ℕ) (hf : Continuous f) : IsEventuallyBounded (range f) := by
  classical
  have ho (n m : ℕ) : IsOpen {x : X | f x n ≤ m} :=
    (isOpen_discrete (Iic m)).preimage ((continuous_apply n).comp hf)
  choose W hW heq using fun n m ↦ isOpen_induced_iff.mp (ho n m)
  let U (n m : ℕ) := ⋃ k ∈ Finset.range (m+1), W n k
  have hU n m : IsOpen (U n m) := isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hW n k
  have hmono n : Monotone (U n) := by
    intro i j hij z hz
    obtain ⟨k, hk, he⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr ((Finset.mem_range.mp hk).trans_le
      (Nat.succ_le_succ hij)), he⟩
  have agrees (x : X) n m : x.val ∈ U n m ↔ f x n ≤ m := by
    constructor
    · intro h
      obtain ⟨k, hk, hx⟩ := mem_iUnion₂.mp h
      exact ((Set.ext_iff.mp (heq n k) x).mp hx).trans (Nat.le_of_lt_succ (Finset.mem_range.mp hk))
    · intro h
      exact mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr (Nat.lt_succ_self m),
        (Set.ext_iff.mp (heq n m) x).mpr h⟩
  let B := ⋂ n, ⋃ m, U n m
  have hB : MeasurableSet B := MeasurableSet.iInter fun n ↦ (isOpen_iUnion (hU n)).measurableSet
  have inc (x : X) : x.val ∈ B := mem_iInter.mpr fun n ↦
    mem_iUnion.mpr ⟨f x n, (agrees x _ _).mpr le_rfl⟩
  obtain ⟨δ, hpos, hsum⟩ := ENNReal.exists_pos_sum_of_countable' (show (∞ : ℝ≥0∞) ≠ 0 by simp) ℕ
  have small (n : ℕ) : ∃ m, μ (B \ U n m) < δ n := by
    have hem : (⋂ m, B \ U n m) = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro x hx
      have hz := mem_iInter.mp hx
      obtain ⟨m, hm⟩ := mem_iUnion.mp (mem_iInter.mp (hz 0).1 n)
      exact (hz m).2 hm
    have lim := tendsto_measure_iInter_atTop (μ := μ)
      (fun m ↦ (hB.diff (hU n m).measurableSet).nullMeasurableSet)
      (show Antitone fun m ↦ B \ U n m from fun i j hij ↦ sdiff_subset_sdiff_right (hmono n hij))
      ⟨0, measure_ne_top _ _⟩
    rw [hem, measure_empty] at lim
    exact (lim.eventually (gt_mem_nhds (hpos n))).exists
  choose g hg using small
  let bad := {y | ¬ ∀ᶠ n in atTop, y ∉ B \ U n (g n)}
  have hbad : μ bad = 0 := ae_iff.mp (ae_eventually_notMem
    ((tsum_le_tsum fun n ↦ (hg n).le).trans_lt hsum).ne)
  let N := toMeasurable μ bad
  have exc := hn N (measurableSet_toMeasurable _ _) ((measure_toMeasurable bad).trans hbad)
  have hpre : (Subtype.val ⁻¹' N : Set X).Countable := by
    apply (exc.preimage Subtype.val_injective).mono
    intro z hz
    exact ⟨z.property, hz⟩
  obtain ⟨b, hb⟩ := isEventuallyBounded_of_countable (hpre.image f)
  refine ⟨fun n ↦ max (g n) (b n), ?_⟩
  rintro _ ⟨x, rfl⟩
  by_cases hx : x.val ∈ N
  · filter_upwards [hb (f x) ⟨x, hx, rfl⟩] with n h using h.trans (le_max_right _ _)
  · have hgood : ∀ᶠ n in atTop, x.val ∉ B \ U n (g n) :=
      not_not.mp (fun h ↦ hx (subset_toMeasurable μ bad h))
    filter_upwards [hgood] with n h using
      ((agrees x _ _).mp (not_not.mp (fun hh ↦ h ⟨inc x, hh⟩))).trans (le_max_left _ _)

end TopologyByExample.HurewiczSquare.Unary

open Set Topology TopologicalSpace
open TopologyByExample.SelectionPrinciples
namespace TopologyByExample.HurewiczSquare

/-- Ambient array selections on the square give Menger selections for relative covers. -/
theorem square_menger_of_arrays {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]
    (X : Set Y) (h : ∀ A : SquareArray Y,
      (∀ a ∈ X, ∀ b ∈ X, ∀ n, ∃ m, (a, b) ∈ A.U n m) →
        ∃ g, ∀ a ∈ X, ∀ b ∈ X, (a, b) ∈ A.selected g) :
    Menger (X × X) := by
  classical
  intro C hC
  have hc (n : ℕ) : IsOpenCover (C n) := hC n
  have choose_row (n : ℕ) : ∃ V : ℕ → C n, ∀ x : X × X, ∃ k, x ∈ (V k).val := by
    have : Nonempty (C n) := (hc n).nonempty.to_subtype
    obtain ⟨V, hV⟩ := isLindelof_univ.indexed_countable_subcover
      (fun c : C n ↦ c.val) (fun c ↦ (hc n).isOpen _ c.property)
      (fun x _ ↦ by
        obtain ⟨v, hv, hx⟩ := (hc n).covers x
        exact mem_iUnion.mpr ⟨⟨v, hv⟩, hx⟩)
    exact ⟨V, fun x ↦ mem_iUnion.mp (hV (mem_univ x))⟩
  choose V hv using choose_row
  let e (z : X × X) : Y × Y := (z.1.val, z.2.val)
  have he : IsInducing e := IsInducing.subtypeVal.prodMap IsInducing.subtypeVal
  choose W ho hw using fun n k ↦ he.isOpen_iff.mp ((hc n).isOpen _ (V n k).property)
  let A : SquareArray Y := {
    U := fun n m ↦ ⋃ k ∈ Finset.range (m + 1), W n k
    op := fun n m ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ ho n k
    mono := fun n i j hij z hz ↦ by
      obtain ⟨k, hk, hz⟩ := mem_iUnion₂.mp hz
      exact mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr ((Finset.mem_range.mp hk).trans_le
        (Nat.succ_le_succ hij)), hz⟩ }
  obtain ⟨g, hg⟩ := h A (fun a ha b hb n ↦ by
    let z : X × X := (⟨a, ha⟩, ⟨b, hb⟩)
    obtain ⟨k, hk⟩ := hv n z
    refine ⟨k, mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_self k), ?_⟩⟩
    exact (Set.ext_iff.mp (hw n k) z).mpr hk)
  let F (n : ℕ) : Set (Set (X × X)) := (fun k ↦ (V n k).val) '' ↑(Finset.range (g n + 1))
  have sub (n : ℕ) : F n ⊆ C n := by
    rintro _ ⟨k, _, rfl⟩
    exact (V n k).property
  let G (n : ℕ) : Finset (Set (X × X)) := (Finset.range (g n + 1)).image fun k ↦ (V n k).val
  have hG (n : ℕ) : (↑(G n) : Set (Set (X × X))) = F n := Finset.coe_image
  refine ⟨G, fun n ↦ (hG n).trans_subset (sub n), ?_⟩
  simp only [hG]
  change IsOpenCover (⋃ n, F n)
  constructor
  · constructor
    · exact ⟨(V 0 0).val, mem_iUnion.mpr ⟨0, 0, Finset.mem_range.mpr (Nat.zero_lt_succ _), rfl⟩⟩
    · intro z
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hg _ z.1.property _ z.2.property)
      obtain ⟨k, hk, hz⟩ := mem_iUnion₂.mp hn
      exact ⟨(V n k).val, mem_iUnion.mpr ⟨n, k, hk, rfl⟩, (Set.ext_iff.mp (hw n k) z).mp hz⟩
    · intro hall
      obtain ⟨n, hn⟩ := mem_iUnion.mp hall
      exact (hc n).not_univ (sub n hn)
  · intro v hv
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact (hc n).isOpen _ (sub n hn)

end TopologyByExample.HurewiczSquare

open Set Filter MeasureTheory Topology Function Cardinal
open scoped Cardinal
namespace TopologyByExample.HurewiczSquare

open SelectionPrinciples CardinalCharacteristics

/-- Under CH every increasing open array on the square occurs at a countable ordinal. -/
theorem enumerate_arrays {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]
    (hCH : continuum.{0} = aleph 1) :
    ∃ A : OmegaOne → SquareArray Y, Surjective A := by
  let enc (A : SquareArray Y) : LuzinGeneric.OpenSequences (Y × Y) :=
    fun n m ↦ ⟨A.U n m, A.op n m⟩
  have hinj : Injective enc := by
    intro A B h
    cases A with
    | mk v o i =>
      cases B with
      | mk w p j =>
        congr
        funext n m
        exact congrArg (fun f : LuzinGeneric.OpenSequences (Y × Y) ↦ (f n m : Set (Y × Y))) h
  let : Nonempty (SquareArray Y) :=
    ⟨⟨fun _ _ ↦ univ, fun _ _ ↦ isOpen_univ, fun _ ↦ monotone_const⟩⟩
  exact Tasks.enumerate_of_le hCH
    ((mk_le_of_injective hinj).trans LuzinGeneric.cardinal_openSequences)

variable {Y T F : Type} [TopologicalSpace Y] [MeasurableSpace Y] [TopologicalSpace T]
    [TopologicalSpace F] [MeasurableSpace F]
    {μ : Measure Y} {ν : Measure F} {edge : T → F → Y × Y}
    [T2Space Y] [SecondCountableTopology Y] [BorelSpace Y] [IsFiniteMeasure μ]
    [T2Space F] [OpensMeasurableSpace F] [IsFiniteMeasure ν] [NeZero ν]
    [Measure.InnerRegularCompactLTTop μ] [Measure.InnerRegularCompactLTTop (μ.prod μ)]
    [Measure.InnerRegularCompactLTTop ν] [Nonempty T]

/-- CH supplies a Menger square and a Hurewicz factor realizing the designated coupled draws. -/
theorem construct (hCH : continuum.{0} = aleph 1) (hcard : #T ≤ 𝔠)
    (base : Set (Y × Y)) (hlbase : FullPairs μ ν edge base)
    (hT : Menger T) (he : Continuous (Function.uncurry edge))
    (hfst : ∀ d, Tendsto (fun z ↦ (edge d z).1) (ae ν) (ae μ))
    (hsnd : ∀ d, Tendsto (fun z ↦ (edge d z).2) (ae ν) (ae μ)) :
    ∃ X : Set Y, (∀ f : X → ℕ → ℕ, Continuous f → IsEventuallyBounded (range f)) ∧
      Menger (X × X) ∧
      (∀ d, ∃ z, (edge d z).1 ∈ X ∧ (edge d z).2 ∈ X) ∧
      ∀ p ∈ X, ∀ q ∈ X, (p, q) ∈ base := by
  obtain ⟨A, hA⟩ := enumerate_arrays (Y := Y) hCH
  obtain ⟨t, ht⟩ := Tasks.enumerate_of_le hCH hcard
  obtain ⟨N, hN, hall⟩ := Tasks.enumerate_null μ hCH
  obtain ⟨X, hnull, hreal, hbase, hselection⟩ := build_square A t N (fun a ↦ (hN a).2)
    base hlbase hT he hfst hsnd
  refine ⟨X, Unary.bounded_images μ ?_, square_menger_of_arrays X ?_, ?_, hbase⟩
  · intro B hb hn
    obtain ⟨a, rfl⟩ := hall B hb hn
    exact hnull a
  · intro B
    obtain ⟨a, rfl⟩ := hA B
    exact hselection a
  · intro d
    obtain ⟨a, rfl⟩ := ht d
    exact hreal a

end TopologyByExample.HurewiczSquare

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.HurewiczSquare.Main
section _Consolidated_008

/-!
# A Hurewicz set whose square is Menger and fails the Hurewicz property

Under CH choose two tagged sets of binary sequences. Their union meets each Borel null
set countably and its square is Menger. Their sums include a family whose gap lengths
are unbounded in Baire space, so the square fails the Hurewicz property. Encoding the
tag as the first Cantor coordinate gives a set of reals.

## Main results

* `TopologyByExample.HurewiczSquare.exists_hurewicz_set_menger_square_not_hurewicz`: under CH
  there is a Hurewicz set of reals whose square is Menger but not Hurewicz.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.SelectionPrinciples TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.HurewiczSquare

/-- Embed the tagged space into the real Cantor set and transfer the three covering properties. -/
theorem exists_real_witness (X : Set (Bool × (ℕ → Bool)))
    (hB : ∀ f : X → ℕ → ℕ, Continuous f → IsEventuallyBounded (range f))
    (hM : Menger (X × X)) (hn : ¬ Hurewicz (X × X)) :
    ∃ S : Set ℝ, Hurewicz S ∧ Menger (S × S) ∧ ¬ Hurewicz (S × S) := by
  classical
  let enc (y : Bool × (ℕ → Bool)) : ℕ → Bool := Nat.rec y.1 (fun n _ ↦ y.2 n)
  have hec : Continuous enc := by
    apply continuous_pi
    rintro (_|i)
    · exact continuous_fst
    · exact (continuous_apply i).comp continuous_snd
  have hei : Function.Injective enc := by
    intro p q hpq
    exact Prod.ext (congrFun hpq 0) (funext fun n ↦ congrFun hpq (n+1))
  let b := (hec.isClosedEmbedding hei).isEmbedding.comp
    (IsEmbedding.subtypeVal (p := fun x ↦ x ∈ X))
  let j : X → ℝ := ((↑) : cantorSet → ℝ) ∘ cantorSetHomeomorphNatToBool.symm ∘ enc ∘ Subtype.val
  have hj : IsEmbedding j := IsEmbedding.subtypeVal.comp
    (cantorSetHomeomorphNatToBool.symm.isEmbedding.comp b)
  let S := range j
  let e : X ≃ₜ S := hj.toHomeomorph
  let p := e.prodCongr e
  let : ZeroDimensionalSpace (ℕ → Bool) :=
    (zeroDimensionalSpace_pi_nat_iff (X := Bool)).mpr inferInstance
  let : ZeroDimensionalSpace X := zeroDimensionalSpace_of_isInducing b.isInducing
  let : ZeroDimensionalSpace S := zeroDimensionalSpace_of_isInducing
    (b.isInducing.comp e.symm.isInducing)
  refine ⟨S, ?_, ?_, fun hs ↦ hn ?_⟩
  · apply hurewicz_of_continuous_images_bounded
    intro f hf
    simpa only [e.surjective.range_comp] using hB (f ∘ e) (hf.comp e.continuous)
  · apply menger_of_continuous_images_not_dominating
    intro f hf
    have h := hM.not_isDominating_range (hf.comp p.continuous)
    rwa [p.surjective.range_comp] at h
  · apply hurewicz_of_continuous_images_bounded
    intro f hf
    have h := hs.isEventuallyBounded_range (hf.comp p.symm.continuous)
    rwa [p.symm.surjective.range_comp] at h

end TopologyByExample.HurewiczSquare

open Set Filter MeasureTheory Topology Function Cardinal
open scoped Cardinal
namespace TopologyByExample.HurewiczSquare

open SelectionPrinciples CardinalCharacteristics ScaleSets
private theorem finish_of_laws
    (law : ∀ S : Set BinarySeq, S ⊆ infiniteSupport →
      ∃ (μ : Measure TaggedSeq) (ν : Measure BinarySeq), IsFiniteMeasure μ ∧
        IsFiniteMeasure ν ∧ NeZero ν ∧ FullPairs μ ν (drawPair S) allowedPairs ∧
        (∀ d, Tendsto (fun z ↦ (drawPair S d z).1) (ae ν) (ae μ)) ∧
        (∀ d, Tendsto (fun z ↦ (drawPair S d z).2) (ae ν) (ae μ))) :
    continuum.{0} = aleph 1 →
      ∃ S : Set ℝ, Hurewicz S ∧ Menger (S × S) ∧ ¬ Hurewicz (S × S) := by
  classical
  intro hCH
  obtain ⟨S, hs, hM, hu⟩ := exists_menger_unbounded_gap
  have hne : S.Nonempty := by
    by_contra! he
    exact hu ⟨fun _ ↦ 0, by simp [he]⟩
  let : Nonempty S := hne.to_subtype
  have hcard : #S ≤ 𝔠 := calc
    #S ≤ #(ℕ → Bool) := mk_le_of_injective (Subtype.val_injective (p := fun x ↦ x ∈ S))
    _ = 𝔠 := by simp
  obtain ⟨μ, ν, hμ, hν, hn, hlarge, hfst, hsnd⟩ := law S hs
  let := hμ
  let := hν
  let := hn
  have hedge : Continuous (Function.uncurry (drawPair S)) := by
    apply Continuous.prodMk
    · exact continuous_const.prodMk continuous_snd
    · refine continuous_const.prodMk (continuous_pi fun n ↦ ?_)
      have hp : Continuous (fun x : S × BinarySeq ↦ (x.2 n, x.1.val n)) :=
        ((continuous_apply n).comp continuous_snd).prodMk
          (((continuous_apply n).comp continuous_subtypeVal).comp continuous_fst)
      exact (continuous_of_discreteTopology (f := fun p : Bool × Bool ↦ Bool.xor p.1 p.2)).comp hp
  obtain ⟨X, hb, hM', hreal, hbase⟩ :=
    construct hCH hcard allowedPairs hlarge hM hedge hfst hsnd
  apply exists_real_witness X hb hM'
  apply not_hurewicz_square_of_target_sums hu
  · intro a b ha hb
    exact (hbase _ ha _ hb).resolve_left Bool.false_ne_true
  · intro d hd
    obtain ⟨z, h1, h2⟩ := hreal ⟨d, hd⟩
    exact ⟨z, fun n ↦ Bool.xor (z n) (d n), h1, h2, by funext n; simp⟩

/-- Under CH there is a Hurewicz set of reals whose square is Menger but not Hurewicz. -/
theorem exists_hurewicz_set_menger_square_not_hurewicz (hCH : continuum.{0} = aleph 1) :
    ∃ S : Set ℝ, Hurewicz S ∧ Menger (S × S) ∧ ¬ Hurewicz (S × S) :=
  finish_of_laws exists_sampling_laws hCH

end TopologyByExample.HurewiczSquare

end
end _Consolidated_008
