/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Successor
import TopologyByExample.Forcing.FanGuides.Trace
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Cardinals.Hessenberg
import all TopologyByExample.Forcing.Iteration.CS.Proper
import all TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PPoint.LimitOrder

/-!
# Iterations keep guides

A countable support iteration of proper forcings which keep guides keeps guides: below each
condition in a countable elementary submodel there is a generic condition which forces that the
sequences of a guide for the submodel are a guide for its extension. It suffices that each
iterand keeps the guides of submodels of the same height as the original submodel.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PartitionTight
open LaverHitting.Successor (stage steps)
open RandomGuess (Has)
open PartitionPromise (Widths Guide NameOver Interprets KeepsAt KeepsGuides)

variable {b v : ℕ → ZFSet.{u}} {A B Mk N W X p θ κ : ZFSet.{u}}

section OneModel

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier}

/-- The set which contains all conditions and names for the formula. -/
private noncomputable def universal (V : Set ZFSet.{u}) [TransitiveModel V]
    (P F B : ZFSet.{u}) : ZFSet.{u} :=
  P ∪ (F ∪ (powersetIn V F ∪ (powersetIn V (ZFSet.prod P F) ∪
    (powersetIn V (ZFSet.prod P (ZFSet.prod F B)) ∪ powersetIn V (ZFSet.prod F B)))))

private theorem trace_universal (hN : ∀ x ∈ N, x ∈ M.carrier) (hF : finSeqs A ∈ M.carrier)
    (hB : B ∈ M.carrier) :
    Trace Q A B N (N ∩ universal M.carrier Q.P (finSeqs A) B) := by
  have hP := Q.P_mem
  have hFB := prod_mem hF hB
  unfold universal
  refine ⟨fun x hx ↦ (ZFSet.mem_inter.mp hx).1, fun x hx h ↦ ?_, fun x hx h ↦ ?_, fun x hx h ↦ ?_,
    fun x hx h ↦ ?_, fun x hx h ↦ ?_, fun x hx h ↦ ?_⟩ <;>
    refine ZFSet.mem_inter.mpr ⟨hx, ?_⟩ <;> simp only [ZFSet.mem_union]
  · exact .inl h
  · exact .inr (.inl h)
  · exact .inr (.inr (.inl ((mem_powersetIn hF).mpr ⟨hN x hx, h⟩)))
  · exact .inr (.inr (.inr (.inl ((mem_powersetIn (prod_mem hP hF)).mpr ⟨hN x hx, h⟩))))
  · exact .inr (.inr (.inr (.inr (.inl
      ((mem_powersetIn (prod_mem hP hFB)).mpr ⟨hN x hx, h⟩)))))
  · exact .inr (.inr (.inr (.inr (.inr ((mem_powersetIn hFB).mpr ⟨hN x hx, h⟩)))))

