/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Chain
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Lift
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Chain
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.ProfileFormula
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Split
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Ready
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.Boolean.ChainCondition
import TopologyByExample.Forcing.Capture.Iteration.Schedule.Continuum
import TopologyByExample.Forcing.Capture.Iteration.Schedule.Outcome
import TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# Constructing a good prediction book inside the symmetric preparation extension

Over a `PowerBase M` ground model and any generic `G` for `symPrep M.carrier κ hκ`
(`κ = ω₂^M`):

1. Splitting `G_prep` into `G_even` and `G_odd`, and running `CaptureModels.idle_runs`
   inside `M_even = M_tok[G_e]`, yields a `Built` prediction iteration `(C_even, f)` in
   `M_even`.
2. Since `M_prep = M_even[G_odd]` has the same countable sets as `M_even`, `B.iter` is an
   iteration in `M_prep` with the same poset.
3. Every extension of `M_prep` by this poset satisfies `HorProfile`: it has the same countable
   sets as the extension of `M_even`, for the whole iteration and for each earlier stage.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CapturePatterns CaptureHorizontal CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureJoint CaptureModels

variable {M N : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]

/-! ### Small helper lemmas -/

/-- The left factor of a ccc normalized product is ccc. -/
theorem hor_left_ccc {P Q : ForcingPoset V} (h : HasCCC V (CaptureJoint.product P Q)) :
    HasCCC V P := by
  have h1 := Q.one_mem
  refine h.of_relation (R := fun p z ↦ z = CaptureJoint.pack p Q.one)
    (by zfdef [CaptureJoint.pack_def (V := V), CaptureJoint.pack_internal (V := V)])
    (fun p hp ↦ ⟨_, CaptureJoint.mem_product.mpr ⟨hp, Q.one_mem_P⟩, rfl⟩) ?_
  rintro p - q - _ - _ - rfl rfl ⟨w, hw, h₁, h₂⟩
  obtain ⟨r, hr, _, -, rfl⟩ := CaptureJoint.mem_points.mp hw
  exact ⟨r, hr, (CaptureJoint.product_le.mp h₁).1, (CaptureJoint.product_le.mp h₂).1⟩

/-- Every token in `tokSetOf M.carrier κ G_tok` is a subset of `ω₁`. -/
theorem tokSetOf_subset_powerset {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (tokPoset M.carrier κ hκ) G) :
    tokSetOf M.carrier κ G ⊆
      powersetIn (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier) :=
  by
  let W := (M.extend _ hG).carrier
  let : TransitiveModel W := (M.extend _ hG).model
  have h1 : aleph1In W = aleph1In M.carrier :=
    countablyClosed_aleph1In_eq M _ (addOmega1Poset_isCountablyClosed hκ) hG
  have hbij := tokGraph_bij hG
  intro t ht
  rw [h1]
  obtain ⟨ξ, hξ, rfl⟩ := mem_tokSetOf.mp ht
  have htm : tokVal M.carrier G ξ ∈ W :=
    TransitiveModel.trans (M := W) (hbij.ran_eq ▸ ran_mem hbij.mem) ht
  exact (mem_powersetIn (M := W) (subset_genericExtension _ hG.one_mem aleph1In_mem)).mpr
    ⟨htm, fun γ hγ ↦ (mem_tokVal.mp hγ).1⟩

