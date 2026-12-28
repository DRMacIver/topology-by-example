/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.UzD
public import MLC.McLD
public import MLC.SchottkyProof

@[expose] public section

/-! # The top theorem without the landing theorem for repelling points and without the theorem on the `β` fixed point

Of `LitRen.McM94P` only `McL.Almost` remains.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC.McL
open MLC.Lit
open MLC.HC (Kf)
open Set

/-- **[McM94], Theorem 7.3**, the field `almost` of `LitRen.McM94P`: "Suppose two distinct small filled Julia sets `K_n(i)` and `K_n(j)` have a nonempty intersection. Then `K_n(i) ∩ K_n(j) = {x}`, where `x` is a repelling fixed point of `f^n`." ACCEPTED. -/
def Almost : Prop :=
  ∀ (c : ℂ) (n : ℕ) (U V : Set ℂ), 0 < n → TopQL c n U V → IsConnected (Kf (f c)^[n] U) → ∀ i j, i ≤ n → j ≤ n → (f c)^[i] '' Kf (f c)^[n] U ≠ (f c)^[j] '' Kf (f c)^[n] U →
    ∀ x ∈ (f c)^[i] '' Kf (f c)^[n] U ∩ (f c)^[j] '' Kf (f c)^[n] U, (f c)^[n] x = x ∧ 1 < ‖deriv (f c)^[n] x‖

/-- the fields `landing` and `beta` are proved -/
theorem mcM94P (h : Almost) : LitRen.McM94P Btt.Rb := ⟨landing, beta (Near.schottky Uz.planeUnif), h⟩

end MLC.McL

namespace MLC
open MLC.Fib MLC.StarRot
open MLC.Prim (fill)
open scoped Real
open MLC.Annul MLC.Primitive MLC.SatFam MLC.Prim MLC.PrimCopy MLC.NoSize
open MLC.Lit

end MLC
