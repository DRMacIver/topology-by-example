/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Proper
import TopologyByExample.Forcing.Proper.CountableCover

/-!
# An uncountable set meeting every old orthogonal set finitely

On any uncountable subspace whose orthogonal subsets are all countable,
each promise excludes only countably many points. The generic union has
uncountable intersection with this subspace and finite intersection with
each ground-model set orthogonal to the ideal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets.IsPIdeal

open TransitiveModel TreePoset
open FarRelationRows (fst snd fst_pair snd_pair definable_fst definable_snd fst_mem snd_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X Y I a z p C : ZFSet.{u}}

local notation "𝒯" => finSubsetsIn V X

private def Accepts (I T a z x : ZFSet.{u}) : Prop :=
  ∀ d ∈ I, ∃ e ∈ snd z, Almost T d e ∧ (∀ i ∈ a, i ∉ fst z → i ∈ e) ∧ x ∈ e

section Extend

variable (S : IsPIdeal V X I) (hY : Y ∈ V)
  (ho : ∀ B ∈ V, B ⊆ Y → (∀ a ∈ I, a ∩ B ∈ finSubsetsIn V X) → IsCountableIn V B)

include S hY ho

/-- A single promise can exclude only countably many points. -/
private theorem exceptions (hz : z ∈ V) (ha : a ∈ V) (hk : Keeps I 𝒯 z a ∅) :
    ∃ B ∈ ctbl V Y, ∀ x ∈ Y, x ∉ B → Accepts I 𝒯 a z x := by
  let B := ZFSet.sep (fun x ↦ ¬ Accepts I 𝒯 a z x) Y
  have hB : B ∈ V := by
    have h₁ := S.mem
    have h₂ := finSubsetsIn_mem S.space
    have h₃ := fst_mem hz
    have h₄ := snd_mem hz
    refine sep_mem_of_definable ?_ hY
    unfold Accepts Almost
    zfdef
  refine ⟨B, (mem_ctbl hY).mpr ⟨hB, ZFSet.sep_subset, ho B hB ZFSet.sep_subset ?_⟩,
    fun x hx hn ↦ by_contra fun h ↦ hn (ZFSet.mem_sep.mpr ⟨hx, h⟩)⟩
  intro c hc
  obtain ⟨f, hf, h⟩ := S.tail hz ha hk hc
  refine mem_finSubsetsIn_of_subset S.space hf fun x hx ↦ ?_
  obtain ⟨hx, hxB⟩ := ZFSet.mem_inter.mp hx
  refine by_contra fun hn ↦ (ZFSet.mem_sep.mp hxB).2 fun d hd ↦ ?_
  obtain ⟨e, he, h₁, h₂, h₃⟩ := h _ hd
  exact ⟨e, he, h₁, h₂, h₃ (ZFSet.mem_sdiff.mpr ⟨hx, hn⟩)⟩

