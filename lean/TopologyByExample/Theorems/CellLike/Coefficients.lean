/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.IntegralEdges

/-!
# Lifting edge cocycles through a quotient

For a short exact coefficient sequence every edge cocycle
lifts over a simplex. Two lifts differ by a unique edge
cocycle in the kernel.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {G H' L V W : Type} [AddCommGroup G] [AddCommGroup H'] [AddCommGroup L]

/-- A kernel and quotient in abelian coefficients. -/
structure Coefficients (i : G →+ H') (q : H' →+ L) : Prop where
  inj : Injective i
  onto : Surjective q
  kernel : ∀ y, q y = 0 ↔ ∃ x, i x = y

namespace Coefficients

variable {i : G →+ H'} {q : H' →+ L} (D : Coefficients i q)

include D

theorem zero (x : G) : q (i x) = 0 := (D.kernel _).mpr ⟨x, rfl⟩

theorem preimage {x : H'} (h : q x = 0) : ∃! y, i y = x := by
  obtain ⟨y, hy⟩ := (D.kernel _).mp h
  exact ⟨y, hy, fun z hz ↦ D.inj (hz.trans hy.symm)⟩

theorem edges (o : V) (a : EdgeCycle L V) : ∃ b : EdgeCycle H' V, b.change q = a := by
  choose v hv using fun k ↦ D.onto (a.val o k)
  refine ⟨EdgeCycle.of v, EdgeCycle.ext ?_⟩
  intro j k
  change q (v k - v j) = _
  rw [map_sub, hv, hv, a.diff]

/-- Translate one edge cocycle by a cocycle in the kernel. -/
def translate (i : G →+ H') (b : EdgeCycle H' V) (x : EdgeCycle G V) : EdgeCycle H' V where
  val j k := b.val j k + i (x.val j k)
  add j k l := by
    rw [add_add_add_comm, b.add, ← map_add, x.add]

theorem translate_over (b : EdgeCycle H' V) (x : EdgeCycle G V) :
    (translate i b x).change q = b.change q := by
  apply EdgeCycle.ext
  intro j k
  change q (_ + i _) = _
  rw [map_add, D.zero, add_zero]
  rfl

theorem translate_bijective (b c : EdgeCycle H' V) (h : c.change q = b.change q) :
    ∃! x, translate i b x = c := by
  have he (j k : V) : q (c.val j k - b.val j k) = 0 := by
    rw [map_sub]
    exact sub_eq_zero.mpr (congrArg (fun a : EdgeCycle L V ↦ a.val j k) h)
  choose w hw using fun j k ↦ (D.kernel _).mp (he j k)
  have hw' (j k l : V) : w j k + w k l = w j l := by
    apply D.inj
    rw [map_add, hw, hw, hw, sub_add_sub_comm, c.add, b.add]
  refine ⟨⟨w, hw'⟩, EdgeCycle.ext ?_, ?_⟩
  · intro j k
    change b.val j k + i (w j k) = _
    rw [hw, add_sub_cancel]
  · intro x hx
    apply EdgeCycle.ext
    intro j k
    have hx' : b.val j k + i (x.val j k) = c.val j k :=
      congrArg (fun a : EdgeCycle H' V ↦ a.val j k) hx
    apply D.inj
    change i (x.val j k) = i (w j k)
    rw [hw, ← hx', add_sub_cancel_left]

end Coefficients

end TopologyByExample.CellLike
