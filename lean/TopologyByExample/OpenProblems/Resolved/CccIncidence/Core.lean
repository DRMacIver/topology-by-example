/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Decide

/-!
# The closed filter incidence relation

The decreasing sequence is recorded by pairs (stage, point). The
ideal consists of sets with closure missing an entire row. The choice
of the rows ensures that every other countable set has closure
containing a row.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace BasicSpace

variable {D A B U W K S F H E a c f g x y w α β γ δ κ : ZFSet.{u}}

open SpaceData

/-- A set has closure missing one of the rows. -/
def Tiny (κ D F A : ZFSet.{u}) : Prop :=
  ∃ α ∈ κ, ∀ x ∈ κ, ZFSet.pair α x ∈ F → Miss D A x

/-- The data for a decreasing, escaping sequence of closed sets. -/
def Cores (κ D F : ZFSet.{u}) : Prop :=
  (∀ α ∈ κ, ∃ x ∈ κ, ZFSet.pair α x ∈ F) ∧
  (∀ α ∈ κ, ∀ β ∈ κ, α ∈ β → ∀ x ∈ κ, ZFSet.pair β x ∈ F → ZFSet.pair α x ∈ F) ∧
  (∀ α ∈ κ, ∀ x ∈ κ, ZFSet.pair α x ∈ F → x ∉ α) ∧
  (∀ α ∈ κ, ∀ x ∈ κ, ZFSet.pair α x ∉ F →
    ∃ U ∈ D, x ∈ U ∧ ∀ y ∈ U, ZFSet.pair α y ∉ F) ∧
  ∀ x ∈ κ, ∃ U ∈ D, x ∈ U ∧ Tiny κ D F U

/-- The core rows decide the closure of every countable set. -/
def Decides (V : Set ZFSet.{u}) [TransitiveModel V] (D F : ZFSet.{u}) : Prop :=
  ∀ A ∈ V, A ⊆ aleph1In V → IsCountableIn V A → Tiny (aleph1In V) D F A ∨
    ∃ α ∈ aleph1In V, ∀ x ∈ aleph1In V, ZFSet.pair α x ∈ F → ¬ Miss D A x

