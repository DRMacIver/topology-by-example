/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Bookkeeping.RandomStep
public import TopologyByExample.Forcing.Cichon.Category.Simple
public import TopologyByExample.Forcing.Cichon.Localization.Prefix
public import TopologyByExample.Forcing.Cichon.Localization.Choose

/-!
# A recursive choice of positive clopens

When localization fails we can shrink a clopen which meets the kernel
positively to one which decides the next bit and forces a late hit. Use
the first suitable pair of a time and a bit, to get a readable choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open MeasureTheory Set TopologicalSpace

namespace TopologyByExample.Forcing.Cichon.Localization

open Preparation Preparation.Random Point

attribute [local instance] countable_bases

/-- Stage specified by a pair code. -/
def stage (t : ℕ) : ℕ := t.unpair.1

/-- Bit specified by a pair code. -/
def side (t : ℕ) : Bool := decide (t.unpair.2 ≠ 0)

/-- Refine the clopen to hit a given event and realize a specified bit. -/
def refineCell (m n j : ℕ) (C : Clopens Bits) (b : Bool) : Clopens Bits :=
  ⟨(C ∩ event n j) ∩ {w : Bits | w m = b},
    (C.isClopen.inter (event_clopen _ _)).inter
      ((isClopen_discrete ({b} : Set Bool)).preimage (continuous_apply m))⟩

private theorem positive_side (z : ℕ → ℕ) (C : Clopens Bits) (m n j : ℕ)
    (h : 0 < μ.real (kernel z ∩ C ∩ event n j)) :
    ∃ b, 0 < μ.real (kernel z ∩ refineCell m n j C b) := by
  have hsub : kernel z ∩ C ∩ event n j ⊆
      (kernel z ∩ refineCell m n j C false) ∪ (kernel z ∩ refineCell m n j C true) := by
    rintro w ⟨⟨hw, hc⟩, he⟩
    cases hb : w m with
    | false => exact Or.inl ⟨hw, ⟨hc, he⟩, hb⟩
    | true => exact Or.inr ⟨hw, ⟨hc, he⟩, hb⟩
  have hu := h.trans_le ((measureReal_mono hsub).trans (measureReal_union_le _ _))
  by_contra! h'
  exact hu.not_ge (add_nonpos (h' false) (h' true))

/-- Candidate refinement at step m according to the pair code t. -/
def candidate (x : ℕ → ℕ) (m : ℕ) (C : Clopens Bits) (t : ℕ) : Clopens Bits :=
  refineCell m (stage t) (challenge x (stage t)) C (side t)

/-- Select the first late pair preserving positive intersection with the kernel. -/
def pick (x z : ℕ → ℕ) (m : ℕ) (C : Clopens Bits) : ℕ :=
  first fun t ↦ m ≤ stage t ∧ 0 < μ.real (kernel z ∩ candidate x m C t)

theorem pick_spec {x z : ℕ → ℕ} (h : ¬ Localized x (response z)) (m : ℕ)
    (C : Clopens Bits) (hc : 0 < μ.real (kernel z ∩ C)) :
    m ≤ stage (pick x z m C) ∧ 0 < μ.real (kernel z ∩ candidate x m C (pick x z m C)) := by
  apply chooseIndex_spec
    (p := fun t ↦ m ≤ stage t ∧ 0 < μ.real (kernel z ∩ candidate x m C t))
  obtain ⟨n, hn, he⟩ := late_hit (escape h) C hc m
  obtain ⟨b, hb⟩ := positive_side z C m n (challenge x n) he
  refine ⟨Nat.pair n b.toNat, ?_⟩
  cases b <;> simp [candidate, stage, side, hn, hb]

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem readable_candidate (x : RealName B) (m : ℕ) (C : Clopens Bits) (t : ℕ) :
    Readable fun w ↦ candidate (real w x) m C t :=
  (readable_challenge x (stage t)).map (fun j ↦ refineCell m (stage t) j C (side t))

theorem readable_pick (x z : RealName B) (m : ℕ) (C : Clopens Bits) :
    Readable fun w ↦ pick (real w x) (real w z) m C := by
  apply readable_chooseIndex
  intro t
  refine (Represented.const (m ≤ stage t)).conj ?_
  exact Represented.along (readable_candidate x m C t)
    (fun D w ↦ 0 < μ.real (kernel (real w z) ∩ D)) fun D ↦ represented_kernel_pos z D.isClopen

end TopologyByExample.Forcing.Cichon.Localization
