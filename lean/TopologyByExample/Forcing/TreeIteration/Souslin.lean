/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.SouslinPreserve
public import TopologyByExample.Forcing.TreeIteration.SouslinStep

/-!
# Souslin trees in iterations of tree forcings

If the iterand of a tree iteration decides dense sets of pairs with nodes of a Souslin tree,
then every initial segment of the iteration keeps every normal binary Souslin tree Souslin.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreeIterLocal

variable [TreeIteration.{u}] [TreeIteration.SouslinDecides.{u}] {M : CTM.{u}} {β S : ZFSet.{u}}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}

/-- Decide a dense set of pairs in the iteration, protecting finitely many coordinates. The tree
has to stay Souslin at earlier stages. -/
theorem treeIter_decides (hS : S ∈ M.carrier)
    (hT : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ β → ∀ G (hG : IsGeneric (prev M hξ) G),
      IsBinarySouslinTreeIn (M.extend _ hG).carrier S)
    {W p x₀ : ZFSet.{u}} (hW : W ∈ M.carrier)
    (hm : ∀ d y z, ZFSet.pair d y ∈ W → y ⊆ z → z ∈ S → ZFSet.pair d z ∈ W)
    (hp : p ∈ (csIterPoset M (TreeIteration.spec M) hβ).P)
    (hd : ∀ u, (csIterPoset M (TreeIteration.spec M) hβ).Le u p → ∀ x ∈ S,
      ∃ v, (csIterPoset M (TreeIteration.spec M) hβ).Le v u ∧ ∃ y ∈ S, x ⊆ y ∧
        ZFSet.pair v y ∈ W)
    (n : ℕ) (F : Finset ZFSet.{u}) (hF : ∀ ξ ∈ F, ξ ∈ dom p) (hx : x₀ ∈ S) :
    ∃ x ∈ S, x₀ ⊆ x ∧ ∃ q, Protected M hβ n F p q ∧
      IsPredenseBelow (csIterPoset M (TreeIteration.spec M) hβ)
        (row (csIterPoset M (TreeIteration.spec M) hβ).P W x) q := by
  classical
  let L := TreeIteration.spec M
  let P := csIterPoset M L hβ
  induction F using Finset.strongInductionOn generalizing p x₀ with
  | _ F ih =>
    rcases F.eq_empty_or_nonempty with rfl | hne
    · obtain ⟨v, hv, y, hy, hxy, hvy⟩ := hd p (.refl hp) x₀ hx
      exact ⟨y, hy, hxy, v, ⟨hv, by simp⟩, fun z hz ↦
        ⟨v, ZFSet.mem_sep.mpr ⟨hv.mem_left, hvy⟩, .of_le hz⟩⟩
    let X : Set Ordinal.{u} := {r | ∃ ξ ∈ F, ξ.rank = r}
    have hX : X.Nonempty := by
      obtain ⟨ξ, hξ⟩ := hne
      exact ⟨ξ.rank, ξ, hξ, rfl⟩
    obtain ⟨ξ, hξF, hmin⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) X hX
    have hdξ := hF _ hξF
    have hξβ := ((mem_csIterP L hβ).mp hp).2.2.1 hdξ
    have hξ := csIter_subset_kappa L hβ hξβ
    let δ := insert ξ ξ
    have hδ := succ_mem M hξ
    have hδβ : δ ⊆ β := by
      intro η hη
      rcases ZFSet.mem_insert_iff.mp hη with rfl | h
      · exact hξβ
      exact (csIter_isOrdinal L hβ).isTransitive _ hξβ h
    let E := F.erase ξ
    have hE : ∀ η ∈ E, η ∈ dom p ∧ η ∉ δ := by
      intro η hη
      obtain ⟨hne, h⟩ := Finset.mem_erase.mp hη
      refine ⟨hF η h, fun h' ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp h' with he | he
      · exact hne he
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) X
        ⟨η, h, rfl⟩ (hmin ▸ ZFSet.rank_lt_of_mem he)
    obtain ⟨x, hx, hx0, q, hq, hk, hpr⟩ := souslin_step (hξ := hξ) hp hdξ n E hE hS
      (hT ξ hξ hξβ) hW hm (fun t ht y hy ↦ by
        obtain ⟨hu, hur, hup, -⟩ := csIterConcat_props L hδ hβ hδβ ht.mem_left hp ht
        have hdom := ((csIterPoset_le_iff L hβ).mp hup).2.2.1
        obtain ⟨x, hx, hyx, v, ⟨hv, hk⟩, hpr⟩ := ih E (Finset.erase_ssubset hξF) hu
          (fun w hw ↦ hd w (hw.trans hup)) (fun η h ↦ hdom (hE η h).1) hy
        have hle := csIter_le_restrict L hδ hβ hv
        rw [hur] at hle
        have hk' : Protected M hβ n E p v := by
          refine ⟨hv.trans hup, fun η hη hηE G hG hg ↦ ?_⟩
          have h := hk η hη hηE G hG hg
          rw [concat_apply ((mem_csIterP L hβ).mp hp).2.1 ((mem_csIterP L hβ).mp hu).2.1
            (hE η hηE).1 (hE η hηE).2] at h
          exact h
        refine ⟨x, hx, hyx, _, hle, ?_⟩
        unfold branches
        exact ZFSet.mem_sep.mpr ⟨hle.mem_left, v, hv.mem_left, rfl, hk', hpr⟩) hx
    refine ⟨x, hx, hx0, q, ⟨hq.1, fun η hη hmem ↦ ?_⟩, hpr⟩
    by_cases he : η = ξ
    · subst η
      exact hk
    exact hq.2 η hη (Finset.mem_erase.mpr ⟨he, hmem⟩)

/-- Every initial segment of the iteration keeps normal binary Souslin trees Souslin. -/
theorem treeIter_preserves_binarySouslinTree (M : CTM.{u}) {β S : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (TreeIteration.spec M) hβ) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier S := by
  induction hr : β.rank using WellFoundedLT.induction generalizing β G with
  | ind r ih =>
    refine treeIter_preserves_of_souslinDense M hβ hS hT (fun p τ hp hτ hmax n F hF x₀ hx ↦ ?_) hG
    let P := csIterPoset M (TreeIteration.spec M) hβ
    let W := ZFSet.pairSep (fun d x ↦ ∃ a ∈ S, a ⊆ x ∧ ForcesMem P d (check P.one a) τ) P.P S
    have hW : W ∈ M.carrier := pairSep_mem
      ((DefinablePred.bex_const M.model.trans hS ((PureDelta0.subset 0 2).toDefinablePred.and
        (hτ.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun _ _ ↦ Iff.rfl) P.P_mem hS
    have hWi {d x} : ZFSet.pair d x ∈ W ↔ d ∈ P.P ∧ x ∈ S ∧
        ∃ a ∈ S, a ⊆ x ∧ ForcesMem P d (check P.one a) τ := by
      constructor
      · intro h
        obtain ⟨_, hd, _, hx, he, h⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨hd, hx, h⟩
      exact fun ⟨hd, hx, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hd, _, hx, rfl, h⟩
    obtain ⟨x, hx, hx0, q, ⟨hq, hk⟩, hpr⟩ := treeIter_decides (hβ := hβ) hS
      (fun ξ hξ hξβ H hH ↦ ih ξ.rank (hr ▸ ZFSet.rank_lt_of_mem hξβ) _ hH rfl) hW
      (fun d y z h hyz hz ↦
        let ⟨hd, _, a, ha, hay, h⟩ := hWi.mp h
        hWi.mpr ⟨hd, hz, a, ha, fun _ h ↦ hyz (hay h), h⟩) hp (fun u hu x hx ↦ by
        obtain ⟨v, hv, a, ha, hc, hf⟩ := hmax u hu x hx
        rcases hc with h | h
        · exact ⟨v, hv, x, hx, fun _ h ↦ h, hWi.mpr ⟨hv.mem_left, hx, a, ha, h, hf⟩⟩
        · exact ⟨v, hv, a, ha, h, hWi.mpr ⟨hv.mem_left, ha, a, ha, fun _ h ↦ h, hf⟩⟩) n F hF hx
    refine ⟨x, hx, hx0, q, hq, hk, fun v hv ↦ ?_⟩
    obtain ⟨d, hd, hc⟩ := hpr v hv
    exact ⟨d, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hd).1,
      (hWi.mp (ZFSet.mem_sep.mp hd).2).2.2⟩, hc⟩

end TopologyByExample.Forcing
