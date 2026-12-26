/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.ETNames

/-!
# Final single-name theorems for `E_table` and `T_table`

Using `maximal_principle` with the single `symPrep`-names constructed in
`Names.lean`, `TableNames.lean`, and `ETNames.lean`, we construct single
`symPrep`-names `E_name` and `T_name` whose interpretations in every
`symPrep`-generic extension equal `d.E_table` and `d.T_table`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel PureDelta0 CapturePatterns CaptureHorizontal
open CaptureStages CaptureIteration CaptureIteration.Plan CaptureJoint

variable {M : CTM.{u}}

/-- `PureFormula` characterizing `r = record (horPoset i)`. -/
theorem pf_horRecord (i r PI LI B κ oBG ω E z0 : ℕ) :
    PureFormula fun (W : Set ZFSet.{u}) ρ ↦
      ∃ P₁ ∈ W, ∃ L₁ ∈ W, ∃ P₂ ∈ W, ∃ L₂ ∈ W, ∃ P ∈ W, ∃ L ∈ W, ∃ q ∈ W,
        (∀ p ∈ W, p ∈ P₁ ↔ p ∈ ρ PI ∧ p ⊆ ZFSet.prod (ρ i) (ρ E)) ∧
        (∀ z ∈ W, z ∈ L₁ ↔ z ∈ ρ LI ∧ ∃ p ∈ P₁, ∃ q' ∈ P₁, z = ZFSet.pair p q') ∧
        (∀ s ∈ W, s ∈ P₂ ↔
          (s ⊆ ZFSet.prod (ρ κ) (ρ ω) ∧ IsFunction s ∧
            (∃ d ∈ W, d = dom s ∧ HasInjectionIn W d (ρ ω)) ∧
            (∀ t ∈ ρ B, ∃ F ∈ W, F ⊆ ρ κ ∧ (∃ n ∈ ρ ω, HasInjectionIn W F n) ∧
              ∀ α ∈ ρ κ, ∀ y ∈ ρ ω, ∀ w ∈ ρ ω, α ∉ F →
                ZFSet.pair α y ∈ s → ZFSet.pair α w ∈ t → y = w)) ∧
          ∀ z ∈ s, ∃ α ∈ ρ κ, ∃ y ∈ ρ ω, z = ZFSet.pair α y ∧
            ∃ β ∈ ρ i, ZFSet.pair β α ∈ ρ oBG) ∧
        (∀ z ∈ W, z ∈ L₂ ↔ ∃ s ∈ P₂, ∃ t ∈ P₂, z = ZFSet.pair s t ∧ t ⊆ s) ∧
        (∀ x ∈ W, x ∈ P ↔ ∃ p ∈ P₁, ∃ q' ∈ P₂,
          (p = ρ z0 ∧ q' = ρ z0 ∧ x = ρ z0) ∨
          (¬(p = ρ z0 ∧ q' = ρ z0) ∧ x = ZFSet.pair p q')) ∧
        (∀ z ∈ W, z ∈ L ↔ ∃ p₁ ∈ P₁, ∃ q₁ ∈ P₂, ∃ p₂ ∈ P₁, ∃ q₂ ∈ P₂,
          ∃ x ∈ P, ∃ y ∈ P,
            ((p₁ = ρ z0 ∧ q₁ = ρ z0 ∧ x = ρ z0) ∨
              (¬(p₁ = ρ z0 ∧ q₁ = ρ z0) ∧ x = ZFSet.pair p₁ q₁)) ∧
            ((p₂ = ρ z0 ∧ q₂ = ρ z0 ∧ y = ρ z0) ∨
              (¬(p₂ = ρ z0 ∧ q₂ = ρ z0) ∧ y = ZFSet.pair p₂ q₂)) ∧
            z = ZFSet.pair x y ∧ ZFSet.pair p₁ p₂ ∈ L₁ ∧ ZFSet.pair q₁ q₂ ∈ L₂) ∧
        q = ZFSet.pair L (ρ z0) ∧ ρ r = ZFSet.pair P q := by
  -- Inside 7 `ex` binders: `0=q, 1=L, 2=P, 3=L₂, 4=P₂, 5=L₁, 6=P₁, k+7 = ρ k`.
  have h1 := PureFormula.all ((PureDelta0.mem 0 7).toPureFormula.iff
    ((PureDelta0.mem 0 (PI + 8)).and (pf_subProd 0 (i + 8) (E + 8))).toPureFormula)
  have h2 := PureFormula.all ((PureDelta0.mem 0 6).toPureFormula.iff
    ((PureDelta0.mem 0 (LI + 8)).and
      (PureDelta0.bex 7 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2)))).toPureFormula)
  let hd3 : PureDelta0 fun η : ℕ → ZFSet.{u} ↦
      ∀ z ∈ η 0, ∃ α ∈ η (κ + 8), ∃ y ∈ η (ω + 8), z = ZFSet.pair α y ∧
        ∃ β ∈ η (i + 8), ZFSet.pair β α ∈ η (oBG + 8) :=
    (PureDelta0.ball 0 (PureDelta0.bex (κ + 9) (PureDelta0.bex (ω + 10)
      ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex (i + 11) (PureDelta0.pair_mem 0 2 (oBG + 12))))))).of_iff
      fun _ ↦ by simp only [envCons_zero, envCons_succ]
  have h3 := PureFormula.all ((PureDelta0.mem 0 5).toPureFormula.iff
    ((pf_inPatterns 0 (κ + 8) (B + 8) (ω + 8)).and hd3.toPureFormula))
  have h4 := pf_isSubOrder_all 3 4
  have h5 := PureFormula.all ((PureDelta0.mem 0 3).toPureFormula.iff
    (PureDelta0.bex 7 (PureDelta0.bex 6 (pf_pack_eq 2 1 0 (z0 + 10)))).toPureFormula)
  let hd6 : PureDelta0 fun η : ℕ → ZFSet.{u} ↦
      ∃ p₁ ∈ η 7, ∃ q₁ ∈ η 5, ∃ p₂ ∈ η 7, ∃ q₂ ∈ η 5, ∃ x ∈ η 3, ∃ y ∈ η 3,
        ((p₁ = η (z0 + 8) ∧ q₁ = η (z0 + 8) ∧ x = η (z0 + 8)) ∨
          (¬(p₁ = η (z0 + 8) ∧ q₁ = η (z0 + 8)) ∧ x = ZFSet.pair p₁ q₁)) ∧
        ((p₂ = η (z0 + 8) ∧ q₂ = η (z0 + 8) ∧ y = η (z0 + 8)) ∨
          (¬(p₂ = η (z0 + 8) ∧ q₂ = η (z0 + 8)) ∧ y = ZFSet.pair p₂ q₂)) ∧
        η 0 = ZFSet.pair x y ∧ ZFSet.pair p₁ p₂ ∈ η 6 ∧ ZFSet.pair q₁ q₂ ∈ η 4 :=
    (PureDelta0.bex 7 (PureDelta0.bex 6 (PureDelta0.bex 9 (PureDelta0.bex 8
      (PureDelta0.bex 7 (PureDelta0.bex 8
        ((pf_pack_eq 1 5 4 (z0 + 14)).and
          ((pf_pack_eq 0 3 2 (z0 + 14)).and
            ((PureDelta0.isPair 1 0 6).and
              ((PureDelta0.pair_mem 5 3 12).and
                (PureDelta0.pair_mem 4 2 10))))))))))).of_iff
      fun _ ↦ by simp only [envCons_zero, envCons_succ]
  have h6 := PureFormula.all ((PureDelta0.mem 0 2).toPureFormula.iff hd6.toPureFormula)
  have h7 := ((PureDelta0.isPair 1 (z0 + 7) 0).and (PureDelta0.isPair 2 0 (r + 7))).toPureFormula
  exact (PureFormula.ex (PureFormula.ex (PureFormula.ex (PureFormula.ex
    (PureFormula.ex (PureFormula.ex (PureFormula.ex
      (h1.and (h2.and (h3.and (h4.and (h5.and (h6.and h7))))))))))))).of_iff
    fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]

