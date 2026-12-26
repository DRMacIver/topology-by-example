/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.TailBridge
public import TopologyByExample.OpenProblems.Resolved.TightModel.Chain
import TopologyByExample.Cardinals.StandardOrdinals
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA

/-!
# Separating tails of sequences at a discrete family

A continuous map into the cube preserves the discrete family. In the range the earlier
neighbourhoods can be indexed by countable ordinals. The tail separation principle
then supplies neighbourhoods in the original space. This is the sequence case of the
Souslin tree argument, extending the first countable method of Larson and Tall.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

open Filter Cardinals Cardinals.Standard Forcing.TailSplit

variable {X : Type} [TopologicalSpace X] {S : Set Idx} {y : Idx → X}

/-- Each marked point has an open set isolating it from the other indices. -/
def Isolated (S : Set Idx) (y : Idx → X) : Prop :=
  ∀ a ∈ S, ∃ V : Set X, IsOpen V ∧ y a ∈ V ∧ ∀ b ∈ S, y b ∈ V → b = a

private theorem separated_parts [CompletelyNormalSpace X] (hi : Isolated S y)
    (A : Set Idx) : ∃ V : Idx → Set X, (∀ a ∈ S, IsOpen (V a) ∧ y a ∈ V a) ∧
      ∀ a ∈ S, ∀ b ∈ S, ¬ (a ∈ A ↔ b ∈ A) → Disjoint (V a) (V b) := by
  classical
  have avoid (a) (ha : a ∈ S) (B : Set Idx) (hb : B ⊆ S) (h : a ∉ B) :
      y a ∉ closure (y '' B) := by
    obtain ⟨V, ho, hv, hu⟩ := hi a ha
    intro hc
    obtain ⟨_, hx, b, hbb, rfl⟩ := mem_closure_iff.mp hc V ho hv
    exact h (hu b (hb hbb) hx ▸ hbb)
  have h₁ : Disjoint (closure (y '' (S ∩ A))) (y '' (S \ A)) := by
    rw [disjoint_comm, disjoint_left]
    rintro _ ⟨a, ha, rfl⟩
    exact avoid _ ha.1 _ inter_subset_left (fun h ↦ ha.2 h.2)
  have h₂ : Disjoint (y '' (S ∩ A)) (closure (y '' (S \ A))) := by
    rw [disjoint_left]
    rintro _ ⟨a, ha, rfl⟩
    exact avoid _ ha.1 _ sdiff_subset (fun h ↦ h.2 ha.2)
  obtain ⟨U, V, ho, hv, hu, hw, hd⟩ := separatedNhds_iff_disjoint.mpr
    (CompletelyNormalSpace.completely_normal h₁ h₂)
  refine ⟨fun a ↦ if a ∈ A then U else V, ?_, ?_⟩
  · intro a ha
    by_cases h : a ∈ A
    · simp only [ite_eq_left h]
      exact ⟨ho, hu ⟨a, ⟨ha, h⟩, rfl⟩⟩
    · simp only [ite_eq_right h]
      exact ⟨hv, hw ⟨a, ⟨ha, h⟩, rfl⟩⟩
  · intro a _ b _ h
    dsimp only
    split <;> split
    · exact (h (iff_of_true ‹a ∈ A› ‹b ∈ A›)).elim
    · exact hd
    · exact hd.symm
    · exact (h (iff_of_false ‹a ∉ A› ‹b ∉ A›)).elim

