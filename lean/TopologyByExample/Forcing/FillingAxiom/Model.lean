/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Axiom
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.MixedIteration.Base
import TopologyByExample.Forcing.MixedIteration.Posets
import TopologyByExample.Forcing.MixedIteration.Souslin
import TopologyByExample.Forcing.RandomExtension.Borel
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# A model of Martin's axiom for filling posets

The iteration of filling posets of `TopologyByExample.Forcing.MixedIteration` gives a model with
`𝔱 > ℵ₁` and without Souslin trees in which `MA(ℵ₁)` fails. We record that this model satisfies
Martin's axiom for all filling posets on `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Filling

/-- The family `f` of functions on `w` with values in `ω` is filling in `T`. -/
@[expose] def FillsAt (T : Set ZFSet.{u}) (o w f : ZFSet.{u}) : Prop :=
  ∀ S ∈ T, (∀ γ ∈ w, ∃ ξ ∈ w, ξ ∈ S ∧ γ ∈ ξ) → ∀ k ∈ o, ∃ n ∈ o, k ∈ n ∧
    ∀ v ∈ n, ∃ ξ ∈ w, ξ ∈ S ∧ Val f ξ n v

/-- The relation `X` on `w` is filling for `f` in `T`. -/
@[expose] def FillsRelAt (T : Set ZFSet.{u}) (o w f X : ZFSet.{u}) : Prop :=
  ∀ W ∈ T, (∀ γ ∈ w, ∃ ξ ∈ w, ∃ η ∈ w, γ ∈ ξ ∧ ZFSet.pair ξ η ∈ W) → ∀ k ∈ o, ∃ n ∈ o, k ∈ n ∧
    ∃ ζ ∈ w, ∀ v ∈ n, ∃ ξ ∈ w, ∃ η ∈ w,
      ZFSet.pair ξ η ∈ W ∧ Val f ξ n v ∧ ZFSet.pair ζ η ∈ X

/-- The relation `X` is a preorder on `w` with greatest element `z`. -/
@[expose] def PreorderAt (w z X : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ w, ZFSet.pair ξ ξ ∈ X) ∧
  (∀ ξ ∈ w, ∀ η ∈ w, ∀ ζ ∈ w, ZFSet.pair ξ η ∈ X → ZFSet.pair η ζ ∈ X → ZFSet.pair ξ ζ ∈ X) ∧
  ∀ ξ ∈ w, ZFSet.pair ξ z ∈ X

/-- A filter for the relation `X` on `w` meets the sets with indices in `w` which are coded
by `D`, if they are dense. -/
@[expose] def FilterAt (T : Set ZFSet.{u}) (w X : ZFSet.{u}) : Prop :=
  ∀ D ∈ T, (∀ γ ∈ w, ∀ p ∈ w, ∃ q ∈ w, ZFSet.pair γ q ∈ D ∧ ZFSet.pair q p ∈ X) →
    ∃ H ∈ T, (∀ p ∈ w, p ∈ H → ∀ q ∈ w, q ∈ H →
        ∃ s ∈ w, s ∈ H ∧ ZFSet.pair s p ∈ X ∧ ZFSet.pair s q ∈ X) ∧
      ∀ γ ∈ w, ∃ q ∈ w, q ∈ H ∧ ZFSet.pair γ q ∈ D

