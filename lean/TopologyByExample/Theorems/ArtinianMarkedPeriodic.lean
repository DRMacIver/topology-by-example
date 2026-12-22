/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedBounded
public import TopologyByExample.Theorems.ArtinianActions
public import TopologyByExample.Theorems.ArtinianActionEquiv
import Mathlib.Dynamics.PeriodicPts.Lemmas

/-!
# Periodicity with finitely many exceptional fibre sizes

Every point of a T₀ Artinian space has finite orbit. A suitable
power of a homeomorphism fixes a prescribed finite set pointwise,
so modifying finitely many fibre sizes cannot remove all lifts of
a non-periodic homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

variable [T0Space X] [ArtinianSpace X]

/-- Some positive power fixes any prescribed finite set pointwise. -/
theorem fixes_finite_set {s : Set X} (hs : s.Finite) (e : X ≃ₜ X) :
    ∃ n : ℕ, 0 < n ∧ ∀ x ∈ s, (e ^ n) x = x := by
  classical
  let F := ⋃ x ∈ s, range (fun f : X ≃ₜ X ↦ f x)
  have hf : F.Finite := hs.biUnion fun x _ ↦
    (ArtinianSpace.finite_orbit_nhds x).of_finite_image
      fun _ _ _ _ he ↦ Inseparable.eq he
  have hi (x) (hx : x ∈ F) : e x ∈ F := by
    obtain ⟨z, hz, f, rfl⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨z, hz, f.trans e, rfl⟩
  let g (x : F) : F := ⟨e x, hi _ x.property⟩
  have hg : Injective g := fun _ _ h ↦ Subtype.ext (e.injective (congrArg Subtype.val h))
  have he : Semiconj Subtype.val g e := fun _ ↦ rfl
  let _ := hf.fintype
  refine ⟨(Fintype.card F).factorial, Nat.factorial_pos _, fun x hx ↦ ?_⟩
  let z : F := ⟨x, mem_iUnion₂.mpr ⟨x, hx, Homeomorph.refl _, rfl⟩⟩
  change (e ^ _) z.val = z.val
  rw [HomeoGroups.power_apply, ← he.iterate_right, injective_iff_iterate_factorial_card_eq_id.mp hg]
  rfl

/-- If the sizes are constant off a finite set, periodicity of all
homeomorphisms of the total space descends to the quotient. -/
theorem torsion_descends (h : IndiscreteFibres m p) {s : Set X} (hs : s.Finite)
    {κ : Cardinal.{u}} (hm : ∀ x ∉ s, m x = κ)
    (hy : TorsionHomeomorphismGroup Y) : TorsionHomeomorphismGroup X := by
  apply HomeoGroups.torsion_iff_pow.mpr
  intro d
  obtain ⟨n, hn, hfix⟩ := fixes_finite_set hs d
  have hsize (x) : m x = m ((d ^ n) x) := by
    by_cases hx : x ∈ s
    · rw [hfix x hx]
    have hne : (d ^ n) x ∉ s := by
      intro he
      exact hx (((d ^ n).injective (hfix _ he)) ▸ he)
    exact (hm _ hx).trans (hm _ hne).symm
  obtain ⟨f, hf, -⟩ := h.lift (d ^ n) hsize
  have he : Semiconj p (f : Y → Y) (d ^ n : X ≃ₜ X) := hf
  obtain ⟨k, hk, hid⟩ := hy.out f
  refine ⟨n * k, Nat.mul_pos hn hk, Homeomorph.ext fun x ↦ ?_⟩
  obtain ⟨y, rfl⟩ := h.surjective x
  rw [pow_mul, HomeoGroups.power_apply, ← he.iterate_right, hid]
  rfl

/-- For bounded finite sizes constant off a finite set, the torsion
condition is independent of the sizes. -/
theorem periodic_iff (h : IndiscreteFibres m p) {s : Set X} (hs : s.Finite)
    {κ : Cardinal.{u}} (hm : ∀ x ∉ s, m x = κ)
    {n : ℕ} (hb : ∀ x, m x ≤ n) :
    TorsionHomeomorphismGroup X ↔ TorsionHomeomorphismGroup Y :=
  ⟨fun _ ↦ bounded_torsion h hb, torsion_descends h hs hm⟩

/-- Finiteness of the group descends when the sizes are constant off
a finite set. Restriction to the exceptional set has finite image,
and the pointwise stabilizer lifts. -/
theorem finite_descends (h : IndiscreteFibres m p) {s : Set X} (hs : s.Finite)
    {κ : Cardinal.{u}} (hm : ∀ x ∉ s, m x = κ)
    (hy : FiniteHomeomorphismGroup Y) : FiniteHomeomorphismGroup X := by
  classical
  let O (x : s) := range (fun f : X ≃ₜ X ↦ f x.val)
  have := hs.to_subtype
  have (x : s) : Finite (O x) :=
    ((ArtinianSpace.finite_orbit_nhds x.val).of_finite_image
      (fun _ _ _ _ he ↦ Inseparable.eq he)).to_subtype
  have := hy.out
  let r (e : X ≃ₜ X) (x : s) : O x := ⟨e x.val, e, rfl⟩
  let g (e : X ≃ₜ X) := (show r e ∈ range r from mem_range_self e).choose
  have hg (e : X ≃ₜ X) : r (g e) = r e :=
    (show r e ∈ range r from mem_range_self e).choose_spec
  have hfix (e : X ≃ₜ X) (x) (hx : x ∈ s) : (e.trans (g e).symm) x = x := by
    have hh : g e x = e x := congrArg Subtype.val (congrFun (hg e) ⟨x, hx⟩)
    exact (congrArg (g e).symm hh.symm).trans ((g e).symm_apply_apply x)
  have hsize (e : X ≃ₜ X) (x) : m x = m ((e.trans (g e).symm) x) := by
    by_cases hx : x ∈ s
    · rw [hfix e _ hx]
    have hne : (e.trans (g e).symm) x ∉ s := by
      intro he
      exact hx (((e.trans (g e).symm).injective (hfix e _ he)) ▸ he)
    exact (hm _ hx).trans (hm _ hne).symm
  choose f hf _ using fun e ↦ h.lift (e.trans (g e).symm) (hsize e)
  constructor
  apply Finite.of_injective (fun e ↦ (r e, f e))
  intro e d he
  have hr : r e = r d := congrArg Prod.fst he
  have hfg : f e = f d := congrArg Prod.snd he
  have hgd : g e = g d := by
    unfold g
    congr 1
    funext z
    rw [hr]
  apply Homeomorph.ext
  intro x
  obtain ⟨y, rfl⟩ := h.surjective x
  have hh := (hf e y).symm.trans ((congrArg (fun a : Y ≃ₜ Y ↦ p (a y)) hfg).trans (hf d y))
  simp only [Homeomorph.trans_apply, hgd] at hh
  exact (g d).symm.injective hh

/-- A finite family of nontrivial finite fibres preserves finiteness of
the homeomorphism group in both directions. -/
theorem finite_group_iff (h : IndiscreteFibres m p) (hs : {x | m x ≠ 1}.Finite)
    (hf : ∀ x, m x < ℵ₀) : FiniteHomeomorphismGroup X ↔ FiniteHomeomorphismGroup Y :=
  ⟨fun _ ↦ group_finite h hs hf, finite_descends h hs (κ := 1) fun _ hx ↦ by_contra hx⟩

end TopologyByExample.MarkedFibres.InfiniteBase
