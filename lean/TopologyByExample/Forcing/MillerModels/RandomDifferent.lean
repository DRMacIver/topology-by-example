/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Decide
public import TopologyByExample.Forcing.SplittingCompacta.IterationSupport
public import TopologyByExample.Forcing.SplittingCompacta.RandomPart
public import TopologyByExample.Forcing.MillerModels.EventuallyDifferent
import TopologyByExample.Forcing.FSRandom.Cichon
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import all TopologyByExample.Forcing.Examples.RandomCichonBase
import all TopologyByExample.Forcing.SplittingCompacta.Random
import all TopologyByExample.Forcing.SplittingCompacta.RandomPart

/-!
# Eventually different functions from random reals

After adding at least `ℵ₂` random reals, any `ℵ₁` reals belong to the extension by the random reals
with coordinates in a set `W` of size `ℵ₁`. A random real with coordinates outside `W` is random
over this extension. After the finite-support iteration of random forcing of length `ω₂`, any `ℵ₁`
reals belong to an earlier stage, over which the next real is random. So in both cases there are
functions eventually different from any `ℵ₁` given ones.

The set `W` is constructed as in the proof of `randomPoset_not_meagreUniformityEqAleph1In`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Forcing.SplittingCompacta

/-- **After adding at least `ℵ₂` random reals there are functions eventually different from any
`ℵ₁` given ones.** -/
theorem randomPoset_eventuallyDifferentIn (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hωκ : ZFSet.omega ⊆ κ) (h2 : aleph2In M.carrier ⊆ κ)
    (hπ : HasInjectionIn M.carrier (ZFSet.prod κ ZFSet.omega) κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G) :
    EventuallyDifferentIn (M.extend _ hG).carrier := by
  let P := randomPoset M.carrier κ hκ hωκ
  let V := (M.extend P hG).carrier
  have hccc : HasCCC M.carrier P := randomPoset_hasCCC hκ hωκ
  have hsub : M.carrier ⊆ V := subset_genericExtension P hG.one_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hoV := hsub ho
  have h1 : aleph1In V = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  obtain ⟨π, hπ, hπi⟩ := hπ
  refine eventuallyDifferentIn_of_random fun D hD hDω hD1 ↦ ?_
  change D ∈ V at hD
  -- A set coding the members of `D`.
  obtain ⟨R, hR, hRD⟩ : ∃ R ∈ V, ∀ x ∈ D, ∃ ξ ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega,
      (ZFSet.pair ξ n ∈ R ↔ n ∈ x) := by
    obtain ⟨g, hg, hgi⟩ := hD1
    change IsInjection D (aleph1In V) g at hgi
    rw [h1] at hgi
    refine ⟨ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, z = ZFSet.pair ξ n ∧
      ∃ x ∈ D, ZFSet.pair x ξ ∈ g ∧ n ∈ x) (ZFSet.prod (aleph1In M.carrier) ZFSet.omega),
      sep_mem_of_definable (by zfdef) (prod_mem hoV hωV), fun x hx ↦ ?_⟩
    have hξ := apply_mem_codomain hgi.1 hx
    have hxξ := pair_apply_mem (isFunction_of_isFunc hgi.1) ((dom_eq_of_isFunc hgi.1).symm ▸ hx)
    refine ⟨_, hξ, fun n hn ↦ ?_⟩
    rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩)]
    constructor
    · rintro ⟨ξ, hξ', m, -, he, y, hy, hyξ, hm⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hgi.2 x hx y hy _ hξ' hxξ hyξ ▸ hm
    · exact fun h ↦ ⟨_, hξ, n, hn, rfl, x, hx, hxξ, h⟩
  have hO := prod_mem ho hω
  obtain ⟨S, hS, hSR⟩ : ∃ S ∈ V, S ⊆ ZFSet.prod (aleph1In M.carrier) ZFSet.omega ∧
      ∀ z ∈ ZFSet.prod (aleph1In M.carrier) ZFSet.omega, z ∈ S ↔ z ∈ R :=
    ⟨R ∩ ZFSet.prod (aleph1In M.carrier) ZFSet.omega, inter_mem hR (hsub hO),
      fun _ h ↦ (ZFSet.mem_inter.mp h).2, fun z hz ↦ by simp [ZFSet.mem_inter, hz]⟩
  obtain ⟨τ, hτ, hτn, rfl⟩ := hS
  obtain ⟨F, hF, -, hFi⟩ := ccc_nice_antichain_map M P hO hτ hτn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hO (antichainsIn_mem P)).mp hF
  -- The coordinates used by the antichains.
  obtain ⟨hI, hI1⟩ := randomPoset_support_card_le (M := M.carrier) hκ hωκ hO ho
    isOrdinal_aleph1In (omega_subset_alephNatIn 1)
    (hasInjectionIn_infinite_ord_prod_omega ho isOrdinal_aleph1In (omega_subset_alephNatIn 1)) hF
  let E := funsIn M.carrier ZFSet.omega.{u} κ
  let T := powersetIn M.carrier rndBinSeqs.{u}
  let I := ZFSet.sep (fun x ↦ ∃ u ∈ ZFSet.prod (aleph1In M.carrier) ZFSet.omega,
    ∃ p ∈ apply F u, ∃ e ∈ E, ∃ t ∈ T, p = ZFSet.pair e t ∧
      ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e) κ
  let W := I ∪ ZFSet.omega.{u}
  have hW : W ∈ M.carrier := union_mem hI hω
  have hωW : ZFSet.omega ⊆ W := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hWκ : W ⊆ κ := fun _ h ↦ (ZFSet.mem_union.mp h).elim (ZFSet.sep_subset ·) (hωκ ·)
  obtain ⟨-, hB⟩ := rnd_bad_coords_inj (M := M.carrier) hκ hπ hπi aleph2In_mem hW ho
    (rnd_union_omega_inj_aleph1 hI hI1)
  obtain ⟨i, hi, hiW⟩ : ∃ i ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega,
      apply π (ZFSet.pair i n) ∉ W := by
    by_contra! hcon
    refine not_hasInjectionIn_aleph2In_aleph1In (M := M.carrier) ?_
    convert hB using 1
    refine ZFSet.ext fun i ↦ ⟨fun hi ↦ ?_, fun h ↦ ZFSet.sep_subset h⟩
    obtain ⟨n, hn, hin⟩ := hcon i hi
    have hz := ZFSet.pair_mem_prod.mpr ⟨h2 hi, hn⟩
    exact ZFSet.mem_sep.mpr ⟨hi, n, hn, _, hz, rfl, _, hin,
      pair_apply_mem (isFunction_of_isFunc hπi.1) ((dom_eq_of_isFunc hπi.1).symm ▸ hz)⟩
  let Q := randomPoset M.carrier W hW hωW
  have hGW := (randomInclusion hκ hωκ hW hωW hWκ).preimage_isGeneric hG
  let N := (M.extend Q hGW).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension Q hGW.one_mem
  have hr := rndReal_mem_cantorRealsIn M hκ hωκ hπ hπi (h2 hi) hG
  obtain ⟨hr, hrf⟩ := (mem_cantorRealsIn (M := V)).mp hr.1
  refine ⟨N, inferInstance, fun x hx ↦ ?_, _, hr, hrf, fun c hc hcn ↦
    avoids_nullCode M hκ hωκ hπ hπi hG hW hωW hWκ (h2 hi) hiW hc hcn⟩
  obtain ⟨ξ, hξ, hξx⟩ := hRD x hx
  have hg : genericSet Q ((randomInclusion hκ hωκ hW hωW hWκ).preimage G) ∈ N :=
    genericSet_mem_genericExtension Q hGW.toIsFilter
  have hFN := hMN hFM
  have hξN := hMN (trans ho hξ)
  have hAN := hMN (antichainsIn_mem P)
  have hx' : x = ZFSet.sep (fun n ↦ ∃ A ∈ antichainsIn M.carrier P,
      ZFSet.pair (ZFSet.pair ξ n) A ∈ F ∧
        ∃ q ∈ A, q ∈ genericSet Q ((randomInclusion hκ hωκ hW hωW hWκ).preimage G))
      ZFSet.omega := by
    refine ZFSet.ext fun n ↦ ?_
    have hxω := ((mem_powersetIn hωV).mp (hDω hx)).2
    rw [ZFSet.mem_sep]
    refine ⟨fun hn ↦ ⟨hxω hn, ?_⟩, fun ⟨hn, A, _, hA, q, hq, hqG⟩ ↦ ?_⟩
    · have hz := ZFSet.pair_mem_prod.mpr ⟨hξ, hxω hn⟩
      obtain ⟨q, hq, hqG⟩ := (hFi _ hz G hG).mp
        ((hSR.2 _ hz).mpr ((hξx n (hxω hn)).mpr hn))
      refine ⟨_, apply_mem_codomain hFf hz, pair_apply_mem (isFunction_of_isFunc hFf)
        ((dom_eq_of_isFunc hFf).symm ▸ hz), q, hq, (mem_genericSet hGW.subset).mpr ?_⟩
      rw [mem_preimage_randomInclusion hκ hωκ hW hωW hWκ hG.subset]
      obtain ⟨e, he, t, ht, rfl, hei, -⟩ := (mem_randomPoset_P hκ hωκ).mp (hG.subset hqG)
      refine ⟨hqG, e, t, rfl, fun y hy ↦ ?_⟩
      obtain ⟨j, hj⟩ := mem_ran.mp hy
      obtain ⟨hjω, hyκ⟩ := ZFSet.pair_mem_prod.mp (hei.1.1 hj)
      exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr
        ⟨hyκ, _, hz, _, hq, e, he, t, ht, rfl, j, hjω, hj⟩))
    · have hz := ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩
      rw [mem_genericSet hGW.subset, mem_preimage_randomInclusion hκ hωκ hW hωW hWκ hG.subset]
        at hqG
      refine (hξx n hn).mp ((hSR.2 _ hz).mp ((hFi _ hz G hG).mpr ⟨q, ?_, hqG.1⟩))
      rwa [apply_eq_of_mem (isFunction_of_isFunc hFf) hA]
  rw [hx']
  exact sep_mem_of_definable (by zfdef) (hMN hω)

/-- After adding `ℵ₂` random reals there are functions eventually different from any `ℵ₁` given
ones. -/
theorem randomPoset_aleph2_eventuallyDifferentIn (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier (aleph2In M.carrier) aleph2In_mem
      (omega_subset_alephNatIn 2)) G) :
    EventuallyDifferentIn (M.extend _ hG).carrier :=
  randomPoset_eventuallyDifferentIn M _ _ (fun _ h ↦ h)
    (hasInjectionIn_infinite_ord_prod_omega aleph2In_mem isOrdinal_aleph2In
      (omega_subset_alephNatIn 2)) hG

