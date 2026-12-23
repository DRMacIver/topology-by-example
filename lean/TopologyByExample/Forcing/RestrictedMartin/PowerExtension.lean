/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SmallSplitting.CohenReal
public import TopologyByExample.Forcing.RestrictedMartin.Covers
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.SmallSplitting.CohenTree
import TopologyByExample.Forcing.RestrictedMartin.ClosedChain
import TopologyByExample.Forcing.RestrictedMartin.CoverValues

/-!
# Many subsets of `ω₁` below a ccc extension

Let `P` be a ccc poset of a model `M` of CH. First add many subsets of `ω₁` to `M` with countable
conditions, and then force with `P`. The poset is still ccc, the reals are those of the extension
of `M` by `P`, and `2^ℵ₁ > 𝔠`. The larger model covers the extension of `M` by `P`, so the usual
cardinal characteristics are compared with `ℵ₁` in the same way. If a Cohen real is added in the
end there is also a Souslin tree.

* `exists_powerGround`: the model with many subsets of `ω₁`.
* `exists_powerExtension`: the larger model, for any ccc poset `P`.
* `exists_powerExtension_souslinTree`: the same after adding one Cohen real, with a Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CohenReal

/-- Over a model `M` of CH there is a model `W` which covers `M`, in which ccc posets of `M` are
still ccc, and which has so many subsets of `ω₁` that `2^ℵ₁ > 𝔠` in every larger model with the same
cardinals in which the real numbers inject into the given set `B`. -/
theorem exists_powerGround (M : CTM.{u}) (hCH : CHIn M.carrier) {B : ZFSet.{u}}
    (hB : B ∈ M.carrier) : ∃ (W : CTM.{u}) (h : OmegaCovers M.carrier W.carrier),
      alephOmegaIn W.carrier = alephOmegaIn M.carrier ∧
      (∀ P : ForcingPoset M.carrier, HasCCC M.carrier P →
        HasCCC W.carrier (P.lift h.subset)) ∧
      ∀ N : CTM.{u}, W.carrier ⊆ N.carrier → aleph1In N.carrier = aleph1In W.carrier →
        (∀ k ∈ W.carrier, IsCardinalIn W.carrier k → IsCardinalIn N.carrier k) →
        HasInjectionIn N.carrier (powersetIn N.carrier ZFSet.omega) B →
        ¬ PowerAleph1EqContinuumIn N.carrier := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let B' := B ∪ aleph1In M.carrier
  have hB' : B' ∈ M.carrier := union_mem hB h1
  let κ := cardSuccIn M.carrier B'
  have hκ : κ ∈ M.carrier := cardSuccIn_mem hB'
  have hκc : IsCardinalIn M.carrier κ := isCardinalIn_cardSuccIn hB'
  have hκn : ¬ HasInjectionIn M.carrier κ B' := not_hasInjectionIn_cardSuccIn hB'
  have h2κ : aleph2In M.carrier ⊆ κ := by
    rcases (isOrdinal_aleph2In (M := M.carrier)).mem_trichotomous hκc.1 with h | h | h
    · exact hκc.1.isTransitive _ h
    · exact fun _ hx ↦ h ▸ hx
    · exact (hκn (hasInjectionIn_trans hκ h1 hB' (hasInjectionIn_of_mem_cardSuccIn h1 h)
        (hasInjectionIn_of_subset h1 fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)))).elim
  let Q := addOmega1Poset M.carrier κ hκ
  have hQ : IsCountablyClosedIn M.carrier Q := addOmega1Poset_isCountablyClosed hκ
  have hcc : HasAleph2CC M.carrier Q := addOmega1Poset_aleph2_cc_of_ch hCH hκ
  obtain ⟨H, hH, -⟩ := exists_generic M Q Q.one_mem_P
  have hsub : M.carrier ⊆ (M.extend Q hH).carrier := subset_genericExtension Q hH.one_mem
  refine ⟨M.extend Q hH, .of_countablyClosed M hQ hcc hH,
    aleph2CC_and_countablyClosed_preserves_alephOmega M Q hQ hcc hH,
    fun P hP ↦ hQ.hasCCC_lift hH hP, fun N hWN hN1 hcard hr hp ↦ ?_⟩
  have hκN := hWN (hsub hκ)
  have hBN := hWN (hsub hB)
  have hB'N := hWN (hsub hB')
  have hN1W := hcard κ (hsub hκ) (aleph2CC_preserves_cardinals_ge_aleph2 M Q hcc hH hκ hκc h2κ)
  -- an injection of `κ` into `B'`
  have hκB : HasInjectionIn N.carrier κ B' := by
    obtain ⟨e, he, hei⟩ := addOmega1Poset_adds_kappa_subsets M hκ hH
    have hPW : powersetIn (M.extend Q hH).carrier (aleph1In (M.extend Q hH).carrier) ∈
        (M.extend Q hH).carrier := powersetIn_mem aleph1In_mem
    have hP1 := powersetIn_mem (M := N.carrier) (aleph1In_mem (M := N.carrier))
    refine hasInjectionIn_trans hκN (hWN hPW) hB'N ⟨e, hWN he, hei⟩
      (hasInjectionIn_trans (hWN hPW) hP1 hB'N (hasInjectionIn_of_subset (hWN hPW) fun x hx ↦ ?_)
        (hasInjectionIn_trans hP1 (powersetIn_mem omega_mem) hB'N hp
          (hasInjectionIn_trans (powersetIn_mem omega_mem) hBN hB'N hr
            (hasInjectionIn_of_subset hBN fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)))))
    obtain ⟨hx, hx1⟩ := (mem_powersetIn aleph1In_mem).mp hx
    exact (mem_powersetIn aleph1In_mem).mpr ⟨hWN hx, hN1 ▸ hx1⟩
  -- the size of `B'` in `M` is below `κ`
  obtain ⟨θ, hθ, hθo, hθB⟩ := exists_hasBijectionIn_ordinal hB'
  obtain ⟨k, hk, hkb⟩ := hasBijectionIn_symm hθ hB' hθB
  obtain ⟨j, hj, hjb⟩ := hθB
  have hθκ : θ ∈ κ := by
    rcases hθo.mem_trichotomous hκc.1 with h | h | h
    · exact h
    · exact (hκn (h ▸ ⟨j, hj, hjb.1⟩)).elim
    · exact (hκn (hasInjectionIn_trans hκ hθ hB'
        (hasInjectionIn_of_subset hκ (hθo.isTransitive _ h)) ⟨j, hj, hjb.1⟩)).elim
  exact hN1W.2 θ hθκ (hasInjectionIn_trans hκN hB'N (hWN (hsub hθ)) hκB
    ⟨k, hWN (hsub hk), hkb.1⟩)

