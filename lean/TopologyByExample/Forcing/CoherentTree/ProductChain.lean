/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Examples.PFAImpliesOCA
import TopologyByExample.Forcing.Layer026
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# The chain condition for products and extensions

Let `T` be a ccc poset. The product of a poset `Q` with `T` is ccc if and only if `Q` has no
uncountable antichain in any extension by a generic filter for `T`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Every set of pairwise incompatible conditions of `Q` which belongs to `K` is countable in `K`.
Here `K` may be larger than the model containing `Q`. -/
@[expose] def ThinIn (K : Set ZFSet.{u}) [TransitiveModel K] {M : Set ZFSet.{u}} [TransitiveModel M]
    (Q : ForcingPoset M) : Prop :=
  ∀ A ∈ K, A ⊆ Q.P → (∀ p ∈ A, ∀ q ∈ A, p ≠ q → ¬ Q.Compat p q) → IsCountableIn K A

variable {M : CTM.{u}} {Q T : ForcingPoset M.carrier}

/-- If `Q` has no uncountable antichain in the extensions by the ccc poset `T`, then the product
of the two is ccc. -/
theorem prod_hasCCC_of_thinIn (hT : HasCCC M.carrier T)
    (h : ∀ H (hH : IsGeneric T H), ThinIn (M.extend T hH).carrier Q) :
    HasCCC M.carrier (b3ProdPoset Q T) := by
  intro A hA hanti
  by_contra hu
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  have h1 := aleph1In_mem (M := M.carrier)
  have hfn := isFunction_of_isFunc hfi.1
  let S (ξ t : ZFSet.{u}) := ∃ q ∈ Q.P, ∃ a ∈ A, a = ZFSet.pair q t ∧ ZFSet.pair ξ a ∈ f
  have hS : Definable2 M.carrier S := ((Delta0Pred.bex_const trans Q.P_mem
    (Delta0Pred.bex_const trans hA ((Delta0Pred.isPair trans nonempty 1 3 0).and
      (Delta0Pred.pair_mem_const trans nonempty hf 2 0)))).toDefinable).of_iff fun _ _ ↦ Iff.rfl
  have hg (ξ t) : ZFSet.pair ξ t ∈ ZFSet.pairSep S (aleph1In M.carrier) T.P ↔
      ξ ∈ aleph1In M.carrier ∧ t ∈ T.P ∧ S ξ t := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨_, ha, _, hb, rfl, h⟩⟩
  refine b3_fsIter_prod_succ_contra M T hT (pairSep_mem hS h1 T.P_mem) (fun ξ hξ ↦ ?_)
    fun H hH ↦ ?_
  · obtain ⟨a, ha, -⟩ := hfi.1.2 ξ hξ
    have haA := (ZFSet.pair_mem_prod.mp (hfi.1.1 ha)).2
    obtain ⟨q, hq, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 haA)
    exact ⟨t, ht, (hg ξ t).mpr ⟨hξ, ht, q, hq, _, haA, rfl, ha⟩⟩
  let K := (M.extend T hH).carrier
  have hMK : M.carrier ⊆ K := subset_genericExtension _ hH.one_mem
  have h1K : aleph1In K = aleph1In M.carrier := ccc_aleph1In_eq M T hT hH
  have hHK : genericSet T H ∈ K := genericSet_mem_genericExtension _ hH.toIsFilter
  have hHm {t} : t ∈ genericSet T H ↔ t ∈ H := mem_genericSet hH.subset
  let W (ξ q : ZFSet.{u}) := ∃ t ∈ genericSet T H, ∃ a ∈ A, a = ZFSet.pair q t ∧ ZFSet.pair ξ a ∈ f
  have hW : Definable2 K W := ((Delta0Pred.bex_const trans hHK
    (Delta0Pred.bex_const trans (hMK hA) ((Delta0Pred.isPair trans nonempty 3 1 0).and
      (Delta0Pred.pair_mem_const trans nonempty (hMK hf) 2 0)))).toDefinable).of_iff
        fun _ _ ↦ Iff.rfl
  let I := ZFSet.sep (fun ξ ↦ ∃ q ∈ Q.P, W ξ q) (aleph1In M.carrier)
  let B := ZFSet.sep (fun q ↦ ∃ ξ ∈ aleph1In M.carrier, W ξ q) Q.P
  have hI : I ∈ K := sep_mem_of_definable ((DefinablePred.bex_const trans (hMK Q.P_mem)
    (hW.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl) (hMK h1)
  have hB : B ∈ K := sep_mem_of_definable ((DefinablePred.bex_const trans (hMK h1)
    (hW.reindex (fun | 0 => 0 | _ => 1))).of_iff fun _ _ ↦ Iff.rfl) (hMK Q.P_mem)
  -- compatible first coordinates give equal indices
  have key {ξ η q q'} (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) (hq : W ξ q)
      (hq' : W η q') (hc : Q.Compat q q') : ξ = η := by
    obtain ⟨t, ht, a, ha, rfl, hξa⟩ := hq
    obtain ⟨t', ht', a', ha', rfl, hηa⟩ := hq'
    have hp := ZFSet.pair_mem_prod.mp (hanti.1 ha)
    have hp' := ZFSet.pair_mem_prod.mp (hanti.1 ha')
    have he : ZFSet.pair q t = ZFSet.pair q' t' := by
      by_contra hne
      exact hanti.2 _ ha _ ha' hne ((b3ProdPoset_compat_iff hp.1 hp.2 hp'.1 hp'.2).mpr
        ⟨hc, hH.compat (hHm.mp ht) (hHm.mp ht')⟩)
    exact hfi.2 ξ hξ η hη _ ha hξa (he ▸ hηa)
  have hr {q} (hq : q ∈ Q.P) : Q.Compat q q := ⟨q, hq, Q.le_refl q hq, Q.le_refl q hq⟩
  have hBc : IsCountableIn K B := h H hH B hB ZFSet.sep_subset fun p hp q hq hne hc ↦ hne (by
    obtain ⟨-, ξ, hξ, hp⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, η, hη, hq⟩ := ZFSet.mem_sep.mp hq
    obtain rfl := key hξ hη hp hq hc
    obtain ⟨t, -, a, -, rfl, h⟩ := hp
    obtain ⟨t', -, a', -, rfl, h'⟩ := hq
    exact (ZFSet.pair_inj.mp (hfn.2 _ _ _ h h')).1)
  have hIc : IsCountableIn K I := SouslinPair.countable_of_relation hI hB hBc hW
    (fun ξ hξ ↦ by
      obtain ⟨hξ, q, hq, h⟩ := ZFSet.mem_sep.mp hξ
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, ξ, hξ, h⟩, h⟩)
    fun ξ hξ η hη q hq h h' ↦ key (ZFSet.mem_sep.mp hξ).1 (ZFSet.mem_sep.mp hη).1 h h'
      (hr (ZFSet.mem_sep.mp hq).1)
  obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hI (h1K.symm ▸ ZFSet.sep_subset) hIc
  refine ⟨γ, h1K ▸ hγ, fun ξ hξ hγξ t ht hξt htH ↦ ?_⟩
  obtain ⟨-, -, q, hq, a, ha, he, haf⟩ := (hg ξ t).mp hξt
  exact ZFSet.mem_asymm hγξ (hb ξ (ZFSet.mem_sep.mpr ⟨hξ, q, hq, t, hHm.mpr htH, a, ha, he, haf⟩))

/-- If the product of `Q` and `T` is ccc then `Q` has no uncountable antichain in the
extensions by `T`. -/
theorem thinIn_of_prod_hasCCC (hT : HasCCC M.carrier T) (h : HasCCC M.carrier (b3ProdPoset Q T))
    {H : Set ZFSet.{u}} (hH : IsGeneric T H) : ThinIn (M.extend T hH).carrier Q := by
  intro A hA hAQ hanti
  by_contra hu
  let K := (M.extend T hH).carrier
  have hMK : M.carrier ⊆ K := subset_genericExtension _ hH.one_mem
  have h1K : aleph1In K = aleph1In M.carrier := ccc_aleph1In_eq M T hT hH
  have h1 := aleph1In_mem (M := M.carrier)
  obtain ⟨_, ⟨σ, hσ, hσn, rfl⟩, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  change IsInjection (aleph1In K) A (val H σ) at hfi
  rw [h1K] at hfi
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => σ
    | 1 => check T.one (aleph1In M.carrier)
    | 2 => check T.one Q.P
    | _ => check T.one Q.le
  -- the values at different places are incompatible
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ∀ p ∈ ρ 2, ∀ q ∈ ρ 2,
      ZFSet.pair ξ p ∈ ρ 0 → ZFSet.pair η q ∈ ρ 0 →
        (∃ r ∈ ρ 2, ZFSet.pair r p ∈ ρ 3 ∧ ZFSet.pair r q ∈ ρ 3) → ξ = η) :=
    PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 4 (PureDelta0.ball 5
      ((PureDelta0.pair_mem 3 1 4).imp ((PureDelta0.pair_mem 2 0 4).imp
        ((PureDelta0.bex 6 ((PureDelta0.pair_mem 0 2 8).and (PureDelta0.pair_mem 0 1 8))).imp
          (PureDelta0.eq 3 2)))))))
  have hv {H} (hH : IsGeneric T H) (x : ZFSet.{u}) : val H (check T.one x) = x :=
    val_check hH.one_mem x
  obtain ⟨t₀, ht₀, hf⟩ := hP.toPureFormula.exists_forcing M T hH (ρ := ρ)
    (fun i ↦ by
      rcases i with _ | _ | _ | i
      exacts [hσ, check_mem T.one_mem h1, check_mem T.one_mem Q.P_mem,
        check_mem T.one_mem Q.le_mem])
    (fun i ↦ by
      rcases i with _ | _ | _ | i
      exacts [hσn, isName_check T.one_mem_P _, isName_check T.one_mem_P _,
        isName_check T.one_mem_P _])
    (by
      change ∀ ξ ∈ val H (check T.one (aleph1In M.carrier)), ∀ η ∈ val H (check T.one _),
        ∀ p ∈ val H (check T.one Q.P), ∀ q ∈ val H (check T.one Q.P), _ → _ →
          (∃ r ∈ val H (check T.one Q.P), ZFSet.pair r p ∈ val H (check T.one Q.le) ∧
            ZFSet.pair r q ∈ val H (check T.one Q.le)) → _
      rw [hv hH, hv hH, hv hH]
      intro ξ hξ η hη p hp q hq hξp hηq hc
      have hpA := (ZFSet.pair_mem_prod.mp (hfi.1.1 hξp)).2
      have hqA := (ZFSet.pair_mem_prod.mp (hfi.1.1 hηq)).2
      obtain rfl : p = q := by
        by_contra hne
        exact hanti p hpA q hqA hne hc
      exact hfi.2 ξ hξ η hη p hpA hξp hηq)
  have ht₀P := hH.subset ht₀
  let Z := ZFSet.prod (aleph1In M.carrier) Q.P
  have hZ : Z ∈ M.carrier := prod_mem h1 Q.P_mem
  let R (p z : ZFSet.{u}) := z ∈ Z ∧ ForcesMem T p (check T.one z) σ
  have hR : Definable2 M.carrier R := (((definable3_forcesMem_check M T hZ).reindex
    (fun | 0 => 1 | 1 => 0 | n => n)).spec hσ).of_iff fun _ _ ↦ Iff.rfl
  let E := ZFSet.pairSep R T.P Z
  have hE : E ∈ M.carrier := pairSep_mem hR T.P_mem hZ
  have hEm (p z) : ZFSet.pair p z ∈ E ↔ p ∈ T.P ∧ z ∈ Z ∧ ForcesMem T p (check T.one z) σ := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h.2⟩, fun ⟨ha, hb, h⟩ ↦ ⟨p, ha, z, hb, rfl, hb, h⟩⟩
  have hread {H} (hH : IsGeneric T H) {z} (hz : z ∈ Z) :
      z ∈ val H σ ↔ ∃ p ∈ H, ZFSet.pair p z ∈ E := by
    have ht := truth_mem hH (check_mem T.one_mem (M.model.trans hZ hz)) hσ
      (isName_check T.one_mem_P z) hσn
    rw [val_check hH.one_mem] at ht
    exact ht.trans ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp, (hEm p z).mpr ⟨hH.subset hp, hz, h⟩⟩,
      fun ⟨p, hp, h⟩ ↦ ⟨p, hp, ((hEm p z).mp h).2.2⟩⟩
  -- choose a condition deciding each value
  have hPT := prod_mem Q.P_mem T.P_mem
  obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel h1 hPT
    (R := fun ξ x ↦ ∃ q ∈ Q.P, ∃ t ∈ T.P, x = ZFSet.pair q t ∧
      (∃ s ∈ ({t₀} : ZFSet.{u}), ZFSet.pair t s ∈ T.le) ∧
      ∃ z ∈ Z, z = ZFSet.pair ξ q ∧ ZFSet.pair t z ∈ E)
    ((Delta0Pred.bex_const trans Q.P_mem (Delta0Pred.bex_const trans T.P_mem
      ((Delta0Pred.isPair trans nonempty 1 0 3).and
        ((Delta0Pred.bex_const trans (singleton_mem (M.model.trans T.P_mem ht₀P))
          (Delta0Pred.pair_mem_const trans nonempty T.le_mem 1 0)).and
        (Delta0Pred.bex_const trans hZ ((Delta0Pred.isPair trans nonempty 3 2 0).and
          (Delta0Pred.pair_mem_const trans nonempty hE 1 0))))))).toDefinable.of_iff
            fun _ _ ↦ Iff.rfl) fun ξ hξ ↦ by
      obtain ⟨p, hp, -⟩ := hfi.1.2 ξ hξ
      have hpQ := hAQ (ZFSet.pair_mem_prod.mp (hfi.1.1 hp)).2
      have hz : ZFSet.pair ξ p ∈ Z := ZFSet.pair_mem_prod.mpr ⟨hξ, hpQ⟩
      obtain ⟨t, ht, h⟩ := (hread hH hz).mp hp
      obtain ⟨t', ht', h₀, h₁⟩ := hH.directed ht₀ ht
      have ht'P := hH.subset ht'
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hpQ, ht'P⟩, p, hpQ, t', ht'P, rfl,
        ⟨t₀, ZFSet.mem_singleton.mpr rfl, h₀⟩, _, hz, rfl, ?_⟩
      exact (hEm _ _).mpr ⟨ht'P, hz, ((hEm _ _).mp h).2.2.mono h₁⟩
  have hgn := isFunction_of_isFunc hgf
  have key {ξ η x y} (hx : ZFSet.pair ξ x ∈ g) (hy : ZFSet.pair η y ∈ g)
      (hc : (b3ProdPoset Q T).Compat x y) : ξ = η := by
    obtain ⟨q, hq, t, ht, rfl, ⟨s, hs, htt⟩, _, hz, rfl, hE₁⟩ := hgs _ _ hx
    rw [ZFSet.mem_singleton.mp hs] at htt
    obtain ⟨q', hq', t', ht', rfl, -, _, hz', rfl, hE₂⟩ := hgs _ _ hy
    obtain ⟨hc, w, hw, hwt, hwt'⟩ := (b3ProdPoset_compat_iff hq ht hq' ht').mp hc
    obtain ⟨H', hH', hwH⟩ := exists_generic M T hw
    have htH := hH'.upward hwH ht hwt
    have := hf H' hH' (hH'.upward htH ht₀P htt)
    change ∀ ξ ∈ val H' (check T.one (aleph1In M.carrier)), ∀ η ∈ val H' (check T.one _),
        ∀ p ∈ val H' (check T.one Q.P), ∀ q ∈ val H' (check T.one Q.P), _ → _ →
          (∃ r ∈ val H' (check T.one Q.P), ZFSet.pair r p ∈ val H' (check T.one Q.le) ∧
            ZFSet.pair r q ∈ val H' (check T.one Q.le)) → _ at this
    rw [hv hH', hv hH', hv hH'] at this
    exact this ξ (ZFSet.pair_mem_prod.mp hz).1 η (ZFSet.pair_mem_prod.mp hz').1 q hq q' hq'
      ((hread hH' hz).mpr ⟨t, htH, hE₁⟩)
        ((hread hH' hz').mpr ⟨t', hH'.upward hwH ht' hwt', hE₂⟩) hc
  have hran := ran_mem hg
  have hsub : ran g ⊆ (b3ProdPoset Q T).P := fun x hx ↦ by
    obtain ⟨ξ, h⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hgf.1 h)).2
  refine not_isCountableIn_aleph1In (M := M.carrier) (SouslinPair.countable_of_relation h1 hran
    (h (ran g) hran ⟨hsub, fun x hx y hy hne hc ↦ hne ?_⟩) (R := fun ξ x ↦ ZFSet.pair ξ x ∈ g)
      ((Delta0Pred.pair_mem_const trans nonempty hg 0 1).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
        (fun ξ hξ ↦ ?_) fun ξ _ η _ x hx h h' ↦ key h h' ?_)
  · obtain ⟨ξ, hξ⟩ := mem_ran.mp hx
    obtain ⟨η, hη⟩ := mem_ran.mp hy
    exact hgn.2 _ _ _ hξ (key hξ hη hc ▸ hη)
  · obtain ⟨x, hx, -⟩ := hgf.2 ξ hξ
    exact ⟨x, mem_ran.mpr ⟨ξ, hx⟩, hx⟩
  have hr := (b3ProdPoset Q T).le_refl x (hsub hx)
  exact ⟨x, hsub hx, hr, hr⟩

end TopologyByExample.Forcing
