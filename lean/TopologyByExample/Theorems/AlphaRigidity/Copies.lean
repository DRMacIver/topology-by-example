/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Fibres
public import TopologyByExample.Spaces.PsiProfiles
public import TopologyByExample.Theorems.AlphaPsi
import TopologyByExample.Spaces.PsiExamples
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Finite copies of isolated points in a Ψ-space

Pull back all traces by a finite-to-one surjection of the ground sets.
The projection extends to the compactifications, without changing any
tip or the point at infinity. It is a closed continuous surjection with
finite fibres. It therefore leaves four of the five α-properties unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

open PsiPartitions PsiSpace

/-- Each isolated point is replaced by a positive finite number of copies,
with the projection recording the original point. -/
structure Copies where
  /-- The projection on the ground set. -/
  base : ℕ → ℕ
  /-- Each original point still has a representative. -/
  surj : Surjective base
  /-- Every fibre is finite. -/
  finite : ∀ n, (base ⁻¹' {n}).Finite

namespace Copies

variable {I : Type} (q : Copies) (A : Data I)

/-- Use the full inverse image of each trace. -/
def expand : Data I where
  trace i := q.base ⁻¹' A.trace i
  infinite i := (A.infinite i).preimage (by rw [q.surj.range_eq]; exact subset_univ _)
  finite _ _ h := Fibres.finite_preimage q.finite (A.finite h)

/-- The projection on the punctured spaces. -/
def puncture : (q.expand A).Space → A.Space
  | nat n => A.pt (q.base n)
  | point a => A.tip a.property.choose

/-- The projection acts by the identity on the indices of the tips. -/
theorem puncture_tip (i : I) :
    q.puncture A ((q.expand A).tip i) = A.tip i := by
  let a : range (q.expand A).trace := ⟨_, mem_range_self i⟩
  exact congrArg A.tip ((q.expand A).injective a.property.choose_spec)

/-- Extend the projection to infinity. -/
def projection := OnePoint.map (q.puncture A)

/-- The extended projection is onto. -/
theorem surjective : Surjective (q.projection A) := by
  intro y
  cases y using OnePoint.rec with
  | infty => exact ⟨∞, rfl⟩
  | coe y =>
    rcases A.cases_space y with ⟨n, rfl⟩ | ⟨i, rfl⟩
    · obtain ⟨m, rfl⟩ := q.surj n
      exact ⟨↑((q.expand A).pt m), rfl⟩
    exact ⟨↑((q.expand A).tip i), congrArg OnePoint.some (q.puncture_tip A i)⟩

/-- Pulling back a neighbourhood only multiplies its finite exceptions
by finite amounts. -/
theorem continuous_puncture : Continuous (q.puncture A) := by
  refine continuous_def.mpr fun U hu ↦ (q.expand A).isOpen_iff.mpr fun i hi ↦ ?_
  rw [mem_preimage, puncture_tip] at hi
  exact Fibres.finite_preimage q.finite (A.isOpen_iff.mp hu i hi)

/-- The image of a closed set can meet an omitted trace only in
images of the finitely many exceptions on the expanded trace. -/
theorem closed_puncture : IsClosedMap (q.puncture A) := by
  intro F hF
  apply isOpen_compl_iff.mp
  apply A.isOpen_iff.mpr
  intro i hi
  have hi' : (q.expand A).tip i ∈ Fᶜ :=
    fun h ↦ hi ⟨_, h, q.puncture_tip A i⟩
  refine (((q.expand A).isOpen_iff.mp hF.isOpen_compl i hi').image q.base).subset ?_
  rintro n ⟨hn, h⟩
  obtain ⟨z, hz, he⟩ := not_not.mp h
  rcases (q.expand A).cases_space z with ⟨m, rfl⟩ | ⟨j, rfl⟩
  · obtain rfl : q.base m = n := nat.inj he
    exact ⟨m, ⟨hn, not_not.mpr hz⟩, rfl⟩
  rw [puncture_tip] at he
  contradiction

/-- Read the ground index, using a specified default at the tips and infinity. -/
def index (A : Data I) (d : ℕ) (z : OnePoint A.Space) : ℕ :=
  z.elim d fun
    | nat n => n
    | point _ => d

/-- Projecting commutes with reading a ground index. -/
theorem index_projection (z : OnePoint (q.expand A).Space) :
    q.base (index (q.expand A) 0 z) = index A (q.base 0) (q.projection A z) := by
  cases z using OnePoint.rec with
  | infty => rfl
  | coe z => cases z <;> rfl

/-- Points with the same projection are distinguished by their indices. -/
theorem distinguish {u v : OnePoint (q.expand A).Space}
    (he : q.projection A u = q.projection A v)
    (hi : index (q.expand A) 0 u = index (q.expand A) 0 v) : u = v := by
  cases u using OnePoint.rec <;> cases v using OnePoint.rec
  · rfl
  · contradiction
  · contradiction
  rename_i u v
  have hp : q.puncture A u = q.puncture A v := coe_injective he
  rcases (q.expand A).cases_space u with ⟨m, rfl⟩ | ⟨i, rfl⟩ <;>
    rcases (q.expand A).cases_space v with ⟨n, rfl⟩ | ⟨j, rfl⟩
  · obtain rfl : m = n := hi
    rfl
  · rw [puncture_tip] at hp
    contradiction
  · rw [puncture_tip] at hp
    contradiction
  rw [puncture_tip, puncture_tip] at hp
  exact congrArg OnePoint.some (congrArg (q.expand A).tip (A.injective_tip hp))

/-- Every fibre over the compactification embeds into a ground fibre. -/
def fibre (y : OnePoint A.Space) :
    (q.projection A ⁻¹' {y}) ↪ (q.base ⁻¹' {index A (q.base 0) y}) where
  toFun z := ⟨index (q.expand A) 0 z.val, (q.index_projection A z.val).trans
    (congrArg (index A (q.base 0)) z.property)⟩
  inj' u v he := Subtype.ext (q.distinguish A ((show q.projection A u.val = y from
    u.property).trans (Eq.symm v.property)) (congrArg Subtype.val he))

