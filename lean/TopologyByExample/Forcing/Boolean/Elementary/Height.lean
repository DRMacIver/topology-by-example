/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Skolem

/-!
# Heights of countable elementary submodels

An injection belongs to the model together with the inverse images
of all its values in the model. In particular, the trace on a set
numbered by countable ordinals is read at the height of the model.
The heights of models containing any prescribed countable set of
parameters meet every club.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K A B C f x y : ZFSet.{u}}

/-- Recover the input of an injection from its value. -/
theorem ElemModel.input (h : ElemModel V θ K) (hf : f ∈ K) (hi : IsInjection A B f)
    (hy : y ∈ K) (hp : ZFSet.pair x y ∈ f) : x ∈ K := by
  have hx := h.down (h.down (h.down (h.member hf) hp)
    (show ({x} : ZFSet) ∈ ZFSet.pair x y by simp [ZFSet.pair])) (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨z, hz, he⟩ := h.find (PureDelta0.pair_mem 0 1 2) [y, f] (by simp [hy, hf])
    (P := fun z ↦ ZFSet.pair z y ∈ f) (fun _ _ ↦ Iff.rfl) ⟨x, hx, hp⟩
  have he' := ZFSet.pair_mem_prod.mp (hi.1.1 he)
  exact hi.2 _ he'.1 _ (ZFSet.pair_mem_prod.mp (hi.1.1 hp)).1 _ he'.2 he hp ▸ hz

/-- For an injection belonging to a model, membership is equivalent
to membership of the value. -/
theorem ElemModel.apply_mem_iff (h : ElemModel V θ K) (hf : f ∈ K)
    (hi : IsInjection A B f) (hx : x ∈ A) : apply f x ∈ K ↔ x ∈ K :=
  ⟨fun he ↦ h.input hf hi he (pair_apply_mem (isFunction_of_isFunc hi.1)
    ((dom_eq_of_isFunc hi.1).symm ▸ hx)), h.lookup hf⟩

/-- The height belongs to every club in the model. -/
theorem CountableElemModel.height_mem_club (h : CountableElemModel V θ K)
    (hc : C ∈ K) (hC : IsClubIn V C) : K ∩ aleph1In V ∈ C := by
  refine hC.2.2 _ h.inter_aleph1_isOrdinal.2 ?_ fun β hβ ↦ ?_
  · have h₀ : (∅ : ZFSet.{u}) ∈ K ∩ aleph1In V :=
      ZFSet.mem_inter.mpr ⟨h.empty, omega_subset_aleph1In ZFSet.omega_zero⟩
    exact fun he ↦ ZFSet.notMem_empty _ (he ▸ h₀)
  obtain ⟨hb, hb'⟩ := ZFSet.mem_inter.mp hβ
  obtain ⟨γ, hγ, hβγ⟩ := hC.2.1 _ hb'
  obtain ⟨ξ, hξ, hξc, he⟩ := h.find ((PureDelta0.mem 0 1).and (PureDelta0.mem 2 0))
    [C, β] (by simp [hc, hb]) (P := fun ξ ↦ ξ ∈ C ∧ β ∈ ξ)
    (fun _ _ ↦ Iff.rfl) ⟨γ, h.down (h.member hc) hγ, hγ, hβγ⟩
  exact ⟨ξ, hξc, he, ZFSet.mem_inter.mpr ⟨hξ, hC.1 hξc⟩⟩

/-- Countable elementary submodels with height in a given club can
be chosen to contain any countable collection of parameters. -/
theorem HThetaSize.exists_height (h : HThetaSize V θ)
    (ha : A ∈ V) (hs : A ⊆ heredCardLtIn V θ) (hn : IsCountableIn V A)
    (hc : C ∈ V) (hC : IsClubIn V C) :
    ∃ K, CountableElemModel V θ K ∧ A ⊆ K ∧ K ∩ aleph1In V ∈ C := by
  have he : Insert.insert C A ⊆ heredCardLtIn V θ := fun _ h' ↦
    (ZFSet.mem_insert_iff.mp h').elim (fun e ↦ e ▸ h.subset hc h.aleph1_mem hC.1)
      (fun hx ↦ hs hx)
  obtain ⟨K, hk, hm⟩ := exists_countableElemModel h (insert_mem hc ha) he
    (isCountableIn_insert hc ha hn)
  exact ⟨K, hm, fun _ hx ↦ hk (ZFSet.mem_insert_of_mem _ hx),
    hm.height_mem_club (hk (ZFSet.mem_insert _ _)) hC⟩

end TopologyByExample.Forcing.Elementary
