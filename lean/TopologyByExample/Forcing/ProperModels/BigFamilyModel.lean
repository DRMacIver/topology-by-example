/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.FilterMiller.Real
import TopologyByExample.Forcing.FilterMiller.Spec
import TopologyByExample.Forcing.Mathias.Real
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.ProperModels.Subgraphs
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.Examples.CountablyClosedPart1

/-!
# A model of Souslin's hypothesis with `𝔟 = ℵ₁ < 𝔰, cov(ℳ)`

Iterate the forcing with big families, Cohen forcing and the poset of countable trees which destroys
Souslin trees, each at cofinally many stages. The first forcing adds a set which no set of the
preceding model splits, so `𝔰 > ℵ₁` in the last model, and Cohen reals give `cov(ℳ) > ℵ₁`. All
three posets preserve the regions below functions, so the functions of the ground model remain
unbounded and `𝔟 = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation PartitionForcing

namespace FilterMiller

variable {M : CTM.{u}}

/-- The iterand is the forcing with big families. -/
private theorem supplies_fmPoset : Supplies (iterSpec M) fun N Q ↦ Q = fmPoset N.carrier := by
  intro β _ P ho Q h₁ h₂ h₃ K hK
  have hp : (Q.eval hK).P = (fmPoset (M.extend P hK).carrier).P :=
    (Q.eval_P hK).trans (h₁ ▸ val_stageQP M P ho hK)
  have hl : (Q.eval hK).le = (fmPoset (M.extend P hK).carrier).le :=
    (Q.eval_le hK).trans (h₂ ▸ val_stageQle M P ho hK)
  have h1 : (Q.eval hK).one = (fmPoset (M.extend P hK).carrier).one :=
    (Q.eval_one hK).trans (h₃ ▸ val_check (ho ▸ hK.one_mem) _)
  cases h : Q.eval hK
  cases h' : fmPoset (M.extend P hK).carrier
  simp only [h, h'] at hp hl h1
  subst hp hl h1
  rfl

private theorem isPicIn_fmPoset {V : Set ZFSet.{u}} [TransitiveModel V] : IsPicIn V (fmPoset V) :=
  isPicIn_of_finSeqs fmPoset_isProper fun p hp ↦ by
    obtain ⟨q, o, -, -, rfl⟩ := mem_P_iff.mp hp
    exact cd_subset q

/-- The generic set is not split by a set of the ground model. -/
private theorem addsUnsplit_fmPoset (N : CTM.{u}) : AddsUnsplit N (fmPoset N.carrier) := by
  intro H hH
  have hinf : IsInfiniteSubOmega (st.{u} (realSet H)) := by
    refine ⟨st_subset _, fun m hm ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a, ha, hma⟩ := realSet_infinite hH (m + 1)
    exact ⟨zfNat a, mem_st.mpr ⟨a, ha, rfl⟩, zfNat_mem_iff.mpr hma⟩
  refine ⟨st (realSet H), realSet_mem hH, hinf, fun Z hZ ⟨h2, h3⟩ ↦ ?_⟩
  obtain ⟨m, h | h⟩ := realSet_unsplit hH (real_rd (α := ℕ) hZ)
  · obtain ⟨x, hx, hmx⟩ := h3.2 _ (zfNat_mem_omega m)
    obtain ⟨hx, hxZ⟩ := ZFSet.mem_sdiff.mp hx
    obtain ⟨a, ha, rfl⟩ := mem_st.mp hx
    exact hxZ (h a ha (zfNat_mem_iff.mp hmx).le)
  · obtain ⟨x, hx, hmx⟩ := h2.2 _ (zfNat_mem_omega m)
    obtain ⟨hx, hxZ⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨a, ha, rfl⟩ := mem_st.mp hx
    exact h a ha (zfNat_mem_iff.mp hmx).le hxZ

end FilterMiller

open FilterMiller

/-- **Souslin's hypothesis with `𝔟 = ℵ₁ < 𝔰, cov(ℳ)`** is realised, with `2^ℵ₁ > 𝔠` and with
`2^ℵ₁ = 𝔠`. -/
theorem UniverseProfile.realised_noSouslin_bigFamilies_cohen (power : Bool) :
    (withoutTree power false false true true true false false).Realised.{u} := by
  refine realised_souslinFree fun M hCH ↦ ?_
  have hκ := (FilterMiller.iterSpec M).κ_mem
  have ho := (FilterMiller.iterSpec M).κ_ord
  let C := cohenSpec M hκ ho
  have hA : Supplies (limitMix (FilterMiller.iterSpec M) C) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_limitMix (supplies_fmPoset.mono fun _ _ h ↦ h ▸ isPicIn_fmPoset)
      (supplies_cohen_isPicIn M _ _)
  have hAr : Supplies (limitMix (FilterMiller.iterSpec M) C) fun N Q ↦
      RowPreservingOn N.carrier Q columnRows lowerRight :=
    supplies_limitMix (supplies_fmPoset.mono fun _ _ h ↦ h ▸
        fmPoset_rowPreservingOn directedRows lowerRight_mem)
      ((supplies_cohen_rowPreserving M _ _).mono fun _ _ h ↦ RowHitting.RowPreservingFor.on (h _))
  have hu : Supplies (FilterMiller.iterSpec M) AddsUnsplit :=
    supplies_fmPoset.mono fun N _ h ↦ h ▸ addsUnsplit_fmPoset N
  refine ⟨limitMix (FilterMiller.iterSpec M) C, hA, supplies_limitMix (hu.mono fun N Q h H hH ↦ ?_)
    (supplies_cohen_addsReal M _ _), fun G hG ↦ ?_⟩
  · obtain ⟨A, hAN, hAi, h⟩ := h H hH
    refine ⟨A, hAN, hAi.1, fun hn ↦ ?_⟩
    obtain ⟨S, hS, hSA, h1, h2⟩ := exists_split_of_isInfiniteSubOmega hn hAi
    exact h S ((mem_powersetIn omega_mem).mp hS).1
      ⟨by rwa [ZFSet.ext fun x ↦ ZFSet.mem_inter.trans (and_iff_right_of_imp (hSA ·))], h2⟩
  have hAll := allPic_souslinFree hA
  have hs := hAll.not_splitting hCH hG hu.cofinally_limit
  have hcov := hAll.not_meagreCovering hCH hG (supplies_cohen_addsCohen M _ _).cofinally_nonlimit
  have hb : BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
    refine csIter_bounding hCH hAll.proper isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦ ?_)
      (ZFSet.mem_insert _ _) hG
    by_cases he : γ ∈ evens (aleph2In M.carrier)
    · exact mix_of_mem (evens_mem hκ) hAr hγ he hK
    · exact mix_of_notMem (evens_mem hκ) ((supplies_treePoset_rowPreserving _ _).mono
        fun _ _ h ↦ RowHitting.RowPreservingFor.on (h _)) hγ he hK
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨iff_of_false Bool.false_ne_true hs, iff_of_false Bool.false_ne_true (not_not_intro hb),
    iff_of_true rfl hd, iff_of_true rfl hcov, iff_of_true rfl hn,
    iff_of_false Bool.false_ne_true hB, iff_of_false Bool.false_ne_true hP⟩

end TopologyByExample.Forcing
