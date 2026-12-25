/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.CantorCombLocal
import TopologyByExample.OpenProblems.Resolved.FiniteToOneTools
import TopologyByExample.Theorems.DendriteFixed
import Mathlib.Tactic

/-!
# A continuum homogeneous for finite-to-one maps without a homogeneous partner

Cook asked (Houston Problem Book, Problem 150) whether every metric continuum which is homogeneous
with respect to finite-to-one surjections is equivalent, by finite-to-one surjections in both
directions, to a homogeneous continuum. The Cantor comb `X` shows that this is not so.

Let `a` and `b` be points of `X`, and let the first coordinate of `a` be at most `1/2`. The part
of `X` over `[2/3, 1]` is similar to `X`, and we map it onto `X` by the similarity. The part over
`[0, 2/3]` is first projected to the interval, which is a finite-to-one map, and then mapped to `X`
by a finite-to-one path which has the value `b` at the first coordinate of `a`. This gives a
finite-to-one surjection of `X` with `a ↦ b`; the other case is symmetric.

On the other hand the complement of the point `(1/3, 0)` in `X` contains infinitely many disjoint
relatively clopen sets, the segments attached there. If `g : Y → X` is a finite-to-one surjection,
then the complement of a finite set in `Y` has the same property, and this is impossible if `Y` is
a homogeneous locally connected continuum. All continuous images of `X` are locally connected.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.FiniteToOneHomogeneous

private instance : CompactSpace comb := isCompact_iff_compactSpace.1 isCompact_comb

/-- The point of the comb over the point `x` of the unit interval on the axis. -/
private def axisPoint (x : ℝ) (h : x ∈ Icc (0 : ℝ) 1) : comb := ⟨(x, 0), axis_mem h⟩

private instance : Nontrivial comb :=
  ⟨axisPoint 0 (by simp), axisPoint 1 (by simp), fun h ↦
    zero_ne_one (congrArg (fun p : comb ↦ p.val.1) h)⟩

private theorem finite_preimage {A : Set ℝ} (hA : A.Finite) :
    {p : comb | p.val.1 ∈ A}.Finite := by
  have : {p : comb | p.val.1 ∈ A} = ⋃ x ∈ A, {p : comb | p.val.1 = x} := by ext; simp
  rw [this]
  exact hA.biUnion fun x _ ↦ finite_fiber x

