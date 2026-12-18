/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuotientLifts
public import TopologyByExample.Theorems.ClosedPointActions
public import TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.ClosedPointActions
import all TopologyByExample.Theorems.CountableOpenOrbits

/-!
# Indiscrete doubles of rigid spaces

Transpositions of indistinguishable pairs are central in an abelian group.
When such pairs cover the space they are precisely its homeomorphism orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Function SeparationQuotient

namespace TopologyByExample.DoubleRecognition

open HomeoGroups QuotientLifts

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem swap {x y : X} (h : Inseparable x y) [DecidableEq X] :
    ∃ g : X ≃ₜ X, ∀ z, g z = Equiv.swap x y z := by
  have hs (z : X) : 𝓝 (Equiv.swap x y z) = 𝓝 z := by
    by_cases hx : z = x
    · rw [hx, Equiv.swap_apply_left]
      exact h.symm
    by_cases hy : z = y
    · rw [hy, Equiv.swap_apply_right]
      exact h
    rw [Equiv.swap_apply_of_ne_of_ne hx hy]
  have hc := continuous_same_nhds hs
  exact ⟨⟨Equiv.swap x y, hc, by simpa using hc⟩, fun _ ↦ rfl⟩

private theorem support [AbelianHomeomorphismGroup X] {x y : X} (hy : y ≠ x)
    (hxy : Inseparable x y) (f : X ≃ₜ X) : f x = x ∨ f x = y := by
  classical
  obtain ⟨g, hg⟩ := swap hxy
  have hc : f (g x) = g (f x) :=
    congrArg (fun u : X ≃ₜ X ↦ u x) (AbelianHomeomorphismGroup.out g f)
  by_contra! hn
  rw [hg, hg, Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne hn.1 hn.2] at hc
  exact hy (f.injective hc)

section Abelian

variable [R0Space X] [AbelianHomeomorphismGroup X] (hn : ¬ HasClosedPoint X)
include hn

/-- The orbits are the fibres of the Kolmogorov quotient. -/
theorem orbit (x y : X) : (∃ f : X ≃ₜ X, f x = y) ↔ Inseparable x y := by
  classical
  constructor
  · rintro ⟨f, rfl⟩
    obtain ⟨z, hz, hxz⟩ := partner_of_no_closed hn x
    rcases support hz hxz f with he | he
    · rw [he]
    · rwa [he]
  intro h
  obtain ⟨f, hf⟩ := swap h
  exact ⟨f, by rw [hf, Equiv.swap_apply_left]⟩

