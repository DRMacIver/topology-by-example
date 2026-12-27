/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.GraphCode

/-!
# Encoding all the required ordinal surjections

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Cardinal Order Record Expr CantorColouring

variable {μ : Cardinal.{0}}

open Forcing

variable {m a g d : Idx (succ μ)} {f : Table (Idx (succ μ))}

theorem Complete.numbering (hf : Complete f)
    (hL : SatisfiesAxLProp (univ : Set ZFSet.{0})) (h : ℵ₀ ≤ μ)
    (hm : #(Iio m) = μ) (hd : m < d) : ∃ t u, Numbering f m d t u := by
  obtain ⟨u, hu, hs⟩ := key_surjection hm hd
  have hy := graph_mem hd hu hL h
  obtain ⟨g, hg, z, hz, hst, he⟩ := hf.high_code h d hy
  obtain ⟨q, hq⟩ := hf.graph_query (hf.earlier hz hst)
  obtain ⟨t, ht, ha⟩ := hf.answers g 2 q (p := [z]) (inside_cons.mpr ⟨hz, inside_nil _⟩)
  refine ⟨t, u, ⟨(WithBot.coe_lt_coe.mpr hg).trans_eq ht.symm, hu, hs, ?_⟩⟩
  intro x hx y
  have hxg : x < mark g := (keys_below hx).trans_lt (mark_lt_mark.mpr (hd.trans hg))
  have hug : mark (u x) < mark g := mark_lt_mark.mpr (lt_trans (hu hx) hg)
  apply (ha [x, y] rfl).trans
  change _ ∧ q.eval _ [x, y, z] ↔ _
  rw [hq, he, hf.graph_value hx]
  exact and_iff_right_of_imp fun hxy ↦ by
    subst y
    exact inside_cons.mpr ⟨hxg, inside_cons.mpr ⟨hug, inside_nil _⟩⟩

theorem Complete.has_index (hf : Complete f)
    (hL : SatisfiesAxLProp (univ : Set ZFSet.{0})) (h : ℵ₀ ≤ μ) (hm : #(Iio m) = μ) :
    Nonempty (Index f m) := by
  have he (d) : ∃ t u, m < d → Numbering f m d t u := by
    by_cases hd : m < d
    · obtain ⟨t, u, hu⟩ := hf.numbering hL h hm hd
      exact ⟨t, u, fun _ ↦ hu⟩
    · exact ⟨mark m, fun _ ↦ m, fun hu ↦ (hd hu).elim⟩
  choose t u hu using he
  exact ⟨⟨t, u, hu⟩⟩

end TopologyByExample.Approachability
