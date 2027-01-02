/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableFunctions
public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Cardinals.Injection
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Bounds of countable ordinals and countable ranges

Two countable ordinals of a transitive model, and more generally finitely many, have a common upper
bound among the countable ordinals of the model. The range of a function on a countable set is
countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B X f α β : ZFSet.{u}}

/-- Two countable ordinals are members of a single countable ordinal. -/
theorem exists_mem_aleph1In_above (hα : α ∈ aleph1In M) (hβ : β ∈ aleph1In M) :
    ∃ γ ∈ aleph1In M, α ∈ γ ∧ β ∈ γ := by
  have hs := (isLimitOrdinal_aleph1In (M := M)).2.2
  exact ⟨_, union_mem_aleph1In (hs _ hα) (hs _ hβ),
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)),
    ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _))⟩

/-- Two countable ordinals are contained in a single countable ordinal. -/
theorem exists_aleph1In_upper (hα : α ∈ aleph1In M) (hβ : β ∈ aleph1In M) :
    ∃ γ ∈ aleph1In M, α ⊆ γ ∧ β ⊆ γ :=
  ⟨_, union_mem_aleph1In hα hβ, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩

/-- Finitely many countable ordinals are members of a single countable ordinal. -/
theorem exists_aleph1In_above_finite {S : Set ZFSet.{u}} (hS : S.Finite)
    (h : ∀ x ∈ S, x ∈ aleph1In M) : ∃ γ ∈ aleph1In M, ∀ x ∈ S, x ∈ γ := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun x hx ↦ hx.elim⟩
  | @insert a S _ _ ih =>
    obtain ⟨β, hβ, hb⟩ := ih fun x hx ↦ h x (.inr hx)
    obtain ⟨γ, hγ, h₁, h₂⟩ := exists_mem_aleph1In_above (h a (.inl rfl)) hβ
    exact ⟨γ, hγ, fun x hx ↦ hx.elim (· ▸ h₁) fun hx ↦
      (isOrdinal_aleph1In.mem hγ).isTransitive _ h₂ (hb x hx)⟩

section

omit [TransitiveModel M]
variable [TransitiveZF M]

/-- The range of a function on a countable set is countable. -/
theorem isCountableIn_ran (hA : A ∈ M) (hc : IsCountableIn M A) (hf : f ∈ M)
    (h : ZFSet.IsFunc A B f) : IsCountableIn M (ran f) :=
  isCountableIn_of_hasSurjectionIn (ran_mem hf) hA
    ⟨f, hf, (dom_eq_of_isFunc h) ▸ (isFunction_of_isFunc h).isFunc_dom_ran,
      fun _ hy ↦ let ⟨x, hx⟩ := mem_ran.mp hy
        ⟨x, (ZFSet.pair_mem_prod.mp (h.1 hx)).1, hx⟩⟩ hc

/-- The range of a sequence of length `ω` is countable. -/
theorem isCountableIn_ran_of_isFunc_omega (hf : f ∈ M) (h : ZFSet.IsFunc ZFSet.omega B f) :
    IsCountableIn M (ran f) :=
  isCountableIn_ran omega_mem isCountableIn_omega hf h

/-- The range of a countable set of pairs is countable. -/
theorem isCountableIn_ran_of_isCountableIn (hA : A ∈ M) (hc : IsCountableIn M A) :
    IsCountableIn M (ran A) := by
  have hd := dom_mem hA
  refine SouslinPair.countable_of_relation (ran_mem hA) hA hc
    (R := fun y z ↦ ∃ x ∈ dom A, z = ZFSet.pair x y) (by zfdef) (fun y hy ↦ ?_) ?_
  · obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact ⟨_, hx, x, mem_dom.mpr ⟨y, hx⟩, rfl⟩
  rintro y - y' - z - ⟨x, -, rfl⟩ ⟨x', -, h⟩
  exact (ZFSet.pair_inj.mp h).2

end

/-- A definable relation which is total on `A` and relates no member of `X` to two members of `A`
gives an injection. -/
theorem hasInjectionIn_of_rel {R : ZFSet.{u} → ZFSet.{u} → Prop} (hA : A ∈ M) (hX : X ∈ M)
    (hR : Definable2 M R) (h : ∀ a ∈ A, ∃ x ∈ X, R a x)
    (hi : ∀ a ∈ A, ∀ b ∈ A, ∀ x, R a x → R b x → a = b) : HasInjectionIn M A X :=
  hasInjectionIn_of_selector hA hX hR h fun a ha b hb x _ ↦ hi a ha b hb x

end TopologyByExample.Forcing
