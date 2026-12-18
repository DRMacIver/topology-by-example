/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.GroupTheory.Perm.Cycle.Concrete
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import TopologyByExample.Theorems.Consolidated.GeneralLayer014
public import TopologyByExample.Theorems.Consolidated.GeneralLayer033
public import TopologyByExample.Theorems.Consolidated.GeneralLayer036
public import TopologyByExample.Theorems.Consolidated.GeneralLayer038
import TopologyByExample.Spaces.TinyBundle006
import TopologyByExample.Theorems.SparseTwin003
import Mathlib.Tactic.Basify
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Echelon.Zsqrtd
import Mathlib.Tactic.Inclusion.Extension.Core.Core
import Mathlib.Tactic.Inclusion.Extension.Interval.BinarySplit
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Exp
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Log
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Sqrt
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Basic
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Hypotheses
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer019`

DAG-level domain-clustered bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: RealPowerDiagonal.lean
section _Consolidated_001

/-!
# A diagonal obstruction for continuous images in an uncountable real power

In a first-countable space, each point has a neighbourhood on which uncountably many
coordinates of a continuous map are bounded above. In a countable family of spaces of
weight at most ℵ₁, we can assign a distinct such coordinate to each basic neighbourhood
of this kind. A function exceeding the assigned bounds misses all the images.

The choice of distinct coordinates adapts the indexing argument from
`TbeOp2572.exists_injective_mem`, written by Claude under the direction of Lucas Wiman.

Codex (OpenAI's AI model) wrote the present formalization under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section
open Set Cardinal Function Filter Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.RealPowerDiagonal

/-- Coordinates on which the values of `f` on `U` have an upper bound. -/
def boundedCoords {I X : Type} (f : X → I → ℝ) (U : Set X) : Set I :=
  {i | ∃ b : ℝ, ∀ x ∈ U, f x i < b}

/-- A countable collection of neighbourhoods that bounds each coordinate somewhere contains
a neighbourhood with uncountably many bounded coordinates. -/
theorem local_of_sequence {I X : Type} (hI : #I = ℵ₁) (f : X → I → ℝ) (U : ℕ → Set X)
    (hcoord : ∀ i, ∃ n, i ∈ boundedCoords f (U n)) :
    ∃ k, ℵ₁ ≤ #(boundedCoords f (U k)) := by
  choose n hn using hcoord
  obtain ⟨k, hk⟩ := infinite_pigeonhole_card_lt n (by rw [mk_nat, hI]; simp)
    (by rw [hI]; exact aleph0_lt_aleph_one.le)
  refine ⟨k, aleph_one_le_iff.mpr (?_ : ℵ₀ < _)⟩
  rw [mk_nat] at hk
  exact hk.trans_le (mk_le_mk_of_subset fun i hi ↦ (show n i = k from hi) ▸ hn i)

/-- If the image of each piece is bounded on uncountably many coordinates and the
pieces cover the domains, assign distinct coordinates to the pieces and miss all images. -/
theorem misses_of_local {I : Type} (hI : #I = ℵ₁) (X : ℕ → Type)
    (B : ∀ n, Set (Set (X n))) (hcard : ∀ n, #(B n) ≤ ℵ₁)
    (f : ∀ n, X n → I → ℝ)
    (hloc : ∀ n x, ∃ U ∈ B n, x ∈ U ∧ ℵ₁ ≤ #(boundedCoords (f n) U)) :
    ∃ g : I → ℝ, ∀ n x, f n x ≠ g := by
  classical
  let R := (n : ℕ) × {U : B n // ℵ₁ ≤ #(boundedCoords (f n) U.val)}
  have hr : #R ≤ ℵ₁ := by
    calc
      #R = Cardinal.sum _ := mk_sigma _
      _ ≤ Cardinal.sum (fun _ : ℕ ↦ (ℵ₁ : Cardinal.{0})) :=
        sum_le_sum _ _ fun n ↦ (mk_le_of_injective Subtype.val_injective).trans (hcard n)
      _ = ℵ₁ := by simp only [sum_const, lift_eq_id, mk_eq_aleph0, id_eq, aleph0_le_aleph,
          aleph0_mul_eq]
  let opts (r : R) := boundedCoords (f r.1) r.2.val.val
  obtain ⟨e⟩ : Nonempty (R ↪ NovakRecursion.Index ℵ₁) := by
    rw [← Cardinal.le_def, mk_ord_toType]
    exact hr
  let C : NovakRecursion.Index ℵ₁ → Set I := fun a ↦
    if h : ∃ r, e r = a then opts h.choose else univ
  have he (r : R) : C (e r) = opts r := by
    have h : ∃ s, e s = e r := ⟨r, rfl⟩
    simp only [C, dite_eq_left h, e.injective h.choose_spec]
  have hc a : ℵ₁ ≤ #(C a) := by
    by_cases h : ∃ r, e r = a
    · rw [← h.choose_spec, he]
      exact h.choose.2.property
    · simp only [h, ↓reduceDIte, mk_univ, hI, Std.le_refl, C]
  let j := NovakRecursion.points ℵ₁ aleph0_lt_aleph_one.le id C hc ∘ e
  have hj : Injective j := (NovakRecursion.points_injective _ _ _ _ _).comp e.injective
  have hbound (r : R) : j r ∈ opts r := he r ▸
    (NovakRecursion.points_spec ℵ₁ aleph0_lt_aleph_one.le id C hc (e r)).1
  choose b hb using hbound
  refine ⟨Function.extend j b 0, ?_⟩
  intro n x h
  obtain ⟨U, hU, hx, hlarge⟩ := hloc n x
  let r : R := ⟨n, ⟨⟨U, hU⟩, hlarge⟩⟩
  have hlt := hb r x hx
  change f n x (j r) < b r at hlt
  rw [h, hj.extend_apply] at hlt
  exact hlt.false

/-- Continuous maps from a countable family of first-countable spaces of weight at most
ℵ₁ cannot jointly cover the product of ℵ₁ real lines. -/
theorem misses_point {I : Type} (hI : #I = ℵ₁) (X : ℕ → Type)
    [∀ n, TopologicalSpace (X n)] [∀ n, FirstCountableTopology (X n)]
    (small : ∀ n, ∃ B : Set (Set (X n)), IsTopologicalBasis B ∧ #B ≤ ℵ₁)
    (f : ∀ n, X n → I → ℝ) (hf : ∀ n, Continuous (f n)) :
    ∃ g : I → ℝ, ∀ n x, f n x ≠ g := by
  choose B hB hcard using small
  apply misses_of_local hI X B hcard f
  intro n x
  obtain ⟨s, hs⟩ := (𝓝 x).exists_antitone_basis
  choose U hUB hxU hUs using fun k ↦ (hB n).mem_nhds_iff.mp (hs.mem k)
  have hcoord (i : I) : ∃ k, i ∈ boundedCoords (f n) (U k) := by
    have ho := isOpen_lt ((continuous_apply i).comp (hf n)) (continuous_const (y := f n x i + 1))
    have hx : f n x i < f n x i + 1 := by linarith
    obtain ⟨k, -, hk⟩ := hs.toHasBasis.mem_iff.mp (ho.mem_nhds hx)
    exact ⟨k, _, fun y hy ↦ hk (hUs k hy)⟩
  obtain ⟨k, hk⟩ := local_of_sequence hI (f n) U hcoord
  exact ⟨U k, hUB k, hxU k, hk⟩

end TopologyByExample.OpenProblems.Solutions.RealPowerDiagonal

end

end _Consolidated_001

-- Source: TbeOp0375/Recursion.lean
section _Consolidated_002

/-!
# Pair-good ultrafilters over a given ultrafilter

An ultrafilter `p` on `J` is *pair-good* if every family of members of `p` indexed by pairs of
points of `J` is refined by a family indexed by points: `W a ∩ W b ⊆ G a b` for `a ≠ b`. Every
good ultrafilter in Keisler's sense is pair-good.

Given an ultrafilter `r` on an infinite set `B`, we build a pair-good ultrafilter on
`B × Set B` whose image under the first projection is `r`. This is Kunen's construction of good
ultrafilters (Kunen, *Ultrafilters and independent sets*, Trans. Amer. Math. Soc. 172 (1972),
Theorem 3.2), with three changes: the recursion starts from the pullback of `r` (the independent
functions depend only on the second coordinate); each stage decides one set and then refines one
family indexed by pairs (only when all its members are already present); and stages are
scheduled through a bijection `Stage ≃ Stage × Data`, so each datum recurs at arbitrarily late
stages, while König's theorem bounds the stages at which the members of a family appear.

The stage bookkeeping (histories, the past filter, the well-founded recursion) is adapted from
`TopologyByExample.Theorems.LinkedFilterRecursion`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

/-- An ultrafilter is *pair-good* for an index type `ι` if every family of its members indexed
by pairs is refined by a family of members indexed by points. -/
def PairGood {K : Type} (p : Ultrafilter K) (ι : Type) : Prop :=
  ∀ G : ι → ι → Set K, (∀ a b, G a b ∈ p) →
    ∃ W : ι → Set K, (∀ a, W a ∈ p) ∧ ∀ a b, a ≠ b → W a ∩ W b ⊆ G a b

/-- Pair-goodness passes to index types that inject into the given one. -/
theorem PairGood.of_injective {K ι ι' : Type} {p : Ultrafilter K} (hp : PairGood p ι)
    (e : ι' → ι) (he : Function.Injective e) : PairGood p ι' := by
  classical
  intro G hG
  let G' : ι → ι → Set K := fun a b ↦
    if h : (∃ a', e a' = a) ∧ ∃ b', e b' = b then G h.1.choose h.2.choose else univ
  have hG' : ∀ a b, G' a b ∈ p := by
    intro a b
    simp only [G']
    split_ifs
    · exact hG _ _
    · exact univ_mem
  obtain ⟨W, hW, hWG⟩ := hp G' hG'
  refine ⟨fun a ↦ W (e a), fun a ↦ hW _, fun a b hab ↦ ?_⟩
  have hex : (∃ a', e a' = e a) ∧ ∃ b', e b' = e b := ⟨⟨a, rfl⟩, ⟨b, rfl⟩⟩
  have := hWG (e a) (e b) (he.ne hab)
  simp only [G', dite_eq_left hex] at this
  rwa [he hex.1.choose_spec, he hex.2.choose_spec] at this

variable (B : Type) [Infinite B]

/-- The points of the new level: pairs of a point of `B` and a subset of `B`. -/
abbrev Pt := B × Set B

/-- Indices of the independent functions. -/
abbrev Idx := Set (Set B)

/-- The data handled at one stage: a set to decide and a family indexed by pairs. -/
abbrev Data := Set (Pt B ⊕ Pt B × Pt B × Pt B)

/-- The stages, indexed by the initial ordinal of cardinality `|Idx B|`. -/
abbrev Stage := (#(Idx B)).ord.ToType

instance : Infinite (Set B) :=
  Infinite.of_injective (fun b : B ↦ ({b} : Set B)) Set.singleton_injective

instance : Infinite (Pt B) := inferInstance

theorem card_pt : #(Pt B) = #(Set B) := by
  rw [mk_prod, lift_id, lift_id, mk_set]
  exact mul_eq_right (aleph0_le_mk _ |>.trans (cantor _).le) (cantor _).le (mk_ne_zero B)

omit [Infinite B] in
theorem card_prod3 (T : Type) [Infinite T] : #(T × T × T) = #T := by
  simp only [mk_prod, lift_id, mul_eq_self (aleph0_le_mk T)]

theorem card_data : #(Data B) = #(Idx B) := by
  have h3 : #(Pt B × Pt B × Pt B) = #(Pt B) := card_prod3 _
  have hs : #(Pt B ⊕ Pt B × Pt B × Pt B) = #(Set B) := by
    rw [mk_sum, lift_id, lift_id, h3, add_eq_self (aleph0_le_mk _), card_pt]
  rw [mk_set, mk_set, hs, mk_set]

theorem aleph0_lt_card_idx : ℵ₀ < #(Idx B) :=
  (aleph0_le_mk (Set B)).trans_lt (cantor _ |>.trans_eq (mk_set (α := Set B)).symm)

omit [Infinite B] in
theorem card_stage : #(Stage B) = #(Idx B) := mk_ord_toType _

omit [Infinite B] in
theorem card_Iio_stage (a : Stage B) : #(Iio a) < #(Idx B) := by
  have h : Cardinal.ord #(Stage B) = Ordinal.type (α := Stage B) (· < ·) := by
    rw [card_stage, Ordinal.type_toType]
  simpa only [card_stage] using Cardinal.mk_Iio_lt a h

theorem exists_fam : ∃ h : Idx B → Set B → Finset (Pt B), FunIndependent h :=
  exists_funIndependent (by rw [mk_finset_of_infinite, card_pt])

/-- A fixed independent family of `2^(2^|B|)` functions from `Set B` to `Finset (Pt B)`. -/
def fam : Idx B → Set B → Finset (Pt B) := (exists_fam B).choose

theorem fam_independent : FunIndependent (fam B) := (exists_fam B).choose_spec

/-- The set decoded from a datum. -/
def decodeA (d : Data B) : Set (Pt B) := {x | Sum.inl x ∈ d}

/-- The family indexed by pairs decoded from a datum. -/
def decodeG (d : Data B) (a b : Pt B) : Set (Pt B) := {x | Sum.inr (a, b, x) ∈ d}

theorem exists_schedule_equiv : Nonempty (Stage B ≃ Stage B × Data B) := by
  rw [← Cardinal.eq, mk_prod, lift_id, lift_id, card_stage, card_data,
    mul_eq_self (aleph0_lt_card_idx B).le]

/-- The schedule: each datum is handled at arbitrarily late stages. -/
def schedule (a : Stage B) : Data B := ((exists_schedule_equiv B).some a).2

theorem schedule_cofinal (d : Data B) (a : Stage B) : ∃ b, a < b ∧ schedule B b = d := by
  classical
  let e := (exists_schedule_equiv B).some
  by_contra hc
  push Not at hc
  have hsub : range (fun c : Stage B ↦ e.symm (c, d)) ⊆ Iic a := by
    rintro _ ⟨c, rfl⟩
    by_contra hlt
    exact hc _ (lt_of_not_ge hlt) (by simp only [schedule, Equiv.apply_symm_apply, e])
  have hinj : Function.Injective fun c : Stage B ↦ e.symm (c, d) := by
    intro c c' h
    simpa only [Prod.mk.injEq, and_true] using e.symm.injective h
  have h1 := mk_le_mk_of_subset hsub
  rw [mk_range_eq _ hinj, card_stage, ← insert_Iio] at h1
  have h2 : #(insert a (Iio a) : Set (Stage B)) < #(Idx B) := by
    refine (mk_insert_le).trans_lt ?_
    exact add_lt_of_lt (aleph0_lt_card_idx B).le (card_Iio_stage B a)
      (one_lt_aleph0.trans (aleph0_lt_card_idx B))
  exact h1.not_gt h2

/-- The data retained after one stage. -/
structure StageData where
  /-- The filter after this stage. -/
  filter : Filter (Pt B)
  /-- The finitely many functions consumed at this stage. -/
  spent : Finset (Idx B)

variable {B} (r : Ultrafilter B)

/-- The starting filter: the pullback of `r` along the first projection. -/
def initial : Filter (Pt B) := comap Prod.fst (r : Filter B)

/-- The functions consumed strictly before the current stage. -/
def usedBefore {a : Stage B} (old : Iio a → StageData B) : Set (Idx B) :=
  ⋃ b : Iio a, ((old b).spent : Set (Idx B))

theorem card_usedBefore_lt {a : Stage B} (old : Iio a → StageData B) :
    #(usedBefore old) < #(Idx B) := by
  have hb : #(usedBefore old) ≤ #(Iio a) * ℵ₀ :=
    (mk_iUnion_le _).trans
      (mul_le_mul' le_rfl (ciSup_le' fun _ ↦ (Finset.finite_toSet _).lt_aleph0.le))
  exact hb.trans_lt (mul_lt_of_lt (aleph0_lt_card_idx B).le (card_Iio_stage B a)
    (aleph0_lt_card_idx B))

/-- The invariants needed from an earlier history. -/
structure GoodHistory {a : Stage B} (old : Iio a → StageData B) : Prop where
  /-- Every earlier filter extends the initial filter. -/
  extends_initial : ∀ b, (old b).filter ≤ initial r
  /-- Later filters extend earlier filters. -/
  antitone : ∀ b c, b ≤ c → (old c).filter ≤ (old b).filter
  /-- Every earlier filter supports all functions still available now. -/
  independent : ∀ b, Ind (fam B) Prod.snd (old b).filter (usedBefore old)ᶜ

/-- The filter generated by the initial filter and the earlier chain. -/
def pastFilter {a : Stage B} (old : Iio a → StageData B) : Filter (Pt B) :=
  ⨅ b : Option (Iio a), b.elim (initial r) (fun b ↦ (old b).filter)

variable {r}

theorem GoodHistory.directed {a : Stage B} {old : Iio a → StageData B}
    (h : GoodHistory r old) :
    Directed (· ≥ ·) (fun b : Option (Iio a) ↦ b.elim (initial r) (fun b ↦ (old b).filter)) := by
  intro b c
  cases b with
  | none =>
    cases c with
    | none => exact ⟨none, le_rfl, le_rfl⟩
    | some c => exact ⟨some c, h.extends_initial c, le_rfl⟩
  | some b =>
    cases c with
    | none => exact ⟨some b, le_rfl, h.extends_initial b⟩
    | some c =>
      rcases le_total b c with hbc | hcb
      · exact ⟨some c, h.antitone b c hbc, le_rfl⟩
      · exact ⟨some b, le_rfl, h.antitone c b hcb⟩

theorem GoodHistory.past_independent {a : Stage B} {old : Iio a → StageData B}
    (h : GoodHistory r old) : Ind (fam B) Prod.snd (pastFilter r old) (usedBefore old)ᶜ := by
  apply Ind.iInf _ h.directed
  intro b
  cases b with
  | none => exact (ind_comap_fst (fam_independent B) (r : Filter B)).mono (subset_univ _)
  | some b => exact h.independent b

variable (r)

/-- The guarantees supplied by one completed stage. -/
structure StepProperty (a : Stage B) (old : Iio a → StageData B) (d : StageData B) : Prop where
  /-- The new filter extends the past filter. -/
  le_past : d.filter ≤ pastFilter r old
  /-- All remaining functions are independent. -/
  independent : Ind (fam B) Prod.snd d.filter (usedBefore old ∪ (d.spent : Set (Idx B)))ᶜ
  /-- The scheduled set has been decided. -/
  decided : decodeA B (schedule B a) ∈ d.filter ∨ (decodeA B (schedule B a))ᶜ ∈ d.filter
  /-- The scheduled family has been refined if all its members were present. -/
  refined : (∀ x y, decodeG B (schedule B a) x y ∈ pastFilter r old) →
    ∃ W : Pt B → Set (Pt B), (∀ x, W x ∈ d.filter) ∧
      ∀ x y, x ≠ y → W x ∩ W y ⊆ decodeG B (schedule B a) x y

theorem exists_step (a : Stage B) (old : Iio a → StageData B) (h : GoodHistory r old) :
    ∃ d : StageData B, StepProperty r a old d := by
  classical
  obtain ⟨F₁, hF₁, E, hE, hdec, hI₁⟩ := h.past_independent.decide (decodeA B (schedule B a))
  by_cases hG : ∀ x y, decodeG B (schedule B a) x y ∈ F₁
  · have hsmall : #↥(usedBefore old ∪ (E : Set (Idx B))) < #(Idx B) :=
      (mk_union_le _ _).trans_lt (add_lt_of_lt (aleph0_lt_card_idx B).le
        (card_usedBefore_lt old) ((Finset.finite_toSet E).lt_aleph0.trans
          (aleph0_lt_card_idx B)))
    obtain ⟨φ₀, hφ₀⟩ : (usedBefore old ∪ (E : Set (Idx B)))ᶜ.Nonempty := by
      by_contra hn
      rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hn
      have := mk_le_mk_of_subset (subset_univ (usedBefore old ∪ (E : Set (Idx B))))
      rw [hn, mk_univ] at hsmall
      exact hsmall.false
    have hφ₀' : φ₀ ∈ (usedBefore old)ᶜ \ (E : Set (Idx B)) := by
      simpa only [Set.mem_sdiff, mem_compl_iff, SetLike.mem_coe, compl_sup, mem_inter_iff] using hφ₀
    obtain ⟨F₂, hF₂, W, hW, hWG, hI₂⟩ := hI₁.refine hφ₀' _ hG
    refine ⟨⟨F₂, insert φ₀ E⟩, hF₂.trans hF₁, hI₂.mono ?_, ?_, fun _ ↦ ⟨W, hW, hWG⟩⟩
    · intro φ hφ
      simp only [Finset.coe_insert, mem_compl_iff, mem_union, mem_insert_iff, not_or] at hφ
      exact ⟨⟨hφ.1, hφ.2.2⟩, hφ.2.1⟩
    · rcases hdec with hA | hA
      · exact Or.inl (hF₂ hA)
      · exact Or.inr (hF₂ hA)
  · refine ⟨⟨F₁, E⟩, hF₁, hI₁.mono ?_, hdec, fun hpast ↦ ?_⟩
    · intro φ hφ
      simp only [mem_compl_iff, mem_union, not_or] at hφ
      exact ⟨hφ.1, hφ.2⟩
    · exact absurd (fun x y ↦ hF₁ (hpast x y)) hG

/-- One recursion step; the fallback is unused on the constructed valid history. -/
def step (a : Stage B) (old : Iio a → StageData B) : StageData B := by
  classical
  exact if h : GoodHistory r old then (exists_step r a old h).choose else ⟨initial r, ∅⟩

theorem step_spec (a : Stage B) (old : Iio a → StageData B) (h : GoodHistory r old) :
    StepProperty r a old (step r a old) := by
  simpa only [step, dite_eq_left h] using (exists_step r a old h).choose_spec

/-- The sequence of filter extensions. -/
def stages : Stage B → StageData B :=
  wellFounded_lt.fix fun a old ↦ step r a (fun b : Iio a ↦ old b b.property)

theorem stages_eq (a : Stage B) : stages r a = step r a (fun b : Iio a ↦ stages r b) := by
  rw [stages, WellFounded.fix_eq]

omit [Infinite B] in
theorem pastFilter_le_initial {a : Stage B} (old : Iio a → StageData B) :
    pastFilter r old ≤ initial r :=
  iInf_le _ none

omit [Infinite B] in
theorem pastFilter_le {a : Stage B} (old : Iio a → StageData B) (b : Iio a) :
    pastFilter r old ≤ (old b).filter :=
  iInf_le (fun b : Option (Iio a) ↦ b.elim (initial r) (fun b ↦ (old b).filter)) (some b)

theorem stages_spec (a : Stage B) :
    StepProperty r a (fun b : Iio a ↦ stages r b) (stages r a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : Stage B → Stage B → Prop)).induction
    with
  | h a ih =>
    have hh : GoodHistory r (fun b : Iio a ↦ stages r b) := by
      constructor
      · intro b
        exact (ih b b.property).le_past.trans (pastFilter_le_initial r _)
      · intro b c hbc
        rcases lt_or_eq_of_le hbc with hbc | rfl
        · exact (ih c c.property).le_past.trans (pastFilter_le r _ ⟨b, hbc⟩)
        · exact le_rfl
      · intro b
        apply (ih b b.property).independent.mono
        intro x hx hbad
        rcases hbad with hbad | hbad
        · obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
          have hca : (c.val : Stage B) < a :=
            lt_trans (show (c.val : Stage B) < b.val from c.property) b.property
          exact hx (mem_iUnion.mpr ⟨⟨c, hca⟩, hc⟩)
        · exact hx (mem_iUnion.mpr ⟨b, hbad⟩)
    rw [stages_eq r a]
    exact step_spec r a _ hh

theorem stages_antitone : Antitone (fun a ↦ (stages r a).filter) := by
  intro a b hab
  rcases lt_or_eq_of_le hab with hab | rfl
  · exact (stages_spec r b).le_past.trans (pastFilter_le r _ ⟨a, hab⟩)
  · exact le_rfl

instance : Nonempty (Stage B) := by
  rw [← Cardinal.mk_ne_zero_iff, card_stage]
  exact (aleph0_lt_card_idx B).ne_bot

/-- The final filter. -/
def result : Filter (Pt B) := ⨅ a, (stages r a).filter

theorem result_neBot : NeBot (result r) := by
  apply iInf_neBot_of_directed' (stages_antitone r).directed_ge
  intro a
  have := (stages_spec r a).independent
  exact this.neBot

theorem result_le_initial : result r ≤ initial r :=
  (iInf_le _ (Classical.arbitrary (Stage B))).trans
    ((stages_spec r _).le_past.trans (pastFilter_le_initial r _))

theorem result_decides (A : Set (Pt B)) : A ∈ result r ∨ Aᶜ ∈ result r := by
  obtain ⟨a, -, ha⟩ := schedule_cofinal B (Sum.inl '' A) (Classical.arbitrary _)
  have hA : decodeA B (schedule B a) = A := by
    ext x; simp only [decodeA, ha, mem_image, Sum.inl.injEq, exists_eq_right, ofPred_mem_eq]
  have hle : result r ≤ (stages r a).filter := iInf_le _ a
  rcases (stages_spec r a).decided with h | h <;> rw [hA] at h
  · exact Or.inl (hle h)
  · exact Or.inr (hle h)

/-- The constructed ultrafilter. -/
def goodExt : Ultrafilter (Pt B) :=
  Ultrafilter.ofComplNotMemIff (result r) fun s ↦ by
    have := result_neBot r
    constructor
    · intro hs
      exact (result_decides r s).resolve_right hs
    · intro hs hsc
      exact (result r).empty_notMem (by simpa using inter_mem hs hsc) |> fun h ↦ h.elim

theorem mem_goodExt {s : Set (Pt B)} : s ∈ goodExt r ↔ s ∈ result r := Iff.rfl

theorem goodExt_map_fst : (goodExt r).map Prod.fst = r := by
  apply Ultrafilter.coe_le_coe.mp
  rw [Ultrafilter.coe_map, map_le_iff_le_comap]
  exact result_le_initial r

theorem goodExt_pairGood : PairGood (goodExt r) (Pt B) := by
  classical
  intro G hG
  have hd : Directed (· ≥ ·) fun a ↦ (stages r a).filter := (stages_antitone r).directed_ge
  have hξ : ∀ xy : Pt B × Pt B, ∃ a, G xy.1 xy.2 ∈ (stages r a).filter := fun xy ↦
    (mem_iInf_of_directed hd _).mp (hG xy.1 xy.2)
  choose ξ hξ using hξ
  have hnc : ¬ IsCofinal (range ξ) := by
    intro hc
    have h1 := Order.cof_le hc
    rw [Ordinal.cof_toType] at h1
    have h2 : #(range ξ) < (#(Idx B)).ord.cof := by
      refine mk_range_le.trans_lt ?_
      rw [mk_prod, lift_id, mul_eq_self (aleph0_le_mk _), card_pt, mk_set (α := Set B)]
      exact lt_cof_ord_power (aleph0_le_mk _) one_lt_two
    exact h1.not_gt h2
  obtain ⟨a₀, ha₀⟩ := BddAbove.of_not_isCofinal hnc
  let d : Data B := Sum.inr '' {t : Pt B × Pt B × Pt B | t.2.2 ∈ G t.1 t.2.1}
  obtain ⟨b, hab, hb⟩ := schedule_cofinal B d a₀
  have hG' : decodeG B (schedule B b) = G := by
    ext x y z; simp only [decodeG, hb, mem_image, mem_ofPred_eq, Sum.inr.injEq, exists_eq_right,
        ofPred_mem_eq, d]
  have hpast : ∀ x y, decodeG B (schedule B b) x y ∈
      pastFilter r (fun c : Iio b ↦ stages r c) := by
    intro x y
    rw [hG']
    have hlt : ξ (x, y) < b := lt_of_le_of_lt (ha₀ ⟨(x, y), rfl⟩) hab
    exact pastFilter_le r _ ⟨ξ (x, y), hlt⟩ (hξ (x, y))
  obtain ⟨W, hW, hWG⟩ := (stages_spec r b).refined hpast
  rw [hG'] at hWG
  exact ⟨W, fun x ↦ (iInf_le _ b : result r ≤ _) (hW x), hWG⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0375

end

end _Consolidated_002

-- Source: TbeOp0793/Evaluation.lean
section _Consolidated_003

/-!
# A Baire space and a separately continuous function with no point of joint continuity

Let `K` be a nonempty compact Hausdorff totally disconnected space such that

* any two disjoint countable unions of clopen sets are separated by a clopen set (`HasFSep`),
* every point of `K` lies in a closed nowhere dense P-set.

Let `E` be the set `C(K, Bool)` with the topology generated by the sets
`N(f, L) = {g | g = f on L}`, `L` a closed nowhere dense P-set (`EvalSpace K`), and let
`F(g, x) = 1` if `g x` is true and `0` otherwise (`evalFun`). We prove:

* `F` is separately continuous: in `x` because `g` is continuous, in `g` because `F(·, x)` is
  constant on `N(g, L)` for a closed nowhere dense P-set `L` containing `x`;
* `F` has no point of joint continuity: a neighbourhood of `(g₀, x₀)` contains `N(g₀, L) × V`,
  and changing `g₀` on a clopen set meeting `V` and missing `L` moves `F` by `1`;
* `E` is a Baire space (`EvalSpace.baireSpace`): the main step (`exists_extend_of_chain`) glues
  an increasing sequence of compatible partial prescriptions `g_n` on `L_n` into one continuous
  map, using that a closed P-set inside a countable intersection of open sets has a clopen
  neighbourhood inside it, and the separation property `HasFSep`;
* `E` is zero-dimensional (the sets `N(f, L)` are clopen) and Hausdorff, hence a Tychonoff space
  (`EvalSpace.t35Space`).

## Sources

The space and the function follow §2 (Theorem 2.1) of V. Mykhaylyuk and R. Pol, *On a problem
of Talagrand concerning separately continuous functions*, arXiv:1809.05799 (v2, 2019), published
in J. Inst. Math. Jussieu 20 (2021); the arXiv version was read. There `K` is an extremally
disconnected compact space, `E = C(K, {0, 1})` carries the topology of uniform convergence on
the members of a cover of `K` by closed nowhere dense P-sets that is closed under finite unions,
and `e(f, x) = f(x)` is the evaluation map (a construction the authors take from an earlier
paper of Mykhaylyuk). Departures, which are the agents' own arrangement:

* the topology uses all closed nowhere dense P-sets of `K` rather than a chosen cover, and only
  the consequence `HasFSep` of extremal disconnectedness is assumed;
* the gluing step is isolated as `exists_extend_of_chain`, and `E` is shown to be Baire directly
  (the paper shows that `E` is a Choquet space and proves a stronger statement, that no
  restriction of `e` to a non-meagre Borel subset of `E × K` is continuous, which is not
  formalized here);
* the absence of points of joint continuity is proved directly by modifying a function on a
  clopen set, instead of being deduced from the paper's stronger statement.

Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace Filter TopologyByExample.SpecialPoints

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0793

variable {K : Type} [TopologicalSpace K]

/-! ### Closed nowhere dense P-sets -/

/-- The closed nowhere dense P-sets of `K`. -/
def NDPSets (K : Type) [TopologicalSpace K] : Set (Set K) :=
  {L | IsClosed L ∧ IsNowhereDense L ∧ IsPSet L}

/-- The empty set is a closed nowhere dense P-set. -/
theorem empty_mem_NDPSets : (∅ : Set K) ∈ NDPSets K :=
  ⟨isClosed_empty, isNowhereDense_empty, isPSet_empty⟩

/-- The closed nowhere dense P-sets are closed under binary unions. -/
theorem union_mem_NDPSets {A B : Set K} (hA : A ∈ NDPSets K) (hB : B ∈ NDPSets K) :
    A ∪ B ∈ NDPSets K :=
  ⟨hA.1.union hB.1, hA.2.1.union hB.2.1, isPSet_union hA.2.2 hB.2.2⟩

/-- The part of a P-set where a continuous `Bool`-valued map takes a given value is a P-set. -/
theorem isPSet_inter_eq {L : Set K} (hL : IsPSet L) (g : C(K, Bool)) (d : Bool) :
    IsPSet (L ∩ {x | g x = d}) :=
  isPSet_inter_isClopen hL ⟨(isClosed_discrete {d}).preimage g.continuous,
    (isOpen_discrete {d}).preimage g.continuous⟩

/-- In a compact zero-dimensional space, a closed P-set contained in a countable intersection of
open sets has a clopen neighbourhood contained in that intersection. -/
theorem exists_isClopen_of_isPSet [CompactSpace K] [ZeroDimensionalSpace K] {A : Set K}
    (hAc : IsClosed A) (hA : IsPSet A) {G : ℕ → Set K} (hG : ∀ n, IsOpen (G n))
    (hAG : ∀ n, A ⊆ G n) : ∃ U, IsClopen U ∧ A ⊆ U ∧ ∀ n, U ⊆ G n := by
  obtain ⟨V, hV, hAV, hVG⟩ := isPSet_iff.1 hA G hG hAG
  obtain ⟨U, hU, hAU, hUV⟩ := exists_clopen_of_closed_subset_open hAc hV hAV
  exact ⟨U, hU, hAU, fun n => hUV.trans (hVG.trans (iInter_subset _ n))⟩

/-- **Chain lemma.** In a compact zero-dimensional space with `HasFSep`, if `L n` is an
increasing sequence of closed P-sets and the continuous maps `g n` satisfy `g (n + 1) = g n`
on `L n`, then some continuous map agrees with `g n` on `L n` for every `n`. -/
theorem exists_extend_of_chain [CompactSpace K] [ZeroDimensionalSpace K] (hsep : HasFSep K)
    (g : ℕ → C(K, Bool)) (L : ℕ → Set K) (hLc : ∀ n, IsClosed (L n))
    (hLp : ∀ n, IsPSet (L n)) (hmono : Monotone L)
    (hg : ∀ n, ∀ x ∈ L n, g (n + 1) x = g n x) :
    ∃ h : C(K, Bool), ∀ n, ∀ x ∈ L n, h x = g n x := by
  have hcons : ∀ m k, m ≤ k → ∀ x ∈ L m, g k x = g m x := by
    intro m k hmk
    induction k, hmk using Nat.le_induction with
    | base => intro x _; rfl
    | succ k hmk ih => intro x hx; rw [hg k x (hmono hmk hx), ih x hx]
  have hcons' : ∀ m n x, x ∈ L m → x ∈ L n → g m x = g n x := by
    intro m n x hm hn
    rcases le_total m n with h | h
    · exact (hcons m n h x hm).symm
    · exact hcons n m h x hn
  let A : ℕ → Bool → Set K := fun n d => L n ∩ {x | g n x = d}
  have hAc : ∀ n d, IsClosed (A n d) := fun n d =>
    (hLc n).inter ((isClosed_discrete {d}).preimage (g n).continuous)
  have hAp : ∀ n d, IsPSet (A n d) := fun n d => isPSet_inter_eq (hLp n) (g n) d
  have hdisj : ∀ n m, Disjoint (A n false) (A m true) := by
    intro n m
    rw [Set.disjoint_left]
    rintro x ⟨hxn, hx0⟩ ⟨hxm, hx1⟩
    have h := hcons' n m x hxn hxm
    have hx0' : g n x = false := hx0
    have hx1' : g m x = true := hx1
    rw [hx0', hx1'] at h
    exact Bool.false_ne_true h
  have h0 : ∀ n, ∃ U, IsClopen U ∧ A n false ⊆ U ∧ ∀ m, U ⊆ (A m true)ᶜ := fun n =>
    exists_isClopen_of_isPSet (hAc n false) (hAp n false) (fun m => (hAc m true).isOpen_compl)
      (fun m => (hdisj n m).subset_compl_right)
  choose U0 hU0c hAU0 hU0 using h0
  have h1 : ∀ n, ∃ U, IsClopen U ∧ A n true ⊆ U ∧ ∀ m, U ⊆ (U0 m)ᶜ := fun n =>
    exists_isClopen_of_isPSet (hAc n true) (hAp n true)
      (fun m => (hU0c m).isClosed.isOpen_compl) (fun m _ hx hxU => hU0 m n hxU hx)
  choose U1 hU1c hAU1 hU1 using h1
  obtain ⟨W, hW, hUW, hWU⟩ := hsep U0 U1 hU0c hU1c (by
    rw [Set.disjoint_iUnion_left]
    intro n
    rw [Set.disjoint_iUnion_right]
    intro m
    exact Set.disjoint_left.2 fun x hx hx' => hU1 m n hx' hx)
  refine ⟨⟨Wᶜ.boolIndicator, (continuous_boolIndicator_iff_isClopen _).2 hW.compl⟩, ?_⟩
  intro n x hx
  change Wᶜ.boolIndicator x = g n x
  cases hgx : g n x
  · have hxW : x ∈ W := hUW (mem_iUnion.2 ⟨n, hAU0 n ⟨hx, hgx⟩⟩)
    exact (notMem_iff_boolIndicator _ _).1 fun h => h hxW
  · have hxW : x ∉ W := fun hxW =>
      Set.disjoint_left.1 hWU hxW (mem_iUnion.2 ⟨n, hAU1 n ⟨hx, hgx⟩⟩)
    exact (mem_iff_boolIndicator _ _).1 hxW

/-! ### The space `E` -/

/-- The set `C(K, Bool)`, to be given the topology of agreement on closed nowhere dense
P-sets. -/
def EvalSpace (K : Type) [TopologicalSpace K] : Type := C(K, Bool)

namespace EvalSpace

/-- The underlying continuous map of a point of `EvalSpace K`. -/
def toMap (g : EvalSpace K) : C(K, Bool) := g

/-- The point of `EvalSpace K` given by a continuous map. -/
def ofMap (g : C(K, Bool)) : EvalSpace K := g

/-- `toMap` inverts `ofMap`. -/
@[simp] theorem toMap_ofMap (g : C(K, Bool)) : toMap (ofMap g) = g := rfl

/-- The set `N(f, L)` of the points that agree with `f` on `L`. -/
def agreeSet (f : EvalSpace K) (L : Set K) : Set (EvalSpace K) :=
  {g | ∀ x ∈ L, toMap g x = toMap f x}

/-- The sets `N(f, L)` with `L` a closed nowhere dense P-set. -/
def basisSets : Set (Set (EvalSpace K)) :=
  {S | ∃ f L, L ∈ NDPSets K ∧ S = agreeSet f L}

/-- The topology generated by the sets `N(f, L)`. -/
instance : TopologicalSpace (EvalSpace K) := generateFrom basisSets

/-- `f ∈ N(f, L)`. -/
theorem mem_agreeSet_self {f : EvalSpace K} {L : Set K} : f ∈ agreeSet f L := fun _ _ => rfl

/-- `N(f, L)` shrinks as `L` grows. -/
theorem agreeSet_anti {f : EvalSpace K} {L M : Set K} (h : L ⊆ M) :
    agreeSet f M ⊆ agreeSet f L := fun _ hg x hx => hg x (h hx)

/-- If `g ∈ N(f, L)` then `N(g, L) = N(f, L)`. -/
theorem agreeSet_eq_of_mem {f g : EvalSpace K} {L : Set K} (h : g ∈ agreeSet f L) :
    agreeSet g L = agreeSet f L := by
  ext k
  exact ⟨fun hk x hx => (hk x hx).trans (h x hx), fun hk x hx => (hk x hx).trans (h x hx).symm⟩

/-- The sets `N(f, L)` form a basis of the topology of `EvalSpace K`. -/
theorem isTopologicalBasis : IsTopologicalBasis (basisSets (K := K)) where
  exists_subset_inter := by
    rintro _ ⟨f₁, L₁, hL₁, rfl⟩ _ ⟨f₂, L₂, hL₂, rfl⟩ g ⟨hg₁, hg₂⟩
    refine ⟨agreeSet g (L₁ ∪ L₂), ⟨g, _, union_mem_NDPSets hL₁ hL₂, rfl⟩, mem_agreeSet_self, ?_⟩
    rw [← agreeSet_eq_of_mem hg₁, ← agreeSet_eq_of_mem hg₂]
    exact subset_inter (agreeSet_anti subset_union_left) (agreeSet_anti subset_union_right)
  sUnion_eq := eq_univ_of_forall fun g =>
    mem_sUnion.2 ⟨agreeSet g ∅, ⟨g, ∅, empty_mem_NDPSets, rfl⟩, mem_agreeSet_self⟩
  eq_generateFrom := rfl

/-- `N(f, L)` is open for a closed nowhere dense P-set `L`. -/
theorem isOpen_agreeSet {f : EvalSpace K} {L : Set K} (hL : L ∈ NDPSets K) :
    IsOpen (agreeSet f L) :=
  isTopologicalBasis.isOpen ⟨f, L, hL, rfl⟩

/-- An open set contains a basic neighbourhood `N(g, L)` of each of its points. -/
theorem exists_agreeSet_subset {g : EvalSpace K} {U : Set (EvalSpace K)} (hU : IsOpen U)
    (hg : g ∈ U) : ∃ L ∈ NDPSets K, agreeSet g L ⊆ U := by
  obtain ⟨_, ⟨f, L, hL, rfl⟩, hgf, hsub⟩ := isTopologicalBasis.exists_subset_of_mem_open hg hU
  exact ⟨L, hL, (agreeSet_eq_of_mem hgf).symm ▸ hsub⟩

/-- A neighbourhood of `g` contains some `N(g, L)`. -/
theorem exists_agreeSet_subset_of_mem_nhds {g : EvalSpace K} {u : Set (EvalSpace K)}
    (hu : u ∈ 𝓝 g) : ∃ L ∈ NDPSets K, agreeSet g L ⊆ u := by
  obtain ⟨t, htu, ht, hgt⟩ := mem_nhds_iff.1 hu
  obtain ⟨L, hL, hLt⟩ := exists_agreeSet_subset ht hgt
  exact ⟨L, hL, hLt.trans htu⟩

/-- `N(f, L)` is clopen for a closed nowhere dense P-set `L`. -/
theorem isClopen_agreeSet {f : EvalSpace K} {L : Set K} (hL : L ∈ NDPSets K) :
    IsClopen (agreeSet f L) := by
  refine ⟨isOpen_compl_iff.1 ?_, isOpen_agreeSet hL⟩
  refine isOpen_iff_forall_mem_open.2 fun g hg => ⟨agreeSet g L, fun k hk hkf => hg ?_,
    isOpen_agreeSet hL, mem_agreeSet_self⟩
  rw [← agreeSet_eq_of_mem hkf]
  exact fun x hx => (hk x hx).symm

/-- `EvalSpace K` is zero-dimensional: the sets `N(f, L)` form a basis of clopen sets. -/
instance : ZeroDimensionalSpace (EvalSpace K) :=
  ZeroDimensionalSpace.of_isTopologicalBasis
    (by rintro _ ⟨f, L, hL, rfl⟩; exact isClopen_agreeSet hL) isTopologicalBasis

/-- If every point of `K` lies in a closed nowhere dense P-set, `EvalSpace K` is Hausdorff. -/
theorem t2Space (hK : ∀ x : K, ∃ A ∈ NDPSets K, x ∈ A) : T2Space (EvalSpace K) := by
  refine (t2Space_iff _).2 fun f g hfg => ?_
  obtain ⟨x, hx⟩ : ∃ x, toMap f x ≠ toMap g x := by
    by_contra h
    exact hfg (ContinuousMap.ext fun x => not_not.1 fun hx => h ⟨x, hx⟩)
  obtain ⟨A, hA, hxA⟩ := hK x
  refine ⟨agreeSet f A, agreeSet g A, isOpen_agreeSet hA, isOpen_agreeSet hA,
    mem_agreeSet_self, mem_agreeSet_self, disjoint_left.2 fun k hkf hkg => hx ?_⟩
  exact (hkf x hxA).symm.trans (hkg x hxA)

/-- If every point of `K` lies in a closed nowhere dense P-set, `EvalSpace K` is a Tychonoff
(completely regular Hausdorff) space, as the spaces in the source are assumed to be. -/
theorem t35Space (hK : ∀ x : K, ∃ A ∈ NDPSets K, x ∈ A) : T35Space (EvalSpace K) :=
  have := t2Space hK
  inferInstance

/-- `EvalSpace K` is a Baire space. -/
theorem baireSpace [CompactSpace K] [ZeroDimensionalSpace K] (hsep : HasFSep K) :
    BaireSpace (EvalSpace K) := by
  refine ⟨fun D hDo hDd => ?_⟩
  rw [dense_iff_inter_open]
  rintro O hO ⟨g₀, hg₀⟩
  obtain ⟨L₀, hL₀, hsub₀⟩ := exists_agreeSet_subset hO hg₀
  have step : ∀ (n : ℕ) (p : EvalSpace K × Set K), p.2 ∈ NDPSets K →
      ∃ q : EvalSpace K × Set K, q.2 ∈ NDPSets K ∧ p.2 ⊆ q.2 ∧ q.1 ∈ agreeSet p.1 p.2 ∧
        agreeSet q.1 q.2 ⊆ D n := by
    rintro n ⟨g, L⟩ hL
    obtain ⟨h, hhN, hhD⟩ :=
      (hDd n).inter_open_nonempty _ (isOpen_agreeSet hL) ⟨g, mem_agreeSet_self⟩
    obtain ⟨M, hM, hMsub⟩ :=
      exists_agreeSet_subset ((hDo n).inter (isOpen_agreeSet hL)) ⟨hhD, hhN⟩
    exact ⟨(h, M ∪ L), union_mem_NDPSets hM hL, subset_union_right, hhN,
      (agreeSet_anti subset_union_left).trans (hMsub.trans inter_subset_left)⟩
  choose! next hnextP hsubL hagree hD using step
  let seq : ℕ → EvalSpace K × Set K := fun n => Nat.rec (g₀, L₀) (fun k p => next k p) n
  have hseqS : ∀ n, seq (n + 1) = next n (seq n) := fun _ => rfl
  have hP : ∀ n, (seq n).2 ∈ NDPSets K := by
    intro n
    induction n with
    | zero => exact hL₀
    | succ n ih => rw [hseqS]; exact hnextP n _ ih
  obtain ⟨h, hh⟩ := exists_extend_of_chain hsep (fun n => toMap (seq n).1) (fun n => (seq n).2)
    (fun n => (hP n).1) (fun n => (hP n).2.2)
    (monotone_nat_of_le_succ fun n => by rw [hseqS]; exact hsubL n _ (hP n))
    (fun n x hx => by
      change toMap (next n (seq n)).1 x = toMap (seq n).1 x
      exact hagree n _ (hP n) x hx)
  refine ⟨ofMap h, hsub₀ fun x hx => hh 0 x hx, mem_iInter.2 fun n => ?_⟩
  refine hD n (seq n) (hP n) fun x hx => ?_
  change h x = toMap (next n (seq n)).1 x
  exact hh (n + 1) x hx

end EvalSpace

open EvalSpace

/-! ### The evaluation map -/

/-- The indicator `Bool → ℝ`: `1` for `true`, `0` for `false`. -/
def boolToReal (b : Bool) : ℝ := cond b 1 0

/-- The evaluation map `F(g, x) = 1` if `g x` is true, `0` otherwise. -/
def evalFun (p : EvalSpace K × K) : ℝ := boolToReal (toMap p.1 p.2)

/-- `F(g, ·)` is continuous. -/
theorem continuous_evalFun_left (g : EvalSpace K) : Continuous fun x : K => evalFun (g, x) :=
  continuous_of_discreteTopology.comp (toMap g).continuous

/-- If every point lies in a closed nowhere dense P-set, `F(·, x)` is continuous. -/
theorem continuous_evalFun_right (hK : ∀ x : K, ∃ A ∈ NDPSets K, x ∈ A) (x : K) :
    Continuous fun g : EvalSpace K => evalFun (g, x) := by
  have hc : Continuous fun g : EvalSpace K => toMap g x := by
    rw [continuous_discrete_rng]
    intro b
    rw [isOpen_iff_forall_mem_open]
    intro g hg
    obtain ⟨A, hA, hxA⟩ := hK x
    exact ⟨agreeSet g A, fun k hk => (hk x hxA).trans hg, isOpen_agreeSet hA, mem_agreeSet_self⟩
  exact continuous_of_discreteTopology.comp hc

/-- In a zero-dimensional space, `F` has no point of joint continuity. -/
theorem not_continuousAt_evalFun [ZeroDimensionalSpace K] (p : EvalSpace K × K) :
    ¬ ContinuousAt evalFun p := by
  classical
  obtain ⟨g₀, x₀⟩ := p
  intro hc
  have hmem : evalFun ⁻¹' Metric.ball (evalFun (g₀, x₀)) (1 / 2) ∈ 𝓝 (g₀, x₀) :=
    hc (Metric.ball_mem_nhds _ (by norm_num))
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hmem
  obtain ⟨L, hL, hLu⟩ := exists_agreeSet_subset_of_mem_nhds hu
  have hnot : ¬ interior v ⊆ L := fun h => by
    have hx := interior_maximal h isOpen_interior (mem_interior_iff_mem_nhds.2 hv)
    rw [hL.1.isNowhereDense_iff.1 hL.2.1] at hx
    exact hx
  obtain ⟨y, hyV, hyL⟩ := not_subset.1 hnot
  obtain ⟨W, hW, hyW, hWL⟩ := exists_isClopen_mem_of_isOpen hL.1.isOpen_compl hyL
  let g : C(K, Bool) := ⟨fun x => if x ∈ W then !toMap g₀ x₀ else toMap g₀ x,
    continuous_if (fun a ha => by simp [hW.frontier_eq] at ha) continuousOn_const
      (toMap g₀).continuous.continuousOn⟩
  have hgN : ofMap g ∈ agreeSet g₀ L := fun x hx => by
    change (if x ∈ W then !toMap g₀ x₀ else toMap g₀ x) = toMap g₀ x
    have hxW : x ∉ W := fun hxW => hWL hxW hx
    simp only [hxW, ↓reduceIte]
  have hball := huv (show (ofMap g, y) ∈ u ×ˢ v from ⟨hLu hgN, interior_subset hyV⟩)
  change dist (boolToReal (if y ∈ W then !toMap g₀ x₀ else toMap g₀ y))
    (boolToReal (toMap g₀ x₀)) < 1 / 2 at hball
  simp only [hyW] at hball
  revert hball
  cases toMap g₀ x₀ <;> norm_num [boolToReal, Real.dist_eq]

end TopologyByExample.OpenProblems.Solutions.TbeOp0793

end

end _Consolidated_003

-- Source: TbeOp0793/ProjectiveCover.lean
section _Consolidated_004

/-!
# Lifting closed nowhere dense P-sets to an extremally disconnected cover

Let `X` be a nonempty compact Hausdorff space in which every point lies in a closed nowhere
dense P-set. We build a nonempty compact Hausdorff, totally disconnected space `K` with the same
property in which any two disjoint countable unions of clopen sets are separated by a clopen set
(`exists_fsep_cover`).

The construction is Gleason's projective cover (A. M. Gleason, *Projective topological spaces*,
Illinois J. Math. 2 (1958)), as used in §3.2 of V. Mykhaylyuk and R. Pol, *On a problem of
Talagrand concerning separately continuous functions* (arXiv:1809.05799). Let `S` be the
Stone–Čech compactification of `X` with the discrete topology and `π : S → X` the extension of
the identity. Mathlib provides the projectivity of `S` and Gleason's Lemma 2.4 (a closed
`E ⊆ S` that `π` maps onto `X` and that is minimal with this property). Then:

* `ρ = π|E` is *irreducible*: no proper closed subset of `E` maps onto `X`;
* a continuous `φ : E → E` with `ρ ∘ φ = ρ` is the identity, so the lift `S → E` of `π` through
  `ρ` given by projectivity is a retraction, and `E`, a retract of the extremally disconnected
  space `S`, is extremally disconnected; in particular it is totally disconnected and has the
  clopen separation property (the closure of the first union is the separating clopen set);
* preimages under `ρ` of closed nowhere dense sets are nowhere dense (irreducibility), and
  preimages of P-sets are P-sets (`ρ` is a closed map).

The paper of Mykhaylyuk and Pol was read; Gleason's paper was not. The retraction argument for
extremal disconnectedness, the transfer of nowhere density and of the P-set property, and the
clopen separation are the agents' own write-up of standard facts. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologyByExample.SpecialPoints

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0793

/-- A copy of `X` carrying the discrete topology. -/
structure DiscreteCopy (X : Type) : Type where
  /-- The underlying point of `X`. -/
  val : X

instance (X : Type) : TopologicalSpace (DiscreteCopy X) := ⊥

instance (X : Type) : DiscreteTopology (DiscreteCopy X) := ⟨rfl⟩

section Irreducible

variable {E A : Type*} [TopologicalSpace E]

/-- A continuous self-map `φ` of the domain of an irreducible surjection `ρ` from a Hausdorff
space with `ρ ∘ φ = ρ` is the identity. -/
theorem eq_id_of_comp_eq [T2Space E] {ρ : E → A} (hsurj : Surjective ρ)
    (hmin : ∀ E₀ : Set E, E₀ ≠ univ → IsClosed E₀ → ρ '' E₀ ≠ univ)
    {φ : E → E} (hφ : Continuous φ) (hρφ : ρ ∘ φ = ρ) : φ = id := by
  funext e
  by_contra hne
  obtain ⟨V, V', hV, hV', hφe, he, hVV'⟩ := t2_separation hne
  set U := V' ∩ φ ⁻¹' V with hUdef
  have hU : IsOpen U := hV'.inter (hV.preimage hφ)
  have heU : e ∈ U := ⟨he, hφe⟩
  have hne' : Uᶜ ≠ univ := fun h => (h ▸ mem_univ e : e ∈ Uᶜ) heU
  obtain ⟨x, hx⟩ := ne_univ_iff_exists_notMem _ |>.mp (hmin Uᶜ hne' hU.isClosed_compl)
  obtain ⟨e', rfl⟩ := hsurj x
  have he' : e' ∈ U := by
    by_contra h
    exact hx ⟨e', h, rfl⟩
  have hφe' : φ e' ∈ U := by
    by_contra h
    exact hx ⟨φ e', h, congrFun hρφ e'⟩
  exact disjoint_left.mp hVV' he'.2 hφe'.1

variable [TopologicalSpace A] [CompactSpace E] [T2Space A] {ρ : E → A}

/-- Under an irreducible continuous surjection from a compact space onto a Hausdorff space, the
preimage of a closed nowhere dense set is nowhere dense. -/
theorem isNowhereDense_preimage (hρ : Continuous ρ) (hsurj : Surjective ρ)
    (hmin : ∀ E₀ : Set E, E₀ ≠ univ → IsClosed E₀ → ρ '' E₀ ≠ univ)
    {s : Set A} (hs : IsClosed s) (hnd : IsNowhereDense s) : IsNowhereDense (ρ ⁻¹' s) := by
  rw [(hs.preimage hρ).isNowhereDense_iff]
  rw [hs.isNowhereDense_iff] at hnd
  by_contra hW
  obtain ⟨w, hw⟩ := Set.ne_empty_iff_nonempty.mp hW
  set W := interior (ρ ⁻¹' s)
  have hne' : Wᶜ ≠ univ := fun h => (h ▸ mem_univ w : w ∈ Wᶜ) hw
  obtain ⟨x, hx⟩ :=
    ne_univ_iff_exists_notMem _ |>.mp (hmin Wᶜ hne' isOpen_interior.isClosed_compl)
  have hO : IsOpen (ρ '' Wᶜ)ᶜ :=
    ((isOpen_interior.isClosed_compl.isCompact.image hρ).isClosed).isOpen_compl
  have hOs : (ρ '' Wᶜ)ᶜ ⊆ s := by
    intro y hy
    obtain ⟨k, rfl⟩ := hsurj y
    have hk : k ∈ W := by
      by_contra h
      exact hy ⟨k, h, rfl⟩
    exact (interior_subset hk : k ∈ ρ ⁻¹' s)
  have : x ∈ interior s := interior_maximal hOs hO hx
  rw [hnd] at this
  exact this

/-- Under a continuous map from a compact space to a Hausdorff space, the preimage of a P-set is
a P-set. -/
theorem isPSet_preimage (hρ : Continuous ρ) {s : Set A} (hs : IsPSet s) :
    IsPSet (ρ ⁻¹' s) := by
  rw [isPSet_iff] at hs ⊢
  intro G hG hsG
  have hO : ∀ n, IsOpen (ρ '' (G n)ᶜ)ᶜ := fun n =>
    (((hG n).isClosed_compl.isCompact.image hρ).isClosed).isOpen_compl
  have hsO : ∀ n, s ⊆ (ρ '' (G n)ᶜ)ᶜ := by
    rintro n a ha ⟨k, hk, rfl⟩
    exact hk (hsG n ha)
  obtain ⟨U, hU, hsU, hUO⟩ := hs _ hO hsO
  refine ⟨ρ ⁻¹' U, hU.preimage hρ, preimage_mono hsU, ?_⟩
  intro k hk
  refine mem_iInter.mpr fun n => ?_
  by_contra h
  exact (mem_iInter.mp (hUO hk) n) ⟨k, h, rfl⟩

end Irreducible

/-- A retract of an extremally disconnected space is extremally disconnected. -/
theorem extremallyDisconnected_of_retract {S : Type*} [TopologicalSpace S]
    [ExtremallyDisconnected S] {E : Set S} {h : S → E} (hh : Continuous h)
    (hid : ∀ e : E, h e = e) : ExtremallyDisconnected E := by
  refine ⟨fun U hU => ?_⟩
  have hC : IsOpen (closure (h ⁻¹' U)) :=
    ExtremallyDisconnected.open_closure _ (hU.preimage hh)
  suffices closure U = (↑) ⁻¹' closure (h ⁻¹' U) by
    rw [this]
    exact hC.preimage continuous_subtypeVal
  apply Subset.antisymm
  · refine closure_minimal (fun u hu => subset_closure ?_)
      (isClosed_closure.preimage continuous_subtypeVal)
    change h u ∈ U
    rw [hid]
    exact hu
  · intro e he
    have := map_mem_closure hh he (fun _ hx => hx)
    rwa [hid] at this

/-- An extremally disconnected space has the clopen separation property `HasFSep`. -/
theorem hasFSep_of_extremallyDisconnected {Z : Type*} [TopologicalSpace Z]
    [ExtremallyDisconnected Z] : HasFSep Z := by
  intro U V hU hV hUV
  refine ⟨closure (⋃ n, U n), ⟨isClosed_closure, ExtremallyDisconnected.open_closure _
    (isOpen_iUnion fun n => (hU n).isOpen)⟩, subset_closure, ?_⟩
  exact hUV.closure_left (isOpen_iUnion fun n => (hV n).isOpen)

/-- **Gleason cover.** If every point of a nonempty compact Hausdorff space lies in a closed
nowhere dense P-set, there is a nonempty compact Hausdorff, totally disconnected space with the
same property and with the clopen separation property `HasFSep`. -/
theorem exists_fsep_cover {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [Nonempty X]
    (hX : ∀ x : X, ∃ A : Set X, IsClosed A ∧ IsNowhereDense A ∧ IsPSet A ∧ x ∈ A) :
    ∃ (K : Type) (_ : TopologicalSpace K), CompactSpace K ∧ T2Space K ∧
      TotallyDisconnectedSpace K ∧ Nonempty K ∧ HasFSep K ∧
      ∀ x : K, ∃ A : Set K, IsClosed A ∧ IsNowhereDense A ∧ IsPSet A ∧ x ∈ A := by
  set S := StoneCech (DiscreteCopy X)
  have hS : CompactT2.Projective S := StoneCech.projective
  have : ExtremallyDisconnected S := hS.extremallyDisconnected
  have hid : Continuous (DiscreteCopy.val : DiscreteCopy X → X) := continuous_of_discreteTopology
  set π : S → X := stoneCechExtend hid
  have hπ : Continuous π := continuous_stoneCechExtend hid
  have hπsurj : Surjective π := fun x =>
    ⟨stoneCechUnit (⟨x⟩ : DiscreteCopy X), congrFun (stoneCechExtend_extends hid) ⟨x⟩⟩
  obtain ⟨E, hEc, hEonto, hEmin⟩ := exists_compact_surjective_zorn_subset hπ hπsurj
  set ρ : E → X := E.domRestrict π
  have hρ : Continuous ρ := hπ.continuousOn.domRestrict
  have hρsurj : Surjective ρ := fun x => by
    obtain ⟨d, hd, rfl⟩ := (hEonto ▸ mem_univ x : x ∈ π '' E)
    exact ⟨⟨d, hd⟩, rfl⟩
  obtain ⟨h, hh, hρh⟩ := hS hπ hρ hρsurj
  have hφ : h ∘ Subtype.val = id := eq_id_of_comp_eq hρsurj hEmin
    (hh.comp continuous_subtypeVal) (by rw [← comp_assoc, hρh]; rfl)
  have : ExtremallyDisconnected E :=
    extremallyDisconnected_of_retract hh (fun e => congrFun hφ e)
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨e₀, -⟩ := hρsurj x₀
  refine ⟨E, inferInstance, hEc, inferInstance, inferInstance, ⟨e₀⟩,
    hasFSep_of_extremallyDisconnected, fun k => ?_⟩
  obtain ⟨A, hAc, hAnd, hAP, hkA⟩ := hX (ρ k)
  exact ⟨ρ ⁻¹' A, hAc.preimage hρ, isNowhereDense_preimage hρ hρsurj hEmin hAc hAnd,
    isPSet_preimage hρ hAP, hkA⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0793

end

end _Consolidated_004

-- Source: TbeOp2156/NormTrace.lean
section _Consolidated_005

/-!
# The conjugate embeddings of the cubic order

The resultant gives integrality of the norm. Reduction of a polynomial to degree at most
two gives integrality of the trace.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Polynomial
open scoped ComplexConjugate

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

private theorem reduce_poly (p : ℤ[X]) :
    ∃ a b c : ℤ, ∀ x : ℂ, x ^ 3 + x ^ 2 - 1 = 0 →
      aeval x p = (a : ℂ) + b * x + c * x ^ 2 := by
  induction p using Polynomial.induction_on with
  | C k => exact ⟨k, 0, 0, by simp⟩
  | add p q hp hq =>
    obtain ⟨a, b, c, h₁⟩ := hp
    obtain ⟨d, e, f, h₂⟩ := hq
    refine ⟨a + d, b + e, c + f, fun x hx => ?_⟩
    rw [map_add, h₁ x hx, h₂ x hx]
    push_cast
    ring
  | monomial n k ih =>
    obtain ⟨a, b, c, h⟩ := ih
    refine ⟨c, a, b - c, fun x hx => ?_⟩
    rw [pow_succ, ← mul_assoc, map_mul, h x hx, aeval_X]
    push_cast
    linear_combination (c : ℂ) * hx

private theorem conjugate_exists {r : ℝ} (hr : 0 < r) (hr' : r < 1)
    (he : r ^ 3 + r ^ 2 - 1 = 0) :
    ∃ z : ℂ, (r : ℂ) + z + conj z = -1 ∧
      (r : ℂ) * z + r * conj z + z * conj z = 0 ∧ (r : ℂ) * z * conj z = 1 := by
  have hlow : 1 / 3 < r := by
    by_contra! h
    nlinarith [mul_nonneg (sq_nonneg r) (sub_nonneg.mpr hr'.le),
      mul_nonneg hr.le (sub_nonneg.mpr hr'.le)]
  let v := (-1 - r) / 2
  have hv : 0 ≤ r + r ^ 2 - v ^ 2 := by
    dsimp only [v]
    nlinarith [mul_nonneg (by linarith : 0 ≤ 3 * r - 1) (by linarith : 0 ≤ r + 1)]
  let z : ℂ := ⟨v, Real.sqrt (r + r ^ 2 - v ^ 2)⟩
  have hsum : z + conj z = ((-1 - r : ℝ) : ℂ) := by
    rw [Complex.add_conj]
    congr 1
    change 2 * ((-1 - r) / 2) = _
    ring
  have hprod : z * conj z = ((r + r ^ 2 : ℝ) : ℂ) := by
    rw [Complex.mul_conj]
    congr 1
    change v * v + _ * _ = _
    nlinarith [Real.sq_sqrt hv]
  refine ⟨z, ?_, ?_, ?_⟩
  · rw [add_assoc, hsum]
    push_cast
    ring
  · rw [← mul_add, hsum, hprod]
    push_cast
    ring
  · rw [mul_assoc, hprod]
    push_cast
    exact_mod_cast (show r * (r + r ^ 2) = 1 by nlinarith only [he])

private theorem eval_real (r : ℝ) (p : ℤ[X]) :
    aeval (r : ℂ) p = ((aeval r p : ℝ) : ℂ) :=
  aeval_algHom_apply Complex.ofRealHom.toIntAlgHom r p

private theorem eval_conj (z : ℂ) (p : ℤ[X]) :
    aeval (conj z) p = conj (aeval z p) :=
  aeval_algHom_apply (starRingEnd ℂ).toIntAlgHom z p

/-- A nonreal embedding at which the norm is the real value times the norm square,
and the trace is the real value plus twice the real part. Both quantities are integers. -/
theorem cubic_conjugate {r : ℝ} (hr : 0 < r) (hr' : r < 1)
    (he : r ^ 3 + r ^ 2 - 1 = 0) :
    ∃ z : ℂ, z ^ 3 + z ^ 2 - 1 = 0 ∧
      ∀ p : ℤ[X], (∃ N : ℤ, (N : ℝ) = aeval r p * Complex.normSq (aeval z p)) ∧
        (∃ T : ℤ, (T : ℝ) = aeval r p + 2 * (aeval z p).re) := by
  obtain ⟨z, hs, hpair, hp⟩ := conjugate_exists hr hr' he
  have split : cubic.map (algebraMap ℤ ℂ) =
      (X - C (r : ℂ)) * (X - C z) * (X - C (conj z)) := by
    calc
      _ = X ^ 3 - C ((r : ℂ) + z + conj z) * X ^ 2 +
          C ((r : ℂ) * z + r * conj z + z * conj z) * X - C ((r : ℂ) * z * conj z) := by
        simp only [algebraMap_int_eq, cubic, Polynomial.map_sub, Polynomial.map_add,
            Polynomial.map_pow, map_X, Polynomial.map_one, hs, map_neg, map_one, neg_mul, one_mul,
            sub_neg_eq_add, hpair, map_zero, zero_mul, add_zero, hp]
      _ = _ := by simp only [map_add, map_mul]; ring
  have hz : z ^ 3 + z ^ 2 - 1 = 0 := by
    simpa only [algebraMap_int_eq, cubic, Polynomial.map_sub, Polynomial.map_add,
        Polynomial.map_pow, map_X, Polynomial.map_one, eval_sub, eval_add, eval_pow, eval_X,
        eval_one, eval_mul, eval_C, sub_self, mul_zero, zero_mul] using congrArg (eval z) split
  have hz' : (conj z) ^ 3 + (conj z) ^ 2 - 1 = 0 := by
    simpa only [algebraMap_int_eq, cubic, Polynomial.map_sub, Polynomial.map_add,
        Polynomial.map_pow, map_X, Polynomial.map_one, eval_sub, eval_add, eval_pow, eval_X,
        eval_one, eval_mul, eval_C, sub_self, mul_zero] using congrArg (eval (conj z)) split
  refine ⟨z, hz, fun p => ⟨?_, ?_⟩⟩
  · let N := cubic.resultant p 3 p.natDegree
    refine ⟨N, Complex.ofReal_injective ?_⟩
    let q := p.map (algebraMap ℤ ℂ)
    let L (u : ℂ) : ℂ[X] := X - C u
    have d (u : ℂ) : (L u).natDegree = 1 := natDegree_X_sub_C u
    have d₂ : (L r * L z).natDegree = 2 := by
      rw [natDegree_mul (X_sub_C_ne_zero _) (X_sub_C_ne_zero _), d, d]
    have hq : q.natDegree ≤ p.natDegree := natDegree_map_le
    have eqn : (N : ℂ) = aeval (r : ℂ) p * aeval z p * aeval (conj z) p := by
      change (algebraMap ℤ ℂ) (cubic.resultant p 3 p.natDegree) = _
      rw [← resultant_map_map, split]
      change ((L r * L z) * L (conj z)).resultant q 3 p.natDegree = _
      have h₁ := resultant_mul_left (L r * L z) (L (conj z)) q _ hq
      have h₂ := resultant_mul_left (L r) (L z) q _ hq
      rw [d₂, d] at h₁
      rw [d, d] at h₂
      rw [h₁, h₂]
      simp only [L, resultant_X_sub_C_left q p.natDegree _ hq, q, eval_map_algebraMap]
    rw [eval_real, eval_conj, mul_assoc, Complex.mul_conj] at eqn
    exact_mod_cast eqn
  · obtain ⟨a, b, c, h⟩ := reduce_poly p
    refine ⟨3 * a - b + c, Complex.ofReal_injective ?_⟩
    have h₂ : (r : ℂ) ^ 2 + z ^ 2 + (conj z) ^ 2 = 1 := by
      linear_combination ((r : ℂ) + z + conj z - 1) * hs - 2 * hpair
    have et : aeval (r : ℂ) p + aeval z p + aeval (conj z) p = (3 * a - b + c : ℤ) := by
      rw [h _ (by exact_mod_cast he), h _ hz, h _ hz']
      push_cast
      linear_combination (b : ℂ) * hs + (c : ℂ) * h₂
    rw [eval_real, eval_conj, add_assoc, Complex.add_conj] at et
    exact_mod_cast et.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp2156

end

end _Consolidated_005

-- Source: TbeOp2435/Normal.lean
section _Consolidated_006

/-!
# Closed normal subgroups of an infinite symmetric group

For an infinite type `X`, every normal subgroup `N ≠ ⊥` of `Equiv.Perm X` contains a three-cycle,
and then it meets every basic open set `{n | ∀ x ∈ F, n x = p x}` of the topology of pointwise
convergence. Hence the only closed normal subgroups of `Equiv.Perm X` are `⊥` and `⊤`. These are
standard facts about symmetric groups; the proofs here are our own.

We also record the neighbourhoods and closures in the pointwise topology in terms of finite
sets.

## Main results

* `TbeOp2435.mem_nhds_pointwise_iff`: `U` is a neighbourhood of `g` iff it contains
  `{q | ∀ x ∈ F, q x = g x}` for a finite set `F`.
* `TbeOp2435.mem_closure_pointwise_iff`: `q` lies in the closure of `A` iff `A` meets each
  `{a | ∀ x ∈ F, a x = q x}`.
* `TbeOp2435.exists_swap_mul_swap_mem`: a nontrivial normal subgroup contains a three-cycle.
* `TbeOp2435.normal_eq_bot_or_eq_top`: a closed normal subgroup is `⊥` or `⊤`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace Topology

open Equiv Equiv.Perm

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2435

variable {X : Type*}

/-- The basic set of permutations agreeing with `g` on the finite set `F`. -/
def agreeSet (g : Perm X) (F : Finset X) : Set (Perm X) := {q | ∀ x ∈ F, q x = g x}

theorem mem_agreeSet {g q : Perm X} {F : Finset X} : q ∈ agreeSet g F ↔ ∀ x ∈ F, q x = g x :=
  Iff.rfl

theorem self_mem_agreeSet (g : Perm X) (F : Finset X) : g ∈ agreeSet g F := fun _ _ => rfl

theorem isOpen_agreeSet (g : Perm X) (F : Finset X) :
    IsOpen[pointwiseTopology X] (agreeSet g F) := by
  let := pointwiseTopology X
  have : agreeSet g F = ⋂ x ∈ F, {q : Perm X | q x = g x} := by
    ext q
    simp only [mem_agreeSet, mem_iInter, mem_ofPred_eq]
  rw [this]
  exact F.finite_toSet.isOpen_biInter fun x _ => isOpen_pointwiseTopology_setOf_apply_eq x (g x)

/-- Neighbourhoods in the pointwise topology. -/
theorem mem_nhds_pointwise_iff {g : Perm X} {U : Set (Perm X)} :
    U ∈ @nhds _ (pointwiseTopology X) g ↔ ∃ F : Finset X, agreeSet g F ⊆ U := by
  let := pointwiseTopology X
  constructor
  · intro hU
    obtain ⟨V, hVU, hV, hgV⟩ := mem_nhds_iff.1 hU
    suffices h : ∀ V : Set (Perm X), GenerateOpen {U | ∃ x y : X, U = {g | g x = y}} V →
        ∀ g ∈ V, ∃ F : Finset X, agreeSet g F ⊆ V by
      obtain ⟨F, hF⟩ := h V hV g hgV
      exact ⟨F, hF.trans hVU⟩
    intro V hV
    induction hV with
    | basic s hs =>
      obtain ⟨x, y, rfl⟩ := hs
      intro g hg
      refine ⟨{x}, fun q hq => ?_⟩
      have := hq x (Finset.mem_singleton_self x)
      simp only [mem_ofPred_eq] at hg ⊢
      rw [this, hg]
    | univ => exact fun g _ => ⟨∅, subset_univ _⟩
    | inter s t _ _ ihs iht =>
      intro g hg
      obtain ⟨F₁, h₁⟩ := ihs g hg.1
      obtain ⟨F₂, h₂⟩ := iht g hg.2
      classical
      refine ⟨F₁ ∪ F₂, fun q hq => ⟨h₁ fun x hx => hq x (Finset.mem_union_left _ hx),
        h₂ fun x hx => hq x (Finset.mem_union_right _ hx)⟩⟩
    | sUnion S _ ih =>
      intro g hg
      obtain ⟨s, hs, hgs⟩ := hg
      obtain ⟨F, hF⟩ := ih s hs g hgs
      exact ⟨F, hF.trans (subset_sUnion_of_mem hs)⟩
  · rintro ⟨F, hF⟩
    exact Filter.mem_of_superset ((isOpen_agreeSet g F).mem_nhds (self_mem_agreeSet g F)) hF

/-- Closures in the pointwise topology. -/
theorem mem_closure_pointwise_iff {q : Perm X} {A : Set (Perm X)} :
    q ∈ @closure _ (pointwiseTopology X) A ↔ ∀ F : Finset X, ∃ a ∈ A, ∀ x ∈ F, a x = q x := by
  let := pointwiseTopology X
  rw [mem_closure_iff_nhds]
  constructor
  · intro h F
    obtain ⟨a, haF, haA⟩ := h _ (mem_nhds_pointwise_iff.2 ⟨F, subset_rfl⟩)
    exact ⟨a, haA, haF⟩
  · intro h U hU
    obtain ⟨F, hF⟩ := mem_nhds_pointwise_iff.1 hU
    obtain ⟨a, haA, ha⟩ := h F
    exact ⟨a, hF ha, haA⟩

section Normal

section Decidable

variable [DecidableEq X]

/-- The permutation identity behind the three-cycle extraction. -/
theorem swap_mul_swap_mul_conj {a b c d e : X} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hae : a ≠ e) (hbc : b ≠ c) (hbd : b ≠ d) (hbe : b ≠ e) (hcd : c ≠ d) (hce : c ≠ e)
    (hde : d ≠ e) :
    swap b d * swap a c * (swap c e * (swap b d * swap a c) * swap c e) = swap a c * swap a e := by
  have := hab.symm; have := hac.symm; have := had.symm; have := hae.symm; have := hbc.symm
  have := hbd.symm; have := hbe.symm; have := hcd.symm; have := hce.symm; have := hde.symm
  ext x
  simp only [Perm.coe_mul, Function.comp_apply]
  by_cases h1 : x = a
  · subst h1; simp [swap_apply_def, *]
  by_cases h2 : x = b
  · subst h2; simp [swap_apply_def, *]
  by_cases h3 : x = c
  · subst h3; simp [swap_apply_def, *]
  by_cases h4 : x = d
  · subst h4; simp [swap_apply_def, *]
  by_cases h5 : x = e
  · subst h5; simp [swap_apply_def, *]
  simp [swap_apply_of_ne_of_ne, *]

variable [Infinite X]

/-- A normal subgroup `N ≠ ⊥` of `Equiv.Perm X`, for an infinite `X`, contains a three-cycle
`swap a b * swap a c`. -/
theorem exists_swap_mul_swap_mem {N : Subgroup (Perm X)} [hN : N.Normal] (hne : N ≠ ⊥) :
    ∃ a b c : X, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ swap a b * swap a c ∈ N := by
  obtain ⟨⟨h, hhN⟩, hh1⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 hne
  have hh1' : h ≠ 1 := fun h' => hh1 (Subtype.ext h')
  obtain ⟨a, ha⟩ : ∃ a, h a ≠ a := by
    by_contra! H
    exact hh1' (Equiv.ext H)
  obtain ⟨c, hc⟩ := Infinite.exists_notMem_finset ({a, h a, h⁻¹ a} : Finset X)
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hc
  obtain ⟨hca, hcb, hcb'⟩ := hc
  have hk : swap (h a) (h c) * swap a c ∈ N := by
    rw [swap_apply_apply]
    have := hN.conj_mem _ (N.inv_mem hhN) (swap a c)
    rw [swap_inv] at this
    have := N.mul_mem hhN this
    simpa only [mul_assoc] using this
  have hca' : h c ≠ a := fun e => hcb' (by rw [← e]; simp only [coe_inv, symm_apply_apply])
  have hcb'' : h c ≠ h a := fun e => hca (h.injective e)
  by_cases hfix : h c = c
  · rw [hfix] at hk
    refine ⟨c, h a, a, hcb, hca, ha, ?_⟩
    rwa [swap_comm c, swap_comm c]
  · obtain ⟨e, he⟩ := Infinite.exists_notMem_finset ({a, h a, c, h c} : Finset X)
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at he
    obtain ⟨hea, heb, hec, hed⟩ := he
    have hk' := hN.conj_mem _ hk (swap c e)
    rw [swap_inv] at hk'
    have := N.mul_mem hk hk'
    rw [swap_mul_swap_mul_conj (Ne.symm ha) (Ne.symm hca) (Ne.symm hca') (Ne.symm hea)
      (fun e => hcb e.symm) hcb''.symm (Ne.symm heb) (Ne.symm hfix) (Ne.symm hec)
      (Ne.symm hed)] at this
    exact ⟨a, c, e, Ne.symm hca, Ne.symm hea, Ne.symm hec, this⟩

end Decidable

variable [Infinite X]

/-- A normal subgroup `N ≠ ⊥` of `Equiv.Perm X`, for an infinite `X`, meets every basic open set
of the pointwise topology. -/
theorem exists_mem_agreeSet {N : Subgroup (Perm X)} [hN : N.Normal] (hne : N ≠ ⊥) (p : Perm X)
    (F : Finset X) : ∃ n ∈ N, n ∈ agreeSet p F := by
  classical
  obtain ⟨a, b, c, hab, hac, hbc, habc⟩ := exists_swap_mul_swap_mem hne
  obtain ⟨e₁, he₁⟩ := Infinite.exists_notMem_finset (F ∪ F.image p)
  obtain ⟨e₂, he₂⟩ := Infinite.exists_notMem_finset (F ∪ F.image p ∪ {e₁})
  let S : Finset X := F ∪ F.image p ∪ {a, b, c, e₁, e₂}
  have hSF : ∀ x ∈ F, x ∈ S := fun x hx => by simp [S, hx]
  have hSp : ∀ x ∈ F, p x ∈ S := fun x hx => by simp [S, Finset.mem_image_of_mem p hx]
  have hS : ∀ x ∈ ({a, b, c, e₁, e₂} : Finset X), x ∈ S := fun x hx =>
    Finset.mem_union_right _ hx
  let H : Subgroup (Perm S) := N.comap (ofSubtype : Perm S →* Perm X)
  have hHn : H.Normal := hN.comap _
  let a' : S := ⟨a, hS a (by simp only [Finset.mem_insert, Finset.mem_singleton, true_or])⟩
  let b' : S := ⟨b, hS b (by simp only [Finset.mem_insert, Finset.mem_singleton, true_or, or_true])⟩
  let c' : S := ⟨c, hS c (by simp only [Finset.mem_insert, Finset.mem_singleton, true_or, or_true])⟩
  have h3 : (swap a' b' * swap a' c').IsThreeCycle :=
    isThreeCycle_swap_mul_swap_same (fun e => hab (congrArg Subtype.val e))
      (fun e => hac (congrArg Subtype.val e)) (fun e => hbc (congrArg Subtype.val e))
  have h3H : swap a' b' * swap a' c' ∈ H := by
    change ofSubtype (swap a' b' * swap a' c') ∈ N
    rwa [map_mul, ofSubtype_swap_eq, ofSubtype_swap_eq]
  have hAlt : alternatingGroup S ≤ H := by
    rw [← closure_three_cycles_eq_alternating, Subgroup.closure_le]
    intro σ hσ
    obtain ⟨g, rfl⟩ := isConj_iff.1
      (isConj_iff_cycleType_eq.2 (h3.cycleType.trans (hσ : σ.IsThreeCycle).cycleType.symm))
    exact hHn.conj_mem _ h3H g
  -- the restriction of `p` to `F`, as a bijection onto `p '' F` inside `S`
  let e : {s : S // (s : X) ∈ F} ≃ {s : S // (s : X) ∈ F.image p} :=
    Equiv.ofBijective
      (fun s => ⟨⟨p s.val, hSp _ s.property⟩, Finset.mem_image_of_mem p s.property⟩) (by
      constructor
      · intro s t hst
        exact Subtype.ext (Subtype.ext (p.injective (congrArg (fun u => (u.val : X)) hst)))
      · rintro ⟨⟨y, hyS⟩, hy⟩
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hy
        exact ⟨⟨⟨x, hSF x hx⟩, hx⟩, rfl⟩)
  let ψ₀ : Perm S := e.extendSubtype
  have hψ₀ : ∀ s : S, (s : X) ∈ F → ((ψ₀ s : S) : X) = p s := fun s hs => by
    simp only [ψ₀, extendSubtype_apply_of_mem e s hs]
    rfl
  let e₁' : S := ⟨e₁, hS e₁ (by simp)⟩
  let e₂' : S := ⟨e₂, hS e₂ (by simp only [Finset.mem_insert, Finset.mem_singleton, or_true])⟩
  have he₁₂ : e₁' ≠ e₂' := fun h => he₂ (by simp [show e₂ = e₁ from (congrArg Subtype.val h).symm])
  have hfix : ∀ s : S, (s : X) ∈ F → swap e₁' e₂' (ψ₀ s) = ψ₀ s := by
    intro s hs
    refine swap_apply_of_ne_of_ne ?_ ?_
    · intro h
      apply he₁
      rw [show e₁ = ((ψ₀ s : S) : X) from congrArg Subtype.val h.symm, hψ₀ s hs]
      exact Finset.mem_union_right _ (Finset.mem_image_of_mem p hs)
    · intro h
      apply he₂
      rw [show e₂ = ((ψ₀ s : S) : X) from congrArg Subtype.val h.symm, hψ₀ s hs]
      exact Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_image_of_mem p hs))
  obtain ⟨ψ, hψA, hψ⟩ : ∃ ψ : Perm S, ψ ∈ alternatingGroup S ∧
      ∀ s : S, (s : X) ∈ F → ((ψ s : S) : X) = p s := by
    rcases Int.units_eq_one_or (sign ψ₀) with h | h
    · exact ⟨ψ₀, mem_alternatingGroup.2 h, hψ₀⟩
    · refine ⟨swap e₁' e₂' * ψ₀, mem_alternatingGroup.2 ?_, fun s hs => ?_⟩
      · rw [Perm.sign_mul, sign_swap he₁₂, h]
        rfl
      · rw [Perm.coe_mul, Function.comp_apply, hfix s hs, hψ₀ s hs]
  refine ⟨ofSubtype ψ, hAlt hψA, fun x hx => ?_⟩
  rw [ofSubtype_apply_of_mem ψ (hSF x hx)]
  exact hψ ⟨x, hSF x hx⟩ hx

/-- For an infinite `X`, a closed normal subgroup of `Equiv.Perm X` (pointwise topology) is
`⊥` or `⊤`. -/
theorem normal_eq_bot_or_eq_top {N : Subgroup (Perm X)} [N.Normal]
    (hN : IsClosed[pointwiseTopology X] (N : Set (Perm X))) : N = ⊥ ∨ N = ⊤ := by
  let := pointwiseTopology X
  by_cases hne : N = ⊥
  · exact Or.inl hne
  refine Or.inr (eq_top_iff.2 fun p _ => ?_)
  rw [← SetLike.mem_coe, ← hN.closure_eq, mem_closure_pointwise_iff]
  intro F
  exact exists_mem_agreeSet hne p F

end Normal

end TopologyByExample.OpenProblems.Solutions.TbeOp2435

end

end _Consolidated_006

-- Source: TbeOp2849/BackForth.lean
section _Consolidated_007

/-!
# Back and forth for submeasures with the extension property

A finite partial bijection `P ⊆ ℕ × ℕ` is *good* for two submeasures `μ` and `ν` if it carries
`μ` to `ν`: `μ (fst '' s) = ν (snd '' s)` for every `s ⊆ P`. If `ν` has the one-point extension
property, every good `P` extends to a good partial bijection whose domain contains any given
point (the forth step). For a single submeasure with the extension property the back step is the
forth step for the inverse relation, and alternating the two steps turns any good `P` into a
permutation of `ℕ` preserving the submeasure and extending `P`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2849

/-- `μ` is a submeasure on all finite subsets of `ℕ`. -/
def IsSubmeasure (μ : Finset ℕ → ℕ) : Prop :=
  μ ∅ = 0 ∧ (∀ A B, A ⊆ B → μ A ≤ μ B) ∧ (∀ A B, μ (A ∪ B) ≤ μ A + μ B)

/-- `ν` has the one-point extension property. -/
def HasExtension (ν : Finset ℕ → ℕ) : Prop :=
  ∀ a w, ExtOK ν a w → ∃ l ∉ a, ∀ B ⊆ a, ν (insert l B) = w B

theorem isSubmeasure_univSubmeasure : IsSubmeasure univSubmeasure :=
  ⟨univSubmeasure_empty, fun _ _ h => univSubmeasure_mono h, univSubmeasure_union⟩

theorem hasExtension_univSubmeasure : HasExtension univSubmeasure :=
  univSubmeasure_extension

/-- A finite partial bijection carrying `μ` to `ν`. -/
def Good (μ ν : Finset ℕ → ℕ) (P : Finset (ℕ × ℕ)) : Prop :=
  Set.InjOn Prod.fst (P : Set (ℕ × ℕ)) ∧ Set.InjOn Prod.snd (P : Set (ℕ × ℕ)) ∧
    ∀ s ⊆ P, μ (s.image Prod.fst) = ν (s.image Prod.snd)

/-- The points related by `P` to points of `C`. -/
def pull (P : Finset (ℕ × ℕ)) (C : Finset ℕ) : Finset ℕ :=
  (P.filter fun q => q.2 ∈ C).image Prod.fst

lemma pull_isSubmeasureOn {μ : Finset ℕ → ℕ} (hμ : IsSubmeasure μ) (P : Finset (ℕ × ℕ))
    (S : Finset ℕ) : IsSubmeasureOn S fun C => μ (pull P C) := by
  refine ⟨by simpa [pull] using hμ.1, fun A B hAB _ => hμ.2.1 _ _ ?_, fun A B _ _ => ?_⟩
  · exact image_subset_image (monotone_filter_right _ fun _ _ h => hAB h)
  · have : pull P (A ∪ B) = pull P A ∪ pull P B := by
      simp only [pull, ← image_union, ← filter_or, mem_union]
    simp only [this]
    exact hμ.2.2 _ _

lemma image_snd_filter {P s : Finset (ℕ × ℕ)} (hP : Set.InjOn Prod.snd (P : Set (ℕ × ℕ)))
    (hs : s ⊆ P) : P.filter (fun q => q.2 ∈ s.image Prod.snd) = s := by
  ext q
  simp only [mem_filter, mem_image]
  constructor
  · rintro ⟨hq, r, hr, he⟩
    rwa [hP (coe_subset.2 hs hr) hq he] at hr
  · exact fun hq => ⟨hs hq, q, hq, rfl⟩

lemma good_value {μ ν : Finset ℕ → ℕ} {P : Finset (ℕ × ℕ)} (h : Good μ ν P) {C : Finset ℕ}
    (hC : C ⊆ P.image Prod.snd) : ν C = μ (pull P C) := by
  have hs : (P.filter fun q => q.2 ∈ C) ⊆ P := filter_subset _ _
  rw [pull, h.2.2 _ hs]
  congr 1
  ext y
  simp only [mem_image, mem_filter]
  constructor
  · intro hy
    obtain ⟨q, hq, rfl⟩ := mem_image.1 (hC hy)
    exact ⟨q, ⟨hq, hy⟩, rfl⟩
  · rintro ⟨q, ⟨-, hq⟩, rfl⟩
    exact hq

/-- The forth step. -/
theorem good_forth {μ ν : Finset ℕ → ℕ} (hμ : IsSubmeasure μ) (hν : HasExtension ν)
    {P : Finset (ℕ × ℕ)} (h : Good μ ν P) {x : ℕ} (hx : x ∉ P.image Prod.fst) :
    ∃ y, Good μ ν (insert (x, y) P) := by
  set a := P.image Prod.snd
  set w : Finset ℕ → ℕ := fun B => μ (insert x (pull P B))
  have hext : ExtOK ν a w := by
    intro z hz
    refine (pull_isSubmeasureOn hμ (insert (x, z) P) _).congr fun C hC => ?_
    have hfree : ∀ q ∈ P, q.2 ≠ z := fun q hq he => hz (mem_image.2 ⟨q, hq, he⟩)
    simp only [extendBy]
    split_ifs with hzC
    · have h1 : pull (insert (x, z) P) C = insert x (pull P C) := by
        simp only [pull, filter_insert, hzC, ↓reduceIte, image_insert]
      have h2 : pull P C = pull P (C.erase z) := by
        simp only [pull]
        congr 1
        refine filter_congr fun q hq => ?_
        simp only [mem_erase, ne_eq, hfree q hq, not_false_eq_true, true_and]
      rw [h1, h2]
    · have h1 : pull (insert (x, z) P) C = pull P C := by
        simp only [pull, filter_insert, hzC, ↓reduceIte]
      rw [h1]
      refine (good_value h fun c hc => ?_).symm
      rcases mem_insert.1 (hC hc) with h' | h'
      · exact absurd (h' ▸ hc) hzC
      · exact h'
  obtain ⟨l, hl, hlw⟩ := hν a w hext
  refine ⟨l, ?_, ?_, fun s hs => ?_⟩
  · rw [coe_insert, Set.injOn_insert (fun hm => hx (mem_image.2 ⟨_, hm, rfl⟩))]
    refine ⟨h.1, fun hm => hx ?_⟩
    obtain ⟨q, hq, he⟩ := hm
    exact mem_image.2 ⟨q, hq, he⟩
  · rw [coe_insert, Set.injOn_insert (fun hm => hx (mem_image.2 ⟨_, hm, rfl⟩))]
    refine ⟨h.2.1, fun hm => hl ?_⟩
    obtain ⟨q, hq, he⟩ := hm
    exact mem_image.2 ⟨q, hq, he⟩
  · by_cases hxl : (x, l) ∈ s
    · set s' := s.erase (x, l)
      have hs' : s' ⊆ P := fun q hq => by
        obtain ⟨hne, hqs⟩ := mem_erase.1 hq
        rcases mem_insert.1 (hs hqs) with h' | h'
        · exact absurd h' hne
        · exact h'
      have hss : s = insert (x, l) s' := (insert_erase hxl).symm
      have hB : s'.image Prod.snd ⊆ a := image_subset_image hs'
      rw [hss, image_insert, image_insert, hlw _ hB]
      simp only [w, pull, image_snd_filter h.2.1 hs']
    · exact h.2.2 s ((subset_insert_iff_of_notMem hxl).1 hs)

lemma good_swap {μ ν : Finset ℕ → ℕ} {P : Finset (ℕ × ℕ)} (h : Good μ ν P) :
    Good ν μ (P.image Prod.swap) := by
  refine ⟨?_, ?_, fun s hs => ?_⟩
  · rintro _ hp _ hq he
    simp only [coe_image, Set.mem_image, mem_coe] at hp hq
    obtain ⟨p, hp, rfl⟩ := hp
    obtain ⟨q, hq, rfl⟩ := hq
    rw [h.2.1 hp hq he]
  · rintro _ hp _ hq he
    simp only [coe_image, Set.mem_image, mem_coe] at hp hq
    obtain ⟨p, hp, rfl⟩ := hp
    obtain ⟨q, hq, rfl⟩ := hq
    rw [h.1 hp hq he]
  · have hs' : s.image Prod.swap ⊆ P := by
      intro q hq
      obtain ⟨r, hr, rfl⟩ := mem_image.1 hq
      obtain ⟨p, hp, rfl⟩ := mem_image.1 (hs hr)
      simpa only [Prod.swap_swap] using hp
    have := h.2.2 _ hs'
    simp only [image_image] at this
    exact this.symm

/-- One back-and-forth step: put `k` into both the domain and the range. -/
theorem good_step {ρ : Finset ℕ → ℕ} (hρ : IsSubmeasure ρ) (hE : HasExtension ρ)
    {P : Finset (ℕ × ℕ)} (h : Good ρ ρ P) (k : ℕ) :
    ∃ Q, Good ρ ρ Q ∧ P ⊆ Q ∧ k ∈ Q.image Prod.fst ∧ k ∈ Q.image Prod.snd := by
  have forth : ∀ P, Good ρ ρ P → ∃ Q, Good ρ ρ Q ∧ P ⊆ Q ∧ k ∈ Q.image Prod.fst := by
    intro P h
    by_cases hk : k ∈ P.image Prod.fst
    · exact ⟨P, h, subset_rfl, hk⟩
    · obtain ⟨y, hy⟩ := good_forth hρ hE h hk
      exact ⟨_, hy, subset_insert _ _, mem_image.2 ⟨(k, y), mem_insert_self _ _, rfl⟩⟩
  obtain ⟨Q, hQ, hPQ, hkQ⟩ := forth P h
  obtain ⟨R, hR, hQR, hkR⟩ := forth _ (good_swap hQ)
  refine ⟨R.image Prod.swap, good_swap hR, ?_, ?_, ?_⟩
  · refine hPQ.trans ?_
    intro q hq
    exact mem_image.2 ⟨q.swap, hQR (mem_image.2 ⟨q, hq, rfl⟩), Prod.swap_swap q⟩
  · obtain ⟨q, hq, he⟩ := mem_image.1 hkQ
    refine mem_image.2 ⟨q, ?_, he⟩
    exact mem_image.2 ⟨q.swap, hQR (mem_image.2 ⟨q, hq, rfl⟩), Prod.swap_swap q⟩
  · obtain ⟨q, hq, he⟩ := mem_image.1 hkR
    exact mem_image.2 ⟨q.swap, mem_image.2 ⟨q, hq, rfl⟩, he⟩

/-- A submeasure with the extension property is ultrahomogeneous: every good finite partial
bijection extends to a permutation of `ℕ` preserving the submeasure. -/
theorem exists_perm_of_good {ρ : Finset ℕ → ℕ} (hρ : IsSubmeasure ρ) (hE : HasExtension ρ)
    {P₀ : Finset (ℕ × ℕ)} (h₀ : Good ρ ρ P₀) :
    ∃ σ : Equiv.Perm ℕ, (∀ F : Finset ℕ, ρ (F.image σ) = ρ F) ∧ ∀ q ∈ P₀, σ q.1 = q.2 := by
  classical
  let next : {P // Good ρ ρ P} → ℕ → {P // Good ρ ρ P} := fun P k =>
    ⟨Classical.choose (good_step hρ hE P.property k),
      (Classical.choose_spec (good_step hρ hE P.property k)).1⟩
  have hnext : ∀ P k, P.val ⊆ (next P k).val ∧ k ∈ (next P k).val.image Prod.fst ∧
      k ∈ (next P k).val.image Prod.snd := fun P k =>
    (Classical.choose_spec (good_step hρ hE P.property k)).2
  obtain ⟨seq, hseq0, hseq⟩ : ∃ seq : ℕ → {P // Good ρ ρ P}, (seq 0).val = P₀ ∧
      ∀ k, seq (k + 1) = next (seq k) k :=
    ⟨fun n => Nat.rec ⟨P₀, h₀⟩ (fun k P => next P k) n, rfl, fun _ => rfl⟩
  clear_value next
  have hmono : Monotone fun k => (seq k).val := by
    refine monotone_nat_of_le_succ fun k => ?_
    simp only [hseq]
    exact (hnext _ k).1
  have hdom : ∀ x, ∃ y, (x, y) ∈ (seq (x + 1)).val := fun x => by
    obtain ⟨q, hq, rfl⟩ := mem_image.1 (hseq x ▸ (hnext (seq x) x).2.1)
    exact ⟨q.2, hq⟩
  have hran : ∀ y, ∃ x, (x, y) ∈ (seq (y + 1)).val := fun y => by
    obtain ⟨q, hq, rfl⟩ := mem_image.1 (hseq y ▸ (hnext (seq y) y).2.2)
    exact ⟨q.1, hq⟩
  have hfun : ∀ {x y y' k m : ℕ}, (x, y) ∈ (seq k).val → (x, y') ∈ (seq m).val → y = y' := by
    intro x y y' k m h1 h2
    have := (seq (max k m)).property.1 (mem_coe.2 (hmono (le_max_left k m) h1))
      (mem_coe.2 (hmono (le_max_right k m) h2)) rfl
    exact congrArg Prod.snd this
  have hinj : ∀ {x x' y k m : ℕ}, (x, y) ∈ (seq k).val → (x', y) ∈ (seq m).val → x = x' := by
    intro x x' y k m h1 h2
    have := (seq (max k m)).property.2.1 (mem_coe.2 (hmono (le_max_left k m) h1))
      (mem_coe.2 (hmono (le_max_right k m) h2)) rfl
    exact congrArg Prod.fst this
  choose f hf using hdom
  choose g hg using hran
  have hleft : ∀ x, g (f x) = x := fun x => hinj (hg (f x)) (hf x)
  have hright : ∀ y, f (g y) = y := fun y => hfun (hf (g y)) (hg y)
  let σ : Equiv.Perm ℕ := ⟨f, g, hleft, hright⟩
  refine ⟨σ, fun F => ?_, fun q hq => ?_⟩
  · set s := F.image fun x => (x, f x)
    have hs : s ⊆ (seq (F.sup id + 1)).val := by
      intro q hq
      obtain ⟨x, hx, rfl⟩ := mem_image.1 hq
      exact hmono (Nat.succ_le_succ (le_sup (f := id) hx)) (hf x)
    have := (seq (F.sup id + 1)).property.2.2 s hs
    simp only [s, image_image] at this
    simp only [Function.comp_def, image_id'] at this
    exact this.symm
  · change f q.1 = q.2
    exact hfun (hf q.1) (show (q.1, q.2) ∈ (seq 0).val from hseq0 ▸ hq)

end TopologyByExample.OpenProblems.Solutions.TbeOp2849

end

end _Consolidated_007

-- Source: TbeOp4200/Cardinals.lean
section _Consolidated_008

/-!
# Cardinal arithmetic for TBE-OP-4200

For `κ = #(K R)`, the cardinal of the disjoint union of the iterated power-set tower above
`R ⊕ ℕ`, we prove `ℵ₀ ≤ κ`, `#R < κ` and `κ ^ ℵ₀ = 2 ^ κ` (`mk_seq_eq`); by König's theorem
`#R` is below the cofinality of `κ ^ ℵ₀` (`mk_lt_cof`), and the family indexing `fam` has at
most `κ ^ ℵ₀` members (`mk_index_le`).

