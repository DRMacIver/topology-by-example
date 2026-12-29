/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IdealChains.Selection
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reading the same table in two models

The models agree on the bounded information about the evaluations of names.
In particular, a row describing an avoidable set in the second model also
describes such a set in the first one. Finiteness of its domain and of each
intersection with a condition follow by injection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset


variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {V' : Set ZFSet.{u}} [TransitiveModel V'] {U U' A E E' T p B B' x S : ZFSet.{u}}
  {v v' f : ZFSet.{u} → ZFSet.{u}}

/-- The parts of the isomorphism of the two submodels needed to transport a run. -/
structure Mirror (V V' : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel V']
    (U U' : ZFSet.{u}) (f : ZFSet.{u} → ZFSet.{u}) : Prop where
  left : Covered V U
  right : Covered V' U'
  maps : ∀ {p}, p ∈ U → f p ∈ U'
  inj : ∀ {p q}, p ∈ U → q ∈ U → f p = f q → p = q
  mem : ∀ {p q}, p ∈ U → q ∈ U → (p ∈ q ↔ f p ∈ f q)
  pair : ∀ {x S}, ZFSet.pair x S ∈ U → f (ZFSet.pair x S) = ZFSet.pair (f x) (f S)
  point : ∀ {p}, p ∈ U → f p ∈ points V' → p ∈ points V
  cond : ∀ {p}, p ∈ U → p ∈ idealConds V → f p ∈ idealConds V'
  le : ∀ {p q}, p ∈ U → q ∈ U → CondLe p q → CondLe (f p) (f q)

theorem Covered.unpair (h : Covered V U) (hp : ZFSet.pair x S ∈ U) : x ∈ U ∧ S ∈ U := by
  obtain ⟨θ, K, hK, -, hs, hpK⟩ := h.cover _ hp
  exact ⟨hs (hK.unpair hpK).1, hs (hK.unpair hpK).2⟩

namespace Mirror

variable (h : Mirror V V' U U' f)
include h

/-- An avoidable set remains avoidable when read back through the correspondence. -/
theorem mask (hB : B ∈ V) (hs : B ⊆ U) (hb : Mask V' U' B')
    (he : ∀ z ∈ U, z ∈ B ↔ f z ∈ B') : Mask V U B where
  mem := hB
  sub := hs
  sub_points := fun z hz ↦ h.point (hs hz) (hb.sub_points ((he z (hs hz)).mp hz))
  finite := by
    have hd {I} (hI : I ∈ dom B) : I ∈ U := by
      obtain ⟨a, ha⟩ := mem_dom.mp hI
      exact (h.left.unpair (hs ha)).1
    refine Set.Finite.of_finite_image (f := f) (hb.finite.subset ?_)
      fun _ ha _ hb ↦ h.inj (hd ha) (hd hb)
    rintro _ ⟨I, hI, rfl⟩
    obtain ⟨a, ha⟩ := mem_dom.mp hI
    exact mem_dom.mpr ⟨_, (h.pair (hs ha)) ▸ (he _ (hs ha)).mp ha⟩
  meets x S hp hu := by
    have hp' := h.cond hu hp
    have hu' := h.maps hu
    rw [h.pair hu] at hp' hu'
    refine Set.Finite.of_finite_image (f := f) ((hb.meets _ _ hp' hu').subset ?_)
      fun _ ha _ hb ↦ h.inj (hs ha.2) (hs hb.2)
    rintro _ ⟨z, ⟨hz, hzB⟩, rfl⟩
    exact ⟨(h.mem (hs hzB) (h.left.unpair hu).1).mp hz, (he z (hs hzB)).mp hzB⟩

variable (hv : View A E U v) (hv' : View A E' U' v') (hf : ∀ σ ∈ A, f (v σ) = v' σ)

include hv hv' hf

omit [TransitiveModel V] [TransitiveModel V'] h in
/-- Translating membership in the set given by a row. -/
theorem row_iff (hp : p ∈ U) (hr : Row A E U T p B) (hr' : Row A E' U' T (f p) B')
    {z} (hz : z ∈ U) : z ∈ B ↔ f z ∈ B' := by
  obtain ⟨σ, hσ, rfl⟩ := (hv.image _).mp hp
  obtain ⟨τ, hτ, rfl⟩ := (hv.image _).mp hz
  rw [← hv.row hr hσ rfl hτ, hf τ hτ]
  exact hv'.row hr' hσ (hf σ hσ) hτ

/-- If a table offers a mask in the second model then the construction running in
the first model will consider it. -/
theorem exists_row (hA : A ∈ V) (hE : E ∈ V) (hT : T ∈ V) (hp : p ∈ U)
    (hb : Mask V' U' B') (hr : Row A E' U' T (f p) B') :
    ∃ B, Mask V U B ∧ Row A E U T p B := by
  let B := ZFSet.sep (fun z ↦ ∃ σ ∈ A, ZFSet.pair σ p ∈ E ∧ ∃ τ ∈ A,
    ZFSet.pair τ z ∈ E ∧ ZFSet.pair σ τ ∈ dom T) U
  have hpV := trans h.left.mem hp
  have hB : B ∈ V := sep_mem_of_definable (by zfdef) h.left.mem
  have hm (z) (hz : z ∈ U) : z ∈ B ↔ f z ∈ B' := by
    rw [ZFSet.mem_sep]
    have he (σ) (hσ : σ ∈ A) (hσp : ZFSet.pair σ p ∈ E)
        (τ) (hτ : τ ∈ A) (hτz : ZFSet.pair τ z ∈ E) :
        ZFSet.pair σ τ ∈ dom T ↔ f z ∈ B' := by
      rw [((hv.graph _ _).mp hτz).2, hf _ hτ]
      exact hv'.row hr hσ (by rw [((hv.graph _ _).mp hσp).2, hf _ hσ]) hτ
    constructor
    · rintro ⟨-, σ, hσ, hσp, τ, hτ, hτz, h⟩
      exact (he σ hσ hσp τ hτ hτz).mp h
    · intro h
      obtain ⟨σ, hσ, hpσ⟩ := (hv.image _).mp hp
      obtain ⟨τ, hτ, hzτ⟩ := (hv.image _).mp hz
      have hσp := (hv.graph _ _).mpr ⟨hσ, hpσ⟩
      have hτz := (hv.graph _ _).mpr ⟨hτ, hzτ⟩
      exact ⟨hz, σ, hσ, hσp, τ, hτ, hτz, (he σ hσ hσp τ hτ hτz).mpr h⟩
  refine ⟨B, h.mask hB ZFSet.sep_subset hb hm, ZFSet.sep_subset,
    fun σ hσ hσp τ hτ z hz hτz ↦ ?_⟩
  rw [hm z hz, ((hv.graph _ _).mp hτz).2, hf _ hτ]
  exact hv'.row hr hσ (by rw [((hv.graph _ _).mp hσp).2, hf _ hσ]) hτ

end Mirror

end TopologyByExample.Forcing.RandomTrees.IdealChains
