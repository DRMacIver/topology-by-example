/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster, Lucas Wiman
-/
module

import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Data.Finsupp.Basic
import Mathlib.Data.Finsupp.Encodable
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.Tactic
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Resolved.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Theorems.Consolidated.TbeOp0201

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer033`

DAG-level domain-clustered bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: QuadraticPGroup.lean
section _Consolidated_001

/-!
# A regular Lindelöf P-space semitopological group with discontinuous doubling

This answers the semitopological case of Open Problem 4.4.4 in
Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), p. 254.

Let `V` be the direct sum of real-indexed copies of the integers, and put `G = V × ℤ`.
Label each point `(v,z)` by the integer `z + ∑ i, (v i)²`. A basic neighborhood fixes the
label and the values of the vector on any specified countable set of coordinates.
The resulting clopen neighborhoods separate points and are closed under countable
intersections at each point. For Lindelöfness, refine an open cover by choosing one such
neighborhood at each point. Enlarge a countable coordinate set in countably many stages
until it contains all the chosen coordinates of points supported on it. Restricting a
vector to this set and correcting the integer to keep its label places it in one of a
countable family of covering neighborhoods.

Translation by a fixed vector changes labels by an affine function of the coordinates in
its finite support, so each translation is continuous. Every neighborhood of zero contains
a point with vector equal to one in one fresh coordinate and integer component minus one.
Doubling this point changes its label from zero to two. Thus multiplication fails to be
jointly continuous. The paratopological case is treated separately in `TbeOp1125`.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

noncomputable section
open Topology TopologicalSpace Set Filter Function

namespace TopologyByExample.OpenProblems.Solutions.QuadraticPGroup

private abbrev V := ℝ →₀ ℤ
private abbrev G := V × ℤ

private def sq (v : V) : ℤ := v.sum fun _ n => n ^ 2
private def label (x : G) := x.2 + sq x.1

private theorem expand (u v : V) :
    sq (u + v) = sq u + sq v + 2 * (∑ i ∈ u.support, u i * v i) := by
  classical
  let t := u.support ∪ v.support
  have ht : (u + v).support ⊆ t := Finsupp.support_add
  have hdot : (∑ i ∈ u.support, u i * v i) = ∑ i ∈ t, u i * v i :=
    Finset.sum_subset Finset.subset_union_left (fun i _ hi => by
      simp [Finsupp.notMem_support_iff.mp hi])
  rw [hdot]
  unfold sq
  rw [(u + v).sum_of_support_subset ht _ (by simp),
    u.sum_of_support_subset (s := t) Finset.subset_union_left _ (by simp),
    v.sum_of_support_subset (s := t) Finset.subset_union_right _ (by simp)]
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  simp only [Finsupp.add_apply]
  ring

private def B (x : G) (S : Set ℝ) : Set G :=
  {y | label y = label x ∧ ∀ i ∈ S, y.1 i = x.1 i}

private theorem refl (x : G) (S : Set ℝ) : x ∈ B x S := ⟨rfl, fun _ _ => rfl⟩

private theorem anti {S T : Set ℝ} {x : G} (h : S ⊆ T) : B x T ⊆ B x S :=
  fun _ hy => ⟨hy.1, fun i hi => hy.2 i (h hi)⟩

private theorem trans {x y z : G} {S : Set ℝ} (hy : y ∈ B x S) (hz : z ∈ B y S) :
    z ∈ B x S := ⟨hz.1.trans hy.1, fun i hi => (hz.2 i hi).trans (hy.2 i hi)⟩

@[instance_reducible] private def topG : TopologicalSpace G where
  IsOpen U := ∀ x ∈ U, ∃ S : Set ℝ, S.Countable ∧ B x S ⊆ U
  isOpen_univ _ _ := ⟨∅, countable_empty, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨s, hs, h₁⟩ := hU x hx.1
    obtain ⟨t, ht, h₂⟩ := hV x hx.2
    exact ⟨s ∪ t, hs.union ht, subset_inter (fun y hy => h₁ (anti subset_union_left hy))
      (fun y hy => h₂ (anti subset_union_right hy))⟩
  isOpen_sUnion U hU x hx := by
    obtain ⟨u, hu, hx⟩ := hx
    obtain ⟨s, hs, h⟩ := hU u hu x hx
    exact ⟨s, hs, h.trans (subset_sUnion_of_mem hu)⟩

section
private local instance : TopologicalSpace G := topG

private theorem openB {x : G} {s : Set ℝ} (hs : s.Countable) : IsOpen (B x s) :=
  fun _ hy => ⟨s, hs, fun _ hz => trans hy hz⟩

private theorem nb (x : G) {u : Set G} : u ∈ 𝓝 x ↔ ∃ s : Set ℝ, s.Countable ∧ B x s ⊆ u := by
  constructor
  · intro hu
    obtain ⟨v, hvu, hvo, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨s, hs, h⟩ := hvo x hx
    exact ⟨s, hs, h.trans hvu⟩
  · rintro ⟨s, hs, h⟩
    exact mem_of_superset ((openB hs).mem_nhds (refl _ _)) h

private theorem closedB {x : G} {s : Set ℝ} (hs : s.Countable) : IsClosed (B x s) := by
  apply isOpen_compl_iff.mp
  intro y hy
  refine ⟨s, hs, fun z hz hzx => hy ?_⟩
  exact ⟨hz.1.symm.trans hzx.1, fun i hi => (hz.2 i hi).symm.trans (hzx.2 i hi)⟩

private theorem sep : T3Space G := by
  let : RegularSpace G := RegularSpace.of_exists_mem_nhds_isClosed_subset fun x u hu => by
    obtain ⟨s, hs, h⟩ := (nb x).mp hu
    exact ⟨B x s, (openB hs).mem_nhds (refl _ _), closedB hs, h⟩
  let : T1Space G := ⟨fun x => by
    apply isOpen_compl_iff.mp
    intro y hy
    let s := (↑x.1.support : Set ℝ) ∪ ↑y.1.support
    refine ⟨s, x.1.support.finite_toSet.countable.union y.1.support.finite_toSet.countable,
      fun z hz he => hy ?_⟩
    obtain rfl := mem_singleton_iff.mp he
    have hv : y.1 = z.1 := by
      ext i
      by_cases hi : i ∈ s
      · exact (hz.2 i hi).symm
      · have h₁ : i ∉ z.1.support := fun hh => hi (Or.inl hh)
        have h₂ : i ∉ y.1.support := fun hh => hi (Or.inr hh)
        exact (Finsupp.notMem_support_iff.mp h₂).trans (Finsupp.notMem_support_iff.mp h₁).symm
    exact Prod.ext hv (by have h := hz.1; unfold label at h; rw [hv] at h; omega)⟩
  exact ⟨⟩

private theorem pspace : IsPSpace G := by
  intro u hu x hx
  choose s hs hsub using fun n => hu n x (mem_iInter.mp hx n)
  refine ⟨⋃ n, s n, countable_iUnion hs, fun y hy => mem_iInter.mpr fun n => ?_⟩
  exact hsub n (anti (subset_iUnion s n) hy)

private def inside (s : Set ℝ) : Set G := {x | ↑x.1.support ⊆ s}

private theorem count_inside {s : Set ℝ} (hs : s.Countable) : (inside s).Countable := by
  classical
  let := hs.to_subtype
  let g (p : (s →₀ ℤ) × ℤ) : G := (Finsupp.extendDomain p.1, p.2)
  apply (countable_range g).mono
  intro x hx
  exact ⟨(x.1.subtypeDomain (· ∈ s), x.2),
    Prod.ext (Finsupp.extendDomain_subtypeDomain _ hx) rfl⟩

private theorem lindelof : LindelofSpace G := by
  classical
  constructor
  apply isLindelof_iff_countable_subcover.mpr
  intro ι U hopen hcover
  choose idx hidx using fun x : G => mem_iUnion.mp (hcover (mem_univ x))
  choose s hs hsub using fun x : G => hopen (idx x) x (hidx x)
  let next (S : Set ℝ) : Set ℝ := S ∪ ⋃ x ∈ inside S, s x
  let L : ℕ → Set ℝ := Nat.rec ∅ fun _ T => next T
  have hc (n : ℕ) : (L n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih => exact ih.union ((count_inside ih).biUnion fun x _ => hs x)
  have hm : Monotone L := monotone_nat_of_le_succ fun _ => subset_union_left
  let C := ⋃ n, L n
  have fin (t : Finset ℝ) (ht : (t : Set ℝ) ⊆ C) : ∃ n, (t : Set ℝ) ⊆ L n := by
    induction t using Finset.induction_on with
    | empty => exact ⟨0, by simp⟩
    | insert a t _ ih =>
      obtain ⟨i, hi⟩ := mem_iUnion.mp (ht (Finset.mem_insert_self a t))
      obtain ⟨j, hj⟩ := ih (fun _ hy => ht (Finset.mem_insert_of_mem hy))
      exact ⟨max i j, fun y hy => by
        rcases Finset.mem_insert.mp hy with rfl | hy
        · exact hm (le_max_left ..) hi
        · exact hm (le_max_right ..) (hj hy)⟩
  refine ⟨idx '' inside C, (count_inside (countable_iUnion hc)).image _, ?_⟩
  intro x _
  let v := x.1.filter (· ∈ C)
  let y : G := (v, label x - sq v)
  have hy : y ∈ inside C := by
    intro i hi
    have hh := Finsupp.mem_support_iff.mp hi
    by_contra hn
    simp only [hn, not_false_eq_true, Finsupp.filter_apply_neg, ne_eq, not_true_eq_false, v,
        y] at hh
  obtain ⟨n, hn⟩ := fin (y.1.support) hy
  have hSC : s y ⊆ C := (show s y ⊆ L (n + 1) from
    (subset_biUnion_of_mem hn).trans subset_union_right).trans (subset_iUnion L (n + 1))
  refine mem_iUnion₂.mpr ⟨_, mem_image_of_mem idx hy, hsub y ⟨by simp [y, label], ?_⟩⟩
  intro i hi
  simp only [hSC hi, Finsupp.filter_apply_pos, v, y]

private theorem leftCont (a : G) : Continuous (fun x : G => a + x) := by
  apply continuous_def.mpr
  intro U hU x hx
  obtain ⟨s, hs, hsub⟩ := hU (a + x) hx
  refine ⟨s ∪ ↑a.1.support, hs.union a.1.support.finite_toSet.countable,
    fun y hy => hsub ⟨?_, ?_⟩⟩
  · have he : (∑ i ∈ a.1.support, a.1 i * y.1 i) = ∑ i ∈ a.1.support, a.1 i * x.1 i :=
      Finset.sum_congr rfl fun i hi => by rw [hy.2 i (Or.inr hi)]
    have hl := hy.1
    change y.2 + sq y.1 = x.2 + sq x.1 at hl
    change a.2 + y.2 + sq (a.1 + y.1) = a.2 + x.2 + sq (a.1 + x.1)
    rw [expand, expand, he]
    omega
  · intro i hi
    change a.1 i + y.1 i = a.1 i + x.1 i
    rw [hy.2 i (Or.inl hi)]

private theorem no_double : ¬ Continuous (fun x : G => x + x) := by
  classical
  intro h
  have hpre := (openB (x := (0 : G)) countable_empty).preimage h
  obtain ⟨s, hs, hsub⟩ := hpre 0 (by simpa using refl (0 : G) ∅)
  obtain ⟨i, hi⟩ : sᶜ.Nonempty := by
    apply nonempty_compl.mpr
    rintro rfl
    exact not_countable_univ (α := ℝ) hs
  let e : G := (Finsupp.single i 1, -1)
  have he : e ∈ B 0 s := by
    refine ⟨?_, fun j hj => ?_⟩
    · simp only [label, Int.reduceNeg, sq, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
        Finsupp.sum_single_index, one_pow, neg_add_cancel, Prod.snd_zero, Prod.fst_zero,
        Finsupp.sum_zero_index, add_zero, e]
    · have hji : j ≠ i := fun h => hi (h ▸ hj)
      simp only [ne_eq, hji.symm, not_false_eq_true, Finsupp.single_eq_of_ne', Prod.fst_zero,
          Finsupp.coe_zero, Pi.zero_apply, e]
  have bad := (hsub he).1
  have hadd : Finsupp.single i (1 : ℤ) + Finsupp.single i 1 = Finsupp.single i 2 := by
    rw [← Finsupp.single_add]
    rfl
  change (-1 + -1 : ℤ) + sq (Finsupp.single i 1 + Finsupp.single i 1) = label 0 at bad
  norm_num [hadd, label, sq, Finsupp.sum_single_index] at bad

/-- The semitopological case of Open Problem 4.4.4 has a negative answer. -/
theorem not_regular_lindelof_p_semi_is_group :
    ¬ ArhangelskiiTkachenkoGroups1.At444RegularLindelofPSemiIsGroup := by
  intro h
  let : TopologicalSpace (Multiplicative G) := topG
  have hsemi : IsSemitopologicalGroup (Multiplicative G) := by
    refine ⟨fun a => leftCont a, fun a => ?_⟩
    change Continuous (fun x : G => x + Multiplicative.toAdd a)
    simpa only [add_comm (Multiplicative.toAdd a)] using leftCont (Multiplicative.toAdd a)
  let : T3Space (Multiplicative G) := sep
  let : IsTopologicalGroup (Multiplicative G) :=
    h _ hsemi inferInstance inferInstance lindelof pspace
  exact no_double (continuous_id.mul (M := Multiplicative G) continuous_id)

/-- The same group disproves the Hausdorff version in Tkachenko's later survey. -/
theorem not_hausdorff_lindelof_p_semi_is_group :
    ¬ RecentProgress3Part2.TkachenkoHausdorffLindelofPSpaceSemitopIsTopGroup := by
  intro h
  apply not_regular_lindelof_p_semi_is_group
  intro K _ _ hsemi hreg ht hl hp
  let : T3Space K := ⟨⟩
  exact h K hsemi inferInstance hl hp

end
end TopologyByExample.OpenProblems.Solutions.QuadraticPGroup

end
end

end _Consolidated_001

-- Source: TbeOp0036/Transfer.lean
section _Consolidated_002

/-!
# From Borel reductions to continuous families of distinct orbits

A Borel map from an uncountable Polish space to a second-countable space becomes continuous
for a finer Polish topology on the domain. A Cantor set in this finer topology gives a
continuous restriction of the original map. Applied to a Borel reduction of equality, this
produces a continuous family of pairwise inequivalent points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress2
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook
  (TopologicalVaughtConjecture HasPerfectlyManyClasses)

namespace TopologyByExample.TierS.Op0036

/-- Every Borel map on an uncountable Polish space with second-countable target
is continuous on some continuously embedded copy of Cantor space. -/
theorem exists_continuous_cantor_restriction {X Y : Type*} [TopologicalSpace X] [PolishSpace X]
    [Uncountable X] [TopologicalSpace Y] [SecondCountableTopology Y] {f : X → Y}
    (hf : IsBorelMap f) :
    ∃ e : (ℕ → Bool) → X, Continuous e ∧ Injective e ∧ Continuous (f ∘ e) := by
  let : MeasurableSpace X := borel X
  let : MeasurableSpace Y := borel Y
  have : BorelSpace X := ⟨rfl⟩
  have : BorelSpace Y := ⟨rfl⟩
  have hm : Measurable f := by
    refine measurable_of_isOpen fun s hs => hf s hs {u | MeasurableSet u} ?_ ?_ ?_
    · exact fun _ hu => hu.measurableSet
    · exact fun u hu => MeasurableSet.compl (s := u) hu
    · exact fun u hu => MeasurableSet.iUnion (f := u) hu
  obtain ⟨t, ht, hc, hp⟩ := hm.exists_continuous
  obtain ⟨e, -, he, hi⟩ :=
    isClosed_univ.exists_nat_bool_injection_of_not_countable (α := X) not_countable_univ
  exact ⟨e, continuous_le_rng ht he, hi, hc.comp he⟩

/-- A Borel reduction of Cantor equality yields perfectly many classes. -/
theorem hasPerfectlyManyClasses_of_borelReduction {X : Type} [TopologicalSpace X]
    [SecondCountableTopology X] {E : X → X → Prop}
    (h : IsBorelReducible (fun a b : ℕ → Bool => a = b) E) : HasPerfectlyManyClasses E := by
  have : PolishSpace (ℕ → Bool) := {}
  have : Uncountable (ℕ → Bool) := by
    rw [uncountable_iff_forall_not_surjective]
    intro g hg
    obtain ⟨b, hb⟩ := exists_fixed_point_of_surjective g hg Bool.not
    simp only [Bool.not_eq_eq_eq_not, Bool.eq_not_self] at hb
  obtain ⟨f, hf, hE⟩ := h
  obtain ⟨e, -, hi, hc⟩ := exists_continuous_cantor_restriction hf
  exact ⟨f ∘ e, hc, fun a b hab hrel => hab (hi ((hE (e a) (e b)).mpr hrel))⟩

/-- Solecki's Borel dichotomy implies the topological Vaught conjecture. -/
theorem vaught_of_solecki (h : SoleckiTopologicalVaughtConjecture) :
    TopologicalVaughtConjecture := by
  intro G X _ _ _ act hG hpG hpX ha
  rcases h G X act hG hpG hpX ha with ⟨S, hS, hmeet⟩ | hred
  · refine Or.inl ⟨S, hS, fun x => ?_⟩
    obtain ⟨s, hs, g, rfl⟩ := hmeet x
    exact ⟨s, hs, g⁻¹, by rw [← ha.2.2, inv_mul_cancel, ha.2.1]⟩
  · exact Or.inr (hasPerfectlyManyClasses_of_borelReduction hred)

end TopologyByExample.TierS.Op0036

end

end _Consolidated_002

-- Source: TbeOp0201/Bridge.lean
section _Consolidated_003

/-!
# From trees of lists to the statements of the problems

The main argument works with trees of finite sequences represented as lists. The two catalogue
statements of Hrušák's problem instead describe a tree by a family `T n` of functions
`Fin n → ℕ`, one family for each length, and one of them does not require closure under initial
segments. This file translates between the two presentations: a family `T` determines the set of
lists `List.ofFn t` with `t ∈ T n`, and the nodes all of whose initial segments lie in that set
form a tree with the same successor sets and the same branches. We also record a convenient
criterion for a family to be MAD, and deduce from `𝔞 < 𝔡` the existence of a MAD family with
the `⁺`-Ramsey property, in both forms of the statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Cardinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0201

/-- The `+`-Ramsey property for trees of finite sequences. -/
def PlusRamsey (𝒜 : Set (Set ℕ)) : Prop :=
  ∀ T : Set (List ℕ), IsTree T → (∀ s ∈ T, ¬ InIdeal 𝒜 (succSet T s)) →
    ∃ f, IsBranch T f ∧ ¬ InIdeal 𝒜 (range f)

/-- An infinite family of infinite, pairwise almost disjoint sets which meets every infinite set
in an infinite set is MAD. -/
theorem isMADFamily_of {𝒜 : Set (Set ℕ)} (hinf : 𝒜.Infinite) (hmem : ∀ A ∈ 𝒜, A.Infinite)
    (had : PairwiseAD 𝒜) (hmax : ∀ X : Set ℕ, X.Infinite → ∃ A ∈ 𝒜, (X ∩ A).Infinite) :
    IsMADFamily 𝒜 := by
  refine ⟨hinf, ⟨hmem, fun A hA B hB hAB => had A hA B hB hAB⟩, fun 𝒜' h𝒜' hsub => ?_⟩
  refine (subset_antisymm hsub fun X hX => ?_).symm
  by_contra hX𝒜
  obtain ⟨A, hA, hXA⟩ := hmax X (h𝒜'.1 X hX)
  exact hXA (h𝒜'.2 X hX A (hsub hA) fun h => hX𝒜 (h ▸ hA))

/-- If `𝔞 < 𝔡`, then some MAD family has the `⁺`-Ramsey property. -/
theorem exists_mad_plusRamsey_of_lt
    (h : almostDisjointNumber < CardinalCharacteristics.dominatingNumber) :
    ∃ 𝒜, IsMADFamily 𝒜 ∧ PlusRamsey 𝒜 := by
  obtain ⟨𝒜, h𝒜, hcard⟩ := almostDisjointNumber_exists_witness
  exact ⟨𝒜, h𝒜, fun T hT hpos =>
    exists_positive_branch_of_card_lt h𝒜 (hcard ▸ h) hT hpos⟩

/-! ### Trees given by families of functions on `Fin n` -/

/-- Extend `t : Fin n → ℕ` by the value `k` at position `n`. -/
def snocFn {n : ℕ} (t : Fin n → ℕ) (k : ℕ) : Fin (n + 1) → ℕ :=
  fun i => if h : i.val < n then t ⟨i.val, h⟩ else k

theorem ofFn_snocFn {n : ℕ} (t : Fin n → ℕ) (k : ℕ) :
    List.ofFn (snocFn t k) = List.ofFn t ++ [k] := by
  rw [List.ofFn_succ_last]
  simp only [snocFn, Fin.val_castSucc, Fin.is_lt, ↓reduceDIte, Fin.eta, Fin.val_last,
      lt_self_iff_false]

/-- The set of lists `List.ofFn t` with `t ∈ T n`. -/
def treeOf (T : ∀ n : ℕ, Set (Fin n → ℕ)) : Set (List ℕ) :=
  {l | ∃ n, ∃ t ∈ T n, List.ofFn t = l}

theorem ofFn_mem_treeOf {T : ∀ n : ℕ, Set (Fin n → ℕ)} {n : ℕ} {t : Fin n → ℕ} :
    List.ofFn t ∈ treeOf T ↔ t ∈ T n := by
  constructor
  · rintro ⟨m, s, hs, heq⟩
    have hmn : m = n := by simpa only [List.length_ofFn] using congrArg List.length heq
    subst hmn
    rwa [List.ofFn_injective heq] at hs
  · exact fun ht => ⟨n, t, ht, rfl⟩

/-- The lists all of whose initial segments lie in `treeOf T`. -/
def prunedTreeOf (T : ∀ n : ℕ, Set (Fin n → ℕ)) : Set (List ℕ) :=
  {l | ∀ m ≤ l.length, l.take m ∈ treeOf T}

theorem prunedTreeOf_isTree {T : ∀ n : ℕ, Set (Fin n → ℕ)} (h0 : (T 0).Nonempty) :
    IsTree (prunedTreeOf T) := by
  refine ⟨fun m _ => ?_, fun s k hs m hm => ?_⟩
  · obtain ⟨t, ht⟩ := h0
    rw [List.take_nil]
    simpa only [List.ofFn_zero] using ofFn_mem_treeOf.2 ht
  · have := hs m (by simp; omega)
    rwa [List.take_append_of_le_length hm] at this

/-- A family of functions on `Fin n` in which every node has a positive set of one-step
extensions has a branch with positive range, provided the family is `⁺`-Ramsey. -/
theorem PlusRamsey.exists_branch_fin {𝒜 : Set (Set ℕ)} (hR : PlusRamsey 𝒜)
    {T : ∀ n : ℕ, Set (Fin n → ℕ)} (h0 : (T 0).Nonempty)
    (hpos : ∀ n, ∀ t ∈ T n, ¬ InIdeal 𝒜 {k | snocFn t k ∈ T (n + 1)}) :
    ∃ f : ℕ → ℕ, (∀ n, (fun i : Fin n => f i.val) ∈ T n) ∧ ¬ InIdeal 𝒜 (range f) := by
  have hP := prunedTreeOf_isTree h0
  refine (hR _ hP fun s hs => ?_).imp fun f ⟨hf, hrange⟩ => ⟨fun n => ?_, hrange⟩
  · set t : Fin s.length → ℕ := fun i => s[i] with htdef
    have hts : List.ofFn t = s := List.ofFn_getElem
    have ht : t ∈ T s.length := by
      have := hs s.length le_rfl
      rwa [List.take_length, ← hts, ofFn_mem_treeOf] at this
    refine (hpos _ t ht).imp fun hI => hI.mono fun k hk => ?_
    intro m hm
    rcases Nat.lt_or_ge s.length m with h | h
    · rw [List.take_of_length_le (by simp; omega), ← hts, ← ofFn_snocFn]
      exact ofFn_mem_treeOf.2 hk
    · rw [List.take_append_of_le_length h]
      exact hs m h
  · have := hf n n (by simp)
    rw [List.take_of_length_le (by simp)] at this
    exact ofFn_mem_treeOf.1 this

/-! ### The statements of the problems -/

/-- The ideal in the statements agrees with `InIdeal`. -/
theorem isInAdIdeal_iff (𝒜 : Set (Set ℕ)) (X : Set ℕ) :
    RecentProgress3Part2.IsInAdIdeal 𝒜 X ↔ InIdeal 𝒜 X := Iff.rfl

/-- A `⁺`-Ramsey MAD family witnesses Hrušák's problem in the form of *Open Problems in
Topology II*. -/
theorem hrusak0201_of {𝒜 : Set (Set ℕ)} (hmad : IsMADFamily 𝒜) (hR : PlusRamsey 𝒜) :
    Opit2Ch01To17.HrusakZfcPlusRamseyMadFamily := by
  refine ⟨𝒜, hmad, ?_⟩
  intro _ T h0 _ hpos
  exact hR.exists_branch_fin h0 fun n t ht => hpos n t ht

/-- A `⁺`-Ramsey MAD family witnesses Hrušák's problem in the form of *Recent Progress in
General Topology III*. -/
theorem hrusak0548_of {𝒜 : Set (Set ℕ)} (hmad : IsMADFamily 𝒜) (hR : PlusRamsey 𝒜) :
    RecentProgress3Part2.HrusakPlusRamseyMadFamilyZfc := by
  refine ⟨𝒜, hmad, fun T h0 hpos => ?_⟩
  refine hR.exists_branch_fin h0 fun n t ht => (hpos n t ht).imp fun hI => hI.mono ?_
  rintro k ⟨s, hs, hcs, hlast⟩
  have : s = snocFn t k := by
    funext i
    rcases Fin.eq_castSucc_or_eq_last i with ⟨j, rfl⟩ | rfl
    · simp only [hcs, snocFn, Fin.val_castSucc, Fin.is_lt, ↓reduceDIte, Fin.eta]
    · simp only [hlast, snocFn, Fin.val_last, lt_self_iff_false, ↓reduceDIte]
  change snocFn t k ∈ T (n + 1)
  rw [← this]
  exact hs

end TopologyByExample.OpenProblems.Solutions.TbeOp0201

end

end _Consolidated_003

-- Source: TbeOp0648.lean
section _Consolidated_004

/-!
# Dense metrizable subspaces of monotonically monolithic compacta

These are the questions of V. V. Tkachuk, *Lifting the Collins–Roscoe property by condensations*,
Questions 4.8–4.10. We use the finite-set characterization and the Collins–Roscoe implication
of G. Gruenhage, *Monotonically monolithic spaces, Corson compacts, and D-spaces*, §3.

Successively refine disjoint open families with dense union. Each open carries finitely many
marks, including the marks of its ancestors. At step `n` its children decide the first `n + 1`
closed network sets for every subset of those marks. At points reached by all levels the
resulting opens form a neighborhood base. Under the countable chain condition the marks give
a countable dense subset and hence a countable network on the whole compactum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0648

variable {X : Type*} [TopologicalSpace X]

/-- Any nonempty open set has a smaller one on whose closure finitely many closed-set
membership tests are constant. -/
private theorem refine_open [RegularSpace X] {ι : Type*} (C : ι → Set X) (s : Finset ι)
    {W : Set X} (ho : IsOpen W) (hne : W.Nonempty) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ W ∧
      ∀ i ∈ s, (closure V ∩ closure (C i)).Nonempty → V ⊆ closure (C i) := by
  classical
  induction s using Finset.induction_on generalizing W with
  | empty =>
    obtain ⟨x, hx⟩ := hne
    obtain ⟨K, hxK, hK, hKW⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hx)
    exact ⟨interior K, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.2 hxK⟩,
      (closure_minimal interior_subset hK).trans hKW, by simp⟩
  | @insert i s _ ih =>
    by_cases h : W ⊆ closure (C i)
    · obtain ⟨V, hVo, hVn, hVW, hV⟩ := ih ho hne
      refine ⟨V, hVo, hVn, hVW, fun j hj hhit ↦ ?_⟩
      rcases Finset.mem_insert.1 hj with rfl | hj
      · exact subset_closure.trans (hVW.trans h)
      · exact hV j hj hhit
    obtain ⟨x, hx, hxc⟩ := not_subset.1 h
    obtain ⟨V, hVo, hVn, hVW, hV⟩ :=
      ih (ho.inter isClosed_closure.isOpen_compl) ⟨x, hx, hxc⟩
    refine ⟨V, hVo, hVn, hVW.trans inter_subset_left, fun j hj hhit ↦ ?_⟩
    rcases Finset.mem_insert.1 hj with rfl | hj
    · obtain ⟨y, hy, hyC⟩ := hhit
      exact ((hVW hy).2 hyC).elim
    · exact hV j hj hhit

/-- A family refining every nonempty open set has a disjoint subfamily with dense union. -/
private theorem dense_disjoint {S : Set (Set X)}
    (href : ∀ W : Set X, IsOpen W → W.Nonempty → ∃ V ∈ S, V.Nonempty ∧ V ⊆ W) :
    ∃ M ⊆ S, M.PairwiseDisjoint id ∧ Dense (⋃₀ M) := by
  obtain ⟨M, ⟨hMS, hdis⟩, hmax⟩ :=
    zorn_subset {M : Set (Set X) | M ⊆ S ∧ M.PairwiseDisjoint id} fun c hc hchain ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun T hT ↦ (hc hT).1, ?_⟩,
        fun T hT ↦ subset_sUnion_of_mem hT⟩
      intro U hU V hV hne
      obtain ⟨T, hT, hUT⟩ := mem_sUnion.1 hU
      obtain ⟨R, hR, hVR⟩ := mem_sUnion.1 hV
      rcases hchain.total hT hR with h | h
      · exact (hc hR).2 (h hUT) hVR hne
      · exact (hc hT).2 hUT (h hVR) hne
  refine ⟨M, hMS, hdis, dense_iff_inter_open.2 fun W ho hne ↦ ?_⟩
  obtain ⟨V, hVS, ⟨x, hx⟩, hVW⟩ := href W ho hne
  by_contra hmiss
  have hadd : (insert V M).PairwiseDisjoint id := by
    rw [pairwiseDisjoint_insert]
    refine ⟨hdis, fun U hU _ ↦ disjoint_left.2 fun y hy hyU ↦ ?_⟩
    exact hmiss ⟨y, hVW hy, mem_sUnion.2 ⟨U, hU, hyU⟩⟩
  have hVM : V ∈ M := hmax ⟨insert_subset hVS hMS, hadd⟩ (subset_insert V M) (mem_insert V M)
  exact hmiss ⟨x, hVW hx, mem_sUnion.2 ⟨V, hVM, hx⟩⟩

/-- The finite labels keep track of the points marked so far along each branch. -/
private structure Level (X : Type*) [TopologicalSpace X] where
  cells : Set (Set X)
  opened : ∀ U ∈ cells, IsOpen U
  disjoint : cells.PairwiseDisjoint id
  dense : Dense (⋃₀ cells)
  marks : cells → Finset X
  hit : ∀ U : cells, (U.val ∩ (marks U : Set X)).Nonempty

private theorem Level.unique (L : Level X) {U V : L.cells} {x : X}
    (hx : x ∈ U.val) (hy : x ∈ V.val) : U = V :=
  Subtype.ext (L.disjoint.elim U.property V.property fun h ↦ disjoint_left.1 h hx hy)

private noncomputable def root (X : Type*) [TopologicalSpace X] : Level X where
  cells := {U | U = univ ∧ U.Nonempty}
  opened := by rintro U ⟨rfl, _⟩; exact isOpen_univ
  disjoint := by rintro U ⟨rfl, _⟩ V ⟨rfl, _⟩ h; exact (h rfl).elim
  dense := fun x ↦ subset_closure <| mem_sUnion.2 ⟨univ, ⟨rfl, ⟨x, trivial⟩⟩, trivial⟩
  marks := fun U ↦ {U.property.2.choose}
  hit := fun U ↦ ⟨_, U.property.2.choose_spec, Finset.mem_singleton_self _⟩

/-- A child lies inside its parent and decides all currently scheduled tests. -/
private def Child (N : Finset X → ℕ → Set X) (n : ℕ) (L : Level X)
    (V : Set X) (U : L.cells) : Prop :=
  closure V ⊆ U.val ∧ ∀ F ⊆ L.marks U, ∀ i ≤ n,
    (closure V ∩ closure (N F i)).Nonempty → V ⊆ closure (N F i)

private def Step (N : Finset X → ℕ → Set X) (n : ℕ) (L M : Level X) : Prop :=
  ∀ V : M.cells, ∃ U : L.cells, Child N n L V.val U ∧ L.marks U ⊆ M.marks V

private theorem next_level [RegularSpace X] (N : Finset X → ℕ → Set X) (n : ℕ) (L : Level X) :
    ∃ M : Level X, Step N n L M := by
  classical
  let S : Set (Set X) := {V | IsOpen V ∧ V.Nonempty ∧ ∃ U, Child N n L V U}
  have href : ∀ W : Set X, IsOpen W → W.Nonempty → ∃ V ∈ S, V.Nonempty ∧ V ⊆ W := by
    intro W ho hne
    obtain ⟨x, hx, hxc⟩ := L.dense.inter_open_nonempty W ho hne
    obtain ⟨T, hT, hxT⟩ := mem_sUnion.1 hxc
    let U : L.cells := ⟨T, hT⟩
    obtain ⟨V, hVo, hVn, hVW, hV⟩ := refine_open (Function.uncurry N)
      ((L.marks U).powerset ×ˢ Finset.range (n + 1))
      (ho.inter (L.opened T hT)) ⟨x, hx, hxT⟩
    refine ⟨V, ⟨hVo, hVn, U, hVW.trans inter_subset_right, ?_⟩,
      hVn, subset_closure.trans (hVW.trans inter_subset_left)⟩
    intro F hF i hi
    exact hV (F, i) (Finset.mem_product.2
      ⟨Finset.mem_powerset.2 hF, Finset.mem_range.2 (Nat.lt_succ_of_le hi)⟩)
  obtain ⟨M, hMS, hdis, hdense⟩ := dense_disjoint href
  choose parent hp using fun V : M ↦ (hMS V.property).2.2
  choose a ha using fun V : M ↦ (hMS V.property).2.1
  refine ⟨⟨M, fun _ h ↦ (hMS h).1, hdis, hdense,
      fun V ↦ insert (a V) (L.marks (parent V)),
      fun V ↦ ⟨a V, ha V, Finset.mem_insert_self _ _⟩⟩,
    fun V ↦ ⟨parent V, hp V, Finset.subset_insert _ _⟩⟩

private theorem levels [RegularSpace X] (N : Finset X → ℕ → Set X) :
    ∃ L : ℕ → Level X, ∀ n, Step N n (L n) (L (n + 1)) := by
  choose grow hg using next_level N
  let L : ℕ → Level X := Nat.rec (root X) grow
  exact ⟨L, fun n ↦ hg n (L n)⟩

/-- Enumerated tests whose closures give external networks for the closures of arbitrary sets. -/
private def Networks (N : Finset X → ℕ → Set X) : Prop :=
  ∀ A : Set X, ∀ x ∈ closure A, ∀ W ∈ 𝓝 x, ∃ F : Finset X, (F : Set X) ⊆ A ∧
    ∃ i, x ∈ closure (N F i) ∧ closure (N F i) ⊆ W

private theorem networks [RegularSpace X] (h : TkachukCpVol4.IsMonotonicallyMonolithic X) :
    ∃ N : Finset X → ℕ → Set X, Networks N := by
  obtain ⟨G, hc, he⟩ := h
  choose N hN using fun F ↦ countable_iff_exists_subset_range.1 (hc F)
  refine ⟨N, fun A x hx W hW ↦ ?_⟩
  obtain ⟨K, hxK, hK, hKW⟩ := exists_mem_nhds_isClosed_subset hW
  obtain ⟨C, hC, hxc, hCK⟩ :=
    he A x hx (interior K) isOpen_interior (mem_interior_iff_mem_nhds.2 hxK)
  obtain ⟨F, hF⟩ := mem_iUnion.1 hC
  obtain ⟨i, rfl⟩ := hN F.val hF
  exact ⟨F.val, F.property, i, subset_closure hxc,
    (closure_minimal (hCK.trans interior_subset) hK).trans hKW⟩

/-- Compactness supplies a point both in every branch closure and in the closure of
the marks. Each neighborhood of this point contains an entire branch member. -/
private theorem branch_basis [CompactSpace X] [T2Space X]
    {N : Finset X → ℕ → Set X} (hN : Networks N)
    {L : ℕ → Level X} (hs : ∀ n, Step N n (L n) (L (n + 1)))
    (U : ∀ n, (L n).cells) {x : X} (hx : ∀ n, x ∈ (U n).val) :
    ∀ W ∈ 𝓝 x, ∃ n, (U n).val ⊆ W := by
  let B (n : ℕ) : Finset X := (L n).marks (U n)
  let A : Set X := ⋃ n, (B n : Set X)
  have hstep (n : ℕ) : Child N n (L n) (U (n + 1)).val (U n) ∧ B n ⊆ B (n + 1) := by
    obtain ⟨V, hV, hm⟩ := hs n (U (n + 1))
    have heq := (L n).unique (hV.1 (subset_closure (hx (n + 1)))) (hx n)
    subst V
    exact ⟨hV, hm⟩
  have hmono : Monotone B := monotone_nat_of_le_succ fun n ↦ (hstep n).2
  let K (n : ℕ) := closure A ∩ closure (U n).val
  have hclosed (n : ℕ) : IsClosed (K n) := isClosed_closure.inter isClosed_closure
  have hne (n : ℕ) : (K n).Nonempty := by
    obtain ⟨a, ha, haB⟩ := (L n).hit (U n)
    exact ⟨a, subset_closure (mem_iUnion.2 ⟨n, haB⟩), subset_closure ha⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
    (fun n ↦ inter_subset_inter_right _ ((hstep n).1.1.trans subset_closure))
    hne (hclosed 0).isCompact hclosed
  have hb (W : Set X) (hW : W ∈ 𝓝 p) : ∃ n, (U n).val ⊆ W := by
    obtain ⟨F, hF, i, hpi, hiW⟩ := hN A p (mem_iInter.1 hp 0).1 W hW
    have he : ∀ᶠ n in atTop, ∀ a ∈ F, a ∈ B n := by
      refine (eventually_all_finset F).2 fun a ha ↦ ?_
      obtain ⟨m, hm⟩ := mem_iUnion.1 (hF ha)
      exact (eventually_ge_atTop m).mono fun _ hmn ↦ hmono hmn hm
    obtain ⟨n, hFn, hin⟩ := (he.and (eventually_ge_atTop i)).exists
    exact ⟨n + 1, ((hstep n).1.2 F (fun _ ↦ hFn _) i hin
      ⟨p, (mem_iInter.1 hp (n + 1)).2, hpi⟩).trans hiW⟩
  have heq : p = x := by
    by_contra h
    obtain ⟨n, hn⟩ := hb {x}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds h)
    exact hn (hx n) rfl
  exact heq ▸ hb

private def core (L : ℕ → Level X) : Set X := ⋂ n, ⋃₀ (L n).cells

private theorem dense_core [BaireSpace X] (L : ℕ → Level X) : Dense (core L) :=
  dense_iInter_of_isOpen (fun n ↦ isOpen_sUnion (L n).opened) (fun n ↦ (L n).dense)

private theorem exists_branch {L : ℕ → Level X} (x : core L) (n : ℕ) :
    ∃ U : (L n).cells, x.val ∈ U.val := by
  obtain ⟨U, hU, hx⟩ := mem_sUnion.1 (mem_iInter.1 x.property n)
  exact ⟨⟨U, hU⟩, hx⟩

/-- On the dense intersection, branch coordinates are locally constant. By the basis
property, the coordinate cylinders generate the subspace topology. -/
private theorem core_metrizable [CompactSpace X] [T2Space X]
    {N : Finset X → ℕ → Set X} (hN : Networks N)
    {L : ℕ → Level X} (hs : ∀ n, Step N n (L n) (L (n + 1))) :
    MetrizableSpace (core L) := by
  choose U hU using exists_branch (L := L)
  let code : core L → ℕ → WithDiscreteTopology (Set X) :=
    fun x n ↦ WithTopology.toTopology ⊥ (U x n).val
  have hc : Continuous code := by
    refine continuous_pi fun n ↦ IsLocallyConstant.continuous ?_
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun x ↦ ?_
    have hopen := ((L n).opened _ (U x n).property).preimage
      (continuous_subtypeVal (p := fun x ↦ x ∈ core L))
    filter_upwards [hopen.mem_nhds (hU x n)] with y hy
    exact congrArg (fun V : (L n).cells ↦ WithTopology.toTopology ⊥ V.val)
      ((L n).unique (hU y n) hy)
  have hi : IsInducing code := by
    refine isInducing_iff_nhds.2 fun x ↦ le_antisymm
      (tendsto_iff_comap.1 (hc.continuousAt (x := x))) ?_
    intro S hS
    obtain ⟨W, hW, hWS⟩ := (mem_nhds_subtype _ _ _).1 hS
    obtain ⟨n, hn⟩ := branch_basis hN hs (U x) (hU x) W hW
    let C : Set (ℕ → WithDiscreteTopology (Set X)) := {f | f n = code x n}
    have ho : IsOpen C := (isOpen_discrete {code x n}).preimage
      (continuous_apply n (A := fun _ : ℕ ↦ WithDiscreteTopology (Set X)))
    refine mem_comap.2 ⟨C, ho.mem_nhds rfl, fun y hy ↦ hWS (hn ?_)⟩
    have heq : (U y n).val = (U x n).val :=
      congrArg WithTopology.ofTopology (show code y n = code x n from hy)
    exact heq ▸ hU y n
  exact hi.isEmbedding.metrizableSpace

/-- The supremum defining cellularity is bounded even before imposing ccc. -/
private theorem countable_cells (hccc : topCellularity X ≤ ℵ₀) (L : Level X) :
    Countable L.cells := by
  apply Cardinal.mk_le_aleph0_iff.1
  refine le_trans (le_csSup ?_ ?_) hccc
  · refine ⟨#(Set X), ?_⟩
    rintro κ ⟨S, _, _, rfl⟩
    exact Cardinal.mk_set_le S
  · exact ⟨L.cells, fun U hU ↦ ⟨L.opened _ hU, (L.hit ⟨U, hU⟩).mono inter_subset_left⟩,
      L.disjoint, rfl⟩

/-- If each level is countable, all the marks together give a countable dense set. -/
private theorem dense_marks [CompactSpace X] [T2Space X]
    {N : Finset X → ℕ → Set X} (hN : Networks N)
    {L : ℕ → Level X} (hs : ∀ n, Step N n (L n) (L (n + 1)))
    (hccc : topCellularity X ≤ ℵ₀) :
    ∃ A : Set X, A.Countable ∧ Dense A := by
  let A : Set X := ⋃ (n : ℕ) (U : (L n).cells), ((L n).marks U : Set X)
  have hc : A.Countable := by
    refine countable_iUnion fun n ↦ ?_
    have := countable_cells hccc (L n)
    exact countable_iUnion fun U ↦ ((L n).marks U).finite_toSet.countable
  refine ⟨A, hc, dense_iff_inter_open.2 fun W ho hne ↦ ?_⟩
  obtain ⟨x, hxW, hx⟩ := (dense_core L).inter_open_nonempty W ho hne
  choose U hU using exists_branch (L := L) ⟨x, hx⟩
  obtain ⟨n, hn⟩ := branch_basis hN hs U hU W (ho.mem_nhds hxW)
  obtain ⟨a, haU, ha⟩ := (L n).hit (U n)
  exact ⟨a, hn haU, mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨U n, ha⟩⟩⟩

/-- A countable dense set supplies countably many closed network sets. Urysohn functions
on disjoint pairs embed the compact space into a countable product of real lines. -/
private theorem metrizable_of_dense [CompactSpace X] [T2Space X]
    {N : Finset X → ℕ → Set X} (hN : Networks N)
    {A : Set X} (hc : A.Countable) (hd : Dense A) : MetrizableSpace X := by
  let S : Set (Finset X) := {F | (F : Set X) ⊆ A}
  have hS : S.Countable := by
    apply Set.Countable.mono _ ((countable_ofPred_finite_subset hc).preimage
      (f := fun F : Finset X ↦ (F : Set X)) Finset.coe_injective)
    intro F hF
    exact ⟨F.finite_toSet, hF⟩
  have := hS.to_subtype
  let I := S × ℕ
  let C (i : I) := closure (N i.1.val i.2)
  let J := {ij : I × I // Disjoint (C ij.1) (C ij.2)}
  choose f hf0 hf1 _ using fun j : J ↦
    exists_continuous_zero_one_of_isClosed isClosed_closure isClosed_closure j.property
  let e : X → J → ℝ := fun x j ↦ f j x
  have he : Continuous e := continuous_pi fun j ↦ (f j).continuous
  have hi : Function.Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, V, hoU, hoV, hx, hy, hUV⟩ := t2_separation hne
    obtain ⟨F, hF, i, hxi, hiU⟩ := hN A x (hd x) U (hoU.mem_nhds hx)
    obtain ⟨G, hG, k, hyk, hkV⟩ := hN A y (hd y) V (hoV.mem_nhds hy)
    let j : J := ⟨((⟨F, hF⟩, i), (⟨G, hG⟩, k)), hUV.mono hiU hkV⟩
    exact zero_ne_one ((hf0 j hxi).symm.trans ((congrFun hxy j).trans (hf1 j hyk)))
  exact (he.isClosedEmbedding hi).isEmbedding.metrizableSpace

/-- Gruenhage's reduction of the Collins–Roscoe property to monotone monolithicity.
Assign to each finite set the union of its points' families. -/
private theorem of_collinsRoscoe (h : QagtPartQ2.IsCollinsRoscoeSpace X) :
    TkachukCpVol4.IsMonotonicallyMonolithic X := by
  obtain ⟨G, hc, hg⟩ := h
  refine ⟨fun F ↦ ⋃ y ∈ (F : Set X), G y,
    fun F ↦ F.finite_toSet.countable.biUnion fun y _ ↦ hc y, ?_⟩
  intro A x hx U ho hxU
  obtain ⟨V, hVo, hxV, _, hV⟩ := hg x U ho hxU
  obtain ⟨y, hyV, hy⟩ := mem_closure_iff.1 hx V hVo hxV
  obtain ⟨P, hP, hxP, hPU⟩ := hV y hyV
  refine ⟨P, mem_iUnion.2 ⟨⟨{y}, by simpa using hy⟩, ?_⟩, hxP, hPU⟩
  exact mem_iUnion.2 ⟨y, mem_iUnion.2 ⟨Finset.mem_singleton_self _, hP⟩⟩

public section

/-- TBE-OP-0648. A monotonically monolithic ccc compact Hausdorff space is metrizable. -/
theorem ccc_metrizable : TkachukCpVol4.MonotonicallyMonolithicCompactCccMetrizable := by
  intro X _ _ _ _ h hccc
  obtain ⟨N, hN⟩ := networks h
  obtain ⟨L, hs⟩ := levels N
  obtain ⟨A, hc, hd⟩ := dense_marks hN hs hccc
  exact metrizable_of_dense hN hc hd

/-- TBE-OP-1791. Every monotonically monolithic compact Hausdorff space has a dense
metrizable subspace. -/
theorem dense_metrizable : QagtPartQ2.TkachukMonotonicallyMonolithicCompactDenseMetrizable := by
  intro X _ _ _ h
  obtain ⟨N, hN⟩ := networks h
  obtain ⟨L, hs⟩ := levels N
  exact ⟨core L, dense_core L, core_metrizable hN hs⟩

/-- TBE-OP-0851. The dense subspace theorem with the book's standing Tychonoff assumption. -/
theorem dense_metrizable_cp : TkachukCpVol4.MonotonicallyMonolithicCompactDenseMetrizable :=
  fun X _ _ hK hT h ↦ dense_metrizable X hK hT h

/-- TBE-OP-2197. Every Collins–Roscoe compact Hausdorff space has a dense metrizable subspace. -/
theorem collinsRoscoe_dense_metrizable : QagtPartQ2.TkachukCollinsRoscoeCompactDenseMetrizable :=
  fun X _ hK hT h ↦ dense_metrizable X hK hT (of_collinsRoscoe h)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0648

end _Consolidated_004

-- Source: TbeOp2536/Presentations.lean
section _Consolidated_005

/-!
# Equivalent presentations of the Wijsman space and the strong Choquet game

The catalogue presents distance evaluations both by an initial topology and by two kinds
of subbasic open set. The history of a finite play can be specified by a list or a tuple.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Metric TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2536

open SpmAndArxivSurveys

private theorem eval_eq {X : Type} [MetricSpace X] (F : Set X) (hF : F.Nonempty) (x : X) :
    sInf (dist x '' F) = infDist x F :=
  (isGLB_infDist hF).csInf_eq (hF.image _)

private theorem above {X : Type} [MetricSpace X] (F : Set X) (hF : F.Nonempty) (x : X) (r : ℝ) :
    r < infDist x F ↔ ∃ ε : ℝ, 0 < ε ∧ ∀ z ∈ F, r + ε ≤ dist x z := by
  constructor
  · intro h
    refine ⟨infDist x F - r, sub_pos.mpr h, fun z hz ↦ ?_⟩
    linarith [infDist_le_dist_of_mem (x := x) hz]
  · rintro ⟨ε, h, hb⟩
    have := (le_infDist hF).mpr (fun _ hz ↦ hb _ hz)
    linarith

/-- The coordinatewise and subbasic presentations of the Wijsman hyperspace are
homeomorphic by the identity on underlying closed sets. -/
theorem same_hyperspace (X : Type) [MetricSpace X] :
    Nonempty (@Homeomorph (VietorisHyperspace X) (NonemptyClosed X)
      (QagtPartQ2.wijsmanTopology X) (SpmAndArxivSurveys.wijsmanTopology X)) := by
  let f (F : VietorisHyperspace X) : NonemptyClosed X := ⟨F.val, F.property.2, F.property.1⟩
  let g (F : NonemptyClosed X) : VietorisHyperspace X := ⟨F.val, F.property.2, F.property.1⟩
  let : TopologicalSpace (VietorisHyperspace X) := QagtPartQ2.wijsmanTopology X
  let : TopologicalSpace (NonemptyClosed X) := SpmAndArxivSurveys.wijsmanTopology X
  have he (p : X) : Continuous (fun F : VietorisHyperspace X ↦ infDist p F.val) := by
    have hmap : Continuous (fun F : VietorisHyperspace X ↦ fun x ↦ sInf (dist x '' F.val)) :=
      continuous_induced_dom
    exact ((continuous_apply p).comp hmap).congr fun F ↦ eval_eq _ F.property.2 p
  refine ⟨{ toFun := f, invFun := g, left_inv := fun _ ↦ rfl, right_inv := fun _ ↦ rfl,
            continuous_toFun := ?_, continuous_invFun := ?_ }⟩
  · apply continuous_generateFrom_iff.mpr
    rintro _ (⟨x, r, rfl⟩ | ⟨x, r, rfl⟩)
    · convert (isOpen_lt (he x) (continuous_const (y := r))) using 1
      ext F
      exact (infDist_lt_iff F.property.2).symm
    · convert (isOpen_lt (continuous_const (y := r)) (he x)) using 1
      ext F
      exact (above _ F.property.2 x r).symm
  · apply continuous_induced_rng.mpr
    apply continuous_pi
    intro x
    apply Continuous.congr (f := fun F : NonemptyClosed X ↦ infDist x F.val) ?_
      (fun F ↦ (eval_eq _ F.property.1 x).symm)
    apply OrderTopology.continuous_iff.mpr
    intro r
    constructor
    · apply TopologicalSpace.GenerateOpen.basic
      apply Or.inr
      refine ⟨x, r, ?_⟩
      ext F
      exact above _ F.property.1 x r
    · apply TopologicalSpace.GenerateOpen.basic
      apply Or.inl
      refine ⟨x, r, ?_⟩
      ext F
      exact infDist_lt_iff F.property.1

/-- A winning strategy written for list histories gives a winning strategy for histories
indexed by a finite ordinal. -/
theorem tuple_strategy {X : Type} [TopologicalSpace X] (h : IsStronglyChoquetSpace X) :
    QagtPartQ2.IsStronglyChoquet X := by
  obtain ⟨σ, hσ⟩ := h
  refine ⟨fun _ l ↦ σ (List.ofFn l), fun x U ↦ ?_⟩
  have he (n : ℕ) : List.ofFn (fun i : Fin (n + 1) ↦ (x i.val, U i.val)) =
      (List.range (n + 1)).map fun j ↦ (x j, U j) := by
    apply List.ext_getElem (by simp)
    intro i _ _
    simp only [List.getElem_ofFn, List.getElem_map, List.getElem_range]
  simp only [he]
  refine ⟨(hσ x U).1, fun hlegal hnext ↦ ?_⟩
  obtain ⟨z, hz⟩ := (hσ x U).2 hlegal hnext
  exact ⟨z, mem_iInter.mpr fun i ↦ hnext i (mem_iInter.mp hz (i + 1))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2536

end

end _Consolidated_005

-- Source: TbeOp4561.lean
section _Consolidated_006

/-!
# TBE-OP-4561: The `Z`-Isbell topology `t_1^Z` on `C(Y, Z)` need not be regular

We disprove `QagtPartQ2.GeorgiouZIsbellTopologyRegular`
(Georgiou, QAGT 32(1), Question 1, p. 31): there exist a topological space `Y` (the Arens–Fort
space `ArensFort`) and a regular space `Z` (`Bool`, discrete) such that
`(C(Y, Z), zIsbellTopology Y Z)` is not regular.

## Proof

Using the Arens–Fort space `ArensFort`, Scott-open family `scottH`, and unified theorem
`TbeOp3110.not_regular_of_isSplitting_of_isOpen_openGH`:
1. Every clopen subset `S ⊆ ArensFort` lies in `zOpenSets ArensFort Bool` (preimage of `{true}`
   under `clopenInd S`). Since every `U ∈ scottH` contains `infty` and is open, it is clopen, so
   `scottH` is `Bool`-Scott-open (`IsZScottOpen ArensFort Bool scottH`), making `openGH` open in
   `zIsbellTopology ArensFort Bool`.
2. `zIsbellTopology ArensFort Bool` is splitting: given continuous `g : X × ArensFort → Bool` and a
   generator `S = {f | f ⁻¹' W ∈ K}`, every `y ∈ U₀ := {y | g (x₀, y) ∈ W}` has an open product
   neighborhood `A_y × B'_y` mapping into `W` whose second factor shrinks to a clopen neighborhood
   `B_y ∈ zOpenSets ArensFort Bool` (`{pt m n}` at grid points, `B'_y` itself at `infty`), so
   `IsZScottOpen` yields a finite subunion in `K`.
3. By `TbeOp3110.not_regular_of_isSplitting_of_isOpen_openGH`, `zIsbellTopology ArensFort Bool` is
   not regular.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4561

open TopologyByExample.OpenProblems.QagtPartQ2
open TopologyByExample.OpenProblems.Solutions.TbeOp3110
open Set Topology

/-- Every clopen subset of `ArensFort` is `Bool`-open. -/
lemma mem_zOpenSets_of_isClopen {S : Set TbeOp3110.ArensFort} (hS : IsClopen S) :
    S ∈ zOpenSets TbeOp3110.ArensFort Bool := by
  refine ⟨clopenInd S hS, {true}, isOpen_discrete _, ?_⟩
  ext y
  simp only [mem_preimage, mem_singleton_iff, clopenInd_eq_true_iff]

/-- Every `Bool`-open subset of `ArensFort` is open. -/
lemma isOpen_of_mem_zOpenSets {S : Set TbeOp3110.ArensFort}
    (hS : S ∈ zOpenSets TbeOp3110.ArensFort Bool) :
    IsOpen S := by
  rcases hS with ⟨f, U, hU, rfl⟩
  exact f.continuous.isOpen_preimage U hU

/-- `scottH` is `Bool`-Scott-open in `ArensFort`. -/
lemma isZScottOpen_scottH : IsZScottOpen TbeOp3110.ArensFort Bool scottH := by
  refine ⟨fun W hW => mem_zOpenSets_of_isClopen (isClopen_of_isOpen_of_infty_mem hW.1 hW.2.1),
    fun W₁ W₂ hW₁ hW₂ hsub => scottH_upward W₁ hW₁ W₂ (isOpen_of_mem_zOpenSets hW₂) hsub, ?_⟩
  intro 𝒰 h𝒰 hU
  obtain ⟨ℱ, hℱsub, hℱH⟩ :=
    scottH_cover_compact 𝒰 (fun W hW => isOpen_of_mem_zOpenSets (h𝒰 W hW)) hU
  refine ⟨ℱ, fun W hW => hℱsub hW, ?_⟩
  simpa only [sUnion_eq_biUnion, SetLike.mem_coe] using hℱH

/-- `openGH` is open in `zIsbellTopology ArensFort Bool`. -/
lemma isOpen_openGH_zIsbell :
    @IsOpen C(TbeOp3110.ArensFort, Bool) (zIsbellTopology TbeOp3110.ArensFort Bool) openGH :=
  TopologicalSpace.isOpen_generateFrom_of_mem
    ⟨scottH, {true}, isZScottOpen_scottH, isOpen_discrete _, rfl⟩

/-- `zIsbellTopology ArensFort Bool` is a splitting topology. -/
lemma isSplitting_zIsbell : IsSplitting (zIsbellTopology TbeOp3110.ArensFort Bool) := by
  classical
  intro X _ g hg
  rw [continuous_generateFrom_iff]
  rintro S ⟨H, W, ⟨hHz, hHup, hHcomp⟩, hW, rfl⟩
  rw [isOpen_iff_forall_mem_open]
  intro x₀ hx₀
  let U₀ : Set TbeOp3110.ArensFort := {y : TbeOp3110.ArensFort | g (x₀, y) ∈ W}
  have hU₀ : U₀ ∈ H := hx₀
  have hnbhd : ∀ y : U₀, ∃ A : Set X, ∃ B : Set TbeOp3110.ArensFort,
      IsOpen A ∧ x₀ ∈ A ∧ B ∈ zOpenSets TbeOp3110.ArensFort Bool ∧ y.val ∈ B ∧
      ∀ a ∈ A, ∀ b ∈ B, g (a, b) ∈ W := by
    intro y
    have hmem : (x₀, y.val) ∈ g ⁻¹' W := y.property
    obtain ⟨A, B', hAo, hB'o, hxA, hyB', hAB'⟩ :=
      isOpen_prod_iff.mp (hg.isOpen_preimage W hW) x₀ y.val hmem
    cases hy : y.val with
    | infty =>
      have hinfB' : TbeOp3110.ArensFort.infty ∈ B' := hy ▸ hyB'
      refine ⟨A, B', hAo, hxA,
        mem_zOpenSets_of_isClopen (isClopen_of_isOpen_of_infty_mem hB'o hinfB'), hinfB',
        fun a ha b hb => hAB' ⟨ha, hb⟩⟩
    | pt m n =>
      refine ⟨A, {TbeOp3110.ArensFort.pt m n}, hAo, hxA,
        mem_zOpenSets_of_isClopen (isClopen_singleton_pt m n), rfl, ?_⟩
      intro a ha b hb
      rw [mem_singleton_iff] at hb
      exact hAB' ⟨ha, by rw [hb, ← hy]; exact hyB'⟩
  choose A B hAo hxA hBz hyB hAB using hnbhd
  let 𝒰 : Set (Set TbeOp3110.ArensFort) := range B
  have h𝒰z : ∀ U ∈ 𝒰, U ∈ zOpenSets TbeOp3110.ArensFort Bool := by
    rintro _ ⟨y, rfl⟩; exact hBz y
  have hU₀eq : ⋃₀ 𝒰 = U₀ := by
    ext y
    constructor
    · rintro ⟨_, ⟨y', rfl⟩, hyB'⟩
      exact hAB y' x₀ (hxA y') y hyB'
    · intro hy
      exact ⟨B ⟨y, hy⟩, ⟨⟨y, hy⟩, rfl⟩, hyB ⟨y, hy⟩⟩
  obtain ⟨ℱ, hℱsub, hℱH⟩ := hHcomp 𝒰 h𝒰z (hU₀eq.symm ▸ hU₀)
  have hpick : ∀ U : ℱ, ∃ y : U₀, B y = U.val := fun U => hℱsub U.val U.property
  choose yOf hyOf using hpick
  let Aint : Set X := ⋂ U : ℱ, A (yOf U)
  refine ⟨Aint, ?_, isOpen_iInter_of_finite (fun U => hAo (yOf U)),
    mem_iInter.mpr (fun U => hxA (yOf U))⟩
  intro x hx
  have hsub : (⋃ U ∈ ℱ, U) ⊆ {y : TbeOp3110.ArensFort | g (x, y) ∈ W} := by
    rintro y hy
    simp only [mem_iUnion] at hy
    rcases hy with ⟨U, hUmem, hyU⟩
    have hxA' : x ∈ A (yOf ⟨U, hUmem⟩) := mem_iInter.mp hx ⟨U, hUmem⟩
    have hyB' : y ∈ B (yOf ⟨U, hUmem⟩) := by rwa [hyOf ⟨U, hUmem⟩]
    exact hAB (yOf ⟨U, hUmem⟩) x hxA' y hyB'
  let fx : C(TbeOp3110.ArensFort, Bool) := ⟨fun y => g (x, y),
    hg.comp ((continuous_const : Continuous fun _ : TbeOp3110.ArensFort => x).prodMk
      continuous_id)⟩
  have hUxz : {y : TbeOp3110.ArensFort | g (x, y) ∈ W} ∈ zOpenSets TbeOp3110.ArensFort Bool :=
    ⟨fx, W, hW, rfl⟩
  exact hHup _ _ hℱH hUxz hsub

/-- Disproof of `QagtPartQ2.GeorgiouZIsbellTopologyRegular` (TBE-OP-4561). -/
theorem disproved : ¬ GeorgiouZIsbellTopologyRegular := by
  intro h
  exact not_regular_of_isSplitting_of_isOpen_openGH (zIsbellTopology TbeOp3110.ArensFort Bool)
    isSplitting_zIsbell isOpen_openGH_zIsbell (h TbeOp3110.ArensFort Bool inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp4561

end

end _Consolidated_006