/-- Helper: `horRecord` characterizes `r = record (d.horPoset hi)` for any `ChainData`. -/
theorem horRecord_iff {W : Set ZFSet.{u}} [TransitiveModel W] {N : CTM.{u}}
    (hN : N.carrier = W) (d : ChainData N)
    {i r : ZFSet.{u}} (hi : i ∈ d.δ) (hr : r ∈ W) :
    (∃ P₁ ∈ W, ∃ L₁ ∈ W, ∃ P₂ ∈ W, ∃ L₂ ∈ W, ∃ P ∈ W, ∃ L ∈ W, ∃ q ∈ W,
      (∀ p ∈ W, p ∈ P₁ ↔ p ∈ d.I.poset.P ∧ p ⊆ ZFSet.prod i (entries W false)) ∧
      (∀ z ∈ W, z ∈ L₁ ↔ z ∈ d.I.poset.le ∧ ∃ p ∈ P₁, ∃ q' ∈ P₁, z = ZFSet.pair p q') ∧
      (∀ s ∈ W, s ∈ P₂ ↔
        (s ⊆ ZFSet.prod d.κ ZFSet.omega ∧ IsFunction s ∧
          (∃ a ∈ W, a = dom s ∧ HasInjectionIn W a ZFSet.omega) ∧
          (∀ t ∈ d.B, ∃ F ∈ W, F ⊆ d.κ ∧ (∃ n ∈ ZFSet.omega, HasInjectionIn W F n) ∧
            ∀ α ∈ d.κ, ∀ y ∈ ZFSet.omega, ∀ w ∈ ZFSet.omega, α ∉ F →
              ZFSet.pair α y ∈ s → ZFSet.pair α w ∈ t → y = w)) ∧
        ∀ z ∈ s, ∃ α ∈ d.κ, ∃ y ∈ ZFSet.omega, z = ZFSet.pair α y ∧
          ∃ β ∈ i, ZFSet.pair β α ∈ oddBijGraph d.κ) ∧
      (∀ z ∈ W, z ∈ L₂ ↔ ∃ s ∈ P₂, ∃ t ∈ P₂, z = ZFSet.pair s t ∧ t ⊆ s) ∧
      (∀ x ∈ W, x ∈ P ↔ ∃ p ∈ P₁, ∃ q' ∈ P₂,
        (p = ∅ ∧ q' = ∅ ∧ x = ∅) ∨ (¬(p = ∅ ∧ q' = ∅) ∧ x = ZFSet.pair p q')) ∧
      (∀ z ∈ W, z ∈ L ↔ ∃ p₁ ∈ P₁, ∃ q₁ ∈ P₂, ∃ p₂ ∈ P₁, ∃ q₂ ∈ P₂,
        ∃ x ∈ P, ∃ y ∈ P,
          ((p₁ = ∅ ∧ q₁ = ∅ ∧ x = ∅) ∨ (¬(p₁ = ∅ ∧ q₁ = ∅) ∧ x = ZFSet.pair p₁ q₁)) ∧
          ((p₂ = ∅ ∧ q₂ = ∅ ∧ y = ∅) ∨ (¬(p₂ = ∅ ∧ q₂ = ∅) ∧ y = ZFSet.pair p₂ q₂)) ∧
          z = ZFSet.pair x y ∧ ZFSet.pair p₁ p₂ ∈ L₁ ∧ ZFSet.pair q₁ q₂ ∈ L₂) ∧
      q = ZFSet.pair L ∅ ∧ r = ZFSet.pair P q) ↔
    r = record (d.horPoset hi) := by
  subst hN
  cases Subsingleton.elim ‹TransitiveModel N.carrier› N.model
  have hsub : i ⊆ d.κ := d.sub_κ hi
  have hP₁_eq (P₁ : ZFSet.{u}) (hP₁M : P₁ ∈ N.carrier) :
      (∀ p ∈ N.carrier, p ∈ P₁ ↔ p ∈ d.I.poset.P ∧ p ⊆ ZFSet.prod i (entries N.carrier false)) ↔
      P₁ = (d.realIter hi).poset.P := by
    constructor
    · intro h; ext p
      by_cases hp : p ∈ N.carrier
      · rw [h p hp, (d.realIter hi).mem_iff, d.I.mem_iff]
        constructor
        · rintro ⟨hv, hsp⟩
          refine ⟨hv.mem, hv.sub, hv.fn, fun j hj ↦ ?_, hv.pattern⟩
          obtain ⟨e, he⟩ := mem_dom.mp hj
          exact (ZFSet.pair_mem_prod.mp (hsp he)).1
        · intro hvi
          refine ⟨⟨hvi.mem, hvi.sub, hvi.fn,
            fun j hj ↦ d.C_len.symm ▸ hsub (hvi.bound hj), hvi.pattern⟩, fun z hz ↦ ?_⟩
          obtain ⟨j, -, e, he, rfl⟩ := ZFSet.mem_prod.mp (hvi.sub hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hvi.bound (mem_dom.mpr ⟨e, hz⟩), he⟩
      · exact ⟨fun h' ↦ (hp (TransitiveModel.trans hP₁M h')).elim,
          fun h' ↦ (hp (TransitiveModel.trans (d.realIter hi).poset.P_mem h')).elim⟩
    · rintro rfl p _
      rw [(d.realIter hi).mem_iff, d.I.mem_iff]
      constructor
      · intro hvi
        refine ⟨⟨hvi.mem, hvi.sub, hvi.fn,
          fun j hj ↦ d.C_len.symm ▸ hsub (hvi.bound hj), hvi.pattern⟩, fun z hz ↦ ?_⟩
        obtain ⟨j, -, e, he, rfl⟩ := ZFSet.mem_prod.mp (hvi.sub hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hvi.bound (mem_dom.mpr ⟨e, hz⟩), he⟩
      · rintro ⟨hv, hsp⟩
        refine ⟨hv.mem, hv.sub, hv.fn, fun j hj ↦ ?_, hv.pattern⟩
        obtain ⟨e, he⟩ := mem_dom.mp hj
        exact (ZFSet.pair_mem_prod.mp (hsp he)).1
  have hL₁_eq (L₁ : ZFSet.{u}) (hL₁M : L₁ ∈ N.carrier) :
      (∀ z ∈ N.carrier, z ∈ L₁ ↔ z ∈ d.I.poset.le ∧
        ∃ p ∈ (d.realIter hi).poset.P, ∃ q' ∈ (d.realIter hi).poset.P, z = ZFSet.pair p q') ↔
      L₁ = (d.realIter hi).poset.le := by
    constructor
    · intro h; ext z
      by_cases hz : z ∈ N.carrier
      · rw [h z hz]
        constructor
        · rintro ⟨hzI, p, hp, q, hq, rfl⟩
          exact ((d.realIter hi).le_iff_extends
            ((d.realIter hi).mem_iff.mp hp) ((d.realIter hi).mem_iff.mp hq)).mpr
            (d.I.le_iff.mp hzI).2.2
        · intro hz'
          obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp ((d.realIter hi).poset.le_subset hz')
          refine ⟨d.I.le_iff.mpr ⟨d.I.mem_iff.mp ?_, d.I.mem_iff.mp ?_,
            ((d.realIter hi).le_iff.mp hz').2.2⟩, p, hp, q, hq, rfl⟩
          · exact ((hP₁_eq _ (d.realIter hi).poset.P_mem).mpr rfl p
              (TransitiveModel.trans (d.realIter hi).poset.P_mem hp)).mp hp |>.1
          · exact ((hP₁_eq _ (d.realIter hi).poset.P_mem).mpr rfl q
              (TransitiveModel.trans (d.realIter hi).poset.P_mem hq)).mp hq |>.1
      · exact ⟨fun h' ↦ (hz (TransitiveModel.trans hL₁M h')).elim,
          fun h' ↦ (hz (TransitiveModel.trans (d.realIter hi).poset.le_mem h')).elim⟩
    · rintro rfl z _
      constructor
      · intro hz'
        obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp ((d.realIter hi).poset.le_subset hz')
        refine ⟨d.I.le_iff.mpr ⟨?_, ?_, ((d.realIter hi).le_iff.mp hz').2.2⟩, p, hp, q, hq, rfl⟩
        · exact d.I.mem_iff.mp (((hP₁_eq _ (d.realIter hi).poset.P_mem).mpr rfl p
            (TransitiveModel.trans (d.realIter hi).poset.P_mem hp)).mp hp).1
        · exact d.I.mem_iff.mp (((hP₁_eq _ (d.realIter hi).poset.P_mem).mpr rfl q
            (TransitiveModel.trans (d.realIter hi).poset.P_mem hq)).mp hq).1
      · rintro ⟨hzI, p, hp, q, hq, rfl⟩
        exact ((d.realIter hi).le_iff_extends
          ((d.realIter hi).mem_iff.mp hp) ((d.realIter hi).mem_iff.mp hq)).mpr
          (d.I.le_iff.mp hzI).2.2
  have hP₂_iff (s : ZFSet.{u}) (hs : s ∈ N.carrier) :
      ((s ⊆ ZFSet.prod d.κ ZFSet.omega ∧ IsFunction s ∧
          (∃ a ∈ N.carrier, a = dom s ∧ HasInjectionIn N.carrier a ZFSet.omega) ∧
          (∀ t ∈ d.B, ∃ F ∈ N.carrier, F ⊆ d.κ ∧ (∃ n ∈ ZFSet.omega, HasInjectionIn N.carrier F n) ∧
            ∀ α ∈ d.κ, ∀ y ∈ ZFSet.omega, ∀ w ∈ ZFSet.omega, α ∉ F →
              ZFSet.pair α y ∈ s → ZFSet.pair α w ∈ t → y = w)) ∧
        ∀ z ∈ s, ∃ α ∈ d.κ, ∃ y ∈ ZFSet.omega, z = ZFSet.pair α y ∧
          ∃ β ∈ i, ZFSet.pair β α ∈ oddBijGraph d.κ) ↔
      s ∈ (d.discPoset hi).P := by
    rw [inPatterns_iff d.S hs, ChainData.discPoset, System.mem_poset]
    refine and_congr_right fun hsp ↦ ?_
    have hass := ((mem_assignments d.κ_mem).mp (d.S.mem_patterns.mp hsp).1).2.1
    constructor
    · intro h α hα
      obtain ⟨y, hy⟩ := mem_dom.mp hα
      obtain ⟨α', -, y', -, he, β, hβi, hβα⟩ := h _ hy
      have hαeq : α' = α := (ZFSet.pair_inj.mp he).1.symm
      rw [hαeq] at hβα
      exact (mem_oddSet_iff_oddBijGraph hsub).mpr ⟨β, hβi, hβα⟩
    · intro h z hz
      obtain ⟨α, hακ, y, hyω, rfl⟩ := ZFSet.mem_prod.mp (hass hz)
      obtain ⟨β, hβi, hβα⟩ := (mem_oddSet_iff_oddBijGraph hsub).mp (h (mem_dom.mpr ⟨y, hz⟩))
      exact ⟨α, hακ, y, hyω, rfl, β, hβi, hβα⟩
  have htop : (d.horPoset hi).one = ∅ := d.hor_top hi
  constructor
  · rintro ⟨P₁, hP₁M, L₁, hL₁M, P₂, hP₂M, L₂, hL₂M, P, hPM, L, hLM, q, -,
      h1, h2, h3, h4, h5, h6, rfl, rfl⟩
    have hP₁e : P₁ = (d.realIter hi).poset.P := (hP₁_eq P₁ hP₁M).mp h1
    subst hP₁e
    have hL₁e : L₁ = (d.realIter hi).poset.le := (hL₁_eq L₁ hL₁M).mp h2
    subst hL₁e
    have hP₂e : P₂ = (d.discPoset hi).P := by
      ext s; by_cases hs : s ∈ N.carrier
      · exact (h3 s hs).trans (hP₂_iff s hs)
      · exact ⟨fun h' ↦ (hs (TransitiveModel.trans hP₂M h')).elim,
          fun h' ↦ (hs (TransitiveModel.trans (d.discPoset hi).P_mem h')).elim⟩
    subst hP₂e
    have hL₂e : L₂ = (d.discPoset hi).le :=
      (isSubOrder_all_iff hL₂M (d.discPoset hi).P_mem).mp h4
    subst hL₂e
    have hPe : P = (d.horPoset hi).P := by
      ext x; by_cases hx : x ∈ N.carrier
      · rw [h5 x hx, ChainData.horPoset]
        change _ ↔ x ∈ points (d.realIter hi).poset.P (d.discPoset hi).P
        rw [mem_points]
        exact exists_congr fun p ↦ and_congr_right fun _ ↦
          exists_congr fun q' ↦ and_congr_right fun _ ↦ pack_eq_iff
      · exact ⟨fun h' ↦ (hx (TransitiveModel.trans hPM h')).elim,
          fun h' ↦ (hx (TransitiveModel.trans (d.horPoset hi).P_mem h')).elim⟩
    subst hPe
    have hLe : L = (d.horPoset hi).le := by
      ext z; by_cases hz : z ∈ N.carrier
      · rw [h6 z hz, ChainData.horPoset]
        constructor
        · rintro ⟨p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂, x, -, y, -, hx, hy, rfl, hl₁, hl₂⟩
          rw [pack_eq_iff.mp hx, pack_eq_iff.mp hy]
          exact product_le.mpr ⟨hl₁, hl₂⟩
        · intro hz'
          obtain ⟨x, hx, y, hy, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz'
          obtain ⟨p₁, hp₁, q₁, hq₁, rfl⟩ := mem_points.mp hx
          obtain ⟨p₂, hp₂, q₂, hq₂, rfl⟩ := mem_points.mp hy
          obtain ⟨hl₁, hl₂⟩ := below_iff.mp hb
          exact ⟨p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂,
            CaptureJoint.pack p₁ q₁, hx, CaptureJoint.pack p₂ q₂, hy,
            pack_eq_iff.mpr rfl, pack_eq_iff.mpr rfl, rfl, hl₁, hl₂⟩
      · exact ⟨fun h' ↦ (hz (TransitiveModel.trans hLM h')).elim,
          fun h' ↦ (hz (TransitiveModel.trans (d.horPoset hi).le_mem h')).elim⟩
    subst hLe
    change ZFSet.pair (d.horPoset hi).P (ZFSet.pair (d.horPoset hi).le ∅) =
      ZFSet.pair (d.horPoset hi).P (ZFSet.pair (d.horPoset hi).le (d.horPoset hi).one)
    rw [htop]
  · rintro rfl
    refine ⟨(d.realIter hi).poset.P, (d.realIter hi).poset.P_mem,
      (d.realIter hi).poset.le, (d.realIter hi).poset.le_mem,
      (d.discPoset hi).P, (d.discPoset hi).P_mem,
      (d.discPoset hi).le, (d.discPoset hi).le_mem,
      (d.horPoset hi).P, (d.horPoset hi).P_mem,
      (d.horPoset hi).le, (d.horPoset hi).le_mem,
      ZFSet.pair (d.horPoset hi).le ∅, pair_mem (d.horPoset hi).le_mem (empty_mem _),
      (hP₁_eq _ (d.realIter hi).poset.P_mem).mpr rfl,
      (hL₁_eq _ (d.realIter hi).poset.le_mem).mpr rfl,
      fun s hs ↦ (hP₂_iff s hs).symm,
      (isSubOrder_all_iff (d.discPoset hi).le_mem (d.discPoset hi).P_mem).mpr rfl,
      fun x _ ↦ by
        change x ∈ points (d.realIter hi).poset.P (d.discPoset hi).P ↔ _
        rw [mem_points]
        exact exists_congr fun p ↦ and_congr_right fun _ ↦
          exists_congr fun q' ↦ and_congr_right fun _ ↦ pack_eq_iff.symm,
      fun z _ ↦ ?_, rfl, by unfold record triple; rw [htop]⟩
    constructor
    · intro hz'
      obtain ⟨x, hx, y, hy, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz'
      obtain ⟨p₁, hp₁, q₁, hq₁, rfl⟩ := mem_points.mp hx
      obtain ⟨p₂, hp₂, q₂, hq₂, rfl⟩ := mem_points.mp hy
      obtain ⟨hl₁, hl₂⟩ := below_iff.mp hb
      exact ⟨p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂,
        CaptureJoint.pack p₁ q₁, hx, CaptureJoint.pack p₂ q₂, hy,
        pack_eq_iff.mpr rfl, pack_eq_iff.mpr rfl, rfl, hl₁, hl₂⟩
    · rintro ⟨p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂, x, -, y, -, hx, hy, rfl, hl₁, hl₂⟩
      rw [pack_eq_iff.mp hx, pack_eq_iff.mp hy]
      exact product_le.mpr ⟨hl₁, hl₂⟩

