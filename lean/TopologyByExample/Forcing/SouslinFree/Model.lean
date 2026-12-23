/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Examples.MartinAxiom
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.MixedIteration.Souslin
import TopologyByExample.Forcing.QSetIteration.Apply
import TopologyByExample.Forcing.QSetIteration.Bookkeeping
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.SouslinFree.Preserve
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Souslin's hypothesis with a large covering number and no uncountable `Q`-set

Start from a model of the generalised continuum hypothesis and iterate with finite supports in `ω₂`
steps. The iterands are the relations on `ω₁` with a countable colouring and the relations which add
no subset of the countable set `I` of finite binary sequences. The bookkeeping uses all countable
posets and all Souslin trees. In the last model there is no Souslin tree and `cov(ℳ) > ℵ₁`.

A Luzin set in the ground model catches the cones at every stage, hence `non(ℳ) = ℵ₁`. An injective
sequence of `ℵ₁` reals belongs to an earlier model. The continuum hypothesis holds there, so the
sequence catches its own rows outside some unbounded set, and it still does so in the last model.
Hence there is no uncountable `Q`-set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- Data for which every countable colouring of the required kind is linked. -/
private noncomputable def plainData (M : Set ZFSet.{u}) [TransitiveModel M] : EscapeData.{u} where
  W := aleph1In M
  l := ZFSet.prod (aleph1In M) {∅}
  L := {∅}
  Z := {∅}
  F := {∅}

private theorem singleton_empty_mem {M : Set ZFSet.{u}} [TransitiveModel M] :
    ({∅} : ZFSet.{u}) ∈ M := by
  have h : ({∅} : ZFSet.{u}) = zfNat.{u} 1 := by
    ext x; simp [zfNat]
  exact h ▸ trans omega_mem (zfNat_mem_omega 1)

private theorem isFunc_const (W : ZFSet.{u}) : ZFSet.IsFunc W {∅} (ZFSet.prod W {∅}) :=
  ⟨fun _ h ↦ h, fun _ hx ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩,
    fun _ h ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2⟩⟩

private theorem avoids_empty (y : ZFSet.{u}) : Avoids ∅ y :=
  fun _ h ↦ (ZFSet.notMem_empty _ h).elim

private theorem plainData_in {M : Set ZFSet.{u}} [TransitiveModel M] :
    (plainData M).In M where
  W := aleph1In_mem
  l := prod_mem aleph1In_mem singleton_empty_mem
  L := singleton_empty_mem
  Z := singleton_empty_mem
  F := singleton_empty_mem
  func := isFunc_const _

/-- For the trivial data a linked relation has a countable colouring. -/
private theorem coloured_of_linked {M : Set ZFSet.{u}} [TransitiveModel M] {R c e : ZFSet.{u}}
    (h : Linked (plainData M) R c e) : Coloured (aleph1In M) R c := by
  have he (ξ : ZFSet.{u}) (hξ : ξ ∈ aleph1In M) : ZFSet.pair ξ ∅ ∈ e := by
    obtain ⟨z, hz, -⟩ := h.label.2 ξ hξ
    obtain rfl := ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp (h.label.1 hz)).2
    exact hz
  refine ⟨h.colour, fun ζ hζ η hη hle n hn hηn ξ hξ hξn ↦ ?_⟩
  have h0 : (∅ : ZFSet.{u}) ∈ (plainData M).Z := ZFSet.mem_singleton.mpr rfl
  obtain ⟨O, hO, -, hc⟩ := h.compat ζ hζ η hη hle n hn hηn ∅ h0 (he η hη)
  obtain rfl := ZFSet.mem_singleton.mp hO
  exact hc ξ hξ hξn ∅ h0 (he ξ hξ) (avoids_empty _)

