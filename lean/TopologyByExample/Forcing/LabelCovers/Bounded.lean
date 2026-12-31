/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Projection

/-!
# A common bound for passing from high to bounded petals

For a fixed assignment of petals, one countable ordinal serves all the tuples. Indeed the
closures determined by high petals decrease and stabilize. The closed sets of approximations
using bounded petals increase and stabilize as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {R B H n f J k : ZFSet.{u}} {A : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A single ordinal suffices both as a lower bound on petals in the premise and as an
upper bound on indices and supports of the witnesses. -/
def Bound (V : Set ZFSet.{u}) [TransitiveModel V] (R B H n J f k : ZFSet.{u})
    (A : ZFSet.{u} → ZFSet.{u} → Prop) (β : ZFSet.{u}) : Prop :=
  ∀ b ∈ funsIn V n B, Approx V H n f (high V J k A β) b → Projects V R H n J f A β b

theorem Dense.bound (h : Dense V B H n) (hR : R ∈ V) (ht : Blocks V R)
    (hB : B ∈ V) (hH : H ∈ V) (hn : n ∈ V) (hJ : J ∈ V) (hs : J ⊆ aleph1In V)
    (hf : f ∈ V) (hk : k ∈ ZFSet.omega) (ha : Definable2 V A) :
    ∃ β ∈ aleph1In V, Bound V R B H n J f k A β := by
  have hX := funsIn_mem hn hB
  have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
  have hb := definable_hasBijectionIn (V := V)
  have hd := def_approx hH hn
  have hkV := trans (omega_mem (M := V)) hk
  obtain ⟨α, hα, hlow⟩ := h.decreasing hX
    (K := fun α b ↦ Approx V H n f (high V J k A α) b)
    (by unfold high; zfdef [hd, hb, ha])
    (fun _ hα ↦ closed_approx hH hn hf (high_mem hJ hk ha hα))
    fun _ _ _ hβ hlt _ _ hu ↦ hu.mono fun _ hi ↦ by
      obtain ⟨hi, s, hsf, hsh, hsk, hsa⟩ := ZFSet.mem_sep.mp hi
      exact ZFSet.mem_sep.mpr ⟨hi, s, hsf,
        fun x hx he ↦ hsh x hx (mem_aleph1In_trans hβ he hlt), hsk, hsa⟩
  obtain ⟨ξ, hξ, hupp⟩ := h.increasing hX (def_projects hR hH hn hJ hf ha)
    (fun _ hξ ↦ closed_projects hR hH hn hJ hf ha hξ) fun _ _ _ hβ hlt _ _ hp ↦ hp.mono hβ hlt
  obtain ⟨β, hβ, hαβ, hξβ⟩ := bound_pair hα hξ
  refine ⟨β, hβ, fun b hb hh ↦ ?_⟩
  have hw := hlow b hb (hh.mono fun _ hi ↦ by
    obtain ⟨hi, s, hsf, hsh, hsk, hsa⟩ := ZFSet.mem_sep.mp hi
    exact ZFSet.mem_sep.mpr ⟨hi, s, hsf,
      fun x hx he ↦ hsh x hx (mem_aleph1In_trans hβ he hαβ), hsk, hsa⟩)
  obtain ⟨γ, hγ, hp⟩ := ht.projects hH hn hJ hs hf (trans hX hb) hk ha hw
  exact (hupp b hb γ hγ hp).mono hβ hξβ

end TopologyByExample.Forcing.LabelCovers
