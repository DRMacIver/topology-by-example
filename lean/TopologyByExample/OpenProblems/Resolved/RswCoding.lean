/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.CodedCuts
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Spaces.RSWPol
import TopologyByExample.Theorems.Consolidated.Sweep30Part03
import Mathlib.Topology.Algebra.Indicator
import Mathlib.Tactic.Choose

/-!
# Realizing the Rubin–Schori–Walsh–Pol obstruction in an abelian group

Discard the countable isolated part of the Rubin–Schori–Walsh–Pol
space. On its remaining closed subspace, each successive coordinate
of the selected point is lower semicontinuous over the Cantor code
and the preceding coordinates. Indeed, the candidates with the next
coordinate at most r form a compact set, and its projection misses
each prefix whose chosen next coordinate exceeds r.

This codes all the selected coordinates. Compact separation then
codes every continuous nonnegative real function on the slice.
We apply the group realization theorem to Urysohn functions of
the pairs of closed sets witnessing strong infinite dimension.
Pulling back partitions on the product group would contradict
the choice of those pairs.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CodedGroups

open PolishSpaces RSWPol

private def Tests {X K : Type} [TopologicalSpace X] [TopologicalSpace K] (p : X → K) : Prop :=
  ∀ x z, p x ≠ z → ∃ g : K → ℝ, Continuous g ∧ Coded (g ∘ p) ∧
    0 < g (p x) ∧ g z < 0

private theorem tests_prod {X K L : Type} [TopologicalSpace X] [TopologicalSpace K]
    [TopologicalSpace L] {p : X → K} {q : X → L} (hp : Tests p) (hq : Tests q) :
    Tests (fun x ↦ (p x, q x)) := by
  rintro x ⟨y, z⟩ h
  by_cases he : p x = y
  · obtain ⟨g, hg, hc, hx, hz⟩ := hq x z (fun e ↦ h (Prod.ext he e))
    exact ⟨g ∘ Prod.snd, hg.comp continuous_snd, hc, hx, hz⟩
  obtain ⟨g, hg, hc, hx, hy⟩ := hp x y he
  exact ⟨g ∘ Prod.fst, hg.comp continuous_fst, hc, hx, hy⟩

private theorem tests_separated {X K : Type} [TopologicalSpace X] [TopologicalSpace K]
    [TotallySeparatedSpace K] {p : X → K} (hp : Continuous p) : Tests p := by
  intro x z h
  obtain ⟨U, hu, hx, hz⟩ := exists_isClopen_of_totally_separated h
  let g (t : K) := U.indicator (fun _ ↦ (2 : ℝ)) t - 1
  have hg : Continuous g := (hu.continuous_indicator continuous_const).sub continuous_const
  refine ⟨g, hg, .finite _ (hg.comp hp) ?_, ?_, ?_⟩
  · refine ((finite_singleton (1 : ℝ)).insert (-1)).subset ?_
    rintro _ ⟨y, rfl⟩
    by_cases hy : p y ∈ U <;> norm_num [g, hy]
  · norm_num [g, hx]
  · change z ∉ U at hz
    norm_num [g, hz]

private theorem tests_cube {X I : Type} [TopologicalSpace X] (p : X → I → unitInterval)
    (hp : ∀ i, Coded (fun x ↦ (p x i : ℝ))) : Tests p := by
  intro x z h
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  have hne : (p x i : ℝ) ≠ (z i : ℝ) := fun e ↦ hi (Subtype.ext e)
  have hc : Continuous (fun u : I → unitInterval ↦ (u i : ℝ)) :=
    continuous_subtypeVal.comp (continuous_apply i)
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · obtain ⟨r, h₁, h₂⟩ := exists_between hlt
    exact ⟨fun u ↦ r - (u i : ℝ), continuous_const.sub hc,
      (hp i).map (continuous_const.sub continuous_id), sub_pos.mpr h₁, sub_neg.mpr h₂⟩
  obtain ⟨r, h₁, h₂⟩ := exists_between hgt
  exact ⟨fun u ↦ (u i : ℝ) - r, hc.sub continuous_const,
    (hp i).map (continuous_id.sub continuous_const), sub_pos.mpr h₂, sub_neg.mpr h₁⟩