We also prove a Bernstein-type partition (`exists_partition`): given at most `#X` subsets of an
infinite type `X`, there is a map `Z : X → ℤ` each of whose fibres meets every one of the given
sets of full cardinality in a set of full cardinality. This follows Lemma 1 of H. Brandenburg and
A. Mysior, *For every Hausdorff space Y there exists a non-trivial Moore space on which all
continuous functions into Y are constant*, Pacific J. Math. 111 (1984) 1–8, and is proved here
through an injective choice of representatives. The choice of `κ` as the cardinal of the union of
an iterated power-set tower is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.BrandenburgMysior

variable (R : Type)

/-- The cardinal of `K R` is infinite. -/
theorem aleph0_le_mk_K : ℵ₀ ≤ #(K R) := by
  have h : Function.Injective fun n : ℕ => (⟨0, Sum.inr n⟩ : K R) := by
    intro a b hab
    exact Sum.inr_injective (eq_of_heq (Sigma.mk.inj (hab : (⟨0, Sum.inr a⟩ : Σ n, Tower R n) =
      ⟨0, Sum.inr b⟩)).2)
  calc ℵ₀ = #ℕ := mk_nat.symm
    _ ≤ #(K R) := mk_le_of_injective h

/-- The cardinal of `R` is below that of `K R`. -/
theorem mk_lt_mk_K : #R < #(K R) := by
  have h1 : #R ≤ #(Tower R 0) := mk_le_of_injective (f := fun r : R => (Sum.inl r : R ⊕ ℕ))
    Sum.inl_injective
  have h2 : #(Set (Tower R 0)) ≤ #(K R) :=
    mk_le_of_injective (f := fun s : Set (Tower R 0) => (⟨1, s⟩ : K R)) (by
      intro a b hab
      exact eq_of_heq (Sigma.mk.inj (hab : (⟨1, a⟩ : Σ n, Tower R n) = ⟨1, b⟩)).2)
  calc #R ≤ #(Tower R 0) := h1
    _ < 2 ^ #(Tower R 0) := cantor _
    _ = #(Set (Tower R 0)) := mk_set.symm
    _ ≤ #(K R) := h2

