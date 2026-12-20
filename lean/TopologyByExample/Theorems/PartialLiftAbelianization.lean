/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.Order.Filter.AtTopBot.Finset
import Mathlib.Algebra.FreeAbelianGroup.Finsupp
import Mathlib.Tactic.TypeStar

/-!
# Partial lifts and the abelianization

An element whose power belongs to the commutator subgroup lifts to
such an element of the free group. The abelianization of the latter
is free abelian, so the original element also belongs to the commutator
subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter
open scoped commutatorElement

namespace TopologyByExample

/-- Each finite part of the multiplication table lifts through the canonical
projection from the free group on the underlying set. -/
@[expose] def PartialLifts (G : Type*) [Group G] : Prop :=
  ∀ S : Finset G, ∃ l : G → FreeGroup G,
    (∀ g ∈ S, FreeGroup.lift id (l g) = g) ∧
    ∀ a ∈ S, ∀ b ∈ S, a * b ∈ S → l (a * b) = l a * l b

namespace PartialLifts

variable {G : Type*} [Group G]

/-- Choose a family preserving each fixed product and projecting to each fixed
element once the index contains a suitable finite subset. -/
theorem eventual (h : PartialLifts G) :
    ∃ l : Finset G → G → FreeGroup G,
      (∀ a, ∀ᶠ s in atTop, FreeGroup.lift id (l s a) = a) ∧
      ∀ a b, ∀ᶠ s in atTop, l s (a * b) = l s a * l s b := by
  choose l hr hm using h
  refine ⟨l, fun a ↦ ?_, fun a b ↦ ?_⟩
  · filter_upwards [eventually_finset_mem_atTop a] with s ha using hr s a ha
  · filter_upwards [eventually_finset_mem_atTop a, eventually_finset_mem_atTop b,
      eventually_finset_mem_atTop (a * b)] with s ha hb hab using hm s a ha b hb hab

omit [Group G] in
private theorem free_abelian {k : ℕ} (hk : k ≠ 0)
    (a : FreeCommGroup G) (ha : a ^ k = 1) : a = 1 := by
  let e : FreeCommGroup G ≃* Multiplicative (FreeAddCommGroup G) :=
    FreeCommGroup.freeCommGroupEquivMultiplicative
  let f := FreeAddCommGroup.equivFinsupp G
  have h : k • (e a).toAdd = 0 := by
    change (e a) ^ k = 1
    rw [← map_pow, ha, map_one]
  have he : (e a).toAdd = 0 := by
    apply f.injective
    apply nsmul_right_injective hk
    dsimp only
    rw [← map_nsmul, h, map_zero, smul_zero]
  apply e.injective
  rw [map_one]
  exact he

/-- The abelianization of a group admitting finite partial lifts is torsion-free. -/
theorem abelianization (h : PartialLifts G) (a : Group.Abelianization G)
    (k : ℕ) (hk : k ≠ 0) (ha : a ^ k = 1) : a = 1 := by
  classical
  obtain ⟨l, hr, hm⟩ := h.eventual
  have ho : ∀ᶠ s in atTop, l s 1 = 1 := by
    filter_upwards [hm 1 1] with s hs
    exact mul_left_cancel (show l s 1 * l s 1 = l s 1 * 1 by rw [← hs, one_mul, mul_one])
  have hi (a : G) : ∀ᶠ s in atTop, l s a⁻¹ = (l s a)⁻¹ := by
    filter_upwards [ho, hm a a⁻¹] with s hs h'
    exact eq_inv_of_mul_eq_one_right (by rw [← h', mul_inv_cancel, hs])
  let f : FreeGroup G →* Group.Abelianization (FreeGroup G) := Group.Abelianization.of
  let P : Subgroup G :=
    { carrier := {a | ∀ᶠ s in atTop, f (l s a) = 1}
      one_mem' := by
        filter_upwards [ho] with s hs
        rw [hs, map_one]
      inv_mem' := by
        intro a ha
        filter_upwards [ha, hi a] with s hsa hs
        rw [hs, map_inv, hsa, inv_one]
      mul_mem' := by
        intro a b ha hb
        filter_upwards [ha, hb, hm a b] with s hsa hsb hs
        rw [hs, map_mul, hsa, hsb, one_mul] }
  have hc : commutator G ≤ P := by
    rw [commutator_def, Subgroup.commutator_le]
    intro a _ b _
    change ∀ᶠ s in atTop, f (l s ⁅a, b⁆) = 1
    filter_upwards [hm (a * b * a⁻¹) b⁻¹, hm (a * b) a⁻¹, hm a b, hi a, hi b]
      with s h₁ h₂ h₃ h₄ h₅
    rw [commutatorElement_def, h₁, h₂, h₃, h₄, h₅, ← commutatorElement_def,
      map_commutatorElement, commutatorElement_eq_one_iff_mul_comm, mul_comm]
  obtain ⟨g, rfl⟩ := Group.Abelianization.surjective_of G a
  have hg : g ^ k ∈ commutator G := by
    rw [← Group.Abelianization.ker_of, MonoidHom.mem_ker, map_pow, ha]
  have hpow (n : ℕ) : ∀ᶠ s in atTop, l s (g ^ n) = l s g ^ n := by
    induction n with
    | zero => simpa only [pow_zero] using ho
    | succ n ih =>
      filter_upwards [ih, hm (g ^ n) g] with s hs hs'
      rw [pow_succ, pow_succ, hs', hs]
  have hev : ∀ᶠ s in atTop, f (l s (g ^ k)) = 1 := hc hg
  obtain ⟨s, ⟨hs, hs'⟩, he⟩ := ((hev.and (hpow k)).and (hr g)).exists
  have hz : f (l s g) ^ k = 1 := by rw [← map_pow, ← hs', hs]
  have hf : f (l s g) = 1 := free_abelian (G := G) hk _ hz
  rw [← he, ← Group.Abelianization.map_of]
  exact (congrArg (Group.Abelianization.map (FreeGroup.lift (id : G → G))) hf).trans (map_one _)

end PartialLifts

end TopologyByExample