/-- All promises of a condition allow a point of `Y` outside a given countable set. -/
theorem extend_on (hs : Y ⊆ X) (hu : ¬ IsCountableIn V Y) (hp : p ∈ conds V X I)
    (hC : C ∈ V) (hc : IsCountableIn V C) :
    ∃ q, S.poset.Le q p ∧ ∃ x ∈ fst q, x ∈ Y ∧ x ∉ C := by
  obtain ⟨ha, hP, hk⟩ := mem_conds hp
  have haV := trans S.mem ha
  obtain ⟨hv, -, hy⟩ := (mem_ctbl S.base_mem).mp hP
  have ht := finSubsetsIn_mem S.space
  have hi := S.mem
  obtain ⟨F, hF, hf, h⟩ := exists_selector_of_definable hv (ctbl_mem hY)
    (P := fun z B ↦ ∀ x ∈ Y, x ∉ B → Accepts I 𝒯 (fst p) z x)
    (by
      unfold Accepts Almost
      zfdef [definable_fst, definable_snd]
        <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem)
    fun z hz ↦ S.exceptions hY ho (trans hv hz) haV (hk _ hz)
  have hr := ran_mem hF
  have hu' := sUnion_mem hr
  have hs' := isCountableIn_sUnion_of_isCountableIn hr (isCountableIn_ran hv hy hF hf)
    fun _ h ↦ ((mem_ctbl hY).mp (ran_subset_of_isFunc hf h)).2.2
  obtain ⟨x, hx, hn⟩ : ∃ x ∈ Y, x ∉ C ∪ ZFSet.sUnion (ran F) := by
    by_contra! h
    exact hu (isCountableIn_of_subset hY (union_mem hC hu') (fun _ ↦ h _)
      (isCountableIn_union hC hu' hc hs'))
  refine ⟨cond I 𝒯 (insert x (fst p)) (promises p), S.le_iff.mpr ⟨cond_mem.mpr
    ⟨S.adjoin (hs hx) ha, hP, ?_⟩, hp, by rw [fst_cond]; exact fun _ ↦ ZFSet.mem_insert_of_mem _,
    by rw [promises_cond]⟩, x, by rw [fst_cond]; exact ZFSet.mem_insert _ _, hx,
    fun h ↦ hn (ZFSet.mem_union.mpr (.inl h))⟩
  intro z hz d hd
  have hz' : x ∉ apply F z := fun hx ↦ hn (ZFSet.mem_union.mpr (.inr
    (ZFSet.mem_sUnion.mpr ⟨_, apply_mem_ran_of_isFunc hf hz, hx⟩)))
  obtain ⟨e, he, h₁, h₂, h₃⟩ := h _ hz _ hx hz' d hd
  refine ⟨e, he, h₁, fun i hi hni ↦ ?_, ZFSet.empty_subset _⟩
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  exacts [h₃, h₂ i hi hni]

end Extend

/-- All promises of a condition allow a point outside a given countable set. -/
theorem extend (S : IsPIdeal V X I) (ho : CountableOrthogonal V X I)
    (hu : ¬ IsCountableIn V X) (hp : p ∈ conds V X I) (hC : C ∈ V)
    (hc : IsCountableIn V C) : ∃ q, S.poset.Le q p ∧ ∃ x ∈ fst q, x ∉ C :=
  let ⟨q, hq, x, hx, _, hn⟩ := S.extend_on S.space ho (fun _ h ↦ h) hu hp hC hc
  ⟨q, hq, x, hx, hn⟩

variable {N : CTM.{u}}

