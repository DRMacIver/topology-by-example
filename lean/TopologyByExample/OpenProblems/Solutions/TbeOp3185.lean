/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# TBE-OP-3185: the convergent sequence `ω + 1` and discrete selectivity of `C_p(X, [0, 1])`

We disprove `QagtPartQ3.TkachukSimpleSpaceCpIDiscretelySelectiveIffNotPSpace`, the statement of
Problem 42 of V. V. Tkachuk, *`C_p`-theory in 2022*, Questions and Answers in General Topology 41
(2023), as printed there (p. 105): for every Tychonoff space `X` with a unique non-isolated point,
`C_p(X, [0, 1])` is discretely selective if and only if `X` is not a `P`-space. The printed
statement carries no cardinality hypothesis on `X`, and is formalized that way.

The convergent sequence `ω + 1`, here `OnePoint ℕ`, refutes it:

* `OnePoint ℕ` is compact Hausdorff, hence Tychonoff, and `∞` is its only non-isolated point;
* it is not a `P`-space: the sets `{n}ᶜ` are open and their intersection is `{∞}`, which is not;
* `C_p(OnePoint ℕ, [0, 1])` is not discretely selective. Let `U n` be the set of `f` with
  `f ∞ < 1` and `f y > 1 - 1 / (n + 1)` for `y = ∞` and for `y = k`, `k ≤ n`. It is open, and it
  contains a constant function. Every selection `f n ∈ U n` converges pointwise to the constant
  function `1`, which lies in no `U n`, so the range of the selection is not closed.

The second part is the special case, written out directly, of the fact that a first-countable
discretely selective space is discrete (Proposition 5.2(b) of Tkachuk's survey, which cites it
from earlier work): `C_p(ω + 1, [0, 1])` is metrizable and not discrete. The argument uses only
that `ω + 1` is countable and not discrete; it says nothing about uncountable `X`. The refutation
of the printed statement by `ω + 1` is recorded in the problem's catalogue notes. The survey's
text was read directly; the short argument above is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3185

open TopologyByExample.OpenProblems

