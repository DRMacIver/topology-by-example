/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Topology.Homotopy.Contractible
import TopologyByExample.Spaces.ConnectedLongPlankCorkscrew
import TopologyByExample.Spaces.LongRay
import TopologyByExample.Spaces.TychonoffPlank
import TopologyByExample.Theorems.AlexandrovGroup
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# Batch 39 open-problem solutions (7 problems)

Four are recorded from this module (`TBE-OP-10431`, `10477`, `10710` and `10744`). The theorems
for `TBE-OP-9508`, `9466` and `9725` are alternative proofs of problems already recorded from
other proofs.

* Disproves `TBE-OP-9508` via `TopologyByExample.Theorems.AlexandrovGroup`: every
  Alexandrov-discrete topological group is extremally disconnected.
* Resolves `TBE-OP-9466`, `TBE-OP-10431`, `TBE-OP-10477`, `TBE-OP-10710`, and `TBE-OP-10744` via
  the punctured cone over `ω₁ + 1`: `((OnePoint OmegaOne × unitInterval) / (t = 0)) \ {[(∞, 1)]}`,
  which is locally compact Hausdorff (hence locally relatively compact), contractible (hence simply
  connected and arc connected), and not countably paracompact (hence not paracompact and not
  `σ`-compact).
* Resolves `TBE-OP-9725` via `(OnePoint LongRay × unitInterval) \ {(∞, 1)}`, which is locally
  connected, locally compact Hausdorff (hence locally relatively compact), and not countably
  paracompact.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace
open TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.Batch39

/-! ### Part 1: Disproof of `TBE-OP-9508` -/

/-- Solution to TBE-OP-9508. -/
theorem tbeOp9508 : ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9508 := by
  rintro ⟨X, _, ⟨g, hg⟩, _, hnotED⟩
  exact hnotED (@extremallyDisconnected_of_alexandrovDiscrete_isTopologicalGroup X g _ hg _)

/-! ### Part 2: Punctured cone over `ω₁ + 1` (5 problems) -/

private def coneSetoid : Setoid (OnePoint OmegaOne × unitInterval) where
  r p q := (p.2 = 0 ∧ q.2 = 0) ∨ (p.1 = q.1 ∧ p.2 = q.2)
  iseqv :=
    ⟨fun _ ↦ Or.inr ⟨rfl, rfl⟩,
     fun h ↦ h.elim (fun ⟨h1, h2⟩ ↦ Or.inl ⟨h2, h1⟩) (fun ⟨h1, h2⟩ ↦ Or.inr ⟨h1.symm, h2.symm⟩),
     fun h1 h2 ↦ by
       rcases h1 with ⟨ha, hb⟩ | ⟨ha, hb⟩
       · rcases h2 with ⟨_, hc⟩ | ⟨_, hc⟩
         · exact Or.inl ⟨ha, hc⟩
         · exact Or.inl ⟨ha, hc ▸ hb⟩
       · rcases h2 with ⟨hb', hc⟩ | ⟨hc, hd⟩
         · exact Or.inl ⟨hb.trans hb', hc⟩
         · exact Or.inr ⟨ha.trans hc, hb.trans hd⟩⟩

private abbrev ConeOmegaOne : Type := Quotient coneSetoid

private def qmk (p : OnePoint OmegaOne × unitInterval) : ConeOmegaOne :=
  Quotient.mk coneSetoid p

private def coneHeight : ConeOmegaOne → unitInterval :=
  Quotient.lift Prod.snd fun _ _ h ↦ h.elim (fun ⟨h1, h2⟩ ↦ h1.trans h2.symm) (fun h ↦ h.2)

private lemma continuous_coneHeight : Continuous coneHeight :=
  continuous_snd.quotient_lift _

private lemma qmk_eq_iff {p q : OnePoint OmegaOne × unitInterval} :
    qmk p = qmk q ↔ (p.2 = 0 ∧ q.2 = 0) ∨ (p.1 = q.1 ∧ p.2 = q.2) :=
  Quotient.eq

