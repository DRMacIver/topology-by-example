/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Spaces.PengWuPowers.Hereditary
import TopologyByExample.Spaces.PengWuPowers.Closed
import TopologyByExample.Spaces.PengWuPowers.ScaledDensity

/-!
# A threshold for d-separability of finite powers

Use a variant of the groups of Peng and Wu, with a nonseparable hereditarily Lindelöf nth power and
a closed discrete family of tuples in the next power. Multiply each column of these
tuples by a nonzero coefficient function. The resulting countably many discrete families
together meet every nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace
open TopologyByExample.PengWuPowers TopologyByExample.PengWuPowers.Blocks

namespace TopologyByExample.OpenProblems.Resolved.DiscretePowers

open QagtPartQ2

variable {n : ℕ} (B : Blocks n)

private abbrev Factors (n : ℕ) := Fin (n + 1) → {c : coeff // c ≠ 0}

private noncomputable def tuple (v : Factors n) (ξ : OmegaOne) (i : Fin (n + 1)) :
    B.group := B.scaled ξ i (v i).val

private theorem discrete (v : Factors n) : IsDiscrete (range (tuple B v)) := by
  let g (x : Fin (n + 1) → B.group) (a : OmegaOne) (i : Fin (n + 1)) :=
    (x i).val a / (v i).val.val a
  have hg : Continuous g := continuous_pi fun a ↦ continuous_pi fun i ↦
    ((continuous_apply a).comp (continuous_subtypeVal.comp (continuous_apply i))).div_const _
  have he (ξ : OmegaOne) : g (tuple B v ξ) = rows (B.point ξ) := by
    funext a i
    change column n (B.idx ξ i) a * (v i).val.val a / (v i).val.val a = (B.point ξ i).val a
    rw [B.point_apply, mul_div_cancel_right₀ _ (coeff_ne (v i).property a)]
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨ξ, rfl⟩
  obtain ⟨U, ho, hu⟩ := rows_embedding.toIsInducing.isOpen_iff.mp
    (B.closed_points {ξ}ᶜ).isOpen_compl
  refine ⟨g ⁻¹' U, ho.preimage hg, ?_⟩
  apply Set.Subset.antisymm
  · rintro _ ⟨h, η, rfl⟩
    rw [mem_preimage, he] at h
    have hη : B.point η ∈ rows ⁻¹' U := h
    rw [hu] at hη
    exact congrArg (tuple B v) (by_contra fun hne ↦ hη ⟨η, hne, rfl⟩)
  · refine singleton_subset_iff.mpr ⟨?_, mem_range_self _⟩
    rw [mem_preimage, he]
    change B.point ξ ∈ rows ⁻¹' U
    rw [hu]
    rintro ⟨η, hne, he⟩
    exact hne (B.point_injective he)

private theorem dense : Dense (⋃ v, range (tuple B v)) := by
  refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
  obtain ⟨W, hw, rfl⟩ := rows_embedding.toIsInducing.isOpen_iff.mp ho
  obtain ⟨x, hx⟩ := hu
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hw (rows x) hx
  let ξ := F.sup id
  let g (w : Fin (n + 1) → OmegaOne → ℝ) (a : OmegaOne) (i : Fin (n + 1)) :=
    column n (B.idx ξ i) a * w i a
  have hg : Continuous g := continuous_pi fun a ↦ continuous_pi fun i ↦
    continuous_const.mul ((continuous_apply a).comp (continuous_apply i))
  have hn : (g ⁻¹' W).Nonempty := by
    refine ⟨fun i a ↦ (x i).val a / column n (B.idx ξ i) a, hs ?_⟩
    intro a ha
    have he : g (fun i a ↦ (x i).val a / column n (B.idx ξ i) a) a = rows x a := by
      funext i
      have ht : a < B.idx ξ i :=
        (show a ≤ ξ from Finset.le_sup (f := id) ha).trans_lt ((B.high ξ).trans (B.lt ξ i))
      exact mul_div_cancel₀ _ (column_ne n ht)
    rw [he]
    exact (hv a ha).2
  have hd : Dense ((univ : Set (Fin (n + 1))).pi fun _ ↦
      (coeff : Set (OmegaOne → ℝ)) \ {0}) :=
    dense_pi _ fun _ _ ↦ coeff_dense.sdiff_singleton 0
  obtain ⟨w, hw, hw'⟩ := hd.inter_open_nonempty _ (hw.preimage hg) hn
  let v : Factors n := fun i ↦ ⟨⟨w i, (hw' i trivial).1⟩,
    fun h ↦ (hw' i trivial).2 (congrArg Subtype.val h)⟩
  exact ⟨tuple B v ξ, hw, mem_iUnion.mpr ⟨v, mem_range_self _⟩⟩

private theorem upper : IsDSeparable (Fin (n + 1) → B.group) := by
  have : Nonempty (Factors n) := by
    refine ⟨fun _ ↦ ⟨unit, fun h ↦ ?_⟩⟩
    exact one_ne_zero (show (1 : ℝ) = 0 from congrFun (congrArg Subtype.val h) ⊥)
  obtain ⟨f, hf⟩ := exists_surjective_nat (Factors n)
  refine ⟨fun m ↦ range (tuple B (f m)), fun _ ↦ discrete B _, ?_⟩
  exact (dense B).mono fun _ h ↦ by
    obtain ⟨v, hv⟩ := mem_iUnion.mp h
    obtain ⟨m, rfl⟩ := hf v
    exact mem_iUnion.mpr ⟨m, hv⟩

private theorem lower (hn : 0 < n) : ¬ IsDSeparable (Fin n → B.group) := by
  have := B.hereditary
  rintro ⟨D, hd, h⟩
  have hc : (⋃ m, D m).Countable := countable_iUnion fun m ↦
    (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete (hd m)
  exact B.not_separable_power hn ⟨_, hc, h⟩

/-- For each positive n, d-separability can fail at n and hold at n+1. -/
public theorem threshold (n : ℕ) (hn : 0 < n) :
    ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧
      ¬ IsDSeparable (Fin n → X) ∧ IsDSeparable (Fin (n + 1) → X) :=
  ⟨(blocks n).group, inferInstance, inferInstance, lower _ hn, upper _⟩

/-- TBE-OP-4127, the first part of Tkachuk's Problem 77. -/
public theorem op4127 : TkachukPower2016NotDSeparablePower2017DSeparable :=
  threshold 2016 (by decide)

end TopologyByExample.OpenProblems.Resolved.DiscretePowers
