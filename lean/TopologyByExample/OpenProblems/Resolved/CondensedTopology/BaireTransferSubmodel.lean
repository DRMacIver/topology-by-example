/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferOrder
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Combinatorics.DiamondStar
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Submodels for layered orders

The comparison of layered iterations uses sets `N` which are closed under looking up values of
functions, but need not be elementary submodels. We list the operations on conditions, names and
dense sets under which `N` has to be closed, and we show that one parameter of the model ensures
all of them. The model itself is an example of such a set `N`.

* `exists_lookup`: one parameter provides witnesses for a definable relation.
* `Hechler.Adequate`: the closure properties for a layered iteration.
* `Hechler.exists_adequate`: every set which is closed under lookup and contains a certain
  parameter has these properties.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniversalBaire

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- One parameter allows every submodel containing it to choose witnesses for a definable
relation with four arguments in given sets. -/
theorem exists_lookup {A B C D : ZFSet.{u}} (hA : A ∈ M) (hB : B ∈ M) (hC : C ∈ M) (hD : D ∈ M)
    (Ψ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (hΨ : DefinablePred M fun ρ ↦ Ψ (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :
    ∃ z ∈ M, ∀ N : Set ZFSet.{u}, ClosedUnderLookup N → z ∈ N →
      ∀ a ∈ A, a ∈ N → ∀ b ∈ B, b ∈ N → ∀ c ∈ C, c ∈ N → ∀ d ∈ D, d ∈ N →
        (∃ y ∈ M, Ψ a b c d y) → ∃ y ∈ N, Ψ a b c d y := by
  let R (x y : ZFSet.{u}) := ∀ a ∈ A, ∀ b ∈ B, ∀ c ∈ C, ∀ d ∈ D,
    x = ZFSet.pair (ZFSet.pair a b) (ZFSet.pair c d) → (∃ y ∈ M, Ψ a b c d y) → Ψ a b c d y
  have h1 : DefinablePred M fun ρ ↦ ∃ y ∈ M, Ψ (ρ 0) (ρ 1) (ρ 2) (ρ 3) y :=
    .ex' (hΨ.reindex (fun | 4 => 0 | i => i + 1))
  have hR : Definable2 M R := by
    have h2 : DefinablePred M fun ρ ↦ (∃ y ∈ M, Ψ (ρ 3) (ρ 2) (ρ 1) (ρ 0) y) →
        Ψ (ρ 3) (ρ 2) (ρ 1) (ρ 0) (ρ 5) :=
      .imp (h1.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | i => i))
        (hΨ.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | 4 => 5 | i => i))
    exact .ball' (.const hA) (.ball' (.const hB) (.ball' (.const hC) (.ball' (.const hD)
      (.imp (.eq' (.var 4) (.pair (.pair (.var 3) (.var 2)) (.pair (.var 1) (.var 0)))) h2))))
  have hI := prod_mem (prod_mem hA hB) (prod_mem hC hD)
  have hex : ∀ x ∈ ZFSet.prod (ZFSet.prod A B) (ZFSet.prod C D), ∃ y ∈ M, R x y := by
    intro x hx
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨c, hc, d, hd, rfl⟩ := ZFSet.mem_prod.mp hq
    by_cases h : ∃ y ∈ M, Ψ a b c d y
    · obtain ⟨y, hy, h⟩ := h
      refine ⟨y, hy, fun a' _ b' _ c' _ d' _ he _ ↦ ?_⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact h
    · refine ⟨∅, empty_mem M, fun a' _ b' _ c' _ d' _ he h' ↦ (h ?_).elim⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact h'
  obtain ⟨B', hB', hY⟩ := collection_of_definable hR hI hex
  obtain ⟨z, hz, -, hv⟩ := exists_selector_of_definable hI hB' hR hY
  refine ⟨z, hz, fun N hN hzN a ha haN b hb hbN c hc hcN d hd hdN h ↦ ⟨_, hN.lookup hzN
    (hN.pair (hN.pair haN hbN) (hN.pair hcN hdN)), hv _ (ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, ZFSet.pair_mem_prod.mpr ⟨hc, hd⟩⟩)
      a ha b hb c hc d hd rfl h⟩⟩

namespace Hechler

variable {Q : ForcingPoset M} {δ : ZFSet.{u}} {L : ZFSet.{u} → ForcingPoset M}

/-- The set `D` is a dense subset of the order `R` on `A`. -/
@[expose] def DenseIn (A R D : ZFSet.{u}) : Prop :=
  D ⊆ A ∧ ∀ p ∈ A, ∃ q ∈ D, ZFSet.pair q p ∈ R

/-- The set `σ` is a name for the maximum of the functions named by `τ` and `τ'`. -/
@[expose] def IsMeet (A R τ τ' σ : ZFSet.{u}) : Prop :=
  ∀ z, z ∈ σ ↔ ∃ v ∈ natSeqs.{u}, ∃ n ∈ ZFSet.omega.{u}, ∃ r ∈ A,
    z = ZFSet.pair (ZFSet.pair v n) r ∧
    ∃ m ∈ ZFSet.omega.{u}, ∃ m' ∈ ZFSet.omega.{u}, m ⊆ n ∧ m' ⊆ n ∧ (n = m ∨ n = m') ∧
      ∃ t ∈ A, ∃ t' ∈ A, ZFSet.pair (ZFSet.pair v m) t ∈ τ ∧
        ZFSet.pair (ZFSet.pair v m') t' ∈ τ' ∧ ZFSet.pair r t ∈ R ∧ ZFSet.pair r t' ∈ R

/-- The set `D` contains a condition with the last stage `j` and the stem `w` whose earlier part
is weaker than `c`. -/
@[expose] def Reaches (M : Set ZFSet.{u}) (A R j D c w : ZFSet.{u}) : Prop :=
  ∃ c' ∈ A, ∃ τ ∈ M, ZFSet.pair c c' ∈ R ∧ top c' j w τ ∈ D

/-- The closure properties of a set `N` used for the layered iteration `L`. -/
structure Adequate (L : ZFSet.{u} → ForcingPoset M) (δ : ZFSet.{u}) (N : Set ZFSet.{u}) :
    Prop where
  lookup : ClosedUnderLookup N
  sub : ∀ x ∈ N, x ∈ M
  seq : ∀ u ∈ natSeqs.{u}, u ∈ N
  one : ∀ i ∈ insert δ δ, (L i).one ∈ N
  succ : ∀ j ∈ δ, j ∈ N ↔ insert j j ∈ N
  /-- Dense sets below a condition are extended to dense sets. -/
  below : ∀ i ∈ insert δ δ, i ∈ N → ∀ p ∈ (L i).P, p ∈ N → ∀ E ∈ N, E ⊆ (L i).P →
    ∃ D ∈ N, ∀ q, q ∈ D ↔ q ∈ (L i).P ∧ (q ∈ E ∨ ∀ r ∈ (L i).P, (L i).Le r q → ¬ (L i).Le r p)
  /-- The conditions below a condition and those incompatible with it. -/
  cone : ∀ i ∈ insert δ δ, i ∈ N → ∀ p ∈ (L i).P, p ∈ N → ∃ D ∈ N, ∀ q, q ∈ D ↔
    q ∈ (L i).P ∧ ((L i).Le q p ∨ ∀ r ∈ (L i).P, (L i).Le r q → ¬ (L i).Le r p)
  meet : ∀ j ∈ δ, j ∈ N → ∀ τ ∈ N, ∀ τ' ∈ N, TotalName (L j) τ → TotalName (L j) τ' →
    ∃ σ ∈ N, IsMeet (L j).P (L j).le τ τ' σ
  /-- The conditions below a condition deciding a value of a name. -/
  decide : ∀ j ∈ δ, j ∈ N → ∀ τ ∈ N, TotalName (L j) τ → ∀ v ∈ natSeqs.{u}, ∃ D ∈ N, ∀ d, d ∈ D ↔
    d ∈ (L j).P ∧ ∃ m ∈ ZFSet.omega.{u}, ∃ t ∈ (L j).P, (L j).Le d t ∧
      ZFSet.pair (ZFSet.pair v m) t ∈ τ
  /-- Witnesses for a small value of a name decided by a condition. -/
  witness : ∀ j ∈ δ, j ∈ N → ∀ τ ∈ N, TotalName (L j) τ → ∀ c ∈ (L j).P, c ∈ N → ∀ v ∈ natSeqs.{u},
    ∀ a ∈ ZFSet.omega.{u}, (∃ m ∈ ZFSet.omega.{u}, m ⊆ a ∧ ∃ t ∈ (L j).P, (L j).Le c t ∧
      ZFSet.pair (ZFSet.pair v m) t ∈ τ) → ∃ m ∈ ZFSet.omega.{u}, m ⊆ a ∧ ∃ t ∈ N,
        (L j).Le c t ∧ ZFSet.pair (ZFSet.pair v m) t ∈ τ
  /-- Tables for the stems of conditions in a dense set of the next stage. -/
  stems : ∀ j ∈ δ, j ∈ N → ∀ D ∈ N, DenseIn (L (insert j j)).P (L (insert j j)).le D →
    ∃ a ∈ N, ∃ b ∈ N, ∃ S ∈ M, StemTable M (L j).P (L j).le S a b ∧ ∀ c w,
      ZFSet.pair c w ∈ S → c ∈ (L j).P ∧ w ∈ natSeqs.{u} ∧ Reaches M (L j).P (L j).le j D c w
  choose : ∀ j ∈ δ, j ∈ N → ∀ D ∈ N, D ⊆ (L (insert j j)).P → ∀ c ∈ (L j).P, c ∈ N →
    ∀ w ∈ natSeqs.{u}, Reaches M (L j).P (L j).le j D c w →
      ∃ c' ∈ N, ∃ τ ∈ N, (L j).Le c c' ∧ top c' j w τ ∈ D
  /-- A dense set of reductions of members of a dense set. -/
  reduce : ∀ i ∈ insert δ δ, i ∈ N → ∀ j ∈ i, j ∈ N → ∀ D ∈ N, DenseIn (L i).P (L i).le D →
    ∃ E ∈ N, DenseIn (L j).P (L j).le E ∧ ∀ c ∈ E, c ∈ N → ∃ d ∈ N, d ∈ D ∧ Reduces L j i c d

/-- The stems of conditions in a dense set of the next stage have tables. -/
private theorem exists_stems (h : Layers Q δ L) (hδ : δ ∈ M) (ho : ZFSet.IsOrdinal δ)
    {j D : ZFSet.{u}} (hj : j ∈ δ) (hD : D ∈ M)
    (hd : DenseIn (L (insert j j)).P (L (insert j j)).le D) :
    ∃ a ∈ M, ∃ b ∈ M, ∃ S ∈ M, StemTable M (L j).P (L j).le S a b ∧ ∀ c w,
      ZFSet.pair c w ∈ S → c ∈ (L j).P ∧ w ∈ natSeqs.{u} ∧ Reaches M (L j).P (L j).le j D c w := by
  have hjM := trans hδ hj
  have hs : insert j j ∈ insert δ δ := succ_stage_mem ho hj
  have hP := (L j).P_mem
  have hl := (L j).le_mem
  have hF : natSeqs.{u} ∈ M := natSeqs_mem
  let S := ZFSet.sep (fun z ↦ ∃ c ∈ (L j).P, ∃ w ∈ natSeqs.{u}, z = ZFSet.pair c w ∧
    Reaches M (L j).P (L j).le j D c w) (ZFSet.prod (L j).P natSeqs)
  have hS : S ∈ M := sep_mem_of_definable (by unfold Reaches top; zfdef) (prod_mem hP hF)
  have hmem {c w} : ZFSet.pair c w ∈ S ↔
      c ∈ (L j).P ∧ w ∈ natSeqs.{u} ∧ Reaches M (L j).P (L j).le j D c w := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hc, hw, h⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hw⟩, c, hc, w, hw, rfl, h⟩⟩
    rintro ⟨-, c', hc, w', hw, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hc, hw, h⟩
  obtain ⟨a, ha, b, hb, ht⟩ := exists_stemTable (P := L j) hS ZFSet.sep_subset
    (fun c c' u hm hle ↦ by
      obtain ⟨-, hw, d, hd, τ, hτ, hle', h'⟩ := hmem.mp hm
      exact hmem.mpr ⟨hle.mem_left, hw, d, hd, τ, hτ, (L j).le_trans hle hle', h'⟩)
    fun c hc u hu τ hτ hn ↦ by
      have ht := h.top_mem hs (ZFSet.mem_insert _ _) hc hu hτ hn
      obtain ⟨x, hx, hle⟩ := hd.2 _ ht
      obtain ⟨c', w, τ', rfl⟩ := h.of_le_top ho hs hle
      obtain ⟨-, hc', hw, hτ', -⟩ := h.of_top_mem hs (hd.1 hx)
      obtain ⟨h1, h2, -⟩ := h.of_top_le_top ho hs hle
      exact ⟨c', hc', h1, w, hw, h2, hmem.mpr ⟨hc', hw, c', hc', τ', hτ',
        (L j).le_refl c' hc', hx⟩⟩
  exact ⟨a, ha, b, hb, S, hS, ht, fun c w hm ↦ hmem.mp hm⟩

/-- The sequences of the conditions and of the orders as functions of the model. -/
private theorem Layers.tables (h : Layers Q δ L) (hδ : δ ∈ M) :
    ∃ A ∈ M, ∃ R ∈ M, ∀ i ∈ insert δ δ, apply A i = (L i).P ∧ apply R i = (L i).le := by
  obtain ⟨F, hF, hv⟩ := h.table
  have hD : insert δ δ ∈ M := insert_mem hδ hδ
  obtain ⟨B, hB, hB'⟩ := collection_of_definable (P := fun i y ↦ ∃ l ∈ M,
    apply F i = ZFSet.pair y l) (by zfdef) hD fun i hi ↦ ⟨_, (L i).P_mem, _, (L i).le_mem, hv i hi⟩
  obtain ⟨A, hA, -, hA'⟩ := exists_selector_of_definable hD hB (by zfdef) hB'
  obtain ⟨C, hC, hC'⟩ := collection_of_definable (P := fun i y ↦ ∃ l ∈ M,
    apply F i = ZFSet.pair l y) (by zfdef) hD fun i hi ↦ ⟨_, (L i).le_mem, _, (L i).P_mem, hv i hi⟩
  obtain ⟨R, hR, -, hR'⟩ := exists_selector_of_definable hD hC (by zfdef) hC'
  refine ⟨A, hA, R, hR, fun i hi ↦ ⟨?_, ?_⟩⟩
  · obtain ⟨l, -, he⟩ := hA' i hi
    exact (ZFSet.pair_inj.mp ((hv i hi).symm.trans he)).1.symm
  obtain ⟨l, -, he⟩ := hR' i hi
  exact (ZFSet.pair_inj.mp ((hv i hi).symm.trans he)).2.symm

/-- One parameter provides all finite sequences of natural numbers. -/
private theorem exists_seq_lookup : ∃ z ∈ M, ∀ N : Set ZFSet.{u}, ClosedUnderLookup N → z ∈ N →
    ∀ u ∈ natSeqs.{u}, u ∈ N := by
  have hF : natSeqs.{u} ∈ M := natSeqs_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨e, he, hef⟩ := exists_surjection_omega_of_isCountableIn hF hF (fun _ h ↦ h)
    isCountableIn_finSeqs_omega ⟨∅, empty_mem_finSeqs_omega⟩
  obtain ⟨heM, hefun⟩ := (mem_funsIn hw hF).mp he
  refine ⟨e, heM, fun N hN heN u hu ↦ ?_⟩
  obtain ⟨n, hn, hp⟩ := hef u hu
  rw [← apply_eq_of_mem (isFunction_of_isFunc hefun) hp]
  exact hN.lookup heN (hN.nat hn)

/-- One parameter provides the sets of conditions that decide membership of a condition in a
filter. -/
private theorem exists_cone_lookup (h : Layers Q δ L) (hδ : δ ∈ M) (ho : ZFSet.IsOrdinal δ) :
    ∃ z ∈ M, ∀ N : Set ZFSet.{u}, (∀ x ∈ N, x ∈ M) → ClosedUnderLookup N → z ∈ N →
      ∀ i ∈ insert δ δ, i ∈ N → ∀ p ∈ (L i).P, p ∈ N → ∃ D ∈ N, ∀ q, q ∈ D ↔
        q ∈ (L i).P ∧ ((L i).Le q p ∨ ∀ r ∈ (L i).P, (L i).Le r q → ¬ (L i).Le r p) := by
  have h0 : ({∅} : ZFSet.{u}) ∈ M := singleton_mem (empty_mem M)
  have h00 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have hD : insert δ δ ∈ M := insert_mem hδ hδ
  obtain ⟨A, hA, R, hR, hAR⟩ := h.tables hδ
  have hP := (L δ).P_mem
  obtain ⟨z, hz, H⟩ := exists_lookup hD hP h0 h0 (fun i p _ _ D ↦
    ∀ q ∈ M, q ∈ D ↔ q ∈ apply A i ∧ (ZFSet.pair q p ∈ apply R i ∨ ∀ r ∈ apply A i,
      ZFSet.pair r q ∈ apply R i → ZFSet.pair r p ∉ apply R i)) (by zfdef)
  refine ⟨z, hz, fun N hNM hN hzN i hi hiN p hp hpN ↦ ?_⟩
  have h0N : (∅ : ZFSet.{u}) ∈ N := hN.nat ZFSet.omega_zero
  have hPi := (L i).P_mem
  have hli := (L i).le_mem
  have hpM := trans hPi hp
  have hpδ : p ∈ (L δ).P := by
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact hp
    exact h.mono ho (ZFSet.mem_insert _ _) hi hp
  obtain ⟨D, hDN, h'⟩ := H N hN hzN i hi hiN p hpδ hpN _ h00 h0N _ h00 h0N
    ⟨ZFSet.sep (fun q ↦ ZFSet.pair q p ∈ (L i).le ∨ ∀ r ∈ (L i).P, ZFSet.pair r q ∈ (L i).le →
      ZFSet.pair r p ∉ (L i).le) (L i).P, sep_mem_of_definable (by zfdef) hPi, fun q _ ↦ by
        rw [(hAR i hi).1, (hAR i hi).2]
        exact ZFSet.mem_sep⟩
  rw [(hAR i hi).1, (hAR i hi).2] at h'
  exact ⟨D, hDN, fun q ↦ ⟨fun hq ↦ (h' q (trans (hNM D hDN) hq)).mp hq,
    fun hq ↦ (h' q (trans hPi hq.1)).mpr hq⟩⟩

/-- One parameter ensures the closure properties for a layered iteration. -/
theorem exists_adequate (h : Layers Q δ L) (hδ : δ ∈ M) (ho : ZFSet.IsOrdinal δ) :
    ∃ z ∈ M, ∀ N : Set ZFSet.{u}, (∀ x ∈ N, x ∈ M) → ClosedUnderLookup N → z ∈ N →
      Adequate L δ N := by
  have hF : natSeqs.{u} ∈ M := natSeqs_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h0 : ({∅} : ZFSet.{u}) ∈ M := singleton_mem (empty_mem M)
  have h00 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have hD : insert δ δ ∈ M := insert_mem hδ hδ
  have hoD := ZFSet.isOrdinal_succ ho
  have hin {j} (hj : j ∈ δ) : j ∈ insert δ δ := ZFSet.mem_insert_of_mem _ hj
  obtain ⟨A, hA, R, hR, hAR⟩ := h.tables hδ
  have hP := (L δ).P_mem
  have hsub {i} (hi : i ∈ insert δ δ) : (L i).P ⊆ (L δ).P := by
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact fun _ h ↦ h
    exact h.mono ho (ZFSet.mem_insert _ _) hi
  let 𝒟 := powersetIn M (L δ).P
  have h𝒟 : 𝒟 ∈ M := powersetIn_mem hP
  have hT0 := prod_mem (prod_mem hF hw) hP
  let 𝒯 := powersetIn M (ZFSet.prod (ZFSet.prod natSeqs ZFSet.omega) (L δ).P)
  have h𝒯 : 𝒯 ∈ M := powersetIn_mem hT0
  have hD' {i D} (hi : i ∈ insert δ δ) (hDM : D ∈ M) (hs : D ⊆ (L i).P) : D ∈ 𝒟 :=
    (mem_powersetIn hP).mpr ⟨hDM, hs.trans (hsub hi)⟩
  have hT' {j τ} (hj : j ∈ δ) (hτ : τ ∈ M) (hn : TotalName (L j) τ) : τ ∈ 𝒯 :=
    (mem_powersetIn hT0).mpr ⟨hτ, fun z hz ↦ by
      obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hn.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hsub (hin hj) ht⟩⟩
  obtain ⟨z₁, hz₁, H₁⟩ := exists_seq_lookup (M := M)
  obtain ⟨z₂, hz₂, H₂⟩ := exists_lookup hD h0 h0 h0 (fun j _ _ _ y ↦ y = insert j j) (by zfdef)
  obtain ⟨z₃, hz₃, H₃⟩ := exists_lookup hD h0 h0 h0
    (fun i _ _ _ y ↦ i = insert y y) (by zfdef)
  obtain ⟨z₄, hz₄, H₄⟩ := exists_lookup hD hP h𝒟 h0 (fun i p E _ D ↦
    ∀ q ∈ M, q ∈ D ↔ q ∈ apply A i ∧ (q ∈ E ∨ ∀ r ∈ apply A i,
      ZFSet.pair r q ∈ apply R i → ZFSet.pair r p ∉ apply R i)) (by zfdef)
  obtain ⟨z₅, hz₅, H₅⟩ := exists_lookup hD h𝒯 h𝒯 h0 (fun j τ τ' _ σ ↦
    ∀ z ∈ M, z ∈ σ ↔ ∃ v ∈ natSeqs.{u}, ∃ n ∈ ZFSet.omega.{u}, ∃ r ∈ apply A j,
      z = ZFSet.pair (ZFSet.pair v n) r ∧ ∃ m ∈ ZFSet.omega.{u}, ∃ m' ∈ ZFSet.omega.{u},
        m ⊆ n ∧ m' ⊆ n ∧ (n = m ∨ n = m') ∧ ∃ t ∈ apply A j, ∃ t' ∈ apply A j,
          ZFSet.pair (ZFSet.pair v m) t ∈ τ ∧ ZFSet.pair (ZFSet.pair v m') t' ∈ τ' ∧
            ZFSet.pair r t ∈ apply R j ∧ ZFSet.pair r t' ∈ apply R j) (by zfdef)
  obtain ⟨z₆, hz₆, H₆⟩ := exists_lookup hD h𝒯 hF h0 (fun j τ v _ D ↦
    ∀ d ∈ M, d ∈ D ↔ d ∈ apply A j ∧ ∃ m ∈ ZFSet.omega.{u}, ∃ t ∈ apply A j,
      ZFSet.pair d t ∈ apply R j ∧ ZFSet.pair (ZFSet.pair v m) t ∈ τ) (by zfdef)
  obtain ⟨z₇, hz₇, H₇⟩ := exists_lookup hD h𝒟 h0 h0 (fun j D _ _ y ↦
    ∃ a ∈ M, ∃ b ∈ M, y = ZFSet.pair a b ∧ ∃ S ∈ M,
      StemTable M (apply A j) (apply R j) S a b ∧ ∀ c ∈ M, ∀ w ∈ M, ZFSet.pair c w ∈ S →
        c ∈ apply A j ∧ w ∈ natSeqs.{u} ∧ Reaches M (apply A j) (apply R j) j D c w)
    (by unfold StemTable Reaches top snoc; zfdef)
  obtain ⟨z₈, hz₈, H₈⟩ := exists_lookup hD h𝒟 hP hF (fun j D c w y ↦
    ∃ c' ∈ M, ∃ τ ∈ M, y = ZFSet.pair c' τ ∧ ZFSet.pair c c' ∈ apply R j ∧ top c' j w τ ∈ D)
    (by unfold top; zfdef)
  let Red (j i c d : ZFSet.{u}) : Prop := ∀ c' ∈ apply A j, ZFSet.pair c' c ∈ apply R j →
    ∃ e ∈ apply A i, ZFSet.pair e c' ∈ apply R i ∧ ZFSet.pair e d ∈ apply R i
  have hred {i j c d} (hi : i ∈ insert δ δ) (hj : j ∈ insert δ δ) :
      Red j i c d ↔ Reduces L j i c d := by
    simp only [Red, Reduces, ForcingPoset.Le, (hAR i hi).1, (hAR i hi).2, (hAR j hj).1,
      (hAR j hj).2]
  obtain ⟨z₉, hz₉, H₉⟩ := exists_lookup hD hD h𝒟 h0 (fun i j D _ E ↦
    ∀ c ∈ M, c ∈ E ↔ c ∈ apply A j ∧ ∃ d ∈ D, Red j i c d) (by unfold Red; zfdef)
  obtain ⟨z₀, hz₀, H₀⟩ := exists_lookup (prod_mem hD hD) h𝒟 hP h0 (fun x D c _ d ↦ d ∈ D ∧
    ∃ i ∈ M, ∃ j ∈ M, x = ZFSet.pair i j ∧ Red j i c d) (by unfold Red; zfdef)
  obtain ⟨y₀, hy₀, W₀⟩ := exists_lookup (prod_mem hD h𝒯) hP hF hw (fun x c v a t ↦
    ∃ j ∈ M, ∃ τ ∈ M, x = ZFSet.pair j τ ∧ ∃ m ∈ ZFSet.omega.{u}, m ⊆ a ∧
      ZFSet.pair c t ∈ apply R j ∧ ZFSet.pair (ZFSet.pair v m) t ∈ τ) (by zfdef)
  obtain ⟨y₁, hy₁, H₁₁⟩ := exists_cone_lookup h hδ ho
  have h1M : base Q.one ∈ M := pair_mem Q.one_mem (empty_mem M)
  refine ⟨ZFSet.pair (base Q.one) (ZFSet.pair z₀ (ZFSet.pair z₁ (ZFSet.pair z₂ (ZFSet.pair z₃
    (ZFSet.pair z₄ (ZFSet.pair z₅ (ZFSet.pair z₆
      (ZFSet.pair z₇ (ZFSet.pair z₈ (ZFSet.pair z₉ (ZFSet.pair y₀ y₁))))))))))),
    ?_, fun N hNM hN hz ↦ ?_⟩
  · exact pair_mem h1M (pair_mem hz₀ (pair_mem hz₁ (pair_mem hz₂ (pair_mem hz₃ (pair_mem hz₄
      (pair_mem hz₅ (pair_mem hz₆ (pair_mem hz₇ (pair_mem hz₈ (pair_mem hz₉
        (pair_mem hy₀ hy₁)))))))))))
  obtain ⟨h1N, hz⟩ := hN.unpair hz
  obtain ⟨n₀, hz⟩ := hN.unpair hz
  obtain ⟨n₁, hz⟩ := hN.unpair hz
  obtain ⟨n₂, hz⟩ := hN.unpair hz
  obtain ⟨n₃, hz⟩ := hN.unpair hz
  obtain ⟨n₄, hz⟩ := hN.unpair hz
  obtain ⟨n₅, hz⟩ := hN.unpair hz
  obtain ⟨n₆, hz⟩ := hN.unpair hz
  obtain ⟨n₇, hz⟩ := hN.unpair hz
  obtain ⟨n₈, hz⟩ := hN.unpair hz
  obtain ⟨n₉, hz⟩ := hN.unpair hz
  obtain ⟨m₀, m₁⟩ := hN.unpair hz
  have hseq := H₁ N hN n₁
  have h0N : (∅ : ZFSet.{u}) ∈ N := hN.nat ZFSet.omega_zero
  refine ⟨hN, hNM, hseq, fun i hi ↦ (h.one i hi).symm ▸ h1N,
    fun j hj ↦ ⟨fun hjN ↦ ?_, fun hjN ↦ ?_⟩,
    fun i hi hiN p hp hpN E hE hEs ↦ ?_, fun i hi hiN p hp hpN ↦ ?_,
    fun j hj hjN τ hτ τ' hτ' hn hn' ↦ ?_,
    fun j hj hjN τ hτ hn v hv ↦ ?_, fun j hj hjN τ hτ hn c hc hcN v hv a ha hh ↦ ?_,
    fun j hj hjN D hDN hd ↦ ?_,
    fun j hj hjN D hDN hDs c hc hcN w hw hr ↦ ?_, fun i hi hiN j hj hjN D hDN hd ↦ ?_⟩
  · obtain ⟨y, hy, rfl⟩ := H₂ N hN n₂ j (hin hj) hjN _ h00 h0N _ h00 h0N _ h00 h0N
      ⟨_, insert_mem (trans hδ hj) (trans hδ hj), rfl⟩
    exact hy
  · obtain ⟨y, hy, he⟩ := H₃ N hN n₃ _ (succ_stage_mem ho hj) hjN _ h00 h0N _ h00 h0N _ h00 h0N
      ⟨j, trans hδ hj, rfl⟩
    exact insert_self_inj he ▸ hy
  · have hPi := (L i).P_mem
    have hli := (L i).le_mem
    have hpM := trans hPi hp
    have hEM := hNM E hE
    obtain ⟨D, hDN, h'⟩ := H₄ N hN n₄ i hi hiN p (hsub hi hp) hpN E (hD' hi hEM hEs) hE _ h00 h0N
      ⟨ZFSet.sep (fun q ↦ q ∈ E ∨ ∀ r ∈ (L i).P, ZFSet.pair r q ∈ (L i).le →
        ZFSet.pair r p ∉ (L i).le) (L i).P, sep_mem_of_definable (by zfdef) hPi, fun q _ ↦ by
          rw [(hAR i hi).1, (hAR i hi).2]
          exact ZFSet.mem_sep⟩
    rw [(hAR i hi).1, (hAR i hi).2] at h'
    exact ⟨D, hDN, fun q ↦ ⟨fun hq ↦ (h' q (trans (hNM D hDN) hq)).mp hq,
      fun hq ↦ (h' q (trans hPi hq.1)).mpr hq⟩⟩
  · exact H₁₁ N hNM hN m₁ i hi hiN p hp hpN
  · have hPj := (L j).P_mem
    have hlj := (L j).le_mem
    have hτM := hNM τ hτ
    have hτM' := hNM τ' hτ'
    have hB := prod_mem (prod_mem hF hw) hPj
    let Φ (z : ZFSet.{u}) := ∃ v ∈ natSeqs.{u}, ∃ n ∈ ZFSet.omega.{u}, ∃ r ∈ (L j).P,
      z = ZFSet.pair (ZFSet.pair v n) r ∧ ∃ m ∈ ZFSet.omega.{u}, ∃ m' ∈ ZFSet.omega.{u},
        m ⊆ n ∧ m' ⊆ n ∧ (n = m ∨ n = m') ∧ ∃ t ∈ (L j).P, ∃ t' ∈ (L j).P,
          ZFSet.pair (ZFSet.pair v m) t ∈ τ ∧ ZFSet.pair (ZFSet.pair v m') t' ∈ τ' ∧
            ZFSet.pair r t ∈ (L j).le ∧ ZFSet.pair r t' ∈ (L j).le
    have hΦ {z : ZFSet} (hz : Φ z) : z ∈ ZFSet.prod (ZFSet.prod natSeqs ZFSet.omega) (L j).P := by
      obtain ⟨v, hv, n, hn, r, hr, rfl, -⟩ := hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hv, hn⟩, hr⟩
    obtain ⟨σ, hσ, h'⟩ := H₅ N hN n₅ j (hin hj) hjN τ (hT' hj hτM hn) hτ τ' (hT' hj hτM' hn') hτ'
      _ h00 h0N ⟨ZFSet.sep Φ (ZFSet.prod (ZFSet.prod natSeqs ZFSet.omega) (L j).P),
        sep_mem_of_definable (by unfold Φ; zfdef) hB, fun z _ ↦ by
          rw [(hAR j (hin hj)).1, (hAR j (hin hj)).2]
          exact ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨hΦ h, h⟩⟩⟩
    rw [(hAR j (hin hj)).1, (hAR j (hin hj)).2] at h'
    exact ⟨σ, hσ, fun z ↦ ⟨fun hz ↦ (h' z (trans (hNM σ hσ) hz)).mp hz,
      fun hz ↦ (h' z (trans hB (hΦ hz))).mpr hz⟩⟩
  · have hPj := (L j).P_mem
    have hlj := (L j).le_mem
    have hτM := hNM τ hτ
    have hvM := trans hF hv
    obtain ⟨D, hDN, h'⟩ := H₆ N hN n₆ j (hin hj) hjN τ (hT' hj hτM hn) hτ v hv (hseq v hv) _ h00
      h0N ⟨ZFSet.sep (fun d ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ t ∈ (L j).P, ZFSet.pair d t ∈ (L j).le ∧
          ZFSet.pair (ZFSet.pair v m) t ∈ τ) (L j).P,
        sep_mem_of_definable (by zfdef) hPj, fun t _ ↦ by
          rw [(hAR j (hin hj)).1, (hAR j (hin hj)).2]
          exact ZFSet.mem_sep⟩
    rw [(hAR j (hin hj)).1, (hAR j (hin hj)).2] at h'
    exact ⟨D, hDN, fun t ↦ ⟨fun ht ↦ (h' t (trans (hNM D hDN) ht)).mp ht,
      fun ht ↦ (h' t (trans hPj ht.1)).mpr ht⟩⟩
  · obtain ⟨m, hm, hma, t, ht, hct, hp⟩ := hh
    have hτM := hNM τ hτ
    obtain ⟨t, htN, j', -, τ', -, he, m, hm, hma, hct, hp⟩ := W₀ N hN m₀ (ZFSet.pair j τ)
      (ZFSet.pair_mem_prod.mpr ⟨hin hj, hT' hj hτM hn⟩) (hN.pair hjN hτ) c (hsub (hin hj) hc) hcN
      v hv (hseq v hv) a ha (hN.nat ha) ⟨t, trans (L j).P_mem ht, j, trans hδ hj, τ, hτM, rfl, m,
        hm, hma, by rw [(hAR j (hin hj)).2]; exact hct, hp⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [(hAR j (hin hj)).2] at hct
    exact ⟨m, hm, hma, t, htN, hct, hp⟩
  · obtain ⟨a, ha, b, hb, S, hS, ht, hm⟩ := exists_stems h hδ ho hj (hNM D hDN) hd
    obtain ⟨y, hy, a, -, b, -, rfl, S, hS, ht, hm⟩ := H₇ N hN n₇ j (hin hj) hjN D
      (hD' (succ_stage_mem ho hj) (hNM D hDN) hd.1) hDN _ h00 h0N _ h00 h0N
      ⟨_, pair_mem ha hb, a, ha, b, hb, rfl, S, hS, by
        rw [(hAR j (hin hj)).1, (hAR j (hin hj)).2]
        exact ⟨ht, fun c _ w _ h ↦ hm c w h⟩⟩
    rw [(hAR j (hin hj)).1, (hAR j (hin hj)).2] at ht hm
    obtain ⟨hyM₁, hyM₂⟩ := hN.unpair hy
    refine ⟨a, hyM₁, b, hyM₂, S, hS, ht, fun c w h' ↦ ?_⟩
    obtain ⟨hcM, hwM⟩ := of_pair_mem (trans hS h')
    exact hm c hcM w hwM h'
  · obtain ⟨c', hc', τ, hτ, hle, hm⟩ := hr
    have hcM := trans (L j).P_mem hc'
    obtain ⟨y, hy, c', -, τ, -, rfl, hle, hm⟩ := H₈ N hN n₈ j (hin hj) hjN D
      (hD' (succ_stage_mem ho hj) (hNM D hDN) hDs) hDN c (hsub (hin hj) hc) hcN w hw (hseq w hw)
      ⟨_, pair_mem hcM hτ, c', hcM, τ, hτ, rfl, by
        rw [(hAR j (hin hj)).2]
        exact ⟨hle, hm⟩⟩
    rw [(hAR j (hin hj)).2] at hle
    exact ⟨c', (hN.unpair hy).1, τ, (hN.unpair hy).2, hle, hm⟩
  · have hj' := stage_mem ho hi hj
    have hPj := (L j).P_mem
    have hDM := hNM D hDN
    have hD𝒟 := hD' hi hDM hd.1
    have hdr {c d} : Red j i c d ↔ Reduces L j i c d := hred hi hj'
    have hiM := trans hD hi
    have hjM := trans hD hj'
    obtain ⟨E, hEN, hE⟩ := H₉ N hN n₉ i hi hiN j hj' hjN D hD𝒟 hDN _ h00 h0N
      ⟨ZFSet.sep (fun c ↦ ∃ d ∈ D, Red j i c d) (L j).P,
        sep_mem_of_definable (by unfold Red; zfdef) hPj, fun c _ ↦ by
          rw [(hAR j hj').1]
          exact ZFSet.mem_sep⟩
    rw [(hAR j hj').1] at hE
    have hEj : E ⊆ (L j).P := fun c hc ↦ ((hE c (trans (hNM E hEN) hc)).mp hc).1
    refine ⟨E, hEN, ⟨hEj, fun p hp ↦ ?_⟩, fun c hc hcN ↦ ?_⟩
    · obtain ⟨d, hdD, hle⟩ := hd.2 p (h.mono ho hi hj hp)
      obtain ⟨c, hc, hr, hw⟩ := h.exists_reduction ho hj' i hi (.inr hj) d (hd.1 hdD)
      exact ⟨c, (hE c (trans hPj hc)).mpr ⟨hc, d, hdD, hdr.mpr hr⟩, hw p hp hle⟩
    · obtain ⟨hc', d, hdD, hr⟩ := (hE c (trans (hNM E hEN) hc)).mp hc
      obtain ⟨d, hdN, hdD, i', -, j', -, he, hr⟩ := H₀ N hN n₀ _
        (ZFSet.pair_mem_prod.mpr ⟨hi, hj'⟩) (hN.pair hiN hjN) D hD𝒟 hDN c (hsub hj' hc') hcN _ h00
        h0N ⟨d, trans hDM hdD, hdD, i, hiM, j, hjM, rfl, hr⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨d, hdN, hdD, hdr.mp hr⟩

assert_standard_axioms exists_adequate

end Hechler

end TopologyByExample.Forcing