/-- In `ω + 1 = OnePoint ℕ`, the point at infinity is not isolated. -/
theorem not_isOpen_singleton_infty : ¬ IsOpen ({OnePoint.infty} : Set (OnePoint ℕ)) := by
  rw [OnePoint.isOpen_iff_of_mem (mem_singleton _)]
  rintro ⟨-, h⟩
  have hu : ((↑) ⁻¹' ({OnePoint.infty} : Set (OnePoint ℕ)))ᶜ = (univ : Set ℕ) := by
    ext n
    simp
  rw [hu] at h
  exact noncompact_univ ℕ h

/-- In `ω + 1 = OnePoint ℕ`, every natural number is an isolated point. -/
theorem isOpen_singleton_coe (n : ℕ) : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  rw [← image_singleton]
  exact OnePoint.isOpen_image_coe.2 (isOpen_discrete _)

/-- In `ω + 1 = OnePoint ℕ`, the point at infinity is the unique point whose singleton is not
open. -/
theorem existsUnique_not_isOpen_singleton :
    ∃! p : OnePoint ℕ, ¬ IsOpen ({p} : Set (OnePoint ℕ)) := by
  refine ⟨OnePoint.infty, not_isOpen_singleton_infty, fun p hp => ?_⟩
  induction p using OnePoint.rec with
  | infty => rfl
  | coe n => exact absurd (isOpen_singleton_coe n) hp

/-- `ω + 1 = OnePoint ℕ` is not a `P`-space. -/
theorem not_isPSpace : ¬ IsPSpace (OnePoint ℕ) := by
  intro h
  have hinter : (⋂ n : ℕ, ({(n : OnePoint ℕ)}ᶜ : Set (OnePoint ℕ))) = {OnePoint.infty} := by
    ext p
    induction p using OnePoint.rec with
    | infty => simp
    | coe m => simp
  have hopen := h (fun n => ({(n : OnePoint ℕ)}ᶜ : Set (OnePoint ℕ)))
    (fun _ => isOpen_compl_singleton)
  rw [hinter] at hopen
  exact not_isOpen_singleton_infty hopen

/-- Evaluation at a point, as a real-valued map on `C_p(X, [0, 1])`, is continuous. -/
theorem continuous_eval {X : Type} [TopologicalSpace X] (y : X) :
    Continuous fun f : QagtPartQ3.CpUnitInterval X => ((f.val y : Set.Icc (0 : ℝ) 1) : ℝ) :=
  continuous_subtypeVal.comp ((continuous_apply y).comp continuous_subtypeVal)

/-- The value of `f ∈ C_p(ω + 1, [0, 1])` at `y`, as a real number. -/
abbrev ev (f : QagtPartQ3.CpUnitInterval (OnePoint ℕ)) (y : OnePoint ℕ) : ℝ :=
  ((f.val y : Set.Icc (0 : ℝ) 1) : ℝ)

/-- The `n`-th open set: functions below `1` at `∞` and above `1 - 1 / (n + 1)` at the points
`∞, 0, …, n`. -/
def openSeq (n : ℕ) : Set (QagtPartQ3.CpUnitInterval (OnePoint ℕ)) :=
  {f | ev f OnePoint.infty < 1} ∩ {f | 1 - 1 / ((n : ℝ) + 1) < ev f OnePoint.infty} ∩
    ⋂ k ∈ Finset.range (n + 1), {f | 1 - 1 / ((n : ℝ) + 1) < ev f (k : OnePoint ℕ)}

/-- The sets `openSeq n` are open. -/
theorem isOpen_openSeq (n : ℕ) : IsOpen (openSeq n) := by
  refine ((isOpen_lt (continuous_eval _) continuous_const).inter
    (isOpen_lt continuous_const (continuous_eval _))).inter ?_
  exact isOpen_biInter_finset fun k _ => isOpen_lt continuous_const (continuous_eval _)

/-- The constant function with value `c ∈ [0, 1]`, as a point of `C_p(X, [0, 1])`. -/
def constFun {X : Type} [TopologicalSpace X] (c : Set.Icc (0 : ℝ) 1) :
    QagtPartQ3.CpUnitInterval X :=
  ⟨fun _ => c, continuous_const⟩

/-- The sets `openSeq n` are nonempty: each contains a constant function. -/
theorem openSeq_nonempty (n : ℕ) : (openSeq n).Nonempty := by
  have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hpos : 0 < 1 / (2 * ((n : ℝ) + 1)) := by positivity
  have hlt : 1 / (2 * ((n : ℝ) + 1)) < 1 / ((n : ℝ) + 1) :=
    one_div_lt_one_div_of_lt hn (by linarith)
  have hle : 1 / ((n : ℝ) + 1) ≤ 1 := by
    rw [div_le_one hn]
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith
  set c : ℝ := 1 - 1 / (2 * ((n : ℝ) + 1)) with hc
  have h1 : c < 1 := by linarith
  have h2 : 1 - 1 / ((n : ℝ) + 1) < c := by linarith
  have h0 : 0 ≤ c := by linarith
  refine ⟨constFun ⟨c, h0, h1.le⟩, ⟨h1, h2⟩, ?_⟩
  simp only [mem_iInter]
  exact fun _ _ => h2

/-- Any selection from the sets `openSeq n` converges to the constant function `1`. -/
theorem tendsto_of_mem_openSeq (x : ℕ → QagtPartQ3.CpUnitInterval (OnePoint ℕ))
    (hx : ∀ n, x n ∈ openSeq n) :
    Tendsto x atTop (𝓝 (constFun ⟨1, zero_le_one, le_rfl⟩)) := by
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro y
  rw [tendsto_subtype_rng]
  have hlow : Tendsto (fun n : ℕ => 1 - 1 / ((n : ℝ) + 1)) atTop (𝓝 1) := by
    simpa using tendsto_one_div_add_atTop_nhds_zero_nat.const_sub (1 : ℝ)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds ?_ ?_
  · induction y using OnePoint.rec with
    | infty => exact Eventually.of_forall fun n => (hx n).1.2.le
    | coe m =>
      filter_upwards [eventually_ge_atTop m] with n hn
      have := (hx n).2
      simp only [mem_iInter] at this
      exact (this m (Finset.mem_range.2 (by omega))).le
  · exact Eventually.of_forall fun n => ((x n).val y).property.2

/-- `C_p(ω + 1, [0, 1])` is not discretely selective. -/
theorem not_isDiscretelySelective :
    ¬ QagtPartQ3.IsDiscretelySelective (QagtPartQ3.CpUnitInterval (OnePoint ℕ)) := by
  intro h
  obtain ⟨x, hx, hclosed, -⟩ := h openSeq fun n => ⟨isOpen_openSeq n, openSeq_nonempty n⟩
  obtain ⟨m, hm⟩ := hclosed.mem_of_tendsto (tendsto_of_mem_openSeq x hx)
    (Eventually.of_forall fun n => mem_range_self n)
  have h1 := (hx m).1.1
  rw [hm] at h1
  exact lt_irrefl (1 : ℝ) h1

/-- **TBE-OP-3185** (negative answer to the statement as printed): the convergent sequence
`ω + 1` is a Tychonoff space with a unique non-isolated point that is not a `P`-space, while
`C_p(ω + 1, [0, 1])` is not discretely selective. -/
theorem disproved : ¬ QagtPartQ3.TkachukSimpleSpaceCpIDiscretelySelectiveIffNotPSpace := by
  intro h
  exact not_isDiscretelySelective
    ((h (OnePoint ℕ) inferInstance existsUnique_not_isOpen_singleton).2 not_isPSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp3185
