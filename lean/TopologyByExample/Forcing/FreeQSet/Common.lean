/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.FreeQSet.Prefixes
import TopologyByExample.Forcing.FreeQSet.Read
import TopologyByExample.Forcing.Model.Elements

/-!
# Absolute finite lists of promises

A finite list of promises avoiding a countable set can witness compatibility
with one stem and incompatibility with a whole family of other stems. Such a
list can be chosen in two models simultaneously when they share the stems and
a numbering of the excluded set, even if the original list is external to both.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {D a Z e E : ZFSet.{u}}

private theorem enumerate (hefin : Set.Finite {p | p ∈ E})
    (hsub : ∀ p ∈ E, ∃ n ∈ ZFSet.omega, ∃ x,
      ZFSet.IsFunc ZFSet.omega (zfNat 2) x ∧ x ∉ Z ∧ p = ZFSet.pair n x) :
    ∃ I ∈ ZFSet.omega, ∃ l, ZFSet.IsFunc I ZFSet.omega l ∧ ∃ x : ZFSet.{u} → ZFSet.{u},
      (∀ i ∈ I, ZFSet.IsFunc ZFSet.omega (zfNat 2) (x i) ∧ x i ∉ Z) ∧
      ∀ p, p ∈ E ↔ ∃ i ∈ I, p = ZFSet.pair (apply l i) (x i) := by
  obtain ⟨k, t, -, -, hf, hs⟩ := isFiniteIn_of_finite (Set.mem_univ E) hefin
  have h (i) (hi : i ∈ zfNat k) := hsub _ (apply_mem_codomain hf hi)
  choose! n hn x hx hz hp using h
  obtain ⟨l, hl, hv⟩ := vector hn
  refine ⟨_, zfNat_mem_omega k, l, hl, x, fun i hi ↦ ⟨hx i hi, hz i hi⟩, fun p ↦ ⟨?_, ?_⟩⟩
  · intro h
    obtain ⟨i, hi, ht⟩ := hs _ h
    refine ⟨i, hi, ?_⟩
    rw [hv i hi, ← hp i hi, apply_eq_of_mem (isFunction_of_isFunc hf) ht]
  · rintro ⟨i, hi, rfl⟩
    rw [hv i hi, ← hp i hi]
    exact apply_mem_codomain hf hi

private theorem pack {I l f : ZFSet.{u}} (hi : I ∈ ZFSet.omega) (hl : ZFSet.IsFunc I ZFSet.omega l)
    (hz : Z ∈ V) (hf : f ∈ V) (he : IsInjection Z ZFSet.omega e)
    (h : Along I l a D Z e f) :
    ∃ F ∈ sepB V (cantorRealsIn V \ Z),
      ∀ p, p ∈ F ↔ ∃ i ∈ I, p = ZFSet.pair (apply l i) (row f i) := by
  let u (i) := ZFSet.pair (apply l i) (row f i)
  have hu (i) (hi' : i ∈ I) : u i ∈ ZFSet.prod ZFSet.omega (cantorRealsIn V \ Z) :=
    ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hl hi',
      h.mem hi' hf (trans (trans omega_mem hi) hi') he⟩
  have hv := prod_mem omega_mem (sdiff_mem cantorRealsIn_mem hz)
  obtain ⟨F, -, hfin, hF⟩ := exists_isFiniteIn_of_finite ((finite_of_mem_omega hi).image u)
    (fun _ ⟨i, hi', he⟩ ↦ he ▸ trans hv (hu i hi'))
  refine ⟨F, (mem_finSubsetsIn_iff hv).mpr ⟨fun p hp ↦ ?_, hfin.finite⟩, fun p ↦ ?_⟩
  · obtain ⟨i, hi', rfl⟩ := (hF p).mp hp
    exact hu i hi'
  · exact (hF p).trans ⟨fun ⟨i, hi', he⟩ ↦ ⟨i, hi', he.symm⟩,
      fun ⟨i, hi', he⟩ ↦ ⟨i, hi', he.symm⟩⟩

/-- Two models with the same numbering of the excluded set can choose the same
finite list of promises. -/
theorem common (hD : D ⊆ sepA V) (hd : D ∈ V) (hd' : D ∈ W) (ha : a ∈ sepA V)
    (hz : Z ∈ V) (hz' : Z ∈ W) (he : e ∈ V) (he' : e ∈ W) (hinj : IsInjection Z ZFSet.omega e)
    (hefin : Set.Finite {p | p ∈ E})
    (hsub : ∀ p ∈ E, ∃ n ∈ ZFSet.omega, ∃ x,
      ZFSet.IsFunc ZFSet.omega (zfNat 2) x ∧ x ∉ Z ∧ p = ZFSet.pair n x)
    (haE : NoConflict a E) (hDE : ∀ d ∈ D, ¬ NoConflict d E) :
    ∃ F ∈ sepB V (cantorRealsIn V \ Z), F ∈ sepB W (cantorRealsIn W \ Z) ∧
      NoConflict a F ∧ ∀ d ∈ D, ¬ NoConflict d F := by
  obtain ⟨I, hi, l, hl, x, hx, hp⟩ := enumerate hefin hsub
  obtain ⟨f, hf, hf', h⟩ := exists_path hd hd' ha hz hz' he he' hinj hi hl hx hp haE hDE
  change Along I l a D Z e f at h
  obtain ⟨F, hF, hv⟩ := pack hi hl hz hf hinj h
  obtain ⟨F', hF', hw⟩ := pack hi hl hz' hf' hinj h
  have hEq : F = F' := ZFSet.ext fun p ↦ (hv p).trans (hw p).symm
  exact ⟨F, hF, hEq.symm ▸ hF', h.noConflict hv, h.blocked hv hl hD⟩

/-- A single model can reflect a finite list avoiding any of its countable sets. -/
theorem reflect (hD : D ⊆ sepA V) (hd : D ∈ V) (ha : a ∈ sepA V)
    (hz : Z ∈ V) (hZ : IsCountableIn V Z) (hefin : Set.Finite {p | p ∈ E})
    (hsub : ∀ p ∈ E, ∃ n ∈ ZFSet.omega, ∃ x,
      ZFSet.IsFunc ZFSet.omega (zfNat 2) x ∧ x ∉ Z ∧ p = ZFSet.pair n x)
    (haE : NoConflict a E) (hDE : ∀ d ∈ D, ¬ NoConflict d E) :
    ∃ F ∈ sepB V (cantorRealsIn V \ Z), NoConflict a F ∧ ∀ d ∈ D, ¬ NoConflict d F := by
  obtain ⟨e, he, hinj⟩ := hZ
  obtain ⟨F, hF, -, h⟩ := common hD hd hd ha hz hz he he hinj hefin hsub haE hDE
  exact ⟨F, hF, h⟩

end TopologyByExample.Forcing.FreeQSet
