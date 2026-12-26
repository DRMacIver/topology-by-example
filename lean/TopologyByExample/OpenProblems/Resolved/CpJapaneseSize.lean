/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.CpJapaneseBase
import TopologyByExample.OpenProblems.Resolved.CpJapanese
import TopologyByExample.Theorems.CpInterpolation
import Mathlib.Data.List.Basic

/-!
# Counting the domain of a Japanese pointwise function space

For each x interpolate on the finite support S(x), taking value two at x
and zero everywhere else on that support. The finite test for this function
must include x itself. Separability of the domain bounds the number of
continuous functions by the continuum, which therefore bounds the union
of their finite tests.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpJapanese

private theorem size {X : Type} [TopologicalSpace X] [SeparableSpace X] : #(CpSpace X) ≤ 𝔠 := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense X
  have := hD.to_subtype
  have hi : Function.Injective (fun (f : CpSpace X) (x : D) ↦ f.val x) :=
    fun f g he ↦ Subtype.ext (Continuous.ext_on hd f.property g.property
      fun x hx ↦ congrFun he ⟨x, hx⟩)
  calc
    #(CpSpace X) ≤ #(D → ℝ) := mk_le_of_injective hi
    _ = 𝔠 ^ #D := by simp [Cardinal.mk_real]
    _ ≤ 𝔠 ^ ℵ₀ := power_le_power_left continuum_ne_zero mk_le_aleph0
    _ = 𝔠 := continuum_power_aleph0

/-- TBE-OP-3508. A Tychonoff domain with Japanese Cₚ has size at most continuum. -/
public theorem op3508 : QagtPartQ2.TkachukCpJapaneseBaseCardLeC := by
  classical
  intro X _ hX h
  have := separable h
  obtain ⟨S, hs⟩ := supports h id (fun _ ↦ 1) (fun _ ↦ zero_lt_one)
  choose F hF using hs
  have test (x : X) : ∃ f, x ∈ F f := by
    obtain ⟨g, hg, -⟩ := PointwiseFunctionSpace.exists_interpolant_on
      ((S x).finite_toSet.insert x) (fun y ↦ if y = x then (2 : ℝ) else 0) 0
      isOpen_univ (subset_univ _)
    let f : CpSpace X := ⟨g.toFun, g.toContinuousMap.continuous⟩
    have hx : f.val x = 2 := (hg x (mem_insert _ _)).trans (ite_eq_left rfl)
    obtain ⟨y, hy, hys, hne⟩ := hF f x (show 1 < f.val x by rw [hx]; exact one_lt_two)
    have he : y = x := by
      by_contra hn
      exact hne ((hg y (.inr hys)).trans (ite_eq_right hn))
    exact ⟨f, he ▸ hy⟩
  choose g hg using test
  have hi : Function.Injective (fun x : X ↦ (g x, (F (g x)).toList.idxOf x)) := by
    intro x y hxy
    obtain ⟨he, hn⟩ := Prod.mk.inj hxy
    rw [← he] at hn
    exact (List.idxOf_inj (l := (F (g x)).toList) (Finset.mem_toList.mpr (hg x))).mp hn
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_nat]
  exact (mul_le_mul' (size (X := X)) aleph0_le_continuum).trans_eq continuum_mul_self

end TopologyByExample.OpenProblems.Resolved.CpJapanese
