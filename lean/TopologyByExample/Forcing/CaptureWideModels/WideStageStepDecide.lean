/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageAnswers

/-!
# `GuideFixed`-free single-step `Answers` for `PairIter`

Mirroring `CapturePure/OneStep.lean` and `CaptureBranch/Answers.lean` for
pattern-guided extra-vertex iterations `PairIter C B f (insert j j)`:

1. `PairIter.answers_step_of_decide`: proves `Answers (K.stage j hj) K` from
   a single guide-indexed decision principle (no `GuideFixed` assumption!),
   covering Laver-fan (`L`), Case 1 Souslin-tree (`S`), and Case 2 Borel
   (`C_l ↾ B`) successor steps uniformly.
2. `PairIter.answers_succ_of_decide`: combines `answers_step_of_decide`,
   `PairIter.answers_compose`, and `PairIter.answers_self` to lift
   `∀ m ⊆ j, Answers J (K.stage j hj)` to `∀ m ⊆ insert j j, Answers J K`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureEvents CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {j f : ZFSet.{u}}

namespace PairIter

/-- Helper: build a `Valid (insert j j)` condition by inserting `(j, e)` into
a `Valid j` condition `u`, with `restrict = u` and matching guide on `{j}`. -/
theorem matches_insert_one (hj : j ∈ C.κ) {u n ξ s : ZFSet.{u}}
    (hu : C.Valid j u) (hn : n ∈ C.indices) (hξ : ξ ∈ aleph1In M.carrier)
    (hsn : ZFSet.pair j n ∈ s) :
    let u' := insert (ZFSet.pair j (ZFSet.pair n ξ)) u
    u' ∈ C.pool (insert j j) ∧
    restrict u' j = u ∧
    CaptureIteration.Plan.Matches j (insert j j) s u' C.indices := by
  have he : ZFSet.pair n ξ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hn, hξ⟩
  have hu' := PairStageData.valid_insert_entry_pub hj hu he
  have hres : restrict (insert (ZFSet.pair j (ZFSet.pair n ξ)) u) j = u := by
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨hz1, l, hl, y, heq⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_insert_iff.mp hz1 with h | h
      · exact (ZFSet.mem_irrefl j (((ZFSet.pair_inj.mp (heq.symm.trans h)).1) ▸ hl)).elim
      · exact h
    · obtain ⟨l, y, rfl⟩ := hu.fn.1 z hz
      exact pair_mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, hu.bound (mem_dom.mpr ⟨y, hz⟩)⟩
  have hmt : CaptureIteration.Plan.Matches j (insert j j) s
      (insert (ZFSet.pair j (ZFSet.pair n ξ)) u) C.indices := by
    intro z hz
    obtain ⟨hzg, l, hl, m, heq⟩ := mem_restrict.mp hz
    have hlj : l = j := (ZFSet.mem_insert_iff.mp (ZFSet.mem_sdiff.mp hl).1).resolve_right
      (ZFSet.mem_sdiff.mp hl).2
    rw [hlj] at heq
    rw [heq] at hzg
    obtain ⟨_, η, hη⟩ := pair_mem_guide.mp hzg
    rcases ZFSet.mem_insert_iff.mp hη with h | h
    · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp h
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
      exact heq ▸ hsn
    · exact (ZFSet.mem_irrefl j (hu.bound (mem_dom.mpr ⟨ZFSet.pair m η, h⟩))).elim
  exact ⟨mem_pool.mpr hu', hres, hmt⟩