private lemma isOpen_qmk_image_pos {U : Set (OnePoint OmegaOne)} (hUo : IsOpen U) :
    IsOpen (qmk '' (U ×ˢ Ioi (0 : unitInterval))) := by
  rw [isOpen_coinduced]
  have hpre : qmk ⁻¹' (qmk '' (U ×ˢ Ioi (0 : unitInterval))) = U ×ˢ Ioi (0 : unitInterval) := by
    ext ⟨x, t⟩
    simp only [mem_preimage, mem_image, mem_prod, mem_Ioi]
    constructor
    · rintro ⟨⟨y, s⟩, ⟨hyU, hspos⟩, heq⟩
      rcases qmk_eq_iff.mp heq with ⟨hs0, _⟩ | ⟨rfl, rfl⟩
      · exact absurd hs0 hspos.ne'
      · exact ⟨hyU, hspos⟩
    · intro h
      exact ⟨(x, t), h, rfl⟩
  change IsOpen (qmk ⁻¹' (qmk '' (U ×ˢ Ioi (0 : unitInterval))))
  rw [hpre]
  exact hUo.prod isOpen_Ioi

private lemma cone_t2 : T2Space ConeOmegaOne := by
  refine ⟨fun a b hab ↦ ?_⟩
  refine Quotient.inductionOn₂ a b (fun ⟨x, t⟩ ⟨y, s⟩ hab ↦ ?_) hab
  by_cases hts : t = s
  · subst hts
    have htpos : (0 : unitInterval) < t := by
      rcases eq_or_lt_of_le t.property.1 with h0 | hpos
      · exact absurd (qmk_eq_iff.mpr (Or.inl ⟨Subtype.ext h0.symm, Subtype.ext h0.symm⟩)) hab
      · exact hpos
    have hxy : x ≠ y := fun h ↦ hab (qmk_eq_iff.mpr (Or.inr ⟨h, rfl⟩))
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hxy
    refine ⟨qmk '' (U ×ˢ Ioi 0), qmk '' (V ×ˢ Ioi 0),
      isOpen_qmk_image_pos hUo, isOpen_qmk_image_pos hVo,
      ⟨(x, t), ⟨hxU, htpos⟩, rfl⟩, ⟨(y, t), ⟨hyV, htpos⟩, rfl⟩, ?_⟩
    rw [disjoint_left]
    rintro _ ⟨⟨x', t'⟩, ⟨hx'U, ht'pos⟩, rfl⟩ ⟨⟨y', s'⟩, ⟨hy'V, hs'pos⟩, heq⟩
    rcases qmk_eq_iff.mp heq with ⟨hs'0, _⟩ | ⟨rfl, rfl⟩
    · exact hs'pos.ne' (congrArg Subtype.val hs'0)
    · exact disjoint_left.mp hdisj hx'U hy'V
  · obtain ⟨U, V, hUo, hVo, htU, hsV, hdisj⟩ := t2_separation hts
    exact ⟨coneHeight ⁻¹' U, coneHeight ⁻¹' V,
      hUo.preimage continuous_coneHeight, hVo.preimage continuous_coneHeight,
      htU, hsV, hdisj.preimage coneHeight⟩

private abbrev PuncturedConeOmegaOne : Type := {q : ConeOmegaOne // q ≠ qmk (OnePoint.infty, 1)}

private lemma puncturedCone_t2 : T2Space PuncturedConeOmegaOne := by
  have : T2Space ConeOmegaOne := cone_t2
  exact inferInstance

private lemma puncturedCone_locallyRelativelyCompact :
    LocallyRelativelyCompactSpace PuncturedConeOmegaOne := by
  have : T2Space ConeOmegaOne := cone_t2
  have ho : IsOpen ({qmk (OnePoint.infty, 1)}ᶜ : Set ConeOmegaOne) :=
    isClosed_singleton.isOpen_compl
  have : LocallyCompactSpace PuncturedConeOmegaOne :=
    ho.isOpenEmbedding_subtypeVal.locallyCompactSpace
  have : WeaklyLocallyCompactSpace PuncturedConeOmegaOne := inferInstance
  have : RegularSpace PuncturedConeOmegaOne := inferInstance
  exact inferInstance

private def coneScale (s : unitInterval) : ConeOmegaOne → ConeOmegaOne :=
  Quotient.lift (fun p ↦ qmk (p.1, s * p.2)) fun p q h ↦ by
    rcases h with ⟨hp, hq⟩ | ⟨h1, h2⟩
    · exact qmk_eq_iff.mpr (Or.inl ⟨by simp [hp], by simp [hq]⟩)
    · exact qmk_eq_iff.mpr (Or.inr ⟨h1, by rw [h2]⟩)

private lemma eq_one_of_mul_eq_one {a b : unitInterval} (h : a * b = 1) : b = 1 :=
  Subtype.ext (le_antisymm b.property.2 (by
    have h1 : (a : ℝ) * (b : ℝ) = 1 := congrArg Subtype.val h
    change (1 : ℝ) ≤ (b : ℝ)
    nlinarith [a.property.1, a.property.2, b.property.1]))

private lemma continuous_coneScale :
    Continuous (fun p : unitInterval × ConeOmegaOne ↦ coneScale p.1 p.2) := by
  have : T2Space ConeOmegaOne := cone_t2
  have hcont : Continuous (Prod.map (id : unitInterval → unitInterval) qmk) :=
    continuous_id.prodMap continuous_quot_mk
  have hq : Topology.IsQuotientMap (Prod.map (id : unitInterval → unitInterval) qmk) :=
    hcont.isClosedMap.isQuotientMap hcont
      (Function.Surjective.prodMap Function.surjective_id Quotient.mk_surjective)
  rw [hq.continuous_iff]
  have hcomp : ((fun p : unitInterval × ConeOmegaOne ↦ coneScale p.1 p.2) ∘
      Prod.map id qmk) = fun p ↦ qmk (p.2.1, p.1 * p.2.2) := rfl
  rw [hcomp]
  exact continuous_quot_mk.comp (continuous_fst.comp continuous_snd |>.prodMk
    (continuous_fst.mul (continuous_snd.comp continuous_snd)))

private lemma coneScale_ne_top (s : unitInterval) (q : PuncturedConeOmegaOne) :
    coneScale s q.val ≠ qmk (OnePoint.infty, 1) := by
  rcases q with ⟨q, hne⟩
  refine Quotient.inductionOn q (fun ⟨x, t⟩ hne ↦ ?_) hne
  intro h
  rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hx, hst⟩
  · exact one_ne_zero h10
  · exact hne (qmk_eq_iff.mpr (Or.inr ⟨hx, eq_one_of_mul_eq_one hst⟩))

private lemma puncturedCone_contractible : ContractibleSpace PuncturedConeOmegaOne := by
  let apex : PuncturedConeOmegaOne := ⟨qmk (OnePoint.infty, 0), fun h ↦ by
    rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨_, h01⟩
    · exact one_ne_zero h10
    · exact zero_ne_one h01⟩
  refine ⟨⟨⟨ContinuousMap.const _ (), ContinuousMap.const _ apex, ⟨{
    toFun := fun p ↦ ⟨coneScale p.1 p.2, coneScale_ne_top p.1 p.2⟩
    continuous_toFun := Continuous.subtype_mk
      (continuous_coneScale.comp
        (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))) _
    map_zero_left := fun q ↦ by
      rcases q with ⟨q, hne⟩
      refine Quotient.inductionOn q (fun ⟨x, t⟩ _ ↦ ?_) hne
      apply Subtype.ext
      exact qmk_eq_iff.mpr (Or.inl ⟨by simp, rfl⟩)
    map_one_left := fun q ↦ by
      rcases q with ⟨q, hne⟩
      refine Quotient.inductionOn q (fun ⟨x, t⟩ _ ↦ ?_) hne
      apply Subtype.ext
      exact qmk_eq_iff.mpr (Or.inr ⟨rfl, by simp⟩) }⟩, ⟨ContinuousMap.Homotopy.refl _⟩⟩⟩⟩

private lemma puncturedCone_simplyConnected : SimplyConnectedSpace PuncturedConeOmegaOne := by
  have : ContractibleSpace PuncturedConeOmegaOne := puncturedCone_contractible
  exact inferInstance

private lemma puncturedCone_injectivelyPathConnected : InjectivelyPathConnectedSpace
    PuncturedConeOmegaOne := by
  refine ⟨fun a b hab ↦ ?_⟩
  rcases a with ⟨a, ha⟩
  rcases b with ⟨b, hb⟩
  refine Quotient.inductionOn₂ a b (fun ⟨x, t⟩ ⟨y, s⟩ ha hb hab ↦ ?_) ha hb hab
  have hne_pair : ¬((t = 0 ∧ s = 0) ∨ (x = y ∧ t = s)) := fun h ↦
    hab (Subtype.ext (qmk_eq_iff.mpr h))
  by_cases ht0 : t = 0
  · subst ht0
    have hspos : (0 : ℝ) < (s : ℝ) := lt_of_le_of_ne s.property.1 fun h ↦
      hne_pair (Or.inl ⟨rfl, Subtype.ext h.symm⟩)
    let γ : unitInterval → PuncturedConeOmegaOne := fun u ↦
      ⟨qmk (y, u * s), fun h ↦ by
        rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hy, hus⟩
        · exact one_ne_zero h10
        · exact hb (qmk_eq_iff.mpr (Or.inr ⟨hy, eq_one_of_mul_eq_one hus⟩))⟩
    refine ⟨⟨⟨γ, Continuous.subtype_mk (continuous_quot_mk.comp
      (continuous_const.prodMk (continuous_id.mul continuous_const))) _⟩,
      Subtype.ext (qmk_eq_iff.mpr (Or.inl ⟨by simp, rfl⟩)),
      Subtype.ext (qmk_eq_iff.mpr (Or.inr ⟨rfl, by simp⟩))⟩, ?_⟩
    intro u₁ u₂ hu
    have hval := congrArg (fun p : PuncturedConeOmegaOne ↦ (coneHeight p.val : ℝ)) hu
    change (u₁ : ℝ) * (s : ℝ) = (u₂ : ℝ) * (s : ℝ) at hval
    exact Subtype.ext (mul_right_cancel₀ hspos.ne' hval)
  · by_cases hs0 : s = 0
    · subst hs0
      have htpos : (0 : ℝ) < (t : ℝ) := lt_of_le_of_ne t.property.1 fun h ↦ ht0 (Subtype.ext h.symm)
      let γ : unitInterval → PuncturedConeOmegaOne := fun u ↦
        ⟨qmk (x, unitInterval.symm u * t), fun h ↦ by
          rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hx, hut⟩
          · exact one_ne_zero h10
          · exact ha (qmk_eq_iff.mpr (Or.inr ⟨hx, eq_one_of_mul_eq_one hut⟩))⟩
      refine ⟨⟨⟨γ, Continuous.subtype_mk (continuous_quot_mk.comp
        (continuous_const.prodMk (unitInterval.continuous_symm.mul continuous_const))) _⟩,
        Subtype.ext (qmk_eq_iff.mpr (Or.inr ⟨rfl, by simp⟩)),
        Subtype.ext (qmk_eq_iff.mpr (Or.inl ⟨by simp, rfl⟩))⟩, ?_⟩
      intro u₁ u₂ hu
      have hval := congrArg (fun p : PuncturedConeOmegaOne ↦ (coneHeight p.val : ℝ)) hu
      change (1 - (u₁ : ℝ)) * (t : ℝ) = (1 - (u₂ : ℝ)) * (t : ℝ) at hval
      have h1 := mul_right_cancel₀ htpos.ne' hval
      exact Subtype.ext (by linarith)
    · have htpos : (0 : ℝ) < (t : ℝ) := lt_of_le_of_ne t.property.1 fun h ↦ ht0 (Subtype.ext h.symm)
      have hspos : (0 : ℝ) < (s : ℝ) := lt_of_le_of_ne s.property.1 fun h ↦ hs0 (Subtype.ext h.symm)
      by_cases hxy : x = y
      · subst hxy
        have hts : (t : ℝ) ≠ (s : ℝ) := fun h ↦ hne_pair (Or.inr ⟨rfl, Subtype.ext h⟩)
        let f : unitInterval → unitInterval := fun u ↦
          ⟨(1 - (u : ℝ)) * (t : ℝ) + (u : ℝ) * (s : ℝ),
            by nlinarith [u.property.1, u.property.2, t.property.1, s.property.1],
            by nlinarith [u.property.1, u.property.2, t.property.2, s.property.2]⟩
        have hf_cont : Continuous f := Continuous.subtype_mk
          (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            (continuous_subtypeVal.mul continuous_const)) _
        have hne_top : ∀ u : unitInterval, qmk (x, f u) ≠ qmk (OnePoint.infty, 1) := fun u h ↦ by
          rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hx, hfu⟩
          · exact one_ne_zero h10
          · subst hx
            have ht_lt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 fun h1 ↦
              ha (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext h1⟩))
            have hs_lt : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 fun h1 ↦
              hb (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext h1⟩))
            have hfu' : (1 - (u : ℝ)) * (t : ℝ) + (u : ℝ) * (s : ℝ) = 1 := congrArg Subtype.val hfu
            have hle_max : (1 - (u : ℝ)) * (t : ℝ) + (u : ℝ) * (s : ℝ) ≤ max (t : ℝ) (s : ℝ) := by
              nlinarith [u.property.1, u.property.2, le_max_left (t : ℝ) (s : ℝ),
                le_max_right (t : ℝ) (s : ℝ)]
            have hmax_lt : max (t : ℝ) (s : ℝ) < 1 := max_lt ht_lt hs_lt
            linarith
        refine ⟨⟨⟨fun u ↦ ⟨qmk (x, f u), hne_top u⟩,
          Continuous.subtype_mk (continuous_quot_mk.comp (continuous_const.prodMk hf_cont)) _⟩,
          Subtype.ext (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext (by simp [f])⟩)),
          Subtype.ext (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext (by simp [f])⟩))⟩, ?_⟩
        intro u₁ u₂ hu
        have hval := congrArg (fun p : PuncturedConeOmegaOne ↦ (coneHeight p.val : ℝ)) hu
        change (1 - (u₁ : ℝ)) * (t : ℝ) + (u₁ : ℝ) * (s : ℝ) =
          (1 - (u₂ : ℝ)) * (t : ℝ) + (u₂ : ℝ) * (s : ℝ) at hval
        have hmul : ((u₁ : ℝ) - (u₂ : ℝ)) * ((s : ℝ) - (t : ℝ)) = 0 := by linarith
        rcases mul_eq_zero.mp hmul with h1 | h2
        · exact Subtype.ext (by linarith)
        · exact absurd (by linarith) hts
      · -- Two-piece arc through the apex
        let g : unitInterval → ConeOmegaOne := fun u ↦
          if h : (u : ℝ) ≤ 1 / 2 then
            qmk (x, ⟨(1 - 2 * (u : ℝ)) * (t : ℝ),
              by nlinarith [u.property.1, t.property.1],
              by nlinarith [u.property.1, t.property.1, t.property.2]⟩)
          else
            qmk (y, ⟨(2 * (u : ℝ) - 1) * (s : ℝ),
              by nlinarith [u.property.2, s.property.1],
              by nlinarith [u.property.2, s.property.1, s.property.2]⟩)
        have hg_cont : Continuous g := by
          have h1 : ContinuousOn (fun u : unitInterval ↦
              qmk (x, ⟨max 0 ((1 - 2 * (u : ℝ)) * (t : ℝ)),
                le_max_left _ _, max_le zero_le_one
                  (by nlinarith [u.property.1, t.property.1, t.property.2])⟩))
              {u : unitInterval | (u : ℝ) ≤ 1 / 2} :=
            (continuous_quot_mk.comp (continuous_const.prodMk (Continuous.subtype_mk
              (continuous_const.max ((continuous_const.sub
                (continuous_const.mul continuous_subtypeVal)).mul
                  continuous_const)) _))).continuousOn
          have h2 : ContinuousOn (fun u : unitInterval ↦
              qmk (y, ⟨max 0 ((2 * (u : ℝ) - 1) * (s : ℝ)),
                le_max_left _ _, max_le zero_le_one
                  (by nlinarith [u.property.2, s.property.1, s.property.2])⟩))
              {u : unitInterval | 1 / 2 ≤ (u : ℝ)} :=
            (continuous_quot_mk.comp (continuous_const.prodMk (Continuous.subtype_mk
              (continuous_const.max (((continuous_const.mul continuous_subtypeVal).sub
                continuous_const).mul continuous_const)) _))).continuousOn
          have hcl1 : IsClosed {u : unitInterval | (u : ℝ) ≤ 1 / 2} :=
            isClosed_le continuous_subtypeVal continuous_const
          have hcl2 : IsClosed {u : unitInterval | 1 / 2 ≤ (u : ℝ)} :=
            isClosed_le continuous_const continuous_subtypeVal
          have hunion : {u : unitInterval | (u : ℝ) ≤ 1 / 2} ∪
              {u : unitInterval | 1 / 2 ≤ (u : ℝ)} = univ := by
            ext u; simp only [mem_union, mem_ofPred_eq, mem_univ, iff_true]; exact le_total _ _
          rw [← continuousOn_univ, ← hunion]
          refine ContinuousOn.union_of_isClosed ?_ ?_ hcl1 hcl2
          · refine h1.congr fun u hu ↦ ?_
            have hu' : (u : ℝ) ≤ 1 / 2 := hu
            dsimp only [g]
            rw [dite_eq_left hu']
            exact congrArg qmk (Prod.ext rfl (Subtype.ext
              (max_eq_right (by nlinarith [t.property.1])).symm))
          · refine h2.congr fun u hu ↦ ?_
            by_cases heq : (u : ℝ) = 1 / 2
            · dsimp only [g]
              rw [dite_eq_left (le_of_eq heq)]
              exact qmk_eq_iff.mpr
                (Or.inl ⟨Subtype.ext (by simp [heq]), Subtype.ext (by simp [heq])⟩)
            · have hgt : ¬(u : ℝ) ≤ 1 / 2 := not_le.mpr (lt_of_le_of_ne hu (Ne.symm heq))
              dsimp only [g]
              rw [dite_eq_right hgt]
              exact congrArg qmk (Prod.ext rfl (Subtype.ext
                (max_eq_right (by nlinarith [s.property.1])).symm))
        have hg_ne : ∀ u : unitInterval, g u ≠ qmk (OnePoint.infty, 1) := fun u h ↦ by
          dsimp [g] at h
          split_ifs at h with hu
          · rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hx, hval⟩
            · exact one_ne_zero h10
            · have hval' : (1 - 2 * (u : ℝ)) * (t : ℝ) = 1 := congrArg Subtype.val hval
              have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (show (1 : ℝ) ≤ (t : ℝ) by
                nlinarith [u.property.1, t.property.1, t.property.2]))
              exact ha (qmk_eq_iff.mpr (Or.inr ⟨hx, ht1⟩))
          · rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hy, hval⟩
            · exact one_ne_zero h10
            · have hval' : (2 * (u : ℝ) - 1) * (s : ℝ) = 1 := congrArg Subtype.val hval
              have hs1 : s = 1 := Subtype.ext (le_antisymm s.property.2 (show (1 : ℝ) ≤ (s : ℝ) by
                nlinarith [u.property.2, s.property.1, s.property.2]))
              exact hb (qmk_eq_iff.mpr (Or.inr ⟨hy, hs1⟩))
        refine ⟨⟨⟨fun u ↦ ⟨g u, hg_ne u⟩, Continuous.subtype_mk hg_cont _⟩,
          Subtype.ext (by
            have h0 : ((0 : unitInterval) : ℝ) ≤ 1 / 2 := by norm_num
            dsimp only [g]; rw [dite_eq_left h0]
            exact qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext (by norm_num)⟩)),
          Subtype.ext (by
            have h1 : ¬((1 : unitInterval) : ℝ) ≤ 1 / 2 := by norm_num
            dsimp only [g]; rw [dite_eq_right h1]
            exact qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext (by norm_num)⟩))⟩, ?_⟩
        intro u₁ u₂ hu
        have hgu : g u₁ = g u₂ := congrArg Subtype.val hu
        dsimp [g] at hgu
        split_ifs at hgu with h1 h2
        · have hval := congrArg (fun q ↦ (coneHeight q : ℝ)) hgu
          change (1 - 2 * (u₁ : ℝ)) * (t : ℝ) = (1 - 2 * (u₂ : ℝ)) * (t : ℝ) at hval
          have h12 := mul_right_cancel₀ htpos.ne' hval
          exact Subtype.ext (by linarith)
        · rcases qmk_eq_iff.mp hgu with ⟨_, hz⟩ | ⟨hxy', _⟩
          · have hz' : (2 * (u₂ : ℝ) - 1) * (s : ℝ) = 0 := congrArg Subtype.val hz
            have h2' : 1 / 2 < (u₂ : ℝ) := not_le.mp h2
            nlinarith
          · exact absurd hxy' hxy
        · rcases qmk_eq_iff.mp hgu with ⟨hz, _⟩ | ⟨hxy', _⟩
          · have hz' : (2 * (u₁ : ℝ) - 1) * (s : ℝ) = 0 := congrArg Subtype.val hz
            have h1' : 1 / 2 < (u₁ : ℝ) := not_le.mp h1
            nlinarith
          · exact absurd hxy'.symm hxy
        · have hval := congrArg (fun q ↦ (coneHeight q : ℝ)) hgu
          change (2 * (u₁ : ℝ) - 1) * (s : ℝ) = (2 * (u₂ : ℝ) - 1) * (s : ℝ) at hval
          have h12 := mul_right_cancel₀ hspos.ne' hval
          exact Subtype.ext (by linarith)

