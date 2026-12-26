/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeMASplitting.Cohen
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.HechlerIteration.Ground
import all TopologyByExample.Forcing.Examples.LargeMAModel
import all TopologyByExample.Forcing.HechlerIteration.Ground

/-!
# A small splitting family in the large-continuum iteration

Forcing with the finite-support iteration of length `ℵ_{ω+1}` of
`TopologyByExample.Forcing.Examples.LargeMAModel` gives a model with a splitting family of size
at most `ℵ₂` (`LargeMASplitting.splittingNumberLeAleph2In`). Any `ℵ₂` of the Cohen reals added at
the stages in `exists_cohen` form such a family.

If an infinite set `x` of the extension is not split by the real added at `ξ`, some condition
forces that a tail of `x` avoids that real or its complement (`exists_good`). By `narrow` this
happens for at most `ℵ₁` stages `ξ` for each tail, hence for at most `ℵ₁` stages altogether.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- `𝔰 ≤ ℵ₂` in `M`: a splitting family of size at most `ℵ₂` belongs to `M`. -/
def SplittingNumberLeAleph2In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ 𝒮 ∈ M, (∀ S ∈ 𝒮, IsInfiniteSubOmega S) ∧ HasInjectionIn M 𝒮 (aleph2In M) ∧
    ∀ A ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega A →
      ∃ S ∈ 𝒮, IsInfiniteSubOmega (A ∩ S) ∧ IsInfiniteSubOmega (A \ S)

namespace LargeMASplitting

/-- A set that is at least as large as `ℵ₂` has a subset of size exactly `ℵ₂`. -/
theorem exists_subset_aleph2 {V : Set ZFSet.{u}} [TransitiveModel V] {S : ZFSet.{u}}
    (h : HasInjectionIn V (aleph2In V) S) :
    ∃ S' ∈ V, S' ⊆ S ∧ ¬ IsSmall V S' ∧ HasInjectionIn V S' (aleph2In V) := by
  obtain ⟨g, hg, hgf, hgi⟩ := h
  have h2 := aleph2In_mem (M := V)
  have hr := ran_mem hg
  have hsub : ran g ⊆ S := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hgf.1 hx)).2
  have hf : ZFSet.IsFunc (aleph2In V) (ran g) g := by
    refine ⟨fun z hz ↦ ?_, hgf.2⟩
    obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
  refine ⟨ran g, hr, hsub, fun hs ↦ ?_, hasInjectionIn_of_hasSurjectionIn hr h2 ⟨g, hg, hf,
    fun y hy ↦ ?_⟩⟩
  · exact not_hasInjectionIn_aleph2In_aleph1In (hasInjectionIn_trans h2 hr aleph1In_mem
      ⟨g, hg, hf, fun x hx x' hx' y hy ↦ hgi x hx x' hx' y (hsub hy)⟩ hs)
  · obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hgf.1 hx)).1, hx⟩

variable (M : CTM.{u}) {book : ZFSet.{u}} (hB : book ∈ M.carrier)
  (hF : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)