/-- A countable poset has a linked colouring. -/
private theorem linkedPoset_of_countable {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] {Q : ForcingPoset N} (h : IsCountableIn N Q.P) :
    ∃ c ∈ N, ∃ e ∈ N, LinkedPoset (plainData M) Q c e := by
  obtain ⟨c, hc, hci⟩ := h
  refine ⟨c, hc, _, prod_mem Q.P_mem singleton_empty_mem, hci.1, isFunc_const _,
    fun n hn p hp q hq h1 h2 ↦ ?_, fun p q hpq n hn hqn z _ _ ↦ ⟨∅, ZFSet.mem_singleton.mpr rfl,
      avoids_empty _, fun r hr hrn _ _ _ _ ↦ ?_⟩⟩
  · obtain rfl := hci.2 p hp q hq n hn h1 h2
    exact ⟨p, hp, h1, Q.le_refl p hp, Q.le_refl p hp⟩
  · obtain rfl := hci.2 q hpq.mem_right r hr n hn hqn hrn
    exact ⟨p, hpq.mem_left, Q.le_refl p hpq.mem_left, hpq⟩

/-- A Souslin tree settles countably many questions. -/
private theorem settlingPoset_souslinTree {N : Set ZFSet.{u}} [TransitiveModel N] {T I : ZFSet.{u}}
    (hTN : T ∈ N) (hT : IsBinarySouslinTreeIn N T) (hI : I ∈ N) (hc : IsCountableIn N I) :
    SettlingPoset I (b3SouslinTreePoset T hTN hT) := by
  intro E hE hm p hp
  have hle (s t : ZFSet.{u}) := b3SouslinTreePoset_le_iff hTN hT (s := s) (t := t)
  have hP : Definable2 N (fun i x ↦ ZFSet.pair x i ∈ E) :=
    ((PureDelta0.pair_mem 1 0 2).toDefinable2 (M := N) [E] (by simp [hE])).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨x, hx, hpx, h⟩ := hT.exists_settling hTN hI hc hP
    (fun i hi y hy z hz hyz h ↦ hm z y ((hle z y).mpr ⟨hz, hy, hyz⟩) i hi h) hp
  refine ⟨x, (hle x p).mpr ⟨hx, hp, hpx⟩, fun i hi ↦ (h i hi).imp id fun h r hr ↦ ?_⟩
  obtain ⟨hr, -, hxr⟩ := (hle r x).mp hr
  exact h r hr hxr

