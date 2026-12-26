/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Tame
public import TopologyByExample.Forcing.ProperModels.Reals
public import TopologyByExample.Forcing.JointProfiles.Localize
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement

/-!
# Reals added late in an iteration, and the slalom property

The invariants of the last model of a countable support iteration of length `ω₂` whose iterands are
proper, which has the `ℵ₂`-chain condition and satisfies CH at every stage before the last.
Cofinally many Cohen reals give `cov(ℳ) > ℵ₁`, dominating reals give `𝔟 > ℵ₁`, unbounded reals give
`𝔡 > ℵ₁` and unsplit reals give `𝔰 > ℵ₁`. If the old reals become meagre cofinally often, then
`non(ℳ) > ℵ₁`. If all iterands have the Laver property and `𝔡 = ℵ₁`, then the slalom property holds.
The proofs are those for iterands with the isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {M : CTM.{u}}
variable {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hAll : Tame spec)
  (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include hAll

/-- **Catching small families.** Let `𝒜` be a family of at most `ℵ₁` subsets of a small set of
the ground model. If iterands with the property `Φ` occur cofinally, then one of them is used over
a model which contains all members of `𝒜`. -/
theorem Tame.exists_catch (hΦ : Cofinally spec Φ) {a 𝒜 : ZFSet.{u}} (ha : a ∈ M.carrier)
    (ha1 : HasInjectionIn M.carrier a (aleph1In M.carrier)) (h𝒜 : 𝒜 ∈ (M.extend _ hG).carrier)
    (hs : ∀ X ∈ 𝒜, X ⊆ a)
    (hi : HasInjectionIn (M.extend _ hG).carrier 𝒜 (aleph1In (M.extend _ hG).carrier)) :
    ∃ (N : CTM.{u}) (Q : ForcingPoset N.carrier), Φ N Q ∧ (∀ X ∈ 𝒜, X ∈ N.carrier) ∧
      ∃ H, ∃ hH : IsGeneric Q H, (N.extend Q hH).carrier ⊆ (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  obtain ⟨e, he, hei⟩ := hi
  replace he : e ∈ N := he
  replace h𝒜 : 𝒜 ∈ N := h𝒜
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have e1 : aleph1In N = aleph1In M.carrier := hAll.alephNatIn_eq hG 1
  have hp := prod_mem h1 ha
  let X := ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In M.carrier, ∃ n ∈ a, z = ZFSet.pair ξ n ∧
    ∃ x ∈ 𝒜, ZFSet.pair x ξ ∈ e ∧ n ∈ x) (ZFSet.prod (aleph1In M.carrier) a)
  have hX : X ∈ N := by
    have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ∃ n ∈ ρ 2,
        ρ 0 = ZFSet.pair ξ n ∧ ∃ x ∈ ρ 3, ZFSet.pair x ξ ∈ ρ 4 ∧ n ∈ x) :=
      .bex 1 (.bex 3 ((PureDelta0.isPair 1 0 2).and
        (.bex 5 ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.mem 1 0)))))
    exact sep_mem_of_definable ((hR.toDefinable1 (M := N) [aleph1In M.carrier, a, 𝒜, e]
      (by simp [hsub h1, hsub ha, h𝒜, he])).of_iff fun _ _ ↦ Iff.rfl) (hsub hp)
  obtain ⟨α, hα, hαX⟩ := exists_stage_of_subset (hAll.aleph2CC) hG hp
    (hasInjectionIn_trans hp (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map h1 ha h1 h1 (hasInjectionIn_refl h1) ha1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
    hX ZFSet.sep_subset
  obtain ⟨β, hβ, hαβ, h⟩ := hΦ α hα
  obtain ⟨H, hH, hle⟩ := exists_step hG hβ
  refine ⟨_, _, h hβ _ (generic_upTo hG hβ), fun x hx ↦ ?_, H, hH, hle⟩
  have : TransitiveModel (M.extend _ (generic_upTo hG hβ)).carrier :=
    (M.extend _ (generic_upTo hG hβ)).model
  have hMK : M.carrier ⊆ (M.extend _ (generic_upTo hG hβ)).carrier :=
    subset_genericExtension _ (generic_upTo hG hβ).one_mem
  obtain ⟨ξ, hξ, -⟩ := hei.1.2 x hx
  have hξ1 : ξ ∈ aleph1In M.carrier := e1 ▸ (ZFSet.pair_mem_prod.mp (hei.1.1 hξ)).2
  have hxe : x = ZFSet.sep (fun n ↦ ZFSet.pair ξ n ∈ X) a := by
    ext n
    rw [ZFSet.mem_sep]
    constructor
    · intro hn
      have hna := hs x hx hn
      exact ⟨hna, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hna⟩, ξ, hξ1, n, hna, rfl, x, hx,
        hξ, hn⟩⟩
    · rintro ⟨-, h⟩
      obtain ⟨-, _, -, _, -, h, y, hy, hyξ, hny⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact hei.2 x hx y hy ξ (ZFSet.pair_mem_prod.mp (hei.1.1 hξ)).2 hξ hyξ ▸ hny
  rw [hxe]
  exact sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 [ξ, X]
    (by simp [hMK (trans h1 hξ1), hαX β hβ hαβ])).of_iff fun _ _ ↦ Iff.rfl) (hMK ha)

