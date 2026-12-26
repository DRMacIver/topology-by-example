/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.NewPoint
public import TopologyByExample.Forcing.ProperIteration.Stages
import TopologyByExample.Forcing.Internal.NameSubset
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.Succ
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.TreePoset.Stage
import all TopologyByExample.Forcing.TreePoset.Stage

/-!
# Meeting all promises in an iteration

Consider a countable support iteration of length `ω₂` which uses the forcing with promises at
cofinally many stages. Let `(T, F)` be a condition of the forcing with promises of the last model
which belongs to an intermediate model. Conditions of the iteration have countable support, so by
genericity `(T, F)` is in the generic filter of some later stage. The generic point of that stage
lies in no member of `F`. No bookkeeping is needed. The names for the conditions at these stages can
be any set of names which contains a name for each condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing TreePoset ProperIteration

/-- A condition of a larger model with the same `ω₁` is a condition of each smaller model to which
it belongs. -/
theorem mem_conds_of_subset {N W : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel W]
    (hNW : N ⊆ W) (h1 : aleph1In W = aleph1In N) {T F : ZFSet.{u}} (hc : ZFSet.pair T F ∈ N)
    (h : ZFSet.pair T F ∈ conds W) : ZFSet.pair T F ∈ conds N := by
  obtain ⟨hr, ht⟩ := pair_mem_conds.mp h
  have hTN : T ∈ N := trans (dom_mem (singleton_mem hc))
    (mem_dom.mpr ⟨F, ZFSet.mem_singleton.mpr rfl⟩)
  have hFN : F ∈ N := trans (ran_mem (singleton_mem hc))
    (mem_ran.mpr ⟨T, ZFSet.mem_singleton.mpr rfl⟩)
  refine pair_mem_conds.mpr ⟨⟨hFN, hr.sub, hr.pre, fun x hx hp ↦ ?_⟩, ⟨hTN, ht.1.2⟩, ht.2⟩
  obtain ⟨e, he, hl, hu⟩ := hr.count x (hNW hx) hp
  have hb := definable_branch (V := N)
  have hbW := definable_branch (V := W)
  let A := ZFSet.sep (fun a ↦ Branch a x) F
  have hA : A ∈ N := sep_mem_of_definable (by zfdef [hb]) hFN
  have hAW : HasInjectionIn W A ZFSet.omega := by
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := W) (hNW hA) omega_mem
      (P := fun a n ↦ ZFSet.pair n a ∈ e) (by zfdef) fun a ha ↦
        hl a (ZFSet.mem_sep.mp ha).1 (ZFSet.mem_sep.mp ha).2
    refine ⟨g, hg, hgf, fun a ha b hb n hn han hbn ↦ hu n hn a (ZFSet.mem_sep.mp ha).1 b
      (ZFSet.mem_sep.mp hb).1 ?_ ?_⟩
    · exact apply_eq_of_mem (isFunction_of_isFunc hgf) han ▸ hgs a ha
    · exact apply_eq_of_mem (isFunction_of_isFunc hgf) hbn ▸ hgs b hb
  have hAN : HasInjectionIn N A ZFSet.omega := by
    by_contra hn
    obtain ⟨g, hg, hgi⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hA omega_mem hn
    exact not_isCountableIn_aleph1In (M := W) (h1 ▸ hasInjectionIn_trans
      (hNW (aleph1In_mem (M := N))) (hNW hA) omega_mem ⟨g, hNW hg, hgi⟩ hAW)
  obtain ⟨g, hg, hgf, hgi⟩ := hAN
  let e' := ZFSet.pairSep (fun n a ↦ ZFSet.pair a n ∈ g) ZFSet.omega.{u} F
  have hi {n a} : ZFSet.pair n a ∈ e' ↔ ZFSet.pair a n ∈ g := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · intro h
      obtain ⟨ha, hn⟩ := ZFSet.pair_mem_prod.mp (hgf.1 h)
      exact ZFSet.mem_pairSep.mpr ⟨n, hn, a, (ZFSet.mem_sep.mp ha).1, rfl, h⟩
  refine ⟨e', pairSep_mem (by zfdef) omega_mem hFN, fun a ha hax ↦ ?_, fun n hn a _ b _ h h' ↦ ?_⟩
  · obtain ⟨n, hn, -⟩ := hgf.2 a (ZFSet.mem_sep.mpr ⟨ha, hax⟩)
    exact ⟨n, (ZFSet.pair_mem_prod.mp (hgf.1 hn)).2, hi.mpr hn⟩
  · have h := hi.mp h
    have h' := hi.mp h'
    exact hgi a (ZFSet.pair_mem_prod.mp (hgf.1 h)).1 b (ZFSet.pair_mem_prod.mp (hgf.1 h')).1 n hn
      h h'

/-- Names for conditions are still names for conditions with respect to a larger forcing. -/
theorem condN_mono {M : Set ZFSet.{u}} [TransitiveModel M] {P P' τ : ZFSet.{u}} (hP : P ∈ M)
    (hP' : P' ∈ M) (h : P ⊆ P') (hτ : τ ∈ condN M P) : τ ∈ condN M P' := by
  have key {C C' : ZFSet.{u}} (hC : C ∈ M) (hC' : C' ∈ M) (hs : C ⊆ C') :
      powN M P C ⊆ powN M P' C' := fun x hx ↦ by
    obtain ⟨hx, hx'⟩ := (mem_powN hP hC).mp hx
    refine (mem_powN hP' hC').mpr ⟨hx, fun z hz ↦ ?_⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hx' hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hs ha, h hb⟩
  have hc := checkN_mem (M := M) rndBinSeqs_mem
  have ht : treeN M P ⊆ treeN M P' := key hc hc fun _ h ↦ h
  obtain ⟨σ, hσ, ρ, hρ, rfl⟩ := mem_pairN.mp hτ
  exact mem_pairN.mpr ⟨σ, ht hσ, ρ, key (treeN_mem hP) (treeN_mem hP') ht hρ, rfl⟩

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {E : ZFSet.{u}}

/-- The iteration uses the forcing with promises at the stages in `E`, which are cofinal. The names
for the conditions are arbitrary. -/
structure PromiseStages (S : CSIterSpec M (aleph2In M.carrier)) (E : ZFSet.{u}) : Prop where
  /-- The set of stages belongs to the ground model. -/
  mem : E ∈ M.carrier
  /-- It is cofinal. -/
  cofinal : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, β ∈ E ∧ α ⊆ β
  /-- The iterand is the forcing with promises. -/
  eval : ∀ β ∈ E, ∀ (hβ : β ∈ aleph2In M.carrier) K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
      (csIterStageQ M S hβ).eval hK = promisePoset (M.extend _ hK).carrier

/-- The iteration of the forcing with promises alone. -/
theorem promiseStages_promiseSpec (hκ : aleph2In M.carrier ∈ M.carrier)
    (ho : ZFSet.IsOrdinal (aleph2In M.carrier)) :
    PromiseStages (promiseSpec M hκ ho) (aleph2In M.carrier) where
  mem := hκ
  cofinal := fun α hα ↦ ⟨α, hα, hα, fun _ h ↦ h⟩
  eval := fun β _ hβ K hK ↦ supplies_promise M hκ ho β hβ _ rfl _
    (csIterStageQ_QP _ hβ) (csIterStageQ_Qle _ hβ) (csIterStageQ_Qone _ hβ) K hK

variable {G : Set ZFSet.{u}}

/-- The value of a name for an earlier stage does not change. -/
theorem val_upTo {α τ : ZFSet.{u}} (hτ : IsName (csIterP M S α) τ) :
    val G τ = val (upTo (S := S) α G) τ :=
  val_eq_of_inter_eq (Set.ext fun _ ↦ and_comm) hτ

/-- If a condition of the last forcing forces that `τ` names a condition of the forcing with
promises, then it does so at every earlier stage to which it belongs. -/
theorem forces_condition (hS : CSIterAllProper M S) {α β τ r : ZFSet.{u}} {φ : ZFFormula}
    (hφ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) →
      (Realize V φ ρ ↔ ρ 0 ∈ conds V))
    (hαβ : α ⊆ β) (hα : α ∈ aleph2In M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (hE : ∀ K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
      (csIterStageQ M S hβ).eval hK = promisePoset (M.extend _ hK).carrier)
    (hτ : τ ∈ condN M.carrier (csIterP M S α)) (hr : r ∈ csIterP M S β)
    (h : Forces (csIterPoset M S (ZFSet.mem_insert _ _)) φ r fun _ ↦ τ) :
    ForcesMem (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) r τ (csIterStageQ M S hβ).qP := by
  let P := csIterPoset M S (ZFSet.mem_insert _ _)
  let Pβ := csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)
  have h2 := aleph2In_mem (M := M.carrier)
  have hαM := trans h2 hα
  have hβM := trans h2 hβ
  have hPα := csIterP_mem S hαM
  have hτM : τ ∈ M.carrier := trans (condN_mem hPα) hτ
  have hτβ := condN_mono hPα (csIterP_mem S hβM) (csIterP_mono S hαM hβM hαβ) hτ
  have hτn : IsName Pβ.P τ := isName_condN Pβ.P_mem Pβ.one_mem_P hτβ
  have hsub : csIterP M S β ⊆ P.P :=
    csIterP_mono S hβM h2 (isOrdinal_aleph2In.isTransitive _ hβ)
  have hτP : IsName P.P τ := isName_condN P.P_mem P.one_mem_P
    (condN_mono hPα P.P_mem (csIterP_mono S hαM h2 (isOrdinal_aleph2In.isTransitive _ hα)) hτ)
  -- The statement holds in every extension by a filter which comes from the whole iteration.
  have key {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hrG : r ∈ G) :
      val (upTo (S := S) β G) τ ∈ conds (M.extend _ (generic_upTo hG hβ)).carrier := by
    have hv : val G τ ∈ conds (M.extend _ hG).carrier :=
      (hφ (M.extend _ hG).carrier (fun _ ↦ val G τ) fun _ ↦ ⟨τ, hτM, hτP, rfl⟩).mp
        ((truth_lemma hG φ (fun _ ↦ hτM) fun _ ↦ hτP).mpr ⟨r, hrG, h⟩)
    rw [val_upTo (S := S) hτn] at hv
    obtain ⟨T, F, he⟩ := exists_of_mem_conds hv
    rw [he] at hv ⊢
    refine mem_conds_of_subset (upTo_subset hG hβ) ?_ (he ▸ ⟨τ, hτM, hτn, rfl⟩) hv
    exact (iter_aleph1 hS (ZFSet.mem_insert _ _) hG).trans
      (iter_aleph1 hS (ZFSet.mem_insert_of_mem _ hβ) (generic_upTo hG hβ)).symm
  refine (forcesMem_iff_forall_generic M Pβ hr hτM (csIterStageQ M S hβ).Q_P_mem hτn
    (csIterStageQ M S hβ).Q_P_name).mpr fun K hK hrK ↦ ?_
  rw [← (csIterStageQ M S hβ).eval_P hK, hE K hK]
  by_contra hn
  have hf := (truth_lemma hK (.not φ) (ρ := fun _ ↦ τ) (fun _ ↦ hτM) fun _ ↦ hτn).mp fun h' ↦
    hn ((hφ (M.extend _ hK).carrier (fun _ ↦ val K τ) fun _ ↦ ⟨τ, hτM, hτn, rfl⟩).mp h')
  obtain ⟨s, hs, hsf⟩ := hf
  obtain ⟨t, ht, hts, htr⟩ := hK.directed hs hrK
  obtain ⟨G, hG, htG⟩ := exists_generic M P (hsub (hK.subset ht))
  have hle : P.Le t r := (csIter_le_iff_of_mem S (ZFSet.mem_insert_of_mem _ hβ)
    (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hβ) (hK.subset ht) hr).mpr htr
  have hv := key hG (hG.upward htG (hsub hr) hle)
  have hK' := generic_upTo hG hβ
  have hnv := (truth_lemma hK' (.not φ) (ρ := fun _ ↦ τ) (fun _ ↦ hτM) fun _ ↦ hτn).mpr
    ⟨t, ⟨hK.subset ht, htG⟩, hsf.mono hts⟩
  exact hnv ((hφ (M.extend _ hK').carrier (fun _ ↦ val (upTo (S := S) β G) τ)
    fun _ ↦ ⟨τ, hτM, hτn, rfl⟩).mpr hv)

/-- **All promises are met.** If a condition of the forcing with promises of the last model belongs
to an intermediate model, then some point of the last model lies in no member of its family. -/
theorem PromiseStages.exists_point (hE : PromiseStages S E) (hS : CSIterAllProper M S)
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
          hτ'n) hτP).mpr fun K hK hqK ↦ ?_⟩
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

end TopologyByExample.Forcing.PartitionPromise