private def slice : Set RSWSpace := {x | x.val.2.2 = s₀}

private theorem slice_closed : IsClosed slice :=
  isClosed_eq ((continuous_snd.comp continuous_snd).comp continuous_subtypeVal) continuous_const

private theorem slice_strong : ¬ WeaklyInfiniteDimensionalSpace slice := by
  intro hw
  apply rswSpace_not_weaklyInfiniteDimensional
  let := metrizableSpaceMetric RSWSpace
  let F : ℕ → Set RSWSpace := fun n ↦ Nat.casesOn n slice (fun j ↦ {rswIso j})
  refine Solutions.Sweep30F1Toolkit.weaklyInfiniteDimensional_of_countable_isClosed_union
    (F := F) ?_ ?_ ?_
  · rintro (_ | j)
    · exact slice_closed
    exact isClosed_singleton
  · refine eq_univ_of_forall fun y ↦ ?_
    rcases y.property with h | ⟨j, hj⟩
    · exact mem_iUnion.mpr ⟨0, h.1⟩
    exact mem_iUnion.mpr ⟨j + 1, show y = rswIso j from Subtype.ext hj.symm⟩
  · rintro (_ | j)
    · exact hw
    change WeaklyInfiniteDimensionalSpace ({rswIso j} : Set RSWSpace)
    exact weaklyInfiniteDimensional_of_subsingleton

private def proj (x : slice) : AmbY := x.val.val

private theorem proj_embedding : IsEmbedding proj :=
  IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal

private theorem in_slice (x : slice) : proj x ∈ M₀ := by
  rcases x.val.property with h | ⟨j, hj⟩
  · exact h
  exact False.elim (sIso_ne_s₀ j
    ((congrArg (fun t : AmbY ↦ t.2.2) hj).trans x.property))

private theorem cant_tests : Tests (fun x ↦ (proj x).2.1) :=
  tests_separated (continuous_fst.comp (continuous_snd.comp proj_embedding.continuous))

private theorem coded_coord (n : ℕ) : Coded (fun x ↦ ((proj x).1 n : ℝ)) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    refine Coded.of_cuts
      (continuous_subtypeVal.comp ((continuous_apply n).comp
        (continuous_fst.comp proj_embedding.continuous))) (fun x ↦ ((proj x).1 n).property.1) ?_
    intro x r _ hr
    let B := {p : HC × CantorCode | p ∈ XSet ∧ (p.1 n : ℝ) ≤ r}
    let P : HC × CantorCode → (Fin n → unitInterval) × CantorCode :=
      fun z ↦ (fun i ↦ z.1 i.val, z.2)
    let u (y : slice) := P ((proj y).1, (proj y).2.1)
    have hP : Continuous P :=
      (continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_fst).prodMk continuous_snd
    have hb : IsCompact (P '' B) :=
      (isClosed_XSet.inter (isClosed_le
        (continuous_subtypeVal.comp ((continuous_apply n).comp continuous_fst))
        continuous_const)).isCompact.image hP
    have hbad : u x ∉ P '' B := by
      rintro ⟨⟨v, c⟩, ⟨hs, hh⟩, he⟩
      have hcode : c = (proj x).2.1 := congrArg Prod.snd he
      subst c
      have hp (i : ℕ) (hi : i < n) : v i = (proj x).1 i :=
        congrFun (congrArg Prod.fst he) ⟨i, hi⟩
      exact (not_le_of_gt hr) (((in_slice x).2.2.2 v (mem_iInter.mpr hs.2) n hp).trans hh)
    have ht : Tests u := tests_prod
      (tests_cube (fun y (i : Fin n) ↦ (proj y).1 i.val) fun i ↦ ih i.val i.isLt) cant_tests
    obtain ⟨g, -, hgc, hx, hs⟩ := compact_test hb u x
      (fun z hz ↦ ht x z (fun he ↦ hbad (he.symm ▸ hz)))
    refine ⟨_, hgc, hx, fun y hy ↦ hs _ ?_⟩
    have hm := in_slice y
    exact ⟨((proj y).1, (proj y).2.1), ⟨⟨hm.2.1, mem_iInter.mp hm.2.2.1⟩, hy⟩, rfl⟩

