/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.ThinSets.Promises

/-!
# Thin sets in transitive models

We state the thin set principle on a fixed family of reals of size `ℵ₁`.
Any such family can serve as the index set. In particular it suffices to
treat the ground model reals when starting with CH.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace ThinSets

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X R a b i x : ZFSet.{u}}

/-- Each row meets `a` in a subset of some member of `T`, normally a finite set. -/
def Thin (T X R a : ZFSet.{u}) : Prop :=
  ∀ i ∈ X, ∃ t ∈ T, ∀ x ∈ a, ZFSet.pair i x ∈ R → x ∈ t

/-- A member of `T` indexes a family of rows covering `a`. -/
def Covered (T R a : ZFSet.{u}) : Prop :=
  ∃ t ∈ T, ∀ x ∈ a, ∃ i ∈ t, ZFSet.pair i x ∈ R

/-- The ideal of countable thin sets. -/
def ideal (V : Set ZFSet.{u}) [TransitiveModel V] (X R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (Thin (finSubsetsIn V X) X R) (cntSubsetsIn V X)

/-- Hypotheses for the thin set principle in the model. -/
structure Admits (V : Set ZFSet.{u}) [TransitiveModel V] (X R : ZFSet.{u}) : Prop where
  self : ∀ i ∈ X, ZFSet.pair i i ∈ R
  upper : ∀ A ∈ cntSubsetsIn V (ideal V X R),
    ∃ d ∈ ideal V X R, ∀ a ∈ A, Almost (finSubsetsIn V X) a d
  thin : ∀ c ∈ cntSubsetsIn V X, ¬ Covered (finSubsetsIn V X) R c →
    ∃ d ∈ ideal V X R, d ⊆ c ∧ d ∉ finSubsetsIn V X
  uncovered : ∀ b ∈ powersetIn V X, ¬ IsCountableIn V b →
    ∃ c ∈ cntSubsetsIn V X, c ⊆ b ∧ ¬ Covered (finSubsetsIn V X) R c

/-- There is an uncountable thin set. -/
def HasThinSet (V : Set ZFSet.{u}) [TransitiveModel V] (X R : ZFSet.{u}) : Prop :=
  ∃ b ∈ powersetIn V X, ¬ IsCountableIn V b ∧ Thin (finSubsetsIn V X) X R b

local notation "𝒯" => finSubsetsIn V X

theorem ideal_mem (hX : X ∈ V) (hR : R ∈ V) : ideal V X R ∈ V := by
  have ht := finSubsetsIn_mem hX
  refine sep_mem_of_definable ?_ (cntSubsetsIn_mem hX)
  unfold Thin
  zfdef

theorem mem_ideal (hX : X ∈ V) :
    a ∈ ideal V X R ↔ a ∈ V ∧ a ⊆ X ∧ IsCountableIn V a ∧ Thin 𝒯 X R a := by
  rw [ideal, ZFSet.mem_sep, mem_cntSubsetsIn hX]
  tauto

theorem Thin.mono {T : ZFSet.{u}} (h : Thin T X R b) (hs : a ⊆ b) : Thin T X R a := by
  intro i hi
  obtain ⟨t, ht, h⟩ := h _ hi
  exact ⟨_, ht, fun x hx ↦ h _ (hs hx)⟩

theorem Thin.add (hX : X ∈ V) (h : Thin 𝒯 X R a) (h' : Thin 𝒯 X R b) :
    Thin 𝒯 X R (a ∪ b) := by
  intro i hi
  obtain ⟨s, hs, h⟩ := h _ hi
  obtain ⟨t, ht, g⟩ := h' _ hi
  exact ⟨_, union_mem_finSubsetsIn hX hs ht, fun x hx h' ↦ ZFSet.mem_union.mpr
    ((ZFSet.mem_union.mp hx).imp (fun ha ↦ h x ha h') (fun hb ↦ g x hb h'))⟩

theorem Thin.adjoin (hX : X ∈ V) (hx : x ∈ X) (h : Thin 𝒯 X R a) :
    Thin 𝒯 X R (insert x a) := by
  intro i hi
  obtain ⟨s, hs, h⟩ := h _ hi
  exact ⟨_, insert_mem_finSubsetsIn hX hx hs, fun y hy h' ↦ ZFSet.mem_insert_iff.mpr
    ((ZFSet.mem_insert_iff.mp hy).imp_right fun ha ↦ h y ha h')⟩

theorem empty_mem_ideal (hX : X ∈ V) : ∅ ∈ ideal V X R :=
  (mem_ideal hX).mpr ⟨empty_mem _, ZFSet.empty_subset _, isCountableIn_empty,
    fun _ _ ↦ ⟨_, empty_mem_finSubsetsIn hX, fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim⟩⟩

/-- Closure under almost upper bounds is the only nonautomatic part of being a P-ideal. -/
theorem isPIdeal (hX : X ∈ V) (hR : R ∈ V)
    (h : ∀ A ∈ cntSubsetsIn V (ideal V X R),
      ∃ d ∈ ideal V X R, ∀ a ∈ A, Almost 𝒯 a d) : IsPIdeal V X (ideal V X R) where
  space := hX
  mem := ideal_mem hX hR
  sub _ ha := ((mem_ideal hX).mp ha).2.1
  countable _ ha := ((mem_ideal hX).mp ha).2.2.1
  empty := empty_mem_ideal hX
  adjoin x a hx ha := by
    obtain ⟨ha, hs, hc, ht⟩ := (mem_ideal hX).mp ha
    exact (mem_ideal hX).mpr ⟨insert_mem (trans hX hx) ha, fun _ hy ↦
      (ZFSet.mem_insert_iff.mp hy).elim (fun he ↦ he ▸ hx) (fun h ↦ hs h),
      isCountableIn_insert (trans hX hx) ha hc, ht.adjoin hX hx⟩
  add a b ha hb := by
    obtain ⟨ha, hsa, hca, hta⟩ := (mem_ideal hX).mp ha
    obtain ⟨hb, hsb, hcb, htb⟩ := (mem_ideal hX).mp hb
    exact (mem_ideal hX).mpr ⟨union_mem ha hb, fun _ hy ↦
      (ZFSet.mem_union.mp hy).elim (fun h ↦ hsa h) (fun h ↦ hsb h),
      isCountableIn_union ha hb hca hcb, hta.add hX htb⟩
  mono a b ha hs hb := by
    obtain ⟨hb, hsb, hcb, htb⟩ := (mem_ideal hX).mp hb
    exact (mem_ideal hX).mpr ⟨ha, hs.trans hsb, isCountableIn_of_subset ha hb hs hcb, htb.mono hs⟩
  upper _ ha hs hc := h _ ((mem_cntSubsetsIn (ideal_mem hX hR)).mpr ⟨ha, hs, hc⟩)

end ThinSets

/-- The thin set principle on some family of reals of size `ℵ₁`. -/
def ThinSetPrincipleIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ X ∈ V, X ⊆ realsIn V ∧ HasBijectionIn V (aleph1In V) X ∧
    ∀ R ∈ V, R ⊆ ZFSet.prod X X → ThinSets.Admits V X R → ThinSets.HasThinSet V X R

end TopologyByExample.Forcing