/-- `PureFormula` characterizing `r = record (patPoset i)`. -/
theorem pf_patRecord (i r tok tokSet tokB κ eBG oBG ω z0 : ℕ) :
    PureFormula fun (W : Set ZFSet.{u}) ρ ↦
      ∃ P ∈ W, ∃ L ∈ W, ∃ q ∈ W,
        (∀ s ∈ W, s ∈ P ↔
          (s ⊆ ZFSet.prod (ρ tokSet) (ρ ω) ∧ IsFunction s ∧
            (∃ d ∈ W, d = dom s ∧ HasInjectionIn W d (ρ ω)) ∧
            (∀ t ∈ ρ tokB, ∃ F ∈ W, F ⊆ ρ tokSet ∧ (∃ n ∈ ρ ω, HasInjectionIn W F n) ∧
              ∀ α ∈ ρ tokSet, ∀ y ∈ ρ ω, ∀ w ∈ ρ ω, α ∉ F →
                ZFSet.pair α y ∈ s → ZFSet.pair α w ∈ t → y = w)) ∧
          ∀ z ∈ s, ∃ y ∈ ρ tokSet, ∃ n ∈ ρ ω, z = ZFSet.pair y n ∧
            ∃ α ∈ ρ κ, (¬ ∃ β ∈ ρ i, ZFSet.pair β α ∈ ρ eBG) ∧
              (¬ ∃ β ∈ ρ i, ZFSet.pair β α ∈ ρ oBG) ∧ ZFSet.pair α y ∈ ρ tok) ∧
        (∀ z ∈ W, z ∈ L ↔ ∃ s ∈ P, ∃ t ∈ P, z = ZFSet.pair s t ∧ t ⊆ s) ∧
        q = ZFSet.pair L (ρ z0) ∧ ρ r = ZFSet.pair P q := by
  -- Inside 3 `ex` binders: `0=q, 1=L, 2=P, k+3 = ρ k`.
  let hdp : PureDelta0 fun η : ℕ → ZFSet.{u} ↦
      ∀ z ∈ η 0, ∃ y ∈ η (tokSet + 4), ∃ n ∈ η (ω + 4), z = ZFSet.pair y n ∧
        ∃ α ∈ η (κ + 4), (¬ ∃ β ∈ η (i + 4), ZFSet.pair β α ∈ η (eBG + 4)) ∧
          (¬ ∃ β ∈ η (i + 4), ZFSet.pair β α ∈ η (oBG + 4)) ∧ ZFSet.pair α y ∈ η (tok + 4) :=
    (PureDelta0.ball 0 (PureDelta0.bex (tokSet + 5) (PureDelta0.bex (ω + 6)
      ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex (κ + 7)
          (((PureDelta0.bex (i + 8) (PureDelta0.pair_mem 0 1 (eBG + 9))).not).and
            (((PureDelta0.bex (i + 8) (PureDelta0.pair_mem 0 1 (oBG + 9))).not).and
              (PureDelta0.pair_mem 0 2 (tok + 8))))))))).of_iff
      fun _ ↦ by simp only [envCons_zero, envCons_succ]
  have h1 := PureFormula.all ((PureDelta0.mem 0 3).toPureFormula.iff
    ((pf_inPatterns 0 (tokSet + 4) (tokB + 4) (ω + 4)).and hdp.toPureFormula))
  have h2 := pf_isSubOrder_all 1 2
  have h3 := ((PureDelta0.isPair 1 (z0 + 3) 0).and (PureDelta0.isPair 2 0 (r + 3))).toPureFormula
  exact (PureFormula.ex (PureFormula.ex (PureFormula.ex (h1.and (h2.and h3))))).of_iff
    fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]

