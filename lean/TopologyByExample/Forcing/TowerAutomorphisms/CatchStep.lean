/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Labels
public import TopologyByExample.Forcing.TowerAutomorphisms.Coding
public import TopologyByExample.Forcing.TowerAutomorphisms.Order
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.TowerAutomorphisms.Covers
import TopologyByExample.Forcing.TowerAutomorphisms.Dense
import TopologyByExample.Forcing.TowerAutomorphisms.Good
import TopologyByExample.Forcing.TowerAutomorphisms.Thin

/-!
# Successor stages of the iteration of tower forcings keep catching families of sets

Suppose that the rows of `r` catch a family `E` with labels in the extensions by all stages
`β ≤ η`. Then they catch `E` in the extension by the stage `η + 1`.

Let `Y` be a name for a set of pairs of indices and labels, given by a table `T`. Consider a
condition which does not force the indices to be bounded. If a condition below it names unboundedly
many indices, then the property of the ground model applies to the pairs named by it. Otherwise
there is an uncountable uniform set `A` of conditions below it such that the members of `A` with
restrictions in some generic filter of a stage `β ≤ η` name unboundedly many indices. The property
of the extension by the stage `β` gives a member `e` of `E` and a sequence in `A` whose terms name
indices with more and more terms of the spine of `e` in their rows and labels closer and closer to a
given label. Some condition forces what almost all of its terms force.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel CccPrecaliber

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {η T W Z F I r E : ZFSet.{u}}

