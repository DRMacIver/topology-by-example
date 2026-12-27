/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.BoundedClosure
public import TopologyByExample.Forcing.Layer009
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closing a stage under a definable choice of witnesses

Consider an increasing union of length `ω₃` with each stage of size at most
`ℵ₂`. For every definable total relation on the union there is a limit stage
of cofinality above `ω₁` containing witnesses for every argument read earlier.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel MillerReflect

variable {W : Set ZFSet.{u}} [TransitiveModel W] {L A : ZFSet.{u}}

/-- Regularity of `ℵ₃` bounds each level. Regularity of `ℵ₂` ensures that
the chosen limit stage has no cofinal subset of size at most `ℵ₁`. -/
theorem exists_closed_stage (hL : L = aleph3In W) (hA : A ∈ W)
    {Read R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 W Read)
    (hsize : ∀ α ∈ L, ∃ B ∈ W, HasInjectionIn W B (aleph2In W) ∧
      ∀ x, Read α x ↔ x ∈ B)
    (hmono : ∀ α ∈ L, ∀ β ∈ L, α ∈ β → ∀ x, Read α x → Read β x)
    (hcover : ∀ x ∈ A, ∃ α ∈ L, Read α x)
    (hR : Definable2 W R) (h : ∀ x ∈ A, ∃ y ∈ A, R x y) :
    ∃ ζ ∈ L, IsLimitOrdinal ζ ∧
      (∀ S ∈ W, HasInjectionIn W S (aleph1In W) → S ⊆ ζ → ∃ δ ∈ ζ, S ⊆ δ) ∧
      ∀ β ∈ ζ, ∀ x ∈ A, Read β x → ∃ y ∈ A, Read ζ y ∧ R x y := by
  subst L
  have h2 : IsRegularCardinalIn W (aleph2In W) :=
    (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In).1
  have h3 : IsRegularCardinalIn W (aleph3In W) :=
    (isRegularCardinalIn_cardSuccIn aleph2In_mem isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)).1
  have hl := isLimitOrdinal_of_isCardinalIn aleph3In_mem h3.1 h3.2.1
  have h23 : aleph2In W ∈ aleph3In W := alephNatIn_mem_of_lt (by decide : 2 < 3)
  let P α β := ∀ x ∈ A, Read α x → ∃ y ∈ A, Read β y ∧ R x y
  have hP : Definable2 W P := by unfold P; zfdef [hd, hR]
  have hup (α) (_ : α ∈ aleph3In W) (β) (hβ : β ∈ aleph3In W) (γ)
      (hγ : γ ∈ aleph3In W) (hβγ : β ∈ γ) (hh : P α β) : P α γ := by
    intro x hx hax
    obtain ⟨y, hy, hby, hxy⟩ := hh x hx hax
    exact ⟨y, hy, hmono _ hβ _ hγ hβγ _ hby, hxy⟩
  have hex (α) (hα : α ∈ aleph3In W) : ∃ β ∈ aleph3In W, α ∈ β ∧ P α β := by
    obtain ⟨B, hB, hi, hb⟩ := hsize α hα
    let Q x β := x ∈ A → ∃ y ∈ A, Read β y ∧ R x y
    have hQ : Definable2 W Q := by unfold Q; zfdef [hd, hR]
    have hq (x) (_ : x ∈ B) : ∃ β ∈ aleph3In W, Q x β := by
      by_cases hx : x ∈ A
      · obtain ⟨y, hy, hxy⟩ := h x hx
        obtain ⟨β, hβ, hby⟩ := hcover y hy
        exact ⟨β, hβ, fun _ ↦ ⟨y, hy, hby, hxy⟩⟩
      · exact ⟨_, h23, fun hx' ↦ (hx hx').elim⟩
    obtain ⟨β, hβ, hh⟩ := regular_bound aleph3In_mem h3 h23 hB hi hQ hq
    have hp : P α β := by
      intro x hx hax
      obtain ⟨γ, hγ, hs⟩ := hh x ((hb _).mp hax)
      obtain ⟨y, hy, hgy, hxy⟩ := hs hx
      exact ⟨y, hy, hmono _ (hl.1.isTransitive _ hβ hγ) _ hβ hγ _ hgy, hxy⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (hl.1.mem hα) (hl.1.mem hβ) with h | h | h
    · exact ⟨β, hβ, h, hp⟩
    · subst β
      exact ⟨_, hl.2.2 _ hα, ZFSet.mem_insert _ _, hup α hα α hα _ (hl.2.2 _ hα)
        (ZFSet.mem_insert _ _) hp⟩
    · exact ⟨_, hl.2.2 _ hα, ZFSet.mem_insert _ _, hup α hα β hβ _ (hl.2.2 _ hα)
        (ZFSet.mem_insert_of_mem _ h) hp⟩
  obtain ⟨ζ, hζ, hlζ, hb, hc⟩ := MillerReflect.exists_regular_closure h2 aleph1In_mem_aleph2In
    aleph3In_mem h3 aleph2In_mem isLimitOrdinal_aleph2In h23 hP hex hup
  refine ⟨ζ, hζ, hlζ, hb, fun β hβ x hx hbx ↦ ?_⟩
  obtain ⟨γ, hγ, hβγ, hp⟩ := hc β hβ
  exact hp x hx (hmono _ (hl.1.isTransitive _ hζ hβ) _ (hl.1.isTransitive _ hζ hγ) hβγ _ hbx)

end TopologyByExample.Forcing.SplittingColumns
