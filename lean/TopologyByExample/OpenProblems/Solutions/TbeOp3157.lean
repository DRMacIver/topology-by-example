/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3157.Expansion
public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Solutions.TbeOp3160.Banakh
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# TBE-OP-3157: a crowded countably compact space whose `C_p` fails the Banakh property

We prove `disproved : ¬ TkachukCrowdedCountablyCompactCpBanakh`, the negative answer to
Problem 85 of Tkachuk's survey *C_p-theory in 2022* (Questions and Answers in General Topology
41 (2023)): there is a nonempty crowded countably compact Tychonoff space `X` such that `C_p(X)`
does not have the Banakh property (B).

The answer is recorded by A. V. Osipov (arXiv:2501.06898, preprint, Corollary 3.2 and
Proposition 3.6): by Juhász and van Mill there are crowded countably compact spaces all of whose
countable subsets are scattered, such spaces have Sakai's property (κ), and by Krupski,
Kucharski and Marciszewski (Theorem 1.1 of *Characterizing function spaces which have the
property (B) of Banakh*) `C_p(X)` fails (B) exactly when `X` has (κ).

The Lean proof follows this route directly. `TbeOp3157.Space` is the set of free ultrafilters on
`ℕ` lying outside the closure of every countable dense-in-itself subset of `βℕ`; weak P-points of
`ℕ*` (Kunen) make limits of discrete sequences stay in this set, which gives countable
compactness and crowdedness, and every countable subset is scattered. Cantor–Bendixson ranks
then give point-finite clopen expansions of countable subsets (`TbeOp3157.Expansion`), and the
finite-coordinate argument of Krupski, Kucharski and Marciszewski turns these into a sequence
converging to `0` in `C_p(X)` that escapes any given countable family of closed nowhere dense
sets.

The construction and the proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean; they are a reconstruction of the published argument, not
a transcription of it. Not claimed as new.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3157

private abbrev Y := CpSpace Space

private def zeroMap : Y := ⟨fun _ => 0, continuous_const⟩

private def bound (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem bound_pos (n : ℕ) : 0 < bound n := by
  unfold bound
  positivity

private theorem stage {F : Set Y} (hF : IsClosed F ∧ IsNowhereDense F)
    (n : ℕ) (P : Finset Space) :
    ∃ f : Y, ∃ T : Finset Space, (∀ x ∈ P, |f.val x| < bound n) ∧
      ∀ g : Y, (∀ x ∈ T, g.val x = f.val x) → g ∉ F := by
  classical
  let O := ⋂ x ∈ (P : Set Space), {g : Y | |g.val x| < bound n}
  have ho : IsOpen O := P.finite_toSet.isOpen_biInter fun x _ =>
    isOpen_lt (TbeOp3160.continuous_eval x).abs continuous_const
  have hz : zeroMap ∈ O := mem_iInter₂.mpr fun x _ => by
    change |(0 : ℝ)| < bound n
    simpa using bound_pos n
  obtain ⟨hop, hd⟩ := isClosed_isNowhereDense_iff_compl.mp hF
  obtain ⟨f, hf, hsmall⟩ := hd.exists_mem_open ho ⟨_, hz⟩
  obtain ⟨T, ht, V, hV, hsub⟩ := TbeOp3160.exists_finite_of_mem_nhds (hop.mem_nhds hf)
  refine ⟨f, ht.toFinset, mem_iInter₂.mp hsmall, fun g h => hsub g fun x hx => ?_⟩
  rw [h x (ht.mem_toFinset.mpr hx)]
  exact mem_of_mem_nhds (hV x)

open Classical in
private def history (T : ℕ → Finset Space → Finset Space) : ℕ → Finset Space
  | 0 => ∅
  | n + 1 => (history T n) ∪ T n (history T n)

private theorem not_banakh : ¬ HasBanakhProp Y := by
  classical
  rintro ⟨F, hF, habsorb⟩
  choose f T hsmall havoid using fun n P => stage (hF n) n P
  let P := history T
  have hstep (n : ℕ) : P (n + 1) = P n ∪ T n (P n) := rfl
  have hmono : Monotone P := monotone_nat_of_le_succ fun n => by
    rw [hstep]
    exact Finset.subset_union_left
  let D := ⋃ n, (P n : Set Space)
  have hD : D.Countable := countable_iUnion fun n => (P n).finite_toSet.countable
  obtain ⟨U, hU, hfin⟩ := pointFinite_clopen hD
  let S (n : ℕ) := {z : D | z.val ∈ P (n + 1) ∧ z.val ∉ P n}
  have hs (n : ℕ) : (S n).Finite :=
    ((P (n + 1)).finite_toSet.preimage Subtype.val_injective.injOn).subset fun _ hz => hz.1
  let O (n : ℕ) := ⋃ z ∈ S n, U z
  have ho (n : ℕ) : IsClopen (O n) := (hs n).isClopen_biUnion fun z _ => (hU z).1
  let clip (n : ℕ) (r : ℝ) := max (-(bound n)) (min r (bound n))
  let g (n : ℕ) : Y := ⟨(O n).piecewise (f n (P n)).val (fun x => clip n ((f n (P n)).val x)), by
    apply Continuous.piecewise (fun x hx => ((ho n).frontier_eq ▸ hx).elim) (f n (P n)).property
    exact continuous_const.max ((f n (P n)).property.min continuous_const)⟩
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
    have hh := abs_lt.mp (hsmall n (P n) x hxp)
    simp [g, piecewise, hm, clip, min_eq_left hh.2.le, max_eq_right hh.1.le]
  have hout (x : Space) : ∀ᶠ n in atTop, x ∉ O n := by
    have hall : ∀ᶠ n in atTop, ∀ z ∈ {z : D | x ∈ U z}, z.val ∈ P n := by
      apply (hfin x).eventually_all.mpr
      intro z _
      obtain ⟨i, hi⟩ := mem_iUnion.mp z.property
      exact (eventually_ge_atTop i).mono fun n hn => hmono hn hi
    filter_upwards [hall] with n hn
    intro hx
    obtain ⟨z, hz, hzU⟩ := mem_iUnion₂.mp hx
    exact hz.2 (hn z hzU)
  have ht : Tendsto g atTop (𝓝 zeroMap) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro x
    have hδ : Tendsto bound atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    have hl : Tendsto (fun n => -(bound n)) atTop (𝓝 0) := by simpa using hδ.neg
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' hl hδ
    · filter_upwards [hout x] with n hn
      simp [g, piecewise, hn, clip]
    · filter_upwards [hout x] with n hn
      simpa [g, piecewise, hn, clip] using (bound_pos n).le
  obtain ⟨n, hn⟩ := habsorb _ ht.isCompact_insert_range
  exact hesc n (hn (mem_insert_of_mem _ (mem_range_self n)))

/-- The crowded countably compact Tychonoff domain constructed above refutes Tkachuk's
Problem 85 concerning the Banakh property of the full real pointwise function space. -/
theorem disproved : ¬ TkachukCrowdedCountablyCompactCpBanakh := by
  intro h
  exact not_banakh (h Space inferInstance inferInstance crowded inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp3157
