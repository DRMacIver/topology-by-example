/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.TightnessKept.Iterate
import TopologyByExample.Forcing.TightnessKept.QSets
import TopologyByExample.Forcing.TightnessKept.Stems
import all TopologyByExample.Forcing.JointProfiles.Continuum
import all TopologyByExample.Forcing.RandomTreeIteration.QSet

/-!
# Inseparable steps with a `Q`-set, small `𝔟`, `𝔰` and large covering and uniformity numbers

Consider the finite support iteration which makes the reals of a model of `GCH` a `Q`-set and also
uses the posets of sequences that avoid narrow sets, with or without all Souslin trees. Each iterand
is linked, is locally compatible or is a Souslin tree. So in the final model every increasing
`ω₁`-tower has inseparable steps.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- The natural numbers inject into the pairs of a pair of natural numbers and a member of a
nonempty set. -/
private theorem omega_injects_labelled {N : Set ZFSet.{u}} [TransitiveModel N] {F : ZFSet.{u}}
    (hF : F ∈ N) (h0 : ∅ ∈ F) : HasInjectionIn N ZFSet.omega
      (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) F) := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h0N := empty_mem N
  have hm {n j : ZFSet.{u}} : ZFSet.pair n j ∈
      ZFSet.pairSep (fun n j ↦ j = ZFSet.pair (ZFSet.pair n n) ∅) ZFSet.omega
        (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) F) ↔
          n ∈ ZFSet.omega ∧ j = ZFSet.pair (ZFSet.pair n n) ∅ := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, b, -, he, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, rfl⟩
    · rintro ⟨hn, rfl⟩
      exact ⟨n, hn, _, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hn⟩, h0⟩, rfl, rfl⟩
  refine ⟨_, pairSep_mem (by zfdef) hω (prod_mem (prod_mem hω hω) hF), ⟨fun z hz ↦ ?_,
    fun n hn ↦ ⟨_, hm.mpr ⟨hn, rfl⟩, fun j hj ↦ (hm.mp hj).2⟩⟩, fun n _ m _ j _ h h' ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp ((hm.mp h).2.symm.trans (hm.mp h').2)).1).1

namespace Narrow

open Hechler

