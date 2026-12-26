/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Avoid
public import TopologyByExample.Forcing.FreePoints.Frame
public import TopologyByExample.Forcing.FreePoints.SmallPromise
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.Succ
import TopologyByExample.Forcing.MeasuredModel.EarlyNames
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Rows
import all TopologyByExample.Forcing.PartitionPromise.Avoid
import all TopologyByExample.Forcing.ProperIteration.Alternate
import all TopologyByExample.Forcing.ProperModels.LimitStages
import all TopologyByExample.Forcing.TreePoset.Stage

/-!
# Meeting all promises with small names

Consider a countable support iteration of length `ω₂` which uses the forcing with promises at
cofinally many stages. As in `Forcing/PartitionPromise/Catch.lean`, each condition `(T, F)` which
belongs to an intermediate model is in the generic filter of some later stage. Here the names for
the conditions at these stages can be any set of names which contains a name for each condition. So
we can use small names, and the profiles with the forcing with promises hold in models in which
every point family has an uncountable free set of points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel TreePoset ProperIteration
open PartitionForcing hiding upTo generic_upTo upTo_subset iter_aleph1
open MeasuredModel (isName_of_subset)

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {E : ZFSet.{u}}

/-- The iterand is the forcing with promises at the stages in `E`, which are cofinal. The names for
the conditions are arbitrary. -/
structure MeetsPromises (S : CSIterSpec M (aleph2In M.carrier)) (E : ZFSet.{u}) : Prop where
  /-- The set of stages belongs to the ground model. -/
  mem : E ∈ M.carrier
  /-- It is cofinal. -/
  cofinal : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, β ∈ E ∧ α ⊆ β
  /-- The iterand is the forcing with promises. -/
  eval : ∀ β ∈ E, ∀ (hβ : β ∈ aleph2In M.carrier) K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
      (csIterStageQ M S hβ).eval hK = promisePoset (M.extend _ hK).carrier

variable {G : Set ZFSet.{u}}

