/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopf
import Mathlib.Tactic.TypeStar

/-!
# Local primitives for functionals on singular homology

On a subset whose inclusion is nullhomotopic, an arbitrary
functional on homology vanishing on the class of a point becomes
a coboundary. This also holds on the direct sum over all degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf.Split

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Inclusion into the ambient space. -/
abbrev baseMap (A : Set X) : C(A, X) := ⟨Subtype.val, continuous_subtypeVal⟩

/-- A linear map carrying each singular simplex in a subset to its
restriction of codomain. Simplices leaving the subset are sent to zero. -/
def restrictChain (A : Set X) : V (SX X) →ₗ[𝕜] V (SX A) := by
  classical
  exact extend fun i ↦ if h : Set.range i.2 ⊆ A then e ⟨i.1,
    ⟨fun y ↦ ⟨i.2 y, h (Set.mem_range_self y)⟩, i.2.continuous.subtype_mk _⟩⟩ else 0

theorem restrictChain_left (A : Set X) (x : V (SX A)) :
    restrictChain A ((singMap (baseMap A)).app x) = x := by
  induction x using lin with
  | zero => simp
  | add _ _ h k => simp [h, k]
  | smul r _ h => simp [h]
  | basis p =>
    obtain ⟨n, q⟩ := p
    have h : Set.range ((baseMap A).comp q) ⊆ A := by
      rintro _ ⟨y, rfl⟩
      exact (q y).property
    rw [singMap_e, restrictChain, extend_e, dite_eq_left h]
    rfl

/-- Every chain supported on simplices in a subset comes from the subset. -/
theorem restrictChain_right (A : Set X) (x : V (SX X))
    (h : ∀ i ∈ x.support, Set.range i.2 ⊆ A) :
    (singMap (baseMap A)).app (restrictChain A x) = x := by
  have he : x = ∑ a ∈ x.support, x a • e a := by
    simp only [e, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [← Finsupp.sum, Finsupp.sum_single]
  rw [he, map_sum, map_sum]
  apply Finset.sum_congr rfl
  intro i hi
  rw [map_smul, map_smul, restrictChain, extend_e, dite_eq_left (h i hi), singMap_e]
  rfl

private theorem null_positive {f : C(Y, X)} (hf : f.Nullhomotopic) (n : ℕ)
    (z : ConcreteChain 𝕜 Y (n + 1)) (hz : concreteBoundary 𝕜 Y n z = 0) :
    concreteMapChain 𝕜 f (n + 1) z ∈ LinearMap.range (concreteBoundary 𝕜 X (n + 1)) := by
  let a : Splitting.Z Y (n + 1) := ⟨z, (Splitting.cycle Y n _).mpr hz⟩
  obtain ⟨b, hb, hc⟩ := Splitting.map_cycle Y f (n + 1) a
  change concreteMapChain 𝕜 f (n + 1) a.val ∈ _
  rw [← hb, ← Splitting.boundary, hc]
  obtain ⟨x, h⟩ := hf
  let p : C(Y, PUnit.{u + 1}) := .const _ .unit
  let q : C(PUnit.{u + 1}, X) := .const _ x
  have : Subsingleton (SingularHomology 𝕜 (PUnit.{u + 1}) (n + 1)) :=
    contractible_singularHomology_subsingleton 𝕜 (Nat.succ_pos _)
  rw [singularHomologyMap_congr_homotopic 𝕜 h, show ContinuousMap.const Y x = q.comp p from rfl,
    singularHomologyMap_comp, ModuleCat.comp_apply, Subsingleton.elim
      (singularHomologyMap 𝕜 p (n + 1) (Splitting.q Y (n + 1) a)) 0, map_zero]

variable [HSpace X] [PathConnectedSpace X] (s : Split X)

/-- A homology functional vanishing at the unit kills every cycle
mapped from a space by a nullhomotopic map. -/
private theorem null_projection (u : V (SX X) →ₗ[𝕜] 𝕜) (hu : u s.U = 0)
    {f : C(Y, X)} (hf : f.Nullhomotopic) (t : Split Y) (z : V (SX Y)) :
    u (s.P ((singMap f).app (t.P z))) = 0 := by
  induction z using lin with
  | zero => simp
  | add _ _ h k => simp [h, k]
  | smul r _ h => simp [h]
  | basis i =>
    rcases i with ⟨_ | n, v⟩
    · have h (w : V (SX X)) (hw : w ∈ G (sing X).g 0) : u (s.P w) = 0 :=
        glin hw (by simp) (fun _ _ ha hb ↦ by simp [ha, hb])
          (fun _ _ ha ↦ by simp [ha]) (fun i hi ↦ by rw [s.vertex_eq i hi, hu])
      exact h _ ((singMap f).g (t.P_mem (e_mem (sing Y).g ⟨0, v⟩)))
    rw [← incl_e, t.P_incl, singMap_incl]
    obtain ⟨b, hb⟩ := null_positive hf n _ (t.di n (t.p (n + 1) (e v)))
    rw [← hb, s.P_incl, s.pd, map_zero, map_zero, map_zero]

/-- On a subset whose inclusion is nullhomotopic, a functional vanishing
on the unit is a coboundary. -/
theorem exists_local_primitive (u : V (SX X) →ₗ[𝕜] 𝕜) (hu : u s.U = 0)
    {A : Set X} (ha : (baseMap A).Nullhomotopic) :
    ∃ ψ : V (SX X) →ₗ[𝕜] 𝕜, ∀ c, u (s.P ((singMap (baseMap A)).app c)) =
      ψ ((singMap (baseMap A)).app ((sing A).d c)) := by
  obtain ⟨t⟩ := exists_split A
  let f := singMap (baseMap A)
  refine ⟨(u.comp s.P).comp (f.app.comp (t.H.comp (restrictChain A))), fun c ↦ ?_⟩
  simp only [LinearMap.comp_apply]
  rw [restrictChain_left]
  have h := congrArg (fun x ↦ u (s.P (f.app x))) (t.identity_h c)
  have hn : u (s.P (f.app (t.P c))) = 0 := s.null_projection u hu ha t c
  simp only [map_add, map_sub, ← f.d, s.kills, zero_add, hn, sub_zero] at h
  exact h.symm

end TopologyByExample.CWComplexes.Hopf.Split
