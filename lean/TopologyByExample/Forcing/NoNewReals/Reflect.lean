/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Local
public import TopologyByExample.Forcing.NoNewReals.Mix
public import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Reflection of extensions into a submodel

If a condition `q` is local for `N` at the stage `b`, its restriction to `b` is generic for a
larger submodel `N'`, and the local conditions can be extended into a set `E ∈ N'`, then `q` can be
extended to a condition with the same restriction to `b`, which is local for `N'`, and below which
`E ∩ N'` is predense.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {θ N N' a b c d o p q r s t v w x y ξ C D E : ZFSet.{u}}

/-- The domain of a condition in the submodel is contained in the submodel. -/
theorem dom_subset_model (hN : Model M.carrier θ N) (hp : p ∈ (full S).P) (hpN : p ∈ N) :
    dom p ⊆ N :=
  hN.countable_subset (TreePoset.model_dom_mem hN hpN) (spec_of hp).2.2.2

/-- A generic condition can be moved below an element of `E ∩ N` if this is possible for `E`. -/
theorem exists_reflect (hN : Model M.carrier θ N) (hP : (full S).P ∈ N) (hle : (full S).le ∈ N)
    (hbN : b ∈ N) (hg : GenAt S b N q) (hE : E ∈ N) (hpN : p ∈ N) (ht : (full S).Le t q)
    (htb : dom t ⊆ b) (hEt : ∃ e ∈ E, (full S).Le e p ∧ (full S).Le t (restrict e b)) :
    ∃ w, (full S).Le w t ∧ dom w ⊆ b ∧ ∃ e ∈ E, e ∈ N ∧ (full S).Le e p ∧
      (full S).Le w (restrict e b) := by
  let F (x : ZFSet.{u}) := ∃ e ∈ E, (full S).Le e p ∧ (full S).Le x (restrict e b)
  let D := ZFSet.sep (fun x ↦ dom x ⊆ b ∧ (F x ∨
    ∀ y ∈ (full S).P, dom y ⊆ b → (full S).Le y x → ¬ F y)) (full S).P
  have hF (x e' p' b' l : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ e ∈ ρ e',
      ZFSet.pair e (ρ p') ∈ ρ l ∧ ZFSet.pair (ρ x) (restrict e (ρ b')) ∈ ρ l) :=
    .bex e' ((PureDelta0.pair_mem 0 (p' + 1) (l + 1)).and
      (pureDelta0_le_restrict (l + 1) (x + 1) 0 (b' + 1)))
  have hD : D ∈ N := by
    refine hN.sep hP ((pureDelta0_dom_subset 0 3).and ((hF 0 1 2 3 4).or
      (.ball 5 ((pureDelta0_dom_subset 0 4).imp ((PureDelta0.pair_mem 0 1 5).imp
        (hF 0 2 3 4 5).not))))) [E, p, b, (full S).le, (full S).P]
      (by simp [hE, hpN, hbN, hle, hP]) fun x _ ↦ Iff.rfl
  obtain ⟨d, hdD, hdN, w, hw, hwb, hwt, hwd⟩ := hg.2.2 D hD
    (fun x hx ↦ ⟨(ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2.1⟩) (fun x hx hxb ↦ by
      by_cases h : ∃ y ∈ (full S).P, dom y ⊆ b ∧ (full S).Le y x ∧ F y
      · obtain ⟨y, hy, hyb, hyx, h⟩ := h
        exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, hyb, .inl h⟩, hyx⟩
      · push Not at h
        exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, hxb, .inr h⟩, .refl hx⟩) t ht.mem_left htb ht
  obtain ⟨hdP, hdb, h | h⟩ := ZFSet.mem_sep.mp hdD
  · obtain ⟨e, heN, heE, hep, hde⟩ := hN.witness hE ((PureDelta0.pair_mem 0 1 4).and
      (pureDelta0_le_restrict 4 2 0 3)) [p, d, b, (full S).le] (by simp [hpN, hdN, hbN, hle])
      (fun _ _ ↦ Iff.rfl) h
    exact ⟨w, hwt, hwb, e, heE, heN, hep, hwd.trans hde⟩
  · obtain ⟨e, he, hep, hte⟩ := hEt
    exact (h w hw hwb hwd ⟨e, he, hep, hwt.trans hte⟩).elim

/-- **Reflection.** Extending a local condition into a set belonging to a larger submodel. The
result is below every common upper bound of the set in the submodel. -/
theorem reflect_below (ho : TopName S o) (ha : a ∈ insert κ κ) (hb : b ∈ insert κ κ)
    (hN : Model M.carrier θ N') (hP : (full S).P ∈ N') (hle : (full S).le ∈ N') (hbN : b ∈ N')
    (hNM : N ∈ M.carrier) (hNN : N ⊆ N') (hL : Loc S a q N b) (hg : GenAt S b N' (restrict q b))
    (hE : E ∈ N') (hEP : ∀ e ∈ E, e ∈ (full S).P ∧ dom e ⊆ a)
    (hd : ∀ t p, (full S).Le t (restrict q b) → dom t ⊆ b → p ∈ N → p ∈ (full S).P →
      dom p ⊆ a → (full S).Le t (restrict p b) → Near S b t p q → ∃ t', (full S).Le t' t ∧
        dom t' ⊆ b ∧ ∃ e ∈ E, (full S).Le e p ∧ (full S).Le t' (restrict e b)) :
    ∃ q', (full S).Le q' q ∧ restrict q' b = restrict q b ∧ Loc S a q' N' b ∧
      (∀ z ∈ N', z ∈ (full S).P → dom z ⊆ a → (∀ e ∈ E, (full S).Le e z) →
        (full S).Le (restrict q b) (restrict z b) → (full S).Le q' z) ∧
      ∀ v, (full S).Le v q' → ∃ e ∈ E, e ∈ N' ∧ ∃ w, (full S).Le w v ∧ (full S).Le w e := by
  obtain ⟨hq, hqa, hqd, hql⟩ := hL
  have hbM := csIter_mem_M S hb
  have haM := csIter_mem_M S ha
  have hN'M := hN.elem.1
  have hqs := spec_of hq
  let C := (dom q ∪ N') ∩ a
  have hC : C ∈ M.carrier := inter_mem (union_mem (dom_mem hqs.1) hN'M) haM
  have hCc : IsCountableIn M.carrier C := isCountableIn_of_subset hC
    (union_mem (dom_mem hqs.1) hN'M) (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
    (isCountableIn_union (dom_mem hqs.1) hN'M hqs.2.2.2 hN.elem.2.1)
  have hCa : C ⊆ a := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  let Φ (t e : ZFSet.{u}) := ∃ p ∈ N, p ∈ (full S).P ∧ (full S).Le e p ∧ Near S b t p q
  have hΦ : Definable2 M.carrier Φ := by
    refine ((PureDelta0.bex 2 ((PureDelta0.mem 0 4).and ((PureDelta0.pair_mem 2 0 6).and
      (pureDelta0_near 4 6 7 1 0 5)))).toDefinable2
        (M := M.carrier) [N, (full S).P, q, (full S).le, b] (by
          simp [hNM, (full S).P_mem, hqs.1, (full S).le_mem, hbM])).of_iff fun ρ _ ↦ ?_
    exact exists_congr fun p ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ near_iff.symm
  have hY : E ∩ N' ∈ M.carrier := inter_mem (hN.trans hE) hN'M
  obtain ⟨q', hq', hqr, hqd', hCq, hloc⟩ := exists_mix ho hb (restrict_mem_P hb hq)
    dom_restrict_subset hC (fun x hx ↦ stage_subset S ha (hCa hx)) hCc hY
    (isCountableIn_of_subset hY hN'M (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hN.elem.2.1)
    (fun e he ↦ by
      obtain ⟨heE, heN⟩ := ZFSet.mem_inter.mp he
      refine ⟨(hEP e heE).1, fun x hx ↦ ZFSet.mem_inter.mpr ⟨ZFSet.mem_union.mpr (.inr
        (dom_subset_model hN (hEP e heE).1 heN hx)), (hEP e heE).2 hx⟩⟩) hΦ
    fun t ht htb ↦ by
      obtain ⟨t₁, ht₁, ht₁b, p, hp, hpP, hpa, ht₁p, hnear⟩ := hql t ht htb
      obtain ⟨t₂, ht₂, ht₂b, he⟩ := hd t₁ p (ht₁.trans ht) ht₁b hp hpP hpa ht₁p hnear
      obtain ⟨w, hw, hwb, e, heE, heN, hep, hwe⟩ := exists_reflect hN hP hle hbN hg hE (hNN hp)
        (ht₂.trans (ht₁.trans ht)) ht₂b he
      exact ⟨w, hw.trans (ht₂.trans ht₁), hwb, e, ZFSet.mem_inter.mpr ⟨heE, heN⟩,
        ⟨p, hp, hpP, hep, hnear.mono (hw.trans ht₂)⟩, hwe⟩
  have hdq : dom q ⊆ dom q' := fun x hx ↦ by
    by_cases hxb : x ∈ b
    · have : x ∈ dom (restrict q' b) := by
        rw [hqr, dom_restrict]
        exact ZFSet.mem_inter.mpr ⟨hx, hxb⟩
      exact dom_restrict_subset' this
    · exact hCq x (ZFSet.mem_inter.mpr ⟨ZFSet.mem_union.mpr (.inl hx), hqa hx⟩) hxb
  have hq'C (x) (hx : x ∈ dom q') : x ∈ dom q ∨ x ∈ C := by
    rcases ZFSet.mem_union.mp (hqd' hx) with h | h
    · refine .inl (dom_restrict_subset' (b := b) ?_)
      rw [← hqr, dom_restrict]
      exact ZFSet.mem_inter.mpr ⟨hx, h⟩
    · exact .inr h
  refine ⟨q', le_of_local hb hq' hq hdq (by
    rw [hqr]; exact .refl (restrict_mem_P hb hq)) fun t ht htb ↦ ?_,
    hqr, ⟨hq', fun x hx ↦ (hq'C x hx).elim (@hqa x) (@hCa x), fun x hx ↦ ?_,
      fun t ht htb ↦ ?_⟩, fun z hzN hz hza hEz hzb ↦ ?_, fun v hv ↦ ?_⟩
  · obtain ⟨t', u, h₁, h₂, h₃, e, -, ⟨p, -, -, hep, hn⟩, -, h₄, -⟩ := hloc t (hqr ▸ ht) htb
    exact ⟨t', h₁, h₂, fun w hw hwt ↦ hn.2 w ((h₄ w hw hwt).trans hep) (hwt.trans h₃)
      fun x hx ↦ dom_subset_of_le hw (hdq hx)⟩
  · rcases hq'C x hx with h | h
    · exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp (hqd h)).imp_right (@hNN x))
    · rcases ZFSet.mem_union.mp (ZFSet.mem_inter.mp h).1 with h | h
      · exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp (hqd h)).imp_right (@hNN x))
      · exact ZFSet.mem_union.mpr (.inr h)
  · obtain ⟨t', u, h₁, h₂, -, e, he, -, h₃, h₄, h₅⟩ := hloc t (hqr ▸ ht) htb
    obtain ⟨heE, heN⟩ := ZFSet.mem_inter.mp he
    exact ⟨t', h₁, h₂, e, heN, (hEP e heE).1, (hEP e heE).2, h₃, h₄, fun w hw hwt hwd ↦
      h₅ w hw hwt fun x hx hxb ↦ hwd (hCq x hx hxb)⟩
  · refine le_of_local hb hq' hz (fun x hx ↦ ?_) (by rwa [hqr]) fun t ht htb ↦ ?_
    · by_cases hxb : x ∈ b
      · have := dom_subset_of_le hzb (by
          rw [dom_restrict]
          exact ZFSet.mem_inter.mpr ⟨hx, hxb⟩)
        exact hdq (dom_restrict_subset' this)
      · exact hCq x (ZFSet.mem_inter.mpr ⟨ZFSet.mem_union.mpr
          (.inr (dom_subset_model hN hz hzN hx)), hza hx⟩) hxb
    · obtain ⟨t', u, h₁, h₂, -, e, he, -, -, h₄, -⟩ := hloc t (hqr ▸ ht) htb
      exact ⟨t', h₁, h₂, fun w hw hwt ↦ (h₄ w hw hwt).trans (hEz e (ZFSet.mem_inter.mp he).1)⟩
  · obtain ⟨t', u, h₁, h₂, -, e, he, -, -, h₄, -⟩ :=
      hloc _ (hqr ▸ restrict_le hb hv) dom_restrict_subset
    obtain ⟨hw, hwr, hwv, -⟩ := splice_spec hb hv.mem_left h₂ h₁
    exact ⟨e, (ZFSet.mem_inter.mp he).1, (ZFSet.mem_inter.mp he).2, _, hwv,
      h₄ _ (hwv.trans hv) (by rw [hwr]; exact .refl h₁.mem_left)⟩

/-- **Reflection.** Extending a local condition into a set belonging to a larger submodel. -/
theorem reflect (ho : TopName S o) (ha : a ∈ insert κ κ) (hb : b ∈ insert κ κ)
    (hN : Model M.carrier θ N') (hP : (full S).P ∈ N') (hle : (full S).le ∈ N') (hbN : b ∈ N')
    (hNM : N ∈ M.carrier) (hNN : N ⊆ N') (hL : Loc S a q N b) (hg : GenAt S b N' (restrict q b))
    (hE : E ∈ N') (hEP : ∀ e ∈ E, e ∈ (full S).P ∧ dom e ⊆ a)
    (hd : ∀ t p, (full S).Le t (restrict q b) → dom t ⊆ b → p ∈ N → p ∈ (full S).P →
      dom p ⊆ a → (full S).Le t (restrict p b) → Near S b t p q → ∃ t', (full S).Le t' t ∧
        dom t' ⊆ b ∧ ∃ e ∈ E, (full S).Le e p ∧ (full S).Le t' (restrict e b)) :
    ∃ q', (full S).Le q' q ∧ restrict q' b = restrict q b ∧ Loc S a q' N' b ∧
      ∀ v, (full S).Le v q' → ∃ e ∈ E, e ∈ N' ∧ ∃ w, (full S).Le w v ∧ (full S).Le w e := by
  obtain ⟨q', h₁, h₂, h₃, -, h₄⟩ := reflect_below ho ha hb hN hP hle hbN hNM hNN hL hg hE hEP hd
  exact ⟨q', h₁, h₂, h₃, h₄⟩

end TopologyByExample.Forcing.NoNewReals
