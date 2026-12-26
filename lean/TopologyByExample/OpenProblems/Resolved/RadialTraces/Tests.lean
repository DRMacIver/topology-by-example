/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Gaps
import TopologyByExample.Forcing.HechlerIteration.Preserve
import TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.HechlerQSet.Poset
import TopologyByExample.Forcing.TowerQSet.Narrow
import TopologyByExample.Forcing.Universe.QSet

/-!
# Hitting tests in the generic extension

We use the name calculus of HechlerIteration.Preserve and the countable bound of
TowerQSet.Narrow. In the creation step of Dow's argument each test is almost
contained in a growth set, so a later trace suffices in place of an old narrow family.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid Tower

variable {N : Set ZFSet.{u}} [TransitiveModel N] {B A e : ZFSet.{u}}
  {P : ForcingPoset N} {H : Set ZFSet.{u}}

/-- A value occurs in the stem of the indicated condition. -/
@[expose] def Occurs (F e q j : ZFSet.{u}) : Prop :=
  ∃ t ∈ FS.{u}, ∃ ψ ∈ F, ZFSet.pair q (ZFSet.pair t ψ) ∈ e ∧ j ∈ ran t

/-- A value in a stem persists under strengthening. -/
theorem occurs_mono {F q r j : ZFSet.{u}} (hc : IsCopy F P.le P.P e)
    (hr : P.Le r q) (h : Occurs F e q j) : Occurs F e r j := by
  obtain ⟨t, ht, ψ, hψ, hq, hj⟩ := h
  obtain ⟨i, hi⟩ := mem_ran.mp hj
  obtain ⟨s, hs, φ, hφ, hs'⟩ := hc.total r hr.mem_left
  have hst := (hc.le_iff r hr.mem_left q hr.mem_right s hs t ht φ hφ ψ hψ hs' hq).mp hr
  exact ⟨s, hs, φ, hφ, hs', mem_ran.mpr ⟨i, hst.1 hi⟩⟩

private theorem limited_neg {Γ Neg : ZFSet.{u}} (hc : IsCopy (blocks N P.P B) P.le P.P e)
    (hg : ∀ j q, ZFSet.pair j q ∈ Γ → Occurs (blocks N P.P B) e q j)
    (hn : ∀ j ∈ ZFSet.omega.{u}, ∀ p ∈ P.P,
      (∀ q, ZFSet.pair j q ∈ Γ → ¬ P.Compat p q) → ZFSet.pair j p ∈ Neg) :
    Limited (blocks N P.P B) P.P e Neg := by
  intro t ht j hj hjt
  let φ := ZFSet.prod FS ({j} : ZFSet.{u})
  have hφ : φ ∈ blocks N P.P B := by
    refine mem_blocks.mpr ⟨prod_mem FS_mem (singleton_mem (trans omega_mem hj)), ?_, ?_⟩
    · intro z hz
      obtain ⟨s, hs, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hs, (ZFSet.mem_singleton.mp hk).symm ▸ hj⟩
    · intro u _ i _ ho
      obtain ⟨k, -, hjk, -, hk⟩ := ho j hj
      exact ZFSet.mem_irrefl j ((ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hk).2) ▸ hjk)
  obtain ⟨p, hp, hpt⟩ := hc.surj t ht φ hφ
  refine ⟨p, hp, φ, hφ, hpt, hn j hj p hp ?_⟩
  rintro q hq ⟨r, hr, hrp, hrq⟩
  obtain ⟨s, hs, ψ, hψ, hr', hjs⟩ := occurs_mono hc hrq (hg j q hq)
  have hle := (hc.le_iff r hr p hp s hs t ht ψ hψ φ hφ hr' hpt).mp hrp
  obtain ⟨u, hu, htu, hus⟩ := (value_cases ht hs hle.1 hjs).resolve_left hjt
  exact hle.2.2 u hu j hj htu hus (ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_singleton.mpr rfl⟩)

private noncomputable def row (A η : ZFSet.{u}) :=
  ZFSet.sep (fun j ↦ ZFSet.pair η j ∈ A) ZFSet.omega

private theorem late {V W : ZFSet.{u}} (hA : A ∈ N) (hV : V ∈ N) (hW : W ∈ N)
    (h : Narrow N A (aleph1In N) ∨ Traces (aleph1In N) B A ∧
      ∀ t ∈ FS.{u}, (∀ j, ZFSet.pair t j ∈ V → j ∈ ran t) ∧
        (Often (fun j ↦ ZFSet.pair t j ∈ W) → ∃ i ∈ aleph1In N, ∀ j ∈ ZFSet.omega.{u},
          ZFSet.pair t j ∈ W → j ∈ ran t ∨ ZFSet.pair i j ∈ B)) :
    ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ξ ∈ η →
      Hechler.Meets V FS (row A η) ∧ Hechler.Meets W FS (row A η) := by
  have aux (D : ZFSet.{u}) (hD : D ∈ N) (hd : D = V ∨ D = W) :
      ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ξ ∈ η → Hechler.Meets D FS (row A η) := by
    suffices ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ξ ∈ η → ∀ i ∈ FS.{u},
        Often (fun j ↦ ZFSet.pair i j ∈ D) → Hits A η fun j ↦ ZFSet.pair i j ∈ D by
      obtain ⟨ξ, hξ, hx⟩ := this
      exact ⟨ξ, hξ, fun η hη hl i hi ho ↦ (hx η hη hl i hi ho).mono fun j hj h ↦
        ⟨ZFSet.mem_sep.mpr ⟨hj, h.1⟩, h.2⟩⟩
    rcases h with h | ⟨ha, hg⟩
    · exact h.sections hA FS_mem isCountableIn_finSeqs_omega hD
    refine Tower.exists_uniform_index hA FS_mem isCountableIn_finSeqs_omega hD fun t ht ho ↦ ?_
    obtain ⟨c, hc, hct⟩ := exists_bound_ran ht
    rcases hd with rfl | rfl
    · obtain ⟨j, -, hj, hv⟩ := ho c hc
      exact (ZFSet.mem_asymm hj (hct _ ((hg t ht).1 j hv))).elim
    obtain ⟨i, hi, hb⟩ := (hg t ht).2 ho
    refine ⟨i, hi, fun η hη hl m hm ↦ ?_⟩
    obtain ⟨d, hd, hda⟩ := not_often (ha i hi η hη hl)
    obtain ⟨j, hj, hlj, hw⟩ := ho _ (omega_union hm (omega_union hc hd))
    refine ⟨j, hj, mem_of_subset_of_mem hm hj (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hlj, ?_, hw⟩
    by_contra hn
    exact ZFSet.mem_asymm hlj (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr
      ((hb j hj hw).imp (hct j) fun h ↦ hda j hj ⟨h, hn⟩))))
  obtain ⟨i, hi, hv⟩ := aux V hV (.inl rfl)
  obtain ⟨j, hj, hw⟩ := aux W hW (.inr rfl)
  have o := isOrdinal_aleph1In (M := N)
  rcases (o.mem hi).mem_trichotomous (o.mem hj) with h | rfl | h
  · exact ⟨j, hj, fun η hη hl ↦ ⟨hv η hη ((o.mem hη).isTransitive _ hl h), hw η hη hl⟩⟩
  · exact ⟨i, hi, fun η hη hl ↦ ⟨hv η hη hl, hw η hη hl⟩⟩
  · exact ⟨i, hi, fun η hη hl ↦ ⟨hv η hη hl, hw η hη ((o.mem hη).isTransitive _ hl h)⟩⟩

