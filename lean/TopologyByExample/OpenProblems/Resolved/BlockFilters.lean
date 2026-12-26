/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.Data.Set.Card
public import Mathlib.Order.Filter.AtTopBot.Defs
public import Mathlib.Topology.UniformSpace.Pi
public import Mathlib.Topology.UniformSpace.Real
import TopologyByExample.OpenProblems.Resolved.SparseCoordinates
import Mathlib.Tactic

/-!
# Null families along two filters over a filter

Let `F` be a filter on a set `T` along which `e : T → ℕ` tends to infinity. The index set
consists of the pairs of `t ∈ T` and `i ≤ 3 ^ e t`. A set of pairs belongs to the filter `heads`
if for all `m` and almost all `t` it contains `(t, i)` for `i ≥ 2 * 3 ^ (e t - m)`. It belongs
to the filter `sparse` if for all `m` and almost all `t` it contains `(t, i)` for all but at
most `3 ^ (e t - m)` numbers `i`. There is a uniform automorphism of the power of the line over
the index set which maps the families tending to zero along `sparse` onto those tending to zero
along `heads`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.BlockFilters

variable {T : Type}

/-- The index set. -/
abbrev Idx (e : T → ℕ) : Type := Σ t : T, Fin (3 ^ e t + 1)

/-- The filter of the sets which contain the end of almost every block. -/
@[expose] def heads (F : Filter T) (e : T → ℕ) : Filter (Idx e) where
  sets := {S | ∀ m, ∀ᶠ t in F, ∀ i : Fin (3 ^ e t + 1), 2 * 3 ^ (e t - m) ≤ i.val →
    (⟨t, i⟩ : Idx e) ∈ S}
  univ_sets := fun _ ↦ .of_forall fun _ _ _ ↦ mem_univ _
  sets_of_superset := fun h hST m ↦ (h m).mono fun _ ht i hi ↦ hST (ht i hi)
  inter_sets := fun h h' m ↦ by
    filter_upwards [h m, h' m] with t ht ht' i hi using ⟨ht i hi, ht' i hi⟩

theorem mem_heads {F : Filter T} {e : T → ℕ} {S : Set (Idx e)} :
    S ∈ heads F e ↔ ∀ m, ∀ᶠ t in F, ∀ i : Fin (3 ^ e t + 1), 2 * 3 ^ (e t - m) ≤ i.val →
      (⟨t, i⟩ : Idx e) ∈ S := Iff.rfl

/-- The filter of the sets which miss only few points of almost every block. -/
@[expose] def sparse {F : Filter T} {e : T → ℕ} (he : Tendsto e F atTop) : Filter (Idx e) where
  sets := {S | ∀ m, ∀ᶠ t in F, {i | (⟨t, i⟩ : Idx e) ∉ S}.encard ≤ (3 ^ (e t - m) : ℕ)}
  univ_sets := fun m ↦ .of_forall fun t ↦ by simp
  sets_of_superset := fun {S S'} h hS m ↦ (h m).mono fun t ht ↦
    (encard_le_encard (s := {i | (⟨t, i⟩ : Idx e) ∉ S'}) (t := {i | (⟨t, i⟩ : Idx e) ∉ S})
      fun _ hi hi' ↦ hi (hS hi')).trans ht
  inter_sets := fun {S S'} h h' m ↦ by
    filter_upwards [h (m + 1), h' (m + 1), he.eventually_ge_atTop (m + 1)] with t ht ht' hm
    have hsub : {i | (⟨t, i⟩ : Idx e) ∉ S ∩ S'} ⊆
        {i | (⟨t, i⟩ : Idx e) ∉ S} ∪ {i | (⟨t, i⟩ : Idx e) ∉ S'} := fun i hi ↦ by
      by_contra hc
      exact hi ⟨not_not.1 fun h ↦ hc (.inl h), not_not.1 fun h ↦ hc (.inr h)⟩
    refine (encard_le_encard hsub).trans ((encard_union_le _ _).trans
      ((add_le_add ht ht').trans ?_))
    rw [← Nat.cast_add, Nat.cast_le, show e t - m = e t - (m + 1) + 1 by omega, pow_succ]
    omega

theorem mem_sparse {F : Filter T} {e : T → ℕ} (he : Tendsto e F atTop) {S : Set (Idx e)} :
    S ∈ sparse he ↔ ∀ m, ∀ᶠ t in F,
      {i | (⟨t, i⟩ : Idx e) ∉ S}.encard ≤ (3 ^ (e t - m) : ℕ) := Iff.rfl

private theorem tendsto_zero_iff {A : Type} {l : Filter A} {x : A → ℝ} :
    Tendsto x l (𝓝 0) ↔ ∀ ε > 0, {a | |x a| ≤ ε} ∈ l := by
  refine Metric.tendsto_nhds.trans ⟨fun h ε hε ↦ ?_, fun h ε hε ↦ ?_⟩
  · filter_upwards [h ε hε] with a ha
    rw [dist_zero_right] at ha
    exact ha.le
  · filter_upwards [h (ε / 2) (half_pos hε)] with a ha
    rw [dist_zero_right]
    exact lt_of_le_of_lt ha (half_lt_self hε)

private theorem exists_index {ε : ℝ} (hε : 0 < ε) (M : ℕ) :
    ∃ m : ℕ, 1 ≤ m ∧ M ≤ m ∧ 1 / (m : ℝ) ≤ ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨max M (n + 1), le_max_of_le_right (by omega), le_max_left _ _, le_trans ?_ hn.le⟩
  refine one_div_le_one_div_of_le (by positivity) ?_
  exact_mod_cast le_max_right M (n + 1)

/-- The uniform automorphism which exchanges the null families of the two filters. -/
theorem exists_automorphism {F : Filter T} {e : T → ℕ} (he : Tendsto e F atTop) :
    ∃ Θ : (Idx e → ℝ) ≃ (Idx e → ℝ), UniformContinuous Θ ∧ UniformContinuous Θ.symm ∧
      ∀ x, Tendsto (Θ x) (heads F e) (𝓝 0) ↔ Tendsto x (sparse he) (𝓝 0) := by
  choose B hB hB' h using SparseCoordinates.exists_block
  let Θ : (Idx e → ℝ) ≃ (Idx e → ℝ) :=
    { toFun := fun x p ↦ B (e p.1) (fun i ↦ x ⟨p.1, i⟩) p.2
      invFun := fun x p ↦ (B (e p.1)).symm (fun i ↦ x ⟨p.1, i⟩) p.2
      left_inv := fun x ↦ funext fun p ↦ by
        change (B (e p.1)).symm (B (e p.1) fun i ↦ x ⟨p.1, i⟩) p.2 = x p
        rw [Equiv.symm_apply_apply]
      right_inv := fun x ↦ funext fun p ↦ by
        change B (e p.1) ((B (e p.1)).symm fun i ↦ x ⟨p.1, i⟩) p.2 = x p
        rw [Equiv.apply_symm_apply] }
  have hr : ∀ t, UniformContinuous fun (x : Idx e → ℝ) (i : Fin (3 ^ e t + 1)) ↦ x ⟨t, i⟩ :=
    fun t ↦ uniformContinuous_pi.2 fun i ↦ Pi.uniformContinuous_proj (fun _ : Idx e ↦ ℝ) _
  refine ⟨Θ, uniformContinuous_pi.2 fun p ↦ ?_, uniformContinuous_pi.2 fun p ↦ ?_, fun x ↦ ?_⟩
  · exact (Pi.uniformContinuous_proj (fun _ ↦ ℝ) p.2).comp ((hB (e p.1)).comp (hr p.1))
  · exact (Pi.uniformContinuous_proj (fun _ ↦ ℝ) p.2).comp ((hB' (e p.1)).comp (hr p.1))
  rw [tendsto_zero_iff, tendsto_zero_iff]
  refine ⟨fun hx ε hε ↦ (mem_sparse he).2 fun M ↦ ?_, fun hx ε hε ↦ mem_heads.2 fun M ↦ ?_⟩
  · obtain ⟨m, hm, hMm, hmε⟩ := exists_index hε M
    filter_upwards [mem_heads.1 (hx (1 / (m + 1)) (by positivity)) (m + 1),
      he.eventually_ge_atTop (m + 1)] with t ht htm
    have h1 := (h (e t) (fun i ↦ x ⟨t, i⟩) m hm (by omega)).2 htm ht
    refine (encard_le_encard fun i hi ↦ ?_).trans (h1.trans ?_)
    · exact hmε.trans_lt (not_le.1 hi)
    · exact_mod_cast Nat.pow_le_pow_right (by norm_num) (by omega)
  · obtain ⟨m, hm, hMm, hmε⟩ := exists_index hε M
    have hm0 : (0 : ℝ) < 1 / m := by
      have : (1 : ℝ) ≤ m := by exact_mod_cast hm
      positivity
    filter_upwards [(mem_sparse he).1 (hx _ hm0) m, he.eventually_ge_atTop m] with t ht htm i hi
    refine ((h (e t) (fun i ↦ x ⟨t, i⟩) m hm htm).1 ((encard_le_encard fun i hi ↦ ?_).trans ht)
      i (le_trans ?_ hi)).trans hmε
    · exact fun h' ↦ (not_le.2 hi) h'
    · exact Nat.mul_le_mul_left 2 (Nat.pow_le_pow_right (by norm_num) (by omega))

end TopologyByExample.OpenProblems.Resolved.BlockFilters

end