/-- Existence of the required row table. -/
theorem exists_cores (h : BasicSpace V D) (hv : D ∈ V) (hc : CHIn V) :
    ∃ F ∈ powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V)),
      Cores (aleph1In V) D F ∧ Decides V D F := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hs : sections V ∈ V := sections_mem
  obtain ⟨E, he, he', hsur⟩ := enumeration hc
  obtain ⟨g, hg, hf, ht⟩ := h.descent hv he he'
  let F := ZFSet.pairSep (fun α x ↦ ∃ K ∈ sections V, ZFSet.pair α K ∈ g ∧ x ∈ K)
    (aleph1In V) (aleph1In V)
  have hm {α x} (ha : α ∈ aleph1In V) : ZFSet.pair α x ∈ F ↔ x ∈ apply g α := by
    rw [show ZFSet.pair α x ∈ F ↔ _ from TreePoset.pair_mem_sep]
    have hk := apply_mem_codomain hf ha
    exact ⟨fun ⟨_, _, _, _, heq, hx⟩ ↦ apply_eq_of_mem (isFunction_of_isFunc hf) heq ▸ hx,
      fun hx ↦ ⟨ha, ((mem_powersetIn h1).mp hk).2 hx, _, hk, edge hf ha, hx⟩⟩
  refine ⟨F, (mem_powersetIn (prod_mem h1 h1)).mpr ⟨pairSep_mem (by zfdef) h1 h1, ?_⟩,
    ⟨?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · intro t ht
    obtain ⟨α, ha, x, hx, rfl, _⟩ := ZFSet.mem_pairSep.mp ht
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hx⟩
  · intro α ha
    obtain ⟨x, hx, _⟩ := (ht _ ha).1.2.2 _ (empty_mem_finSubsetsIn hv)
    exact ⟨x, ((mem_powersetIn h1).mp (apply_mem_codomain hf ha)).2 hx, (hm ha).mpr hx⟩
  · intro α ha β hb he x _ hx
    exact (hm ha).mpr ((ht _ hb).2.1 _ he _ (apply_mem_codomain hf ha)
      (pair_mem_restrict.mpr ⟨edge hf ha, he⟩) ((hm hb).mp hx))
  · intro α ha x hx hx' he
    exact (ht x hx).2.2.1 ((ht _ ha).2.1 x he _ (apply_mem_codomain hf hx)
      (pair_mem_restrict.mpr ⟨edge hf hx, he⟩) ((hm ha).mp hx'))
  · intro α ha x hx hn
    obtain ⟨U, hu, hx', hU⟩ := (ht _ ha).1.2.1 _ hx (mt (hm ha).mpr hn)
    exact ⟨U, hu, hx', fun y hy h ↦ hU _ hy ((hm ha).mp h)⟩
  · intro x hx
    obtain ⟨U, hu, hxu, ht'⟩ := (ht _ hx).2.2.2.1
    exact ⟨U, hu, hxu, x, hx, fun y _ hy ↦ ht' y ((hm hx).mp hy)⟩
  intro A ha ha' hc
  have hat := (mem_cntSubsetsIn h1).mpr ⟨ha, ha', hc⟩
  obtain ⟨α, hα, heq⟩ := hsur _ hat
  exact ((ht _ hα).2.2.2.2 A hat heq).imp
    (fun h ↦ ⟨α, hα, fun _ _ hy ↦ h _ ((hm hα).mp hy)⟩)
    fun h ↦ ⟨α, hα, fun _ _ hy ↦ h _ ((hm hα).mp hy)⟩

/-- Basic intersections can be refined at any point. -/
def Refines (D : ZFSet.{u}) : Prop :=
  ∀ U ∈ D, ∀ W ∈ D, ∀ x ∈ U, x ∈ W → ∃ B ∈ D, x ∈ B ∧ B ⊆ U ∧ B ⊆ W

/-- Singletons are small. -/
theorem tiny_single (h : Cores κ D F) (hx : x ∈ κ) : Tiny κ D F {x} := by
  obtain ⟨U, _, hxu, α, ha, ht⟩ := h.2.2.2.2 _ hx
  refine ⟨α, ha, fun y hy hm ↦ ?_⟩
  obtain ⟨B, hb, hy', hb'⟩ := ht _ hy hm
  exact ⟨B, hb, hy', fun _ h h' ↦ hb' _ h ((ZFSet.mem_singleton.mp h').symm ▸ hxu)⟩

/-- The union of two small sets is small. -/
theorem tiny_union (hl : IsLimitOrdinal κ) (hr : Refines D) (h : Cores κ D F)
    (ha : Tiny κ D F A) (hb : Tiny κ D F B) : Tiny κ D F (A ∪ B) := by
  obtain ⟨α, ha, hα⟩ := ha
  obtain ⟨β, hb, hβ⟩ := hb
  obtain ⟨γ, hg, ht⟩ := threshold hl.1 ha hb
  have hs := hl.2.2 _ hg
  obtain ⟨h₁, h₂⟩ := ht _ hs (ZFSet.mem_insert _ _)
  refine ⟨_, hs, fun x hx hm ↦ ?_⟩
  obtain ⟨U, hu, hx₁, hu'⟩ := hα _ hx (h.2.1 _ ha _ hs h₁ _ hx hm)
  obtain ⟨W, hw, hx₂, hw'⟩ := hβ _ hx (h.2.1 _ hb _ hs h₂ _ hx hm)
  obtain ⟨S, hS, hxs, hs₁, hs₂⟩ := hr _ hu _ hw _ hx₁ hx₂
  exact ⟨S, hS, hxs, fun _ hy h ↦ (ZFSet.mem_union.mp h).elim
    (hu' _ (hs₁ hy)) (hw' _ (hs₂ hy))⟩

end BasicSpace

end TopologyByExample.Forcing.ENS
