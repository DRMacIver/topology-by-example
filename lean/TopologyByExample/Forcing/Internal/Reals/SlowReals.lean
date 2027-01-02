/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.Mp

/-!
# Long constant intervals and slowly changing binary reals

For Menger factors we need arbitrarily long constant intervals for each of
the two bits. For the obstruction on the diagonal we need an upper bound on
how often a real changes. Both conditions are given relative to a function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Mp

/-- Both bits occur on arbitrarily late long intervals of the binary real `x`. -/
@[expose] def LongBlocks (x f : ZFSet.{u}) : Prop :=
  ∀ b ∈ zfNat 2, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ⊆ n ∧ apply x n = b ∧
    ∀ k ∈ apply f n, n ⊆ k → apply x k = b

/-- A witness to two changes of value. -/
@[expose] def Alternates (x i j k : ZFSet.{u}) : Prop :=
  apply x i ≠ apply x j ∧ apply x j ≠ apply x k

/-- There is at most one change of bit in `[n, f n)`, for every `n`. -/
@[expose] def Slow (x f : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, k ∈ apply f n →
    ∀ j ∈ k, ∀ i ∈ j, n ⊆ i → ¬ Alternates x i j k

derive_zf LongBlocks
derive_zf Alternates
derive_zf Slow

variable {x f g : ZFSet.{u}}

/-- Longer constant intervals suffice. -/
theorem LongBlocks.mono (h : LongBlocks x g) (hle : ∀ n ∈ ZFSet.omega, apply f n ⊆ apply g n) :
    LongBlocks x f := by
  intro b hb m hm
  obtain ⟨n, hn, hmn, hbit, hlong⟩ := h b hb m hm
  exact ⟨n, hn, hmn, hbit, fun k hk ↦ hlong k (hle n hn hk)⟩

/-- Slow variation on larger intervals suffices. -/
theorem Slow.mono (h : Slow x g) (hle : ∀ n ∈ ZFSet.omega, apply f n ⊆ apply g n) :
    Slow x f :=
  fun n hn k hk hkn ↦ h n hn k hk (hle n hn hkn)

end TopologyByExample.Forcing.Internal.Mp
