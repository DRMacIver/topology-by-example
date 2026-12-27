/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle030
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Sapirovskii.Basic

/-!
# Small orbits and closures of countable subsets

Points of countable π-character in a Hausdorff space of weight at most
the continuum have small orbits. Even the closure of any countable set
of points in small orbits has size at most the continuum when there
are at most continuum many orbits. The two counting arguments are
independent of CH.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal

namespace TopologyByExample.CubeBeta

open CdhLocallyCompact Sapirovskii

/-- Points with countable π-character. -/
def smallPi (X : Type) [TopologicalSpace X] : Set X :=
  {x | OpenProblems.topPiCharacterAt X x ≤ ℵ₀}

/-- The union of homeomorphism orbits with at most continuum many points. -/
def smallOrbits (X : Type) [TopologicalSpace X] : Set X :=
  {x | #(orbit x) ≤ 𝔠}

variable {X : Type} [TopologicalSpace X]

theorem same_orbit (e : X ≃ₜ X) (x : X) : orbit (e x) = orbit x := by
  ext y
  constructor
  · rintro ⟨a, rfl⟩
    exact ⟨e.trans a, rfl⟩
  rintro ⟨a, rfl⟩
  exact ⟨e.symm.trans a, by simp⟩

theorem small_orbits_invariant {x : X} (e : X ≃ₜ X) :
    e x ∈ smallOrbits X ↔ x ∈ smallOrbits X := by
  change #(orbit (e x)) ≤ 𝔠 ↔ _
  rw [same_orbit]
  exact Iff.rfl

theorem card_small_orbits (hc : #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠) :
    #(smallOrbits X) ≤ 𝔠 := by
  let q := Quotient.mk (homeoOrbitSetoid X)
  let S (i : Quotient (homeoOrbitSetoid X)) := {x ∈ smallOrbits X | q x = i}
  have h (i) : #(S i) ≤ 𝔠 := by
    rcases (S i).eq_empty_or_nonempty with he | ⟨x, hx, hxi⟩
    · simp [he]
    refine le_trans (mk_le_mk_of_subset (t := orbit x) ?_) hx
    exact fun y hy ↦ Quotient.exact (hxi.trans hy.2.symm)
  have sub : smallOrbits X ⊆ ⋃ i, S i := fun x hx ↦ mem_iUnion.mpr ⟨q x, hx, rfl⟩
  exact (mk_le_mk_of_subset sub).trans <| (mk_iUnion_le S).trans
    ((mul_le_mul' hc (ciSup_le' h)).trans_eq continuum_mul_self)

theorem small_functions {A B : Type} [Countable A] (hb : #B ≤ 𝔠) : #(A → B) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right hb).trans
    ((power_le_power_left aleph0_lt_continuum.ne_bot mk_le_aleph0).trans_eq continuum_power_aleph0)

theorem orbit_le_power [T2Space X] [hw : WeightAtMostContinuum X] (x : X) :
    #(orbit x) ≤ 𝔠 ^ OpenProblems.topPiCharacterAt X x := by
  obtain ⟨U, ⟨hu, hp⟩, hcu⟩ := exists_isLocalPiBase_mk_eq x
  obtain ⟨B, hb, hcb⟩ := hw.out
  choose g hg using fun y : orbit x ↦ (show ∃ e : X ≃ₜ X, e x = y.val from y.property)
  have refine_basis (y : orbit x) (u : U) :
      ∃ b : B, b.val.Nonempty ∧ b.val ⊆ g y '' u.val := by
    obtain ⟨z, hz⟩ := (hu _ u.property).2.image (g y)
    obtain ⟨b, h, hz', hs⟩ := hb.exists_subset_of_mem_open hz
      ((g y).isOpenMap _ (hu _ u.property).1)
    exact ⟨⟨b, h⟩, ⟨z, hz'⟩, hs⟩
  choose f hf hf' using refine_basis
  have hi : Injective f := by
    intro y z he
    by_contra hn
    obtain ⟨V, W, hv, hw, hy, hz, hd⟩ := t2_separation (Subtype.val_injective.ne hn)
    obtain ⟨u, h, hs⟩ := hp _ ((hv.preimage (g y).continuous).inter
      (hw.preimage (g z).continuous)) ⟨by simpa [hg], by simpa [hg]⟩
    let i : U := ⟨u, h⟩
    have h₁ : (f y i).val ⊆ V := (hf' y i).trans (image_subset_iff.mpr
      (hs.trans inter_subset_left))
    rw [he] at h₁
    have h₂ : (f z i).val ⊆ W := (hf' z i).trans (image_subset_iff.mpr
      (hs.trans inter_subset_right))
    obtain ⟨p, h⟩ := hf z i
    exact disjoint_left.mp hd (h₁ h) (h₂ h)
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_arrow, lift_id, lift_id, hcu]
  exact power_le_power_right hcb

theorem small_pi_orbit [T2Space X] [WeightAtMostContinuum X] :
    smallPi X ⊆ smallOrbits X := by
  intro x hx
  exact (orbit_le_power x).trans
    ((power_le_power_left aleph0_lt_continuum.ne_bot hx).trans_eq continuum_power_aleph0)

theorem card_small_pi [T2Space X] [WeightAtMostContinuum X]
    (hc : #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠) : #(smallPi X) ≤ 𝔠 :=
  (mk_le_mk_of_subset small_pi_orbit).trans (card_small_orbits hc)

/-- A point of the closure is determined by its orbit and the restriction
to the countable set of a homeomorphism taking it to an orbit representative. -/
theorem card_closure_of_small_orbits [T2Space X]
    (hc : #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠) {D : Set X} (hd : D.Countable)
    (hs : D ⊆ smallOrbits X) : #(closure D) ≤ 𝔠 := by
  let q := Quotient.mk (homeoOrbitSetoid X)
  have reps (x : closure D) : ∃ e : X ≃ₜ X, e x.val = (q x.val).out :=
    Quotient.exact (Quotient.out_eq (q x.val)).symm
  choose e he using reps
  let f (x : closure D) : Quotient (homeoOrbitSetoid X) × (D → smallOrbits X) :=
    (q x.val, fun d ↦ ⟨e x d.val, (small_orbits_invariant _).mpr (hs d.property)⟩)
  have hi : Injective f := by
    intro x y h
    by_contra hn
    have eq : e x x.val = e y y.val :=
      (he x).trans ((congrArg Quotient.out (congrArg Prod.fst h)).trans (he y).symm)
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation (Subtype.val_injective.ne hn)
    obtain ⟨d, ⟨du, dv⟩, dd⟩ := mem_closure_iff.mp x.property _
      (hu.inter (((e y).isOpenMap _ hv).preimage (e x).continuous))
      ⟨hx, by rw [mem_preimage, eq]; exact mem_image_of_mem _ hy⟩
    have eq' : e x d = e y d :=
      congrArg Subtype.val (congrFun (congrArg Prod.snd h) ⟨d, dd⟩)
    rw [mem_preimage, eq'] at dv
    exact disjoint_left.mp hd du ((e y).injective.mem_set_image.mp dv)
  have : Countable D := hd.to_subtype
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hc (small_functions (card_small_orbits hc))).trans_eq continuum_mul_self

end TopologyByExample.CubeBeta