/-- The forcing axiom of the last model, for families of dense sets. -/
private theorem exists_filter_dense {M : CTM.{u}} {B : Book M} {d : EscapeData.{u}} {I : ZFSet.{u}}
    {s : Prop} (hr : B.Ready d I s) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)
    (Q : ForcingPoset (M.extend _ hG).carrier) (hccc : HasCCC (M.extend _ hG).carrier Q)
    (hQ1 : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (hQ : (∃ c ∈ (M.extend _ hG).carrier, ∃ e ∈ (M.extend _ hG).carrier, LinkedPoset d Q c e) ∨
      (s ∧ SettlingPoset I Q)) {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ (M.extend _ hG).carrier)
    (h𝒟1 : HasInjectionIn (M.extend _ hG).carrier 𝒟 (aleph1In (M.extend _ hG).carrier))
    (hdense : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ D ∈ 𝒟, ∃ q ∈ H, q ∈ D := by
  have hΔ : ZFSet.pairSep (fun D q ↦ q ∈ D) 𝒟 Q.P ∈ (M.extend _ hG).carrier :=
    pairSep_mem (((PureDelta0.mem 1 0).toDefinable2 (M := (M.extend _ hG).carrier) []
      (by simp)).of_iff fun _ _ ↦ Iff.rfl) h𝒟 Q.P_mem
  obtain ⟨H, hH, hHP, h1, hup, hdir, hm⟩ := hr.exists_filter hG Q hccc hQ1 hQ h𝒟 h𝒟1 hΔ
    fun D hD p hp ↦ by
      obtain ⟨q, hq, hqp⟩ := hdense D hD p hp
      exact ⟨q, hqp, ZFSet.mem_pairSep.mpr ⟨D, hD, q, hqp.mem_left, rfl, hq⟩⟩
  refine ⟨H, hH, hHP, h1, hup, hdir, fun D hD ↦ ?_⟩
  obtain ⟨q, hq, h⟩ := hm D hD
  obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨q, hq, h⟩

/-- There is a model of Souslin's hypothesis without uncountable `Q`-sets in which
`non(ℳ) = ℵ₁`, `cov(ℳ) > ℵ₁` and `2^ℵ₀ = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_noSouslin_noQSet_cohen :
    ∃ N : CTM.{u}, ¬ ExistsBinarySouslinTreeIn N.carrier ∧ ¬ ExistsQSetIn N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  let d := plainData M.carrier
  have hW := aleph1In_mem (M := M.carrier)
  have hI := rndBinSeqs_mem (M := M.carrier)
  have hIc := isCountableIn_rndBinSeqs (M := M.carrier)
  have hd : d.In M.carrier := plainData_in
  have h1W : ({∅} : ZFSet.{u}) ⊆ aleph1In M.carrier := fun x hx ↦
    (ZFSet.mem_singleton.mp hx) ▸ omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  obtain ⟨B, hBn, hBr⟩ := Book.exists_nice (d := d)
    (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (I := rndBinSeqs) M hGCH True (by
      simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hW, hd.Z, hd.F, b3FinSubsetsIn_mem hW, hI, omega_mem, empty_mem _, prod_mem hW hI⟩)
  have hready : B.Ready d rndBinSeqs True :=
    { data := hd
      index := rfl
      small := hasInjectionIn_of_subset hd.Z h1W
      zero_label := ZFSet.mem_singleton.mpr rfl
      zero_finite := ZFSet.mem_singleton.mpr rfl
      questions := hI
      returns := Book.Returns.values hBr }
  have hmild : B.Mild rndBinSeqs := fun β hβ hg K hK ↦ by
    obtain ⟨c, hc, e, -, -, h⟩ := hBn β hβ hg K hK
    exact h.imp (fun h ↦ ⟨c, hc, coloured_of_linked h.1⟩) (·.2)
  let P := B.poset B.index_top
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  -- Every earlier stage is a submodel in which the continuum hypothesis holds.
  have hstage {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
      IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ) :=
    Book.res_generic B.index_top (B.index_lt hγ) (isOrdinal_aleph2In.isTransitive _ hγ) hG
  have hcatch {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {r E : ZFSet.{u}}
      (hE : ∀ e ∈ E, e ⊆ rndBinSeqs) (hr : r ∈ (M.extend _ (hstage hγ)).carrier)
      (h : Catches (aleph1In M.carrier) r E (M.extend _ (hstage hγ)).carrier) :
      Catches (aleph1In M.carrier) r E N.carrier :=
    Book.catches_extend hI hIc hmild hE (B.index_lt hγ) (hstage hγ) hr h _
      (isOrdinal_aleph2In.isTransitive _ hγ) B.index_top G hG rfl
  have hstage1 {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
      aleph1In (M.extend _ (hstage hγ)).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hγ)) (hstage hγ)
  -- No Souslin tree is left.
  have hST : ¬ ExistsBinarySouslinTreeIn N.carrier := by
    rintro ⟨T, hTN, hT⟩
    obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hno⟩ := hT.exists_not_filter hTN
    obtain ⟨H, hH, hHT, -, -, hHd, hHm⟩ := exists_filter_dense hready hG
      (b3SouslinTreePoset T hTN hT) (b3SouslinTreePoset_hasCCC T hTN hT)
      (souslinTree_empty_and_inj hTN hT).2
      (.inr ⟨trivial, settlingPoset_souslinTree hTN hT rndBinSeqs_mem isCountableIn_rndBinSeqs⟩)
      h𝒟 h𝒟i h𝒟d
    exact hno H hH hHT hHd hHm
  have hcov : ¬ MeagreCoveringEqAleph1In N.carrier := by
    refine not_meagreCoveringEqAleph1In_of_countable_forcing fun Q hQ 𝒟 h𝒟 h𝒟i h𝒟d ↦ ?_
    obtain ⟨c, hc, e, he, hl⟩ := linkedPoset_of_countable (M := M.carrier) hQ
    exact exists_filter_dense hready hG Q (hl.hasCCC hc)
      (hasInjectionIn_trans Q.P_mem omega_mem aleph1In_mem hQ
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
      (.inl ⟨c, hc, e, he, hl⟩) h𝒟 h𝒟i h𝒟d
  have h0 : ∅ ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  have hnon : MeagreUniformityEqAleph1In N.carrier := by
    obtain ⟨x, hx, hxf, hc⟩ := exists_catches_cones (B.chIn_stage hCH h0 (hstage h0))
    rw [hstage1 h0] at hxf hc
    have hKN := Book.extend_mono B.index_top (B.index_lt h0)
      (isOrdinal_aleph2In.isTransitive _ h0) hG (hstage h0)
    have h := hcatch h0 (fun _ ↦ subset_of_mem_cones)
      (segments_mem (hstage1 h0 ▸ aleph1In_mem) hx) hc
    refine Catches.meagreUniformityEqAleph1In (x := x) (hKN hx) ?_ (h1.symm ▸ h)
    rw [h1]
    refine ⟨fun z hz ↦ ?_, hxf.2⟩
    obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hz)
    obtain ⟨hy, hyf⟩ := mem_cantorRealsIn.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨hKN hy, hyf⟩⟩
  have hQ : ¬ ExistsQSetIn N.carrier := by
    rintro ⟨X, hX, hXu, hXQ⟩
    obtain ⟨x, hx, hxi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hXu
    have hr := segments_mem (N := N.carrier) aleph1In_mem hx
    rw [h1] at hr
    obtain ⟨γ, hγ, h⟩ := Book.exists_stage_forall hG [segments (aleph1In M.carrier) x] fun Y hY ↦ by
      obtain rfl := List.mem_singleton.mp hY
      exact ⟨hr, _, prod_mem hW hI, hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In
        omega_subset_aleph1In hW hI (hasInjectionIn_refl hW)
        (hasInjectionIn_trans hI omega_mem hW hIc
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)), segments_subset⟩
    have hrK := h (hstage hγ) _ (List.mem_singleton.mpr rfl)
    have hKN := Book.extend_mono B.index_top (B.index_lt hγ)
      (isOrdinal_aleph2In.isTransitive _ hγ) hG (hstage hγ)
    obtain ⟨A, hA, hAW, hAu, hc⟩ := exists_catches_rowsOff (B.chIn_stage hCH hγ (hstage hγ))
      rndBinSeqs_mem isCountableIn_rndBinSeqs hrK
    rw [hstage1 hγ] at hAW hAu hc
    have h := hcatch hγ (fun _ ↦ subset_of_mem_rowsOff) hrK hc
    exact Catches.not_isQSetIn hx hxi (hKN hA) (h1.symm ▸ hAW) (h1.symm ▸ hAu) (h1.symm ▸ h) hXQ
  have hnCH : ¬ CHIn N.carrier := mt chIn_implies_meagreCoveringEqAleph1In hcov
  have h2 : HasInjectionIn N.carrier (aleph2In N.carrier) (powersetIn N.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH
  obtain ⟨h3, h4, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  exact ⟨N, hST, hQ, hnon, hcov, ⟨h2, h3⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem)
    aleph2In_mem (powersetIn_mem omega_mem) h4 h2⟩

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠`, Souslin's hypothesis and no
uncountable `Q`-set. -/
theorem UniverseProfile.realised_noSouslin_cohen :
    (withoutTree false true false true true false false false).Realised.{u} := by
  obtain ⟨M, hST, hQ, hn, hcov, hc, hp⟩ := exists_ctm_noSouslin_noQSet_cohen.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hs := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hd : ¬ DominatingNumberEqAleph1In M.carrier := fun h ↦ hcov
    (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In h)
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_withoutTree M ?_ hST hQ
  constructor <;> simp [withoutTree, withTree, *]

end TopologyByExample.Forcing
