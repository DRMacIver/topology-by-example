/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.ProfileFormula
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Early
import TopologyByExample.Forcing.Capture.Iteration.Schedule.Numbers
import TopologyByExample.Forcing.Capture.Iteration.Schedule.Outcome
import TopologyByExample.Forcing.Capture.Iteration.Schedule.Continuum
import TopologyByExample.Forcing.Capture.Frame.Start.Prepared
import TopologyByExample.Forcing.Examples.KappaCCPreservation
import TopologyByExample.Forcing.Constructible.Axioms

/-!
# Constructing a good prediction book inside the symmetric preparation extension

Over a `PowerBase M` ground model and any generic `G` for `symPrep M.carrier κ hκ`
(`κ = ω₂^M`):

1. Splitting `G_prep` into `G_even` and `G_odd`, and running `CaptureModels.idle_runs`
   inside `M_even = M_tok[G_e]`, yields a `Built` prediction iteration `(C_even, f)` in
   `M_even`.
2. Since `M_prep = M_even[G_odd]` satisfies `FixedCounts M_even M_prep`, `B.iter` lifts
   literally to `M_prep` with the exact same forcing poset `I.poset`.
3. Every `I.poset`-generic extension `M_prep[H_real]` satisfies `HorProfile`
   (using `reals_eq_of_nice_name` at both `κ` and each earlier stage `j < κ`).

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
  intro A hA hanti
  let B := ZFSet.sep (fun z ↦ ∃ p ∈ A, z = CaptureJoint.pack p Q.one)
    (CaptureJoint.product P Q).P
  have hBm : B ∈ V := sep_mem_of_definable (by
    have h1 := Q.one_mem
    have hAQ : Definable1 V fun z ↦ ∃ p ∈ A, z = CaptureJoint.pack p Q.one := by
      have hp : Definable3 V (fun z p q ↦ z = CaptureJoint.pack p q) :=
        CaptureJoint.pack_def (V := V)
      have h2 : Definable2 V (fun z p ↦ ∃ q ∈ V, q = Q.one ∧ z = CaptureJoint.pack p q) := by
        zfdef [hp]
      have h3 : Definable1 V (fun z ↦ ∃ p ∈ A,
          ∃ q ∈ V, q = Q.one ∧ z = CaptureJoint.pack p q) := by
        zfdef [h2]
      exact h3.of_iff fun _ _ ↦ by
        constructor
        · rintro ⟨p, hp, _, _, rfl, hz⟩; exact ⟨p, hp, hz⟩
        · rintro ⟨p, hp, hz⟩; exact ⟨p, hp, Q.one, h1, rfl, hz⟩
    exact hAQ) (CaptureJoint.product P Q).P_mem
  have hBanti : (CaptureJoint.product P Q).IsAntichain B := by
    refine ⟨ZFSet.sep_subset, fun x hx y hy hne hc ↦ ?_⟩
    obtain ⟨_, p₁, hp₁, rfl⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨_, p₂, hp₂, rfl⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨w, hw, h₁, h₂⟩ := hc
    obtain ⟨p, hp, q, hq, rfl⟩ := CaptureJoint.mem_points.mp hw
    have hp_ne : p₁ ≠ p₂ := fun he ↦ hne (he ▸ rfl)
    exact hanti.2 p₁ hp₁ p₂ hp₂ hp_ne
      ⟨p, hp, (CaptureJoint.product_le.mp h₁).1, (CaptureJoint.product_le.mp h₂).1⟩
  have hBcnt := h B hBm hBanti
  let g := ZFSet.pairSep (fun p z ↦ z = CaptureJoint.pack p Q.one) A B
  have hgm : g ∈ V := pairSep_mem (by
    have h1 := Q.one_mem
    zfdef [CaptureJoint.pack_def (V := V), CaptureJoint.pack_internal (V := V)]) hA hBm
  refine isCountableIn_of_hasInjectionIn hA hBm ⟨g, hgm, ?_⟩ hBcnt
  refine ⟨⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩, fun p₁ hp₁ p₂ hp₂ z _ h₁ h₂ ↦ ?_⟩
  · have hm : CaptureJoint.pack p Q.one ∈ B := ZFSet.mem_sep.mpr
      ⟨CaptureJoint.mem_product.mpr ⟨hanti.1 hp, Q.one_mem_P⟩, p, hp, rfl⟩
    exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨hp, hm, rfl⟩,
      fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2⟩
  · have he := (Filling.pair_mem_pairSep.mp h₁).2.2.symm.trans
      (Filling.pair_mem_pairSep.mp h₂).2.2
    exact (CaptureJoint.pack_eq.mp he).1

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