/-- Martin's axiom for filling posets in `T`, with the parameters `ω`, `ω₁` and `∅`. -/
@[expose] def AxiomAt (T : Set ZFSet.{u}) (o w z : ZFSet.{u}) : Prop :=
  ∃ f ∈ T, (∀ ξ ∈ w, ∀ n ∈ o, ∃ v ∈ o, Val f ξ n v ∧ ∀ v' ∈ o, Val f ξ n v' → v' = v) ∧
    FillsAt T o w f ∧ ∀ X ∈ T, PreorderAt w z X → FillsRelAt T o w f X → FilterAt T w X

end Filling

/-- Martin's axiom for filling posets, in a transitive model. -/
@[expose] def FillingMartinAxiomIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  Filling.AxiomAt M ZFSet.omega (aleph1In M) ∅

namespace Filling

/-- If the filling posets of size at most `ℵ₁` have filters which meet `ℵ₁` given dense sets, then
Martin's axiom for filling posets holds. -/
theorem fillingMartinAxiomIn_of_forcingPoset {N : Set ZFSet.{u}} [TransitiveModel N]
    {f : ZFSet.{u}} (hf : f ∈ N)
    (hff : ZFSet.IsFunc (ZFSet.prod (aleph1In N) ZFSet.omega) ZFSet.omega f)
    (hfill : Fills N (aleph1In N) f)
    (hMA : ∀ Q : ForcingPoset N, HasInjectionIn N Q.P (aleph1In N) →
      FillsRel N (aleph1In N) f Q.P Q.le → ∀ 𝒟 ∈ N, HasInjectionIn N 𝒟 (aleph1In N) →
        (∀ D ∈ 𝒟, Q.IsDense D) → ∃ H ∈ N, H ⊆ Q.P ∧ Q.one ∈ H ∧
          (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
          (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D) :
    FillingMartinAxiomIn N := by
  have h1 := aleph1In_mem (M := N)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨f, hf, fun ξ hξ n hn ↦ ?_, fun S hS hu k hk ↦ ?_, fun X hX hP hF D hD hd ↦ ?_⟩
  · obtain ⟨v, hv, h⟩ := hff.2 _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩)
    exact ⟨v, (ZFSet.pair_mem_prod.mp (hff.1 hv)).2, hv, fun v' _ h' ↦ h v' h'⟩
  · obtain ⟨n, hn, hkn, h⟩ := hfill (ZFSet.sep (· ∈ S) (aleph1In N))
      (sep_mem_of_definable (((PureDelta0.mem 0 1).toDefinable1 (M := N) [S]
        (by simp [hS])).of_iff fun _ _ ↦ Iff.rfl) h1) ZFSet.sep_subset (fun γ hγ ↦ by
          obtain ⟨ξ, hξ, hξS, hγξ⟩ := hu γ hγ
          exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, hξS⟩, hγξ⟩) k hk
    refine ⟨n, hn, hkn, fun v hv ↦ ?_⟩
    obtain ⟨ξ, hξ, hval⟩ := h v hv
    exact ⟨ξ, (ZFSet.mem_sep.mp hξ).1, (ZFSet.mem_sep.mp hξ).2, hval⟩
  · have hR : Definable2 N (fun p q ↦ ZFSet.pair p q ∈ X) :=
      ((PureDelta0.pair_mem 0 1 2).toDefinable2 (M := N) [X] (by simp [hX])).of_iff
        fun _ _ ↦ Iff.rfl
    let Q : ForcingPoset N :=
      { P := aleph1In N
        le := ZFSet.pairSep (fun p q ↦ ZFSet.pair p q ∈ X) (aleph1In N) (aleph1In N)
        one := ∅
        P_mem := h1
        le_mem := pairSep_mem hR h1 h1
        one_mem := trans h1 h0
        one_mem_P := h0
        le_subset := pairSep_subset
        le_refl := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, hp, hP.1 p hp⟩
        le_trans := fun p q r hpq hqr ↦ by
          obtain ⟨hp, hq, h⟩ := pair_mem_pairSep.mp hpq
          obtain ⟨-, hr, h'⟩ := pair_mem_pairSep.mp hqr
          exact pair_mem_pairSep.mpr ⟨hp, hr, hP.2.1 p hp q hq r hr h h'⟩
        le_one := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, h0, hP.2.2 p hp⟩ }
    have hle {p q : ZFSet.{u}} : Q.Le p q ↔ p ∈ aleph1In N ∧ q ∈ aleph1In N ∧
      ZFSet.pair p q ∈ X := pair_mem_pairSep
    have hDd : Definable2 N (fun p q ↦ ZFSet.pair p q ∈ D) :=
      ((PureDelta0.pair_mem 0 1 2).toDefinable2 (M := N) [D] (by simp [hD])).of_iff
        fun _ _ ↦ Iff.rfl
    obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hm⟩ := exists_dense_family Q hDd fun γ hγ ↦
      fun p hp ↦ by
        obtain ⟨q, hq, hqD, hqp⟩ := hd γ hγ p hp
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, hqD⟩, hle.mpr ⟨hq, hp, hqp⟩⟩
    obtain ⟨H, hH, hHP, -, -, hdir, hHD⟩ := hMA Q (hasInjectionIn_refl h1)
      (fun W hW _ hu k hk ↦ by
        obtain ⟨n, hn, hkn, ζ, hζ, h⟩ := hF W hW hu k hk
        refine ⟨n, hn, hkn, ζ, hζ, fun v hv ↦ ?_⟩
        obtain ⟨ξ, hξ, η, hη, hW, hval, hX⟩ := h v hv
        exact ⟨ξ, hξ, η, hη, hW, hval, hle.mpr ⟨hζ, hη, hX⟩⟩) 𝒟 h𝒟 h𝒟i h𝒟d
    refine ⟨H, hH, fun p _ hp q _ hq ↦ ?_, fun γ hγ ↦ ?_⟩
    · obtain ⟨s, hs, hsp, hsq⟩ := hdir p hp q hq
      exact ⟨s, hHP hs, hs, (hle.mp hsp).2.2, (hle.mp hsq).2.2⟩
    · obtain ⟨q, hq, hqD⟩ := hHD _ (hm γ hγ)
      exact ⟨q, hHP hq, hq, (ZFSet.mem_sep.mp hqD).2⟩

end Filling

/-- There is a model with Martin's axiom for filling posets and for `σ`-centred posets and
continuum `ℵ₂`, without Souslin trees, in which Martin's axiom fails at `ℵ₁`. -/
theorem exists_ctm_fillingMartinAxiom :
    ∃ N : CTM.{u}, FillingMartinAxiomIn N.carrier ∧ MartinAxiomSigmaCentredIn N.carrier ∧
      ¬ ExistsBinarySouslinTreeIn N.carrier ∧ ¬ MartinAxiomAleph1In N.carrier ∧
      ¬ CHIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨f, hf, hff, hfill, hrec⟩ := Filling.exists_fills_of_chIn (gchIn_implies_chIn hGCH)
  have hfi := isFunction_of_isFunc hff
  obtain ⟨book, hb, hbf, hbs, hhit⟩ :=
    FilteredBook.exists_book hGCH (Filling.definable_stageFills hf)
  have hs := Filling.fillsRel_fsIter hb hbf hfi hfill hbs
  let P := FilteredBook.final M hb hbf
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ _
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hfN : f ∈ N.carrier := subset_genericExtension P hG.one_mem hf
  have hNf : Filling.Fills N.carrier (aleph1In N.carrier) f :=
    h1 ▸ Filling.fills_of_fillsRel M P aleph1In_mem hf (hs _ (ZFSet.mem_insert _ _)) hG
  have hMA (Q : ForcingPoset N.carrier) (hQ : HasInjectionIn N.carrier Q.P (aleph1In N.carrier))
      (hQf : Filling.FillsRel N.carrier (aleph1In N.carrier) f Q.P Q.le) (𝒟 : ZFSet.{u})
      (h𝒟 : 𝒟 ∈ N.carrier) (h𝒟i : HasInjectionIn N.carrier 𝒟 (aleph1In N.carrier))
      (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) := Filling.exists_filter hb hbf hf hfi hs hhit hG Q
        (h1 ▸ hQ) (h1 ▸ hQf) h𝒟 (h1 ▸ h𝒟i) h𝒟d
  have hsc : b3MAaleph1SigmaCentred N.carrier := fun Q hQs hQ 𝒟 h𝒟 h𝒟i h𝒟d ↦
    hMA Q hQ (Filling.fillsRel_of_isSigmaCentredIn hNf hQs) 𝒟 h𝒟 h𝒟i h𝒟d
  have hST : ¬ ExistsBinarySouslinTreeIn N.carrier := by
    rintro ⟨T, hTN, hT⟩
    obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hno⟩ := hT.exists_not_filter hTN
    obtain ⟨H, hH, hHT, -, -, hHd, hHm⟩ := hMA (b3SouslinTreePoset T hTN hT)
      (souslinTree_empty_and_inj hTN hT).2 (Filling.fillsRel_souslinTree N hfN hNf hTN hT)
      𝒟 h𝒟 h𝒟i h𝒟d
    exact hno H hH hHT hHd hHm
  have hCH : ¬ CHIn N.carrier := fun h ↦
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hsc
      (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn N.carrier (aleph2In N.carrier) (powersetIn N.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH
  obtain ⟨h3, h4, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  have hc : ContinuumEqAleph2In N.carrier := ⟨h2, h3⟩
  exact ⟨N, Filling.fillingMartinAxiomIn_of_forcingPoset hfN (h1.symm ▸ hff) hNf hMA,
    b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hsc hc, hST,
    Filling.not_martinAxiomAleph1In hfN hfi hNf (h1 ▸ hrec), hCH, hc,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h4 h2⟩

/-- Martin's axiom for filling posets holds in some model with `𝔱 > ℵ₁` and without Souslin trees
in which `MA(ℵ₁)` fails. -/
theorem exists_ctm_fillingMartinAxiom_largeTowerNumber :
    ∃ N : CTM.{u}, FillingMartinAxiomIn N.carrier ∧ ¬ TowerNumberEqAleph1In N.carrier ∧
      (UniverseProfile.largeTowerNumber true).Holds N.carrier := by
  obtain ⟨N, hF, hsc, hST, hMA, hCH, -, -⟩ := exists_ctm_fillingMartinAxiom.{u}
  have ht : ¬ TowerNumberEqAleph1In N.carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
        (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hsc))
  exact ⟨N, hF, ht, UniverseProfile.holds_largeTowerNumber ht
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hsc hCH) hMA true
      (by simp [hST])⟩

end TopologyByExample.Forcing