/-- There is an iteration whose stages are nice or use the poset of sequences that avoid narrow
sets, such that all nice relations of the last model occur and `non(ℳ)` and `cov(ℳ)` are larger
than `ℵ₁` in the last model. The stages of the second kind are locally compatible. -/
private theorem exists_nice_or_narrow_locallyCompatible (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {d : EscapeData.{u}}
    (hd : d.In M.carrier) (hdW : d.W = aleph1In M.carrier) {I : ZFSet.{u}} (hI : I ∈ M.carrier)
    (s : Prop) :
    ∃ B : Book M, B.Returns d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s (M.extend _ hK).carrier
          (B.rel hβ K) ∨
        (∃ J ∈ (M.extend _ hK).carrier, ∃ V ∈ (M.extend _ hK).carrier,
          IsCountableIn (M.extend _ hK).carrier J ∧
            LocallyCompatible (aleph1In M.carrier) (B.rel hβ K) J V) ∧
        ∃ c ∈ (M.extend _ hK).carrier,
          Clustered (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) c ∧
            ∀ A : Set ZFSet.{u}, A.Finite → ∀ n, (∀ ξ ∈ A, ZFSet.pair ξ n ∈ c) →
              ∃ ρ ∈ aleph1In M.carrier, ∀ ξ ∈ A, ZFSet.pair ρ ξ ∈ B.rel hβ K) ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
        ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
          ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hW := aleph1In_mem (M := M.carrier)
  obtain ⟨J, hJ, hJi⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
  have hL : levels J ∈ M.carrier := by
    refine pairSep_mem (((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and ((PureDelta0.ball 2
      (PureDelta0.mem_dom 0 1)).and (PureDelta0.ball_dom 0 (PureDelta0.mem 0 3))))).toDefinable2
        (M := M.carrier) [rndBinSeqs, J] ?_).of_iff fun _ _ ↦ Iff.rfl) omega_mem omega_mem
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨rndBinSeqs_mem, hJ⟩
  obtain ⟨Φ, hΦ, hspec⟩ := Narrow.exists_property.{u}
  obtain ⟨B, hB, hBr, hBl⟩ := Book.exists_nice_or (d := d)
    (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (I := I) M hGCH s (by
      simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hd.W, hd.Z, hd.F, b3FinSubsetsIn_mem hW, hI, omega_mem, empty_mem _,
        prod_mem hd.W hI⟩) hdW hΦ
    (p := ZFSet.pair ZFSet.omega (ZFSet.pair FS (levels J)))
    (pair_mem omega_mem (pair_mem FS_mem hL)) fun B α hα K hK ↦ by
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      obtain ⟨R, hR, hRs, h⟩ := exists_isCopy (B.chIn_stage hCH hα hK) (hMK hL)
      rw [ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK] at hRs h
      exact ⟨R, hR, hRs, (hspec _ _ _ _ (hMK hL)).mpr h⟩
  have hcopy {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
      (h : ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, Φ (M.extend _ hK).carrier
        (FSBook.env (B.rel hβ K) (aleph1In M.carrier)
          (ZFSet.pair ZFSet.omega (ZFSet.pair FS (levels J))))) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
      ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier ZFSet.omega FS (levels J)
        (B.rel hβ K) (aleph1In M.carrier) e :=
    (hspec (M.extend _ hK).carrier _ _ _ (subset_genericExtension _ hK.one_mem hL)).mp (h K hK)
  refine ⟨B, hBr, fun β hβ K hK ↦ ?_, fun G hG ↦ ?_⟩
  · refine (hB β hβ).imp (fun h ↦ h K hK) fun h ↦ ?_
    obtain ⟨e, he, hc⟩ := hcopy hβ h K hK
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact ⟨hc.exists_locallyCompatible (hMK hL) (hMK hW) (fsEvalRel_mem_ext
      (N := (M.extend _ hK).carrier) hMK (apply_mem_codomain B.func hβ)
        (genericSet_mem_genericExtension _ hK.toIsFilter)) he,
      (good_of_isCopy hCH hL hβ (hcopy hβ h)).2 K hK⟩
  · refine not_meagreUniformity_and_not_meagreCovering hCH hJ hJi hL (fun γ hγ ↦ ?_) hG
    obtain ⟨α, hα, hγα, h⟩ := hBl γ hγ
    exact ⟨α, hα, hγα, hcopy hα h⟩

end Narrow

/-- The iteration over a model `M₀` of the generalised continuum hypothesis. If the parameter `s` is
false, then it preserves the Souslin trees of `M₀`; if it is true, then the last model has no
Souslin trees. -/
private theorem exists_narrow_model (s : Prop) (M₀ : CTM.{u}) (hGCH₀ : GCHIn M₀.carrier) :
    ∃ N : CTM.{u}, M₀.carrier ⊆ N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier ∧
      ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ (s → ¬ ExistsBinarySouslinTreeIn N.carrier) ∧
      (¬ s → ∀ T ∈ M₀.carrier, IsBinarySouslinTreeIn M₀.carrier T →
        IsBinarySouslinTreeIn N.carrier T) := by
  obtain ⟨G₀, hG₀, -⟩ := exists_generic M₀ (addOne M₀) (addOne M₀).one_mem_P
  have hsub₀ : M₀.carrier ⊆ (M₀.extend _ hG₀).carrier := subset_genericExtension _ hG₀.one_mem
  have hccc₀ : HasCCC M₀.carrier (addOne M₀) := cohenPoset_hasCCC aleph1In_mem
  have h1₀ : aleph1In (M₀.extend _ hG₀).carrier = aleph1In M₀.carrier :=
    ccc_aleph1In_eq M₀ _ hccc₀ hG₀
  have hGCH := ccc_small_preserves_gchIn M₀ (addOne M₀) hccc₀
    (hasInjectionIn_cohenPoset_card aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)) hGCH₀ hG₀
  have hd := cohenData_in hG₀
  have hesc := cohenData_escapes hG₀
  obtain ⟨j, hj, hJ⟩ := cohenData_exists_join hG₀
  have hdW := cohenData_W hG₀
  have hdL := cohenData_L hG₀
  have hdZ := cohenData_Z hG₀
  have hdF := cohenData_F hG₀
  have hTree₀ : ∀ T ∈ M₀.carrier, IsBinarySouslinTreeIn M₀.carrier T →
      IsBinarySouslinTreeIn (M₀.extend _ hG₀).carrier T := fun T hT hST ↦
    cohenPoset_preserves_binarySouslinTree M₀ aleph1In_mem hG₀ hT hST
  generalize cohenData hG₀ = d at *
  generalize M₀.extend _ hG₀ = M at *
  have hω₀ : ZFSet.omega.{u} ∈ M₀.carrier := omega_mem
  have hCH₀ := gchIn_implies_chIn hGCH₀
  have hωω := prod_mem hω₀ hω₀
  have hFc₀ : IsCountableIn M₀.carrier (b3FinSubsetsIn M₀.carrier ZFSet.omega) :=
    b3_hasInjectionIn_finSubsetsIn hω₀ hω₀ (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega
  have hFc : IsCountableIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) := by
    rw [hdF]
    exact (isCountableIn_prod hωω (b3FinSubsetsIn_mem hω₀)
      (hasInjectionIn_card_prod_self hω₀ (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
      (b3_hasInjectionIn_finSubsetsIn hω₀ hω₀ (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
        isCountableIn_omega)).in_larger_model hsub₀
  have hW : d.W = aleph1In M.carrier := hdW.trans h1₀.symm
  have hI := prod_mem (hsub₀ hωω) hd.F
  have h1 := aleph1In_mem (M := M.carrier)
  obtain ⟨B, hRet, hB, hm⟩ := Narrow.exists_nice_or_narrow_locallyCompatible M hGCH hd hW hI s
  have hr : B.Ready d (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) s := by
    refine ⟨hd, hW, ?_, ?_, ?_, hI, hRet⟩
    · rw [hdZ, h1₀]
      exact HasInjectionIn.in_larger_model hCH₀ hsub₀
    · rw [hdZ]
      exact (mem_powersetIn hω₀).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
    · rw [hdF]
      exact empty_mem_finSubsetsIn hω₀
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨hc, -⟩ := hr.cardinals hGCH hG
  obtain ⟨hnon, hcov⟩ := hm G hG
  have hX₀ := cantorRealsIn_mem (M := M₀.carrier)
  -- The Cohen reals still have long runs.
  have hTemp : B.TemperedAt d (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) := by
    intro β hβ _ K hK
    rcases hB β hβ K hK with ⟨c, hc, e, he, -, h⟩ | ⟨-, c, hc, h, -⟩
    · exact .inr (h.imp (fun h ↦ ⟨c, hc, e, he, h.1⟩) fun h ↦ hW ▸ h.2)
    · exact .inl ⟨c, hc, h⟩
  have hruns : HasRuns (M.extend _ hG).carrier d.l := hasRuns_of_catches (N₀ := M.carrier)
    fun k hk b hb ↦ by
      have hbM : b ∈ M.carrier :=
        TransitiveModel.trans (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)) hb
      have h := Book.catchesLabelled_extend hd hW (hsub₀ hj) hJ (fun O hO ↦ ?_)
        (fun y hy k hk ↦ ?_) (hsub₀ hωω) hFc hTemp (runs_mem hd.W hd.l hbM) (starts_mem hk)
        (fun e he ↦ subset_of_mem_starts he) (hW ▸ spined_runs (N := M.carrier) (W := d.W))
        (hW ▸ hesc.catchesLabelled_runs hd hk hb) _ B.index_top G hG
      · rw [h1N, ← hW] at *
        exact h.catches hr.zero_label hr.zero_finite
      · rw [hdF, mem_finSubsetsIn_iff hω₀] at hO
        obtain ⟨hOω, hOf⟩ := hO
        obtain ⟨m, hm⟩ := (hOf.preimage (f := zfNat.{u})
          (fun _ _ _ _ h ↦ zfNat_injective h)).bddAbove
        refine ⟨zfNat (m + 1), zfNat_mem_omega _, fun i hi ↦ ?_⟩
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hOω hi)
        exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm hi))
      · rw [hdZ] at hy
        rw [hdF, mem_finSubsetsIn_iff hω₀]
        refine ⟨fun i hi ↦ isOrdinal_omega.isTransitive _ hk (ZFSet.mem_sdiff.mp hi).1, ?_⟩
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
        refine ((Finset.range m).finite_toSet.image zfNat.{u}).subset fun i hi ↦ ?_
        have hi := (ZFSet.mem_sdiff.mp hi).1
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi)
        exact ⟨i, by simpa using zfNat_mem_iff.mp hi, rfl⟩
  have hlf : ZFSet.IsFunc (aleph1In (M.extend _ hG).carrier)
      (cantorRealsIn (M.extend _ hG).carrier) d.l := by
    rw [h1N, ← hW]
    refine ⟨fun z hz ↦ ?_, hd.func.2⟩
    obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hd.func.1 hz)
    rw [hdL] at hy
    obtain ⟨hy, hyf⟩ := mem_cantorRealsIn.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨hMN hy, hyf⟩⟩
  have hKeeps : B.KeepsSteps (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) := by
    intro β hβ _ K hK
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    rcases hB β hβ K hK with ⟨c, hc, e, he, -, h⟩ | ⟨h, -⟩
    · refine h.imp (fun h ↦ ?_) fun h ↦ .inr (hW ▸ h.2)
      obtain ⟨J, hJ, V, hV, hJc, hL⟩ := h.1.exists_locallyCompatible (hd.mono hMK) hc he
        (hdF ▸ hFc₀.in_larger_model (hsub₀.trans hMK))
      exact ⟨J, hJ, V, hV, hJc, hW ▸ hL⟩
    · exact .inl h
  refine ⟨M.extend _ hG, hsub₀.trans hMN, hc,
    hKeeps.inseparableStepsIn hI (omega_injects_labelled hd.F (hdF ▸ empty_mem_finSubsetsIn hω₀))
      (gchIn_implies_chIn hGCH) hG, ⟨cantorRealsIn M₀.carrier, hMN (hsub₀ hX₀),
    fun h ↦ ?_, ?_⟩, hcov, hnon, hruns.boundingNumberEqAleph1In (hMN hd.l) hlf,
    hruns.splittingNumberEqAleph1In (hMN hd.l) hlf,
    fun hs ↦ hr.not_existsBinarySouslinTreeIn hs hFc hG, fun hs T hT hST ↦ ?_⟩
  · have hinj := (hasInjectionIn_aleph1_of_not_isCountableIn hX₀
      not_isCountableIn_cantorRealsIn).in_larger_model (hsub₀.trans hMN)
    rw [← h1₀, ← h1N] at hinj
    exact not_isCountableIn_aleph1In
      (hasInjectionIn_trans aleph1In_mem (hMN (hsub₀ hX₀)) omega_mem hinj h)
  · refine hr.isQSetIn hG hsub₀ hdZ hdF hX₀ (fun _ h ↦ h) ?_
    rw [h1₀]
    exact (hasInjectionIn_trans hX₀ (powersetIn_mem hω₀) aleph1In_mem
      hasInjectionIn_cantorRealsIn_powerset_omega hCH₀).in_larger_model hsub₀
  · refine fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
      (fun β hβ hg K hK ↦ ?_) B.index_top hG (hsub₀ hT) (hTree₀ T hT hST)
    rcases hB β hβ K hK with ⟨c, hc, e, he, -, h⟩ | ⟨-, c, hc, h, hC⟩
    · obtain ⟨hL, hC⟩ := h.resolve_right fun h ↦ hs h.1
      have hcf := hL.colour
      rw [hW] at hcf hC
      exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc hcf hC
    · exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc h.func fun n _ A hA hAn ↦
        hC {ξ | ξ ∈ A} ((mem_finSubsetsIn_iff h1).mp hA).2 n hAn