private theorem small_escape [CompletelyNormalSpace X] (hs : TailSeparation)
    (hw : weight X ≤ ℵ₁) (hi : Isolated S y) {z : Idx → ℕ → X}
    (hz : ∀ a ∈ S, Tendsto (z a) atTop (𝓝 (y a))) :
    ∃ V : Idx → Set X, (∀ a ∈ S, IsOpen (V a) ∧ y a ∈ V a) ∧
      ∃ C : Set Idx, IsClub C ∧ ∀ a ∈ S ∩ C, ∃ n, ∀ k ≥ n, ∀ b ∈ S, b < a → z a k ∉ V b := by
  classical
  obtain ⟨B, hb, hB⟩ := exists_basis_mk_le_weight X
  obtain ⟨r⟩ : Nonempty (B ↪ Idx) := (hB.trans hw).trans_eq card_index.symm
  obtain ⟨b, hbb, -⟩ := hb.exists_subset_of_mem_open (mem_univ (y (Classical.arbitrary Idx)))
    isOpen_univ
  have : Nonempty B := ⟨⟨b, hbb⟩⟩
  let d (m : Idx) := (invFun r m).val
  let W (a m : Idx) := if y a ∈ d m then d m else Set.univ
  have hW (a m : Idx) : IsOpen (W a m) ∧ y a ∈ W a m := by
    unfold W
    split
    · exact ⟨hb.isOpen (invFun r m).property, by assumption⟩
    · exact ⟨isOpen_univ, mem_univ _⟩
  let R (a : Idx) (n : ℕ) (b m : Idx) :=
    a ∈ S → b ∈ S → ∀ k ≥ n, z a k ∉ W b m
  have hcut (A : Set Idx) : ∃ h : Idx → Idx, ∀ a, ∃ n, ∀ b < a,
      ¬ (a ∈ A ↔ b ∈ A) → R a n b (h b) := by
    obtain ⟨V, hv, hd⟩ := separated_parts hi A
    have pick (a : Idx) : ∃ m, a ∈ S → W a m ⊆ V a := by
      by_cases ha : a ∈ S
      · obtain ⟨t, ht, hyt, hsub⟩ := hb.exists_subset_of_mem_open (hv a ha).2 (hv a ha).1
        refine ⟨r ⟨t, ht⟩, fun _ ↦ ?_⟩
        simp only [W, d, leftInverse_invFun r.injective (⟨t, ht⟩ : B), ite_eq_left hyt]
        exact hsub
      exact ⟨a, fun h ↦ (ha h).elim⟩
    choose h hh using pick
    refine ⟨h, fun a ↦ ?_⟩
    by_cases ha : a ∈ S
    · obtain ⟨n, hn⟩ := tendsto_atTop'.mp (hz a ha) _ ((hv a ha).1.mem_nhds (hv a ha).2)
      exact ⟨n, fun b _ hneq _ hb k hk hmem ↦
        disjoint_left.mp (hd a ha b hb hneq) (hn k hk) (hh b hb hmem)⟩
    exact ⟨0, fun _ _ _ h ↦ (ha h).elim⟩
  obtain ⟨h, C, hc, hh⟩ := hs R
    (fun _ _ _ _ _ h r ha hb k hk ↦ r ha hb k (h.trans hk)) hcut
  refine ⟨fun a ↦ W a (h a), fun _ _ ↦ hW _ _, C, hc, ?_⟩
  rintro a ⟨ha, hac⟩
  obtain ⟨n, hn⟩ := hh a hac
  exact ⟨n, fun k hk b hb hba ↦ hn b hba ha hb k hk⟩

/-- On a club of indices, a tail of each sequence misses the union of the earlier
neighbourhoods. No bound on the weight of the original compactum is needed. -/
theorem sequence_escape [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (hs : TailSeparation) (hi : Isolated S y) {z : Idx → ℕ → X}
    (hz : ∀ a ∈ S, Tendsto (z a) atTop (𝓝 (y a))) :
    ∃ V : Idx → Set X, (∀ a ∈ S, IsOpen (V a) ∧ y a ∈ V a) ∧
      ∃ C : Set Idx, IsClub C ∧ ∀ a ∈ S ∩ C, ∃ n, ∀ k ≥ n, ∀ b ∈ S, b < a → z a k ∉ V b := by
  choose O ho hy hu using fun a : S ↦ hi a.val a.property
  choose φ h0 h1 _ using fun i : S ↦ exists_continuous_zero_one_of_isClosed
    (ho i).isClosed_compl (isClosed_singleton (x := y i.val))
    (disjoint_singleton_right.mpr (not_not.mpr (hy i)))
  let q (x : X) (i : S) := φ i x
  have hq : Continuous q := continuous_pi fun i ↦ (φ i).continuous
  let e := rangeFactorization q
  have he : Continuous e := hq.rangeFactorization
  have : CompletelyNormalSpace (range q) :=
    completelyNormalSpace_of_isClosedMap_surjective he he.isClosedMap rangeFactorization_surjective
  have hw : weight (range q) ≤ ℵ₁ :=
    (weight_subtype_le _).trans (weight_power_le ((mk_subtype_le _).trans_eq card_index)
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le))
  have hi' : Isolated S (e ∘ y) := by
    intro a ha
    let i : S := ⟨a, ha⟩
    let V : Set (range q) := {x | x.val i ≠ 0}
    have hv : IsOpen V := isOpen_ne_fun ((continuous_apply i).comp continuous_subtypeVal)
      continuous_const
    refine ⟨V, hv, ?_, fun b hb h ↦ hu i b hb ?_⟩
    · exact (h1 i (mem_singleton _)).trans_ne one_ne_zero
    · exact of_not_not fun hn ↦ h (h0 i hn)
  obtain ⟨V, hv, C, hc, h⟩ := small_escape hs hw hi' (z := fun a ↦ e ∘ z a)
    (fun a ha ↦ (he.tendsto _).comp (hz a ha))
  exact ⟨fun a ↦ e ⁻¹' V a, fun a ha ↦ ⟨(hv a ha).1.preimage he, (hv a ha).2⟩, C, hc, h⟩

end TopologyByExample.TightReflection