/-- The generic union restricted to `Y` is uncountable and orthogonal to all old
orthogonal sets, provided every orthogonal subset of `Y` is countable. -/
theorem exists_uncountable_on (S : IsPIdeal N.carrier X I) (hp : IsProperIn N.carrier S.poset)
    (hY : Y ∈ N.carrier) (hs : Y ⊆ X) (hu : ¬ IsCountableIn N.carrier Y)
    (ho : ∀ B ∈ N.carrier, B ⊆ Y →
      (∀ a ∈ I, a ∩ B ∈ finSubsetsIn N.carrier X) → IsCountableIn N.carrier B)
    {G : Set ZFSet.{u}} (hG : IsGeneric S.poset G) :
    ∃ B ∈ (N.extend _ hG).carrier, B ⊆ Y ∧ ¬ IsCountableIn (N.extend _ hG).carrier B ∧
      ∀ A ∈ N.carrier, (∀ a ∈ I, a ∩ A ∈ finSubsetsIn N.carrier X) →
        B ∩ A ∈ finSubsetsIn N.carrier X := by
  have hNW : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  let B := ZFSet.sep (fun x ↦ ∃ p ∈ genericSet S.poset G, x ∈ fst p) Y
  have hB : B ∈ (N.extend _ hG).carrier := by
    have hg := genericSet_mem_genericExtension S.poset hG.toIsFilter
    change genericSet S.poset G ∈ (N.extend _ hG).carrier at hg
    refine sep_mem_of_definable ?_ (hNW hY)
    zfdef [definable_fst]
    exact fun _ ↦ fst_mem
  have hbs : B ⊆ Y := ZFSet.sep_subset
  have hmem {x} : x ∈ B ↔ x ∈ Y ∧ ∃ p ∈ G, x ∈ fst p := by
    rw [ZFSet.mem_sep]
    simp only [mem_genericSet hG.subset]
  refine ⟨B, hB, hbs, fun hc ↦ ?_, fun A hA h ↦ ?_⟩
  · obtain ⟨C, hC, hCc, hBC⟩ := proper_countable_cover N S.poset
      hp hG hY hB hbs hc
    have hd : Definable1 N.carrier fun q ↦ ∃ x ∈ fst q, x ∈ Y ∧ x ∉ C := by
      zfdef [definable_fst]
      exact fun _ ↦ fst_mem
    obtain ⟨p, hp, ⟨x, hx, hy, hn⟩, -⟩ :=
      hG.meets_definable_denseBelow hG.one_mem hd fun p hp _ ↦ by
        obtain ⟨q, hq, h⟩ := S.extend_on hY ho hs hu hp hC hCc
        exact ⟨q, hq.mem_left, hq, h⟩
    exact hn (hBC (hmem.mpr ⟨hy, p, hp, hx⟩))
  let H := ZFSet.sep (fun a ↦ ∀ x ∈ a, x ∉ A) I
  have hH : H ∈ N.carrier := sep_mem_of_definable (by zfdef) S.mem
  have hcof : Cofinal I (finSubsetsIn N.carrier X) H := by
    intro a ha
    have ha' := S.mono (sdiff_mem (trans S.mem ha) hA) (fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1) ha
    refine ⟨_, ZFSet.mem_sep.mpr ⟨ha', fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).2⟩,
      _, h _ ha, fun x hx hn ↦ ZFSet.mem_sdiff.mpr ⟨hx, fun h ↦ hn (ZFSet.mem_inter.mpr ⟨hx, h⟩)⟩⟩
  have hd : Definable1 N.carrier fun q ↦ ∃ a ∈ I, ZFSet.pair a H ∈ promises q := by
    have hi := S.mem
    unfold promises
    zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  obtain ⟨p, hp, ⟨a, ha, hz⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd fun p hp _ ↦ by
    obtain ⟨q, hq, hz⟩ := S.add_promise hp hH ZFSet.sep_subset hcof
    exact ⟨q, hq.mem_left, hq, _, (mem_conds hp).1, hz⟩
  refine mem_finSubsetsIn_of_subset S.space (h _ ha) fun x hx ↦ ?_
  obtain ⟨hx, hxA⟩ := ZFSet.mem_inter.mp hx
  obtain ⟨-, q, hq, hxq⟩ := hmem.mp hx
  obtain ⟨r, -, hrp, hrq⟩ := hG.directed hp hq
  have hk := (mem_conds (S.le_iff.mp hrp).1).2.2 _ ((S.le_iff.mp hrp).2.2.2 hz)
  rw [Keeps, fst_pair, snd_pair] at hk
  obtain ⟨e, he, -, hfit, -⟩ := hk _ S.empty
  exact ZFSet.mem_inter.mpr ⟨by_contra fun hn ↦ (ZFSet.mem_sep.mp he).2 x
    (hfit x ((S.le_iff.mp hrq).2.2.1 hxq) hn) hxA, hxA⟩

/-- **An uncountable set orthogonal to every old set orthogonal to the ideal.**
The conclusion is absolute upwards to extensions preserving `ω₁` for the given
ground-model family of tests. -/
theorem exists_uncountable (S : IsPIdeal N.carrier X I)
    (hX : X ⊆ heredCardLtIn N.carrier (aleph1In N.carrier))
    (hu : ¬ IsCountableIn N.carrier X) (ho : CountableOrthogonal N.carrier X I)
    {G : Set ZFSet.{u}} (hG : IsGeneric S.poset G) :
    ∃ B ∈ (N.extend _ hG).carrier, B ⊆ X ∧ ¬ IsCountableIn (N.extend _ hG).carrier B ∧
      ∀ A ∈ N.carrier, (∀ a ∈ I, a ∩ A ∈ finSubsetsIn N.carrier X) →
        B ∩ A ∈ finSubsetsIn N.carrier X :=
  S.exists_uncountable_on (S.hasPairedMasters hX).isPicIn.proper S.space (fun _ h ↦ h) hu ho hG

end TopologyByExample.Forcing.ThinSets.IsPIdeal