private lemma puncturedCone_not_countablyParacompact :
    ¬CountablyParacompactSpace PuncturedConeOmegaOne := by
  intro hcp
  let U₀ : Set PuncturedConeOmegaOne :=
    {p | p.val ∈ qmk '' (({OnePoint.infty}ᶜ : Set (OnePoint OmegaOne)) ×ˢ Ioi 0) ∨
      (coneHeight p.val : ℝ) < 1 / 2}
  let Un : ℕ → Set PuncturedConeOmegaOne := fun n ↦
    {p | (coneHeight p.val : ℝ) < 1 - 1 / ((n : ℝ) + 2)}
  have hU₀o : IsOpen U₀ := by
    have h1 : IsOpen {q : ConeOmegaOne |
        q ∈ qmk '' (({OnePoint.infty}ᶜ : Set (OnePoint OmegaOne)) ×ˢ Ioi 0)} :=
      isOpen_qmk_image_pos isClosed_singleton.isOpen_compl
    have h2 : IsOpen {q : ConeOmegaOne | (coneHeight q : ℝ) < 1 / 2} :=
      (isOpen_Iio.preimage continuous_subtypeVal).preimage continuous_coneHeight
    exact (h1.union h2).preimage continuous_subtypeVal
  have hUno : ∀ n : ℕ, IsOpen (Un n) := fun n ↦
    ((isOpen_Iio.preimage continuous_subtypeVal).preimage continuous_coneHeight).preimage
      continuous_subtypeVal
  let 𝒰 : Set (Set PuncturedConeOmegaOne) := insert U₀ (range Un)
  have h𝒰cnt : 𝒰.Countable := (countable_range Un).insert U₀
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := by
    rintro u (rfl | ⟨n, rfl⟩)
    · exact hU₀o
    · exact hUno n
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    ext ⟨q, hq⟩
    simp only [mem_sUnion, mem_univ, iff_true]
    refine Quotient.inductionOn q (fun ⟨x, t⟩ hq ↦ ?_) hq
    by_cases ht : (t : ℝ) < 1 / 2
    · exact ⟨U₀, Or.inl rfl, Or.inr ht⟩
    · by_cases hx : x = OnePoint.infty
      · subst hx
        have htlt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 fun h1 ↦
          hq (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext h1⟩))
        obtain ⟨n, hn⟩ := exists_nat_gt (1 / (1 - (t : ℝ)))
        refine ⟨Un n, Or.inr ⟨n, rfl⟩, ?_⟩
        change (t : ℝ) < 1 - 1 / ((n : ℝ) + 2)
        have hpos1 : 0 < 1 - (t : ℝ) := sub_pos.mpr htlt
        have hpos2 : (0 : ℝ) < (n : ℝ) + 2 := by positivity
        have hlt : 1 / ((n : ℝ) + 2) < 1 - (t : ℝ) := by
          rw [div_lt_iff₀ hpos2]
          have h1 : 1 < (n : ℝ) * (1 - (t : ℝ)) := (div_lt_iff₀ hpos1).mp hn
          nlinarith
        linarith
      · have htpos : (0 : unitInterval) < t := by
          change (0 : ℝ) < (t : ℝ); linarith
        exact ⟨U₀, Or.inl rfl, Or.inl ⟨(x, t), ⟨hx, htpos⟩, rfl⟩⟩
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱lf, h𝒱ref⟩ := hcp.locallyFinite_refinement 𝒰 h𝒰cnt h𝒰o h𝒰cov
  let tn : ℕ → unitInterval := fun n ↦
    ⟨1 - 1 / ((n : ℝ) + 2),
      by have : (2 : ℝ) ≤ (n : ℝ) + 2 := by linarith [Nat.cast_nonneg (α := ℝ) n]
         have : 1 / ((n : ℝ) + 2) ≤ 1 / 2 := by
           exact one_div_le_one_div_of_le (by norm_num) this
         linarith,
      by have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
         linarith⟩
  have htn_ne : ∀ n : ℕ, qmk (OnePoint.infty, tn n) ≠ qmk (OnePoint.infty, 1) := fun n h ↦ by
    rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨_, ht1⟩
    · exact one_ne_zero h10
    · have : 1 - 1 / ((n : ℝ) + 2) = 1 := congrArg Subtype.val ht1
      have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
      linarith
  have hpick : ∀ n : ℕ, ∃ V ∈ 𝒱,
      (⟨qmk (OnePoint.infty, tn n), htn_ne n⟩ : PuncturedConeOmegaOne) ∈ V ∧
      ∃ α : OmegaOne, ∀ β : OmegaOne, α < β →
        ∀ hne : qmk ((β : OnePoint OmegaOne), tn n) ≠ qmk (OnePoint.infty, 1),
          (⟨qmk ((β : OnePoint OmegaOne), tn n), hne⟩ : PuncturedConeOmegaOne) ∈ V := by
    intro n
    have hmem : (⟨qmk (OnePoint.infty, tn n), htn_ne n⟩ : PuncturedConeOmegaOne) ∈ ⋃₀ 𝒱 :=
      h𝒱cov.symm ▸ mem_univ _
    obtain ⟨V, hV𝒱, hnV⟩ := mem_sUnion.mp hmem
    have hpre_o : IsOpen ((fun x : OnePoint OmegaOne ↦ qmk (x, tn n)) ⁻¹' (Subtype.val '' V)) := by
      have : T2Space ConeOmegaOne := cone_t2
      have hVo' : IsOpen (Subtype.val '' V) :=
        isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap V (h𝒱o V hV𝒱)
      exact hVo'.preimage (continuous_quot_mk.comp (continuous_id.prodMk continuous_const))
    have hinf_mem : (OnePoint.infty : OnePoint OmegaOne) ∈
        (fun x : OnePoint OmegaOne ↦ qmk (x, tn n)) ⁻¹' (Subtype.val '' V) :=
      ⟨⟨qmk (OnePoint.infty, tn n), htn_ne n⟩, hnV, rfl⟩
    obtain ⟨α, hα⟩ := TychonoffPlank.exists_forall_lt_mem_of_mem_nhds_infty
      (hpre_o.mem_nhds hinf_mem)
    refine ⟨V, hV𝒱, hnV, α, fun β hαβ hne ↦ ?_⟩
    obtain ⟨p, hpV, hpval⟩ := hα β hαβ
    have hpeq : p = ⟨qmk ((β : OnePoint OmegaOne), tn n), hne⟩ := Subtype.ext hpval
    exact hpeq ▸ hpV
  choose V hV𝒱 hnV α hα using hpick
  obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
  let αstar : OmegaOne := Order.succ α₀
  have hα_lt : ∀ n : ℕ, α n < αstar := fun n ↦
    lt_of_le_of_lt (hα₀ ⟨n, rfl⟩) (Order.lt_succ α₀)
  have hstar_ne : qmk ((αstar : OnePoint OmegaOne), 1) ≠ qmk (OnePoint.infty, 1) := fun h ↦ by
    rcases qmk_eq_iff.mp h with ⟨h10, _⟩ | ⟨hinf, _⟩
    · exact one_ne_zero h10
    · exact OnePoint.coe_ne_infty αstar hinf
  have hstar_tn_ne : ∀ n : ℕ,
      qmk ((αstar : OnePoint OmegaOne), tn n) ≠ qmk (OnePoint.infty, 1) := fun n h ↦ by
    rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hinf, _⟩
    · exact one_ne_zero h10
    · exact OnePoint.coe_ne_infty αstar hinf
  obtain ⟨W, hWnhds, hWfin⟩ := h𝒱lf ⟨qmk ((αstar : OnePoint OmegaOne), 1), hstar_ne⟩
  have hlim : Tendsto (fun n : ℕ ↦ (⟨qmk ((αstar : OnePoint OmegaOne), tn n), hstar_tn_ne n⟩ :
      PuncturedConeOmegaOne)) atTop (𝓝 ⟨qmk ((αstar : OnePoint OmegaOne), 1), hstar_ne⟩) := by
    rw [tendsto_subtype_rng]
    have ht_lim : Tendsto tn atTop (𝓝 (1 : unitInterval)) := by
      rw [tendsto_subtype_rng]
      have h0 : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 2)) atTop (𝓝 (0 : ℝ)) := by
        simpa [Function.comp_def, add_assoc, one_add_one_eq_two] using
          (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
      have h1 : Tendsto (fun n : ℕ ↦ (1 : ℝ) - 1 / ((n : ℝ) + 2)) atTop (𝓝 ((1 : ℝ) - 0)) :=
        tendsto_const_nhds.sub h0
      simpa [tn] using h1
    exact (continuous_quot_mk.comp
      (continuous_const.prodMk continuous_id)).continuousAt.tendsto.comp ht_lim
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim.eventually hWnhds)
  have hWmeet : ∀ n ≥ N,
      (⟨V n, hV𝒱 n⟩ : 𝒱) ∈ {v : 𝒱 | ((v : Set PuncturedConeOmegaOne) ∩ W).Nonempty} :=
    fun n hn ↦ ⟨⟨qmk ((αstar : OnePoint OmegaOne), tn n), hstar_tn_ne n⟩,
      hα n αstar (hα_lt n) (hstar_tn_ne n), hN n hn⟩
  have hbound : ∀ n : ℕ, ∃ k : ℕ, ∀ m : ℕ, k ≤ m → V n ≠ V m := fun n ↦ by
    obtain ⟨u, hu𝒰, hVu⟩ := h𝒱ref (V n) (hV𝒱 n)
    rcases hu𝒰 with rfl | ⟨k, rfl⟩
    · exfalso
      rcases hVu (hnV n) with ⟨⟨x, t⟩, ⟨hxinf, _⟩, heq⟩ | hlt
      · rcases qmk_eq_iff.mp heq with ⟨_, htn0⟩ | ⟨hxeq, _⟩
        · have : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
            one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
          have h0 : 1 - 1 / ((n : ℝ) + 2) = 0 := congrArg Subtype.val htn0
          linarith
        · exact hxinf hxeq
      · have : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
          one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
        change 1 - 1 / ((n : ℝ) + 2) < 1 / 2 at hlt
        linarith
    · refine ⟨k, fun m hkm heq ↦ ?_⟩
      have hm_mem : (⟨qmk (OnePoint.infty, tn m), htn_ne m⟩ : PuncturedConeOmegaOne) ∈ Un k :=
        hVu (heq ▸ hnV m)
      change 1 - 1 / ((m : ℝ) + 2) < 1 - 1 / ((k : ℝ) + 2) at hm_mem
      have hle : (k : ℝ) + 2 ≤ (m : ℝ) + 2 := by exact_mod_cast Nat.add_le_add_right hkm 2
      have hdiv : 1 / ((m : ℝ) + 2) ≤ 1 / ((k : ℝ) + 2) :=
        one_div_le_one_div_of_le (by positivity) hle
      linarith
  have hinf_range : (range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱))).Infinite := by
    intro hfin
    have hex : ∀ v : 𝒱, ∃ k : ℕ, ∀ m : ℕ, k ≤ m → (∃ n, V (N + n) = v.val) → V m ≠ v.val := by
      intro v
      by_cases hv : ∃ n, V (N + n) = v.val
      · obtain ⟨n, hn⟩ := hv
        obtain ⟨k, hk⟩ := hbound (N + n)
        exact ⟨k, fun m hkm _ heq ↦ hk m hkm (hn.trans heq.symm)⟩
      · exact ⟨0, fun _ _ h ↦ absurd h hv⟩
    choose K hK using hex
    have hKfin : (K '' range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱))).Finite := hfin.image K
    obtain ⟨M, hM⟩ := hKfin.bddAbove
    let m := max N (M + 1)
    have hm_in : (⟨V (N + (m - N)), hV𝒱 (N + (m - N))⟩ : 𝒱) ∈
        range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱)) := ⟨m - N, rfl⟩
    have hm_eq : N + (m - N) = m := Nat.add_sub_of_le (le_max_left N (M + 1))
    have hKm : K ⟨V m, hV𝒱 m⟩ ≤ M := hM ⟨⟨V m, hV𝒱 m⟩, hm_eq ▸ hm_in, rfl⟩
    exact hK ⟨V m, hV𝒱 m⟩ m (le_trans hKm (le_trans (Nat.le_succ M) (le_max_right N (M + 1))))
      ⟨m - N, by rw [hm_eq]⟩ rfl
  exact hinf_range (hWfin.subset fun v ⟨n, hn⟩ ↦ hn ▸ hWmeet (N + n) (Nat.le_add_right N n))

