/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Extension
public import TopologyByExample.Forcing.TraceAut.Filtration
public import TopologyByExample.Forcing.TraceAut.Matching
public import TopologyByExample.Forcing.Cardinals.AlephOne

/-!
# Bounded partial automorphisms along a filtration

At each step the domain and range stay within one level, which can increase
to accommodate finitely many new generators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T α β A F G x y a b : ZFSet.{u}}

local notation "κ" => aleph2In V
local notation "T₀" => apply T

theorem Filtration.stage_mem (h : Filtration V T) (hα : α ∈ κ) : T₀ α ∈ V :=
  ((mem_powersetIn subsets_mem).mp (apply_mem_codomain h.func hα)).1

theorem Filtration.sub (h : Filtration V T) (hα : α ∈ κ) : T₀ α ⊆ subsets V :=
  ((mem_powersetIn subsets_mem).mp (apply_mem_codomain h.func hα)).2

theorem Filtration.le (h : Filtration V T) (hα : α ∈ κ) (hβ : β ∈ κ) (he : α ⊆ β) :
    T₀ α ⊆ T₀ β := by
  rcases (isOrdinal_aleph2In.mem hα).mem_trichotomous (isOrdinal_aleph2In.mem hβ)
    with h' | rfl | h'
  · exact h.mono _ hα _ hβ h'
  · exact subset_rfl
  exact (ZFSet.mem_irrefl _ (he h')).elim

theorem Filtration.mix_stage (h : Filtration V T) (hα : α ∈ κ) (hx : x ∈ T₀ α)
    (ha : a ∈ T₀ α) (hb : b ∈ T₀ α) : mix x a b ∈ T₀ α := by
  have ha' := (mem_subsets.mp (h.sub hα ha)).2
  have hb' := (mem_subsets.mp (h.sub hα hb)).2
  have hp : ZFSet.omega \ ((ZFSet.omega \ a) ∪ (ZFSet.omega \ x)) = a ∩ x := by
    ext i
    simp only [ZFSet.mem_sdiff, ZFSet.mem_inter, ZFSet.mem_union]
    by_cases h : i ∈ a
    · simp [h, ha' h]
    · simp [h]
      tauto
  have hn : ZFSet.omega \ ((ZFSet.omega \ b) ∪ x) = b \ x := by
    ext i
    simp only [ZFSet.mem_sdiff, ZFSet.mem_union]
    by_cases h : i ∈ b
    · simp [h, hb' h]
    · simp [h]
      tauto
  unfold mix
  rw [← hp, ← hn]
  exact h.join _ hα _ (h.compl _ hα _ (h.join _ hα _ (h.compl _ hα _ ha) _
    (h.compl _ hα _ hx))) _ (h.compl _ hα _ (h.join _ hα _ (h.compl _ hα _ hb) _ hx))

theorem above (hα : α ∈ κ) (hβ : β ∈ κ) : ∃ γ ∈ κ, α ∈ γ ∧ β ∈ γ := by
  rcases (isOrdinal_aleph2In.mem hα).mem_trichotomous (isOrdinal_aleph2In.mem hβ)
    with h | rfl | h
  · exact ⟨_, isLimitOrdinal_aleph2In.2.2 _ hβ, ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _⟩
  · exact ⟨_, isLimitOrdinal_aleph2In.2.2 _ hα, ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
  exact ⟨_, isLimitOrdinal_aleph2In.2.2 _ hα, ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ h⟩

/-- Both projections lie in a given level. -/
def Within (A F : ZFSet.{u}) : Prop := dom F ⊆ A ∧ ran F ⊆ A

theorem Within.mono (h : Within A F) {B : ZFSet.{u}} (hs : A ⊆ B) : Within B F :=
  ⟨fun _ hx ↦ hs (h.1 hx), fun _ hy ↦ hs (h.2 hy)⟩

/-- An intermediate partial automorphism. -/
structure State (V : Set ZFSet.{u}) [TransitiveModel V] (T F : ZFSet.{u}) : Prop where
  mem : F ∈ V
  ready : Ready V F
  bounded : ∃ α ∈ aleph2In V, Within (apply T α) F

theorem State.small (hT : Filtration V T) (h : State V T F) :
    HasInjectionIn V (dom F) (aleph1In V) ∧ HasInjectionIn V (ran F) (aleph1In V) := by
  obtain ⟨α, hα, hd, hr⟩ := h.bounded
  exact ⟨hasInjectionIn_trans (dom_mem h.mem) (hT.stage_mem hα) aleph1In_mem
    (hasInjectionIn_of_subset (dom_mem h.mem) hd) (hT.small _ hα),
    hasInjectionIn_trans (ran_mem h.mem) (hT.stage_mem hα) aleph1In_mem
    (hasInjectionIn_of_subset (ran_mem h.mem) hr) (hT.small _ hα)⟩

theorem State.adjoin (hT : Filtration V T) (h : State V T F)
    (hx : x ∈ subsets V) (hy : y ∈ subsets V) (hm : Matches F x y) :
    ∃ G, State V T G ∧ F ⊆ G ∧ ZFSet.pair x y ∈ G := by
  obtain ⟨G, hg, hr, hfg, hxy, hd, hb⟩ := Ready.extend hx hy h.mem h.ready hm
  obtain ⟨α, hα, hf⟩ := h.bounded
  obtain ⟨β, hβ, hx'⟩ := hT.cover x hx
  obtain ⟨γ, hγ, hy'⟩ := hT.cover y hy
  obtain ⟨δ, hδ, hβδ, hγδ⟩ := above hβ hγ
  obtain ⟨ε, hε, hαε, hδε⟩ := above hα hδ
  have he := (isOrdinal_aleph2In.mem hε).isTransitive _ hδε
  have hs := hf.mono (hT.mono _ hα _ hε hαε)
  refine ⟨G, ⟨hg, hr, ε, hε, fun u hu ↦ ?_, fun u hu ↦ ?_⟩, hfg, hxy⟩
  · obtain ⟨a, ha, b, hb, rfl⟩ := (hd _).mp hu
    exact hT.mix_stage hε (hT.mono _ hβ _ hε (he hβδ) hx') (hs.1 ha) (hs.1 hb)
  obtain ⟨a, ha, b, hb, rfl⟩ := (hb _).mp hu
  exact hT.mix_stage hε (hT.mono _ hγ _ hε (he hγδ) hy') (hs.2 ha) (hs.2 hb)

end TopologyByExample.Forcing.TraceAut