/-- A name has infinite intersection with all sufficiently late sections. In the creation
case we only require this for names read from values already in the stem. -/
theorem hits_late {Γ : ZFSet.{u}} (hH : IsGeneric P H) (hP : P.P = aleph1In N)
    (hc : IsCopy (blocks N P.P B) P.le P.P e) (he : e ∈ N) (hB : B ∈ N) (hA : A ∈ N)
    (hΓ : Γ ∈ N) (hs : Γ ⊆ ZFSet.prod ZFSet.omega P.P)
    (ho : Often fun j ↦ ∃ q ∈ H, ZFSet.pair j q ∈ Γ)
    (h : Narrow N A (aleph1In N) ∨ Traces (aleph1In N) B A ∧
      ∀ j q, ZFSet.pair j q ∈ Γ → Occurs (blocks N P.P B) e q j) :
    ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ξ ∈ η →
      Hits A η fun j ↦ ∃ q ∈ H, ZFSet.pair j q ∈ Γ := by
  have code : Hechler.IsCode P Γ := ⟨hΓ, fun _ _ h ↦ ZFSet.pair_mem_prod.mp (hs h)⟩
  obtain ⟨p, hp, hp'⟩ := code.exists_forces_often hH ho
  let Neg := ZFSet.pairSep (fun j r ↦ ∀ q ∈ P.P, ZFSet.pair j q ∈ Γ →
    ¬ ∃ s ∈ P.P, ZFSet.pair s r ∈ P.le ∧ ZFSet.pair s q ∈ P.le) ZFSet.omega P.P
  have hn : Neg ∈ N := pairSep_mem (((PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp
    (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 3 6).and
      (PureDelta0.pair_mem 0 1 6))).not)).toDefinable2 (M := N) [P.P, Γ, P.le]
        (by simp [P.P_mem, hΓ, P.le_mem])).of_iff fun _ _ ↦ Iff.rfl) omega_mem P.P_mem
  have hneg (j) (hj : j ∈ ZFSet.omega.{u}) (r) (hr : r ∈ P.P)
      (h : ∀ q, ZFSet.pair j q ∈ Γ → ¬ P.Compat r q) : ZFSet.pair j r ∈ Neg :=
    pair_mem_pairSep.mpr ⟨hj, hr, fun q _ ↦ h q⟩
  let Pos := ZFSet.pairSep (fun j r ↦ ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Le r q) ZFSet.omega P.P
  have negMono (j r s) (hn : ZFSet.pair j r ∈ Neg) (hl : P.Le s r) :
      ZFSet.pair j s ∈ Neg := by
    obtain ⟨hj, -, hn⟩ := pair_mem_pairSep.mp hn
    exact hneg j hj s hl.mem_left fun q hq ⟨t, ht, hts, htq⟩ ↦
      hn q (code.sub _ _ hq).2 hq ⟨t, ht, P.le_trans hts hl, htq⟩
  have posMono (j r s) (hp : ZFSet.pair j r ∈ Pos) (hl : P.Le s r) :
      ZFSet.pair j s ∈ Pos := by
    obtain ⟨hj, -, q, hq, hrq⟩ := pair_mem_pairSep.mp hp
    exact pair_mem_pairSep.mpr ⟨hj, hl.mem_left, q, hq, P.le_trans hl hrq⟩
  have hnp (j r) (hn : ZFSet.pair j r ∈ Neg) (hp : ZFSet.pair j r ∈ Pos) : False := by
    obtain ⟨-, hr, q, hq, hrq⟩ := pair_mem_pairSep.mp hp
    exact (pair_mem_pairSep.mp hn).2.2 q (code.sub _ _ hq).2 hq
      ⟨r, hr, P.le_refl _ hr, hrq⟩
  obtain ⟨V, hv, W, hw, hl, ht⟩ := Dow.exists_test_sets hc hB P.P_mem he hn negMono
    posMono hnp P.le_subset (ξ₀ := p) fun r hr m hm ↦ by
      obtain ⟨j, hj, hmj, q, hq, s, hs, hsr, hsq⟩ :=
        hp' m hm r (show P.Le r p from hr).mem_left hr
      exact ⟨s, hsr, j, hj, hmj, pair_mem_pairSep.mpr ⟨hj, hs, q, hq, hsq⟩⟩
  obtain ⟨ξ, hξ, hx⟩ := late (B := B) hA hv hw (h.imp_right fun h ↦
    ⟨h.1, by simpa only [hP] using hl (limited_neg hc h.2 hneg)⟩)
  refine ⟨ξ, hξ, fun η hη hξη m hm ↦ ?_⟩
  by_contra hno
  have hrow : row A η ∈ N := sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1
    (M := N) [η, A] (by simp [trans aleph1In_mem hη, hA])).of_iff fun _ _ ↦ Iff.rfl) omega_mem
  obtain ⟨r, hr, hrp, hav⟩ := code.exists_avoid hH hrow hm hp fun j hj hmj hjr q hq hΓ ↦
    hno ⟨j, hj, hmj, (ZFSet.mem_sep.mp hjr).2, q, hq, hΓ⟩
  obtain ⟨j, hj, hmj, hjn⟩ := ht _ (hx η hη hξη).1 (hx η hη hξη).2 r hrp m hm
  have hjw := (ZFSet.mem_sep.mp hj).1
  exact hjn (hneg j hjw r (hH.subset hr) (hav j hjw hmj hj))

end TopologyByExample.Forcing.Dow
