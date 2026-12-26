/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Stage
public import TopologyByExample.Forcing.OstaszewskiPreservation.Keep
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.SubOstaszewski.Iteration
import TopologyByExample.Forcing.HechlerIteration.Cond

/-!
# Iterations whose stages keep a dense system

If each stage of a finite support iteration of ccc posets keeps a given dense system of
neighbourhoods, then the system is dense in all extensions by the iteration. In particular finite
support iterations of `σ`-centred posets preserve dense systems of neighbourhoods.

At a successor let a bad sequence of conditions be given. For some generic filter of the earlier
stage the restrictions of uncountably many of the conditions belong to the filter. The last
coordinates of these conditions form a bad sequence for the last stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel Runs CanjarIteration

variable {M : CTM.{u}} {B : Book M} {T : ZFSet.{u}}

/-- The values of the coordinate `β` of the conditions `ρ c` with `c` in an unbounded set `A`, and
the corresponding points, enumerated by `ω₁`. -/
private theorem exists_coordinates {N : Set ZFSet.{u}} [TransitiveModel N] {W D β A ρ υ : ZFSet.{u}}
    (hW : W = aleph1In N) (hA : A ∈ N) (hAW : A ⊆ W) (hAu : ∀ γ ∈ W, ∃ c ∈ A, γ ∈ c) (hβ : β ∈ N)
    (hρ : ρ ∈ N) (hρf : ZFSet.IsFunc W D ρ) (hυ : υ ∈ N) (hυf : ZFSet.IsFunc W W υ)
    (hv : ∀ c ∈ W, ∀ η, ZFSet.pair β η ∈ apply ρ c → η ∈ W) :
    ∃ e : ZFSet.{u} → ZFSet.{u}, ∃ ρ' ∈ N, ∃ υ' ∈ N, ZFSet.IsFunc W W ρ' ∧ ZFSet.IsFunc W W υ' ∧
      ∀ c ∈ W, e c ∈ A ∧ c ∈ e c ∧ apply υ' c = apply υ (e c) ∧
        (β ∈ dom (apply ρ (e c)) → ZFSet.pair β (apply ρ' c) ∈ apply ρ (e c)) := by
  have hWN : W ∈ N := hW ▸ aleph1In_mem
  have h0 : ∅ ∈ W := hW ▸ omega_subset_aleph1In ZFSet.omega_zero
  have hρi := isFunction_of_isFunc hρf
  have hυi := isFunction_of_isFunc hυf
  have hρp {c : ZFSet.{u}} (hc : c ∈ W) : ZFSet.pair c (apply ρ c) ∈ ρ :=
    pair_apply_mem hρi ((dom_eq_of_isFunc hρf).symm ▸ hc)
  obtain ⟨e, he, hef, hes⟩ := exists_selector_of_definable (M := N) (P := fun c ξ ↦ c ∈ ξ) hWN hA
    (by unfold Definable2; definable_terms) hAu
  have hei := isFunction_of_isFunc hef
  have heA {c : ZFSet.{u}} (hc : c ∈ W) : apply e c ∈ A := apply_mem_codomain hef hc
  have hep {c : ZFSet.{u}} (hc : c ∈ W) : ZFSet.pair c (apply e c) ∈ e :=
    pair_apply_mem hei ((dom_eq_of_isFunc hef).symm ▸ hc)
  have hrN := ran_mem hρ
  obtain ⟨ρ', hρ', hρf', hρs⟩ := exists_selector_of_definable (M := N) (P := fun c η ↦
      ∃ ξ ∈ A, ZFSet.pair c ξ ∈ e ∧ ∃ p ∈ ran ρ, ZFSet.pair ξ p ∈ ρ ∧
        ∀ η' ∈ W, ZFSet.pair β η' ∈ p → ZFSet.pair β η ∈ p) hWN hWN
      (by unfold Definable2; definable_terms) fun c hc ↦ by
    have hc' := hAW (heA hc)
    by_cases h : ∃ η ∈ W, ZFSet.pair β η ∈ apply ρ (apply e c)
    · obtain ⟨η, hη, h⟩ := h
      exact ⟨η, hη, _, heA hc, hep hc, _, mem_ran.mpr ⟨_, hρp hc'⟩, hρp hc', fun _ _ _ ↦ h⟩
    · exact ⟨∅, h0, _, heA hc, hep hc, _, mem_ran.mpr ⟨_, hρp hc'⟩, hρp hc',
        fun η hη h' ↦ (h ⟨η, hη, h'⟩).elim⟩
  obtain ⟨υ', hυ', hυf', hυs⟩ := exists_selector_of_definable (M := N) (P := fun c y ↦
      ∃ ξ ∈ A, ZFSet.pair c ξ ∈ e ∧ ZFSet.pair ξ y ∈ υ) hWN hWN
      (by unfold Definable2; definable_terms) fun c hc ↦
    ⟨_, apply_mem_codomain hυf (hAW (heA hc)), _, heA hc, hep hc,
      pair_apply_mem hυi ((dom_eq_of_isFunc hυf).symm ▸ hAW (heA hc))⟩
  refine ⟨apply e, ρ', hρ', υ', hυ', hρf', hυf', fun c hc ↦ ⟨heA hc, hes c hc, ?_, fun hd ↦ ?_⟩⟩
  · obtain ⟨ξ, -, h₁, h₂⟩ := hυs c hc
    rw [apply_eq_of_mem hei h₁, apply_eq_of_mem hυi h₂]
  · obtain ⟨ξ, -, h₁, p, -, h₂, h⟩ := hρs c hc
    obtain ⟨η, hη⟩ := mem_dom.mp hd
    have hη' := hv _ (hAW (heA hc)) η hη
    rw [apply_eq_of_mem hei h₁, apply_eq_of_mem hρi h₂] at hη ⊢
    exact h η hη' hη

