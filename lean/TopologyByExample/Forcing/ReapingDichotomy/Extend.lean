/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ReapingDichotomy.Order

/-!
# Adding points in the absence of a countable orthogonal cover

The points excluded by a single promise form a set orthogonal to the
ideal. Thus the countably many promises of a condition allow some point
outside any prescribed countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace ThinSets

open TransitiveModel TreePoset
open FarRelationRows (fst snd definable_fst definable_snd fst_mem snd_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X I C p z : ZFSet.{u}}

local notation "𝒯" => finSubsetsIn V X

/-- A countable cover apart from countably many points yields a countable cover. -/
theorem countablyCovered_of_remainder (hX : X ∈ V) {D : ZFSet.{u}}
    (hD : D ∈ V) (hd : IsCountableIn V D) (ho : ∀ b ∈ D, Orthogonal V X I b)
    (hC : C ∈ V) (hc : IsCountableIn V C) (hs : ∀ x ∈ X, x ∉ C → ∃ b ∈ D, x ∈ b) :
    CountablyCovered V X I := by
  have hi := inter_mem hC hX
  have hf := finSubsetsIn_mem hi
  have hn := isCountableIn_finSubsetsIn hi
    (isCountableIn_of_subset hi hC zfInter_subset_left hc)
  refine ⟨_, union_mem hD hf, isCountableIn_union hD hf hd hn, fun b hb ↦ ?_, fun x hx ↦ ?_⟩
  · rcases ZFSet.mem_union.mp hb with h | h
    · exact ho _ h
    have hs : b ⊆ X := fun _ hx ↦ (ZFSet.mem_inter.mp (subset_of_mem_finSubsetsIn hi h hx)).2
    have hb := mem_finSubsetsIn_of_finite hX (finite_of_mem_finSubsetsIn hi h) hs
    exact ⟨hs, fun _ _ ↦ mem_finSubsetsIn_of_subset hX hb zfInter_subset_right⟩
  by_cases h : x ∈ C
  · exact ⟨{x}, ZFSet.mem_union.mpr (.inr (singleton_mem_finSubsetsIn hi
      (ZFSet.mem_inter.mpr ⟨h, hx⟩))), ZFSet.mem_singleton.mpr rfl⟩
  obtain ⟨b, hb, hxb⟩ := hs x hx h
  exact ⟨b, ZFSet.mem_union.mpr (.inl hb), hxb⟩

namespace IsPIdeal

private def Allows (I T p z x : ZFSet.{u}) : Prop :=
  ∀ d ∈ I, ∃ e ∈ snd z, Almost T d e ∧ (∀ i ∈ fst p, i ∉ fst z → i ∈ e) ∧ x ∈ e

variable (S : IsPIdeal V X I)

include S

/-- All points which cannot be added because of one promise form an
orthogonal set. -/
private theorem exceptional (hp : p ∈ conds V X I) (hz : z ∈ promises p) :
    ∃ B ∈ powersetIn V X, Orthogonal V X I B ∧ ∀ x ∈ X, x ∉ B → Allows I 𝒯 p z x := by
  obtain ⟨ha, hP, hk⟩ := mem_conds hp
  have hv := trans ((mem_ctbl S.base_mem).mp hP).1 hz
  let B := ZFSet.sep (fun x ↦ ¬ Allows I 𝒯 p z x) X
  have hB : B ∈ V := by
    have h₁ := S.mem
    have h₂ := finSubsetsIn_mem S.space
    have h₃ := trans S.conds_mem hp
    refine sep_mem_of_definable ?_ S.space
    unfold Allows Almost
    zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  refine ⟨B, (mem_powersetIn S.space).mpr ⟨hB, ZFSet.sep_subset⟩, ⟨ZFSet.sep_subset, ?_⟩,
    fun x hx hn ↦ by_contra fun h ↦ hn (ZFSet.mem_sep.mpr ⟨hx, h⟩)⟩
  intro c hc
  obtain ⟨f, hf, h⟩ := S.tail hv (trans S.mem ha) (hk _ hz) hc
  refine mem_finSubsetsIn_of_subset S.space hf fun x hx ↦ ?_
  obtain ⟨hx, hxB⟩ := ZFSet.mem_inter.mp hx
  refine by_contra fun hn ↦ (ZFSet.mem_sep.mp hxB).2 fun d hd ↦ ?_
  obtain ⟨e, he, h₁, h₂, h₃⟩ := h _ hd
  exact ⟨e, he, h₁, h₂, h₃ (ZFSet.mem_sdiff.mpr ⟨hx, hn⟩)⟩

/-- Without a countable orthogonal cover it is dense to add points
outside any prescribed countable set. -/
theorem extend_of_not_covered (ho : ¬ CountablyCovered V X I) (hp : p ∈ conds V X I)
    (hC : C ∈ V) (hc : IsCountableIn V C) :
    ∃ q, S.poset.Le q p ∧ ∃ x ∈ fst q, x ∉ C := by
  obtain ⟨ha, hP, -⟩ := mem_conds hp
  obtain ⟨hv, -, hy⟩ := (mem_ctbl S.base_mem).mp hP
  have ht := finSubsetsIn_mem S.space
  have hi := S.mem
  have hX := S.space
  have hp' := trans S.conds_mem hp
  obtain ⟨F, hF, hf, h⟩ := exists_selector_of_definable hv (powersetIn_mem hX)
    (P := fun z B ↦ Orthogonal V X I B ∧ ∀ x ∈ X, x ∉ B → Allows I 𝒯 p z x)
    (by
      unfold Orthogonal Allows Almost
      zfdef [definable_fst, definable_snd]
        <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem)
    fun _ hz ↦ S.exceptional hp hz
  have horth (b) (hb : b ∈ ran F) : Orthogonal V X I b := by
    obtain ⟨z, hz⟩ := mem_ran.mp hb
    rw [← apply_eq_of_mem (isFunction_of_isFunc hf) hz]
    exact (h z (ZFSet.pair_mem_prod.mp (hf.1 hz)).1).1
  obtain ⟨x, hx, hn, hmiss⟩ : ∃ x ∈ X, x ∉ C ∧ ∀ b ∈ ran F, x ∉ b := by
    by_contra! he
    exact ho (countablyCovered_of_remainder S.space (ran_mem hF)
      (isCountableIn_ran hv hy hF hf) horth hC hc he)
  refine ⟨cond I 𝒯 (insert x (fst p)) (promises p), S.le_iff.mpr ⟨cond_mem.mpr
    ⟨S.adjoin hx ha, hP, ?_⟩, hp, by rw [fst_cond]; exact fun _ ↦ ZFSet.mem_insert_of_mem _,
    by rw [promises_cond]⟩, x, by rw [fst_cond]; exact ZFSet.mem_insert _ _, hn⟩
  intro z hz d hd
  obtain ⟨e, he, h₁, h₂, h₃⟩ := (h z hz).2 x hx (hmiss _ (apply_mem_ran_of_isFunc hf hz)) d hd
  refine ⟨e, he, h₁, fun i hi hni ↦ ?_, ZFSet.empty_subset _⟩
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  exacts [h₃, h₂ i hi hni]

end IsPIdeal

end ThinSets

end TopologyByExample.Forcing
