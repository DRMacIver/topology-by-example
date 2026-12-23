/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Limit
import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# Pure truth for iterations with coherent countable supports

In an iteration of iterands with guides every event at a cut `k` is decided, from every earlier cut
`i` containing the base, by a condition which extends a given one only below `i` and which takes its
guides between `i` and `k` from a pattern.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel

namespace GuideData

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D : GuideData M} {i k U s t : ZFSet.{u}}

/-- The countable chain condition at every cut which contains the base. -/
theorem IsIteration.tailCCC (hD : D.IsIteration) (hk : D.Cut k) (hb : D.b ⊆ k) : D.TailCCC k :=
  (hD.good hk).tailCCC hk hb hD.chain

/-- Two ordinals below an ordinal have an upper bound below it. -/
theorem exists_upper {a b : ZFSet.{u}} (hk : ZFSet.IsOrdinal k) (ha : a ∈ k) (hb : b ∈ k) :
    ∃ c ∈ k, a ⊆ c ∧ b ⊆ c := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (hk.mem ha) (hk.mem hb) with h | rfl | h
  · exact ⟨b, hb, (hk.mem hb).isTransitive _ h, fun _ h ↦ h⟩
  · exact ⟨a, ha, fun _ h ↦ h, fun _ h ↦ h⟩
  · exact ⟨a, ha, fun _ h ↦ h, (hk.mem ha).isTransitive _ h⟩

/-- A limit cut with a countable cofinal set is the limit of an increasing sequence of cuts which
starts at a given cut. -/
theorem exists_cutSequence (hk : D.Cut k) (hlim : ∀ j ∈ k, insert j j ∈ k) (hi : i ∈ k)
    {C : ZFSet.{u}} (hC : C ∈ M) (hCk : C ⊆ k) (hCc : IsCountableIn M C)
    (hcof : ∀ j ∈ k, ∃ a ∈ C, j ⊆ a) : ∃ f, D.CutSequence k f ∧ apply f (zfNat 0) = i := by
  rcases (isCountableIn_iff_empty_or_surj hC).mp hCc with rfl | ⟨g, hg, hgf, hgs⟩
  · obtain ⟨a, ha, -⟩ := hcof i hi
    exact (ZFSet.notMem_empty a ha).elim
  have hR : Definable3 M fun n x y ↦ x ⊆ y ∧ apply g n ⊆ y := by gadef D
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable hk.mem hi hR fun n hn x hx ↦
    exists_upper hk.ord hx (hCk (apply_mem_codomain hgf hn))
  refine ⟨f, ⟨hk, hf, hff, fun n ↦ (hfs _ (zfNat_mem_omega n)).1, fun ξ hξ ↦ ?_⟩, hf0⟩
  obtain ⟨a, ha, hξa⟩ := hcof _ (hlim ξ hξ)
  obtain ⟨m, hm, hma⟩ := hgs a ha
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hgf) hma
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  exact ⟨n + 1, (hfs _ hm).2 (hξa (ZFSet.mem_insert _ _))⟩