private lemma puncturedCone_not_paracompact : ¬ParacompactSpace PuncturedConeOmegaOne := fun _ ↦
  puncturedCone_not_countablyParacompact inferInstance

private lemma puncturedCone_not_sigmaCompact :
    ¬SigmaCompactSpace PuncturedConeOmegaOne := fun _ ↦ by
  have : T2Space PuncturedConeOmegaOne := puncturedCone_t2
  have : LocallyRelativelyCompactSpace PuncturedConeOmegaOne :=
    puncturedCone_locallyRelativelyCompact
  have : RegularSpace PuncturedConeOmegaOne := inferInstance
  have : LindelofSpace PuncturedConeOmegaOne := inferInstance
  exact puncturedCone_not_paracompact inferInstance

/-! ### Part 3: Punctured `OnePoint LongRay × unitInterval` (`TBE-OP-9725`) -/

private abbrev PuncturedLongRaySquare : Type :=
  {p : OnePoint LongRay × unitInterval // p ≠ (OnePoint.infty, 1)}

private lemma puncturedLongRay_locallyConnected :
    LocallyConnectedSpace PuncturedLongRaySquare := by
  have h1 : LocallyConnectedSpace (OnePoint LongRay) :=
    ConnectedLongPlankCorkscrew.locallyConnectedSpace_closedLongRay
  have h2 : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  have hprod : LocallyConnectedSpace (OnePoint LongRay × unitInterval) := by
    refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun ⟨x, t⟩ W hW ↦ ?_
    obtain ⟨W', hW'sub, hW'o, hxt⟩ := mem_nhds_iff.mp hW
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, htU₂, hsub⟩ := isOpen_prod_iff.mp hW'o x t hxt
    obtain ⟨V₁, hV₁sub, hV₁o, hxV₁, hV₁c⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h1 x U₁ (hU₁o.mem_nhds hxU₁)
    obtain ⟨V₂, hV₂sub, hV₂o, htV₂, hV₂c⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h2 t U₂ (hU₂o.mem_nhds htU₂)
    exact ⟨V₁ ×ˢ V₂, ((prod_mono hV₁sub hV₂sub).trans hsub).trans hW'sub, hV₁o.prod hV₂o,
      ⟨hxV₁, htV₂⟩, hV₁c.prod hV₂c⟩
  have ho : IsOpen ({((OnePoint.infty : OnePoint LongRay), (1 : unitInterval))}ᶜ :
      Set (OnePoint LongRay × unitInterval)) := isClosed_singleton.isOpen_compl
  exact ho.locallyConnectedSpace

private lemma puncturedLongRay_locallyRelativelyCompact :
    LocallyRelativelyCompactSpace PuncturedLongRaySquare := by
  have ho : IsOpen ({((OnePoint.infty : OnePoint LongRay), (1 : unitInterval))}ᶜ :
      Set (OnePoint LongRay × unitInterval)) := isClosed_singleton.isOpen_compl
  have : LocallyCompactSpace PuncturedLongRaySquare :=
    ho.isOpenEmbedding_subtypeVal.locallyCompactSpace
  have : WeaklyLocallyCompactSpace PuncturedLongRaySquare := inferInstance
  have : RegularSpace PuncturedLongRaySquare := inferInstance
  exact inferInstance

private lemma puncturedLongRay_not_countablyParacompact :
    ¬CountablyParacompactSpace PuncturedLongRaySquare := by
  intro hcp
  let U₀ : Set PuncturedLongRaySquare := {p | p.val.1 ≠ OnePoint.infty}
  let Un : ℕ → Set PuncturedLongRaySquare := fun n ↦
    {p | (p.val.2 : ℝ) < 1 - 1 / ((n : ℝ) + 2)}
  have hU₀o : IsOpen U₀ :=
    isClosed_singleton.isOpen_compl.preimage (continuous_fst.comp continuous_subtypeVal)
  have hUno : ∀ n : ℕ, IsOpen (Un n) := fun n ↦
    isOpen_Iio.preimage (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal))
  let 𝒰 : Set (Set PuncturedLongRaySquare) := insert U₀ (range Un)
  have h𝒰cnt : 𝒰.Countable := (countable_range Un).insert U₀
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := by
    rintro u (rfl | ⟨n, rfl⟩)
    · exact hU₀o
    · exact hUno n
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    ext ⟨⟨x, t⟩, hne⟩
    simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hx : x = OnePoint.infty
    · subst hx
      have htlt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 fun h1 ↦
        hne (Prod.ext rfl (Subtype.ext h1))
      obtain ⟨n, hn⟩ := exists_nat_gt (1 / (1 - (t : ℝ)))
      refine ⟨Un n, Or.inr ⟨n, rfl⟩, ?_⟩
      change (t : ℝ) < 1 - 1 / ((n : ℝ) + 2)
      have hpos1 : 0 < 1 - (t : ℝ) := sub_pos.mpr htlt
      have hpos2 : (0 : ℝ) < (n : ℝ) + 2 := by positivity
      have hlt : 1 / ((n : ℝ) + 2) < 1 - (t : ℝ) := by
        rw [div_lt_iff₀ hpos2]
        have h1 : 1 < (n : ℝ) * (1 - (t : ℝ)) := (div_lt_iff₀ hpos1).mp hn
        nlinarith
      linarith
    · exact ⟨U₀, Or.inl rfl, hx⟩
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱lf, h𝒱ref⟩ := hcp.locallyFinite_refinement 𝒰 h𝒰cnt h𝒰o h𝒰cov
  let tn : ℕ → unitInterval := fun n ↦
    ⟨1 - 1 / ((n : ℝ) + 2),
      by have : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
           one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
         linarith,
      by have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
         linarith⟩
  have htn_ne : ∀ n : ℕ,
      ((OnePoint.infty : OnePoint LongRay), tn n) ≠ (OnePoint.infty, 1) := fun n h ↦ by
    have : 1 - 1 / ((n : ℝ) + 2) = 1 :=
      congrArg (fun p : OnePoint LongRay × unitInterval ↦ (p.2 : ℝ)) h
    have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
    linarith
  have hpick : ∀ n : ℕ, ∃ V ∈ 𝒱, (⟨(OnePoint.infty, tn n), htn_ne n⟩ : PuncturedLongRaySquare) ∈ V ∧
      ∃ a : LongRay, ∀ b : LongRay, a < b →
        ∀ hne : ((b : OnePoint LongRay), tn n) ≠ (OnePoint.infty, 1),
          (⟨((b : OnePoint LongRay), tn n), hne⟩ : PuncturedLongRaySquare) ∈ V := by
    intro n
    have hmem : (⟨(OnePoint.infty, tn n), htn_ne n⟩ : PuncturedLongRaySquare) ∈ ⋃₀ 𝒱 :=
      h𝒱cov.symm ▸ mem_univ _
    obtain ⟨V, hV𝒱, hnV⟩ := mem_sUnion.mp hmem
    have hVo' : IsOpen (Subtype.val '' V) :=
      isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap V (h𝒱o V hV𝒱)
    have hpre_o : IsOpen ((fun x : OnePoint LongRay ↦ (x, tn n)) ⁻¹' (Subtype.val '' V)) :=
      hVo'.preimage (continuous_id.prodMk continuous_const)
    have hinf_mem : (OnePoint.infty : OnePoint LongRay) ∈
        (fun x : OnePoint LongRay ↦ (x, tn n)) ⁻¹' (Subtype.val '' V) :=
      ⟨⟨(OnePoint.infty, tn n), htn_ne n⟩, hnV, rfl⟩
    have hcomp : IsCompact (OnePoint.some ⁻¹'
        ((fun x : OnePoint LongRay ↦ (x, tn n)) ⁻¹' (Subtype.val '' V))ᶜ : Set LongRay) :=
      ((OnePoint.isOpen_iff_of_mem hinf_mem).mp hpre_o).2
    obtain ⟨F, hF⟩ := hcomp.elim_finite_subcover (fun b : LongRay ↦ Iio b)
      (fun _ ↦ isOpen_Iio) (fun y _ ↦ mem_iUnion.mpr (exists_gt y))
    refine ⟨V, hV𝒱, hnV, F.sup id, fun b hb hne ↦ ?_⟩
    have hb_in : (b : OnePoint LongRay) ∈
        (fun x : OnePoint LongRay ↦ (x, tn n)) ⁻¹' (Subtype.val '' V) := by
      by_contra hnot
      obtain ⟨d, hdF, hbd⟩ := mem_iUnion₂.mp (hF hnot)
      exact not_lt_of_ge (Finset.le_sup (f := id) hdF) (lt_trans hb hbd)
    obtain ⟨p, hpV, hpval⟩ := hb_in
    exact (Subtype.ext hpval : p = ⟨((b : OnePoint LongRay), tn n), hne⟩) ▸ hpV
  choose V hV𝒱 hnV a ha using hpick
  obtain ⟨a₀, ha₀⟩ := LongRay.bddAbove_of_countable (countable_range a)
  obtain ⟨astar, hastar⟩ := exists_gt a₀
  have ha_lt : ∀ n : ℕ, a n < astar := fun n ↦ lt_of_le_of_lt (ha₀ ⟨n, rfl⟩) hastar
  have hstar_ne : ((astar : OnePoint LongRay), (1 : unitInterval)) ≠ (OnePoint.infty, 1) := fun h ↦
    OnePoint.coe_ne_infty astar (congrArg Prod.fst h)
  have hstar_tn_ne : ∀ n : ℕ, ((astar : OnePoint LongRay), tn n) ≠ (OnePoint.infty, 1) := fun n h ↦
    OnePoint.coe_ne_infty astar (congrArg Prod.fst h)
  obtain ⟨W, hWnhds, hWfin⟩ := h𝒱lf ⟨((astar : OnePoint LongRay), 1), hstar_ne⟩
  have hlim : Tendsto (fun n : ℕ ↦ (⟨((astar : OnePoint LongRay), tn n), hstar_tn_ne n⟩ :
      PuncturedLongRaySquare)) atTop (𝓝 ⟨((astar : OnePoint LongRay), 1), hstar_ne⟩) := by
    rw [tendsto_subtype_rng]
    have ht_lim : Tendsto tn atTop (𝓝 (1 : unitInterval)) := by
      rw [tendsto_subtype_rng]
      have h0 : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 2)) atTop (𝓝 (0 : ℝ)) := by
        simpa [Function.comp_def, add_assoc, one_add_one_eq_two] using
          (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
      have h1 : Tendsto (fun n : ℕ ↦ (1 : ℝ) - 1 / ((n : ℝ) + 2)) atTop (𝓝 ((1 : ℝ) - 0)) :=
        tendsto_const_nhds.sub h0
      simpa [tn] using h1
    exact (continuous_const.prodMk continuous_id).continuousAt.tendsto.comp ht_lim
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim.eventually hWnhds)
  have hWmeet : ∀ n ≥ N,
      (⟨V n, hV𝒱 n⟩ : 𝒱) ∈ {v : 𝒱 | ((v : Set PuncturedLongRaySquare) ∩ W).Nonempty} :=
    fun n hn ↦ ⟨⟨((astar : OnePoint LongRay), tn n), hstar_tn_ne n⟩,
      ha n astar (ha_lt n) (hstar_tn_ne n), hN n hn⟩
  have hbound : ∀ n : ℕ, ∃ k : ℕ, ∀ m : ℕ, k ≤ m → V n ≠ V m := fun n ↦ by
    obtain ⟨u, hu𝒰, hVu⟩ := h𝒱ref (V n) (hV𝒱 n)
    rcases hu𝒰 with rfl | ⟨k, rfl⟩
    · exact absurd rfl (hVu (hnV n))
    · refine ⟨k, fun m hkm heq ↦ ?_⟩
      have hm_mem : (⟨(OnePoint.infty, tn m), htn_ne m⟩ : PuncturedLongRaySquare) ∈ Un k :=
        hVu (heq ▸ hnV m)
      change 1 - 1 / ((m : ℝ) + 2) < 1 - 1 / ((k : ℝ) + 2) at hm_mem
      have hle : (k : ℝ) + 2 ≤ (m : ℝ) + 2 := by exact_mod_cast Nat.add_le_add_right hkm 2
      have hdiv : 1 / ((m : ℝ) + 2) ≤ 1 / ((k : ℝ) + 2) :=
        one_div_le_one_div_of_le (by positivity) hle
      linarith
  have hinf_range : (range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱))).Infinite := by
    intro hfin
    have hex : ∀ v : 𝒱, ∃ k : ℕ, ∀ m : ℕ, k ≤ m → (∃ n, V (N + n) = v.val) → V m ≠ v.val := by
      intro v
      by_cases hv : ∃ n, V (N + n) = v.val
      · obtain ⟨n, hn⟩ := hv
        obtain ⟨k, hk⟩ := hbound (N + n)
        exact ⟨k, fun m hkm _ heq ↦ hk m hkm (hn.trans heq.symm)⟩
      · exact ⟨0, fun _ _ h ↦ absurd h hv⟩
    choose K hK using hex
    have hKfin : (K '' range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱))).Finite := hfin.image K
    obtain ⟨M, hM⟩ := hKfin.bddAbove
    let m := max N (M + 1)
    have hm_in : (⟨V (N + (m - N)), hV𝒱 (N + (m - N))⟩ : 𝒱) ∈
        range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱)) := ⟨m - N, rfl⟩
    have hm_eq : N + (m - N) = m := Nat.add_sub_of_le (le_max_left N (M + 1))
    have hKm : K ⟨V m, hV𝒱 m⟩ ≤ M := hM ⟨⟨V m, hV𝒱 m⟩, hm_eq ▸ hm_in, rfl⟩
    exact hK ⟨V m, hV𝒱 m⟩ m (le_trans hKm (le_trans (Nat.le_succ M) (le_max_right N (M + 1))))
      ⟨m - N, by rw [hm_eq]⟩ rfl
  exact hinf_range (hWfin.subset fun v ⟨n, hn⟩ ↦ hn ▸ hWmeet (N + n) (Nat.le_add_right N n))

