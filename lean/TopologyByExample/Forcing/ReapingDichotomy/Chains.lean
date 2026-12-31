/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
public import TopologyByExample.Forcing.ThinSets.Promises
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Chains cofinal in an uncountable homogeneous set

An injection of ω₁ into a set homogeneous for an ideal yields a strictly
increasing ω₁-chain of members by taking initial images. Conversely every
countable subset of the union of such a chain is covered by one member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace ThinSets

open TransitiveModel FormulaMeta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I X B f : ZFSet.{u}}

/-- A strictly increasing sequence of members of the ideal, in bounded form. -/
@[expose] def InclusionChain (κ I f : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc κ I f ∧ ∀ α ∈ κ, ∀ β ∈ κ, α ∈ β → ∀ a ∈ I, ∀ b ∈ I,
    ZFSet.pair α a ∈ f → ZFSet.pair β b ∈ f → a ⊆ b ∧ ¬ b ⊆ a

/-- A bounded formula for such chains. -/
theorem inclusionChain_def : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    InclusionChain (ρ 1) (ρ 2) (ρ 0) := by
  unfold InclusionChain
  pure_delta0

/-- Initial images of an injection form a strictly increasing chain. -/
theorem exists_chain_of_homogeneous (hi : I ∈ V) (hB : B ∈ V) (hu : ¬ IsCountableIn V B)
    (h : ∀ A ∈ V, A ⊆ B → IsCountableIn V A → A ∈ I) :
    ∃ f ∈ V, InclusionChain (aleph1In V) I f := by
  obtain ⟨e, he, hf, hinj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hB hu
  let R (α A : ZFSet.{u}) := A ⊆ B ∧ ∀ x ∈ B, x ∈ A ↔ ∃ ξ ∈ α, ZFSet.pair ξ x ∈ e
  have hr : Definable2 V R := by unfold R; zfdef
  obtain ⟨f, hfV, hff, hs⟩ := exists_selector_of_definable aleph1In_mem hi hr fun α hα ↦ by
    have ha := trans (aleph1In_mem (M := V)) hα
    have he' := restrict_mem he ha
    have hf' := isFunc_restrict_of_subset hf (isOrdinal_aleph1In.isTransitive _ hα)
    have hs' := ran_subset_of_isFunc hf'
    refine ⟨_, h _ (ran_mem he') hs' (isCountableIn_ran ha
      (isCountableIn_of_mem_aleph1In hα) he' hf'), hs', fun x _ ↦ ?_⟩
    rw [mem_ran]
    exact exists_congr fun _ ↦ pair_mem_restrict.trans and_comm
  refine ⟨f, hfV, hff, fun α hα β hβ hab a _ b _ hfa hfb ↦ ?_⟩
  have ha := hs α hα
  have hb := hs β hβ
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) hfa] at ha
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) hfb] at hb
  refine ⟨fun x hx ↦ ?_, fun hba ↦ ?_⟩
  · obtain ⟨ξ, hξ, heξ⟩ := (ha.2 x (ha.1 hx)).mp hx
    exact (hb.2 x (ha.1 hx)).mpr
      ⟨ξ, (isOrdinal_aleph1In.mem hβ).isTransitive _ hab hξ, heξ⟩
  have hy := apply_mem_codomain hf hα
  have heα := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hα)
  obtain ⟨ξ, hξ, heξ⟩ := (ha.2 _ hy).mp (hba ((hb.2 _ hy).mpr ⟨α, hab, heα⟩))
  have heq := hinj ξ (isOrdinal_aleph1In.isTransitive _ hα hξ) α hα _ hy heξ heα
  exact ZFSet.mem_irrefl α (heq ▸ hξ)

/-- A countable subset of the union is contained in one member. -/
theorem InclusionChain.bounds (h : InclusionChain (aleph1In V) I f) (hi : I ∈ V)
    (hf : f ∈ V) (hB : B ∈ V) (hs : B ⊆ ZFSet.sUnion (ran f)) (hc : IsCountableIn V B) :
    ∃ β ∈ aleph1In V, B ⊆ apply f β := by
  obtain ⟨β, hβ, hb⟩ := exists_countable_bound hB hc
    (R := fun x α ↦ ∃ a ∈ I, ZFSet.pair α a ∈ f ∧ x ∈ a) (by zfdef) fun x hx ↦ by
      obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp (hs hx)
      obtain ⟨α, hα⟩ := mem_ran.mp ha
      obtain ⟨hα', ha'⟩ := ZFSet.pair_mem_prod.mp (h.1.1 hα)
      exact ⟨α, hα', a, ha', hα, hxa⟩
  refine ⟨β, hβ, fun x hx ↦ ?_⟩
  obtain ⟨α, hα, a, ha, hfa, hxa⟩ := hb _ hx
  have hfb := pair_apply_mem (isFunction_of_isFunc h.1) ((dom_eq_of_isFunc h.1).symm ▸ hβ)
  exact (h.2 α (isOrdinal_aleph1In.isTransitive _ hβ hα) β hβ hα a ha _
    (apply_mem_codomain h.1 hβ) hfa hfb).1 hxa

/-- The union of a strictly increasing ω₁-chain in a P-ideal is uncountable
and all its countable subsets belong to that ideal. -/
theorem InclusionChain.homogeneous (h : InclusionChain (aleph1In V) I f)
    (S : IsPIdeal V X I) (hf : f ∈ V) :
    ∃ B ∈ V, B ⊆ X ∧ ¬ IsCountableIn V B ∧ ∀ A ∈ V, A ⊆ B → IsCountableIn V A → A ∈ I := by
  have hB := sUnion_mem (ran_mem hf)
  refine ⟨_, hB, fun x hx ↦ ?_, fun hc ↦ ?_, fun A hA hs hc ↦ ?_⟩
  · obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
    exact S.sub (ran_subset_of_isFunc h.1 ha) hxa
  · obtain ⟨α, hα, hsub⟩ := h.bounds S.mem hf hB (fun _ hx ↦ hx) hc
    obtain ⟨β, hβ, hab, -⟩ := exists_mem_aleph1In_above hα hα
    have he {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : ZFSet.pair ξ (apply f ξ) ∈ f :=
      pair_apply_mem (isFunction_of_isFunc h.1) ((dom_eq_of_isFunc h.1).symm ▸ hξ)
    refine (h.2 α hα β hβ hab _ (apply_mem_codomain h.1 hα) _
      (apply_mem_codomain h.1 hβ) (he hα) (he hβ)).2 fun x hx ↦ ?_
    exact hsub (ZFSet.mem_sUnion.mpr ⟨_, apply_mem_ran_of_isFunc h.1 hβ, hx⟩)
  obtain ⟨β, hβ, hb⟩ := h.bounds S.mem hf hA hs hc
  exact S.mono hA hb (apply_mem_codomain h.1 hβ)

end ThinSets

end TopologyByExample.Forcing
