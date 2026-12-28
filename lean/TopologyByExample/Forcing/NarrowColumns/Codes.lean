/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.NarrowColumns.Pseudo
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Coding simultaneous tests by subsets of the first uncountable ordinal

Only the choice of a dense refinement of a pseudointersection must reflect
to the intermediate extension. The filter itself may be missing there.
For each coded family of reals we take a pseudointersection of the rows
belonging to the filter. This is a definable relation in the final extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel

variable {N W : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel W]
  {F K j x D : ZFSet.{u}}

/-- The real in row `α` of `x` for the pairing function `j`. -/
@[expose] def Row (j x α E : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, n ∈ E ↔ ∃ i ∈ x, ZFSet.pair (ZFSet.pair α n) i ∈ j

/-- Every small family can be included among the rows of a single code. -/
theorem exists_rows (hj : j ∈ N)
    (hp : IsInjection (ZFSet.prod (aleph1In N) (aleph1In N)) (aleph1In N) j)
    (hD : D ∈ N) (hc : HasInjectionIn N D (aleph1In N)) :
    ∃ x ∈ N, x ⊆ aleph1In N ∧ ∀ E ∈ D, ∃ α ∈ aleph1In N, Row j x α E := by
  have h1 := aleph1In_mem (M := N)
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨f, hf, hfi⟩ := hc
  let X (i : ZFSet.{u}) := ∃ E ∈ D, ∃ α ∈ aleph1In N, ZFSet.pair E α ∈ f ∧
    ∃ n ∈ ZFSet.omega, n ∈ E ∧ ZFSet.pair (ZFSet.pair α n) i ∈ j
  refine ⟨ZFSet.sep X (aleph1In N), sep_mem_of_definable (by unfold X; zfdef) h1,
    ZFSet.sep_subset, fun E hE ↦ ?_⟩
  obtain ⟨α, hEα, -⟩ := hfi.1.2 E hE
  have hα := (ZFSet.pair_mem_prod.mp (hfi.1.1 hEα)).2
  refine ⟨α, hα, fun n hn ↦ ?_⟩
  have han := ZFSet.pair_mem_prod.mpr ⟨hα, omega_subset_alephNatIn (M := N) 1 hn⟩
  constructor
  · intro hnE
    obtain ⟨i, hi, -⟩ := hp.1.2 _ han
    exact ⟨i, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hp.1.1 hi)).2,
      E, hE, α, hα, hEα, n, hn, hnE, hi⟩, hi⟩
  · rintro ⟨i, hi, haj⟩
    obtain ⟨hi1, E', hE', β, hβ, hE'β, m, hm, hmE', hbj⟩ := ZFSet.mem_sep.mp hi
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hp.2 _ han _
      (ZFSet.pair_mem_prod.mpr ⟨hβ, omega_subset_alephNatIn (M := N) 1 hm⟩) i hi1 haj hbj)
    rwa [hfi.2 E hE E' hE' _ hα hEα hE'β]

/-- The dense refinement chosen for a code in the final model. -/
@[expose] def Refines (κ F K j x T : ZFSet.{u}) : Prop :=
  T ∈ K ∧ IsInfiniteSubOmega T ∧
    ∀ E ∈ F, (∃ α ∈ κ, Row j x α E) → AlmostSubset T E

theorem definable_refines (hF : F ∈ W) (hK : K ∈ W) (hj : j ∈ W) :
    Definable2 W (Refines (aleph1In W) F K j) := by
  have h1 := aleph1In_mem (M := W)
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  unfold Refines Row IsInfiniteSubOmega AlmostSubset
  zfdef

/-- Use the large tower number only in the final model. -/
theorem exists_refines (hF : F ∈ W) (hf : FreeFilterIn W F) (hd : DenseFamilyIn W K)
    (ht : ¬ TowerNumberEqAleph1In W) (hj : j ∈ W) (hx : x ∈ W) :
    ∃ T, Refines (aleph1In W) F K j x T := by
  have h1 := aleph1In_mem (M := W)
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  let D := ZFSet.sep (fun E ↦ ∃ α ∈ aleph1In W, Row j x α E) F
  have hD : D ∈ W := sep_mem_of_definable (by unfold Row; zfdef) hF
  have hc : HasInjectionIn W D (aleph1In W) := by
    refine hasInjectionIn_of_selector hD h1 (P := fun E α ↦ Row j x α E)
      (by unfold Row; zfdef) (fun E hE ↦ (ZFSet.mem_sep.mp hE).2) ?_
    intro E hE E' hE' α _ h h'
    ext n
    exact ⟨fun hn ↦ (h' n (hf.sub (ZFSet.mem_sep.mp hE).1 hn)).mpr
      ((h n (hf.sub (ZFSet.mem_sep.mp hE).1 hn)).mp hn), fun hn ↦
      (h n (hf.sub (ZFSet.mem_sep.mp hE').1 hn)).mpr
        ((h' n (hf.sub (ZFSet.mem_sep.mp hE').1 hn)).mp hn)⟩
  obtain ⟨S, hS, hSi, hSD⟩ :=
    hf.exists_pseudointersection_aleph1 hF ht hD ZFSet.sep_subset hc
  obtain ⟨T, hT, hTS, hTi⟩ := hd S hS hSi
  refine ⟨T, hT, hTi, fun E hE he ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := hSD E (ZFSet.mem_sep.mpr ⟨hE, he⟩)
  exact ⟨m, hm, fun n hn ↦ h n (hTS hn)⟩

end TopologyByExample.Forcing.SplittingColumns

assert_standard_axioms TopologyByExample.Forcing.SplittingColumns.exists_refines
