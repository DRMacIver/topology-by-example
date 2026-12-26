/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.FreePoset
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.RandomSouslin.Unrelated

/-!
# Free or bounded sets and thin relations

To prove that each relation on `ω₁` has an uncountable free or bounded set it suffices to find
uncountable free sets for the nonempty thin relations. Let `R` be a relation without uncountable
bounded sets, and let `U` be a uniform ultrafilter on `ω₁`. The ordinals `α` such that `R α β` holds
for `U`-almost all `β` form a bounded set. If the pairs with these first elements are removed, the
relation becomes thin.

* `Thin.anti`: thin relations are thin in smaller models with the same first uncountable cardinal.
* `freeOrBoundedIn_of_thin`: the reduction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreePoset

open TransitiveModel

/-- Countability of sets of countable ordinals passes to smaller models with the same first
uncountable cardinal. -/
private theorem isCountableIn_anti {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    (hN : N ⊆ N') (h1 : aleph1In N' = aleph1In N) {A : ZFSet.{u}} (hA : A ∈ N)
    (h : IsCountableIn N' A) : IsCountableIn N A := by
  by_contra hc
  obtain ⟨i, hi, hii⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hc
  refine not_isCountableIn_aleph1In (M := N') ?_
  rw [h1]
  exact hasInjectionIn_trans (hN aleph1In_mem) (hN hA) omega_mem ⟨i, hN hi, hii⟩ h

/-- A thin relation is thin in each smaller model with the same first uncountable cardinal. -/
theorem Thin.anti {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] (hN : N ⊆ N')
    (h1 : aleph1In N' = aleph1In N) {S : ZFSet.{u}} (hS : S ∈ N) (h : Thin N' S) : Thin N S := by
  refine ⟨hS, h1 ▸ h.sub, fun A hA hAW hb ↦ isCountableIn_anti hN h1 hA
    (h.bounded A (hN hA) (h1.symm ▸ hAW) fun c hc hf ↦ ?_), fun c hc hf ↦ ?_⟩
  · obtain ⟨hcA, hcf⟩ := (finitePartIn_iff hc).mp hf
    obtain ⟨c', hc', hm⟩ := CccPrecaliber.exists_finite_mem hA hcf.toFinset fun x hx ↦
      hcA (hcf.mem_toFinset.mp hx)
    have hc' := (mem_b3FinSubsetsIn hA).mp hc' |>.1
    obtain rfl : c' = c := ZFSet.ext fun x ↦ (hm x).trans hcf.mem_toFinset
    rw [h1]
    exact hb c' hc' ((finitePartIn_iff hc').mpr ⟨hcA, hcf⟩)
  · obtain ⟨hcW, hcf⟩ := (finitePartIn_iff hc).mp hf
    have := h.above c (hN hc) ((finitePartIn_iff (hN hc)).mpr ⟨h1.symm ▸ hcW, hcf⟩)
    rwa [h1] at this

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- A relation without uncountable bounded sets contains a thin one. The other pairs which are
increasing have their first elements in a countable set. -/
theorem exists_thin {R : ZFSet.{u}} (hR : R ∈ N) (hno : ∀ A ∈ N, A ⊆ aleph1In N →
    BoundedSetIn N (aleph1In N) R A → IsCountableIn N A) :
    ∃ S, Thin N S ∧ ∃ z ∈ N, IsCountableIn N z ∧ ∀ α ∈ aleph1In N, ∀ β ∈ aleph1In N, α ∈ β →
      α ∉ z → ZFSet.pair α β ∈ R → ZFSet.pair α β ∈ S := by
  have h1 := aleph1In_mem (M := N)
  obtain ⟨U, hU, -⟩ := exists_isUniformUltrafilterIn (M := N) isCofinalAleph1In_aleph1In h1
    fun _ h ↦ h
  have hUN := hU.mem
  let row (α : ZFSet.{u}) := ZFSet.sep (fun β ↦ ZFSet.pair α β ∈ R) (aleph1In N)
  have hrow {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : row α ∈ N := by
    have := TransitiveModel.trans h1 hα
    exact sep_mem_of_definable (by zfdef) h1
  let z := ZFSet.sep (fun α ↦ ∃ A ∈ U, ∀ β ∈ A, ZFSet.pair α β ∈ R) (aleph1In N)
  have hz : z ∈ N := sep_mem_of_definable (by zfdef) h1
  have hzU {α : ZFSet.{u}} (hα : α ∈ z) : row α ∈ U := by
    obtain ⟨hα, A, hA, h⟩ := ZFSet.mem_sep.mp hα
    exact hU.upward A hA _ (hrow hα) ZFSet.sep_subset fun β hβ ↦
      ZFSet.mem_sep.mpr ⟨hU.subset A hA hβ, h β hβ⟩
  have hzb : IsCountableIn N z := by
    refine hno z hz ZFSet.sep_subset fun c hc hf ↦ ?_
    obtain ⟨hcz, hcf⟩ := (finitePartIn_iff hc).mp hf
    obtain ⟨δ, hδ, hb⟩ := exists_bound_finset (M := N) hcf.toFinset id fun x hx ↦
      (ZFSet.mem_sep.mp (hcz (hcf.mem_toFinset.mp hx))).1
    obtain ⟨β, hβ, hδβ, h⟩ := hU.exists_common hcf.toFinset row (fun x hx ↦
      hzU (hcz (hcf.mem_toFinset.mp hx))) hδ
    exact ⟨β, hβ, fun α hα ↦ ⟨hb β hβ hδβ α (hcf.mem_toFinset.mpr hα),
      (ZFSet.mem_sep.mp (h α (hcf.mem_toFinset.mpr hα))).2⟩⟩
  let S := ZFSet.sep (fun p ↦ ∃ α ∈ aleph1In N, ∃ β ∈ aleph1In N, p = ZFSet.pair α β ∧ α ∈ β ∧
    α ∉ z) R
  have hS : S ∈ N := sep_mem_of_definable (by zfdef) hR
  have hSz {α β : ZFSet.{u}} (h : ZFSet.pair α β ∈ S) : ZFSet.pair α β ∈ R ∧ α ∉ z := by
    obtain ⟨hR, α', -, β', -, he, -, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hR, h⟩
  refine ⟨S, ⟨hS, fun p hp ↦ ?_, fun A hA hAW hb ↦ hno A hA hAW fun c hc hf ↦ ?_,
    fun c hc hf γ hγ ↦ ?_⟩, z, hz, hzb, fun α hα β hβ hlt hαz h ↦
      ZFSet.mem_sep.mpr ⟨h, α, hα, β, hβ, rfl, hlt, hαz⟩⟩
  · obtain ⟨-, α, hα, β, hβ, he, hlt, -⟩ := ZFSet.mem_sep.mp hp
    exact ⟨α, hα, β, hβ, he, hlt⟩
  · obtain ⟨β, hβ, h⟩ := hb c hc hf
    exact ⟨β, hβ, fun α hα ↦ ⟨(h α hα).1, (hSz (h α hα).2).1⟩⟩
  · obtain ⟨hcW, hcf⟩ := (finitePartIn_iff hc).mp hf
    let off (α : ZFSet.{u}) := ZFSet.sep (fun β ↦ ZFSet.pair α β ∉ S) (aleph1In N)
    obtain ⟨β, hβ, hγβ, h⟩ := hU.exists_common hcf.toFinset off (fun α hα ↦ by
      have hα := hcW (hcf.mem_toFinset.mp hα)
      have hαN := TransitiveModel.trans h1 hα
      have hoff : off α ∈ N := sep_mem_of_definable (by zfdef) h1
      rcases hU.ultra _ hoff ZFSet.sep_subset with h | h
      · exact h
      have hαz : α ∈ z := ZFSet.mem_sep.mpr ⟨hα, _, h, fun β hβ ↦ by
        obtain ⟨hβ, hn⟩ := ZFSet.mem_sdiff.mp hβ
        by_contra hR
        exact hn (ZFSet.mem_sep.mpr ⟨hβ, fun h ↦ hR (hSz h).1⟩)⟩
      obtain ⟨β, hβ, -⟩ := hU.unbounded _ h _ omega_mem_aleph1In
      obtain ⟨hβ, hn⟩ := ZFSet.mem_sdiff.mp hβ
      exact (hn (ZFSet.mem_sep.mpr ⟨hβ, fun h ↦ (hSz h).2 hαz⟩)).elim) hγ
    exact ⟨β, hβ, hγβ, fun α hα ↦ (ZFSet.mem_sep.mp (h α (hcf.mem_toFinset.mpr hα))).2⟩

/-- **The reduction to thin relations.** If each nonempty thin relation has an uncountable free set,
then each relation has an uncountable free or bounded set. -/
theorem freeOrBoundedIn_of_thin (h : ∀ S, Thin N S → S ≠ ∅ → ∃ A ∈ N, A ⊆ aleph1In N ∧
    ¬IsCountableIn N A ∧ ∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ S) : FreeOrBoundedIn N := by
  intro R hR
  by_cases hb : ∃ A ∈ N, A ⊆ aleph1In N ∧ ¬IsCountableIn N A ∧ BoundedSetIn N (aleph1In N) R A
  · obtain ⟨A, hA, hAW, hAc, hb⟩ := hb
    exact ⟨A, hA, hAW, hAc, .inr hb⟩
  push Not at hb
  obtain ⟨S, hS, z, hz, hzc, hRS⟩ := exists_thin hR fun A hA hAW hAb ↦ by
    by_contra hc
    exact hb A hA hAW hc hAb
  obtain ⟨A, hA, hAW, hAc, hf⟩ : ∃ A ∈ N, A ⊆ aleph1In N ∧ ¬IsCountableIn N A ∧
      ∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ S := by
    by_cases h0 : S = ∅
    · exact ⟨_, aleph1In_mem, fun _ h ↦ h, not_isCountableIn_aleph1In, fun _ _ _ _ _ ↦
        h0 ▸ ZFSet.notMem_empty _⟩
    · exact h S hS h0
  have hAz : ZFSet.sep (fun α ↦ α ∉ z) A ∈ N := sep_mem_of_definable (by zfdef) hA
  refine ⟨_, hAz, fun _ h ↦ hAW (ZFSet.mem_sep.mp h).1, fun hc ↦ hAc ?_,
    .inl fun α hα β hβ hlt h ↦ ?_⟩
  · refine isCountableIn_of_subset hA (union_mem hAz hz) (fun α hα ↦ ?_)
      (isCountableIn_union hAz hz hc hzc)
    by_cases hαz : α ∈ z
    exacts [ZFSet.mem_union.mpr (.inr hαz),
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨hα, hαz⟩))]
  · obtain ⟨hα, hαz⟩ := ZFSet.mem_sep.mp hα
    have hβ := (ZFSet.mem_sep.mp hβ).1
    exact hf α hα β hβ hlt (hRS α (hAW hα) β (hAW hβ) hlt hαz h)

end TopologyByExample.Forcing.FreePoset
