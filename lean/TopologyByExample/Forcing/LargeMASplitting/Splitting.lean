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
# Stages of the large-continuum iteration whose reals do not split a given set

We say that `𝔰 ≤ ℵ₂` if there is a splitting family of size at most `ℵ₂`
(`SplittingNumberLeAleph2In`). Consider the finite-support iteration of length `ℵ_{ω+1}` of
`TopologyByExample.Forcing.Examples.LargeMAModel`, which adds Cohen reals at certain stages. If an
infinite set `x` of the extension is not split by the real added at `ξ`, some condition forces that
a tail of `x` avoids that real or its complement (`exists_good`). By `narrow` this happens for at
most `ℵ₁` stages `ξ` for each tail, hence for at most `ℵ₁` stages altogether (`isSmall_tails`).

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

end LargeMASplitting

end TopologyByExample.Forcing