/-! ### Solutions to 6 Open Problems from Parts 2 & 3 -/

/-- Solution to TBE-OP-9466. -/
theorem tbeOp9466 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9466 :=
  ⟨PuncturedConeOmegaOne, inferInstance, (haveI := puncturedCone_t2
    haveI := puncturedCone_injectivelyPathConnected
    .of_injectivelyPathConnectedSpace),
    puncturedCone_locallyRelativelyCompact, puncturedCone_not_countablyParacompact⟩

/-- Solution to TBE-OP-9725. -/
theorem tbeOp9725 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9725 :=
  ⟨PuncturedLongRaySquare, inferInstance, puncturedLongRay_locallyConnected,
    puncturedLongRay_locallyRelativelyCompact, puncturedLongRay_not_countablyParacompact⟩

/-- Solution to TBE-OP-10431. -/
theorem tbeOp10431 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10431 :=
  ⟨PuncturedConeOmegaOne, inferInstance, puncturedCone_contractible,
    puncturedCone_locallyRelativelyCompact, puncturedCone_not_countablyParacompact⟩

/-- Solution to TBE-OP-10477. -/
theorem tbeOp10477 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10477 :=
  ⟨PuncturedConeOmegaOne, inferInstance, puncturedCone_contractible,
    puncturedCone_locallyRelativelyCompact, puncturedCone_not_sigmaCompact⟩

/-- Solution to TBE-OP-10710. -/
theorem tbeOp10710 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10710 :=
  ⟨PuncturedConeOmegaOne, inferInstance, puncturedCone_locallyRelativelyCompact,
    puncturedCone_simplyConnected, puncturedCone_not_countablyParacompact⟩

/-- Solution to TBE-OP-10744. -/
theorem tbeOp10744 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10744 :=
  ⟨PuncturedConeOmegaOne, inferInstance, puncturedCone_contractible,
    puncturedCone_locallyRelativelyCompact, puncturedCone_not_paracompact⟩

end TopologyByExample.OpenProblems.Solutions.Batch39
