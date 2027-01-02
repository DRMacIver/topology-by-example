/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Paracompact
public import TopologyByExample.Forcing.Cardinals.SizeBound
public import TopologyByExample.Forcing.Model.Image

/-!
# Removing the indices of covers

An arbitrary indexed cover has a range which is a subset of the
topology. Local finiteness passes to the range. To turn a family
back into an indexed cover use the family itself as the index set.
This equivalence requires no choice of an index for each open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X τ I s : ZFSet.{u}}

/-- An internally bounded domain gives a bounded image under a definable expression. -/
theorem SizeBound.image (B : SizeBound M) {f : ZFSet.{u} → ZFSet.{u}} (hi : I ∈ M)
    (hc : B.small I) (hm : ∀ i ∈ I, f i ∈ M) (hd : Definable2 M fun y x ↦ y = f x) :
    imageOf I f ∈ M ∧ B.small (imageOf I f) := by
  have h := imageOf_mem hi hm hd
  exact ⟨h, B.transfer h hi hc hd (fun _ hx ↦ mem_imageOf.mp hx)
    (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)⟩

namespace Internal

/-- Local finiteness with the opens themselves as indices. -/
def LocallyFinite (M : Set ZFSet.{u}) [TransitiveZF M] (X τ V : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∃ U ∈ τ, x ∈ U ∧ ∃ F ∈ finSubsetsIn M V,
    ∀ W ∈ V, (∃ y ∈ W, y ∈ U) → W ∈ F

/-- The version quantifying only over subsets of the topology. -/
def ParacompactCovers (M : Set ZFSet.{u}) [TransitiveZF M] (X τ : ZFSet.{u}) : Prop :=
  ∀ U ∈ powersetIn M τ, Covers X U →
    ∃ V ∈ powersetIn M τ, Covers X V ∧ LocallyFinite M X τ V ∧ ∀ W ∈ V, ∃ Z ∈ U, W ⊆ Z

theorem IndexedCover.image (h : IndexedCover X τ I s) (ht : τ ∈ M)
    (hi : I ∈ M) (hs : s ∈ M) :
    imageOf I (apply s) ∈ powersetIn M τ ∧ Covers X (imageOf I (apply s)) := by
  refine ⟨(mem_powersetIn ht).mpr ⟨by zfmem, ?_⟩, ?_⟩
  · intro V hv
    obtain ⟨i, hi, rfl⟩ := mem_imageOf.mp hv
    exact h.1 i hi
  · intro x hx
    obtain ⟨i, hi, he⟩ := h.2 x hx
    exact ⟨_, mem_imageOf.mpr ⟨i, hi, rfl⟩, he⟩

theorem LocallyFiniteFamily.image (h : LocallyFiniteFamily M X τ I s)
    (hi : I ∈ M) (hs : s ∈ M) : LocallyFinite M X τ (imageOf I (apply s)) := by
  intro x hx
  obtain ⟨U, hu, hxu, F, hf, h⟩ := h x hx
  obtain ⟨hm, hsub, hc⟩ := (mem_finSubsetsIn hi).mp hf
  obtain ⟨hk, hkc⟩ := (SizeBound.finite M).image (f := apply s) hm hc
    (fun _ hh ↦ apply_mem hs (trans hm hh)) (by zfdef)
  have hy : imageOf I (apply s) ∈ M := by zfmem
  refine ⟨U, hu, hxu, _, (mem_finSubsetsIn hy).mpr ⟨hk, ?_, hkc⟩, ?_⟩
  · intro V hv
    obtain ⟨i, hi, rfl⟩ := mem_imageOf.mp hv
    exact mem_imageOf.mpr ⟨i, hsub hi, rfl⟩
  · intro V hv he
    obtain ⟨i, hi, rfl⟩ := mem_imageOf.mp hv
    exact mem_imageOf.mpr ⟨i, h _ hi he, rfl⟩

theorem Covers.index (h : Covers X I) (hx : X ∈ M) (ht : τ ∈ M) (ho : IsTopology M X τ)
    (hi : I ∈ powersetIn M τ) :
    idFunc I ∈ funsIn M I (powersetIn M X) ∧ IndexedCover X τ I (idFunc I) := by
  obtain ⟨hm, hs⟩ := (mem_powersetIn ht).mp hi
  have hsub : I ⊆ powersetIn M X := fun _ hu ↦
    (mem_powersetIn hx).mpr ⟨trans hm hu, ho.subset (hs hu)⟩
  refine ⟨(mem_funsIn hm (powersetIn_mem hx)).mpr
    ⟨idFunc_mem hm, isFunc_mono (isBijection_idFunc I).1.1 hsub⟩, ?_, ?_⟩
  · intro i hi
    rw [apply_idFunc hi]
    exact hs hi
  intro x hx
  obtain ⟨U, hu, he⟩ := h x hx
  exact ⟨U, hu, by rwa [apply_idFunc hu]⟩

theorem LocallyFinite.index (h : LocallyFinite M X τ I) :
    LocallyFiniteFamily M X τ I (idFunc I) := by
  intro x hx
  obtain ⟨U, hu, hx, F, hf, h⟩ := h x hx
  refine ⟨U, hu, hx, F, hf, fun i hi ↦ ?_⟩
  rw [apply_idFunc hi]
  exact h i hi

/-- Bounded and unrestricted quantification over covers agree in ZF. -/
theorem paracompact_iff_covers (hx : X ∈ M) (ht : τ ∈ M) (ho : IsTopology M X τ) :
    Paracompact M X τ ↔ ParacompactCovers M X τ := by
  constructor
  · intro h U hu hc
    obtain ⟨hs, hi⟩ := hc.index hx ht ho hu
    obtain ⟨J, hj, t, htf, hc', hl, hr⟩ := h U (trans (powersetIn_mem ht) hu) _ hs hi
    have hm := trans (funsIn_mem hj (powersetIn_mem hx)) htf
    obtain ⟨hv, hcov⟩ := hc'.image ht hj hm
    refine ⟨_, hv, hcov, hl.image hj hm, fun W hw ↦ ?_⟩
    obtain ⟨j, hj, rfl⟩ := mem_imageOf.mp hw
    obtain ⟨Z, hz, hs⟩ := hr j hj
    rw [apply_idFunc hz] at hs
    exact ⟨Z, hz, hs⟩
  intro h I hi s hs hc
  obtain ⟨hu, hcov⟩ := hc.image ht hi (trans (funsIn_mem hi (powersetIn_mem hx)) hs)
  obtain ⟨V, hv, hc', hl, hr⟩ := h _ hu hcov
  obtain ⟨hs', hi'⟩ := hc'.index hx ht ho hv
  refine ⟨V, trans (powersetIn_mem ht) hv, _, hs', hi', hl.index, fun W hw ↦ ?_⟩
  obtain ⟨Z, hz, hh⟩ := hr W hw
  obtain ⟨i, hi, rfl⟩ := mem_imageOf.mp hz
  exact ⟨i, hi, by rwa [apply_idFunc hw]⟩

end Internal

end TopologyByExample.Forcing