/-- **All promises are met.** If a condition of the forcing with promises of the last model belongs
to an intermediate model, then some point of the last model lies in no member of its family. -/
theorem MeetsPromises.exists_point (hE : MeetsPromises S E) (hS : CSIterAllProper M S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {α T F : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) (hc : ZFSet.pair T F ∈ conds (M.extend _ hG).carrier)
    (hcα : ZFSet.pair T F ∈ (M.extend _ (generic_upTo hG hα)).carrier) :
    ∃ y ∈ (M.extend _ hG).carrier, IsPoint y ∧ ∀ a ∈ F, ¬Branch a y := by
  let P := csIterPoset M S (ZFSet.mem_insert _ _)
  have h2 := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hαM := trans h2 hα
  have hEM := hE.mem
  have hGα := generic_upTo hG hα
  have hc' := mem_conds_of_subset (upTo_subset hG hα)
    ((iter_aleph1 hS (ZFSet.mem_insert _ _) hG).trans
      (iter_aleph1 hS (ZFSet.mem_insert_of_mem _ hα) hGα).symm) hcα hc
  obtain ⟨τ, hτ, hτv⟩ := exists_name M (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)) rfl hGα hc'
  have hPα := csIterP_mem S hαM
  have hτM : τ ∈ M.carrier := trans (condN_mem hPα) hτ
  have hτα : IsName (csIterP M S α) τ :=
    isName_condN hPα (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)).one_mem_P hτ
  have hτP : IsName P.P τ := isName_condN P.P_mem P.one_mem_P
    (condN_mono hPα P.P_mem (csIterP_mono S hαM h2 (ho.isTransitive _ hα)) hτ)
  have hval : val G τ = ZFSet.pair T F := (val_upTo hτα).trans hτv
  obtain ⟨φ, hφ⟩ := (uniform_le.{u}).reindex fun _ ↦ 0
  have hφ' (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ V) :
      Realize V φ ρ ↔ ρ 0 ∈ conds V := (hφ V ρ hρ).trans ⟨fun h ↦ h.mem_left, fun h ↦ .refl h⟩
  obtain ⟨p₀, hp₀, hf⟩ := (truth_lemma hG φ (ρ := fun _ ↦ τ) (fun _ ↦ hτM) fun _ ↦ hτP).mp
    ((hφ' (M.extend _ hG).carrier (fun _ ↦ val G τ) fun _ ↦ ⟨τ, hτM, hτP, rfl⟩).mpr (hval ▸ hc))
  have hfe : Definable2 M.carrier fun p τ' ↦ ForcesEq P p τ' τ :=
    ((definable3_forcesEq P).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hτM
  obtain ⟨p, hp, ⟨β, hβ, hβE, hαβ, τ', -, hpτ, hpe⟩, -⟩ := hG.meets_definable_denseBelow hp₀
    (Q := fun p ↦ ∃ β ∈ aleph2In M.carrier, β ∈ E ∧ α ⊆ β ∧ ∃ τ' ∈ M.carrier, ZFSet.pair β τ' ∈ p ∧
      ForcesEq P p τ' τ) (by zfdef [hfe])
    fun r hr hrp ↦ by
      obtain ⟨α₁, hα₁, hrα⟩ := csIter_exists_stage_containing S
        (singleton_mem (trans P.P_mem hr)) (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hr)
        (hasInjectionIn_trans (singleton_mem (trans P.P_mem hr)) omega_mem aleph1In_mem
          (isCountableIn_singleton (trans P.P_mem hr))
          (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)))
      obtain ⟨δ, hδ, hαδ, hαδ'⟩ : ∃ δ ∈ aleph2In M.carrier, α ⊆ δ ∧ α₁ ⊆ δ := by
        rcases (ho.mem hα).mem_trichotomous (ho.mem hα₁) with h | rfl | h
        · exact ⟨α₁, hα₁, (ho.mem hα₁).isTransitive _ h, fun _ h ↦ h⟩
        · exact ⟨α, hα, fun _ h ↦ h, fun _ h ↦ h⟩
        · exact ⟨α, hα, fun _ h ↦ h, (ho.mem hα).isTransitive _ h⟩
      obtain ⟨β, hβ, hβE, hδβ⟩ := hE.cofinal δ hδ
      have hβM := trans h2 hβ
      have hαβ : α ⊆ β := fun _ h ↦ hδβ (hαδ h)
      have hrβ : r ∈ csIterP M S β := csIterP_mono S (trans h2 hα₁) hβM
        (fun _ h ↦ hδβ (hαδ' h)) (hrα (ZFSet.mem_singleton.mpr rfl))
      have hF := forces_condition hS hφ' hαβ hα hβ (hE.eval β hβE hβ) hτ hrβ (hf.mono hrp)
      have hs : insert β β ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hβ
      let Pβ := csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)
      have hττ : IsName Pβ.P τ := isName_condN Pβ.P_mem Pβ.one_mem_P
        (condN_mono hPα (csIterP_mem S hβM) (csIterP_mono S hαM hβM hαβ) hτ)
      -- The names of the stage contain a name which is equal to `τ` below `r`.
      obtain ⟨τ', hτ', he⟩ := (csIterStageQ M S hβ).B_full r hrβ τ hτM hττ hF
      have hτ'M := trans (csIterStageQ M S hβ).B_mem hτ'
      have hτ'n := (csIterStageQ M S hβ).B_names τ' hτ'
      have hev {K : Set ZFSet.{u}} (hK : IsGeneric Pβ K) (hrK : r ∈ K) : val K τ' = val K τ :=
        (truth_eq hK hτ'M hτM hτ'n hττ).mpr ⟨r, hrK, he⟩
      have hF' : ForcesMem Pβ r τ' (csIterStageQ M S hβ).qP :=
        (forcesMem_iff_forall_generic M Pβ hrβ hτ'M (csIterStageQ M S hβ).Q_P_mem hτ'n
          (csIterStageQ M S hβ).Q_P_name).mpr fun K hK hrK ↦ hev hK hrK ▸
            (truth_mem hK hτM (csIterStageQ M S hβ).Q_P_mem hττ
              (csIterStageQ M S hβ).Q_P_name).mpr ⟨r, hrK, hF⟩
      obtain ⟨hq, hqr, -⟩ := csIter_succ_insert S hβ (ZFSet.mem_insert_of_mem _ hs)
        (mem_twoStepP.mpr ⟨hrβ, hτ', hF'⟩)
      have hqP := csIterP_mono S (trans h2 hs) h2 (ho.isTransitive _ hs) hq
      have hl := csIter_le_restrict_self S (ZFSet.mem_insert_of_mem _ hβ) (ZFSet.mem_insert _ _)
        (ho.isTransitive _ hβ) hqP
      rw [hqr] at hl
      have hβP := csIterP_mono S hβM h2 (ho.isTransitive _ hβ)
      refine ⟨_, hqP, hl, β, hβ, hβE, hαβ, τ', hτ'M,
        ZFSet.mem_insert _ _, (forcesEq_iff_forall_generic M P hqP hτ'M hτM (isName_of_subset hβP
          hτ'n)
          hτP).mpr fun K hK hqK ↦ ?_⟩
      rw [val_upTo (S := S) hτ'n, val_upTo (S := S) hττ]
      exact hev (generic_upTo hK hβ) ⟨hrβ, hK.upward hqK hl.mem_right hl⟩
  have hs : insert β β ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hβ
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hs
  let s : CSIterSucc.Stage := ⟨M, _, S, β, hβ, hi, _, generic_upTo hG hs⟩
  have hk : s.K = upTo (S := S) β G := by
    refine Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
    exact csIterP_mono S s.index_mem (csIter_mem_M S hi) s.lo_subset h.1
  obtain ⟨H, hH, he, hmem⟩ := s.split (generic_upTo hG hβ) hk (hE.eval β hβE hβ _ _)
  have hl := csIter_le_restrict_self S hi (ZFSet.mem_insert _ _) (ho.isTransitive _ hs)
    (hG.subset hp)
  have hrJ : restrict p (insert β β) ∈ s.J :=
    ⟨csIterP_restrict_mem S (ho.mem hs) (trans h2 hs) h2 (hG.subset hp),
      hG.upward hp hl.mem_right hl⟩
  have hpr : ZFSet.pair β τ' ∈ restrict p (insert β β) :=
    pair_mem_restrict.mpr ⟨hpτ, ZFSet.mem_insert _ _⟩
  have hfn := ((mem_csIterP S hi).mp hrJ.1).2.1
  have hm := hmem _ hrJ (mem_dom.mpr ⟨τ', hpr⟩)
  have hB := (((mem_csIterP S hi).mp hrJ.1).2.2.2.2 β (ZFSet.mem_insert _ _)
    (mem_dom.mpr ⟨τ', hpr⟩)).1
  rw [apply_eq_of_mem hfn hpr] at hB
  have hτ'n := (csIterStageQ M S hβ).B_names τ' hB
  have hτ'M := trans (csIterStageQ M S hβ).B_mem hB
  have hτ'v : val G τ' = val G τ := (truth_eq hG hτ'M hτM (isName_of_subset (csIterP_mono S
    (trans h2 hβ) h2 (ho.isTransitive _ hβ)) hτ'n) hτP).mpr ⟨p, hp, hpe⟩
  rw [show apply (restrict p (insert β β)) s.α = τ' from apply_eq_of_mem hfn hpr,
    ← val_upTo (S := S) hτ'n, hτ'v, hval] at hm
  obtain ⟨y, hy, hyp, hn⟩ := exists_new_point _ hH
  exact ⟨y, upTo_subset hG hs (he ▸ hy), hyp, hn T F hm⟩

/-- **No partition.** After a countable support iteration which uses the forcing with promises
cofinally often, point-countable families of `ℵ₁` closed sets omit points. -/
theorem MeetsPromises.avoiding (hE : MeetsPromises S E) (hCH : CHIn M.carrier) (hAll : AllPic S)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    Avoiding (M.extend _ hG).carrier := by
  intro R hR hc ⟨T, hT⟩
  let W := (M.extend _ hG).carrier
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have h1W : aleph1In W = aleph1In M.carrier :=
    ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hsub : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have hB1 : HasInjectionIn M.carrier rndBinSeqs.{u} (aleph1In M.carrier) :=
    hasInjectionIn_trans hB omega_mem h1 isCountableIn_rndBinSeqs
      (hasInjectionIn_of_subset omega_mem hsub)
  have hZ := prod_mem h1 hB
  have hZ1 : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) rndBinSeqs.{u})
      (aleph1In M.carrier) :=
    hasInjectionIn_trans hZ (prod_mem h1 h1) h1 (hasInjectionIn_prod_map h1 hB h1 h1
      (hasInjectionIn_of_subset h1 fun _ h ↦ h) hB1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)
  have hcc := hAll.aleph2CC hCH
  -- Only the pairs of an index and a node matter.
  let R' := ZFSet.sep (· ∈ R) (ZFSet.prod (aleph1In M.carrier) rndBinSeqs.{u})
  have hR' : R' ∈ W := sep_mem_of_definable (by zfdef)
    (subset_genericExtension _ hG.one_mem hZ)
  have hRi {i t} (hi : i ∈ aleph1In W) (ht : t ∈ rndBinSeqs.{u}) :
      ZFSet.pair i t ∈ R' ↔ ZFSet.pair i t ∈ R :=
    ZFSet.mem_sep.trans (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨h1W ▸ hi, ht⟩))
  have hc' : PointCountable W (aleph1In W) R' := hc.down subset_rfl rfl fun i hi t ht ↦ hRi hi ht
  have hT' : IsThin W (aleph1In W) R' T := ⟨hT.1, fun i hi t ht ↦ by
    obtain ⟨s, hs, hts, hn⟩ := hT.2 i hi t ht
    exact ⟨s, hs, hts, fun h ↦ hn ((hRi hi (hT.1.2.1 hs)).mp h)⟩⟩
  obtain ⟨α₀, hα₀, h₀⟩ := exists_stage_of_subset hcc hG hZ hZ1 hR' ZFSet.sep_subset
  obtain ⟨α₁, hα₁, h₁⟩ := exists_stage_of_subset hcc hG hB hB1 hT.1.1 hT.1.2.1
  obtain ⟨α, hα, hα', hα''⟩ : ∃ δ ∈ aleph2In M.carrier, α₀ ⊆ δ ∧ α₁ ⊆ δ := by
    have ho := isOrdinal_aleph2In (M := M.carrier)
    rcases (ho.mem hα₀).mem_trichotomous (ho.mem hα₁) with h | rfl | h
    · exact ⟨α₁, hα₁, (ho.mem hα₁).isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨α₀, hα₀, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨α₀, hα₀, fun _ h ↦ h, (ho.mem hα₀).isTransitive _ h⟩
  let N := (M.extend _ (ProperIteration.generic_upTo hG hα)).carrier
  have hRN : R' ∈ N := h₀ α hα hα'
  have hTN : T ∈ N := h₁ α hα hα''
  have h1N : aleph1In N = aleph1In W :=
    (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hα) _).trans h1W.symm
  have hNW : N ⊆ W := ProperIteration.upTo_subset hG hα
  -- The rows are the same in the intermediate model.
  have he : rowSets N R' = rowSets W R' := by
    refine ZFSet.ext fun a ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨ha, i, hi, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨ha, hs⟩ := mem_nodeSets.mp ha
      exact ZFSet.mem_sep.mpr ⟨mem_nodeSets.mpr ⟨hNW ha, hs⟩, i, h1N ▸ hi, h⟩
    · obtain ⟨ha, i, hi, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨b, hb, h'⟩ := exists_row hRN (h1N.symm ▸ hi)
      exact h'.unique (mem_nodeSets.mp (ZFSet.mem_sep.mp hb).1).2 (mem_nodeSets.mp ha).2 h ▸ hb
  obtain ⟨y, hy, hyp, hn⟩ := hE.exists_point hAll.proper hG hα (rowSets_mem_conds hR' hc' hT')
    (he ▸ pair_mem hTN (rowSets_mem hRN))
  refine ⟨y, hy, hyp, fun i hi hr ↦ ?_⟩
  obtain ⟨a, ha, h⟩ := exists_row hR' hi
  exact hn a ha fun t ht hty ↦ (h t ht).mpr ((hRi hi ht).mpr (hr t ht hty))

/-- The mixed iteration of a freeing iterand, the forcing with promises with small names and any
other iterand meets all promises. -/
theorem meetsPromises_freeMix (J B : CSIterSpec M (aleph2In M.carrier)) :
    MeetsPromises (freeMix J (fewSpec M) B)
      (evens (aleph2In M.carrier) \ limits (aleph2In M.carrier)) where
  mem := sdiff_mem (evens_mem aleph2In_mem) (limits_mem aleph2In_mem)
  cofinal α hα := by
    obtain ⟨γ, hγ, hαγ, hl⟩ := exists_limit_stage hα
    have hsucc := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2
    have h1 := hsucc γ hγ
    have h2 := hsucc _ h1
    exact ⟨_, h2, ZFSet.mem_sdiff.mpr ⟨(succ_mem_evens h1 h2).mpr fun h ↦
      (succ_mem_evens hγ h1).mp h (mem_evens_of_isLimitOrdinal hγ hl), fun h ↦
        ZFSet.mem_irrefl _ ((ZFSet.mem_sep.mp h).2.2.2 _ (ZFSet.mem_insert _ _))⟩,
      fun x hx ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (hαγ hx))⟩
  eval β hβE hβ K hK := by
    obtain ⟨he, hs⟩ := ZFSet.mem_sdiff.mp hβE
    refine supplies_fewSpec (supplies_promise M _ _) β hβ _ rfl _ ?_ ?_ ?_ K hK
    · exact (csIterStageQ_QP _ hβ).trans
        (by simp only [alternate, limitMix, mix, ite_eq_right hs, ite_eq_left he]; rfl)
    · exact (csIterStageQ_Qle _ hβ).trans
        (by simp only [alternate, limitMix, mix, ite_eq_right hs, ite_eq_left he]; rfl)
    · exact (csIterStageQ_Qone _ hβ).trans
        (by simp only [alternate, limitMix, mix, ite_eq_right hs, ite_eq_left he]; rfl)

end TopologyByExample.Forcing.PartitionPromise