/-- Helper: `Before` over `M` and over `N` share the same `omegaFunsIn` and
`powersetIn ω` when `I.stage j hj` is ccc in `N`. -/
private theorem before_reals_eq {M N : CTM.{u}} (hMN : FixedCounts M.carrier N.carrier)
    {C : Plan M.carrier false} {f i j : ZFSet.{u}} (I : C.Iter f i) (hj : j ∈ i)
    (hc : HasCCC N.carrier (iter_lift_fixedCounts hMN I).poset)
    {H : Set ZFSet.{u}} (hH : IsGeneric (iter_lift_fixedCounts hMN I).poset H)
    (hHM : IsGeneric I.poset H) :
    omegaFunsIn (Iter.before (iter_lift_fixedCounts hMN I) hH hj).carrier =
      omegaFunsIn (Iter.before I hHM hj).carrier ∧
    powersetIn (Iter.before (iter_lift_fixedCounts hMN I) hH hj).carrier ZFSet.omega =
      powersetIn (Iter.before I hHM hj).carrier ZFSet.omega := by
  let I_N := iter_lift_fixedCounts hMN I
  let J := I.stage j hj
  let J_N := I_N.stage j hj
  have hsub_ji : j ⊆ i := I.ord.isTransitive j hj
  have hJ_poset : J_N.poset = J.poset.lift hMN.sub := iter_poset_lift_fixedCounts hMN J
  have hcut := CaptureJoint.real_cut J_N I_N hsub_ji
  have hJ_ccc : HasCCC N.carrier (J.poset.lift hMN.sub) := by
    rw [← hJ_poset]
    exact fun A hA hanti ↦ hc A hA ⟨fun p hp ↦ hcut.sub (hanti.1 hp),
      fun p hp q hq hne hc' ↦ hanti.2 p hp q hq hne
        (hcut.reflect (hanti.1 hp) (hanti.1 hq) hc')⟩
  have hH_J := I_N.project_generic J_N hsub_ji hH
  have hH_J' : IsGeneric (J.poset.lift hMN.sub) ((plan_lift_fixedCounts hMN C).project j H) := by
    rwa [← hJ_poset]
  have hre := reals_eq_of_nice_name hMN J.poset hJ_ccc hH_J'
  have h1 : (I_N.before hH hj).carrier = (N.extend (J.poset.lift hMN.sub) hH_J').carrier := by
    have hP : J_N.poset.P = (J.poset.lift hMN.sub).P := by rw [hJ_poset]
    change genericExtension N.carrier J_N.poset.P _ = genericExtension N.carrier _ _
    rw [hP]
  have h2 : (I.before hHM hj).carrier =
      (M.extend J.poset (CaptureMixed.generic_down hMN.sub hH_J')).carrier := by
    have hGeq : (plan_lift_fixedCounts hMN C).project j H = C.project j H := by
      ext p; change p ∈ (plan_lift_fixedCounts hMN C).pool j ∧ p ∈ H ↔ p ∈ C.pool j ∧ p ∈ H
      rw [plan_pool_eq_fixedCounts hMN C j]
    change genericExtension M.carrier J.poset.P (C.project j H) =
      genericExtension M.carrier J.poset.P ((plan_lift_fixedCounts hMN C).project j H)
    rw [hGeq]
  have h_om : ∀ {U W : Set ZFSet.{u}} [hU : TransitiveModel U] [hW : TransitiveModel W],
      U = W → @omegaFunsIn U hU = @omegaFunsIn W hW := by
    intro U W hU hW h; subst h; cases Subsingleton.elim hU hW; rfl
  have h_pw : ∀ {U W : Set ZFSet.{u}} [hU : TransitiveModel U] [hW : TransitiveModel W],
      U = W → @powersetIn U hU ZFSet.omega = @powersetIn W hW ZFSet.omega := by
    intro U W hU hW h; subst h; cases Subsingleton.elim hU hW; rfl
  exact ⟨(h_om h1).trans (hre.2.1.trans (h_om h2.symm)),
    (h_pw h1).trans (hre.1.trans (h_pw h2.symm))⟩

/-- Helper: `¬ BoundingNumberEqAleph1In` transfers from `B : C.Built` in `M` to `N[H]`
when `FixedCounts M N` and `I_N.poset` is ccc in `N`. -/
theorem not_bounding_of_built_lift {M N : CTM.{u}} (hMN : FixedCounts M.carrier N.carrier)
    {C : Plan M.carrier false} {R : Requirement.{u}} {Z d f : ZFSet.{u}}
    (B : C.Built R Z d f C.κ) (hκ : C.κ = aleph2In N.carrier)
    (hc : HasCCC N.carrier (iter_lift_fixedCounts hMN B.iter).poset)
    {H : Set ZFSet.{u}} (hH : IsGeneric (iter_lift_fixedCounts hMN B.iter).poset H) :
    ¬ BoundingNumberEqAleph1In (N.extend _ hH).carrier := by
  let I_N := iter_lift_fixedCounts hMN B.iter
  have hHM : IsGeneric B.iter.poset H :=
    CaptureMixed.generic_down hMN.sub (show IsGeneric (B.iter.poset.lift hMN.sub) H from by
      rwa [← iter_poset_lift_fixedCounts hMN B.iter])
  rintro ⟨A, hA, ha, hsub, hu⟩
  have hs : ∀ x ∈ A, x ⊆ CaptureIteration.Plan.speeds :=
    fun _ h ↦ (mem_omegaFunsIn.mp (hsub h)).2.1
  obtain ⟨j, hj, hh⟩ := I_N.appears_family hκ hc hH speeds_mem
    (small_countable speeds_mem speeds_countable) hA hs ha
  obtain ⟨g, hg, hd⟩ := B.dominates hHM hj
  have hsub_ext : (M.extend _ hHM).carrier ⊆ (N.extend _ hH).carrier := fun x hx ↦ by
    obtain ⟨τ, hτM, hτN, rfl⟩ := hx
    exact ⟨τ, hMN.sub hτM, by
      change IsName (I_N.poset).P τ
      rwa [iter_poset_lift_fixedCounts hMN B.iter], rfl⟩
  have hg_N : g ∈ omegaFunsIn (N.extend _ hH).carrier :=
    mem_omegaFunsIn.mpr ⟨hsub_ext (mem_omegaFunsIn.mp hg).1, (mem_omegaFunsIn.mp hg).2⟩
  obtain ⟨x, hx, hn⟩ := hu _ hg_N
  obtain ⟨hω_eq, -⟩ := before_reals_eq hMN B.iter hj hc hH hHM
  have hx_M : x ∈ omegaFunsIn (B.iter.before hHM hj).carrier := by
    rw [← hω_eq]
    exact mem_omegaFunsIn.mpr ⟨hh x hx, (mem_omegaFunsIn.mp (hsub hx)).2⟩
  exact hn (hd x hx_M)

/-- Helper: `¬ SplittingNumberEqAleph1In` transfers from `B : C.Built` in `M` to `N[H]`
when `FixedCounts M N` and `I_N.poset` is ccc in `N`. -/
theorem not_splitting_of_built_lift {M N : CTM.{u}} (hMN : FixedCounts M.carrier N.carrier)
    {C : Plan M.carrier false} {L : CaptureFormula.Auxiliary.{u}} {Z d f : ZFSet.{u}}
    (B : C.Built (jobs L) Z d f C.κ) (hκ : C.κ = aleph2In N.carrier)
    (hc : HasCCC N.carrier (iter_lift_fixedCounts hMN B.iter).poset)
    {H : Set ZFSet.{u}} (hH : IsGeneric (iter_lift_fixedCounts hMN B.iter).poset H) :
    ¬ SplittingNumberEqAleph1In (N.extend _ hH).carrier := by
  let I_N := iter_lift_fixedCounts hMN B.iter
  have hHM : IsGeneric B.iter.poset H :=
    CaptureMixed.generic_down hMN.sub (show IsGeneric (B.iter.poset.lift hMN.sub) H from by
      rwa [← iter_poset_lift_fixedCounts hMN B.iter])
  rintro ⟨A, hA, hs, ha, hu⟩
  obtain ⟨j, hj, hh⟩ := I_N.appears_family hκ hc hH omega_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) hA (fun _ h ↦ (hs _ h).1) ha
  obtain ⟨Y, hy, hi, hn⟩ := B.unsplit hHM hj
  have hsub_ext : (M.extend _ hHM).carrier ⊆ (N.extend _ hH).carrier := fun x hx ↦ by
    obtain ⟨τ, hτM, hτN, rfl⟩ := hx
    exact ⟨τ, hMN.sub hτM, by
      change IsName (I_N.poset).P τ
      rwa [iter_poset_lift_fixedCounts hMN B.iter], rfl⟩
  obtain ⟨x, hx, h⟩ := hu Y ((mem_powersetIn omega_mem).mpr ⟨hsub_ext hy, hi.1⟩) hi
  obtain ⟨-, hP_eq⟩ := before_reals_eq hMN B.iter hj hc hH hHM
  have hx_M : x ∈ (B.iter.before hHM hj).carrier := by
    have hxP : x ∈ powersetIn (I_N.before hH hj).carrier ZFSet.omega :=
      (mem_powersetIn omega_mem).mpr ⟨hh _ hx, (hs _ hx).1⟩
    rw [hP_eq] at hxP
    exact ((mem_powersetIn omega_mem).mp hxP).1
  exact hn x hx_M h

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
  let htr_p : TransitiveModel ((M.extend _ hGt).extend _ hGp).carrier :=
    ((M.extend _ hGt).extend _ hGp).model
  have hsub_t : M.carrier ⊆ (M.extend _ hGt).carrier := subset_genericExtension _ hGt.one_mem
  have hsub_p : (M.extend _ hGt).carrier ⊆ ((M.extend _ hGt).extend _ hGp).carrier :=
    subset_genericExtension _ hGp.one_mem
  have hκ_p : κ ∈ (M.extend _ hG).carrier := hcarrier ▸ hsub_p (hsub_t hκ)
  have hB_p : anchors hGp ∈ (M.extend _ hG).carrier := hcarrier ▸ (generic_system hGp).mem
  have hS : System (M.extend _ hG).carrier κ (anchors hGp) false := by
    have h_ass : @assignments (M.extend _ hG).carrier (M.extend _ hG).model κ false =
        @assignments ((M.extend _ hGt).extend _ hGp).carrier
          ((M.extend _ hGt).extend _ hGp).model κ false := by
      have hsub_eq : ∀ {U W : Set ZFSet.{u}} [hU : TransitiveModel U] [hW : TransitiveModel W],
          U = W → @assignments U hU κ false = @assignments W hW κ false := by
        intro U W hU hW h; subst h; cases Subsingleton.elim hU hW; rfl
      exact hsub_eq hcarrier.symm
    refine ⟨hκ_p, hB_p, ?_, (generic_system hGp).coh, ?_⟩
    · intro s hs; rw [h_ass]; exact (generic_system hGp).sub hs
    · intro X hX hXκ hc
      have hX' : X ∈ ((M.extend _ hGt).extend _ hGp).carrier := hcarrier.symm ▸ hX
      have hc' : IsCountableIn ((M.extend _ hGt).extend _ hGp).carrier X := by
        rwa [hcarrier]
      exact (generic_system hGp).cover X hX' hXκ hc'
  have hS_ccc' : HasCCC (M.extend _ hG).carrier (hS.poset hκ_p) := by
    intro A hA hanti
    have h_pat : @patterns (M.extend _ hG).carrier (M.extend _ hG).model κ (anchors hGp) false =
        @patterns ((M.extend _ hGt).extend _ hGp).carrier
          ((M.extend _ hGt).extend _ hGp).model κ (anchors hGp) false := by
      have hsub_eq : ∀ {U W : Set ZFSet.{u}} [hU : TransitiveModel U] [hW : TransitiveModel W],
          U = W → @patterns U hU κ (anchors hGp) false = @patterns W hW κ (anchors hGp) false := by
        intro U W hU hW h; subst h; cases Subsingleton.elim hU hW; rfl
      exact hsub_eq hcarrier.symm
    have hp1 : (hS.poset hκ_p).P = ((generic_system hGp).poset (hsub_p (hsub_t hκ))).P := by
      ext s
      rw [System.mem_poset, System.mem_poset, h_pat]
    have hcnt := hS_ccc A (hcarrier.symm ▸ hA) ⟨fun p hp ↦ hp1 ▸ hanti.1 hp,
      fun p hp q hq hne ⟨w, hw, h₁, h₂⟩ ↦ hanti.2 p hp q hq hne
        ⟨w, hp1.symm ▸ hw,
          System.le_iff.mpr ⟨hp1.symm ▸ hw, hanti.1 hp,
            (System.le_iff.mp h₁).2.2⟩,
          System.le_iff.mpr ⟨hp1.symm ▸ hw, hanti.1 hq,
            (System.le_iff.mp h₂).2.2⟩⟩⟩
    rwa [hcarrier] at hcnt
  have htok_bij : Bij (M.extend _ hG).carrier κ
      (tokSetOf M.carrier κ ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G))
      (tokGraph M.carrier κ ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G)) :=
    bij_lift (hcarrier ▸ hsub_p) (tokGraph_bij hGt)
  exact ⟨κ, hκ_p, hκ_lim, anchors hGp, hS, hS_ccc', C, hC_len, hC_B, f, I,
    tokSetOf M.carrier κ ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G),
    tokGraph M.carrier κ ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G),
    htok_bij⟩