/-- Any point of the comb is mapped to any other by a finite-to-one surjection. -/
private theorem exists_map (a b : comb) : ∃ f : comb → comb, Continuous f ∧ Surjective f ∧
    (∀ y, (f ⁻¹' {y}).Finite) ∧ f a = b := by
  have : LocallyPathConnectedSpace comb := LocallyConnectedPaths.locallyPathConnectedSpace
  have : InjectivelyPathConnectedSpace comb := Peano.injectivelyPathConnectedSpace
  have ha := (comb_bounds a.property).1
  rcases le_total a.val.1 (1 / 2) with hle | hle
  · obtain ⟨p, hp, hpa, hpe, hpf⟩ := exists_path_left ha.1
      (show a.val.1 < 2 / 3 by linarith) b (axisPoint 0 (by simp))
    let F (q : comb) : ℝ × ℝ :=
      if q.val.1 ≤ 2 / 3 then (p q.val.1).val else (3 * q.val.1 - 2, 3 * q.val.2)
    have hF (q : comb) : F q ∈ comb := by
      by_cases h : q.val.1 ≤ 2 / 3
      · simp only [F, h, ite_true]; exact (p q.val.1).property
      · simp only [F, h, ite_false]; exact mem_of_right q.property (not_le.1 h).le
    have hFc : Continuous F := by
      refine Continuous.if_le (by fun_prop) (by fun_prop) (by fun_prop) continuous_const ?_
      intro q hq
      rw [hq, hpe, eq_zero_of_third q.property (Or.inr hq)]
      norm_num [axisPoint]
    refine ⟨fun q ↦ ⟨F q, hF q⟩, hFc.subtype_mk _, ?_, ?_, ?_⟩
    · rintro ⟨⟨x, y⟩, hw⟩
      have hx := (comb_bounds hw).1.1
      dsimp only at hx
      refine ⟨⟨_, right_mem hw⟩, Subtype.ext ?_⟩
      rcases hx.eq_or_lt with rfl | hx
      · have hy : y = 0 := by
          rcases hw with h | h
          · exact h.1
          · exact absurd h.bounds.1 (lt_irrefl _)
        simp [F, hpe, axisPoint, hy]
      · have h : ¬ (x + 2) / 3 ≤ 2 / 3 := by linarith
        simp only [F, h, ite_false]
        exact Prod.ext (by dsimp only; ring) (by dsimp only; ring)
    · intro w
      refine ((finite_preimage (hpf w)).union (t := {q | ¬ q.val.1 ≤ 2 / 3 ∧ F q = w.val})
        (Set.Subsingleton.finite ?_)).subset ?_
      · rintro q ⟨hq, hq'⟩ q' ⟨hr, hr'⟩
        have h := hq'.trans hr'.symm
        simp only [F, hq, hr, ite_false, Prod.mk.injEq] at h
        exact Subtype.ext (Prod.ext (by linarith) (by linarith))
      · intro q hq
        have hq : F q = w.val := congrArg Subtype.val hq
        by_cases h : q.val.1 ≤ 2 / 3
        · refine Or.inl ⟨⟨(comb_bounds q.property).1.1, h⟩, ?_⟩
          simp only [F, h, ite_true] at hq
          exact Subtype.ext hq
        · exact Or.inr ⟨h, hq⟩
    · have h : a.val.1 ≤ 2 / 3 := by linarith
      refine Subtype.ext ?_
      simp only [F, h, ite_true, hpa]
  · obtain ⟨p, hp, hpe, hpa, hpf⟩ := exists_path_right (show 1 / 3 < a.val.1 by linarith)
      ha.2 (axisPoint 1 (by simp)) b
    let F (q : comb) : ℝ × ℝ :=
      if q.val.1 ≤ 1 / 3 then (3 * q.val.1, 3 * q.val.2) else (p q.val.1).val
    have hF (q : comb) : F q ∈ comb := by
      by_cases h : q.val.1 ≤ 1 / 3
      · simp only [F, h, ite_true]; exact mem_of_left q.property h
      · simp only [F, h, ite_false]; exact (p q.val.1).property
    have hFc : Continuous F := by
      refine Continuous.if_le (by fun_prop) (by fun_prop) (by fun_prop) continuous_const ?_
      intro q hq
      rw [hq, hpe, eq_zero_of_third q.property (Or.inl hq)]
      simp [axisPoint]
    refine ⟨fun q ↦ ⟨F q, hF q⟩, hFc.subtype_mk _, ?_, ?_, ?_⟩
    · rintro ⟨⟨x, y⟩, hw⟩
      have hx := (comb_bounds hw).1.2
      dsimp only at hx
      refine ⟨⟨_, left_mem hw⟩, Subtype.ext ?_⟩
      have h : x / 3 ≤ 1 / 3 := by linarith
      simp only [F, h, ite_true]
      exact Prod.ext (by dsimp only; ring) (by dsimp only; ring)
    · intro w
      refine ((finite_preimage (hpf w)).union (t := {q | q.val.1 ≤ 1 / 3 ∧ F q = w.val})
        (Set.Subsingleton.finite ?_)).subset ?_
      · rintro q ⟨hq, hq'⟩ q' ⟨hr, hr'⟩
        have h := hq'.trans hr'.symm
        simp only [F, hq, hr, ite_true, Prod.mk.injEq] at h
        exact Subtype.ext (Prod.ext (by linarith) (by linarith))
      · intro q hq
        have hq : F q = w.val := congrArg Subtype.val hq
        by_cases h : q.val.1 ≤ 1 / 3
        · exact Or.inr ⟨h, hq⟩
        · refine Or.inl ⟨⟨(not_le.1 h).le, (comb_bounds q.property).1.2⟩, ?_⟩
          simp only [F, h, ite_false] at hq
          exact Subtype.ext hq
    · have h : ¬ a.val.1 ≤ 1 / 3 := by linarith
      refine Subtype.ext ?_
      simp only [F, h, ite_false, hpa]

/-! ### The segments attached at `(1/3, 0)` -/

/-- The segment of slope `n + 1` attached at `(1/3, 0)`, without that point. -/
private def tooth (n : ℕ) : Set comb :=
  {p | p.val.1 < 2 / 3 ∧ |p.val.2 - (n + 1) * (p.val.1 - 1 / 3)| < (p.val.1 - 1 / 3) / 2}

private theorem mem_tooth {n : ℕ} {p : comb} (h : p ∈ tooth n) :
    1 / 3 < p.val.1 ∧ p.val.1 ≤ 7 / 12 ∧ p.val.2 = (n + 1) * (p.val.1 - 1 / 3) := by
  obtain ⟨h1, h2⟩ := h
  have h3 : 0 < p.val.1 - 1 / 3 := by linarith [(abs_nonneg _).trans_lt h2]
  rw [abs_lt] at h2
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  rcases p.property with ⟨h, -⟩ | h
  · rw [h] at h2
    nlinarith
  · rcases h.cases with h | h | h
    · linarith [h.1]
    · obtain ⟨-, h4, m, hm, h5⟩ := id h
      have h6 : (1 : ℝ) ≤ m := by exact_mod_cast hm
      have h7 : m = n + 1 := by
        rw [h5] at h2
        have h8 : (m : ℝ) < n + 1 + 1 := by
          by_contra! hc
          nlinarith
        have h9 : (n + 1 : ℝ) < m + 1 := by
          by_contra! hc
          nlinarith
        norm_cast at h8 h9
        omega
      subst h7
      push_cast at h5
      have h8 : p.val.1 - 1 / 3 ≤ p.val.2 := by nlinarith
      exact ⟨by linarith, by nlinarith, h5⟩
    · linarith [h.1]

private theorem isOpen_tooth (n : ℕ) : IsOpen (tooth n) := by
  have h1 : Continuous fun p : comb ↦ p.val.1 := by fun_prop
  have h2 : Continuous fun p : comb ↦ p.val.2 := by fun_prop
  exact (isOpen_lt h1 continuous_const).inter (isOpen_lt
    (h2.sub (continuous_const.mul (h1.sub continuous_const))).abs
    ((h1.sub continuous_const).div_const 2))

private theorem tooth_nonempty (n : ℕ) : (tooth n).Nonempty := by
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have hb : Base (1 / 3 + 1 / (4 * (n + 1 : ℝ) ^ 2)) (1 / (4 * (n + 1 : ℝ))) := by
    refine ⟨by linarith [show 0 < 1 / (4 * (n + 1 : ℝ) ^ 2) by positivity], le_of_eq ?_,
      n + 1, by omega, ?_⟩
    · field_simp; ring
    · push_cast; field_simp; ring
  refine ⟨⟨(1 / 3 + 1 / (4 * (n + 1 : ℝ) ^ 2), 1 / (4 * (n + 1 : ℝ))), Or.inr (.base hb)⟩,
    hb.bounds.1, ?_⟩
  obtain ⟨h1, -⟩ := hb
  dsimp only
  rw [show (1 / (4 * (n + 1 : ℝ)) - (n + 1) * (1 / 3 + 1 / (4 * (n + 1 : ℝ) ^ 2) - 1 / 3)) = 0 by
    field_simp; ring, abs_zero]
  linarith

private theorem tooth_disjoint : Pairwise (Disjoint on tooth) := by
  intro m n hmn
  refine disjoint_left.2 fun p hp hq ↦ hmn ?_
  obtain ⟨h1, -, h2⟩ := mem_tooth hp
  obtain ⟨-, -, h3⟩ := mem_tooth hq
  have h4 := mul_right_cancel₀ (sub_pos.2 h1).ne' (h2.symm.trans h3)
  exact_mod_cast add_right_cancel h4

private theorem closure_tooth (n : ℕ) :
    closure (tooth n) ⊆ tooth n ∪ {axisPoint (1 / 3) (by norm_num)} := by
  have h1 : Continuous fun p : comb ↦ p.val.1 := by fun_prop
  have h2 : Continuous fun p : comb ↦ p.val.2 := by fun_prop
  have hc : IsClosed {p : comb | 1 / 3 ≤ p.val.1 ∧ p.val.1 ≤ 7 / 12 ∧
      p.val.2 = (n + 1) * (p.val.1 - 1 / 3)} :=
    (isClosed_le continuous_const h1).inter ((isClosed_le h1 continuous_const).inter
      (isClosed_eq h2 (continuous_const.mul (h1.sub continuous_const))))
  intro p hp
  have hsub : tooth n ⊆ {p : comb | 1 / 3 ≤ p.val.1 ∧ p.val.1 ≤ 7 / 12 ∧
      p.val.2 = (n + 1) * (p.val.1 - 1 / 3)} :=
    fun p hp ↦ ⟨(mem_tooth hp).1.le, (mem_tooth hp).2⟩
  obtain ⟨h1, h2, h3⟩ := closure_minimal hsub hc hp
  rcases h1.eq_or_lt with h | h
  · refine Or.inr (Subtype.ext (Prod.ext h.symm ?_))
    rw [h3, ← h]
    simp [axisPoint]
  · refine Or.inl ⟨by linarith, ?_⟩
    rw [h3, sub_self, abs_zero]
    linarith

/-! ### The theorem -/

/-- Cook's Problem 150 for finite-to-one maps has a negative answer: there is a metric continuum
which is homogeneous with respect to finite-to-one surjections, but not equivalent by
finite-to-one surjections to any homogeneous metric continuum. -/
public theorem op4199 :
    ¬ HoustonAndNadlerContinua.CookFiniteToOneHomogeneousFiniteToOneEquivalentHomogeneous := by
  intro H
  obtain ⟨Y, _, f, g, hY, hhom, hf, hfs, -, hg, hgs, hgf⟩ := H comb
    ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩ exists_map
  obtain ⟨⟨hnt, hYc, hYcon, hYT2⟩, -⟩ := hY
  have : LocallyConnectedSpace Y :=
    (hf.isClosedMap.isQuotientMap hf hfs).isCoinducing.locallyConnectedSpace
  refine not_isHomogeneousSpace (hgf (axisPoint (1 / 3) (by norm_num)))
    (W := fun n ↦ g ⁻¹' tooth n) (fun n ↦ (isOpen_tooth n).preimage hg)
    (fun n ↦ (tooth_nonempty n).preimage hgs)
    (fun m n hmn ↦ (tooth_disjoint hmn).preimage g) (fun n ↦ ?_) hhom
  rw [← preimage_union]
  exact (hg.closure_preimage_subset _).trans (preimage_mono (closure_tooth n))

end TopologyByExample.OpenProblems.Resolved.FiniteToOneHomogeneous