/-- If an infinite set named by `X` avoids the set given by `W` and the generic value at `ξ`, some
condition is good. -/
theorem exists_good {G : Set ZFSet.{u}} {α X W ξ : ZFSet.{u}} (hα : IsStage M.carrier α)
    (hG : IsGeneric (lmaIterPoset M.carrier book hB hF α hα) G) (hX : X ∈ M.carrier)
    (hW : W ∈ M.carrier) (hξ : ξ ∈ M.carrier)
    (hi : ∀ k ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, k ∈ m ∧ ∃ t ∈ G, ZFSet.pair m t ∈ X)
    (ha : ∀ m ∈ ZFSet.omega.{u}, ∀ p ∈ G, ZFSet.pair m p ∈ X → ∀ q ∈ G, ∀ η ∈ aleph1In M.carrier,
      ZFSet.pair m η ∈ W → ZFSet.pair ξ η ∉ q) :
    ∃ p ∈ fsDomain M.carrier α,
      Good (aleph1In M.carrier) (fsDomain M.carrier α) (lmaIterLe M.carrier book α) X W p ξ := by
  let P := lmaIterPoset M.carrier book hB hF α hα
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP : fsDomain M.carrier α ∈ M.carrier := P.P_mem
  have hle : lmaIterLe M.carrier book α ∈ M.carrier := P.le_mem
  let D₁ := ZFSet.sep (fun p ↦ Inf (fsDomain M.carrier α) (lmaIterLe M.carrier book α) X p ∨
    ∃ k ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, k ∈ m → ∀ r ∈ fsDomain M.carrier α,
      ZFSet.pair r p ∈ lmaIterLe M.carrier book α → ∀ t ∈ fsDomain M.carrier α,
        ZFSet.pair m t ∈ X → ZFSet.pair r t ∉ lmaIterLe M.carrier book α) (fsDomain M.carrier α)
  let D₂ := ZFSet.sep (fun p ↦ Avoid (aleph1In M.carrier) (fsDomain M.carrier α)
      (lmaIterLe M.carrier book α) X W p ξ ∨
    ∃ m ∈ ZFSet.omega.{u}, ∃ t ∈ fsDomain M.carrier α, ZFSet.pair m t ∈ X ∧
      ZFSet.pair p t ∈ lmaIterLe M.carrier book α ∧ ∃ η ∈ aleph1In M.carrier,
        ZFSet.pair m η ∈ W ∧ ZFSet.pair ξ η ∈ p) (fsDomain M.carrier α)
  have hD₁ : D₁ ∈ M.carrier := sep_mem_of_definable (by unfold Inf; zfdef) hP
  have hD₂ : D₂ ∈ M.carrier := sep_mem_of_definable (by unfold Avoid; zfdef) hP
  obtain ⟨p₁, hp₁G, hp₁⟩ := hG.meets_dense D₁ hD₁ fun p hp ↦ by
    by_cases h : Inf (fsDomain M.carrier α) (lmaIterLe M.carrier book α) X p
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inl h⟩, P.le_refl p hp⟩
    · unfold Inf at h
      push Not at h
      obtain ⟨q, hq, hqp, k, hk, hn⟩ := h
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr ⟨k, hk, fun m hm hkm r hr hrq t ht hmt ↦
        hn m hm hkm r hr hrq t ht hmt⟩⟩, hqp⟩
  obtain ⟨p₂, hp₂G, hp₂⟩ := hG.meets_dense D₂ hD₂ fun p hp ↦ by
    by_cases h : Avoid (aleph1In M.carrier) (fsDomain M.carrier α)
      (lmaIterLe M.carrier book α) X W p ξ
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inl h⟩, P.le_refl p hp⟩
    · unfold Avoid at h
      push Not at h
      obtain ⟨m, hm, t, ht, hmt, r, hr, hrp, hrt, η, hη, hmη, hξr⟩ := h
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr ⟨m, hm, t, ht, hmt, hrt, η, hη, hmη, hξr⟩⟩, hrp⟩
  have hinf := (ZFSet.mem_sep.mp hp₁).2.resolve_right fun ⟨k, hk, hn⟩ ↦ by
    obtain ⟨m, hm, hkm, t, ht, hmt⟩ := hi k hk
    obtain ⟨r, hr, hr₁, hr₂⟩ := hG.directed hp₁G ht
    exact hn m hm hkm r (hG.subset hr) hr₁ t (hG.subset ht) hmt hr₂
  have hav := (ZFSet.mem_sep.mp hp₂).2.resolve_right fun ⟨m, hm, t, ht, hmt, hle, η, hη, hmη, h⟩ ↦
    ha m hm t (hG.upward hp₂G ht hle) hmt p₂ hp₂G η hη hmη h
  obtain ⟨r, hr, hr₁, hr₂⟩ := hG.directed hp₁G hp₂G
  exact ⟨r, hG.subset hr, fun q hq hqr ↦ hinf q hq (Le.trans hα hqr hr₁),
    fun m hm t ht hmt q hq hqr ↦ hav m hm t ht hmt q hq (Le.trans hα hqr hr₂)⟩