/-- **After the finite-support iteration of random forcing of length `ω₂` there are functions
eventually different from any `ℵ₁` given ones.** -/
theorem fsRandom_eventuallyDifferentIn {M : CTM.{u}} {b : RandomEscape.Book M} {I : ZFSet.{u}}
    (h : RandomEscape.Bits b I) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b.poset (ZFSet.mem_insert _ _)) G) :
    EventuallyDifferentIn (M.extend _ hG).carrier := by
  refine eventuallyDifferentIn_of_random fun D hD hDω hD1 ↦ ?_
  obtain ⟨α, hα, hDα⟩ := fsIter_aleph1_subset_stage M b.book_mem b.func omega_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) hG hD hDω hD1
  have hr := fsRndReal_mem_cantorRealsIn M b.book_mem b.func b.enum b.stage b.good h.mem h.func
    h.spec hα hG
  obtain ⟨hr, hrf⟩ := (mem_cantorRealsIn
    (M := (M.extend (b.poset (ZFSet.mem_insert _ _)) hG).carrier)).mp hr.1
  exact ⟨_, inferInstance, hDα, _, hr, hrf, fsRndReal_avoids_nullCode M b.book_mem b.func b.enum
    b.stage b.good h.mem h.func h.spec hα hG⟩

end TopologyByExample.Forcing
