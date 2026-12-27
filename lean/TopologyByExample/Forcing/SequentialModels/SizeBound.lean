/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Examples.LaverModel
public import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The size of countable support iterations with small pools of names

Consider a countable support iteration of length `ω₂` over a model of GCH. Suppose that at each
stage whose forcing has at most `ℵ₂` conditions the set of names which may be used as next
coordinate has at most `ℵ₂` elements. Then all stages have at most `ℵ₂` conditions, and if the
iteration is proper and has the `ℵ₂`-chain condition, then `2^ℵ₁ ≤ ℵ₂` in the extension.

The hypothesis holds if the names have size at most `ℵ₁` and consist of pairs from a set with at
most `ℵ₂` elements and conditions. This applies to names for functions from `ω` to `ω₂` which are
given by antichains: a name whose first coordinates are divided into `ℵ₁` classes, each of which is
decided by an antichain, has size at most `ℵ₁`.

The first proofs of this kind were written by Gemini (Google's AI model) for Sacks forcing, and
Claude (Anthropic's AI model) extended them to iterations of names for sets of finite sequences.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

section Pools

variable {K : Set ZFSet.{u}} [TransitiveModel K] {D B I r τ : ZFSet.{u}}

/-- A set of names of size at most `ℵ₁` over sets of size at most `ℵ₂` has size at most `ℵ₂`. -/
theorem hasInjectionIn_pool (hGCH : GCHIn K) (P : ForcingPoset K) (hD : D ∈ K)
    (hDi : HasInjectionIn K D (aleph2In K)) (hPi : HasInjectionIn K P.P (aleph2In K)) (hB : B ∈ K)
    (hBs : ∀ τ ∈ B, τ ⊆ ZFSet.prod D P.P ∧ HasInjectionIn K τ (aleph1In K)) :
    HasInjectionIn K B (aleph2In K) := by
  have h2 : aleph2In K ∈ K := aleph2In_mem
  have hDP := prod_mem hD P.P_mem
  exact hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH hB hDP
    (hasInjectionIn_trans hDP (prod_mem h2 h2) h2 (hasInjectionIn_prod_map hD P.P_mem h2 h2 hDi hPi)
      (hasInjectionIn_card_prod_self h2 isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))
    (fun τ hτ ↦ (mem_powersetIn hDP).mpr ⟨trans hB hτ, (hBs τ hτ).1⟩) fun τ hτ ↦ (hBs τ hτ).2

/-- **Names given by antichains are small.** Let `r` divide the first coordinates of the name `τ`
into at most `ℵ₁` classes. If for each class the conditions which occur with it form an antichain
and determine the first coordinate, then `τ` has size at most `ℵ₁`. -/
theorem hasInjectionIn_of_antichains (P : ForcingPoset K) (hcc : HasAleph2CC K P)
    (hD : D ∈ K) (hI : I ∈ K) (hIi : HasInjectionIn K I (aleph1In K)) (hr : r ∈ K)
    (hrf : ZFSet.IsFunc D I r) (hτ : τ ∈ K) (hτD : τ ⊆ ZFSet.prod D P.P)
    (ha : ∀ n ∈ I, ∀ t t' p p', ZFSet.pair t p ∈ τ → ZFSet.pair t' p' ∈ τ → ZFSet.pair t n ∈ r →
      ZFSet.pair t' n ∈ r → P.Compat p p' → t = t' ∧ p = p') :
    HasInjectionIn K τ (aleph1In K) := by
  have h1 : aleph1In K ∈ K := aleph1In_mem
  have hPM := P.P_mem
  have hpow := powersetIn_mem hτ
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
    (P := fun n σ ↦ ∀ t ∈ D, ∀ p ∈ P.P, ZFSet.pair t p ∈ σ ↔ ZFSet.pair t p ∈ τ ∧
      ZFSet.pair t n ∈ r) hI hpow (by zfdef) fun n hn ↦ by
    have hnK := trans hI hn
    refine ⟨ZFSet.sep (fun z ↦ ∃ t ∈ D, ∃ p ∈ P.P, z = ZFSet.pair t p ∧ ZFSet.pair t n ∈ r) τ,
      (mem_powersetIn hτ).mpr ⟨sep_mem_of_definable (by zfdef) hτ, ZFSet.sep_subset⟩,
      fun t ht p hp ↦ ?_⟩
    rw [ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨t, ht, p, hp, rfl, h⟩⟩
    rintro ⟨t', -, p', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hFfn := isFunction_of_isFunc hFf
  have hsub : τ ⊆ ZFSet.sUnion (ran F) := fun z hz ↦ by
    obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hτD hz)
    obtain ⟨n, hn, -⟩ := hrf.2 t ht
    have hnI := (ZFSet.pair_mem_prod.mp (hrf.1 hn)).2
    exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨n, pair_apply_mem hFfn
      ((dom_eq_of_isFunc hFf).symm ▸ hnI)⟩, (hFs n hnI t ht p hp).mpr ⟨hz, hn⟩⟩
  refine hasInjectionIn_trans hτ (sUnion_mem (ran_mem hF)) h1 (hasInjectionIn_of_subset hτ hsub)
    (hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hI
      hIi hF hFfn (dom_eq_of_isFunc hFf) fun n hn ↦ ?_)
  -- One class.
  obtain ⟨hσ, hστ⟩ := (mem_powersetIn hτ).mp (apply_mem_codomain hFf hn)
  have hσp {t p : ZFSet.{u}} (h : ZFSet.pair t p ∈ apply F n) :
      ZFSet.pair t p ∈ τ ∧ ZFSet.pair t n ∈ r := by
    obtain ⟨ht, hp⟩ := ZFSet.pair_mem_prod.mp (hτD (hστ h))
    exact (hFs n hn t ht p hp).mp h
  have hanti : P.IsAntichain (ran (apply F n)) := by
    refine ⟨fun p hp ↦ ?_, fun p hp p' hp' hne hc ↦ ?_⟩
    · obtain ⟨t, ht⟩ := mem_ran.mp hp
      exact (ZFSet.pair_mem_prod.mp (hτD (hστ ht))).2
    · obtain ⟨t, ht⟩ := mem_ran.mp hp
      obtain ⟨t', ht'⟩ := mem_ran.mp hp'
      exact hne (ha n hn t t' p p' (hσp ht).1 (hσp ht').1 (hσp ht).2 (hσp ht').2 hc).2
  have hrefl {p : ZFSet.{u}} (hp : p ∈ P.P) : P.Compat p p :=
    ⟨p, hp, P.le_refl p hp, P.le_refl p hp⟩
  have hran := ran_mem hσ
  refine hasInjectionIn_trans hσ hran h1 ?_ (hcc _ hran hanti)
  refine ⟨ZFSet.pairSep (fun z p ↦ ∃ t ∈ D, z = ZFSet.pair t p) (apply F n) (ran (apply F n)),
    pairSep_mem (by zfdef) hσ hran, ⟨fun z hz ↦ ?_, fun z hz ↦ ?_⟩, fun z hz z' hz' p _ h h' ↦ ?_⟩
  · obtain ⟨y, hy, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hy, hp⟩
  · obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hτD (hστ hz))
    refine ⟨p, ZFSet.mem_pairSep.mpr ⟨_, hz, p, mem_ran.mpr ⟨t, hz⟩, rfl, t, ht, rfl⟩,
      fun p' hp' ↦ ?_⟩
    obtain ⟨_, -, _, -, he, t', -, he'⟩ := ZFSet.mem_pairSep.mp hp'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (ZFSet.pair_inj.mp he').2.symm
  · obtain ⟨_, -, _, -, he, t, -, rfl⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨_, -, _, -, he, t', -, rfl⟩ := ZFSet.mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hp := (ZFSet.pair_mem_prod.mp (hτD (hστ hz))).2
    rw [(ha n hn t t' p p (hσp hz).1 (hσp hz').1 (hσp hz).2 (hσp hz').2 (hrefl hp)).1]

end Pools

section Iteration

variable {M : CTM.{u}} (spec : CSIterSpec M (aleph2In M.carrier))

/-- **The size of the iteration.** If at each stage with at most `ℵ₂` conditions there are at most
`ℵ₂` names for the next coordinate, then each stage has at most `ℵ₂` conditions. -/
theorem csIter_size_le_aleph2_of_pools (hGCH : GCHIn M.carrier)
    (hpool : ∀ γ ∈ aleph2In M.carrier,
      HasInjectionIn M.carrier (csIterP M spec γ) (aleph2In M.carrier) →
      HasInjectionIn M.carrier (spec.stageB γ (csIterP M spec γ) (csIterLe M spec γ))
        (aleph2In M.carrier))
    {α : ZFSet.{u}} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasInjectionIn M.carrier (csIterP M spec α) (aleph2In M.carrier) := by
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
    have hαM := csIter_mem_M spec hα
    have hαSub2 := csIter_subset_kappa spec hα
    have hPαM := csIterP_mem spec hαM
    let r := wfRecGraph (csIterStep M spec) α
    have hrM : r ∈ M.carrier := wfRecGraph_mem (fun _ hx _ hr ↦ csIterStep_mem spec hx hr)
      (definable3_csIterStep spec) hαM
    have hrf : IsFunction r := isFunction_wfRecGraph (csIterStep M spec) α
    obtain ⟨U, hUM, hU⟩ := exists_csIterStepU spec hαM hrM
    let B (γ : ZFSet.{u}) := spec.stageB γ (csIterP M spec γ) (csIterLe M spec γ)
    have hrγ {γ : ZFSet.{u}} (hγ : γ ∈ α) :
        ZFSet.pair γ (ZFSet.pair (csIterP M spec γ) (csIterLe M spec γ)) ∈ r :=
      (pair_mem_wfRecGraph_csIter spec).mpr ⟨hγ, rfl, rfl⟩
    have hUB {x : ZFSet.{u}} : x ∈ U ↔ ∃ γ ∈ α, x ∈ B γ := by
      refine (hU x).trans ⟨fun ⟨_, γ, hγ, P, le, h, hx⟩ ↦ ⟨γ, hγ, ?_⟩,
        fun ⟨γ, hγ, hx⟩ ↦ ⟨hrf, γ, hγ, _, _, hrγ hγ, hx⟩⟩
      obtain ⟨-, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp h
      exact hx
    have hBM {γ : ZFSet.{u}} (hγ : γ ∈ α) : B γ ∈ M.carrier :=
      have hγM := hTrans hαM hγ
      spec.stageB_mem _ _ _ hγM (csIterP_mem spec hγM) (csIterLe_mem spec hγM)
    have hd : Definable2 M.carrier (fun γ A ↦ ∃ P ∈ M.carrier, ∃ le ∈ M.carrier,
        ZFSet.pair γ (ZFSet.pair P le) ∈ r ∧ A = spec.stageB γ P le) := by
      have h1 : DefinablePred M.carrier (fun ρ : ℕ → ZFSet.{u} ↦
          ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0)) ∈ r) := by zfdef
      exact (DefinablePred.ex (DefinablePred.ex (h1.and
        (spec.stageB_def.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | _ => 3))))).of_iff
          fun _ _ ↦ Iff.rfl
    obtain ⟨F, hF, hFf, hFB⟩ := exists_selector_of_definable hαM (powersetIn_mem hUM) hd
      fun γ hγ ↦ ⟨B γ, (mem_powersetIn hUM).mpr ⟨hBM hγ, fun x hx ↦ hUB.mpr ⟨γ, hγ, hx⟩⟩, _,
        csIterP_mem spec (hTrans hαM hγ), _, csIterLe_mem spec (hTrans hαM hγ), hrγ hγ, rfl⟩
    have hFe {γ : ZFSet.{u}} (hγ : γ ∈ α) : apply F γ = B γ := by
      obtain ⟨P, -, le, -, h, h'⟩ := hFB γ hγ
      obtain ⟨-, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp h
      exact h'
    have hFfn := isFunction_of_isFunc hFf
    have hUi : HasInjectionIn M.carrier U (aleph2In M.carrier) := by
      refine hasInjectionIn_trans hUM (sUnion_mem (ran_mem hF)) h2M
        (hasInjectionIn_of_subset hUM fun x hx ↦ ?_)
        (hasInjectionIn_sUnion_of_indexed_card h2M isCardinalIn_aleph2In
          (omega_subset_alephNatIn 2) hαM (hasInjectionIn_of_subset hαM hαSub2) hF hFfn
          (dom_eq_of_isFunc hFf) fun γ hγ ↦ ?_)
      · obtain ⟨γ, hγ, hx⟩ := hUB.mp hx
        exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨γ, pair_apply_mem hFfn
          ((dom_eq_of_isFunc hFf).symm ▸ hγ)⟩, (hFe hγ).symm ▸ hx⟩
      · rw [hFe hγ]
        exact hpool γ (hαSub2 hγ) (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγ)
          (ZFSet.mem_insert_of_mem _ (hαSub2 hγ)) rfl)
    have hαU := prod_mem hαM hUM
    refine hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH hPαM hαU
      (hasInjectionIn_trans hαU (prod_mem h2M h2M) h2M
        (hasInjectionIn_prod_map hαM hUM h2M h2M (hasInjectionIn_of_subset hαM hαSub2) hUi)
        (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))
      (fun p hp ↦ ?_) fun p hp ↦ ?_
    · have hpS := (mem_csIterP spec hα).mp hp
      refine (mem_powersetIn hαU).mpr ⟨hpS.1, fun z hz ↦ ?_⟩
      obtain ⟨γ, v, rfl⟩ := hpS.2.1.1 z hz
      have hγd : γ ∈ dom p := mem_dom.mpr ⟨v, hz⟩
      have hγα : γ ∈ α := hpS.2.2.1 hγd
      have hvB : v ∈ B γ := by
        have h := (hpS.2.2.2.2 γ hγα hγd).1
        rwa [apply_eq_of_mem hpS.2.1 hz, csIterStageQ_B spec (hαSub2 hγα)] at h
      exact ZFSet.pair_mem_prod.mpr ⟨hγα, hUB.mpr ⟨γ, hγα, hvB⟩⟩
    · have hpS := (mem_csIterP spec hα).mp hp
      have hdM := dom_mem hpS.1
      have hpM := hpS.1
      refine hasInjectionIn_trans hpM hdM h1M ?_ (hasInjectionIn_trans hdM hW h1M hpS.2.2.2.1
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
      refine ⟨ZFSet.pairSep (fun z γ ↦ ∃ v ∈ ran p, z = ZFSet.pair γ v) p (dom p),
        pairSep_mem (by have := ran_mem hpM; zfdef) hpM hdM, ⟨fun z hz ↦ ?_, fun z hz ↦ ?_⟩,
        fun z hz z' hz' γ _ h h' ↦ ?_⟩
      · obtain ⟨y, hy, γ, hγ, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hy, hγ⟩
      · obtain ⟨γ, v, rfl⟩ := hpS.2.1.1 z hz
        refine ⟨γ, ZFSet.mem_pairSep.mpr ⟨_, hz, γ, mem_dom.mpr ⟨v, hz⟩, rfl, v,
          mem_ran.mpr ⟨γ, hz⟩, rfl⟩, fun γ' hγ' ↦ ?_⟩
        obtain ⟨_, -, _, -, he, v', -, he'⟩ := ZFSet.mem_pairSep.mp hγ'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact (ZFSet.pair_inj.mp he').1.symm
      · obtain ⟨_, -, _, -, he, v, -, rfl⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨_, -, _, -, he, v', -, rfl⟩ := ZFSet.mem_pairSep.mp h'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rw [hpS.2.1.2 _ _ _ hz hz']

end Iteration

/-- **The power set of `ω₁` after forcing.** Let the poset be proper with at most `ℵ₂` conditions
and with the `ℵ₂`-chain condition. If GCH holds in the ground model, then `2^ℵ₁ ≤ ℵ₂` in the
extension. -/
theorem powersetIn_aleph1_le_of_size (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hGCH : GCHIn M.carrier) (hprop : IsProperIn M.carrier P) (hcc : HasAleph2CC M.carrier P)
    (hsize : HasInjectionIn M.carrier P.P (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    HasInjectionIn (M.extend P hG).carrier
      (powersetIn (M.extend P hG).carrier (aleph1In (M.extend P hG).carrier))
      (aleph2In (M.extend P hG).carrier) := by
  let N := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hAM := antichainsIn_mem P
  have hA : HasInjectionIn M.carrier (antichainsIn M.carrier P) (aleph2In M.carrier) :=
    hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH hAM P.P_mem hsize
      (fun A hA ↦ let ⟨hAM, hA⟩ := (mem_antichainsIn P).mp hA
        (mem_powersetIn P.P_mem).mpr ⟨hAM, hA.1⟩)
      fun A hA ↦ let ⟨hAM, hA⟩ := (mem_antichainsIn P).mp hA; hcc A hAM hA
  have hFA := funsIn_mem h1 hAM
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans hFA (funsIn_mem h1 h2) h2
    (hasInjectionIn_funsIn_of_codomain h1 hAM h2 hA)
    (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH)
  have e1 : aleph1In N = aleph1In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P hprop hcc hG 1
  have e2 : aleph2In N = aleph2In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P hprop hcc hG 2
  rw [e1, e2]
  exact hasInjectionIn_trans (powersetIn_mem (hsub h1)) (hsub hFA) (hsub h2)
    (ccc_powersetIn_injects_funsIn_antichains M P hG h1) ⟨f, hsub hf, hfi⟩

end TopologyByExample.Forcing