/-- The successor step. -/
private theorem isDenseIn_succ_of_keeps (hT : T ∈ M.carrier) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier)
    (hSC : B.Good β → ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      Keeps (M.extend _ hK).carrier T (aleph1In M.carrier) (B.rel hβ K))
    (ih : ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, IsDenseIn (M.extend _ hK).carrier T)
    (hδ : B.Index (insert β β)) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hδ) G) :
    IsDenseIn (M.extend _ hG).carrier T := by
  by_contra hd
  have hb := B.mem
  have hbf := B.func
  have hβM : β ∈ M.carrier := TransitiveModel.trans aleph2In_mem hβ
  have hδM : insert β β ∈ M.carrier := insert_mem hβM hβM
  have h1 := aleph1In_mem (M := M.carrier)
  have hWo := isOrdinal_aleph1In (M := M.carrier)
  obtain ⟨ρ, hρ, υ, hυ, hρf, hbad⟩ := exists_isBad M _ (fsIter_hasCCC M hb hbf _ hδ) hG hT hd
  have hρP {c : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) :
      apply ρ c ∈ fsDomain M.carrier (insert β β) := apply_mem_codomain hρf hc
  obtain ⟨g, hg, hgf, hgr⟩ := exists_restrict M hδM hβM (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
    hρ hρf
  have hccc := fsIter_hasCCC M hb hbf β (B.index_lt hβ)
  obtain ⟨K, hK, A, hA, hAs, hAc, hAK⟩ := exists_generic_uncountable M _ hccc h1 subset_rfl
    not_isCountableIn_aleph1In hg hgf
  have hκ := ccc_aleph1In_eq M _ hccc hK
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hres {c : ZFSet.{u}} (hc : c ∈ A) : restrict (apply ρ c) β ∈ K := hgr c (hAs hc) ▸ hAK c hc
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  by_cases hgood : B.Good β
  · have hval {c η : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) (h : ZFSet.pair β η ∈ apply ρ c) :
        η ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hδM).mp (hρP hc)).2.1 h)).2
    obtain ⟨e, ρ', hρ', υ', hυ', hρf', hυf', he⟩ := exists_coordinates hκ.symm hA hAs (by
      have := unbounded_of_uncountable_aleph1 hA (hκ.symm ▸ hAs) hAc
      rwa [hκ] at this) (hsub hβM) (hsub hρ) hρf (hsub hυ) hbad.1 fun c hc η h ↦ hval hc h
    have hkeep := hSC hgood K hK
    unfold Keeps at hkeep
    rw [hκ] at hkeep
    refine hkeep ρ' hρ' υ' hυ' hρf' ⟨hυf', fun c hc ↦ ?_⟩
    obtain ⟨hcA, hce, hcυ, hcρ⟩ := he c hc
    obtain ⟨h₁, x, hx, hcx, n, hn, h⟩ := hbad.2 _ (hAs hcA)
    refine ⟨hcυ ▸ (hWo.mem (apply_mem_codomain hbad.1 (hAs hcA))).isTransitive.mem_trans hce h₁,
      x, hx, (hWo.mem hx).isTransitive.mem_trans hce hcx, n, hn, fun c' hc' hm ↦ ?_⟩
    obtain ⟨hcA', -, hcυ', hcρ'⟩ := he c' hc'
    rw [hcυ']
    refine h _ (hAs hcA') ?_
    obtain ⟨ζ, hζ, h₂, h₃⟩ := hm
    have hev {c η : ZFSet.{u}} (hcA : c ∈ A) (hη : β ∈ dom (apply ρ c) → ZFSet.pair β η ∈ apply ρ c)
        (h : ZFSet.pair ζ η ∈ B.rel hβ K) (hd : β ∈ dom (apply ρ c)) :
        ∃ t ∈ apply (apply B.f β) (ZFSet.pair ζ (apply (apply ρ c) β)), t ∈ K := by
      obtain ⟨-, -, t, ht, htK⟩ := mem_fsEvalRel.mp h
      rw [apply_eq_of_mem ((mem_fsDomain hδM).mp (hρP (hAs hcA))).2.2.1 (hη hd)]
      exact ⟨t, ht, (mem_genericSet hK.subset).mp htK⟩
    exact compat_succ M hb hbf hβ hδ hK (hρP (hAs hcA)) (hρP (hAs hcA')) (hres hcA) (hres hcA') hζ
      fun _ ↦ ⟨hev hcA hcρ h₂, hev hcA' hcρ' h₃⟩
  · refine IsBad.false (hκ.symm ▸ hbad) (ih K hK) (hsub hυ) hA (hκ.symm ▸ hAs) hAc
      fun c hc c' hc' ↦ ?_
    exact compat_succ M hb hbf hβ hδ hK (hρP (hAs hc)) (hρP (hAs hc')) (hres hc) (hres hc') h0
      fun h ↦ (hgood h).elim

/-- **Finite support iterations whose stages keep a dense system** preserve it. The assumption on a
stage may use that the system is dense in the extensions by the earlier stage. -/
theorem isDenseIn_of_keeps (hT : T ∈ M.carrier) (h : IsDenseIn M.carrier T)
    (hSC : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, IsDenseIn (M.extend _ hK).carrier T →
        Keeps (M.extend _ hK).carrier T (aleph1In M.carrier) (B.rel hβ K))
    (α : ZFSet.{u}) (hα : B.Index α) (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset hα) G) :
    IsDenseIn (M.extend _ hG).carrier T := by
  induction α using ZFSet.inductionOn generalizing G with
  | h α ih =>
    have hαo : ZFSet.IsOrdinal α := FSCond.ordinal hα
    by_cases h0 : α = ∅
    · subst h0
      by_contra hd
      obtain ⟨ρ, hρ, υ, hυ, hρf, hbad⟩ := exists_isBad M _
        (fsIter_hasCCC M B.mem B.func _ hα) hG hT hd
      refine hbad.false h hυ aleph1In_mem subset_rfl not_isCountableIn_aleph1In fun c hc c' hc' ↦ ?_
      have h0 {c : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) : apply ρ c = ∅ := by
        have hs := ((mem_fsDomain (empty_mem M.carrier)).mp (apply_mem_codomain hρf hc)).2.1
        refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
        obtain ⟨γ, hγ, -⟩ := ZFSet.mem_prod.mp (hs hz)
        exact ZFSet.notMem_empty _ hγ
      change (B.poset hα).Compat _ _
      rw [h0 hc, h0 hc']
      have := (B.poset hα).one_mem_P
      exact ⟨_, this, ForcingPoset.le_one _ _ this, ForcingPoset.le_one _ _ this⟩
    by_cases hlim : ∀ β ∈ α, insert β β ∈ α
    · exact isDenseIn_limitStage M B.mem B.func hT hα h0 hlim (fun β hβ ↦ ih β hβ) hG
    push Not at hlim
    obtain ⟨β, hβα, hn⟩ := hlim
    obtain rfl : α = insert β β :=
      ((ZFSet.mem_insert_iff.mp (FSCond.succ_mem_insert hαo hβα)).resolve_right hn).symm
    have hβ := FSCond.stage_sub hα hβα
    exact isDenseIn_succ_of_keeps hT hβ (fun hgood K hK ↦ hSC β hβ hgood K hK (ih β hβα _ K hK))
      (ih β hβα _) hα hG

/-- **Finite support iterations of `σ`-centred posets preserve dense systems of
neighbourhoods.** -/
theorem IsDenseSystemIn.fsIter (h : IsDenseSystemIn M.carrier T) (hT : T ∈ M.carrier)
    (hSC : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ hg : B.Good β, ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, IsSigmaCentredIn (M.extend _ hK).carrier
        (fsStagePoset M B.mem B.func (B.index_lt hβ) (Book.name_mem hβ) hg.1 hK))
    {α : ZFSet.{u}} (hα : B.Index α) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hα) G) :
    IsDenseSystemIn (M.extend _ hG).carrier T :=
  h.mono (subset_genericExtension _ hG.one_mem)
    (ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hG)
    (isDenseIn_of_keeps hT h.2.2.2 (fun β hβ hg K hK hd ↦ keeps_of_isSigmaCentredIn hd
      (hSC β hβ hg K hK)) α hα G hG)

end TopologyByExample.Forcing.SubOstaszewski
