/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Realising a finite bound in a transitive model

An external family whose finite subfamilies all inject into a fixed finite
ordinal is itself finite. Both the family and an injection are realised in
the model as soon as the individual members belong to it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.AgreementThin

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M]

omit [TransitiveModel M] in
private theorem finite_of_bounded {C B : Set ZFSet.{u}} (hB : B.Finite)
    (h : ∀ D : Set ZFSet.{u}, D.Finite → D ⊆ C →
      ∃ f : ZFSet.{u} → ZFSet.{u}, Set.MapsTo f D B ∧ Set.InjOn f D) : C.Finite := by
  by_contra hc
  obtain ⟨s, hs, hs'⟩ := Set.Infinite.exists_subset_card_eq hc (hB.toFinset.card + 1)
  obtain ⟨f, hf, hi⟩ := h s s.finite_toSet hs
  have hle : s.card ≤ hB.toFinset.card :=
    Finset.card_le_card_of_injOn f (by simpa using hf) hi
  omega

/-- A bound on all finite subfamilies by one finite ordinal is witnessed
by an injection internal to the model. -/
theorem realise_bounded {C : Set ZFSet.{u}} {b : ZFSet.{u}}
    (hC : C ⊆ M) (hb : b ∈ ZFSet.omega)
    (h : ∀ D : Set ZFSet.{u}, D.Finite → D ⊆ C →
      ∃ f : ZFSet.{u} → ZFSet.{u}, Set.MapsTo f D {i | i ∈ b} ∧ Set.InjOn f D) :
    ∃ c ∈ M, (∀ x, x ∈ c ↔ x ∈ C) ∧ HasInjectionIn M c b := by
  have hf : Set.Finite {i | i ∈ b} := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hb
    refine ((Set.finite_lt_nat n).image zfNat).subset ?_
    intro i hi
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
    exact ⟨i, zfNat_mem_iff.mp hi, rfl⟩
  have hfin := finite_of_bounded hf h
  obtain ⟨f, hf, hi⟩ := h C hfin (Set.Subset.refl _)
  obtain ⟨c, hc, -, he⟩ := realise_finite hfin hC
  have hgraph := hfin.image fun x ↦ ZFSet.pair x (f x)
  have hbM : b ∈ M := trans omega_mem hb
  obtain ⟨g, hg, -, hge⟩ := realise_finite hgraph (by
    rintro _ ⟨x, hx, rfl⟩
    exact pair_mem (hC hx) (trans hbM (hf hx)))
  have hu (x y : ZFSet.{u}) (hxy : ZFSet.pair x y ∈ g) : y = f x := by
    obtain ⟨a, -, ha⟩ := (hge _).mp hxy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ha
    rfl
  refine ⟨c, hc, he, g, hg, ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨f x, ?_, hu x⟩⟩, ?_⟩
  · obtain ⟨x, hx, rfl⟩ := (hge _).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨(he x).mpr hx, hf hx⟩
  · exact (hge _).mpr ⟨x, (he _).mp hx, rfl⟩
  exact fun x hx y hy z _ hxz hyz ↦
    hi ((he _).mp hx) ((he _).mp hy) ((hu x z hxz).symm.trans (hu y z hyz))

end TopologyByExample.Forcing.AgreementThin
