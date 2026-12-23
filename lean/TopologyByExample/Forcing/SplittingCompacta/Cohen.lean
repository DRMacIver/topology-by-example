/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.Over
public import TopologyByExample.Forcing.Layer017
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.CohenSymmetry.Names
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer016
import TopologyByExample.Forcing.Layer018
import Mathlib.Data.Set.Finite.Lattice

/-!
# Cohen reals split with supports

The support of a condition for adding `κ` Cohen reals is the finite set of indices of the reals
about which it says something. The conditions with support in `W` form a complete suborder. If
`D` is an infinite set of integers in the submodel given by `W`, and `i` is not in `W`, then a
finite condition can be extended by any prescribed value of the real `i` at some large
member of `D`, so this real splits `D`. If `κ` is at least the continuum of the extension, the
extension has `𝔠` splitting reals with countable supports.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel CohenSymmetry

section Poset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ W p q : ZFSet.{u}}

private theorem sub_poset (hκ : κ ∈ M) (hW : W ∈ M) (hWκ : W ⊆ κ) :
    p ∈ (cohenPoset M W hW).P ↔ p ∈ (cohenPoset M κ hκ).P ∧ dom (dom p) ⊆ W := by
  rw [mem_cohenPoset_P hκ, mem_cohenPoset_P hW]
  constructor
  · rintro ⟨h₁, h₂, h₃⟩
    refine ⟨⟨h₁, fun z hz ↦ ?_, h₃⟩, fun i hi ↦ ?_⟩
    · obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h₂ hz)
      obtain ⟨i, hi, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hWκ hi, hn⟩, hb⟩
    · obtain ⟨n, hn⟩ := mem_dom.mp hi
      obtain ⟨b, hb⟩ := mem_dom.mp hn
      exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (h₂ hb)).1).1
  · rintro ⟨⟨h₁, h₂, h₃⟩, h⟩
    refine ⟨h₁, fun z hz ↦ ?_, h₃⟩
    obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h₂ hz)
    obtain ⟨i, hi, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨h (mem_dom.mpr ⟨n, mem_dom.mpr ⟨b, hz⟩⟩), hn⟩, hb⟩

private theorem mem_of_subset (hκ : κ ∈ M) (hp : p ∈ (cohenPoset M κ hκ).P) (hq : q ∈ M)
    (hqp : q ⊆ p) : q ∈ (cohenPoset M κ hκ).P := by
  rw [mem_cohenPoset_P hκ] at hp ⊢
  refine ⟨hq, hqp.trans hp.2.1, ⟨fun z hz ↦ hp.2.2.1.1 z (hqp hz), fun x y y' h h' ↦
    hp.2.2.1.2 x y y' (hqp h) (hqp h')⟩, isFiniteIn_of_subset (dom_mem hq) (dom_mem hp.1)
      (fun x hx ↦ ?_) hp.2.2.2⟩
  obtain ⟨b, hb⟩ := mem_dom.mp hx
  exact mem_dom.mpr ⟨b, hqp hb⟩

private theorem apply_id {A x : ZFSet.{u}} (hx : x ∈ A) : apply (idFunc A) x = x :=
  apply_eq_of_mem (isFunction_of_isFunc (isBijection_idFunc A).2.1) (pair_mem_idFunc.mpr ⟨hx, rfl⟩)

