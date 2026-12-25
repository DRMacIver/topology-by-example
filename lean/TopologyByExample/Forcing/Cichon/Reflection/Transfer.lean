/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Witnesses
public import TopologyByExample.Forcing.Cichon.Reflection.Quantification
public import TopologyByExample.Forcing.Cichon.Reflection.Tests
public import TopologyByExample.Forcing.Cichon.Families.Reverse

/-!
# Exact internal cardinal characteristics

Read a Boolean-valued covering problem in every generic extension of a
sufficiently closed elementary hull. Every real of the extension is read
from a visible name, and an entire shorter sequence there can be read
from one visible parameter. These facts turn the Boolean estimates into
the two inequalities inside a countable transitive model of set theory.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Filter Preparation BooleanRelation Cichon Point

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]
variable {R : RealName B → RealName B → B} {κ : Cardinal.{u}}
variable {r : Set ZFSet.{u} → (ℕ → ℕ) → (ℕ → ℕ) → Prop}

/-- Reflect the two inequalities to internal families, preserving the initial ordinal
as a cardinal of the extension. -/
theorem reflect_minimum (h : Minimum R κ) (hc : BooleanCCC B) (hr : Interprets R r) :
    ∀ᶠ t in frames B, MinimumIn t.N (r t.N) (t.s.π κ.ord.toZFSet) := by
  filter_upwards [eventually_frame (eventually_cardinal κ), eventually_inside hc,
    visible_cover h hc hr, eventually_reverse hc, visible_escape h hc hr (decode B)]
    with t hk hi hcov hrev hesc
  refine ⟨t.collapse_mem hk.1, ccc_preserves_cardinals t.s.model t.P t.ccc t.generic
    (t.s.mem_model hk.1) hk.2, ?_, ?_⟩
  · obtain ⟨T, hT, hread⟩ := hcov
    refine ⟨T, hT, fun x hx => ?_⟩
    obtain ⟨y, hy, rfl⟩ := (hi x).mp hx
    exact hread y hy
  · rintro α hα ⟨T, hT, hread⟩
    obtain ⟨I, hs, hI, rfl⟩ := t.s.mem.mp hα
    obtain ⟨A, ha, hf⟩ := hrev I hs T hT
    obtain ⟨x, hx, hmiss⟩ := hesc A ha I hI hs
    obtain ⟨j, hj, y, hy, hxy⟩ := hread x hx
    obtain ⟨i, his, hi, rfl⟩ := t.s.mem.mp hj
    rw [hy.unique (hf i hi his)] at hxy
    exact hmiss i hi his hxy

/-- An interpreted predicate can be compared by inclusion of its sections.
The comparison quantifies over all internal reals in the extension. -/
theorem Interprets.inclusion (h : Interprets R r) (hc : BooleanCCC B) :
    Interprets (fun x z => ⨅ y, R x y ⇨ R z y)
      (fun N x z => ∀ y, Inside N y → r N x y → r N z y) := by
  filter_upwards [h, eventually_inclusion hc R, eventually_inside hc]
    with t hr hi hn x z hx hz
  refine (hi x z hx hz).trans ⟨?_, ?_⟩
  · intro h y hy
    obtain ⟨u, hu, rfl⟩ := (hn y).mp hy
    exact fun hxu => (hr z u hz hu).mp (h u hu ((hr x u hx hu).mpr hxu))
  · intro h y hy hxy
    exact (hr z y hz hy).mpr (h _ ((hn _).mpr ⟨y, hy, rfl⟩) ((hr x y hx hy).mp hxy))

/-- Inclusion of the sets coded by two sequences of small clopens, tested on
all Cantor points coded by internal reals. -/
def SubNullIn (N : Set ZFSet.{u}) (x z : ℕ → ℕ) : Prop :=
  ∀ y, Inside N y → Visits x (bits y) → Visits z (bits y)

theorem interprets_subNull (hc : BooleanCCC B) : Interprets (@subNull B _) SubNullIn :=
  interprets_nullSet.inclusion hc

/-- Eliminate frames and points from a theorem about extensions. The result
applies to every generic for an actual ccc poset in the collapsed model. -/
theorem reflect_generic (hc : BooleanCCC B) {F : Hull.{u} → Set ZFSet.{u} → Prop}
    (h : ∀ᶠ t in frames B, F t.s t.N) :
    ∀ᶠ s in hulls, ∃ P, Restriction s (BooleanForcing.poset B) P ∧
      HasCCC s.model.carrier P ∧
        ∀ G, ∀ hg : IsGeneric P G, F s (s.model.extend P hg).carrier := by
  filter_upwards [eventually_restrict _ (BooleanForcing.hasCCC hc),
    eventually_all_generics h] with s hp hf
  obtain ⟨P, hr, hccc⟩ := hp
  refine ⟨P, hr, hccc, fun G hg => ?_⟩
  obtain ⟨_, _, he⟩ := hf P hr hccc G hg
  exact he

/-- Any interpretable minimum computed by a ccc Boolean algebra occurs
as a cardinal of a countable transitive ground and is the same minimum
in all extensions by its reflected poset. -/
theorem reflect_minimum_forcing (h : Minimum R κ) (hc : BooleanCCC B)
    (hr : Interprets R r) :
    ∀ᶠ s in hulls, κ.ord.toZFSet ∈ s.carrier ∧
      IsCardinalIn s.model.carrier (s.π κ.ord.toZFSet) ∧
      ∃ P, Restriction s (BooleanForcing.poset B) P ∧ HasCCC s.model.carrier P ∧
        ∀ G, ∀ hg : IsGeneric P G, let N := (s.model.extend P hg).carrier
          MinimumIn N (r N) (s.π κ.ord.toZFSet) := by
  filter_upwards [eventually_cardinal κ, reflect_generic hc
    (F := fun s N => MinimumIn N (r N) (s.π κ.ord.toZFSet)) (reflect_minimum h hc hr)]
    with _ hk hf using ⟨hk.1, hk.2, hf⟩

end TopologyByExample.Forcing.Reflection