/-- If the poset of `B : C.Built` has the countable chain condition in a larger model `N` with the
same countable sets, then the bounding number of its extension of `N` is not `ℵ₁`. -/
theorem not_bounding_of_built_lift {M N : CTM.{u}} (hMN : FixedCounts M.carrier N.carrier)
    {C : Plan M.carrier false} {R : Requirement.{u}} {Z d f : ZFSet.{u}}
    (B : C.Built R Z d f C.κ) (hκ : C.κ = aleph2In N.carrier)
    (hc : HasCCC N.carrier (B.iter.lift hMN).poset)
    {H : Set ZFSet.{u}} (hH : IsGeneric (B.iter.lift hMN).poset H) :
    ¬ BoundingNumberEqAleph1In (N.extend _ hH).carrier := by
  have hHM := B.iter.generic_of_lift hH
  rintro ⟨A, hA, ha, hsub, hu⟩
  have hs : ∀ x ∈ A, x ⊆ natPairs :=
    fun _ h ↦ (mem_omegaFunsIn.mp (hsub h)).2.1
  obtain ⟨j, hj, hh⟩ := (B.iter.lift hMN).appears_family hκ hc hH natPairs_mem
    (smallIn_of_isCountableIn natPairs_mem isCountableIn_natPairs) hA hs ha
  obtain ⟨g, hg, hd⟩ := B.dominates hHM hj
  obtain ⟨x, hx, hn⟩ := hu g ((B.iter.lift_fixed hc hH hHM).omegaFuns ▸ hg)
  refine hn (hd x ?_)
  rw [← (B.iter.before_fixed hc hH hHM hj).omegaFuns]
  exact mem_omegaFunsIn.mpr ⟨hh x hx, (mem_omegaFunsIn.mp (hsub hx)).2⟩

/-- If the poset of `B : C.Built` has the countable chain condition in a larger model `N` with the
same countable sets, then the splitting number of its extension of `N` is not `ℵ₁`. -/
theorem not_splitting_of_built_lift {M N : CTM.{u}} (hMN : FixedCounts M.carrier N.carrier)
    {C : Plan M.carrier false} {L : CaptureFormula.Auxiliary.{u}} {Z d f : ZFSet.{u}}
    (B : C.Built (jobs L) Z d f C.κ) (hκ : C.κ = aleph2In N.carrier)
    (hc : HasCCC N.carrier (B.iter.lift hMN).poset)
    {H : Set ZFSet.{u}} (hH : IsGeneric (B.iter.lift hMN).poset H) :
    ¬ SplittingNumberEqAleph1In (N.extend _ hH).carrier := by
  have hHM := B.iter.generic_of_lift hH
  rintro ⟨A, hA, hs, ha, hu⟩
  obtain ⟨j, hj, hh⟩ := (B.iter.lift hMN).appears_family hκ hc hH omega_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) hA (fun _ h ↦ (hs _ h).1) ha
  obtain ⟨Y, hy, hi, hn⟩ := B.unsplit hHM hj
  obtain ⟨x, hx, h⟩ := hu Y ((mem_powersetIn omega_mem).mpr
    ⟨(B.iter.lift_fixed hc hH hHM).sub hy, hi.1⟩) hi
  have hr := (mem_powersetIn omega_mem).mpr ⟨hh _ hx, (hs _ hx).1⟩
  rw [(B.iter.before_fixed hc hH hHM hj).reals] at hr
  exact hn x ((mem_powersetIn omega_mem).mp hr).1 h

/-! ### Building a `ChainData` and a good book over any `symPrep` generic -/