omit hAll in
private theorem small_of_countable {a : ZFSet.{u}} (ha : a ∈ M.carrier)
    (hc : IsCountableIn M.carrier a) : HasInjectionIn M.carrier a (aleph1In M.carrier) :=
  hasInjectionIn_trans ha omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))

/-- The version of `Tame.exists_catch` for families of functions on the natural numbers. -/
private theorem Tame.catch_funs (hΦ : Cofinally spec Φ) {F : ZFSet.{u}}
    (hF : F ∈ (M.extend _ hG).carrier) (hs : F ⊆ omegaFunsIn (M.extend _ hG).carrier)
    (hi : HasInjectionIn (M.extend _ hG).carrier F (aleph1In (M.extend _ hG).carrier)) :
    ∃ (N : CTM.{u}) (Q : ForcingPoset N.carrier), Φ N Q ∧ F ⊆ omegaFunsIn N.carrier ∧
      ∃ H, ∃ hH : IsGeneric Q H, (N.extend Q hH).carrier ⊆ (M.extend _ hG).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨N, Q, hΦ, hN, h⟩ := hAll.exists_catch hG hΦ (prod_mem hw hw)
    (small_of_countable (prod_mem hw hw) hasInjectionIn_omega_prod_omega) hF
    (fun f hf ↦ (mem_omegaFunsIn.mp (hs hf)).2.1) hi
  exact ⟨N, Q, hΦ, fun f hf ↦ mem_omegaFunsIn.mpr ⟨hN f hf, (mem_omegaFunsIn.mp (hs hf)).2⟩, h⟩

/-- **Cofinally many Cohen reals** give `cov(ℳ) > ℵ₁`. -/
theorem Tame.not_meagreCovering (h : Cofinally spec AddsCohen) :
    ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨ℱ, hℱ, hi, hn, hc⟩
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.exists_catch hG h rndBinSeqs_mem
    (small_of_countable rndBinSeqs_mem isCountableIn_rndBinSeqs) hℱ (fun T hT ↦ (hn T hT).1) hi
  obtain ⟨c, hcr, hav⟩ := hΦ H hH
  obtain ⟨hcN, hcf⟩ := mem_cantorRealsIn.mp hcr
  obtain ⟨T, hT, h⟩ := hc c (mem_cantorRealsIn.mpr ⟨hsub hcN, hcf⟩)
  exact hav T (hN T hT) (hn T hT) h

/-- **Cofinally many dominating reals** give `𝔟 > ℵ₁`. -/
theorem Tame.not_bounding (h : Cofinally spec AddsDominating) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨F, hF, hi, hs, hu⟩
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.catch_funs hG h hF hs hi
  obtain ⟨g, hg, hd⟩ := hΦ H hH
  obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨f, hf, hn⟩ := hu g (mem_omegaFunsIn.mpr ⟨hsub hgN, hgf⟩)
  exact hn (hd f (hN hf))

/-- **Cofinally many unbounded reals** give `𝔡 > ℵ₁`. -/
theorem Tame.not_dominating (h : Cofinally spec AddsUnbounded) :
    ¬ DominatingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨F, hF, hi, hs, hd⟩
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.catch_funs hG h hF hs hi
  obtain ⟨g, hg, hu⟩ := hΦ H hH
  obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨f, hf, hn⟩ := hd g (mem_omegaFunsIn.mpr ⟨hsub hgN, hgf⟩)
  exact hu f (hN hf) hn

