/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Proper.HThetaTruth

/-!
# Iterations of inaccessible length

A countable support iteration whose length is a regular cardinal `κ > ω₁` has the `κ`-chain
condition if its earlier stages are smaller than `κ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ChainConditions

/-- Proves `(csIterPoset M spec hβ).Le (restrict u β) (restrict p β)` from the inductive
hypothesis on coordinates `< β`. -/
private theorem csIter_disjoint_merge_le_side {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α β p r u : ZFSet.{u}} (hα : α ∈ insert κ κ) (hβ : β ∈ insert κ κ)
    (hp : p ∈ (csIterPoset M spec (ZFSet.mem_insert κ κ)).P)
    (hr : r ∈ (csIterPoset M spec hα).P)
    (hrp : (csIterPoset M spec hα).Le r (restrict p α))
    (huβP : restrict u β ∈ (csIterPoset M spec hβ).P)
    (huRestrα : restrict u α = r)
    (hrSubU : ∀ z ∈ r, z ∈ u)
    (htSub : ∀ γ v, ZFSet.pair γ v ∈ p → γ ∉ α → ZFSet.pair γ v ∈ u)
    (hIHLe : ∀ γ (hγβ : γ ∈ β),
      (csIterPoset M spec (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hβ hγβ))).Le
        (restrict u γ) (restrict p γ)) :
    (csIterPoset M spec hβ).Le (restrict u β) (restrict p β) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hαM := csIter_mem_M spec hα; have hαOrd := csIter_isOrdinal spec hα
  have hβM := csIter_mem_M spec hβ; have hβOrd := csIter_isOrdinal spec hβ
  have hpS := (mem_csIterP spec (ZFSet.mem_insert κ κ)).mp hp
  have hrS := (mem_csIterP spec hα).mp hr
  have huβFn := ((mem_csIterP spec hβ).mp huβP).2.1
  have hpβP := csIterP_restrict_mem spec hβOrd hβM spec.κ_mem hp
  refine (csIterPoset_le_iff spec hβ).mpr ⟨huβP, hpβP, fun γ hγd => ?_, fun γ hγβ hγd => ?_⟩
  · obtain ⟨v, hv⟩ := mem_dom.mp hγd
    obtain ⟨hvp, x, hxβ, y, hEq⟩ := mem_restrict.mp hv
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    by_cases hγα : γ ∈ α
    · have hγrp : γ ∈ dom (restrict p α) :=
        mem_dom.mpr ⟨v, mem_restrict.mpr ⟨hvp, γ, hγα, v, rfl⟩⟩
      obtain ⟨w, hw⟩ := mem_dom.mp (((csIterPoset_le_iff spec hα).mp hrp).2.2.1 hγrp)
      exact mem_dom.mpr ⟨w, mem_restrict.mpr ⟨hrSubU _ hw, γ, hxβ, w, rfl⟩⟩
    · exact mem_dom.mpr ⟨v, mem_restrict.mpr ⟨htSub γ v hvp hγα, γ, hxβ, v, rfl⟩⟩
  · have hγκ := csIter_subset_kappa spec hβ hγβ
    have hγSubβ : γ ⊆ β := hβOrd.isTransitive γ hγβ
    have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
    rw [restrict_restrict_of_subset hγSubβ]
    obtain ⟨v, hv⟩ := mem_dom.mp hγd
    have hvp := (mem_restrict.mp hv).1
    by_cases hγα : γ ∈ α
    · have hγSubα : γ ⊆ α := hαOrd.isTransitive γ hγα
      have hγrp : γ ∈ dom (restrict p α) :=
        mem_dom.mpr ⟨v, mem_restrict.mpr ⟨hvp, γ, hγα, v, rfl⟩⟩
      have hRγ : restrict u γ = restrict r γ := by
        rw [← restrict_restrict_of_subset hγSubα, huRestrα]
      have hγr : γ ∈ dom r := ((csIterPoset_le_iff spec hα).mp hrp).2.2.1 hγrp
      have hAr : apply (restrict u β) γ = apply r γ :=
        apply_eq_of_mem huβFn (mem_restrict.mpr ⟨hrSubU _ (pair_apply_mem hrS.2.1 hγr),
          γ, hγβ, _, rfl⟩)
      have hAp : apply (restrict p β) γ = apply (restrict p α) γ := by
        have h1 := apply_eq_of_mem ((mem_csIterP spec hβ).mp hpβP).2.1 hv
        have h2 := apply_eq_of_mem ((mem_csIterP spec hα).mp
          (csIterP_restrict_mem spec hαOrd hαM spec.κ_mem hp)).2.1
          (mem_restrict.mpr ⟨hvp, γ, hγα, v, rfl⟩)
        rw [h1, h2]
      rw [hRγ, hAr, hAp]
      exact ((csIterPoset_le_iff spec hα).mp hrp).2.2.2 γ hγα hγrp
    · have hAp : apply (restrict p β) γ = v :=
        apply_eq_of_mem ((mem_csIterP spec hβ).mp hpβP).2.1 hv
      have hAu : apply (restrict u β) γ = v :=
        apply_eq_of_mem huβFn (mem_restrict.mpr ⟨htSub γ v hvp hγα, γ, hγβ, v, rfl⟩)
      rw [hAu, hAp]
      let Pγ := csIterPoset M spec hγIn; let Qγ := csIterStageQ M spec hγκ
      have hvB := (hpS.2.2.2.2 γ hγκ (mem_dom.mpr ⟨v, hvp⟩)).1
      have hvEq : apply p γ = v := apply_eq_of_mem hpS.2.1 hvp
      rw [hvEq] at hvB
      have huγLe := hIHLe γ hγβ
      have hForcesMem : ForcesMem Pγ (restrict u γ) v Qγ.qP := by
        have h1 := (hpS.2.2.2.2 γ hγκ (mem_dom.mpr ⟨v, hvp⟩)).2
        rw [hvEq] at h1; exact ForcesMem.mono h1 huγLe
      refine (forcesMem_iff_forall_generic M Pγ huγLe.mem_left
        (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hvB) (hTrans Qγ.B_mem hvB))
        Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hvB) (Qγ.B_names _ hvB))
        Qγ.Q_le_name).mpr fun K hK huγK => ?_
      rw [val_opairName hK.one_mem, ← Qγ.eval_le hK]
      have hvQP : val K v ∈ (Qγ.eval hK).P := by
        rw [Qγ.eval_P hK]
        exact (truth_mem hK (hTrans Qγ.B_mem hvB) Qγ.Q_P_mem (Qγ.B_names _ hvB)
          Qγ.Q_P_name).mpr ⟨restrict u γ, huγK, hForcesMem⟩
      exact (Qγ.eval hK).le_refl _ hvQP

/-- If `r ∈ P_α` extends both `p₁|_α` and `p₂|_α`, and `dom p₁` and `dom p₂` are disjoint above
`α`, then `u := r ∪ (p₁ \ p₁|_α) ∪ (p₂ \ p₂|_α) ∈ P_κ` is a common extension of `p₁` and `p₂`. -/
theorem csIter_disjoint_merge {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α p₁ p₂ r : ZFSet.{u}} (hα : α ∈ insert κ κ)
    (hp₁ : p₁ ∈ (csIterPoset M spec (ZFSet.mem_insert κ κ)).P)
    (hp₂ : p₂ ∈ (csIterPoset M spec (ZFSet.mem_insert κ κ)).P)
    (hr : r ∈ (csIterPoset M spec hα).P)
    (hr₁ : (csIterPoset M spec hα).Le r (restrict p₁ α))
    (hr₂ : (csIterPoset M spec hα).Le r (restrict p₂ α))
    (hDisj : ∀ γ ∈ dom p₁, γ ∈ dom p₂ → γ ∈ α) :
    ∃ u ∈ (csIterPoset M spec (ZFSet.mem_insert κ κ)).P,
      (csIterPoset M spec (ZFSet.mem_insert κ κ)).Le u p₁ ∧
      (csIterPoset M spec (ZFSet.mem_insert κ κ)).Le u p₂ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hκIn : κ ∈ insert κ κ := ZFSet.mem_insert κ κ
  have hαM := csIter_mem_M spec hα; have hαOrd := csIter_isOrdinal spec hα
  have hp₁S := (mem_csIterP spec hκIn).mp hp₁
  have hp₂S := (mem_csIterP spec hκIn).mp hp₂
  have hrS := (mem_csIterP spec hα).mp hr
  let t₁ := p₁ \ restrict p₁ α
  let t₂ := p₂ \ restrict p₂ α
  let u := (r ∪ t₁) ∪ t₂
  have ht₁M : t₁ ∈ M.carrier := TransitiveModel.sdiff_mem hp₁S.1 (restrict_mem hp₁S.1 hαM)
  have ht₂M : t₂ ∈ M.carrier := TransitiveModel.sdiff_mem hp₂S.1 (restrict_mem hp₂S.1 hαM)
  have huM : u ∈ M.carrier := TransitiveModel.union_mem (TransitiveModel.union_mem hrS.1 ht₁M) ht₂M
  have ht₁Mem : ∀ γ v, ZFSet.pair γ v ∈ t₁ ↔ ZFSet.pair γ v ∈ p₁ ∧ γ ∉ α := fun γ v => by
    simp only [t₁, ZFSet.mem_sdiff, mem_restrict]
    refine and_congr_right fun h => not_congr ⟨fun ⟨_, x, hxα, y, hEq⟩ => by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hxα, fun hγα => ⟨h, γ, hγα, v, rfl⟩⟩
  have ht₂Mem : ∀ γ v, ZFSet.pair γ v ∈ t₂ ↔ ZFSet.pair γ v ∈ p₂ ∧ γ ∉ α := fun γ v => by
    simp only [t₂, ZFSet.mem_sdiff, mem_restrict]
    refine and_congr_right fun h => not_congr ⟨fun ⟨_, x, hxα, y, hEq⟩ => by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hxα, fun hγα => ⟨h, γ, hγα, v, rfl⟩⟩
  have huFn : IsFunction u := by
    refine ⟨fun z hz => ?_, fun γ v₁ v₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_union.mp hz with hz1 | hz2
      · rcases ZFSet.mem_union.mp hz1 with hzr | hzt1
        · exact hrS.2.1.1 z hzr
        · exact hp₁S.2.1.1 z (ZFSet.mem_sdiff.mp hzt1).1
      · exact hp₂S.2.1.1 z (ZFSet.mem_sdiff.mp hz2).1
    · rcases ZFSet.mem_union.mp h1 with h1a | h1b <;>
        rcases ZFSet.mem_union.mp h2 with h2a | h2b
      · rcases ZFSet.mem_union.mp h1a with h1r | h1t <;>
          rcases ZFSet.mem_union.mp h2a with h2r | h2t
        · exact hrS.2.1.2 γ v₁ v₂ h1r h2r
        · exact ((ht₁Mem γ v₂).mp h2t).2 (hrS.2.2.1 (mem_dom.mpr ⟨v₁, h1r⟩)) |>.elim
        · exact ((ht₁Mem γ v₁).mp h1t).2 (hrS.2.2.1 (mem_dom.mpr ⟨v₂, h2r⟩)) |>.elim
        · exact hp₁S.2.1.2 γ v₁ v₂ ((ht₁Mem γ v₁).mp h1t).1 ((ht₁Mem γ v₂).mp h2t).1
      · rcases ZFSet.mem_union.mp h1a with h1r | h1t
        · exact ((ht₂Mem γ v₂).mp h2b).2 (hrS.2.2.1 (mem_dom.mpr ⟨v₁, h1r⟩)) |>.elim
        · have h1' := (ht₁Mem γ v₁).mp h1t; have h2' := (ht₂Mem γ v₂).mp h2b
          exact (h1'.2 (hDisj γ (mem_dom.mpr ⟨v₁, h1'.1⟩) (mem_dom.mpr ⟨v₂, h2'.1⟩))).elim
      · rcases ZFSet.mem_union.mp h2a with h2r | h2t
        · exact ((ht₂Mem γ v₁).mp h1b).2 (hrS.2.2.1 (mem_dom.mpr ⟨v₂, h2r⟩)) |>.elim
        · have h1' := (ht₂Mem γ v₁).mp h1b; have h2' := (ht₁Mem γ v₂).mp h2t
          exact (h2'.2 (hDisj γ (mem_dom.mpr ⟨v₂, h2'.1⟩) (mem_dom.mpr ⟨v₁, h1'.1⟩))).elim
      · exact hp₂S.2.1.2 γ v₁ v₂ ((ht₂Mem γ v₁).mp h1b).1 ((ht₂Mem γ v₂).mp h2b).1
  have huDomSub : dom u ⊆ κ := fun γ hγ => by
    obtain ⟨v, hv⟩ := mem_dom.mp hγ
    rcases ZFSet.mem_union.mp hv with h1 | h2
    · rcases ZFSet.mem_union.mp h1 with hr' | ht1
      · exact csIter_subset_kappa spec hα (hrS.2.2.1 (mem_dom.mpr ⟨v, hr'⟩))
      · exact hp₁S.2.2.1 (mem_dom.mpr ⟨v, ((ht₁Mem γ v).mp ht1).1⟩)
    · exact hp₂S.2.2.1 (mem_dom.mpr ⟨v, ((ht₂Mem γ v).mp h2).1⟩)
  have huDomCnt : IsCountableIn M.carrier (dom u) := by
    have hSub : dom u ⊆ (dom r ∪ dom p₁) ∪ dom p₂ := fun γ hγ => by
      obtain ⟨v, hv⟩ := mem_dom.mp hγ
      rcases ZFSet.mem_union.mp hv with h1 | h2
      · rcases ZFSet.mem_union.mp h1 with hr' | ht1
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨v, hr'⟩))))
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
            (Or.inr (mem_dom.mpr ⟨v, ((ht₁Mem γ v).mp ht1).1⟩))))
      · exact ZFSet.mem_union.mpr (Or.inr (mem_dom.mpr ⟨v, ((ht₂Mem γ v).mp h2).1⟩))
    exact isCountableIn_of_subset (dom_mem huM)
      (TransitiveModel.union_mem (TransitiveModel.union_mem (dom_mem hrS.1) (dom_mem hp₁S.1))
        (dom_mem hp₂S.1)) hSub
      (isCountableIn_union (TransitiveModel.union_mem (dom_mem hrS.1) (dom_mem hp₁S.1))
        (dom_mem hp₂S.1) (isCountableIn_union (dom_mem hrS.1) (dom_mem hp₁S.1)
          hrS.2.2.2.1 hp₁S.2.2.2.1) hp₂S.2.2.2.1)
  have huRestrα : restrict u α = r := by
    ext z; rw [mem_restrict]; constructor
    · rintro ⟨hzu, γ, hγα, v, rfl⟩
      rcases ZFSet.mem_union.mp hzu with h1 | h2
      · rcases ZFSet.mem_union.mp h1 with hr' | ht1
        · exact hr'
        · exact (((ht₁Mem γ v).mp ht1).2 hγα).elim
      · exact (((ht₂Mem γ v).mp h2).2 hγα).elim
    · intro hzr
      obtain ⟨γ, v, rfl⟩ := hrS.2.1.1 z hzr
      exact ⟨ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hzr))),
        γ, hrS.2.2.1 (mem_dom.mpr ⟨v, hzr⟩), v, rfl⟩
  -- Simultaneous induction on `β ∈ insert κ κ`: `u|_β ∈ P_β`, `u|_β ≤_β p₁|_β`, `u|_β ≤_β p₂|_β`.
  have hMain : ∀ {β : ZFSet.{u}} (hβ : β ∈ insert κ κ),
      restrict u β ∈ (csIterPoset M spec hβ).P ∧
      (csIterPoset M spec hβ).Le (restrict u β) (restrict p₁ β) ∧
      (csIterPoset M spec hβ).Le (restrict u β) (restrict p₂ β) := by
    intro β
    induction hrk : β.rank using WellFoundedLT.induction generalizing β with
    | ind rk ih =>
      intro hβ
      have hβM := csIter_mem_M spec hβ; have hβOrd := csIter_isOrdinal spec hβ
      have huβM : restrict u β ∈ M.carrier := restrict_mem huM hβM
      have huβFn : IsFunction (restrict u β) := isFunction_restrict huFn
      have huβDomSub : dom (restrict u β) ⊆ β := fun γ hγ => by
        obtain ⟨v, hv⟩ := mem_dom.mp hγ
        obtain ⟨_, x, hxβ, y, hEq⟩ := mem_restrict.mp hv
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hxβ
      have huβDomCnt : IsCountableIn M.carrier (dom (restrict u β)) :=
        isCountableIn_of_subset (dom_mem huβM) (dom_mem huM) (fun γ hγ => by
          obtain ⟨v, hv⟩ := mem_dom.mp hγ; exact mem_dom.mpr ⟨v, (mem_restrict.mp hv).1⟩) huDomCnt
      have huβP : restrict u β ∈ (csIterPoset M spec hβ).P := by
        refine (mem_csIterP spec hβ).mpr ⟨huβM, huβFn, huβDomSub, huβDomCnt, fun γ hγβ hγd => ?_⟩
        have hγκ := csIter_subset_kappa spec hβ hγβ
        have hγSubβ : γ ⊆ β := hβOrd.isTransitive γ hγβ
        have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
        have hPair := pair_apply_mem huβFn hγd
        have hPairU := (mem_restrict.mp hPair).1
        have hRestrEq : restrict (restrict u β) γ = restrict u γ :=
          restrict_restrict_of_subset hγSubβ
        rw [hRestrEq]
        rcases ZFSet.mem_union.mp hPairU with h1 | h2
        · rcases ZFSet.mem_union.mp h1 with hzr | hzt1
          · have hγα : γ ∈ α := hrS.2.2.1 (mem_dom.mpr ⟨_, hzr⟩)
            have hγSubα : γ ⊆ α := hαOrd.isTransitive γ hγα
            have hRγ : restrict u γ = restrict r γ := by
              rw [← restrict_restrict_of_subset hγSubα, huRestrα]
            have hAγ : apply (restrict u β) γ = apply r γ := (apply_eq_of_mem hrS.2.1 hzr).symm
            rw [hRγ, hAγ]; exact hrS.2.2.2.2 γ hγα (mem_dom.mpr ⟨_, hzr⟩)
          · have h1' := (ht₁Mem γ _).mp hzt1
            have hAγ : apply (restrict u β) γ = apply p₁ γ := (apply_eq_of_mem hp₁S.2.1 h1'.1).symm
            have hIH := ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγβ) rfl hγIn
            have hB := hp₁S.2.2.2.2 γ hγκ (mem_dom.mpr ⟨_, h1'.1⟩)
            rw [hAγ]; exact ⟨hB.1, ForcesMem.mono hB.2 hIH.2.1⟩
        · have h2' := (ht₂Mem γ _).mp h2
          have hAγ : apply (restrict u β) γ = apply p₂ γ := (apply_eq_of_mem hp₂S.2.1 h2'.1).symm
          have hIH := ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγβ) rfl hγIn
          have hB := hp₂S.2.2.2.2 γ hγκ (mem_dom.mpr ⟨_, h2'.1⟩)
          rw [hAγ]; exact ⟨hB.1, ForcesMem.mono hB.2 hIH.2.2⟩
      have hrSubU : ∀ z ∈ r, z ∈ u := fun _ hz =>
        ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz)))
      exact ⟨huβP,
        csIter_disjoint_merge_le_side spec hα hβ hp₁ hr hr₁ huβP huRestrα hrSubU
          (fun γ v hvp hγα => ZFSet.mem_union.mpr
            (Or.inl (ZFSet.mem_union.mpr (Or.inr ((ht₁Mem γ v).mpr ⟨hvp, hγα⟩)))))
          (fun γ hγβ => (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγβ) rfl
            (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hβ hγβ))).2.1),
        csIter_disjoint_merge_le_side spec hα hβ hp₂ hr hr₂ huβP huRestrα hrSubU
          (fun γ v hvp hγα => ZFSet.mem_union.mpr
            (Or.inr ((ht₂Mem γ v).mpr ⟨hvp, hγα⟩)))
          (fun γ hγβ => (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγβ) rfl
            (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hβ hγβ))).2.2)⟩
  have hRes := hMain hκIn
  have huκ : restrict u κ = u := by
    ext z; rw [mem_restrict]; exact ⟨fun h => h.1, fun hz => by
      obtain ⟨γ, v, rfl⟩ := huFn.1 z hz; exact ⟨hz, γ, huDomSub (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
  have hp₁κ : restrict p₁ κ = p₁ := by
    ext z; rw [mem_restrict]; exact ⟨fun h => h.1, fun hz => by
      obtain ⟨γ, v, rfl⟩ := hp₁S.2.1.1 z hz
      exact ⟨hz, γ, hp₁S.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
  have hp₂κ : restrict p₂ κ = p₂ := by
    ext z; rw [mem_restrict]; exact ⟨fun h => h.1, fun hz => by
      obtain ⟨γ, v, rfl⟩ := hp₂S.2.1.1 z hz
      exact ⟨hz, γ, hp₂S.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
  rw [huκ, hp₁κ, hp₂κ] at hRes
  exact ⟨u, hRes.1, hRes.2.1, hRes.2.2⟩

/-- The condition on consecutive terms of the chain in `csIter_kappaCC_closing_chain`: `α ∈ β`, the
domains of the members `e(ξ)` of the antichain with `ξ ∈ α` are included in `β`, and every
restriction of a member of the antichain to `α` which is a condition is also the restriction of some
`e(ξ')` with `ξ' ∈ β`. -/
private def KappaCCStepCond (κ A e Pκ α β : ZFSet.{u}) : Prop :=
  α ∈ β ∧
  (∀ ξ ∈ α, ∀ p ∈ A, ZFSet.pair ξ p ∈ e → ∀ z ∈ p, ∃ x y, z = ZFSet.pair x y ∧ x ∈ β) ∧
  (∀ q ∈ Pκ, (∃ ξ ∈ κ, ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧
      (∀ z ∈ q, z ∈ p ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ α) ∧
      (∀ z ∈ p, (∃ x y, z = ZFSet.pair x y ∧ x ∈ α) → z ∈ q)) →
    ∃ ξ' ∈ β, ∃ p' ∈ A, ZFSet.pair ξ' p' ∈ e ∧
      (∀ z ∈ q, z ∈ p' ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ α) ∧
      (∀ z ∈ p', (∃ x y, z = ZFSet.pair x y ∧ x ∈ α) → z ∈ q))

private theorem pureDelta0_kappaCCStepCond :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      KappaCCStepCond (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 0) (ρ 1)) := by
  have hEqR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 1, z ∈ ρ 0 ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 2) ∧
      (∀ z ∈ ρ 0, (∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 2) → z ∈ ρ 1)) :=
    (PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
      (PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)))).and
    (PureDelta0.ball 0 ((PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)).imp
      (PureDelta0.mem 0 2)))
  exact (PureDelta0.mem 0 1).and
    ((PureDelta0.ball 0 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 6).imp
      (PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 1 6)))))).and
    (PureDelta0.ball 5
      ((PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and
          (hEqR.reindex (fun | 0 => 0 | 1 => 2 | _ => 3))))).imp
       (PureDelta0.bex 2 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and
          (hEqR.reindex (fun | 0 => 0 | 1 => 2 | _ => 3))))))))

/-- Bounds `⋃_{ξ ∈ α} dom (apply e ξ)` below `κ`. -/
private theorem csIter_kappaCC_bound_doms {M : CTM.{u}} {κ A e : ZFSet.{u}}
    (spec : CSIterSpec M κ) (hκReg : IsRegularCardinalIn M.carrier κ)
    (hWκ : ZFSet.omega.{u} ∈ κ)
    (hAM : A ∈ M.carrier) (hASub : A ⊆ csIterP M spec κ)
    (heM : e ∈ M.carrier) (heInj : IsInjection κ A e) {α : ZFSet.{u}} (hακ : α ∈ κ) :
    ∃ β₁ ∈ κ, ∀ ξ ∈ α, ∀ p ∈ A, ZFSet.pair ξ p ∈ e →
      ∀ z ∈ p, ∃ x y, z = ZFSet.pair x y ∧ x ∈ β₁ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hαM := hTrans spec.κ_mem hακ
  let U₁ := ZFSet.sep (fun x => ∃ ξ ∈ α, ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ x ∈ dom p) κ
  have hU₁M : U₁ ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧ ρ 0 ∈ dom p) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.mem_dom 2 0)))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [α, A, e] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      spec.κ_mem
  have hU₁Small : ∃ μ ∈ κ, HasInjectionIn M.carrier U₁ μ := by
    let fam := ZFSet.sep (fun d => ∃ ξ ∈ α, ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ d = dom p)
      (TransitiveModel.powersetIn M.carrier κ)
    have hFamM : fam ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧
            (∀ x ∈ ρ 0, x ∈ dom p) ∧ (∀ x ∈ dom p, x ∈ ρ 0)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
          ((PureDelta0.ball 2 (PureDelta0.mem_dom 0 1)).and
            (PureDelta0.ball_dom 0 (PureDelta0.mem 0 3)))))
      exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [α, A, e] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun p =>
          and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
            fun h => h ▸ ⟨fun _ hx => hx, fun _ hx => hx⟩⟩)
        (TransitiveModel.powersetIn_mem spec.κ_mem)
    have hFamInj : HasInjectionIn M.carrier fam α := by
      let f := ZFSet.sep (fun pr => ∃ ξ ∈ α, ∃ d ∈ fam, pr = ZFSet.pair ξ d ∧
        ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ d = dom p) (ZFSet.prod α fam)
      have hfM : f ∈ M.carrier := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ ξ ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair ξ d ∧
              ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧
                (∀ x ∈ d, x ∈ dom p) ∧ (∀ x ∈ dom p, x ∈ d)) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
              ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
                (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))))))
        exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [α, fam, A, e]
          fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl <;> assumption).of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]
          refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun d =>
            and_congr_right fun _ => and_congr_right fun _ => exists_congr fun p =>
            and_congr_right fun _ => and_congr_right fun _ =>
            ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
              fun h => h ▸ ⟨fun _ hx => hx, fun _ hx => hx⟩⟩)
          (TransitiveModel.prod_mem hαM hFamM)
      refine hasInjectionIn_of_hasSurjectionIn hFamM hαM
        ⟨f, hfM, ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩, fun d hd => ?_⟩
      · have hpA := apply_mem_codomain heInj.1 (hκReg.1.1.isTransitive _ hακ hξ)
        have hPair := pair_apply_mem (isFunction_of_isFunc heInj.1)
          (dom_eq_of_isFunc heInj.1 ▸ hκReg.1.1.isTransitive _ hακ hξ)
        have hpS := (mem_csIterP spec (ZFSet.mem_insert κ κ)).mp (hASub hpA)
        have hdFam : dom (apply e ξ) ∈ fam := ZFSet.mem_sep.mpr
          ⟨(TransitiveModel.mem_powersetIn spec.κ_mem).mpr ⟨dom_mem hpS.1, hpS.2.2.1⟩,
            ξ, hξ, apply e ξ, hpA, hPair, rfl⟩
        refine ⟨dom (apply e ξ), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hdFam⟩,
          ξ, hξ, dom (apply e ξ), hdFam, rfl, apply e ξ, hpA, hPair, rfl⟩, fun d' hd' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, p', _, hξp', hd'Eq⟩ := ZFSet.mem_sep.mp hd'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [hd'Eq, (isFunction_of_isFunc heInj.1).2 ξ p' (apply e ξ) hξp' hPair]
      · obtain ⟨_, ξ, hξ, p, hpA, hξp, hdEq⟩ := ZFSet.mem_sep.mp hd
        exact ⟨ξ, hξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hd⟩,
          ξ, hξ, d, hd, rfl, p, hpA, hξp, hdEq⟩⟩
    obtain ⟨μ, hμκ, hUInj⟩ := hasInjectionIn_sUnion_lt_of_regular spec.κ_mem hκReg hWκ hFamM
      ⟨α, hακ, hFamInj⟩ fun d hd => by
        obtain ⟨_, _, _, p, hpA, _, rfl⟩ := ZFSet.mem_sep.mp hd
        exact ⟨ZFSet.omega, hWκ, ((mem_csIterP spec (ZFSet.mem_insert κ κ)).mp (hASub hpA)).2.2.2.1⟩
    have hU₁Sub : U₁ ⊆ ZFSet.sUnion fam := fun x hx => by
      obtain ⟨_, ξ, hξ, p, hpA, hξp, hxd⟩ := ZFSet.mem_sep.mp hx
      have hpS := (mem_csIterP spec (ZFSet.mem_insert κ κ)).mp (hASub hpA)
      exact ZFSet.mem_sUnion.mpr ⟨dom p, ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn spec.κ_mem).mpr ⟨dom_mem hpS.1, hpS.2.2.1⟩,
          ξ, hξ, p, hpA, hξp, rfl⟩, hxd⟩
    exact ⟨μ, hμκ, hasInjectionIn_trans hU₁M (TransitiveModel.sUnion_mem hFamM)
      (hTrans spec.κ_mem hμκ) (hasInjectionIn_of_subset hU₁M hU₁Sub) hUInj⟩
  obtain ⟨β₁, hβ₁κ, hβ₁Bnd⟩ := exists_bound_lt_of_regular spec.κ_mem hκReg hWκ hU₁M
    (fun _ hx => (ZFSet.mem_sep.mp hx).1) hU₁Small
  refine ⟨β₁, hβ₁κ, fun ξ hξα p hpA hξp z hzp => ?_⟩
  have hpS := (mem_csIterP spec (ZFSet.mem_insert κ κ)).mp (hASub hpA)
  obtain ⟨x, y, rfl⟩ := hpS.2.1.1 z hzp
  exact ⟨x, y, rfl, hβ₁Bnd x (ZFSet.mem_sep.mpr ⟨hpS.2.2.1 (mem_dom.mpr ⟨y, hzp⟩),
    ξ, hξα, p, hpA, hξp, mem_dom.mpr ⟨y, hzp⟩⟩)⟩

/-- Every `α ∈ κ` has a closure step `β ∈ κ`. -/
private theorem csIter_kappaCC_step_exists {M : CTM.{u}} {κ A e : ZFSet.{u}}
    (spec : CSIterSpec M κ) (hκReg : IsRegularCardinalIn M.carrier κ)
    (h1κ : aleph1In M.carrier ∈ κ)
    (hSmallStage : ∀ α ∈ κ, ∃ μ ∈ κ, HasInjectionIn M.carrier (csIterP M spec α) μ)
    (hAM : A ∈ M.carrier) (hASub : A ⊆ csIterP M spec κ)
    (heM : e ∈ M.carrier) (heInj : IsInjection κ A e) {α : ZFSet.{u}} (hακ : α ∈ κ) :
    ∃ β ∈ κ, KappaCCStepCond κ A e (csIterP M spec κ) α β := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWκ : ZFSet.omega.{u} ∈ κ :=
    hκReg.1.1.isTransitive _ h1κ (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
  have hκLim : IsLimitOrdinal κ := isLimitOrdinal_of_isCardinalIn spec.κ_mem hκReg.1 hκReg.2.1
  have hαM := hTrans spec.κ_mem hακ
  obtain ⟨β₁, hβ₁κ, hβ₁Bnd⟩ :=
    csIter_kappaCC_bound_doms spec hκReg hWκ hAM hASub heM heInj hακ
  let Pα := csIterP M spec α
  have hPαM : Pα ∈ M.carrier := csIterP_mem spec hαM
  let W₂ := ZFSet.sep (fun ξ => ∃ q ∈ Pα,
    (∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ q = restrict p α) ∧
    ∀ η ∈ ξ, ∀ p' ∈ A, ZFSet.pair η p' ∈ e → q ≠ restrict p' α) κ
  have hW₂M : W₂ ∈ M.carrier := by
    have hEqR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 1, z ∈ ρ 0 ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 2) ∧
        (∀ z ∈ ρ 0, (∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 2) → z ∈ ρ 1)) :=
      (PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
        (PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)))).and
      (PureDelta0.ball 0 ((PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)).imp
        (PureDelta0.mem 0 2)))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q ∈ ρ 1, (∃ p ∈ ρ 2, ZFSet.pair (ρ 0) p ∈ ρ 3 ∧
            (∀ z ∈ q, z ∈ p ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 4) ∧
            (∀ z ∈ p, (∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 4) → z ∈ q)) ∧
          ∀ η ∈ ρ 0, ∀ p' ∈ ρ 2, ZFSet.pair η p' ∈ ρ 3 →
            ¬ ((∀ z ∈ q, z ∈ p' ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 4) ∧
               (∀ z ∈ p', (∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 4) → z ∈ q))) :=
      PureDelta0.bex 1 ((PureDelta0.bex 3 ((PureDelta0.pair_mem 2 0 5).and
        (hEqR.reindex (fun | 0 => 0 | 1 => 1 | _ => 6)))).and
        (PureDelta0.ball 1 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 6).imp
          (hEqR.reindex (fun | 0 => 0 | 1 => 2 | _ => 7)).not))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [Pα, A, e, α] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      have hIff : ∀ q p, ((∀ z ∈ q, z ∈ p ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ α) ∧
          (∀ z ∈ p, (∃ x y, z = ZFSet.pair x y ∧ x ∈ α) → z ∈ q)) ↔ q = restrict p α := by
        intro q p; constructor
        · rintro ⟨h1, h2⟩; ext z; rw [mem_restrict]
          exact ⟨fun hz => let ⟨hzp, x, y, hE, hx⟩ := h1 z hz; ⟨hzp, x, hx, y, hE⟩,
            fun ⟨hzp, x, hx, y, hE⟩ => h2 z hzp ⟨x, y, hE, hx⟩⟩
        · intro hEq; rw [hEq]; exact ⟨fun z hz => let ⟨hzp, x, hx, y, hE⟩ := mem_restrict.mp hz
            ⟨hzp, x, y, hE, hx⟩, fun z hzp ⟨x, y, hE, hx⟩ => mem_restrict.mpr ⟨hzp, x, hx, y, hE⟩⟩
      refine exists_congr fun q => and_congr_right fun _ => and_congr
        (exists_congr fun p => and_congr_right fun _ => and_congr_right fun _ => hIff q p)
        (forall_congr' fun η => imp_congr_right fun _ => forall_congr' fun p' =>
          imp_congr_right fun _ => imp_congr_right fun _ => not_congr (hIff q p'))) spec.κ_mem
  have hW₂Small : ∃ μ ∈ κ, HasInjectionIn M.carrier W₂ μ := by
    let g := ZFSet.sep (fun pr => ∃ ξ ∈ W₂, ∃ q ∈ Pα, pr = ZFSet.pair ξ q ∧
      (∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ q = restrict p α)) (ZFSet.prod W₂ Pα)
    have hgM : g ∈ M.carrier := by
      have hEqR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ z ∈ ρ 1, z ∈ ρ 0 ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 2) ∧
          (∀ z ∈ ρ 0, (∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 2) → z ∈ ρ 1)) :=
        (PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
          (PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)))).and
        (PureDelta0.ball 0 ((PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)).imp
          (PureDelta0.mem 0 2)))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair ξ q ∧
            ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧
              (∀ z ∈ q, z ∈ p ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 5) ∧
              (∀ z ∈ p, (∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 5) → z ∈ q)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
            (hEqR.reindex (fun | 0 => 0 | 1 => 1 | _ => 8))))))
      exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [W₂, Pα, A, e, α]
        fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun q =>
          and_congr_right fun _ => and_congr_right fun _ => exists_congr fun p =>
          and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => by
              rw [mem_restrict]
              exact ⟨fun hz => let ⟨hzp, x, y, hE, hx⟩ := h1 z hz; ⟨hzp, x, hx, y, hE⟩,
                fun ⟨hzp, x, hx, y, hE⟩ => h2 z hzp ⟨x, y, hE, hx⟩⟩,
            fun hEq => hEq ▸ ⟨fun z hz => let ⟨hzp, x, hx, y, hE⟩ := mem_restrict.mp hz
              ⟨hzp, x, y, hE, hx⟩, fun z hzp ⟨x, y, hE, hx⟩ =>
                mem_restrict.mpr ⟨hzp, x, hx, y, hE⟩⟩⟩)
        (TransitiveModel.prod_mem hW₂M hPαM)
    have hgInj : IsInjection W₂ Pα g := by
      refine ⟨⟨ZFSet.sep_subset, fun ξ hξW => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ q _ h1 h2 => ?_⟩
      · obtain ⟨_, q, hqPα, ⟨p, hpA, hξp, hqEq⟩, _⟩ := ZFSet.mem_sep.mp hξW
        refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξW, hqPα⟩,
          ξ, hξW, q, hqPα, rfl, p, hpA, hξp, hqEq⟩, fun q' hq' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, p', _, hξp', hq'Eq⟩ := ZFSet.mem_sep.mp hq'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [hq'Eq, hqEq, (isFunction_of_isFunc heInj.1).2 ξ p' p hξp' hξp]
      · obtain ⟨_, _, _, _, _, hE1, p₁, hp₁A, hξ₁p₁, hq1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨_, _, _, _, _, hE2, p₂, hp₂A, hξ₂p₂, hq2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        have hξ₁κ := (ZFSet.mem_sep.mp hξ₁).1; have hξ₂κ := (ZFSet.mem_sep.mp hξ₂).1
        rcases ZFSet.IsOrdinal.mem_trichotomous (hκReg.1.1.mem hξ₁κ) (hκReg.1.1.mem hξ₂κ) with
          hlt | heq | hgt
        · obtain ⟨_, q₂, _, ⟨p₂', _, hξ₂p₂', hq₂'⟩, hMin₂⟩ := ZFSet.mem_sep.mp hξ₂
          have hp₂Eq : p₂' = p₂ := (isFunction_of_isFunc heInj.1).2 ξ₂ p₂' p₂ hξ₂p₂' hξ₂p₂
          exact (hMin₂ ξ₁ hlt p₁ hp₁A hξ₁p₁ (hq₂'.trans (hp₂Eq ▸ hq2.symm.trans hq1))).elim
        · exact heq
        · obtain ⟨_, q₁, _, ⟨p₁', _, hξ₁p₁', hq₁'⟩, hMin₁⟩ := ZFSet.mem_sep.mp hξ₁
          have hp₁Eq : p₁' = p₁ := (isFunction_of_isFunc heInj.1).2 ξ₁ p₁' p₁ hξ₁p₁' hξ₁p₁
          exact (hMin₁ ξ₂ hgt p₂ hp₂A hξ₂p₂ (hq₁'.trans (hp₁Eq ▸ hq1.symm.trans hq2))).elim
    obtain ⟨μ, hμκ, hPαμ⟩ := hSmallStage α hακ
    exact ⟨μ, hμκ, hasInjectionIn_trans hW₂M hPαM (hTrans spec.κ_mem hμκ) ⟨g, hgM, hgInj⟩ hPαμ⟩
  obtain ⟨β₂, hβ₂κ, hβ₂Bnd⟩ := exists_bound_lt_of_regular spec.κ_mem hκReg hWκ hW₂M
    (fun _ hx => (ZFSet.mem_sep.mp hx).1) hW₂Small
  let β := insert α α ∪ β₁ ∪ β₂
  have hβκ : β ∈ κ := by
    have hMax : ∀ x ∈ κ, ∀ y ∈ κ, x ∪ y ∈ κ := fun x hx y hy => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hκReg.1.1.mem hx) (hκReg.1.1.mem hy) with h | rfl | h
      · have : x ∪ y = y := ZFSet.ext fun z => ⟨fun hz => (ZFSet.mem_union.mp hz).elim
          (fun hzx => (hκReg.1.1.mem hy).isTransitive _ h hzx) id,
          fun hzy => ZFSet.mem_union.mpr (Or.inr hzy)⟩
        rwa [this]
      · have : x ∪ x = x := ZFSet.ext fun z => by simp only [ZFSet.mem_union, or_self]
        rwa [this]
      · have : x ∪ y = x := ZFSet.ext fun z => ⟨fun hz => (ZFSet.mem_union.mp hz).elim id
          (fun hzy => (hκReg.1.1.mem hx).isTransitive _ h hzy),
          fun hzx => ZFSet.mem_union.mpr (Or.inl hzx)⟩
        rwa [this]
    exact hMax _ (hMax _ (hκLim.2.2 α hακ) β₁ hβ₁κ) β₂ hβ₂κ
  refine ⟨β, hβκ,
    ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert α α)))),
    fun ξ hξα p hpA hξp z hzp => ?_, fun q hqPκ ⟨ξ, hξκ, p, hpA, hξp, hq1, hq2⟩ => ?_⟩
  · obtain ⟨x, y, hEq, hx⟩ := hβ₁Bnd ξ hξα p hpA hξp z hzp
    exact ⟨x, y, hEq, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hx)))⟩
  · have hqEq : q = restrict p α := ZFSet.ext fun z => by
      rw [mem_restrict]
      exact ⟨fun hz => let ⟨hzp, x, y, hE, hx⟩ := hq1 z hz; ⟨hzp, x, hx, y, hE⟩,
        fun ⟨hzp, x, hx, y, hE⟩ => hq2 z hzp ⟨x, y, hE, hx⟩⟩
    have hqPα : q ∈ Pα := hqEq ▸ csIterP_restrict_mem spec (hκReg.1.1.mem hακ) hαM spec.κ_mem
      (hASub hpA)
    let T : Set Ordinal.{u} :=
      { o | ∃ η ∈ κ, o = η.rank ∧ ∃ p' ∈ A, ZFSet.pair η p' ∈ e ∧ q = restrict p' α }
    obtain ⟨η₀, hη₀κ, hη₀r, p₀, hp₀A, hη₀p₀, hqEq₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T
        ⟨ξ.rank, ξ, hξκ, rfl, p, hpA, hξp, hqEq⟩
    have hη₀W₂ : η₀ ∈ W₂ := ZFSet.mem_sep.mpr ⟨hη₀κ, q, hqPα, ⟨p₀, hp₀A, hη₀p₀, hqEq₀⟩,
      fun η' hη' p' hp'A hη'p' hq' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
        ⟨η', hκReg.1.1.isTransitive _ hη₀κ hη', rfl, p', hp'A, hη'p', hq'⟩
        (hη₀r ▸ ZFSet.rank_lt_of_mem hη')⟩
    refine ⟨η₀, ZFSet.mem_union.mpr (Or.inr (hβ₂Bnd η₀ hη₀W₂)), p₀, hp₀A, hη₀p₀, ?_, ?_⟩
    · intro z hz; rw [hqEq₀] at hz; obtain ⟨hzp, x, hx, y, hE⟩ := mem_restrict.mp hz
      exact ⟨hzp, x, y, hE, hx⟩
    · intro z hzp ⟨x, y, hE, hx⟩; rw [hqEq₀]; exact mem_restrict.mpr ⟨hzp, x, hx, y, hE⟩

/-- Constructs a closing `ω₁`-chain `γ : ω₁ → κ` under `IsRegularCardinalIn M κ`, `ω₁ ∈ κ`, and `∀
α ∈ κ, |P_α|^M < κ`. -/
private theorem csIter_kappaCC_closing_chain {M : CTM.{u}} {κ A e : ZFSet.{u}}
    (spec : CSIterSpec M κ) (hκReg : IsRegularCardinalIn M.carrier κ)
    (h1κ : aleph1In M.carrier ∈ κ)
    (hSmallStage : ∀ α ∈ κ, ∃ μ ∈ κ, HasInjectionIn M.carrier (csIterP M spec α) μ)
    (hAM : A ∈ M.carrier) (hASub : A ⊆ csIterP M spec κ)
    (heM : e ∈ M.carrier) (heInj : IsInjection κ A e) :
    ∃ γ ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) κ γ ∧
      (∀ δ₁ ∈ aleph1In M.carrier, ∀ δ₂ ∈ aleph1In M.carrier, δ₁ ∈ δ₂ →
        apply γ δ₁ ∈ apply γ δ₂) ∧
      (∀ δ ∈ aleph1In M.carrier, ∀ ξ ∈ apply γ δ,
        dom (apply e ξ) ⊆ apply γ (insert δ δ)) ∧
      (∀ δ ∈ aleph1In M.carrier, ∀ ξ ∈ κ,
        ∃ ξ' ∈ apply γ (insert δ δ),
          restrict (apply e ξ') (apply γ δ) = restrict (apply e ξ) (apply γ δ)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let Pκ := csIterP M spec κ
  have hPκM : Pκ ∈ M.carrier := csIterP_mem spec spec.κ_mem
  have hDef2 : Definable2 M.carrier (KappaCCStepCond κ A e Pκ) :=
    (pureDelta0_kappaCCStepCond.{u}.toDefinable2 [κ, A, e, Pκ] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact spec.κ_mem
      · exact hAM
      · exact heM
      · exact hPκM).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  obtain ⟨γ, hγM, hγFunc, hγMono, hγStep⟩ := exists_closing_omega1_chain spec.κ_mem hκReg h1κ hDef2
    fun α hακ => let ⟨β, hβκ, hC⟩ :=
      csIter_kappaCC_step_exists spec hκReg h1κ hSmallStage hAM hASub heM heInj hακ
      ⟨β, hβκ, hC.1, hC⟩
  refine ⟨γ, hγM, hγFunc, hγMono, fun δ hδ ξ hξ => ?_, fun δ hδ ξ hξ => ?_⟩
  · have hC := hγStep δ hδ
    have hξκ : ξ ∈ κ := hκReg.1.1.isTransitive _ (apply_mem_codomain hγFunc hδ) hξ
    have hpA := apply_mem_codomain heInj.1 hξκ
    have hξp := pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hξκ)
    intro x hx; obtain ⟨y, hxy⟩ := mem_dom.mp hx
    obtain ⟨x', y', hEq, hx'⟩ := hC.2.1 ξ hξ (apply e ξ) hpA hξp (ZFSet.pair x y) hxy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hx'
  · have hC := hγStep δ hδ
    have hδκ := apply_mem_codomain hγFunc hδ
    have hpA := apply_mem_codomain heInj.1 hξ
    have hξp := pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hξ)
    have hqPκ : restrict (apply e ξ) (apply γ δ) ∈ Pκ :=
      csIterP_mono spec (hTrans spec.κ_mem hδκ) spec.κ_mem (hκReg.1.1.isTransitive _ hδκ)
        (csIterP_restrict_mem spec (hκReg.1.1.mem hδκ) (hTrans spec.κ_mem hδκ) spec.κ_mem
          (hASub hpA))
    obtain ⟨ξ', hξ'B, p', _, hξ'p', h1, h2⟩ := hC.2.2 _ hqPκ ⟨ξ, hξ, apply e ξ, hpA, hξp,
      fun z hz => let ⟨hzp, x, hx, y, hE⟩ := mem_restrict.mp hz; ⟨hzp, x, y, hE, hx⟩,
      fun z hzp ⟨x, y, hE, hx⟩ => mem_restrict.mpr ⟨hzp, x, hx, y, hE⟩⟩
    have hp'Eq : p' = apply e ξ' := (apply_eq_of_mem (isFunction_of_isFunc heInj.1) hξ'p').symm
    subst hp'Eq
    refine ⟨ξ', hξ'B, ZFSet.ext fun z => ?_⟩
    rw [mem_restrict]; constructor
    · rintro ⟨hzp', x, hx, y, rfl⟩; exact h2 _ hzp' ⟨x, y, rfl, hx⟩
    · intro hz; obtain ⟨hzp', x, y, hE, hx⟩ := h1 z hz; exact ⟨hzp', x, hx, y, hE⟩

/-- If `κ ∈ M` is a regular cardinal with `ω₁^M ∈ κ` and every stage `P_α` (`α ∈ κ`) has size `< κ`
in `M`, then `csIterPoset M spec (mem_insert κ κ)` satisfies the `κ`-chain condition. -/
theorem csIter_hasKappaCC_of_inaccessible {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (hκReg : IsRegularCardinalIn M.carrier κ) (h1κ : aleph1In M.carrier ∈ κ)
    (hSmallStage : ∀ α ∈ κ, ∃ μ ∈ κ, HasInjectionIn M.carrier (csIterP M spec α) μ) :
    HasKappaCC M.carrier (csIterPoset M spec (ZFSet.mem_insert κ κ)) κ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hκIn : κ ∈ insert κ κ := ZFSet.mem_insert κ κ
  intro A hAM hAAnti
  by_contra hNo
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_of_not_exists_lt_card spec.κ_mem hκReg.1 hAM hNo
  obtain ⟨γ, hγM, hγFunc, hγMono, hγDom, hγRefl⟩ :=
    csIter_kappaCC_closing_chain spec hκReg h1κ hSmallStage hAM hAAnti.1 heM heInj
  -- `γStar := ⋃_{δ ∈ ω₁} γ(δ) ∈ κ`.
  let γStar := ZFSet.sUnion (ran γ)
  have hRanSub : ran γ ⊆ κ := fun y hy =>
    let ⟨_, hδy⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hγFunc.1 hδy)).2
  have hRanSmall : ∃ μ ∈ κ, HasInjectionIn M.carrier (ran γ) μ :=
    ⟨aleph1In M.carrier, h1κ, hasInjectionIn_of_hasSurjectionIn (ran_mem hγM) h1M
      ⟨γ, hγM, ⟨fun p hp => by
          obtain ⟨δ, y, rfl⟩ := (isFunction_of_isFunc hγFunc).1 p hp
          exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (hγFunc.1 hp)).1,
            mem_ran.mpr ⟨δ, hp⟩⟩, hγFunc.2⟩,
        fun y hy => let ⟨δ, hδy⟩ := mem_ran.mp hy
          ⟨δ, (ZFSet.pair_mem_prod.mp (hγFunc.1 hδy)).1, hδy⟩⟩⟩
  have hWκ : ZFSet.omega.{u} ∈ κ :=
    hκReg.1.1.isTransitive _ h1κ
      (mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega)
  obtain ⟨β, hβκ, hβBnd⟩ := exists_bound_lt_of_regular spec.κ_mem hκReg hWκ (ran_mem hγM)
    hRanSub hRanSmall
  have hγStarOrd : ZFSet.IsOrdinal γStar := isOrdinal_sUnion fun y hy => hκReg.1.1.mem (hRanSub hy)
  have hγStarSub : γStar ⊆ β := fun z hz => by
    obtain ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp hz
    exact (hκReg.1.1.mem hβκ).isTransitive _ (hβBnd y hy) hzy
  have hγStarκ : γStar ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hγStarOrd (hκReg.1.1.mem hβκ) with hlt | rfl | hgt
    · exact hκReg.1.1.isTransitive _ hβκ hlt
    · exact hβκ
    · exact (ZFSet.mem_irrefl β (hγStarSub hgt)).elim
  have hγMemStar : ∀ δ ∈ aleph1In M.carrier, apply γ δ ∈ γStar := fun δ hδ => by
    have hδS : insert δ δ ∈ aleph1In M.carrier :=
      (isLimitOrdinal_of_isCardinalIn h1M isCardinalIn_aleph1In
        (omega_subset_alephNatIn 1)).2.2 δ hδ
    exact ZFSet.mem_sUnion.mpr ⟨apply γ (insert δ δ),
      mem_ran.mpr ⟨insert δ δ, pair_apply_mem (isFunction_of_isFunc hγFunc)
        (dom_eq_of_isFunc hγFunc ▸ hδS)⟩, hγMono δ hδ (insert δ δ) hδS (ZFSet.mem_insert δ δ)⟩
  -- `D := dom (e γStar) ∩ γStar` is countable, hence bounded below `apply γ δ₀` for some `δ₀ ∈ ω₁`.
  let pStar := apply e γStar
  have hpStarA : pStar ∈ A := apply_mem_codomain heInj.1 hγStarκ
  have hpStarS := (mem_csIterP spec hκIn).mp (hAAnti.1 hpStarA)
  let D := dom pStar ∩ γStar
  have hDM : D ∈ M.carrier := TransitiveModel.inter_mem (dom_mem hpStarS.1)
    (TransitiveModel.sUnion_mem (ran_mem hγM))
  have hDCnt : IsCountableIn M.carrier D :=
    isCountableIn_of_subset hDM (dom_mem hpStarS.1) (fun _ hx => (ZFSet.mem_inter.mp hx).1)
      hpStarS.2.2.2.1
  let hits := ZFSet.sep (fun δ => ∃ u ∈ D, (∃ d ∈ ran γ, ZFSet.pair δ d ∈ γ ∧ u ∈ d) ∧
    ∀ η ∈ δ, ∀ d' ∈ ran γ, ZFSet.pair η d' ∈ γ → u ∉ d') (aleph1In M.carrier)
  have hHitsM : hits ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u ∈ ρ 1, (∃ d ∈ ran (ρ 2), ZFSet.pair (ρ 0) d ∈ ρ 2 ∧ u ∈ d) ∧
          ∀ η ∈ ρ 0, ∀ d' ∈ ran (ρ 2), ZFSet.pair η d' ∈ ρ 2 → ¬ (u ∈ d')) :=
      PureDelta0.bex 1 ((PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 2 0 4).and
        (PureDelta0.mem 1 0))).and
        (PureDelta0.ball 1 (PureDelta0.ball_ran 4
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.mem 2 0).not))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [D, γ] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      h1M
  have hHitsCnt : IsCountableIn M.carrier hits := by
    let g := ZFSet.sep (fun pr => ∃ u ∈ D, ∃ δ ∈ hits, pr = ZFSet.pair u δ ∧
      (∃ d ∈ ran γ, ZFSet.pair δ d ∈ γ ∧ u ∈ d) ∧
      ∀ η ∈ δ, ∀ d' ∈ ran γ, ZFSet.pair η d' ∈ γ → u ∉ d') (ZFSet.prod D hits)
    have hgM : g ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ u ∈ ρ 1, ∃ δ ∈ ρ 2, ρ 0 = ZFSet.pair u δ ∧
            (∃ d ∈ ran (ρ 3), ZFSet.pair δ d ∈ ρ 3 ∧ u ∈ d) ∧
            ∀ η ∈ δ, ∀ d' ∈ ran (ρ 3), ZFSet.pair η d' ∈ ρ 3 → ¬ (u ∈ d')) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.mem 2 0))).and
           (PureDelta0.ball 0 (PureDelta0.ball_ran 6
             ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.mem 3 0).not))))))
      exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [D, hits, γ] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hDM hHitsM)
    refine isCountableIn_of_hasSurjectionIn hHitsM hDM
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun u huD => ?_⟩, fun δ hδ => ?_⟩ hDCnt
    · obtain ⟨d₁, hd₁R, hud₁⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_inter.mp huD).2
      obtain ⟨δ₁, hδ₁d₁⟩ := mem_ran.mp hd₁R
      have hδ₁1 := (ZFSet.pair_mem_prod.mp (hγFunc.1 hδ₁d₁)).1
      let S : Set Ordinal.{u} :=
        { o | ∃ δ ∈ aleph1In M.carrier, o = δ.rank ∧ ∃ d ∈ ran γ, ZFSet.pair δ d ∈ γ ∧ u ∈ d }
      obtain ⟨δ₀, hδ₀1, hδ₀r, d₀, hd₀R, hδ₀d₀, hud₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨δ₁.rank, δ₁, hδ₁1, rfl, d₁, hd₁R, hδ₁d₁, hud₁⟩
      have hMin : ∀ η ∈ δ₀, ∀ d' ∈ ran γ, ZFSet.pair η d' ∈ γ → u ∉ d' :=
        fun η hη d' hd' hηd' hu' =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, isOrdinal_aleph1In.isTransitive _ hδ₀1 hη, rfl, d', hd', hηd', hu'⟩
            (hδ₀r ▸ ZFSet.rank_lt_of_mem hη)
      have hδ₀H : δ₀ ∈ hits := ZFSet.mem_sep.mpr ⟨hδ₀1, u, huD, ⟨d₀, hd₀R, hδ₀d₀, hud₀⟩, hMin⟩
      refine ⟨δ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huD, hδ₀H⟩, u, huD, δ₀, hδ₀H, rfl,
        ⟨d₀, hd₀R, hδ₀d₀, hud₀⟩, hMin⟩, fun δ' hδ' => ?_⟩
      obtain ⟨_, _, _, _, hδ'H, hEq, hHit', hMin'⟩ := ZFSet.mem_sep.mp hδ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hδ'H).1)
        (isOrdinal_aleph1In.mem hδ₀1) with hlt | heq | hgt
      · obtain ⟨d', hd'R, hδ'd', hud'⟩ := hHit'; exact (hMin δ' hlt d' hd'R hδ'd' hud').elim
      · exact heq
      · exact (hMin' δ₀ hgt d₀ hd₀R hδ₀d₀ hud₀).elim
    · obtain ⟨_, u, huD, hHit, hMin⟩ := ZFSet.mem_sep.mp hδ
      exact ⟨u, huD, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huD, hδ⟩,
        u, huD, δ, hδ, rfl, hHit, hMin⟩⟩
  obtain ⟨δ₀, hδ₀1, hδ₀Bnd⟩ := exists_bound_lt_of_regular h1M isRegularCardinalIn_aleph1In
    (mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega) hHitsM
    (fun _ hx => (ZFSet.mem_sep.mp hx).1) ⟨ZFSet.omega,
      mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega, hHitsCnt⟩
  have hDSub : D ⊆ apply γ δ₀ := fun u huD => by
    obtain ⟨d₁, hd₁R, hud₁⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_inter.mp huD).2
    obtain ⟨δ₁, hδ₁d₁⟩ := mem_ran.mp hd₁R
    have hδ₁1 := (ZFSet.pair_mem_prod.mp (hγFunc.1 hδ₁d₁)).1
    let S : Set Ordinal.{u} :=
      { o | ∃ δ ∈ aleph1In M.carrier, o = δ.rank ∧ ∃ d ∈ ran γ, ZFSet.pair δ d ∈ γ ∧ u ∈ d }
    obtain ⟨δ', hδ'1, hδ'r, d', hd'R, hδ'd', hud'⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨δ₁.rank, δ₁, hδ₁1, rfl, d₁, hd₁R, hδ₁d₁, hud₁⟩
    have hδ'H : δ' ∈ hits := ZFSet.mem_sep.mpr ⟨hδ'1, u, huD, ⟨d', hd'R, hδ'd', hud'⟩,
      fun η hη d'' hd'' hηd'' hu'' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, isOrdinal_aleph1In.isTransitive _ hδ'1 hη, rfl, d'', hd'', hηd'', hu''⟩
        (hδ'r ▸ ZFSet.rank_lt_of_mem hη)⟩
    have hd'Eq : d' = apply γ δ' := (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hδ'd').symm
    exact (hκReg.1.1.mem (apply_mem_codomain hγFunc hδ₀1)).isTransitive _
      (hγMono δ' hδ'1 δ₀ hδ₀1 (hδ₀Bnd δ' hδ'H)) (hd'Eq ▸ hud')
  -- Apply reflection at `δ₀` to `γStar`: get `ξ' ∈ γ (δ₀ + 1)` agreeing on `γ δ₀`.
  obtain ⟨ξ', hξ'B, hRestrEq⟩ := hγRefl δ₀ hδ₀1 γStar hγStarκ
  have hδ₀S : insert δ₀ δ₀ ∈ aleph1In M.carrier :=
    (isLimitOrdinal_of_isCardinalIn h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)).2.2 δ₀ hδ₀1
  have hδ₀SS : insert (insert δ₀ δ₀) (insert δ₀ δ₀) ∈ aleph1In M.carrier :=
    (isLimitOrdinal_of_isCardinalIn h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)).2.2 _ hδ₀S
  have hξ'Star : ξ' ∈ γStar :=
    hγStarOrd.isTransitive _ (hγMemStar (insert δ₀ δ₀) hδ₀S) hξ'B
  have hξ'κ : ξ' ∈ κ := hκReg.1.1.isTransitive _ hγStarκ hξ'Star
  have hξ'Ne : ξ' ≠ γStar := fun h => ZFSet.mem_irrefl _ (h ▸ hξ'Star)
  have hp'A : apply e ξ' ∈ A := apply_mem_codomain heInj.1 hξ'κ
  have hpNe : apply e ξ' ≠ pStar := fun hEq => hξ'Ne (heInj.2 ξ' hξ'κ γStar hγStarκ pStar hpStarA
    (hEq ▸ pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hξ'κ))
    (pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hγStarκ)))
  -- Show `dom (e ξ')` and `dom (e γStar)` are disjoint above `apply γ δ₀`.
  have hDomSubStar : dom (apply e ξ') ⊆ γStar := fun x hx =>
    hγStarOrd.isTransitive _ (hγMemStar _ hδ₀SS) (hγDom (insert δ₀ δ₀) hδ₀S ξ' hξ'B hx)
  have hDisj : ∀ x ∈ dom (apply e ξ'), x ∈ dom pStar → x ∈ apply γ δ₀ := fun x hx1 hx2 =>
    hDSub (ZFSet.mem_inter.mpr ⟨hx2, hDomSubStar hx1⟩)
  let α₀ := apply γ δ₀
  have hα₀κ : α₀ ∈ κ := apply_mem_codomain hγFunc hδ₀1
  have hα₀In : α₀ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hα₀κ
  have hqP : restrict pStar α₀ ∈ (csIterPoset M spec hα₀In).P :=
    csIterP_restrict_mem spec (hκReg.1.1.mem hα₀κ) (hTrans spec.κ_mem hα₀κ) spec.κ_mem
      (hAAnti.1 hpStarA)
  obtain ⟨u, huP, hu1, hu2⟩ := csIter_disjoint_merge spec hα₀In (hAAnti.1 hp'A) (hAAnti.1 hpStarA)
    hqP (hRestrEq.symm ▸ (csIterPoset M spec hα₀In).le_refl _ hqP)
    ((csIterPoset M spec hα₀In).le_refl _ hqP) hDisj
  exact hAAnti.2 (apply e ξ') hp'A pStar hpStarA hpNe ⟨u, huP, hu1, hu2⟩

end ChainConditions

end TopologyByExample.Forcing
