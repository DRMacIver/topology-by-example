/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Internal
public import TopologyByExample.Forcing.Cichon.Families.Reverse
public import TopologyByExample.Forcing.Cichon.Reflection.Interpret

/-!
# Interpreted relations have internal graphs

A single internal family indexed by the collapsed set of all name codes
is onto the internal reals. Reading a predicate on pairs of indices
therefore gives the whole graph of an interpreted relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open Preparation Filter Point

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- The index set of all Baire names in the ambient algebra. -/
def indices (B : Type u) [CompleteBooleanAlgebra B] : ZFSet.{u} :=
  ZFSet.range (nameCode B)

/-- Read a name from its ambient code. -/
def uncode (B : Type u) [CompleteBooleanAlgebra B] : ZFSet.{u} → RealName B :=
  Function.extend (nameCode B) id (fun _ _ => NatName.check 0)

theorem uncode_name (x : RealName B) : uncode B (nameCode B x) = x :=
  (nameCode B).injective.extend_apply _ _ _

/-- A predicate on ordered pairs of name codes. -/
def pairValue (R : RealName B → RealName B → B) : ZFSet.{u} → B :=
  Function.extend (paired (nameCode B) (nameCode B)) (fun p => R p.1 p.2) (fun _ => ⊥)

theorem pairValue_eq (R : RealName B → RealName B → B) (x y : RealName B) :
    pairValue R (ZFSet.pair (nameCode B x) (nameCode B y)) = R x y :=
  (paired (nameCode B) (nameCode B)).injective.extend_apply _ _ (x, y)

variable [Nontrivial B]

theorem Frame.index_iff (t : Frame B) {i : ZFSet.{u}} :
    i ∈ t.s.π (indices B) ↔ ∃ x, t.visible x ∧ t.s.π (nameCode B x) = i := by
  constructor
  · intro hi
    obtain ⟨z, hz, h, he⟩ := t.s.mem.mp hi
    obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp h
    exact ⟨x, hz, he⟩
  · rintro ⟨x, hx, rfl⟩
    exact (t.s.mem_iff hx).mpr (ZFSet.mem_range_self _)

variable {R : RealName B → RealName B → B}
variable {r : Set ZFSet.{u} → (ℕ → ℕ) → (ℕ → ℕ) → Prop}

/-- Internalize all tests of a relation simultaneously, including relations
that explicitly refer to the model of evaluation. -/
theorem Interprets.internal (h : Interprets R r) (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, Internal t.N (r t.N) := by
  let I := indices B
  let X := ZFSet.prod I I
  have hF := eventually_forward (fun _ => uncode B) (Function.Embedding.refl _)
  have hS := eventually_set (fun _ => pairValue R) (Function.Embedding.refl _)
  filter_upwards [h, eventually_inside hc, hF, hS, eventually_frame (eventually_mem I),
    eventually_frame (eventually_mem X)] with t hr hi hf hs hI hX
  obtain ⟨T, hT, he⟩ := hf I hI I hI
  obtain ⟨U, hU, hu⟩ := hs X hX X hX
  have hm (x : RealName B) : nameCode B x ∈ I := ZFSet.mem_range_self _
  have hx (x : RealName B) (hv : t.visible x) :
      Reads T (t.s.π (nameCode B x)) (real t.w x) := by
    simpa only [uncode_name] using he _ (hm x) hv
  refine internal_of_cover (t.collapse_mem hI) hT hU ?_ ?_
  · intro x hxi
    obtain ⟨y, hy, rfl⟩ := (hi _).mp hxi
    exact ⟨_, (t.s.mem_iff hy).mpr (hm y), hx y hy⟩
  · intro i hii j hjj x y hix hjy
    obtain ⟨a, ha, rfl⟩ := t.index_iff.mp hii
    obtain ⟨b, hb, rfl⟩ := t.index_iff.mp hjj
    have hm' := ZFSet.pair_mem_prod.mpr ⟨hm a, hm b⟩
    rw [hix.unique (hx a ha), hjy.unique (hx b hb), ← t.s.pair ha hb,
      hu _ hm' (t.s.pair_mem ha hb), pairValue_eq]
    exact hr a b ha hb

end TopologyByExample.Forcing.Reflection