/-- The conditions with support in `W` form a complete suborder. -/
private def inclusion (hκ : κ ∈ M) (hW : W ∈ M) (hWκ : W ⊆ κ) :
    CompleteEmbedding (cohenPoset M W hW) (cohenPoset M κ hκ) where
  fn := idFunc (cohenPoset M W hW).P
  fn_mem := idFunc_mem (cohenPoset M W hW).P_mem
  isFunc := by
    refine ⟨fun z hz ↦ ?_, (isBijection_idFunc _).2.1.2⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((isBijection_idFunc _).2.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, ((sub_poset hκ hW hWκ).mp hy).1⟩
  map_one := apply_id (cohenPoset M W hW).one_mem_P
  mono := fun p hp q hq h ↦ by
    rw [apply_id hp, apply_id hq, cohenPoset_le_iff]
    exact ⟨((sub_poset hκ hW hWκ).mp hp).1, ((sub_poset hκ hW hWκ).mp hq).1,
      ((cohenPoset_le_iff hW).mp h).2.2⟩
  incompat := fun p hp q hq h ⟨r, hr, hrp, hrq⟩ ↦ h (by
    rw [apply_id hp, cohenPoset_le_iff] at hrp
    rw [apply_id hq, cohenPoset_le_iff] at hrq
    exact cohenPoset_union_compat hW hp hq fun x y y' hy hy' ↦
      ((mem_cohenPoset_P hκ).mp hr).2.2.1.2 x y y' (hrp.2.2 hy) (hrq.2.2 hy'))
  reduction := fun p hp ↦ by
    have hpM := trans (cohenPoset M κ hκ).P_mem hp
    have hWω : ZFSet.prod W ZFSet.omega ∈ M := prod_mem hW omega_mem
    have hqM : restrict p (ZFSet.prod W ZFSet.omega) ∈ M := restrict_mem hpM hWω
    have hqp : restrict p (ZFSet.prod W ZFSet.omega) ⊆ p := fun z hz ↦ (mem_restrict.mp hz).1
    refine ⟨restrict p (ZFSet.prod W ZFSet.omega), (sub_poset hκ hW hWκ).mpr
      ⟨mem_of_subset hκ hp hqM hqp, fun i hi ↦ ?_⟩, fun q' hq' hle ↦ ?_⟩
    · obtain ⟨n, hn⟩ := mem_dom.mp hi
      obtain ⟨b, hb⟩ := mem_dom.mp hn
      exact (ZFSet.pair_mem_prod.mp (pair_mem_restrict.mp hb).2).1
    · rw [apply_id hq']
      refine cohenPoset_union_compat hκ ((sub_poset hκ hW hWκ).mp hq').1 hp fun x y y' hy hy' ↦ ?_
      have hq := (mem_cohenPoset_P hW).mp hq'
      exact hq.2.2.1.2 x y y' hy (((cohenPoset_le_iff hW).mp hle).2.2
        (pair_mem_restrict.mpr ⟨hy', (ZFSet.pair_mem_prod.mp (hq.2.1 hy)).1⟩))

/-- A bit can be added to the union of two compatible conditions which do not decide it. -/
private theorem exists_extension (hκ : κ ∈ M) (hp : p ∈ (cohenPoset M κ hκ).P)
    (hq : q ∈ (cohenPoset M κ hκ).P) (hc : (cohenPoset M κ hκ).Compat p q) {i n v : ZFSet.{u}}
    (hi : i ∈ κ) (hn : n ∈ ZFSet.omega) (hv : v ∈ zfNat.{u} 2)
    (hpn : ZFSet.pair i n ∉ dom p) (hqn : ZFSet.pair i n ∉ dom q) :
    ∃ r ∈ (cohenPoset M κ hκ).P, p ⊆ r ∧ q ⊆ r ∧ ZFSet.pair (ZFSet.pair i n) v ∈ r := by
  obtain ⟨t, ht, htp, htq⟩ := hc
  have hpM := trans (cohenPoset M κ hκ).P_mem hp
  have hqM := trans (cohenPoset M κ hκ).P_mem hq
  have hu : p ∪ q ∈ (cohenPoset M κ hκ).P := mem_of_subset hκ ht (union_mem hpM hqM) fun z hz ↦
    (ZFSet.mem_union.mp hz).elim (((cohenPoset_le_iff hκ).mp htp).2.2 ·)
      (((cohenPoset_le_iff hκ).mp htq).2.2 ·)
  obtain ⟨huM, hus, huf, hufin⟩ := (mem_cohenPoset_P hκ).mp hu
  have hnd : ZFSet.pair i n ∉ dom (p ∪ q) := fun h ↦ by
    obtain ⟨b, hb⟩ := mem_dom.mp h
    exact (ZFSet.mem_union.mp hb).elim (fun h ↦ hpn (mem_dom.mpr ⟨b, h⟩))
      fun h ↦ hqn (mem_dom.mpr ⟨b, h⟩)
  have hx : ZFSet.pair i n ∈ M := pair_mem (trans hκ hi) (trans omega_mem hn)
  have hz : ZFSet.pair (ZFSet.pair i n) v ∈ M :=
    pair_mem hx (trans (trans omega_mem (zfNat_mem_omega 2)) hv)
  refine ⟨insert (ZFSet.pair (ZFSet.pair i n) v) (p ∪ q), (mem_cohenPoset_P hκ).mpr
    ⟨insert_mem hz huM, fun z hz ↦ ?_, ⟨fun z hz ↦ ?_, fun x y y' h h' ↦ ?_⟩, ?_⟩,
    fun z hz ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inl hz)),
    fun z hz ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inr hz)), ZFSet.mem_insert _ _⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩, hv⟩
    · exact hus hz
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ⟨_, _, rfl⟩
    · exact huf.1 z hz
  · rcases ZFSet.mem_insert_iff.mp h with h | h <;> rcases ZFSet.mem_insert_iff.mp h' with h' | h'
    · exact (ZFSet.pair_inj.mp h).2.trans (ZFSet.pair_inj.mp h').2.symm
    · exact (hnd ((ZFSet.pair_inj.mp h).1 ▸ mem_dom.mpr ⟨_, h'⟩)).elim
    · exact (hnd ((ZFSet.pair_inj.mp h').1 ▸ mem_dom.mpr ⟨_, h⟩)).elim
    · exact huf.2 x y y' h h'
  · have hd : dom (insert (ZFSet.pair (ZFSet.pair i n) v) (p ∪ q)) =
        insert (ZFSet.pair i n) (dom (p ∪ q)) := by
      ext x
      simp only [mem_dom, ZFSet.mem_insert_iff, ZFSet.pair_inj]
      constructor
      · rintro ⟨b, ⟨h, -⟩ | h⟩
        · exact .inl h
        · exact .inr ⟨b, h⟩
      · rintro (h | ⟨b, h⟩)
        · exact ⟨v, .inl ⟨h, rfl⟩⟩
        · exact ⟨b, .inr h⟩
    rw [hd]
    exact isFiniteIn_insert hx (dom_mem huM) hufin

/-- A finite condition decides only finitely many bits of a real. -/
private theorem exists_undecided (hκ : κ ∈ M) (hp : p ∈ (cohenPoset M κ hκ).P) (i : ZFSet.{u})
    {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) : ∃ k ∈ ZFSet.omega, m ∈ k ∧
      ∀ n ∈ ZFSet.omega, k ∈ n → m ∈ n ∧ ZFSet.pair i n ∉ dom p := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hf : {n : ℕ | ZFSet.pair i (zfNat n) ∈ dom p}.Finite :=
    (finite_domain (finite_bits hκ hp)).preimage fun a _ b _ h ↦
      zfNat_injective (ZFSet.pair_inj.mp h).2
  obtain ⟨b, hb⟩ := Set.Finite.bddAbove hf
  refine ⟨zfNat (max b m + 1), zfNat_mem_omega _, zfNat_mem_iff.mpr (by omega), fun n hn hkn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  rw [zfNat_mem_iff] at hkn
  refine ⟨zfNat_mem_iff.mpr (by omega), fun h ↦ ?_⟩
  have := hb h
  omega

end Poset

variable {κ : ZFSet.{u}}

/-- The support function of the Cohen poset. -/
private theorem exists_support {M : Set ZFSet.{u}} [TransitiveModel M] (hκ : κ ∈ M) :
    ∃ s ∈ M, ZFSet.IsFunc (cohenPoset M κ hκ).P (cntSubsetsIn M κ) s ∧
      ∀ p ∈ (cohenPoset M κ hκ).P, apply s p = dom (dom p) := by
  obtain ⟨s, hs, hsf, h⟩ := exists_selector_of_definable (P := fun p c ↦ c = dom (dom p))
    (cohenPoset M κ hκ).P_mem (cntSubsetsIn_mem hκ) (by zfdef) (by
      intro p hp
      have hpM := trans (cohenPoset M κ hκ).P_mem hp
      have h := coordinates_countable hκ (singleton_mem hpM) (isCountableIn_singleton hpM)
        fun q hq ↦ ZFSet.mem_singleton.mp hq ▸ hp
      rw [coordinates, ZFSet.sUnion_singleton] at h
      exact ⟨_, h, rfl⟩)
  exact ⟨s, hs, hsf, h⟩

/-- **Cohen reals.** The extension splits with supports over the ground model if the continuum is at
most `κ`. -/
theorem cohenPoset_splittingOver (M : CTM.{u}) (hκ : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G)
    (hc : HasInjectionIn (M.extend _ hG).carrier
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) κ) :
    SplittingOver M.carrier (M.extend _ hG).carrier := by
  let P := cohenPoset M.carrier κ hκ
  let V := (M.extend P hG).carrier
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκ
  obtain ⟨s, hs, hsf, hsa⟩ := exists_support hκ
  have hsub : M.carrier ⊆ V := subset_genericExtension P hG.one_mem
  have hg : genericSet P G ∈ V := genericSet_mem_genericExtension P hG.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ genericSet P G ↔ p ∈ G := mem_genericSet hG.subset
  have hPM := P.P_mem
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hO := prod_mem ho ho
  have hAnt := antichainsIn_mem P
  have H : Supports M.carrier V P.P κ s (genericSet P G) :=
    { sub := hsub
      aleph := ccc_aleph1In_eq M P hccc hG
      P_mem := hPM
      κ_mem := hκ
      s_mem := hs
      s_func := hsf
      g_mem := hg
      names := by
        rintro _ ⟨τ, hτ, hτn, rfl⟩ -
        obtain ⟨F, hF, -, h⟩ := ccc_nice_antichain_map M P hO hτ hτn
        obtain ⟨hFM, hFf⟩ := (mem_funsIn hO hAnt).mp hF
        refine ⟨F, hFM, ⟨fun z hz ↦ ?_, hFf.2⟩, fun e he ↦ ?_⟩
        · obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
          obtain ⟨hA, hA'⟩ := (mem_antichainsIn P).mp hA
          exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_cntSubsetsIn hPM).mpr
            ⟨hA, hA'.1, hccc A hA hA'⟩⟩
        · simp only [hgm]
          exact h e he G hG }
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  let r := ZFSet.sep (fun z ↦ ∃ p ∈ genericSet P G, ZFSet.pair z (zfNat 1) ∈ p)
    (ZFSet.prod κ ZFSet.omega)
  have hr : r ∈ V := sep_mem_of_definable (by zfdef) (prod_mem (hsub hκ) hω)
  refine H.splittingOver hr hc fun W hW ↦ ?_
  obtain ⟨hWM, hWκ, -⟩ := (mem_cntSubsetsIn hκ).mp hW
  let Q := cohenPoset M.carrier W hWM
  let i₀ := inclusion hκ hWM hWκ
  have hGW : IsGeneric Q (i₀.preimage G) := i₀.preimage_isGeneric hG
  have hGWm {p : ZFSet.{u}} : p ∈ i₀.preimage G ↔ p ∈ G ∧ dom (dom p) ⊆ W := by
    constructor
    · rintro ⟨hp, h⟩
      rw [show apply i₀.fn p = p from apply_id hp] at h
      exact ⟨h, ((sub_poset hκ hWM hWκ).mp hp).2⟩
    · rintro ⟨h, hp⟩
      have hp := (sub_poset hκ hWM hWκ).mpr ⟨hG.subset h, hp⟩
      exact ⟨hp, by rwa [show apply i₀.fn p = p from apply_id hp]⟩
  refine ⟨(M.extend Q hGW).carrier, inferInstance, subset_genericExtension Q hGW.one_mem,
    ⟨_, genericSet_mem_genericExtension Q hGW.toIsFilter, fun p ↦ ?_⟩, ?_⟩
  · rw [mem_genericSet hGW.subset, hGWm, hgm]
    refine and_congr_right fun hp ↦ ?_
    rw [hsa p (hG.subset hp)]
    exact (and_iff_right (hG.subset hp)).symm
  rintro _ ⟨τ, hτ, hτn, rfl⟩ hDω hinf i hi hiW m hm
  have hωM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨F, hF, -, hFm⟩ := ccc_nice_antichain_map M Q hωM hτ hτn
  have hAQ := antichainsIn_mem Q
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hωM hAQ).mp hF
  have hiM := trans hκ hi
  have hmM := trans hωM hm
  -- Some large member of the set receives a prescribed value.
  have key (v : ZFSet.{u}) (hv : v ∈ zfNat.{u} 2) : ∃ q ∈ G, ∃ n ∈ ZFSet.omega, m ∈ n ∧
      (∃ A ∈ antichainsIn M.carrier Q, ZFSet.pair n A ∈ F ∧ ∃ u ∈ A, u ⊆ q) ∧
        ZFSet.pair (ZFSet.pair i n) v ∈ q := by
    have hvM : v ∈ M.carrier := trans (trans omega_mem (zfNat_mem_omega 2)) hv
    refine meets_of_cofinal hG (by zfdef) fun p hp ↦ ?_
    have hpP := hG.subset hp
    obtain ⟨k, hk, -, hkn⟩ := exists_undecided hκ hpP i hm
    obtain ⟨n, hn, hkn'⟩ := hinf k hk
    have hnω := hDω hn
    obtain ⟨hmn, hnd⟩ := hkn n hnω hkn'
    obtain ⟨u, hu, huG⟩ := (hFm n hnω _ hGW).mp hn
    obtain ⟨huG, huW⟩ := hGWm.mp huG
    obtain ⟨t, ht, htp, htu⟩ := hG.directed hp huG
    obtain ⟨q, hq, hpq, huq, hb⟩ := exists_extension hκ hpP (hG.subset huG)
      ⟨t, hG.subset ht, htp, htu⟩ hi hnω hv hnd fun h ↦ hiW (huW (mem_dom.mpr ⟨n, h⟩))
    exact ⟨q, hq, (cohenPoset_le_iff hκ).mpr ⟨hq, hpP, hpq⟩, n, hnω, hmn, ⟨_,
      apply_mem_codomain hFf hnω, pair_apply_mem (isFunction_of_isFunc hFf)
        ((dom_eq_of_isFunc hFf).symm ▸ hnω), u, hu, huq⟩, hb⟩
  have hread {q n A u : ZFSet.{u}} (hq : q ∈ G) (hn : n ∈ ZFSet.omega) (hA : ZFSet.pair n A ∈ F)
      (hu : u ∈ A) (huq : u ⊆ q) : n ∈ val (i₀.preimage G) τ := by
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hFf) hA
    have huQ := ((mem_antichainsIn Q).mp (apply_mem_codomain hFf hn)).2.1 hu
    have huP := (sub_poset hκ hWM hWκ).mp huQ
    exact (hFm n hn _ hGW).mpr ⟨u, hu, hGWm.mpr ⟨hG.upward hq huP.1
      ((cohenPoset_le_iff hκ).mpr ⟨hG.subset hq, huP.1, huq⟩), huP.2⟩⟩
  constructor
  · obtain ⟨q, hq, n, hn, hmn, ⟨A, -, hA, u, hu, huq⟩, hb⟩ :=
      key (zfNat 1) (zfNat_mem_iff.mpr (by omega))
    exact ⟨n, hread hq hn hA hu huq, hmn, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩, q, hgm.mpr hq, hb⟩⟩
  · obtain ⟨q, hq, n, hn, hmn, ⟨A, -, hA, u, hu, huq⟩, hb⟩ :=
      key (zfNat 0) (zfNat_mem_iff.mpr (by omega))
    refine ⟨n, hread hq hn hA hu huq, hmn, fun h ↦ ?_⟩
    obtain ⟨-, p, hp, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨t, ht, htp, htq⟩ := hG.directed (hgm.mp hp) hq
    have := ((mem_cohenPoset_P hκ).mp (hG.subset ht)).2.2.1.2 _ _ _
      (((cohenPoset_le_iff hκ).mp htp).2.2 h) (((cohenPoset_le_iff hκ).mp htq).2.2 hb)
    exact absurd (zfNat_injective this) (by omega)

/-- After adding `κ` Cohen reals the assumption on supports holds if the continuum is at most
`κ`. -/
theorem cohenPoset_supportedSplittingIn (M : CTM.{u}) (hκ : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G)
    (hc : HasInjectionIn (M.extend _ hG).carrier
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) κ) :
    SupportedSplittingIn (M.extend _ hG).carrier :=
  (cohenPoset_splittingOver M hκ hG hc).supportedSplittingIn

end TopologyByExample.Forcing.SplittingCompacta
