/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Examples.OCADefs
public import TopologyByExample.Forcing.OpenColouringRow.CohenColours
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.MixedIteration.Axiom
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.OpenColouringRow.ColourTrees
import TopologyByExample.Forcing.OpenColouringRow.OpenColouringStep
import all TopologyByExample.Forcing.Examples.OCAModel
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# The open colouring axiom and Souslin's hypothesis without `MA(ℵ₁)`

There is a model with `𝔱 > ℵ₁` and `𝔠 = ℵ₂`, without Souslin trees, in which the open colouring
axiom holds for sets of reals of size at most `ℵ₁` and `MA(ℵ₁)` fails. It is the last model of a
finite support iteration of length `ω₂` over a model of GCH with a colour pair, that is with two
colouring posets which are ccc and whose product is not ccc. All iterands have ccc products with
the two posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.KeptPair

open TransitiveModel CoherentTree

/-- A cover by countably many sets without pairs of the first colour remains one in a larger
model. -/
private theorem sigmaK1_mono {K N : Set ZFSet.{u}} [TransitiveModel K] [TransitiveModel N]
    (hKN : K ⊆ N) {X B : ZFSet.{u}} (hX : X ∈ K) (h : OCASigmaK1HomIn K X B) :
    OCASigmaK1HomIn N X B := by
  obtain ⟨C, hC, hCf, h1, h2⟩ := h
  refine ⟨C, hKN hC, ⟨fun z hz ↦ ?_, hCf.2⟩, h1, h2⟩
  obtain ⟨n, hn, Y, hY, rfl⟩ := ZFSet.mem_prod.mp (hCf.1 hz)
  obtain ⟨hYK, hYX⟩ := (mem_powersetIn hX).mp hY
  exact ZFSet.pair_mem_prod.mpr ⟨hn, (mem_powersetIn (hKN hX)).mpr ⟨hKN hYK, hYX⟩⟩