/-- **Every ccc extension of a model of CH is covered by a model with `2^ℵ₁ > 𝔠`.** -/
theorem exists_powerExtension (M : CTM.{u}) (hCH : CHIn M.carrier) (P : ForcingPoset M.carrier)
    (hP : HasCCC M.carrier P) : ∃ (G : Set ZFSet.{u}) (hG : IsGeneric P G) (N : CTM.{u}),
      OmegaCovers (M.extend P hG).carrier N.carrier ∧
      alephOmegaIn N.carrier = alephOmegaIn (M.extend P hG).carrier ∧
      ¬ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨W, h, hω, hccc, hp⟩ := exists_powerGround M hCH
    (funsIn_mem omega_mem (antichainsIn_mem P))
  have hPW := hccc P hP
  obtain ⟨G, hG, -⟩ := exists_generic W (P.lift h.subset) P.one_mem_P
  have hG' := hG.of_lift
  have hc := h.extend hPW hG
  refine ⟨G, hG', W.extend _ hG, hc, ?_, hp _ (subset_genericExtension _ hG.one_mem)
    (ccc_aleph1In_eq W _ hPW hG) (fun k hk hkc ↦ ccc_preserves_cardinals W _ hPW hG hk hkc) ?_⟩
  · rw [ccc_alephOmegaIn_eq W _ hPW hG, ccc_alephOmegaIn_eq M P hP hG', hω]
  · rw [hc.powersetIn_omega_eq]
    exact hc.hasInjectionIn_up (ccc_powersetIn_injects_funsIn_antichains M P hG' omega_mem)

/-- In any model there are at most `𝔠` sequences of antichains of the poset for a Cohen real. -/
private theorem funsIn_antichains_le (M : Set ZFSet.{u}) [TransitiveModel M] :
    HasInjectionIn M (funsIn M ZFSet.omega (antichainsIn M (realPoset M)))
      (powersetIn M ZFSet.omega) := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hA := antichainsIn_mem (realPoset M)
  have hPW := powersetIn_mem hW
  have hWW := prod_mem hW hW
  have hsub : antichainsIn M (realPoset M) ⊆ powersetIn M ZFSet.omega := fun A hA ↦ by
    obtain ⟨h1, h2⟩ := (mem_antichainsIn _).mp hA
    exact (mem_powersetIn hW).mpr ⟨h1, h2.1⟩
  exact hasInjectionIn_trans (funsIn_mem hW hA) (funsIn_mem hW hPW) hPW
    (hasInjectionIn_funsIn_of_codomain hW hA hPW (hasInjectionIn_of_subset hA hsub))
    (hasInjectionIn_trans (funsIn_mem hW hPW) (powersetIn_mem hWW) hPW
      (hasInjectionIn_funsIn_powersetIn hW hW)
      (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega))

/-- **After adding one Cohen real, every ccc extension of a model of CH is covered by a model with
`2^ℵ₁ > 𝔠` and a Souslin tree.** -/
theorem exists_powerExtension_souslinTree (M : CTM.{u}) (hCH : CHIn M.carrier)
    (P : ForcingPoset M.carrier) (hP : HasCCC M.carrier P) :
    ∃ (G : Set ZFSet.{u}) (hG : IsGeneric P G) (r : Set ZFSet.{u})
      (hr : IsGeneric (realPoset (M.extend P hG).carrier) r) (N : CTM.{u}),
      OmegaCovers ((M.extend P hG).extend _ hr).carrier N.carrier ∧
      alephOmegaIn N.carrier = alephOmegaIn ((M.extend P hG).extend _ hr).carrier ∧
      ¬ PowerAleph1EqContinuumIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨W, h, hω, hccc, hp⟩ := exists_powerGround M hCH
    (funsIn_mem omega_mem (antichainsIn_mem P))
  have hPW := hccc P hP
  obtain ⟨G, hG, -⟩ := exists_generic W (P.lift h.subset) P.one_mem_P
  have hG' := hG.of_lift
  have hc := h.extend hPW hG
  have hωG : alephOmegaIn (W.extend _ hG).carrier = alephOmegaIn (M.extend P hG').carrier := by
    rw [ccc_alephOmegaIn_eq W _ hPW hG, ccc_alephOmegaIn_eq M P hP hG', hω]
  have hreals := ccc_powersetIn_injects_funsIn_antichains M P hG' (a := ZFSet.omega) omega_mem
  have hBG : funsIn M.carrier ZFSet.omega (antichainsIn M.carrier P) ∈ (M.extend P hG').carrier :=
    subset_genericExtension P hG'.one_mem (funsIn_mem omega_mem (antichainsIn_mem P))
  -- add a Cohen real to both models
  obtain ⟨r, hr, -⟩ := exists_generic (W.extend _ hG) ((realPoset (M.extend P hG').carrier).lift
    hc.subset) (realPoset (M.extend P hG').carrier).one_mem_P
  have hcr : HasCCC (W.extend _ hG).carrier
      ((realPoset (M.extend P hG').carrier).lift hc.subset) :=
    realPoset_hasCCC (M := (W.extend _ hG).carrier)
  have hr' := hr.of_lift
  have hc' := hc.extend hcr hr
  have hcM : HasCCC (M.extend P hG').carrier (realPoset (M.extend P hG').carrier) :=
    realPoset_hasCCC
  refine ⟨G, hG', r, hr', (W.extend _ hG).extend _ hr, hc', ?_, hp _
    (fun x hx ↦ subset_genericExtension _ hr.one_mem (subset_genericExtension _ hG.one_mem hx))
    ((ccc_aleph1In_eq _ _ hcr hr).trans (ccc_aleph1In_eq W _ hPW hG))
    (fun k hk hkc ↦ ccc_preserves_cardinals _ _ hcr hr (subset_genericExtension _ hG.one_mem hk)
      (ccc_preserves_cardinals W _ hPW hG hk hkc)) ?_,
    CohenTree.existsBinarySouslinTreeIn_extend (W.extend _ hG) hr⟩
  · rw [ccc_alephOmegaIn_eq _ _ hcr hr, ccc_alephOmegaIn_eq _ _ hcM hr', hωG]
  · rw [hc'.powersetIn_omega_eq]
    have hsr : (M.extend P hG').carrier ⊆ ((M.extend P hG').extend _ hr').carrier :=
      subset_genericExtension _ hr'.one_mem
    have hup {a b : ZFSet.{u}} (hi : HasInjectionIn (M.extend P hG').carrier a b) :
        HasInjectionIn ((M.extend P hG').extend _ hr').carrier a b := by
      obtain ⟨e, he, hei⟩ := hi
      exact ⟨e, hsr he, hei⟩
    have hPG := powersetIn_mem (M := (M.extend P hG').carrier) omega_mem
    have hA := funsIn_mem (M := (M.extend P hG').carrier) omega_mem
      (antichainsIn_mem (realPoset (M.extend P hG').carrier))
    exact hc'.hasInjectionIn_up (hasInjectionIn_trans (powersetIn_mem omega_mem) (hsr hA) (hsr hBG)
      (ccc_powersetIn_injects_funsIn_antichains (M.extend P hG') _ hr' omega_mem)
      (hup (hasInjectionIn_trans hA hPG hBG (funsIn_antichains_le _) hreals)))

end TopologyByExample.Forcing
