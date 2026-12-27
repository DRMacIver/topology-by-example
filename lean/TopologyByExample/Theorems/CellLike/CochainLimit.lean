/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Relative
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Detecting cohomology in an ultrafilter of subcomplexes

If each simplex eventually occurs in a family of subcomplexes,
then a cochain which is exact on every member is globally exact.
Extend each primitive arbitrarily, and take the pointwise limit
along the ultrafilter. Every coboundary equation involves only
finitely many coordinates.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Filter

variable {I V : Type} {X : SSet.{0}}

theorem finite_limit [Finite V] (L : Ultrafilter I) (a : I → V) :
    ∃ v, ∀ᶠ i in L, a i = v := by
  apply (Ultrafilter.eventually_exists_iff (f := L) (P := fun v i ↦ a i = v)).mp
  exact Eventually.of_forall fun i ↦ ⟨_, rfl⟩

theorem limit_primitive (L : Ultrafilter I) (a : Co X) (c : I → Co X)
    (hc : ∀ x, ∀ᶠ i in L, a x = d (c i) x) : ∃ b, a = d b := by
  choose b hb using fun x ↦ finite_limit L (fun i ↦ c i x)
  refine ⟨b, ?_⟩
  funext z
  obtain ⟨n, x, rfl⟩ := z.mk_surjective
  cases n with
  | zero =>
    obtain ⟨i, hi⟩ := (hc (.mk x)).exists
    exact hi
  | succ n =>
    have hf : ∀ᶠ i in L, ∀ j, c i (.mk (X.δ j x)) = b (.mk (X.δ j x)) :=
      eventually_all.mpr fun j ↦ hb _
    obtain ⟨i, hi, he⟩ := ((hc (.mk x)).and hf).exists
    rw [hi, d_mk, d_mk]
    exact Finset.sum_congr rfl (fun j _ ↦ he j)

/-- Every simplex is covered by the given inclusions for almost every index. -/
structure Captures (L : Ultrafilter I) (E : I → SSet.{0}) (e : ∀ i, E i ⟶ X) : Prop where
  mono : ∀ i, Mono (e i)
  cover : ∀ {n : SimplexCategoryᵒᵖ} (x : X.obj n), ∀ᶠ i in L, ∃ y, (e i).app n y = x

namespace Captures

variable {L : Ultrafilter I} {E : I → SSet.{0}} {e : ∀ i, E i ⟶ X} (D : Captures L E e)

include D

theorem exact_cochain (a : Co X) (h : ∀ i, ∃ b, pull (e i) a = d b) : ∃ b, a = d b := by
  choose b hb using h
  apply limit_primitive L a (fun i ↦ extZero (e i) (b i))
  intro z
  obtain ⟨n, x, rfl⟩ := z.mk_surjective
  filter_upwards [D.cover x] with i hi
  obtain ⟨y, rfl⟩ := hi
  let := D.mono i
  change pull (e i) a (.mk y) = pull (e i) (d (extZero (e i) (b i))) (.mk y)
  rw [hb, ← d_pull, pull_extZero]

theorem detect {x : H X} (h : ∀ i, act (e i) x = 0) : x = 0 := by
  rw [← x.cl_val_eq, cl_eq_zero_iff x.d_val]
  apply D.exact_cochain
  intro i
  apply (cl_eq_zero_iff (by rw [d_pull, x.d_val, map_zero])).mp
  exact h i

end Captures

end TopologyByExample.CellLike