/-- A set of reals with an injection into `ω₁` belongs to each model which contains the relation
of all codes and members of the points. -/
private theorem decode {K N : Set ZFSet.{u}} [TransitiveModel K] [TransitiveModel N]
    {X idx O C : ZFSet.{u}} (hXs : X ⊆ omegaFunsIn N) (hO : O ∈ K) (hii : IsInjection X O idx)
    (hC : C ∈ K) (hCm : ∀ ζ p, ZFSet.pair ζ p ∈ C ↔ ∃ x ∈ X, ZFSet.pair x ζ ∈ idx ∧ p ∈ x) :
    X ∈ K ∧ idx ∈ K ∧ X ⊆ omegaFunsIn K := by
  have hw : (ZFSet.omega : ZFSet.{u}) ∈ K := omega_mem
  have hP := prod_mem hw hw
  have hF : omegaFunsIn K ∈ K := omegaFunsIn_mem
  have hif := isFunction_of_isFunc hii.1
  let Row (x ζ : ZFSet.{u}) : Prop := (∃ p ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
    ZFSet.pair ζ p ∈ C) ∧ ∀ p ∈ ZFSet.prod ZFSet.omega ZFSet.omega, p ∈ x ↔ ZFSet.pair ζ p ∈ C
  have hcode {x : ZFSet.{u}} (hx : x ∈ X) : ∃ ζ ∈ O, ZFSet.pair x ζ ∈ idx := by
    obtain ⟨ζ, hζ, -⟩ := hii.1.2 x hx
    exact ⟨ζ, (ZFSet.pair_mem_prod.mp (hii.1.1 hζ)).2, hζ⟩
  have hfun {x : ZFSet.{u}} (hx : x ∈ X) : ZFSet.IsFunc ZFSet.omega ZFSet.omega x :=
    ((mem_omegaFunsIn (M := N)).mp (hXs hx)).2
  -- the points of `X` are the rows of the relation
  have hrow {x ζ : ZFSet.{u}} (hx : x ∈ X) (hζ : ζ ∈ O) (h : ZFSet.pair x ζ ∈ idx) :
      Row x ζ := by
    refine ⟨?_, fun p _ ↦ ⟨fun hp ↦ (hCm ζ p).mpr ⟨x, hx, h, hp⟩, fun hp ↦ ?_⟩⟩
    · obtain ⟨y, hy, -⟩ := (hfun hx).2 ∅ ZFSet.omega_zero
      exact ⟨_, (hfun hx).1 hy, (hCm _ _).mpr ⟨x, hx, h, hy⟩⟩
    · obtain ⟨x', hx', h', hp⟩ := (hCm ζ p).mp hp
      exact hii.2 x hx x' hx' ζ hζ h h' ▸ hp
  have hrow' {x ζ : ZFSet.{u}} (hx : x ∈ omegaFunsIn K) (h : Row x ζ) :
      x ∈ X ∧ ZFSet.pair x ζ ∈ idx := by
    obtain ⟨⟨p, -, hp⟩, h⟩ := h
    obtain ⟨x', hx', h', -⟩ := (hCm ζ p).mp hp
    have hxf := ((mem_omegaFunsIn (M := K)).mp hx).2
    have h2 := (hrow hx' (ZFSet.pair_mem_prod.mp (hii.1.1 h')).2 h').2
    obtain rfl : x = x' := ZFSet.ext fun q ↦ ⟨fun hq ↦ (h2 q (hxf.1 hq)).mpr
      ((h q (hxf.1 hq)).mp hq), fun hq ↦ (h q ((hfun hx').1 hq)).mpr
        ((h2 q ((hfun hx').1 hq)).mp hq)⟩
    exact ⟨hx', h'⟩
  have hXK : X ⊆ omegaFunsIn K := fun x hx ↦ by
    obtain ⟨ζ, hζ, h⟩ := hcode hx
    have hζK := trans hO hζ
    have hr := hrow hx hζ h
    have he : x = ZFSet.sep (fun p ↦ ZFSet.pair ζ p ∈ C) (ZFSet.prod ZFSet.omega ZFSet.omega) :=
      ZFSet.ext fun p ↦ ⟨fun hp ↦ ZFSet.mem_sep.mpr ⟨(hfun hx).1 hp,
        (hr.2 p ((hfun hx).1 hp)).mp hp⟩, fun hp ↦
          (hr.2 p (ZFSet.mem_sep.mp hp).1).mpr (ZFSet.mem_sep.mp hp).2⟩
    refine (mem_omegaFunsIn (M := K)).mpr ⟨?_, hfun hx⟩
    rw [he]
    exact sep_mem_of_definable (by zfdef) hP
  have hRow : Definable2 K Row := by
    unfold Row
    generalize ZFSet.prod (ZFSet.omega : ZFSet.{u}) ZFSet.omega = P at *
    zfdef
  refine ⟨?_, ?_, hXK⟩
  · have he : X = ZFSet.sep (fun x ↦ ∃ ζ ∈ O, Row x ζ) (omegaFunsIn K) := ZFSet.ext fun x ↦
      ⟨fun hx ↦ by
        obtain ⟨ζ, hζ, h⟩ := hcode hx
        exact ZFSet.mem_sep.mpr ⟨hXK hx, ζ, hζ, hrow hx hζ h⟩, fun hx ↦ by
          obtain ⟨hx, ζ, -, h⟩ := ZFSet.mem_sep.mp hx
          exact (hrow' hx h).1⟩
    rw [he]
    exact sep_mem_of_definable (by zfdef [hRow]) hF
  · have he : idx = ZFSet.pairSep Row (omegaFunsIn K) O := ZFSet.ext fun z ↦ ⟨fun hz ↦ by
        obtain ⟨x, hx, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp (hii.1.1 hz)
        exact ZFSet.mem_pairSep.mpr ⟨x, hXK hx, ζ, hζ, rfl, hrow hx hζ hz⟩, fun hz ↦ by
          obtain ⟨x, hx, ζ, -, rfl, h⟩ := ZFSet.mem_pairSep.mp hz
          exact (hrow' hx h).2⟩
    rw [he]
    exact pairSep_mem hRow hF hO

/-- An uncountable set of codes with all pairs coded gives an uncountable homogeneous set. -/
private theorem exists_homogeneous {N : Set ZFSet.{u}} [TransitiveModel N]
    {X B idx O H : ZFSet.{u}} (hX : X ∈ N) (hi : idx ∈ N) (hii : IsInjection X O idx)
    (hH : H ∈ N) (hHu : ¬ IsCountableIn N H)
    (hc : ∀ ζ ∈ H, ∀ ζ' ∈ H, ζ ≠ ζ' → ZFSet.pair ζ ζ' ∈ codedPairs X B idx O) :
    ∃ H' ∈ N, H' ⊆ X ∧ ¬ IsCountableIn N H' ∧
      ∀ x ∈ H', ∀ y ∈ H', x ≠ y → OCAOpenPair B x y := by
  have hif := isFunction_of_isFunc hii.1
  have hY : ZFSet.sep (fun x ↦ ∃ ζ ∈ H, ZFSet.pair x ζ ∈ idx) X ∈ N :=
    sep_mem_of_definable (by zfdef) hX
  refine ⟨_, hY, ZFSet.sep_subset, fun hYc ↦ hHu ?_, fun x hx y hy hne ↦ ?_⟩
  · refine SouslinPair.countable_of_relation hH hY hYc (R := fun ζ x ↦ ZFSet.pair x ζ ∈ idx)
      (by zfdef) (fun ζ hζ ↦ ?_) fun ζ _ ζ' _ x _ h h' ↦ hif.2 _ _ _ h h'
    obtain ⟨ζ', hζ', hne⟩ : ∃ ζ' ∈ H, ζ ≠ ζ' := by
      by_contra! hno
      have hζN := trans hH hζ
      exact hHu (isCountableIn_of_subset hH (singleton_mem hζN) (fun z hz ↦
        ZFSet.mem_singleton.mpr (hno z hz).symm) (isCountableIn_singleton hζN))
    obtain ⟨-, -, x, hx, -, -, h, -⟩ := mem_codedPairs.mp (hc ζ hζ ζ' hζ' hne)
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, ζ, hζ, h⟩, h⟩
  · obtain ⟨hx, ζ, hζ, h⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨hy, ζ', hζ', h'⟩ := ZFSet.mem_sep.mp hy
    have hO := (ZFSet.pair_mem_prod.mp (hii.1.1 h)).2
    have hO' := (ZFSet.pair_mem_prod.mp (hii.1.1 h')).2
    have hzz : ζ ≠ ζ' := by
      rintro rfl
      exact hne (hii.2 x hx y hy ζ hO h h')
    obtain ⟨-, -, x', hx', y', hy', h1, h2, -, hop⟩ := mem_codedPairs.mp (hc ζ hζ ζ' hζ' hzz)
    rwa [hii.2 x hx x' hx' ζ hO h h1, hii.2 y hy y' hy' ζ' hO' h' h2]

end TopologyByExample.Forcing.KeptPair

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CoherentTree KeptPair

/-- Over a model of GCH with a colour pair, one poset forces the open colouring axiom together with
the profile of `𝔱 > ℵ₁`, `cov(ℳ) > ℵ₁` and Souslin's hypothesis without `MA(ℵ₁)`. -/
theorem exists_forces_noTree_openColouring (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {D : Bool → ZFSet.{u}} (hD : IsColourPair M.carrier D) :
    ∃ P : ForcingPoset M.carrier, ∀ G (hG : IsGeneric P G), let N := M.extend P hG
      (largeTowerNumber true).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
        OCAAleph1In N.carrier := by
  obtain ⟨B, hB⟩ := exists_colour_book M hGCH hD
  let P := B.poset B.index_top
  refine ⟨P, fun G hG ↦ ?_⟩
  obtain ⟨hDN, hF, hclique⟩ := hB G hG
  let N := M.extend P hG
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hOM := aleph1In_mem (M := M.carrier)
  have hsc : b3MAaleph1SigmaCentred N.carrier := fun Q hQs hQ ↦
    hF Q hQ fun _ i ↦ b3_prod_hasCCC_of_sigmaCentred Q _ hQs (hDN.ccc i)
  have hCH : ¬ CHIn N.carrier := fun h ↦
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hsc
      (chIn_implies_boundingNumberEqAleph1In h)
  have hc : ContinuumEqAleph2In N.carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH,
      (ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2 hGCH hG).1⟩
  have hp := martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn
    (b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hsc hc)
  have ht : ¬ TowerNumberEqAleph1In N.carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hp)
  refine ⟨holds_largeTowerNumber ht
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In
      (b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hsc hc) hCH)
    hDN.not_martinAxiomAleph1In true (iff_of_true rfl
      (hDN.not_existsBinarySouslinTreeIn fun Q hQ hQp ↦ hF Q hQ fun _ ↦ hQp)), hc, ?_⟩
  -- the open colouring axiom
  intro X hX hXs ⟨idx, hi, hii⟩ B₀ hB₀ hBs hsymm
  rw [or_iff_not_imp_right]
  intro hnot
  rw [oca_funsIn_omega_eq_omegaFunsIn] at hXs
  have hON := aleph1In_mem (M := N.carrier)
  have hw : (ZFSet.omega : ZFSet.{u}) ∈ M.carrier := omega_mem
  have hwN : (ZFSet.omega : ZFSet.{u}) ∈ N.carrier := omega_mem
  let C := ZFSet.pairSep (fun ζ p ↦ ∃ x ∈ X, ZFSet.pair x ζ ∈ idx ∧ p ∈ x) (aleph1In N.carrier)
    (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hC : C ∈ N.carrier := pairSep_mem (by zfdef) hON (prod_mem hwN hwN)
  have hCm (ζ p : ZFSet.{u}) :
      ZFSet.pair ζ p ∈ C ↔ ∃ x ∈ X, ZFSet.pair x ζ ∈ idx ∧ p ∈ x := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, _, b, _, he, h⟩ ↦ ?_, fun ⟨x, hx, h, hp⟩ ↦
      ⟨ζ, (ZFSet.pair_mem_prod.mp (hii.1.1 h)).2, p,
        ((mem_omegaFunsIn (M := N.carrier)).mp (hXs hx)).2.1 hp, rfl, x, hx, h, hp⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  -- the bounds of the two parameters
  have hsub := omega_subset_alephNatIn (M := M.carrier) 1
  have hww : HasInjectionIn M.carrier ZFSet.omega (aleph1In M.carrier) :=
    hasInjectionIn_of_subset hw hsub
  have hprod {Y Z : ZFSet.{u}} (hY : Y ∈ M.carrier) (hZ : Z ∈ M.carrier)
      (hYi : HasInjectionIn M.carrier Y (aleph1In M.carrier))
      (hZi : HasInjectionIn M.carrier Z (aleph1In M.carrier)) :
      HasInjectionIn M.carrier (ZFSet.prod Y Z) (aleph1In M.carrier) :=
    hasInjectionIn_trans (prod_mem hY hZ) (prod_mem hOM hOM) hOM
      (hasInjectionIn_prod_map hY hZ hOM hOM hYi hZi)
        (hasInjectionIn_card_prod_self hOM isCardinalIn_aleph1In hsub)
  have hFs := finSeqs_mem_of_mem hw
  have hFi : HasInjectionIn M.carrier (finSeqs ZFSet.omega) (aleph1In M.carrier) :=
    hasInjectionIn_trans hFs (finSeqs_mem_of_mem hOM) hOM (hasInjectionIn_finSeqs_map hw hOM hww)
      (hasInjectionIn_finSeqs_card hOM isCardinalIn_aleph1In hsub (finSeqs_mem_of_mem hOM))
  obtain ⟨H, hH, -, hHu, hHc⟩ := hclique (codedPairs X B₀ idx (aleph1In N.carrier))
    (codedPairs_mem hX hB₀ hi hON) codedPairs_subset (fun h ↦ by
      obtain ⟨h0, -, x, hx, x', hx', h2, h3, hne, -⟩ := mem_codedPairs.mp h
      exact hne (hii.2 x hx x' hx' ∅ h0 h2 h3)) [C, B₀] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        refine ⟨⟨hC, _, prod_mem hOM (prod_mem hw hw), hprod hOM (prod_mem hw hw)
          (hasInjectionIn_of_subset hOM fun _ h ↦ h) (hprod hw hw hww hww), fun z hz ↦ ?_⟩,
            hB₀, _, prod_mem hFs hFs, hprod hFs hFs hFi hFi, hBs⟩
        obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨h1 ▸ ha, hb⟩) fun K hMK hKN h1K hKCH hKD _ hl ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
      have hOK : aleph1In N.carrier ∈ K.carrier := h1K ▸ aleph1In_mem (M := K.carrier)
      obtain ⟨hXK, hiK, hXs'⟩ := decode hXs hOK hii hl.1 hCm
      have h := hKD.exists_cliqueMap hKCH hXK hl.2 hXs' hiK (h1K.symm ▸ hii) hsymm
        fun h ↦ hnot (sigmaK1_mono hKN hXK h)
      rwa [show codedPairs X B₀ idx (aleph1In K.carrier) =
        codedPairs X B₀ idx (aleph1In N.carrier) by rw [h1K]] at h
  exact exists_homogeneous hX hi hii hH hHu hHc

/-- There is a model with `𝔱 > ℵ₁`, `cov(ℳ) > ℵ₁` and `𝔠 = ℵ₂`, without Souslin trees, in which
the open colouring axiom holds for sets of reals of size at most `ℵ₁` and `MA(ℵ₁)` fails. -/
theorem realised_largeTowerNumber_noTree_openColouring : ∃ N : CTM.{u},
    (largeTowerNumber true).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      OCAAleph1In N.carrier := by
  obtain ⟨M, D, hGCH, hD⟩ := exists_ctm_isColourPair.{u}
  obtain ⟨P, hP⟩ := exists_forces_noTree_openColouring M hGCH hD
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, hP G hG⟩

end TopologyByExample.Forcing.UniverseProfile

assert_standard_axioms
  TopologyByExample.Forcing.UniverseProfile.realised_largeTowerNumber_noTree_openColouring
