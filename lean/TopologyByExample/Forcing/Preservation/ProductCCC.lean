/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.CoherentTree.Thin
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.Preservation.PropertyK
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Extension.Decisions
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.Antichains

/-!
# Products and extensions with the countable chain condition

Let `T` be a ccc poset. The product of a poset `Q` with `T` is ccc if and only if `Q` has no
uncountable antichain in any extension by a generic filter for `T` (`thinIn_of_prod_hasCCC`,
`prod_hasCCC_of_thinIn`).

Some generic filter of a ccc poset contains uncountably many terms of a given sequence of `ω₁`
conditions (`exists_generic_uncountable`).

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-! ### Two generic filters -/

/-- If `H` is `M`-generic for `prodPoset P Q`, then its first projection
`G₁ = {p | ∃ q, (p, q) ∈ H}` is `M`-generic for `P`, and
`genericSet P G₁ = dom (genericSet (prodPoset P Q) H)`. -/
theorem prodPoset_fst_generic {M : Set ZFSet.{u}} [TransitiveModel M]
    {P Q : ForcingPoset M} {H : Set ZFSet.{u}} (hH : IsGeneric (prodPoset P Q) H) :
    IsGeneric P { p | ∃ q ∈ Q.P, ZFSet.pair p q ∈ H } ∧
    genericSet P { p | ∃ q ∈ Q.P, ZFSet.pair p q ∈ H } = dom (genericSet (prodPoset P Q) H) := by
  let G₁ : Set ZFSet.{u} := { p | ∃ q ∈ Q.P, ZFSet.pair p q ∈ H }
  have hSub : G₁ ⊆ P.P := fun p ⟨q, _, hpq⟩ => (ZFSet.pair_mem_prod.mp (hH.subset hpq)).1
  have hGen : IsGeneric P G₁ := by
    refine ⟨⟨hSub, ⟨Q.one, Q.one_mem_P, hH.one_mem⟩, fun {p p'} ⟨q, hqQ, hpq⟩ hp' hpp' => ?_,
      fun {p₁ p₂} ⟨q₁, hq₁Q, h1⟩ ⟨q₂, hq₂Q, h2⟩ => ?_⟩, fun D hDM hDDense => ?_⟩
    · exact ⟨q, hqQ, hH.upward hpq (ZFSet.pair_mem_prod.mpr ⟨hp', hqQ⟩)
        (prodPoset_le_iff_mem.mpr ⟨(ZFSet.pair_mem_prod.mp (hH.subset hpq)).1, hqQ, hp', hqQ, hpp',
          Q.le_refl q hqQ⟩)⟩
    · obtain ⟨w, hwH, hw1, hw2⟩ := hH.directed h1 h2
      obtain ⟨r, hrP, s, hsQ, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hwH)
      exact ⟨r, ⟨s, hsQ, hwH⟩, (prodPoset_le_iff_mem.mp hw1).2.2.2.2.1,
        (prodPoset_le_iff_mem.mp hw2).2.2.2.2.1⟩
    · let DQ := ZFSet.prod D Q.P
      have hDQM : DQ ∈ M := TransitiveModel.prod_mem hDM Q.P_mem
      have hDQDense : (prodPoset P Q).IsDense DQ := fun x hx => by
        obtain ⟨p, hpP, q, hqQ, rfl⟩ := ZFSet.mem_prod.mp hx
        obtain ⟨r, hrD, hrp⟩ := hDDense p hpP
        have hrP : r ∈ P.P := (P.le_subset hrp |> ZFSet.pair_mem_prod.mp).1
        exact ⟨ZFSet.pair r q, ZFSet.pair_mem_prod.mpr ⟨hrD, hqQ⟩,
          prodPoset_le_iff_mem.mpr ⟨hrP, hqQ, hpP, hqQ, hrp, Q.le_refl q hqQ⟩⟩
      obtain ⟨x, hxH, hxDQ⟩ := hH.meets_dense DQ hDQM hDQDense
      obtain ⟨p, hpD, q, hqQ, rfl⟩ := ZFSet.mem_prod.mp hxDQ
      exact ⟨p, ⟨q, hqQ, hxH⟩, hpD⟩
  refine ⟨hGen, ZFSet.ext fun p => ?_⟩
  rw [mem_genericSet hSub, mem_dom]
  constructor
  · rintro ⟨q, _, hpq⟩
    exact ⟨q, (mem_genericSet hH.subset).mpr hpq⟩
  · rintro ⟨q, hpq⟩
    have hpqH := (mem_genericSet hH.subset).mp hpq
    exact ⟨q, (ZFSet.pair_mem_prod.mp (hH.subset hpqH)).2, hpqH⟩

/-! ### Sequences of conditions of a ccc poset -/

/-- A sequence of `ω₁` nonempty sets of conditions of a ccc poset, given by a relation `f`, is not
bounded in every generic extension: some generic filter meets uncountably many of the sets. -/
theorem HasCCC.false_of_bounded (M : CTM.{u}) (P : ForcingPoset M.carrier) {f : ZFSet.{u}}
    (hP : HasCCC M.carrier P) (hf : f ∈ M.carrier)
    (hft : ∀ ξ ∈ aleph1In M.carrier, ∃ y ∈ P.P, ZFSet.pair ξ y ∈ f)
    (hb : ∀ H, IsGeneric P H → ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ →
      ∀ y ∈ P.P, ZFSet.pair ξ y ∈ f → y ∉ H) : False := by
  have hO := aleph1In_mem (M := M.carrier)
  have hPM := P.P_mem
  have hle := P.le_mem
  -- `q` forces that no set with index above `γ` meets the generic filter
  let B (γ q : ZFSet.{u}) := ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ∀ y ∈ P.P, ZFSet.pair ξ y ∈ f →
    ¬ ∃ r ∈ P.P, ZFSet.pair r q ∈ P.le ∧ ZFSet.pair r y ∈ P.le
  have hB : Definable2 M.carrier B := by zfdef
  obtain ⟨W, hW, hWs, hmax⟩ := exists_max_antichain_in_subset P
    (sep_mem_of_definable (P := fun q ↦ ∃ γ ∈ aleph1In M.carrier, B γ q) (by zfdef [hB]) hPM)
    ZFSet.sep_subset
  obtain ⟨hW, hWa⟩ := (mem_antichainsIn P).mp hW
  -- a common bound for a maximal antichain of such conditions
  obtain ⟨β, hβ, hWβ⟩ := exists_countable_bound (R := fun q γ ↦ B γ q) hW (hP W hW hWa)
    (by zfdef [hB]) fun q hq ↦ (ZFSet.mem_sep.mp (hWs hq)).2
  obtain ⟨y, hy, hyf⟩ := hft β hβ
  obtain ⟨H, hH, hyH⟩ := exists_generic M P hy
  obtain ⟨γ, hγ, hγH⟩ := hb H hH
  have hγM := M.model.trans hO hγ
  obtain ⟨p, hp, hpy, h⟩ := hH.exists_decides hyH (Q := fun q ↦ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧
    ∃ y ∈ P.P, ZFSet.pair ξ y ∈ f ∧ ZFSet.pair q y ∈ P.le) (by zfdef)
  have hpB : B γ p := fun ξ hξ hγξ y hy hyf ⟨r, hr, hrp, hry⟩ ↦ by
    rcases h with ⟨ξ, hξ, hγξ, y, hy, hyf, hpy⟩ | h
    · exact hγH ξ hξ hγξ y hy hyf (hH.upward hp hy hpy)
    · exact h r hr hrp ⟨ξ, hξ, hγξ, y, hy, hyf, hry⟩
  obtain ⟨q, hq, r, hr, hrp, hrq⟩ := hmax p (ZFSet.mem_sep.mpr ⟨hH.subset hp, γ, hγ, hpB⟩)
  obtain ⟨δ, hδ, hδq⟩ := hWβ q hq
  exact hδq β hβ hδ y hy hyf ⟨r, hr, hrq, P.le_trans hrp hpy⟩

/-- Some generic filter of a ccc poset contains uncountably many terms of a sequence of `ω₁`
conditions, with indices in a given uncountable set. -/
theorem exists_generic_uncountable (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hP : HasCCC M.carrier P) {W g : ZFSet.{u}} (hW : W ∈ M.carrier)
    (hWs : W ⊆ aleph1In M.carrier) (hWc : ¬ IsCountableIn M.carrier W) (hg : g ∈ M.carrier)
    (hgf : ZFSet.IsFunc (aleph1In M.carrier) P.P g) :
    ∃ (G : Set ZFSet.{u}) (hG : IsGeneric P G), ∃ A ∈ (M.extend P hG).carrier, A ⊆ W ∧
      ¬ IsCountableIn (M.extend P hG).carrier A ∧ ∀ c ∈ A, apply g c ∈ G := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hPM := P.P_mem
  have hgp {c : ZFSet.{u}} (hc : c ∈ W) := apply_mem_codomain hgf (hWs hc)
  by_contra! hno
  -- the `ξ`-th set consists of the terms with index above `ξ`
  refine hP.false_of_bounded M P (f := ZFSet.sep (fun z ↦ ∃ c ∈ W, ∃ ξ ∈ c,
      z = ZFSet.pair ξ (apply g c)) (ZFSet.prod (aleph1In M.carrier) P.P))
    (sep_mem_of_definable (by zfdef) (prod_mem h1 hPM)) (fun ξ hξ ↦ ?_) fun G hG ↦ ?_
  · obtain ⟨c, hc, hξc⟩ := unbounded_of_uncountable_aleph1 hW hWs hWc ξ hξ
    exact ⟨_, hgp hc, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hgp hc⟩, c, hc, ξ, hξc, rfl⟩⟩
  · have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
    have hGM : genericSet P G ∈ (M.extend P hG).carrier :=
      genericSet_mem_genericExtension P hG.toIsFilter
    have hgN := hsub hg
    have hA : ZFSet.sep (fun c ↦ apply g c ∈ genericSet P G) W ∈ (M.extend P hG).carrier :=
      sep_mem_of_definable (by zfdef) (hsub hW)
    have hAc := by_contra fun hAc ↦
      have ⟨c, hc, h⟩ := hno G hG _ hA ZFSet.sep_subset hAc
      h ((mem_genericSet hG.subset).mp (ZFSet.mem_sep.mp hc).2)
    have hκ := ccc_aleph1In_eq M P hP hG
    obtain ⟨b, hb, hAb⟩ := exists_bound_of_isCountableIn_aleph1 hA
      (hκ.symm ▸ ZFSet.sep_subset.trans hWs) hAc
    refine ⟨b, hκ ▸ hb, fun ξ _ hbξ y _ hy hyG ↦ ?_⟩
    obtain ⟨-, c, hc, ξ', hξc, he⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.mem_asymm hbξ ((isOrdinal_aleph1In.mem hb).mem_trans hξc
      (hAb c (ZFSet.mem_sep.mpr ⟨hc, (mem_genericSet hG.subset).mpr hyG⟩)))

