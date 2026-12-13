/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Two obstructions to open homeomorphism orbits

Two elementary criteria showing that a space does not have open homeomorphism orbits (and hence,
by the library's implications, is neither strongly locally homogeneous nor homogeneous):

* `not_openOrbitsSpace_of_isolated_near`: a non-isolated point every neighbourhood of which
  contains an isolated point. Homeomorphisms preserve isolated points, so the orbit of the point
  contains no isolated point and cannot be a neighbourhood of it.
* `not_openOrbitsSpace_of_fixed`: a point fixed by every homeomorphism whose singleton is not
  open, for its orbit is that singleton.

Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29AOrbits

open Set TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A point that is not isolated, but every open neighbourhood of which contains an isolated
point, has a homeomorphism orbit that is not open. -/
theorem not_openOrbitsSpace_of_isolated_near (x : X) (hx : ¬IsOpen ({x} : Set X))
    (hd : ∀ U : Set X, IsOpen U → x ∈ U → ∃ y ∈ U, IsOpen ({y} : Set X)) :
    ¬OpenOrbitsSpace X := by
  intro h
  obtain ⟨y, ⟨k, rfl⟩, hy⟩ := hd _ (h.out x) ⟨Homeomorph.refl X, rfl⟩
  apply hx
  have : k ⁻¹' {k x} = {x} := by
    ext z
    simp
  rw [← this]
  exact hy.preimage k.continuous

/-- A point fixed by every homeomorphism, whose singleton is not open, has a homeomorphism orbit
that is not open. -/
theorem not_openOrbitsSpace_of_fixed (x : X) (hx : ¬IsOpen ({x} : Set X))
    (hfix : ∀ k : X ≃ₜ X, k x = x) : ¬OpenOrbitsSpace X := by
  intro h
  apply hx
  have : {y : X | ∃ k : X ≃ₜ X, k x = y} = {x} := by
    ext y
    simp only [mem_ofPred_eq, mem_singleton_iff]
    exact ⟨fun ⟨k, hk⟩ ↦ hk ▸ hfix k, fun hy ↦ ⟨Homeomorph.refl X, hy.symm⟩⟩
  rw [← this]
  exact h.out x

/-- Under the hypotheses of `not_openOrbitsSpace_of_isolated_near`, the space is not strongly
locally homogeneous. -/
theorem not_slh_of_isolated_near (x : X) (hx : ¬IsOpen ({x} : Set X))
    (hd : ∀ U : Set X, IsOpen U → x ∈ U → ∃ y ∈ U, IsOpen ({y} : Set X)) :
    ¬StronglyLocallyHomogeneousSpace X := fun _ ↦
  not_openOrbitsSpace_of_isolated_near x hx hd HomeoGroups.slh_openOrbits

/-! ### Arens space -/

/-- Arens space does not have open homeomorphism orbits: the point `lim 0` is not isolated, and
each of its neighbourhoods contains isolated points `pt 0 n`. -/
theorem arensSpace_not_openOrbitsSpace : ¬OpenOrbitsSpace ArensSpace := by
  refine not_openOrbitsSpace_of_isolated_near (ArensSpace.lim 0) (fun h ↦ ?_) fun U hU hx ↦ ?_
  · obtain ⟨n, hn⟩ := ((ArensSpace.isOpen_iff.1 h).1 0 rfl).exists
    simp at hn
  · obtain ⟨n, hn⟩ := ((ArensSpace.isOpen_iff.1 hU).1 0 hx).exists
    exact ⟨_, hn, ArensSpace.isOpen_singleton_pt 0 n⟩

/-! ### The first uncountable ordinal -/

/-- In `ω₁` the successor points are isolated. -/
theorem omegaOne_isOpen_singleton_succ (a : OmegaOne) : IsOpen ({Order.succ a} : Set OmegaOne) := by
  have : ({Order.succ a} : Set OmegaOne) = Ioi a ∩ Iic (Order.succ a) := by
    ext x
    simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic, ← Order.succ_le_iff]
    exact ⟨fun hx ↦ ⟨hx.ge, hx.le⟩, fun hx ↦ le_antisymm hx.2 hx.1⟩
  rw [this]
  exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic _)