/-- Build a `ChainData` in `M_prep = M_tok[G_prep]` from a `symPrep` generic and any valid
book `f` for the even plan. -/
def chainDataOfBook {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hκ_lim : IsLimitOrdinal κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (symPrep M.carrier κ hκ) G)
    (hGt : IsGeneric (tokPoset M.carrier κ hκ)
      ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G))
    (hGp : IsGeneric (prep (V := (M.extend _ hGt).carrier)
        (subset_genericExtension _ hGt.one_mem hκ) false)
      ((prodInl (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G))
    (hcarrier : ((M.extend _ hGt).extend _ hGp).carrier = (M.extend _ hG).carrier)
    (hS_ccc : HasCCC ((M.extend _ hGt).extend _ hGp).carrier
      ((generic_system hGp).poset
        (subset_genericExtension _ hGp.one_mem (subset_genericExtension _ hGt.one_mem hκ))))
    (C : Plan (M.extend _ hG).carrier false)
    (hC_len : C.κ = κ)
    (hC_B : C.B = Bij.relabelSet (Bij.inv (evenBijGraph κ))
      (restrictFamily (anchors hGp) (evenSet κ)))
    {f : ZFSet.{u}} (I : C.Iter f κ) : ChainData (M.extend _ hG) := by
  have hsub_t : M.carrier ⊆ (M.extend _ hGt).carrier := subset_genericExtension _ hGt.one_mem
  have hsub_p : (M.extend _ hGt).carrier ⊆ ((M.extend _ hGt).extend _ hGp).carrier :=
    subset_genericExtension _ hGp.one_mem
  have hκ_p : κ ∈ (M.extend _ hG).carrier := hcarrier ▸ hsub_p (hsub_t hκ)
  have hB_p : anchors hGp ∈ (M.extend _ hG).carrier := hcarrier ▸ (generic_system hGp).mem
  have key : ∀ N : CTM.{u}, (M.extend _ hGt).extend _ hGp = N → ∀ h : κ ∈ N.carrier,
      ∃ hS : System N.carrier κ (anchors hGp) false, HasCCC N.carrier (hS.poset h) := by
    rintro _ rfl _
    exact ⟨generic_system hGp, hS_ccc⟩
  have hS := key _ (CTM.eq_of_carrier_eq hcarrier) hκ_p
  have htok_bij : Bij (M.extend _ hG).carrier κ
      (tokSetOf M.carrier κ ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G))
      (tokGraph M.carrier κ ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G)) :=
    bij_lift (hcarrier ▸ hsub_p) (tokGraph_bij hGt)
  exact ⟨κ, hκ_p, hκ_lim, anchors hGp, hS.1, hS.2, C, hC_len, hC_B, f, I,
    tokSetOf M.carrier κ ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G),
    tokGraph M.carrier κ ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G),
    htok_bij⟩

