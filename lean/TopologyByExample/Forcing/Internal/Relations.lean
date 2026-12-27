/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Internal.Selector
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Internal tables of uniformly definable relations

One can collect a bounded family of internal relations into a single
function if their membership tests have a common definition. This
works for graphs of maps and for families of event codes alike.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I X Y : ZFSet.{u}}

/-- Uniform definability of membership suffices to collect all the rows.
Each row may be given only for indices in the chosen set. -/
theorem exists_relation_table (hi : I ∈ V) (hx : X ∈ V) (hy : Y ∈ V)
    (row : ∀ i ∈ I, ZFSet.{u}) (hm : ∀ i, ∀ h : i ∈ I, row i h ∈ V)
    (hs : ∀ i, ∀ h : i ∈ I, row i h ⊆ ZFSet.prod X Y)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable3 V R)
    (he : ∀ i, ∀ h : i ∈ I, ∀ x ∈ X, ∀ y ∈ Y, ZFSet.pair x y ∈ row i h ↔ R i x y) :
    ∃ f ∈ V, ∀ i, ∀ h : i ∈ I, apply f i = row i h := by
  have hr : Definable2 V fun i A ↦ ∀ x ∈ X, ∀ y ∈ Y, ZFSet.pair x y ∈ A ↔ R i x y := by
    zfdef [hd]
  have hv := prod_mem hx hy
  obtain ⟨f, hf, hfn, hh⟩ := exists_selector_of_definable hi (powersetIn_mem hv) hr
    fun i h ↦ ⟨_, (mem_powersetIn hv).mpr ⟨hm _ h, hs _ h⟩, he i h⟩
  refine ⟨f, hf, fun i h ↦ ZFSet.ext fun z ↦ ?_⟩
  have hs' := ((mem_powersetIn hv).mp (apply_mem_codomain hfn h)).2
  constructor
  · intro hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hs' hz)
    exact (he _ h _ hx _ hy).mpr ((hh _ h _ hx _ hy).mp hz)
  intro hz
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hs _ h hz)
  exact (hh _ h _ hx _ hy).mpr ((he _ h _ hx _ hy).mp hz)

end TopologyByExample.Forcing
