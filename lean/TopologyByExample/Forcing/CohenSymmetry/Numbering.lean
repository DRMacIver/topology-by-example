/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Rows
public import TopologyByExample.Forcing.CohenSymmetry.Rename
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Numbering a family of countable sets

A single ground function chooses injections into the natural numbers for
the members of a definable family. Equal numbers in two rows then give a
partial bijection between them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ U E i j x y z n m : ZFSet.{u}}
  {A : ZFSet.{u} → ZFSet.{u}}

/-- Number n is attached to x at index i. -/
def Tag (E i x n : ZFSet.{u}) : Prop :=
  ∃ g ∈ ran E, ZFSet.pair i g ∈ E ∧ ZFSet.pair x n ∈ g

/-- Definability of the numbering relation. -/
theorem tag_def (he : E ∈ M) : Definable3 M (Tag E) :=
  DefinablePred.bex_const trans (ran_mem he)
    ((Delta0Pred.pair_mem_const trans nonempty he 1 0).toDefinable.and
      (Delta0Pred.pair_mem trans nonempty 2 3 0).toDefinable)

/-- Simultaneous numberings of the members of A by natural numbers. -/
structure Numbering (κ : ZFSet.{u}) (A : ZFSet.{u} → ZFSet.{u}) (E : ZFSet.{u}) : Prop where
  /-- At each index there is a single numbering. -/
  func : IsFunction E
  /-- The domain contains the indices under consideration. -/
  domain : κ ⊆ dom E
  /-- Each numbering is an injection into ω. -/
  inj : ∀ i ∈ κ, IsInjection (A i) ZFSet.omega (apply E i)

/-- Choose the numberings in the ground model. -/
theorem numbering (hk : κ ∈ M) (hu : U ∈ M) (ha : Internal M A)
    (hc : ∀ i ∈ κ, A i ∈ cntSubsetsIn M U) : ∃ E ∈ M, Numbering κ A E := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hd : Definable2 M (fun i g ↦ IsInjection (A i) ZFSet.omega g) := by
    have d : DefinablePred M (fun ρ ↦ ∃ a ∈ M, a = A (ρ 0) ∧ IsInjection a ZFSet.omega (ρ 1)) :=
      DefinablePred.ex
        ((ha.definable.reindex (fun | 0 => 1 | _ => 0)).and
          ((Delta0Pred.isInjection ht hn 1 0 3).spec hw).toDefinable)
    exact d.of_iff fun ρ hρ ↦ ⟨fun ⟨_, h, he, hi⟩ ↦ by rwa [he] at hi,
      fun hi ↦ ⟨_, ha.mem _ (hρ 0), rfl, hi⟩⟩
  have hp := prod_mem hu hw
  obtain ⟨E, he, hef, hinj⟩ := Singular.select_rel hk (powersetIn_mem hp) hd (by
    intro i hi
    obtain ⟨_, hsub, g, hg, hgi⟩ := (mem_cntSubsetsIn hu).mp (hc _ hi)
    refine ⟨g, (mem_powersetIn hp).mpr ⟨hg, ?_⟩, hgi⟩
    intro z hz
    obtain ⟨a, ha, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hgi.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hsub ha, hn⟩)
  exact ⟨E, he, isFunction_of_isFunc hef, fun _ hi ↦
    mem_dom.mpr ⟨_, pair_apply_mem_of_isFunc hef hi⟩,
      fun _ hi ↦ hinj _ _ (pair_apply_mem_of_isFunc hef hi)⟩

namespace Numbering

variable (h : Numbering κ A E)
include h

/-- Read a number in the chosen graph. -/
theorem read (hi : i ∈ κ) (hx : x ∈ A i) :
    ∃ n ∈ ZFSet.omega, Tag E i x n := by
  have hg := pair_apply_mem h.func (h.domain hi)
  exact ⟨_, apply_mem_codomain (h.inj i hi).1 hx,
    _, mem_ran.mpr ⟨i, hg⟩, hg, pair_apply_mem_of_isFunc (h.inj i hi).1 hx⟩

/-- A tag is a pair of the selected numbering. -/
theorem pair (hx : Tag E i x n) : ZFSet.pair x n ∈ apply E i := by
  obtain ⟨g, _, hg, h'⟩ := hx
  rwa [apply_eq_of_mem h.func hg]

/-- Recover both the element and the number domains. -/
theorem bounds (hi : i ∈ κ) (hx : Tag E i x n) : x ∈ A i ∧ n ∈ ZFSet.omega :=
  ZFSet.pair_mem_prod.mp ((h.inj _ hi).1.1 (h.pair hx))

/-- The same number in the same row determines the element. -/
theorem unique (hi : i ∈ κ) (hx : Tag E i x n) (hy : Tag E i y n) : x = y :=
  (h.inj _ hi).2 _ (h.bounds hi hx).1 _ (h.bounds hi hy).1 _ (h.bounds hi hx).2
    (h.pair hx) (h.pair hy)

/-- The same element in the same row determines the number. -/
theorem number (hi : i ∈ κ) (hx : Tag E i x n) (hy : Tag E i x m) : n = m :=
  (isFunction_of_isFunc (h.inj _ hi).1).2 _ _ _ (h.pair hx) (h.pair hy)

end Numbering

/-- Match the coordinates of two rows by their numbers. -/
def Link (E i j x y : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, Tag E i x n ∧ Tag E j y n

/-- A link gives a partial renaming. -/
theorem Numbering.renaming (h : Numbering κ A E) (hi : i ∈ κ) (hj : j ∈ κ)
    (hsub : ∀ i ∈ κ, A i ⊆ κ) : Renaming κ (Link E i j) := by
  constructor
  · rintro _ _ ⟨n, _, hx, hy⟩
    exact ⟨hsub _ hi (h.bounds hi hx).1, hsub _ hj (h.bounds hj hy).1⟩
  · rintro _ _ _ ⟨n, _, hx, hy⟩ ⟨m, _, hx', hz⟩
    exact h.unique hj hy (h.number hi hx' hx ▸ hz)
  rintro _ _ _ ⟨n, _, hx, hy⟩ ⟨m, _, hz, hy'⟩
  exact h.unique hi hx (h.number hj hy' hy ▸ hz)

/-- The link from a fixed row is definable in the model. -/
theorem link_def (he : E ∈ M) (hi : i ∈ M) : Definable3 M (Link E i) :=
  DefinablePred.bex_const trans omega_mem
    ((((tag_def he).spec hi).reindex (fun | 0 => 2 | _ => 0)).and
      ((tag_def he).reindex (fun | 0 => 1 | 1 => 3 | _ => 0)))

end TopologyByExample.Forcing.CohenSymmetry
