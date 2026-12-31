/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Lift
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CoherentTree.Iteration
import TopologyByExample.Forcing.Preservation.ProductCCC

/-!
# Lifting an iteration while preserving the chain condition

The extra forcing need only be considered while it is ccc. If each
iterand then remains ccc in its extensions and satisfies a requirement,
the product is ccc, and the same requirement holds in the lifted book.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

variable {M : CTM.{u}} {B : Book M} {T : ForcingPoset M.carrier}

/-- Commute an iteration with a fixed forcing using a local ccc test. -/
theorem lift_of_step (hg : ∀ α ∈ aleph2In M.carrier, B.Good α) (hT : HasCCC M.carrier T)
    {P : CTM.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      HasCCC (M.extend _ hK).carrier (T.after hK) → ∀ b, ∀ hb : IsGeneric (T.after hK) b,
        IsCccOrder ((M.extend _ hK).extend _ hb).carrier (aleph1In M.carrier) (B.rel hα K) ∧
        P ((M.extend _ hK).extend _ hb) (aleph1In M.carrier) (B.rel hα K)) :
    HasCCC M.carrier (prodPoset (B.poset B.index_top) T) ∧
    ∀ b, ∀ hb : IsGeneric T b, ∃ C : Book (M.extend _ hb), B.IsLift hb C ∧
      ∀ α, ∀ hα : α ∈ aleph2In (M.extend _ hb).carrier, ∀ K,
      ∀ hK : IsGeneric (C.poset (C.index_lt hα)) K,
        P ((M.extend _ hb).extend _ hK) (aleph1In (M.extend _ hb).carrier) (C.rel hα K) := by
  have prod (α) (hα : B.Index α) : HasCCC M.carrier (prodPoset (B.poset hα) T) := by
    refine CoherentTree.prod_hasCCC_of_step (fsFrame M.carrier) B.mem B.func
      (T := fun _ : Unit ↦ T) (fun _ ↦ hT) ?_ α hα ()
    intro β hβ hp K hK Q hq hl _
    have ht := lift_hasCCC_of_prod (hasCCC_of_prod (hp ())) (hp ()) hK
    refine prod_hasCCC_of_thinIn ht fun b hb A ha hs hat ↦ ?_
    have hc := (h β hβ K hK ht b hb).1
    change Q.P = aleph1In M.carrier at hq
    change Q.le = B.rel hβ K at hl
    rw [← hq, ← hl] at hc
    exact hc.ccc _ ha hs hat
  have step (α) (hα : α ∈ aleph2In M.carrier) K (hK : IsGeneric (B.poset (B.index_lt hα)) K) :=
    have hp := prod α (B.index_lt hα)
    h α hα K hK (lift_hasCCC_of_prod (hasCCC_of_prod hp) hp hK)
  refine ⟨prod _ _, fun b hb ↦ ?_⟩
  obtain ⟨C, hl⟩ := exists_lift hg hT (fun α hα K hK b hb ↦ (step α hα K hK b hb).1) hb
  refine ⟨C, hl, fun α hα K hK ↦ ?_⟩
  obtain ⟨hK', hb', he, hr⟩ := hl.stage hα hK
  rw [he, hr, hl.one]
  exact (step _ _ _ hK' _ hb').2

assert_standard_axioms lift_of_step

end TopologyByExample.Forcing.Book
