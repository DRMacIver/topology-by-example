/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Hyperplane.BlockDomain
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Cardinal bounds on label assignments

Under the continuum hypothesis, rank all sequences of pairwise
disjoint finite sets by countable ordinals. Each label can then
be assigned all the sequences up to its own rank. Independently
of CH, the domain of codes and second countable parameters has
at most continuum many points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.Banach.Hyperplane

/-- A discrete set of continuum many coordinates. -/
def Label := Set ℕ

instance : Infinite Label := inferInstanceAs (Infinite (Set ℕ))
instance : TopologicalSpace Label := ⊥
instance : DiscreteTopology Label := ⟨rfl⟩

theorem mk_label : #Label = 𝔠 := by
  change #(Set ℕ) = _
  rw [mk_set, mk_nat, two_power_aleph0]

theorem mk_series_le : #(Series Label) ≤ 𝔠 := by
  refine (mk_le_of_injective (Subtype.val_injective (p := fun L : ℕ → Finset Label ↦
    Pairwise fun i j ↦ Disjoint (L i) (L j)))).trans ?_
  rw [mk_arrow, lift_id, lift_id, mk_finset_of_infinite, mk_nat, mk_label,
    continuum_power_aleph0]

/-- The only use of CH in the construction. -/
theorem assignment_of_ch (h : continuum.{0} = aleph 1) : Nonempty (Assignment Label) := by
  obtain ⟨e⟩ : Nonempty (Label ↪ OmegaOne) := (Cardinal.le_def _ _).mp
    ((mk_label.trans (h.trans OrdinalCardinalities.omegaOne.symm)).le)
  obtain ⟨f⟩ : Nonempty (Series Label ↪ OmegaOne) := (Cardinal.le_def _ _).mp
    (mk_series_le.trans_eq (h.trans OrdinalCardinalities.omegaOne.symm))
  refine ⟨fun i ↦ {L | f L ≤ e i}, fun i ↦ ?_, fun L ↦ ?_⟩
  · exact (OmegaOne.countable_Iic (e i)).preimage f.injective
  · apply ((OmegaOne.countable_Iio (f L)).preimage e.injective).mono
    intro i hi
    exact lt_of_not_ge (show ¬ f L ≤ e i from hi)

theorem mk_entry : #(Entry Label) = 𝔠 := by
  let e : Entry Label ≃ Label × Finset ℕ :=
    ⟨fun a ↦ (a.label, a.block), fun p ↦ ⟨p.1, p.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_prod, lift_id, lift_id, mk_label, mk_finset_of_infinite, mk_nat,
    continuum_mul_aleph0]

/-- The points may be labelled injectively by coordinates. -/
theorem exists_point_labelling {K : Type} [TopologicalSpace K] [SecondCountableTopology K]
    [T0Space K] {A : Assignment Label} {w : Bounds K} :
    Nonempty (Domain A w ↪ Label) := by
  have hi : Function.Injective (fun x : Domain A w ↦ (x.code.val, x.param)) := by
    rintro ⟨m, t⟩ ⟨p, u⟩ he
    obtain ⟨hm, ht⟩ := Prod.mk.inj he
    exact congrArg₂ Domain.mk (Subtype.ext hm) ht
  refine (Cardinal.le_def _ _).mp ((mk_le_of_injective hi).trans ?_)
  rw [mk_prod, lift_id, lift_id, mk_arrow, lift_id, lift_id, mk_entry, mk_nat, mk_label,
    continuum_power_aleph0]
  exact (mul_le_mul' le_rfl CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum).trans_eq
    continuum_mul_self

end TopologyByExample.Banach.Hyperplane