/-- **Cofinally many unsplit reals** give `𝔰 > ℵ₁`. -/
theorem Tame.not_splitting (h : Cofinally spec AddsUnsplit) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨𝒮, h𝒮, hinf, hi, hsp⟩
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.exists_catch hG h hw
    (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1)) h𝒮 (fun S hS ↦ (hinf S hS).1) hi
  obtain ⟨A, hA, hAi, hn⟩ := hΦ H hH
  obtain ⟨S, hS, h⟩ := hsp A ((mem_powersetIn omega_mem).mpr ⟨hsub hA, hAi.1⟩) hAi
  exact hn S (hN S hS) h

/-- **If the old reals become meagre cofinally often**, then `non(ℳ) > ℵ₁`. -/
theorem Tame.not_meagreUniformity (h : Cofinally spec MakesMeagre) :
    ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨X, hX, hi, hs, hn⟩
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2 : zfNat.{u} 2 ∈ M.carrier := trans hw (zfNat_mem_omega 2)
  have hsm : HasInjectionIn M.carrier (ZFSet.prod ZFSet.omega (zfNat.{u} 2)) ZFSet.omega :=
    hasInjectionIn_trans (prod_mem hw h2) (prod_mem hw hw) hw
      (hasInjectionIn_of_subset (prod_mem hw h2) fun z hz ↦ by
        obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr
          ⟨hi, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩)
      hasInjectionIn_omega_prod_omega
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.exists_catch hG h (prod_mem hw h2)
    (small_of_countable (prod_mem hw h2) hsm) hX
    (fun x hx ↦ (mem_cantorRealsIn.mp (hs hx)).2.1) hi
  obtain ⟨ℱ, hℱ, ⟨f, hf, hfi⟩, hnd, hcov⟩ := hΦ H hH
  obtain ⟨x, hx, hxT⟩ := hn ℱ (hsub hℱ) ⟨f, hsub hf, hfi⟩ hnd
  obtain ⟨T, hT, h⟩ := hcov x
    (mem_cantorRealsIn.mpr ⟨hN x hx, (mem_cantorRealsIn.mp (hs hx)).2⟩)
  exact hxT T hT h