/-! ### Products and extensions -/

variable {M : CTM.{u}} {P Q T : ForcingPoset M.carrier}

/-- If the product of `Q` and `T` is ccc then `Q` has no uncountable antichain in the
extensions by `T`. -/
theorem thinIn_of_prod_hasCCC (hT : HasCCC M.carrier T) (h : HasCCC M.carrier (prodPoset Q T))
    {H : Set ZFSet.{u}} (hH : IsGeneric T H) : ThinIn (M.extend T hH).carrier Q := by
  intro A hA hAQ hanti
  by_contra hu
  have h1 := aleph1In_mem (M := M.carrier)
  have hQM := Q.P_mem
  have hQl := Q.le_mem
  have hTM := T.P_mem
  have hTl := T.le_mem
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  rw [ccc_aleph1In_eq M T hT hH] at hfi
  obtain ⟨E, hE, hEl, hEf⟩ := exists_decisions M T hH hf (prod_mem h1 hQM)
  -- some condition of the filter forces that different values are incompatible
  obtain ⟨t₀, ht₀, -, h₀⟩ := hH.exists_decides hH.one_mem (Q := fun t ↦ ∃ ξ ∈ aleph1In M.carrier,
    ∃ η ∈ aleph1In M.carrier, ¬ ξ = η ∧ ∃ p ∈ Q.P, ∃ q ∈ Q.P,
      ZFSet.pair t (ZFSet.pair ξ p) ∈ E ∧ ZFSet.pair t (ZFSet.pair η q) ∈ E ∧
        ∃ r ∈ Q.P, ZFSet.pair r p ∈ Q.le ∧ ZFSet.pair r q ∈ Q.le) (by zfdef)
  replace h₀ := h₀.resolve_left fun ⟨ξ, hξ, η, hη, hne, p, hp, q, hq, hξp, hηq, hc⟩ ↦ by
    have hm {ξ p : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (hp : p ∈ Q.P)
        (h : ZFSet.pair t₀ (ZFSet.pair ξ p) ∈ E) : ZFSet.pair ξ p ∈ f :=
      (hEf _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hp⟩)).mpr ⟨t₀, ht₀, h⟩
    have hpA := (ZFSet.pair_mem_prod.mp (hfi.1.1 (hm hξ hp hξp))).2
    have hqA := (ZFSet.pair_mem_prod.mp (hfi.1.1 (hm hη hq hηq))).2
    refine hne (hfi.2 ξ hξ η hη p hpA (hm hξ hp hξp) ?_)
    obtain rfl : p = q := by_contra fun hne ↦ hanti p hpA q hqA hne hc
    exact hm hη hq hηq
  have ht₀M := M.model.trans hTM (hH.subset ht₀)
  -- conditions below it which decide the values form an antichain of the product
  refine not_isCountableIn_aleph1In (M := M.carrier) (h.countable_of_incompatible h1
    (R := fun ξ x ↦ ∃ q ∈ Q.P, ∃ t ∈ T.P, x = ZFSet.pair q t ∧ ZFSet.pair t t₀ ∈ T.le ∧
      ZFSet.pair t (ZFSet.pair ξ q) ∈ E) (by zfdef) (fun ξ hξ ↦ ?_) ?_)
  · obtain ⟨p, hp, -⟩ := hfi.1.2 ξ hξ
    have hpQ := hAQ (ZFSet.pair_mem_prod.mp (hfi.1.1 hp)).2
    obtain ⟨s, hs, hsE⟩ := (hEf _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hpQ⟩)).mp hp
    obtain ⟨t, ht, h₀, h₁⟩ := hH.directed ht₀ hs
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hpQ, hH.subset ht⟩, p, hpQ, t, hH.subset ht, rfl, h₀,
      hEl _ _ _ h₁ hsE⟩
  · rintro ξ hξ η hη _ - _ - ⟨q, hq, t, ht, rfl, h₁, hE₁⟩ ⟨q', hq', t', ht', rfl, -, hE₂⟩ hc
    obtain ⟨hc, w, hw, hwt, hwt'⟩ := (prodPoset_compat_iff hq ht hq' ht').mp hc
    by_contra hne
    exact h₀ w hw (T.le_trans hwt h₁)
      ⟨ξ, hξ, η, hη, hne, q, hq, q', hq', hEl _ _ _ hwt hE₁, hEl _ _ _ hwt' hE₂, hc⟩

