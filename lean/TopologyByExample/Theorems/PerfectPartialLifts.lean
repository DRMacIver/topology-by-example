/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Finiteness
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.Order.Filter.AtTopBot.Finset
import Mathlib.Tactic.TypeStar

/-!
# Perfect groups with partial lifts to a free group

The lifts of finitely many generators eventually generate a perfect
subgroup of a free group. Such a subgroup must be trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter
open scoped commutatorElement

namespace TopologyByExample

private theorem trivial_free_of_perfect {H : Type*} [Group H] [IsFreeGroup H]
    (hp : ∀ x : H, x ∈ commutator H) (x : H) : x = 1 := by
  have he : (MonoidHom.id H) = (1 : H →* H) := by
    apply IsFreeGroup.ext_hom
    intro a
    let f : H →* Multiplicative ℤ := IsFreeGroup.lift fun _ ↦ Multiplicative.ofAdd 1
    have h : f (IsFreeGroup.of a) = 1 :=
      Group.Abelianization.commutator_le_ker f (hp _)
    unfold f at h
    rw [IsFreeGroup.lift_of] at h
    exact (one_ne_zero (α := ℤ) (congrArg Multiplicative.toAdd h)).elim
  exact DFunLike.congr_fun he x

private theorem trivial_perfect_subgroup {G : Type*} [Group G] [IsFreeGroup G]
    (H : Subgroup G) (hp : H ≤ ⁅H, H⁆) {x : G} (hx : x ∈ H) : x = 1 := by
  rw [← H.map_subtype_commutator] at hp
  have h (y : H) : y ∈ commutator H := by
    obtain ⟨z, hz, he⟩ := hp y.property
    exact (show z = y from Subtype.ext he) ▸ hz
  exact congrArg H.subtype (trivial_free_of_perfect h ⟨x, hx⟩)

/-- A finitely generated perfect group is trivial if every finite subset admits
a lift through the free group projection that preserves products in the subset. -/
theorem subsingleton_of_perfect_partial_lifts {G : Type*} [Group G] [Group.FG G]
    (hp : ∀ g : G, g ∈ commutator G)
    (hl : ∀ S : Finset G, ∃ l : G → FreeGroup G,
      (∀ g ∈ S, FreeGroup.lift id (l g) = g) ∧
      (∀ a ∈ S, ∀ b ∈ S, a * b ∈ S → l (a * b) = l a * l b)) : Subsingleton G := by
  classical
  choose l hr hm using hl
  have mul (a b : G) : ∀ᶠ s in atTop, l s (a * b) = l s a * l s b := by
    filter_upwards [eventually_finset_mem_atTop a, eventually_finset_mem_atTop b,
      eventually_finset_mem_atTop (a * b)] with s ha hb hab using hm s a ha b hb hab
  have one : ∀ᶠ s in atTop, l s 1 = 1 := by
    filter_upwards [mul 1 1] with s hs
    exact mul_left_cancel (show l s 1 * l s 1 = l s 1 * 1 by rw [← hs, one_mul, mul_one])
  have inv (a : G) : ∀ᶠ s in atTop, l s a⁻¹ = (l s a)⁻¹ := by
    filter_upwards [one, mul a a⁻¹] with s ho hm'
    exact eq_inv_of_mul_eq_one_right (by rw [← hm', mul_inv_cancel, ho])
  let P (A : Finset G → Subgroup (FreeGroup G)) : Subgroup G :=
    { carrier := {a | ∀ᶠ s in atTop, l s a ∈ A s}
      one_mem' := by
        filter_upwards [one] with s hs
        rw [hs]
        exact (A s).one_mem
      inv_mem' := by
        intro a ha
        filter_upwards [ha, inv a] with s hsa hs
        rw [hs]
        exact (A s).inv_mem hsa
      mul_mem' := by
        intro a b ha hb
        filter_upwards [ha, hb, mul a b] with s hsa hsb hs
        rw [hs]
        exact (A s).mul_mem hsa hsb }
  obtain ⟨T, ht, hfin⟩ := Group.fg_iff.mp (inferInstance : Group.FG G)
  let H (s : Finset G) := Subgroup.closure (l s '' T)
  have hgen : (⊤ : Subgroup G) ≤ P H := by
    rw [← ht, Subgroup.closure_le]
    exact fun a ha ↦ Eventually.of_forall fun s ↦ Subgroup.subset_closure ⟨a, ha, rfl⟩
  have hcomm : commutator G ≤ P (fun s ↦ ⁅H s, H s⁆) := by
    rw [commutator_def, Subgroup.commutator_le]
    intro a ha b hb
    change ∀ᶠ s in atTop, l s ⁅a, b⁆ ∈ ⁅H s, H s⁆
    filter_upwards [show ∀ᶠ s in atTop, l s a ∈ H s from hgen ha,
      show ∀ᶠ s in atTop, l s b ∈ H s from hgen hb,
      mul (a * b * a⁻¹) b⁻¹, mul (a * b) a⁻¹, mul a b, inv a, inv b]
      with s hsa hsb h₁ h₂ h₃ h₄ h₅
    rw [commutatorElement_def, h₁, h₂, h₃, h₄, h₅]
    exact Subgroup.commutator_mem_commutator hsa hsb
  have hev : ∀ᶠ s in atTop, ∀ a ∈ T, l s a ∈ ⁅H s, H s⁆ ∧ FreeGroup.lift id (l s a) = a := by
    apply hfin.eventually_all.mpr
    intro a _
    exact Eventually.and (hcomm (hp a)) ((eventually_finset_mem_atTop a).mono fun s hs ↦ hr s a hs)
  obtain ⟨s, hs⟩ := hev.exists
  have hperf : H s ≤ ⁅H s, H s⁆ := by
    unfold H
    rw [Subgroup.closure_le]
    rintro _ ⟨a, ha, rfl⟩
    exact (hs a ha).1
  have hbot : (⊤ : Subgroup G) ≤ ⊥ := by
    rw [← ht, Subgroup.closure_le]
    intro a ha
    have hz : l s a = 1 :=
      trivial_perfect_subgroup _ hperf (Subgroup.subset_closure ⟨a, ha, rfl⟩)
    change a = 1
    rw [← (hs a ha).2, hz, map_one]
  have htriv (a : G) : a = 1 := hbot (Subgroup.mem_top a)
  exact ⟨fun a b ↦ (htriv a).trans (htriv b).symm⟩

end TopologyByExample
