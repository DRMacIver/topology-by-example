/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Closure
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Construction
public import TopologyByExample.Forcing.Cardinals.CountableFunctions

/-!
# Reflection of predensity

For a fixed predense family in the final power, bound for each old tuple
the appearance of a compatible member, its code and a common refinement.
On a closed set of stages the diamond trace is already predense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {α β δ m p q D : ZFSet.{u}}

/-- Two countable ordinals are both below a single countable ordinal. -/
theorem higher (hα : α ∈ aleph1In V) (hβ : β ∈ aleph1In V) :
    ∃ δ ∈ aleph1In V, α ∈ δ ∧ β ∈ δ := by
  have hs := (isLimitOrdinal_aleph1In (M := V)).2.2
  exact ⟨_, union_mem_aleph1In (hs _ hα) (hs _ hβ),
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)),
    ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _))⟩

/-- A stage below a countable ordinal is itself countable. -/
theorem smaller (hβ : β ∈ aleph1In V) (hα : α ∈ β) : α ∈ aleph1In V :=
  isOrdinal_aleph1In.isTransitive.mem_trans hα hβ

/-- Every ordinal in the first uncountable ordinal contains its members as subsets. -/
theorem sub_stage (hβ : β ∈ aleph1In V) (hα : α ∈ β) : α ⊆ β :=
  (isOrdinal_aleph1In.mem hβ).isTransitive _ hα

namespace Construction

variable (c : Construction V)

/-- Every tuple in the final order already occurs at some countable stage. -/
theorem appears (hm : m ∈ ZFSet.omega) (hp : ZFSet.IsFunc m c.J p) :
    ∃ α ∈ aleph1In V, ZFSet.IsFunc m (trees c.sequence α) p := by
  obtain ⟨α, hα, -, h⟩ := c.all.tuple_stage omega_mem_aleph1In hm hp
  exact ⟨_, hα, h⟩

/-- A predensity witness for a fixed tuple visible before an ordinal. -/
def Visible (m D p α : ZFSet.{u}) : Prop :=
  ∃ d ∈ D, apply c.plan.code d ∈ α ∧ ZFSet.IsFunc m (c.before α) d ∧
    Compatible (c.before α) m p d

/-- Appearance of a predensity witness is first-order. -/
theorem def_visible (hm : m ∈ ZFSet.omega) (hd : D ∈ V) : Definable2 V (c.Visible m D) := by
  have hv := trans (omega_mem (M := V)) hm
  have hr := c.all.mem
  have hc := c.plan.code_mem
  have hb := c.all.base.mem
  unfold Visible before prior Compatible
  zfdef [def_app, app_mem, def_history 0 hb, history_mem 0 hb, definable_common]

/-- A witness chosen in the final order becomes visible at a countable stage. -/
theorem visible (hm : m ∈ ZFSet.omega) (hD : Predense c.J m D) (hp : ZFSet.IsFunc m c.J p) :
    ∃ α ∈ aleph1In V, c.Visible m D p α := by
  obtain ⟨d, hd, h⟩ := hD.2 p hp
  have hdf := hD.1 _ hd
  have hc := apply_mem_codomain c.plan.inj.1
    (mem_finSeqs.mpr ⟨_, hm, enlarge hdf c.forest.sub⟩)
  obtain ⟨r, hr, h₁, h₂⟩ := h.witness hm
  obtain ⟨ξ, hξ, hd'⟩ := c.appears hm hdf
  obtain ⟨η, hη, hr'⟩ := c.appears hm hr
  obtain ⟨β, hβ, -, he, he'⟩ := c.all.joint hξ hη
  obtain ⟨α, hα, hβα, hcα⟩ := higher hβ hc
  refine ⟨_, hα, _, hd, hcα, enlarge (enlarge hd' he) (trees_prior hβα), fun i hi ↦ ?_⟩
  exact ⟨_, trees_prior hβα (he' (apply_mem_codomain hr' hi)), h₁ _ hi, h₂ _ hi⟩

/-- Bounding the witnesses for one countable power. -/
def Reflects (m D ξ η : ZFSet.{u}) : Prop :=
  ∀ p ∈ V, ZFSet.IsFunc m (trees c.sequence ξ) p → ∃ α ∈ η, c.Visible m D p α

/-- The bound is first-order in the initial and bounding stages. -/
theorem def_reflects (hm : m ∈ ZFSet.omega) (hd : D ∈ V) : Definable2 V (c.Reflects m D) := by
  have hv := trans (omega_mem (M := V)) hm
  have hr := c.all.mem
  have h₀ := trans (omega_mem (M := V)) (zfNat_mem_omega 0)
  unfold Reflects trees
  zfdef [def_app, app_mem, c.def_visible hm hd]

/-- The witnesses for any given countable stage have a common countable bound. -/
theorem reflects (hm : m ∈ ZFSet.omega) (hd : D ∈ V) (hD : Predense c.J m D)
    (ξ) (hξ : ξ ∈ aleph1In V) : ∃ η ∈ aleph1In V, c.Reflects m D ξ η := by
  have s := c.all.step _ hξ
  obtain ⟨η, hη, h⟩ := bound_requests (funs_mem hm s.forest.mem)
    (countable_power hm s.forest.mem s.count) (c.def_visible hm hd)
    fun _ hp ↦ c.visible hm hD (enlarge (ZFSet.mem_funs.mp hp) (trees_prior hξ))
  exact ⟨_, hη, fun p _ hp ↦ h p (ZFSet.mem_funs.mpr hp)⟩

/-- At a nonzero stage closed under reflection, every tuple has a witness visible
strictly before that stage. -/
theorem reflected (hm : m ∈ ZFSet.omega) (hδ : δ ∈ aleph1In V) (hne : δ ≠ ∅)
    (h : ∀ ξ ∈ δ, ∃ η ∈ δ, c.Reflects m D ξ η)
    (hp : ZFSet.IsFunc m (c.before δ) p) : ∃ α ∈ δ, c.Visible m D p α := by
  obtain ⟨β, hβ⟩ := (ZFSet.eq_empty_or_nonempty δ).resolve_left hne
  obtain ⟨ξ, hξ, -, hp'⟩ := (c.segment hδ).tuple_stage hβ hm hp
  obtain ⟨η, hη, hh⟩ := h ξ hξ
  obtain ⟨α, hα, h⟩ := hh _ (func_mem hm (c.start hδ).mem hp) hp'
  exact ⟨α, sub_stage hδ hη hα, h⟩

end Construction

end TopologyByExample.Forcing.CaptureVertices
