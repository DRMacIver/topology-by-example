/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CosetRing
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.Algebra.Group.Basic

/-!
# Compact families of indicators

A subspace indicator is characterized by closed conditions on at most
three coordinates at a time. Thus sums of bounded length form compact
sets, and the coset ring is a countable union of closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

/-- Full indicators including the value at zero. -/
abbrev fullCode (L : Flat) := Conj5PolishCutSubgroup.indicator L

theorem fullCode_iff (L : Flat) (x : V) : fullCode L x = 1 ↔ x ∈ L := by
  classical
  simp [fullCode, Conj5PolishCutSubgroup.indicator]

theorem fullCode_range {f : V → Scalar} :
    f ∈ range fullCode ↔ f 0 = 1 ∧ ∀ x y, f x = 1 → f y = 1 → f (x + y) = 1 := by
  constructor
  · rintro ⟨L, rfl⟩
    simp only [fullCode_iff]
    exact ⟨L.zero_mem, fun _ _ ↦ L.add_mem⟩
  · rintro ⟨hz, ha⟩
    let L : Flat := {
      carrier := {x | f x = 1}
      zero_mem' := hz
      add_mem' := ha _ _
      smul_mem' := by
        intro c x hx
        rcases bit_cases c with rfl | rfl
        · rw [zero_smul]
          exact hz
        · rwa [one_smul] }
    refine ⟨L, funext fun x ↦ ?_⟩
    have he : fullCode L x = 1 ↔ f x = 1 := fullCode_iff L x
    rcases bit_cases (f x) with h | h
    · rcases bit_cases (fullCode L x) with g | g
      · exact g.trans h.symm
      · exact g.trans (he.mp g).symm
    · exact (he.mpr h).trans h.symm

theorem fullCode_closed : IsClosed (range fullCode) := by
  rw [← closure_subset_iff_isClosed]
  intro f hf
  apply fullCode_range.mpr
  constructor
  · have h : IsClosed {g : V → Scalar | g 0 = 1} :=
      isClosed_eq (continuous_apply _) continuous_const
    exact closure_minimal (fun _ hg ↦ (fullCode_range.mp hg).1) h hf
  · intro x y
    let U := {p : Scalar × Scalar × Scalar | p.1 = 1 → p.2.1 = 1 → p.2.2 = 1}
    let F := fun g : V → Scalar ↦ (g x, g y, g (x + y))
    have hc : Continuous F :=
      (continuous_apply _).prodMk ((continuous_apply _).prodMk (continuous_apply _))
    have h : IsClosed (F ⁻¹' U) := (isClosed_discrete _).preimage hc
    exact closure_minimal (fun _ hg ↦ (fullCode_range.mp hg).2 x y) h hf

theorem restriction_continuous : Continuous restriction :=
  continuous_pi fun i ↦ continuous_apply i.val

theorem code_compact : IsCompact (range code) := by
  have h := fullCode_closed.isCompact.image restriction_continuous
  rw [← range_comp] at h
  exact h

theorem pieces_compact (n : ℕ) : IsCompact (pieces n) := by
  induction n with
  | zero => exact isCompact_singleton
  | succ n ih =>
    have he : pieces (n + 1) =
        (fun p : Bits × Bits ↦ p.1 + p.2) '' (range code ×ˢ pieces n) := by
      ext f
      constructor
      · rintro ⟨L, g, hg, rfl⟩
        exact ⟨(code L, g), ⟨mem_range_self _, hg⟩, rfl⟩
      · rintro ⟨⟨_, g⟩, ⟨⟨L, rfl⟩, hg⟩, rfl⟩
        exact ⟨L, g, hg, rfl⟩
    rw [he]
    exact (code_compact.prod ih).image (continuous_fst.add continuous_snd)

theorem ring_eq_iUnion : (ring : Set Bits) = ⋃ n, pieces n :=
  Set.ext fun _ ↦ mem_ring_iff.trans mem_iUnion.symm

theorem ring_sigmaCompact : IsSigmaCompact (ring : Set Bits) := by
  rw [ring_eq_iUnion]
  exact isSigmaCompact_iUnion_of_isCompact _ pieces_compact

end TopologyByExample.ConnectedCuts.Boolean