/-- Only a small set of indices has a good condition, for one of two relations, for some tail of a
name. -/
theorem isSmall_tails {S W W' X T : ZFSet.{u}}
    (hN : Narrow M.carrier book S W (lmaLambda M.carrier)) (hW : W ∈ M.carrier)
    (hN' : Narrow M.carrier book S W' (lmaLambda M.carrier)) (hW' : W' ∈ M.carrier)
    (hX : X ∈ M.carrier) (hT : T ∈ M.carrier) (hTS : T ⊆ S) (hTL : T ⊆ lmaLambda M.carrier)
    (h : ∀ ξ ∈ T, ∃ k ∈ ZFSet.omega.{u}, ∃ p ∈ fsDomain M.carrier (lmaLambda M.carrier),
      Good (aleph1In M.carrier) (fsDomain M.carrier (lmaLambda M.carrier))
        (lmaIterLe M.carrier book (lmaLambda M.carrier))
        (ZFSet.pairSep (fun m t ↦ k ∈ m ∧ ZFSet.pair m t ∈ X) ZFSet.omega
          (fsDomain M.carrier (lmaLambda M.carrier))) W p ξ ∨
      Good (aleph1In M.carrier) (fsDomain M.carrier (lmaLambda M.carrier))
        (lmaIterLe M.carrier book (lmaLambda M.carrier))
        (ZFSet.pairSep (fun m t ↦ k ∈ m ∧ ZFSet.pair m t ∈ X) ZFSet.omega
          (fsDomain M.carrier (lmaLambda M.carrier))) W' p ξ)
    (hle : lmaIterLe M.carrier book (lmaLambda M.carrier) ∈ M.carrier) :
    IsSmall M.carrier T := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP := fsDomain_mem (M := M.carrier) lmaLambda_mem
  have hgood := definable3_good h1 hP hle hW
  have hgood' := definable3_good h1 hP hle hW'
  have hprod := prod_mem hw hP
  have hpow := powersetIn_mem hprod
  let Y (k : ZFSet.{u}) := ZFSet.pairSep (fun m t ↦ k ∈ m ∧ ZFSet.pair m t ∈ X) ZFSet.omega.{u}
    (fsDomain M.carrier (lmaLambda M.carrier))
  have hY {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) : Y k ∈ M.carrier := by
    have hkV := trans hw hk
    exact pairSep_mem (by zfdef) hw hP
  have hYs (k : ZFSet.{u}) : Y k ⊆ ZFSet.prod ZFSet.omega
      (fsDomain M.carrier (lmaLambda M.carrier)) := fun z hz ↦ by
    obtain ⟨m, hm, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hm, ht⟩
  have hYm {k m t : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u})
      (ht : t ∈ fsDomain M.carrier (lmaLambda M.carrier)) :
      ZFSet.pair m t ∈ Y k ↔ k ∈ m ∧ ZFSet.pair m t ∈ X := by
    constructor
    · intro h
      obtain ⟨m', -, t', -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨m, hm, t, ht, rfl, h⟩
  refine isSmall_of_cover (I := ZFSet.omega.{u}) (R := fun k ξ ↦
    ∃ Z ∈ powersetIn M.carrier (ZFSet.prod ZFSet.omega
        (fsDomain M.carrier (lmaLambda M.carrier))),
      (∀ m ∈ ZFSet.omega.{u}, ∀ t ∈ fsDomain M.carrier (lmaLambda M.carrier),
        ZFSet.pair m t ∈ Z ↔ k ∈ m ∧ ZFSet.pair m t ∈ X) ∧
      ∃ p ∈ fsDomain M.carrier (lmaLambda M.carrier),
        Good (aleph1In M.carrier) (fsDomain M.carrier (lmaLambda M.carrier))
          (lmaIterLe M.carrier book (lmaLambda M.carrier)) Z W p ξ ∨
        Good (aleph1In M.carrier) (fsDomain M.carrier (lmaLambda M.carrier))
          (lmaIterLe M.carrier book (lmaLambda M.carrier)) Z W' p ξ)
    hT hw (isSmall_of_countable hw isCountableIn_omega) (by zfdef [hgood, hgood']) (fun ξ hξ ↦ ?_)
    fun k hk U hU hUT hR ↦ ?_
  · obtain ⟨k, hk, p, hp, hg⟩ := h ξ hξ
    exact ⟨k, hk, Y k, (mem_powersetIn hprod).mpr ⟨hY hk, hYs k⟩,
      fun m hm t ht ↦ hYm hm ht, p, hp, hg⟩
  · have hYk := hY hk
    -- the part of `U` with good conditions for one relation
    have part {Q : ZFSet.{u}} (hNQ : Narrow M.carrier book S Q (lmaLambda M.carrier))
        (hQ : Q ∈ M.carrier) : ∃ T' ∈ M.carrier, IsSmall M.carrier T' ∧
          ∀ ξ ∈ U, ∀ p ∈ fsDomain M.carrier (lmaLambda M.carrier),
            Good (aleph1In M.carrier) (fsDomain M.carrier (lmaLambda M.carrier))
              (lmaIterLe M.carrier book (lmaLambda M.carrier)) (Y k) Q p ξ → ξ ∈ T' := by
      have hgQ := definable3_good h1 hP hle hQ
      have hT' : ZFSet.sep (fun ξ ↦ ∃ p ∈ fsDomain M.carrier (lmaLambda M.carrier),
          Good (aleph1In M.carrier) (fsDomain M.carrier (lmaLambda M.carrier))
            (lmaIterLe M.carrier book (lmaLambda M.carrier)) (Y k) Q p ξ) U ∈ M.carrier :=
        sep_mem_of_definable (by zfdef [hgQ]) hU
      refine ⟨_, hT', hNQ (Y k) hYk _ hT' fun ξ hξ ↦ ?_, fun ξ hξ p hp hg ↦
        ZFSet.mem_sep.mpr ⟨hξ, p, hp, hg⟩⟩
      obtain ⟨hξ, hg⟩ := ZFSet.mem_sep.mp hξ
      exact ⟨hTS (hUT hξ), hTL (hUT hξ), hg⟩
    obtain ⟨T₁, hT₁, hs₁, hc₁⟩ := part hN hW
    obtain ⟨T₂, hT₂, hs₂, hc₂⟩ := part hN' hW'
    refine IsSmall.union hU hT₁ hT₂ hs₁ hs₂ fun ξ hξ ↦ ?_
    obtain ⟨Z, hZ, he, p, hp, hg⟩ := hR ξ hξ
    have hZs := ((mem_powersetIn hprod).mp hZ).2
    obtain rfl : Z = Y k := by
      ext z
      constructor
      · intro hz
        obtain ⟨m, hm, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hZs hz)
        exact (hYm hm ht).mpr ((he m hm t ht).mp hz)
      · intro hz
        obtain ⟨m, hm, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hYs k hz)
        exact (he m hm t ht).mpr ((hYm hm ht).mp hz)
    exact hg.imp (hc₁ ξ hξ p hp) (hc₂ ξ hξ p hp)

/-- **The large-continuum iteration has a splitting family of size `ℵ₂`.** -/
theorem splittingNumberLeAleph2In
    (hH : ∀ F ∈ lmaNicePreorders M.carrier, ∀ α₀ ∈ lmaLambda M.carrier,
      ∃ α ∈ lmaLambda M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    SplittingNumberLeAleph2In (M.extend (lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier := by
  have hLs : IsStage M.carrier (lmaLambda M.carrier) := ZFSet.mem_insert _ _
  let P := lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier) hLs
  let N := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ N := fun _ hx ↦ subset_genericExtension P hG.one_mem hx
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hLV : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  obtain ⟨F, hFN, W₀, hW₀, W₁, hW₁, hdis, hcoh⟩ := exists_cohen M hB hF
  have hFV : F ∈ M.carrier := trans lmaNicePreorders_mem hFN
  have hbf := isFunction_of_isFunc hF
  have hbd := dom_eq_of_isFunc hF
  let S := ZFSet.sep (fun ξ ↦ ZFSet.pair ξ F ∈ book) (lmaLambda M.carrier)
  have hS : S ∈ M.carrier := sep_mem_of_definable (by zfdef) hLV
  have hSp : ∀ ξ ∈ S, ξ ∈ lmaLambda M.carrier ∧ apply book ξ = F := fun ξ hξ ↦
    ⟨(ZFSet.mem_sep.mp hξ).1, apply_eq_of_mem hbf (ZFSet.mem_sep.mp hξ).2⟩
  have hLS : HasInjectionIn M.carrier (lmaLambda M.carrier) S :=
    lma_unbounded_inj_lambda hS ZFSet.sep_subset fun α₀ hα₀ ↦ by
      obtain ⟨α, hα, h, he⟩ := hH F hFN α₀ hα₀
      exact ⟨α, ZFSet.mem_sep.mpr ⟨hα, he ▸ pair_apply_mem hbf (hbd.symm ▸ hα)⟩, h⟩
  have h2L : HasInjectionIn M.carrier (aleph2In M.carrier) (lmaLambda M.carrier) :=
    hasInjectionIn_of_subset aleph2In_mem fun _ h ↦ isOrdinal_lmaLambda.isTransitive _
      alephOmegaIn_mem_lmaLambda (alephNatIn_subset_alephOmegaIn 2 h)
  obtain ⟨S', hS', hS'S, hS'n, hS'2⟩ := exists_subset_aleph2
    (hasInjectionIn_trans aleph2In_mem hLV hS h2L hLS)
  have nar {W : ZFSet.{u}} (hWV : W ∈ M.carrier) (h : W = W₀ ∨ W = W₁) :
      Narrow M.carrier book S W (lmaLambda M.carrier) :=
    narrow hB hF hWV (hcoh S hSp W h).1 (fun α hα ↦ thin M hB hF hα (hcoh S hSp W h).2) _ hLs
  -- the Cohen reals in the extension
  have hGS := genericSet_mem_genericExtension P hG.toIsFilter
  let A := ZFSet.pairSep (fun ξ m ↦ ∃ p ∈ genericSet P G, ∃ η ∈ aleph1In M.carrier,
    ZFSet.pair m η ∈ W₁ ∧ ZFSet.pair ξ η ∈ p) S' ZFSet.omega.{u}
  have hA : A ∈ N := by
    have hGS' : genericSet P G ∈ N := hGS
    have h1' : aleph1In M.carrier ∈ N := hsub h1
    have hW' : W₁ ∈ N := hsub hW₁
    exact pairSep_mem (by zfdef) (hsub hS') (hsub hw)
  have hAm {ξ m : ZFSet.{u}} (hξ : ξ ∈ S') (hm : m ∈ ZFSet.omega.{u}) : ZFSet.pair ξ m ∈ A ↔
      ∃ p ∈ G, ∃ η ∈ aleph1In M.carrier, ZFSet.pair m η ∈ W₁ ∧ ZFSet.pair ξ η ∈ p := by
    constructor
    · intro h
      obtain ⟨ξ', -, m', -, he, p, hp, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨p, (mem_genericSet hG.subset).mp hp, h⟩
    · rintro ⟨p, hp, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨ξ, hξ, m, hm, rfl, p, (mem_genericSet hG.subset).mpr hp, h⟩
  -- each infinite set is split by one of them
  have split : ∀ x ∈ N, Hechler.Often (· ∈ x) → ∃ ξ ∈ S', Hechler.Cuts A ξ (· ∈ x) := by
    rintro x ⟨τ, hτ, hτn, rfl⟩ hx
    obtain ⟨B, hB', -, hBv⟩ := ccc_nice_antichain_map M P hw hτ hτn
    obtain ⟨hBV, hBf⟩ := (mem_funsIn hw (antichainsIn_mem P)).mp hB'
    have hBn := isFunction_of_isFunc hBf
    have hBd := dom_eq_of_isFunc hBf
    have hP : fsDomain M.carrier (lmaLambda M.carrier) ∈ M.carrier := P.P_mem
    have hleV : lmaIterLe M.carrier book (lmaLambda M.carrier) ∈ M.carrier := P.le_mem
    have hrB := ran_mem hBV
    let X := ZFSet.pairSep (fun m t ↦ ∃ C ∈ ran B, ZFSet.pair m C ∈ B ∧ t ∈ C) ZFSet.omega.{u}
      (fsDomain M.carrier (lmaLambda M.carrier))
    have hX : X ∈ M.carrier := pairSep_mem (by zfdef) hw hP
    have hXv {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u}) :
        m ∈ val G τ ↔ ∃ t ∈ G, ZFSet.pair m t ∈ X := by
      rw [hBv m hm G hG]
      have hp := pair_apply_mem hBn (hBd.symm ▸ hm)
      constructor
      · rintro ⟨t, ht, htG⟩
        exact ⟨t, htG, ZFSet.mem_pairSep.mpr ⟨m, hm, t, hG.subset htG, rfl, _,
          mem_ran.mpr ⟨m, hp⟩, hp, ht⟩⟩
      · rintro ⟨t, htG, h⟩
        obtain ⟨m', -, t', -, he, C, -, hC, ht⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨t, apply_eq_of_mem hBn hC ▸ ht, htG⟩
    let Y (k : ZFSet.{u}) := ZFSet.pairSep (fun m t ↦ k ∈ m ∧ ZFSet.pair m t ∈ X) ZFSet.omega.{u}
      (fsDomain M.carrier (lmaLambda M.carrier))
    have hY {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) : Y k ∈ M.carrier := by
      have hkV := trans hw hk
      exact pairSep_mem (by zfdef) hw hP
    have good {W ξ k : ZFSet.{u}} (hWV : W ∈ M.carrier) (hξ : ξ ∈ S') (hk : k ∈ ZFSet.omega.{u})
        (ha : ∀ m ∈ ZFSet.omega.{u}, k ∈ m → m ∈ val G τ → ∀ q ∈ G, ∀ η ∈ aleph1In M.carrier,
          ZFSet.pair m η ∈ W → ZFSet.pair ξ η ∉ q) :
        ∃ p ∈ fsDomain M.carrier (lmaLambda M.carrier), Good (aleph1In M.carrier)
          (fsDomain M.carrier (lmaLambda M.carrier))
          (lmaIterLe M.carrier book (lmaLambda M.carrier)) (Y k) W p ξ := by
      refine exists_good M hB hF hLs hG (hY hk) hWV (trans hS' hξ) (fun k' hk' ↦ ?_)
        fun m hm p hp hmp ↦ ?_
      · obtain ⟨l, hl, hkl, hkl'⟩ : ∃ l ∈ ZFSet.omega.{u}, k ⊆ l ∧ k' ⊆ l := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hk)
            (isOrdinal_omega.mem hk') with h | rfl | h
          · exact ⟨k', hk', (isOrdinal_omega.mem hk').isTransitive _ h, fun _ h ↦ h⟩
          · exact ⟨k, hk, fun _ h ↦ h, fun _ h ↦ h⟩
          · exact ⟨k, hk, fun _ h ↦ h, (isOrdinal_omega.mem hk).isTransitive _ h⟩
        obtain ⟨m, hm, hlm, hmx⟩ := hx (insert l l) (ZFSet.omega_succ hl)
        have hmo := isOrdinal_omega.mem hm
        have hlm' : l ∈ m := hmo.isTransitive _ hlm (ZFSet.mem_insert _ _)
        have up {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega.{u}) (hil : i ⊆ l) : i ∈ m := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hi) hmo with h | rfl | h
          · exact h
          · exact (ZFSet.mem_irrefl l (hil hlm')).elim
          · exact (ZFSet.mem_irrefl m (hmo.isTransitive _ hlm' (hil h))).elim
        obtain ⟨t, ht, hmt⟩ := (hXv hm).mp hmx
        exact ⟨m, hm, up hk' hkl', t, ht,
          ZFSet.mem_pairSep.mpr ⟨m, hm, t, hG.subset ht, rfl, up hk hkl, hmt⟩⟩
      · obtain ⟨m', -, t', -, he, hkm, hmt⟩ := ZFSet.mem_pairSep.mp hmp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ha m hm hkm ((hXv hm).mpr ⟨p, hp, hmt⟩)
    by_contra! hno
    have hS'L : S' ⊆ lmaLambda M.carrier := fun _ h ↦ (hSp _ (hS'S h)).1
    refine hS'n (isSmall_tails M (nar hW₀ (.inl rfl)) hW₀ (nar hW₁ (.inr rfl)) hW₁ hX hS' hS'S
      hS'L (fun ξ hξ ↦ ?_) hleV)
    by_cases hin : Hechler.Often fun j ↦ ZFSet.pair ξ j ∈ A ∧ j ∈ val G τ
    · -- almost all of the set is contained in the Cohen real
      have hout : ¬ Hechler.Often fun j ↦ ZFSet.pair ξ j ∉ A ∧ j ∈ val G τ :=
        fun h ↦ hno ξ hξ ⟨hin, h⟩
      unfold Hechler.Often at hout
      push Not at hout
      obtain ⟨k, hk, hout⟩ := hout
      suffices h : _ from (good hW₀ hξ hk h).elim fun p h ↦ ⟨k, hk, p, h.1, .inl h.2⟩
      intro m hm hkm hmx q hq η hη hmη hξq
      have hmA : ZFSet.pair ξ m ∈ A := by_contra fun h ↦ hout m hm hkm h hmx
      obtain ⟨p, hp, η', hη', hmη', hξp⟩ := (hAm hξ hm).mp hmA
      obtain ⟨r, hr, hrq, hrp⟩ := hG.directed hq hp
      obtain ⟨ζ, -, hmζ, hζ⟩ :=
        (hcoh S hSp W₀ (.inl rfl)).2 _ hLs ξ (hS'S hξ) q r hrq m η hη hmη hξq
      obtain ⟨ζ', -, hmζ', hζ'⟩ :=
        (hcoh S hSp W₁ (.inr rfl)).2 _ hLs ξ (hS'S hξ) p r hrp m η' hη' hmη' hξp
      have hrf := ((mem_fsDomain hLV).mp (hG.subset hr)).2.2.1
      exact hdis m ζ hmζ (hrf.2 _ _ _ hζ hζ' ▸ hmζ')
    · unfold Hechler.Often at hin
      push Not at hin
      obtain ⟨k, hk, hin⟩ := hin
      obtain ⟨p, hp, hg⟩ := good hW₁ hξ hk fun m hm hkm hmx q hq η hη hmη hξq ↦
        hin m hm hkm ((hAm hξ hm).mpr ⟨q, hq, η, hη, hmη, hξq⟩) hmx
      exact ⟨k, hk, p, hp, .inr hg⟩
  -- the family of the infinite ones
  have hwN : ZFSet.omega.{u} ∈ N := hsub hw
  obtain ⟨E, hE, hEi, hEs, hEe⟩ := Hechler.exists_family hA (hsub hS') hwN
  let 𝒮 := ZFSet.sep (fun x ↦ ∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ x, m ∈ j) E
  have h𝒮 : 𝒮 ∈ N := sep_mem_of_definable (by zfdef) hE
  have h2 : aleph2In N = aleph2In M.carrier :=
    ccc_aleph2In_eq M P (lmaIter_hasCCC M hB hF _ hLs) hG
  have hS'2' : HasInjectionIn N S' (aleph2In N) := by
    obtain ⟨f, hf, hf'⟩ := hS'2
    exact h2 ▸ ⟨f, hsub hf, hf'⟩
  refine ⟨𝒮, h𝒮, fun x hx ↦ ?_, hasInjectionIn_trans h𝒮 hE aleph2In_mem
    (hasInjectionIn_of_subset h𝒮 ZFSet.sep_subset)
    (hasInjectionIn_trans hE (hsub hS') aleph2In_mem hEi hS'2'), fun x hx hxi ↦ ?_⟩
  · obtain ⟨hx, hi⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨i, -, rfl⟩ := hEe x hx
    exact ⟨ZFSet.sep_subset, hi⟩
  · obtain ⟨ξ, hξ, h1, h2⟩ := split x (trans (powersetIn_mem hwN) hx) fun m hm ↦ by
      obtain ⟨j, hj, hmj⟩ := hxi.2 m hm
      exact ⟨j, hxi.1 hj, hmj, hj⟩
    have hm {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) :
        j ∈ Hechler.sec A ZFSet.omega ξ ↔ ZFSet.pair ξ j ∈ A :=
      ZFSet.mem_sep.trans (and_iff_right hj)
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hEs ξ hξ, fun m hm' ↦ ?_⟩, ⟨fun j hj ↦ hxi.1
      (ZFSet.mem_inter.mp hj).1, fun m hm' ↦ ?_⟩, fun j hj ↦ hxi.1 (ZFSet.mem_sdiff.mp hj).1,
      fun m hm' ↦ ?_⟩
    · obtain ⟨j, hj, hmj, hjA, -⟩ := h1 m hm'
      exact ⟨j, (hm hj).mpr hjA, hmj⟩
    · obtain ⟨j, hj, hmj, hjA, hjx⟩ := h1 m hm'
      exact ⟨j, ZFSet.mem_inter.mpr ⟨hjx, (hm hj).mpr hjA⟩, hmj⟩
    · obtain ⟨j, hj, hmj, hjA, hjx⟩ := h2 m hm'
      exact ⟨j, ZFSet.mem_sdiff.mpr ⟨hjx, fun h ↦ hjA ((hm hj).mp h)⟩, hmj⟩

end LargeMASplitting

end TopologyByExample.Forcing
