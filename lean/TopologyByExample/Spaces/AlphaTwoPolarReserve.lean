/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoPolarBasic
public import TopologyByExample.Axioms.PseudoIntersectionAlephOne

/-!
# Choosing infinitely many points outside earlier layers

If a set keeps infinitely many points outside every layer of a short
almost increasing chain, a single infinite subset meets each layer
only finitely. A pseudointersection gives such a subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.PolarGap

open TwoSidedGap

open Cardinal CardinalCharacteristics

theorem reserve {ι : Type} [LinearOrder ι] (hι : #ι < pseudoIntersectionNumber)
    (U : ι → Set ℕ) (hm : ∀ i j, i ≤ j → (U i \ U j).Finite)
    {D : Set ℕ} (hi : D.Infinite) (h : ∀ i, (D \ U i).Infinite) :
    ∃ P ⊆ D, P.Infinite ∧ ∀ i, (P ∩ U i).Finite := by
  classical
  rcases isEmpty_or_nonempty ι with ho | ha
  · exact ⟨D,Subset.rfl,hi,isEmptyElim⟩
  obtain ⟨a⟩ := ha
  let T (i : ι) := D \ U i
  have hs : HasSFIP (range T) := by
    intro F hf
    rcases F.eq_empty_or_nonempty with rfl | he
    · exact hi.mono (by simp)
    have : Nonempty F := by
      obtain ⟨x,hx⟩ := he
      exact ⟨⟨x,hx⟩⟩
    choose f hF using fun x : F ↦ (show ∃ i, T i = x.val from hf x.property)
    obtain ⟨b,_,hb⟩ := Finset.univ.exists_max_image f Finset.univ_nonempty
    have hc : (⋃ x : F, U (f x) \ U (f b)).Finite :=
      finite_iUnion fun x ↦ hm _ _ (hb x (Finset.mem_univ _))
    refine ((h (f b)).sdiff hc).mono ?_
    intro n hn
    refine mem_iInter₂.mpr fun E hE ↦ ?_
    change n ∈ (⟨E,hE⟩ : F).val
    rw [← hF]
    exact ⟨hn.1.1,fun hx ↦ hn.2 (mem_iUnion.mpr ⟨⟨E,hE⟩,hx,hn.1.2⟩)⟩
  obtain ⟨Q,hQ,hq⟩ := hasPseudoIntersection_of_mk_lt hs (mk_range_le.trans_lt hι)
  have he (i) : (Q \ T i).Finite := almostSubset_iff.mp (hq _ (mem_range_self _))
  refine ⟨Q ∩ D,inter_subset_right,?_,?_⟩
  · exact hQ.inter_of_finite_sdiff ((he a).subset
      (fun _ hn ↦ ⟨hn.1,fun ht ↦ hn.2 ht.1⟩))
  · exact fun i ↦ (he i).subset fun _ hn ↦ ⟨hn.1.1,fun ht ↦ ht.2 hn.2⟩

end TopologyByExample.Alpha.PolarGap