/-- The slices of a set of `K R`, one at each level, read as a sequence in `K R`. -/
def slices (A : Set (K R)) : ℕ → K R := fun j => ⟨j + 1, {t : Tower R j | ⟨j, t⟩ ∈ A}⟩

/-- A set of `K R` is determined by its slices. -/
theorem slices_injective : Function.Injective (slices R) := by
  intro A B hAB
  ext ⟨j, t⟩
  have h0 : (⟨j + 1, {t : Tower R j | ⟨j, t⟩ ∈ A}⟩ : Σ n, Tower R n) =
      ⟨j + 1, {t : Tower R j | ⟨j, t⟩ ∈ B}⟩ := congrFun hAB j
  have h : ({t : Tower R j | ⟨j, t⟩ ∈ A} : Set (Tower R j)) = {t | ⟨j, t⟩ ∈ B} :=
    eq_of_heq (Sigma.mk.inj h0).2
  exact Set.ext_iff.mp h t

/-- κ^ℵ₀ = 2^κ for κ = #(K R). -/
theorem mk_seq_eq : #(ℕ → K R) = 2 ^ #(K R) := by
  apply le_antisymm
  · rw [← power_def]
    calc #(K R) ^ #ℕ ≤ (2 ^ #(K R)) ^ ℵ₀ := by
          rw [mk_nat]; exact power_le_power_right (cantor _).le
      _ = 2 ^ #(K R) := by rw [← power_mul, mul_aleph0_eq (aleph0_le_mk_K R)]
  · rw [← mk_set]
    exact mk_le_of_injective (slices_injective R)

