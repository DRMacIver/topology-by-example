/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Core.All
public import InfinitaryLogic.Lomega1omega.All
public import InfinitaryLogic.ModelTheory.Part01
public import InfinitaryLogic.Scott.Part01
public import InfinitaryLogic.Topology.Perfect
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.ENat.Basic
public import Mathlib.Data.List.GetD
public import Mathlib.Data.List.Lex
public import Mathlib.Data.Set.Countable
public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.ModelTheory.Basic
public import Mathlib.Order.OrderIsoNat
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Descriptive.Tree
public import Mathlib.SetTheory.Ordinal.Family
public import Mathlib.SetTheory.Ordinal.Rank
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.DerivedSet
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.MetricSpace.CantorScheme
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Metrizable.Basic

/-!
# `InfinitaryLogic.Descriptive.Part01`

Consolidated from 28 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: InfinitaryLogic.Descriptive.AnalyticClosure
section _Consolidated_001

/-!
# Closure properties of analytic sets

Closure properties of analytic sets that Mathlib lacks: finite intersections
(`MeasureTheory.AnalyticSet.inter`, and `MeasureTheory.AnalyticSet.inter_measurableSet` for
intersection with a Borel set), products (`MeasureTheory.AnalyticSet.prod`), and off-diagonals
in a Hausdorff space (`MeasureTheory.AnalyticSet.offDiag`).  The
statements are Mathlib-shaped; they are used by the `G₀` dichotomy
(`InfinitaryLogic/Descriptive/G0Dichotomy.lean`), by the back-and-forth separation
(`InfinitaryLogic/Descriptive/BFSeparation.lean`), and by thinness from countably many
back-and-forth classes (`InfinitaryLogic/Descriptive/BFScattered.lean`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace MeasureTheory

variable {α : Type*} [TopologicalSpace α]

protected theorem AnalyticSet.inter [T2Space α] {A B : Set α}
    (hA : AnalyticSet A) (hB : AnalyticSet B) : AnalyticSet (A ∩ B) := by
  rw [Set.inter_eq_iInter]
  exact AnalyticSet.iInter fun b => by cases b <;> simpa

protected theorem AnalyticSet.inter_measurableSet [PolishSpace α] [MeasurableSpace α]
    [BorelSpace α] {A B : Set α} (hA : AnalyticSet A) (hB : MeasurableSet B) :
    AnalyticSet (A ∩ B) :=
  hA.inter hB.analyticSet

protected theorem AnalyticSet.prod {β : Type*} [TopologicalSpace β] {A : Set α} {B : Set β}
    (hA : AnalyticSet A) (hB : AnalyticSet B) : AnalyticSet (A ×ˢ B) := by
  obtain ⟨X, hXt, hXp, f, hf, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp hA
  obtain ⟨Y, hYt, hYp, g, hg, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp hB
  let := hXt; have := hXp; let := hYt; have := hYp
  rw [← Set.range_prodMap]
  exact analyticSet_range_of_polishSpace (hf.prodMap hg)

/-- **The off-diagonal of an analytic set is analytic** in a Hausdorff space: if `P` is the range
of a continuous `f` on a Polish space, then `P.offDiag` is the image under `Prod.map f f` of the
open set of pairs with distinct values. -/
protected theorem AnalyticSet.offDiag [T2Space α] {P : Set α} (hP : AnalyticSet P) :
    AnalyticSet P.offDiag := by
  obtain ⟨β, hβt, hβp, f, hf, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp hP
  have hopen : IsOpen {q : β × β | f q.1 ≠ f q.2} :=
    (isClosed_eq (hf.comp continuous_fst) (hf.comp continuous_snd)).isOpen_compl
  have : (Set.range f).offDiag = Prod.map f f '' {q | f q.1 ≠ f q.2} := by
    ext ⟨x, y⟩
    constructor
    · rintro ⟨⟨a, rfl⟩, ⟨b, rfl⟩, h⟩
      exact ⟨(a, b), h, rfl⟩
    · rintro ⟨⟨a, b⟩, h, he⟩
      simp only [Prod.map, Prod.mk.injEq] at he
      obtain ⟨rfl, rfl⟩ := he
      exact ⟨⟨a, rfl⟩, ⟨b, rfl⟩, h⟩
  rw [this]
  exact hopen.analyticSet_image (hf.prodMap hf)

end MeasureTheory

end

end _Consolidated_001

-- Source: InfinitaryLogic.Descriptive.CantorAntichain
section _Consolidated_002

/-!
# Cantor schemes with antichain branches

General descriptive-set-theoretic infrastructure for extracting a continuous injection
`(ℕ → Bool) → α` whose distinct image points are pairwise inequivalent for an equivalence
relation `r`, from a Cantor scheme whose sibling pieces are cross-`r`-inequivalent.

This is the reusable "perfect antichain" extraction layer of Silver-type arguments, factored
out of `silver_core_closed` (`InfinitaryLogic/Conditional/SilverBurgess.lean`).

## Main results

- `CantorScheme.exists_antichain_map`: the completeness-free core. A `Bool`-scheme with
  vanishing diameter, nonempty branch intersections, and `r`-inequivalent siblings induces a
  continuous injection of Cantor space with pairwise `r`-inequivalent images. Branch-limit
  membership in the *actual* scheme sets is a hypothesis rather than being derived from
  closure-nesting: in the eventual Gandy–Harrington argument the scheme pieces are `Σ¹₁` (not
  closed) and branch limits are supplied by strong-Choquet fusion. No closedness, disjointness,
  or completeness is assumed; injectivity follows from the antichain property and reflexivity
  of `r`.
- `CantorScheme.exists_antichain_map_of_splitting`: the splitting-predicate builder. Given a
  "largeness" predicate `P` on closed subsets of a complete space, stable under splitting into
  two small-diameter cross-`r`-inequivalent pieces, this builds the scheme by recursion and
  discharges the branch-limit hypothesis via `ClosureAntitone.map_of_vanishingDiam`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u

open Set

namespace CantorScheme

/-- Membership in the domain of `inducedMap` is definitionally nonemptiness of the branch
intersection. -/
theorem mem_inducedMap_fst_iff {β α : Type*} {A : List β → Set α} {x : ℕ → β} :
    x ∈ (inducedMap A).1 ↔ (⋂ n, A (PiNat.res x n)).Nonempty :=
  Iff.rfl

/-- **Cantor scheme → perfect antichain (core extraction).** A `Bool`-scheme with vanishing
diameter, nonempty branch intersections, and `r`-inequivalent siblings induces a continuous
injection `f : (ℕ → Bool) → α` whose images lie along the scheme and are pairwise
`r`-inequivalent.

No completeness, closedness, or sibling-disjointness is assumed: injectivity follows from the
antichain property together with reflexivity of `r`. The branch-limit hypothesis `hlim` is
exactly totality of `inducedMap` (see `mem_inducedMap_fst_iff`); for schemes of closed sets in
a complete space it can be discharged by `ClosureAntitone.map_of_vanishingDiam` (see
`exists_antichain_map_of_splitting`), while a Gandy–Harrington fusion argument can supply it
for non-closed pieces. -/
theorem exists_antichain_map {α : Type u} [PseudoMetricSpace α]
    (r : Setoid α) {A : List Bool → Set α}
    (hlim : ∀ x : ℕ → Bool, (⋂ n, A (PiNat.res x n)).Nonempty)
    (hdiam : VanishingDiam A)
    (hcross : ∀ l : List Bool, ∀ x ∈ A (false :: l), ∀ y ∈ A (true :: l), ¬ r.r x y) :
    ∃ f : (ℕ → Bool) → α,
      Continuous f ∧ Function.Injective f ∧
      (∀ a : ℕ → Bool, ∀ n : ℕ, f a ∈ A (PiNat.res a n)) ∧
      ∀ a b, a ≠ b → ¬ r.r (f a) (f b) := by
  classical
  have hdom : ∀ x : ℕ → Bool, x ∈ (inducedMap A).1 := fun x =>
    mem_inducedMap_fst_iff.mpr (hlim x)
  -- Symmetrize the sibling cross-inequivalence over Bool
  have hcross' : ∀ l : List Bool, ∀ a b : Bool, a ≠ b →
      ∀ x ∈ A (a :: l), ∀ y ∈ A (b :: l), ¬ r.r x y := by
    intro l a b hab
    cases a <;> cases b
    · exact absurd rfl hab
    · exact hcross l
    · exact fun x hx y hy hxy => hcross l y hy x hx (r.iseqv.symm hxy)
    · exact absurd rfl hab
  let f : (ℕ → Bool) → α := fun x => (inducedMap A).2 ⟨x, hdom x⟩
  have hmem : ∀ a n, f a ∈ A (PiNat.res a n) := fun a n => map_mem ⟨a, hdom a⟩ n
  -- Pairwise r-inequivalence via the first position where the branches differ
  have hanti : ∀ a b, a ≠ b → ¬ r.r (f a) (f b) := by
    intro s t hst
    have hdiff : ∃ n, s n ≠ t n := by
      by_contra h
      push Not at h
      exact hst (funext h)
    have hn₀ : s (Nat.find hdiff) ≠ t (Nat.find hdiff) := Nat.find_spec hdiff
    have hres_eq : PiNat.res s (Nat.find hdiff) = PiNat.res t (Nat.find hdiff) := by
      rw [PiNat.res_eq_res]
      intro i hi
      by_contra h
      exact Nat.find_min hdiff hi h
    have hfs := hmem s (Nat.find hdiff + 1)
    have hft := hmem t (Nat.find hdiff + 1)
    rw [PiNat.res_succ] at hfs hft
    rw [← hres_eq] at hft
    exact hcross' _ _ _ hn₀ (f s) hfs (f t) hft
  refine ⟨f, ?_, ?_, hmem, hanti⟩
  -- Continuity
  · exact hdiam.map_continuous.comp (by fun_prop)
  -- Injectivity from the antichain property and reflexivity of r
  · intro a b hfab
    by_contra hne
    apply hanti a b hne
    rw [hfab]

/-- **Splitting predicate → perfect antichain.** Let `P` be a "largeness" predicate on closed
subsets of a complete metric space such that every large set splits into two large pieces of
arbitrarily small diameter with no cross-`r`-equivalence. Then from any large set `E` one can
extract a continuous injection `f : (ℕ → Bool) → α` into `E` whose images are pairwise
`r`-inequivalent.

Sibling disjointness is not required of the splitting: it is never used (injectivity comes from
the antichain property and reflexivity of `r`). -/
theorem exists_antichain_map_of_splitting {α : Type u} [MetricSpace α] [CompleteSpace α]
    (r : Setoid α) (P : Set α → Prop)
    (hcl : ∀ F, P F → IsClosed F) (hne : ∀ F, P F → F.Nonempty)
    {E : Set α} (hE : P E)
    (hsplit : ∀ F, P F → ∀ ε : ENNReal, 0 < ε →
      ∃ F₀ F₁ : Set α, P F₀ ∧ P F₁ ∧ F₀ ⊆ F ∧ F₁ ⊆ F ∧
        Metric.ediam F₀ ≤ ε ∧ Metric.ediam F₁ ≤ ε ∧
        ∀ x ∈ F₀, ∀ y ∈ F₁, ¬ r.r x y) :
    ∃ f : (ℕ → Bool) → α,
      Continuous f ∧ Function.Injective f ∧ (∀ a, f a ∈ E) ∧
      ∀ a b, a ≠ b → ¬ r.r (f a) (f b) := by
  classical
  -- A positive null sequence of diameter bounds
  obtain ⟨u, -, upos', hu⟩ := exists_seq_strictAnti_tendsto' (zero_lt_one' ENNReal)
  have upos : ∀ n, 0 < u n := fun n => (upos' n).1
  choose F0 F1 hP0 hP1 hsub0 hsub1 hd0 hd1 hcr using hsplit
  -- Build the scheme recursively on List Bool, rooted at E
  let DP : List Bool → Subtype P := fun l => by
    induction l with
    | nil => exact ⟨E, hE⟩
    | cons a l ih =>
      cases a
      · exact ⟨F0 ih.1 ih.2 (u (l.length + 1)) (upos (l.length + 1)),
          hP0 ih.1 ih.2 (u (l.length + 1)) (upos (l.length + 1))⟩
      · exact ⟨F1 ih.1 ih.2 (u (l.length + 1)) (upos (l.length + 1)),
          hP1 ih.1 ih.2 (u (l.length + 1)) (upos (l.length + 1))⟩
  let A : List Bool → Set α := fun l => (DP l).1
  -- ClosureAntitone (all sets are closed, so this is just Antitone)
  have hanti : ClosureAntitone A := by
    apply CantorScheme.Antitone.closureAntitone
    · intro l a
      show (DP (a :: l)).1 ⊆ (DP l).1
      cases a
      · exact hsub0 (DP l).1 (DP l).2 _ (upos (l.length + 1))
      · exact hsub1 (DP l).1 (DP l).2 _ (upos (l.length + 1))
    · intro l
      exact hcl _ (DP l).2
  have hnonempty : ∀ l, (A l).Nonempty := fun l => hne _ (DP l).2
  -- VanishingDiam
  have hdiam : VanishingDiam A := by
    intro x
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hu
    · simp only [zero_le, Filter.eventually_atTop, implies_true, exists_const]
    rw [Filter.eventually_atTop]
    refine ⟨1, fun m hm => ?_⟩
    obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
    show Metric.ediam (A (x n :: PiNat.res x n)) ≤ u (n + 1)
    cases x n
    · exact (hd0 (DP (PiNat.res x n)).1 (DP (PiNat.res x n)).2 _
        (upos ((PiNat.res x n).length + 1))).trans (by rw [PiNat.res_length])
    · exact (hd1 (DP (PiNat.res x n)).1 (DP (PiNat.res x n)).2 _
        (upos ((PiNat.res x n).length + 1))).trans (by rw [PiNat.res_length])
  -- Branch limits exist by completeness and closure-nesting
  have hlim : ∀ x : ℕ → Bool, (⋂ n, A (PiNat.res x n)).Nonempty := fun x =>
    mem_inducedMap_fst_iff.mp
      (by rw [hanti.map_of_vanishingDiam hdiam hnonempty]; exact Set.mem_univ x)
  -- Sibling cross-inequivalence
  have hcross : ∀ l : List Bool, ∀ x ∈ A (false :: l), ∀ y ∈ A (true :: l), ¬ r.r x y :=
    fun l => hcr (DP l).1 (DP l).2 (u (l.length + 1)) (upos (l.length + 1))
  obtain ⟨f, hcont, hinj, hmem, hanti'⟩ := exists_antichain_map r hlim hdiam hcross
  refine ⟨f, hcont, hinj, fun a => ?_, hanti'⟩
  have h0 := hmem a 0
  rwa [PiNat.res_zero] at h0

end CantorScheme

end

end _Consolidated_002

-- Source: InfinitaryLogic.Descriptive.CountableSplits
section _Consolidated_003

/-!
# Countably many predicates with countable truth sides

Set-theoretic counting with no topology.  The first two lemmas assume nothing about `X` (no
nonemptiness or uncountability); the third assumes `X` uncountable.  For countably many
predicates `P i` on `X`, each with a countable truth side (`{x | P i x}` or `{x | ¬ P i x}`
countable):

* `exists_countable_exceptions_of_splits`: outside one countable exceptional set every `P i` is
  constant, so all the predicates are decided simultaneously off that set.
* `countable_range_of_splits`: any map out of `X` that depends only on the truth values of the
  `P i` has countable range: the countable exceptional set contributes countably many values,
  and its complement contributes at most one.
* `constant_off_countable_of_splits`: on an uncountable `X`, a map whose values are separated by
  countably many tests, each with a countable side, is constant outside a countable set.

The descriptive consumer is the sentence-splits bridge (`Descriptive/SentenceSplits.lean`), where
the predicates are the truths of countably many sentences on a presentation of isomorphism
classes.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

section CountableSplits

variable {X : Type u} {ι : Type v} [Countable ι] (P : ι → X → Prop)

/-- **Simultaneous constancy off a countable set.**  If each of countably many predicates has a
countable truth side, then outside one countable set every predicate takes a single value. -/
theorem exists_countable_exceptions_of_splits
    (hsplit : ∀ i, ({x | P i x} : Set X).Countable ∨ ({x | ¬ P i x} : Set X).Countable) :
    ∃ E : Set X, E.Countable ∧ ∀ x ∉ E, ∀ y ∉ E, ∀ i, P i x ↔ P i y := by
  classical
  -- the countable side of each predicate
  let S : ι → Set X := fun i => if h : ({x | P i x} : Set X).Countable then {x | P i x}
    else {x | ¬ P i x}
  have hS : ∀ i, (S i).Countable := fun i => by
    by_cases h : ({x | P i x} : Set X).Countable
    · simp only [dite_eq_ite, h, ↓reduceIte, S]
    · simpa only [dite_eq_ite, h, ↓reduceIte, S] using (hsplit i).resolve_left h
  -- off the countable side, the predicate takes the other value
  have hoff : ∀ i, ∀ x ∉ S i, ∀ y ∉ S i, (P i x ↔ P i y) := fun i x hx y hy => by
    by_cases h : ({x | P i x} : Set X).Countable
    · simp only [S, h, dite_true] at hx hy
      exact iff_of_false hx hy
    · simp only [S, h, dite_false] at hx hy
      exact iff_of_true (not_not.mp hx) (not_not.mp hy)
  refine ⟨⋃ i, S i, Set.countable_iUnion hS, fun x hx y hy i => ?_⟩
  exact hoff i x (fun h => hx (Set.mem_iUnion.mpr ⟨i, h⟩)) y
    (fun h => hy (Set.mem_iUnion.mpr ⟨i, h⟩))

/-- **Countable range.**  A map that depends only on the truth values of countably many
predicates, each with a countable truth side, has countable range. -/
theorem countable_range_of_splits {Y : Type w} (g : X → Y)
    (hg : ∀ x y, (∀ i, P i x ↔ P i y) → g x = g y)
    (hsplit : ∀ i, ({x | P i x} : Set X).Countable ∨ ({x | ¬ P i x} : Set X).Countable) :
    (Set.range g).Countable := by
  obtain ⟨E, hE, hconst⟩ := exists_countable_exceptions_of_splits P hsplit
  by_cases h : ∃ x₀, x₀ ∉ E
  · obtain ⟨x₀, hx₀⟩ := h
    refine ((hE.image g).union (Set.countable_singleton (g x₀))).mono ?_
    rintro _ ⟨x, rfl⟩
    by_cases hx : x ∈ E
    · exact Or.inl ⟨x, hx, rfl⟩
    · exact Or.inr (hg x x₀ (hconst x hx x₀ hx₀))
  · refine (hE.image g).mono ?_
    rintro _ ⟨x, rfl⟩
    exact ⟨x, by_contra fun hx => h ⟨x, hx⟩, rfl⟩

/-- **Constant off a countable set.**  On an uncountable domain, a map whose values are separated
by countably many tests, each with a countable truth side along the map, agrees with one of its
values outside a countable set. -/
theorem constant_off_countable_of_splits {Y : Type w} (hX : ¬ Countable X) (f : X → Y)
    (test : ι → Y → Prop) (hsep : ∀ y z, (∀ i, test i y ↔ test i z) → y = z)
    (hsplit : ∀ i, ({x | test i (f x)} : Set X).Countable ∨
      ({x | ¬ test i (f x)} : Set X).Countable) :
    ∃ x₀, ({x | f x ≠ f x₀} : Set X).Countable := by
  obtain ⟨E, hE, hconst⟩ := exists_countable_exceptions_of_splits (fun i x => test i (f x)) hsplit
  have : ∃ x₀, x₀ ∉ E := by
    by_contra h
    exact hX (Set.countable_univ_iff.mp (hE.mono fun x _ => by_contra fun hx => h ⟨x, hx⟩))
  obtain ⟨x₀, hx₀⟩ := this
  refine ⟨x₀, hE.mono fun x hx => ?_⟩
  by_contra hxE
  exact hx (hsep _ _ (hconst x hxE x₀ hx₀))

end CountableSplits

end

end _Consolidated_003

-- Source: InfinitaryLogic.Descriptive.G0Dichotomy
section _Consolidated_004

/-!
# Towards the classical `G₀`-dichotomy: independence and positivity machinery

Foundations for the proof of `GSGraphHomHypothesis` (the KST/Miller `G₀`-dichotomy core;
see `InfinitaryLogic/Conditional/SilverCategoryRoute.lean` and
`docs/silver-phase2-route.md`). This file provides the two pillars of the classical
(forcing-free, effective-DST-free) proof:

* **The separation core** (`exists_measurableSet_relIndependent_superset`): for an analytic
  relation `G` on a Polish space, every analytic `G`-independent set is contained in a
  *Borel* `G`-independent set. This is the Kechris–Solecki–Todorcevic lemma, proved here by
  an ω-recursion of Lusin separations (`AnalyticSet.measurablySeparable`): build a
  decreasing sequence of Borel sets `C n ⊇ A`, each separated from the `G`-neighborhood of
  the previous one; the intersection is Borel and independent.

* **The positivity machinery** (`SmallFam`): a family `Φ` of finite assignments `ι → α` is
  *small* if countably many Borel `G`-independent sets capture a value of every member —
  Miller's ideal `I_n` on partial homomorphisms. Smallness is monotone and countably
  additive (`SmallFam.iUnion_of_forall`), giving the pigeonhole
  (`exists_not_smallFam_inter`) used to refine positive families by vertex-value and
  witness-prefix constraints. For the graph `¬r` of a Borel equivalence relation with
  uncountably many classes, the full family is not small (`not_smallFam_univ`): every
  `¬r`-independent set lies in a single class, so a countable capture family would make the
  quotient countable.

* **Combination positivity** (`not_smallFam_comb_cross`, with `not_smallFam_comb_pairs`
  for levels with no fresh constraint): combining pairs of assignments from a positive
  analytic family across a fresh `G`-edge constraint at a designated index yields a
  positive family. This is Miller's "combining pairs of homomorphisms preserves
  `I_n`-positivity": if a countable Borel independent family captured the combined family,
  the assignments avoiding the capture would form a positive analytic family whose values
  at the cross index are `G`-independent, and the KST superset lemma would capture it —
  contradiction. The analyticity side (`analyticSet_comb_pairs`/`analyticSet_comb_cross`)
  keeps the recursion going; the closure facts needed (`AnalyticSet.inter`,
  `AnalyticSet.inter_measurableSet`, `AnalyticSet.prod`) are in
  `InfinitaryLogic/Descriptive/AnalyticClosure.lean`.

The level recursion (vertex-shrinking and witness-extension pigeonholes) and the fusion
extracting the continuous homomorphism build on these in
`InfinitaryLogic/Descriptive/G0Fusion.lean`; see `docs/silver-phase2-route.md` for the
completed proof map.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function MeasureTheory

/-! ### Independent sets and neighborhoods -/

section Independence

variable {α : Type*}

/-- A set is independent for a relation `G` (a set of pairs) if it contains no `G`-edge. -/
def RelIndependent (G : Set (α × α)) (A : Set α) : Prop :=
  ∀ ⦃a⦄, a ∈ A → ∀ ⦃b⦄, b ∈ A → (a, b) ∉ G

theorem RelIndependent.mono {G : Set (α × α)} {A B : Set α} (hBA : B ⊆ A)
    (hA : RelIndependent G A) : RelIndependent G B :=
  fun _ ha _ hb => hA (hBA ha) (hBA hb)

/-- The set of points `G`-adjacent (in either orientation) to some point of `C`. -/
def relNbhd (G : Set (α × α)) (C : Set α) : Set α :=
  {x | ∃ y ∈ C, (x, y) ∈ G ∨ (y, x) ∈ G}

theorem relNbhd_mono {G : Set (α × α)} {C D : Set α} (h : C ⊆ D) :
    relNbhd G C ⊆ relNbhd G D :=
  fun _ ⟨y, hy, he⟩ => ⟨y, h hy, he⟩

theorem RelIndependent.disjoint_relNbhd {G : Set (α × α)} {A : Set α}
    (hA : RelIndependent G A) : Disjoint A (relNbhd G A) := by
  rw [Set.disjoint_left]
  rintro x hxA ⟨y, hyA, he | he⟩
  · exact hA hxA hyA he
  · exact hA hyA hxA he

end Independence

section Separation

variable {α : Type*} [TopologicalSpace α] [PolishSpace α]

theorem analyticSet_relNbhd {G : Set (α × α)} (hG : AnalyticSet G)
    {C : Set α} (hC : AnalyticSet C) : AnalyticSet (relNbhd G C) := by
  have hswap : AnalyticSet (Prod.swap ⁻¹' G : Set (α × α)) :=
    hG.preimage continuous_swap
  have hunion : AnalyticSet (G ∪ Prod.swap ⁻¹' G) := by
    rw [Set.union_eq_iUnion]
    exact AnalyticSet.iUnion fun b => by cases b <;> simpa
  have hsnd : AnalyticSet (Prod.snd ⁻¹' C : Set (α × α)) :=
    hC.preimage continuous_snd
  have hinter : AnalyticSet ((G ∪ Prod.swap ⁻¹' G) ∩ Prod.snd ⁻¹' C) := by
    rw [Set.inter_eq_iInter]
    exact AnalyticSet.iInter fun b => by cases b <;> simpa
  have himg := hinter.image_of_continuous continuous_fst
  convert himg using 1
  ext x
  constructor
  · rintro ⟨y, hyC, he⟩
    exact ⟨(x, y), ⟨by simpa only [mem_union, mem_preimage, Prod.swap_prod_mk] using he, hyC⟩, rfl⟩
  · rintro ⟨⟨x', y⟩, ⟨he, hyC⟩, rfl⟩
    exact ⟨y, hyC, by simpa only [mem_union, mem_preimage, Prod.swap_prod_mk] using he⟩

variable [MeasurableSpace α] [BorelSpace α]

/-- **The KST independent-superset lemma**: every analytic independent set for an analytic
relation on a Polish space is contained in a Borel independent set. Proved by an
ω-recursion of Lusin separations. -/
theorem exists_measurableSet_relIndependent_superset
    {G : Set (α × α)} (hG : AnalyticSet G)
    {A : Set α} (hA : AnalyticSet A) (hAind : RelIndependent G A) :
    ∃ B : Set α, MeasurableSet B ∧ A ⊆ B ∧ RelIndependent G B := by
  classical
  -- Stages: Borel supersets of A disjoint from the G-neighborhood of A
  let T := {C : Set α // MeasurableSet C ∧ A ⊆ C ∧ Disjoint C (relNbhd G A)}
  -- The initial stage, separating A from its own neighborhood
  have h0 : ∃ C : Set α, MeasurableSet C ∧ A ⊆ C ∧ Disjoint C (relNbhd G A) := by
    obtain ⟨u, hAu, hdis, hum⟩ :=
      hA.measurablySeparable (analyticSet_relNbhd hG hA) hAind.disjoint_relNbhd
    exact ⟨u, hum, hAu, hdis.symm⟩
  -- The refinement step, separating A from the neighborhood of the current stage
  have hstep : ∀ t : T, ∃ t' : T, t'.1 ⊆ t.1 ∧ Disjoint t'.1 (relNbhd G t.1) := by
    rintro ⟨C, hCm, hAC, hCd⟩
    have hdisj : Disjoint A (relNbhd G C) := by
      rw [Set.disjoint_left]
      rintro x hxA ⟨y, hyC, he⟩
      have hy : y ∈ relNbhd G A := ⟨x, hxA, he.symm⟩
      exact Set.disjoint_left.mp hCd hyC hy
    obtain ⟨u, hAu, hdis, hum⟩ :=
      hA.measurablySeparable (analyticSet_relNbhd hG hCm.analyticSet) hdisj
    exact ⟨⟨u ∩ C, hum.inter hCm, subset_inter hAu hAC,
      hCd.mono_left inter_subset_right⟩, inter_subset_right,
      hdis.symm.mono_left inter_subset_left⟩
  -- The tower of stages
  let seq : ℕ → T := fun n => Nat.rec ⟨_, h0.choose_spec⟩ (fun _ t => (hstep t).choose) n
  have hseq : ∀ n, (seq (n + 1)).1 ⊆ (seq n).1 ∧
      Disjoint (seq (n + 1)).1 (relNbhd G (seq n).1) :=
    fun n => (hstep (seq n)).choose_spec
  refine ⟨⋂ n, (seq n).1, MeasurableSet.iInter fun n => (seq n).2.1,
    subset_iInter fun n => (seq n).2.2.1, ?_⟩
  -- Independence of the intersection
  rintro a ha b hb hab
  have haB : a ∈ (seq 0).1 := mem_iInter.mp ha 0
  have hbB : b ∈ (seq 1).1 := mem_iInter.mp hb 1
  have hbn : b ∈ relNbhd G (seq 0).1 := ⟨a, haB, Or.inr hab⟩
  exact Set.disjoint_left.mp (hseq 0).2 hbB hbn

end Separation

/-! ### The smallness ideal on families of finite assignments -/

section Smallness

variable {α : Type*} [MeasurableSpace α]

/-- A family `Φ` of assignments `ι → α` is **small** for `G` if countably many Borel
`G`-independent sets capture a value of every member of `Φ`. This is Miller's ideal `I_n`
on the spaces of partial homomorphisms. -/
def SmallFam (G : Set (α × α)) {ι : Type*} (Φ : Set (ι → α)) : Prop :=
  ∃ C : ℕ → Set α, (∀ k, MeasurableSet (C k) ∧ RelIndependent G (C k)) ∧
    ∀ φ ∈ Φ, ∃ i : ι, ∃ k : ℕ, φ i ∈ C k

theorem SmallFam.mono {G : Set (α × α)} {ι : Type*} {Φ Ψ : Set (ι → α)}
    (hΨΦ : Ψ ⊆ Φ) (h : SmallFam G Φ) : SmallFam G Ψ := by
  obtain ⟨C, hC, hcap⟩ := h
  exact ⟨C, hC, fun φ hφ => hcap φ (hΨΦ hφ)⟩

theorem SmallFam.empty {G : Set (α × α)} {ι : Type*} :
    SmallFam G (∅ : Set (ι → α)) :=
  ⟨fun _ => ∅, fun _ => ⟨MeasurableSet.empty, fun _ h => h.elim⟩, fun _ h => h.elim⟩

/-- Smallness is countably additive. -/
theorem SmallFam.iUnion_of_forall {G : Set (α × α)} {ι : Type*} {Ψ : ℕ → Set (ι → α)}
    (h : ∀ n, SmallFam G (Ψ n)) : SmallFam G (⋃ n, Ψ n) := by
  choose C hC hcap using h
  refine ⟨fun k => C (Nat.unpair k).1 (Nat.unpair k).2, fun k => hC _ _, ?_⟩
  rintro φ hφ
  obtain ⟨n, hn⟩ := mem_iUnion.mp hφ
  obtain ⟨i, k, hik⟩ := hcap n φ hn
  exact ⟨i, Nat.pair n k, by simpa only [Nat.unpair_pair] using hik⟩

/-- **Positivity pigeonhole**: a non-small family covered by countably many pieces has a
non-small piece. Used to refine positive families by vertex-value and witness-prefix
constraints. -/
theorem exists_not_smallFam_inter {G : Set (α × α)} {ι : Type*} {Φ : Set (ι → α)}
    (hΦ : ¬ SmallFam G Φ) {Ψ : ℕ → Set (ι → α)} (hcov : Φ ⊆ ⋃ n, Ψ n) :
    ∃ n, ¬ SmallFam G (Φ ∩ Ψ n) := by
  by_contra h
  push Not at h
  apply hΦ
  have hΦeq : Φ = ⋃ n, Φ ∩ Ψ n := by
    ext φ
    simp only [mem_iUnion, mem_inter_iff]
    exact ⟨fun hφ => by obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov hφ); exact ⟨n, hφ, hn⟩,
      fun ⟨n, hφ, _⟩ => hφ⟩
  rw [hΦeq]
  exact SmallFam.iUnion_of_forall h

/-- Non-small families are nonempty. -/
theorem nonempty_of_not_smallFam {G : Set (α × α)} {ι : Type*} {Φ : Set (ι → α)}
    (hΦ : ¬ SmallFam G Φ) : Φ.Nonempty := by
  by_contra h
  rw [Set.not_nonempty_iff_eq_empty] at h
  exact hΦ (h ▸ SmallFam.empty)

/-! ### The seed: positivity of the full family for `¬r` -/

omit [MeasurableSpace α] in
/-- For the complement graph of an equivalence relation, independent sets lie in a single
class. -/
theorem rel_of_relIndependent_compl (r : Setoid α) {C : Set α}
    (hC : RelIndependent {p : α × α | ¬ r.r p.1 p.2} C) :
    ∀ ⦃a⦄, a ∈ C → ∀ ⦃b⦄, b ∈ C → r.r a b := by
  intro a ha b hb
  by_contra h
  exact hC ha hb h

/-- **The seed**: if a Borel equivalence relation has uncountably many classes, then the
full family of assignments is not small for the complement graph — a countable capture
family of independent (hence single-class) Borel sets would make the quotient countable. -/
theorem not_smallFam_univ {ι : Type*} [Nonempty ι] (r : Setoid α)
    (hunc : ¬ Countable (Quotient r)) :
    ¬ SmallFam {p : α × α | ¬ r.r p.1 p.2} (univ : Set (ι → α)) := by
  rintro ⟨C, hC, hcap⟩
  apply hunc
  -- every point lies in some C k
  have hcov : ∀ x : α, ∃ k, x ∈ C k := by
    intro x
    obtain ⟨_, k, hk⟩ := hcap (fun _ => x) (mem_univ _)
    exact ⟨k, hk⟩
  have : Nonempty α := by
    by_contra hne
    rw [not_nonempty_iff] at hne
    have : IsEmpty (Quotient r) := ⟨fun q => q.exists_rep.elim fun x _ => hne.false x⟩
    exact hunc inferInstance
  classical
  set f : ℕ → Quotient r := fun k =>
    if h : (C k).Nonempty then Quotient.mk r h.choose
    else Quotient.mk r Classical.ofNonempty
  have hsurj : Surjective f := by
    intro q
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    obtain ⟨k, hk⟩ := hcov x
    refine ⟨k, ?_⟩
    have hne : (C k).Nonempty := ⟨x, hk⟩
    simp only [f, dite_eq_left hne]
    exact Quotient.sound (rel_of_relIndependent_compl r (hC k).2 hne.choose_spec hk)
  exact hsurj.countable

/-- Smallness is binary additive. -/
theorem SmallFam.union {G : Set (α × α)} {ι : Type*} {Φ₁ Φ₂ : Set (ι → α)}
    (h₁ : SmallFam G Φ₁) (h₂ : SmallFam G Φ₂) : SmallFam G (Φ₁ ∪ Φ₂) := by
  have hcov : Φ₁ ∪ Φ₂ = ⋃ n : ℕ, if n = 0 then Φ₁ else Φ₂ := by
    ext φ
    simp only [mem_union, mem_iUnion]
    constructor
    · rintro (h | h)
      · exact ⟨0, by simpa only [↓reduceIte]⟩
      · exact ⟨1, by simpa only [one_ne_zero, ↓reduceIte]⟩
    · rintro ⟨n, hn⟩
      by_cases h : n = 0
      · exact Or.inl (by simpa only [h, ↓reduceIte] using hn)
      · exact Or.inr (by simpa only [h, ↓reduceIte] using hn)
  rw [hcov]
  exact SmallFam.iUnion_of_forall fun n => by
    by_cases h : n = 0 <;> simp [h, h₁, h₂]

end Smallness

/-! ### Combination positivity -/

section Combination

variable {α : Type*} [TopologicalSpace α] [PolishSpace α] [MeasurableSpace α] [BorelSpace α]
variable {G : Set (α × α)} {ι κ : Type*}

omit [TopologicalSpace α] [PolishSpace α] [BorelSpace α] in
/-- Capture transfer for the plain combination (a level with no fresh cross constraint):
combining pairs from a positive family yields a positive family. -/
theorem not_smallFam_comb_pairs {Φ : Set (ι → α)} (hΦ : ¬ SmallFam G Φ)
    (comb : (ι → α) → (ι → α) → κ → α)
    (hvals : ∀ φ₀ φ₁ : ι → α, ∀ v : κ,
      (∃ i, comb φ₀ φ₁ v = φ₀ i) ∨ (∃ i, comb φ₀ φ₁ v = φ₁ i)) :
    ¬ SmallFam G {ψ : κ → α | ∃ φ₀ ∈ Φ, ∃ φ₁ ∈ Φ, ψ = comb φ₀ φ₁} := by
  rintro ⟨C, hC, hcap⟩
  refine hΦ ⟨C, hC, fun φ hφ => ?_⟩
  obtain ⟨v, k, hvk⟩ := hcap (comb φ φ) ⟨φ, hφ, φ, hφ, rfl⟩
  rcases hvals φ φ v with ⟨i, hi⟩ | ⟨i, hi⟩ <;> exact ⟨i, k, hi ▸ hvk⟩

/-- **Combination positivity across a fresh edge** (the core lemma of the classical
`G₀`-dichotomy; Miller's "combining pairs of homomorphisms preserves `I_n`-positivity"):
combining pairs of assignments from a positive analytic family subject to a fresh `G`-edge
constraint between the values at `s` yields a positive family.

If a countable Borel independent family captured the combined family, the members of `Φ`
avoiding its union would form a positive analytic subfamily `Φ'` (positivity by additivity,
analyticity since the avoided set is Borel); no two members of `Φ'` can satisfy the cross
constraint (the combination would escape the capture), so the values of `Φ'` at `s` form an
analytic `G`-independent set, and the KST superset lemma yields a single Borel independent
set capturing `Φ'` — contradiction. -/
theorem not_smallFam_comb_cross [Countable ι] (hG : AnalyticSet G)
    {Φ : Set (ι → α)} (hΦa : AnalyticSet Φ) (hΦ : ¬ SmallFam G Φ) (s : ι)
    (comb : (ι → α) → (ι → α) → κ → α)
    (hvals : ∀ φ₀ φ₁ : ι → α, ∀ v : κ,
      (∃ i, comb φ₀ φ₁ v = φ₀ i) ∨ (∃ i, comb φ₀ φ₁ v = φ₁ i)) :
    ¬ SmallFam G {ψ : κ → α | ∃ φ₀ ∈ Φ, ∃ φ₁ ∈ Φ, (φ₀ s, φ₁ s) ∈ G ∧ ψ = comb φ₀ φ₁} := by
  rintro ⟨C, hC, hcap⟩
  set B : Set α := ⋃ k, C k with hBdef
  have hBm : MeasurableSet B := MeasurableSet.iUnion fun k => (hC k).1
  set Φ' : Set (ι → α) := Φ ∩ {φ | ∀ u, φ u ∉ B} with hΦ'def
  -- Φ' is analytic
  have hΦ'a : AnalyticSet Φ' := by
    refine hΦa.inter_measurableSet ?_
    have h : {φ : ι → α | ∀ u, φ u ∉ B} = ⋂ u, (fun φ : ι → α => φ u) ⁻¹' Bᶜ := by
      ext φ
      simp only [mem_ofPred_eq, preimage_compl, mem_iInter, mem_compl_iff, mem_preimage]
    rw [h]
    exact MeasurableSet.iInter fun u => measurable_pi_apply u hBm.compl
  -- Φ' is positive
  have hΦ'pos : ¬ SmallFam G Φ' := by
    intro hsmall
    apply hΦ
    have hsub : Φ ⊆ Φ' ∪ {φ : ι → α | ∃ u, φ u ∈ B} := by
      intro φ hφ
      by_cases h : ∀ u, φ u ∉ B
      · exact Or.inl ⟨hφ, h⟩
      · push Not at h
        exact Or.inr h
    refine SmallFam.mono hsub (hsmall.union ⟨C, hC, ?_⟩)
    rintro φ ⟨u, hu⟩
    obtain ⟨k, hk⟩ := mem_iUnion.mp hu
    exact ⟨u, k, hk⟩
  -- the values of Φ' at s form an analytic G-independent set
  have hind : RelIndependent G ((fun φ : ι → α => φ s) '' Φ') := by
    rintro a ⟨φ₀, hφ₀, rfl⟩ b ⟨φ₁, hφ₁, rfl⟩ hab
    obtain ⟨v, k, hvk⟩ := hcap (comb φ₀ φ₁) ⟨φ₀, hφ₀.1, φ₁, hφ₁.1, hab, rfl⟩
    rcases hvals φ₀ φ₁ v with ⟨i, hi⟩ | ⟨i, hi⟩
    · exact hφ₀.2 i (mem_iUnion.mpr ⟨k, hi ▸ hvk⟩)
    · exact hφ₁.2 i (mem_iUnion.mpr ⟨k, hi ▸ hvk⟩)
  obtain ⟨B', hB'm, hAB', hB'ind⟩ := exists_measurableSet_relIndependent_superset hG
    (hΦ'a.image_of_continuous (continuous_apply s)) hind
  exact hΦ'pos ⟨fun _ => B', fun _ => ⟨hB'm, hB'ind⟩,
    fun φ hφ => ⟨s, 0, hAB' ⟨φ, hφ, rfl⟩⟩⟩

omit [PolishSpace α] [MeasurableSpace α] [BorelSpace α] in
/-- Analyticity of the plain combined family. -/
theorem analyticSet_comb_pairs {Φ : Set (ι → α)} (hΦa : AnalyticSet Φ)
    (comb : (ι → α) → (ι → α) → κ → α)
    (hcomb : Continuous fun p : (ι → α) × (ι → α) => comb p.1 p.2) :
    AnalyticSet {ψ : κ → α | ∃ φ₀ ∈ Φ, ∃ φ₁ ∈ Φ, ψ = comb φ₀ φ₁} := by
  have h : {ψ : κ → α | ∃ φ₀ ∈ Φ, ∃ φ₁ ∈ Φ, ψ = comb φ₀ φ₁} =
      (fun p : (ι → α) × (ι → α) => comb p.1 p.2) '' (Φ ×ˢ Φ) := by
    ext ψ
    constructor
    · rintro ⟨φ₀, h₀, φ₁, h₁, rfl⟩
      exact ⟨(φ₀, φ₁), ⟨h₀, h₁⟩, rfl⟩
    · rintro ⟨⟨φ₀, φ₁⟩, ⟨h₀, h₁⟩, rfl⟩
      exact ⟨φ₀, h₀, φ₁, h₁, rfl⟩
  rw [h]
  exact (hΦa.prod hΦa).image_of_continuous hcomb

omit [MeasurableSpace α] [BorelSpace α] in
/-- Analyticity of the combined family with a fresh edge constraint. -/
theorem analyticSet_comb_cross [Countable ι] (hG : AnalyticSet G)
    {Φ : Set (ι → α)} (hΦa : AnalyticSet Φ) (s : ι)
    (comb : (ι → α) → (ι → α) → κ → α)
    (hcomb : Continuous fun p : (ι → α) × (ι → α) => comb p.1 p.2) :
    AnalyticSet {ψ : κ → α | ∃ φ₀ ∈ Φ, ∃ φ₁ ∈ Φ, (φ₀ s, φ₁ s) ∈ G ∧ ψ = comb φ₀ φ₁} := by
  have hpre : AnalyticSet ((fun p : (ι → α) × (ι → α) => (p.1 s, p.2 s)) ⁻¹' G) :=
    hG.preimage (((continuous_apply s).comp continuous_fst).prodMk
      ((continuous_apply s).comp continuous_snd))
  have h : {ψ : κ → α | ∃ φ₀ ∈ Φ, ∃ φ₁ ∈ Φ, (φ₀ s, φ₁ s) ∈ G ∧ ψ = comb φ₀ φ₁} =
      (fun p : (ι → α) × (ι → α) => comb p.1 p.2) ''
        ((Φ ×ˢ Φ) ∩ (fun p : (ι → α) × (ι → α) => (p.1 s, p.2 s)) ⁻¹' G) := by
    ext ψ
    constructor
    · rintro ⟨φ₀, h₀, φ₁, h₁, hcr, rfl⟩
      exact ⟨(φ₀, φ₁), ⟨⟨h₀, h₁⟩, hcr⟩, rfl⟩
    · rintro ⟨⟨φ₀, φ₁⟩, ⟨⟨h₀, h₁⟩, hcr⟩, rfl⟩
      exact ⟨φ₀, h₀, φ₁, h₁, hcr, rfl⟩
  rw [h]
  exact ((hΦa.prod hΦa).inter hpre).image_of_continuous hcomb

end Combination

end

end _Consolidated_004

-- Source: InfinitaryLogic.Descriptive.GSGraph
section _Consolidated_005

/-!
# The graphs `G_S(2^ℕ)` and Miller's independence lemma

This file defines the graphs `G_S` on Cantor space associated to a set `S` of finite binary
words, and proves Miller's Proposition 6 ["The graph-theoretic approach to descriptive set
theory", BSL 18(4), 2012]: for *dense* `S` (every word extends into `S`), a non-meager set
with the Baire property contains a `G_S`-edge. Consequently every class of an equivalence
relation avoiding `G_S` is meager (`isMeagre_class_of_gSGraph_disjoint`), and in pullback
form (`isMeagre_pullback_class_of_gSGraph_hom`): a continuous `φ : 2^ℕ → α` that is a graph
homomorphism from `G_S` to the complement of a Borel equivalence relation `E` makes every
section `{b | E (φ a) (φ b)}` meager.

This is step 2 of the classical category route to Silver's theorem
(`InfinitaryLogic/Conditional/SilverCategoryRoute.lean`; see `docs/silver-phase2-route.md`):
combined with Kuratowski–Ulam (`isMeagre_of_isMeagre_sections`) and Mycielski
(`mycielski_cantor`), it reduces `CategoryReductionHypothesis` to exactly the classical
`G₀`-dichotomy.

## Definitions

* `prependWord w x`: the element of Cantor space starting with the word `w` and continuing
  with `x`; `wordCylinder w` is its range, the basic clopen set of sequences extending `w`.
* `GSGraph S y z`: `y = s ⌢ i ⌢ x` and `z = s ⌢ !i ⌢ x` for some `s ∈ S`, `i`, `x` — the
  two sequences extend the same `s ∈ S`, differ at position `s.length`, and share the tail.
* `DenseWords S`: every finite word has an extension in `S`.

## Proof of the independence lemma

By the Baire property, a non-meager `B` is comeager in some nonempty open set, hence in some
word cylinder `wordCylinder r`; pick `s ∈ S` extending `r`. The two injections
`prependWord (s ++ [i]) : 2^ℕ → wordCylinder (s ++ [i])` are continuous open maps, so the
sets of `x` with `prependWord (s ++ [i]) x ∉ B` are meager (`IsMeagre.preimage_of_isOpenMap`
applied to the part of the symmetric difference inside each child cylinder). A common point
`x` outside both meager sets yields the edge
`(prependWord (s ++ [false]) x, prependWord (s ++ [true]) x)` inside `B`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

/-! ### Words and word cylinders -/

/-- The element of Cantor space that starts with the finite word `w` and continues with `x`. -/
def prependWord (w : List Bool) (x : ℕ → Bool) : ℕ → Bool := fun n =>
  if n < w.length then w.getD n false else x (n - w.length)

theorem prependWord_apply_of_lt {w : List Bool} {n : ℕ} (h : n < w.length) (x : ℕ → Bool) :
    prependWord w x n = w.getD n false := ite_eq_left h

theorem prependWord_apply_of_le {w : List Bool} {n : ℕ} (h : w.length ≤ n) (x : ℕ → Bool) :
    prependWord w x n = x (n - w.length) := ite_eq_right (not_lt.mpr h)

/-- The basic clopen set of sequences extending the word `w`. -/
def wordCylinder (w : List Bool) : Set (ℕ → Bool) := Set.range (prependWord w)

theorem mem_wordCylinder_iff {w : List Bool} {y : ℕ → Bool} :
    y ∈ wordCylinder w ↔ ∀ n < w.length, y n = w.getD n false := by
  constructor
  · rintro ⟨x, rfl⟩ n hn
    exact prependWord_apply_of_lt hn x
  · intro h
    refine ⟨fun n => y (n + w.length), funext fun n => ?_⟩
    rcases lt_or_ge n w.length with hn | hn
    · rw [prependWord_apply_of_lt hn]
      exact (h n hn).symm
    · rw [prependWord_apply_of_le hn]
      congr 1
      omega

theorem prependWord_mem_wordCylinder (w : List Bool) (x : ℕ → Bool) :
    prependWord w x ∈ wordCylinder w := ⟨x, rfl⟩

theorem wordCylinder_subset_of_prefix {r s : List Bool} (h : r <+: s) :
    wordCylinder s ⊆ wordCylinder r := by
  obtain ⟨t, rfl⟩ := h
  intro y hy
  rw [mem_wordCylinder_iff] at hy ⊢
  intro n hn
  rw [← List.getD_append r t false n hn]
  exact hy n (by rw [List.length_append]; omega)

theorem isOpen_wordCylinder (w : List Bool) : IsOpen (wordCylinder w) := by
  have h : wordCylinder w =
      ⋂ n ∈ Finset.range w.length, {y : ℕ → Bool | y n = w.getD n false} := by
    ext y
    simp only [mem_wordCylinder_iff, List.getD_eq_getElem?_getD, Finset.mem_range, mem_iInter,
        mem_ofPred_eq]
  rw [h]
  refine isOpen_biInter_finset fun n _ => ?_
  have hpre : {y : ℕ → Bool | y n = w.getD n false} =
      (fun y : ℕ → Bool => y n) ⁻¹' {w.getD n false} := rfl
  rw [hpre]
  exact IsOpen.preimage (continuous_apply n) (isOpen_discrete _)

theorem continuous_prependWord (w : List Bool) : Continuous (prependWord w) := by
  refine continuous_pi fun n => ?_
  rcases lt_or_ge n w.length with hn | hn
  · have h : (fun x : ℕ → Bool => prependWord w x n) = fun _ => w.getD n false :=
      funext fun x => prependWord_apply_of_lt hn x
    rw [h]
    exact continuous_const
  · have h : (fun x : ℕ → Bool => prependWord w x n) = fun x => x (n - w.length) :=
      funext fun x => prependWord_apply_of_le hn x
    rw [h]
    exact continuous_apply _

theorem image_prependWord_cylinder (w : List Bool) (x : ℕ → Bool) (n : ℕ) :
    prependWord w '' PiNat.cylinder x n = PiNat.cylinder (prependWord w x) (w.length + n) := by
  ext z
  constructor
  · rintro ⟨y, hy, rfl⟩
    rw [PiNat.mem_cylinder_iff]
    intro i hi
    rcases lt_or_ge i w.length with hiw | hiw
    · rw [prependWord_apply_of_lt hiw, prependWord_apply_of_lt hiw]
    · rw [prependWord_apply_of_le hiw, prependWord_apply_of_le hiw]
      exact PiNat.mem_cylinder_iff.mp hy _ (by omega)
  · intro hz
    refine ⟨fun k => z (k + w.length), ?_, funext fun i => ?_⟩
    · rw [PiNat.mem_cylinder_iff]
      intro i hi
      have h := PiNat.mem_cylinder_iff.mp hz (i + w.length) (by omega)
      rw [prependWord_apply_of_le (by omega)] at h
      simpa only [add_tsub_cancel_right] using h
    · rcases lt_or_ge i w.length with hiw | hiw
      · rw [prependWord_apply_of_lt hiw]
        have h := PiNat.mem_cylinder_iff.mp hz i (by omega)
        rw [prependWord_apply_of_lt hiw] at h
        exact h.symm
      · rw [prependWord_apply_of_le hiw]
        congr 1
        omega

theorem isOpenMap_prependWord (w : List Bool) : IsOpenMap (prependWord w) := by
  rw [(PiNat.isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).isOpenMap_iff]
  rintro s ⟨x, n, rfl⟩
  rw [image_prependWord_cylinder]
  exact PiNat.isOpen_cylinder _ _ _

/-- The word formed by the first `n` values of `x`. -/
def wordOf (x : ℕ → Bool) (n : ℕ) : List Bool := List.ofFn fun i : Fin n => x i

@[simp] theorem length_wordOf (x : ℕ → Bool) (n : ℕ) : (wordOf x n).length = n :=
  List.length_ofFn

theorem getD_wordOf {x : ℕ → Bool} {n i : ℕ} (h : i < n) :
    (wordOf x n).getD i false = x i := by
  rw [List.getD_eq_getElem _ _ (by simpa using h)]
  simp only [wordOf, List.getElem_ofFn]

theorem wordCylinder_wordOf (x : ℕ → Bool) (n : ℕ) :
    wordCylinder (wordOf x n) = PiNat.cylinder x n := by
  ext y
  rw [mem_wordCylinder_iff, PiNat.mem_cylinder_iff]
  constructor
  · intro h i hi
    rw [← getD_wordOf (x := x) hi]
    exact h i (by simpa using hi)
  · intro h i hi
    rw [getD_wordOf (by simpa using hi)]
    exact h i (by simpa using hi)

/-! ### The graphs `G_S` -/

/-- The graph `G_S(2^ℕ)` on Cantor space associated to a set `S` of finite binary words:
edges connect `s ⌢ i ⌢ x` and `s ⌢ !i ⌢ x` for `s ∈ S`. -/
def GSGraph (S : Set (List Bool)) (y z : ℕ → Bool) : Prop :=
  ∃ s ∈ S, ∃ i : Bool, ∃ x : ℕ → Bool,
    y = prependWord (s ++ [i]) x ∧ z = prependWord (s ++ [!i]) x

/-- A set of words is dense if every word has an extension in it. -/
def DenseWords (S : Set (List Bool)) : Prop :=
  ∀ r : List Bool, ∃ s ∈ S, r <+: s

/-- A set of words is sparse if it contains at most one word of each length. The graphs
`G_S` for sparse `S` are acyclic, and the `G₀`-dichotomy holds for them. -/
def SparseWords (S : Set (List Bool)) : Prop :=
  ∀ ⦃s⦄, s ∈ S → ∀ ⦃t⦄, t ∈ S → s.length = t.length → s = t

/-! ### A canonical dense and sparse set of words -/

/-- An enumeration of all finite binary words. -/
def wordEnum (n : ℕ) : List Bool := (Encodable.decode (α := List Bool) n).getD []

theorem wordEnum_encode (w : List Bool) : wordEnum (Encodable.encode w) = w := by
  simp only [wordEnum, Encodable.encodek, Option.getD_some]

/-- Pad a word with `false` up to length `n`. -/
def padTo (w : List Bool) (n : ℕ) : List Bool := w ++ List.replicate (n - w.length) false

theorem length_padTo {w : List Bool} {n : ℕ} (h : w.length ≤ n) : (padTo w n).length = n := by
  simp only [padTo, List.length_append, List.length_replicate]
  omega

theorem prefix_padTo (w : List Bool) (n : ℕ) : w <+: padTo w n := ⟨_, rfl⟩

/-- A strictly increasing length schedule dominating the word enumeration. -/
def canonicalLen : ℕ → ℕ
  | 0 => (wordEnum 0).length
  | n + 1 => max (wordEnum (n + 1)).length (canonicalLen n + 1)

theorem le_canonicalLen (n : ℕ) : (wordEnum n).length ≤ canonicalLen n := by
  cases n with
  | zero => exact le_rfl
  | succ _ => exact le_max_left _ _

theorem canonicalLen_strictMono : StrictMono canonicalLen :=
  strictMono_nat_of_lt_succ fun _ =>
    lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)

/-- The `n`-th canonical word: the `n`-th word of the enumeration, padded to the `n`-th
length of the schedule. -/
def canonicalWord (n : ℕ) : List Bool := padTo (wordEnum n) (canonicalLen n)

theorem length_canonicalWord (n : ℕ) : (canonicalWord n).length = canonicalLen n :=
  length_padTo (le_canonicalLen n)

/-- The canonical dense and sparse set of finite binary words. -/
def canonicalS : Set (List Bool) := Set.range canonicalWord

theorem denseWords_canonicalS : DenseWords canonicalS := by
  intro r
  refine ⟨canonicalWord (Encodable.encode r), ⟨_, rfl⟩, ?_⟩
  rw [canonicalWord, wordEnum_encode]
  exact prefix_padTo _ _

theorem sparseWords_canonicalS : SparseWords canonicalS := by
  rintro s ⟨m, rfl⟩ t ⟨n, rfl⟩ hlen
  rw [length_canonicalWord, length_canonicalWord] at hlen
  rw [canonicalLen_strictMono.injective hlen]

/-! ### Miller's independence lemma (Prop. 6) -/

/-- **Miller, Prop. 6**: for a dense set `S` of words, a non-meager set with the Baire
property contains a `G_S`-edge (it is not `G_S`-independent). -/
theorem exists_gSGraph_edge_of_not_isMeagre
    {S : Set (List Bool)} (hS : DenseWords S)
    {B : Set (ℕ → Bool)} (hB : BaireMeasurableSet B) (hBnm : ¬ IsMeagre B) :
    ∃ y ∈ B, ∃ z ∈ B, GSGraph S y z := by
  classical
  -- Localization: B is comeager in some word cylinder
  obtain ⟨W, hW_open, hBW⟩ := hB.residualEq_isOpen
  have hsym : IsMeagre {p : ℕ → Bool | ¬(p ∈ B ↔ p ∈ W)} := by
    rw [IsMeagre, compl_ofPred]
    simp only [not_not]
    exact Filter.eventuallyEqSet_iff.mp hBW
  have hW_ne : W.Nonempty := by
    rcases W.eq_empty_or_nonempty with rfl | h
    · exact (hBnm (hsym.mono fun p hp => by simp [hp])).elim
    · exact h
  obtain ⟨x₀, hx₀⟩ := hW_ne
  obtain ⟨V, ⟨x₁, n, rfl⟩, hx₀V, hVW⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).exists_subset_of_mem_open
      hx₀ hW_open
  have hrW : wordCylinder (wordOf x₁ n) ⊆ W := by
    rw [wordCylinder_wordOf]
    exact hVW
  -- Extend into S
  obtain ⟨s, hsS, hrs⟩ := hS (wordOf x₁ n)
  -- The set of x missing B through either child injection is meager
  have hkey : ∀ i : Bool,
      IsMeagre (prependWord (s ++ [i]) ⁻¹' (wordCylinder (s ++ [i]) \ B)) := by
    intro i
    refine IsMeagre.preimage_of_isOpenMap (continuous_prependWord _)
      (isOpenMap_prependWord _) (hsym.mono ?_)
    rintro p ⟨hpc, hpB⟩
    have hpW : p ∈ W :=
      hrW (wordCylinder_subset_of_prefix (hrs.trans ⟨[i], rfl⟩) hpc)
    simp only [mem_ofPred_eq]
    intro h
    exact hpB (h.mpr hpW)
  -- A common point avoiding both meager sets
  have hne : ((prependWord (s ++ [false]) ⁻¹' (wordCylinder (s ++ [false]) \ B)) ∪
      (prependWord (s ++ [true]) ⁻¹' (wordCylinder (s ++ [true]) \ B)))ᶜ.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty
      (h ▸ (hkey false).union (hkey true))
  obtain ⟨x, hx⟩ := hne
  rw [mem_compl_iff, mem_union, not_or] at hx
  have hmem : ∀ i : Bool, prependWord (s ++ [i]) x ∈ B := by
    intro i
    have hin : prependWord (s ++ [i]) x ∈ wordCylinder (s ++ [i]) :=
      prependWord_mem_wordCylinder _ _
    cases i
    · by_contra hB'
      exact hx.1 ⟨hin, hB'⟩
    · by_contra hB'
      exact hx.2 ⟨hin, hB'⟩
  exact ⟨prependWord (s ++ [false]) x, hmem false, prependWord (s ++ [true]) x, hmem true,
    s, hsS, false, x, rfl, rfl⟩

/-- For dense `S`, every class of an equivalence relation disjoint from `G_S` (with Baire
measurable classes) is meager. -/
theorem isMeagre_class_of_gSGraph_disjoint
    {S : Set (List Bool)} (hS : DenseWords S) (E : Setoid (ℕ → Bool))
    (hBP : ∀ a : ℕ → Bool, BaireMeasurableSet {b : ℕ → Bool | E.r a b})
    (hhom : ∀ y z : ℕ → Bool, GSGraph S y z → ¬ E.r y z) (a : ℕ → Bool) :
    IsMeagre {b : ℕ → Bool | E.r a b} := by
  by_contra hnm
  obtain ⟨y, hy, z, hz, hedge⟩ := exists_gSGraph_edge_of_not_isMeagre hS (hBP a) hnm
  exact hhom y z hedge (E.iseqv.trans (E.iseqv.symm hy) hz)

/-- **Pullback form (the deliverable for the category route)**: if `φ : 2^ℕ → α` is
continuous and a graph homomorphism from `G_S` (with `S` dense) to the complement of a Borel
equivalence relation `E`, then every pullback section `{b | E (φ a) (φ b)}` is meager.
Combined with Kuratowski–Ulam this makes the pullback relation meager, and with Mycielski it
produces the perfect antichain; the missing input is exactly the classical `G₀`-dichotomy
producing `φ`. -/
theorem isMeagre_pullback_class_of_gSGraph_hom
    {α : Type*} [TopologicalSpace α] [SecondCountableTopology α]
    [MeasurableSpace α] [BorelSpace α]
    (E : Setoid α) (hE : MeasurableSet {p : α × α | E.r p.1 p.2})
    {S : Set (List Bool)} (hS : DenseWords S)
    {φ : (ℕ → Bool) → α} (hφ : Continuous φ)
    (hhom : ∀ y z : ℕ → Bool, GSGraph S y z → ¬ E.r (φ y) (φ z)) (a : ℕ → Bool) :
    IsMeagre {b : ℕ → Bool | E.r (φ a) (φ b)} := by
  let E' : Setoid (ℕ → Bool) :=
    ⟨fun x y => E.r (φ x) (φ y),
      ⟨fun _ => E.iseqv.refl _,
       fun h => E.iseqv.symm h,
       fun h h' => E.iseqv.trans h h'⟩⟩
  have hBP : ∀ a : ℕ → Bool, BaireMeasurableSet {b : ℕ → Bool | E'.r a b} := by
    intro a
    have hmeas : Measurable fun b : ℕ → Bool => (φ a, φ b) :=
      (continuous_const.prodMk hφ).measurable
    exact (hmeas hE).baireMeasurableSet
  exact isMeagre_class_of_gSGraph_disjoint hS E' hBP hhom a

end

end _Consolidated_005

-- Source: InfinitaryLogic.Descriptive.G0Fusion
section _Consolidated_006

/-!
# Fusion for the `G₀`-dichotomy: level objects and edge bookkeeping

Infrastructure for the fusion recursion of the classical `G₀`-dichotomy (2C-b sub-block 4;
see `docs/silver-phase2-route.md`), building on the positivity machinery of
`InfinitaryLogic/Descriptive/G0Dichotomy.lean`:

* **Finite-word API**: coercion-tame access lemmas for `Fin.snoc`
  (`snoc_apply_of_lt`/`snoc_apply_last`), level restrictions `restr n x` of branches with
  `restr_succ`, and canonical-word vertices `cvert m n`.
* **Edge bookkeeping**: `LvlEdgeAt m n u v` is the oriented level-`n` trace of the
  `GSGraph canonicalS` edge created by `canonicalWord m`. The three structural lemmas:
  `lvlEdgeAt_fresh` (the cross pair at the level just past the word), `lvlEdgeAt_succ_elim`
  (every level-`(n+1)` edge is the fresh cross pair or the `snoc` of a level-`n` edge),
  and `lvlEdgeAt_restr` (restrictions of a `GSGraph` edge pair are level edges), with
  `gsGraph_oriented` translating `GSGraph` edges into oriented prepended form.
* **Witness words**: `prepw c w` prepends a finite `ℕ`-word to a Baire-space point;
  `WitSet g u v c` is the (analytic) set of assignments whose `(u, v)`-value pair is
  `g`-witnessed through the cylinder of `c`, with `witSet_cover` feeding the positivity
  pigeonhole (`exists_not_smallFam_inter`) to extend witness words one coordinate at a
  time (`exists_extend_witnesses`, a fold over the finitely many tracked edges).
* **Vertex shrinking**: `exists_shrink` restricts a positive analytic family so that all
  members are uniformly `(1/2)^n`-close at every vertex, by the pigeonhole over a countable
  cover of `α` by small balls.

On top of these, the final section builds the fusion recursion itself: the `FusionStage`
tower (`exists_fusionStage_zero`, `exists_fusionStage_succ`, `fusionTower`) and the limit
extraction `exists_gsGraph_hom` — the classical `G₀`-dichotomy construction completing
Silver's theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function MeasureTheory

namespace G0Fusion

/-! ### Finite-word API -/

theorem snoc_apply_mk_of_lt {n : ℕ} (u : Fin n → Bool) (i : Bool) {j : ℕ} (hj : j < n)
    (hj' : j < n + 1) : (Fin.snoc u i : Fin (n + 1) → Bool) ⟨j, hj'⟩ = u ⟨j, hj⟩ := by
  have h : (⟨j, hj'⟩ : Fin (n + 1)) = Fin.castSucc ⟨j, hj⟩ := by
    ext
    simp only [Fin.castSucc_mk]
  rw [h, Fin.snoc_castSucc]

/-- Coercion-tame access below the last position. -/
theorem snoc_apply_lt {n : ℕ} (u : Fin n → Bool) (i : Bool) (j : Fin (n + 1))
    (hj : (j : ℕ) < n) : (Fin.snoc u i : Fin (n + 1) → Bool) j = u ⟨j, hj⟩ := by
  rcases j with ⟨j, hj'⟩
  exact snoc_apply_mk_of_lt u i hj hj'

/-- Coercion-tame access at the last position. -/
theorem snoc_apply_eq {n : ℕ} (u : Fin n → Bool) (i : Bool) (j : Fin (n + 1))
    (hj : (j : ℕ) = n) : (Fin.snoc u i : Fin (n + 1) → Bool) j = i := by
  have h : j = Fin.last n := Fin.ext (by simpa only [Fin.val_last] using hj)
  rw [h, Fin.snoc_last]

/-- The level-`n` restriction of an infinite branch. -/
def restr (n : ℕ) (x : ℕ → Bool) : Fin n → Bool := fun j => x j

theorem restr_succ (n : ℕ) (x : ℕ → Bool) :
    restr (n + 1) x = Fin.snoc (restr n x) (x n) := by
  funext j
  rcases lt_or_ge (j : ℕ) n with hj | hj
  · rw [snoc_apply_lt _ _ j hj]
    rfl
  · have hjn : (j : ℕ) = n := by
      have := j.isLt
      omega
    rw [snoc_apply_eq _ _ j hjn]
    show x (j : ℕ) = x n
    rw [hjn]

theorem restr_eq_restr_of_mem_cylinder {x y : ℕ → Bool} {N : ℕ}
    (h : y ∈ PiNat.cylinder x N) : restr N y = restr N x :=
  funext fun j => PiNat.mem_cylinder_iff.mp h j j.2

/-- The canonical word `m` as a level-`n` vertex (positions beyond the word read `false`). -/
def cvert (m n : ℕ) : Fin n → Bool := fun j => (canonicalWord m).getD j false

/-! ### Edge bookkeeping -/

/-- The oriented level-`n` trace of the `GSGraph canonicalS` edge created by the canonical
word `m`: both vertices extend the word, the cross position carries `false` on the left and
`true` on the right, and the tails agree. -/
def LvlEdgeAt (m n : ℕ) (u v : Fin n → Bool) : Prop :=
  canonicalLen m + 1 ≤ n ∧
  (∀ j : Fin n, (j : ℕ) < canonicalLen m →
    u j = (canonicalWord m).getD j false ∧ v j = (canonicalWord m).getD j false) ∧
  (∀ j : Fin n, (j : ℕ) = canonicalLen m → u j = false ∧ v j = true) ∧
  (∀ j : Fin n, canonicalLen m < (j : ℕ) → u j = v j)

/-- The fresh cross pair at the level just past the canonical word. -/
theorem lvlEdgeAt_fresh (m n : ℕ) (h : canonicalLen m = n) :
    LvlEdgeAt m (n + 1) (Fin.snoc (cvert m n) false) (Fin.snoc (cvert m n) true) := by
  refine ⟨by omega, ?_, ?_, ?_⟩
  · intro j hjm
    have hjn : (j : ℕ) < n := by omega
    rw [snoc_apply_lt _ _ j hjn, snoc_apply_lt _ _ j hjn]
    exact ⟨rfl, rfl⟩
  · intro j hjm
    have hjn : (j : ℕ) = n := by omega
    rw [snoc_apply_eq _ _ j hjn, snoc_apply_eq _ _ j hjn]
    exact ⟨rfl, rfl⟩
  · intro j hjm
    have := j.isLt
    exact absurd hjm (by omega)

/-- Every level-`(n + 1)` edge is the fresh cross pair (when the word has length exactly
`n`) or the `snoc` of a level-`n` edge by a common last bit. -/
theorem lvlEdgeAt_succ_elim {m n : ℕ} {u v : Fin (n + 1) → Bool}
    (h : LvlEdgeAt m (n + 1) u v) :
    (canonicalLen m = n ∧ u = Fin.snoc (cvert m n) false ∧ v = Fin.snoc (cvert m n) true) ∨
    (canonicalLen m + 1 ≤ n ∧ u (Fin.last n) = v (Fin.last n) ∧
      LvlEdgeAt m n (Fin.init u) (Fin.init v)) := by
  obtain ⟨hle, hword, hcross, htail⟩ := h
  have hLn : canonicalLen m ≤ n := by omega
  rcases eq_or_lt_of_le hLn with heq | hlt
  · left
    have hu : ∀ b : Bool, ∀ w : Fin (n + 1) → Bool,
        (∀ j : Fin (n + 1), (j : ℕ) < canonicalLen m →
          w j = (canonicalWord m).getD j false) →
        (∀ j : Fin (n + 1), (j : ℕ) = canonicalLen m → w j = b) →
        w = Fin.snoc (cvert m n) b := by
      intro b w hw hwc
      funext j
      rcases lt_or_ge (j : ℕ) n with hjn | hjn
      · rw [snoc_apply_lt _ _ j hjn]
        exact hw j (by omega)
      · have hjeq : (j : ℕ) = n := by
          have := j.isLt
          omega
        rw [snoc_apply_eq _ _ j hjeq]
        exact hwc j (by omega)
    exact ⟨heq, hu false u (fun j hj => (hword j hj).1) (fun j hj => (hcross j hj).1),
      hu true v (fun j hj => (hword j hj).2) (fun j hj => (hcross j hj).2)⟩
  · right
    refine ⟨by omega, htail (Fin.last n) (by simp only [Fin.val_last]; omega), by omega, ?_, ?_, ?_⟩
    · intro j hjm
      exact hword (Fin.castSucc j) (by simpa only [Fin.val_castSucc] using hjm)
    · intro j hjm
      exact hcross (Fin.castSucc j) (by simpa only [Fin.val_castSucc] using hjm)
    · intro j hjm
      exact htail (Fin.castSucc j) (by simpa only [Fin.val_castSucc] using hjm)

/-- The `snoc` of a level edge by a common last bit is a level edge. -/
theorem lvlEdgeAt_snoc {m n : ℕ} {u v : Fin n → Bool} (h : LvlEdgeAt m n u v) (i : Bool) :
    LvlEdgeAt m (n + 1) (Fin.snoc u i) (Fin.snoc v i) := by
  obtain ⟨hle, hword, hcross, htail⟩ := h
  refine ⟨by omega, ?_, ?_, ?_⟩
  · intro j hjm
    have hjn : (j : ℕ) < n := by omega
    rw [snoc_apply_lt _ _ j hjn, snoc_apply_lt _ _ j hjn]
    exact hword ⟨j, hjn⟩ hjm
  · intro j hjm
    have hjn : (j : ℕ) < n := by omega
    rw [snoc_apply_lt _ _ j hjn, snoc_apply_lt _ _ j hjn]
    exact hcross ⟨j, hjn⟩ hjm
  · intro j hjm
    rcases lt_or_ge (j : ℕ) n with hjn | hjn
    · rw [snoc_apply_lt _ _ j hjn, snoc_apply_lt _ _ j hjn]
      exact htail ⟨j, hjn⟩ hjm
    · have hjeq : (j : ℕ) = n := by
        have := j.isLt
        omega
      rw [snoc_apply_eq _ _ j hjeq, snoc_apply_eq _ _ j hjeq]

/-- The level restrictions of an oriented `GSGraph` edge pair are level edges. -/
theorem lvlEdgeAt_restr {m n : ℕ} (h : canonicalLen m + 1 ≤ n) (x : ℕ → Bool) :
    LvlEdgeAt m n
      (restr n (prependWord (canonicalWord m ++ [false]) x))
      (restr n (prependWord (canonicalWord m ++ [true]) x)) := by
  have hlen : ∀ b : Bool, (canonicalWord m ++ [b]).length = canonicalLen m + 1 := by
    intro b
    simp [length_canonicalWord]
  refine ⟨h, ?_, ?_, ?_⟩
  · intro j hjm
    constructor <;>
    · show prependWord _ x (j : ℕ) = _
      rw [prependWord_apply_of_lt (by rw [hlen]; omega),
        List.getD_append _ _ _ _ (by rw [length_canonicalWord]; exact hjm)]
  · intro j hjm
    constructor <;>
    · show prependWord _ x (j : ℕ) = _
      rw [prependWord_apply_of_lt (by rw [hlen]; omega), hjm,
        List.getD_append_right _ _ _ _ (by rw [length_canonicalWord])]
      simp [length_canonicalWord]
  · intro j hjm
    show prependWord _ x (j : ℕ) = prependWord _ x (j : ℕ)
    rw [prependWord_apply_of_le (by rw [hlen]; omega),
      prependWord_apply_of_le (by rw [hlen]; omega), hlen, hlen]

/-- Every `GSGraph canonicalS` edge comes from a canonical word in one of the two
orientations. -/
theorem gsGraph_oriented {y z : ℕ → Bool} (h : GSGraph canonicalS y z) :
    ∃ m, ∃ x : ℕ → Bool,
      (y = prependWord (canonicalWord m ++ [false]) x ∧
        z = prependWord (canonicalWord m ++ [true]) x) ∨
      (y = prependWord (canonicalWord m ++ [true]) x ∧
        z = prependWord (canonicalWord m ++ [false]) x) := by
  obtain ⟨s, hs, i, x, hy, hz⟩ := h
  obtain ⟨m, rfl⟩ := hs
  cases i
  · exact ⟨m, x, Or.inl ⟨hy, by simpa only [Bool.not_false] using hz⟩⟩
  · exact ⟨m, x, Or.inr ⟨hy, by simpa only [Bool.not_true] using hz⟩⟩

/-! ### Witness words in Baire space -/

/-- Prepend a finite `ℕ`-word to a point of Baire space. -/
def prepw (c : List ℕ) (w : ℕ → ℕ) : ℕ → ℕ := fun j =>
  if j < c.length then c.getD j 0 else w (j - c.length)

theorem prepw_apply_of_lt {c : List ℕ} {j : ℕ} (h : j < c.length) (w : ℕ → ℕ) :
    prepw c w j = c.getD j 0 := ite_eq_left h

theorem prepw_apply_of_le {c : List ℕ} {j : ℕ} (h : c.length ≤ j) (w : ℕ → ℕ) :
    prepw c w j = w (j - c.length) := ite_eq_right (not_lt.mpr h)

theorem prepw_nil (w : ℕ → ℕ) : prepw [] w = w :=
  funext fun j => by simp only [prepw, List.length_nil, not_lt_zero, ↓reduceIte, tsub_zero]

theorem continuous_prepw (c : List ℕ) : Continuous (prepw c) := by
  refine continuous_pi fun j => ?_
  rcases lt_or_ge j c.length with hj | hj
  · have h : (fun w : ℕ → ℕ => prepw c w j) = fun _ => c.getD j 0 :=
      funext fun w => prepw_apply_of_lt hj w
    rw [h]
    exact continuous_const
  · have h : (fun w : ℕ → ℕ => prepw c w j) = fun w => w (j - c.length) :=
      funext fun w => prepw_apply_of_le hj w
    rw [h]
    exact continuous_apply _

/-- Splitting off the head of the tail extends the word. -/
theorem prepw_append_head (c : List ℕ) (w : ℕ → ℕ) :
    prepw (c ++ [w 0]) (fun j => w (j + 1)) = prepw c w := by
  funext j
  rcases lt_trichotomy j c.length with h | h | h
  · rw [prepw_apply_of_lt (by simp; omega), prepw_apply_of_lt h,
      List.getD_append _ _ _ _ h]
  · subst h
    rw [prepw_apply_of_lt (by simp), prepw_apply_of_le le_rfl,
      List.getD_append_right _ _ _ _ le_rfl]
    simp only [tsub_self, List.getD_eq_getElem?_getD, List.length_cons, List.length_nil, zero_add,
        Order.lt_one_iff, getElem?_pos, List.getElem_cons_zero, Option.getD_some]
  · rw [prepw_apply_of_le (by simp; omega), prepw_apply_of_le (by omega)]
    simp only [List.length_append, List.length_singleton]
    congr 1
    omega

theorem getD_of_prefix {c d : List ℕ} (h : c <+: d) {j : ℕ} (hj : j < c.length) :
    d.getD j 0 = c.getD j 0 := by
  obtain ⟨t, rfl⟩ := h
  exact List.getD_append _ _ _ _ hj

/-! ### Witness-constraint sets -/

section WitSet

variable {α : Type*} [TopologicalSpace α] [PolishSpace α]
variable {ι : Type*} [Countable ι]

/-- The set of assignments whose `(u, v)`-value pair is `g`-witnessed through the cylinder
of the word `c`. -/
def WitSet (g : (ℕ → ℕ) → α × α) (u v : ι) (c : List ℕ) : Set (ι → α) :=
  {φ | ∃ w : ℕ → ℕ, g (prepw c w) = (φ u, φ v)}

theorem analyticSet_witSet {g : (ℕ → ℕ) → α × α} (hg : Continuous g) (u v : ι)
    (c : List ℕ) : AnalyticSet (WitSet g u v c) := by
  have hclosed : IsClosed {p : (ι → α) × (ℕ → ℕ) | g (prepw c p.2) = (p.1 u, p.1 v)} :=
    isClosed_eq (hg.comp ((continuous_prepw c).comp continuous_snd))
      (((continuous_apply u).comp continuous_fst).prodMk
        ((continuous_apply v).comp continuous_fst))
  have h : WitSet g u v c =
      Prod.fst '' {p : (ι → α) × (ℕ → ℕ) | g (prepw c p.2) = (p.1 u, p.1 v)} := by
    ext φ
    constructor
    · rintro ⟨w, hw⟩
      exact ⟨(φ, w), hw, rfl⟩
    · rintro ⟨⟨φ', w⟩, hw, rfl⟩
      exact ⟨w, hw⟩
  rw [h]
  exact hclosed.analyticSet.image_of_continuous continuous_fst

omit [TopologicalSpace α] [PolishSpace α] [Countable ι] in
/-- Witnessed families are covered by the one-step extensions of the witness word. -/
theorem witSet_cover {g : (ℕ → ℕ) → α × α} {u v : ι} {c : List ℕ} {Φ : Set (ι → α)}
    (hwit : ∀ φ ∈ Φ, φ ∈ WitSet g u v c) :
    Φ ⊆ ⋃ k : ℕ, WitSet g u v (c ++ [k]) := by
  intro φ hφ
  obtain ⟨w, hw⟩ := hwit φ hφ
  refine mem_iUnion.mpr ⟨w 0, ⟨fun j => w (j + 1), ?_⟩⟩
  rw [prepw_append_head]
  exact hw

end WitSet

/-! ### Pigeonhole over countable index types -/

theorem exists_not_smallFam_inter' {α : Type*} [MeasurableSpace α] {G : Set (α × α)}
    {ι : Type*} {Φ : Set (ι → α)} (hΦ : ¬ SmallFam G Φ)
    {κ : Type*} [Countable κ] [Nonempty κ] {Ψ : κ → Set (ι → α)}
    (hcov : Φ ⊆ ⋃ c : κ, Ψ c) :
    ∃ c : κ, ¬ SmallFam G (Φ ∩ Ψ c) := by
  obtain ⟨f, hf⟩ := exists_surjective_nat κ
  have hcov' : Φ ⊆ ⋃ n : ℕ, Ψ (f n) := by
    intro φ hφ
    obtain ⟨c, hc⟩ := mem_iUnion.mp (hcov hφ)
    obtain ⟨n, rfl⟩ := hf c
    exact mem_iUnion.mpr ⟨n, hc⟩
  obtain ⟨n, hn⟩ := exists_not_smallFam_inter hΦ hcov'
  exact ⟨f n, hn⟩

/-! ### Vertex shrinking -/

section Shrink

variable {α : Type*} [MetricSpace α] [SecondCountableTopology α] [CompleteSpace α]
  [MeasurableSpace α] [BorelSpace α]

omit [CompleteSpace α] in
/-- A countable cover of a separable metric space by measurable sets of diameter at most
`(1/2)^n`. -/
theorem exists_smallOpens [Nonempty α] (n : ℕ) :
    ∃ O : ℕ → Set α, (∀ k, MeasurableSet (O k)) ∧ (∀ x : α, ∃ k, x ∈ O k) ∧
      ∀ k, ∀ a ∈ O k, ∀ b ∈ O k, dist a b ≤ (1 / 2) ^ n := by
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense α
  obtain ⟨e, he⟩ := hDc.exists_eq_range hDd.nonempty
  refine ⟨fun k => Metric.ball (e k) ((1 / 2) ^ (n + 2)), fun k =>
    Metric.isOpen_ball.measurableSet, ?_, ?_⟩
  · intro x
    obtain ⟨d, hd, hdD⟩ := Metric.dense_iff.mp hDd x ((1 / 2) ^ (n + 2)) (by positivity)
    rw [he] at hdD
    obtain ⟨k, rfl⟩ := hdD
    refine ⟨k, Metric.mem_ball.mpr ?_⟩
    rw [dist_comm]
    exact Metric.mem_ball.mp hd
  · intro k a ha b hb
    rw [Metric.mem_ball] at ha hb
    calc dist a b ≤ dist a (e k) + dist (e k) b := dist_triangle _ _ _
      _ ≤ (1 / 2) ^ (n + 2) + (1 / 2) ^ (n + 2) := by
          rw [dist_comm (e k) b]
          exact add_le_add ha.le hb.le
      _ ≤ (1 / 2) ^ n := by
          rw [pow_succ, pow_succ]
          nlinarith [pow_pos (by norm_num : (0:ℝ) < 1/2) n]

/-- **Vertex shrinking**: a positive analytic family can be refined to a positive analytic
subfamily whose members are uniformly `(1/2)^n`-close at every vertex. -/
theorem exists_shrink {G : Set (α × α)} {ι : Type*} [Finite ι] [Nonempty α]
    {Φ : Set (ι → α)} (hana : AnalyticSet Φ) (hpos : ¬ SmallFam G Φ) (n : ℕ) :
    ∃ Φ' : Set (ι → α), Φ' ⊆ Φ ∧ AnalyticSet Φ' ∧ ¬ SmallFam G Φ' ∧
      ∀ φ ∈ Φ', ∀ φ' ∈ Φ', ∀ u, dist (φ u) (φ' u) ≤ (1 / 2) ^ n := by
  classical
  obtain ⟨O, hOm, hOcov, hOdiam⟩ := exists_smallOpens (α := α) n
  set Ψ : (ι → ℕ) → Set (ι → α) := fun c => {φ | ∀ u, φ u ∈ O (c u)} with hΨ
  have hcov : Φ ⊆ ⋃ c : ι → ℕ, Ψ c := by
    intro φ hφ
    choose c hc using fun u => hOcov (φ u)
    exact mem_iUnion.mpr ⟨c, hc⟩
  obtain ⟨c, hc⟩ := exists_not_smallFam_inter' hpos hcov
  have hΨm : MeasurableSet (Ψ c) := by
    have h : Ψ c = ⋂ u, (fun φ : ι → α => φ u) ⁻¹' O (c u) := by
      ext φ
      simp only [hΨ, mem_ofPred_eq, mem_iInter, mem_preimage]
    rw [h]
    exact MeasurableSet.iInter fun u => measurable_pi_apply u (hOm (c u))
  refine ⟨Φ ∩ Ψ c, inter_subset_left, hana.inter_measurableSet hΨm, hc, ?_⟩
  rintro φ ⟨-, hφ⟩ φ' ⟨-, hφ'⟩ u
  exact hOdiam (c u) _ (hφ u) _ (hφ' u)

end Shrink

/-! ### Witness extension fold -/

section WitnessFold

variable {α : Type*} [TopologicalSpace α] [PolishSpace α]
  [MeasurableSpace α] [BorelSpace α]
variable {ι : Type*} [Countable ι] [DecidableEq ι]

omit [BorelSpace α] in
/-- **Witness extension**: given a positive analytic family whose tracked edge pairs are
all witnessed at their current words, the family can be refined to a positive analytic
subfamily with every tracked witness word properly extended. -/
theorem exists_extend_witnesses {G : Set (α × α)}
    {g : (ℕ → ℕ) → α × α} (hg : Continuous g)
    (L : List (ι × ι)) (hnodup : L.Nodup)
    {Φ : Set (ι → α)} (hana : AnalyticSet Φ) (hpos : ¬ SmallFam G Φ)
    (c₀ : ι × ι → List ℕ)
    (hwit : ∀ p ∈ L, ∀ φ ∈ Φ, φ ∈ WitSet g p.1 p.2 (c₀ p)) :
    ∃ (Φ' : Set (ι → α)) (c' : ι × ι → List ℕ), Φ' ⊆ Φ ∧ AnalyticSet Φ' ∧
      ¬ SmallFam G Φ' ∧
      (∀ p ∈ L, c₀ p <+: c' p ∧ (c₀ p).length < (c' p).length ∧
        ∀ φ ∈ Φ', φ ∈ WitSet g p.1 p.2 (c' p)) ∧
      (∀ p ∉ L, c' p = c₀ p) := by
  classical
  induction L generalizing Φ with
  | nil => exact ⟨Φ, c₀, subset_rfl, hana, hpos, by simp, fun p _ => rfl⟩
  | cons p L IH =>
    obtain ⟨Φ₁, c₁, hsub₁, hana₁, hpos₁, hL₁, hout₁⟩ :=
      IH (List.Nodup.of_cons hnodup) hana hpos
        (fun q hq φ hφ => hwit q (List.mem_cons_of_mem p hq) φ hφ)
    have hpL : p ∉ L := (List.nodup_cons.mp hnodup).1
    have hwitp : ∀ φ ∈ Φ₁, φ ∈ WitSet g p.1 p.2 (c₀ p) :=
      fun φ hφ => hwit p List.mem_cons_self φ (hsub₁ hφ)
    obtain ⟨k, hk⟩ := exists_not_smallFam_inter hpos₁ (witSet_cover hwitp)
    refine ⟨Φ₁ ∩ WitSet g p.1 p.2 (c₀ p ++ [k]),
      Function.update c₁ p (c₀ p ++ [k]),
      inter_subset_left.trans hsub₁,
      hana₁.inter (analyticSet_witSet hg p.1 p.2 _), hk, ?_, ?_⟩
    · rintro q hq
      rcases List.mem_cons.mp hq with rfl | hqL
      · rw [Function.update_self]
        exact ⟨⟨[k], rfl⟩, by simp, fun φ hφ => hφ.2⟩
      · have hqp : q ≠ p := fun h => hpL (h ▸ hqL)
        rw [Function.update_of_ne hqp]
        obtain ⟨hpre, hlen, hwit'⟩ := hL₁ q hqL
        exact ⟨hpre, hlen, fun φ hφ => hwit' φ hφ.1⟩
    · intro q hq
      have hqp : q ≠ p := fun h => hq (h ▸ List.mem_cons_self)
      rw [Function.update_of_ne hqp]
      exact hout₁ q (fun h => hq (List.mem_cons_of_mem p h))

end WitnessFold

/-! ### The fusion recursion -/

section Fusion

variable {α : Type*} [MetricSpace α] [CompleteSpace α] [SecondCountableTopology α]
  [MeasurableSpace α] [BorelSpace α]
variable {G : Set (α × α)} {g : (ℕ → ℕ) → α × α}

/-- The combination map: a pair of level-`n` assignments gives a level-`(n + 1)` assignment,
sending each vertex to the value of the parent under the assignment selected by the last
bit. -/
def combFun (n : ℕ) (φ₀ φ₁ : (Fin n → Bool) → α) : (Fin (n + 1) → Bool) → α :=
  fun v => (if v (Fin.last n) then φ₁ else φ₀) (Fin.init v)

omit [MetricSpace α] [CompleteSpace α] [SecondCountableTopology α] [MeasurableSpace α]
  [BorelSpace α] in
theorem combFun_vals (n : ℕ) (φ₀ φ₁ : (Fin n → Bool) → α) (v : Fin (n + 1) → Bool) :
    (∃ i, combFun n φ₀ φ₁ v = φ₀ i) ∨ (∃ i, combFun n φ₀ φ₁ v = φ₁ i) := by
  cases hv : v (Fin.last n)
  · exact Or.inl ⟨Fin.init v, by simp only [combFun, hv, Bool.false_eq_true, ↓reduceIte]⟩
  · exact Or.inr ⟨Fin.init v, by simp only [combFun, hv, ↓reduceIte]⟩

omit [MetricSpace α] [CompleteSpace α] [SecondCountableTopology α] [MeasurableSpace α]
  [BorelSpace α] in
theorem combFun_snoc (n : ℕ) (φ₀ φ₁ : (Fin n → Bool) → α) (u : Fin n → Bool) (i : Bool) :
    combFun n φ₀ φ₁ (Fin.snoc u i) = (if i then φ₁ else φ₀) u := by
  cases i <;> simp [combFun]

omit [CompleteSpace α] [SecondCountableTopology α] [MeasurableSpace α] [BorelSpace α] in
theorem continuous_combFun (n : ℕ) :
    Continuous fun p : ((Fin n → Bool) → α) × ((Fin n → Bool) → α) =>
      combFun n p.1 p.2 := by
  refine continuous_pi fun v => ?_
  cases hv : v (Fin.last n)
  · have h : (fun p : ((Fin n → Bool) → α) × ((Fin n → Bool) → α) =>
        combFun n p.1 p.2 v) = fun p => p.1 (Fin.init v) := by
      funext p
      simp only [combFun, hv, Bool.false_eq_true, ↓reduceIte]
    rw [h]
    exact (continuous_apply _).comp continuous_fst
  · have h : (fun p : ((Fin n → Bool) → α) × ((Fin n → Bool) → α) =>
        combFun n p.1 p.2 v) = fun p => p.2 (Fin.init v) := by
      funext p
      simp only [combFun, hv, ↓reduceIte]
    rw [h]
    exact (continuous_apply _).comp continuous_snd

/-- The inherited witness words: a level-`(n + 1)` pair with agreeing last bits inherits the
word of its parent pair; the fresh cross pair (differing last bits) starts at the empty
word. -/
def precw (n : ℕ) (cw : (Fin n → Bool) × (Fin n → Bool) → List ℕ) :
    (Fin (n + 1) → Bool) × (Fin (n + 1) → Bool) → List ℕ :=
  fun p => if p.1 (Fin.last n) = p.2 (Fin.last n) then cw (Fin.init p.1, Fin.init p.2)
    else []

theorem precw_of_last_eq {n : ℕ} {cw : (Fin n → Bool) × (Fin n → Bool) → List ℕ}
    {u v : Fin (n + 1) → Bool} (h : u (Fin.last n) = v (Fin.last n)) :
    precw n cw (u, v) = cw (Fin.init u, Fin.init v) := ite_eq_left h

theorem precw_of_last_ne {n : ℕ} {cw : (Fin n → Bool) × (Fin n → Bool) → List ℕ}
    {u v : Fin (n + 1) → Bool} (h : ¬ u (Fin.last n) = v (Fin.last n)) :
    precw n cw (u, v) = [] := ite_eq_right h

theorem precw_snoc {n : ℕ} (cw : (Fin n → Bool) × (Fin n → Bool) → List ℕ)
    (u v : Fin n → Bool) (i : Bool) :
    precw n cw (Fin.snoc u i, Fin.snoc v i) = cw (u, v) := by
  have h : (Fin.snoc u i : Fin (n + 1) → Bool) (Fin.last n) =
      (Fin.snoc v i : Fin (n + 1) → Bool) (Fin.last n) := by
    rw [Fin.snoc_last, Fin.snoc_last]
  rw [precw_of_last_eq h, Fin.init_snoc, Fin.init_snoc]

/-- A stage of the fusion construction: a positive analytic family of level-`n` assignments
whose members are uniformly close at every vertex and uniformly `g`-witnessed through the
tracked word at every level edge. -/
structure FusionStage (G : Set (α × α)) (g : (ℕ → ℕ) → α × α) (n : ℕ) where
  fam : Set ((Fin n → Bool) → α)
  cw : (Fin n → Bool) × (Fin n → Bool) → List ℕ
  analytic : AnalyticSet fam
  positive : ¬ SmallFam G fam
  close : ∀ φ ∈ fam, ∀ φ' ∈ fam, ∀ u, dist (φ u) (φ' u) ≤ (1 / 2) ^ n
  witness : ∀ m (u v : Fin n → Bool), LvlEdgeAt m n u v →
    ∀ φ ∈ fam, φ ∈ WitSet g u v (cw (u, v))
  wlen : ∀ m (u v : Fin n → Bool), LvlEdgeAt m n u v →
    n ≤ canonicalLen m + 1 + (cw (u, v)).length

/-- The base stage: the full family, shrunk once for the level-`0` closeness control. -/
theorem exists_fusionStage_zero [Nonempty α]
    (hpos : ¬ SmallFam G (univ : Set ((Fin 0 → Bool) → α))) :
    Nonempty (FusionStage G g 0) := by
  have hana : AnalyticSet (univ : Set ((Fin 0 → Bool) → α)) := by
    rw [← Set.range_id]
    exact analyticSet_range_of_polishSpace continuous_id
  obtain ⟨Φ', hsub, hana', hpos', hclose'⟩ := exists_shrink hana hpos 0
  refine ⟨⟨Φ', fun _ => [], hana', hpos', hclose', ?_, ?_⟩⟩
  · intro m u v hedge
    exact absurd hedge.1 (by omega)
  · intro m u v hedge
    exact absurd hedge.1 (by omega)

/-- **The one-step extension lemma**: every fusion stage extends to the next level, with
children's values among the parents' values and inherited witness words extending the
parents' words. Combination (`not_smallFam_comb_cross` at fresh cross levels,
`not_smallFam_comb_pairs` otherwise), then the witness-extension fold, then vertex
shrinking. -/
theorem exists_fusionStage_succ [Nonempty α] (hG : AnalyticSet G) (hg : Continuous g)
    (hrange : Set.range g = G) {n : ℕ} (S : FusionStage G g n) :
    ∃ T : FusionStage G g (n + 1),
      (∀ ψ ∈ T.fam, ∀ v : Fin (n + 1) → Bool, ∃ φ ∈ S.fam, ψ v = φ (Fin.init v)) ∧
      (∀ m (u v : Fin n → Bool) (i : Bool), LvlEdgeAt m n u v →
        S.cw (u, v) <+: T.cw (Fin.snoc u i, Fin.snoc v i)) := by
  classical
  -- The common tail: fold the witness extensions, shrink, and assemble.
  suffices hmain : ∀ Ψ : Set ((Fin (n + 1) → Bool) → α),
      AnalyticSet Ψ → ¬ SmallFam G Ψ →
      (∀ ψ ∈ Ψ, ∀ v : Fin (n + 1) → Bool, ∃ φ ∈ S.fam, ψ v = φ (Fin.init v)) →
      (∀ ψ ∈ Ψ, ∀ m (u v : Fin (n + 1) → Bool), LvlEdgeAt m (n + 1) u v →
        ψ ∈ WitSet g u v (precw n S.cw (u, v))) →
      ∃ T : FusionStage G g (n + 1),
        (∀ ψ ∈ T.fam, ∀ v : Fin (n + 1) → Bool, ∃ φ ∈ S.fam, ψ v = φ (Fin.init v)) ∧
        (∀ m (u v : Fin n → Bool) (i : Bool), LvlEdgeAt m n u v →
          S.cw (u, v) <+: T.cw (Fin.snoc u i, Fin.snoc v i)) by
    by_cases hcross : ∃ m, canonicalLen m = n
    · -- A fresh cross edge is born at this level
      obtain ⟨m₀, hm₀⟩ := hcross
      refine hmain
        {ψ | ∃ φ₀ ∈ S.fam, ∃ φ₁ ∈ S.fam,
          (φ₀ (cvert m₀ n), φ₁ (cvert m₀ n)) ∈ G ∧ ψ = combFun n φ₀ φ₁}
        (analyticSet_comb_cross hG S.analytic _ _ (continuous_combFun n))
        (not_smallFam_comb_cross hG S.analytic S.positive _ _ (combFun_vals n))
        ?_ ?_
      · rintro ψ ⟨φ₀, h₀, φ₁, h₁, -, rfl⟩ v
        cases hv : v (Fin.last n)
        · exact ⟨φ₀, h₀, by simp only [combFun, hv, Bool.false_eq_true, ↓reduceIte]⟩
        · exact ⟨φ₁, h₁, by simp only [combFun, hv, ↓reduceIte]⟩
      · rintro ψ ⟨φ₀, h₀, φ₁, h₁, hcr, rfl⟩ m u v hedge
        rcases lvlEdgeAt_succ_elim hedge with ⟨heq, hu, hv⟩ | ⟨hle, hlast, hpar⟩
        · -- the fresh cross pair
          have hmm : m = m₀ := canonicalLen_strictMono.injective (heq.trans hm₀.symm)
          subst hmm
          have hne : (precw n S.cw (u, v)) = [] := by
            apply precw_of_last_ne
            rw [hu, hv, Fin.snoc_last, Fin.snoc_last]
            simp only [Bool.false_eq_true, not_false_eq_true]
          rw [hne]
          have hval : (combFun n φ₀ φ₁ u, combFun n φ₀ φ₁ v) =
              (φ₀ (cvert m n), φ₁ (cvert m n)) := by
            rw [hu, hv, combFun_snoc, combFun_snoc]
            simp only [Bool.false_eq_true, ↓reduceIte]
          obtain ⟨w, hw⟩ := hrange.symm ▸ hcr
          exact ⟨w, by rw [prepw_nil, hval]; exact hw⟩
        · -- an inherited pair
          rw [precw_of_last_eq hlast]
          obtain ⟨w, hw⟩ := S.witness m _ _ hpar (if u (Fin.last n) then φ₁ else φ₀)
            (by
              cases hu : u (Fin.last n)
              · simpa only [Bool.false_eq_true, ↓reduceIte] using h₀
              · simpa only [↓reduceIte] using h₁)
          refine ⟨w, hw.trans ?_⟩
          have hcv : combFun n φ₀ φ₁ v = (if u (Fin.last n) then φ₁ else φ₀) (Fin.init v) := by
            show (if v (Fin.last n) then φ₁ else φ₀) (Fin.init v) = _
            rw [hlast]
          rw [hcv]
          rfl
    · -- No fresh edge at this level
      refine hmain {ψ | ∃ φ₀ ∈ S.fam, ∃ φ₁ ∈ S.fam, ψ = combFun n φ₀ φ₁}
        (analyticSet_comb_pairs S.analytic _ (continuous_combFun n))
        (not_smallFam_comb_pairs S.positive _ (combFun_vals n)) ?_ ?_
      · rintro ψ ⟨φ₀, h₀, φ₁, h₁, rfl⟩ v
        cases hv : v (Fin.last n)
        · exact ⟨φ₀, h₀, by simp only [combFun, hv, Bool.false_eq_true, ↓reduceIte]⟩
        · exact ⟨φ₁, h₁, by simp only [combFun, hv, ↓reduceIte]⟩
      · rintro ψ ⟨φ₀, h₀, φ₁, h₁, rfl⟩ m u v hedge
        rcases lvlEdgeAt_succ_elim hedge with ⟨heq, -, -⟩ | ⟨hle, hlast, hpar⟩
        · exact absurd ⟨m, heq⟩ hcross
        · rw [precw_of_last_eq hlast]
          obtain ⟨w, hw⟩ := S.witness m _ _ hpar (if u (Fin.last n) then φ₁ else φ₀)
            (by
              cases hu : u (Fin.last n)
              · simpa only [Bool.false_eq_true, ↓reduceIte] using h₀
              · simpa only [↓reduceIte] using h₁)
          refine ⟨w, hw.trans ?_⟩
          have hcv : combFun n φ₀ φ₁ v = (if u (Fin.last n) then φ₁ else φ₀) (Fin.init v) := by
            show (if v (Fin.last n) then φ₁ else φ₀) (Fin.init v) = _
            rw [hlast]
          rw [hcv]
          rfl
  -- The common tail
  intro Ψ hana hpos hchild hwit
  set L := (Finset.univ.filter
    fun p : ((Fin (n + 1) → Bool) × (Fin (n + 1) → Bool)) =>
      ∃ m, LvlEdgeAt m (n + 1) p.1 p.2).toList with hLdef
  obtain ⟨Φ₂, c', hsub₂, hana₂, hpos₂, hLspec, -⟩ :=
    exists_extend_witnesses hg L (Finset.nodup_toList _) hana hpos (precw n S.cw)
      (fun p hp ψ hψ => by
        obtain ⟨-, m, hedge⟩ := Finset.mem_filter.mp (Finset.mem_toList.mp hp)
        exact hwit ψ hψ m p.1 p.2 hedge)
  obtain ⟨Φ₃, hsub₃, hana₃, hpos₃, hclose₃⟩ := exists_shrink hana₂ hpos₂ (n + 1)
  have hmemL : ∀ {m} {u v : Fin (n + 1) → Bool}, LvlEdgeAt m (n + 1) u v → (u, v) ∈ L :=
    fun {m u v} hedge => Finset.mem_toList.mpr
      (Finset.mem_filter.mpr ⟨Finset.mem_univ _, m, hedge⟩)
  refine ⟨⟨Φ₃, c', hana₃, hpos₃, hclose₃, ?_, ?_⟩, ?_, ?_⟩
  · -- witnesses at the extended words
    intro m u v hedge φ hφ
    exact (hLspec (u, v) (hmemL hedge)).2.2 φ (hsub₃ hφ)
  · -- word lengths
    intro m u v hedge
    obtain ⟨-, hlen, -⟩ := hLspec (u, v) (hmemL hedge)
    rcases lvlEdgeAt_succ_elim hedge with ⟨heq, -, -⟩ | ⟨hle, hlast, hpar⟩
    · omega
    · rw [precw_of_last_eq hlast] at hlen
      have hw := S.wlen m _ _ hpar
      omega
  · -- children's values come from the parents
    intro ψ hψ v
    exact hchild ψ (hsub₂ (hsub₃ hψ)) v
  · -- inherited words extend the parents' words
    intro m u v i hedge
    have hedge' := lvlEdgeAt_snoc hedge i
    obtain ⟨hpre, -, -⟩ := hLspec (Fin.snoc u i, Fin.snoc v i) (hmemL hedge')
    rw [precw_snoc] at hpre
    exact hpre

variable (G g) in
/-- The tower of fusion stages. -/
noncomputable def fusionTower [Nonempty α] (hG : AnalyticSet G) (hg : Continuous g)
    (hrange : Set.range g = G)
    (hpos : ¬ SmallFam G (univ : Set ((Fin 0 → Bool) → α))) : ∀ n, FusionStage G g n
  | 0 => (exists_fusionStage_zero hpos).some
  | n + 1 => (exists_fusionStage_succ hG hg hrange
      (fusionTower hG hg hrange hpos n)).choose

theorem fusionTower_spec [Nonempty α] (hG : AnalyticSet G) (hg : Continuous g)
    (hrange : Set.range g = G)
    (hpos : ¬ SmallFam G (univ : Set ((Fin 0 → Bool) → α))) (n : ℕ) :
    (∀ ψ ∈ (fusionTower G g hG hg hrange hpos (n + 1)).fam,
      ∀ v : Fin (n + 1) → Bool, ∃ φ ∈ (fusionTower G g hG hg hrange hpos n).fam,
        ψ v = φ (Fin.init v)) ∧
    (∀ m (u v : Fin n → Bool) (i : Bool), LvlEdgeAt m n u v →
      (fusionTower G g hG hg hrange hpos n).cw (u, v) <+:
        (fusionTower G g hG hg hrange hpos (n + 1)).cw (Fin.snoc u i, Fin.snoc v i)) :=
  (exists_fusionStage_succ hG hg hrange (fusionTower G g hG hg hrange hpos n)).choose_spec

/-- **The fusion limit**: a continuous map of Cantor space all of whose
`GSGraph canonicalS` edge pairs land in `G`. -/
theorem exists_gsGraph_hom [Nonempty α] (hG : AnalyticSet G) (hg : Continuous g)
    (hrange : Set.range g = G)
    (hpos : ¬ SmallFam G (univ : Set ((Fin 0 → Bool) → α)))
    (hsymm : ∀ a b : α, (a, b) ∈ G → (b, a) ∈ G) :
    ∃ φ : (ℕ → Bool) → α, Continuous φ ∧
      ∀ y z : ℕ → Bool, GSGraph canonicalS y z → (φ y, φ z) ∈ G := by
  classical
  set S : ∀ n, FusionStage G g n := fusionTower G g hG hg hrange hpos with hS
  have hspec := fusionTower_spec hG hg hrange hpos
  have hne : ∀ n, (S n).fam.Nonempty := fun n => nonempty_of_not_smallFam (S n).positive
  choose φseq hφseq using hne
  -- the approximating values along prefixes
  set a : (ℕ → Bool) → ℕ → α := fun x n => φseq n (restr n x) with ha
  have hinit : ∀ (x : ℕ → Bool) (n : ℕ), Fin.init (restr (n + 1) x) = restr n x := by
    intro x n
    funext j
    show x ↑(Fin.castSucc j) = x ↑j
    simp only [Fin.val_castSucc]
  have hstep : ∀ x n, dist (a x n) (a x (n + 1)) ≤ (1 / 2) ^ n := by
    intro x n
    obtain ⟨φ, hφ, heq⟩ := (hspec n).1 (φseq (n + 1)) (hφseq (n + 1)) (restr (n + 1) x)
    show dist (φseq n (restr n x)) (φseq (n + 1) (restr (n + 1) x)) ≤ _
    rw [heq, hinit]
    exact (S n).close _ (hφseq n) _ hφ _
  have hcauchy : ∀ x, CauchySeq (a x) := fun x =>
    cauchySeq_of_le_geometric (1 / 2) 1 (by norm_num)
      (fun n => by simpa only [one_div, inv_pow, one_mul] using hstep x n)
  choose φlim hφlim using fun x => cauchySeq_tendsto_of_complete (hcauchy x)
  have hdlim : ∀ x n, dist (a x n) (φlim x) ≤ (1 / 2) ^ n * 2 := by
    intro x n
    have h := dist_le_of_le_geometric_of_tendsto (1 / 2) 1 (by norm_num)
      (fun k => by simpa only [one_div, inv_pow, one_mul] using hstep x k) (hφlim x) n
    calc dist (a x n) (φlim x) ≤ 1 * (1 / 2) ^ n / (1 - 1 / 2) := h
      _ = (1 / 2) ^ n * 2 := by ring
  refine ⟨φlim, ?_, ?_⟩
  · -- continuity: prefix agreement controls the limit values
    rw [continuous_iff_continuousAt]
    intro x
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < ε / 4 by linarith)
      (by norm_num : (1 : ℝ) / 2 < 1)
    refine Filter.eventually_of_mem
      ((PiNat.isOpen_cylinder _ x N).mem_nhds (PiNat.self_mem_cylinder x N)) ?_
    intro y hy
    have heqa : a y N = a x N := by
      show φseq N (restr N y) = φseq N (restr N x)
      rw [restr_eq_restr_of_mem_cylinder hy]
    have h1 : dist (φlim y) (φlim x) ≤ dist (a y N) (φlim y) + dist (a x N) (φlim x) :=
      calc dist (φlim y) (φlim x)
          ≤ dist (φlim y) (a y N) + dist (a y N) (φlim x) := dist_triangle _ _ _
        _ = dist (a y N) (φlim y) + dist (a x N) (φlim x) := by rw [dist_comm, heqa]
    have h2 := hdlim y N
    have h3 := hdlim x N
    calc dist (φlim y) (φlim x)
        ≤ (1 / 2) ^ N * 2 + (1 / 2) ^ N * 2 := by linarith
      _ < ε := by linarith
  · -- the homomorphism condition
    intro y z hyz
    obtain ⟨m, x, hor⟩ := gsGraph_oriented hyz
    have hkey : ∀ y' z' : ℕ → Bool,
        y' = prependWord (canonicalWord m ++ [false]) x →
        z' = prependWord (canonicalWord m ++ [true]) x →
        (φlim y', φlim z') ∈ G := by
      intro y' z' hy' hz'
      set L₀ := canonicalLen m + 1 with hL₀
      -- the finite edge traces
      have hedge : ∀ n, L₀ ≤ n → LvlEdgeAt m n (restr n y') (restr n z') := by
        intro n hn
        rw [hy', hz']
        exact lvlEdgeAt_restr hn x
      -- the tails agree beyond the cross position
      have htails : ∀ n, L₀ ≤ n → y' n = z' n := by
        intro n hn
        rw [hy', hz',
          prependWord_apply_of_le (by simp [length_canonicalWord]; omega),
          prependWord_apply_of_le (by simp [length_canonicalWord]; omega)]
        simp only [List.length_append, length_canonicalWord, List.length_cons, List.length_nil,
            zero_add]
      -- the witness-word chain
      set c : ℕ → List ℕ := fun n => (S n).cw (restr n y', restr n z') with hc
      have hchain : ∀ n, L₀ ≤ n → c n <+: c (n + 1) := by
        intro n hn
        have h2 := (hspec n).2 m (restr n y') (restr n z') (y' n) (hedge n hn)
        have hy2 : Fin.snoc (restr n y') (y' n) = restr (n + 1) y' := (restr_succ n y').symm
        have hz2 : Fin.snoc (restr n z') (y' n) = restr (n + 1) z' := by
          rw [htails n hn]
          exact (restr_succ n z').symm
        rw [hy2, hz2] at h2
        exact h2
      have hchain' : ∀ n N, L₀ ≤ n → n ≤ N → c n <+: c N := by
        intro n N hn hnN
        induction N with
        | zero => exact absurd hn (by omega)
        | succ N ih =>
          rcases eq_or_lt_of_le hnN with rfl | hlt
          · exact List.prefix_rfl
          · exact (ih (by omega)).trans (hchain N (by omega))
      have hlen : ∀ n, L₀ ≤ n → n ≤ L₀ + (c n).length := by
        intro n hn
        have := (S n).wlen m _ _ (hedge n hn)
        omega
      -- the limit witness word
      set wlim : ℕ → ℕ := fun j => (c (L₀ + j + 1)).getD j 0 with hwlim
      have hgetD : ∀ j n, L₀ + j + 1 ≤ n → (c n).getD j 0 = wlim j := by
        intro j n hn
        have hj1 : j < (c (L₀ + j + 1)).length := by
          have := hlen (L₀ + j + 1) (by omega)
          omega
        exact getD_of_prefix (hchain' (L₀ + j + 1) n (by omega) hn) hj1
      -- stage witnesses
      have hwitn : ∀ n, L₀ ≤ n → ∃ w, g (prepw (c n) w) = (a y' n, a z' n) := by
        intro n hn
        exact (S n).witness m _ _ (hedge n hn) (φseq n) (hφseq n)
      set W : ℕ → ℕ → ℕ := fun n =>
        if h : L₀ ≤ n then prepw (c n) ((hwitn n h).choose) else fun _ => 0 with hW
      have hgW : ∀ n, L₀ ≤ n → g (W n) = (a y' n, a z' n) := by
        intro n h
        rw [hW]
        simp only [dite_eq_left h]
        exact (hwitn n h).choose_spec
      -- the witness points converge to the limit word
      have hWlim : Filter.Tendsto W Filter.atTop (nhds wlim) := by
        rw [tendsto_pi_nhds]
        intro j
        refine tendsto_const_nhds.congr' ?_
        rw [Filter.EventuallyEq, Filter.eventually_atTop]
        refine ⟨L₀ + j + 1, fun n hn => ?_⟩
        have hL₀n : L₀ ≤ n := by omega
        have hjlen : j < (c n).length := by
          have := hlen n hL₀n
          omega
        rw [hW]
        simp only [dite_eq_left hL₀n]
        rw [prepw_apply_of_lt hjlen]
        exact (hgetD j n hn).symm
      -- identify the limits
      have hpair : Filter.Tendsto (fun n => g (W n)) Filter.atTop
          (nhds (φlim y', φlim z')) := by
        have h1 : Filter.Tendsto (fun n => (a y' n, a z' n)) Filter.atTop
            (nhds (φlim y', φlim z')) := (hφlim y').prodMk_nhds (hφlim z')
        refine h1.congr' ?_
        rw [Filter.EventuallyEq, Filter.eventually_atTop]
        exact ⟨L₀, fun n hn => (hgW n hn).symm⟩
      have hg2 : Filter.Tendsto (fun n => g (W n)) Filter.atTop (nhds (g wlim)) :=
        (hg.tendsto wlim).comp hWlim
      have hfinal : g wlim = (φlim y', φlim z') := tendsto_nhds_unique hg2 hpair
      rw [← hrange]
      exact hfinal ▸ mem_range_self wlim
    rcases hor with ⟨hy, hz⟩ | ⟨hy, hz⟩
    · exact hkey y z hy hz
    · exact hsymm _ _ (hkey z y hz hy)

end Fusion

end G0Fusion

end

end _Consolidated_006

-- Source: InfinitaryLogic.Descriptive.KleeneBrouwer
section _Consolidated_007

/-!
# The Kleene–Brouwer order on a tree

Pure combinatorics on `Descriptive.tree ℕ` (prefix-closed sets of `List ℕ`), no codes: the raw
mathematics behind analytic boundedness for well-founded trees (issue #73).

* `HasInfiniteBranch T` is a **descending chain in strict extension** — a sequence of nodes each
  properly extending the previous — so "no infinite branch" is well-foundedness of `extBelow T`
  on the nose (`wellFounded_extBelow_iff_not_hasInfiniteBranch`), with no appeal to König.
* The Kleene–Brouwer order is the lexicographic order on `List ℕ∞` pulled back along
  `kbEncode x = x.map (↑) ++ [⊤]`: appending `⊤` makes every proper extension of a node *smaller*
  than the node, and among incomparable nodes the leftmost first difference decides.  Linearity is
  inherited (`kbLinearOrder`); `kbLT_of_extBelow` records that strict extension is a
  subrelation.
* `wellFounded_kbLT`: KB is well-founded on a well-founded tree.  Along a strictly KB-descending
  sequence every `k`-prefix stabilizes (`exists_stable_prefix`): once the `k`-prefix is fixed, the
  `k`-th KB head is antitone in `ℕ∞` and hence eventually constant, and it cannot stabilize at
  `⊤`, since the sequence would then repeat a list.  The stabilized prefixes form an infinite
  branch.
* `treeHeight T` is the strict supremum of the ranks of the nodes under strict extension, and
  `treeHeight_le_type` bounds it by the KB order type, through the monotonicity of
  `WellFounded.rank` in the relation (`InfinitaryLogic.rank_le_rank_of_imp`).
* Comparing and bounding heights: an infinite branch is a sequence with every initial segment in
  the tree (`hasInfiniteBranch_iff_exists_seq`); a homomorphism of strict extension, injective or
  not, bounds one height by another (`treeHeight_le_of_relHom`, through
  `InfinitaryLogic.rank_le_rank_of_relHom`); and a well-founded tree on `ℕ` has height below `ω₁`
  (`treeHeight_lt_omega1`), by regularity of `ℵ₁`.

The encoding lands in `ℕ∞`, which is defined as `WithTop ℕ`; the named type is what carries the
derived `WellFoundedLT` instance the chain condition uses.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace KleeneBrouwer

open Descriptive

/-! ## Strict extension and branches -/

/-- `x` is a proper prefix of `y`. -/
def ProperPrefix (x y : List ℕ) : Prop := x <+: y ∧ x ≠ y

/-- The "descending" direction for well-foundedness: `y` sits below `x` when it properly
extends `x`. -/
def ExtBelow (y x : List ℕ) : Prop := ProperPrefix x y

/-- An infinite branch, as a descending chain in strict extension: a sequence of nodes of `T`
each properly extending the previous one. -/
def HasInfiniteBranch (T : tree ℕ) : Prop :=
  ∃ f : ℕ → List ℕ, (∀ n, f n ∈ T) ∧ ∀ n, ProperPrefix (f n) (f (n + 1))

/-- The strict-extension relation restricted to the nodes of `T`. -/
def extBelow (T : tree ℕ) (y x : ↥T) : Prop := ExtBelow (y : List ℕ) x

theorem ProperPrefix.trans {x y z : List ℕ} (h₁ : ProperPrefix x y) (h₂ : ProperPrefix y z) :
    ProperPrefix x z := by
  refine ⟨h₁.1.trans h₂.1, fun hxz => ?_⟩
  subst hxz
  exact h₂.2 (h₁.1.eq_of_length_le h₂.1.length_le).symm

instance (T : tree ℕ) : IsStrictOrder ↥T (extBelow T) where
  irrefl _ h := h.2 rfl
  trans _ _ _ h₁ h₂ := ProperPrefix.trans h₂ h₁

theorem wellFounded_extBelow_iff_not_hasInfiniteBranch (T : tree ℕ) :
    WellFounded (extBelow T) ↔ ¬ HasInfiniteBranch T := by
  rw [RelEmbedding.wellFounded_iff_isEmpty]
  constructor
  · rintro ⟨h⟩ ⟨f, hf, hstep⟩
    exact h (RelEmbedding.natGT (fun n => (⟨f n, hf n⟩ : ↥T)) fun n => hstep n)
  · intro h
    refine ⟨fun e => h ⟨fun n => (e n : List ℕ), fun n => (e n).2, fun n => ?_⟩⟩
    exact e.map_rel_iff.mpr (Nat.lt_succ_self n)

/-! ## The Kleene–Brouwer order, via lexicographic order on `WithTop ℕ` -/

/-- Encode a node so that a proper prefix becomes *larger* than its extensions: append `⊤`. -/
def kbEncode (x : List ℕ) : List ℕ∞ := x.map (fun a : ℕ => (a : ℕ∞)) ++ [⊤]

theorem kbEncode_injective : Function.Injective kbEncode := by
  intro x y h
  have := List.append_inj_left' h (by simp only [List.length_cons, List.length_nil, zero_add])
  exact (List.map_injective_iff (f := fun a : ℕ => (a : ℕ∞))).mpr
    (fun _ _ hab => ENat.natCast_inj.mp hab) this

private theorem kbEncode_append (p r : List ℕ) :
    kbEncode (p ++ r) = p.map (fun a : ℕ => (a : ℕ∞)) ++ kbEncode r := by
  simp only [kbEncode, List.map_append, List.append_assoc]

/-- The Kleene–Brouwer order: proper extensions come first, then leftmost-first differences. -/
def KBLT (x y : List ℕ) : Prop := kbEncode x < kbEncode y

instance : DecidableRel KBLT := fun x y => inferInstanceAs (Decidable (kbEncode x < kbEncode y))

instance : DecidableRel KBLT := fun x y => inferInstanceAs (Decidable (kbEncode x < kbEncode y))

instance : DecidableRel KBLT := fun x y => inferInstanceAs (Decidable (kbEncode x < kbEncode y))

/-- The KB order on the nodes of `T`. -/
def kbLT (T : tree ℕ) (x y : ↥T) : Prop := KBLT (x : List ℕ) y

/-- The nodes of `T`, linearly ordered by KB (pulled back from `List ℕ∞`). -/
@[instance_reducible] noncomputable def kbLinearOrder (T : tree ℕ) : LinearOrder ↥T :=
  LinearOrder.lift' (fun x : ↥T => kbEncode (x : List ℕ))
    (fun _ _ h => Subtype.ext (kbEncode_injective h))

theorem kbLT_iff (T : tree ℕ) (x y : ↥T) :
    kbLT T x y ↔ @LT.lt ↥T (kbLinearOrder T).toLT x y := Iff.rfl

/-! ## Proper extensions are KB-below -/

theorem kbEncode_lt_of_properPrefix {x y : List ℕ} (h : ProperPrefix x y) :
    kbEncode y < kbEncode x := by
  obtain ⟨⟨t, rfl⟩, hne⟩ := h
  have ht : t ≠ [] := by rintro rfl; exact hne (by simp only [List.append_nil])
  obtain ⟨a, t', rfl⟩ := List.exists_cons_of_ne_nil ht
  simp only [kbEncode, List.map_append, List.map_cons, List.append_assoc, List.cons_append]
  show List.Lex (· < ·) _ _
  apply List.Lex.append_left
  exact List.Lex.rel (ENat.natCast_lt_top a)

theorem kbLT_of_extBelow (T : tree ℕ) {y x : ↥T} (h : extBelow T y x) : kbLT T y x :=
  kbEncode_lt_of_properPrefix h

/-! ## KB is well-founded on a well-founded tree -/

/-- `Lex` is invariant under a common left factor (for irreflexive `r`). -/
private theorem lex_append_left_iff {α : Type*} {r : α → α → Prop} [Std.Irrefl r] :
    ∀ (p l₁ l₂ : List α), List.Lex r (p ++ l₁) (p ++ l₂) ↔ List.Lex r l₁ l₂
  | [], _, _ => Iff.rfl
  | a :: p, l₁, l₂ => by
    simp only [List.cons_append, List.lex_cons_iff]
    exact lex_append_left_iff p l₁ l₂

/-- The KB head of a tail: `⊤` for the empty tail, the first entry otherwise. -/
private def kbHead (r : List ℕ) : ℕ∞ := (kbEncode r).headD ⊤

private theorem kbEncode_eq_cons (r : List ℕ) : kbEncode r = kbHead r :: (kbEncode r).tail := by
  cases r <;> simp [kbEncode, kbHead]

private theorem kbHead_eq_top_iff (r : List ℕ) : kbHead r = ⊤ ↔ r = [] := by
  cases r <;> simp [kbHead, kbEncode]

private theorem exists_cons_of_kbHead_eq_coe (r : List ℕ) (a : ℕ) (h : kbHead r = a) :
    ∃ r', r = a :: r' := by
  cases r with
  | nil => exact absurd h (by simp [kbHead, kbEncode])
  | cons b r' =>
    have hb : (b : ℕ∞) = a := by simpa only [Nat.cast_inj, kbHead, kbEncode, List.map_cons,
        List.cons_append, List.headD_eq_head?_getD, List.head?_cons, Option.getD_some] using h
    have hba : b = a := ENat.natCast_inj.mp hb
    exact ⟨r', by rw [hba]⟩

/-- Along a strictly KB-descending sequence whose `k`-prefixes agree, the `k`-th KB heads are
antitone. -/
private theorem kbHead_drop_antitone {f : ℕ → List ℕ} (hf : ∀ n, KBLT (f (n + 1)) (f n)) {k : ℕ}
    {p : List ℕ} {N : ℕ} (hp : ∀ n, N ≤ n → (f n).take k = p) :
    Antitone fun m => kbHead ((f (N + m)).drop k) := by
  refine antitone_nat_of_succ_le fun m => ?_
  have h := hf (N + m)
  unfold KBLT at h
  rw [← List.take_append_drop k (f (N + m + 1)), ← List.take_append_drop k (f (N + m)),
    hp _ (by omega), hp _ (by omega), kbEncode_append, kbEncode_append] at h
  have h' : kbEncode ((f (N + m + 1)).drop k) < kbEncode ((f (N + m)).drop k) :=
    (lex_append_left_iff _ _ _).mp h
  rw [kbEncode_eq_cons ((f (N + m + 1)).drop k), kbEncode_eq_cons ((f (N + m)).drop k)] at h'
  exact List.head_le_of_lt h'

/-- **Prefix stabilization**: along a strictly KB-descending sequence in a tree, every `k`-prefix
is eventually constant, with full length `k`. -/
theorem exists_stable_prefix {f : ℕ → List ℕ} (hf : ∀ n, KBLT (f (n + 1)) (f n)) :
    ∀ k : ℕ, ∃ (p : List ℕ) (N : ℕ), p.length = k ∧ ∀ n, N ≤ n → (f n).take k = p
  | 0 => ⟨[], 0, rfl, fun _ _ => List.take_zero⟩
  | k + 1 => by
    obtain ⟨p, N, hlen, hp⟩ := exists_stable_prefix hf k
    obtain ⟨M, hM⟩ := WellFoundedLT.antitone_chain_condition (kbHead_drop_antitone hf hp)
    -- the stabilized head cannot be `⊤`: the sequence would then be constant
    rcases hv : kbHead ((f (N + M)).drop k) with _ | a
    · exfalso
      have h1 : (f (N + M)).drop k = [] := (kbHead_eq_top_iff _).mp hv
      have h2 : (f (N + M + 1)).drop k = [] := by
        have := hM (M + 1) (by omega)
        rw [hv, show N + (M + 1) = N + M + 1 by omega] at this
        exact (kbHead_eq_top_iff _).mp this.symm
      have e1 : f (N + M) = p := by
        rw [← List.take_append_drop k (f (N + M)), hp _ (by omega), h1, List.append_nil]
      have e2 : f (N + M + 1) = p := by
        rw [← List.take_append_drop k (f (N + M + 1)), hp _ (by omega), h2, List.append_nil]
      have := hf (N + M)
      rw [e1, e2] at this
      exact lt_irrefl _ this
    · refine ⟨p ++ [a], N + M, by simp [hlen], fun n hn => ?_⟩
      have hhead : kbHead ((f n).drop k) = a := by
        have := hM (n - N) (by omega)
        rw [hv, show N + (n - N) = n by omega] at this
        exact this.symm
      obtain ⟨r', hr'⟩ := exists_cons_of_kbHead_eq_coe _ _ hhead
      rw [← List.take_append_drop k (f n), hp n (by omega), hr', List.take_append,
        List.take_of_length_le (by omega), hlen, Nat.add_sub_cancel_left, List.take_succ_cons,
        List.take_zero]

instance (T : tree ℕ) : IsStrictOrder ↥T (kbLT T) where
  irrefl x h := lt_irrefl (kbEncode (x : List ℕ)) h
  trans _ _ _ h₁ h₂ := lt_trans (α := List ℕ∞) h₁ h₂

/-- **Kleene–Brouwer is well-founded on a well-founded tree.** -/
theorem wellFounded_kbLT (T : tree ℕ) (hT : WellFounded (extBelow T)) :
    WellFounded (kbLT T) := by
  rw [RelEmbedding.wellFounded_iff_isEmpty]
  refine ⟨fun e => ?_⟩
  have hf : ∀ n, KBLT ((e (n + 1) : ↥T) : List ℕ) (e n : ↥T) :=
    fun n => e.map_rel_iff.mpr (Nat.lt_succ_self n)
  have hstab := exists_stable_prefix (f := fun n => ((e n : ↥T) : List ℕ)) hf
  choose p N hlen hp using hstab
  -- the stabilized prefixes form an infinite branch
  refine (wellFounded_extBelow_iff_not_hasInfiniteBranch T).mp hT ⟨p, fun k => ?_, fun k => ?_⟩
  · rw [← hp k (N k) le_rfl]
    exact Tree.take_mem (e (N k))
  · have hk : ((e (N k + N (k + 1)) : ↥T) : List ℕ).take k = p k := hp k _ (by omega)
    have hk1 : ((e (N k + N (k + 1)) : ↥T) : List ℕ).take (k + 1) = p (k + 1) :=
      hp (k + 1) _ (by omega)
    have hpk : p k = (p (k + 1)).take k := by
      rw [← hk, ← hk1, List.take_take, Nat.min_eq_left (by omega)]
    refine ⟨?_, fun h => ?_⟩
    · rw [hpk]; exact List.take_prefix _ _
    · have := congrArg List.length h
      rw [hlen k, hlen (k + 1)] at this
      omega

/-- **KB is a well-order on a well-founded tree**: the linear order from the encoding plus
well-foundedness. -/
theorem isWellOrder_kbLT (T : tree ℕ) (hT : WellFounded (extBelow T)) :
    IsWellOrder ↥T (kbLT T) :=
  haveI : Std.Trichotomous (kbLT T) :=
    ⟨fun _ _ h₁ h₂ => Subtype.ext (kbEncode_injective
      (le_antisymm (not_lt.mp h₂) (not_lt.mp h₁)))⟩
  { toTrichotomous := inferInstance, wf := wellFounded_kbLT T hT }

/-- The height of the tree: the strict supremum of the ranks of its nodes under strict
extension. -/
noncomputable def treeHeight (T : tree ℕ) [WellFounded (extBelow T)] : Ordinal :=
  ⨆ x : ↥T, Order.succ (WellFounded.rank (extBelow T) x)

/-- Given that KB is a well-order on `T`, the height is at most its order type. -/
theorem treeHeight_le_type (T : tree ℕ) [WellFounded (extBelow T)]
    [IsWellOrder ↥T (kbLT T)] : treeHeight T ≤ Ordinal.type (kbLT T) := by
  refine Ordinal.iSup_le fun x => ?_
  rw [Order.succ_le_iff]
  calc WellFounded.rank (extBelow T) x
      ≤ WellFounded.rank (kbLT T) x :=
        InfinitaryLogic.rank_le_rank_of_imp (fun _ _ => kbLT_of_extBelow T) x
    _ = Ordinal.typein (kbLT T) x := by rw [WellFounded.rank_eq_typein]
    _ < Ordinal.type (kbLT T) := Ordinal.typein_lt_type _ _

/-! ## Branches as sequences -/

/-- **Branches are sequences**: `T` has an infinite branch iff some `z : ℕ → ℕ` has every finite
initial segment in `T`.  Forward, the `i`-th entry of the sequence is read off the `(i + 1)`-st
node of the branch, all of whose nodes are prefixes of one another. -/
theorem hasInfiniteBranch_iff_exists_seq (T : tree ℕ) :
    HasInfiniteBranch T ↔ ∃ z : ℕ → ℕ, ∀ n, List.ofFn (fun i : Fin n ↦ z i) ∈ T := by
  constructor
  · rintro ⟨f, hf, hstep⟩
    have hchain : ∀ m n, m ≤ n → f m <+: f n := by
      intro m n hmn
      induction n, hmn using Nat.le_induction with
      | base => exact List.prefix_refl _
      | succ n _ ih => exact ih.trans (hstep n).1
    have hlen : ∀ n, n ≤ (f n).length := by
      intro n
      induction n with
      | zero => exact Nat.zero_le _
      | succ n ih =>
        have hlt : (f n).length < (f (n + 1)).length :=
          lt_of_le_of_ne (hstep n).1.length_le fun h ↦ (hstep n).2 ((hstep n).1.eq_of_length h)
        omega
    refine ⟨fun i ↦ (f (i + 1)).getD i 0, fun n ↦ ?_⟩
    have heq : List.ofFn (fun i : Fin n ↦ (f (i + 1)).getD i 0) = (f n).take n := by
      refine List.ext_getElem (by simp [hlen n]) fun i h₁ h₂ ↦ ?_
      have hi : i < n := by simpa only [List.getD_eq_getElem?_getD, List.length_ofFn] using h₁
      have hi' : i < (f (i + 1)).length := lt_of_lt_of_le (Nat.lt_succ_self i) (hlen (i + 1))
      simp only [List.getElem_ofFn, List.getElem_take, List.getD_eq_getElem?_getD,
        List.getElem?_eq_getElem hi', Option.getD_some]
      exact (hchain (i + 1) n hi).getElem hi'
    rw [heq]
    exact Tree.take_mem ⟨f n, hf n⟩
  · rintro ⟨z, hz⟩
    refine ⟨fun n ↦ List.ofFn (fun i : Fin n ↦ z i), hz, fun n ↦ ⟨?_, fun h ↦ ?_⟩⟩
    · simp only [List.ofFn_succ_last]
      exact List.prefix_append _ _
    · simpa only [List.length_ofFn, List.ofFn_succ, Fin.coe_ofNat_eq_mod, Nat.zero_mod,
        Fin.val_succ, List.length_cons, Nat.left_eq_add, one_ne_zero] using congrArg List.length h

/-! ## Comparing heights -/

/-- **Rank domination between trees**: a homomorphism of strict extension from `S` to `T`
bounds the height of `S` by the height of `T`.  Not necessarily injective: only the extension
steps are transported. -/
theorem treeHeight_le_of_relHom {S T : tree ℕ} [WellFounded (extBelow S)]
    [WellFounded (extBelow T)] (f : extBelow S →r extBelow T) :
    treeHeight S ≤ treeHeight T :=
  Ordinal.iSup_le fun x ↦ (Order.succ_le_succ (InfinitaryLogic.rank_le_rank_of_relHom f x)).trans
    (Ordinal.le_iSup (fun y : ↥T ↦ Order.succ (WellFounded.rank (extBelow T) y)) (f x))

/-- Ranks in a well-founded relation on a countable type are countable. -/
private theorem rank_lt_omega1 {α : Type} [Countable α] (r : α → α → Prop) [WellFounded r]
    (a : α) : WellFounded.rank r a < Ordinal.omega 1 := by
  induction a using WellFounded.induction' r with
  | ind a ih =>
    rw [WellFounded.rank_eq r]
    exact Ordinal.iSup_lt_omega_one fun b ↦ (Cardinal.isSuccLimit_omega 1).succ_lt (ih b b.2)

/-- **A well-founded tree on `ℕ` has countable height**: it has countably many nodes, each of
countable rank, and `ℵ₁` is regular. -/
theorem treeHeight_lt_omega1 (T : tree ℕ) [WellFounded (extBelow T)] :
    treeHeight T < Ordinal.omega 1 :=
  Ordinal.iSup_lt_omega_one fun x ↦
    (Cardinal.isSuccLimit_omega 1).succ_lt (rank_lt_omega1 (extBelow T) x)

end KleeneBrouwer

end

end _Consolidated_007

-- Source: InfinitaryLogic.Descriptive.AnalyticTreeBoundedness
section _Consolidated_008

/-!
# Boundedness for analytic families of well-founded trees

An analytic family of well-founded trees on `ℕ`, whose node sets are closed, has heights bounded
by a single countable ordinal.  The proof is descriptive and self-contained: a continuous
parametrization by Baire space, one countable witness tree that dominates every tree of the
family, and the countability of the height of a well-founded tree.  It uses only the definition
of analytic sets, convergence in Baire space and the regularity of `ℵ₁`; no boundedness theorem
for well-orders is involved.

## Main declarations

* `KleeneBrouwer.analytic_tree_rank_bounded`: for an analytic `A ⊆ X` and `T : X → tree ℕ` with
  every node set `{x | s ∈ T x}` closed and `T x` well-founded on `A`, some `β < ω₁` strictly
  bounds `treeHeight (T x)` for every `x ∈ A`.

The helpers it consumes live with their subjects: `InfinitaryLogic.rank_le_rank_of_relHom`
(`OrdinalUtil`), and `hasInfiniteBranch_iff_exists_seq`, `treeHeight_le_of_relHom` and
`treeHeight_lt_omega1` (`KleeneBrouwer`).

## The witness tree

Write `A` as the range of a continuous `f : (ℕ → ℕ) → X` (the empty case is immediate).  A node
of the witness tree `W` is a list of `Nat.pair` codes of pairs `(s i, u i)` such that some `y`
extending `u` has `s ∈ T (f y)`; it is prefix-closed because the trees `T (f y)` are.

* `W` is well-founded.  Take a branch, with first coordinates `x` and second coordinates `y`,
  and for each stage `n` a witness `yₙ` extending `y|n` with `x|n ∈ T (f yₙ)`.  Fix a length `k`.
  For every stage `n ≥ k`, prefix closure of `T (f yₙ)` puts `yₙ` in the fixed set
  `{z | x|k ∈ T (f z)}`, which is closed as the preimage of a closed node set under `f`.  Since
  `yₙ → y` in Baire space, the limit `y` lies in that set: `x|k ∈ T (f y)` for every `k`, an
  infinite branch of `T (f y)`, although `f y ∈ A`.
* For `y : ℕ → ℕ`, the map `s ↦ (s, y|s.length)` is a homomorphism of strict extension from
  `T (f y)` to `W`, so `treeHeight (T (f y)) ≤ treeHeight W`; it is injective (the first
  coordinates recover `s`), but `treeHeight_le_of_relHom` does not use injectivity.  As `W` is a
  well-founded tree on `ℕ`, `treeHeight W < ω₁`, and `β = treeHeight W + 1` works.

## Interpretation choices

* **Closed node sets.**  The hypothesis is that each `{x | s ∈ T x}` is closed, not necessarily
  clopen, so the assignment `x ↦ T x` need not be continuous.  Closedness is what the limit step
  uses, pulled back along the parametrization.  Measurable node sets on a Polish space are not
  treated here.
* **The explicit limit step.**  Membership of the limit is obtained from witnesses at all
  sufficiently long stages lying in one fixed closed set (`IsClosed.mem_of_tendsto`), not from a
  compactness or König argument.
* **Rank convention.**  `treeHeight T = ⨆ x, succ (rank x)` for the rank of strict extension, so
  the empty tree has height `0` and the root-only tree height `1`; the bound is strict.
* **Universes.**  Heights and the bound live in `Ordinal.{0}`; the parameter space `X` is in any
  universe.
* **Namespace.**  The theorem is stated in `KleeneBrouwer`, the namespace of `treeHeight`,
  `extBelow` and `HasInfiniteBranch`, which it is about.

## References

* A. S. Kechris, *Classical Descriptive Set Theory*, Graduate Texts in Mathematics 156,
  Springer, 1995, §31.A: Theorem 31.2 (the Boundedness Theorem for WF: an analytic set of
  well-founded trees on `ℕ` has ranks bounded below `ω₁`), derived there from Theorem 31.1
  (analytic well-founded relations have countable rank), whose proof (due to Kunen) maps into a
  countable well-founded tree of attempts.  The statement here parametrizes the trees over an
  arbitrary topological space with closed node sets; Kechris's `ρ(T)` is `treeHeight T`.
* R. Chen, *A topological proof of the boundedness theorem for Σ¹₁ well-founded relations*, note,
  rynchn.github.io/math/treebound.pdf: a direct proof through inverse limits of Polish spaces.
  The construction here is the witness tree above, not the argument of that note.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

private theorem analyticCases {X : Type*} [TopologicalSpace X] {s : Set X} (hs
    : MeasureTheory.AnalyticSet s) :
      s = ∅ ∨ ∃ f : (ℕ → ℕ) → X, Continuous f ∧ Set.range f = s := by
    obtain ⟨Y, _, _, f, hf, rfl⟩ := MeasureTheory.analyticSet_iff_exists_polishSpace_range.mp hs
    cases isEmpty_or_nonempty Y
    · exact Or.inl (Set.range_eq_empty _)
    · obtain ⟨g, hg, h⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
      exact Or.inr ⟨f ∘ g, hf.comp hg, h.range_comp f⟩

namespace KleeneBrouwer

open Descriptive MeasureTheory Filter Topology Set

variable {X : Type*}

/-! ## Coded pairs -/

/-- The first coordinates of a list of `Nat.pair` codes. -/
private def fstList (l : List ℕ) : List ℕ := l.map fun n ↦ n.unpair.1

/-- The second coordinates of `l` form an initial segment of `y`. -/
private def SndAgrees (l : List ℕ) (y : ℕ → ℕ) : Prop :=
  ∀ i (h : i < l.length), l[i].unpair.2 = y i

/-- Pair a list with the initial segment of `y` of the same length. -/
private def pairList (s : List ℕ) (y : ℕ → ℕ) : List ℕ := s.mapIdx fun i a ↦ Nat.pair a (y i)

private theorem fstList_pairList (s : List ℕ) (y : ℕ → ℕ) : fstList (pairList s y) = s :=
  List.ext_getElem (by simp [fstList, pairList]) fun i _ _ ↦ by simp [fstList, pairList]

private theorem sndAgrees_pairList (s : List ℕ) (y : ℕ → ℕ) : SndAgrees (pairList s y) y :=
  fun i _ ↦ by simp only [pairList, List.getElem_mapIdx, Nat.unpair_pair]

/-- Pairing with a fixed sequence preserves proper prefixes. -/
private theorem properPrefix_pairList {s t : List ℕ} (y : ℕ → ℕ) (h : ProperPrefix s t) :
    ProperPrefix (pairList s y) (pairList t y) := by
  obtain ⟨⟨r, rfl⟩, hne⟩ := h
  refine ⟨by simp only [pairList, List.mapIdx_append]; exact List.prefix_append _ _,
    fun heq ↦ hne ?_⟩
  have hlen := congrArg List.length heq
  simp only [pairList, List.length_mapIdx, List.length_append] at hlen
  have hr : r = [] := List.eq_nil_of_length_eq_zero (by omega)
  simp only [hr, List.append_nil]

/-! ## The witness tree -/

/-- The nodes of the witness tree: codes of pairs `(s, u)` such that some `y` extending `u` has
`s ∈ T (f y)`. -/
private def witnessNodes (f : (ℕ → ℕ) → X) (T : X → tree ℕ) : Set (List ℕ) :=
  {l | ∃ y, SndAgrees l y ∧ fstList l ∈ T (f y)}

private theorem witnessNodes_prefix {f : (ℕ → ℕ) → X} {T : X → tree ℕ} ⦃l : List ℕ⦄ ⦃a : ℕ⦄
    (h : l ++ [a] ∈ witnessNodes f T) : l ∈ witnessNodes f T := by
  obtain ⟨y, hy, hmem⟩ := h
  refine ⟨y, fun i hi ↦ ?_, Tree.mem_of_prefix ?_ hmem⟩
  · have := hy i (by simp; omega)
    rwa [List.getElem_append_left hi] at this
  · simp only [fstList, List.map_append, List.map_cons, List.map_nil, List.prefix_append]

/-- The witness tree ("tree of attempts") of `T` along `f`. -/
private def witnessTree (f : (ℕ → ℕ) → X) (T : X → tree ℕ) : tree ℕ :=
  ⟨witnessNodes f T, fun _ _ h ↦ witnessNodes_prefix h⟩

private theorem mem_witnessTree {f : (ℕ → ℕ) → X} {T : X → tree ℕ} {l : List ℕ} :
    l ∈ witnessTree f T ↔ ∃ y, SndAgrees l y ∧ fstList l ∈ T (f y) := Iff.rfl

/-- **The witness tree is well-founded**: a branch would converge, through closed node sets, to an
infinite branch of a tree of the family. -/
private theorem wellFounded_witnessTree [TopologicalSpace X] {f : (ℕ → ℕ) → X}
    (hf : Continuous f) (T : X → tree ℕ) (hT : ∀ s : List ℕ, IsClosed {x | s ∈ T x})
    (hwf : ∀ x ∈ range f, WellFounded (extBelow (T x))) :
    WellFounded (extBelow (witnessTree f T)) := by
  rw [wellFounded_extBelow_iff_not_hasInfiniteBranch, hasInfiniteBranch_iff_exists_seq]
  rintro ⟨z, hz⟩
  -- the branch splits into first coordinates `x` and second coordinates `y`
  set x : ℕ → ℕ := fun i ↦ (z i).unpair.1 with hx
  set y : ℕ → ℕ := fun i ↦ (z i).unpair.2
  -- a witness `w n` at every stage `n`
  choose w hw hmem using fun n ↦ mem_witnessTree.mp (hz n)
  have hfst : ∀ n, fstList (List.ofFn fun i : Fin n ↦ z i) = List.ofFn fun i : Fin n ↦ x i :=
    fun n ↦ by simp only [fstList, List.map_ofFn, Function.comp_def, hx]
  have hagree : ∀ n i, i < n → w n i = y i := fun n i hi ↦ by
    have := hw n i (by simpa only [List.length_ofFn] using hi)
    simp only [List.getElem_ofFn] at this
    exact this.symm
  -- the witnesses converge to `y` in Baire space
  have htend : Tendsto w atTop (𝓝 y) :=
    tendsto_pi_nhds.mpr fun i ↦ tendsto_atTop_of_eventually_const (i₀ := i + 1)
      fun n hn ↦ hagree n i (by omega)
  -- the limit step: fix `k`; every stage `n ≥ k` puts `w n` in one closed set
  have hbranch : ∀ k, (List.ofFn fun i : Fin k ↦ x i) ∈ T (f y) := by
    intro k
    have hclosed : IsClosed {v : ℕ → ℕ | (List.ofFn fun i : Fin k ↦ x i) ∈ T (f v)} :=
      (hT _).preimage hf
    refine hclosed.mem_of_tendsto htend (eventually_atTop.mpr ⟨k, fun n hn ↦ ?_⟩)
    have hn : (List.ofFn fun i : Fin n ↦ x i) ∈ T (f (w n)) := hfst n ▸ hmem n
    have htake : (List.ofFn fun i : Fin n ↦ x i).take k = List.ofFn fun i : Fin k ↦ x i :=
      List.ext_getElem (by simp; omega) fun i _ _ ↦ by simp
    exact htake ▸ Tree.mem_of_prefix (List.take_prefix _ _) hn
  exact (wellFounded_extBelow_iff_not_hasInfiniteBranch _).mp (hwf (f y) (mem_range_self y))
    ((hasInfiniteBranch_iff_exists_seq _).mpr ⟨x, hbranch⟩)

/-- The tree of the parameter `f y` maps into the witness tree, pairing each node with the
matching initial segment of `y`. -/
private def witnessHom (f : (ℕ → ℕ) → X) (T : X → tree ℕ) (y : ℕ → ℕ) :
    extBelow (T (f y)) →r extBelow (witnessTree f T) where
  toFun s := ⟨pairList s y, mem_witnessTree.mpr
    ⟨y, sndAgrees_pairList _ y, by rw [fstList_pairList]; exact s.2⟩⟩
  map_rel' h := properPrefix_pairList y h

/-! ## Boundedness -/

/-- **Boundedness for analytic families of well-founded trees.**  If `A` is analytic, every node
set `{x | s ∈ T x}` is closed, and `T x` is well-founded for `x ∈ A`, then one countable ordinal
strictly bounds the heights of all the trees `T x` with `x ∈ A`. -/
theorem analytic_tree_rank_bounded [TopologicalSpace X] {A : Set X} (hA : AnalyticSet A)
    (T : X → tree ℕ) (hT : ∀ s : List ℕ, IsClosed {x | s ∈ T x})
    (hwf : ∀ x ∈ A, WellFounded (extBelow (T x))) :
    ∃ β : Ordinal.{0}, β < Ordinal.omega 1 ∧
      ∀ x (hx : x ∈ A), @treeHeight (T x) (hwf x hx) < β := by
  have hA := analyticCases hA
  rcases hA with rfl | ⟨f, hf, rfl⟩
  · exact ⟨0, Ordinal.omega_pos 1, fun _ hx ↦ hx.elim⟩
  have : WellFounded (extBelow (witnessTree f T)) := wellFounded_witnessTree hf T hT hwf
  refine ⟨treeHeight (witnessTree f T) + 1, ?_, ?_⟩
  · rw [← Order.succ_eq_add_one]
    exact (Cardinal.isSuccLimit_omega 1).succ_lt (treeHeight_lt_omega1 _)
  · rintro _ ⟨y, rfl⟩
    have := hwf (f y) (mem_range_self y)
    exact (treeHeight_le_of_relHom (witnessHom f T y)).trans_lt (lt_add_one _)

end KleeneBrouwer

end

end _Consolidated_008

-- Source: InfinitaryLogic.Descriptive.KuratowskiUlam
section _Consolidated_009

/-!
# Kuratowski–Ulam: meager sections give a meager set

`isMeagre_of_isMeagre_sections`: if `A ⊆ X × Y` has the Baire property and every vertical
section `{y | (x, y) ∈ A}` is meager, then `A` is meager. This is the direction of the
Kuratowski–Ulam theorem ("Fubini for Baire category", Kechris CDST 8.41) needed for the
classical category route to Silver's theorem (step 3 of
`InfinitaryLogic/Conditional/SilverCategoryRoute.lean`; see `docs/silver-phase2-route.md`):
it makes the pullback relation on Cantor space meager once all its classes are meager.

## Proof

The auxiliary direction comes first: for a nowhere dense `F ⊆ X × Y` (with `Y` second
countable), residually many `x` have nowhere dense sections
(`residual_isNowhereDense_section`). Indeed, taking `F` closed with dense open complement
`U`, for each nonempty basic `V ⊆ Y` the set of `x` whose section of `U` meets `V` is open
(projection of an open set) and dense (density of `U` on boxes `G ×ˢ V`); on the countable
intersection over the basis, the section of `U` is dense open, so the section of `F` is
nowhere dense. Countable unions lift this to meager `M` (`residual_isMeagre_section`).

For the main theorem, write `A =ᵇ W` with `W` open (Baire property) and let `M` be the
(meager) symmetric difference. If `A` were non-meager then `W` is nonempty, so it contains
a box `G ×ˢ H`; residually many `x` have meager `M`-section, and since nonempty open sets
in the Baire space `X` are non-meager, some such `x₁` lies in `G`. Then
`H ⊆ {y | (x₁, y) ∈ A} ∪ {y | (x₁, y) ∈ M}` is meager, contradicting that `Y` is a Baire
space.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- For a nowhere dense subset of a product (second factor second countable), residually
many vertical sections are nowhere dense. -/
theorem residual_isNowhereDense_section [SecondCountableTopology Y]
    {F : Set (X × Y)} (hF : IsNowhereDense F) :
    {x : X | IsNowhereDense {y : Y | (x, y) ∈ F}} ∈ residual X := by
  classical
  -- Reduce to a closed nowhere dense superset
  obtain ⟨C, hFC, hC_nwd, hC_closed⟩ := hF.subset_of_closed_isNowhereDense
  suffices h : {x : X | IsNowhereDense {y : Y | (x, y) ∈ C}} ∈ residual X by
    refine Filter.mem_of_superset h fun x hx => ?_
    exact IsNowhereDense.mono (fun y hy => hFC hy) hx
  obtain ⟨hCc_open, hCc_dense⟩ := isClosed_isNowhereDense_iff_compl.mp ⟨hC_closed, hC_nwd⟩
  -- Countable basis of Y (with no empty member)
  obtain ⟨B, hB_count, hB_ne, hB⟩ := exists_countable_basis Y
  -- For each basic V, the set of x whose Cᶜ-section meets V
  set D : Set Y → Set X := fun V => {x : X | ∃ y ∈ V, (x, y) ∈ Cᶜ} with hD
  have hD_open : ∀ V : Set Y, IsOpen V → IsOpen (D V) := by
    intro V hV
    have himg : D V = Prod.fst '' (Cᶜ ∩ univ ×ˢ V) := by
      ext x
      simp only [hD, mem_ofPred_eq, mem_image, mem_inter_iff, mem_prod, mem_univ, true_and]
      constructor
      · rintro ⟨y, hyV, hyC⟩
        exact ⟨(x, y), ⟨hyC, hyV⟩, rfl⟩
      · rintro ⟨⟨x', y⟩, ⟨hyC, hyV⟩, rfl⟩
        exact ⟨y, hyV, hyC⟩
    rw [himg]
    exact isOpenMap_fst _ (hCc_open.inter (isOpen_univ.prod hV))
  have hD_dense : ∀ V : Set Y, IsOpen V → V.Nonempty → Dense (D V) := by
    intro V hV hVne
    rw [dense_iff_inter_open]
    intro G hG hGne
    obtain ⟨⟨x, y⟩, hmem, hCc⟩ :=
      hCc_dense.inter_open_nonempty (G ×ˢ V) (hG.prod hV) (hGne.prod hVne)
    exact ⟨x, hmem.1, y, hmem.2, hCc⟩
  -- The residual set: intersection of the D V over the basis
  have hres : (⋂ V ∈ B, D V) ∈ residual X := by
    refine (countable_bInter_mem hB_count).mpr fun V hV => ?_
    have hVne : V.Nonempty := ne_empty_iff_nonempty.mp fun h => hB_ne (h ▸ hV)
    exact residual_of_dense_open (hD_open V (hB.isOpen hV)) (hD_dense V (hB.isOpen hV) hVne)
  refine Filter.mem_of_superset hres fun x hx => ?_
  -- On that set, the section of C is closed with dense complement, hence nowhere dense
  have hx' := mem_iInter₂.mp hx
  have hsec_closed : IsClosed {y : Y | (x, y) ∈ C} :=
    hC_closed.preimage (continuous_const.prodMk continuous_id)
  have hsec_dense : Dense {y : Y | (x, y) ∈ C}ᶜ := by
    rw [hB.dense_iff]
    intro o ho hone
    obtain ⟨y, hyo, hyC⟩ := hx' o ho
    exact ⟨y, hyo, hyC⟩
  exact (isClosed_isNowhereDense_iff_compl.mpr ⟨hsec_closed.isOpen_compl, hsec_dense⟩).2

/-- For a meager subset of a product (second factor second countable), residually many
vertical sections are meager. -/
theorem residual_isMeagre_section [SecondCountableTopology Y]
    {M : Set (X × Y)} (hM : IsMeagre M) :
    {x : X | IsMeagre {y : Y | (x, y) ∈ M}} ∈ residual X := by
  obtain ⟨S, hS_nwd, hS_count, hS_sub⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hM
  have hres : (⋂ F ∈ S, {x : X | IsNowhereDense {y : Y | (x, y) ∈ F}}) ∈ residual X :=
    (countable_bInter_mem hS_count).mpr fun F hF =>
      residual_isNowhereDense_section (hS_nwd F hF)
  refine Filter.mem_of_superset hres fun x hx => ?_
  have hx' := mem_iInter₂.mp hx
  have hsub : {y : Y | (x, y) ∈ M} ⊆ ⋃ F ∈ S, {y : Y | (x, y) ∈ F} := by
    intro y hy
    obtain ⟨F, hFS, hyF⟩ := hS_sub hy
    exact mem_biUnion hFS hyF
  exact (isMeagre_biUnion hS_count fun F hF => (hx' F hF).isMeagre).mono hsub

/-- **Kuratowski–Ulam** (the direction used for Silver's theorem): a set with the Baire
property in a product of Baire spaces, the second factor second countable, all of whose
vertical sections are meager, is meager. (Kechris, CDST 8.41.) -/
theorem isMeagre_of_isMeagre_sections [SecondCountableTopology Y]
    [BaireSpace X] [BaireSpace Y]
    {A : Set (X × Y)} (hA : BaireMeasurableSet A)
    (hsec : ∀ x : X, IsMeagre {y : Y | (x, y) ∈ A}) :
    IsMeagre A := by
  obtain ⟨W, hW_open, hAW⟩ := hA.residualEq_isOpen
  -- The symmetric difference of A and W is meager
  have hM : IsMeagre {p : X × Y | ¬(p ∈ A ↔ p ∈ W)} := by
    rw [IsMeagre, compl_ofPred]
    simp only [not_not]
    exact Filter.eventuallyEqSet_iff.mp hAW
  by_contra hA_nm
  -- W is nonempty (otherwise A is contained in the symmetric difference)
  have hW_ne : W.Nonempty := by
    rcases W.eq_empty_or_nonempty with rfl | h
    · exact (hA_nm (hM.mono fun p hp => by simp [hp])).elim
    · exact h
  obtain ⟨p₀, hp₀⟩ := hW_ne
  -- A nonempty open box inside W
  obtain ⟨G, H, hG, hH, hxG, hyH, hGH⟩ :=
    isOpen_prod_iff.mp hW_open p₀.1 p₀.2 (by simpa only [Prod.mk.eta] using hp₀)
  -- Pick x₁ ∈ G whose section of the symmetric difference is meager
  obtain ⟨x₁, hx₁G, hx₁⟩ :=
    (dense_of_mem_residual (residual_isMeagre_section hM)).inter_open_nonempty G hG ⟨p₀.1, hxG⟩
  -- H is covered by the A-section and the symmetric-difference section at x₁
  have hHsub : H ⊆ {y : Y | (x₁, y) ∈ A} ∪ {y : Y | ¬((x₁, y) ∈ A ↔ (x₁, y) ∈ W)} := by
    intro y hy
    by_cases hyA : (x₁, y) ∈ A
    · exact Or.inl hyA
    · exact Or.inr fun h => hyA (h.mpr (hGH (mk_mem_prod hx₁G hy)))
  exact not_isMeagre_of_isOpen hH ⟨p₀.2, hyH⟩ (((hsec x₁).union hx₁).mono hHsub)

end

end _Consolidated_009

-- Source: InfinitaryLogic.Descriptive.Mycielski
section _Consolidated_010

/-!
# Mycielski's theorem for Cantor space

`mycielski_cantor`: for a meager set `M ⊆ (ℕ → Bool) × (ℕ → Bool)` there is a continuous
`ψ : (ℕ → Bool) → (ℕ → Bool)` with `(ψ a, ψ b) ∉ M` for all `a ≠ b`. This is Mycielski's
independent-set theorem (Kechris, CDST 19.1) specialized to Cantor space and binary relations
— step 4 of the classical category route to Silver's theorem (see
`InfinitaryLogic/Conditional/SilverCategoryRoute.lean` and `docs/silver-phase2-route.md`).

## Construction

Write the complement of `M` over a countable family of dense open sets `U k`. Build, by
recursion on levels, a family of pointed cylinders (anchor, depth) indexed by `List Bool`
nodes:

* **split**: each node `l` of level `m` gets two children `b :: l` whose anchors differ at the
  parent's depth coordinate;
* **pair-killing fold**: all (finitely many) pairs of distinct level-`(m+1)` nodes are then
  refined, one pair at a time, so that the product of their cylinders lands inside
  `⋂ k ≤ m, U k` — a dense open set (finite intersection of dense opens, dense by the Baire
  property of the complete product space).

The scheme of (closed) cylinders has vanishing diameter and contains the closures of its
children, so `CantorScheme.inducedMap` is total and continuous. For distinct branches `a ≠ b`
and any `k`, at any level `m > max (firstDiff a b) k` the branch nodes are distinct, so the
image pair lies in `U k`; hence it lies in `⋂ k, U k ⊆ Mᶜ`.

Avoidance is achieved only in the limit — for dense `M` no two cylinders can have
cross-product avoiding `M` — which is why this construction does **not** factor through
`CantorScheme.exists_antichain_map` (whose sibling cross-avoidance hypothesis is exactly
finite-stage avoidance). Injectivity of `ψ` is not claimed; downstream consumers recover it
from reflexivity of the relation being avoided.

## Implementation note

Cantor space carries the `PiNat` metric via `PiNat.metricSpaceOfDiscreteUniformity`, whose
uniformity is definitionally the product uniformity (see the warning on `PiNat.metricSpace`:
since `Bool` has a `UniformSpace` instance, the plain `PiNat.metricSpace` would create a
second, non-defeq uniform structure).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set PiNat Filter Topology

namespace MycielskiCantor

/-- The `PiNat` metric on Cantor space; its uniformity (hence topology) is definitionally
the product one. -/
@[reducible] noncomputable def cantorMetricSpace : MetricSpace (ℕ → Bool) :=
  PiNat.metricSpaceOfDiscreteUniformity fun _ => rfl

attribute [local instance] cantorMetricSpace

private theorem cantorCompleteSpace : CompleteSpace (ℕ → Bool) :=
  inferInstanceAs (@CompleteSpace (ℕ → Bool) (Pi.uniformSpace _))

attribute [local instance] cantorCompleteSpace

/-! ### Cylinder prerequisites -/

/-- Cylinders are closed (they are in fact clopen). -/
lemma isClosed_cylinder (x : ℕ → Bool) (n : ℕ) : IsClosed (cylinder x n) := by
  have h : cylinder x n = ⋂ i ∈ Finset.range n, {y : ℕ → Bool | y i = x i} := by
    ext y
    simp only [mem_cylinder_iff, Finset.mem_range, mem_iInter, mem_ofPred_eq]
  rw [h]
  exact isClosed_biInter fun i _ => isClosed_eq (continuous_apply i) continuous_const

lemma ediam_cylinder_le (x : ℕ → Bool) (n : ℕ) :
    Metric.ediam (cylinder x n) ≤ ENNReal.ofReal ((1 / 2) ^ n) := by
  apply Metric.ediam_le
  intro y hy z hz
  rw [edist_dist, ENNReal.ofReal_le_ofReal_iff (by positivity)]
  have hyz : y ∈ cylinder z n := mem_cylinder_iff.mpr fun i hi =>
    (mem_cylinder_iff.mp hy i hi).trans (mem_cylinder_iff.mp hz i hi).symm
  exact mem_cylinder_iff_dist_le.mp hyz

/-- Every open neighborhood contains a cylinder around the point. -/
lemma exists_cylinder_subset {V : Set (ℕ → Bool)} (hV : IsOpen V) {x : ℕ → Bool} (hx : x ∈ V) :
    ∃ n, cylinder x n ⊆ V := by
  obtain ⟨s, ⟨z, n, rfl⟩, hxs, hsV⟩ :=
    (isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).exists_subset_of_mem_open hx hV
  exact ⟨n, by rw [mem_cylinder_iff_eq.mp hxs]; exact hsV⟩

/-! ### Pointed cylinders and refinement -/

/-- `Refines q p`: the pointed cylinder `q = (anchor, depth)` is at least as deep as `p` and
its cylinder is contained in that of `p`. -/
def Refines (q p : (ℕ → Bool) × ℕ) : Prop :=
  p.2 ≤ q.2 ∧ cylinder q.1 q.2 ⊆ cylinder p.1 p.2

lemma Refines.refl (p : (ℕ → Bool) × ℕ) : Refines p p := ⟨le_rfl, subset_rfl⟩

lemma Refines.trans {r q p : (ℕ → Bool) × ℕ} (h₁ : Refines r q) (h₂ : Refines q p) :
    Refines r p :=
  ⟨h₂.1.trans h₁.1, h₁.2.trans h₂.2⟩

/-- **Single pair-killing move**: two pointed cylinders can be refined so that the product of
their cylinders lands inside a given dense open subset of the square. -/
lemma exists_refines_box_subset {U : Set ((ℕ → Bool) × (ℕ → Bool))}
    (hUo : IsOpen U) (hUd : Dense U) (p q : (ℕ → Bool) × ℕ) :
    ∃ p' q' : (ℕ → Bool) × ℕ, Refines p' p ∧ Refines q' q ∧
      cylinder p'.1 p'.2 ×ˢ cylinder q'.1 q'.2 ⊆ U := by
  have hbox : IsOpen (cylinder p.1 p.2 ×ˢ cylinder q.1 q.2) :=
    IsOpen.prod (isOpen_cylinder _ p.1 p.2) (isOpen_cylinder _ q.1 q.2)
  have hboxne : (cylinder p.1 p.2 ×ˢ cylinder q.1 q.2).Nonempty :=
    ⟨(p.1, q.1), self_mem_cylinder _ _, self_mem_cylinder _ _⟩
  obtain ⟨⟨x, y⟩, hmem, hU⟩ := hUd.inter_open_nonempty _ hbox hboxne
  obtain ⟨hx, hy⟩ := hmem
  obtain ⟨V₀, V₁, hV₀, hV₁, hxV₀, hyV₁, hVU⟩ := isOpen_prod_iff.mp hUo x y hU
  obtain ⟨n₀, hn₀⟩ := exists_cylinder_subset hV₀ hxV₀
  obtain ⟨n₁, hn₁⟩ := exists_cylinder_subset hV₁ hyV₁
  set N := max (max n₀ n₁) (max p.2 q.2) with hN
  have hsub₀ : cylinder x N ⊆ cylinder p.1 p.2 := by
    rw [← mem_cylinder_iff_eq.mp hx]
    exact cylinder_anti x (le_max_of_le_right (le_max_left _ _))
  have hsub₁ : cylinder y N ⊆ cylinder q.1 q.2 := by
    rw [← mem_cylinder_iff_eq.mp hy]
    exact cylinder_anti y (le_max_of_le_right (le_max_right _ _))
  refine ⟨(x, N), (y, N),
    ⟨le_max_of_le_right (le_max_left _ _), hsub₀⟩,
    ⟨le_max_of_le_right (le_max_right _ _), hsub₁⟩, ?_⟩
  refine (Set.prod_mono ?_ ?_).trans hVU
  · exact (cylinder_anti x (le_max_of_le_left (le_max_left _ _))).trans hn₀
  · exact (cylinder_anti y (le_max_of_le_left (le_max_right _ _))).trans hn₁

/-- **Pair-killing fold**: a family of pointed cylinders can be refined so that all pairs of
distinct indices from a given finite set of pairs have cylinder products inside a dense open
subset of the square. -/
lemma exists_refines_forall_pairs {ι : Type*} [DecidableEq ι]
    {U : Set ((ℕ → Bool) × (ℕ → Bool))} (hUo : IsOpen U) (hUd : Dense U)
    (s : Finset (ι × ι)) (P : ι → (ℕ → Bool) × ℕ) :
    ∃ Q : ι → (ℕ → Bool) × ℕ, (∀ i, Refines (Q i) (P i)) ∧
      ∀ ab ∈ s, ab.1 ≠ ab.2 →
        cylinder (Q ab.1).1 (Q ab.1).2 ×ˢ cylinder (Q ab.2).1 (Q ab.2).2 ⊆ U := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨P, fun i => Refines.refl _, by simp⟩
  | @insert a s ha IH =>
    obtain ⟨Q, hQP, hQs⟩ := IH
    by_cases hab : a.1 = a.2
    · refine ⟨Q, hQP, fun ab hab' hne => ?_⟩
      rcases Finset.mem_insert.mp hab' with rfl | h
      · exact absurd hab hne
      · exact hQs ab h hne
    · obtain ⟨p', q', hp', hq', hbox⟩ := exists_refines_box_subset hUo hUd (Q a.1) (Q a.2)
      set Q' : ι → (ℕ → Bool) × ℕ :=
        Function.update (Function.update Q a.1 p') a.2 q' with hQ'
      have hQ'a1 : Q' a.1 = p' := by
        rw [hQ', Function.update_of_ne hab, Function.update_self]
      have hQ'a2 : Q' a.2 = q' := by rw [hQ', Function.update_self]
      have hQ'ref : ∀ i, Refines (Q' i) (Q i) := by
        intro i
        by_cases h2 : i = a.2
        · subst h2; rw [hQ'a2]; exact hq'
        · by_cases h1 : i = a.1
          · subst h1; rw [hQ'a1]; exact hp'
          · rw [hQ', Function.update_of_ne h2, Function.update_of_ne h1]
            exact Refines.refl _
      refine ⟨Q', fun i => (hQ'ref i).trans (hQP i), fun ab hab' hne => ?_⟩
      rcases Finset.mem_insert.mp hab' with rfl | h
      · rw [hQ'a1, hQ'a2]; exact hbox
      · exact (Set.prod_mono (hQ'ref ab.1).2 (hQ'ref ab.2).2).trans (hQs ab h hne)

/-! ### Level-indexed stages -/

/-- All binary lists of a given length, as a finset. -/
def boolLists : ℕ → Finset (List Bool)
  | 0 => {[]}
  | n + 1 => (boolLists n).biUnion fun l => {false :: l, true :: l}

lemma mem_boolLists_of_length : ∀ {n : ℕ} {l : List Bool}, l.length = n → l ∈ boolLists n
  | 0, [], _ => by simp only [boolLists, Finset.mem_singleton]
  | 0, _ :: _, h => by simp only [List.length_cons, Nat.add_eq_zero_iff, List.length_eq_zero_iff,
      one_ne_zero, and_false] at h
  | _ + 1, [], h => by simp only [List.length_nil, Nat.right_eq_add, Nat.add_eq_zero_iff,
      one_ne_zero, and_false] at h
  | n + 1, b :: l', h => by
    have hl' : l' ∈ boolLists n := mem_boolLists_of_length (Nat.succ_injective h)
    show b :: l' ∈ (boolLists n).biUnion fun l => {false :: l, true :: l}
    refine Finset.mem_biUnion.mpr ⟨l', hl', ?_⟩
    cases b <;> simp

variable (U : ℕ → Set ((ℕ → Bool) × (ℕ → Bool)))

/-- Stage `m` of the construction: a pointed cylinder for every node, such that level-`m`
nodes have depth at least `m` and all pairs of distinct level-`m` nodes have cylinder
products inside `U k` for every `k < m`. -/
structure Stage (m : ℕ) where
  f : List Bool → (ℕ → Bool) × ℕ
  le_depth : ∀ l : List Bool, l.length = m → m ≤ (f l).2
  avoid : ∀ l₁ l₂ : List Bool, l₁.length = m → l₂.length = m → l₁ ≠ l₂ →
    ∀ k < m, cylinder (f l₁).1 (f l₁).2 ×ˢ cylinder (f l₂).1 (f l₂).2 ⊆ U k

/-- The root stage: every node gets the full space. -/
def base : Stage U 0 where
  f := fun _ => (fun _ => false, 0)
  le_depth := fun _ _ => Nat.zero_le _
  avoid := fun _ _ _ _ _ k hk => absurd hk (Nat.not_lt_zero k)

variable {U}

variable {m : ℕ}

/-- The split step: each child `b :: l` refines its parent `l` by fixing the coordinate at
the parent's depth to `b`. -/
def presplit (S : Stage U m) : List Bool → (ℕ → Bool) × ℕ
  | [] => S.f []
  | b :: l => (Function.update (S.f l).1 (S.f l).2 b, (S.f l).2 + 1)

lemma presplit_refines (S : Stage U m) (b : Bool) (l : List Bool) :
    Refines (presplit S (b :: l)) (S.f l) := by
  refine ⟨Nat.le_succ _, fun z hz => mem_cylinder_iff.mpr fun i hi => ?_⟩
  have hz' := mem_cylinder_iff.mp hz i (hi.trans (Nat.lt_succ_self _))
  rw [show (presplit S (b :: l)).1 = Function.update (S.f l).1 (S.f l).2 b from rfl] at hz'
  rw [hz', Function.update_of_ne hi.ne]

/-- The inductive step: split every node, then run the pair-killing fold against the
(dense open) intersection of the first `m + 1` dense open sets. -/
lemma exists_step (hUo : ∀ k, IsOpen (U k)) (hUd : ∀ k, Dense (U k)) (S : Stage U m) :
    ∃ T : Stage U (m + 1), ∀ l : List Bool, ∀ b : Bool, l.length = m →
      Refines (T.f (b :: l)) (S.f l) := by
  classical
  set V : Set ((ℕ → Bool) × (ℕ → Bool)) := ⋂ k ∈ Finset.range (m + 1), U k with hV
  have hVo : IsOpen V := isOpen_biInter_finset fun k _ => hUo k
  have hVd : Dense V :=
    dense_of_mem_residual ((Filter.biInter_finset_mem _).mpr
      fun k _ => residual_of_dense_open (hUo k) (hUd k))
  obtain ⟨Q, hQref, hQav⟩ := exists_refines_forall_pairs hVo hVd
    ((boolLists (m + 1)) ×ˢ (boolLists (m + 1))) (presplit S)
  have hrefines : ∀ l : List Bool, ∀ b : Bool, l.length = m →
      Refines (Q (b :: l)) (S.f l) :=
    fun l b hl => (hQref (b :: l)).trans (presplit_refines S b l)
  refine ⟨⟨Q, ?_, ?_⟩, hrefines⟩
  · -- depth
    rintro (_ | ⟨b, l'⟩) hl
    · simp only [List.length_nil, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero,
        and_false] at hl
    · have hl' : l'.length = m := Nat.succ_injective hl
      have h2 := (hQref (b :: l')).1
      rw [show (presplit S (b :: l')).2 = (S.f l').2 + 1 from rfl] at h2
      exact le_trans (Nat.succ_le_succ (S.le_depth l' hl')) h2
  · -- avoidance
    intro l₁ l₂ h₁ h₂ hne k hk
    have hmem : (l₁, l₂) ∈ (boolLists (m + 1)) ×ˢ (boolLists (m + 1)) :=
      Finset.mem_product.mpr ⟨mem_boolLists_of_length h₁, mem_boolLists_of_length h₂⟩
    refine (hQav (l₁, l₂) hmem hne).trans ?_
    exact Set.biInter_subset_of_mem (Finset.mem_range.mpr hk)

variable (U) in
/-- The full tower of stages, with each level refining the previous one. -/
noncomputable def stages (hUo : ∀ k, IsOpen (U k)) (hUd : ∀ k, Dense (U k)) :
    ∀ m, Stage U m
  | 0 => base U
  | m + 1 => Classical.choose (exists_step hUo hUd (stages hUo hUd m))

lemma stages_refines (hUo : ∀ k, IsOpen (U k)) (hUd : ∀ k, Dense (U k))
    (m : ℕ) (l : List Bool) (b : Bool) (hl : l.length = m) :
    Refines ((stages U hUo hUd (m + 1)).f (b :: l)) ((stages U hUo hUd m).f l) :=
  Classical.choose_spec (exists_step hUo hUd (stages U hUo hUd m)) l b hl

end MycielskiCantor

open Set PiNat MycielskiCantor in
/-- **Mycielski's theorem for Cantor space**: for a meager set `M` in the square of Cantor
space, there is a continuous `ψ : (ℕ → Bool) → (ℕ → Bool)` such that `(ψ a, ψ b) ∉ M`
whenever `a ≠ b`. (Kechris, CDST 19.1, specialized.) Injectivity of `ψ` is not asserted;
when avoiding a reflexive relation it is automatic. -/
theorem mycielski_cantor {M : Set ((ℕ → Bool) × (ℕ → Bool))} (hM : IsMeagre M) :
    ∃ ψ : (ℕ → Bool) → (ℕ → Bool), Continuous ψ ∧
      ∀ a b : ℕ → Bool, a ≠ b → (ψ a, ψ b) ∉ M := by
  classical
  let : MetricSpace (ℕ → Bool) := cantorMetricSpace
  have : CompleteSpace (ℕ → Bool) := cantorCompleteSpace
  -- Extract a countable family of dense open sets with intersection inside `Mᶜ`
  obtain ⟨U, hUo, hUd, hUM⟩ : ∃ U : ℕ → Set ((ℕ → Bool) × (ℕ → Bool)),
      (∀ k, IsOpen (U k)) ∧ (∀ k, Dense (U k)) ∧ (⋂ k, U k) ⊆ Mᶜ := by
    obtain ⟨T, hTo, hTd, hTc, hTM⟩ := mem_residual_iff.mp hM
    obtain ⟨U, hU⟩ := (hTc.insert Set.univ).exists_eq_range (insert_nonempty _ _)
    have hmem : ∀ k, U k ∈ insert Set.univ T := fun k => hU ▸ mem_range_self k
    refine ⟨U, fun k => ?_, fun k => ?_, ?_⟩
    · rcases Set.mem_insert_iff.mp (hmem k) with h | h
      · rw [h]; exact isOpen_univ
      · exact hTo _ h
    · rcases Set.mem_insert_iff.mp (hmem k) with h | h
      · rw [h]; exact dense_univ
      · exact hTd _ h
    · have h1 : ⋂ k, U k = ⋂₀ insert Set.univ T := by
        rw [hU, sInter_range]
      rw [h1, sInter_insert]
      exact inter_subset_right.trans hTM
  -- The tower of stages and the associated scheme of closed cylinders
  set S : ∀ m, MycielskiCantor.Stage U m := stages U hUo hUd with hS
  set w : List Bool → (ℕ → Bool) × ℕ := fun l => (S l.length).f l with hw
  set A : List Bool → Set (ℕ → Bool) := fun l => cylinder (w l).1 (w l).2 with hA
  have hanti : CantorScheme.ClosureAntitone A := by
    apply CantorScheme.Antitone.closureAntitone
    · intro l b
      exact (stages_refines hUo hUd l.length l b rfl).2
    · intro l
      exact isClosed_cylinder _ _
  have hnonempty : ∀ l, (A l).Nonempty := fun l => ⟨(w l).1, self_mem_cylinder _ _⟩
  have hdiam : CantorScheme.VanishingDiam A := by
    intro x
    have hbound : ∀ n, Metric.ediam (A (res x n)) ≤ ENNReal.ofReal ((1 / 2) ^ n) := by
      intro n
      have hlen : (res x n).length = n := res_length _ _
      have hSx : (S (res x n).length).f (res x n) = (S n).f (res x n) := by rw [hlen]
      have hdepth : n ≤ (w (res x n)).2 := by
        simp only [hw]
        rw [hSx]
        exact (S n).le_depth (res x n) hlen
      have h1 : Metric.ediam (A (res x n)) ≤ ENNReal.ofReal ((1 / 2) ^ (w (res x n)).2) := by
        simp only [hA]
        exact ediam_cylinder_le _ _
      refine h1.trans (ENNReal.ofReal_le_ofReal ?_)
      exact pow_le_pow_of_le_one (by norm_num) (by norm_num) hdepth
    have hlim : Tendsto (fun n : ℕ => ENNReal.ofReal ((1 / 2) ^ n)) atTop (nhds 0) := by
      have h : ∀ n : ℕ, ENNReal.ofReal ((1 / 2 : ℝ) ^ n) = ENNReal.ofReal (1 / 2) ^ n :=
        fun n => ENNReal.ofReal_pow (by norm_num) n
      simp only [h]
      exact ENNReal.tendsto_pow_atTop_nhds_zero_of_lt_one
        (by rw [ENNReal.ofReal_lt_one]; norm_num)
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim
      (fun _ => bot_le) hbound
  -- Extract the induced map
  have hdom : ∀ x : ℕ → Bool, x ∈ (CantorScheme.inducedMap A).1 := fun x => by
    rw [@CantorScheme.ClosureAntitone.map_of_vanishingDiam Bool (ℕ → Bool) A _
      cantorCompleteSpace hdiam hanti hnonempty]
    exact mem_univ x
  refine ⟨fun x => (CantorScheme.inducedMap A).2 ⟨x, hdom x⟩, ?_, ?_⟩
  · exact hdiam.map_continuous.comp (by fun_prop)
  -- Avoidance in the limit
  · intro a b hab hmem
    have hcompl : ((CantorScheme.inducedMap A).2 ⟨a, hdom a⟩,
        (CantorScheme.inducedMap A).2 ⟨b, hdom b⟩) ∈ Mᶜ := by
      apply hUM
      refine mem_iInter.mpr fun k => ?_
      set m := max (firstDiff a b + 1) (k + 1) with hm
      have hka : k < m := lt_of_lt_of_le (Nat.lt_succ_self k) (le_max_right _ _)
      have hfd : firstDiff a b < m :=
        lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
      have hlen₁ : (res a m).length = m := res_length _ _
      have hlen₂ : (res b m).length = m := res_length _ _
      have hne : res a m ≠ res b m := by
        intro h
        exact apply_firstDiff_ne hab (res_eq_res.mp h hfd)
      have havoid := (S m).avoid (res a m) (res b m) hlen₁ hlen₂ hne k hka
      have hmema := CantorScheme.map_mem (A := A) ⟨a, hdom a⟩ m
      have hmemb := CantorScheme.map_mem (A := A) ⟨b, hdom b⟩ m
      have hSa : (S (res a m).length).f (res a m) = (S m).f (res a m) := by rw [hlen₁]
      have hSb : (S (res b m).length).f (res b m) = (S m).f (res b m) := by rw [hlen₂]
      simp only [hA, hw] at hmema hmemb
      rw [hSa] at hmema
      rw [hSb] at hmemb
      exact havoid (Set.mk_mem_prod hmema hmemb)
    exact hcompl hmem

end

end _Consolidated_010

-- Source: InfinitaryLogic.Descriptive.PerfectAntichain
section _Consolidated_011

/-!
# Perfect and Cantor antichains, and thinness

The vocabulary a dichotomy theorem is stated in, separated from any particular dichotomy.

* `HasPerfectAntichainOn r A` — a nonempty perfect subset of `A` of pairwise `r`-inequivalent
  points;
* `HasCantorAntichainOn r A` — a *continuous* Cantor-space parametrization of such an antichain,
  the constructive form the Cantor-scheme builders actually produce;
* `IsThinOn r A` — the negation of the first.

The two positive forms are related by `HasPerfectAntichainOn.hasCantorAntichainOn`, which is
`Perfect.exists_nat_bool_injection` plus bookkeeping.  Injectivity of a Cantor antichain is not
an extra hypothesis: it follows from *reflexivity* of the setoid, since distinct arguments have
inequivalent images and every point is equivalent to itself.

The file also carries the cardinal facts these statements are measured against: a nonempty
perfect set in a complete, second-countable metric space has size continuum
(`Perfect.mk_eq_continuum`, which lives in the topology-only module
`InfinitaryLogic/Topology/Perfect.lean`, imported here); a perfect transversal forces
continuum-many classes (`continuum_classes_of_perfect_transversal`,
with its two-sided companion); and a Polish space, hence any quotient of one, has at most
continuum-many points (`mk_le_continuum_of_polish`, `mk_quotient_le_continuum_of_polish`).
None of them mentions a dichotomy, an equivalence relation being closed, or a splitting
hypothesis.  It also carries the purely set-theoretic `countable_quotient_of_countable_range`: a
quotient is countable when a map with countable range refines the relation.

**Hypotheses are kept minimal, and the ordering below is what makes that possible.**  Only three
results need `SecondCountableTopology`: the two Polish cardinality bounds and the *upper* half of
`Perfect.mk_eq_continuum`.  Everything else needs at most `MetricSpace` + `CompleteSpace` (for the
Cantor injection) or nothing beyond `TopologicalSpace`.  In particular
`continuum_classes_of_perfect_transversal` is proved through the Cantor antichain rather than
through `mk_eq_continuum`, which is what lets it drop second countability — it only ever needed
the lower bound.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Cardinal Set

-- `𝓟` only; opening `Filter` itself would clash with `Set` on names like `map`.
open scoped Filter

universe u v

/-! ### The generic vocabulary -/

variable {X : Type u} [TopologicalSpace X]

/-- `A` carries a **perfect antichain** for `r`: a nonempty perfect subset of `A` whose points
are pairwise `r`-inequivalent. -/

def HasPerfectAntichainOn (r : Setoid X) (A : Set X) : Prop :=
  ∃ P, Perfect P ∧ P.Nonempty ∧ P ⊆ A ∧ ∀ x ∈ P, ∀ y ∈ P, r.r x y → x = y

/-- `A` carries a **Cantor antichain** for `r`: a continuous map from Cantor space into `A`
sending distinct points to `r`-inequivalent ones.  This is what the Cantor-scheme builders
produce directly, and it is the form a thinness proof must refute. -/

def HasCantorAntichainOn (r : Setoid X) (A : Set X) : Prop :=
  ∃ f : (ℕ → Bool) → X,
    Continuous f ∧ (∀ x, f x ∈ A) ∧ ∀ x y, x ≠ y → ¬r.r (f x) (f y)

/-- `A` is **thin** for `r`: no perfect antichain. -/

def IsThinOn (r : Setoid X) (A : Set X) : Prop :=
  ¬HasPerfectAntichainOn r A

/-! ### Adapters that need no metric structure -/

variable {r : Setoid X} {A B : Set X}

/-- Enlarging the ambient set preserves a Cantor antichain.  Keeping this separate is what lets
the scheme wrappers below conclude at the scheme's own root rather than carrying a containment
hypothesis. -/
theorem HasCantorAntichainOn.mono (h : HasCantorAntichainOn r A) (hAB : A ⊆ B) :
    HasCantorAntichainOn r B := by
  obtain ⟨f, hcont, hmem, hineq⟩ := h
  exact ⟨f, hcont, fun x => hAB (hmem x), hineq⟩

/-- **A Cantor antichain for a coarser relation is one for a finer relation.**

`hrs` says `r` **refines** `s`: being `r`-related implies being `s`-related, so `r` cuts the space
into the finer classes.  Separating points for the coarser `s` is therefore the *stronger*
requirement, and it survives the passage to `r`.

The direction is easy to reverse mentally, so concretely: with `r := isoSetoid φ` and
`s := bfEquivSetoid φ α`, isomorphic models are back-and-forth equivalent, so a family that is
pairwise BF-**in**equivalent is in particular pairwise non-isomorphic. -/
theorem HasCantorAntichainOn.mono_relation {r s : Setoid X} (hrs : ∀ x y, r.r x y → s.r x y)
    (h : HasCantorAntichainOn s A) : HasCantorAntichainOn r A := by
  obtain ⟨f, hcont, hmem, hineq⟩ := h
  exact ⟨f, hcont, hmem, fun x y hxy hr => hineq x y hxy (hrs _ _ hr)⟩

/-- **A Cantor antichain on a subtype is one on the underlying set.**

The subtype carries `r` pulled back along the inclusion, and it *is* the ambient set seen from
inside, so the containment clause is vacuous there and becomes membership in `A` here.  Only
continuity has to move, and it moves by composing with the inclusion.

This is the return leg for anything proved on the model subtype — where a Polish structure is
available — when the statement to be established is about the ambient space. -/
theorem HasCantorAntichainOn.of_subtype
    (h : HasCantorAntichainOn (r.comap (Subtype.val : ↥A → X)) (Set.univ : Set ↥A)) :
    HasCantorAntichainOn r A := by
  obtain ⟨f, hcont, -, hineq⟩ := h
  exact ⟨fun x => (f x).1, continuous_subtypeVal.comp hcont, fun x => (f x).2, hineq⟩

omit [TopologicalSpace X] in
/-- **A Cantor antichain survives coarsening the topology.**

Of the three clauses only continuity is topological, and continuity into a coarser topology is
just composition with the identity.  This is the direction needed to carry a witness built in a
Polish refinement — the kind `PolishSpace.IsClopenable` supplies — back to the ambient space.

It is also why no theorem about *perfectness* surviving coarsening is required: coarsening is
applied to the Cantor antichain, where it is cheap, and perfectness is recovered afterwards in
the ambient space by `HasCantorAntichainOn.hasPerfectAntichainOn`. -/
theorem HasCantorAntichainOn.mono_topology {t t' : TopologicalSpace X} (hle : t' ≤ t)
    (h : @HasCantorAntichainOn X t' r A) : @HasCantorAntichainOn X t r A := by
  obtain ⟨f, hcont, hmem, hineq⟩ := h
  -- `continuous_le_rng` coarsens the codomain directly; going through `id` instead forces the
  -- elaborator to synthesize one `TopologicalSpace X` where two different ones are meant
  exact ⟨f, continuous_le_rng hle hcont, hmem, hineq⟩

omit [TopologicalSpace X] in
/-- Pairwise inequivalence forces injectivity — by *reflexivity*, not by an added hypothesis:
distinct arguments have inequivalent images, and equal images would be equivalent to themselves.

Stated on the raw components rather than on `HasCantorAntichainOn`, so that both the packaged
adapter below and consumers that have already destructured a witness can share one proof. -/
private theorem injective_of_pairwise_inequiv {f : (ℕ → Bool) → X}
    (hineq : ∀ x y, x ≠ y → ¬r.r (f x) (f y)) : Function.Injective f := fun x y hxy => by
  by_contra hne
  exact hineq x y hne (hxy ▸ r.refl (f x))

/-- A Cantor antichain is injective.

The inequivalence clause is deliberately **not** restated in the conclusion: it is already the
content of `h`, and a consumer needing it should unpack `h`.  One job per adapter. -/
theorem HasCantorAntichainOn.injective (h : HasCantorAntichainOn r A) :
    ∃ f : (ℕ → Bool) → X, Continuous f ∧ Set.range f ⊆ A ∧ Function.Injective f := by
  obtain ⟨f, hcont, hmem, hineq⟩ := h
  exact ⟨f, hcont, Set.range_subset_iff.mpr hmem, injective_of_pairwise_inequiv hineq⟩

/-- A Cantor antichain forces continuum-many classes.  No metric or completeness assumption:
the argument is the quotient-map injection, and only `Continuous f` mentions the topology. -/
theorem HasCantorAntichainOn.continuum_le_quotient (h : HasCantorAntichainOn r A) :
    Cardinal.continuum ≤ #(Quotient r) := by
  -- unpack `h` directly: the inequivalence is its content, and `injective` is a separate job
  obtain ⟨f, -, -, hineq⟩ := h
  have hq : Function.Injective (fun x : ℕ → Bool => Quotient.mk r (f x)) := by
    intro x y hxy
    by_contra hne
    exact hineq x y hne (Quotient.exact hxy)
  have h1 := lift_mk_le_lift_mk_of_injective hq
  simp only [lift_uzero] at h1
  rw [show lift.{u} #(ℕ → Bool) = Cardinal.continuum from by simp] at h1
  exact h1

/-! ### Cantor antichain → perfect antichain

The converse direction to `HasPerfectAntichainOn.hasCantorAntichainOn` below, and the one that
needs no metric or completeness assumption — only that the ambient space is Hausdorff. -/

/-- **Cantor space has no isolated points.**

Stated as the bare accumulation-point fact rather than as a `PerfectSpace (ℕ → Bool)` instance:
this Mathlib pin supplies no such instance (its only ones require `ConnectedSpace`, or a module
over a field), and a global orphan instance here would be liable to collide with one added
upstream later.

A neighbourhood in the product topology constrains only finitely many coordinates, so some
coordinate is left free; flipping it moves the point without leaving the neighbourhood. -/
private theorem accPt_univ_natBool (x : ℕ → Bool) :
    AccPt x (𝓟 (Set.univ : Set (ℕ → Bool))) := by
  rw [accPt_iff_nhds]
  intro U hU
  rw [nhds_pi, Filter.mem_pi] at hU
  obtain ⟨I, hIfin, V, hV, hVU⟩ := hU
  obtain ⟨n, -, hn⟩ := Set.infinite_univ.exists_notMem_finite hIfin
  refine ⟨Function.update x n (!x n), ⟨hVU fun i hi => ?_, trivial⟩, fun hEq => ?_⟩
  · -- `i` is constrained by the neighbourhood, so it is not the flipped coordinate
    rw [Function.update_of_ne (fun h : i = n => hn (h ▸ hi))]
    exact mem_of_mem_nhds (hV i)
  · exact Bool.not_ne_self (x n) (Function.update_self n (!x n) x ▸ congrFun hEq n)

/-- **A Cantor antichain is a perfect antichain.**

The range is closed because a continuous injection out of a compact space into a Hausdorff one is
a closed embedding; and it inherits Cantor space's lack of isolated points by transporting
accumulation points along that injection.  No metric, completeness, or second-countability
assumption is needed — only `T2Space`. -/

theorem HasCantorAntichainOn.hasPerfectAntichainOn [T2Space X]
    (h : HasCantorAntichainOn r A) : HasPerfectAntichainOn r A := by
  obtain ⟨f, hcont, hmem, hineq⟩ := h
  have hinj : Function.Injective f := injective_of_pairwise_inequiv hineq
  have hemb := hcont.isClosedEmbedding hinj
  refine ⟨Set.range f, ⟨hemb.isClosed_range, ?_⟩, ⟨f (fun _ => false), ⟨_, rfl⟩⟩,
    Set.range_subset_iff.mpr hmem, ?_⟩
  · rintro _ ⟨x, rfl⟩
    -- spelled out: dot notation on `AccPt` resolves to `Filter.NeBot.map`, which is not this
    simpa [Filter.map_principal] using
      AccPt.map (accPt_univ_natBool x) hcont.continuousAt hinj
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hr
    by_contra hne
    exact hineq a b (fun hab => hne (congrArg f hab)) hr

/-- Thinness rules out a Cantor antichain.  The converse of `IsThinOn.of_no_cantorAntichain`
below, and much cheaper: that direction needs a complete metric space, this one only `T2Space`. -/
theorem IsThinOn.no_cantorAntichain [T2Space X] (h : IsThinOn r A) :
    ¬HasCantorAntichainOn r A :=
  fun hc => h hc.hasPerfectAntichainOn

/-! ### Adapters needing the Cantor injection

`Perfect.exists_nat_bool_injection` needs a complete metric space, but **not** second
countability. -/

/-- A perfect antichain yields a Cantor antichain: `Perfect.exists_nat_bool_injection` together
with the observation that the injection's range lies in the perfect set, hence in `A`. -/
theorem HasPerfectAntichainOn.hasCantorAntichainOn {α : Type u} [MetricSpace α]
    [CompleteSpace α] {r : Setoid α} {A : Set α}
    (h : HasPerfectAntichainOn r A) : HasCantorAntichainOn r A := by
  obtain ⟨P, hperf, hne, hsub, hanti⟩ := h
  obtain ⟨f, hrange, hcont, hinj⟩ := hperf.exists_nat_bool_injection hne
  refine ⟨f, hcont, fun x => hsub (hrange (mem_range_self x)), fun x y hxy hr => ?_⟩
  exact hxy (hinj (hanti _ (hrange (mem_range_self x)) _ (hrange (mem_range_self y)) hr))

/-- Refuting Cantor antichains suffices for thinness. -/
theorem IsThinOn.of_no_cantorAntichain {α : Type u} [MetricSpace α] [CompleteSpace α]
    {r : Setoid α} {A : Set α} (h : ¬HasCantorAntichainOn r A) : IsThinOn r A :=
  fun hp => h hp.hasCantorAntichainOn

/-! ### Perfect transversal → continuum classes -/

/-- If an equivalence relation has a perfect set of pairwise inequivalent elements, it has at
least continuum classes.

No second countability: the route is the Cantor antichain, i.e. only the lower bound of
`Perfect.mk_eq_continuum`, which is exactly the half that does not need it. -/
theorem continuum_classes_of_perfect_transversal {α : Type u}
    [MetricSpace α] [CompleteSpace α]
    (r : Setoid α) {C : Set α} (hperf : Perfect C) (hne : C.Nonempty)
    (hinequiv : ∀ x ∈ C, ∀ y ∈ C, r.r x y → x = y) :
    Cardinal.continuum ≤ #(Quotient r) :=
  (HasPerfectAntichainOn.hasCantorAntichainOn
    (A := C) ⟨C, hperf, hne, subset_rfl, hinequiv⟩).continuum_le_quotient

/-- If an equivalence relation has a perfect set of pairwise inequivalent elements, it has
exactly continuum classes (assuming the ambient space has cardinality ≤ continuum).

No second countability: the upper bound arrives explicitly as `hle`. -/
theorem eq_continuum_classes_of_perfect_transversal {α : Type u}
    [MetricSpace α] [CompleteSpace α]
    (r : Setoid α) {C : Set α} (hperf : Perfect C) (hne : C.Nonempty)
    (hinequiv : ∀ x ∈ C, ∀ y ∈ C, r.r x y → x = y)
    (hle : #α ≤ Cardinal.continuum) :
    #(Quotient r) = Cardinal.continuum := by
  apply le_antisymm
  · calc #(Quotient r) ≤ #α := Cardinal.mk_le_of_surjective (Quotient.mk_surjective)
      _ ≤ Cardinal.continuum := hle
  · exact continuum_classes_of_perfect_transversal r hperf hne hinequiv

/-! ### Polish space cardinality upper bound -/

/-- A Polish space has cardinality ≤ continuum. -/
theorem mk_le_continuum_of_polish {α : Type u} [MetricSpace α] [CompleteSpace α]
    [SecondCountableTopology α] [Nonempty α] :
    #α ≤ Cardinal.continuum := by
  obtain ⟨f, _, hf_surj⟩ := PolishSpace.exists_nat_nat_continuous_surjective α
  have h1 := lift_mk_le_lift_mk_of_surjective hf_surj
  simp only [lift_uzero] at h1
  exact h1.trans (by simp [aleph0_power_aleph0])

/-- The quotient of a Polish space has cardinality ≤ continuum. -/
theorem mk_quotient_le_continuum_of_polish {α : Type u} [MetricSpace α] [CompleteSpace α]
    [SecondCountableTopology α] [Nonempty α] (r : Setoid α) :
    #(Quotient r) ≤ Cardinal.continuum :=
  (Cardinal.mk_le_of_surjective Quotient.mk_surjective).trans mk_le_continuum_of_polish

/-! ### Packaging the Cantor-scheme builders

Wrappers only: the existential content is `CantorAntichain.lean`'s, restated in the vocabulary
above so that consumers need not unpack it.  Each concludes at the scheme's own root; use
`HasCantorAntichainOn.mono` to enlarge to an ambient set. -/

/-- `CantorScheme.exists_antichain_map` in antichain vocabulary, concluding at the scheme root
`A []` via branch membership at level zero. -/
theorem CantorScheme.hasCantorAntichainOn {α : Type u} [PseudoMetricSpace α]
    (r : Setoid α) {A : List Bool → Set α}
    (hlim : ∀ x : ℕ → Bool, (⋂ n, A (PiNat.res x n)).Nonempty)
    (hdiam : CantorScheme.VanishingDiam A)
    (hcross : ∀ l : List Bool, ∀ x ∈ A (false :: l), ∀ y ∈ A (true :: l), ¬ r.r x y) :
    HasCantorAntichainOn r (A []) := by
  obtain ⟨f, hcont, -, hmem, hineq⟩ := CantorScheme.exists_antichain_map r hlim hdiam hcross
  exact ⟨f, hcont, fun a => by simpa only [PiNat.res_zero] using hmem a 0, hineq⟩

/-- `CantorScheme.exists_antichain_map_of_splitting` in antichain vocabulary. -/
theorem CantorScheme.hasCantorAntichainOn_of_splitting {α : Type u} [MetricSpace α]
    [CompleteSpace α] (r : Setoid α) (P : Set α → Prop)
    (hcl : ∀ F, P F → IsClosed F) (hne : ∀ F, P F → F.Nonempty)
    {E : Set α} (hE : P E)
    (hsplit : ∀ F, P F → ∀ ε : ENNReal, 0 < ε →
      ∃ F₀ F₁ : Set α, P F₀ ∧ P F₁ ∧ F₀ ⊆ F ∧ F₁ ⊆ F ∧
        Metric.ediam F₀ ≤ ε ∧ Metric.ediam F₁ ≤ ε ∧
        ∀ x ∈ F₀, ∀ y ∈ F₁, ¬ r.r x y) :
    HasCantorAntichainOn r E := by
  obtain ⟨f, hcont, -, hmem, hineq⟩ :=
    CantorScheme.exists_antichain_map_of_splitting r P hcl hne hE hsplit
  exact ⟨f, hcont, hmem, hineq⟩

/-! ### Countable quotients from countable ranges -/

namespace FirstOrder.Language

/-- A quotient is countable when a map with countable range refines the relation: fibres of the
map lie inside classes.  The proof chooses one preimage for each value in the range (classical
choice; not a Borel selector and not a choice of canonical structures). -/
theorem countable_quotient_of_countable_range {X T : Type*} (s : Setoid X) (t : X → T)
    (hrange : (Set.range t).Countable) (h : ∀ x y, t x = t y → s.r x y) :
    Countable (Quotient s) := by
  classical
  have : Countable (Set.range t) := hrange.to_subtype
  refine Function.Surjective.countable (f := fun v : Set.range t => Quotient.mk s v.2.choose) ?_
  intro q
  induction q using Quotient.inductionOn with | _ x =>
  refine ⟨⟨t x, x, rfl⟩, Quotient.sound (h _ _ ?_)⟩
  exact (⟨x, rfl⟩ : t x ∈ Set.range t).choose_spec

end FirstOrder.Language

end

end _Consolidated_011

-- Source: InfinitaryLogic.Descriptive.PermTopology
section _Consolidated_012

/-!
# The pointwise-convergence topology on `S∞ = Equiv.Perm ℕ` (issue #27, commit 1)

The infinite symmetric group `Equiv.Perm ℕ` carries a canonical Polish topology — the topology of
pointwise convergence. Mathlib puts no topology on `Equiv.Perm ℕ`, so we install it here via the
**pair embedding**
```
embed : Equiv.Perm ℕ → (ℕ → ℕ) × (ℕ → ℕ),   embed σ = (⇑σ, ⇑σ⁻¹)
```
into a product of two copies of Baire space `ℕ → ℕ`. The image is the closed set of pairs of
mutually inverse functions, so `embed` is a closed embedding — the route to Polishness (commit 2).

## Main results

- `NatPerm.embed`, `instTopologicalSpacePermNat`: the pair embedding and the induced topology.
- `NatPerm.isClosedEmbedding_embed`: `embed` is a closed embedding, cut out by the two inverse
  equations (`NatPerm.range_embed`, `NatPerm.isClosed_range_embed`).
- `NatPerm.continuous_apply_perm`, `NatPerm.continuous_inv_apply`: the evaluations `σ ↦ σ n` and
  `σ ↦ σ⁻¹ n` are continuous.
- `NatPerm.isClopen_stab` and `NatPerm.hasBasis_nhds`: the **acceptance lemma** — the finite
  pointwise stabilizers `{σ | ∀ i ∈ s, σ i = σ₀ i}` are clopen and form a neighborhood basis at
  every `σ₀`. This pins the induced topology to the intended pointwise one (the pair embedding
  could a priori be finer).

## Design

`NatPerm.continuous_evalComp` is the reusable primitive underlying continuity throughout this
tranche: evaluating a continuous function-valued map at a *continuously varying discrete index* is
continuous, because the index can be frozen on a clopen neighborhood. It powers the closed-range
computation here and the continuity of multiplication (commit 2) and of the logic action
(commit 3).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Topology Filter

namespace NatPerm

/-- **Localized evaluation.** If `f : X → I → Y` is continuous and `e : X → I` is continuous into a
discrete space `I`, then `x ↦ f x (e x)` is continuous: near any `x₀` the index `e x` is frozen at
`e x₀` on the clopen set `e ⁻¹' {e x₀}`, where the map reduces to the continuous `x ↦ f x
(e x₀)`. -/
theorem continuous_evalComp {X I Y : Type*} [TopologicalSpace X] [TopologicalSpace I]
    [DiscreteTopology I] [TopologicalSpace Y] {f : X → I → Y} (hf : Continuous f)
    {e : X → I} (he : Continuous e) : Continuous fun x => f x (e x) := by
  rw [continuous_iff_continuousAt]
  intro x
  refine (((continuous_apply (e x)).comp hf).continuousAt).congr ?_
  filter_upwards [he.continuousAt.preimage_mem_nhds ((isOpen_discrete
      {e x}).mem_nhds rfl)] with y hy
  simp only [Set.mem_preimage, Set.mem_singleton_iff] at hy
  show f y (e x) = f y (e y)
  rw [hy]

/-! ## The embedding and the induced topology -/

/-- The pair embedding `σ ↦ (σ, σ⁻¹)` of `Equiv.Perm ℕ` into `(ℕ → ℕ) × (ℕ → ℕ)`. -/
def embed (σ : Equiv.Perm ℕ) : (ℕ → ℕ) × (ℕ → ℕ) := (⇑σ, ⇑σ⁻¹)

/-- The topology of pointwise convergence on `Equiv.Perm ℕ`, induced by the pair embedding. -/
instance instTopologicalSpacePermNat : TopologicalSpace (Equiv.Perm ℕ) :=
  TopologicalSpace.induced embed inferInstance

theorem isInducing_embed : IsInducing embed := ⟨rfl⟩

theorem continuous_embed : Continuous embed := isInducing_embed.continuous

theorem embed_injective : Function.Injective embed := fun _ _ h =>
  Equiv.coe_inj.mp (congrArg Prod.fst h)

/-- The coercion `σ ↦ ⇑σ` into `ℕ → ℕ` is continuous. -/
theorem continuous_coe : Continuous fun σ : Equiv.Perm ℕ => (⇑σ : ℕ → ℕ) :=
  continuous_fst.comp continuous_embed

/-- The inverse coercion `σ ↦ ⇑σ⁻¹` into `ℕ → ℕ` is continuous. -/
theorem continuous_coe_inv : Continuous fun σ : Equiv.Perm ℕ => (⇑σ⁻¹ : ℕ → ℕ) :=
  continuous_snd.comp continuous_embed

/-- Evaluation `σ ↦ σ n` is continuous. -/
theorem continuous_apply_perm (n : ℕ) : Continuous fun σ : Equiv.Perm ℕ => σ n :=
  (continuous_apply n).comp continuous_coe

/-- Evaluation `σ ↦ σ⁻¹ n` is continuous. -/
theorem continuous_inv_apply (n : ℕ) : Continuous fun σ : Equiv.Perm ℕ => σ⁻¹ n :=
  (continuous_apply n).comp continuous_coe_inv

/-! ## The image is closed -/

/-- The image of `embed` is the set of pairs of mutually inverse functions. -/
theorem range_embed :
    Set.range embed =
      {p : (ℕ → ℕ) × (ℕ → ℕ) | (∀ n, p.1 (p.2 n) = n) ∧ (∀ n, p.2 (p.1 n) = n)} := by
  ext p
  constructor
  · rintro ⟨σ, rfl⟩
    exact ⟨fun n => by simp [embed], fun n => by simp [embed]⟩
  · rintro ⟨h1, h2⟩
    exact ⟨Equiv.mk p.1 p.2 h2 h1, by ext <;> simp [embed]⟩

theorem isClosed_range_embed : IsClosed (Set.range embed) := by
  rw [range_embed, Set.ofPred_and]
  refine IsClosed.inter ?_ ?_
  · rw [Set.ofPred_forall]
    exact isClosed_iInter fun n => isClosed_eq
      (continuous_evalComp continuous_fst ((continuous_apply n).comp continuous_snd))
          continuous_const
  · rw [Set.ofPred_forall]
    exact isClosed_iInter fun n => isClosed_eq
      (continuous_evalComp continuous_snd ((continuous_apply n).comp continuous_fst))
          continuous_const

/-- `embed` is a closed embedding: pointwise-inducing, injective, with closed range. -/
theorem isClosedEmbedding_embed : IsClosedEmbedding embed :=
  ⟨⟨isInducing_embed, embed_injective⟩, isClosed_range_embed⟩

/-! ## Acceptance lemma: finite pointwise stabilizers are a clopen neighborhood basis -/

/-- The finite pointwise stabilizer: permutations agreeing with `σ₀` on the finite set `s`. -/
def stab (s : Finset ℕ) (σ₀ : Equiv.Perm ℕ) : Set (Equiv.Perm ℕ) := {σ | ∀ i ∈ s, σ i = σ₀ i}

/-- Each finite pointwise stabilizer is clopen. -/
theorem isClopen_stab (s : Finset ℕ) (σ₀ : Equiv.Perm ℕ) : IsClopen (stab s σ₀) := by
  have : stab s σ₀ = ⋂ i ∈ s, {σ : Equiv.Perm ℕ | σ i = σ₀ i} := by
    ext σ; simp only [stab, Set.mem_ofPred_eq, Set.mem_iInter]
  rw [this]
  exact isClopen_biInter_finset fun i _ =>
    (isClopen_discrete {σ₀ i}).preimage (continuous_apply_perm i)

/-- Cylinder neighborhood basis in `ℕ → ℕ`: sets fixing finitely many coordinates. -/
theorem hasBasis_nhds_fun (a : ℕ → ℕ) :
    (𝓝 a).HasBasis (fun _ : Finset ℕ => True) (fun s => {g : ℕ → ℕ | ∀ i ∈ s, g i = a i}) := by
  rw [nhds_pi]
  simp only [nhds_discrete]
  refine (hasBasis_pi (fun i => hasBasis_pure (a i))).to_hasBasis ?_ ?_
  · rintro ⟨I, _⟩ ⟨hIfin, -⟩
    refine ⟨hIfin.toFinset, trivial, ?_⟩
    intro g hg
    rw [Set.mem_pi]
    intro i hi
    rw [Set.mem_singleton_iff]
    exact hg i (hIfin.mem_toFinset.mpr hi)
  · rintro s -
    refine ⟨⟨(s : Set ℕ), fun _ => ()⟩, ⟨s.finite_toSet, fun i _ => trivial⟩, ?_⟩
    intro g hg i hi
    rw [Set.mem_pi] at hg
    have := hg i (Finset.mem_coe.mpr hi)
    rwa [Set.mem_singleton_iff] at this

/-- **Acceptance lemma.** The finite pointwise stabilizers form a neighborhood basis at every
`σ₀`, so the induced topology is exactly the pointwise-convergence topology — controlling `σ` on a
finite set already controls `σ⁻¹` on the corresponding image, so the inverse coordinates in the
pair embedding contribute no finer neighborhoods. -/
theorem hasBasis_nhds (σ₀ : Equiv.Perm ℕ) :
    (𝓝 σ₀).HasBasis (fun _ : Finset ℕ => True) (fun s => stab s σ₀) := by
  have hprod := (hasBasis_nhds_fun (⇑σ₀)).prod (hasBasis_nhds_fun (⇑σ₀⁻¹))
  rw [isInducing_embed.nhds_eq_comap σ₀]
  have hnb : (𝓝 (embed σ₀)) = 𝓝 (⇑σ₀ : ℕ → ℕ) ×ˢ 𝓝 (⇑σ₀⁻¹ : ℕ → ℕ) := nhds_prod_eq
  rw [hnb]
  refine (hprod.comap embed).to_hasBasis ?_ ?_
  · rintro ⟨s, t⟩ -
    refine ⟨s ∪ t.image (⇑σ₀⁻¹), trivial, ?_⟩
    intro σ hσ
    simp only [stab, Set.mem_ofPred_eq] at hσ
    simp only [embed, Set.mem_preimage, Set.mem_prod, Set.mem_ofPred_eq]
    refine ⟨fun i hi => hσ i (Finset.mem_union_left _ hi), fun j hj => ?_⟩
    have hk : σ (σ₀⁻¹ j) = σ₀ (σ₀⁻¹ j) :=
      hσ (σ₀⁻¹ j) (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hj))
    have hj' : σ (σ₀⁻¹ j) = j := by rw [hk]; simp only [Equiv.Perm.coe_inv, Equiv.apply_symm_apply]
    show σ⁻¹ j = σ₀⁻¹ j
    have h := congrArg (fun x => σ⁻¹ x) hj'
    simpa only [Equiv.Perm.coe_inv, Equiv.symm_apply_apply] using h.symm
  · rintro s -
    refine ⟨(s, ∅), ⟨trivial, trivial⟩, ?_⟩
    intro σ hσ
    simp only [embed, Set.mem_preimage, Set.mem_prod, Set.mem_ofPred_eq] at hσ
    simp only [stab, Set.mem_ofPred_eq]
    exact fun i hi => hσ.1 i hi

end NatPerm

end

end _Consolidated_012

-- Source: InfinitaryLogic.Descriptive.PermPolishGroup
section _Consolidated_013

/-!
# `S∞ = Equiv.Perm ℕ` is a Polish topological group (issue #27, commit 2)

Building on the pointwise-convergence topology of `PermTopology.lean`:

- `Equiv.Perm ℕ` is a **Polish space**, as a closed subspace of `(ℕ → ℕ) × (ℕ → ℕ)` via the pair
  embedding (`NatPerm.isClosedEmbedding_embed`).
- Multiplication `(σ, τ) ↦ σ * τ` and inversion `σ ↦ σ⁻¹` are **continuous**, so `Equiv.Perm ℕ` is
  a topological group (`IsTopologicalGroup`).

Continuity of multiplication factors coordinatewise through `NatPerm.continuous_evalComp`:
`(σ * τ) n = σ (τ n)` evaluates `σ` at the continuously varying discrete index `τ n`. Inversion is
immediate: the pair embedding intertwines it with `Prod.swap`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Topology

namespace NatPerm

/-- `Equiv.Perm ℕ` is Polish: a closed subspace of `(ℕ → ℕ) × (ℕ → ℕ)`. -/
instance instPolishSpacePermNat : PolishSpace (Equiv.Perm ℕ) :=
  isClosedEmbedding_embed.polishSpace

/-- Multiplication on `Equiv.Perm ℕ` is continuous. -/
theorem continuous_mul : Continuous fun p : Equiv.Perm ℕ × Equiv.Perm ℕ => p.1 * p.2 := by
  rw [isInducing_embed.continuous_iff]
  refine Continuous.prodMk (continuous_pi fun n => ?_) (continuous_pi fun n => ?_)
  · -- (embed (p.1 * p.2)).1 n = p.1 (p.2 n)
    simp only [Function.comp_apply, Equiv.Perm.coe_mul]
    exact continuous_evalComp (continuous_coe.comp continuous_fst)
      ((continuous_apply_perm n).comp continuous_snd)
  · -- (embed (p.1 * p.2)).2 n = p.2⁻¹ (p.1⁻¹ n)
    simp only [Function.comp_apply, mul_inv_rev, Equiv.Perm.coe_mul]
    exact continuous_evalComp (continuous_coe_inv.comp continuous_snd)
      ((continuous_inv_apply n).comp continuous_fst)

/-- Inversion on `Equiv.Perm ℕ` is continuous: `embed` intertwines it with `Prod.swap`. -/
theorem continuous_inv : Continuous fun σ : Equiv.Perm ℕ => σ⁻¹ := by
  rw [isInducing_embed.continuous_iff]
  have h : embed ∘ (fun σ : Equiv.Perm ℕ => σ⁻¹) = Prod.swap ∘ embed := by
    funext σ; simp only [Function.comp, embed, Equiv.Perm.coe_inv, inv_inv, Prod.swap_prod_mk]
  rw [h]
  exact continuous_swap.comp continuous_embed

instance instContinuousMulPermNat : ContinuousMul (Equiv.Perm ℕ) := ⟨continuous_mul⟩
instance instContinuousInvPermNat : ContinuousInv (Equiv.Perm ℕ) := ⟨continuous_inv⟩

/-- `Equiv.Perm ℕ` with the pointwise topology is a topological group. -/
instance instIsTopologicalGroupPermNat : IsTopologicalGroup (Equiv.Perm ℕ) := ⟨⟩

end NatPerm

end

end _Consolidated_013

-- Source: InfinitaryLogic.Descriptive.RankedThinness
section _Consolidated_014

/-!
# Thinness from a countable-ordinal rank

The standard route to thinness: equip the points with a rank below `ω₁`, know that each
fixed-rank antichain is countable, and know that a Cantor antichain has bounded rank.  Then a
Cantor antichain would be a countable union of countable sets while being of size continuum.

`ThinRankAnalysis` bundles exactly that **evidence**.  `no_cantorAntichain` and `isThinOn` are
derived from it, not fields: a structure whose fields already asserted the conclusion would
prove nothing.

The Cantor-antichain hypothesis is the **refined** one: the rank need only be bounded on a
continuously and injectively embedded Cantor *subcopy* of the antichain, not on the whole of it.
That is all the countability contradiction consumes, and it is markedly easier to supply.
`ThinRankAnalysis.of_bounded_on_cantor_antichains` recovers the structure from a bound on the whole
antichain, for producers that happen to have one.

`Setoid.countable_antichain` is the elementary quotient step, factored out because it is
independent of any rank and useful on its own.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set

universe u

/-- An antichain injects into the quotient, so a countable quotient forces a countable
antichain.  No topology and no rank. -/
theorem Setoid.countable_antichain {X : Type u} (r : Setoid X) [Countable (Quotient r)]
    {B : Set X} (hB : ∀ x ∈ B, ∀ y ∈ B, r.r x y → x = y) : B.Countable := by
  have hinj : Function.Injective (fun x : B => Quotient.mk r x.1) := by
    intro x y hxy
    exact Subtype.ext (hB x.1 x.2 y.1 y.2 (Quotient.exact hxy))
  exact Set.countable_coe_iff.mp (Function.Injective.countable hinj)

variable {X : Type u} [TopologicalSpace X]

/-- The evidence that a rank witnesses thinness of `A` for `r`. -/

structure ThinRankAnalysis (r : Setoid X) (A : Set X) where
  /-- The rank function. -/
  rank : X → Ordinal.{0}
  /-- Ranks of points of `A` are countable ordinals. -/
  rank_lt_omega1 : ∀ x ∈ A, rank x < Ordinal.omega 1
  /-- Each fixed-rank antichain inside `A` is countable. -/
  fixedRankAntichains_countable :
    ∀ α < Ordinal.omega 1, ∀ B : Set X, B ⊆ A → (∀ x ∈ B, rank x = α) →
      (∀ x ∈ B, ∀ y ∈ B, r.r x y → x = y) → B.Countable
  /-- Every Cantor antichain contains a Cantor **subcopy** on which the ranks are bounded below
  `ω₁`.  The bound need not hold on the whole antichain.

  `e` is stored as continuous and injective: continuity certifies the intended Cantor subcopy,
  while injectivity is what the contradiction below consumes.  No separate `IsEmbedding` witness is
  required. -/
  bounded_on_refined_cantor_antichains :
    ∀ f : (ℕ → Bool) → X, Continuous f → (∀ x, f x ∈ A) →
      (∀ x y, x ≠ y → ¬r.r (f x) (f y)) →
      ∃ e : (ℕ → Bool) → (ℕ → Bool),
        Continuous e ∧ Function.Injective e ∧
          ∃ β < Ordinal.omega 1, ∀ x, rank (f (e x)) < β

namespace ThinRankAnalysis

variable {r : Setoid X} {A : Set X}

/-- **The slicing contradiction**, on a single antichain with a rank bound.

Factored out so `no_cantorAntichain` can apply it to the *subcopy* the refined field supplies,
without the argument being written twice.  It uses membership, pairwise inequivalence (hence
injectivity), fixed-rank countability, and the rank bound; it has no topological hypothesis. -/
private theorem false_of_bounded_antichain (T : ThinRankAnalysis r A)
    (f : (ℕ → Bool) → X) (hmem : ∀ x, f x ∈ A)
    (hineq : ∀ x y, x ≠ y → ¬r.r (f x) (f y))
    {β : Ordinal.{0}} (hβ : β < Ordinal.omega 1) (hbound : ∀ x, T.rank (f x) < β) : False := by
  -- injectivity from reflexivity, as in `HasCantorAntichainOn.injective`
  have hinj : Function.Injective f := by
    intro x y hxy
    by_contra hne
    exact hineq x y hne (hxy ▸ r.refl (f x))
  -- any subset of the range is an antichain: distinct points come from distinct arguments
  have hanti : ∀ B : Set X, B ⊆ Set.range f → ∀ x ∈ B, ∀ y ∈ B, r.r x y → x = y := by
    rintro B hBsub x hx y hy hr
    obtain ⟨a, rfl⟩ := hBsub hx
    obtain ⟨b, rfl⟩ := hBsub hy
    by_contra hne
    exact hineq a b (fun h => hne (congrArg f h)) hr
  -- slice the range by rank
  have hcov : Set.range f ⊆ ⋃ α : Set.Iio β, {y ∈ Set.range f | T.rank y = α.1} := by
    rintro _ ⟨a, rfl⟩
    exact Set.mem_iUnion.mpr ⟨⟨T.rank (f a), hbound a⟩, ⟨a, rfl⟩, rfl⟩
  have : Countable (Set.Iio β) := InfinitaryLogic.countable_Iio_of_lt_omega1 β hβ
  have hpiece : ∀ α : Set.Iio β, ({y ∈ Set.range f | T.rank y = α.1} : Set X).Countable := by
    intro α
    refine T.fixedRankAntichains_countable α.1 (lt_trans α.2 hβ) _ ?_ (fun y hy => hy.2) ?_
    · rintro y ⟨⟨a, rfl⟩, -⟩; exact hmem a
    · exact hanti _ (fun y hy => hy.1)
  have hcount : (Set.range f).Countable :=
    Set.Countable.mono hcov (Set.countable_iUnion hpiece)
  -- but the range is an injective image of Cantor space, which is uncountable by diagonalization
  have huncount : ¬(Set.range f).Countable := by
    intro h
    let _ : Countable (Set.range f) := Set.countable_coe_iff.mpr h
    have hCantor : Countable (ℕ → Bool) :=
      Function.Injective.countable
        (f := fun x => (⟨f x, ⟨x, rfl⟩⟩ : Set.range f))
        (fun x y hxy => hinj (Subtype.mk.inj hxy))
    let _ : Countable (ℕ → Bool) := hCantor
    obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
    let d : ℕ → Bool := fun n => !(g n n)
    obtain ⟨n, hn⟩ := hg d
    have hdiag := congrFun hn n
    simp only [Bool.eq_not_self, d] at hdiag
  exact huncount hcount

/-- **No Cantor antichain.**  Pass to the Cantor subcopy the analysis supplies, on which the ranks
are bounded; that subcopy is the union, over the countably many ordinals below the bound, of
fixed-rank antichains — each countable — hence countable, while being a continuous injective image
of Cantor space.

Continuity of `e` is not consumed here — only its injectivity is, to keep the composite an
antichain.  The field promises continuity because that is what makes the subcopy a genuine Cantor
subcopy, which is what a producer must supply and other consumers may need. -/
theorem no_cantorAntichain (T : ThinRankAnalysis r A) : ¬HasCantorAntichainOn r A := by
  rintro hC
  obtain ⟨f, hcont, hmem, hineq⟩ := hC
  obtain ⟨e, -, heinj, β, hβ, hbound⟩ :=
    T.bounded_on_refined_cantor_antichains f hcont hmem hineq
  exact T.false_of_bounded_antichain (f ∘ e) (fun x => hmem (e x))
    (fun x y hxy => hineq (e x) (e y) fun h => hxy (heinj h)) hβ hbound

/-- **Thinness.**  Immediate from `no_cantorAntichain`, since a perfect antichain would give a
Cantor antichain. -/

theorem isThinOn {α : Type u} [MetricSpace α] [CompleteSpace α] {r : Setoid α} {A : Set α}
    (T : ThinRankAnalysis r A) : IsThinOn r A :=
  IsThinOn.of_no_cantorAntichain T.no_cantorAntichain

/-- **Compatibility with a bound on the whole antichain.**  A producer that can bound the rank on
*every* Cantor antichain — the stronger, older hypothesis — is a ranked thinness analysis: take the
subcopy to be the identity.

Only this direction is supplied, and no converse is claimed: a bound on some subcopy does not
recover one on the whole antichain, which is exactly why the field was weakened.

A `def`, not a `theorem`: `ThinRankAnalysis` is evidence, not a proposition. -/
def of_bounded_on_cantor_antichains (rank : X → Ordinal.{0})
    (rank_lt_omega1 : ∀ x ∈ A, rank x < Ordinal.omega 1)
    (fixedRankAntichains_countable :
      ∀ α < Ordinal.omega 1, ∀ B : Set X, B ⊆ A → (∀ x ∈ B, rank x = α) →
        (∀ x ∈ B, ∀ y ∈ B, r.r x y → x = y) → B.Countable)
    (bounded : ∀ f : (ℕ → Bool) → X, Continuous f → (∀ x, f x ∈ A) →
      (∀ x y, x ≠ y → ¬r.r (f x) (f y)) → ∃ β < Ordinal.omega 1, ∀ x, rank (f x) < β) :
    ThinRankAnalysis r A where
  rank := rank
  rank_lt_omega1 := rank_lt_omega1
  fixedRankAntichains_countable := fixedRankAntichains_countable
  bounded_on_refined_cantor_antichains := fun f hcont hmem hineq =>
    ⟨id, continuous_id, Function.injective_id, bounded f hcont hmem hineq⟩

end ThinRankAnalysis

end

end _Consolidated_014

-- Source: InfinitaryLogic.Descriptive.StructureSpace
section _Consolidated_015

/-!
# Coding Space for Countable Structures

This file defines the space of countable relational L-structures coded as
functions from relation queries to Bool. The carrier-parametric versions
`RelQueryOn L α` and `StructureSpaceOn L α` generalize over the carrier type,
while `RelQuery L` and `StructureSpace L` specialize to carrier ℕ.

## Main Definitions

- `RelQueryOn L α`: Carrier-parametric relation query index type.
- `StructureSpaceOn L α`: Carrier-parametric coding space `RelQueryOn L α → Bool`.
- `RelQuery L`: Relation queries for carrier ℕ (= `RelQueryOn L ℕ`).
- `StructureSpace L`: The coding space for ℕ-structures (= `StructureSpaceOn L ℕ`).
- `StructureSpaceOn.toStructure`: Decode a code into an L-structure on carrier α.
- `StructureSpaceOn.ofStructure`: Encode a structure into a code.

## Main Results

- `StructureSpaceOn.relMap_toStructure`: Relation holding in the decoded structure
  corresponds to the code returning `true`.
- `StructureSpaceOn.toStructure_ofStructure`: Round-trip from structure to code to structure
  preserves relation satisfaction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder

namespace Language

open Structure

variable (L : Language.{u, v})

/-- A carrier-parametric relation query: a choice of relation symbol and a tuple
of elements from the carrier type α. -/
def RelQueryOn (α : Type*) := Σ (R : Σ l, L.Relations l), (Fin R.1 → α)

/-- A relation query for carrier ℕ. -/
def RelQuery := RelQueryOn L ℕ

variable {L}

instance [Countable (Σ l, L.Relations l)] [Countable α] : Countable (RelQueryOn L α) := by
  unfold RelQueryOn
  infer_instance

instance [Countable (Σ l, L.Relations l)] : Countable (RelQuery L) := by
  unfold RelQuery
  infer_instance

/-- The carrier-parametric coding space for L-structures on α: for each relation
query, does the relation hold on that tuple? This is an `abbrev` so type class
resolution can see through it. -/
abbrev StructureSpaceOn (L : Language.{u, v}) (α : Type*) := RelQueryOn L α → Bool

/-- The coding space for countable L-structures on ℕ: for each relation query,
does the relation hold on that tuple? -/

def StructureSpace (L : Language.{u, v}) := StructureSpaceOn L ℕ

/-- The pair space for carrier α. -/
abbrev StructurePairSpaceOn (L : Language.{u, v}) (α : Type*) :=
  StructureSpaceOn L α × StructureSpaceOn L α

namespace StructureSpaceOn

variable {α : Type*}

/-- Decode a code into an L-structure on carrier α.
Relations are determined by the code; functions are eliminated by `IsRelational`. -/
@[reducible] noncomputable def toStructure [L.IsRelational]
    (c : StructureSpaceOn L α) : L.Structure α where
  funMap := fun f => isEmptyElim f
  RelMap := fun {_} R v => c ⟨⟨_, R⟩, v⟩ = true

/-- The relation holding in the decoded structure corresponds to the code value. -/
@[simp]
theorem relMap_toStructure [L.IsRelational] (c : StructureSpaceOn L α)
    {l : ℕ} (R : L.Relations l) (v : Fin l → α) :
    @Structure.RelMap _ _ c.toStructure _ R v ↔ c ⟨⟨l, R⟩, v⟩ = true :=
  Iff.rfl

/-- Encode an L-structure on carrier α into a code.
Takes an explicit structure instance rather than using the typeclass. -/
noncomputable def ofStructure [L.IsRelational]
    (inst : L.Structure α) : StructureSpaceOn L α :=
  fun ⟨⟨_, R⟩, v⟩ => @decide _ (Classical.dec (@Structure.RelMap _ _ inst _ R v))

/-- Round-trip: decoding the code of a structure preserves relation satisfaction. -/
theorem toStructure_ofStructure [L.IsRelational]
    (inst : L.Structure α) {l : ℕ} (R : L.Relations l) (v : Fin l → α) :
    @Structure.RelMap _ _ (ofStructure inst).toStructure _ R v ↔
    @Structure.RelMap _ _ inst _ R v := by
  simp only [relMap_toStructure, ofStructure, decide_eq_true_eq]

/-- Round-trip: encoding a decoded structure recovers the original code. -/
theorem ofStructure_toStructure [L.IsRelational]
    (c : StructureSpaceOn L α) : ofStructure (c.toStructure) = c := by
  funext ⟨⟨l, R⟩, v⟩
  simp only [ofStructure, relMap_toStructure]
  cases c ⟨⟨l, R⟩, v⟩ <;> simp

end StructureSpaceOn

-- ℕ-specialized wrappers for dot-notation on `StructureSpace`.
namespace StructureSpace

/-- Decode a code into an L-structure on ℕ. -/
@[reducible] noncomputable def toStructure [L.IsRelational]
    (c : StructureSpace L) : L.Structure ℕ :=
  StructureSpaceOn.toStructure c

/-- The relation holding in the decoded structure corresponds to the code value. -/
@[simp]
theorem relMap_toStructure [L.IsRelational] (c : StructureSpace L)
    {l : ℕ} (R : L.Relations l) (v : Fin l → ℕ) :
    @Structure.RelMap _ _ c.toStructure _ R v ↔ c ⟨⟨l, R⟩, v⟩ = true :=
  Iff.rfl

/-- Encode an L-structure on ℕ into a code. -/
noncomputable def ofStructure [L.IsRelational]
    (inst : L.Structure ℕ) : StructureSpace L :=
  StructureSpaceOn.ofStructure inst

/-- Round-trip: decoding the code of a structure preserves relation satisfaction. -/
theorem toStructure_ofStructure [L.IsRelational]
    (inst : L.Structure ℕ) {l : ℕ} (R : L.Relations l) (v : Fin l → ℕ) :
    @Structure.RelMap _ _ (ofStructure inst).toStructure _ R v ↔
    @Structure.RelMap _ _ inst _ R v := by
  simp only [relMap_toStructure, ofStructure, StructureSpaceOn.ofStructure, decide_eq_true_eq]

/-- Round-trip: encoding a decoded structure recovers the original code. -/
theorem ofStructure_toStructure [L.IsRelational]
    (c : StructureSpace L) : ofStructure (c.toStructure) = c := by
  funext ⟨⟨l, R⟩, v⟩
  simp only [ofStructure, StructureSpaceOn.ofStructure, relMap_toStructure]
  cases c ⟨⟨l, R⟩, v⟩ <;> simp

end StructureSpace

end Language

end FirstOrder

end

end _Consolidated_015

-- Source: InfinitaryLogic.Descriptive.CodeTransport
section _Consolidated_016

/-!
# Transport of codes along equivalences (generic `StructureSpaceOn` API)

The generic transport API for coded structures: given an `L`-structure on `M` and a
bijection `e : M ≃ α`, `encodeViaEquiv e` is the code on `α` obtained by pushing the
structure forward along `e`.  Its decoded structure is the induced structure, it satisfies
the same sentences, and it is `L`-isomorphic to the source.

These were previously private in `Descriptive/FiniteCarrier.lean`; they are not
finite-specific and are the transport layer the López–Escobar converse (issue #10) consumes,
so they live here at the `StructureSpaceOn` level.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

namespace StructureSpaceOn

variable {L : Language.{u, v}} [L.IsRelational]

/-- Transport a structure along a bijection and encode it: the resulting code on `α`
decodes to a structure `L`-isomorphic to the source. -/
noncomputable def encodeViaEquiv {M : Type*} [L.Structure M] {α : Type*}
    (e : M ≃ α) : StructureSpaceOn L α :=
  ofStructure (@Equiv.inducedStructure L M α _ e)

/-- The decoded structure from `encodeViaEquiv` is the induced structure. -/
theorem toStructure_encodeViaEquiv_eq {M : Type*} [L.Structure M] {α : Type*}
    (e : M ≃ α) :
    (encodeViaEquiv e).toStructure = @Equiv.inducedStructure L M α _ e := by
  have hR := ‹L.IsRelational›
  ext n
  · exact (hR n).elim ‹_›
  · constructor
    · intro h
      rw [relMap_toStructure, encodeViaEquiv, ofStructure] at h
      simp only [decide_eq_true_eq] at h
      rwa [Equiv.inducedStructure_RelMap]
    · intro h
      rw [Equiv.inducedStructure_RelMap] at h
      rw [relMap_toStructure, encodeViaEquiv, ofStructure]
      simp only [Equiv.inducedStructure_RelMap, h, decide_true]

/-- The encoded structure via an equivalence satisfies the same sentences. -/
theorem encodeViaEquiv_models {M : Type w} [L.Structure M] {α : Type w}
    [Countable α] {φ : L.Sentenceω} (e : M ≃ α) (hφ : Sentenceω.Realize φ M) :
    @Sentenceω.Realize L φ α (encodeViaEquiv e).toStructure := by
  rw [toStructure_encodeViaEquiv_eq]
  let : L.Structure α := Equiv.inducedStructure e
  exact (LomegaEquiv.of_equiv (Equiv.inducedStructureEquiv e) φ).mp hφ

/-- The encoded structure is `L`-isomorphic to the source via the equivalence. -/
theorem encodeViaEquiv_iso {M : Type*} [L.Structure M] {α : Type*} (e : M ≃ α) :
    Nonempty (@Language.Equiv L M α ‹_› (encodeViaEquiv e).toStructure) := by
  rw [toStructure_encodeViaEquiv_eq]
  exact ⟨Equiv.inducedStructureEquiv e⟩

end StructureSpaceOn

end FirstOrder.Language

end

end _Consolidated_016

-- Source: InfinitaryLogic.Descriptive.Measurable
section _Consolidated_017

/-!
# Measurable Structure on the Structure Space

This file equips `StructureSpace L` with a `MeasurableSpace` structure, derived from
the product measurable space on `RelQuery L → Bool`. The key result is that cylinder
sets (sets determined by a single relation query) are measurable.

## Main Results

- `StructureSpace.instMeasurableSpace`: `MeasurableSpace` instance on `StructureSpace L`.
- `measurableSet_relHolds`: The set of codes where a given relation query holds is measurable.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder

namespace Language

open MeasureTheory

-- Generic instance: StructureSpaceOn is abbrev, so TC sees through it automatically.
instance {α : Type*} : MeasurableSpace (StructureSpaceOn L α) := MeasurableSpace.pi

/-- The set of codes where a given relation query returns `true` is measurable (generic). -/
theorem measurableSet_relHoldsOn {α : Type*} (q : RelQueryOn L α) :
    MeasurableSet {c : StructureSpaceOn L α | c q = true} := by
  have : {c : StructureSpaceOn L α | c q = true} = (fun c => c q) ⁻¹' {true} := by
    ext c; simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_singleton_iff]
  rw [this]
  exact (measurable_pi_apply q) (measurableSet_singleton true)

/-- `StructureSpace L` inherits the product measurable space from `RelQuery L → Bool`.
Since `Bool` has `MeasurableSpace Bool := ⊤` (all sets measurable), this is the
σ-algebra generated by cylinder sets. -/
instance : MeasurableSpace (StructureSpace L) :=
  MeasurableSpace.pi

/-- The set of codes where a given relation query returns `true` is measurable.
These are the basic cylinder sets generating the σ-algebra. -/
theorem measurableSet_relHolds (q : RelQuery L) :
    MeasurableSet {c : StructureSpace L | c q = true} := by
  have : {c : StructureSpace L | c q = true} = (fun c => c q) ⁻¹' {true} := by
    ext c; simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_singleton_iff]
  rw [this]
  exact (measurable_pi_apply q) (measurableSet_singleton true)

end Language

end FirstOrder

end

end _Consolidated_017

-- Source: InfinitaryLogic.Descriptive.Topology
section _Consolidated_018

/-!
# Product Topology on the Structure Space

This file equips `StructureSpace L` with the product topology (from `RelQuery L → Bool`
with `Bool` discrete) and proves that cylinder sets are clopen.

## Main Results

- `instTopologicalSpaceStructureSpace`: Product topology on `StructureSpace L`.
- `isClopen_relHolds`: The set `{c | c q = true}` is clopen for each query `q`.
- `isOpen_relHolds`, `isClosed_relHolds`: Components of the clopen result.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}}

-- Generic instance: StructureSpaceOn is abbrev, so TC sees through it.
instance {α : Type*} : TopologicalSpace (StructureSpaceOn L α) := Pi.topologicalSpace

/-- The set of codes where a given relation query returns `true` is clopen (generic). -/
theorem isClopen_relHoldsOn {α : Type*} (q : RelQueryOn L α) :
    IsClopen {c : StructureSpaceOn L α | c q = true} := by
  have : {c : StructureSpaceOn L α | c q = true} = (fun c => c q) ⁻¹' {true} := by
    ext c; simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_singleton_iff]
  rw [this]
  exact (isClopen_discrete {true}).preimage (continuous_apply q)

/-- `StructureSpace L` inherits the product topology from `RelQuery L → Bool`.
Since `Bool` has the discrete topology, this is the product of discrete spaces. -/
instance : TopologicalSpace (StructureSpace L) := Pi.topologicalSpace

/-- The set of codes where a given relation query returns `true` is clopen.
This follows from the projection `c ↦ c q` being continuous and `{true}` being
clopen in discrete `Bool`. -/
theorem isClopen_relHolds (q : RelQuery L) :
    IsClopen {c : StructureSpace L | c q = true} := by
  have : {c : StructureSpace L | c q = true} = (fun c => c q) ⁻¹' {true} := by
    ext c; simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_singleton_iff]
  rw [this]
  exact (isClopen_discrete {true}).preimage (continuous_apply q)

/-- The set of codes where a given relation query returns `true` is open. -/
theorem isOpen_relHolds (q : RelQuery L) :
    IsOpen {c : StructureSpace L | c q = true} :=
  (isClopen_relHolds q).isOpen

/-- The set of codes where a given relation query returns `true` is closed. -/
theorem isClosed_relHolds (q : RelQuery L) :
    IsClosed {c : StructureSpace L | c q = true} :=
  (isClopen_relHolds q).isClosed

end Language

end FirstOrder

end

end _Consolidated_018

-- Source: InfinitaryLogic.Descriptive.Polish
section _Consolidated_019

/-!
# Polish Space and Borel Space Structure on the Structure Space

This file proves that `StructureSpace L` is a Polish space, a Borel space, and
a standard Borel space when the language has countably many relation symbols.

## Strategy

`StructureSpace L = RelQuery L → Bool` with the product topology. When
`RelQuery L` is countable, `Encodable.ofCountable` provides an encoding, and
Mathlib's instances for products of discrete spaces give:
- `CompactSpace`, `MetrizableSpace`, `SecondCountableTopology` (from `Pi.*`)
- `IsCompletelyMetrizableSpace` (compact + metrizable → complete)
- `PolishSpace` = `SecondCountableTopology` + `IsCompletelyMetrizableSpace`
- `BorelSpace` (product σ-algebra = Borel σ-algebra for second-countable spaces)
- `StandardBorelSpace` (from `PolishSpace` + `BorelSpace`)

Since `StructureSpace L` is a `def` (not `abbrev`), type class resolution cannot
see through it. We provide the intermediate instances explicitly.

## Main Results

- `PolishSpace (StructureSpace L)`: The structure space is Polish.
- `BorelSpace (StructureSpace L)`: The product σ-algebra equals the Borel σ-algebra.
- `StandardBorelSpace (StructureSpace L)`: The structure space is standard Borel.
- Analogous instances for the pair space `StructureSpace L × StructureSpace L`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder

namespace Language

variable (L : Language.{u, v}) [Countable (Σ l, L.Relations l)]

-- Generic instances for StructureSpaceOn L α with [Encodable α].
section Generic

variable (α : Type*) [Encodable α]

noncomputable instance : Encodable (RelQueryOn L α) := Encodable.ofCountable _

-- StructureSpaceOn is abbrev, so TC sees through it. These named instances
-- ensure the results are available by name when needed.
instance : CompactSpace (StructureSpaceOn L α) := inferInstance
instance : TopologicalSpace.MetrizableSpace (StructureSpaceOn L α) := inferInstance
instance : SecondCountableTopology (StructureSpaceOn L α) := inferInstance
instance : TopologicalSpace.IsCompletelyMetrizableSpace (StructureSpaceOn L α) := inferInstance
instance : PolishSpace (StructureSpaceOn L α) := PolishSpace.mk
instance : BorelSpace (StructureSpaceOn L α) := inferInstance
instance : StandardBorelSpace (StructureSpaceOn L α) := inferInstance

-- Pair space instances
instance : PolishSpace (StructurePairSpaceOn L α) := inferInstance
instance : BorelSpace (StructurePairSpaceOn L α) := inferInstance
instance : StandardBorelSpace (StructurePairSpaceOn L α) := inferInstance

end Generic

/-- `RelQuery L` is encodable when the language has countably many relation symbols.
This is the key ingredient for all topological instances. -/
noncomputable instance : Encodable (RelQuery L) :=
  Encodable.ofCountable _

-- Bridge instances: StructureSpace L is a def, so TC can't unfold it.
-- We explicitly provide what Mathlib proves for `RelQuery L → Bool`.

instance : CompactSpace (StructureSpace L) := by
  unfold StructureSpace; infer_instance

instance : TopologicalSpace.MetrizableSpace (StructureSpace L) := by
  unfold StructureSpace; infer_instance

instance : SecondCountableTopology (StructureSpace L) := by
  unfold StructureSpace; infer_instance

instance : TopologicalSpace.IsCompletelyMetrizableSpace (StructureSpace L) := by
  unfold StructureSpace; infer_instance

/-- The structure space is Polish: second-countable and completely metrizable.
This follows from `StructureSpace L = RelQuery L → Bool` being a countable product
of finite discrete spaces, hence compact and metrizable. -/

instance : PolishSpace (StructureSpace L) := PolishSpace.mk

/-- The product σ-algebra on the structure space equals the Borel σ-algebra. -/
instance : BorelSpace (StructureSpace L) := by
  unfold StructureSpace at *; infer_instance

/-- The structure space is standard Borel (Polish + Borel). -/
instance : StandardBorelSpace (StructureSpace L) := inferInstance

/-- The pair space `StructureSpace L × StructureSpace L` is Polish. -/
instance : PolishSpace (StructureSpace L × StructureSpace L) := inferInstance

/-- The pair space is Borel. -/
instance : BorelSpace (StructureSpace L × StructureSpace L) := inferInstance

/-- The pair space is standard Borel. -/
instance : StandardBorelSpace (StructureSpace L × StructureSpace L) := inferInstance

end Language

end FirstOrder

end

end _Consolidated_019

-- Source: InfinitaryLogic.Descriptive.QueryCode
section _Consolidated_020

/-!
# The query-code closed embedding (issue #10, Unit 0a)

The frozen named query encoding of the López–Escobar audit (D3, v2): a fixed embedding
`queryEmbedding : RelQuery L ↪ ℕ` and the induced code map

`queryCode : StructureSpace L → (ℕ → Bool)`

sending a structure code to its bit sequence along the embedding, `false` outside the
embedding's range.  The four gates, plus the capstone:

* `queryCode_embedding` — every query is recovered at its encoded coordinate;
* `queryCode_of_notMem_range` — coordinates outside the embedding's range are `false`;
* `range_queryCode` — range membership *is* the default condition, and the range is closed
  as an intersection of clopen coordinate conditions (`isClosed_range_queryCode`);
* `queryCode_isClosedEmbedding` — the capstone, via the continuous retraction
  `decodeCode` and `Function.LeftInverse.isClosedEmbedding`.

This is the stop/go gate's first half; the analytic tree normal form (Unit 0b) builds the
cylinder tree in `(ℕ → Bool) × (ℕ → ℕ)` on top of it.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open Set

variable {L : Language.{u, v}} [Countable (Σ l, L.Relations l)]

/-- The frozen query encoding — one named `Encodable` witness, never re-synthesized. -/
@[reducible] noncomputable def queryEncodable : Encodable (RelQuery L) :=
  @Encodable.ofCountable _ inferInstance

/-- **The frozen query embedding** `RelQuery L ↪ ℕ` (audit D3, v2). -/
noncomputable def queryEmbedding : RelQuery L ↪ ℕ :=
  ⟨(queryEncodable (L := L)).encode, (queryEncodable (L := L)).encode_injective⟩

open Classical in
/-- **The query code** of a structure code: the bit at coordinate `n` is the code's value at
the query encoded by `n`, and `false` when `n` encodes no query. -/
noncomputable def queryCode (c : StructureSpace L) (n : ℕ) : Bool :=
  if h : ∃ q, queryEmbedding (L := L) q = n then c h.choose else false

/-- The continuous retraction: read the structure code back off the embedded coordinates. -/
noncomputable def decodeCode (x : ℕ → Bool) : StructureSpace L :=
  fun q => x (queryEmbedding (L := L) q)

/-- **Gate 1**: every query is recovered at its encoded coordinate. -/
@[simp] theorem queryCode_embedding (c : StructureSpace L) (q : RelQuery L) :
    queryCode c (queryEmbedding (L := L) q) = c q := by
  have hex : ∃ q', queryEmbedding (L := L) q' = queryEmbedding (L := L) q := ⟨q, rfl⟩
  unfold queryCode
  rw [dite_eq_left hex, queryEmbedding.injective hex.choose_spec]

/-- **Gate 2**: coordinates outside the embedding's range are `false`. -/
theorem queryCode_of_notMem_range (c : StructureSpace L) {n : ℕ}
    (h : n ∉ Set.range (queryEmbedding (L := L))) : queryCode c n = false := by
  unfold queryCode
  exact dite_eq_right h

theorem decodeCode_queryCode : Function.LeftInverse (decodeCode (L := L)) queryCode := by
  intro c
  funext q
  exact queryCode_embedding c q

theorem queryCode_injective : Function.Injective (queryCode (L := L)) :=
  decodeCode_queryCode.injective

theorem continuous_queryCode : Continuous (queryCode (L := L)) := by
  refine continuous_pi fun n => ?_
  unfold queryCode
  by_cases h : ∃ q, queryEmbedding (L := L) q = n
  · simp only [dite_eq_left h]
    exact continuous_apply _
  · simp only [dite_eq_right h]
    exact continuous_const

theorem continuous_decodeCode : Continuous (decodeCode (L := L)) := by
  show Continuous fun (x : ℕ → Bool) (q : RelQueryOn L ℕ) => x (queryEmbedding (L := L) q)
  exact continuous_pi fun q => continuous_apply _

/-- **Gate 3 (range characterization)**: the range of `queryCode` is exactly the default
condition — `false` at every coordinate outside the embedding's range. -/
theorem range_queryCode :
    Set.range (queryCode (L := L)) =
      {x | ∀ n ∉ Set.range (queryEmbedding (L := L)), x n = false} := by
  ext x
  constructor
  · rintro ⟨c, rfl⟩ n hn
    exact queryCode_of_notMem_range c hn
  · intro hx
    refine ⟨decodeCode x, funext fun n => ?_⟩
    unfold queryCode
    by_cases h : ∃ q, queryEmbedding (L := L) q = n
    · rw [dite_eq_left h]
      exact congrArg x h.choose_spec
    · rw [dite_eq_right h]
      exact (hx n h).symm

/-- **Gate 4**: the range is closed — an intersection of clopen coordinate conditions. -/
theorem isClosed_range_queryCode : IsClosed (Set.range (queryCode (L := L))) := by
  rw [range_queryCode]
  have heq : {x : ℕ → Bool | ∀ n ∉ Set.range (queryEmbedding (L := L)), x n = false}
      = ⋂ n, {x : ℕ → Bool | n ∈ Set.range (queryEmbedding (L := L)) ∨ x n = false} := by
    ext x
    simp only [Set.mem_ofPred_eq, Set.mem_iInter]
    constructor
    · intro hx n
      by_cases h : n ∈ Set.range (queryEmbedding (L := L))
      · exact Or.inl h
      · exact Or.inr (hx n h)
    · intro hx n hn
      exact (hx n).resolve_left hn
  rw [heq]
  refine isClosed_iInter fun n => ?_
  by_cases h : n ∈ Set.range (queryEmbedding (L := L))
  · have : {x : ℕ → Bool | n ∈ Set.range (queryEmbedding (L := L)) ∨ x n = false}
        = Set.univ := by
      ext x; simp only [h, true_or, ofPred_true, mem_univ]
    rw [this]; exact isClosed_univ
  · have : {x : ℕ → Bool | n ∈ Set.range (queryEmbedding (L := L)) ∨ x n = false}
        = {x : ℕ → Bool | x n = false} := by
      ext x; simp only [h, false_or, mem_ofPred_eq]
    rw [this]
    exact isClosed_eq (continuous_apply n) continuous_const

/-- **The capstone**: `queryCode` is a closed embedding. -/
theorem queryCode_isClosedEmbedding :
    Topology.IsClosedEmbedding (queryCode (L := L)) :=
  decodeCode_queryCode.isClosedEmbedding continuous_decodeCode continuous_queryCode

end FirstOrder.Language

end

end _Consolidated_020

-- Source: InfinitaryLogic.Descriptive.AnalyticTree
section _Consolidated_021

/-!
# The analytic tree normal form (issue #10, Unit 0b)

The second half of the López–Escobar stop/go gate (audit v2, D3): every analytic subset of
the structure space is the branch projection of a cylinder tree in `(ℕ → Bool) × (ℕ → ℕ)`,
through the query-code closed embedding —

`c ∈ B ↔ ∃ g : ℕ → ℕ, ∀ n, (prefix (queryCode c) n, prefix g n) ∈ T n`.

Mathlib's `MeasureTheory.AnalyticSet` is the continuous-image form (`∅` or a continuous
image of Baire space); the tree at level `n` is simply the set of length-`n` prefixes of
graph points of the composed witness `queryCode ∘ f`, so the forward direction is the graph
point itself and the converse chooses **one graph point per prefix** and passes to the
coordinatewise limit: each coordinate is eventually fixed once the prefix length passes its
index, so the chosen points converge to `(queryCode c, g)`, continuity gives
`queryCode (f g) = queryCode c`, and injectivity of the query code finishes.  The empty
analytic set is served by the branchless tree.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

private theorem analyticCases_m021 {X : Type*} [TopologicalSpace X] {s : Set X} (hs
    : MeasureTheory.AnalyticSet s) :
      s = ∅ ∨ ∃ f : (ℕ → ℕ) → X, Continuous f ∧ Set.range f = s := by
    obtain ⟨Y, _, _, f, hf, rfl⟩ := MeasureTheory.analyticSet_iff_exists_polishSpace_range.mp hs
    cases isEmpty_or_nonempty Y
    · exact Or.inl (Set.range_eq_empty _)
    · obtain ⟨g, hg, h⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
      exact Or.inr ⟨f ∘ g, hf.comp hg, h.range_comp f⟩

namespace FirstOrder.Language

open Set Filter

variable {L : Language.{u, v}} [Countable (Σ l, L.Relations l)]

/-- **The analytic tree normal form** (audit v2, D3 — the stop/go gate): an analytic class
of coded structures is the branch projection of a level-indexed cylinder tree along the
query code. -/
theorem exists_tree_of_analyticSet {B : Set (StructureSpace L)}
    (hB : MeasureTheory.AnalyticSet B) :
    ∃ T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ)),
      ∀ c, c ∈ B ↔ ∃ g : ℕ → ℕ,
        ∀ n, ((fun i : Fin n => queryCode c i), (fun i : Fin n => g i)) ∈ T n := by
  have hB := analyticCases_m021 hB
  rcases hB with rfl | ⟨f, hf, rfl⟩
  · -- the empty set: the branchless tree
    refine ⟨fun _ => ∅, fun c => ?_⟩
    constructor
    · rintro ⟨⟩
    · rintro ⟨g, hg⟩
      exact hg 0
  · -- B = range f: the tree of length-n prefixes of graph points of queryCode ∘ f
    refine ⟨fun n => Set.range (fun y : ℕ → ℕ =>
      ((fun i : Fin n => queryCode (f y) i), (fun i : Fin n => y i))), fun c => ?_⟩
    constructor
    · rintro ⟨y, rfl⟩
      exact ⟨y, fun n => ⟨y, rfl⟩⟩
    · rintro ⟨g, hg⟩
      choose w hw using hg
      -- the chosen witnesses converge to g coordinatewise (eventually constant)
      have hwg : Tendsto w atTop (nhds g) := by
        rw [tendsto_pi_nhds]
        intro i
        refine tendsto_atTop_of_eventually_const (i₀ := i + 1) fun n hn => ?_
        exact congrFun (congrArg Prod.snd (hw n)) ⟨i, by omega⟩
      have hFg : Tendsto (fun n => queryCode (f (w n))) atTop (nhds (queryCode (f g))) :=
        ((continuous_queryCode.comp hf).tendsto g).comp hwg
      -- each query-code coordinate of the witnesses is eventually the target coordinate
      have hcoord : ∀ k, queryCode (f g) k = queryCode c k := by
        intro k
        have h1 : Tendsto (fun n => queryCode (f (w n)) k) atTop
            (nhds (queryCode (f g) k)) := (tendsto_pi_nhds.mp hFg) k
        have h2 : Tendsto (fun n => queryCode (f (w n)) k) atTop
            (nhds (queryCode c k)) := by
          refine tendsto_atTop_of_eventually_const (i₀ := k + 1) fun n hn => ?_
          exact congrFun (congrArg Prod.fst (hw n)) ⟨k, by omega⟩
        exact tendsto_nhds_unique h1 h2
      have hcodes : queryCode (f g) = queryCode c := funext hcoord
      exact queryCode_injective hcodes ▸ Set.mem_range_self g

end FirstOrder.Language

end

end _Consolidated_021

-- Source: InfinitaryLogic.Descriptive.SatisfactionBorelOn
section _Consolidated_022

/-!
# Generic Satisfaction Measurability for Carrier-Parametric Structure Spaces

This file proves that satisfaction of Lω₁ω formulas is measurable on
`StructureSpaceOn L α` for any encodable carrier α. This generalizes the
ℕ-specific results in `SatisfactionBorel.lean`.

## Main Definitions

- `ModelsOfBoundedOn`: The set of codes in `StructureSpaceOn L α` where a bounded
  formula is realized.
- `ModelsOfOn`: The set of codes where a sentence is realized.

## Main Results

- `modelsOfBoundedOn_measurableSet`: Satisfaction of any bounded Lω₁ω formula is
  measurable on `StructureSpaceOn L α`.
- `modelsOfOn_measurableSet`: Satisfaction of any Lω₁ω sentence is measurable.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v u'

namespace FirstOrder

namespace Language

open Structure MeasureTheory

variable {L : Language.{u, v}}

/-- In a relational language, every term is a variable. -/
theorem Term.eq_var_of_isRelational [L.IsRelational] {β : Type*} (t : L.Term β) :
    ∃ x, t = Term.var x := by
  cases t with
  | var x => exact ⟨x, rfl⟩
  | func f => exact (IsEmpty.false f).elim

section Measurability

variable [L.IsRelational] {α : Type*}

/-- The set of codes in `StructureSpaceOn L α` where a bounded formula is realized,
given variable assignments. -/
def ModelsOfBoundedOn
    {β : Type u'} {n : ℕ}
    (φ : L.BoundedFormulaω β n) (v : β → α) (xs : Fin n → α) :
    Set (StructureSpaceOn L α) :=
  {c | @BoundedFormulaω.Realize L α (StructureSpaceOn.toStructure c) β n φ v xs}

/-- The set of codes in `StructureSpaceOn L α` where a sentence is realized. -/
def ModelsOfOn (φ : L.Sentenceω) : Set (StructureSpaceOn L α) :=
  ModelsOfBoundedOn φ Empty.elim Fin.elim0

private theorem modelsOfBoundedOn_falsum {β : Type u'} {n : ℕ}
    (v : β → α) (xs : Fin n → α) :
    ModelsOfBoundedOn (L := L) (α := α) BoundedFormulaω.falsum v xs = ∅ := by
  ext c; simp only [ModelsOfBoundedOn, BoundedFormulaInf.realize_falsum, Set.ofPred_false,
      Set.mem_empty_iff_false]

private theorem modelsOfBoundedOn_imp {β : Type u'} {n : ℕ}
    (φ ψ : L.BoundedFormulaω β n) (v : β → α) (xs : Fin n → α) :
    ModelsOfBoundedOn (α := α) (φ.imp ψ) v xs =
    (ModelsOfBoundedOn (α := α) φ v xs)ᶜ ∪ (ModelsOfBoundedOn (α := α) ψ v xs) := by
  ext c
  simp only [ModelsOfBoundedOn, Set.mem_ofPred_eq, Set.mem_compl_iff, Set.mem_union]
  exact Iff.intro (fun h => by tauto) (fun h => by tauto)

private theorem modelsOfBoundedOn_all {β : Type u'} {n : ℕ}
    (φ : L.BoundedFormulaω β (n + 1)) (v : β → α) (xs : Fin n → α) :
    ModelsOfBoundedOn (α := α) φ.all v xs =
    ⋂ (m : α), ModelsOfBoundedOn (α := α) φ v (Fin.snoc xs m) := by
  ext c; simp only [ModelsOfBoundedOn, Set.mem_ofPred_eq, Set.mem_iInter]; rfl

private theorem modelsOfBoundedOn_iSup {β : Type u'} {n : ℕ}
    (φs : ℕ → L.BoundedFormulaω β n) (v : β → α) (xs : Fin n → α) :
    ModelsOfBoundedOn (α := α) (BoundedFormulaω.iSup φs) v xs =
    ⋃ (i : ℕ), ModelsOfBoundedOn (α := α) (φs i) v xs := by
  ext c; simp only [ModelsOfBoundedOn, Set.mem_ofPred_eq, Set.mem_iUnion]; rfl

private theorem modelsOfBoundedOn_iInf {β : Type u'} {n : ℕ}
    (φs : ℕ → L.BoundedFormulaω β n) (v : β → α) (xs : Fin n → α) :
    ModelsOfBoundedOn (α := α) (BoundedFormulaω.iInf φs) v xs =
    ⋂ (i : ℕ), ModelsOfBoundedOn (α := α) (φs i) v xs := by
  ext c; simp only [ModelsOfBoundedOn, Set.mem_ofPred_eq, Set.mem_iInter]; rfl

/-- Satisfaction of any bounded Lω₁ω formula in a countable relational language
is measurable on the carrier-parametric structure space. -/
theorem modelsOfBoundedOn_measurableSet [Countable α]
    {β : Type u'} {n : ℕ}
    (φ : L.BoundedFormulaω β n) (v : β → α) (xs : Fin n → α) :
    MeasurableSet (ModelsOfBoundedOn (α := α) φ v xs) := by
  induction φ with
  | falsum =>
    rw [modelsOfBoundedOn_falsum]; exact MeasurableSet.empty
  | @equal _ t₁ t₂ =>
    obtain ⟨x₁, rfl⟩ := Term.eq_var_of_isRelational t₁
    obtain ⟨x₂, rfl⟩ := Term.eq_var_of_isRelational t₂
    by_cases h : Sum.elim v xs x₁ = Sum.elim v xs x₂
    · convert MeasurableSet.univ (α := StructureSpaceOn L α)
      ext c
      simp only [Set.mem_ofPred_eq, ModelsOfBoundedOn, Set.mem_univ, iff_true]
      let := StructureSpaceOn.toStructure c
      simp only [BoundedFormulaω.Realize, BoundedFormulaInf.realize_equal, Term.realize, h]
    · convert MeasurableSet.empty (α := StructureSpaceOn L α)
      ext c
      simp only [Set.mem_ofPred_eq, ModelsOfBoundedOn, Set.mem_empty_iff_false, iff_false]
      intro hc
      apply h
      let := StructureSpaceOn.toStructure c
      simp only [BoundedFormulaω.Realize, BoundedFormulaInf.realize_equal, Term.realize] at hc
      exact hc
  | @rel _ l R ts =>
    choose xs' hxs' using fun i => Term.eq_var_of_isRelational (ts i)
    set tup : Fin l → α := fun i => Sum.elim v xs (xs' i)
    have htup : ∀ (c : StructureSpaceOn L α),
        letI := StructureSpaceOn.toStructure c
        (fun i => (ts i).realize (Sum.elim v xs)) = tup := by
      intro c
      let := StructureSpaceOn.toStructure c
      funext i
      simp only [hxs' i, Term.realize_var, tup]
    convert measurableSet_relHoldsOn (L := L) ⟨⟨l, R⟩, tup⟩ using 1
    ext c
    simp only [Set.mem_ofPred_eq, ModelsOfBoundedOn]
    constructor
    · intro hc
      let := StructureSpaceOn.toStructure c
      have hrel : @Structure.RelMap L α (StructureSpaceOn.toStructure c) l R
          (fun i => (ts i).realize (Sum.elim v xs)) := hc
      rw [StructureSpaceOn.relMap_toStructure] at hrel
      rwa [htup] at hrel
    · intro hc
      let := StructureSpaceOn.toStructure c
      show @Structure.RelMap L α (StructureSpaceOn.toStructure c) l R
          (fun i => (ts i).realize (Sum.elim v xs))
      rw [StructureSpaceOn.relMap_toStructure, htup]
      exact hc
  | imp φ ψ ih_φ ih_ψ =>
    rw [modelsOfBoundedOn_imp]; exact (ih_φ xs).compl.union (ih_ψ xs)
  | all φ ih =>
    rw [modelsOfBoundedOn_all]; exact MeasurableSet.iInter (fun m => ih (Fin.snoc xs m))
  | iSup φs ih =>
    rw [modelsOfBoundedOn_iSup]; exact MeasurableSet.iUnion (fun i => ih i xs)
  | iInf φs ih =>
    rw [modelsOfBoundedOn_iInf]; exact MeasurableSet.iInter (fun i => ih i xs)

/-- Satisfaction of any Lω₁ω sentence in a countable relational language
is measurable on the carrier-parametric structure space. -/
theorem modelsOfOn_measurableSet [Countable α]
    (φ : L.Sentenceω) :
    MeasurableSet (ModelsOfOn (α := α) φ) :=
  modelsOfBoundedOn_measurableSet φ Empty.elim Fin.elim0

end Measurability

end Language

end FirstOrder

end

end _Consolidated_022

-- Source: InfinitaryLogic.Descriptive.SatisfactionBorel
section _Consolidated_023

/-!
# Satisfaction of Lω₁ω Formulas is Borel

This file proves that for a countable relational language L, the set of codes in
`StructureSpace L` satisfying a given Lω₁ω sentence is measurable (Borel).

## Main Definitions

- `ModelsOfBounded`: The set of codes where a bounded formula is realized.
- `ModelsOf`: The set of codes where a sentence is realized.

## Main Results

- `modelsOfBounded_measurableSet`: Satisfaction of any bounded Lω₁ω formula is measurable.
- `modelsOf_measurableSet`: Satisfaction of any Lω₁ω sentence is measurable.
- `mem_modelsOf_iff_realize`: membership in `ModelsOf` is realization in the decoded structure.
- `modelsOf_mem_iff_of_equiv`: membership in `ModelsOf` is invariant under isomorphism of the
  decoded structures.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v u'

namespace FirstOrder

namespace Language

open Structure MeasureTheory

variable {L : Language.{u, v}}

section Measurability

variable [L.IsRelational] [Countable (Σ l, L.Relations l)]

/-- The set of codes where a bounded formula is realized, given variable assignments. -/
def ModelsOfBounded
    {α : Type u'} {n : ℕ}
    (φ : L.BoundedFormulaω α n) (v : α → ℕ) (xs : Fin n → ℕ) :
    Set (StructureSpace L) :=
  {c | @BoundedFormulaω.Realize L ℕ c.toStructure α n φ v xs}

/-- The set of codes where a sentence is realized. -/
def ModelsOf (φ : L.Sentenceω) : Set (StructureSpace L) :=
  ModelsOfBounded φ Empty.elim Fin.elim0

omit [Countable (Σ l, L.Relations l)] in
/-- Membership in `ModelsOf` is realization of the sentence in the decoded structure (the empty
valuation is unique).  No countability of the relation symbols is needed. -/
theorem mem_modelsOf_iff_realize (c : StructureSpace L) (φ : L.Sentenceω) :
    c ∈ ModelsOf φ ↔ @Sentenceω.Realize L φ ℕ c.toStructure := by
  change @BoundedFormulaω.Realize L ℕ c.toStructure Empty 0 φ Empty.elim Fin.elim0 ↔
    @BoundedFormulaω.Realize L ℕ c.toStructure Empty 0 φ Empty.elim _
  exact iff_of_eq (congrArg (@BoundedFormulaω.Realize L ℕ c.toStructure Empty 0 φ Empty.elim)
    (Subsingleton.elim _ _))

omit [Countable (Σ l, L.Relations l)] in
private theorem modelsOfBounded_falsum {α : Type u'} {n : ℕ}
    (v : α → ℕ) (xs : Fin n → ℕ) :
    ModelsOfBounded (L := L) BoundedFormulaω.falsum v xs = ∅ := by
  ext c; simp only [ModelsOfBounded, BoundedFormulaInf.realize_falsum, Set.ofPred_false,
      Set.mem_empty_iff_false]

omit [Countable (Σ l, L.Relations l)] in
private theorem modelsOfBounded_imp {α : Type u'} {n : ℕ}
    (φ ψ : L.BoundedFormulaω α n) (v : α → ℕ) (xs : Fin n → ℕ) :
    ModelsOfBounded (φ.imp ψ) v xs =
    (ModelsOfBounded φ v xs)ᶜ ∪ (ModelsOfBounded ψ v xs) := by
  ext c
  simp only [ModelsOfBounded, Set.mem_ofPred_eq, Set.mem_compl_iff, Set.mem_union]
  exact Iff.intro (fun h => by tauto) (fun h => by tauto)

omit [Countable (Σ l, L.Relations l)] in
private theorem modelsOfBounded_all {α : Type u'} {n : ℕ}
    (φ : L.BoundedFormulaω α (n + 1)) (v : α → ℕ) (xs : Fin n → ℕ) :
    ModelsOfBounded φ.all v xs =
    ⋂ (m : ℕ), ModelsOfBounded φ v (Fin.snoc xs m) := by
  ext c; simp only [ModelsOfBounded, Set.mem_ofPred_eq, Set.mem_iInter]; rfl

omit [Countable (Σ l, L.Relations l)] in
private theorem modelsOfBounded_iSup {α : Type u'} {n : ℕ}
    (φs : ℕ → L.BoundedFormulaω α n) (v : α → ℕ) (xs : Fin n → ℕ) :
    ModelsOfBounded (BoundedFormulaω.iSup φs) v xs =
    ⋃ (i : ℕ), ModelsOfBounded (φs i) v xs := by
  ext c; simp only [ModelsOfBounded, Set.mem_ofPred_eq, Set.mem_iUnion]; rfl

omit [Countable (Σ l, L.Relations l)] in
private theorem modelsOfBounded_iInf {α : Type u'} {n : ℕ}
    (φs : ℕ → L.BoundedFormulaω α n) (v : α → ℕ) (xs : Fin n → ℕ) :
    ModelsOfBounded (BoundedFormulaω.iInf φs) v xs =
    ⋂ (i : ℕ), ModelsOfBounded (φs i) v xs := by
  ext c; simp only [ModelsOfBounded, Set.mem_ofPred_eq, Set.mem_iInter]; rfl

omit [Countable (Σ l, L.Relations l)] in
/-- Satisfaction of any bounded Lω₁ω formula in a countable relational language
is measurable on the structure space. -/
theorem modelsOfBounded_measurableSet
    {α : Type u'} {n : ℕ}
    (φ : L.BoundedFormulaω α n) (v : α → ℕ) (xs : Fin n → ℕ) :
    MeasurableSet (ModelsOfBounded φ v xs) := by
  induction φ with
  | falsum =>
    rw [modelsOfBounded_falsum]; exact MeasurableSet.empty
  | @equal _ t₁ t₂ =>
    obtain ⟨x₁, rfl⟩ := Term.eq_var_of_isRelational t₁
    obtain ⟨x₂, rfl⟩ := Term.eq_var_of_isRelational t₂
    -- Equality of variables is determined by the assignment, not the code.
    -- ModelsOfBounded is univ when the variable values agree, ∅ otherwise.
    by_cases h : Sum.elim v xs x₁ = Sum.elim v xs x₂
    · convert MeasurableSet.univ (α := StructureSpace L)
      ext c
      simp only [Set.mem_ofPred_eq, ModelsOfBounded, Set.mem_univ, iff_true]
      let := c.toStructure
      simp only [BoundedFormulaω.Realize, BoundedFormulaInf.realize_equal, Term.realize, h]
    · convert MeasurableSet.empty (α := StructureSpace L)
      ext c
      simp only [Set.mem_ofPred_eq, ModelsOfBounded, Set.mem_empty_iff_false, iff_false]
      intro hc
      apply h
      let := c.toStructure
      simp only [BoundedFormulaω.Realize, BoundedFormulaInf.realize_equal, Term.realize] at hc
      exact hc
  | @rel _ l R ts =>
    -- Each term ts i is a variable; extract the variable index for each i
    -- so the realized tuple is Sum.elim v xs applied to those indices (code-independent).
    choose xs' hxs' using fun i => Term.eq_var_of_isRelational (ts i)
    -- xs' i is the variable index for the i-th term; ts i = var (xs' i)
    -- The realized tuple tup i = Sum.elim v xs (xs' i) is code-independent.
    set tup : Fin l → ℕ := fun i => Sum.elim v xs (xs' i)
    -- The realized tuple equals tup since each term is a variable
    have htup : ∀ (c : StructureSpace L),
        letI := c.toStructure
        (fun i => (ts i).realize (Sum.elim v xs)) = tup := by
      intro c
      let := c.toStructure
      funext i
      simp only [hxs' i, Term.realize_var, tup]
    convert measurableSet_relHolds (L := L) ⟨⟨l, R⟩, tup⟩ using 1
    ext c
    simp only [Set.mem_ofPred_eq, ModelsOfBounded]
    constructor
    · intro hc
      let := c.toStructure
      have hrel : @Structure.RelMap L ℕ c.toStructure l R
          (fun i => (ts i).realize (Sum.elim v xs)) := hc
      rw [StructureSpace.relMap_toStructure] at hrel
      rwa [htup] at hrel
    · intro hc
      let := c.toStructure
      show @Structure.RelMap L ℕ c.toStructure l R
          (fun i => (ts i).realize (Sum.elim v xs))
      rw [StructureSpace.relMap_toStructure, htup]
      exact hc
  | imp φ ψ ih_φ ih_ψ =>
    rw [modelsOfBounded_imp]; exact (ih_φ xs).compl.union (ih_ψ xs)
  | all φ ih =>
    rw [modelsOfBounded_all]; exact MeasurableSet.iInter (fun m => ih (Fin.snoc xs m))
  | iSup φs ih =>
    rw [modelsOfBounded_iSup]; exact MeasurableSet.iUnion (fun i => ih i xs)
  | iInf φs ih =>
    rw [modelsOfBounded_iInf]; exact MeasurableSet.iInter (fun i => ih i xs)

omit [Countable (Σ l, L.Relations l)] in
/-- Satisfaction of any Lω₁ω sentence in a countable relational language
is measurable on the structure space. -/

theorem modelsOf_measurableSet (φ : L.Sentenceω) :
    MeasurableSet (ModelsOf φ) :=
  modelsOfBounded_measurableSet φ Empty.elim Fin.elim0

end Measurability

section Invariance

-- The explicit list `.{vL, uL}` pins the universe parameters to the order this theorem had in
-- `Descriptive/LopezEscobarEasy.lean` (relation universe first); `u` and `v` are declared above,
-- so in this file the auto-bound names `[v, u]` of that module cannot be reused.
/-- Membership in a sentence's model class is isomorphism-invariant: an `L`-isomorphism of the
decoded structures transports satisfaction. -/
theorem modelsOf_mem_iff_of_equiv.{vL, uL} {L : Language.{uL, vL}} [L.IsRelational]
    (φ : L.Sentenceω) {c d : StructureSpace L}
    (e : @Language.Equiv L ℕ ℕ c.toStructure d.toStructure) :
    c ∈ ModelsOf φ ↔ d ∈ ModelsOf φ := by
  let : L.Structure ℕ := c.toStructure
  show @BoundedFormulaω.Realize L ℕ c.toStructure Empty 0 φ Empty.elim Fin.elim0
    ↔ @BoundedFormulaω.Realize L ℕ d.toStructure Empty 0 φ Empty.elim Fin.elim0
  have h := @BoundedFormulaω.realize_equiv L ℕ ℕ c.toStructure d.toStructure e Empty 0 φ
    Empty.elim Fin.elim0
  rwa [show (⇑e ∘ Empty.elim : Empty → ℕ) = Empty.elim from funext fun x => x.elim,
    show (⇑e ∘ Fin.elim0 : Fin 0 → ℕ) = Fin.elim0 from funext fun i => i.elim0] at h

end Invariance

end Language

end FirstOrder

end

end _Consolidated_023

-- Source: InfinitaryLogic.Descriptive.BFEquivBorel
section _Consolidated_024

/-!
# BFEquiv is Borel on the Pair Space

This file proves that the back-and-forth equivalence relation `BFEquiv α` is
measurable (Borel) on the pair space `StructureSpace L × StructureSpace L`
for `α < ω₁`.

## Main Definitions

- `StructurePairSpace L`: The product `StructureSpace L × StructureSpace L`.
- `BFEquivSet`: The set of code pairs where `BFEquiv α n a b` holds.

## Main Results

- `bfEquivSet_measurableSet`: `BFEquivSet α n a b` is measurable for `α < ω₁`.

## Proof Strategy

Direct transfinite induction on `α` matching `BFEquiv`'s definition:
- **Zero**: `SameAtomicType a b` = countable intersection over `AtomicIdx`.
- **Successor β**: IH ∧ (∀ m, ∃ n', IH on snoc) ∧ (∀ n', ∃ m, IH on snoc).
- **Limit β**: `⋂_{γ < β} IH` — countable intersection (since `β < ω₁`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder

namespace Language

open Structure MeasureTheory Ordinal Cardinal

variable {L : Language.{u, v}} [L.IsRelational]

/-- The pair space: two coded structures. -/
abbrev StructurePairSpace (L : Language.{u, v}) :=
  StructureSpace L × StructureSpace L

/-- The product measurable space on the pair space. -/
instance : MeasurableSpace (StructurePairSpace L) :=
  MeasurableSpace.prod inferInstance inferInstance

/-- The set of code pairs where `BFEquiv α n a b` holds. -/
def BFEquivSet (α : Ordinal.{0}) (n : ℕ)
    (a : Fin n → ℕ) (b : Fin n → ℕ) :
    Set (StructurePairSpace L) :=
  {p | @BFEquiv L ℕ p.1.toStructure ℕ p.2.toStructure α n a b}

/-- `SameAtomicType a b` on the pair space is measurable. -/
private theorem sameAtomicType_measurableSet
    [Countable (Σ l, L.Relations l)]
    (n : ℕ) (a : Fin n → ℕ) (b : Fin n → ℕ) :
    MeasurableSet {p : StructurePairSpace L |
      @SameAtomicType L ℕ p.1.toStructure n ℕ p.2.toStructure a b} := by
  -- SameAtomicType a b = ∀ idx, idx.holds a ↔ idx.holds b
  have : Countable (L.AtomicIdx n) := inferInstance
  have : Encodable (L.AtomicIdx n) := Encodable.ofCountable _
  -- Countable intersection over AtomicIdx
  have : {p : StructurePairSpace L |
      @SameAtomicType L ℕ p.1.toStructure n ℕ p.2.toStructure a b} =
    ⋂ (idx : L.AtomicIdx n), {p | @AtomicIdx.holds L ℕ p.1.toStructure n idx a ↔
      @AtomicIdx.holds L ℕ p.2.toStructure n idx b} := by
    ext p; simp only [SameAtomicType, Set.mem_ofPred_eq, Set.mem_iInter]
  rw [this]
  apply MeasurableSet.iInter
  intro idx
  cases idx with
  | eq i j =>
    -- a i = a j ↔ b i = b j — decided by the tuples, not the codes
    simp only [AtomicIdx.holds]
    by_cases h₁ : a i = a j <;> by_cases h₂ : b i = b j <;> simp [h₁, h₂]
  | rel R f =>
    simp only [AtomicIdx.holds]
    -- Rewrite rel-map in terms of the code value
    have hset : {p : StructurePairSpace L |
        @Structure.RelMap L ℕ p.1.toStructure _ R (a ∘ f) ↔
        @Structure.RelMap L ℕ p.2.toStructure _ R (b ∘ f)} =
      {p | p.1 ⟨⟨_, R⟩, a ∘ f⟩ = true ↔ p.2 ⟨⟨_, R⟩, b ∘ f⟩ = true} := by
      ext p; simp only [StructureSpace.relMap_toStructure, Bool.coe_iff_coe, Set.mem_ofPred_eq]
    rw [hset]
    -- The iff-set decomposes as (both true) ∪ (both false)
    have hdecomp : {p : StructurePairSpace L |
        p.1 ⟨⟨_, R⟩, a ∘ f⟩ = true ↔ p.2 ⟨⟨_, R⟩, b ∘ f⟩ = true} =
      ({p | p.1 ⟨⟨_, R⟩, a ∘ f⟩ = true} ∩ {p | p.2 ⟨⟨_, R⟩, b ∘ f⟩ = true}) ∪
      ({p | p.1 ⟨⟨_, R⟩, a ∘ f⟩ = true}ᶜ ∩ {p | p.2 ⟨⟨_, R⟩, b ∘ f⟩ = true}ᶜ) := by
      ext p
      simp only [Set.mem_ofPred_eq, Set.mem_union, Set.mem_inter_iff, Set.mem_compl_iff]
      rcases Bool.eq_false_or_eq_true (p.1 ⟨⟨_, R⟩, a ∘ f⟩) with h1 | h1 <;>
        rcases Bool.eq_false_or_eq_true (p.2 ⟨⟨_, R⟩, b ∘ f⟩) with h2 | h2 <;>
        simp_all
    rw [hdecomp]
    set q₁ : RelQuery L := ⟨⟨_, R⟩, a ∘ f⟩
    set q₂ : RelQuery L := ⟨⟨_, R⟩, b ∘ f⟩
    exact ((measurable_fst (measurableSet_relHolds q₁)).inter
           (measurable_snd (measurableSet_relHolds q₂))).union
          ((measurable_fst (measurableSet_relHolds q₁)).compl.inter
           (measurable_snd (measurableSet_relHolds q₂)).compl)

/-- The main theorem: `BFEquivSet α n a b` is measurable for `α < ω₁`. -/

theorem bfEquivSet_measurableSet
    [Countable (Σ l, L.Relations l)]
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1)
    (n : ℕ) (a b : Fin n → ℕ) :
    MeasurableSet (BFEquivSet (L := L) α n a b) := by
  induction α using Ordinal.limitRecOn generalizing n a b with
  | zero =>
    -- BFEquiv 0 = SameAtomicType
    have : BFEquivSet (L := L) 0 n a b =
      {p | @SameAtomicType L ℕ p.1.toStructure n ℕ p.2.toStructure a b} := by
      ext p; exact @BFEquiv.zero L ℕ p.1.toStructure ℕ p.2.toStructure n a b
    rw [this]
    exact sameAtomicType_measurableSet n a b
  | add_one β ih =>
    rw [← Order.succ_eq_add_one] at hα ⊢
    have hβ : β < Ordinal.omega 1 := lt_trans (Order.lt_succ β) hα
    have : BFEquivSet (L := L) (Order.succ β) n a b =
      BFEquivSet β n a b ∩
      (⋂ (m : ℕ), ⋃ (n' : ℕ), BFEquivSet β (n + 1) (Fin.snoc a m) (Fin.snoc b n')) ∩
      (⋂ (n' : ℕ), ⋃ (m : ℕ), BFEquivSet β (n + 1) (Fin.snoc a m) (Fin.snoc b n')) := by
      ext p
      simp only [BFEquivSet, Set.mem_ofPred_eq, Set.mem_inter_iff, Set.mem_iInter, Set.mem_iUnion]
      rw [@BFEquiv.succ L ℕ p.1.toStructure ℕ p.2.toStructure n β a b]
      tauto
    rw [this]
    exact ((ih hβ n a b).inter
          (MeasurableSet.iInter fun m =>
            MeasurableSet.iUnion fun n' =>
              ih hβ (n + 1) (Fin.snoc a m) (Fin.snoc b n'))).inter
          (MeasurableSet.iInter fun n' =>
            MeasurableSet.iUnion fun m =>
              ih hβ (n + 1) (Fin.snoc a m) (Fin.snoc b n'))
  | limit β hβ_limit ih =>
    have : BFEquivSet (L := L) β n a b =
      ⋂ (γ : Set.Iio β), BFEquivSet (↑γ) n a b := by
      ext p
      simp only [BFEquivSet, Set.mem_ofPred_eq, Set.mem_iInter, Set.Iio, Subtype.forall]
      exact @BFEquiv.limit L ℕ p.1.toStructure ℕ p.2.toStructure n β hβ_limit a b
    rw [this]
    have := InfinitaryLogic.countable_Iio_of_lt_omega1 β hα
    exact MeasurableSet.iInter fun γ => ih γ.1 γ.2 (lt_trans γ.2 hα) n a b

end Language

end FirstOrder

end

end _Consolidated_024

-- Source: InfinitaryLogic.Descriptive.IsomorphismBorel
section _Consolidated_025

/-!
# Isomorphism is Borel under Bounded Scott Height

This file proves that isomorphism restricted to models of a sentence is Borel
(measurable) when the Scott height is bounded by a countable ordinal.

## Main Results

- `iso_borel_of_bounded_scottHeight`: If all countable models of φ have Scott
  height ≤ α < ω₁, then the set of isomorphic pairs within ModelsOf(φ) × ModelsOf(φ)
  is measurable.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder

namespace Language

open Structure MeasureTheory Ordinal

variable {L : Language.{u, v}} [L.IsRelational]

/-- The set of code pairs whose decoded structures are isomorphic. -/
def IsoSet (L : Language.{u, v}) [L.IsRelational] : Set (StructurePairSpace L) :=
  {p | Nonempty (@Language.Equiv L ℕ ℕ p.1.toStructure p.2.toStructure)}

/-- Isomorphism on coded structures is Borel when Scott height is bounded.
If all countable models of φ have Scott height ≤ α < ω₁, then the set
of isomorphic pairs within ModelsOf(φ) × ModelsOf(φ) is measurable. -/

theorem iso_borel_of_bounded_scottHeight
    [Countable (Σ l, L.Relations l)]
    {φ : L.Sentenceω} {α : Ordinal.{0}} (hα : α < Ordinal.omega 1)
    (hbound : ∀ (M : Type) [L.Structure M] [Countable M],
      Sentenceω.Realize φ M → scottHeight (L := L) M ≤ α) :
    MeasurableSet (IsoSet L ∩ (ModelsOf φ ×ˢ ModelsOf φ)) := by
  -- On ModelsOf φ × ModelsOf φ, IsoSet = BFEquivSet by bounded_scottHeight_iso_eq_BFEquiv
  suffices h : IsoSet L ∩ (ModelsOf φ ×ˢ ModelsOf φ) =
    BFEquivSet α 0 Fin.elim0 Fin.elim0 ∩ (ModelsOf φ ×ˢ ModelsOf φ) by
    rw [h]
    exact (bfEquivSet_measurableSet α hα 0 Fin.elim0 Fin.elim0).inter
      ((modelsOf_measurableSet φ).prod (modelsOf_measurableSet φ))
  ext ⟨c₁, c₂⟩
  simp only [Set.mem_inter_iff, Set.mem_prod]
  unfold IsoSet BFEquivSet ModelsOf ModelsOfBounded
  simp only [Set.mem_ofPred_eq]
  constructor
  · rintro ⟨hiso, hc₁, hc₂⟩
    exact ⟨(@bounded_scottHeight_iso_eq_BFEquiv _ _ _ _ _ hα hbound
      ℕ ℕ c₁.toStructure c₂.toStructure _ _ hc₁ hc₂).mp hiso, hc₁, hc₂⟩
  · rintro ⟨hbf, hc₁, hc₂⟩
    exact ⟨(@bounded_scottHeight_iso_eq_BFEquiv _ _ _ _ _ hα hbound
      ℕ ℕ c₁.toStructure c₂.toStructure _ _ hc₁ hc₂).mpr hbf, hc₁, hc₂⟩

end Language

end FirstOrder

end

end _Consolidated_025

-- Source: InfinitaryLogic.Descriptive.LopezEscobarEasy
section _Consolidated_026

/-!
# López-Escobar, the easy direction

For arbitrary relational vocabularies the model class of an `L_ω₁ω`-sentence is
PRODUCT-MEASURABLE and ISOMORPHISM-INVARIANT (`modelsOf_measurable_invariant`); for countable
relational vocabularies — where the repository's `BorelSpace`/`StandardBorelSpace
(StructureSpace L)` instances apply — this is an invariant BOREL subset of the standard Borel
structure space (`lopezEscobar_easy`, the literature statement).

Invariance is the named isomorphism-closed predicate `IsomorphismInvariant` (an
`L`-isomorphism of the decoded structures transports membership) — equivalent to invariance
under the logic action (`actionInvariant_iff_isomorphismInvariant`, `Descriptive/LogicAction.lean`).

The hard converse — every isomorphism-invariant Borel class is `L_ω₁ω`-definable, by Marker's
route through Craig interpolation and PC-separation — is **proved**: `lopez_escobar`
(`Methods/LopezEscobar/Separation.lean`), packaged with this direction as `lopezEscobar_iff`
in `Descriptive/LopezEscobar.lean`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} [L.IsRelational]

/-- **Isomorphism invariance** of a class of coded structures, in isomorphism-closed form: an
`L`-isomorphism of the decoded structures transports membership. -/
def IsomorphismInvariant (B : Set (StructureSpace L)) : Prop :=
  ∀ c d : StructureSpace L,
    Nonempty (@Language.Equiv L ℕ ℕ c.toStructure d.toStructure) → (c ∈ B ↔ d ∈ B)

theorem isomorphismInvariant_modelsOf (φ : L.Sentenceω) :
    IsomorphismInvariant (ModelsOf φ) :=
  fun _ _ ⟨e⟩ => modelsOf_mem_iff_of_equiv φ e

/-- **The general form** (arbitrary relational vocabularies): the model class of a sentence is
product-measurable and isomorphism-invariant. -/
theorem modelsOf_measurable_invariant (φ : L.Sentenceω) :
    MeasurableSet (ModelsOf φ) ∧ IsomorphismInvariant (ModelsOf φ) :=
  ⟨modelsOf_measurableSet φ, isomorphismInvariant_modelsOf φ⟩

/-- **López-Escobar, easy direction** (countable relational vocabularies): every
`L_ω₁ω`-sentence defines an isomorphism-invariant BOREL class of coded countable structures —
here `MeasurableSet` is Borel for the Polish topology, by the `BorelSpace (StructureSpace L)`
instance, which is what the countable-relations hypothesis activates. (The converse — invariant
Borel classes are `L_ω₁ω`-definable — is `lopez_escobar`; the two directions are packaged as
`lopezEscobar_iff`.) -/

theorem lopezEscobar_easy (φ : L.Sentenceω) :
    MeasurableSet (ModelsOf φ) ∧ IsomorphismInvariant (ModelsOf φ) :=
  modelsOf_measurable_invariant φ

end Language

end FirstOrder

end

end _Consolidated_026

-- Source: InfinitaryLogic.Descriptive.LogicAction
section _Consolidated_027

/-!
# The logic action of `S∞ = Equiv.Perm ℕ` on the structure space (issue #27, algebraic layer)

The topology-free core of issue #27: `S∞ = Equiv.Perm ℕ` acts on `StructureSpace L` by relabeling
the carrier, orbits coincide with decoded-structure isomorphism, and action-invariance coincides
with the repository's `IsomorphismInvariant`.

**Frozen convention** (the inverse must be pinned before any invariance / measurable API is built
on it): `(σ • c) ⟨R, v⟩ = c ⟨R, σ⁻¹ ∘ v⟩`. Then the orbit of `c` is exactly its decoded
isomorphism class.

The `Fin n` analogue (`Descriptive/FiniteCarrier.lean`, `permSmul`/`iso_iff_orbit`) is the pilot;
this is the `ℕ`-tier that issue #27 packages (and that #28 will build its σ-algebra on). The
topology, Polish-group structure, and `ContinuousSMul` are the *next* milestones of #27, not here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder

namespace Language

open Structure

variable {L : Language.{0, 0}}

/-! ## The action -/

/-- `S∞ = Equiv.Perm ℕ` acts on `StructureSpace L` by relabeling the carrier:
`(σ • c) ⟨R, v⟩ = c ⟨R, σ⁻¹ ∘ v⟩`. -/
instance instSMulPermStructureSpace : SMul (Equiv.Perm ℕ) (StructureSpace L) where
  smul σ c := fun q => c ⟨q.1, ⇑σ⁻¹ ∘ q.2⟩

@[simp] theorem logicAction_apply (σ : Equiv.Perm ℕ) (c : StructureSpace L)
    (R : Σ l, L.Relations l) (v : Fin R.1 → ℕ) :
    (σ • c) ⟨R, v⟩ = c ⟨R, ⇑σ⁻¹ ∘ v⟩ := rfl

instance : MulAction (Equiv.Perm ℕ) (StructureSpace L) where
  one_smul c := by
    funext q
    show c ⟨q.1, ⇑(1 : Equiv.Perm ℕ)⁻¹ ∘ q.2⟩ = c q
    simp only [inv_one, Equiv.Perm.coe_one, CompTriple.comp_eq]
    rfl
  mul_smul σ τ c := by
    funext q
    show c ⟨q.1, ⇑(σ * τ)⁻¹ ∘ q.2⟩ = c ⟨q.1, ⇑τ⁻¹ ∘ ⇑σ⁻¹ ∘ q.2⟩
    rw [mul_inv_rev]
    rfl

/-- **Action invariance** of a class of coded structures. -/
def ActionInvariant (B : Set (StructureSpace L)) : Prop :=
  ∀ (σ : Equiv.Perm ℕ) (c : StructureSpace L), c ∈ B ↔ σ • c ∈ B

variable [L.IsRelational]

/-! ## Orbits are decoded-structure isomorphism -/

/-- **Orbit = isomorphism**: two codes lie in the same `S∞`-orbit iff their decoded structures are
`L`-isomorphic. -/
theorem orbit_iff_iso (c d : StructureSpace L) :
    (∃ σ : Equiv.Perm ℕ, σ • c = d) ↔
      Nonempty (@Language.Equiv L ℕ ℕ c.toStructure d.toStructure) := by
  constructor
  · rintro ⟨σ, rfl⟩
    refine ⟨@Language.Equiv.mk L ℕ ℕ c.toStructure (σ • c).toStructure σ
      (fun f => isEmptyElim f) (fun {l} R v => ?_)⟩
    rw [StructureSpace.relMap_toStructure, StructureSpace.relMap_toStructure, logicAction_apply]
    simp only [Equiv.toFun_as_coe]
    rw [show (⇑σ⁻¹ ∘ ⇑σ ∘ v) = v from by funext i; simp]
  · rintro ⟨e⟩
    refine ⟨@Language.Equiv.toEquiv L ℕ ℕ c.toStructure d.toStructure e, ?_⟩
    set σ := @Language.Equiv.toEquiv L ℕ ℕ c.toStructure d.toStructure e with hσ
    funext q
    obtain ⟨⟨l, R⟩, v⟩ := q
    simp only [logicAction_apply]
    have hrel := @Language.Equiv.map_rel' L ℕ ℕ c.toStructure d.toStructure e l R (⇑σ⁻¹ ∘ v)
    rw [StructureSpace.relMap_toStructure, StructureSpace.relMap_toStructure] at hrel
    simp only [Equiv.toFun_as_coe, ← hσ] at hrel
    rw [show (⇑σ ∘ ⇑σ⁻¹ ∘ v) = v from by funext i; simp] at hrel
    cases h₁ : c ⟨⟨l, R⟩, ⇑σ⁻¹ ∘ v⟩ <;> cases h₂ : d ⟨⟨l, R⟩, v⟩ <;> simp_all

/-! ## Action invariance = isomorphism invariance -/

/-- **The equivalence** (issue #27, milestone 10): action-invariance and isomorphism-invariance of
a class of coded structures coincide. -/
theorem actionInvariant_iff_isomorphismInvariant (B : Set (StructureSpace L)) :
    ActionInvariant B ↔ IsomorphismInvariant B := by
  constructor
  · intro hact c d hiso
    obtain ⟨σ, hσ⟩ := (orbit_iff_iso c d).mpr hiso
    rw [← hσ]; exact hact σ c
  · intro hiso σ c
    exact hiso c (σ • c) ((orbit_iff_iso c (σ • c)).mp ⟨σ, rfl⟩)

end Language

end FirstOrder

end

end _Consolidated_027

-- Source: InfinitaryLogic.Descriptive.InvariantMeasurableSpace
section _Consolidated_028

/-!
# The invariant σ-algebras on the structure space (issue #28, commit 1)

Two σ-algebras of *invariant* measurable classes of coded structures, and their equality.

- `MeasurableSpace.smulInvariant G m`: the **generic** construction — for any `SMul G X` and any
  explicitly supplied base `MeasurableSpace X`, the σ-algebra of `m`-measurable `G`-invariant sets.
  Genuinely reusable, and taking the base measurable space as an explicit argument avoids
  recursive-instance ambiguity when specializing.
- `FirstOrder.Language.actionInvariantMeasurableSpace`: the specialization to the `S∞`-action on
  `StructureSpace L`.
- `FirstOrder.Language.isoInvariantMeasurableSpace`: the σ-algebra of measurable
  isomorphism-invariant classes.
- `FirstOrder.Language.actionInvariantMeasurableSpace_eq_isoInvariantMeasurableSpace`: the two
  coincide, via `actionInvariant_iff_isomorphismInvariant`.

Everything here is elementary: **no Polishness and no symbol-countability hypothesis** is used —
the invariance predicates are closed under complement and countable union on the nose, and the
σ-algebra equality is a pointwise membership equivalence. (`[L.IsRelational]` is needed only for the
isomorphism-invariant side and the equality, since `IsomorphismInvariant` is defined via decoded
structures.) Measurability of concrete classes such as `ModelsOf φ` is the compatibility commit.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open MeasureTheory

/-! ## The generic invariant σ-algebra -/

/-- **The generic invariant σ-algebra.** For an `SMul G X` action and an explicitly supplied base
`MeasurableSpace X`, the measurable `G`-invariant sets form a σ-algebra (a sub-σ-algebra of `m`).
The base measurable space is explicit so specializing never triggers recursive instance search. -/
@[reducible] def MeasurableSpace.smulInvariant (G : Type*) {X : Type*} [SMul G X]
    (m : MeasurableSpace X) : MeasurableSpace X where
  MeasurableSet' B := MeasurableSet[m] B ∧ ∀ (g : G) (x : X), x ∈ B ↔ g • x ∈ B
  measurableSet_empty := ⟨m.measurableSet_empty, fun _ _ => by simp only [Set.mem_empty_iff_false]⟩
  measurableSet_compl _ hB := ⟨hB.1.compl, fun g x => by
    simp only [Set.mem_compl_iff, not_iff_not]; exact hB.2 g x⟩
  measurableSet_iUnion _ hf := ⟨MeasurableSet.iUnion fun n => (hf n).1, fun g x => by
    simp only [Set.mem_iUnion]
    exact ⟨fun ⟨n, hn⟩ => ⟨n, ((hf n).2 g x).mp hn⟩,
      fun ⟨n, hn⟩ => ⟨n, ((hf n).2 g x).mpr hn⟩⟩⟩

/-- Membership in the generic invariant σ-algebra: measurable and invariant. -/
theorem MeasurableSpace.measurableSet_smulInvariant {G X : Type*} [SMul G X]
    {m : MeasurableSpace X} {B : Set X} :
    MeasurableSet[MeasurableSpace.smulInvariant G m] B
      ↔ MeasurableSet[m] B ∧ ∀ (g : G) (x : X), x ∈ B ↔ g • x ∈ B := Iff.rfl

namespace FirstOrder.Language

variable {L : Language.{0, 0}}

/-! ## Closure of the invariance predicates -/

/-- Action invariance is closed under complement. -/
theorem ActionInvariant.compl {B : Set (StructureSpace L)} (h : ActionInvariant B) :
    ActionInvariant Bᶜ := fun σ c => by
  simp only [Set.mem_compl_iff, not_iff_not]; exact h σ c

/-- Action invariance is closed under countable union. -/
theorem ActionInvariant.iUnion {f : ℕ → Set (StructureSpace L)}
    (h : ∀ n, ActionInvariant (f n)) : ActionInvariant (⋃ n, f n) := fun σ c => by
  simp only [Set.mem_iUnion]
  exact ⟨fun ⟨n, hn⟩ => ⟨n, (h n σ c).mp hn⟩, fun ⟨n, hn⟩ => ⟨n, (h n σ c).mpr hn⟩⟩

theorem actionInvariant_empty : ActionInvariant (∅ : Set (StructureSpace L)) :=
  fun _ _ => by simp only [Set.mem_empty_iff_false]

variable [L.IsRelational]

/-- Isomorphism invariance is closed under complement. -/
theorem IsomorphismInvariant.compl {B : Set (StructureSpace L)} (h : IsomorphismInvariant B) :
    IsomorphismInvariant Bᶜ := fun c d hcd => by
  simp only [Set.mem_compl_iff]; rw [h c d hcd]

/-- Isomorphism invariance is closed under countable union. -/
theorem IsomorphismInvariant.iUnion {f : ℕ → Set (StructureSpace L)}
    (h : ∀ n, IsomorphismInvariant (f n)) : IsomorphismInvariant (⋃ n, f n) := fun c d hcd => by
  simp only [Set.mem_iUnion]
  exact ⟨fun ⟨n, hn⟩ => ⟨n, (h n c d hcd).mp hn⟩, fun ⟨n, hn⟩ => ⟨n, (h n c d hcd).mpr hn⟩⟩

theorem isomorphismInvariant_empty : IsomorphismInvariant (∅ : Set (StructureSpace L)) :=
  fun _ _ _ => by simp only [Set.mem_empty_iff_false]

/-! ## The two named invariant σ-algebras -/

/-- The σ-algebra of measurable **isomorphism-invariant** classes of coded structures. -/
@[reducible] def isoInvariantMeasurableSpace : MeasurableSpace (StructureSpace L) where
  MeasurableSet' B := MeasurableSet B ∧ IsomorphismInvariant B
  measurableSet_empty := ⟨MeasurableSet.empty, isomorphismInvariant_empty⟩
  measurableSet_compl _ hB := ⟨hB.1.compl, hB.2.compl⟩
  measurableSet_iUnion _ hf := ⟨MeasurableSet.iUnion fun n => (hf n).1,
    IsomorphismInvariant.iUnion fun n => (hf n).2⟩

end FirstOrder.Language

namespace FirstOrder.Language

variable {L : Language.{0, 0}}

/-- The σ-algebra of measurable **action-invariant** classes, i.e. the generic invariant σ-algebra
for the `S∞`-action on `StructureSpace L` over the product σ-algebra. Needs no relationality. -/
@[reducible] def actionInvariantMeasurableSpace : MeasurableSpace (StructureSpace L) :=
  MeasurableSpace.smulInvariant (Equiv.Perm ℕ)
    (inferInstanceAs (MeasurableSpace (StructureSpace L)))

/-! ## Membership iff lemmas -/

/-- A class is `actionInvariantMeasurableSpace`-measurable iff it is measurable and
action-invariant. -/
theorem measurableSet_actionInvariantMeasurableSpace {B : Set (StructureSpace L)} :
    MeasurableSet[actionInvariantMeasurableSpace] B ↔ MeasurableSet B ∧ ActionInvariant B :=
  Iff.rfl

/-- A class is `isoInvariantMeasurableSpace`-measurable iff it is measurable and
isomorphism-invariant. -/
theorem measurableSet_isoInvariantMeasurableSpace [L.IsRelational] {B : Set (StructureSpace L)} :
    MeasurableSet[isoInvariantMeasurableSpace] B ↔ MeasurableSet B ∧ IsomorphismInvariant B :=
  Iff.rfl

/-! ## The two σ-algebras coincide -/

/-- **The invariant σ-algebras coincide.** Action invariance and isomorphism invariance define the
same measurable classes, by `actionInvariant_iff_isomorphismInvariant`. No Polishness or
symbol-countability hypothesis is used. -/
theorem actionInvariantMeasurableSpace_eq_isoInvariantMeasurableSpace [L.IsRelational] :
    (actionInvariantMeasurableSpace : MeasurableSpace (StructureSpace L)) =
      isoInvariantMeasurableSpace := by
  refine MeasurableSpace.ext fun B => ?_
  rw [measurableSet_actionInvariantMeasurableSpace, measurableSet_isoInvariantMeasurableSpace,
    actionInvariant_iff_isomorphismInvariant]

end FirstOrder.Language

end

end _Consolidated_028
