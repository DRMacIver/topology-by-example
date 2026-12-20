/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePointHomeoTransfers
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Cofinite-point extensions of homogeneous spaces

For a homogeneous T₁ space, the new point must be fixed unless the old
space itself has the cofinite topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X]

/-- Adjoining the new point to a finite set meeting all orbits suffices. -/
theorem finite_transversal (h : FinitelyManyOrbitsSpace X) :
    FinitelyManyOrbitsSpace (CofinitePoint X) := by
  obtain ⟨S, hs, hm⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨insert point (base '' S), (hs.image _).insert _, fun z ↦ ?_⟩
  cases z with
  | point => exact ⟨point, mem_insert _ _, Homeomorph.refl _, rfl⟩
  | base x =>
    obtain ⟨s, hs, f, hf⟩ := hm x
    exact ⟨base s, mem_insert_of_mem _ ⟨s, hs, rfl⟩, extendHomeo f, by simp [hf]⟩

private theorem cofinite [T1Space X]
    (h : ∀ U : Set X, IsOpen U → U.Nonempty → Uᶜ.Finite) : HasCofiniteTopology X := by
  refine ⟨fun U ↦ ⟨h U, fun hu ↦ ?_⟩⟩
  rcases U.eq_empty_or_nonempty with rfl | hn
  · exact isOpen_empty
  exact isClosed_compl_iff.mp (hu hn).isClosed

variable [T1Space X] [HomogeneousSpace X]

private theorem fixed (hn : ¬HasCofiniteTopology X)
    (e : CofinitePoint X ≃ₜ CofinitePoint X) : e point = point := by
  cases he : e point with
  | point => rfl
  | base x =>
    exfalso
    apply hn
    apply cofinite
    rintro U hu ⟨y, hy⟩
    obtain ⟨f, hf⟩ := HomogeneousSpace.out x y
    let g := e.trans (extendHomeo f)
    have hp : point ∈ g ⁻¹' (base '' U) := by
      refine ⟨y, hy, ?_⟩
      change base y = extendHomeo f (e point)
      rw [he, extendHomeo_base, hf]
    have h := (isOpen_iff'.mp ((openEmbedding.isOpenMap _ hu).preimage g.continuous)).2 hp
    refine (h.preimage (g.symm.injective.comp base_injective).injOn).subset ?_
    intro z hz hmem
    apply hz
    change g (g.symm (base z)) ∈ base '' U at hmem
    rw [g.apply_symm_apply] at hmem
    obtain ⟨a, ha, he⟩ := hmem
    exact base_injective he ▸ ha

private theorem onto (hn : ¬HasCofiniteTopology X) : Surjective (extendHomeo (X := X)) :=
  fun e ↦ (exists_eq_extendHomeo e (fixed hn e)).imp fun _ h ↦ h.symm

/-- The cofinite-point extension of a homogeneous T₁ space without
the cofinite topology has a fixed point and a non-open orbit. -/
theorem alternatives :
    (HasCofiniteTopology X ∨ HomeomorphismFixedPointProperty (CofinitePoint X)) ∧
    (OpenOrbitsSpace (CofinitePoint X) → HasCofiniteTopology X) ∧
    (FiniteHomeomorphismGroup X →
      HasCofiniteTopology X ∨ FiniteHomeomorphismGroup (CofinitePoint X)) ∧
    (CountableHomeomorphismGroup X →
      HasCofiniteTopology X ∨ CountableHomeomorphismGroup (CofinitePoint X)) ∧
    (AbelianHomeomorphismGroup X →
      HasCofiniteTopology X ∨ AbelianHomeomorphismGroup (CofinitePoint X)) ∧
    (TorsionHomeomorphismGroup X →
      HasCofiniteTopology X ∨ TorsionHomeomorphismGroup (CofinitePoint X)) := by
  by_cases h : HasCofiniteTopology X
  · exact ⟨.inl h, fun _ ↦ h, fun _ ↦ .inl h, fun _ ↦ .inl h,
      fun _ ↦ .inl h, fun _ ↦ .inl h⟩
  refine ⟨.inr ⟨fun e ↦ ⟨point, fixed h e⟩⟩, ?_, ?_, ?_, ?_, ?_⟩
  · intro ho
    have hs := (isOpen_iff'.mp (ho.out point)).2 ⟨Homeomorph.refl _, rfl⟩
    apply cofinite
    intro U _ _
    refine (hs.preimage base_injective.injOn).subset ?_
    rintro x _ ⟨e, he⟩
    have hne := (fixed h e).symm.trans he
    cases hne
  · intro hf
    have := hf.out
    exact .inr ⟨Finite.of_surjective _ (onto h)⟩
  · intro hc
    have := hc.out
    exact .inr ⟨(onto h).countable⟩
  · intro ha
    refine .inr ⟨fun u v ↦ ?_⟩
    obtain ⟨f, rfl⟩ := onto h u
    obtain ⟨g, rfl⟩ := onto h v
    rw [← extendHomeo_trans, ← extendHomeo_trans, ha.out]
  · intro ht
    refine .inr ⟨fun u ↦ ?_⟩
    obtain ⟨f, rfl⟩ := onto h u
    obtain ⟨n, hn, hf⟩ := ht.out f
    refine ⟨n, hn, funext fun z ↦ ?_⟩
    cases z with
    | point => exact iterate_fixed (extendHomeo_point f) n
    | base x => rw [iterate_extendHomeo, hf]; rfl

end TopologyByExample.CofinitePoint
