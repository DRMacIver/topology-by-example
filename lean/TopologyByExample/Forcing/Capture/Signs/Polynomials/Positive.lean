/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Exceptions
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Present
import TopologyByExample.Forcing.CreatureQSet.Thin

/-!
# Testing positivity by countably many prescriptions

For each finite prescription we can impose every additional prescription beyond
a countable bound. Take a countable ordinal closed under choosing such bounds.
Testing all finite prescriptions below this ordinal then suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open CreatureQSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {L x Y g a b ξ δ α : ZFSet.{u}}

/-- Find a countable ordinal closed under choosing bounds for finite subsets. -/
theorem closed_bound {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 V R)
    (he : ∀ a ∈ pool (aleph1In V), ∃ ξ ∈ aleph1In V, R a ξ) :
    ∃ δ ∈ aleph1In V, ∅ ∈ δ ∧ ∀ a, Small δ a → ∃ ξ ∈ δ, R a ξ := by
  have h₁ := aleph1In_mem (M := V)
  have ha := pool_mem h₁
  have hΞ := pairSep_mem hr ha h₁
  have h₀ : ∅ ∈ aleph1In V :=
    isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In (zfNat_mem_omega 0)
  obtain ⟨δ, hδ, hδ₀, h⟩ := exists_height ha hΞ h₀ (by
    intro a ha
    obtain ⟨ξ, hξ, he⟩ := he a ha
    exact ⟨ξ, hξ, pair_mem_pairSep.mpr ⟨ha, hξ, he⟩⟩)
  refine ⟨δ, hδ, hδ₀, fun a hh ↦ ?_⟩
  have hak := mem_pool.mpr (show Small (aleph1In V) a from
    ⟨hh.1, fun _ hx ↦ isOrdinal_aleph1In.isTransitive _ hδ (hh.2 hx)⟩)
  obtain ⟨ξ, hξ, he⟩ := h a hak hh.1 hh.2
  exact ⟨ξ, hξ, (pair_mem_pairSep.mp he).2.2⟩

theorem late_index (hδ : δ ∈ aleph1In V) (hξ : ξ ∈ δ) (hα : α ∈ aleph1In V) (he : α ∉ δ) :
    ξ ⊆ α := by
  have ha := isOrdinal_aleph1In.mem hα
  have hd := isOrdinal_aleph1In.mem hδ
  have hs := hd.isTransitive _ hξ
  rcases ha.mem_trichotomous hd with h | h | h
  · exact (he h).elim
  · exact h.symm ▸ hs
  · exact fun _ hx ↦ ha.isTransitive _ h (hs hx)

theorem early_mask (hb : Small (aleph1In V) b) (δ : ZFSet.{u}) : Small δ (b ∩ δ) :=
  ⟨hb.1.subset fun _ h ↦ (ZFSet.mem_inter.mp h).1, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩

namespace Data

variable (h : Data V L x Y)

