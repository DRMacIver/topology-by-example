/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Refinements
import Mathlib.Topology.Order.LeftRightNhds

/-!
# Compact families of countable supports on the line

Requiring the usual order to agree with a well-order cuts out a closed
subspace of the Boolean cube. Its members are countable, while every
uncountable subset of the line contains an infinite member.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.OrderedSupports

/-- A binary code for every index. -/
def code : ℝ ↪ Set ℕ := Classical.choice (show Cardinal.mk ℝ ≤ Cardinal.mk (Set ℕ) from by
  rw [Cardinal.mk_set_nat, Cardinal.mk_real])

/-- The prefix specifying a block of the partition at level n. -/
def initial (n : ℕ) (i : ℝ) : Fin n → Prop := fun k ↦ k.val ∈ code i

/-- Two different indices lie in different blocks at all sufficiently high levels. -/
theorem separate {i j : ℝ} (h : i ≠ j) :
    ∃ k : ℕ, ∀ n ≥ k, initial n i ≠ initial n j := by
  obtain ⟨a, ha⟩ : ∃ a, (a ∈ code i) ≠ (a ∈ code j) := by
    by_contra! he
    exact h (code.injective (Set.ext fun a ↦ Iff.of_eq (he a)))
  exact ⟨a + 1, fun _ hn he ↦ ha (congrFun he ⟨a, hn⟩)⟩

private theorem wf : WellFounded (WellOrderingRel (α := ℝ)) := WellOrderingRel.isWellOrder.wf

/-- On the support both orders agree and all initial segments of length n agree. -/
def allowed (n : ℕ) (v : ℝ → Bool) : Prop :=
  ∀ i, v i = true → ∀ j, v j = true →
    (i < j → WellOrderingRel i j) ∧ initial n i = initial n j

/-- The compact family of supports at level n. -/
abbrev Level (n : ℕ) := {v : ℝ → Bool // allowed n v}

private theorem closed_allowed (n : ℕ) : IsClosed {v | allowed n v} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro v hv
  change ¬allowed n v at hv
  unfold allowed at hv
  push Not at hv
  obtain ⟨i, hi, j, hj, he⟩ := hv
  have ho (r : ℝ) : IsOpen {u : ℝ → Bool | u r = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage
      (show Continuous (fun u : ℝ → Bool ↦ u r) from continuous_apply r)
  refine ⟨_, ?_, (ho i).inter (ho j), hi, hj⟩
  intro u hu ha
  exact he (ha i hu.1 j hu.2).1 (ha i hu.1 j hu.2).2

instance (n : ℕ) : CompactSpace (Level n) :=
  isCompact_iff_compactSpace.mp (closed_allowed n).isCompact

/-- Membership of a fixed real number is a clopen condition. -/
theorem clopen_coord {n : ℕ} (i : ℝ) : IsClopen {v : Level n | v.val i = true} :=
  (isClopen_discrete ({true} : Set Bool)).preimage
    ((continuous_apply i).comp continuous_subtypeVal)

/-- A well-ordered subset of the line has a right gap at each of its points. -/
theorem small {n : ℕ} (v : Level n) : {i | v.val i = true}.Countable := by
  let S := {i | v.val i = true}
  apply (countable_setOfPred_isolated_right_within (s := S)).mono
  intro x hx
  refine ⟨hx, ?_⟩
  rcases (S ∩ Ioi x).eq_empty_or_nonempty with h | h
  · simp [h]
  let y := wf.min _ h
  have hy : y ∈ S ∩ Ioi x := wf.min_mem _ h
  rw [← empty_mem_iff_bot]
  refine mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr ⟨Iio y, Iio_mem_nhds hy.2, ?_⟩
  exact fun z hz ↦ (wf.not_lt_min _ hz.2 ((v.property z hz.2.1 y hy.1).1 hz.1)).elim

/-- In an uncountable block, the well-order minima of successively shorter
intervals form an infinite support. -/
theorem large {S : Set ℝ} (h : ¬S.Countable) (n : ℕ)
    (hp : ∀ i ∈ S, ∀ j ∈ S, initial n i = initial n j) :
    ∃ v : Level n, {i | v.val i = true}.Infinite ∧ {i | v.val i = true} ⊆ S := by
  classical
  obtain ⟨x, _, hn⟩ : ∃ x ∈ S, 𝓝[S ∩ Iio x] x ≠ ⊥ := by
    by_contra! he
    apply h
    apply (countable_setOfPred_isolated_left_within (s := S)).mono
    exact fun i hi ↦ ⟨hi, he i hi⟩
  let T := {i ∈ S ∩ Iio x | ∀ j ∈ S ∩ Iio x, i < j → WellOrderingRel i j}
  have sub : T ⊆ S := fun _ hi ↦ hi.1.1
  have inf : T.Infinite := by
    intro hf
    have : NeBot (𝓝[S ∩ Iio x] x) := ⟨hn⟩
    have hne : x ∉ T := fun hi ↦ (lt_irrefl x) hi.1.2
    obtain ⟨a, b, ⟨ha, hb⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp
      (hf.isClosed.isOpen_compl.mem_nhds hne)
    let A := Ioi a ∩ (S ∩ Iio x)
    have hA : A.Nonempty := Filter.nonempty_of_mem (f := 𝓝[S ∩ Iio x] x)
      (inter_mem (mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds ha)) self_mem_nhdsWithin)
    let y := wf.min _ hA
    have hy : y ∈ A := wf.min_mem _ hA
    apply hs (show y ∈ Ioo a b from ⟨hy.1, lt_trans hy.2.2 hb⟩)
    refine ⟨hy.2, fun j hj hlt ↦ ?_⟩
    have hrev := wf.not_lt_min _ (show j ∈ A from ⟨lt_trans hy.1 hlt, hj⟩)
    exact Classical.byContradiction (fun hbad ↦ hlt.ne
      (WellOrderingRel.isWellOrder.trichotomous _ _ hbad hrev))
  let f := fun i ↦ decide (i ∈ T)
  have he (i) : f i = true ↔ i ∈ T := decide_eq_true_iff
  have hf : allowed n f := by
    intro i hi j hj
    have a := (he i).mp hi
    have b := (he j).mp hj
    exact ⟨a.2 j b.1, hp i (sub a) j (sub b)⟩
  refine ⟨⟨f, hf⟩, inf.mono fun i hi ↦ (he i).mpr hi, fun i hi ↦ sub ((he i).mp hi)⟩

end TopologyByExample.OrderedSupports
