/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.Rows
public import TopologyByExample.Forcing.Iteration.LabelledFusion.Limit
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Projecting a table to an earlier stage

Below the restriction of a condition `r` of a later stage, the indices witnessed by extensions of
`r` form a table at the earlier stage. A guarded generic condition allows us to choose the
extension which witnesses the selected index in the elementary submodel.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver, and its version for relations with
many rows in `ConvergenceModels`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {I J e H κ k β θ N D r t q i n : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}

/-- Conditions at stage `k` which guarantee that the condition `r` can still be extended to put `i`
into the set named by `D`. -/
noncomputable def projection (I : ZFSet.{u}) (S : CSIterSpec M κ) {k β : ZFSet.{u}}
    (hk : k ∈ insert κ κ) (hβ : β ∈ insert κ κ) (r D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ (P S hk).P, ∃ i ∈ I, z = ZFSet.pair t i ∧ ∃ u ∈ (P S hβ).P,
    (P S hβ).Le u r ∧ ZFSet.pair u i ∈ D ∧ (P S hk).Le t (restrict u k))
    (ZFSet.prod (P S hk).P I)

theorem pair_projection : ZFSet.pair t i ∈ projection I S hk hβ r D ↔
    t ∈ (P S hk).P ∧ i ∈ I ∧ ∃ u ∈ (P S hβ).P, (P S hβ).Le u r ∧
      ZFSet.pair u i ∈ D ∧ (P S hk).Le t (restrict u k) := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hp, hi, h⟩ ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hi⟩, t, hp, i, hi, rfl, h⟩⟩
  rintro ⟨-, p', hp, i', hi, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hp, hi, h⟩

theorem projection_mem (h : Ctx M.carrier θ N I J e H) (hkN : k ∈ N)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N)
    (hK : (P S hk).P ∈ N) (hKl : (P S hk).le ∈ N) (hr : r ∈ N) (hd : D ∈ N) :
    projection I S hk hβ r D ∈ N := by
  refine h.model.sep (h.prod hK h.index) (.bex 1 (.bex 3 ((PureDelta0.isPair 1 0 2).and
    (.bex 5 ((PureDelta0.pair_mem 0 8 7).and ((PureDelta0.pair_mem 0 1 9).and
      (.bex 4 ((pureDelta0_isRestrict 0 1 11).and (PureDelta0.pair_mem 3 0 12)))))))))
    [(P S hk).P, I, (P S hβ).P, (P S hβ).le, r, D, k, (P S hk).le] ?_ fun z _ ↦ ?_
  · simp [hP, hL, hK, hKl, hr, hd, hkN, h.index]
  · refine exists_congr fun t ↦ and_congr_right fun _ ↦ exists_congr fun i ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun u ↦
        and_congr_right fun hu ↦ and_congr Iff.rfl (and_congr Iff.rfl ?_)
    exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, res_mem hk hu, rfl, h⟩⟩

