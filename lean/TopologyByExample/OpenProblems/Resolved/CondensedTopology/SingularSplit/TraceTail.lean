/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Fixed
import Mathlib.Order.Filter.Finite
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The countable compacta bounded on earlier points absorb every orbit

Given one earlier support for the trace of a compactum, the same support
works for all sufficiently late translates. Their union with the original
has a code in the extension, is countable there and is still closed.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.TraceFamily

open Forcing Forcing.TransitiveModel Filter

variable {M : CTM.{u}} {P R : ForcingPoset M.carrier} (A : Symmetries P)
  {G : Set ZFSet.{u}} {i : CompleteEmbedding R P} {σ E Y U : ZFSet.{u}}

theorem closed_tail (hG : IsGeneric P G) (hm : σ ∈ M.carrier) (hn : IsName P.P σ)
    (k : ℕ) (hu : ∀ x, x ∈ U ↔ x ∈ val G σ ∨ ∃ n > k, x ∈ A.orbit G σ n)
    (h : Closed (M.extend P hG).carrier (val G σ))
    (ht : ∀ n > k, Closed (M.extend P hG).carrier (A.orbit G σ n)) :
    Closed (M.extend P hG).carrier U := by
  intro x hx hxu
  obtain ⟨s, hs, hsx, hd⟩ := h x hx (fun hx' ↦ hxu ((hu x).2 (Or.inl hx')))
  obtain ⟨m, he⟩ := eventually_atTop.1 (eventually_gap A hG hm hn hs hd)
  have hf : ∀ᶠ j : ℕ in atTop, ∀ n ∈ Set.Ioo k m,
      Gap (A.orbit G σ n) (restrict x (zfNat j)) :=
    (eventually_all_finite (Set.finite_Ioo k m)).2 fun n h' ↦
      (ht n h'.1).eventual_gap hx fun hy ↦ hxu ((hu x).2 (Or.inr ⟨n, h'.1, hy⟩))
  obtain ⟨j, hj, ht⟩ := (hf.and (extend_prefix hs hsx)).exists
  refine ⟨_, restrict_mem_rndBinSeqs_of_cantor (mem_cantorRealsIn.1 hx).2 j,
    fun _ hz ↦ (mem_restrict.1 hz).1, ?_⟩
  intro y hy hsy
  have h' : s ⊆ y := fun _ hz ↦ hsy (ht hz)
  rcases (hu y).1 hy with hy | ⟨n, hnk, hy⟩
  · exact hd y hy h'
  rcases lt_or_ge n m with hnm | hnm
  · exact hj n ⟨hnk, hnm⟩ y hy hsy
  exact he n hnm y hy h'

/-- No equality of old traces or internal code for the intersection is
required. A fixed upper bound in the earlier model suffices. -/
theorem closed_tails (hG : IsGeneric P G) (hi : Fixes A i)
    (hE : E ∈ (M.extend R (i.preimage_isGeneric hG)).carrier)
    (hY : Y ∈ (M.extend R (i.preimage_isGeneric hG)).carrier) :
    ClosedUnderTails A G (family (M.extend P hG).carrier E Y) := by
  intro σ hm hn hv m
  have h := mem_family.1 hv
  obtain ⟨D, hd, hc⟩ := h.2.2.2
  have he := hi.fixed A hG hE
  have h1 := eventually_covered A hG he (hi.fixed A hG (trans hY hd)) hm hn hc
  have h2 := eventually_member A hG he (hi.fixed A hG hY) hm hn hv
  obtain ⟨k, hk⟩ := eventually_atTop.1 ((h1.and h2).and (eventually_ge_atTop m))
  have ht (n : ℕ) (hn : n > k) := mem_family.1 (hk n hn.le).1.2
  obtain ⟨U, hU, hu, he⟩ := A.countable_union hG hm hn k h.2.1 fun n h ↦ (ht n h).2.1
  have hcl := closed_tail A hG hm hn k he h.2.2.1 fun n h ↦ (ht n h).2.2.1
  refine ⟨k + 1, (hk k le_rfl).2.trans (Nat.le_succ _), U,
    mem_family.2 ⟨⟨hU, ?_⟩, hu, hcl, D, hd, ?_⟩, he⟩
  · intro x hx
    rcases (he x).1 hx with hx | ⟨n, hn, hx⟩
    · exact h.1.2 hx
    exact (ht n hn).1.2 hx
  intro x hx hxE
  rcases (he x).1 hx with hx | ⟨n, hn, hx⟩
  · exact hc x hx hxE
  exact (hk n hn.le).1.1 x hx hxE

theorem absorbs (hG : IsGeneric P G) (hi : Fixes A i)
    (hE : E ∈ (M.extend R (i.preimage_isGeneric hG)).carrier)
    (hY : Y ∈ (M.extend R (i.preimage_isGeneric hG)).carrier) :
    Absorbs A G (Factor.poset (V := (M.extend P hG).carrier) (family_mem
      (i.genericExtension_subset G hE) (i.genericExtension_subset G hY))) :=
  Factor.absorbs A hG _ (closed_tails A hG hi hE hY)

assert_standard_axioms closed_tails
assert_standard_axioms absorbs

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.TraceFamily