/-- Helper: `patRecord` characterizes `r = record (d.patPoset hi)` for any `ChainData`. -/
theorem patRecord_iff {W : Set ZFSet.{u}} [TransitiveModel W] {N : CTM.{u}}
    (hN : N.carrier = W) (d : ChainData N)
    {i r : ZFSet.{u}} (hi : i ∈ d.δ) (hr : r ∈ W) :
    (∃ P ∈ W, ∃ L ∈ W, ∃ q ∈ W,
      (∀ s ∈ W, s ∈ P ↔
        (s ⊆ ZFSet.prod d.tokSet ZFSet.omega ∧ IsFunction s ∧
          (∃ a ∈ W, a = dom s ∧ HasInjectionIn W a ZFSet.omega) ∧
          (∀ t ∈ Bij.relabelSet d.tok d.B, ∃ F ∈ W, F ⊆ d.tokSet ∧
            (∃ n ∈ ZFSet.omega, HasInjectionIn W F n) ∧
            ∀ α ∈ d.tokSet, ∀ y ∈ ZFSet.omega, ∀ w ∈ ZFSet.omega, α ∉ F →
              ZFSet.pair α y ∈ s → ZFSet.pair α w ∈ t → y = w)) ∧
        ∀ z ∈ s, ∃ y ∈ d.tokSet, ∃ n ∈ ZFSet.omega, z = ZFSet.pair y n ∧
          ∃ α ∈ d.κ, (¬ ∃ β ∈ i, ZFSet.pair β α ∈ evenBijGraph d.κ) ∧
            (¬ ∃ β ∈ i, ZFSet.pair β α ∈ oddBijGraph d.κ) ∧ ZFSet.pair α y ∈ d.tok) ∧
      (∀ z ∈ W, z ∈ L ↔ ∃ s ∈ P, ∃ t ∈ P, z = ZFSet.pair s t ∧ t ⊆ s) ∧
      q = ZFSet.pair L ∅ ∧ r = ZFSet.pair P q) ↔
    r = record (d.patPoset hi) := by
  subst hN
  cases Subsingleton.elim ‹TransitiveModel N.carrier› N.model
  have hsub : i ⊆ d.κ := d.sub_κ hi
  have hP_iff (s : ZFSet.{u}) (hs : s ∈ N.carrier) :
      ((s ⊆ ZFSet.prod d.tokSet ZFSet.omega ∧ IsFunction s ∧
          (∃ a ∈ N.carrier, a = dom s ∧ HasInjectionIn N.carrier a ZFSet.omega) ∧
          (∀ t ∈ Bij.relabelSet d.tok d.B, ∃ F ∈ N.carrier, F ⊆ d.tokSet ∧
            (∃ n ∈ ZFSet.omega, HasInjectionIn N.carrier F n) ∧
            ∀ α ∈ d.tokSet, ∀ y ∈ ZFSet.omega, ∀ w ∈ ZFSet.omega, α ∉ F →
              ZFSet.pair α y ∈ s → ZFSet.pair α w ∈ t → y = w)) ∧
        ∀ z ∈ s, ∃ y ∈ d.tokSet, ∃ n ∈ ZFSet.omega, z = ZFSet.pair y n ∧
          ∃ α ∈ d.κ, (¬ ∃ β ∈ i, ZFSet.pair β α ∈ evenBijGraph d.κ) ∧
            (¬ ∃ β ∈ i, ZFSet.pair β α ∈ oddBijGraph d.κ) ∧ ZFSet.pair α y ∈ d.tok) ↔
      s ∈ (d.patPoset hi).P := by
    rw [inPatterns_iff d.tokSys hs, ChainData.patPoset, System.mem_poset]
    refine and_congr_right fun hsp ↦ ?_
    have hass := ((mem_assignments d.tokSys.coords).mp (d.tokSys.mem_patterns.mp hsp).1).2.1
    constructor
    · intro h y hy
      obtain ⟨n, hn⟩ := mem_dom.mp hy
      obtain ⟨y', -, n', -, he, α, hακ, hne, hno, hαy⟩ := h _ hn
      have hy' : y' = y := (ZFSet.pair_inj.mp he).1.symm
      rw [hy'] at hαy
      refine d.tok_bij.mem_img.mpr ⟨α, ?_, hαy⟩
      rw [tailSet, usedSet, ZFSet.mem_sdiff, ZFSet.mem_union, not_or]
      exact ⟨hακ, mt (mem_evenSet_iff_evenBijGraph hsub).mp hne,
        mt (mem_oddSet_iff_oddBijGraph hsub).mp hno⟩
    · intro h z hz
      obtain ⟨y, hyT, n, hnω, rfl⟩ := ZFSet.mem_prod.mp (hass hz)
      obtain ⟨α, hαt, hαy⟩ := d.tok_bij.mem_img.mp (h (mem_dom.mpr ⟨n, hz⟩))
      rw [tailSet, usedSet, ZFSet.mem_sdiff, ZFSet.mem_union, not_or] at hαt
      exact ⟨y, hyT, n, hnω, rfl, α, hαt.1,
        mt (mem_evenSet_iff_evenBijGraph hsub).mpr hαt.2.1,
        mt (mem_oddSet_iff_oddBijGraph hsub).mpr hαt.2.2, hαy⟩
  constructor
  · rintro ⟨P, hPM, L, hLM, q, -, h1, h2, rfl, rfl⟩
    have hPe : P = (d.patPoset hi).P := by
      ext s; by_cases hs : s ∈ N.carrier
      · exact (h1 s hs).trans (hP_iff s hs)
      · exact ⟨fun h' ↦ (hs (TransitiveModel.trans hPM h')).elim,
          fun h' ↦ (hs (TransitiveModel.trans (d.patPoset hi).P_mem h')).elim⟩
    subst hPe
    have hLe : L = (d.patPoset hi).le := (isSubOrder_all_iff hLM (d.patPoset hi).P_mem).mp h2
    subst hLe
    rfl
  · rintro rfl
    exact ⟨(d.patPoset hi).P, (d.patPoset hi).P_mem,
      (d.patPoset hi).le, (d.patPoset hi).le_mem,
      ZFSet.pair (d.patPoset hi).le ∅, pair_mem (d.patPoset hi).le_mem (empty_mem _),
      fun s hs ↦ (hP_iff s hs).symm,
      (isSubOrder_all_iff (d.patPoset hi).le_mem (d.patPoset hi).P_mem).mpr rfl,
      rfl, rfl⟩

end TopologyByExample.Forcing.CaptureSymmetry