/-- The parameters of the formula. -/
private noncomputable def paramsF (P L F B W Ln : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => P
  | 1 => L
  | 2 => F
  | 3 => B
  | 4 => ZFSet.omega
  | 5 => W
  | 6 => ZFSet.prod P (ZFSet.prod F B)
  | 7 => ZFSet.prod P F
  | 8 => ZFSet.prod F B
  | _ => Ln

/-- Each guide in the model has codes which are hereditarily small. -/
private theorem exists_codes_small (hm : Model M.carrier θ N)
    (hF : finSeqs A ∈ N) (hB : B ∈ N) (g : Guide M.carrier N A W b v) :
    ∃ β ∈ heredCardLtIn M.carrier θ, ∃ γ ∈ heredCardLtIn M.carrier θ,
      Coded (finSeqs A) B β γ b v := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωN : ZFSet.omega.{u} ∈ N :=
    elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hB⟩
  have hFV := hm.trans hF
  have hC := sUnion_mem (hm.trans hB)
  obtain ⟨β, hβ, hβm⟩ := g.path
  obtain ⟨γ, hγ, hγm⟩ := g.sets
  have hCH : ZFSet.sUnion B ∈ heredCardLtIn M.carrier θ := by
    have h1 := tc_mem_heredCardLtIn hm.mem hm.regular.1 (hm.elem.2.2.1 hB)
    refine subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 hC h1 fun a ha ↦ ?_
    obtain ⟨U, hU, ha⟩ := ZFSet.mem_sUnion.mp ha
    exact isTransitive_tc _ _ (subset_tc _ hU) ha
  let β' := ZFSet.pairSep (fun n t ↦ ZFSet.pair n t ∈ β) ZFSet.omega (finSeqs A)
  let γ' := ZFSet.pairSep (fun n a ↦ ∃ x ∈ M.carrier, ZFSet.pair n x ∈ γ ∧ a ∈ x) ZFSet.omega
    (ZFSet.sUnion B)
  have hsub {R : ZFSet.{u} → ZFSet.{u} → Prop} {I J : ZFSet.{u}} :
      ZFSet.pairSep R I J ⊆ ZFSet.prod I J := fun z hz ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  have hsmall {J Z : ZFSet.{u}} (hJ : J ∈ heredCardLtIn M.carrier θ) (hZ : Z ∈ M.carrier)
      (h : Z ⊆ ZFSet.prod ZFSet.omega J) : Z ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 hZ
      (prod_mem_heredCardLtIn hm.mem hm.regular hm.omega (hm.elem.2.2.1 hωN) hJ) h
  refine ⟨β', hsmall (hm.elem.2.2.1 hF) (pairSep_mem (by zfdef) hω hFV) hsub, γ',
    hsmall hCH (pairSep_mem (by zfdef) hω hC) hsub, g.seq, fun n t ht ↦ ⟨fun h ↦ ?_, ?_⟩,
    fun n U hU ↦ ⟨fun h a ha ↦ ?_, fun h a ha ↦ ?_⟩⟩
  · obtain ⟨n', -, t', -, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨m, h1, h2⟩ := (hβm _ _).mp h
    rw [h2, zfNat_injective h1]
  · rintro rfl
    exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, ht, rfl, (hβm _ _).mpr ⟨n, rfl, rfl⟩⟩
  · obtain ⟨n', -, a', -, he, x, -, h1, h2⟩ := ZFSet.mem_pairSep.mp (h a ha)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨m, h3, rfl⟩ := (hγm _ _).mp h1
    rwa [zfNat_injective h3]
  · have h1 := (hγm (zfNat n) (v n)).mpr ⟨n, rfl, rfl⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, a, ZFSet.mem_sUnion.mpr ⟨U, hU, ha⟩, rfl,
      _, (PartitionPromise.pair_mem_parts (trans hγ h1)).2, h1, h ha⟩

/-- **Guides are kept for all submodels** which contain the forcing and the relevant sets of names,
if they are kept for the submodels which contain some parameter. -/
private theorem keepsWith_of_keepsGuides (hW : Widths M.carrier A B Mk W) (hk : KeepsGuides Q A W) :
    KeepsWith Q A W (ZFSet.pair (ZFSet.pair (ZFSet.pair Q.P Q.le) (ZFSet.pair (finSeqs A) B))
      (ZFSet.pair (ZFSet.pair W (lengths A)) (universal M.carrier Q.P (finSeqs A) B))) := by
  obtain ⟨ζ, hζ, hk⟩ := hk
  intro θ N hm hz b v g p hp hpN i hi Y hYN hY Ψ hΨN hint hv
  have proj {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ N) : x ∈ N ∧ y ∈ N :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  obtain ⟨hPN, hLN⟩ := proj (proj (proj hz).1).1
  obtain ⟨hFN, hBN⟩ := proj (proj (proj hz).1).2
  obtain ⟨hWN, hLnN⟩ := proj (proj (proj hz).2).1
  have hUN := (proj (proj hz).2).2
  have hF := hm.trans hFN
  have hB := hm.trans hBN
  have hωN : ZFSet.omega.{u} ∈ N :=
    elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hBN⟩
  have hFBN := Model.prod_mem hm hFN hBN
  let U := universal M.carrier Q.P (finSeqs A) B
  let ρ := paramsF Q.P Q.le (finSeqs A) B W (lengths A)
  have hρ (i) : ρ i ∈ N := by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | i
    exacts [hPN, hLN, hFN, hBN, hωN, hWN, Model.prod_mem hm hPN hFBN,
      Model.prod_mem hm hPN hFN, hFBN, hLnN]
  have hHV {x : ZFSet.{u}} (hx : x ∈ heredCardLtIn M.carrier θ) : x ∈ M.carrier :=
    ((mem_heredCardLtIn hm.mem hm.regular.1).mp hx).1
  have hXV : N ∩ U ∈ M.carrier := inter_mem hm.elem.1 (hm.trans hUN)
  have key := ProperIteration.trace_of_param pure_keepF hm hUN hρ
    (fun Z _ h β hβ γ hγ ↦ h β (hHV hβ) γ (hHV hγ))
    (c := ZFSet.pair ζ (ZFSet.pair (finSeqs A) B)) (pair_mem hζ (pair_mem hF hB))
    fun θ' N' hm' hc' β hβ γ hγ hg p hp hpX i hi Y hYX hY Ψ hΨX hint hv ↦ by
      have proj' {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ N') : x ∈ N' ∧ y ∈ N' :=
        elemSubmodel_pair_proj_mem hm'.mem hm'.regular hm'.elem.2.2 h
      obtain ⟨hζ', h⟩ := proj' hc'
      obtain ⟨hF', hB'⟩ := proj' h
      have hX : Trace Q A B N' (N' ∩ U) := trace_universal (fun _ h ↦ hm'.trans h) hF hB
      have hXV' : N' ∩ U ∈ M.carrier := inter_mem hm'.elem.1 (hm.trans hUN)
      obtain ⟨b, v, hcd, g⟩ := exists_guide hW hm' hX hF' hB' hβ hγ hg
      have hY' := (nameF_iff (Q := Q) hW).mp hY
      obtain ⟨q, hq, h⟩ := hk θ' N' hm' hζ' b v g p hp (hX.sub _ hpX) i hi Y (hX.sub _ hYX) hY' Ψ
        (hX.sub _ hΨX) ((interpF_iff hW hY').mp hint) fun n Z hZ ↦ by
          have hZ' := ZFSet.pair_mem_prod.mp (hint.1 hZ)
          exact (hcd.sets n Z hZ'.2).mp (hv _ (zfNat_mem_omega n) _ (hcd.seq n)
            ((hcd.path n _ (hcd.seq n)).mpr rfl) Z hZ'.2 hZ)
      exact ⟨q, hq.mem_left, hq, forceF_of_keepsAt hW hX hcd hXV' hβ hγ hY' h⟩
  have hX : Trace Q A B N (N ∩ U) := trace_universal (fun _ h ↦ hm.trans h) hF hB
  obtain ⟨β, hβ, γ, hγ, hcd⟩ := exists_codes_small hm hFN hBN g
  have hYF := (nameF_iff (Q := Q) hW).mpr hY
  have hΨF := (interpF_iff hW hY).mpr hint
  obtain ⟨q, -, hq, h⟩ := key β hβ γ hγ (guideF_of_guide hX hcd g) p hp (hX.conds _ hpN hp) i hi Y
    (hX.names _ hYN hYF.1) hYF Ψ (hX.funs _ hΨN hΨF.1) hΨF fun n hn t ht h Z hZ hZΨ ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [(hcd.path n t ht).mp h] at hZΨ
      exact (hcd.sets n Z hZ).mpr (hv n Z hZΨ)
  exact ⟨q, hq, fun G hG hqG ↦
    keepsAt_of_forceF hW hX hcd hXV (hHV hβ) (hHV hγ) hY (hm.trans hYN) h hG hqG⟩

/-- The set of the pairs of a number and a sequence of this length belongs to the submodels. -/
private theorem lengths_in (hm : Model M.carrier θ N) (hIn : InN N A B Mk W) : lengths A ∈ N := by
  have hωN : ZFSet.omega.{u} ∈ N :=
    elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hIn.base⟩
  have hne : ∃ a, a ∈ N := ⟨_, hIn.base⟩
  have hs := hIn.seqs
  have hA := hIn.base
  have heq : lengths A = ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ t ∈ finSeqs A, z = ZFSet.pair n t ∧
      (∀ i ∈ n, ∃ a ∈ A, ZFSet.pair i a ∈ t) ∧ ∀ p ∈ t, ∃ i ∈ n, ∃ a ∈ A, p = ZFSet.pair i a)
        (ZFSet.prod ZFSet.omega (finSeqs A)) := by
    ext z
    unfold lengths
    rw [ZFSet.mem_pairSep, ZFSet.mem_sep]
    constructor
    · rintro ⟨n, hn, t, ht, rfl, rfl⟩
      obtain ⟨m, -, hf⟩ := mem_finSeqs.mp ht
      rw [dom_eq_of_isFunc hf] at hn ⊢
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ht⟩, m, hn, t, ht, rfl, fun i hi ↦ ?_, fun p hp ↦ ?_⟩
      · obtain ⟨a, ha, -⟩ := hf.2 i hi
        exact ⟨a, (ZFSet.pair_mem_prod.mp (hf.1 ha)).2, ha⟩
      · obtain ⟨i, hi, a, ha, h⟩ := ZFSet.mem_prod.mp (hf.1 hp)
        exact ⟨i, hi, a, ha, h⟩
    · rintro ⟨-, n, hn, t, ht, rfl, h1, h2⟩
      refine ⟨n, hn, t, ht, rfl, ZFSet.ext fun i ↦ ⟨fun hi ↦ ?_, fun hi ↦ ?_⟩⟩
      · obtain ⟨a, ha⟩ := mem_dom.mp hi
        obtain ⟨i', hi', a', -, he⟩ := h2 _ ha
        rwa [(ZFSet.pair_inj.mp he).1]
      · obtain ⟨a, -, ha⟩ := h1 i hi
        exact mem_dom.mpr ⟨a, ha⟩
  rw [heq]
  exact sep_mem_model hm (Model.prod_mem hm hωN hs) (by bdef hne)

/-- The parameter belongs to all submodels which contain the forcing and the relevant data.
The forcing must be large enough to index the finite words. -/
theorem exists_keepsWith (hW : Widths M.carrier A B Mk W) (hk : KeepsGuides Q A W)
    (hm : Model M.carrier θ N) (hQ : Has N Q) (hIn : InN N A B Mk W)
    (hpow : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ)
    (hω : HasInjectionIn M.carrier ZFSet.omega Q.P)
    (hcF : HasInjectionIn M.carrier (finSeqs A) Q.P) (hcB : IsCountableIn M.carrier B) :
    ∃ ζ ∈ N, KeepsWith Q A W ζ := by
  have mk {x y : ZFSet.{u}} (hx : x ∈ N) (hy : y ∈ N) : ZFSet.pair x y ∈ N :=
    elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 hx hy
  have hωV : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωN : ZFSet.omega.{u} ∈ N :=
    elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hIn.base⟩
  have hF := hm.trans hIn.seqs
  have hB := hm.trans hIn.values
  have hP := Q.P_mem
  have hFB := prod_mem hF hB
  have hFBN := Model.prod_mem hm hIn.seqs hIn.values
  have hc := hasInjectionIn_prod_of_infinite hP hω hF hB hcF (hasInjectionIn_trans hB hωV hP hcB hω)
  have hsmall {C : ZFSet.{u}} (hC : C ∈ M.carrier) (h : HasInjectionIn M.carrier C Q.P) :
      HasInjectionIn M.carrier (ZFSet.prod Q.P C) Q.P :=
    hasInjectionIn_prod_of_infinite hP hω hP hC (hasInjectionIn_refl hP) h
  have hpw {C : ZFSet.{u}} (hC : C ∈ N) (h : HasInjectionIn M.carrier C Q.P) :
      powersetIn M.carrier C ∈ N := ProperIteration.powerset_mem hm hP hpow hC h
  have hu {x y : ZFSet.{u}} (hx : x ∈ N) (hy : y ∈ N) : x ∪ y ∈ N :=
    elemSubmodel_union_mem hm.mem hm.regular hm.omega hm.elem.2.2 hx hy
  refine ⟨_, ?_, keepsWith_of_keepsGuides hW hk⟩
  refine mk (mk (mk hQ.carrier hQ.order) (mk hIn.seqs hIn.values)) (mk (mk hIn.widths ?_) ?_)
  · exact lengths_in hm hIn
  · unfold universal
    exact hu hQ.carrier (hu hIn.seqs (hu (hpw hIn.seqs hcF)
      (hu (hpw (Model.prod_mem hm hQ.carrier hIn.seqs) (hsmall hF hcF))
        (hu (hpw (Model.prod_mem hm hQ.carrier hFBN) (hsmall hFB hc))
          (hpw hFBN hc)))))

end OneModel

/-! ### Iterations -/

section Iteration

variable {M : CTM.{u}} {S : CSIterSpec M κ}

/-- Each iterand keeps guides and admits injections from the naturals and the finite words. -/
@[expose] def IterandsKeep (S : CSIterSpec M κ) (A B K W : ZFSet.{u}) : Prop :=
  ∀ γ (hγ : γ ∈ κ) G (hG : IsGeneric (stage S hγ) G),
    Widths (M.extend _ hG).carrier A B K W ∧
      KeepsGuides ((csIterStageQ M S hγ).eval hG) A W ∧
      HasInjectionIn (M.extend _ hG).carrier ZFSet.omega ((csIterStageQ M S hγ).eval hG).P ∧
      HasInjectionIn (M.extend _ hG).carrier (finSeqs A) ((csIterStageQ M S hγ).eval hG).P

/-- Local preservation for submodels at a fixed height. -/
@[expose] def KeepsAtHeight (M : CTM.{u}) (Q : ForcingPoset M.carrier)
    (A B Mk W δ : ZFSet.{u}) : Prop :=
  ∀ θ N, Model M.carrier θ N → Model.height M.carrier N = δ → Has N Q → InN N A B Mk W →
    powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ → IsCountableIn M.carrier B →
      KeepsFor Q A W N

/-- At every stage the iterand preserves guides for the chosen height. -/
@[expose] def IterandsKeepAt (S : CSIterSpec M κ) (A B Mk W δ : ZFSet.{u}) : Prop :=
  ∀ γ (hγ : γ ∈ κ) G (hG : IsGeneric (stage S hγ) G),
    KeepsAtHeight (M.extend _ hG) ((csIterStageQ M S hγ).eval hG) A B Mk W δ

/-- A poset that keeps guides and has room to code all words preserves guides locally. -/
theorem keepsAtHeight_of_keepsGuides {Q : ForcingPoset M.carrier} (δ : ZFSet.{u})
    (hW : Widths M.carrier A B Mk W) (hk : KeepsGuides Q A W)
    (hω : HasInjectionIn M.carrier ZFSet.omega Q.P)
    (hcF : HasInjectionIn M.carrier (finSeqs A) Q.P) : KeepsAtHeight M Q A B Mk W δ := by
  intro θ N hm _ hQ hIn hpow hcB
  obtain ⟨ζ, hζ, h⟩ := exists_keepsWith hW hk hm hQ hIn hpow hω hcF hcB
  exact h θ N hm hζ

/-- All heights work for an iteration satisfying the unrestricted hypotheses. -/
theorem IterandsKeep.atHeight (h : IterandsKeep S A B Mk W) (δ : ZFSet.{u}) :
    IterandsKeepAt S A B Mk W δ := by
  intro γ hγ G hG
  obtain ⟨hW, hk, hω, hcF⟩ := h γ hγ G hG
  exact keepsAtHeight_of_keepsGuides δ hW hk hω hcF

/-- Preservation at the extended submodel. -/
private theorem exists_step {γ : ZFSet.{u}} {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ}
    {K : Set ZFSet.{u}} (hk : IterandsKeepAt S A B Mk W (Model.height M.carrier N))
    (hcB : IsCountableIn M.carrier B)
    (hK : IsGeneric (stage S hγ) K) (C : Ctx S hs A B Mk W θ N b v) (hγN : γ ∈ N)
    (m₁ : Model (M.extend _ hK).carrier θ (genericSubmodel (stage S hγ) N K)) :
    Model.height (M.extend _ hK).carrier (genericSubmodel (stage S hγ) N K) =
      Model.height M.carrier N →
    KeepsFor ((csIterStageQ M S hγ).eval hK) A W (genericSubmodel (stage S hγ) N K) := by
  intro heq
  let Q := csIterStageQ M S hγ
  have hm := C.model
  have h0 : (stage S hγ).one ∈ N := nat_in hm hγN 0
  have up {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ genericSubmodel (stage S hγ) N K :=
    RandomGuess.sub_extend hm h0 hK.one_mem hK hx
  obtain ⟨hb, hcN, hpow⟩ := csIter_reflect_twoStep S hm.mem hm.regular hm.omega hs C.power hm.elem
    C.has.carrier C.has.order (ZFSet.mem_insert γ γ) hγN
  obtain ⟨A', haM, han, hinj, -, haN, hmem, hav⟩ :=
    twoStep_canonical_QP_name M (stage S hγ) Q hm.mem hm.regular hm.omega hm.elem hb
  obtain ⟨L, -, -, hln, hl, hlv⟩ :=
    twoStep_canonical_Qle_name M (stage S hγ) Q hm.mem hm.regular hm.omega hm.elem hcN h0
      (stage S hγ).one_mem_P (stage S hγ).le_one hmem hav
  have hQ : Has (genericSubmodel (stage S hγ) N K) (Q.eval hK) :=
    ⟨(mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨A', haN, han, hav K hK⟩,
      (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨L, hl, hln, hlv K hK⟩⟩
  have hpowQ := twoStep_powerset_Q_mem_heredCardLtIn M (stage S hγ) Q hm.mem hm.regular hm.omega
    hpow haM han hinj hmem hK m₁.regular (m₁.elem.2.2.1 hQ.carrier) (hav K hK)
  have hsub {x : ZFSet.{u}} (hx : x ∈ M.carrier) : x ∈ (M.extend _ hK).carrier :=
    subset_genericExtension _ hK.one_mem hx
  have hc {x : ZFSet.{u}} (h : IsCountableIn M.carrier x) :
      IsCountableIn (M.extend _ hK).carrier x := by
    obtain ⟨f, hf, h⟩ := h
    exact ⟨f, hsub hf, h⟩
  exact hk γ hγ K hK θ _ m₁ heq hQ ⟨up C.params.base, up C.params.seqs, up C.params.values,
    up C.params.marks, up C.params.widths⟩ hpowQ (hc hcB)

private theorem zero_mem (S : CSIterSpec M κ) : (∅ : ZFSet.{u}) ∈ insert κ κ := by
  rcases ZFSet.isOrdinal_empty.mem_trichotomous S.κ_ord with h | h | h
  · exact ZFSet.mem_insert_of_mem _ h
  · exact ZFSet.mem_insert_iff.mpr (.inl h)
  · exact (ZFSet.notMem_empty _ h).elim

/-- The guide works for the trivial forcing. -/
theorem goodAt_zero {Q : ForcingPoset M.carrier} (h0 : ∀ r ∈ Q.P, r = ∅)
    (hm : Model M.carrier θ N) (hW : Widths M.carrier A B Mk W) (hIn : InN N A B Mk W)
    (g : Guide M.carrier N A W b v) {q : ZFSet.{u}} : GoodAt Q A B W N b v q := by
  intro G hG _
  have hs := hIn.seqs
  have hB := hIn.values
  have hne : ∃ a, a ∈ N := ⟨_, hs⟩
  have h0G : ∅ ∈ G := h0 _ (hG.subset hG.one_mem) ▸ hG.one_mem
  have h0N : (∅ : ZFSet.{u}) ∈ N := nat_in hm hs 0
  constructor
  · intro D hD hd
    obtain ⟨n, hn⟩ := g.generic (ZFSet.sep (fun t ↦ ZFSet.pair ∅ t ∈ D) (finSeqs A))
      (sep_mem_model hm hs (by bdef hne)) ZFSet.sep_subset fun s hs' ↦ by
        obtain ⟨d, hdP, t, ht, -, hst, hdt⟩ := hd _ (hG.subset h0G) s hs'
        rw [h0 d hdP] at hdt
        exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, hdt⟩, hst⟩
    exact ⟨n, ∅, h0G, h0N, (ZFSet.mem_sep.mp hn).2⟩
  · intro Z hZ j hj ht
    have hmem {t X : ZFSet.{u}} : ZFSet.pair t X ∈ ZFSet.sep (fun z ↦ ZFSet.pair ∅ z ∈ Z)
        (ZFSet.prod (finSeqs A) B) ↔ ZFSet.pair ∅ (ZFSet.pair t X) ∈ Z := by
      rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
      exact and_iff_right_of_imp fun h ↦ (ht.mem h).2
    obtain ⟨m, h⟩ := g.covers (ZFSet.sep (fun z ↦ ZFSet.pair ∅ z ∈ Z) (ZFSet.prod (finSeqs A) B))
      (sep_mem_model hm (Model.prod_mem hm hs hB) (by bdef hne)) j hj
      (fun t X X' h h' ↦ ht.unique (hmem.mp h) (hmem.mp h')) fun t ht' ↦ by
        obtain ⟨r, X, hr, h⟩ := ht.dense _ (hG.subset h0G) t ht'
        rw [h0 r hr.mem_left] at h
        exact ⟨X, hmem.mpr h, (mem_slice hW).mp (ht.small h)⟩
    refine ⟨m, fun n hn w hw X hX ↦ h n hn X ?_⟩
    rw [h0 w (hG.subset hw)] at hX
    exact hmem.mpr hX

/-- **Countable support iterations keep guides.** Let `S` be an iteration of limit length whose
iterands preserve guides at the given height. Below each condition in the submodel `N` there is a
generic condition which forces that the guide for `N` is a guide for the extension of `N`. -/
theorem exists_guide_extend_at (hprop : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hk : IterandsKeepAt S A B Mk W (Model.height M.carrier N))
    (hcB : IsCountableIn M.carrier B)
    (C : Ctx S (ZFSet.mem_insert κ κ) A B Mk W θ N b v)
    (hp : p ∈ (P S (ZFSet.mem_insert κ κ)).P) (hpN : p ∈ N) :
    ∃ r, (P S (ZFSet.mem_insert κ κ)).Le r p ∧
      IsNGenericIn M.carrier (P S (ZFSet.mem_insert κ κ)) N r ∧
        ∀ G (hG : IsGeneric (P S (ZFSet.mem_insert κ κ)) G), r ∈ G →
          Guide (M.extend _ hG).carrier (genericSubmodel (P S (ZFSet.mem_insert κ κ)) N G)
            A W b v := by
  have hκ := ZFSet.mem_insert κ κ
  have hm := C.model
  have h0N : (∅ : ZFSet.{u}) ∈ N := nat_in hm hpN 0
  have h0κ : (∅ : ZFSet.{u}) ⊆ κ := fun x h ↦ (ZFSet.notMem_empty x h).elim
  have C₀ := C.stage (zero_mem S) h0κ h0N
  have hgood := goodAt_zero (Q := P S (zero_mem S)) (q := (P S (zero_mem S)).one)
    (fun r hr ↦ by rw [← res_self hr, restrict_empty_right]) hm C.widths C.params C.guide
  have hq : IsNGenericIn M.carrier (P S (zero_mem S)) N (P S (zero_mem S)).one :=
    RandomGuess.isNGeneric_of_generic hm C₀.has (P S (zero_mem S)).one_mem_P
      fun G hG hr X hX hd ↦ (hgood G hG hr).meets_dense hm C₀.has C.params.seqs hX hd
  have hpr := RandomGuess.proj_stage S (zero_mem S) hκ h0κ
  obtain ⟨r, ⟨-, hr, hle⟩, hG, -⟩ := extendsAt_all (A := A) (B := B) (Mk := Mk) (W := W) hprop hlim
    (fun hγ hs K hK C hγN m ↦ exists_step hk hcB hK C hγN m) hκ C (zero_mem S) h0κ h0N hq hgood
    (p := p) ⟨hp, hpN, ⟨0, rfl⟩, emptyTable_tab C.widths C.start 0,
      emptyTable_in hm C.has C.params, emptyTable_tab C.widths C.start 0,
      emptyTable_in hm C₀.has C.params, emptyTable_reads C.widths C.start hpr hp⟩
  refine ⟨r, hle r hr.1 ((P S hκ).le_refl r hr.1) ?_, hr, fun G hGg hrG ↦ ?_⟩
  · rw [restrict_empty_right]
    exact (P S hκ).le_one r hr.1
  · have h1 : (P S hκ).one ∈ N := h0N
    have m' : Model (M.extend _ hGg).carrier θ (genericSubmodel (P S hκ) N G) :=
      NoNewReals.model_extend hGg (aleph1_stage hprop hκ G hGg) hm C.has.carrier C.has.order C.power
        hr hrG
    exact guide_of_works C.widths hm C.power C.has h1 C.params C.guide hGg m' (hG G hGg hrG)

/-- Countable support iterations of proper guide-preserving iterands keep guides. -/
theorem exists_guide_extend (hprop : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hk : IterandsKeep S A B Mk W)
    (hcB : IsCountableIn M.carrier B)
    (C : Ctx S (ZFSet.mem_insert κ κ) A B Mk W θ N b v)
    (hp : p ∈ (P S (ZFSet.mem_insert κ κ)).P) (hpN : p ∈ N) :
    ∃ r, (P S (ZFSet.mem_insert κ κ)).Le r p ∧
      IsNGenericIn M.carrier (P S (ZFSet.mem_insert κ κ)) N r ∧
        ∀ G (hG : IsGeneric (P S (ZFSet.mem_insert κ κ)) G), r ∈ G →
          Guide (M.extend _ hG).carrier (genericSubmodel (P S (ZFSet.mem_insert κ κ)) N G)
            A W b v :=
  exists_guide_extend_at hprop hlim (hk.atHeight _) hcB C hp hpN

end Iteration

end TopologyByExample.Forcing.FanIteration
