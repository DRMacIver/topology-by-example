/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Complete

/-!
# Predicates eventually required at a level

A predicate is required if one of the steps on this or a higher level
implies it. The corresponding subsets of the letters decide each internal
set, and any three of them have nonempty intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S X B Ω π I α β γ D C U A g b z t l k : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}

variable {R T W : ZFSet.{u} → Prop}

/-- The request follows from an instance of a step at some higher level. -/
def Requested (S B Ω π C α : ZFSet.{u}) (R : ZFSet.{u} → Prop) : Prop :=
  ∃ β ∈ Ω, α ⊆ β ∧ ∃ g ∈ B, ZFSet.pair β g ∈ C ∧
    Requires S g (fun l ↦ R (down π β α l))

/-- Two levels have a common higher level. -/
theorem Levels.two (h : Levels V Ω π) (ha : α ∈ Ω) (hb : β ∈ Ω) :
    ∃ γ ∈ Ω, α ⊆ γ ∧ β ⊆ γ := by
  rcases h.total ha hb with h | h
  · exact ⟨β, hb, h, fun _ h ↦ h⟩
  exact ⟨α, ha, fun _ h ↦ h, h⟩

/-- The decision requirement supplies a positive or negative request for
each instance. -/
theorem Decided.for_param (hd : Decided S B Ω π α g C) (hz : z ∈ S) :
    Requested S B Ω π C α (row g z) ∨ Requested S B Ω π C α (fun l ↦ ¬ row g z l) := by
  obtain ⟨β, hβ, hαβ, b, hb, hC, hd'⟩ := hd
  exact (hd' z hz).imp (fun h ↦ ⟨β, hβ, hαβ, b, hb, hC, h⟩)
    fun h ↦ ⟨β, hβ, hαβ, b, hb, hC, h⟩

namespace Requested

/-- Required predicates can be weakened. -/
theorem mono (h : Requested S B Ω π C α R) (hl : Levels V Ω π) (hα : α ∈ Ω)
    (he : ∀ l ∈ ZFSet.omega, R l → T l) : Requested S B Ω π C α T := by
  obtain ⟨β, hβ, hαβ, g, hg, hC, z, hz, hh⟩ := h
  exact ⟨_, hβ, hαβ, g, hg, hC, z, hz, fun l hx ha ↦
    he _ (hl.letter hβ hα hαβ hx) (hh l hx ha)⟩

/-- Widen the upper bound to any sufficiently high level. -/
theorem apply_at (T : Levels V Ω π) (hγ : γ ∈ Ω) (hβ : β ∈ Ω) (hα : α ∈ Ω)
    (hαβ : α ⊆ β) (hβγ : β ⊆ γ)
    (hr : ∀ k ∈ ZFSet.omega, row g z k → R (down π β α k))
    (hl : l ∈ ZFSet.omega) (he : holds π γ (inst β g z) l) : R (down π γ α l) := by
  rw [← T.comp γ hγ β hβ α hα hαβ hβγ l hl]
  exact hr _ (T.letter hγ hβ hβγ hl) (holds_inst.mp he)

end Requested

namespace Context

variable (K : Context V S X B Ω π P I)
include K

/-- Each internal subset of the letters is decided. -/
theorem dichotomy (h : Complete V S B Ω π P C) (hα : α ∈ Ω)
    (ha : A ∈ powersetIn V ZFSet.omega) :
    Requested S B Ω π C α (fun l ↦ l ∈ A) ∨ Requested S B Ω π C α (fun l ↦ l ∉ A) := by
  obtain ⟨ha, he⟩ := (mem_powersetIn omega_mem).mp ha
  have hb := K.stored.real K.frame.alg ha he
  have ht : Binary S B (fun _ l ↦ l ∈ A) := Read.pred K.frame.alg hb (.var 1)
  have hf {l} (hl : l ∈ ZFSet.omega) :=
    row_code (Γ := fun _ l ↦ l ∈ A) K.frame.alg.toDomain K.frame.alg.empty (K.frame.alg.nat hl)
  exact ((h.decide α hα _ ht.test).for_param K.frame.alg.empty).imp
    (fun h ↦ h.mono K.levels hα fun _ hl ↦ (hf hl).mp)
    fun h ↦ h.mono K.levels hα fun _ hl ↦ mt (hf hl).mpr

/-- The required predicate is positive at its own level. -/
theorem positive_of_req (h : Consistent S B Ω π P C) (hα : α ∈ Ω)
    (hr : Requested S B Ω π C α R) : P R := by
  obtain ⟨β, hβ, hαβ, g, -, hC, z, hz, hh⟩ := hr
  have hj := h.joint {inst β g z} (Set.finite_singleton _) (by
    rintro _ (rfl : _ = _)
    exact ZFSet.pair_mem_prod.mpr ⟨hC, hz⟩) β hβ (by simp)
  refine (K.stable β hβ α hα hαβ R).mp (K.positive.mono hj ?_)
  exact fun _ hl h' ↦ Requested.apply_at K.levels hβ hβ hα hαβ (fun _ h ↦ h) hh hl
    (h' _ (Set.mem_singleton _))

/-- Realize three required assertions simultaneously, possibly at different
levels, by projecting a single letter. -/
theorem three (h : Consistent S B Ω π P C) (hα : α ∈ Ω) (hβ : β ∈ Ω) (hγ : γ ∈ Ω)
    (hr : Requested S B Ω π C α R) (ht : Requested S B Ω π C β T)
    (hw : Requested S B Ω π C γ W) :
    ∃ δ ∈ Ω, α ⊆ δ ∧ β ⊆ δ ∧ γ ⊆ δ ∧ ∃ l ∈ ZFSet.omega, R (down π δ α l) ∧
      T (down π δ β l) ∧ W (down π δ γ l) := by
  obtain ⟨a, ha, hαa, f, -, hf, x, hx, hr⟩ := hr
  obtain ⟨b, hb, hβb, g, -, hg, y, hy, ht⟩ := ht
  obtain ⟨c, hc, hγc, k, -, hk, z, hz, hw⟩ := hw
  obtain ⟨d, hd, had, hbd⟩ := K.levels.two ha hb
  obtain ⟨δ, hδ, hdd, hcδ⟩ := K.levels.two hd hc
  have haδ : a ⊆ δ := fun _ h ↦ hdd (had h)
  have hbδ : b ⊆ δ := fun _ h ↦ hdd (hbd h)
  have hj := h.joint {inst a f x, inst b g y, inst c k z} (by simp) (by
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
    rintro _ (rfl | rfl | rfl)
    · exact ZFSet.pair_mem_prod.mpr ⟨hf, hx⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨hg, hy⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨hk, hz⟩) δ hδ (by simp [haδ, hbδ, hcδ])
  obtain ⟨l, hl, h'⟩ := K.positive.witness hj
  exact ⟨δ, hδ, fun _ h ↦ haδ (hαa h), fun _ h ↦ hbδ (hβb h),
    fun _ h ↦ hcδ (hγc h), l, hl,
    Requested.apply_at K.levels hδ ha hα hαa haδ hr hl (h' _ (by simp)),
    Requested.apply_at K.levels hδ hb hβ hβb hbδ ht hl (h' _ (by simp)),
    Requested.apply_at K.levels hδ hc hγ hγc hcδ hw hl (h' _ (by simp))⟩

end Context

end TopologyByExample.Forcing.CaptureGuides
