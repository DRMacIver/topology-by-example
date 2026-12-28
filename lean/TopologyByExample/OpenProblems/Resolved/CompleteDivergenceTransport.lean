/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceAmbient

/-!
# The topological table from the internal principle

Following A. Dow's *Compact C-closed spaces need not be sequential*, convert
locality and the two assertions about infinite families into the three
properties of the Boolean table used to construct the compact space.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Dow

open TopologyByExample.Forcing TransitiveModel BinarySplitting Set Filter

namespace Ambient

variable (U : Ambient) {s : ZFSet.{0}}

private theorem pull_finite (hs : s ∈ U.D.F) : (level ⁻¹' s.toSet).Finite := by
  have h := (U.laws.1.2.2.2.2 s (U.inside s)).mp hs
  exact ((U.finite_iff h.1).mp hs).preimage level_injective.injOn

private theorem eq_bit {a b c : Bool} (h : a = c ↔ b = c) : a = b := by
  cases a <;> cases b <;> cases c <;> simp_all

private def AtNode (t : Node) :=
  ∀ i : Iio t.1, ∃ F : Finset (Iio t.1), (∀ l ∈ F, l < i) ∧
    ∀ᶠ k in atTop, U.table.row k (ancestor t i) ≠ t.2 i →
      (∀ l ∈ F, U.table.row k (ancestor t l) = t.2 l) →
        U.table.row k t = U.table.colour t i

private theorem at_path (r : Branch) (j : OmegaOne) : U.AtNode (path r j) := by
  classical
  intro i
  have hi : i.val < j := i.property
  obtain ⟨E, he, hs, m, hm, hh⟩ := (U.laws.2 _ (U.inside _) (U.code_sub r)).2.2.1
    _ (U.level_mem j) _ (level_lt.mpr hi)
  obtain ⟨n, rfl⟩ := U.of_nat hm
  let F : Set (Iio j) := Subtype.val ⁻¹' (level ⁻¹' E.toSet)
  have hf : F.Finite := (U.pull_finite he).preimage Subtype.val_injective.injOn
  refine ⟨hf.toFinset, fun l hl ↦ level_lt.mp (hs (hf.mem_toFinset.mp hl)), ?_⟩
  filter_upwards [eventually_gt_atTop n] with k hk h1 h2
  apply eq_bit (c := r.bit j)
  rw [U.row_eq r k j, U.colour_eq r hi]
  refine hh _ (U.nat_mem k) (zfNat_mem_iff.mpr hk) (mt (U.row_eq r k i.val).mpr h1) ?_
  intro x hx
  obtain ⟨l, hl, rfl⟩ := of_below (hs hx)
  exact (U.row_eq r k l).mp (h2 ⟨l, hl.trans hi⟩ (hf.mem_toFinset.mpr hx))

/-- The transferred table is locally determined at every exit. -/
theorem local_table : U.table.Local := by
  intro t
  have he : path (complete t) t.1 = t := by
    obtain ⟨j, s⟩ := t
    refine congrArg (Sigma.mk j) (funext fun i ↦ ?_)
    exact dite_eq_left (show i.val < j from i.property)
  exact he ▸ U.at_path (complete t) t.1

/-- No increasing sequence of rows converges on a branch. -/
theorem diverges : U.table.Diverges := by
  intro r f hf ha
  let Y := ZFSet.sep (fun x ↦ ∃ i, zfNat (f i) = x) U.D.w
  have hy (i : ℕ) : zfNat (f i) ∈ Y :=
    ZFSet.mem_sep.mpr ⟨U.nat_mem _, i, rfl⟩
  have hu : ∀ x ∈ U.D.w, ∃ y ∈ Y, x ∈ y := by
    intro x hx
    obtain ⟨n, rfl⟩ := U.of_nat hx
    exact ⟨_, hy (n+1), zfNat_mem_iff.mpr ((Nat.lt_succ_self n).trans_le hf.le_apply)⟩
  apply (U.laws.2 _ (U.inside _) (U.code_sub r)).2.2.2.1 Y (U.inside _) ZFSet.sep_subset hu
  intro x hx
  obtain ⟨j, rfl⟩ := U.of_level hx
  obtain ⟨n, hn⟩ := eventually_atTop.mp (ha j)
  refine ⟨_, U.nat_mem (f n), fun y _ h hlt ↦ ?_⟩
  obtain ⟨i, rfl⟩ := (ZFSet.mem_sep.mp h).2
  exact (U.row_eq r (f i) j).mp (hn i (hf.lt_iff_lt.mp (zfNat_mem_iff.mp hlt)).le)

/-- Positive families admit sequences passing each test eventually. -/
theorem selects : U.table.Selects := by
  classical
  intro r Y hp
  let A := ZFSet.sep (fun x ↦ ∃ i ∈ Y, level i = x) U.D.O
  have ha (i) (hi : i ∈ Y) : level i ∈ A :=
    ZFSet.mem_sep.mpr ⟨U.level_mem i, i, hi, rfl⟩
  have hpos : ∀ J ∈ U.D.F, ∃ i ∈ A, ∀ j ∈ J, U.D.Exit (code r) i j := by
    intro J hj
    have hs := ((U.laws.1.2.2.2.2 J (U.inside J)).mp hj).1
    obtain ⟨i, hi, hh⟩ := hp (U.pull_finite hj).toFinset
    refine ⟨_, ha i hi, fun x hx ↦ ?_⟩
    obtain ⟨j, rfl⟩ := U.of_level (hs hx)
    exact (U.pass r i j).mp (hh j ((U.pull_finite hj).mem_toFinset.mpr hx))
  obtain ⟨Z, -, hz, hzf, ht⟩ := (U.laws.2 _ (U.inside _) (U.code_sub r)).2.2.2.2
    A (U.inside _) ZFSet.sep_subset hpos
  have hzo : Z ⊆ U.D.O := fun _ h ↦ (ZFSet.mem_sep.mp (hz h)).1
  have hi : (level ⁻¹' Z.toSet).Infinite := by
    intro h
    apply hzf
    apply (U.finite_iff hzo).mpr
    refine (h.image level).subset ?_
    intro x hx
    obtain ⟨j, rfl⟩ := U.of_level (hzo hx)
    exact ⟨j, hx, rfl⟩
  let u := hi.natEmbedding _
  let f (n : ℕ) := (u n).val
  have hf : Function.Injective f := fun _ _ he ↦ u.injective (Subtype.ext he)
  refine ⟨f, fun n ↦ ?_, fun j ↦ ?_⟩
  · obtain ⟨i, hy, he⟩ := (ZFSet.mem_sep.mp (hz (u n).property)).2
    exact (show i = f n from level_injective he) ▸ hy
  · obtain ⟨s, hs, hh⟩ := ht _ (U.level_mem j)
    have he : Tendsto f atTop cofinite := hf.tendsto_cofinite.mono_left atTop_le_cofinite
    exact (he.eventually (U.pull_finite hs).eventually_cofinite_notMem).mono fun n hn ↦
      (U.pass r (f n) j).mpr (hh _ (u n).property hn)

end Ambient

/-- Interpretation of the certified hypothesis as a table of Boolean values. -/
theorem hypothesis (h : DowHypothesis) : Hypothesis := by
  obtain ⟨w, -, O, -, F, -, σ, -, L, -, e, -, A, -, g, -, hd⟩ := h
  let U : Ambient := ⟨_, rfl, hd⟩
  exact ⟨U.table, U.local_table, U.diverges, U.selects⟩

end TopologyByExample.OpenProblems.Resolved.Dow
