/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.QSetIteration.Ground
public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.FSRandom.Spec
import TopologyByExample.Forcing.Internal.BoundedClosure
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Layer024
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Closed stages of a finite support iteration

In the extension by the whole iteration let a definable relation assign to each subset of a
countable set some subset of another countable set. Then some proper stage of the iteration is
closed: each set in the extension by this stage has a related set in the same extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel MillerReflect
open FilteredBook (exists_max)

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}

/-- The set `x` is read by conditions with domain contained in `β`. -/
private def Appears (P S g J x β : ZFSet.{u}) : Prop :=
  ∃ E ∈ S, (∀ p ∈ P, ∀ m ∈ J, ZFSet.pair p m ∈ E → dom p ⊆ β) ∧
    ∀ m ∈ J, m ∈ x ↔ ∃ p ∈ g, ZFSet.pair p m ∈ E

private theorem Appears.mono {P S g J x β γ : ZFSet.{u}} (h : Appears P S g J x β) (hs : β ⊆ γ) :
    Appears P S g J x γ := by
  obtain ⟨E, hE, h1, h2⟩ := h
  exact ⟨E, hE, fun p hp m hm hpm ↦ (h1 p hp m hm hpm).trans hs, h2⟩

/-- A subset of a ground-model set is read below a stage exactly when it belongs to the extension
by this stage. -/
private theorem appears_iff (hG : IsGeneric (B.poset B.index_top) G) {J x β : ZFSet.{u}}
    (hJ : J ∈ M.carrier) (hβ : β ∈ aleph2In M.carrier) (hxJ : x ⊆ J)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) :
    Appears (B.poset B.index_top).P (powersetIn M.carrier (ZFSet.prod (B.poset B.index_top).P J))
      (genericSet (B.poset B.index_top) G) J x β ↔ x ∈ (M.extend _ hK).carrier := by
  have hP := (B.poset B.index_top).P_mem
  have hPJ := prod_mem hP hJ
  have hs := B.index_subset (B.index_lt hβ)
  have hsub : (B.poset (B.index_lt hβ)).P ⊆ (B.poset B.index_top).P :=
    domain_mono B.index_top (B.index_lt hβ) hs
  constructor
  · rintro ⟨E, hE, h1, h2⟩
    obtain ⟨hE, hEs⟩ := (mem_powersetIn hPJ).mp hE
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hg := genericSet_mem_genericExtension _ hK.toIsFilter
    change _ ∈ (M.extend _ hK).carrier at hg
    have hD : Definable1 (M.extend _ hK).carrier (fun m ↦
        ∃ p ∈ genericSet (B.poset (B.index_lt hβ)) (B.res G β), ZFSet.pair p m ∈ E) := by
      have := hMK hE
      zfdef
    convert sep_mem_of_definable hD (hMK hJ) using 1
    ext m
    rw [ZFSet.mem_sep]
    constructor
    · intro hm
      obtain ⟨p, hp, hpm⟩ := (h2 m (hxJ hm)).mp hm
      rw [mem_genericSet hG.subset] at hp
      have hpP := hG.subset hp
      exact ⟨hxJ hm, p, (mem_genericSet hK.subset).mpr ⟨hp, (mem_fsDomain_iff_dom_subset
        (B.index_mem (B.index_lt hβ)) (B.index_mem B.index_top) hs).mpr
          ⟨hpP, h1 p hpP m (hxJ hm) hpm⟩⟩, hpm⟩
    · rintro ⟨hm, p, hp, hpm⟩
      exact (h2 m hm).mpr ⟨p, (mem_genericSet hG.subset).mpr
        ((mem_genericSet hK.subset).mp hp).1, hpm⟩
  · intro hx
    obtain ⟨E, hE, -, h⟩ := exists_decisions M _ hK hx hJ
    have hD : Definable1 M.carrier (fun z ↦ ∃ p ∈ (B.poset (B.index_lt hβ)).P, ∃ m ∈ J,
        z = ZFSet.pair p m ∧ z ∈ E) := by
      have := (B.poset (B.index_lt hβ)).P_mem
      zfdef
    refine ⟨_, (mem_powersetIn hPJ).mpr ⟨sep_mem_of_definable hD hPJ, ZFSet.sep_subset⟩,
      fun p hp m hm hpm ↦ ?_, fun m hm ↦ (h m hm).trans ⟨?_, ?_⟩⟩
    · obtain ⟨-, p', hp', m', -, he, -⟩ := ZFSet.mem_sep.mp hpm
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ((mem_fsDomain_iff_dom_subset (B.index_mem (B.index_lt hβ))
        (B.index_mem B.index_top) hs).mp hp').2
    · rintro ⟨p, hp, hpm⟩
      have hpP := hK.subset hp
      exact ⟨p, (mem_genericSet hG.subset).mpr hp.1, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hsub hpP, hm⟩, p, hpP, m, hm, rfl, hpm⟩⟩
    · rintro ⟨p, hp, hpm⟩
      obtain ⟨-, p', hp', m', -, he, hE⟩ := ZFSet.mem_sep.mp hpm
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨p, ⟨(mem_genericSet hG.subset).mp hp, hp'⟩, hE⟩

/-- The extension by a proper stage has at most `ℵ₁` subsets of a countable set. -/
theorem small_stage (hGCH : GCHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G)
    {J β : ZFSet.{u}} (hJ : J ∈ M.carrier) (hJc : IsCountableIn M.carrier J)
    (hβ : β ∈ aleph2In M.carrier) (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) :
    HasInjectionIn (M.extend _ hG).carrier (powersetIn (M.extend _ hK).carrier J)
      (aleph1In (M.extend _ hG).carrier) := by
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hccc := fsIter_hasCCC M B.mem B.func β (B.index_lt hβ)
  have hCH := gchIn_implies_chIn (ccc_small_preserves_gchIn M _ hccc
    (hasInjectionIn_fsDomain_aleph1 hβ) hGCH hK)
  rw [ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG,
    ← ccc_aleph1In_eq M _ hccc hK]
  exact (hasInjectionIn_trans (powersetIn_mem (hMK hJ)) (powersetIn_mem omega_mem) aleph1In_mem
    (hasInjectionIn_powersetIn_of_hasInjectionIn (hMK hJ) omega_mem
      (hJc.in_larger_model hMK)) hCH).in_larger_model
        (extend_mono B.index_top (B.index_lt hβ) (B.index_subset (B.index_lt hβ)) hG hK)

/-- Some proper stage is closed under a definable relation between subsets of countable sets. -/
theorem exists_closed_stage (hGCH : GCHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G)
    {J J' : ZFSet.{u}} (hJ : J ∈ M.carrier) (hJc : IsCountableIn M.carrier J)
    (hJ' : J' ∈ M.carrier) (hJc' : IsCountableIn M.carrier J')
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 (M.extend _ hG).carrier R)
    (h : ∀ x ∈ (M.extend _ hG).carrier, x ⊆ J → ∃ y ∈ (M.extend _ hG).carrier, y ⊆ J' ∧ R x y) :
    ∃ γ, ∃ hγ : γ ∈ aleph2In M.carrier, ∃ hK : IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ),
      ∀ x ∈ (M.extend _ hK).carrier, x ⊆ J → ∃ y ∈ (M.extend _ hK).carrier, y ⊆ J' ∧ R x y := by
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hccc := fsIter_hasCCC M B.mem B.func _ B.index_top
  have h2e : aleph2In (M.extend _ hG).carrier = aleph2In M.carrier := ccc_aleph2In_eq M _ hccc hG
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hκ : aleph2In M.carrier ∈ (M.extend _ hG).carrier := hMN aleph2In_mem
  obtain ⟨hκr, h12⟩ : IsRegularCardinalIn (M.extend _ hG).carrier (aleph2In M.carrier) ∧
      aleph1In (M.extend _ hG).carrier ∈ aleph2In M.carrier := by
    have key : ∀ κ, aleph2In (M.extend _ hG).carrier = κ →
        IsRegularCardinalIn (M.extend _ hG).carrier κ ∧ aleph1In (M.extend _ hG).carrier ∈ κ := by
      rintro _ rfl
      exact ⟨(isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
        (omega_subset_alephNatIn 1)).1, aleph1In_mem_aleph2In⟩
    exact key _ h2e
  have hgen {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :
      IsGeneric (B.poset (B.index_lt hβ)) (B.res G β) :=
    res_generic B.index_top (B.index_lt hβ) (B.index_subset (B.index_lt hβ)) hG
  let P := (B.poset B.index_top).P
  let g := genericSet (B.poset B.index_top) G
  let App (J x β : ZFSet.{u}) := Appears P (powersetIn M.carrier (ZFSet.prod P J)) g J x β
  have hP : P ∈ M.carrier := (B.poset B.index_top).P_mem
  have hg : g ∈ (M.extend _ hG).carrier := genericSet_mem_genericExtension _ hG.toIsFilter
  have hApp {J : ZFSet.{u}} (hJ : J ∈ M.carrier) :
      Definable2 (M.extend _ hG).carrier (App J) := by
    have h1 := hMN hP
    have h2 := hMN hJ
    have h3 := hMN (powersetIn_mem (prod_mem hP hJ))
    change Definable2 _ (fun x β ↦ ∃ E ∈ powersetIn M.carrier (ZFSet.prod P J),
      (∀ p ∈ P, ∀ m ∈ J, ZFSet.pair p m ∈ E → dom p ⊆ β) ∧
        ∀ m ∈ J, m ∈ x ↔ ∃ p ∈ g, ZFSet.pair p m ∈ E)
    zfdef
  let U := powersetIn (M.extend _ hG).carrier J
  let U' := powersetIn (M.extend _ hG).carrier J'
  have hU : U ∈ (M.extend _ hG).carrier := powersetIn_mem (hMN hJ)
  have hU' : U' ∈ (M.extend _ hG).carrier := powersetIn_mem (hMN hJ')
  have hA := hApp hJ
  have hA' := hApp hJ'
  let T (x γ : ZFSet.{u}) := ∃ y ∈ U', App J' y γ ∧ R x y
  have hT : Definable2 (M.extend _ hG).carrier T := by zfdef [hA', hR]
  let Q (β γ : ZFSet.{u}) := ∀ x ∈ U, App J x β → T x γ
  have hQ : Definable2 (M.extend _ hG).carrier Q := by zfdef [hA, hT]
  have hTm {x β γ : ZFSet.{u}} (hs : β ⊆ γ) : T x β → T x γ :=
    fun ⟨y, hy, h1, h2⟩ ↦ ⟨y, hy, h1.mono hs, h2⟩
  have hbig (x : ZFSet.{u}) (hx : x ∈ U) : ∃ γ ∈ aleph2In M.carrier, T x γ := by
    obtain ⟨hx, hxJ⟩ := (mem_powersetIn (hMN hJ)).mp hx
    obtain ⟨y, hy, hyJ, hxy⟩ := h x hx hxJ
    obtain ⟨γ, hγ, hs⟩ := exists_stage_forall hG [y] (by
      simpa using ⟨hy, J', hJ', hasInjectionIn_trans hJ' omega_mem aleph1In_mem hJc'
        (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)), hyJ⟩)
    exact ⟨γ, hγ, y, (mem_powersetIn (hMN hJ')).mpr ⟨hy, hyJ⟩,
      (appears_iff hG hJ' hγ hyJ (hgen hγ)).mpr (hs (hgen hγ) y (.head _)), hxy⟩
  have hstep (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) :
      ∃ γ ∈ aleph2In M.carrier, β ∈ γ ∧ Q β γ := by
    have hKN := extend_mono B.index_top (B.index_lt hβ) (B.index_subset (B.index_lt hβ)) hG
      (hgen hβ)
    have hMK : M.carrier ⊆ (M.extend _ (hgen hβ)).carrier :=
      subset_genericExtension _ (hgen hβ).one_mem
    have hS := hKN (powersetIn_mem (hMK hJ))
    obtain ⟨δ, hδ, hb⟩ := regular_bound hκ hκr h12 hS
      (small_stage hGCH hG hJ hJc hβ (hgen hβ)) hT fun x hx ↦ by
        obtain ⟨hx, hxJ⟩ := (mem_powersetIn (hMK hJ)).mp hx
        exact hbig x ((mem_powersetIn (hMN hJ)).mpr ⟨hKN hx, hxJ⟩)
    obtain ⟨ε, hε, h1, h2⟩ := exists_max hβ hδ
    have hε' := isLimitOrdinal_aleph2In.2.2 ε hε
    refine ⟨insert ε ε, hε', ?_, fun x hx hxβ ↦ ?_⟩
    · have hεo := ho.mem hε
      rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hβ) hεo with h | h | h
      exacts [ZFSet.mem_insert_of_mem _ h, h ▸ ZFSet.mem_insert _ _,
        (ZFSet.mem_irrefl _ (h1 h)).elim]
    · have hxJ := ((mem_powersetIn (hMN hJ)).mp hx).2
      obtain ⟨γ, hγ, hxγ⟩ := hb x ((mem_powersetIn (hMK hJ)).mpr
        ⟨(appears_iff hG hJ hβ hxJ (hgen hβ)).mp hxβ, hxJ⟩)
      exact hTm (((ho.mem hδ).isTransitive _ hγ).trans
        (h2.trans fun _ h ↦ ZFSet.mem_insert_of_mem _ h)) hxγ
  obtain ⟨α, hα, hαb, hαc⟩ := exists_closure hκ hκr h12 hQ hstep
    fun x _ y _ z hz hyz h u hu hux ↦ hTm ((ho.mem hz).isTransitive _ hyz) (h u hu hux)
  have hαi := B.index_lt hα
  have hαo := ho.mem hα
  refine ⟨α, hα, hgen hα, fun x hx hxJ ↦ ?_⟩
  have h0 : α ≠ ∅ := by
    obtain ⟨β, hβ, -⟩ := hαb ∅ (empty_mem _) (ZFSet.empty_subset _)
      (hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _))
    rintro rfl
    exact ZFSet.notMem_empty _ hβ
  have hlim (β : ZFSet.{u}) (hβ : β ∈ α) : insert β β ∈ α := by
    obtain ⟨γ, hγ, hβγ, -⟩ := hαc β hβ
    have hγo := hαo.mem hγ
    have hs : insert β β ⊆ γ := fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ h ▸ hβγ)
      fun h ↦ hγo.isTransitive _ hβγ h
    rcases ZFSet.IsOrdinal.mem_trichotomous
      (B.index_ordinal (B.index_succ (ho.isTransitive _ hα hβ))) hαo with h | h | h
    · exact h
    · exact (ZFSet.mem_irrefl _ (hs (h ▸ hγ))).elim
    · exact (ZFSet.mem_irrefl _ (hαo.isTransitive _ hγ (hs h))).elim
  have hKN := extend_mono B.index_top hαi (B.index_subset hαi) hG (hgen hα)
  obtain ⟨β, hβ, hK, hxβ⟩ := no_new_limit hαi h0 hlim omega_mem (fun _ h ↦ h)
    (fun K hK hKc hKα ↦ hαb K (hMN hK) hKα (hKc.in_larger_model hMN)) (hgen hα) hJ hJc hx hxJ
  have hβ2 := ho.isTransitive _ hα hβ
  have hβα := hαo.isTransitive _ hβ
  obtain ⟨γ, hγ, hβγ, hγα⟩ := hαc β hβ
  have he : B.res (B.res G α) β = B.res G β := res_res hαi (B.index_lt hβ2) hβα
  have hxβ' : x ∈ (M.extend _ (hgen hβ2)).carrier := by
    change x ∈ genericExtension _ _ _ at hxβ ⊢
    rwa [he] at hxβ
  obtain ⟨y, hy, hyα, hxy⟩ := hγα x ((mem_powersetIn (hMN hJ)).mpr ⟨hKN hx, hxJ⟩)
    (((appears_iff hG hJ hβ2 hxJ (hgen hβ2)).mpr hxβ').mono ((hαo.mem hγ).isTransitive _ hβγ))
  have hyJ := ((mem_powersetIn (hMN hJ')).mp hy).2
  exact ⟨y, (appears_iff hG hJ' hα hyJ (hgen hα)).mp hyα, hyJ, hxy⟩

end TopologyByExample.Forcing.Book
