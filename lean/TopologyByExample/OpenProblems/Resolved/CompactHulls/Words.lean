/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import Mathlib.Data.Finsupp.Basic
import Mathlib.Tactic

/-!
# Direct sums with bounded truncations

Each countable collection of words lies in one initial segment. The
total homomorphism still maps onto the whole group using words which
vanish on that initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactHulls

variable (G : Type) [CommGroup G]

/-- Words with coefficients in the given abelian group. -/
abbrev Word := Multiplicative (OmegaOne →₀ Additive G)

/-- Total of the coefficients. -/
def total : Word G →* G :=
  AddMonoidHom.toMultiplicative (Finsupp.liftAddHom (fun _ ↦ AddMonoidHom.id (Additive G)))

/-- Cut off after the given position. -/
def truncation (i : OmegaOne) : Word G →* Word G :=
  AddMonoidHom.toMultiplicative (Finsupp.filterAddHom (· ≤ i))

/-- A single letter. -/
def letter (i : OmegaOne) (g : G) : Word G :=
  Multiplicative.ofAdd (Finsupp.single i (Additive.ofMul g))

variable {G}

theorem total_letter (i : OmegaOne) (g : G) : total G (letter G i g) = g := by
  change (Finsupp.liftAddHom (fun _ : OmegaOne ↦ AddMonoidHom.id (Additive G)))
    (Finsupp.single i (Additive.ofMul g)) = Additive.ofMul g
  simp

theorem truncate_letter {i j : OmegaOne} (h : i < j) (g : G) :
    truncation G i (letter G j g) = 1 := by
  exact Finsupp.filter_single_of_neg (p := (· ≤ i)) h.not_ge

theorem large_truncation (x : Word G) : ∀ᶠ i in atTop, truncation G i x = x := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable x.toAdd.support.countable_toSet
  filter_upwards [eventually_ge_atTop b] with i hi
  change x.toAdd.filter (· ≤ i) = x.toAdd
  exact (Finsupp.filter_eq_self_iff _ _).mpr fun j hj ↦
    le_trans (hb (Finsupp.mem_support_iff.mpr hj)) hi

theorem truncate_mono {x : Word G} {i j : OmegaOne} (h : i ≤ j)
    (hx : truncation G i x = x) : truncation G j x = x := by
  change x.toAdd.filter (· ≤ i) = x.toAdd at hx
  change x.toAdd.filter (· ≤ j) = x.toAdd
  exact (Finsupp.filter_eq_self_iff _ _).mpr fun k hk ↦
    le_trans ((Finsupp.filter_eq_self_iff _ _).mp hx k hk) h
end TopologyByExample.OpenProblems.Resolved.CompactHulls
