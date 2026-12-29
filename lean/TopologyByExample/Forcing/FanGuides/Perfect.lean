/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Concrete
public import TopologyByExample.Forcing.FanGuides.Master
public import TopologyByExample.Forcing.PartitionForcing.NowhereDense
import TopologyByExample.Forcing.Cardinals.Dominating
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.ProperIteration.Stages

/-!
# Prediction in a perfect tree iteration

Enumerate the ground functions by countable ordinals. The slalom property makes
the enumeration pointwise dominating in the final model, and also bounds every
proposed cost by a ground cost. The predicted guides and the preservation theorem
then supply a single system for all the tasks at that cost.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PartitionPromise PPointLimit ProperIteration

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- After an extension with the slalom property, the ground enumeration strictly dominates
all functions pointwise. -/
theorem exists_majorants (hVW : V ⊆ W) (hch : CHIn V) (hs : Slalom V W) :
    ∃ H ∈ V, ZFSet.IsFunc (aleph1In V) (omegaFunsIn V) H ∧ Majorants W (aleph1In V) H := by
  have hi := hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem omega_mem) aleph1In_mem
    (rnd_hasInjectionIn_omegaFunsIn_powerset (M := V)) hch
  have h0 : idFunc ZFSet.omega ∈ omegaFunsIn V :=
    mem_omegaFunsIn.mpr ⟨idFunc_mem omega_mem, (isBijection_idFunc _).1.1⟩
  obtain ⟨H, hH, hf, hsur⟩ :=
    hasSurjectionIn_of_hasInjectionIn omegaFunsIn_mem aleph1In_mem h0 hi
  refine ⟨H, hH, hf, isFunc_mono hf (fun f h ↦ ?_), fun f h ↦ ?_⟩
  · obtain ⟨h, hf'⟩ := mem_omegaFunsIn.mp h
    exact mem_omegaFunsIn.mpr ⟨hVW h, hf'⟩
  obtain ⟨g, hg, hfg⟩ := hs.dominated h
  obtain ⟨a, ha, h'⟩ := hsur g hg
  exact ⟨a, ha, by rw [(pair_mem_iff_apply_eq hf ha).mp h']; exact hfg⟩

open LaverHitting.Successor (stage)

/-- **Prediction from local guide preservation.** Use the diamond sequence `d` and require
preservation only where it omits a bit. -/
theorem guidedIn_of_keeps {d p : ZFSet.{u}} (hprop : CSIterAllProper M S)
    (hd : DiamondTable M.carrier d p)
    (hkeep : ∀ {γ Λ δ : ZFSet.{u}}, apply d δ ≠ δ →
      Growth M.carrier (aleph1In M.carrier) (finSubsetsIn M.carrier ZFSet.omega) γ Λ →
        IterandsKeepAt S (aleph1In M.carrier)
          (finSubsetsIn M.carrier (finSubsetsIn M.carrier ZFSet.omega))
          (markSet (aleph1In M.carrier) γ)
          (widthSet M.carrier (aleph1In M.carrier) (finSubsetsIn M.carrier ZFSet.omega) γ Λ) δ)
    (hc : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hsl : Slalom M.carrier (M.extend _ hG).carrier) : GuidedIn (M.extend _ hG).carrier := by
  let A := aleph1In M.carrier
  let P := csIterPoset M S (ZFSet.mem_insert _ _)
  have ho : A ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hd' := isCountableIn_fins hw isCountableIn_omega
  have hi := hasInjectionIn_finSeqs_card ho isCardinalIn_aleph1In omega_subset_aleph1In
    (finSeqs_mem_of_mem ho)
  have h1 (F) (hF : IsGeneric P F) := iter_aleph1 hprop (ZFSet.mem_insert _ _) hF
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨H, hH, hf, hmaj⟩ := exists_majorants hsub hc hsl
  unfold GuidedIn
  rw [h1 G hG]
  intro R hR
  obtain ⟨Q, hQ, hRQ⟩ := hsl.dominated hR
  have hq := (mem_omegaFunsIn.mp hQ).1
  obtain ⟨γ, hγ, hfunc, hmax⟩ := exists_rates ho hH hq
  have h := growth_of_rates ho ⟨_, omega_subset_aleph1In ZFSet.omega_zero⟩ hf hQ hγ hfunc hmax
  have hW := h.widths
  obtain ⟨T, hT, hp⟩ := exists_prediction_of_table hd h hi hd'
  have hle (i) (hi : i ∈ ZFSet.omega) : apply R i ⊆ apply Q i :=
    (isOrdinal_omega.mem (apply_mem_codomain (mem_omegaFunsIn.mp hQ).2 hi)).isTransitive _
      (hRQ i hi)
  refine ⟨H, hsub hH, hmaj, γ, hsub hγ, hfunc, T, hsub hT,
    Predicts.weaken (predicts_of_masters hG h1 hH hq hT h hmax ?_) hfunc hle⟩
  intro p hP xs hxs
  have hpm := trans P.P_mem hP
  obtain ⟨θ, K, hm, hk, hne, b, hb, v, hv, he, hg, hsmall⟩ := hp
    (p :: P.P :: P.le :: powersetIn M.carrier P.P :: A :: finSeqs A ::
      finSubsetsIn M.carrier (finSubsetsIn M.carrier ZFSet.omega) :: markSet A γ ::
      widthSet M.carrier A (finSubsetsIn M.carrier ZFSet.omega) γ (pools M.carrier A) :: xs)
    (by simpa [hpm, P.P_mem, P.le_mem, powersetIn_mem P.P_mem, ho, finSeqs_mem_of_mem ho,
      hW.values, hW.marks, hW.mem] using hxs)
  simp only [List.mem_cons, forall_eq_or_imp] at hk
  obtain ⟨hpk, hpp, hpl, hpw, ha, hF, hB, hm', hW', hx⟩ := hk
  obtain ⟨r, hr, hrK, hg'⟩ := exists_guide_extend_at hprop isLimitOrdinal_aleph2In.2.2
    (hkeep hne h) (isCountableIn_fins h.range hd')
    ⟨hm, hm.hered hpw, ⟨hpp, hpl⟩, hW, fun t ht ↦ h.empty_width ht 0, ⟨ha, hF, hB, hm', hW'⟩, hg⟩
    hP hpk
  exact ⟨θ, K, r, hm, hx, hr, hrK, b, hb, v, hv, he, hsmall, hg'⟩

/-- **Prediction after a perfect tree iteration.** The iterands may include promises,
and the only size condition on them is a lower bound. -/
theorem PerfectIterands.guidedIn (hs : PerfectIterands S)
    (hsize : ∀ β (hβ : β ∈ aleph2In M.carrier) F (hF : IsGeneric (stage S hβ) F),
      HasInjectionIn (M.extend _ hF).carrier (finSeqs (aleph1In M.carrier))
        ((csIterStageQ M S hβ).eval hF).P)
    (hd : DiamondIn M.carrier) (hc : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hsl : Slalom M.carrier (M.extend _ hG).carrier) : GuidedIn (M.extend _ hG).carrier := by
  obtain ⟨d, p, hd⟩ := DiamondTable.exists_table hd
  exact guidedIn_of_keeps hs.allProper hd (fun _ h ↦ (hs.keep h hsize).atHeight _) hc hG hsl

end TopologyByExample.Forcing.FanIteration
