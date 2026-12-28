/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalNull.Forward
public import TopologyByExample.Forcing.Cichon.InternalNull.Ideal

/-!
# Every clopen limsup lies in a conventional null code

All sufficiently late selected pieces are disjoint from the retained
closed set. Visiting one of these pieces rules out the corresponding
tree body by the finite prefix deciding that visit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet Cichon

/-- The ideal on the model's Cantor space as given by its conventional Gδ codes. -/
def TreeNullIn (N : Set ZFSet.{u}) [TransitiveModel N] (A : ZFSet.{u}) : Prop :=
  A ⊆ cantorRealsIn N ∧ ∃ c ∈ N, IsNullCodeIn N c ∧ ∀ a ∈ A, InNullCode a c

namespace NullTrees

open Preparation Preparation.Random Cichon.Localization MeasureTheory Filter

variable {N : Set ZFSet.{u}} [TransitiveModel N] {c a : ZFSet.{u}} {z : ℕ → ℕ}

theorem valid (hc : Family N c) (hs : ∀ k, Supports (apply c (zfNat k)) (kept z k)) :
    IsNullCodeIn N c :=
  ⟨hc, fun k => ⟨(hs k).pruned (kernel_pos _), fun n =>
    (density_iff _ _ _).mpr ((kept_bound _ _).trans ((hs k).measure_le n))⟩⟩

theorem miss (hs : ∀ k, Supports (apply c (zfNat k)) (kept z k))
    (ha : IsFunc omega (zfNat 2) a) (hv : Visits z (sequence a)) : InNullCode a c := by
  intro k hb
  obtain ⟨n, hn, he⟩ := hv (max 2 (start k))
  let p := (piece n (z n)).val
  let v := take (sequence a) p.1
  have ht := (mem_layer _ _ _).mp ((in_body ha _).mp hb p.1)
  have hp := ((hs k).test _ (node_binary v)).mp ht
  obtain ⟨y, hy, he'⟩ := nonempty_of_measureReal_ne_zero hp.ne'
  have hg := (in_cylinder _ _).mp he'
  refine Set.disjoint_left.mp (kept_disjoint z k n hn) hy ?_
  change take y p.1 ∈ p.2
  rw [hg]
  exact he

theorem sound {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B] (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, ∀ A, NullIn t.N A → TreeNullIn t.N A := by
  filter_upwards [eventually_forward hc] with t h A hA
  obtain ⟨hs, z, hz, he⟩ := hA
  obtain ⟨c, hf, hp⟩ := h z hz
  exact ⟨hs, c, (Family.iff.mp hf).1, valid hf hp,
    fun a ha => miss hp (mem_cantorRealsIn.mp (hs ha)).2 (he a ha)⟩

end NullTrees

end TopologyByExample.Forcing.Reflection
