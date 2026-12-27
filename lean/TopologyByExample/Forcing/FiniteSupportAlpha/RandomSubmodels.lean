/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SplittingCompacta.Random

/-!
# Random reals over submodels containing a small family

Let `κ` be a cardinal of a transitive model. After adding `κ` random reals, a family of fewer than
`κ` subsets of a countable set of the ground model belongs piecewise to the extension by the random
reals with coordinates in a set `W` of size less than `κ`, and some of the other random reals are
random over this extension.

The proof is that of `randomPoset_eventuallyDifferentIn`, for families of any size below `κ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Forcing.SplittingCompacta

/-- The union of a set with `ω` is not larger than an infinite ordinal which bounds the set. -/
private theorem hasInjectionIn_union_omega {M : Set ZFSet.{u}} [TransitiveModel M] {I μ : ZFSet.{u}}
    (hI : I ∈ M) (hμ : μ ∈ M) (ho : μ.IsOrdinal) (hω : ZFSet.omega ⊆ μ)
    (h : HasInjectionIn M I μ) : HasInjectionIn M (I ∪ ZFSet.omega) μ := by
  have hωM := omega_mem (M := M)
  have hU := union_mem hI hωM
  have hP := prod_mem hμ hωM
  refine hasInjectionIn_trans hU hP hμ ?_ (hasInjectionIn_infinite_ord_prod_omega hμ ho hω)
  obtain ⟨g, hg, hgf, hgi⟩ := h
  have h0 : zfNat.{u} 0 ∈ M := trans hωM (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ M := trans hωM (zfNat_mem_omega 1)
  have h01 : zfNat.{u} 0 ≠ zfNat 1 := fun h ↦ zero_ne_one (zfNat_injective h)
  let f := ZFSet.sep (fun z ↦ ∃ x ∈ I ∪ ZFSet.omega, ∃ y ∈ μ,
    (x ∈ I ∧ ZFSet.pair x y ∈ g ∧ z = ZFSet.pair x (ZFSet.pair y (zfNat 0))) ∨
    (x ∉ I ∧ y = x ∧ z = ZFSet.pair x (ZFSet.pair y (zfNat 1))))
    (ZFSet.prod (I ∪ ZFSet.omega) (ZFSet.prod μ ZFSet.omega))
  have hf {x w : ZFSet.{u}} (hz : ZFSet.pair x w ∈ f) : ∃ y ∈ μ,
      (x ∈ I ∧ ZFSet.pair x y ∈ g ∧ w = ZFSet.pair y (zfNat 0)) ∨
      (x ∉ I ∧ y = x ∧ w = ZFSet.pair y (zfNat 1)) := by
    obtain ⟨-, x', -, y, hy, ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩⟩ := ZFSet.mem_sep.mp hz <;>
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
    · exact ⟨y, hy, .inl ⟨h1, h2, rfl⟩⟩
    · exact ⟨y, hy, .inr ⟨h1, h2, rfl⟩⟩
  refine ⟨f, sep_mem_of_definable (by zfdef) (prod_mem hU hP), ⟨ZFSet.sep_subset,
    fun x hx ↦ ?_⟩, fun x hx x' hx' w _ hw hw' ↦ ?_⟩
  · by_cases hxI : x ∈ I
    · obtain ⟨y, hy, hu⟩ := hgf.2 x hxI
      have hyμ := (ZFSet.pair_mem_prod.mp (hgf.1 hy)).2
      refine ⟨ZFSet.pair y (zfNat 0), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx,
        ZFSet.pair_mem_prod.mpr ⟨hyμ, zfNat_mem_omega 0⟩⟩, x, hx, y, hyμ, .inl ⟨hxI, hy, rfl⟩⟩,
        fun w hw ↦ ?_⟩
      obtain ⟨y', -, ⟨-, h, rfl⟩ | ⟨h, -⟩⟩ := hf hw
      · rw [hu y' h]
      · exact (h hxI).elim
    · have hxω := (ZFSet.mem_union.mp hx).resolve_left hxI
      refine ⟨ZFSet.pair x (zfNat 1), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx,
        ZFSet.pair_mem_prod.mpr ⟨hω hxω, zfNat_mem_omega 1⟩⟩, x, hx, x, hω hxω,
        .inr ⟨hxI, rfl, rfl⟩⟩, fun w hw ↦ ?_⟩
      obtain ⟨y', -, ⟨h, -⟩ | ⟨-, rfl, rfl⟩⟩ := hf hw
      · exact (hxI h).elim
      · rfl
  · obtain ⟨y, hy, ⟨h1, h2, rfl⟩ | ⟨-, rfl, rfl⟩⟩ := hf hw <;>
    obtain ⟨y', -, ⟨h3, h4, h5⟩ | ⟨-, rfl, h5⟩⟩ := hf hw' <;>
    obtain ⟨h6, h7⟩ := ZFSet.pair_inj.mp h5
    · exact hgi x h1 x' h3 y hy h2 (h6 ▸ h4)
    · exact (h01 h7).elim
    · exact (h01 h7.symm).elim
    · exact h6

/-- **Random reals over small families.** After adding `κ` random reals, where `κ` is an uncountable
cardinal, for each family of fewer than `κ` subsets of a countable set of the ground model there is
a transitive model which contains all members of the family and over which some real is random. -/
theorem randomPoset_exists_random_over (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hωκ : ZFSet.omega ⊆ κ) (hcard : IsCardinalIn M.carrier κ) (hω1 : ZFSet.omega ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G) {A D μ : ZFSet.{u}}
    (hA : A ∈ M.carrier) (hAc : IsCountableIn M.carrier A) (hD : D ∈ (M.extend _ hG).carrier)
    (hDA : ∀ x ∈ D, x ⊆ A) (hμ : μ ∈ κ) (hDμ : HasInjectionIn (M.extend _ hG).carrier D μ) :
    ∃ (N : Set ZFSet.{u}) (_ : TransitiveModel N), (∀ x ∈ D, x ∈ N) ∧
      ∃ r ∈ (M.extend _ hG).carrier, ZFSet.IsFunc ZFSet.omega (zfNat 2) r ∧
        ∀ c ∈ N, IsNullCodeIn N c → ¬ InNullCode r c := by
  let P := randomPoset M.carrier κ hκ hωκ
  let V := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ V := subset_genericExtension P hG.one_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  -- We may assume that the bound is infinite.
  wlog hωμ : ZFSet.omega ⊆ μ generalizing μ
  · refine this hω1 ?_ fun _ h ↦ h
    have hμω : μ ∈ ZFSet.omega.{u} := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hcard.1.mem hμ) isOrdinal_omega with h | h | h
      · exact h
      · exact (hωμ (h ▸ fun _ h ↦ h)).elim
      · exact (hωμ ((hcard.1.mem hμ).isTransitive _ h)).elim
    exact hasInjectionIn_trans hD (hsub (trans hκ hμ)) (hsub hω) hDμ (hasInjectionIn_of_subset
      (hsub (trans hκ hμ)) (isOrdinal_omega.isTransitive _ hμω))
  have ho : μ ∈ M.carrier := trans hκ hμ
  have hμo := hcard.1.mem hμ
  have hoV := hsub ho
  have hAV := hsub hA
  obtain ⟨π, hπ, hπi⟩ := hasInjectionIn_infinite_ord_prod_omega hκ hcard.1 hωκ
  -- A set coding the members of `D`.
  obtain ⟨R, hR, hRD⟩ : ∃ R ∈ V, ∀ x ∈ D, ∃ ξ ∈ μ, ∀ n ∈ A, (ZFSet.pair ξ n ∈ R ↔ n ∈ x) := by
    obtain ⟨g, hg, hgi⟩ := hDμ
    change D ∈ V at hD
    change g ∈ V at hg
    refine ⟨ZFSet.sep (fun z ↦ ∃ ξ ∈ μ, ∃ n ∈ A, z = ZFSet.pair ξ n ∧
      ∃ x ∈ D, ZFSet.pair x ξ ∈ g ∧ n ∈ x) (ZFSet.prod μ A),
      sep_mem_of_definable (by zfdef) (prod_mem hoV hAV), fun x hx ↦ ?_⟩
    have hξ := apply_mem_codomain hgi.1 hx
    have hxξ := pair_apply_mem (isFunction_of_isFunc hgi.1) ((dom_eq_of_isFunc hgi.1).symm ▸ hx)
    refine ⟨_, hξ, fun n hn ↦ ?_⟩
    rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩)]
    constructor
    · rintro ⟨ξ, hξ', m, -, he, y, hy, hyξ, hm⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hgi.2 x hx y hy _ hξ' hxξ hyξ ▸ hm
    · exact fun h ↦ ⟨_, hξ, n, hn, rfl, x, hx, hxξ, h⟩
  have hO := prod_mem ho hA
  have hOμ : HasInjectionIn M.carrier (ZFSet.prod μ A) μ :=
    hasInjectionIn_trans hO (prod_mem ho hω) ho
      (hasInjectionIn_prod_map ho hA ho hω (hasInjectionIn_refl ho) hAc)
      (hasInjectionIn_infinite_ord_prod_omega ho hμo hωμ)
  obtain ⟨S, hS, hSR⟩ : ∃ S ∈ V, S ⊆ ZFSet.prod μ A ∧
      ∀ z ∈ ZFSet.prod μ A, z ∈ S ↔ z ∈ R :=
    ⟨R ∩ ZFSet.prod μ A, inter_mem hR (hsub hO), fun _ h ↦ (ZFSet.mem_inter.mp h).2,
      fun z hz ↦ by simp [ZFSet.mem_inter, hz]⟩
  obtain ⟨τ, hτ, hτn, rfl⟩ := hS
  obtain ⟨F, hF, -, hFi⟩ := ccc_nice_antichain_map M P hO hτ hτn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hO (antichainsIn_mem P)).mp hF
  -- The coordinates used by the antichains.
  obtain ⟨hI, hI1⟩ := randomPoset_support_card_le (M := M.carrier) hκ hωκ hO ho hμo hωμ hOμ hF
  let E := funsIn M.carrier ZFSet.omega.{u} κ
  let T := powersetIn M.carrier rndBinSeqs.{u}
  let I := ZFSet.sep (fun x ↦ ∃ u ∈ ZFSet.prod μ A, ∃ p ∈ apply F u, ∃ e ∈ E, ∃ t ∈ T,
    p = ZFSet.pair e t ∧ ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e) κ
  let W := I ∪ ZFSet.omega.{u}
  have hW : W ∈ M.carrier := union_mem hI hω
  have hωW : ZFSet.omega ⊆ W := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hWκ : W ⊆ κ := fun _ h ↦ (ZFSet.mem_union.mp h).elim (ZFSet.sep_subset ·) (hωκ ·)
  obtain ⟨-, hB⟩ := rnd_bad_coords_inj (M := M.carrier) hκ hπ hπi hκ hW ho
    (hasInjectionIn_union_omega hI ho hμo hωμ hI1)
  obtain ⟨i, hi, hiW⟩ : ∃ i ∈ κ, ∀ n ∈ ZFSet.omega, apply π (ZFSet.pair i n) ∉ W := by
    by_contra! hcon
    refine hcard.2 μ hμ ?_
    convert hB using 1
    refine ZFSet.ext fun i ↦ ⟨fun hi ↦ ?_, fun h ↦ ZFSet.sep_subset h⟩
    obtain ⟨n, hn, hin⟩ := hcon i hi
    have hz := ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
    exact ZFSet.mem_sep.mpr ⟨hi, n, hn, _, hz, rfl, _, hin,
      pair_apply_mem (isFunction_of_isFunc hπi.1) ((dom_eq_of_isFunc hπi.1).symm ▸ hz)⟩
  let Q := randomPoset M.carrier W hW hωW
  have hGW := (randomInclusion hκ hωκ hW hωW hWκ).preimage_isGeneric hG
  let N := (M.extend Q hGW).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension Q hGW.one_mem
  have hr := rndReal_mem_cantorRealsIn M hκ hωκ hπ hπi hi hG
  obtain ⟨hr, hrf⟩ := (mem_cantorRealsIn (M := V)).mp hr.1
  refine ⟨N, inferInstance, fun x hx ↦ ?_, _, hr, hrf, fun c hc hcn ↦
    avoids_nullCode M hκ hωκ hπ hπi hG hW hωW hWκ hi hiW hc hcn⟩
  obtain ⟨ξ, hξ, hξx⟩ := hRD x hx
  have hg : genericSet Q ((randomInclusion hκ hωκ hW hωW hWκ).preimage G) ∈ N :=
    genericSet_mem_genericExtension Q hGW.toIsFilter
  have hFN := hMN hFM
  have hξN := hMN (trans ho hξ)
  have hAN := hMN (antichainsIn_mem P)
  have hx' : x = ZFSet.sep (fun n ↦ ∃ B ∈ antichainsIn M.carrier P,
      ZFSet.pair (ZFSet.pair ξ n) B ∈ F ∧
        ∃ q ∈ B, q ∈ genericSet Q ((randomInclusion hκ hωκ hW hωW hWκ).preimage G)) A := by
    refine ZFSet.ext fun n ↦ ?_
    have hxA := hDA x hx
    rw [ZFSet.mem_sep]
    refine ⟨fun hn ↦ ⟨hxA hn, ?_⟩, fun ⟨hn, B, _, hB, q, hq, hqG⟩ ↦ ?_⟩
    · have hz := ZFSet.pair_mem_prod.mpr ⟨hξ, hxA hn⟩
      obtain ⟨q, hq, hqG⟩ := (hFi _ hz G hG).mp
        ((hSR.2 _ hz).mpr ((hξx n (hxA hn)).mpr hn))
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
      rwa [apply_eq_of_mem (isFunction_of_isFunc hFf) hB]
  rw [hx']
  exact sep_mem_of_definable (by zfdef) (hMN hA)

end TopologyByExample.Forcing
