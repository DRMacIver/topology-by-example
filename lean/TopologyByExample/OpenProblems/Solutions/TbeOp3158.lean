/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3157.Expansion
public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# TBE-OP-3158: a crowded countably compact space whose `C_p(X, [0, 1])` fails the Banakh property

We prove `disproved : ¬ TkachukCrowdedCountablyCompactCpIBanakh`, the negative answer to
Problem 86 of Tkachuk's survey *C_p-theory in 2022* (Questions and Answers in General Topology
41 (2023)): there is a nonempty crowded countably compact Tychonoff space `X` such that
`C_p(X, [0, 1])` does not have the Banakh property (B).

Using the same crowded countably compact Tychonoff space `TbeOp3157.Space` (whose countable
subsets all admit point-finite clopen expansions by `TbeOp3157.pointFinite_clopen`), the
finite-coordinate clipping argument of Krupski, Kucharski and Marciszewski adapts verbatim to
`[0, 1]`-valued continuous functions: clamping outside the clopen expansion `O n` to `[0, 1/(n+1)]`
produces a sequence converging pointwise to `0` in `C_p(X, [0, 1])` that escapes every member of
a given countable family of closed nowhere dense sets.

## References

* I. Juhász, J. van Mill, *Countably compact spaces all countable subsets of which are scattered*,
  Comment. Math. Univ. Carolin. 22 (1981), 851–855.
* M. Krupski, K. Kucharski, W. Marciszewski, *Characterizing function spaces which have the
  property (B) of Banakh*, RACSAM 119 (2025), Art. 75 (arXiv:2407.18618), Theorem 1.1.
* A. V. Osipov, *The κ-Fréchet–Urysohn property for C_p(X) is equivalent to Baireness of B_1(X)*,
  arXiv:2501.06898v2, Corollary 3.2 and Proposition 3.6.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp3157

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3158

private abbrev I01 := Set.Icc (0 : ℝ) 1

private abbrev Y := CpUnitInterval TbeOp3157.Space

private def zeroI : I01 := ⟨0, le_rfl, zero_le_one⟩

private def zeroMap : Y := ⟨fun _ ↦ zeroI, continuous_const⟩

