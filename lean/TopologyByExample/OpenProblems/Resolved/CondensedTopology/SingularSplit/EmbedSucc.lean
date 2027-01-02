/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.EmbedIter
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The successor step for restricted iterations

If the restricted stage `β` is a complete suborder and the local conditions hold at `β`, then the
generic filters of the stage `β + 1` restrict to generic filters of the restricted stage. The
filter of the large iterand meets every predense set of the small iterand in the small extension.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Embed.Iter

open Forcing Forcing.TransitiveModel Project

variable {M : CTM.{u}} {S J : Iter M} {β p w x y : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The iterand of a stage is a preorder with largest element `∅`. -/
theorem rel_preorder (J : Iter M) (hβ : β ∈ J.I.L) {K : Set ZFSet.{u}}
    (hK : IsGeneric (J.at' (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (∀ x ∈ J.I.W, ZFSet.pair x x ∈ J.rel β K) ∧ (∀ x ∈ J.I.W, ZFSet.pair x ∅ ∈ J.rel β K) ∧
      ∀ x y z, ZFSet.pair x y ∈ J.rel β K → ZFSet.pair y z ∈ J.rel β K →
        ZFSet.pair x z ∈ J.rel β K :=
  (J.I.iter_isPreorder_iff J.mem J.func (ZFSet.mem_insert_of_mem _ hβ)
    (apply_mem_codomain J.func hβ)).1 (J.I.good_preorder (J.good β hβ)) K hK

/-- The values at `β` of the conditions in a filter. -/
def coord (G : Set ZFSet.{u}) (β : ZFSet.{u}) : Set ZFSet.{u} :=
  {ξ | ∃ p ∈ G, ZFSet.pair β ξ ∈ p}

section

variable {hα : insert β β ∈ insert J.I.L J.I.L} (hβ : β ∈ J.I.L)
  (hG : IsGeneric (J.at' hα) G)

include hG

theorem coord_subset (hx : x ∈ coord G β) : x ∈ J.I.W := by
  obtain ⟨p, hp, h⟩ := hx
  exact (ZFSet.pair_mem_prod.1 (((J.I.mem_conds (J.I.stage_mem hα)).1 (hG.subset hp)).2.1 h)).2

theorem mem_coord_iff : x ∈ J.I.coord (genericSet (J.at' hα) G) β ↔ x ∈ coord G β := by
  rw [J.I.mem_coord hG.subset]
  exact ⟨And.right, fun h ↦ ⟨coord_subset hG h, h⟩⟩

include hβ

theorem res_generic : IsGeneric (J.at' (ZFSet.mem_insert_of_mem _ hβ)) (J.I.res G β) :=
  J.I.iter_generic_restrict J.mem J.func hα (ZFSet.mem_insert_of_mem _ hβ)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG

theorem coord_up (hx : x ∈ coord G β) (hy : y ∈ J.I.W)
    (h : ZFSet.pair x y ∈ J.rel β (J.I.res G β)) : y ∈ coord G β :=
  (mem_coord_iff hG).1 ((J.I.coord_succ (hβ := hβ) (J.good β hβ) hG (res_generic hβ hG)).1 x
    ((mem_coord_iff hG).2 hx) y hy h)

theorem coord_directed (hx : x ∈ coord G β) (hy : y ∈ coord G β) :
    ∃ z ∈ coord G β, ZFSet.pair z x ∈ J.rel β (J.I.res G β) ∧
      ZFSet.pair z y ∈ J.rel β (J.I.res G β) := by
  obtain ⟨z, hz, h⟩ := (J.I.coord_succ (hβ := hβ) (J.good β hβ) hG (res_generic hβ hG)).2.1 x
    ((mem_coord_iff hG).2 hx) y ((mem_coord_iff hG).2 hy)
  exact ⟨z, (mem_coord_iff hG).1 hz, h⟩

/-- The iterand of the extension belongs to the extension. -/
theorem rel_mem : J.rel β (J.I.res G β) ∈ (M.extend _ (res_generic hβ hG)).carrier :=
  J.I.eval_mem_ext (N := (M.extend _ (res_generic hβ hG)).carrier)
    (subset_genericExtension _ (res_generic hβ hG).one_mem) (apply_mem_codomain J.func hβ)
    (genericSet_mem_genericExtension _ (res_generic hβ hG).toIsFilter)

/-- The filter of the iterand meets the predense sets of the extension. -/
theorem coord_meets {B : ZFSet.{u}} (hB : B ∈ (M.extend _ (res_generic hβ hG)).carrier)
    (hBW : B ⊆ J.I.W)
    (hb : ∀ y ∈ J.I.W, ∃ b ∈ B, Joined J.I.W (J.rel β (J.I.res G β)) b y) :
    ∃ b ∈ B, b ∈ coord G β := by
  have hK := res_generic hβ hG
  have hR := rel_mem hβ hG
  have hW := subset_genericExtension _ hK.one_mem J.I.W_mem
  have hD : ZFSet.sep (fun d ↦ ∃ b ∈ B, ZFSet.pair d b ∈ J.rel β (J.I.res G β)) J.I.W ∈
      (M.extend _ hK).carrier := sep_mem_of_definable (by zfdef) hW
  obtain ⟨z, hz, hzD⟩ := (J.I.coord_succ (hβ := hβ) (J.good β hβ) hG hK).2.2 _ hD fun y hy ↦ by
    obtain ⟨b, hb, z, hz, h1, h2⟩ := hb y hy
    exact ⟨z, ZFSet.mem_sep.2 ⟨hz, b, hb, h1⟩, hz, h2⟩
  obtain ⟨-, b, hb, h⟩ := ZFSet.mem_sep.1 hzD
  exact ⟨b, hb, coord_up hβ hG ((mem_coord_iff hG).1 hz) (hBW hb) h⟩

/-- A condition of a successor stage belongs to the filter if its two parts do. -/
theorem mem_of_split (hw : w ∈ J.I.conds (insert β β)) (hr : restrict w β ∈ G)
    (hc : β ∈ dom w → apply w β ∈ coord G β) : w ∈ G := by
  have hM := J.I.stage_mem hα
  have hfun := ((J.I.mem_conds hM).1 hw).2.2.1
  have hsub := J.I.stage_subset hα
  have key (c : ZFSet.{u}) (hcG : c ∈ G) (hcw : (J.at' hα).Le c (restrict w β))
      (hlast : β ∈ dom w → ∃ g, (J.at' hα).Le c g ∧ ZFSet.pair β (apply w β) ∈ g) : w ∈ G := by
    refine hG.upward hcG hw ?_
    obtain ⟨h1, -, h3, h4⟩ := (J.I.mem_le_iff hsub hM).1 hcw
    refine (J.I.mem_le_iff hsub hM).2 ⟨h1, hw, fun γ hγ ↦ ?_, fun γ hγ hgood ↦ ?_⟩
    all_goals
      have hγα := J.I.mem_dom_or_lt hα hw hγ
      rcases ZFSet.mem_insert_iff.1 hγα with rfl | hγβ
    · obtain ⟨g, hcg, hg⟩ := hlast hγ
      exact ((J.I.mem_le_iff hsub hM).1 hcg).2.2.1 (mem_dom.2 ⟨_, hg⟩)
    · refine h3 (mem_dom.2 ⟨apply w γ, mem_restrict.2 ⟨pair_apply_mem hfun hγ, γ, hγβ, _, rfl⟩⟩)
    · obtain ⟨g, hcg, hg⟩ := hlast hγ
      obtain ⟨-, hgP, -, h⟩ := (J.I.mem_le_iff hsub hM).1 hcg
      have h := h γ (mem_dom.2 ⟨_, hg⟩) hgood
      rwa [apply_eq_of_mem ((J.I.mem_conds hM).1 hgP).2.2.1 hg] at h
    · have hm : ZFSet.pair γ (apply w γ) ∈ restrict w β :=
        mem_restrict.2 ⟨pair_apply_mem hfun hγ, γ, hγβ, _, rfl⟩
      have h := h4 γ (mem_dom.2 ⟨_, hm⟩) hgood
      rwa [apply_eq_of_mem (isFunction_restrict hfun) hm] at h
  by_cases hd : β ∈ dom w
  · obtain ⟨g, hg, h⟩ := hc hd
    obtain ⟨c, hcG, h1, h2⟩ := hG.directed hr hg
    exact key c hcG h1 fun _ ↦ ⟨g, h2, h⟩
  · exact key _ hr (.refl (hG.subset hr)) fun h ↦ (hd h).elim

end

/-- **The successor step.** Generic filters of the stage `β + 1` restrict to generic filters of the
restricted stage, if the restricted stage `β` is a complete suborder and the local conditions hold
for the filter at the stage `β`. -/
theorem Sub.generic_succ (h : Sub S J) (hβ : β ∈ J.I.L) (hα : insert β β ∈ insert J.I.L J.I.L)
    (hF : Full (S.at' (h.stage (ZFSet.mem_insert_of_mem _ hβ)))
      (J.at' (ZFSet.mem_insert_of_mem _ hβ)))
    (hl : ∀ p ∈ S.I.conds (insert β β), ∀ q ∈ S.I.conds (insert β β),
      ((J.at' hα).Le p q ↔ (S.at' (h.stage hα)).Le p q))
    (hG : IsGeneric (J.at' hα) G)
    (hloc : Local S J (h.stage (ZFSet.mem_insert_of_mem _ hβ)) (J.I.res G β)) :
    IsGeneric (S.at' (h.stage hα)) (part (S.at' (h.stage hα)) G) := by
  have hβ' := ZFSet.mem_insert_of_mem J.I.L hβ
  have hSβ := h.index hβ
  have hαM := J.I.stage_mem hα
  have hβM := J.I.stage_mem hβ'
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hK := res_generic hβ hG
  have hK₀ : IsGeneric (S.at' (h.stage hβ')) (S.I.res (J.I.res G β) β) := hF.generic hK
  have hsub := h.conds hα
  have hv : M.carrier ⊆ (M.extend _ hK₀).carrier := subset_genericExtension _ hK₀.one_mem
  have hW := hv S.I.W_mem
  have hR : S.rel β (S.I.res (J.I.res G β) β) ∈ (M.extend _ hK₀).carrier :=
    S.I.eval_mem_ext (N := (M.extend _ hK₀).carrier) hv (apply_mem_codomain S.func hSβ)
      (genericSet_mem_genericExtension _ hK₀.toIsFilter)
  have hg : genericSet (S.at' (h.stage hβ')) (S.I.res (J.I.res G β) β) ∈
      (M.extend _ hK₀).carrier := genericSet_mem_genericExtension _ hK₀.toIsFilter
  have hup : (M.extend _ hK₀).carrier ⊆ (M.extend _ hK).carrier := hF.extension_subset hK
  -- small codes of the filter
  have hmeet (B : ZFSet.{u}) (hB : B ∈ (M.extend _ hK₀).carrier) (hBW : B ⊆ S.I.W)
      (hb : ∀ y ∈ S.I.W, ∃ b ∈ B, Joined S.I.W (S.rel β (S.I.res (J.I.res G β) β)) b y) :
      ∃ b ∈ B, b ∈ coord G β :=
    coord_meets hβ hG (hup hB) (fun _ hx ↦ h.W (hBW hx)) (hloc.predense hK₀ B hB hBW hb)
  have hwG (w : ZFSet.{u}) (hw : w ∈ S.I.conds (insert β β))
      (hr : restrict w β ∈ S.I.res (J.I.res G β) β)
      (hc : β ∈ dom w → apply w β ∈ coord G β) : w ∈ G :=
    mem_of_split hβ hG (hsub hw) hr.1.1 hc
  have hmemG (p : ZFSet.{u}) (hp : p ∈ G) (hpS : p ∈ S.I.conds (insert β β)) :
      restrict p β ∈ S.I.res (J.I.res G β) β :=
    ⟨J.I.restrict_mem_res J.mem J.func hG hs hβ' hp, S.I.restrict_mem_conds hαM hβM hs hpS⟩
  have hval (p : ZFSet.{u}) (hp : p ∈ G) (hd : β ∈ dom p) : apply p β ∈ coord G β :=
    ⟨p, hp, pair_apply_mem ((J.I.mem_conds hαM).1 (hG.subset hp)).2.2.1 hd⟩
  obtain ⟨hrefl, -, htrans⟩ := S.rel_preorder hSβ hK₀
  refine ⟨⟨fun _ hp ↦ hp.2, ⟨hG.one_mem, S.I.empty_mem_conds hαM⟩, fun p q hp hq hle ↦
    ⟨hG.upward hp.1 (hsub hq) ((hl p hp.2 q hq).2 hle), hq⟩, fun p q hp hq ↦ ?_⟩, fun D hD hd ↦ ?_⟩
  · obtain ⟨R, hRe⟩ : ∃ R, R = S.rel β (S.I.res (J.I.res G β) β) := ⟨_, rfl⟩
    rw [← hRe] at hR hmeet hrefl htrans
    have hpV := hv (trans (S.I.conds_mem hαM) hp.2)
    have hqV := hv (trans (S.I.conds_mem hαM) hq.2)
    have hβV := hv hβM
    have hB : ZFSet.sep (fun z ↦ ((β ∈ dom p → ZFSet.pair z (apply p β) ∈ R) ∧
        (β ∈ dom q → ZFSet.pair z (apply q β) ∈ R)) ∨
        (β ∈ dom p ∧ ¬ ∃ t ∈ S.I.W, ZFSet.pair t z ∈ R ∧ ZFSet.pair t (apply p β) ∈ R) ∨
        (β ∈ dom q ∧ ¬ ∃ t ∈ S.I.W, ZFSet.pair t z ∈ R ∧ ZFSet.pair t (apply q β) ∈ R))
        S.I.W ∈ (M.extend _ hK₀).carrier := sep_mem_of_definable (by zfdef) hW
    obtain ⟨b, hb, hbG⟩ := hmeet _ hB ZFSet.sep_subset fun y hy ↦ by
      by_cases h1 : β ∈ dom p → Joined S.I.W R y (apply p β)
      · obtain ⟨y', hy', hyy, hyp⟩ : ∃ y' ∈ S.I.W, ZFSet.pair y' y ∈ R ∧
            (β ∈ dom p → ZFSet.pair y' (apply p β) ∈ R) := by
          by_cases hdp : β ∈ dom p
          · obtain ⟨y', hy', h2, h3⟩ := h1 hdp
            exact ⟨y', hy', h2, fun _ ↦ h3⟩
          · exact ⟨y, hy, hrefl y hy, fun h ↦ (hdp h).elim⟩
        by_cases h2 : β ∈ dom q → Joined S.I.W R y' (apply q β)
        · obtain ⟨z, hz, hzy, hzq⟩ : ∃ z ∈ S.I.W, ZFSet.pair z y' ∈ R ∧
              (β ∈ dom q → ZFSet.pair z (apply q β) ∈ R) := by
            by_cases hdq : β ∈ dom q
            · obtain ⟨z, hz, h2, h3⟩ := h2 hdq
              exact ⟨z, hz, h2, fun _ ↦ h3⟩
            · exact ⟨y', hy', hrefl y' hy', fun h ↦ (hdq h).elim⟩
          exact ⟨z, ZFSet.mem_sep.2 ⟨hz, .inl ⟨fun h ↦ htrans _ _ _ hzy (hyp h), hzq⟩⟩, z, hz,
            hrefl z hz, htrans _ _ _ hzy hyy⟩
        · obtain ⟨hdq, h2⟩ := Classical.not_imp.1 h2
          exact ⟨y', ZFSet.mem_sep.2 ⟨hy', .inr (.inr ⟨hdq, h2⟩)⟩, y', hy', hrefl y' hy', hyy⟩
      · obtain ⟨hdp, h1⟩ := Classical.not_imp.1 h1
        exact ⟨y, ZFSet.mem_sep.2 ⟨hy, .inr (.inl ⟨hdp, h1⟩)⟩, y, hy, hrefl y hy, hrefl y hy⟩
    obtain ⟨hbW, hb⟩ := ZFSet.mem_sep.1 hb
    have hj (r : ZFSet.{u}) (hr : r ∈ part (S.at' (h.stage hα)) G) (hdr : β ∈ dom r) :
        Joined S.I.W R b (apply r β) := by
      obtain ⟨z, hz, h1, h2⟩ := coord_directed hβ hG hbG (hval r hr.1 hdr)
      exact hRe ▸ hloc.joined b hbW _ (S.value_mem (h.stage hα) hr.2 hdr)
        ⟨z, coord_subset hG hz, h1, h2⟩
    rcases hb with ⟨h1, h2⟩ | ⟨hdp, hn⟩ | ⟨hdq, hn⟩
    · rw [hRe] at h1 h2
      obtain ⟨w, hw, hwr, hwb, hwp, hwq⟩ := S.I.exists_ext (hb := S.mem) (hbf := S.func)
        (hβ := hSβ) (hα := h.stage hα) hK₀ hp.2 hq.2 (hmemG p hp.1 hp.2) (hmemG q hq.1 hq.2)
        hbW h1 h2
      refine ⟨w, ⟨hwG w hw hwr fun _ ↦ ?_, hw⟩, hwp, hwq⟩
      rwa [apply_eq_of_mem ((S.I.mem_conds hαM).1 hw).2.2.1 hwb]
    · exact (hn (hj p hp hdp)).elim
    · exact (hn (hj q hq hdq)).elim
  · obtain ⟨g, hge⟩ : ∃ g, g = genericSet (S.at' (h.stage hβ')) (S.I.res (J.I.res G β) β) :=
      ⟨_, rfl⟩
    have hmg (r : ZFSet.{u}) : r ∈ g ↔ r ∈ S.I.res (J.I.res G β) β := by
      rw [hge, mem_genericSet hK₀.subset]
    rw [← hge] at hg
    have hDV := hv hD
    have hcV := hv (S.I.conds_mem hαM)
    have hβV := hv hβM
    have hB : ZFSet.sep (fun z ↦ ∃ d ∈ D, d ∈ S.I.conds (insert β β) ∧ restrict d β ∈ g ∧
        ZFSet.pair β z ∈ d) S.I.W ∈ (M.extend _ hK₀).carrier :=
      sep_mem_of_definable (by zfdef) hW
    obtain ⟨b, hb, hbG⟩ := hmeet _ hB ZFSet.sep_subset fun y hy ↦ by
      obtain ⟨hq, hqr, -⟩ := S.I.insert_spec (book := S.b) hSβ (S.I.empty_mem_conds hβM) hy
      obtain ⟨d, hdD, hdq, hdK⟩ := S.I.exists_mem_dense_of_restrict S.mem S.func
        (hα := h.stage hα) (hβ := h.stage hβ') hs hK₀ hq (hqr.symm ▸ hK₀.one_mem) hD hd
      obtain ⟨z, hz, hzy⟩ := S.I.last_rel (hβ := hSβ) hK₀ (S.good β hSβ) hdq hdK
        (ZFSet.mem_insert _ _)
      have hzW := (S.I.mem_eval.1 hzy).1
      exact ⟨z, ZFSet.mem_sep.2 ⟨hzW, d, hdD, hdq.mem_left, (hmg _).2 hdK, hz⟩, z, hzW,
        hrefl z hzW, hzy⟩
    obtain ⟨-, d, hdD, hdS, hdr, hdb⟩ := ZFSet.mem_sep.1 hb
    refine ⟨d, ⟨hwG d hdS ((hmg _).1 hdr) fun _ ↦ ?_, hdS⟩, hdD⟩
    rwa [apply_eq_of_mem ((S.I.mem_conds hαM).1 hdS).2.2.1 hdb]

assert_standard_axioms Sub.generic_succ

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Embed.Iter