/-- The condition `q` forces that the set of pairs named by the table `T` catches `E`. -/
private def CoversAt (W Z F r E P l T q : ZFSet.{u}) : Prop :=
  ∃ ξ₀ ∈ W, ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair ξ₀ y) ∈ T ∧ ∃ e ∈ E, ∀ O ∈ F, (∀ n ∈ O, n ∉ y) →
    ∀ i ∈ e, ∀ s ∈ P, ZFSet.pair s q ∈ l → ∃ s' ∈ P, ZFSet.pair s' s ∈ l ∧
      ∃ ξ ∈ W, ∃ y' ∈ Z, ZFSet.pair s' (ZFSet.pair ξ y') ∈ T ∧ ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ O, n ∉ y'

/-- The condition `q` forces the indices in the set named by the table `T` to be bounded. -/
private def BoundsAt (W Z P l T q : ZFSet.{u}) : Prop :=
  ∃ γ ∈ W, ∀ s ∈ P, ZFSet.pair s q ∈ l → ∀ ξ ∈ W, ∀ y ∈ Z, ZFSet.pair s (ZFSet.pair ξ y) ∈ T → γ ∉ ξ

/-- There is a larger countable ordinal. -/
private theorem exists_larger_aleph1 {M : Set ZFSet.{u}} [TransitiveModel M] {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph1In M) : ∃ δ ∈ aleph1In M, γ ∈ δ := by
  have hM : ({γ} : ZFSet.{u}) ∈ M := singleton_mem (trans aleph1In_mem hγ)
  obtain ⟨δ, hδ, h⟩ := exists_bound_of_isCountableIn_aleph1 hM
    (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hγ)
    (isCountableIn_of_finite hM ((Set.finite_singleton γ).subset fun x hx ↦
      ZFSet.mem_singleton.mp hx))
  exact ⟨δ, hδ, h γ (ZFSet.mem_singleton.mpr rfl)⟩

/-- An uncountable set of countable ordinals is unbounded. -/
private theorem unbounded_of_uncountable {M : Set ZFSet.{u}} [TransitiveModel M] {A : ZFSet.{u}}
    (hA : A ∈ M) (hAs : A ⊆ aleph1In M) (hAu : ¬ IsCountableIn M A) :
    ∀ γ ∈ aleph1In M, ∃ δ ∈ A, γ ∈ δ := by
  by_contra! h
  obtain ⟨γ, hγ, h⟩ := h
  have ho := isOrdinal_aleph1In (M := M)
  obtain ⟨γ', hs, hγ'⟩ := exists_larger_aleph1 hγ
  refine hAu (isCountableIn_of_subset hA (trans aleph1In_mem hs) (fun δ hδ ↦ ?_)
    (isCountableIn_of_mem_aleph1In hs))
  rcases (ho.mem (hAs hδ)).mem_trichotomous (ho.mem hγ) with h' | h' | h'
  exacts [(ho.mem hs).isTransitive _ hγ' h', h' ▸ hγ', (h δ hδ h').elim]

section

variable (ok : D.Ok N.carrier) (hF : D.Full N.carrier) (ht : IsTower D B)
  (hη : η ∈ aleph2In N.carrier) (hZ : Z ∈ N.carrier) (hFN : F ∈ N.carrier)
  (hFb : ∀ O ∈ F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k) (hFs : ∀ y ∈ Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ F)
  (hr : r ∈ N.carrier) (hE : E ∈ N.carrier)
  (hs : Spined N.carrier (aleph1In N.carrier) I r E)
  (ih : ∀ β, ∀ hβ : B.Index β, β ⊆ η → ∀ K, ∀ hK : IsGeneric (B.poset hβ) K,
    CatchesLabelled (aleph1In N.carrier) Z F r E (N.extend _ hK).carrier)

include ok hF ht hη hZ hFN hFb hFs hr hE hs ih

/-- Densely many conditions decide the name in one of the two ways. -/
private theorem exists_covers_or_bounds (hT : T ∈ N.carrier)
    (hTd : ∀ p q z, (B.poset (B.index_succ hη)).Le q p → ZFSet.pair p z ∈ T → ZFSet.pair q z ∈ T)
    {p₀ : ZFSet.{u}} (hp₀ : p₀ ∈ fsDomain N.carrier (insert η η)) :
    ∃ q ∈ fsDomain N.carrier (insert η η), (B.poset (B.index_succ hη)).Le q p₀ ∧
      (CoversAt (aleph1In N.carrier) Z F r E (fsDomain N.carrier (insert η η))
          (B.poset (B.index_succ hη)).le T q ∨
        BoundsAt (aleph1In N.carrier) Z (fsDomain N.carrier (insert η η))
          (B.poset (B.index_succ hη)).le T q) := by
  have hα := B.index_succ hη
  have hηα : η ∈ insert η η := ZFSet.mem_insert _ _
  have hgα : ∀ γ ∈ insert η η, B.Good γ := fun γ hγ ↦ good ok ht (B.index_subset hα hγ)
  by_contra! hno
  have hrefl {q : ZFSet.{u}} (hq : q ∈ fsDomain N.carrier (insert η η)) :=
    (B.poset hα).le_refl q hq
  have hP := fsDomain_mem (M := N.carrier) (B.index_mem hα)
  have hl := (B.poset hα).le_mem
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hW : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hWo := isOrdinal_aleph1In (M := N.carrier)
  have hηN := B.index_mem (B.index_lt hη)
  have hp₀N := trans hP hp₀
  have hβi : B.Index ∅ := B.index_lt (omega_subset_alephNatIn 2 (zfNat_mem_omega 0))
  -- each condition below `p₀` names boundedly many indices
  have hbd {q : ZFSet.{u}} (hq : q ∈ fsDomain N.carrier (insert η η))
      (hqp : (B.poset hα).Le q p₀) : ¬ ∀ γ ∈ aleph1In N.carrier, ∃ ξ ∈ aleph1In N.carrier,
        γ ∈ ξ ∧ ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair ξ y) ∈ T := by
    intro hu
    have hqN := trans hP hq
    obtain ⟨K, hK⟩ := exists_generic N (B.poset hβi) (B.poset hβi).one_mem_P
    have hNV : N.carrier ⊆ (N.extend _ hK.1).carrier := subset_genericExtension _ hK.1.one_mem
    have hY : ZFSet.sep (fun z ↦ ZFSet.pair q z ∈ T) (ZFSet.prod (aleph1In N.carrier) Z) ∈
        N.carrier := sep_mem_of_definable (by zfdef) (prod_mem hW hZ)
    obtain ⟨ξ₀, y, hy, e, he, hc⟩ := ih ∅ hβi (ZFSet.empty_subset _) K hK.1 _ (hNV hY)
      ZFSet.sep_subset fun γ hγ ↦ by
        obtain ⟨ξ, hξ, hγξ, y, hy, h⟩ := hu γ hγ
        exact ⟨ξ, y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩, h⟩, hγξ⟩
    obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨h1, h3⟩ := ZFSet.pair_mem_prod.mp h1
    refine (hno q hq hqp).1 ⟨ξ₀, h1, y, h3, h2, e, he, fun O hO ha i hi s hs hsq ↦ ?_⟩
    obtain ⟨ξ, y', h4, h5, h6⟩ := hc O hO ha i hi
    obtain ⟨h4, h7⟩ := ZFSet.mem_sep.mp h4
    obtain ⟨h4, h8⟩ := ZFSet.pair_mem_prod.mp h4
    exact ⟨s, hs, hrefl hs, ξ, h4, y', h8, hTd _ _ _ hsq h7, h5, h6⟩
  -- normal conditions which name large indices
  obtain ⟨Q, hQ, hQn⟩ := definable_normal ok hα 0
  obtain ⟨s, hsN, hsf, hss⟩ := exists_selector_of_definable hW hP (P := fun γ q ↦
    ZFSet.pair q p₀ ∈ (B.poset hα).le ∧ η ∈ dom q ∧ Q q ∧ ∃ ξ ∈ aleph1In N.carrier, γ ∈ ξ ∧
      ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair ξ y) ∈ T) (by zfdef [hQ]) fun γ hγ ↦ by
    have h := (hno p₀ hp₀ (hrefl hp₀)).2
    unfold BoundsAt at h
    push Not at h
    obtain ⟨a, ha, hap, ξ, hξ, y, hy, haT, hγξ⟩ := h γ hγ
    obtain ⟨b, hb, hba, -, hbη⟩ := exists_larger ht hα ha (Set.finite_singleton η)
      (Set.singleton_subset_iff.mpr hηα)
    obtain ⟨c, hc, hcb, -, hcn⟩ := exists_normal_le ok ht hα hgα 0 hb
    have hca := (B.poset hα).le_trans hcb hba
    exact ⟨c, hc, (B.poset hα).le_trans hca hap, dom_of_le hα hcb (hbη η rfl),
      (hQn c hc).mpr hcn, ξ, hξ, hγξ, y, hy, hTd _ _ _ hca haT⟩
  have hsF := isFunction_of_isFunc hsf
  have hsp {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In N.carrier) : ZFSet.pair γ (apply s γ) ∈ s :=
    pair_apply_mem hsF ((dom_eq_of_isFunc hsf).symm ▸ hγ)
  have hA₀ := ran_mem hsN
  have hranm {q : ZFSet.{u}} (hq : q ∈ ran s) : ∃ γ ∈ aleph1In N.carrier, q = apply s γ := by
    obtain ⟨γ, h⟩ := mem_ran.mp hq
    exact ⟨γ, (ZFSet.pair_mem_prod.mp (hsf.1 h)).1, (apply_eq_of_mem hsF h).symm⟩
  have hrand : ran s ⊆ fsDomain N.carrier (insert η η) := fun q hq ↦ by
    obtain ⟨γ, hγ, rfl⟩ := hranm hq
    exact apply_mem_codomain hsf hγ
  have hranu : ¬ IsCountableIn N.carrier (ran s) := fun hc ↦ by
    obtain ⟨q, hq, h⟩ := exists_unbounded_piece hA₀ hc hW (R := fun q ξ ↦ ∃ y ∈ Z,
      ZFSet.pair q (ZFSet.pair ξ y) ∈ T ∨ ∃ γ ∈ aleph1In N.carrier, ZFSet.pair γ q ∈ s ∧ ξ = γ)
      (by zfdef) (fun β hβ ↦ exists_larger_aleph1 hβ) (fun _ h ↦ h)
      fun ξ hξ ↦ by
        obtain ⟨-, -, -, ξ', -, -, y, hy, -⟩ := hss ξ hξ
        exact ⟨_, mem_ran.mpr ⟨ξ, hsp hξ⟩, y, hy, .inr ⟨ξ, hξ, hsp hξ, rfl⟩⟩
    obtain ⟨δ, hδ, rfl⟩ := hranm hq
    refine hbd (hrand hq) (hss δ hδ).1 fun γ hγ ↦ ?_
    obtain ⟨ξ, hξ, ⟨y, hy, h1 | ⟨_, hξ', h1, rfl⟩⟩, hγξ⟩ := h γ hγ
    · exact ⟨ξ, hξ, hγξ, y, hy, h1⟩
    · obtain ⟨-, -, -, ξ', h2, h3, h4⟩ := hss ξ hξ
      rw [apply_eq_of_mem hsF h1] at h4
      exact ⟨ξ', h2, (hWo.mem h2).isTransitive _ h3 hγξ, h4⟩
  obtain ⟨A, hA, hAs, hAu, β, hβ, hβη, hβ0, ⟨k, hAn⟩, hAst, hAc, J, hAJ⟩ :=
    exists_thin ok hη hA₀ hrand hranu (fun q hq ↦ by
      obtain ⟨γ, hγ, rfl⟩ := hranm hq
      obtain ⟨-, h1, h2, -⟩ := hss γ hγ
      obtain ⟨n, -, L, h⟩ := (hQn _ (hrand hq)).mp h2
      exact ⟨h1, n, L, h⟩) B
  have hAd : A ⊆ fsDomain N.carrier (insert η η) := fun _ h ↦ hrand (hAs h)
  have hβα : β ⊆ insert η η := fun _ h ↦ ZFSet.mem_insert_of_mem _ (hβη h)
  have hβN := B.index_mem hβ
  have hPβ := fsDomain_mem (M := N.carrier) hβN
  -- the members of `A` name unboundedly many indices
  have hu (γ : ZFSet.{u}) (hγ : γ ∈ aleph1In N.carrier) : ∃ ξ ∈ aleph1In N.carrier, γ ∈ ξ ∧
      ∃ q ∈ A, ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair ξ y) ∈ T := by
    have hS : ZFSet.sep (fun δ ↦ ∃ q ∈ A, ZFSet.pair δ q ∈ s) (aleph1In N.carrier) ∈ N.carrier :=
      sep_mem_of_definable (by zfdef) hW
    obtain ⟨δ, hδ, hγδ⟩ := unbounded_of_uncountable hS ZFSet.sep_subset (fun hc ↦ hAu <|
      isCountableIn_of_injective (R := fun δ q ↦ ZFSet.pair δ q ∈ s) hA hS hc (by zfdef)
        (fun q hq ↦ by
          obtain ⟨δ, h⟩ := mem_ran.mp (hAs hq)
          exact ⟨δ, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hsf.1 h)).1, q, hq, h⟩, h⟩)
        fun δ _ q _ q' _ h h' ↦ hsF.2 _ _ _ h h') γ hγ
    obtain ⟨hδ, q, hq, hδq⟩ := ZFSet.mem_sep.mp hδ
    obtain ⟨-, -, -, ξ, hξ, hδξ, y, hy, h⟩ := hss δ hδ
    exact ⟨ξ, hξ, (hWo.mem hξ).isTransitive _ hδξ hγδ, q, hq, y, hy, apply_eq_of_mem hsF hδq ▸ h⟩
  have hX : ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In N.carrier, ∃ x ∈ fsDomain N.carrier β,
      z = ZFSet.pair ξ x ∧ ∃ q ∈ A, x = restrict q β ∧ ∃ y ∈ Z,
        ZFSet.pair q (ZFSet.pair ξ y) ∈ T) (ZFSet.prod (aleph1In N.carrier)
          (fsDomain N.carrier β)) ∈ N.carrier :=
    sep_mem_of_definable (by zfdef) (prod_mem hW hPβ)
  obtain ⟨K, hK, hKu⟩ := Filling.exists_generic_unbounded N (B.poset hβ)
    (fsIter_hasCCC N B.mem B.func β hβ) hX fun γ hγ ↦ by
      obtain ⟨ξ, hξ, hγξ, q, hq, h⟩ := hu γ hγ
      have hx := Book.restrict_mem_domain hα hβ hβα (hAd hq)
      exact ⟨ξ, hξ, _, hx, hγξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hx⟩, ξ, hξ, _, hx,
        rfl, q, hq, rfl, h⟩⟩
  have hNV : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hωV := hNV hω
  have hWV := hNV hW
  have hZV := hNV hZ
  have hTV := hNV hT
  have hAV := hNV hA
  have hβV := hNV hβN
  have hrV := hNV hr
  obtain ⟨g, hg⟩ : ∃ g, g = genericSet (B.poset hβ) K := ⟨_, rfl⟩
  have hgV : g ∈ (N.extend _ hK).carrier := hg ▸ genericSet_mem_genericExtension _ hK.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ g ↔ p ∈ K := hg ▸ mem_genericSet hK.subset
  -- the pairs named by the members of `A` with restrictions in the filter
  obtain ⟨ξ₀, y, hξy, e, he, hc⟩ := ih β hβ hβη K hK
    (ZFSet.sep (fun z ↦ ∃ q ∈ A, restrict q β ∈ g ∧ ZFSet.pair q z ∈ T)
      (ZFSet.prod (aleph1In N.carrier) Z))
    (sep_mem_of_definable (by zfdef) (prod_mem hWV hZV)) ZFSet.sep_subset fun γ hγ ↦ by
      obtain ⟨ξ, hξ, x, hx, hγξ, h⟩ := hKu γ hγ
      obtain ⟨-, ξ', -, x', -, he, q, hq, rfl, y, hy, hqT⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ξ, y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩, q, hq, hgm.mpr hx, hqT⟩,
        hγξ⟩
  obtain ⟨h1, p, hp, hpK, hpT⟩ := ZFSet.mem_sep.mp hξy
  obtain ⟨hξ₀, hy⟩ := ZFSet.pair_mem_prod.mp h1
  obtain ⟨σ, hσN, hσf, hσe, hσs⟩ := hs e he
  have hσF := isFunction_of_isFunc hσf
  have hσp {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) : ZFSet.pair j (apply σ j) ∈ σ :=
    pair_apply_mem hσF ((dom_eq_of_isFunc hσf).symm ▸ hj)
  have hσV := hNV hσN
  have hranV := ran_mem hσV
  have hyN := trans hZ hy
  have hyV := hNV hyN
  have heN := trans hE he
  -- a sequence with labels closer and closer to `y` and rows containing the terms of the spine
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hωV hAV (P := fun j q ↦
    restrict q β ∈ g ∧ ∃ ξ ∈ aleph1In N.carrier, ∃ y' ∈ Z, ZFSet.pair q (ZFSet.pair ξ y') ∈ T ∧
      (∃ i ∈ ran σ, ZFSet.pair j i ∈ σ ∧ ZFSet.pair ξ i ∈ r) ∧ ∀ m ∈ j, m ∉ y → m ∉ y')
        (by zfdef) fun j hj ↦ by
      obtain ⟨ξ, y', h1, h2, h3⟩ := hc _ (hFs y hy j hj) (fun m hm ↦ (ZFSet.mem_sdiff.mp hm).2) _
        (hσe j hj)
      obtain ⟨h1, q, hq, h4, h5⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨hξ, hy'⟩ := ZFSet.pair_mem_prod.mp h1
      exact ⟨q, hq, h4, ξ, hξ, y', hy', h5, ⟨_, mem_ran.mpr ⟨j, hσp hj⟩, hσp hj, h2⟩,
        fun m hm hmy ↦ h3 m (ZFSet.mem_sdiff.mpr ⟨hm, hmy⟩)⟩
  let T' := ZFSet.sep (fun z ↦ ∃ q ∈ fsDomain N.carrier (insert η η), ∃ i ∈ e, ∃ O ∈ F,
    z = ZFSet.pair q (ZFSet.pair i O) ∧ ∃ ξ ∈ aleph1In N.carrier, ∃ y' ∈ Z,
      ZFSet.pair q (ZFSet.pair ξ y') ∈ T ∧ ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ O, n ∉ y')
        (ZFSet.prod (fsDomain N.carrier (insert η η)) (ZFSet.prod e F))
  have hT' : T' ∈ N.carrier :=
    sep_mem_of_definable (by zfdef) (prod_mem hP (prod_mem heN hFN))
  let e' := ZFSet.sep (fun z ↦ ∃ i ∈ e, ∃ O ∈ F, z = ZFSet.pair i O ∧ ∀ n ∈ O, n ∉ y)
    (ZFSet.prod e F)
  have he' : e' ∈ N.carrier := sep_mem_of_definable (by zfdef) (prod_mem heN hFN)
  obtain ⟨q, hq, hqp, hqc⟩ := exists_covers ok ht hη hβ hβη hF hβ0 hA hAd hAn hAst hAc hAJ hT' he'
    hK hp (hgm.mp hpK) hf hff (fun j hj ↦ hgm.mp (hfs j hj).1) fun z hz ↦ by
      obtain ⟨-, i, hi, O, hO, rfl, ha⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨k, hk, hkr⟩ := hσs i hi
      obtain ⟨l, hl, hOl⟩ := hFb O hO
      obtain ⟨m, hm, hkm, hlm⟩ : ∃ m ∈ ZFSet.omega.{u}, k ⊆ m ∧ l ⊆ m := by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
        exact ⟨_, zfNat_mem_omega (max k l), zfNat_subset_iff.mpr (le_max_left k l),
          zfNat_subset_iff.mpr (le_max_right k l)⟩
      refine ⟨m, hm, fun j hj hmj s hs hsj ↦ ⟨s, hs, hrefl hs, ?_⟩⟩
      obtain ⟨-, ξ, hξ, y', hy', hzξ, ⟨i', -, hi', hri⟩, hyy'⟩ := hfs j hj
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩⟩,
        s, hs, i, hi, O, hO, rfl, ξ, hξ, y', hy', hTd _ _ _ hsj hzξ,
        hkr j hj (hkm.trans hmj) ξ hξ ?_, fun a haO ↦ hyy' a (hmj (hlm (hOl haO))) (ha a haO)⟩
      rwa [hσF.2 _ _ _ (hσp hj) hi']
  have hpp : (B.poset hα).Le p p₀ := by
    obtain ⟨γ, hγ, rfl⟩ := hranm (hAs hp)
    exact (hss γ hγ).1
  refine (hno q hq ((B.poset hα).le_trans hqp hpp)).1 ⟨ξ₀, hξ₀, y, hy, hTd _ _ _ hqp hpT, e, he,
    fun O hO ha i hi s hs hsq ↦ ?_⟩
  obtain ⟨s', hs', hss', h⟩ := hqc (ZFSet.pair i O) (ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩, i, hi, O, hO, rfl, ha⟩) s hs hsq
  obtain ⟨-, a, -, i', -, O', -, heq, h⟩ := ZFSet.mem_sep.mp h
  obtain ⟨h1, heq⟩ := ZFSet.pair_inj.mp heq
  obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp heq
  rw [← h1, ← h2, ← h3] at h
  exact ⟨s', hs', hss', h⟩

/-- Successor stages keep catching families with labels. -/
theorem catchesLabelled_tower_succ {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset (B.index_succ hη)) G) :
    CatchesLabelled (aleph1In N.carrier) Z F r E (N.extend _ hG).carrier := by
  intro Y hY hYs hu
  have hα := B.index_succ hη
  have hP := fsDomain_mem (M := N.carrier) (B.index_mem hα)
  have hl := (B.poset hα).le_mem
  have hW : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  obtain ⟨T, hT, hTd, hTY⟩ := exists_decisions N _ hG hY (prod_mem hW hZ)
  obtain ⟨q, hqG, hq, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ CoversAt (aleph1In N.carrier) Z F r E (fsDomain N.carrier (insert η η))
        (B.poset (B.index_succ hη)).le T q ∨
      BoundsAt (aleph1In N.carrier) Z (fsDomain N.carrier (insert η η))
        (B.poset (B.index_succ hη)).le T q) (by
          unfold CoversAt BoundsAt
          zfdef) fun p hp _ ↦
    exists_covers_or_bounds ok hF ht hη hZ hFN hFb hFs hr hE hs ih hT hTd hp
  rcases hq with ⟨ξ₀, hξ₀, y, hy, hqT, e, he, hq⟩ | ⟨γ, hγ, hq⟩
  swap
  · obtain ⟨ξ, y, hξy, hγξ⟩ := hu γ hγ
    obtain ⟨hξ, hy⟩ := ZFSet.pair_mem_prod.mp (hYs hξy)
    obtain ⟨p, hp, hpT⟩ := (hTY _ (hYs hξy)).mp hξy
    obtain ⟨s, hs, hsp, hsq⟩ := hG.directed hp hqG
    exact (hq s (hG.subset hs) hsq ξ hξ y hy (hTd _ _ _ hsp hpT) hγξ).elim
  refine ⟨ξ₀, y, (hTY _ (ZFSet.pair_mem_prod.mpr ⟨hξ₀, hy⟩)).mpr ⟨q, hqG, hqT⟩, e, he,
    fun O hO ha i hi ↦ ?_⟩
  have hiN := trans (trans hE he) hi
  have hON := trans hFN hO
  obtain ⟨s, hsG, ⟨ξ, hξ, y', hy', h1, h2⟩, -⟩ := hG.meets_definable_denseBelow hqG
    (Q := fun s ↦ ∃ ξ ∈ aleph1In N.carrier, ∃ y' ∈ Z, ZFSet.pair s (ZFSet.pair ξ y') ∈ T ∧
      ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ O, n ∉ y') (by zfdef) fun s hs hsq ↦ hq O hO ha i hi s hs hsq
  exact ⟨ξ, y', (hTY _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hy'⟩)).mpr ⟨s, hsG, h1⟩, h2⟩

end

end TopologyByExample.Forcing.Tower
