/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.GuessRow

/-!
# Meeting a club with a correct guess

A name for a club supplies a function choosing a strictly higher
member at each argument. Closing the guessing height under that
function puts it in the club.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B F R A C a : ZFSet.{u}} {G : Set ZFSet.{u}}
  {h : Run M D B}

private theorem copy (hG : IsGeneric h.order G)
    (ha : Reading h G a (aleph1In M.carrier) A F) (hR : R ∈ M.carrier)
    (hr : ∃ p ∈ G, Ready h.order.P p (aleph1In M.carrier) (aleph1In M.carrier) R) :
    ∃ t ∈ G, ∃ e ∈ aleph1In M.carrier, ∅ ∈ e ∧ Closed R e t ∧ ∀ x ∈ e, Copied F e t x := by
  have hf := ha.mem
  have hz := zfNat_mem (M := M.carrier) 0
  have ho := zfNat_mem (M := M.carrier) 1
  apply hG.meets_of_refinements (by unfold Closed Copied Accept Reject; zfdef [Edges.def_fn])
  intro v hv
  obtain ⟨u, hu, hr⟩ := hr
  obtain ⟨p, hp, hup, hvp⟩ := h.combine hG hu hv
  obtain ⟨e, he, hpos, q, hq, hpq, hb, hcl, hd⟩ :=
    guess_height ha (hG.subset hp) hR (hr.mono hup)
  obtain ⟨t, ht, hqt, hw⟩ := h.row hq he hb ha.mem hd
  refine ⟨t, ht, h.le.mpr ⟨ht, hG.subset hv, fun _ hx ↦ hqt (hpq (hvp hx))⟩,
    e, he, hpos, fun x hx ↦ ?_, hw⟩
  obtain ⟨i, hi, ha⟩ := hcl x hx
  exact ⟨i, hi, ha.mono hqt⟩

theorem guess_club (h : Run M D B) (hG : IsGeneric h.order G)
    (hA : A ∈ (M.extend _ hG).carrier)
    (hc : C ∈ (M.extend _ hG).carrier) (hC : IsClubInAt (aleph1In M.carrier) C) :
    ∃ e ∈ C, ∀ x ∈ e, x ∈ A ↔ ∃ p ∈ G, mark x e (zfNat 1) ∈ p := by
  have hw := aleph1In_mem (M := M.carrier)
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension h.order hG.one_mem
  have hi := hasInjectionIn_refl hw
  obtain ⟨f, hf, hff, hch⟩ := exists_selector_of_definable (hs hw) (hs hw)
    (P := fun x i ↦ i ∈ C ∧ x ∈ i) (by zfdef) fun x hx ↦ by
      obtain ⟨i, hic, hxi⟩ := hC.2.1 _ hx
      exact ⟨i, hC.1 hic, hic, hxi⟩
  obtain ⟨a, F, ha⟩ := h.reading hG hw hi hA
  obtain ⟨b, R, hb, hr⟩ := h.values hG hw hi hw hi hf hff
  obtain ⟨t, ht, e, he, hpos, hcl, hd⟩ := copy hG ha hb.mem hr
  have hs := isOrdinal_aleph1In.subset_of_mem he
  refine ⟨e, hC.2.2 _ he (fun h ↦ ZFSet.mem_irrefl _ (h ▸ hpos)) (fun x hx ↦ ?_),
    fun x hx ↦ ?_⟩
  · obtain ⟨i, hi, hiv⟩ := hcl x hx
    have heq := hb.value hG hff ht (hs hx) (hs hi) hiv
    exact ⟨_, (hch x (hs hx)).1, (hch x (hs hx)).2, heq.symm ▸ hi⟩
  rcases hd x hx with ⟨ha', h1⟩ | ⟨hn, h0⟩
  · exact iff_of_true (ha.positive hG (hs hx) ht ha') ⟨t, ht, h1⟩
  refine iff_of_false (ha.negative hG (hs hx) ht hn) ?_
  rintro ⟨p, hp, h1⟩
  exact Nat.zero_ne_one (zfNat_injective ((h.generic_fn hG ht hp).2 _ _ _
    (left_union _ _ h0) (right_union _ _ h1)))

end Run

end TopologyByExample.Forcing.VariableLadders