/-- Every fibre contains exactly two points. -/
theorem pair (q : SeparationQuotient X) : Nonempty ({x : X // mk x = q} ≃ Bool) := by
  obtain ⟨x, rfl⟩ := surjective_mk q
  obtain ⟨y, hy, hxy⟩ := partner_of_no_closed hn x
  let u : Bool → {z : X // mk z = mk x}
    | false => ⟨x, rfl⟩
    | true => ⟨y, mk_eq_mk.mpr hxy.symm⟩
  suffices Bijective u from ⟨(Equiv.ofBijective u this).symm⟩
  constructor
  · intro a b h
    have he := congrArg Subtype.val h
    cases a <;> cases b
    · rfl
    · exact (hy he.symm).elim
    · exact (hy he).elim
    · rfl
  rintro ⟨z, hz⟩
  obtain ⟨f, rfl⟩ := (orbit hn x z).mpr (mk_eq_mk.mp hz).symm
  rcases support hy hxy f with he | he
  · exact ⟨false, Subtype.ext he.symm⟩
  · exact ⟨true, Subtype.ext he.symm⟩

/-- The T₁ quotient is rigid, since every homeomorphism lifts. -/
theorem rigid : RigidSpace (SeparationQuotient X) := by
  constructor
  intro e
  have hp : Preserves e := fun q ↦ ⟨(pair hn q).some.trans (pair hn (e q)).some.symm⟩
  obtain ⟨f, rfl⟩ := (lift_iff e).mpr hp
  ext q
  obtain ⟨x, rfl⟩ := surjective_mk q
  exact mk_eq_mk.mpr ((orbit hn x (f x)).mp ⟨f, rfl⟩).symm

/-- A canonical choice of base for the product with an indiscrete pair. -/
theorem double :
    Nonempty (X ≃ₜ SeparationQuotient X × WithTopology Bool ⊤) := by
  apply SeparationQuotient.nonempty_homeomorph_prod_of_equiv
  intro x
  let e : {y : X // Inseparable x y} ≃ {y : X // mk y = mk x} :=
    Equiv.subtypeEquivRight fun y ↦ by rw [mk_eq_mk]; exact ⟨Inseparable.symm, Inseparable.symm⟩
  exact ⟨e.trans ((pair hn (mk x)).some.trans (WithTopology.equiv _ _).symm)⟩

/-- Every family of homeomorphisms is continuous for the compact-open topology. -/
theorem continuous_family {Y : Type*} [TopologicalSpace Y] (f : Y → X ≃ₜ X) :
    let := compactOpenHomeoTopology X
    Continuous f := by
  let := compactOpenHomeoTopology X
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : Y × X ↦ f p.1 p.2)
  apply continuous_def.mpr
  intro U hu
  have he : (fun p : Y × X ↦ f p.1 p.2) ⁻¹' U = Prod.snd ⁻¹' U :=
    Set.ext fun p ↦ ((orbit hn _ _).mp ⟨f p.1, rfl⟩).symm.mem_open_iff hu
  rw [he]
  exact hu.preimage continuous_snd

/-- The compact-open topology on the homeomorphism group is indiscrete. -/
theorem indiscrete_group :
    @IndiscreteTopology (X ≃ₜ X) (compactOpenHomeoTopology X) := by
  have hc := @continuous_family X _ _ _ hn (X ≃ₜ X) ⊤ id
  let := compactOpenHomeoTopology X
  exact ⟨top_unique (continuous_id_iff_le.mp hc)⟩

/-- Composition and inversion are continuous. -/
theorem compactOpen : CompactOpenHomeoGroup X := by
  let := compactOpenHomeoTopology X
  exact ⟨continuous_family hn _, continuous_family hn _⟩

private theorem small [DiscreteTopology (SeparationQuotient X)] : ¬3 ≤ Cardinal.mk X := by
  have := rigid hn
  have : OpenOrbitsSpace (SeparationQuotient X) := ⟨fun _ ↦ isOpen_discrete _⟩
  have := openOrbits_rigid_subsingleton (X := SeparationQuotient X)
  obtain ⟨e⟩ := double hn
  let f := fun x : X ↦ ULift.up.{u} (WithTopology.equiv Bool ⊤ (e x).2)
  have hf : Injective f := fun x y h ↦ e.injective (Prod.ext (Subsingleton.elim _ _)
    ((WithTopology.equiv Bool ⊤).injective (congrArg ULift.down h)))
  have hle : Cardinal.mk X ≤ 2 := by simpa using Cardinal.mk_le_of_injective hf
  exact fun h ↦ (by norm_num : ¬ (3 : Cardinal.{u}) ≤ 2) (h.trans hle)

/-- Open orbits give a discrete rigid quotient. -/
theorem small_of_open [OpenOrbitsSpace X] : ¬3 ≤ Cardinal.mk X := by
  have : DiscreteTopology (SeparationQuotient X) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro q
    obtain ⟨x, rfl⟩ := surjective_mk q
    apply isQuotientMap_mk.isOpen_preimage.mp
    have he : mk ⁻¹' {mk x} = {y | ∃ f : X ≃ₜ X, f x = y} := by
      ext y
      change mk y = mk x ↔ ∃ f : X ≃ₜ X, f x = y
      rw [eq_comm, mk_eq_mk, orbit hn]
    rw [he]
    exact OpenOrbitsSpace.out x
  exact small hn

/-- Finitely many orbits give a finite T₁ quotient. -/
theorem small_of_finite [FinitelyManyOrbitsSpace X] : ¬3 ≤ Cardinal.mk X := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  let f : Quotient (homeoOrbitSetoid X) → SeparationQuotient X :=
    Quotient.lift mk (fun x y h ↦ mk_eq_mk.mpr ((orbit hn x y).mp h))
  have hf : Surjective f := by
    intro q
    obtain ⟨x, rfl⟩ := surjective_mk q
    exact ⟨Quotient.mk _ x, rfl⟩
  have := Finite.of_surjective _ hf
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  exact small hn

end Abelian

private theorem bool_commute (f g : Bool → Bool) (hf : Injective f) (hg : Injective g)
    (x : Bool) : f (g x) = g (f x) := by
  have hf' := hf.ne (by decide : false ≠ true)
  have hg' := hg.ne (by decide : false ≠ true)
  cases x <;> cases a : f false <;> cases b : f true <;> cases c : g false <;>
    cases d : g true <;> simp_all

/-- Conversely a rigid quotient with two-point fibres allows just independent swaps. -/
theorem abelian_of_rigid [hr : RigidSpace (SeparationQuotient X)]
    (hp : ∀ q : SeparationQuotient X, Nonempty ({x : X // mk x = q} ≃ Bool)) :
    AbelianHomeomorphismGroup X := by
  constructor
  intro f g
  ext x
  let F := {y : X // mk y = mk x}
  let e := (hp (mk x)).some
  let act (a : X ≃ₜ X) : F → F := fun y ↦ ⟨a y, by
    rw [← descend_mk, hr.out (descend a)]
    exact y.property⟩
  have hi (a : X ≃ₜ X) : Injective (act a) := fun _ _ h ↦
    Subtype.ext (a.injective (congrArg Subtype.val h))
  let b (a : X ≃ₜ X) : Bool → Bool := e ∘ act a ∘ e.symm
  have hb (a : X ≃ₜ X) : Injective (b a) :=
    e.injective.comp ((hi a).comp e.symm.injective)
  let z : F := ⟨x, rfl⟩
  have hh := bool_commute _ _ (hb g) (hb f) (e z)
  simp only [b, comp_apply, Equiv.symm_apply_apply] at hh
  exact congrArg Subtype.val (e.injective hh)

end TopologyByExample.DoubleRecognition