private def bound (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem bound_pos (n : ℕ) : 0 < bound n := by
  unfold bound
  positivity

private theorem continuous_eval (x : TbeOp3157.Space) : Continuous (fun f : Y ↦ (f.val x).val) :=
  continuous_subtypeVal.comp ((continuous_apply x).comp continuous_subtypeVal)

private theorem exists_finite_of_mem_nhds {f : Y} {U : Set Y} (hU : U ∈ 𝓝 f) :
    ∃ T : Set TbeOp3157.Space, T.Finite ∧
      ∃ V : TbeOp3157.Space → Set I01, (∀ x, V x ∈ 𝓝 (f.val x)) ∧
        ∀ g : Y, (∀ x ∈ T, g.val x ∈ V x) → g ∈ U := by
  rw [nhds_subtype_eq_comap, mem_comap] at hU
  obtain ⟨W, hW, hWU⟩ := hU
  rw [nhds_pi, Filter.mem_pi'] at hW
  obtain ⟨T, V, hV, hVW⟩ := hW
  refine ⟨T, T.finite_toSet, V, hV, fun g hg ↦ hWU (hVW ?_)⟩
  intro x hx
  exact hg x hx

private theorem stage {F : Set Y} (hF : IsClosed F ∧ IsNowhereDense F)
    (n : ℕ) (P : Finset TbeOp3157.Space) :
    ∃ f : Y, ∃ T : Finset TbeOp3157.Space, (∀ x ∈ P, (f.val x).val < bound n) ∧
      ∀ g : Y, (∀ x ∈ T, g.val x = f.val x) → g ∉ F := by
  classical
  let O := ⋂ x ∈ (P : Set TbeOp3157.Space), {g : Y | (g.val x).val < bound n}
  have ho : IsOpen O := P.finite_toSet.isOpen_biInter fun x _ ↦
    isOpen_lt (continuous_eval x) continuous_const
  have hz : zeroMap ∈ O := mem_iInter₂.mpr fun x _ ↦ by
    change (0 : ℝ) < bound n
    exact bound_pos n
  have hcomp : IsOpen Fᶜ ∧ Dense Fᶜ := by
    refine ⟨hF.1.isOpen_compl, ?_⟩
    rw [← interior_eq_empty_iff_dense_compl]
    have hnd : interior (closure F) = ∅ := hF.2
    rwa [hF.1.closure_eq] at hnd
  obtain ⟨f, hf, hsmall⟩ := hcomp.2.exists_mem_open ho ⟨_, hz⟩
  obtain ⟨T, ht, V, hV, hsub⟩ := exists_finite_of_mem_nhds (hcomp.1.mem_nhds hf)
  refine ⟨f, ht.toFinset, mem_iInter₂.mp hsmall, fun g h ↦ hsub g fun x hx ↦ ?_⟩
  rw [h x (ht.mem_toFinset.mpr hx)]
  exact mem_of_mem_nhds (hV x)

open Classical in
private def history (T : ℕ → Finset TbeOp3157.Space → Finset TbeOp3157.Space) :
    ℕ → Finset TbeOp3157.Space
  | 0 => ∅
  | n + 1 => history T n ∪ T n (history T n)

private def clip (n : ℕ) (r : I01) : I01 :=
  ⟨min r.val (bound n), le_min r.property.1 (bound_pos n).le,
    (min_le_left _ _).trans r.property.2⟩

private theorem continuous_clip (n : ℕ) : Continuous (clip n) :=
  (continuous_subtypeVal.min continuous_const).subtype_mk _

private theorem not_banakh : ¬ HasBanakhProp Y := by
  classical
  rintro ⟨F, hF, habsorb⟩
  choose f T hsmall havoid using fun n P ↦ stage (hF n) n P
  let P := history T
  have hstep (n : ℕ) : P (n + 1) = P n ∪ T n (P n) := rfl
  have hmono : Monotone P := monotone_nat_of_le_succ fun n ↦ by
    rw [hstep]
    exact Finset.subset_union_left
  let D := ⋃ n, (P n : Set TbeOp3157.Space)
  have hD : D.Countable := countable_iUnion fun n ↦ (P n).finite_toSet.countable
  obtain ⟨U, hU, hfin⟩ := pointFinite_clopen hD
  let S (n : ℕ) := {z : D | z.val ∈ P (n + 1) ∧ z.val ∉ P n}
  have hs (n : ℕ) : (S n).Finite :=
    ((P (n + 1)).finite_toSet.preimage Subtype.val_injective.injOn).subset fun _ hz ↦ hz.1
  let O (n : ℕ) := ⋃ z ∈ S n, U z
  have ho (n : ℕ) : IsClopen (O n) := (hs n).isClopen_biUnion fun z _ ↦ (hU z).1
  let g (n : ℕ) : Y :=
    ⟨(O n).piecewise (f n (P n)).val (fun x ↦ clip n ((f n (P n)).val x)), by
      apply Continuous.piecewise (fun x hx ↦ ((ho n).frontier_eq ▸ hx).elim) (f n (P n)).property
      exact (continuous_clip n).comp (f n (P n)).property⟩
  have hesc (n : ℕ) : g n ∉ F n := by
    apply havoid n (P n)
    intro x hx
    by_cases hm : x ∈ O n
    · simp [g, piecewise, hm]
    have hx' : x ∈ P (n + 1) := by
      rw [hstep]
      exact Finset.mem_union_right _ hx
    have hxp : x ∈ P n := by
      by_contra hn
      let z : D := ⟨x, mem_iUnion.mpr ⟨n + 1, hx'⟩⟩
      exact hm (mem_iUnion₂.mpr ⟨z, ⟨hx', hn⟩, (hU z).2⟩)
    have hh := hsmall n (P n) x hxp
    apply Subtype.ext
    simp [g, piecewise, hm, clip, min_eq_left hh.le]
  have hout (x : TbeOp3157.Space) : ∀ᶠ n in atTop, x ∉ O n := by
    have hall : ∀ᶠ n in atTop, ∀ z ∈ {z : D | x ∈ U z}, z.val ∈ P n := by
      apply (hfin x).eventually_all.mpr
      intro z _
      obtain ⟨i, hi⟩ := mem_iUnion.mp z.property
      exact (eventually_ge_atTop i).mono fun n hn ↦ hmono hn hi
    filter_upwards [hall] with n hn
    intro hx
    obtain ⟨z, hz, hzU⟩ := mem_iUnion₂.mp hx
    exact hz.2 (hn z hzU)
  have ht : Tendsto g atTop (𝓝 zeroMap) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro x
    apply tendsto_subtype_rng.mpr
    have hδ : Tendsto bound atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hδ
    · exact Eventually.of_forall fun n ↦ ((g n).val x).property.1
    · filter_upwards [hout x] with n hn
      simp [g, piecewise, hn, clip]
  obtain ⟨n, hn⟩ := habsorb _ ht.isCompact_insert_range
  exact hesc n (hn (mem_insert_of_mem _ (mem_range_self n)))

/-- The crowded countably compact Tychonoff space `TbeOp3157.Space` refutes Tkachuk's
Problem 86 concerning the Banakh property of `C_p(X, [0, 1])`. -/
theorem disproved : ¬ TkachukCrowdedCountablyCompactCpIBanakh := by
  intro h
  exact not_banakh (h TbeOp3157.Space inferInstance inferInstance crowded inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp3158
