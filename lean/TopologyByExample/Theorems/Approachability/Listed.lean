/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Approximation
public import TopologyByExample.Theorems.Approachability.Hull

/-!
# Representing a relation by a single record below a cut

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record Expr CantorColouring

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L} {m a g d : L}

/-- The interval of ordinal codes used as keys. -/
def keys (m : L) : Set (Record L) := mark '' Iio m

omit [WellFoundedLT L] in
theorem keys_below : keys m ⊆ Iic (mark m) := by
  rintro _ ⟨x, hx, rfl⟩
  exact (mark_lt_mark.mpr hx).le

/-- The trace on words of length n over the fixed base has appeared
as the answer of a single record below a. -/
def Listed (f : Table L) (m a : L) (n : ℕ) (P : List (Record L) → Prop) : Prop :=
  ∃ t < mark a, ∀ v, v.length = n → Inside (Iic (mark m)) v →
    ((f t).answer v ↔ P v)

theorem Complete.answers (hf : Complete f) (d : L) (n : ℕ)
    (q : Query) {p : List (Record L)} (hp : Inside (Iio (mark d)) p) :
    ∃ t : Record L, t.level = d ∧ ∀ v, v.length = n →
      ((f t).answer v ↔ Inside (Iio (mark d)) v ∧ q.eval (prior f d) (v ++ p)) := by
  obtain ⟨r, hr⟩ := (prior_describes f d).abstract n q hp
  obtain ⟨k, _, hk⟩ := has_tag r (.eq 0 0) 0
  let t := make d k (p.flatMap coords) (flat_inside hp)
  refine ⟨t, rfl, fun v hv ↦ ?_⟩
  rw [show f t = _ from hf.row _ _ _ _]
  change test (prior f d) k (p.flatMap coords) v ↔ _
  rw [test, hk, flat_coords]
  exact and_congr Iff.rfl (hr v hv)

theorem Complete.listed (hf : Complete f) (hm : m < d) (ha : d < a) (n : ℕ)
    (q : Query) {p : List (Record L)} (hp : Inside (Iio (mark d)) p) :
    Listed f m a n (fun v ↦ q.eval (prior f d) (v ++ p)) := by
  obtain ⟨t, ht, he⟩ := hf.answers d n q hp
  refine ⟨t, lt_mark_iff.mpr (ht.trans_lt (WithBot.coe_lt_coe.mpr ha)), fun v hv hi ↦ ?_⟩
  exact (he v hv).trans (and_iff_right (hi.mono (Iic_subset_Iio.mpr (mark_lt_mark.mpr hm))))

/-- A relation definable at g with no earlier code below the chosen cut. -/
def Missing (f : Table L) (m a g : L) : Prop :=
  ∃ (n : ℕ) (q : Query) (p : List (Record L)), Inside (Iio (mark g)) p ∧
    ¬Listed f m a n (fun v ↦ q.eval (prior f g) (v ++ p))

/-- The first stage, starting at the cut, where a missing relation is definable. -/
structure FirstStage (f : Table L) (m a g : L) : Prop where
  base : ∃ d, m < d ∧ d < a
  stage : a ≤ g
  missing : Missing f m a g
  minimal : ∀ d, a ≤ d → d < g → ¬Missing f m a d

end TopologyByExample.Approachability