/-- The extension of `M_p` by the poset of `B : C.Built` has the profile `HorProfile` if the poset
has the countable chain condition in `M_p`, and `M_p` has the same countable sets and the same
`ω₂` and `ω₃` as `M_e`. -/
private theorem horProfile_of_built_lift {M_e M_p : CTM.{u}}
    (hMN : FixedCounts M_e.carrier M_p.carrier)
    {C : Plan M_e.carrier false} {L : CaptureFormula.Auxiliary.{u}}
    {Z d_cal f : ZFSet.{u}}
    (B : C.Built (jobs L) Z d_cal f C.κ)
    (hC_ch : CHIn M_e.carrier) (hC_len : C.κ = aleph2In M_e.carrier)
    (hC_ccc : HasCCC M_e.carrier (C.sys.poset C.sys.coords))
    (hloc : ∀ H, ∀ hH : IsGeneric B.iter.poset H,
      CreatureQSet.LocalizesIn (CreatureQSet.widths M_e.carrier) (CreatureQSet.Bound M_e.carrier)
        M_e.carrier (M_e.extend _ hH).carrier)
    (hnb : ∀ H, ∀ hH : IsGeneric B.iter.poset H, ¬ BorelIn (M_e.extend _ hH).carrier)
    (h3 : HasInjectionIn M_e.carrier (alephNatIn M_e.carrier 3)
      (powersetIn M_e.carrier (aleph1In M_e.carrier)))
    (h2_eq : aleph2In M_p.carrier = aleph2In M_e.carrier)
    (h3_eq : alephNatIn M_p.carrier 3 = alephNatIn M_e.carrier 3)
    (hc : HasCCC M_p.carrier (B.iter.lift hMN).poset)
    {H : Set ZFSet.{u}} (hH : IsGeneric (B.iter.lift hMN).poset H) :
    HorProfile (M_p.extend _ hH).carrier := by
  have hH' := B.iter.generic_of_lift hH
  have hc' := B.iter.ccc hC_ccc
  have hlen := hC_len.trans h2_eq.symm
  have hprof : HorProfile (M_e.extend _ hH').carrier := by
    refine ⟨hnb H hH', B.iter.covering hC_ch hC_ccc hH' (hloc H hH'),
      B.not_bounding hC_len hC_ccc hH', B.not_splitting hC_len hC_ccc hH',
      B.continuum hC_len hC_ch hC_ccc hH', ?_,
      (hloc H hH').oneBoundLocalizationIn (subset_genericExtension _ hH'.one_mem) hC_ch
        (ccc_aleph1In_eq M_e _ hc' hH')⟩
    rw [ccc_alephNatIn_eq M_e _ hc' hH' 3, ccc_aleph1In_eq M_e _ hc' hH']
    exact injection_powersetIn_up h3 (subset_genericExtension _ hH'.one_mem) (alephNatIn_mem 3)
      aleph1In_mem
  refine horProfile_of_fixedCounts (B.iter.lift_fixed hc hH hH') hprof ?_ ?_
    (not_bounding_of_built_lift hMN B hlen hc hH) (not_splitting_of_built_lift hMN B hlen hc hH)
  · rw [ccc_aleph2In_eq M_p _ hc hH, ccc_aleph2In_eq M_e _ hc' hH', h2_eq]
  · rw [ccc_alephNatIn_eq M_p _ hc hH 3, ccc_alephNatIn_eq M_e _ hc' hH' 3, h3_eq]

/-- Given a `PowerBase M` ground model and any `symPrep` generic `G`, there exists a
`ChainData` in `M[G]` (using the canonical token and anchor data from `G`) whose real
iteration forces `HorProfile` in every generic extension. -/
theorem exists_good_book_for_generic (hP : PowerBase M)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fullPrep M) G) :
    let κ := aleph2In M.carrier
    let hκ : κ ∈ M.carrier := aleph2In_mem
    let G_prep := (prodInl (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G
    let G_tok := (prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G
    ∃ (hGt : IsGeneric (tokPoset M.carrier κ hκ) G_tok)
      (hGp : IsGeneric (prep (V := (M.extend _ hGt).carrier)
        (subset_genericExtension _ hGt.one_mem hκ) false) G_prep),
      ∃ (d : ChainData (M.extend _ hG)),
        d.κ = κ ∧
        d.B = anchors hGp ∧
        d.tokSet = tokSetOf M.carrier κ G_tok ∧
        d.tok = tokGraph M.carrier κ G_tok ∧
        d.tokSet ⊆ powersetIn (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier) ∧
        ∀ H_real, ∀ hHr : IsGeneric (d.realIter (ZFSet.mem_insert d.κ d.κ)).poset H_real,
          HorProfile ((M.extend _ hG).extend _ hHr).carrier := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have hκ_lim : IsLimitOrdinal κ := isLimitOrdinal_aleph2In
  obtain ⟨hGt, hGp, hcarrier, hd_t, hS_ccc⟩ := factor_symPrep_tok_first hP hG
  let G_prep := (prodInl (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G
  let G_tok := (prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G
  let M_tok := M.extend (tokPoset M.carrier κ hκ) hGt
  let : TransitiveModel M_tok.carrier := M_tok.model
  have hsub_t : M.carrier ⊆ M_tok.carrier := subset_genericExtension _ hGt.one_mem
  let M_prep := M_tok.extend (prep (hsub_t hκ) false) hGp
  let : TransitiveModel M_prep.carrier := M_prep.model
  have hsub_p : M_tok.carrier ⊆ M_prep.carrier := subset_genericExtension _ hGp.one_mem
  -- Step 1: Split `G_prep` into `G_even` and `G_odd` over `M_tok`.
  have hev_t : evenSet κ ∈ M_tok.carrier := evenSet_mem (hsub_t hκ)
  have hod_t : oddSet κ ∈ M_tok.carrier := oddSet_mem (hsub_t hκ)
  obtain ⟨hg_ev, hg_od, hsplit_eq⟩ := split_prep_generic (h₀ := hev_t) (h₁ := hod_t)
    (evenSet_disjoint_oddSet hκ_lim.1) (evenSet_union_oddSet hκ_lim) hGp
  -- Step 2: Transport `G_even` back to `prep κ` via `inv (evenBijGraph κ)`.
  have heBij := (evenBij (hsub_t hκ) hκ_lim.1).symm
  obtain ⟨hG_e, hMe_eq⟩ := relabel_prep_generic heBij hg_ev
  let M_even := M_tok.extend (prep (hsub_t hκ) false) hG_e
  let : TransitiveModel M_even.carrier := M_even.model
  have hsub_e : M_tok.carrier ⊆ M_even.carrier := subset_genericExtension _ hG_e.one_mem
  -- Step 3: `FixedCounts M_even M_prep`.
  have hno_ev : FixedCounts M_tok.carrier M_even.carrier :=
    prep_fixed hG_e
  have hprep_od_eq : prep (hsub_e (oddSet_mem (hsub_t hκ))) false =
      (prep hod_t false).lift (N := M_even.carrier) hsub_e :=
    prep_eq_of_noNew hod_t hsub_e hno_ev.old
  have hg_od' : IsGeneric (prep (hsub_e hod_t) false)
      (G_prep ∩ (prep hod_t false).P) := by
    rw [hprep_od_eq]
    refine ⟨⟨hg_od.subset, hg_od.one_mem, hg_od.upward, hg_od.directed⟩,
      fun D hDm hDd ↦ hg_od.meets_dense D (hMe_eq ▸ hDm) hDd⟩
  have hMN_p : FixedCounts M_even.carrier M_prep.carrier := by
    have h1 := prep_fixed hg_od'
    have hce : (M_even.extend _ hg_od').carrier = M_prep.carrier := by
      rw [← hsplit_eq]
      have hPe : (prep (hsub_e hod_t) false).P =
          ((prep hod_t false).lift (N := (M_tok.extend _ hg_ev).carrier)
            (subset_genericExtension _ hg_ev.one_mem)).P := by
        rw [hprep_od_eq]; rfl
      change genericExtension M_even.carrier (prep (hsub_e hod_t) false).P _ =
        genericExtension (M_tok.extend _ hg_ev).carrier _ _
      rw [hPe, hMe_eq]
    exact hce ▸ h1
  have hMN : FixedCounts M_even.carrier (M.extend _ hG).carrier := hcarrier ▸ hMN_p
  -- Step 4: Build `B` in `M_even` via `CaptureModels.idle_runs`.
  have hlen_t : κ = aleph2In M_tok.carrier :=
    (aleph2CC_and_countablyClosed_preserves_alephNat M _ (addOmega1Poset_isCountablyClosed hκ)
      (addOmega1Poset_aleph2_cc_of_ch hP.ch hκ) hGt 2).symm
  have hG_e' : IsGeneric (prep (aleph2In_mem (M := M_tok.carrier)) false)
      (Bij.relabelSet (Bij.inv (evenBijGraph κ)) '' (G_prep ∩ (prep hev_t false).P)) := by
    have hPeq : prep (aleph2In_mem (M := M_tok.carrier)) false = prep (hsub_t hκ) false := by
      congr 1; exact hlen_t.symm
    exact hPeq ▸ hG_e
  obtain ⟨X, hX⟩ := exists_setup hd_t
  let s_plan : CaptureIteration.Plan.Source.{u} :=
    ⟨M_tok, X, hX, diamondIn_implies_existsBinarySouslinTreeIn hd_t,
      Bij.relabelSet (Bij.inv (evenBijGraph κ)) '' (G_prep ∩ (prep hev_t false).P), hG_e'⟩
  have hMe_eq' : s_plan.middle.carrier = M_even.carrier := by
    have hPe : (prep (aleph2In_mem (M := M_tok.carrier)) false).P = (prep (hsub_t hκ) false).P := by
      congr 2; exact hlen_t.symm
    change genericExtension M_tok.carrier (prep (aleph2In_mem (M := M_tok.carrier)) false).P _ =
      genericExtension M_tok.carrier (prep (hsub_t hκ) false).P _
    rw [hPe]
  have hmid : s_plan.middle = M_even := CTM.eq_of_carrier_eq hMe_eq'
  have hMN_s : FixedCounts s_plan.middle.carrier (M.extend _ hG).carrier := by
    rwa [hmid]
  have hlen_e : κ = aleph2In M_even.carrier :=
    hlen_t.trans (aleph2CC_and_countablyClosed_preserves_alephNat M_tok _ (prep_closed (hsub_t hκ))
      (prep_cc hX.ch (hsub_t hκ)) hG_e 2).symm
  have hlen_p : κ = aleph2In (M.extend _ hG).carrier :=
    (aleph2CC_and_countablyClosed_preserves_alephNat M _ (symPrep_closed hκ)
      (symPrep_cc hP.ch hκ) hG 2).symm
  have h3_t : alephNatIn M_tok.carrier 3 = alephNatIn M.carrier 3 :=
    aleph2CC_and_countablyClosed_preserves_alephNat M _ (addOmega1Poset_isCountablyClosed hκ)
      (addOmega1Poset_aleph2_cc_of_ch hP.ch hκ) hGt 3
  have h3_e : alephNatIn M_even.carrier 3 = alephNatIn M.carrier 3 :=
    (aleph2CC_and_countablyClosed_preserves_alephNat M_tok _ (prep_closed (hsub_t hκ))
      (prep_cc hX.ch (hsub_t hκ)) hG_e 3).trans h3_t
  have h3_p : alephNatIn (M.extend _ hG).carrier 3 = alephNatIn M.carrier 3 :=
    aleph2CC_and_countablyClosed_preserves_alephNat M _ (symPrep_closed hκ)
      (symPrep_cc hP.ch hκ) hG 3
  have h1_e : aleph1In M_even.carrier = aleph1In M.carrier :=
    (countablyClosed_aleph1In_eq M_tok _ (prep_closed (hsub_t hκ)) hG_e).trans
      (countablyClosed_aleph1In_eq M _ (addOmega1Poset_isCountablyClosed hκ) hGt)
  have h1_p : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    countablyClosed_aleph1In_eq M _ (symPrep_closed hκ) hG
  have h3inj_e : HasInjectionIn s_plan.middle.carrier (alephNatIn s_plan.middle.carrier 3)
      (powersetIn s_plan.middle.carrier (aleph1In s_plan.middle.carrier)) := by
    rw [hmid, h3_e, h1_e]
    exact injection_powersetIn_up hP.aleph3_inj (hsub_t.trans hsub_e) (alephNatIn_mem 3)
      aleph1In_mem
  -- Run `idle_runs` to get `f` and `B` inside `s_plan.middle`.
  obtain ⟨S_cf, hb_cf, ⟨D_cf⟩⟩ := s_plan.data
  obtain ⟨d_cal, K_cal⟩ := s_plan.base.speed_schedule s_plan.length s_plan.prepared.ch
  obtain ⟨f, B, -, -, -⟩ := s_plan.build D_cf (empty_mem _) K_cal
    (CaptureModels.idle_runs s_plan S_cf hb_cf D_cf d_cal K_cal)
  have hrun := CaptureModels.idle_runs s_plan S_cf hb_cf D_cf d_cal K_cal
  -- Step 5: Lift `s_plan.base` and `B.iter` to `M[G]` and construct `d`.
  have hC_len : (s_plan.base.lift hMN_s).κ = κ := hlen_t.symm
  have hC_B : (s_plan.base.lift hMN_s).B =
      Bij.relabelSet (Bij.inv (evenBijGraph κ)) (restrictFamily (anchors hGp) (evenSet κ)) := by
    have ha_eq : anchors hG_e' = anchors hG_e := by
      have hPe : prep (aleph2In_mem (M := M_tok.carrier)) false = prep (hsub_t hκ) false := by
        congr 1
      ext t; change t ∈ (genericSet _ _).sUnion ↔ t ∈ (genericSet _ _).sUnion
      simp only [genericSet, hPe, G_prep, κ]
    change anchors hG_e' = _
    rw [ha_eq, anchors_relabel_prep heBij hg_ev hG_e]
    have hproj : anchors hg_ev = restrictFamily (anchors hGp) (evenSet κ) := by
      have hev_sub : evenSet κ ⊆ κ := fun _ hx ↦ by
        obtain ⟨α, hα, rfl⟩ := mem_evenSet.mp hx
        exact evenIdx_mem_limit hκ_lim hα
      have hpr := anchors_sub_prep (hE := hev_t) hev_sub hGp
      have hGe : prep_project hev_t G_prep false = G_prep ∩ (prep hev_t false).P :=
        prep_project_eq_inter (hE := hev_t) hev_sub hGp
      have h_eq : anchors hg_ev = anchors (prep_project_generic hGp hev_t hev_sub) := by
        ext t; simp only [anchors, genericSet, hGe, G_prep, κ]
      exact h_eq.trans hpr
    rw [hproj]
  let C_G := s_plan.base.lift hMN_s
  let I_G : C_G.Iter f κ := by
    have hi := B.iter.lift hMN_s
    change C_G.Iter f (aleph2In M_tok.carrier) at hi
    rwa [← hlen_t] at hi
  let d := chainDataOfBook hκ hκ_lim hG hGt hGp hcarrier hS_ccc C_G hC_len hC_B I_G
  have hκδ : d.κ ∈ d.δ := ZFSet.mem_insert d.κ d.κ
  have hd : (d.realIter hκδ).poset = (B.iter.lift hMN_s).poset := by congr 1
  have hI_ccc : HasCCC (M.extend _ hG).carrier (B.iter.lift hMN_s).poset :=
    hd ▸ hor_left_ccc (d.hor_ccc hκδ)
  have htok_sub : d.tokSet ⊆ powersetIn (M.extend _ hG).carrier
      (aleph1In (M.extend _ hG).carrier) := by
    intro t ht
    have h1 := tokSetOf_subset_powerset hκ hGt ht
    obtain ⟨htm, hts⟩ := (mem_powersetIn aleph1In_mem).mp h1
    rw [h1_p, ← countablyClosed_aleph1In_eq M _ (addOmega1Poset_isCountablyClosed hκ) hGt]
    exact (mem_powersetIn (hcarrier ▸ hsub_p aleph1In_mem)).mpr ⟨hcarrier ▸ hsub_p htm, hts⟩
  refine ⟨hGt, hGp, d, rfl, rfl, rfl, rfl, htok_sub, fun H_real hHr ↦ ?_⟩
  have key : ∀ P, P = (B.iter.lift hMN_s).poset → ∀ hH : IsGeneric P H_real,
      HorProfile ((M.extend _ hG).extend P hH).carrier := by
    rintro _ rfl hH
    exact horProfile_of_built_lift hMN_s B s_plan.prepared.ch s_plan.length s_plan.ccc
      (fun H hH ↦ hrun.localizes f B H hH)
      (fun H hH ↦ B.not_borel D_cf (fun _ h ↦ h) rfl s_plan.length s_plan.ccc hH K_cal
        (fun _ h ↦ h))
      h3inj_e (by rw [← hlen_p, hmid, ← hlen_e]) (by rw [h3_p, hmid, h3_e]) hI_ccc hH
  exact key _ hd hHr

end TopologyByExample.Forcing.CaptureSymmetry
