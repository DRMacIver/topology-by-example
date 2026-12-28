/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProductMeasuresReflect
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse

/-!
# A model in which every set has finite control

After adding `κ` Cohen reals to a model in which `κ` is supercompact, every set of the extension
embeds in an ordinal with finite control.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FiniteControl

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry FanReflection

/-- Inside a transitive model, every set embeds in a set with finite control. -/
@[expose] def PrincipleIn (N : Set ZFSet.{u}) : Prop :=
  ∀ A ∈ N, ∃ L ∈ N, HasInjectionIn N A L ∧ ControlledIn N L

/-- A model with a supercompact cardinal has an extension in which every set embeds in a set with
finite control. -/
theorem exists_model (M : CTM.{u}) {κ : ZFSet.{u}} (h : IsSupercompactIn M.carrier κ) :
    ∃ N : CTM.{u}, PrincipleIn N.carrier := by
  obtain ⟨hκ, hωκ, hreg, hU⟩ := h
  let P := cohenPoset M.carrier κ hκ
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  refine ⟨M.extend P hG, fun A hA ↦ ?_⟩
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  obtain ⟨γ, hγ, hγo, hb⟩ := exists_hasBijectionIn_ordinal hA
  have hγM : γ ∈ M.carrier := (isOrdinal_mem_genericExtension_iff hG hγo).mp hγ
  have hl : γ ∪ κ ∈ M.carrier := union_mem hγM hκ
  have hκl : κ ⊆ γ ∪ κ := fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)
  obtain ⟨U, _, hU⟩ := hU _ hl (isOrdinal_union hγo hreg.1.1) hκl
  refine ⟨γ ∪ κ, hsub hl, ?_, controlledIn_extension M ⟨hκ, hl, hωκ, hU⟩ hreg.1 hreg.2.1 hκl hG⟩
  obtain ⟨f, hf, hfi, _⟩ := hasBijectionIn_symm hγ hA hb
  exact hasInjectionIn_trans hA hγ (hsub hl) ⟨f, hf, hfi⟩
    (hasInjectionIn_of_subset hγ fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx))

end TopologyByExample.OpenProblems.Resolved.FiniteControl