/-- `GuideFixed`-free pure answers across a single successor step
`j → insert j j`: it suffices that for every guide index `n ∈ C.indices`,
every prefix generic `G`, every `K.poset`-code `E`, and every `t ∈ T`,
some condition `(a, insert (j, (n, ξ)) u)` with `(a, u) ∈ G` forces either
`E` or `opposite K.poset T E` at `t` (exactly matching `CapturePure/OneStep`
and `CaptureBranch/Answers`). -/
theorem answers_step_of_decide (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    (hSafeK : K.Safe)
    (hdecide : ∀ n ∈ C.indices, ∀ G, IsGeneric (K.stage j hj).poset G →
      ∀ T E t, T ∈ M.carrier → t ∈ T → Code K.poset T E →
        (∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ ∃ ξ ∈ aleph1In M.carrier,
          CaptureEvents.Forces K.poset E
            (ZFSet.pair a (insert (ZFSet.pair j (ZFSet.pair n ξ)) u)) t) ∨
        (∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ ∃ ξ ∈ aleph1In M.carrier,
          CaptureEvents.Forces K.poset (opposite K.poset T E)
            (ZFSet.pair a (insert (ZFSet.pair j (ZFSet.pair n ξ)) u)) t)) :
    Answers (K.stage j hj) K := by
  let I := K.stage j hj
  have hsub : j ⊆ insert j j := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hjK : j ∈ C.κ := K.sub hj
  intro s hs G hG T E t hT ht hE
  obtain ⟨n, hn, hsn⟩ := hs.value hjK (ZFSet.mem_irrefl j)
  obtain ⟨A, D⟩ := K.decision hE.mem (TransitiveModel.trans hT ht)
  obtain ⟨y, hy, hys, hd⟩ := hSafeK.spans (hs.tail I.mem K.mem hsub) D
  let E_y := ZFSet.sep (fun z ↦ ∃ p ∈ K.poset.P, ∃ t' ∈ T, z = ZFSet.pair p t' ∧
    ∃ w ∈ (C.sys.tail K.mem).P, w ⊆ y ∧ At E (ZFSet.pair p w) t') (ZFSet.prod K.poset.P T)
  have hEy_mem : E_y ∈ M.carrier := by
    have _ := K.poset.P_mem; have _ := hT; have _ := hE.mem
    have _ := (C.sys.tail K.mem).P_mem
    have _ := TransitiveModel.trans (C.sys.tail K.mem).P_mem hy
    exact sep_mem_of_definable (by zfdef [def_at]) (prod_mem K.poset.P_mem hT)
  have hEy_code : Code K.poset T E_y := by
    refine ⟨hEy_mem, ZFSet.sep_subset, fun p q t' hle hat ↦ ?_⟩
    obtain ⟨_, _, _, _, _, he, w, hw, hwy, hAt⟩ := ZFSet.mem_sep.mp hat
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hle.mem_left,
      (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hat)).2⟩,
      q, hle.mem_left, t', (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hat)).2, rfl,
      w, hw, hwy, hE.down (prodPoset_le_iff.mpr ⟨hle, (C.sys.tail K.mem).le_refl _ hw⟩) hAt⟩
  rcases hdecide n hn G hG T E_y t hT ht hEy_code with
    ⟨a, ha, u, hu, hauG, ξ, hξ, hf⟩ | ⟨a, ha, u, hu, hauG, ξ, hξ, hf⟩
  · left
    obtain ⟨hu'_mem, hres, hmt⟩ := matches_insert_one hjK (mem_pool.mp hu) hn hξ hsn
    refine ⟨a, ha, insert (ZFSet.pair j (ZFSet.pair n ξ)) u, hu'_mem,
      hres.symm ▸ hauG, hmt, y, hy, hys, ?_⟩
    intro v hv hvle
    obtain ⟨q, hq, w, hw, rfl⟩ := ZFSet.mem_prod.mp hv
    obtain ⟨hqp, hwy⟩ := prodPoset_le_iff.mp hvle
    obtain ⟨r, hr, hrq, hrat⟩ := hf q hq hqp
    obtain ⟨_, _, _, _, _, he, w₁, hw₁, hw₁y, hAt⟩ := ZFSet.mem_sep.mp hrat
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ZFSet.pair r w, ZFSet.pair_mem_prod.mpr ⟨hr, hw⟩,
      prodPoset_le_iff.mpr ⟨hrq, (C.sys.tail K.mem).le_refl _ hw⟩,
      hE.down (prodPoset_le_iff.mpr ⟨K.poset.le_refl _ hr,
        System.le_iff.mpr ⟨hw, hw₁, hw₁y.trans (System.le_iff.mp hwy).2.2⟩⟩) hAt⟩
  · right
    obtain ⟨hu'_mem, hres, hmt⟩ := matches_insert_one hjK (mem_pool.mp hu) hn hξ hsn
    refine ⟨a, ha, insert (ZFSet.pair j (ZFSet.pair n ξ)) u, hu'_mem,
      hres.symm ▸ hauG, hmt, y, hy, hys, ?_⟩
    intro v hv hvle
    obtain ⟨q, hq, w, hw, rfl⟩ := ZFSet.mem_prod.mp hv
    obtain ⟨hqp, hwy⟩ := prodPoset_le_iff.mp hvle
    obtain ⟨x, hxA, z, hzK, h1, h2⟩ := D.max.2 (ZFSet.pair q w) hv
    obtain ⟨p_x, hp_x, w_x, hw_x, rfl⟩ := ZFSet.mem_prod.mp (D.max.1.1 hxA)
    obtain ⟨r, hr, w_r, hw_r, rfl⟩ := ZFSet.mem_prod.mp hzK
    obtain ⟨hrq, hwrw⟩ := prodPoset_le_iff.mp h1
    obtain ⟨hrpx, hwrwx⟩ := prodPoset_le_iff.mp h2
    have hwx_y : w_x ⊆ y := hd w_x (mem_ran.mpr ⟨p_x, hxA⟩)
      ((System.compat_iff hy hw_x).mp ⟨w_r, hw_r, hwrw.trans hwy, hwrwx⟩)
    have hnot_pos : ¬ At E (ZFSet.pair p_x w_x) t := fun hpos ↦ by
      have hEy_r : At E_y r t := ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hr, ht⟩, r, hr, t, ht, rfl, w_x, hw_x, hwx_y,
          hE.down (prodPoset_le_iff.mpr ⟨hrpx, (C.sys.tail K.mem).le_refl _ hw_x⟩) hpos⟩
      obtain ⟨s', hs', hs'r, hsat⟩ := hf r hr (hrq.trans hqp)
      exact (at_opposite.mp hsat).2.2 s' hs' (K.poset.le_refl _ hs') (hEy_code.down hs'r hEy_r)
    have hopp : At (opposite K.augmented T E) (ZFSet.pair p_x w_x) t :=
      at_opposite.mpr ⟨D.max.1.1 hxA, ht, (D.verdict _ hxA).resolve_left hnot_pos⟩
    exact ⟨ZFSet.pair r w_r, hzK, h1, (opposite_code K.augmented hT hE.mem).down h2 hopp⟩

/-- `GuideFixed`-free lifting of `Answers` across a single successor step
`j → insert j j`. -/
theorem answers_succ_of_decide (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    (mix : PairMixing K) (hSafeI : (K.stage j hj).Safe) (hSafeK : K.Safe)
    (hdecide : ∀ n ∈ C.indices, ∀ G, IsGeneric (K.stage j hj).poset G →
      ∀ T E t, T ∈ M.carrier → t ∈ T → Code K.poset T E →
        (∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ ∃ ξ ∈ aleph1In M.carrier,
          CaptureEvents.Forces K.poset E
            (ZFSet.pair a (insert (ZFSet.pair j (ZFSet.pair n ξ)) u)) t) ∨
        (∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ ∃ ξ ∈ aleph1In M.carrier,
          CaptureEvents.Forces K.poset (opposite K.poset T E)
            (ZFSet.pair a (insert (ZFSet.pair j (ZFSet.pair n ξ)) u)) t))
    (hIH : ∀ m, ∀ J : PairIter C B f m, m ⊆ j → Answers J (K.stage j hj)) :
    ∀ m, ∀ J : PairIter C B f m, m ⊆ insert j j → Answers J K := by
  intro m J hm
  by_cases hmj : m ⊆ j
  · exact answers_compose mix J (K.stage j hj) hmj (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
      hSafeI hSafeK (hIH m J hmj) (answers_step_of_decide K hj hSafeK hdecide)
  · have hm_eq : m = insert j j := by
      refine ZFSet.ext fun x ↦ ⟨fun hx ↦ hm hx, fun hx ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hxj
      · by_contra hnj
        exact hmj fun y hy ↦ (ZFSet.mem_insert_iff.mp (hm hy)).resolve_left
          fun he ↦ hnj (he ▸ hy)
      · by_contra hnx
        have hj_in_m : j ∈ m := by
          by_contra hnj
          exact hmj fun y hy ↦ (ZFSet.mem_insert_iff.mp (hm hy)).resolve_left
            fun he ↦ hnj (he ▸ hy)
        exact hnx (J.ord.isTransitive j hj_in_m hxj)
    subst hm_eq
    exact answers_self K hSafeK

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
