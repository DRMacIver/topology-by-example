/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsMatching

/-!
# Repeating a finite pattern in a later row tuple

Thin the column sets to a Δ-system. The entries on the root can
be fixed by a further thinning. The petals are disjoint, so the
simultaneous pattern argument applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.DiamondRows

open Tsaban

/-- For any assignment of a finite set of columns to each of an uncountable
sequence of row tuples, an earlier pattern recurs at a later tuple. -/
theorem Matching.columns {K : Type} [Finite K] {X : Set Cantor} {T : Set Ω}
    (h : Matching X) (ht : ¬ T.Countable)
    (z : Ω → K → Cantor) (hz : ∀ a i, z a i ∈ X) (L : Ω → Finset Ω) :
    ∃ a ∈ T, ∃ b ∈ T, a < b ∧ ∀ i, EqOn (z b i) (z a i) ↑(L a) := by
  classical
  obtain ⟨U, hU, hu, R, hd⟩ := delta ht L
  let P (a) := L a \ R
  let tag (a) := ((P a).card, fun i (j : R) ↦ z a i j.val)
  obtain ⟨B, hB, hb, he⟩ := thin hu tag
  obtain ⟨c, hc⟩ : B.Nonempty := ne_empty_iff_nonempty.mp (fun h ↦ hb (h ▸ countable_empty))
  let m := (P c).card
  let v (a) : Fin m → Ω :=
    if h : (P a).card = m then (P a).orderEmbOfFin h else fun _ ↦ ⊥
  have hm (a) (ha : a ∈ B) : (P a).card = m := congrArg Prod.fst (he a ha c hc)
  have hi (a) (ha : a ∈ B) : Function.Injective (v a) := by
    dsimp only [v]
    rw [dite_eq_left (hm a ha)]
    exact (P a).orderEmbOfFin (hm a ha) |>.injective
  have hv (a) (ha : a ∈ B) : range (v a) = ↑(P a) := by
    dsimp only [v]
    rw [dite_eq_left (hm a ha), Finset.range_orderEmbOfFin]
  have hp : B.Pairwise fun a b ↦ Disjoint (range (v a)) (range (v b)) := by
    intro a ha b hb hn
    rw [hv _ ha, hv _ hb, Finset.disjoint_coe]
    exact hd (hB ha) (hB hb) hn
  obtain ⟨a, ha, b, hb, hab, heq⟩ := h hb z hz v hi hp
  refine ⟨a, hU (hB ha), b, hU (hB hb), hab, ?_⟩
  intro i j hj
  by_cases hjR : j ∈ R
  · exact congrFun (congrFun (congrArg Prod.snd (he b hb a ha)) i) ⟨j, hjR⟩
  have hjp : j ∈ P a := Finset.mem_sdiff.mpr ⟨hj, hjR⟩
  obtain ⟨k, rfl⟩ := (show j ∈ range (v a) by rw [hv a ha]; exact hjp)
  exact heq _ _

end TopologyByExample.DiamondRows