/-- Helper: lifting a `Built` iteration under `FixedCounts` preserves `HorProfile`. -/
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
    (hnb_fn : ∀ H, ∀ hH : IsGeneric B.iter.poset H, ¬ BorelIn (M_e.extend _ hH).carrier)
    (h3inj_e : HasInjectionIn M_e.carrier (alephNatIn M_e.carrier 3)
      (powersetIn M_e.carrier (aleph1In M_e.carrier)))
    (h1_eq_g : aleph1In M_p.carrier = aleph1In M_e.carrier)
    (h2_eq_g : aleph2In M_p.carrier = aleph2In M_e.carrier)
    (h3_eq_g : alephNatIn M_p.carrier 3 = alephNatIn M_e.carrier 3)
    (hI_ccc : HasCCC M_p.carrier (iter_lift_fixedCounts hMN B.iter).poset)
    {H_real : Set ZFSet.{u}}
    (hHr_B : IsGeneric (iter_lift_fixedCounts hMN B.iter).poset H_real) :
    HorProfile (M_p.extend (iter_lift_fixedCounts hMN B.iter).poset hHr_B).carrier := by
  have hHr' : IsGeneric (B.iter.poset.lift hMN.sub) H_real :=
    iter_poset_lift_fixedCounts hMN B.iter ▸ hHr_B
  have hHr_e : IsGeneric B.iter.poset H_real := CaptureMixed.generic_down hMN.sub hHr'
  have hcov_e : MeagreCoveringEqAleph1In (M_e.extend _ hHr_e).carrier :=
    B.iter.covering hC_ch hC_ccc hHr_e (hloc H_real hHr_e)
  have hnb_e : ¬ BorelIn (M_e.extend _ hHr_e).carrier := hnb_fn H_real hHr_e
  have hcont_e : ContinuumEqAleph2In (M_e.extend _ hHr_e).carrier :=
    B.continuum hC_len hC_ch hC_ccc hHr_e
  let : TransitiveModel (M_e.extend _ hHr_e).carrier := (M_e.extend _ hHr_e).model
  have h3_e_ext : HasInjectionIn (M_e.extend _ hHr_e).carrier
      (alephNatIn (M_e.extend _ hHr_e).carrier 3)
      (powersetIn (M_e.extend _ hHr_e).carrier (aleph1In (M_e.extend _ hHr_e).carrier)) := by
    rw [ccc_alephNatIn_eq M_e _ (B.iter.ccc hC_ccc) hHr_e 3,
      ccc_aleph1In_eq M_e _ (B.iter.ccc hC_ccc) hHr_e]
    obtain ⟨e, he, hi⟩ := h3inj_e
    have hm : M_e.carrier ⊆ (M_e.extend _ hHr_e).carrier := subset_genericExtension _ hHr_e.one_mem
    refine hasInjectionIn_trans (hm (alephNatIn_mem 3)) (hm (powersetIn_mem aleph1In_mem))
      (powersetIn_mem (hm aleph1In_mem)) ⟨e, hm he, hi⟩
      (hasInjectionIn_of_subset (hm (powersetIn_mem aleph1In_mem)) fun Y hY ↦ ?_)
    obtain ⟨hYm, hYs⟩ := (mem_powersetIn (M := M_e.carrier) aleph1In_mem).mp hY
    exact (mem_powersetIn (M := (M_e.extend _ hHr_e).carrier)
      (hm aleph1In_mem)).mpr ⟨hm hYm, hYs⟩
  have h1_eq : aleph1In (M_p.extend _ hHr').carrier = aleph1In (M_e.extend _ hHr_e).carrier := by
    rw [ccc_aleph1In_eq M_p _ (iter_poset_lift_fixedCounts hMN B.iter ▸ hI_ccc) hHr',
      ccc_aleph1In_eq M_e _ (B.iter.ccc hC_ccc) hHr_e, h1_eq_g]
  have h2_eq : aleph2In (M_p.extend _ hHr').carrier = aleph2In (M_e.extend _ hHr_e).carrier := by
    rw [ccc_aleph2In_eq M_p _ (iter_poset_lift_fixedCounts hMN B.iter ▸ hI_ccc) hHr',
      ccc_aleph2In_eq M_e _ (B.iter.ccc hC_ccc) hHr_e, h2_eq_g]
  have h3_eq : alephNatIn (M_p.extend _ hHr').carrier 3 =
      alephNatIn (M_e.extend _ hHr_e).carrier 3 := by
    rw [ccc_alephNatIn_eq M_p _ (iter_poset_lift_fixedCounts hMN B.iter ▸ hI_ccc) hHr' 3,
      ccc_alephNatIn_eq M_e _ (B.iter.ccc hC_ccc) hHr_e 3, h3_eq_g]
  obtain ⟨hnb_G, hcov_G, hcont_G, h3_G⟩ := horProfile_transfer_of_nice_name hMN B.iter.poset
    (iter_poset_lift_fixedCounts hMN B.iter ▸ hI_ccc) hHr' hnb_e hcov_e hcont_e h3_e_ext
    h1_eq h2_eq h3_eq
  have hlen_s : C.κ = aleph2In M_p.carrier := hC_len.trans h2_eq_g.symm
  have hbd_G := not_bounding_of_built_lift hMN B hlen_s hI_ccc hHr_B
  have hsp_G := not_splitting_of_built_lift hMN B hlen_s hI_ccc hHr_B
  have hcext_B : (M_p.extend _ hHr').carrier = (M_p.extend _ hHr_B).carrier := by
    have hPeq : (B.iter.poset.lift hMN.sub).P =
        (iter_lift_fixedCounts hMN B.iter).poset.P := by
      rw [iter_poset_lift_fixedCounts hMN B.iter]
    change genericExtension _ _ H_real = genericExtension _ _ H_real
    rw [hPeq]
  have h_bd_c : ∀ {U W : Set ZFSet.{u}} [hU : TransitiveModel U] [hW : TransitiveModel W],
      U = W → @BoundingNumberEqAleph1In U hU → @BoundingNumberEqAleph1In W hW := by
    intro U W hU hW h; subst h; cases Subsingleton.elim hU hW; exact id
  have h_sp_c : ∀ {U W : Set ZFSet.{u}} [hU : TransitiveModel U] [hW : TransitiveModel W],
      U = W → @SplittingNumberEqAleph1In U hU → @SplittingNumberEqAleph1In W hW := by
    intro U W hU hW h; subst h; cases Subsingleton.elim hU hW; exact id
  have h_pr_c : ∀ {U W : Set ZFSet.{u}} [hU : TransitiveModel U] [hW : TransitiveModel W],
      U = W → @HorProfile U hU → @HorProfile W hW := by
    intro U W hU hW h; subst h; cases Subsingleton.elim hU hW; exact id
  exact h_pr_c hcext_B ⟨hnb_G, hcov_G,
    fun h ↦ hbd_G (h_bd_c hcext_B h), fun h ↦ hsp_G (h_sp_c hcext_B h), hcont_G, h3_G⟩

/-- Given a `PowerBase M` ground model and any `symPrep` generic `G`, there exists a
`ChainData` in `M[G]` (using the canonical token and anchor data from `G`) whose real
iteration forces `HorProfile` in every generic extension! -/
theorem exists_good_book_for_generic (hP : PowerBase M)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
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
    fixedCounts_of_noNew (CapturePatterns.noNew (hsub_t hκ)) hG_e
  have hprep_od_eq : prep (hsub_e (oddSet_mem (hsub_t hκ))) false =
      (prep hod_t false).lift (N := M_even.carrier) hsub_e :=
    prep_eq_of_noNew hod_t hsub_e hno_ev.old
  have hg_od' : IsGeneric (prep (hsub_e hod_t) false)
      (G_prep ∩ (prep hod_t false).P) := by
    rw [hprep_od_eq]
    refine ⟨⟨hg_od.subset, hg_od.one_mem, hg_od.upward, hg_od.directed⟩,
      fun D hDm hDd ↦ hg_od.meets_dense D (hMe_eq ▸ hDm) hDd⟩
  have hMN_p : FixedCounts M_even.carrier M_prep.carrier := by
    have h1 := fixedCounts_of_noNew (CapturePatterns.noNew (hsub_e hod_t)) hg_od'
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
  have h_a1_eq : ∀ {U W : Set ZFSet.{u}} [hU : TransitiveModel U] [hW : TransitiveModel W],
      U = W → @aleph1In U hU = @aleph1In W hW := by
    intro U W hU hW h; subst h; cases Subsingleton.elim hU hW; rfl
  have h_a2_eq : ∀ {U W : Set ZFSet.{u}} [hU : TransitiveModel U] [hW : TransitiveModel W],
      U = W → @aleph2In U hU = @aleph2In W hW := by
    intro U W hU hW h; subst h; cases Subsingleton.elim hU hW; rfl
  have h_a3_eq : ∀ {U W : Set ZFSet.{u}} [hU : TransitiveModel U] [hW : TransitiveModel W],
      U = W → @alephNatIn U hU 3 = @alephNatIn W hW 3 := by
    intro U W hU hW h; subst h; cases Subsingleton.elim hU hW; rfl
  have h_a1_s : aleph1In s_plan.middle.carrier = aleph1In M_even.carrier := h_a1_eq hMe_eq'
  have h_a2_s : aleph2In s_plan.middle.carrier = aleph2In M_even.carrier := h_a2_eq hMe_eq'
  have h_a3_s : alephNatIn s_plan.middle.carrier 3 = alephNatIn M_even.carrier 3 := h_a3_eq hMe_eq'
  have hMN_s : FixedCounts s_plan.middle.carrier (M.extend _ hG).carrier := by
    have := hMN; rwa [← hMe_eq'] at this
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
    rw [h_a3_s, h_a1_s, h3_e, h1_e]
    obtain ⟨e, he, hi⟩ := hP.aleph3_inj
    have hsm := hMe_eq' ▸ hsub_e
    refine hasInjectionIn_trans (hsm (hsub_t (alephNatIn_mem 3)))
      (hsm (hsub_t (powersetIn_mem aleph1In_mem)))
      (powersetIn_mem (hsm (hsub_t aleph1In_mem)))
      ⟨e, hsm (hsub_t he), hi⟩
      (hasInjectionIn_of_subset (hsm (hsub_t (powersetIn_mem aleph1In_mem))) fun Y hY ↦ by
        obtain ⟨hYm, hYs⟩ := (mem_powersetIn aleph1In_mem).mp hY
        exact (mem_powersetIn (hsm (hsub_t aleph1In_mem))).mpr ⟨hsm (hsub_t hYm), hYs⟩)
  -- Run `idle_runs` to get `f` and `B` inside `s_plan.middle`.
  obtain ⟨S_cf, hb_cf, ⟨D_cf⟩⟩ := s_plan.data
  obtain ⟨d_cal, K_cal⟩ := s_plan.base.speed_schedule s_plan.length s_plan.prepared.ch
  obtain ⟨f, B, -, -, -⟩ := s_plan.build D_cf (empty_mem _) K_cal
    (CaptureModels.idle_runs s_plan S_cf hb_cf D_cf d_cal K_cal)
  have hrun := CaptureModels.idle_runs s_plan S_cf hb_cf D_cf d_cal K_cal
  -- Step 5: Lift `s_plan.base` and `B.iter` to `M[G]` and construct `d`.
  have hC_len : (plan_lift_fixedCounts hMN_s s_plan.base).κ = κ := hlen_t.symm
  have hC_B : (plan_lift_fixedCounts hMN_s s_plan.base).B =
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
  let C_G := plan_lift_fixedCounts hMN_s s_plan.base
  let I_G : C_G.Iter f κ := by
    have hi := iter_lift_fixedCounts hMN_s B.iter
    change C_G.Iter f (aleph2In M_tok.carrier) at hi
    rwa [← hlen_t] at hi
  let d := chainDataOfBook hκ hκ_lim hG hGt hGp hcarrier hS_ccc C_G hC_len hC_B I_G
  have hκδ : d.κ ∈ d.δ := ZFSet.mem_insert d.κ d.κ
  have hI_ccc : HasCCC (M.extend _ hG).carrier (iter_lift_fixedCounts hMN_s B.iter).poset := by
    have h1 := hor_left_ccc (d.hor_ccc hκδ)
    have h2 : I_G.poset = (iter_lift_fixedCounts hMN_s B.iter).poset := by
      change (show C_G.Iter f κ from I_G).poset = _
      congr 1
    have h3 : (d.realIter hκδ).poset = I_G.poset := by congr 1
    rwa [← h2, ← h3]
  have htok_sub : d.tokSet ⊆ powersetIn (M.extend _ hG).carrier
      (aleph1In (M.extend _ hG).carrier) := by
    intro t ht
    have h1 := tokSetOf_subset_powerset hκ hGt ht
    obtain ⟨htm, hts⟩ := (mem_powersetIn aleph1In_mem).mp h1
    rw [h1_p, ← countablyClosed_aleph1In_eq M _ (addOmega1Poset_isCountablyClosed hκ) hGt]
    exact (mem_powersetIn (hcarrier ▸ hsub_p aleph1In_mem)).mpr ⟨hcarrier ▸ hsub_p htm, hts⟩
  refine ⟨hGt, hGp, d, rfl, rfl, rfl, rfl, htok_sub, fun H_real hHr ↦ ?_⟩
  have hIG_eq : (d.realIter hκδ).poset = (iter_lift_fixedCounts hMN_s B.iter).poset := by
    congr 1
  have hHr_B : IsGeneric (iter_lift_fixedCounts hMN_s B.iter).poset H_real := hIG_eq ▸ hHr
  have hprof := horProfile_of_built_lift hMN_s B s_plan.prepared.ch s_plan.length s_plan.ccc
    (fun H hH ↦ hrun.localizes f B H hH)
    (fun H hH ↦ B.not_borel D_cf (fun _ h ↦ h) rfl s_plan.length s_plan.ccc hH K_cal
      (fun _ h ↦ h))
    h3inj_e (by rw [h1_p, h_a1_s, h1_e]) (by rw [← hlen_p, h_a2_s, ← hlen_e])
    (by rw [h3_p, h_a3_s, h3_e]) hI_ccc hHr_B
  have hcext : ((M.extend _ hG).extend _ hHr_B).carrier =
      ((M.extend _ hG).extend (d.realIter hκδ).poset hHr).carrier := by
    have hPeq : (iter_lift_fixedCounts hMN_s B.iter).poset.P = (d.realIter hκδ).poset.P := by
      rw [hIG_eq]
    change genericExtension _ _ H_real = genericExtension _ _ H_real
    rw [hPeq]
  have h_pr_c : ∀ {U W : Set ZFSet.{u}} [hU : TransitiveModel U] [hW : TransitiveModel W],
      U = W → @HorProfile U hU → @HorProfile W hW := by
    intro U W hU hW h; subst h; cases Subsingleton.elim hU hW; exact id
  exact h_pr_c hcext hprof

end TopologyByExample.Forcing.CaptureSymmetry
