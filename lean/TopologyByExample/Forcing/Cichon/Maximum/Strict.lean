/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Read
public import TopologyByExample.Forcing.Cichon.Diagram.NewReal
public import TopologyByExample.Forcing.Cichon.Families.RealRead
public import TopologyByExample.Forcing.Cichon.Families.Reverse

/-!
# Real additions in the reflected extensions

A name off all constant names yields a graph belonging to the extension
and missing from the collapsed ground. The assertion holds for every
generic, including when the extension has the same continuum size.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Filter hiding map_top map_bot

open Reflection Preparation Point

/-- A function on the naturals in the extension, absent from the ground. -/
def AddsReal (M N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∃ f ∈ omegaFunsIn N, f ∉ M

theorem AddsReal.strict {M N : Set ZFSet.{u}} [TransitiveModel N]
    (h : AddsReal M N) (hle : M ⊆ N) : M ⊂ N := by
  obtain ⟨f, hf, hm⟩ := h
  exact ⟨hle, fun k => hm (k (mem_omegaFunsIn.mp hf).1)⟩

private def fromGraph (a : ZFSet.{u}) : ℕ → ℕ := by
  classical
  exact if h : ∃ x, ReadsReal a x then h.choose else default

private theorem read_collapse (s : Hull.{u}) {a : ZFSet.{u}} {x : ℕ → ℕ}
    (h : ReadsReal (s.π a) x) : fromGraph a = x := by
  have he : ReadsReal a x := by
    intro n k
    rw [← s.mem_iff (s.pair_mem (s.nat_mem n) (s.nat_mem k)),
      s.pair (s.nat_mem n) (s.nat_mem k), s.nat, s.nat]
    exact h n k
  have ha : ∃ y, ReadsReal a y := ⟨x, he⟩
  rw [fromGraph, dite_eq_left ha]
  exact ha.choose_spec.unique he

variable {B : Type u} [CompleteBooleanAlgebra B] {x : RealName B}

theorem eventually_check (f : ℕ → ℕ) :
    ∀ᶠ w in evaluations B, real w (checkReal f) = f := by
  filter_upwards [eventually_countable_forall.mpr fun n =>
    eventually_read (checkReal (B := B) f n)] with w hw
  funext n
  apply (hw n (f n)).mp
  simp [checkReal, NatName.check, map_top]

theorem NewReal.avoids (h : NewReal x) (f : ℕ → ℕ) :
    ∀ᶠ w in evaluations B, real w x ≠ f := by
  have hrep := realEq_rep x (checkReal f)
  rw [h f] at hrep
  filter_upwards [hrep, eventually_check f] with w he hc hx
  have := he.mpr (hx.trans hc.symm)
  rw [map_bot] at this
  exact this

variable [Nontrivial B]

theorem NewReal.reflect (h : NewReal x) (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, AddsReal t.s.model.carrier t.N := by
  filter_upwards [eventually_frame (eventually_mem (nameCode B x)), eventually_inside hc,
    eventually_point (Function.Embedding.refl ZFSet.{u}) _
      (fun a => h.avoids (fromGraph a))] with t hx hi hd
  obtain ⟨f, hf, he⟩ := inside_iff.mp ((hi _).mpr ⟨x, hx, rfl⟩)
  refine ⟨f, hf, ?_⟩
  rintro ⟨a, ha, rfl⟩
  exact hd a ha (read_collapse t.s he).symm

end TopologyByExample.Forcing.Cichon