/-- If the product of a ccc poset with `T` is ccc, then `T` is ccc in the extensions. -/
theorem lift_hasCCC_of_prod (hP : HasCCC M.carrier P) (h : HasCCC M.carrier (prodPoset P T))
    {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    HasCCC (M.extend P hK).carrier (T.lift (subset_genericExtension _ hK.one_mem)) :=
  fun A hA h' ↦ thinIn_of_prod_hasCCC hP (CoherentTree.prod_hasCCC_comm h) hK A hA h'.1 h'.2

/-- If `Q` has no uncountable antichain in the extensions by the ccc poset `T`, then the product
of the two is ccc. -/
theorem prod_hasCCC_of_thinIn (hT : HasCCC M.carrier T)
    (h : ∀ H (hH : IsGeneric T H), ThinIn (M.extend T hH).carrier Q) :
    HasCCC M.carrier (prodPoset Q T) := by
  intro A hA hanti
  by_contra hu
  have hO := aleph1In_mem (M := M.carrier)
  have hQM := Q.P_mem
  have hTM := T.P_mem
  obtain ⟨f, hf, hff, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  have hfA {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) := apply_mem_codomain hff hξ
  -- the second coordinates of an uncountable antichain
  refine hT.false_of_bounded M T (f := ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In M.carrier, ∃ q ∈ Q.P,
      ∃ t ∈ T.P, z = ZFSet.pair ξ t ∧ apply f ξ = ZFSet.pair q t)
      (ZFSet.prod (aleph1In M.carrier) T.P))
    (sep_mem_of_definable (by zfdef) (prod_mem hO hTM)) (fun ξ hξ ↦ ?_) fun H hH ↦ ?_
  · obtain ⟨q, hq, t, ht, he⟩ := ZFSet.mem_prod.mp (hanti.1 (hfA hξ))
    exact ⟨t, ht, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, ht⟩, ξ, hξ, q, hq, t, ht, rfl, he⟩⟩
  have hsub : M.carrier ⊆ (M.extend T hH).carrier := subset_genericExtension _ hH.one_mem
  have hκ := ccc_aleph1In_eq M T hT hH
  have hHN : genericSet T H ∈ (M.extend T hH).carrier :=
    genericSet_mem_genericExtension T hH.toIsFilter
  have hHm {t : ZFSet.{u}} : t ∈ genericSet T H ↔ t ∈ H := mem_genericSet hH.subset
  have hfN := hsub hf
  have hQN := hsub hQM
  -- the indices whose second coordinate is in the filter have incompatible first coordinates
  have hI : ZFSet.sep (fun ξ ↦ ∃ q ∈ Q.P, ∃ t ∈ genericSet T H, apply f ξ = ZFSet.pair q t)
      (aleph1In M.carrier) ∈ (M.extend T hH).carrier :=
    sep_mem_of_definable (by zfdef) (hsub hO)
  have hIc := HasCCC.countable_of_incompatible (P := Q.lift hsub)
    (fun A hA h' ↦ h H hH A hA h'.1 h'.2) hI
    (R := fun ξ q ↦ ∃ t ∈ genericSet T H, apply f ξ = ZFSet.pair q t) (by zfdef)
    (fun ξ hξ ↦ (ZFSet.mem_sep.mp hξ).2) fun ξ hξ η hη p hp q hq ⟨t, ht, he⟩ ⟨s, hs, he'⟩ hc ↦ by
      have hξ := (ZFSet.mem_sep.mp hξ).1
      have hη := (ZFSet.mem_sep.mp hη).1
      refine IsInjection.apply_inj ⟨hff, hfi⟩ hξ hη (by_contra fun hne ↦ ?_)
      refine hanti.2 _ (hfA hξ) _ (hfA hη) hne ?_
      rw [he, he']
      exact (prodPoset_compat_iff (P := Q) (Q := T) hp (hH.subset (hHm.mp ht)) hq
        (hH.subset (hHm.mp hs))).mpr
        ⟨hc, hH.compat (hHm.mp ht) (hHm.mp hs)⟩
  obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hI
    (hκ.symm ▸ ZFSet.sep_subset) hIc
  refine ⟨γ, hκ ▸ hγ, fun ξ hξ hγξ t _ hξt htH ↦ ?_⟩
  obtain ⟨-, ξ', -, q, hq, t', -, he, hft⟩ := ZFSet.mem_sep.mp hξt
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ZFSet.mem_asymm hγξ (hb ξ (ZFSet.mem_sep.mpr ⟨hξ, q, hq, t, hHm.mpr htH, hft⟩))

end TopologyByExample.Forcing
