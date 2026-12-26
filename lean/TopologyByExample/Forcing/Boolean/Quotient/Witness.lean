/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Poset

/-!
# Ground witnesses for membership in a new family

Given a relation `R` coding a family of conditions of `Q`, a witness for
`x` refines both `x` and an image of a condition related to `x`. If the
witness survives in the quotient then the label belongs to the family
read by the generic. Each surviving family member has such witnesses
below the image of every condition in the generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}
  {G : Set ZFSet.{u}} {R p q r x : ZFSet.{u}} (i : CompleteEmbedding P Q)

/-- A simultaneous refinement witnessing one label of a relation. -/
def Witnesses (R x r : ZFSet.{u}) : Prop :=
  Q.Le r x ∧ ∃ p ∈ P.P, ZFSet.pair p x ∈ R ∧ Q.Le r (apply i.fn p)

theorem delta0_witnesses (hR : R ∈ M) (j k : ℕ) :
    Delta0Pred M (fun ρ ↦ i.Witnesses R (ρ j) (ρ k)) := by
  refine ((Q.delta0_le k j).and (Delta0Pred.bex_const trans P.P_mem
    ((Delta0Pred.pair_mem_const trans nonempty hR 0 (j + 1)).and
      (Delta0Pred.bex_const trans Q.P_mem
        ((Delta0Pred.pair_mem_const trans nonempty i.fn_mem 1 0).and
          (Q.delta0_le (k + 2) 0)))))).of_iff fun ρ _ ↦ ?_
  change (Q.Le (ρ k) (ρ j) ∧ ∃ p ∈ P.P, ZFSet.pair p (ρ j) ∈ R ∧
    ∃ s ∈ Q.P, ZFSet.pair p s ∈ i.fn ∧ Q.Le (ρ k) s) ↔ _
  refine and_congr Iff.rfl (exists_congr fun p ↦ and_congr_right fun hp ↦
    and_congr Iff.rfl ⟨fun h ↦ ?_, fun h ↦ ⟨_, i.apply_mem_P hp, i.graph_pair hp, h⟩⟩)
  obtain ⟨s, -, hs, hle⟩ := h
  rwa [apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hs]

variable {i}

theorem Witnesses.mono (h : i.Witnesses R x r) (hle : Q.Le q r) : i.Witnesses R x q := by
  obtain ⟨hrx, p, hp, hpR, hrp⟩ := h
  exact ⟨hle.trans hrx, p, hp, hpR, hle.trans hrp⟩

theorem Witnesses.read (h : i.Witnesses R x r) (hG : IsGeneric P G)
    (hr : r ∈ i.quotientSet G) : x ∈ P.readRelation G Q.P R := by
  obtain ⟨hrx, p, hp, hpR, hrp⟩ := h
  have hpg := (i.mem_quotientSet_apply_iff hG hp).mp (i.quotientSet_upward hG hr hrp)
  exact (ForcingPoset.mem_readRelation hG.subset).mpr ⟨hrx.mem_right, p, hpg, hpR⟩

variable (i)

theorem exists_witness_below (hG : IsGeneric P G) (hp : p ∈ G) (hx : x ∈ i.quotientSet G)
    (h : x ∈ P.readRelation G Q.P R) :
    ∃ r ∈ Q.P, Q.Le r (apply i.fn p) ∧ i.Witnesses R x r := by
  obtain ⟨-, s, hs, hsR⟩ := (ForcingPoset.mem_readRelation hG.subset).mp h
  obtain ⟨t, ht, htp, hts⟩ := hG.directed hp hs
  obtain ⟨r, hr, hrt, hrx⟩ := ((i.mem_quotientSet hG).mp hx).2 t ht
  exact ⟨r, hr, hrt.trans (i.mono t (hG.subset ht) p (hG.subset hp) htp),
    hrx, s, hG.subset hs, hsR, hrt.trans (i.mono t (hG.subset ht) s (hG.subset hs) hts)⟩

end TopologyByExample.Forcing.CompleteEmbedding