/-- The extended projection has finite fibres. -/
theorem finite_projection (y : OnePoint A.Space) : (q.projection A ⁻¹' {y}).Finite := by
  have : Finite (q.base ⁻¹' {index A (q.base 0) y}) := q.finite _
  exact Finite.of_injective (q.fibre A y) (q.fibre A y).injective

/-- Being closed with finite fibres makes the projection on the
punctured spaces proper, so the extension is continuous. -/
theorem continuous : Continuous (q.projection A) := by
  have : T2Space A.Space := A.t2Space
  have : T2Space (q.expand A).Space := (q.expand A).t2Space
  have hp : IsProperMap (q.puncture A) := by
    refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr
      ⟨q.continuous_puncture A, q.closed_puncture A, fun y ↦ ?_⟩
    have h := (q.finite_projection A ↑y).preimage (f := OnePoint.some) coe_injective.injOn
    exact (h.subset fun z hz ↦ congrArg OnePoint.some (show q.puncture A z = y from hz)).isCompact
  apply OnePoint.continuous_map (q.continuous_puncture A)
  rw [coclosedCompact_eq_cocompact, coclosedCompact_eq_cocompact]
  exact hasBasis_cocompact.tendsto_right_iff.mpr fun _ hK ↦
    (hp.isCompact_preimage hK).compl_mem_cocompact

/-- The projection of compactifications is closed. -/
theorem closed : IsClosedMap (q.projection A) := by
  have : T2Space A.Space := A.t2Space
  have : PrespectralSpace A.Space := A.compactOpenBasis
  exact (q.continuous A).isClosedMap

/-- All five properties descend from any choice of finite multiplicities. -/
theorem descend {k : Kind} (h : Space k (OnePoint (q.expand A).Space)) :
    Space k (OnePoint A.Space) := by
  have : T2Space (q.expand A).Space := (q.expand A).t2Space
  have : PrespectralSpace (q.expand A).Space := (q.expand A).compactOpenBasis
  exact of_finite_to_one (q.continuous A) (q.closed A) (q.surjective A) (q.finite_projection A) h

/-- The other four α-properties are invariant under arbitrary positive
finite multiplicities. -/
theorem unchanged {k : Kind} (hk : k ≠ .half) :
    Space k (OnePoint (q.expand A).Space) ↔ Space k (OnePoint A.Space) := by
  have : T2Space (q.expand A).Space := (q.expand A).t2Space
  have : PrespectralSpace (q.expand A).Space := (q.expand A).compactOpenBasis
  exact finite_to_one_iff hk (q.continuous A) (q.closed A) (q.surjective A) (q.finite_projection A)

/-- With a uniform bound on multiplicities this includes α₁.₅. -/
theorem bounded {k : Kind} {m : ℕ} (h : ∀ n, Nonempty ((q.base ⁻¹' {n}) ↪ Fin m)) :
    Space k (OnePoint (q.expand A).Space) ↔ Space k (OnePoint A.Space) := by
  have : T2Space (q.expand A).Space := (q.expand A).t2Space
  have : PrespectralSpace (q.expand A).Space := (q.expand A).compactOpenBasis
  exact bounded_fibres_iff (q.continuous A) (q.closed A) (q.surjective A)
    (fun y ↦ ⟨(q.fibre A y).trans (h _).some⟩)

end Copies

end TopologyByExample.Alpha
