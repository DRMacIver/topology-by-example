/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Possible

/-!
# Selecting a witness on a positive set

To select a ground witness on a positive set in a ccc extension,
it suffices to find a single witness for positive possibilities
below any condition offering positive possibilities.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureTraces CaptureVertices CaptureRank

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {X m E A : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A positive interpretation implies positive possibilities below any member
of the generic filter. -/
theorem Code.possible (he : Code P (tuples M.carrier X m) E) (hg : IsGeneric P G)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (h : Positive (M.extend _ hg).carrier X m (eval (tuples M.carrier X m) E G))
    {p : ZFSet.{u}} (hp : p ∈ G) :
    ¬ Thin M.carrier X m (PossibleBelow P (At E) p) := by
  rintro ⟨D, hd, hs, ⟨f, hf, hi⟩, hn⟩
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨t, ht, he', ha, ht'⟩ := h _ (hv hd) hs ⟨f, hv hf, hi⟩
  rw [tuples_ext hv hx hm] at ht
  obtain ⟨q, hq, hqp, hqt⟩ := he.meet hg.toIsFilter hp (ZFSet.mem_sep.mp ht').2
  exact hn _ ht he' ha ⟨_, hg.subset hq, hqp, hqt⟩

/-- Select a member of an old family whose associated set is positive. -/
theorem Code.positive_choice (he : Code P (tuples M.carrier X m) E) (hc : HasCCC M.carrier P)
    (hg : IsGeneric P G) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (ha : A ∈ M.carrier)
    (h : Positive (M.extend _ hg).carrier X m (eval (tuples M.carrier X m) E G))
    (hd : Definable3 M.carrier R) (hdown : ∀ L q r t, P.Le r q → R L q t → R L r t)
    (hchoose : ∀ p ∈ P.P, ¬ Thin M.carrier X m (PossibleBelow P (At E) p) →
      ∃ L ∈ A, ¬ Thin M.carrier X m (PossibleBelow P (R L) p))
    {S : ZFSet.{u} → ZFSet.{u}}
    (hs : ∀ L ∈ A, ∀ q ∈ G, ∀ t ∈ tuples M.carrier X m, R L q t → t ∈ S L) :
    ∃ L ∈ A, Positive (M.extend _ hg).carrier X m (S L) := by
  have hmv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ hx _ hmv
  have hP := P.P_mem
  have hE := he.mem
  have hd' : Definable1 M.carrier fun p ↦ Thin M.carrier X m (PossibleBelow P (At E) p) ∨
      ∃ L ∈ A, ∀ q ∈ P.P, P.Le q p → ¬ Thin M.carrier X m (PossibleBelow P (R L) q) := by
    unfold Thin PossibleBelow
    zfdef [definable1_isCountableIn, definable_distinct, definable_avoids, definable_le P,
      def_at, hd]
  have hdL (L) (hL : L ∈ A) : Definable2 M.carrier (R L) := by
    have hv := trans ha hL
    zfdef [hd]
  obtain ⟨p, hp, h', -⟩ := hg.meets_definable_denseBelow hg.one_mem hd' fun p hp _ ↦ by
    by_cases hn : Thin M.carrier X m (PossibleBelow P (At E) p)
    · exact ⟨_, hp, .refl hp, Or.inl hn⟩
    obtain ⟨L, hL, h⟩ := hchoose _ hp hn
    obtain ⟨q, hq, hq'⟩ := positive_below hc hx hmv (hdL _ hL) (hdown L) h
    exact ⟨_, hq.mem_left, hq, Or.inr ⟨_, hL, hq'⟩⟩
  obtain ⟨L, hL, hq⟩ := h'.resolve_left (he.possible hg hx hm h hp)
  exact ⟨_, hL, positive_of_possible hc hg hx hm (hdL _ hL) hp hq (hs _ hL)⟩

end TopologyByExample.Forcing.CaptureEvents