/-- The profile of a model with an uncountable `Q`-set in which `𝔟 = 𝔰 = ℵ₁` and
`cov(ℳ), non(ℳ) > ℵ₁`. -/
private theorem holds_smallBounding {N : CTM.{u}} {sh : Bool}
    (hc : ContinuumEqAleph2In N.carrier) (hQ : ExistsQSetIn N.carrier)
    (hcov : ¬ MeagreCoveringEqAleph1In N.carrier) (hn : ¬ MeagreUniformityEqAleph1In N.carrier)
    (hb : BoundingNumberEqAleph1In N.carrier) (hs : SplittingNumberEqAleph1In N.carrier)
    (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) :
    (withQSet true false true true true false false sh).Holds N.carrier :=
  (InvariantValues.of_large (iff_of_true rfl hs)
    (iff_of_false Bool.false_ne_true (not_not_intro hb)) (iff_of_true rfl hcov)
    (iff_of_true rfl hn) (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)).holds_withQSet hc hQ
      (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb) hT

/-- **A `Q`-set and a Souslin tree with `𝔟 = 𝔰 = ℵ₁` and inseparable steps.** In one model
`𝔰, 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and a Souslin tree, `𝔠 = ℵ₂`,
and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_qset_narrow_tree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet true false true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier := by
  obtain ⟨M₀, hGCH, T, hT, hST, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨N, hsub, hc, hI, hQ, hcov, hn, hb, hs, -, h⟩ := exists_narrow_model False M₀ hGCH
  exact ⟨N, holds_smallBounding hc hQ hcov hn hb hs (iff_of_false Bool.false_ne_true
    (not_not_intro ⟨T, hsub hT, h id T hT hST⟩)), hc, hI⟩

/-- **A `Q`-set without Souslin trees with `𝔟 = 𝔰 = ℵ₁` and inseparable steps.** In one model
`𝔰, 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and no Souslin trees,
`𝔠 = ℵ₂`, and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_qset_narrow_noTree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet true false true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier := by
  obtain ⟨M₀, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨N, -, hc, hI, hQ, hcov, hn, hb, hs, h, -⟩ := exists_narrow_model True M₀ hGCH
  exact ⟨N, holds_smallBounding hc hQ hcov hn hb hs (iff_of_true rfl (h trivial)), hc, hI⟩

assert_standard_axioms realised_qset_narrow_tree_inseparableSteps
assert_standard_axioms realised_qset_narrow_noTree_inseparableSteps

end TopologyByExample.Forcing
