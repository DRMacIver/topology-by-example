/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SizeBound
public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.Poset.Superset
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Bounded partial functions

A size bound on the domain specifies a forcing by partial functions.
For infinite cardinal bounds in ZFC, the bound is preserved by unions
of bounded size, including countable unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace SizeBound

variable {M : Set ZFSet.{u}} [TransitiveZF M] (B : SizeBound M) {X Y p : ZFSet.{u}}

/-- Partial functions from `X` to `Y` whose domain has bounded size. -/
def partialFuns (X Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun f ↦ IsFunction f ∧ B.small (Forcing.dom f)) (powersetIn M (ZFSet.prod X Y))

theorem mem_partialFuns (hx : X ∈ M) (hy : Y ∈ M) :
    p ∈ B.partialFuns X Y ↔
      p ∈ M ∧ p ⊆ ZFSet.prod X Y ∧ IsFunction p ∧ B.small (Forcing.dom p) := by
  rw [partialFuns, ZFSet.mem_sep, mem_powersetIn (prod_mem hx hy), and_assoc]

theorem partialFuns_mem (hx : X ∈ M) (hy : Y ∈ M) : B.partialFuns X Y ∈ M :=
by
    have hf : Definable1 M IsFunction :=
      (Delta0Pred.isFunction trans nonempty 0).toDefinable
    exact sep_mem_of_definable (by zfdef [hf, B.definable]) (powersetIn_mem (prod_mem hx hy))

/-- Stronger conditions have more entries. -/
def forcing (hx : X ∈ M) (hy : Y ∈ M) : ForcingPoset M :=
  supersetPoset (B.partialFuns_mem hx hy)
    ((B.mem_partialFuns hx hy).mpr ⟨empty_mem M, ZFSet.empty_subset _, isFunction_empty,
      by rw [dom_empty]; exact B.empty⟩) fun _ _ ↦ ZFSet.empty_subset _

end SizeBound

/-- An infinite cardinal of the ground, with its model and size hypotheses. -/
structure InfiniteCardinalIn (M : Set ZFSet.{u}) where
  /-- The ordinal representing the ground cardinal. -/
  val : ZFSet.{u}
  mem : val ∈ M
  card : IsCardinalIn M val
  infinite : ZFSet.omega ⊆ val

namespace InfiniteCardinalIn

variable {M : Set ZFSet.{u}} [TransitiveModel M] (κ : InfiniteCardinalIn M)

/-- The least possible bound is countable. -/
def omega (M : Set ZFSet.{u}) [TransitiveModel M] : InfiniteCardinalIn M :=
  ⟨ZFSet.omega, omega_mem, isCardinalIn_omega, subset_rfl⟩

/-- The bound on the size of an individual condition. -/
def bound : SizeBound M where
  small a := HasInjectionIn M a κ.val
  definable := by
    have h := κ.mem
    unfold HasInjectionIn IsInjection
    zfdef
  empty := hasInjectionIn_of_subset (empty_mem M) (ZFSet.empty_subset _)
  insert x a hx ha hs := by
    rw [ZFSet.insert_eq]
    exact hasInjectionIn_union_of_card κ.mem κ.card κ.infinite (singleton_mem hx) ha
      (hasInjectionIn_singleton hx κ.mem (κ.infinite ZFSet.omega_zero)) hs
  union _ _ := hasInjectionIn_union_of_card κ.mem κ.card κ.infinite
  transfer _ _ hx hy hs _ hd ht hu :=
    hasInjectionIn_trans hx hy κ.mem (hasInjectionIn_of_selector hx hy hd ht hu) hs

/-- A bounded union of bounded sets is bounded. -/
theorem sUnion {F : ZFSet.{u}} (hf : F ∈ M) (hc : κ.bound.small F)
    (h : ∀ x ∈ F, κ.bound.small x) : κ.bound.small (ZFSet.sUnion F) :=
  hasInjectionIn_sUnion_of_card hf κ.mem κ.card κ.infinite hc h

theorem of_countable {X : ZFSet.{u}} (hx : X ∈ M) (hc : IsCountableIn M X) :
    κ.bound.small X :=
  hasInjectionIn_trans hx omega_mem κ.mem hc (hasInjectionIn_of_subset omega_mem κ.infinite)

/-- An infinite cardinal bounding a specified ground set. -/
theorem exists_above {X : ZFSet.{u}} (hx : X ∈ M) :
    ∃ κ : InfiniteCardinalIn M, HasInjectionIn M X κ.val := by
  have h := union_mem hx omega_mem
  have hw : ZFSet.omega ⊆ X ∪ ZFSet.omega := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hi := hasInjectionIn_of_subset (M := M) omega_mem hw
  have hs : aleph1In M ⊆ cardSuccIn M (X ∪ ZFSet.omega) :=
    cardSuccIn_subset_of_hasInjectionIn omega_mem h hi
  exact ⟨⟨_, cardSuccIn_mem h, isCardinalIn_cardSuccIn h,
    fun _ ht ↦ hs (omega_subset_aleph1In ht)⟩, hasInjectionIn_trans hx h (cardSuccIn_mem h)
    (hasInjectionIn_of_subset hx fun _ hy ↦ ZFSet.mem_union.mpr (.inl hy))
    (hasInjectionIn_self_cardSuccIn h)⟩

end InfiniteCardinalIn

end TopologyByExample.Forcing
