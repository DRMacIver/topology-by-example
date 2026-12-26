/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Merge
public import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Uniform finite omissions

An unbounded relation between countable ordinals and finite subsets of a
fixed countable ordinal has an unbounded fibre. This is the pigeonhole
argument for both the protection of promises and the extension of positive
sets in the ideal forcing of Eisworth, Nyikos and Shelah.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit PartitionTight

variable {θ K A B a b δ α : ZFSet.{u}}

/-- Combine two finite sets of possible exceptions. -/
theorem fin_union (hA : A ∈ V) (ha : a ∈ b3FinSubsetsIn V A) (hb : b ∈ b3FinSubsetsIn V A) :
    a ∪ b ∈ b3FinSubsetsIn V A := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff hA).mp ha
  obtain ⟨ht, hg⟩ := (mem_finSubsetsIn_iff hA).mp hb
  exact (mem_finSubsetsIn_iff hA).mpr ⟨fun _ h ↦ (ZFSet.mem_union.mp h).elim
    (fun h ↦ hs h) (fun h ↦ ht h), (hf.union hg).subset fun _ h ↦ ZFSet.mem_union.mp h⟩

/-- Enlarge the ambient set without changing the finite subset. -/
theorem fin_mono (hA : A ∈ V) (hB : B ∈ V) (hs : A ⊆ B)
    (ha : a ∈ b3FinSubsetsIn V A) : a ∈ b3FinSubsetsIn V B := by
  obtain ⟨ht, hf⟩ := (mem_finSubsetsIn_iff hA).mp ha
  exact (mem_finSubsetsIn_iff hB).mpr ⟨fun _ h ↦ hs (ht h), hf⟩

/-- A finite set in a submodel is a subset of the submodel. -/
theorem fin_subset (H : Model V θ K) (hA : A ∈ V) (ha : a ∈ b3FinSubsetsIn V A)
    (hk : a ∈ K) : a ⊆ K :=
  H.countable_subset hk (isCountableIn_of_isFiniteIn (H.trans hk)
    (CohenSymmetry.finite_in (H.trans hk) ((mem_finSubsetsIn_iff hA).mp ha).2))

/-- Any finite set of ordinals below the height belongs to the submodel. -/
theorem fin_height (H : Model V θ K) (hx : a ∈ K) (hb : b ∈ b3FinSubsetsIn V (Model.height V K)) :
    b ∈ K := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (trans aleph1In_mem H.height_mem)).mp hb
  exact H.finite_mem hx hf fun _ h ↦ (ZFSet.mem_inter.mp (hs h)).1

/-- There are ordinals in the submodel above any prescribed ordinal below its height. -/
theorem above (H : Model V θ K) (hα : α ∈ Model.height V K) :
    ∃ β ∈ Model.height V K, α ∈ β := by
  obtain ⟨hk, ho⟩ := ZFSet.mem_inter.mp hα
  have hn : ∃ x, x ∈ K := ⟨_, hk⟩
  obtain ⟨β, hb, hb', he⟩ := pick_bounded H (H.aleph1 hk) (R := fun β ↦ α ∈ β)
    (by bdef hn) ⟨_, isLimitOrdinal_aleph1In.2.2 _ ho, ZFSet.mem_insert _ _⟩
  exact ⟨β, ZFSet.mem_inter.mpr ⟨hb, hb'⟩, he⟩

/-- For a definable relation, an unbounded supply of finite choices below δ gives one
choice working unboundedly often. -/
theorem uniform_finite (hδ : δ ∈ aleph1In V)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V R)
    (he : ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V, α ∈ β ∧ ∃ e ∈ b3FinSubsetsIn V δ, R β e) :
    ∃ e ∈ b3FinSubsetsIn V δ, ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V, α ∈ β ∧ R β e := by
  have hv := trans aleph1In_mem hδ
  let T := ZFSet.pairSep R (aleph1In V) (b3FinSubsetsIn V δ)
  have ht : T ∈ V := pairSep_mem hd aleph1In_mem (b3FinSubsetsIn_mem hv)
  obtain ⟨θ, K, H, hm⟩ := TreePoset.exists_model_list (V := V) [T, δ] (by simp [ht, hv])
  have htK := hm T (by simp)
  have hdK := hm δ (by simp)
  obtain ⟨β, hb, hgt, e, hE, hr⟩ := he _ H.height_mem
  have hs := H.countable_subset hdK (isCountableIn_of_mem_aleph1In hδ)
  obtain ⟨hes, hef⟩ := (mem_finSubsetsIn_iff hv).mp hE
  have hek := H.finite_mem hdK hef (fun _ h ↦ hs (hes h))
  refine ⟨e, hE, fun α ha ↦ ?_⟩
  by_contra! hn
  have ho := H.aleph1 hdK
  have hx : ∃ x, x ∈ K := ⟨_, hdK⟩
  obtain ⟨γ, hγk, hγ, hg⟩ := pick_bounded H ho
    (R := fun γ ↦ ∀ b ∈ aleph1In V, γ ∈ b → ZFSet.pair b e ∉ T)
    (by bdef hx) ⟨α, ha, fun b h h' ht ↦ hn b h h' (TreePoset.pair_mem_sep.mp ht).2.2⟩
  exact hg β hb ((isOrdinal_aleph1In.mem hb).isTransitive.mem_trans
    (ZFSet.mem_inter.mpr ⟨hγk, hγ⟩) hgt) (TreePoset.pair_mem_sep.mpr ⟨hb, hE, hr⟩)

end TopologyByExample.Forcing.ENS