/-- `ω₁` does not have open homeomorphism orbits: a limit ordinal is not isolated, and each of its
neighbourhoods contains isolated successor ordinals. -/
theorem omegaOne_not_openOrbitsSpace : ¬OpenOrbitsSpace OmegaOne := by
  obtain ⟨μ, hμ, -⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove (A := univ) (B := univ)
    not_bddAbove_univ not_bddAbove_univ
  obtain ⟨l, hl⟩ := not_isMin_iff.1 hμ.not_isMin
  have hnb : ∀ U : Set OmegaOne, IsOpen U → μ ∈ U → ∃ b < μ, Ioc b μ ⊆ U := fun U hU hμU ↦
    (mem_nhdsLE_iff_exists_Ioc_subset' hl).1 (mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hμU))
  refine not_openOrbitsSpace_of_isolated_near μ (fun h ↦ ?_) fun U hU hμU ↦ ?_
  · obtain ⟨b, hb, hsub⟩ := hnb _ h rfl
    have : Order.succ b ∈ Ioc b μ := ⟨Order.lt_succ_of_not_isMax (not_isMax b), (hμ.succ_lt hb).le⟩
    exact (hμ.succ_lt hb).ne (hsub this)
  · obtain ⟨b, hb, hsub⟩ := hnb U hU hμU
    exact ⟨_, hsub ⟨Order.lt_succ_of_not_isMax (not_isMax b), (hμ.succ_lt hb).le⟩,
      omegaOne_isOpen_singleton_succ b⟩

/-! ### The cofinite-plus-generic spectrum of the reals -/

/-- In `SpecRealSpace`, the generic point is the only point lying in every nonempty open set, so
every homeomorphism fixes it. -/
theorem specReal_homeomorph_none (k : SpecRealSpace ≃ₜ SpecRealSpace) :
    k ⟨none⟩ = ⟨none⟩ := by
  have hmem : ∀ U : Set SpecRealSpace, IsOpen U → U.Nonempty → k ⟨none⟩ ∈ U := by
    intro U hU hne
    have hpre : IsOpen (k ⁻¹' U) := hU.preimage k.continuous
    rcases SpecRealSpace.isOpen_iff.1 hpre with h | ⟨h, -⟩
    · obtain ⟨y, hy⟩ := hne
      have : k.symm y ∈ k ⁻¹' U := by simpa using hy
      rw [h] at this
      exact this.elim
    · exact h
  rcases hk : k ⟨none⟩ with ⟨_ | r⟩
  · rfl
  · have hopen : IsOpen ({⟨some r⟩}ᶜ : Set SpecRealSpace) :=
      Or.inr ⟨by simp [SpecRealSpace.ext_iff], by simp⟩
    have := hmem _ hopen ⟨⟨none⟩, by simp [SpecRealSpace.ext_iff]⟩
    rw [hk] at this
    exact (this rfl).elim

/-- `SpecRealSpace` does not have open homeomorphism orbits: the orbit of the generic point is the
generic point alone, which is not open since its complement is infinite. -/
theorem specReal_not_openOrbitsSpace : ¬OpenOrbitsSpace SpecRealSpace := by
  refine not_openOrbitsSpace_of_fixed ⟨none⟩ (fun h ↦ ?_) specReal_homeomorph_none
  rcases SpecRealSpace.isOpen_iff.1 h with h | ⟨-, hfin⟩
  · exact (singleton_nonempty _).ne_empty h
  · have : Set.Infinite (range fun r : ℝ ↦ (⟨some r⟩ : SpecRealSpace)) :=
      infinite_range_of_injective fun a b hab ↦ by simpa using hab
    exact this (hfin.subset (by rintro _ ⟨r, rfl⟩; simp [SpecRealSpace.ext_iff]))

end TopologyByExample.OpenProblems.Solutions.Sweep29AOrbits