/-- **Pure truth.** In an iteration of iterands with guides pure truth holds between any two cuts
which contain the base. -/
theorem IsIteration.pureTruth (hD : D.IsIteration) (hk : D.Cut k) (hb : D.b ⊆ i) (hi : D.Cut i)
    (hik : i ⊆ k) : D.PureTruth i k := by
  have hg := hD.good D.cut_top
  induction k using ZFSet.inductionOn generalizing i with
  | h k ih =>
    rcases ZFSet.IsOrdinal.mem_trichotomous hi.ord hk.ord with h | rfl | h
    · have hbk := hb.trans hik
      by_cases hlim : ∀ j ∈ k, insert j j ∈ k
      · by_cases hcof : ∃ C ∈ M, C ⊆ k ∧ IsCountableIn M C ∧ ∀ j ∈ k, ∃ a ∈ C, j ⊆ a
        · obtain ⟨C, hC, hCk, hCc, hcof⟩ := hcof
          obtain ⟨f, S, hf0⟩ := exists_cutSequence hk hlim h hC hCk hCc hcof
          have hbn (n : ℕ) : D.b ⊆ apply f (zfNat n) :=
            (hf0 ▸ hb : D.b ⊆ apply f (zfNat 0)).trans (S.monotone n.zero_le)
          exact pureTruth_of_sequence hg hb S hf0 (fun n ↦ hD.tailCCC (S.cut_apply n) (hbn n))
            fun n ↦ ih _ (S.apply_mem _) (S.cut_apply _) (hbn n) (S.cut_apply n) (S.mono n)
        · refine pureTruth_of_bounded hg hk (hD.tailCCC hk hbk) hb fun C hC hCk hCc ↦ ?_
          push Not at hcof
          obtain ⟨j, hj, hjC⟩ := hcof C hC hCk hCc
          obtain ⟨c, hc, hjc, hic⟩ := exists_upper hk.ord hj h
          refine ⟨c, hc, hic, fun a ha ↦ hjc ?_, ih c hc (hk.of_mem hc) hb hi hic⟩
          rcases ZFSet.IsOrdinal.mem_trichotomous (hk.ord.mem (hCk ha)) (hk.ord.mem hj) with
            h' | rfl | h'
          · exact h'
          · exact (hjC _ ha fun _ h ↦ h).elim
          · exact (hjC a ha ((hk.ord.mem (hCk ha)).isTransitive _ h')).elim
      · push Not at hlim
        obtain ⟨j, hj, hjk⟩ := hlim
        have hjc := hk.of_mem hj
        obtain rfl : k = insert j j := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ hjc.ord) hk.ord with
            h' | h' | h'
          · exact (hjk h').elim
          · exact h'.symm
          · rcases ZFSet.mem_insert_iff.mp h' with rfl | h'
            · exact (ZFSet.mem_irrefl _ hj).elim
            · exact (ZFSet.mem_asymm hj h').elim
        have hij : i ⊆ j := by
          rcases ZFSet.mem_insert_iff.mp h with rfl | h
          · exact fun _ h ↦ h
          · exact hjc.ord.isTransitive _ h
        have hbj := hb.trans hij
        have hcj := hD.tailCCC hjc hbj
        exact PureTruth.trans hg hk hjc hb hij (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hcj
          (ih j hj hjc hb hi hij)
          (hD.pureTruth_succ hbj (hk.subset hj) hcj (hD.tailCCC hk hbk))
    · exact pureTruth_refl hg
    · exact (ZFSet.mem_irrefl k (hik h)).elim

/-- Pure truth, stated for one event `U` at the cut `k`. The condition `q` agrees below `i` with a
condition stronger than `s`, takes its guides between `i` and `k` from a pattern extending `t`, and
together with the rest of this pattern it either rejects `U` or has members of `U` predense below
it. -/
theorem IsIteration.exists_pure (hD : D.IsIteration) (hk : D.Cut k) (hb : D.b ⊆ i) (hi : D.Cut i)
    (hik : i ⊆ k) (hU : U ∈ M) (hs : s ∈ D.conds i) (ht : D.Tail i t) :
    ∃ q ∈ D.conds k, D.Le (restrict q i) s ∧ ∃ t', D.Tail i t' ∧ t ⊆ t' ∧ Along i q t' ∧
      (D.Rejects k U q (above t' k) ∨
        ∀ p ∈ D.conds k, D.Le p q → ∀ w, D.Tail k w → above t' k ⊆ w →
          ∃ p' ∈ D.conds k, D.Le p' p ∧ ∃ w', D.Tail k w' ∧ w ⊆ w' ∧ D.Below k U p' w') := by
  have hg := hD.good D.cut_top
  obtain ⟨s', -, hle, t', ht', htt, h⟩ := hD.pureTruth hk hb hi hik U hU s hs t ht
  rcases h with ⟨q, hq, rfl, ha, hr⟩ | ⟨q, hq, rfl, ha, hr⟩
  · exact ⟨q, hq, hle, t', ht', htt, ha, .inl hr⟩
  · refine ⟨q, hq, hle, t', ht', htt, ha, .inr fun p hp hpq w hw htw ↦ ?_⟩
    have h := hr p hp hpq w hw.1 hw.2 htw
    rw [below_perp_iff hg hp hw] at h
    unfold Rejects at h
    push Not at h
    obtain ⟨p', hp', h₁, w', hw', h₂, h₃, h₄⟩ := h
    exact ⟨p', hp', h₁, w', ⟨hw', h₂⟩, h₃, h₄⟩

end GuideData

end TopologyByExample.Forcing.EightModels

end
