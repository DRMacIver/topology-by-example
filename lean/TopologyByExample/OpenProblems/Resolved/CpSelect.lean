/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpSelectBad
import TopologyByExample.Theorems.CpInterpolation
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Topology.DiscreteSubset

/-!
# Discrete selection in pointwise function spaces with interval values

For Problem 36 on p. 101 of V. V. Tkachuk, *Cp-theory in 2022*, Questions
and Answers in General Topology 41 (2023).

A countable sequence of basic open sets mentions only countably many
coordinates. Suppose we can prescribe values on another countable set
disjoint from those coordinates in a way which admits no continuous
extension. Lift successively larger finite parts of that prescription into
the given open sets. Each continuous function disagrees with the prescription
at some point, so it has a neighbourhood missing the entire tail of the
chosen sequence. The range is therefore closed and discrete.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology Filter
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.CpSelect

variable {X : Type} [TopologicalSpace X] [T35Space X]

omit [T35Space X] in
private theorem support (U : Set (CpUnitInterval X)) (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ (F : Set X) (f : CpUnitInterval X), F.Finite ∧
      ∀ g : CpUnitInterval X, (∀ x ∈ F, g.val x = f.val x) → g ∈ U := by
  obtain ⟨f, hf⟩ := hn
  have hi : IsInducing (Subtype.val : CpUnitInterval X → X → unitInterval) := ⟨rfl⟩
  obtain ⟨V, hv, rfl⟩ := hi.isOpen_iff.mp ho
  obtain ⟨F, W, hw, hF⟩ := isOpen_pi_iff.mp hv f.val hf
  refine ⟨F, f, F.finite_toSet, fun g hg ↦ hF fun x hx ↦ ?_⟩
  rw [hg x hx]
  exact (hw x hx).2

omit [T35Space X] in
private theorem isolated (f : ℕ → CpUnitInterval X) (B : Set X) (z : X → unitInterval)
    (hz : ¬ ∃ g : CpUnitInterval X, ∀ x ∈ B, g.val x = z x)
    (he : ∀ x ∈ B, ∃ i, ∀ n ≥ i, (f n).val x = z x) :
    IsClosed (range f) ∧ IsDiscrete (range f) := by
  refine isClosed_and_discrete_iff.mpr fun g ↦ disjoint_principal_right.mpr ?_
  have h : ¬ ∀ x ∈ B, g.val x = z x := fun hg ↦ hz ⟨g, hg⟩
  push Not at h
  obtain ⟨x, hx, hne⟩ := h
  obtain ⟨i, hi⟩ := he x hx
  let V := {w : CpUnitInterval X | w.val x ≠ z x}
  have hv : IsOpen V :=
    (isClosed_eq ((continuous_apply x).comp continuous_subtypeVal) continuous_const).isOpen_compl
  let S := (f '' Iio i) \ {g}
  have hs : S.Finite := ((finite_Iio i).image f).subset sdiff_subset
  refine mem_nhdsWithin.mpr ⟨V ∩ Sᶜ, hv.inter hs.isClosed.isOpen_compl,
    ⟨hne, fun hg ↦ hg.2 rfl⟩, ?_⟩
  rintro _ ⟨⟨hw, hs'⟩, hne'⟩ ⟨n, rfl⟩
  rcases lt_or_ge n i with hlt | hge
  · exact hs' ⟨⟨n, hlt, rfl⟩, hne'⟩
  · exact hw (hi n hge)

/-- A sufficient condition for discrete selectivity, phrased in terms of the
failure of countable interpolation outside any prescribed countable set. -/
public theorem select_of_bad
    (h : ∀ C : Set X, C.Countable → ∃ B : Set X, B.Countable ∧ Disjoint B C ∧
      ∃ z : X → unitInterval, ¬ ∃ f : CpUnitInterval X, ∀ x ∈ B, f.val x = z x) :
    IsDiscretelySelective (CpUnitInterval X) := by
  classical
  intro U hu
  choose F f hf hm using fun n ↦ support _ (hu n).1 (hu n).2
  obtain ⟨B, hb, hd, z, hz⟩ := h _ (countable_iUnion fun n ↦ (hf n).countable)
  obtain ⟨k, hk⟩ := countable_iff_exists_injOn.mp hb
  let E (n : ℕ) := B ∩ k ⁻¹' Iic n
  have he (n : ℕ) : (E n).Finite :=
    Set.Finite.of_injOn (f := k) (fun _ hx ↦ hx.2) (hk.mono inter_subset_left) (finite_Iic n)
  have step (n : ℕ) : ∃ g ∈ U n, ∀ x ∈ E n, g.val x = z x := by
    let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, le_rfl, zero_le_one⟩)
    let v (x : X) := if x ∈ B then z x else (f n).val x
    obtain ⟨w, hw⟩ := PointwiseFunctionSpace.exists_interpolant ((hf n).union (he n)) v
    refine ⟨⟨w.toFun, w.toContinuousMap.continuous⟩, hm n _ (fun x hx ↦ ?_), fun x hx ↦ ?_⟩
    · have hn : x ∉ B := fun hxb ↦ Set.disjoint_left.mp hd hxb (mem_iUnion.mpr ⟨n, hx⟩)
      exact (hw x (.inl hx)).trans (ite_eq_right hn)
    · exact (hw x (.inr hx)).trans (ite_eq_left hx.1)
  choose g hg hzg using step
  exact ⟨g, hg, isolated g B z hz fun x hx ↦ ⟨k x, fun n hn ↦ hzg n x ⟨hx, hn⟩⟩⟩

/-- TBE-OP-3188. Lindelöfness of Cₚ(X) suffices for every uncountable domain. -/
public theorem op3188 : TkachukUncountableLindelofCpImpliesCpIDiscretelySelective := by
  intro X t hx hu hl
  exact select_of_bad (exists_bad hu)

end TopologyByExample.OpenProblems.Resolved.CpSelect
