/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Diagram.Separation
public import TopologyByExample.Forcing.Cichon.Families.Relation
public import TopologyByExample.Forcing.Cichon.InternalNull.Ideal
public import TopologyByExample.Forcing.Cichon.Localization.Equivalence
public import TopologyByExample.Forcing.Cichon.Localization.Grouped
public import TopologyByExample.Forcing.Cichon.Reflection.Transfer

/-!
# Null characteristics in generic extensions

Transfer all four Boolean computations to internal reals. Use an
internal surjection onto Cantor space to read the answers on arbitrary
sets and their families in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Filter

open Cichon BooleanRelation Thinning

/-- Exact values using the clopen codes. -/
structure NullMinima (N : Set ZFSet.{u}) (π : ZFSet.{u} → ZFSet.{u})
    (p : Targets.{u} 4) : Prop where
  /-- No single code bounds all members of the family. -/
  add : MinimumIn N (fun a b => ¬ SubNullIn N b a) (π (p.b 0).ord.toZFSet)
  /-- Every point lies in a section of a code in the family. -/
  cov : MinimumIn N (fun x c => NullTest c x) (π (p.b 1).ord.toZFSet)
  /-- No section contains all points of the set. -/
  non : MinimumIn N (fun c x => ¬ NullTest c x) (π (p.d 1).ord.toZFSet)
  /-- Every section is included in one represented in the family. -/
  cof : MinimumIn N (SubNullIn N) (π (p.d 0).ord.toZFSet)

/-- Exact values computed with internal subsets of Cantor space. -/
structure NullValues (N : Set ZFSet.{u}) [TransitiveModel N] (π : ZFSet.{u} → ZFSet.{u})
    (p : Targets.{u} 4) : Prop where
  /-- The membership relation has a graph in the model. -/
  internal : Internal N NullTest
  /-- Additivity. -/
  add : LeastSizeIn N (AdditiveIn N (NullIn N)) (π (p.b 0).ord.toZFSet)
  /-- Covering number. -/
  cov : LeastSizeIn N (CoveringIn (cantorRealsIn N) (NullIn N)) (π (p.b 1).ord.toZFSet)
  /-- Uniformity. -/
  non : LeastSizeIn N (NonIn (cantorRealsIn N) (NullIn N)) (π (p.d 1).ord.toZFSet)
  /-- Cofinality. -/
  cof : LeastSizeIn N (CofinalIn N (NullIn N)) (π (p.d 0).ord.toZFSet)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {π : ZFSet.{u} → ZFSet.{u}}
variable {p : Targets.{u} 4}

theorem NullMinima.sets (h : NullMinima N π p) (hi : Internal N NullTest) :
    NullValues N π p := by
  obtain ⟨_, hf⟩ := exists_cantorMap (N := N)
  have ht := hf.presentation hi
  exact ⟨hi, ht.add_iff.mp h.add, ht.cov_iff.mp h.cov,
    ht.non_iff.mp h.non, ht.cof_iff.mp h.cof⟩

theorem NullValues.codes (h : NullValues N π p) : NullMinima N π p := by
  obtain ⟨_, hf⟩ := exists_cantorMap (N := N)
  have ht := hf.presentation h.internal
  exact ⟨ht.add_iff.mpr h.add, ht.cov_iff.mpr h.cov,
    ht.non_iff.mpr h.non, ht.cof_iff.mpr h.cof⟩

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

theorem reflect_null_minima (h : Cichon.Forces B p) (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, NullMinima t.N t.s.π p := by
  have ha : Minimum (dual (@subNull B _)) (p.b 0) :=
    (h.left 0).transfer subNull_tukey_localization.dual localization_tukey_subNull.dual
  have hf : Minimum (@subNull B _) (p.d 0) :=
    (h.right 0).transfer localization_tukey_subNull subNull_tukey_localization
  have hv : Interprets (dual (@Preparation.rel B _ 1)) (fun _ x c => NullTest c x) :=
    Interprets.of_points (fun x c => Point.eventually_visits c x)
  filter_upwards [reflect_minimum ha hc (interprets_subNull hc).dual,
    reflect_minimum (h.left 1) hc hv, reflect_minimum (h.right 1) hc (interprets_rel 1),
    reflect_minimum hf hc (interprets_subNull hc)] with _ a v n f using ⟨a, v, n, f⟩

theorem reflect_null (h : Cichon.Forces B p) (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, NullValues t.N t.s.π p := by
  filter_upwards [reflect_null_minima h hc, interprets_nullSet.internal hc]
    with _ hm hi using hm.sets hi

end TopologyByExample.Forcing.Reflection