end TopologyByExample.Forcing.ProperIteration

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit ProperIteration
open PartitionForcing hiding generic_upTo upTo_subset iter_aleph1

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- A family of at most `ℵ₁` subsets of a small set of the ground model belongs to the models of
all late enough stages. -/
theorem _root_.TopologyByExample.Forcing.ProperIteration.Tame.exists_stage_family (hAll : Tame S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {a F : ZFSet.{u}}
    (ha : a ∈ M.carrier) (ha1 : HasInjectionIn M.carrier a (aleph1In M.carrier))
    (hF : F ∈ (M.extend _ hG).carrier) (hs : ∀ X ∈ F, X ⊆ a)
    (hi : HasInjectionIn (M.extend _ hG).carrier F (aleph1In (M.extend _ hG).carrier)) :
    ∃ α ∈ aleph2In M.carrier, ∀ β (hβ : β ∈ aleph2In M.carrier), α ⊆ β →
      F ∈ (M.extend _ (generic_upTo hG hβ)).carrier := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  rcases ZFSet.eq_empty_or_nonempty F with rfl | ⟨f₀, hf₀⟩
  · exact ⟨_, aleph1In_mem_aleph2In, fun β hβ _ ↦ empty_mem _⟩
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hF (hsub h1) hf₀
    (iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG ▸ hi)
  have hei := isFunction_of_isFunc hef
  have hp := prod_mem h1 ha
  have haG := hsub ha
  have h1G := hsub h1
  let X := ZFSet.pairSep (fun ξ n ↦ ∃ x ∈ F, ZFSet.pair ξ x ∈ e ∧ n ∈ x) (aleph1In M.carrier) a
  have hX : X ∈ (M.extend _ hG).carrier := pairSep_mem (by zfdef) h1G haG
  have hXs : X ⊆ ZFSet.prod (aleph1In M.carrier) a := fun z hz ↦ by
    obtain ⟨ξ, hξ, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩
  obtain ⟨α, hα, hαX⟩ := exists_stage_of_subset (hAll.aleph2CC) hG hp
    (hasInjectionIn_trans hp (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map h1 ha h1 h1 (hasInjectionIn_refl h1) ha1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
    hX hXs
  refine ⟨α, hα, fun β hβ hαβ ↦ ?_⟩
  have hK := generic_upTo hG hβ
  have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hXK := hαX β hβ hαβ
  have haK := hMK ha
  have h1K := hMK h1
  have hsec {ξ f} (hξ : ZFSet.pair ξ f ∈ e) : ∀ n ∈ a, n ∈ f ↔ ZFSet.pair ξ n ∈ X := by
    obtain ⟨hξ1, hfF⟩ := ZFSet.pair_mem_prod.mp (hef.1 hξ)
    refine fun n hn ↦ ⟨fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, hξ1, _, hn, rfl, f, hfF, hξ, h⟩,
      fun h ↦ ?_⟩
    obtain ⟨_, -, _, -, heq, y, -, hy, hny⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact hei.2 _ _ _ hy hξ ▸ hny
  let F' := ZFSet.sep (fun f ↦ ∃ ξ ∈ aleph1In M.carrier, ∀ n ∈ a, n ∈ f ↔ ZFSet.pair ξ n ∈ X)
    (TransitiveModel.powersetIn (M.extend _ hK).carrier a)
  have hF' : F' ∈ (M.extend _ hK).carrier := sep_mem_of_definable (by zfdef) (powersetIn_mem haK)
  suffices F = F' from this ▸ hF'
  ext f
  constructor
  · intro hf
    obtain ⟨ξ, hξ, hξf⟩ := hes f hf
    have hξK := trans h1K hξ
    have hfe : f = ZFSet.sep (fun n ↦ ZFSet.pair ξ n ∈ X) a := ZFSet.ext fun n ↦ by
      rw [ZFSet.mem_sep]
      exact ⟨fun hn ↦ ⟨hs f hf hn, (hsec hξf n (hs f hf hn)).mp hn⟩,
        fun hn ↦ (hsec hξf n hn.1).mpr hn.2⟩
    exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn haK).mpr
      ⟨hfe ▸ sep_mem_of_definable (by zfdef) haK, hs f hf⟩, ξ, hξ, hsec hξf⟩
  · intro hf
    obtain ⟨hf, ξ, hξ, h⟩ := ZFSet.mem_sep.mp hf
    have hfa := ((mem_powersetIn haK).mp hf).2
    obtain ⟨f', hf', -⟩ := hef.2 ξ hξ
    have hfF := (ZFSet.pair_mem_prod.mp (hef.1 hf')).2
    have : f = f' := ZFSet.ext fun n ↦
      ⟨fun hn ↦ (hsec hf' n (hfa hn)).mpr ((h n (hfa hn)).mp hn),
        fun hn ↦ (h n (hs f' hfF hn)).mpr ((hsec hf' n (hs f' hfF hn)).mp hn)⟩
    exact this ▸ hfF

/-- **The slalom property in iterations.** Over a model of the continuum hypothesis, let the
iterands of a countable support iteration of length `ω₂` satisfy the isomorphism condition and have
the Laver property. If `𝔡 = ℵ₁` in the last model, then the slalom property holds there. -/
theorem AllLaver.slalomPropertyIn_of_tame (hS : AllLaver S) (hAll : Tame S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier) :
    SlalomPropertyIn (M.extend _ hG).carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hww := prod_mem hω hω
  obtain ⟨D, hD, hD1, hDs, hDd⟩ := hd
  obtain ⟨β, hβ, hDβ⟩ := hAll.exists_stage_family hG hww
    (hasInjectionIn_trans hww hω aleph1In_mem hasInjectionIn_omega_prod_omega
      (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1))) hD
    (fun f hf ↦ (mem_omegaFunsIn.mp (hDs hf)).2.1) hD1
  replace hDβ := hDβ β hβ fun _ h ↦ h
  have hK := generic_upTo hG hβ
  have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
  have hloc : Localizes M.carrier (M.extend _ hK).carrier (M.extend _ hG).carrier :=
    laver_iteration hAll.proper hS _ (ZFSet.mem_insert _ _) β (ZFSet.mem_insert_of_mem _ hβ)
      (isOrdinal_aleph2In.isTransitive _ hβ) G hG
  refine hloc.slalomPropertyIn (upTo_subset hG hβ) (subset_genericExtension _ hK.one_mem)
    (hAll.ch hβ hK)
    ((iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG).trans
      (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK).symm) fun f hf ↦ ?_
  obtain ⟨r, hr, hfr⟩ := hDd f hf
  exact ⟨r, mem_omegaFunsIn.mpr ⟨TransitiveModel.trans hDβ hr, (mem_omegaFunsIn.mp (hDs hr)).2⟩,
    hfr⟩

end TopologyByExample.Forcing.ProperPreservation