private theorem coded_nonnegative {f : slice → ℝ} (hf : Continuous f) (hn : ∀ x, 0 ≤ f x) :
    Coded f := by
  have : TotallySeparatedSpace ConvSeq := totallySeparatedSpace_convSeq
  have : CompactSpace ConvSeq := isCompact_iff_compactSpace.mp isClosed_convSeqSet.isCompact
  have ht : Tests proj := tests_prod (tests_cube (fun x ↦ (proj x).1) coded_coord)
    (tests_prod cant_tests (tests_separated (continuous_snd.comp
      (continuous_snd.comp proj_embedding.continuous))))
  refine Coded.of_cuts hf hn ?_
  intro x r _ hr
  let A := {y | f y ≤ r}
  have ha : IsClosed A := isClosed_le hf continuous_const
  have hx : proj x ∉ closure (proj '' A) := by
    intro h
    have he : x ∈ closure A := by
      rw [proj_embedding.closure_eq_preimage_closure_image]
      exact h
    rw [ha.closure_eq] at he
    exact (not_le_of_gt hr) he
  obtain ⟨g, -, hgc, hp, hs⟩ := compact_test
    (isClosed_closure (s := proj '' A)).isCompact proj x
    (fun z hz ↦ ht x z (fun he ↦ hx (he.symm ▸ hz)))
  exact ⟨_, hgc, hp, fun y hy ↦ hs _ (subset_closure (mem_image_of_mem proj hy))⟩

private theorem represent_pair (A B : Set slice) (h : IsClosed A ∧ IsClosed B ∧ Disjoint A B) :
    ∃ f : slice → ℝ, Nonempty (Representation f) ∧
      (∀ x ∈ A, f x = 0) ∧ (∀ x ∈ B, f x = 1) := by
  let := metrizableSpaceMetric slice
  obtain ⟨f, h₀, h₁, hf⟩ := exists_continuous_zero_one_of_isClosed h.1 h.2.1 h.2.2
  exact ⟨f, (coded_nonnegative f.continuous (fun x ↦ (hf x).1)).represent, h₀, h₁⟩

/-- A strongly infinite-dimensional Polish abelian group with enough continuous
integer homomorphisms to distinguish any two points. -/
theorem exists_strong_group : ∃ H : IntegerSeparated, ¬ WeaklyInfiniteDimensionalSpace H.G := by
  by_contra! hall
  apply slice_strong
  refine ⟨fun A B hAB ↦ ?_⟩
  choose f hf ha hb using fun n ↦ represent_pair (A n) (B n) (hAB n)
  let R (n) := Classical.choice (hf n)
  let H := product (fun n ↦ (R n).H)
  let u : slice → H.G := fun x n ↦ (R n).u x
  have hu : Continuous u := continuous_pi fun n ↦ (R n).hu
  let q (n : ℕ) (z : H.G) := (R n).q (z n)
  have hq (n : ℕ) : Continuous (q n) := (R n).hq.comp (continuous_apply n)
  let C (n) := {z | q n z = 0}
  let D (n) := {z | q n z = 1}
  have hcd (n) : IsClosed (C n) ∧ IsClosed (D n) ∧ Disjoint (C n) (D n) :=
    ⟨isClosed_eq (hq n) continuous_const, isClosed_eq (hq n) continuous_const,
      Set.disjoint_left.mpr fun z h₀ h₁ ↦
        zero_ne_one ((show q n z = 0 from h₀).symm.trans h₁)⟩
  obtain ⟨L, hl, hem⟩ := (hall H).out C D hcd
  refine ⟨fun n ↦ u ⁻¹' L n, fun n ↦ ?_, ?_⟩
  · obtain ⟨hc, U, V, ho, hv, hd, hcu, hdv, he⟩ := hl n
    refine ⟨hc.preimage hu, u ⁻¹' U, u ⁻¹' V, ho.preimage hu, hv.preimage hu,
      hd.preimage u, ?_, ?_, ?_⟩
    · exact fun x hx ↦ hcu (((R n).eqn x).trans (ha n x hx))
    · exact fun x hx ↦ hdv (((R n).eqn x).trans (hb n x hx))
    rw [← preimage_union, he, preimage_compl]
  rw [← preimage_iInter, hem, preimage_empty]

end TopologyByExample.OpenProblems.Resolved.CodedGroups