theorem projection_meets (hkb : k ⊆ β) (hr : r ∈ (P S hβ).P)
    (hu : Table I J e (P S hβ) D) (ht : (P S hk).Le t (restrict r k)) :
    ¬ MissesAt I J e (P S hk) (projection I S hk hβ r D) t := by
  rintro ⟨m, hm, h⟩
  obtain ⟨hv, he, hvr, _⟩ := csIterConcat_props S hk hβ hkb ht.mem_left hr ht
  obtain ⟨i, hi, hrow, u, hu', huv, hd⟩ := hu _ hv m hm
  have hle := csIter_le_restrict S hk hβ huv
  rw [he] at hle
  exact h i hi hrow _ hle.mem_left hle
    (pair_projection.mpr ⟨hle.mem_left, hi, u, hu', huv.trans hvr, hd, .refl hle.mem_left⟩)

private theorem internal_column {Q : ForcingPoset M.carrier} (hm : Model M.carrier θ N)
    (hp : Q.P ∈ N) (hl : Q.le ∈ N) (hd : D ∈ N) (hi' : i ∈ N)
    (hg : IsNGenericIn M.carrier Q N q) (ht : Q.Le t q)
    (hmono : ∀ v, Q.Le v t → ZFSet.pair v i ∈ D) :
    ∃ a ∈ N, ZFSet.pair a i ∈ D ∧ Q.Compat t a := by
  let A := ZFSet.sep (fun a ↦ ZFSet.pair a i ∈ D ∨
    ∀ v ∈ Q.P, Q.Le v a → ZFSet.pair v i ∉ D) Q.P
  have ha : A ∈ N := by
    refine hm.sep hp ((PureDelta0.pair_mem 0 1 2).or
      (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp
        (PureDelta0.pair_mem 0 2 3).not))) [i, D, Q.P, Q.le] ?_ fun _ _ ↦ Iff.rfl
    simp [hi', hd, hp, hl]
  have hu : Q.IsDense A := by
    intro a hpa
    by_cases he : ∃ v ∈ Q.P, Q.Le v a ∧ ZFSet.pair v i ∈ D
    · obtain ⟨v, hv, hva, hd'⟩ := he
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl hd'⟩, hva⟩
    exact ⟨a, ZFSet.mem_sep.mpr ⟨hpa, .inr fun v hv hl' hd' ↦ he ⟨v, hv, hl', hd'⟩⟩, .refl hpa⟩
  obtain ⟨a, ha', v, hv, hvt, hva⟩ := hg.2 A ha ZFSet.sep_subset hu t ht
  obtain ⟨ha', haN⟩ := ZFSet.mem_inter.mp ha'
  refine ⟨a, haN, (ZFSet.mem_sep.mp ha').2.resolve_right ?_, v, hv, hvt, hva⟩
  exact fun hbad ↦ hbad v hv hva (hmono v hvt)

private theorem internal_label (h : Ctx M.carrier θ N I J e H) (hkN : k ∈ N)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N)
    (hK : (P S hk).P ∈ N) (hKl : (P S hk).le ∈ N) (hr : r ∈ N) (hd : D ∈ N)
    (ht : t ∈ N) (hi' : i ∈ N) (hh : ZFSet.pair t i ∈ projection I S hk hβ r D) :
    ∃ s ∈ N, (P S hβ).Le s r ∧ ZFSet.pair s i ∈ D ∧ (P S hk).Le t (restrict s k) := by
  obtain ⟨_, -, u, hu, hu'⟩ := pair_projection.mp hh
  obtain ⟨s, hs, -, hh⟩ := h.model.witness hP (P := fun s ↦ (P S hβ).Le s r ∧ ZFSet.pair s i ∈ D ∧
      (P S hk).Le t (restrict s k)) ((PureDelta0.pair_mem 0 1 2).and
      ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.bex 5
        ((pureDelta0_isRestrict 0 1 7).and (PureDelta0.pair_mem 8 0 9)))))
      [r, (P S hβ).le, i, D, (P S hk).P, k, t, (P S hk).le]
      (by simp [hL, hK, hKl, hr, hd, hkN, ht, hi']) (fun s hs ↦ by
        refine and_congr Iff.rfl (and_congr Iff.rfl ?_)
        exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, res_mem hk hs, rfl, h⟩⟩) ⟨u, hu, hu'⟩
  exact ⟨s, hs, hh⟩

/-- Below a guarded generic condition `q` a condition of the submodel at a later stage can be
extended, in the submodel, such that the table is hit. -/
theorem projected_choice (h : Ctx M.carrier θ N I J e H) (hkb : k ⊆ β) (hkN : k ∈ N)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N)
    (hK : (P S hk).P ∈ N) (hKl : (P S hk).le ∈ N) (hr : r ∈ N) (hd : D ∈ N)
    (hr' : r ∈ (P S hβ).P) (hg : IsNGenericIn M.carrier (P S hk) N q)
    (hguard : Guard I J e H (P S hk) N q) (ht : (P S hk).Le t q)
    (htr : (P S hk).Le t (restrict r k)) (hu : Table I J e (P S hβ) D) (hn : n ∈ ZFSet.omega) :
    ∃ w, (P S hk).Le w t ∧ ∃ s ∈ N, (P S hβ).Le s r ∧
      (P S hk).Le w (restrict s k) ∧ ∃ i ∈ I, ZFSet.pair s i ∈ D ∧ ZFSet.pair n i ∈ H := by
  have he := projection_mem h hkN hP hL hK hKl hr hd
  have hc := h.complete_mem hK hKl he
  obtain ⟨v, -, hvt, a, _, hva, i, hi, ha, hni⟩ :=
    hguard _ hc (table_complete h.full _) n hn t ht.mem_left ht
  have hiN := h.sub _ _ hni
  have hav : ZFSet.pair a i ∈ projection I S hk hβ r D :=
    (pair_complete.mp ha).2.2.resolve_right (by
      rintro ⟨m, hmw, h⟩
      exact projection_meets hkb hr' hu (hvt.trans htr) ⟨m, hmw,
        fun j hj hje x hx hxv ↦ h j hj hje x hx (hxv.trans hva)⟩)
  obtain ⟨_, _, u, hu', hur, hui, hau⟩ := pair_projection.mp hav
  have hmono (y) (hy : (P S hk).Le y v) : ZFSet.pair y i ∈ projection I S hk hβ r D :=
    pair_projection.mpr ⟨hy.mem_left, hi, u, hu', hur, hui, (hy.trans hva).trans hau⟩
  obtain ⟨d, hdn, hdi, w, _, hwv, hwd⟩ := internal_column h.model hK hKl he hiN hg
    (hvt.trans ht) hmono
  obtain ⟨s, hs, hsr, hsi, hds⟩ := internal_label h hkN hP hL hK hKl hr hd hdn hiN hdi
  exact ⟨w, hwv.trans hvt, s, hs, hsr, hwd.trans hds, i, hi, hsi, hni⟩

end TopologyByExample.Forcing.GradedFull
