/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.TietzeExtension
import TopologyByExample.Theorems.CpCountability
import TopologyByExample.Theorems.TinyBundle011

/-!
# Arbitrary functions as ultrafilter limits of a fixed sequence of continuous functions

There is a sequence of continuous real-valued functions on a space of sequences of real numbers
such that every real-valued function on this space, continuous or not, is the pointwise limit of
the sequence along some ultrafilter on the natural numbers. Moreover the `k`-th function depends
only on finitely many of the coordinates of a certain kind, those with numbers less than `k`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

public section

namespace TopologyByExample.OpenProblems.Resolved.BetaNatCondensation

/-- The space of data: a real number, a sequence of real numbers and a matrix of real numbers. -/
abbrev Data : Type := ℝ × (ℕ → ℝ) × (ℕ → ℕ → ℝ)

/-- Replace all entries of the matrix with numbers at least `N` by zero. -/
private def truncate (N : ℕ) (w : Data) : Data :=
  (w.1, w.2.1, fun j k ↦ if Nat.pair j k < N then w.2.2 j k else 0)

private theorem continuous_truncate (N : ℕ) : Continuous (truncate N) := by
  refine continuous_fst.prodMk ((continuous_fst.comp continuous_snd).prodMk ?_)
  refine continuous_pi fun j ↦ continuous_pi fun k ↦ ?_
  by_cases h : Nat.pair j k < N
  · simp only [ite_eq_left h]
    fun_prop
  · simp only [ite_eq_right h]
    exact continuous_const

private theorem tendsto_truncate (w : Data) : Tendsto (truncate · w) atTop (𝓝 w) := by
  refine tendsto_const_nhds.prodMk_nhds (tendsto_const_nhds.prodMk_nhds ?_)
  refine tendsto_pi_nhds.mpr fun j ↦ tendsto_pi_nhds.mpr fun k ↦ ?_
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop (Nat.pair j k)] with N hN
  exact (ite_eq_left hN).symm

/-- **Arbitrary limits.** There are continuous functions `ρ k` on the space of data such that the
value of `ρ k` does not depend on the entries of the matrix with numbers at least `k`, and every
function on the space is the limit of this sequence along some ultrafilter. -/
theorem exists_limits : ∃ ρ : ℕ → Data → ℝ, (∀ k, Continuous (ρ k)) ∧
    (∀ k (s : ℝ) (t : ℕ → ℝ) (y y' : ℕ → ℕ → ℝ),
      (∀ j l, Nat.pair j l < k → y j l = y' j l) → ρ k (s, t, y) = ρ k (s, t, y')) ∧
    ∀ F : Data → ℝ, ∃ p : Ultrafilter ℕ, ∀ w, Tendsto (ρ · w) p (𝓝 (F w)) := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis Data
  have hN : CountableNetwork Data := ⟨⟨b, hbc, fun _ _ ho hx ↦ hb.exists_subset_of_mem_open hx ho⟩⟩
  have hC : CountableNetwork {f : Data → ℝ // Continuous f} :=
    (CountableNetwork.invariant PointwiseFunctionSpace.homeomorphSubtype).mp
      (PointwiseFunctionSpace.countableNetwork hN inferInstance)
  have hS := CountableNetwork.hereditarilySeparable (X := {f : Data → ℝ // Continuous f})
  have : SeparableSpace {f : Data → ℝ // Continuous f} :=
    (Homeomorph.separableSpace_iff (Homeomorph.Set.univ _)).mp (hS.out univ)
  have : Nonempty {f : Data → ℝ // Continuous f} := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩
  let g := denseSeq {f : Data → ℝ // Continuous f}
  let ρ (k : ℕ) (w : Data) : ℝ := (g k.unpair.1).val (truncate k.unpair.2 w)
  refine ⟨ρ, fun k ↦ (g _).property.comp (continuous_truncate _), fun k s t y y' h ↦ ?_,
    fun F ↦ ?_⟩
  · refine congrArg (g k.unpair.1).val (Prod.ext rfl (Prod.ext rfl ?_))
    funext j l
    change (if _ then y j l else 0) = if _ then y' j l else 0
    split_ifs with hl
    · exact h j l (hl.trans_le (Nat.unpair_right_le k))
    · rfl
  have hd : DenseRange ρ := fun F ↦ by
    refine mem_closure_iff.mpr fun U hU hF ↦ ?_
    obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.mp hU F hF
    let V : Set {f : Data → ℝ // Continuous f} := {f | ∀ w ∈ I, f.val w ∈ u w}
    have hV : IsOpen V := by
      have h1 : V = ⋂ w ∈ I, {f | f.val w ∈ u w} := by
        ext f
        simp [V]
      rw [h1]
      exact isOpen_biInter_finset fun w hw ↦
        (hu w hw).1.preimage ((continuous_apply w).comp continuous_subtypeVal)
    obtain ⟨f, hf⟩ := ContinuousMap.exists_restrict_eq (I.finite_toSet.isClosed)
      ⟨fun w : (I : Set Data) ↦ F w.val, continuous_of_discreteTopology⟩
    have hfV : (⟨f, f.continuous⟩ : {f : Data → ℝ // Continuous f}) ∈ V := fun w hw ↦ by
      have h1 : f w = F w := DFunLike.congr_fun hf ⟨w, hw⟩
      change f w ∈ u w
      exact h1 ▸ (hu w hw).2
    obtain ⟨m, hm⟩ := (denseRange_denseSeq {f : Data → ℝ // Continuous f}).exists_mem_open hV
      ⟨_, hfV⟩
    have hev : ∀ᶠ N in atTop, ∀ w ∈ I, (g m).val (truncate N w) ∈ u w :=
      (Filter.eventually_all_finset I).mpr fun w hw ↦
        (((g m).property.tendsto w).comp (tendsto_truncate w)).eventually
          ((hu w hw).1.mem_nhds (hm w hw))
    obtain ⟨N, hN⟩ := hev.exists
    refine ⟨ρ (Nat.pair m N), hIU fun w hw ↦ ?_, mem_range_self _⟩
    change (g (Nat.pair m N).unpair.1).val (truncate (Nat.pair m N).unpair.2 w) ∈ u w
    rw [Nat.unpair_pair]
    exact hN w hw
  have : NeBot (comap ρ (𝓝 F)) := comap_neBot_iff.mpr fun t ht ↦ by
    obtain ⟨_, h, k, rfl⟩ := mem_closure_iff_nhds.mp (hd F) t ht
    exact ⟨k, h⟩
  exact ⟨Ultrafilter.of (comap ρ (𝓝 F)), tendsto_pi_nhds.mp
    (tendsto_comap.mono_left (Ultrafilter.of_le _))⟩

end TopologyByExample.OpenProblems.Resolved.BetaNatCondensation
