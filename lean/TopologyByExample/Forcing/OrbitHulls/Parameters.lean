/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Columns
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.SplittingCompacta.Extension

/-!
# Parameters for the action on a countable submodel

Each proper prefix has at most ℵ₁ conditions. A single sequence of enumerations
lets a submodel containing a stage recognize any condition with small enough
index. Another parameter records bounds beyond which a singleton change fixes
the label on the first coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitHulls

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R D π N z j : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "κ" => aleph2In V

theorem exists_bounds (hs : OrbitTree.Start V R D π N z j) :
    ∃ f ∈ V, ∀ i ∈ W, apply f i ∈ W ∧
      ∀ δ ∈ W, apply f i ∈ δ → apply (apply π {δ}) i = i := by
  have hw := aleph1In_mem (M := V)
  have hπ := hs.action
  obtain ⟨f, hf, hf', ht⟩ := exists_selector_of_definable hw hw
    (P := fun i γ ↦ ∀ δ ∈ W, γ ∈ δ → apply (apply π {δ}) i = i) (by zfdef) hs.fixed
  exact ⟨f, hf, fun i hi ↦ ⟨apply_mem_codomain hf' hi, ht i hi⟩⟩

private theorem exists_list :
    ∃ d ∈ V, ∀ α ∈ κ, ∀ p ∈ fsDomain V α, ∃ ξ ∈ W, apply (apply d α) ξ = p := by
  have hw := aleph1In_mem (M := V)
  have hκ := aleph2In_mem (M := V)
  have hp := fsDomain_mem hκ
  obtain ⟨d, hd, -, hl⟩ := exists_selector_of_definable hκ (funsIn_mem hw hp)
    (P := fun α f ↦ ∀ p ∈ fsDomain V κ, p ⊆ ZFSet.prod α W → ∃ ξ ∈ W, apply f ξ = p)
    (by zfdef) fun α hα ↦ by
      have ha := trans hκ hα
      have hs := isOrdinal_aleph2In.isTransitive _ hα
      obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn (fsDomain_mem ha) hw
        (empty_mem_fsDomain ha) (hasInjectionIn_fsDomain_aleph1 hα)
      refine ⟨f, (mem_funsIn hw hp).mpr ⟨hf, ?_⟩, fun p h hsub ↦ ?_⟩
      · refine ⟨fun z hz ↦ ?_, hff.2⟩
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hx, fsDomain_mono ha hκ hs hy⟩
      obtain ⟨hm, -, hfn, hc⟩ := (mem_fsDomain hκ).mp h
      obtain ⟨i, hi, hi'⟩ := hfs p ((mem_fsDomain ha).mpr ⟨hm, hsub, hfn, hc⟩)
      exact ⟨i, hi, apply_eq_of_mem (isFunction_of_isFunc hff) hi'⟩
  refine ⟨d, hd, fun α hα p h ↦ ?_⟩
  have ha := trans hκ hα
  exact hl _ hα _ (fsDomain_mono ha hκ (isOrdinal_aleph2In.isTransitive _ hα) h)
    ((mem_fsDomain ha).mp h).2.1

/-- A countable family at a proper prefix is covered by a countable initial
segment of the enumeration for that prefix. -/
theorem exists_codes :
    ∃ d ∈ V, ∀ α ∈ κ, ∀ E ∈ V, E ⊆ fsDomain V α → IsCountableIn V E →
      ∃ ξ ∈ W, ∀ p ∈ E, ∃ i ∈ ξ, apply (apply d α) i = p := by
  obtain ⟨d, hd, h⟩ := exists_list (V := V)
  refine ⟨d, hd, fun α hα E he hs hc ↦ ?_⟩
  have hαV := trans aleph2In_mem hα
  exact SplittingCompacta.exists_bound (R := fun p i ↦ apply (apply d α) i = p) (by zfdef)
    he hc fun p hp ↦ h α hα p (hs hp)

end TopologyByExample.Forcing.OrbitHulls