/-- The type of sequences in `K R` is infinite. -/
theorem aleph0_le_mk_seq : ℵ₀ ≤ #(ℕ → K R) := by
  rw [mk_seq_eq]
  exact (aleph0_le_mk_K R).trans (cantor _).le

/-- König: the target is below the cofinality. -/
theorem mk_lt_cof : #R < (#(ℕ → K R)).ord.cof := by
  rw [mk_seq_eq]
  exact (mk_lt_mk_K R).trans (lt_cof_ord_power (aleph0_le_mk_K R) one_lt_two)

/-- The index family of `fam` is not too large. -/
theorem mk_index_le : #(R → ℕ → Set (List (K R))) ≤ #(ℕ → K R) := by
  have hK := aleph0_le_mk_K R
  have : Infinite (K R) := infinite_iff.mpr hK
  rw [mk_seq_eq, ← power_def, ← power_def, mk_set, mk_list_eq_mk, mk_nat, ← power_mul,
    ← power_mul]
  apply power_le_power_left two_ne_zero
  calc #(K R) * (ℵ₀ * #R) ≤ #(K R) * #(K R) := by
        rw [← mul_assoc, mul_aleph0_eq hK]; exact mul_le_mul' le_rfl (mk_lt_mk_K R).le
    _ = #(K R) := mul_eq_self hK