include h in
/-- Impose a fixed prescription on a family of tests. -/
theorem mask_test (F : Frame V S X B) (hs : Stored V S B) (ha : a ∈ V) :
    Unary S B (fun l ↦ l ∈ ZFSet.omega ∧ Mask L x Y a l) := by
  have hω := omega_mem (M := V)
  have hd : ZFSet.sep (Mask L x Y a) ZFSet.omega ∈ V :=
    sep_mem_of_definable (by zfdef [h.mask_def]) hω
  have ha' := hs.real F.alg hd ZFSet.sep_subset
  exact Read.of_iff F.alg.toDomain (Read.pred F.alg ha' (.var 0)) fun _ _ ↦ ZFSet.mem_sep

include h in
theorem tail (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) (hg : g ∈ B) (ha : a ∈ V) :
    ∃ ξ ∈ aleph1In V, Tail V S L x Y g a ξ := by
  have ht := F.alg
  let P z l := row g z l ∧ l ∈ ZFSet.omega ∧ Mask L x Y a l
  have hp : Binary S B P := by
    unfold P
    trace_def ht [binary_row ht hg, h.mask_test F hs ha]
  obtain ⟨ξ, hξ, hh⟩ := h.eventually_ready hmv F hs hl hp
  refine ⟨ξ, hξ, fun b hb he z hz hr ↦ ?_⟩
  let c := ZFSet.sep (fun α ↦ α ∉ a) b
  have hc : Small (aleph1In V) c := (mem_pool.mp hb).sep _
  have hlate (α) (hα : α ∈ c) : ξ ⊆ α :=
    (he α (ZFSet.mem_sep.mp hα).1).resolve_left (ZFSet.mem_sep.mp hα).2
  have hr' : Big L (P z) :=
    Big.mono hr h.letters fun l hl hh ↦ ⟨hh.1, hl, hh.2⟩
  refine (h.impose_ready hc (hh _ hc hlate z hz hr')).mono h.letters fun l _ h ↦ ⟨h.1.1, ?_⟩
  intro α hα
  by_cases ha : α ∈ a
  · exact h.1.2.2 α ha
  exact h.2 α (ZFSet.mem_sep.mpr ⟨hα, ha⟩)

include h in
theorem positive_test (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) (hg : g ∈ B) :
    Unary S B (fun z ↦ PositiveFor V L x Y (row g z)) := by
  have hv := trans hs.tests hg
  have hd := F.alg.toDomain
  have hp := pool_mem (aleph1In_mem (M := V))
  obtain ⟨δ, hδ, _, hb⟩ := closed_bound (h.tail_def hs.domain hd hv)
    (fun _ ha ↦ h.tail hmv F hs hl hg (trans hp ha))
  have hδ' := trans aleph1In_mem hδ
  have hA := pool_mem hδ'
  have hd' : Definable2 V (fun a z ↦ ¬ Rich L x Y g z a) := by
    zfdef [h.rich_def hs.domain hd hv]
  have ht := hs.union hA (pool_countable hδ' (isCountableIn_of_mem_aleph1In hδ))
    hd' (fun _ ha ↦ Unary.test (Read.not F.alg (h.rich_test F hs hg (trans hA ha))))
  refine Read.of_iff hd (Read.not F.alg (ht.unary F.alg)) fun ρ hρ ↦ ?_
  simp only [not_exists, not_and, not_not]
  constructor
  · intro ha b hb'
    obtain ⟨ξ, hξ, htail⟩ := hb _ (early_mask (mem_pool.mp hb') δ)
    refine htail b hb' ?_ (ρ 0) (hρ 0) (ha _ (mem_pool.mpr (early_mask (mem_pool.mp hb') δ)))
    intro α hα
    by_cases he : α ∈ δ
    · exact .inl (ZFSet.mem_inter.mpr ⟨hα, he⟩)
    exact .inr (late_index hδ hξ ((mem_pool.mp hb').2 hα) he)
  · intro he a ha
    have hh := mem_pool.mp ha
    exact he a (mem_pool.mpr ⟨hh.1, fun _ hx ↦
      isOrdinal_aleph1In.isTransitive _ hδ (hh.2 hx)⟩)

include h in
/-- Positivity of sign requests has the uniformity needed for guide construction. -/
theorem positive (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) : Positive S B (PositiveFor V L x Y) where
  letters := F.naturals
  witness _ hp := hp.witness h.letters
  mono _ _ hp := hp.mono h.letters
  cover _ _ _ hp := hp.cover h.letters
  test G hg := by
    have ht := h.positive_test hmv F hs hl (g := code S G) hg.test
    refine Read.of_iff F.alg.toDomain ht fun ρ hρ ↦ ?_
    have he (l) (hl : l ∈ ZFSet.omega) :
        row (code S G) (ρ 0) l ↔ G (ρ 0) l := row_code F.alg.toDomain (hρ 0) (F.alg.nat hl)
    exact ⟨fun hp ↦ hp.mono h.letters fun l hl ↦ (he l hl).mp,
      fun hp ↦ PositiveFor.mono hp h.letters fun l hl ↦ (he l hl).mpr⟩

end Data

end TopologyByExample.Forcing.CaptureSmall
