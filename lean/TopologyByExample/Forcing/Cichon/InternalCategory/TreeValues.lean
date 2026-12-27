/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Collapse.Aleph
public import TopologyByExample.Forcing.Cichon.Families.Aleph
public import TopologyByExample.Forcing.Cichon.Families.Change
public import TopologyByExample.Forcing.Cichon.InternalCategory.Laws
public import TopologyByExample.Forcing.Cichon.InternalCategory.TreeNon

/-!
# Exact Cantor tree values in the collapsed generic extension

The least sizes of a cover by tree bodies and a subset escaping every
countable tree cover agree with the Baire-space values. At the first
uncountable cardinal these are the original internal predicates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open Filter Cardinal Cantor

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s : Hull.{u}} {p : Thinning.Targets.{u} 4}

theorem MeagreValues.treeCover (h : MeagreValues N s.π p) (hc : Cantor.Charts N) :
    LeastSizeIn N (TreeCover N) (s.size (p.d 3)) :=
  h.cov.change (s.omega_below ((p.uncountable 3).trans_le (p.le 3))) fun _ hK =>
    hc.covering h.internal hK

theorem MeagreValues.treeNon (h : MeagreValues N s.π p) (hc : Cantor.Charts N) :
    LeastSizeIn N (TreeNon N) (s.size (p.b 3)) :=
  h.non.change (s.omega_below (p.uncountable 3)) fun _ hK _ _ => hc.uniformity h.laws hK

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

theorem reflect_tree_values (h : Cichon.Forces B p) (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, LeastSizeIn t.N (TreeCover t.N) (t.s.size (p.d 3)) ∧
      LeastSizeIn t.N (TreeNon t.N) (t.s.size (p.b 3)) := by
  filter_upwards [reflect_meagre h hc, eventually_charts B] with _ hm ht using
    ⟨hm.treeCover ht, hm.treeNon ht⟩

theorem eventually_size_aleph1_iff (B : Type u) [CompleteBooleanAlgebra B] [Nontrivial B]
    (κ : Cardinal.{u}) : ∀ᶠ t in frames B, t.s.size κ = aleph1In t.N ↔ κ = ℵ₁ := by
  filter_upwards [eventually_frame eventually_aleph,
    eventually_frame (eventually_mem κ.ord.toZFSet)]
    with t ha hk
  have hm := (ha 1).1
  have he := (ha 1).2.2 _ t.ccc _ t.generic
  rw [Nat.cast_one] at hm he
  change t.s.size ℵ₁ = aleph1In t.N at he
  rw [← he, t.s.size_eq_iff hk hm]

theorem reflect_meagre_trees (h : Cichon.Forces B p) (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, (MeagreCoveringEqAleph1In t.N ↔ p.d 3 = ℵ₁) ∧
      (MeagreUniformityEqAleph1In t.N ↔ p.b 3 = ℵ₁) := by
  filter_upwards [reflect_tree_values h hc, eventually_size_aleph1_iff B (p.d 3),
    eventually_size_aleph1_iff B (p.b 3)] with t hv hd hb
  have hω := t.s.omega_below ((p.uncountable 3).trans_le (p.le 3))
  exact ⟨(hv.1.aleph1_iff hω).symm.trans hd,
    (hv.2.aleph1_iff (t.s.omega_below (p.uncountable 3))).symm.trans hb⟩

end TopologyByExample.Forcing.Reflection