/-- Lemma 1 (Bernstein-type partition). -/
theorem exists_partition {X I : Type} (hX : ℵ₀ ≤ #X) (G : I → Set X) (hI : #I ≤ #X) :
    ∃ Z : X → ℤ, ∀ i, #(G i) = #X → ∀ l : ℤ, #(↥(G i ∩ Z ⁻¹' {l})) = #X := by
  classical
  let J := {i // #(G i) = #X} × X × ℤ
  have hJ : #J ≤ #(NovakRecursion.Index #X) := by
    rw [mk_ord_toType]
    simp only [J, mk_prod, lift_id, mk_int]
    calc #{i // #(G i) = #X} * (#X * ℵ₀) ≤ #X * (#X * #X) :=
          mul_le_mul' (mk_subtype_le _ |>.trans hI) (mul_le_mul' le_rfl hX)
      _ = #X := by rw [mul_eq_self hX, mul_eq_self hX]
  obtain ⟨e⟩ := (le_def _ _).1 hJ
  let C : NovakRecursion.Index #X → Set X := fun a =>
    if hh : ∃ j, e j = a then G hh.choose.1.val else univ
  have hCe : ∀ j, C (e j) = G j.1.val := by
    intro j
    have hh : ∃ j', e j' = e j := ⟨j, rfl⟩
    simp only [C]
    rw [dite_eq_left_of_eq_true (eq_true hh)]
    exact congrArg (fun j' : J => G j'.1.val) (e.injective hh.choose_spec)
  have hC : ∀ a, #X ≤ #(C a) := by
    intro a
    by_cases hh : ∃ j, e j = a
    · obtain ⟨j, rfl⟩ := hh
      rw [hCe]
      exact j.1.property.ge
    · simp only [C]
      split_ifs
      rw [mk_univ]
  let h : J → X := fun j => NovakRecursion.points #X hX id C hC (e j)
  have hinj : Function.Injective h :=
    (NovakRecursion.points_injective #X hX id C hC).comp e.injective
  have hmem : ∀ j, h j ∈ G j.1.val := by
    intro j
    rw [← hCe]
    exact (NovakRecursion.points_spec #X hX id C hC (e j)).1
  let Z : X → ℤ := fun x => if hx : ∃ j, h j = x then hx.choose.2.2 else 0
  have hZ : ∀ j, Z (h j) = j.2.2 := by
    intro j
    have hx : ∃ j', h j' = h j := ⟨j, rfl⟩
    simp only [Z]
    rw [dite_eq_left_of_eq_true (eq_true hx)]
    exact congrArg (fun j' : J => j'.2.2) (hinj hx.choose_spec)
  refine ⟨Z, fun i hi l => le_antisymm (mk_set_le _) ?_⟩
  let φ : X → ↥(G i ∩ Z ⁻¹' {l}) := fun x =>
    ⟨h (⟨i, hi⟩, x, l), hmem (⟨i, hi⟩, x, l), by simp only [mem_preimage, hZ, mem_singleton_iff]⟩
  refine mk_le_of_injective (f := φ) ?_
  intro x y hxy
  have := hinj (a₁ := (⟨i, hi⟩, x, l)) (a₂ := (⟨i, hi⟩, y, l)) (congrArg Subtype.val hxy)
  exact congrArg (fun p : J => p.2.1) this

end TopologyByExample.BrandenburgMysior

end

end _Consolidated_008

-- Source: VaughanCharges/Compact.lean
section _Consolidated_009

/-!
# First countability and ω-boundedness of the Vaughan charges

At a charge supported by a cut, convergence on the countably many clopens
inside that cut controls convergence on every clopen. For any countable
family of supported charges, the supporting ranks are bounded by one
countable ordinal, so the entire family has compact closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.VaughanCharges

/-- Ambient clopen sets contained in the specified cut. -/
abbrev CutClopens (α : OmegaOne) := {A : Clopens VaughanSpace // A ≤ cut α}

private theorem countable_cutClopens (α : OmegaOne) : Countable (CutClopens α) := by
  let C : Set VaughanSpace := cut α
  let : Countable C := (VaughanSpace.countable_setOf_rank_le α).to_subtype
  let : CompactSpace C := isCompact_iff_compactSpace.mp (isCompact_cut α)
  let : Countable (Clopens C) := Clopens.countable_iff_secondCountable.mpr inferInstance
  let t (A : CutClopens α) : Clopens C :=
    ⟨Subtype.val ⁻¹' (A.val : Set VaughanSpace), A.val.isClopen.preimage continuous_subtypeVal⟩
  refine (show Function.Injective t from ?_).countable
  intro A B h
  apply Subtype.ext
  apply SetLike.ext
  intro x
  constructor
  · intro hx
    have hxt : (⟨x, A.property hx⟩ : C) ∈ t A := hx
    exact (h ▸ hxt : (⟨x, A.property hx⟩ : C) ∈ t B)
  · intro hx
    have hxt : (⟨x, B.property hx⟩ : C) ∈ t B := hx
    exact (h.symm ▸ hxt : (⟨x, B.property hx⟩ : C) ∈ t A)

/-- The evaluation coordinates from clopens contained in a given cut. -/
def restrictCut (α : OmegaOne) (f : Space) (A : CutClopens α) : ℝ := f.val A.val

/-- The evaluations on a fixed collection of clopen sets are continuous. -/
theorem continuous_restrictCut (α : OmegaOne) : Continuous (restrictCut α) :=
  continuous_pi fun A ↦ (continuous_apply A.val).comp continuous_subtypeVal

private theorem nhds_eq_comap_restrictCut (f : Space) {α : OmegaOne}
    (hf : f.val (cut α) = 1) : 𝓝 f = comap (restrictCut α) (𝓝 (restrictCut α f)) := by
  apply le_antisymm ((continuous_restrictCut α).continuousAt.tendsto.le_comap)
  apply tendsto_id'.mp
  apply IsInducing.subtypeVal.tendsto_nhds_iff.mpr
  apply tendsto_pi_nhds.mpr
  intro A
  let l := comap (restrictCut α) (𝓝 (restrictCut α f))
  let A' : CutClopens α := ⟨A ⊓ cut α, inf_le_right⟩
  let C : CutClopens α := ⟨cut α, le_rfl⟩
  have hR : Tendsto (restrictCut α) l (𝓝 (restrictCut α f)) := tendsto_comap
  have hcoord (B : CutClopens α) :
      Tendsto (fun g : Space ↦ g.val B.val) l (𝓝 (f.val B.val)) := by
    change Tendsto ((fun r : CutClopens α → ℝ ↦ r B) ∘ restrictCut α) l
      (𝓝 (restrictCut α f B))
    exact (continuous_apply B).continuousAt.tendsto.comp hR
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  have he₁ := Metric.tendsto_nhds.mp (hcoord A') (ε / 2) (half_pos hε)
  have he₂ := Metric.tendsto_nhds.mp (hcoord C) (ε / 2) (half_pos hε)
  filter_upwards [he₁, he₂] with g hg₁ hg₂
  have hgL := (probability g).mono (show A ⊓ cut α ≤ A from inf_le_left)
  have hgU := (probability g).sub_inf_le A (cut α)
  have hfA := (probability f).eq_inf_of_mass_one A (cut α) hf
  change dist (g.val (A ⊓ cut α)) (f.val (A ⊓ cut α)) < ε / 2 at hg₁
  change dist (g.val (cut α)) (f.val (cut α)) < ε / 2 at hg₂
  change dist (g.val A) (f.val A) < ε
  rw [Real.dist_eq, abs_lt] at hg₁ hg₂ ⊢
  rw [hf] at hg₂
  exact ⟨by linarith [hg₁.1], by linarith [hg₁.2, hg₂.1]⟩

instance : FirstCountableTopology Space := by
  constructor
  intro f
  obtain ⟨α, hf⟩ := exists_cut_mass_one f
  let : Countable (CutClopens α) := countable_cutClopens α
  rw [nhds_eq_comap_restrictCut f hf]
  infer_instance

/-- Every countable family of charges lies in the face of one cut. -/
theorem exists_face_of_countable (S : Set Space) (hS : S.Countable) :
    ∃ α, ∀ f ∈ S, f.val ∈ Face α := by
  choose β hβ using exists_cut_mass_one
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hS.image β)
  exact ⟨α, fun f hf ↦ face_mono (hα (mem_image_of_mem β hf)) ⟨probability f, hβ f⟩⟩

/-- The closure of any countable set of charges is compact. -/
theorem omegaBounded (S : Set Space) (hS : S.Countable) : IsCompact (closure S) := by
  obtain ⟨α, hα⟩ := exists_face_of_countable S hS
  have hface : Face α ⊆ carrier := subset_iUnion Face α
  have hc : IsCompact ((Subtype.val : Space → Cube) ⁻¹' Face α) :=
    IsInducing.subtypeVal.isCompact_iff.mpr (by
      rw [image_preimage_eq_of_subset]
      · exact isCompact_face α
      · rw [Subtype.range_coe]
        exact hface)
  exact hc.of_isClosed_subset isClosed_closure <| closure_minimal hα <|
    (hc.isClosed : IsClosed ((Subtype.val : Space → Cube) ⁻¹' Face α))

instance : CountablyCompactSpace Space := countablyCompactSpace_of_omegaBounded omegaBounded

end TopologyByExample.VaughanCharges

end

end _Consolidated_009

-- Source: VaughanCharges/Dirac.lean
section _Consolidated_010

/-!
# The closed copy of Vaughan's space in its space of charges

A charge has full mass on a compact open initial segment. The neighbourhood defined
by positive mass on that segment meets the point masses only at points of that
segment. Compactness then makes the point-mass embedding a closed map.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.VaughanCharges

private def value (x : VaughanSpace) (A : Clopens VaughanSpace) : ℝ := by
  classical
  exact if x ∈ A then 1 else 0

private theorem value_mem (x : VaughanSpace) (A : Clopens VaughanSpace) (h : x ∈ A) :
    value x A = 1 := by classical simp only [value, h, ↓reduceIte]

private theorem value_notMem (x : VaughanSpace) (A : Clopens VaughanSpace) (h : x ∉ A) :
    value x A = 0 := by classical simp only [value, h, ↓reduceIte]

private theorem isProbability_value (x : VaughanSpace) : IsProbability (value x) := by
  classical
  refine ⟨fun A ↦ ?_, ?_, fun {A B} hAB ↦ ?_⟩
  · by_cases h : x ∈ A <;> simp [value, h]
  · exact value_mem _ _ (mem_univ _)
  · have h : ¬(x ∈ A ∧ x ∈ B) := by
      rintro ⟨ha, hb⟩
      have hi : x ∈ A ⊓ B := ⟨ha, hb⟩
      rw [hAB.eq_bot] at hi
      exact hi
    have hu : x ∈ A ⊔ B ↔ x ∈ A ∨ x ∈ B := Iff.rfl
    by_cases ha : x ∈ A <;> by_cases hb : x ∈ B <;> simp_all [value]

/-- The point mass records the clopen neighbourhoods of a Vaughan-space point. -/
def dirac (x : VaughanSpace) : Space :=
  ⟨value x, mem_iUnion.mpr ⟨VaughanSpace.rank x, isProbability_value x,
    value_mem _ _ (by simp only [mem_cut, Std.le_refl])⟩⟩

private theorem continuous_dirac : Continuous dirac := by
  classical
  apply Continuous.subtype_mk
  apply continuous_pi
  intro A
  change Continuous (fun x : VaughanSpace ↦ if x ∈ A then (1 : ℝ) else 0)
  exact A.isClopen.continuous_indicator (continuous_const (y := (1 : ℝ)))

private theorem dirac_injective : Function.Injective dirac := by
  classical
  intro x y h
  by_contra hn
  obtain ⟨U, hU, hx, hsub⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
    (show x ∈ ({y} : Set VaughanSpace)ᶜ from hn) isClosed_singleton.isOpen_compl
  let A : Clopens VaughanSpace := ⟨U, hU⟩
  have hy : y ∉ A := fun hy ↦ (hsub hy) rfl
  have he := congrArg (fun f : Space ↦ f.val A) h
  change value x A = value y A at he
  rw [value_mem _ _ hx, value_notMem _ _ hy] at he
  norm_num at he

private theorem isClosedMap_dirac : IsClosedMap dirac := by
  intro S hS
  apply closure_subset_iff_isClosed.mp
  intro f hf
  obtain ⟨a, ha⟩ := mem_iUnion.mp f.property
  have hmass : f.val (cut a) = 1 := ha.2
  let U : Set Space := {g | 0 < g.val (cut a)}
  have hU : IsOpen U := isOpen_lt continuous_const ((continuous_apply _).comp continuous_subtypeVal)
  have hfu : f ∈ U := by change 0 < f.val (cut a); rw [hmass]; norm_num
  let K : Set VaughanSpace := S ∩ cut a
  have hK : IsCompact K :=
    (VaughanSpace.isCompact_setOf_rank_le a).inter_left hS
  have hi : (dirac '' S) ∩ U ⊆ dirac '' K := by
    rintro g ⟨⟨x, hx, rfl⟩, hg⟩
    refine ⟨x, ⟨hx, ?_⟩, rfl⟩
    by_contra hn
    change 0 < value x (cut a) at hg
    rw [value_notMem _ _ hn] at hg
    exact lt_irrefl _ hg
  obtain ⟨x, hx, rfl⟩ := (closure_minimal hi (hK.image continuous_dirac).isClosed)
    (hU.closure_inter ⟨hf, hfu⟩)
  exact ⟨x, hx.1, rfl⟩

/-- The point masses form a closed copy of Vaughan's nonnormal space. -/
theorem isClosedEmbedding_dirac : IsClosedEmbedding dirac :=
  .of_continuous_injective_isClosedMap continuous_dirac dirac_injective isClosedMap_dirac

/-- The space of bounded-support charges on Vaughan's space is nonnormal. -/
theorem not_normal : ¬NormalSpace Space :=
  fun _ ↦ VaughanSpace.not_normalSpace isClosedEmbedding_dirac.normalSpace

end TopologyByExample.VaughanCharges

end

end _Consolidated_010
