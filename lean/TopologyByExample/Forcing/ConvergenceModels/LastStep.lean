/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Small
public import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.MillerModels.CollapseReflection
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.RandomGuess.Tables
import TopologyByExample.Forcing.SplittingCompacta.Cohen
import TopologyByExample.Forcing.CohenSymmetry.Names
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import all TopologyByExample.Forcing.TreeIteration.SouslinPreserve

/-!
# Testing columns after the last step

Suppose that `𝔠 = ℵ₂` and that every free filter and every dense family of infinite sets of naturals
are tested by `ℵ₁` sets. This stays true after forcing with a Souslin tree, which is a small poset
adding no reals, and after the collapse of the power set of `ω₁` to `ω₂`. For the collapse suppose
that a filter `F` and a dense family `K` of the extension are not tested. Record which sets
belong to `F`, which do not, some members of `K`, and for each `ξ < ω₂` a pair of sets which the
first `ξ` sets of naturals fail to test. By the reflection theorem for the collapse there is a
similar record in the ground model without contradictions between any three of its entries. It gives
a free filter and a dense family of the ground model which are not tested.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel CohenSymmetry PartitionForcing

/-- A Souslin tree has size at most `ℵ₁`. -/
theorem souslinTree_small {M : Set ZFSet.{u}} [TransitiveModel M] {S : ZFSet.{u}} (hS : S ∈ M)
    (hT : IsBinarySouslinTreeIn M S) : HasInjectionIn M S (aleph1In M) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hPS : powersetIn M S ∈ M := powersetIn_mem hS
  have hdom : Definable2 M (fun p η : ZFSet.{u} ↦ dom p = η) :=
    (pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨f, hf, hff, hfL⟩ := exists_selector_of_definable
    (P := fun α L ↦ ∀ t ∈ S, t ∈ L ↔ dom t = α) h1 hPS (by zfdef [hdom]) fun α hα ↦ by
      have hαM := trans h1 hα
      exact ⟨ZFSet.sep (fun t ↦ dom t = α) S, (mem_powersetIn hS).mpr
        ⟨sep_mem_of_definable (by zfdef [hdom]) hS, ZFSet.sep_subset⟩,
          fun t ht ↦ by rw [ZFSet.mem_sep, and_iff_right ht]⟩
  have hU := hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In
    omega_subset_aleph1In h1 (hasInjectionIn_of_subset h1 fun _ h ↦ h) hf
    (isFunction_of_isFunc hff) (dom_eq_of_isFunc hff) fun α hα ↦ by
      have he : apply f α = ZFSet.sep (fun t ↦ dom t = α) S := by
        ext t
        rw [ZFSet.mem_sep]
        constructor
        · intro ht
          have htS := ((mem_powersetIn hS).mp (apply_mem_codomain hff hα)).2 ht
          exact ⟨htS, (hfL α hα t htS).mp ht⟩
        · exact fun ht ↦ (hfL α hα t ht.1).mpr ht.2
      have hm := ((mem_powersetIn hS).mp (apply_mem_codomain hff hα)).1
      exact hasInjectionIn_trans hm omega_mem h1 (he ▸ isCountableIn_treeLevel hS hT hα)
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  refine hasInjectionIn_trans hS (sUnion_mem (ran_mem hf)) h1
    (hasInjectionIn_of_subset hS fun t ht ↦ ?_) hU
  have hα := hT.isOrdinal_dom ht
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, graph hff hα⟩, (hfL _ hα t ht).mpr rfl⟩

section Collapse

/-- The entry with kind `j`, index `ξ` and sets `A`, `B`. -/
private def entry (j ξ A B : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair (ZFSet.pair j ξ) (ZFSet.pair A B)

private theorem entry_inj {j ξ A B j' ξ' A' B' : ZFSet.{u}}
    (h : entry j ξ A B = entry j' ξ' A' B') : j = j' ∧ ξ = ξ' ∧ A = A' ∧ B = B' := by
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
  exact ⟨rfl, rfl, rfl, rfl⟩

/-- The set `E` is one of the first `ξ` sets of naturals in the enumeration `e`. -/
private def Early (e ξ E : ZFSet.{u}) : Prop := ∃ η ∈ ξ, ZFSet.pair η E ∈ e

/-- Three entries contradict each other. The kinds `0` and `1` say that `A` belongs to the filter
or not, the kind `2` that it belongs to the family, and the kind `3` that the sets `A` and `B` are
not tested by the first `ξ` sets of naturals. -/
private def Clash (e j ξ A B j' A' j'' A'' : ZFSet.{u}) : Prop :=
  (j = zfNat 1 ∧ A = ZFSet.omega) ∨ (j = zfNat 0 ∧ ¬ IsInfiniteSubOmega A) ∨
  (j = zfNat 0 ∧ j' = zfNat 0 ∧ j'' = zfNat 1 ∧
    (∀ n ∈ A'', n ∈ A ∧ n ∈ A') ∧ ∀ n ∈ A, n ∈ A' → n ∈ A'') ∨
  (j = zfNat 0 ∧ j' = zfNat 1 ∧ ∃ m ∈ ZFSet.omega, ∀ n ∈ A, m ∈ n → n ∈ A') ∨
  (j = zfNat 3 ∧ j' = zfNat 1 ∧ A' = A) ∨
  (j = zfNat 3 ∧ j' = zfNat 1 ∧ Early e ξ A' ∧ B ⊆ A') ∨
  (j = zfNat 3 ∧ j' = zfNat 2 ∧ MeetsBoth A' A B)

/-- The entry `z` answers the question with kind `k` and index `ξ`. -/
private def Answers (Z e k ξ z : ZFSet.{u}) : Prop :=
  ∀ j ∈ zfNat.{u} 4, ∀ ξ' ∈ dom e, ∀ A ∈ Z, ∀ B ∈ Z, z = entry j ξ' A B →
    (k = zfNat 0 → ZFSet.pair ξ A ∈ e ∧ (j = zfNat 0 ∨ j = zfNat 1)) ∧
    (k = zfNat 1 → ∀ x ∈ Z, ZFSet.pair ξ x ∈ e → IsInfiniteSubOmega x →
      j = zfNat 2 ∧ A ⊆ x ∧ IsInfiniteSubOmega A) ∧
    (k = zfNat 2 → j = zfNat 3 ∧ ξ' = ξ)

/-- Three members of `L` contradict each other. -/
private def Conflict (a R e L : ZFSet.{u}) : Prop :=
  ∃ j ∈ zfNat.{u} 4, ∃ ξ ∈ a, ∃ A ∈ R, ∃ B ∈ R, entry j ξ A B ∈ L ∧
  ∃ j' ∈ zfNat.{u} 4, ∃ ξ' ∈ a, ∃ A' ∈ R, ∃ B' ∈ R, entry j' ξ' A' B' ∈ L ∧
  ∃ j'' ∈ zfNat.{u} 4, ∃ ξ'' ∈ a, ∃ A'' ∈ R, ∃ B'' ∈ R, entry j'' ξ'' A'' B'' ∈ L ∧
    Clash e j ξ A B j' A' j'' A''

/-- A record without contradictions which answers all questions gives a free filter and a dense
family which are not tested by `ℵ₁` sets. -/
private theorem not_smallTests {M : Set ZFSet.{u}} [TransitiveModel M] {e L : ZFSet.{u}}
    (he : e ∈ M) (hef : ZFSet.IsFunc (aleph2In M) (powersetIn M ZFSet.omega) e)
    (hes : ∀ x ∈ powersetIn M ZFSet.omega, ∃ ξ ∈ aleph2In M, ZFSet.pair ξ x ∈ e) (hL : L ∈ M)
    (hLZ : L ⊆ ZFSet.prod (ZFSet.prod (zfNat 4) (aleph2In M))
      (ZFSet.prod (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega)))
    (hans : ∀ k ∈ zfNat.{u} 3, ∀ ξ ∈ aleph2In M, ∃ z ∈ L,
      Answers (powersetIn M ZFSet.omega) e k ξ z)
    (hno : ¬ Conflict (aleph2In M) (powersetIn M ZFSet.omega) e L) : ¬ SmallTestsIn M := by
  intro h
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hR : powersetIn M ZFSet.omega ∈ M := powersetIn_mem hω
  have mR {x : ZFSet.{u}} : x ∈ powersetIn M ZFSet.omega ↔ x ∈ M ∧ x ⊆ ZFSet.omega :=
    mem_powersetIn hω
  have hde := dom_eq_of_isFunc hef
  have hfe := isFunction_of_isFunc hef
  have hmem {j ξ A B : ZFSet.{u}} (h : entry j ξ A B ∈ L) : j ∈ zfNat.{u} 4 ∧ ξ ∈ aleph2In M ∧
      A ∈ powersetIn M ZFSet.omega ∧ B ∈ powersetIn M ZFSet.omega := by
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_mem_prod.mp (hLZ h)
    exact ⟨(ZFSet.pair_mem_prod.mp h₁).1, (ZFSet.pair_mem_prod.mp h₁).2, ZFSet.pair_mem_prod.mp h₂⟩
  have hno {j ξ A B j' ξ' A' B' j'' ξ'' A'' B'' : ZFSet.{u}} (h : entry j ξ A B ∈ L)
      (h' : entry j' ξ' A' B' ∈ L) (h'' : entry j'' ξ'' A'' B'' ∈ L) :
      ¬ Clash e j ξ A B j' A' j'' A'' := fun hc ↦ by
    obtain ⟨a1, a2, a3, a4⟩ := hmem h
    obtain ⟨b1, b2, b3, b4⟩ := hmem h'
    obtain ⟨c1, c2, c3, c4⟩ := hmem h''
    exact hno ⟨j, a1, ξ, a2, A, a3, B, a4, h, j', b1, ξ', b2, A', b3, B', b4, h',
      j'', c1, ξ'', c2, A'', c3, B'', c4, h'', hc⟩
  have hans' {k ξ : ZFSet.{u}} (hk : k ∈ zfNat.{u} 3) (hξ : ξ ∈ aleph2In M) :
      ∃ j ξ' A B, entry j ξ' A B ∈ L ∧
        (k = zfNat 0 → ZFSet.pair ξ A ∈ e ∧ (j = zfNat 0 ∨ j = zfNat 1)) ∧
        (k = zfNat 1 → ∀ x ∈ powersetIn M ZFSet.omega, ZFSet.pair ξ x ∈ e → IsInfiniteSubOmega x →
          j = zfNat 2 ∧ A ⊆ x ∧ IsInfiniteSubOmega A) ∧ (k = zfNat 2 → j = zfNat 3 ∧ ξ' = ξ) := by
    obtain ⟨z, hz, h⟩ := hans k hk ξ hξ
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hLZ hz)
    obtain ⟨j, hj, ξ', hξ', rfl⟩ := ZFSet.mem_prod.mp ha
    obtain ⟨A, hA, B, hB, rfl⟩ := ZFSet.mem_prod.mp hb
    exact ⟨j, ξ', A, B, hz, h j hj ξ' (hde.symm ▸ hξ') A hA B hB rfl⟩
  have hin {i n : ℕ} (h : i < n) : zfNat.{u} i ∈ zfNat.{u} n :=
    RandomGuess.mem_zfNat.mpr ⟨_, h, rfl⟩
  -- The filter and the family.
  let F := ZFSet.sep (fun A ↦ ∃ ξ ∈ aleph2In M, ∃ B ∈ powersetIn M ZFSet.omega,
    entry (zfNat 0) ξ A B ∈ L) (powersetIn M ZFSet.omega)
  let K := ZFSet.sep (fun A ↦ ∃ ξ ∈ aleph2In M, ∃ B ∈ powersetIn M ZFSet.omega,
    entry (zfNat 2) ξ A B ∈ L) (powersetIn M ZFSet.omega)
  have h0' : zfNat.{u} 0 ∈ M := trans hω (zfNat_mem_omega 0)
  have h2' : zfNat.{u} 2 ∈ M := trans hω (zfNat_mem_omega 2)
  have hF : F ∈ M := sep_mem_of_definable (by unfold entry; zfdef) hR
  have hK : K ∈ M := sep_mem_of_definable (by unfold entry; zfdef) hR
  have mF {ξ A B : ZFSet.{u}} (h : entry (zfNat 0) ξ A B ∈ L) : A ∈ F := by
    obtain ⟨-, a2, a3, a4⟩ := hmem h
    exact ZFSet.mem_sep.mpr ⟨a3, ξ, a2, B, a4, h⟩
  have hfull {A : ZFSet.{u}} (hA : A ∈ powersetIn M ZFSet.omega)
      (hn : ∀ ξ B, entry (zfNat 1) ξ A B ∉ L) : A ∈ F := by
    obtain ⟨ξ, hξ, hξA⟩ := hes A hA
    obtain ⟨j, ξ', A', B, hz, h, -, -⟩ := hans' (hin (by norm_num : 0 < 3)) hξ
    obtain ⟨hξA', hj⟩ := h rfl
    obtain rfl := hfe.2 ξ A A' hξA hξA'
    rcases hj with rfl | rfl
    exacts [mF hz, (hn _ _ hz).elim]
  have hFF : FreeFilterIn M F := by
    refine ⟨hfull (mR.mpr ⟨hω, fun _ h ↦ h⟩) fun ξ B h ↦ hno h h h (.inl ⟨rfl, rfl⟩), ?_, ?_, ?_⟩
    · intro E hE
      obtain ⟨-, ξ, -, B, -, h⟩ := ZFSet.mem_sep.mp hE
      by_contra hi
      exact hno h h h (.inr (.inl ⟨rfl, hi⟩))
    · intro E hE E' hE'
      obtain ⟨hER, ξ, -, B, -, h⟩ := ZFSet.mem_sep.mp hE
      obtain ⟨hER', ξ', -, B', -, h'⟩ := ZFSet.mem_sep.mp hE'
      have hi : E ∩ E' ∈ powersetIn M ZFSet.omega := mR.mpr
        ⟨inter_mem (mR.mp hER).1 (mR.mp hER').1, fun n hn ↦
          (mR.mp hER).2 (ZFSet.mem_inter.mp hn).1⟩
      exact ⟨_, hfull hi fun _ _ h'' ↦ hno h h' h'' (.inr (.inr (.inl ⟨rfl, rfl, rfl,
        fun n hn ↦ ZFSet.mem_inter.mp hn, fun n hn hn' ↦ ZFSet.mem_inter.mpr ⟨hn, hn'⟩⟩))),
          fun n hn ↦ ZFSet.mem_inter.mp hn⟩
    · intro X hX hXω E hE m hm hEX
      obtain ⟨-, ξ, -, B, -, h⟩ := ZFSet.mem_sep.mp hE
      exact hfull (mR.mpr ⟨hX, hXω⟩) fun _ _ h' ↦
        hno h h' h' (.inr (.inr (.inr (.inl ⟨rfl, rfl, m, hm, hEX⟩))))
  have hKd : DenseFamilyIn M K := by
    intro x hx hxi
    obtain ⟨ξ, hξ, hξx⟩ := hes x (mR.mpr ⟨hx, hxi.1⟩)
    obtain ⟨j, ξ', A, B, hz, -, h, -⟩ := hans' (hin (by norm_num : 1 < 3)) hξ
    obtain ⟨rfl, hAx, hAi⟩ := h rfl x (mR.mpr ⟨hx, hxi.1⟩) hξx hxi
    obtain ⟨-, a2, a3, a4⟩ := hmem hz
    exact ⟨A, ZFSet.mem_sep.mpr ⟨a3, ξ', a2, B, a4, hz⟩, hAx, hAi⟩
  obtain ⟨C, hC, hCR, hC1, hT⟩ := h F hF K hK hFF (fun _ hx ↦ (ZFSet.mem_sep.mp hx).1) hKd
  -- All testing sets are enumerated before some index.
  obtain ⟨β, hβ, hβC⟩ : ∃ β ∈ aleph2In M, ∀ E ∈ C, Early e β E := by
    by_cases hne : ∃ x, x ∈ C
    swap
    · exact ⟨_, omega_mem_aleph2, fun E hE ↦ (hne ⟨E, hE⟩).elim⟩
    obtain ⟨x₀, hx₀⟩ := hne
    obtain ⟨s, hs, hsf, hss⟩ := hasSurjectionIn_of_hasInjectionIn hC h1 hx₀ hC1
    obtain ⟨f, hf, hff, hfc⟩ := exists_selector_of_definable
      (P := fun η ξ ↦ ∃ x ∈ C, ZFSet.pair η x ∈ s ∧ ZFSet.pair ξ x ∈ e) h1 h2 (by zfdef)
        fun η hη ↦ by
          have hx := apply_mem_codomain hsf hη
          obtain ⟨ξ, hξ, h⟩ := hes _ (hCR hx)
          exact ⟨ξ, hξ, _, hx, graph hsf hη, h⟩
    obtain ⟨β, hβ, hβf⟩ := aleph2_regular.2.2 _ aleph1In_mem_aleph2In f hf hff
    refine ⟨β, hβ, fun x hx ↦ ?_⟩
    obtain ⟨η, hη, hηx⟩ := hss x hx
    obtain ⟨x', -, hηx', h⟩ := hfc η hη
    obtain rfl := (isFunction_of_isFunc hsf).2 η x x' hηx hηx'
    exact ⟨_, hβf η hη, h⟩
  obtain ⟨j, ξ', A, B, hz, -, -, h⟩ := hans' (hin (by norm_num : 2 < 3)) hβ
  obtain ⟨rfl, rfl⟩ := h rfl
  obtain ⟨-, -, hA, hB⟩ := hmem hz
  obtain ⟨X, hX, hXm⟩ := hT A (hfull hA fun _ _ h ↦ hno hz h h
    (.inr (.inr (.inr (.inr (.inl ⟨rfl, rfl, rfl⟩)))))) B (mR.mp hB).1 (mR.mp hB).2
      fun E hE hBE ↦ hfull (hCR hE) fun _ _ h ↦ hno hz h h
        (.inr (.inr (.inr (.inr (.inr (.inl ⟨rfl, rfl, hβC E hE, hBE⟩))))))
  obtain ⟨-, ξ, -, B', -, h⟩ := ZFSet.mem_sep.mp hX
  exact hno hz h h (.inr (.inr (.inr (.inr (.inr (.inr ⟨rfl, rfl, hXm⟩))))))

/-- **The collapse of the power set of `ω₁`.** If `𝔠 = ℵ₂` and every free filter and every dense
family are tested by `ℵ₁` sets, then this holds after the collapse of a set to `ω₂`. -/
theorem SmallTestsIn.collapse {M : CTM.{u}} (h : SmallTestsIn M.carrier)
    (hc : ContinuumEqAleph2In M.carrier) {Y : ZFSet.{u}} (hY : Y ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (collapseAleph2Poset M.carrier Y hY) G) :
    SmallTestsIn (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  have hs : NoNewAleph1Sequences M.carrier N := collapseAleph2_noNewAleph1Sequences M hY hG
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  let R := powersetIn M.carrier ZFSet.omega
  have hR : R ∈ M.carrier := powersetIn_mem hω
  have mR {x : ZFSet.{u}} : x ∈ R ↔ x ∈ M.carrier ∧ x ⊆ ZFSet.omega := mem_powersetIn hω
  have hRN : powersetIn N ZFSet.omega = R := hs.powersetIn_omega_eq
  have hωR : ZFSet.omega ∈ R := mR.mpr ⟨hω, fun _ h ↦ h⟩
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hR h2 hωR hc.2
  have hfe := isFunction_of_isFunc hef
  have hde := dom_eq_of_isFunc hef
  have h4 : zfNat.{u} 4 ∈ M.carrier := trans hω (zfNat_mem_omega 4)
  have h3 : zfNat.{u} 3 ∈ M.carrier := trans hω (zfNat_mem_omega 3)
  have z0 : zfNat.{u} 0 ∈ M.carrier := trans hω (zfNat_mem_omega 0)
  have z1 : zfNat.{u} 1 ∈ M.carrier := trans hω (zfNat_mem_omega 1)
  have z2 : zfNat.{u} 2 ∈ M.carrier := trans hω (zfNat_mem_omega 2)
  have hin {i n : ℕ} (h : i < n) : zfNat.{u} i ∈ zfNat.{u} n :=
    RandomGuess.mem_zfNat.mpr ⟨_, h, rfl⟩
  let Z := ZFSet.prod (ZFSet.prod (zfNat 4) (aleph2In M.carrier)) (ZFSet.prod R R)
  have hZ : Z ∈ M.carrier := prod_mem (prod_mem h4 h2) (prod_mem hR hR)
  intro F hF K hK hFF hKR hKd
  by_contra hcon
  have hKR : K ⊆ R := hRN ▸ hKR
  have hFR : F ⊆ R := fun E hE ↦ hRN ▸ (mem_powersetIn omega_mem).mpr ⟨trans hF hE, hFF.sub hE⟩
  have hMN : M.carrier ⊆ N := hs.subset
  -- The record of the filter, of the family and of the pairs which are not tested.
  let W (j ξ A B : ZFSet.{u}) : Prop := (j = zfNat 0 ∧ A ∈ F) ∨ (j = zfNat 1 ∧ A ∉ F) ∨
    (j = zfNat 2 ∧ A ∈ K) ∨ (j = zfNat 3 ∧ A ∈ F ∧ (∀ E ∈ R, Early e ξ E → B ⊆ E → E ∈ F) ∧
      ¬ ∃ T ∈ K, MeetsBoth T A B)
  let H := ZFSet.sep (fun z ↦ ∃ j ∈ zfNat.{u} 4, ∃ ξ ∈ aleph2In M.carrier, ∃ A ∈ R, ∃ B ∈ R,
    z = entry j ξ A B ∧ W j ξ A B) Z
  have hH : H ∈ N := by
    have hZ := hMN hZ
    have h2 := hMN h2
    have hR := hMN hR
    have he := hMN he
    have h4 := hMN h4
    have h3 := hMN h3
    have z0 := hMN z0
    have z1 := hMN z1
    have z2 := hMN z2
    have z3 : zfNat.{u} 3 ∈ N := h3
    refine sep_mem_of_definable ?_ hZ
    unfold W entry Early MeetsBoth
    zfdef
  have mH {j ξ A B : ZFSet.{u}} : entry j ξ A B ∈ H ↔ (j ∈ zfNat.{u} 4 ∧
      ξ ∈ aleph2In M.carrier ∧ A ∈ R ∧ B ∈ R) ∧ W j ξ A B := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, j', a1, ξ', a2, A', a3, B', a4, he, hW⟩
      obtain ⟨rfl, rfl, rfl, rfl⟩ := entry_inj he
      exact ⟨⟨a1, a2, a3, a4⟩, hW⟩
    · rintro ⟨⟨a1, a2, a3, a4⟩, hW⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨a1, a2⟩,
        ZFSet.pair_mem_prod.mpr ⟨a3, a4⟩⟩, j, a1, ξ, a2, A, a3, B, a4, rfl, hW⟩
  have hz {i j : ℕ} : zfNat.{u} i = zfNat j ↔ i = j := zfNat_injective.eq_iff
  have hnc (L : ZFSet.{u}) (hL : L ⊆ H) : ¬ Conflict (aleph2In M.carrier) R e L := by
    rintro ⟨j, -, ξ, -, A, hA, B, hB, hx, j', -, ξ', -, A', hA', B', -, hx', j'', -, ξ'', -, A'', -,
      B'', -, hx'', hcl⟩
    have hx := (mH.mp (hL hx)).2
    have hx' := (mH.mp (hL hx')).2
    have hx'' := (mH.mp (hL hx'')).2
    rcases hcl with ⟨rfl, rfl⟩ | ⟨rfl, hi⟩ | ⟨rfl, rfl, rfl, hn, hn'⟩ | ⟨rfl, rfl, m, hm, hn⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, hE, hBA⟩ | ⟨rfl, rfl, hm⟩
    · simp only [W, hz, OfNat.one_ne_ofNat, one_ne_zero, false_and, true_and, false_or,
        or_false] at hx
      exact hx hFF.1
    · simp only [W, hz, OfNat.zero_ne_ofNat, zero_ne_one, false_and, true_and,
        or_false] at hx
      exact hi (hFF.2.1 A hx)
    · simp only [W, hz, OfNat.zero_ne_ofNat, zero_ne_one, false_and, true_and,
        or_false] at hx hx'
      simp only [W, hz, OfNat.one_ne_ofNat, one_ne_zero, false_and, true_and, false_or,
        or_false] at hx''
      refine hx'' ?_
      convert hFF.inter hF hx hx' using 1
      ext n
      rw [ZFSet.mem_inter]
      exact ⟨hn n, fun h ↦ hn' n h.1 h.2⟩
    · simp only [W, hz, OfNat.zero_ne_ofNat, zero_ne_one, false_and, true_and,
        or_false] at hx
      simp only [W, hz, OfNat.one_ne_ofNat, one_ne_zero, false_and, true_and, false_or,
        or_false] at hx'
      exact hx' (hFF.2.2.2 A' (hMN (mR.mp hA').1) (mR.mp hA').2 A hx m hm hn)
    all_goals simp only [W, hz, OfNat.ofNat_ne_zero, OfNat.ofNat_ne_one, OfNat.one_ne_ofNat,
      one_ne_zero, Nat.reduceEqDiff, false_and, true_and, false_or, or_false] at hx hx'
    · exact hx' hx.1
    · exact hx' (hx.2.1 A' hA' hE hBA)
    · exact hx.2.2 ⟨A', hx', hm⟩
  have hans : ∀ k ∈ zfNat.{u} 3, ∀ ξ ∈ aleph2In M.carrier, ∃ z ∈ H, Answers R e k ξ z := by
    intro k hk ξ hξ
    have hξe := graph hef hξ
    have hx := apply_mem_codomain hef hξ
    set x := apply e ξ with hxe
    have hin4 {i : ℕ} (h : i < 4) : zfNat.{u} i ∈ zfNat.{u} 4 := hin h
    obtain ⟨i, hi, rfl⟩ := RandomGuess.mem_zfNat.mp hk
    interval_cases i
    · by_cases hxF : x ∈ F
      · refine ⟨entry (zfNat 0) ξ x ZFSet.omega, mH.mpr ⟨⟨hin4 (by norm_num), hξ, hx, hωR⟩,
          .inl ⟨rfl, hxF⟩⟩, fun j _ ξ' _ A _ B _ he ↦ ?_⟩
        obtain ⟨rfl, rfl, rfl, rfl⟩ := entry_inj he
        exact ⟨fun _ ↦ ⟨hξe, .inl rfl⟩, fun h ↦ by simp [hz] at h, fun h ↦ by simp [hz] at h⟩
      · refine ⟨entry (zfNat 1) ξ x ZFSet.omega, mH.mpr ⟨⟨hin4 (by norm_num), hξ, hx, hωR⟩,
          .inr (.inl ⟨rfl, hxF⟩)⟩, fun j _ ξ' _ A _ B _ he ↦ ?_⟩
        obtain ⟨rfl, rfl, rfl, rfl⟩ := entry_inj he
        exact ⟨fun _ ↦ ⟨hξe, .inr rfl⟩, fun h ↦ by simp [hz] at h, fun h ↦ by simp [hz] at h⟩
    · by_cases hxi : IsInfiniteSubOmega x
      · obtain ⟨T, hT, hTx, hTi⟩ := hKd x (hMN (mR.mp hx).1) hxi
        refine ⟨entry (zfNat 2) ξ T ZFSet.omega, mH.mpr ⟨⟨hin4 (by norm_num), hξ, hKR hT, hωR⟩,
          .inr (.inr (.inl ⟨rfl, hT⟩))⟩, fun j _ ξ' _ A _ B _ he ↦ ?_⟩
        obtain ⟨rfl, rfl, rfl, rfl⟩ := entry_inj he
        refine ⟨fun h ↦ by simp [hz] at h, fun _ y _ hy _ ↦ ?_, fun h ↦ by simp [hz] at h⟩
        obtain rfl := hfe.2 ξ x y hξe hy
        exact ⟨rfl, hTx, hTi⟩
      · refine ⟨entry (zfNat 0) ξ ZFSet.omega ZFSet.omega, mH.mpr ⟨⟨hin4 (by norm_num), hξ, hωR,
          hωR⟩, .inl ⟨rfl, hFF.1⟩⟩, fun j _ ξ' _ A _ B _ he ↦ ?_⟩
        refine ⟨fun h ↦ by simp [hz] at h, fun _ y _ hy hyi ↦ ?_, fun h ↦ by simp [hz] at h⟩
        obtain rfl := hfe.2 ξ x y hξe hy
        exact (hxi hyi).elim
    · let C := ZFSet.sep (fun E ↦ Early e ξ E) R
      have hξM := trans h2 hξ
      have hC : C ∈ M.carrier := sep_mem_of_definable (by unfold Early; zfdef) hR
      have hC1 : HasInjectionIn M.carrier C (aleph1In M.carrier) := by
        obtain ⟨f, hf, hff, hfe'⟩ := exists_selector_of_definable
          (P := fun E η ↦ ZFSet.pair η E ∈ e) hC hξM (by zfdef) fun E hE ↦
            (ZFSet.mem_sep.mp hE).2
        refine hasInjectionIn_trans hC hξM h1 ⟨f, hf, hff, fun x hx y hy η _ hxη hyη ↦ ?_⟩
          (hasInjectionIn_of_mem_cardSuccIn h1 hξ)
        have hx := hfe' x hx
        have hy := hfe' y hy
        rw [apply_eq_of_mem (isFunction_of_isFunc hff) hxη] at hx
        rw [apply_eq_of_mem (isFunction_of_isFunc hff) hyη] at hy
        exact hfe.2 η x y hx hy
      have hnt : ¬ TestsIn N F K C := fun hT ↦ hcon ⟨C, hMN hC, hRN ▸ ZFSet.sep_subset,
        hs.aleph1In_eq ▸ hs.up hC1, hT⟩
      unfold TestsIn at hnt
      push Not at hnt
      obtain ⟨A, hA, B, hB, hBω, hBC, hT⟩ := hnt
      have hBR : B ∈ R := hRN ▸ (mem_powersetIn omega_mem).mpr ⟨hB, hBω⟩
      refine ⟨entry (zfNat 3) ξ A B, mH.mpr ⟨⟨hin4 (by norm_num), hξ, hFR hA, hBR⟩,
        .inr (.inr (.inr ⟨rfl, hA, fun E hE hEe ↦ hBC E (ZFSet.mem_sep.mpr ⟨hE, hEe⟩),
          fun ⟨T, hT', h⟩ ↦ hT T hT' h⟩))⟩, fun j _ ξ' _ A _ B _ he ↦ ?_⟩
      obtain ⟨rfl, rfl, rfl, rfl⟩ := entry_inj he
      exact ⟨fun h ↦ by simp [hz] at h, fun h ↦ by simp [hz] at h, fun _ ↦ ⟨rfl, rfl⟩⟩
  -- Reflection gives a record without contradictions in the ground model.
  let I := ZFSet.prod (zfNat.{u} 3) (aleph2In M.carrier)
  have hI : I ∈ M.carrier := prod_mem h3 h2
  have hI2 : HasInjectionIn M.carrier I (aleph2In M.carrier) := by
    refine hasInjectionIn_trans hI (prod_mem h2 h2) h2 (hasInjectionIn_of_subset hI fun x hx ↦ ?_)
      (hasInjectionIn_card_prod_self h2 isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨omega_subset_alephNatIn 2
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 3) ha), hb⟩
  have key : ∀ i ∈ I, ∃ z ∈ H, ∀ k ∈ zfNat.{u} 3, ∀ ξ ∈ aleph2In M.carrier,
      i = ZFSet.pair k ξ → Answers R e k ξ z := by
    intro i hi
    obtain ⟨k, hk, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp hi
    obtain ⟨z, hz, h⟩ := hans k hk ξ hξ
    refine ⟨z, hz, fun k' _ ξ' _ he ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hde' : dom e ∈ M.carrier := hde ▸ h2
  obtain ⟨L, -, hLH, -, hL⟩ := collapseAleph2_reflection M hY hG hI hZ hI2
    (Φ := fun i z ↦ ∀ k ∈ zfNat.{u} 3, ∀ ξ ∈ aleph2In M.carrier,
      i = ZFSet.pair k ξ → Answers R e k ξ z) (Ψ := Conflict (aleph2In M.carrier) R e)
    (by unfold Answers IsInfiniteSubOmega entry; zfdef)
    (by unfold Conflict Clash Early MeetsBoth IsInfiniteSubOmega entry; zfdef) hH
    ZFSet.sep_subset key fun L hL hLZ hLa ↦ by
      by_contra hn
      refine not_smallTests he hef hes hL hLZ (fun k hk ξ hξ ↦ ?_) (fun hcf ↦ hn ?_) h
      · obtain ⟨z, hz, h⟩ := hLa _ (ZFSet.pair_mem_prod.mpr ⟨hk, hξ⟩)
        exact ⟨z, hz, h k hk ξ hξ rfl⟩
      · obtain ⟨j, a1, ξ, a2, A, a3, B, a4, hx, j', b1, ξ', b2, A', b3, B', b4, hx',
          j'', c1, ξ'', c2, A'', c3, B'', c4, hx'', hcl⟩ := hcf
        have m1 := trans hL hx
        have m2 := trans hL hx'
        have m3 := trans hL hx''
        have m4 := singleton_mem (M := M.carrier) m3
        have m5 := insert_mem m2 m4
        have m6 := insert_mem m1 m5
        refine ⟨insert _ (insert _ {_}), m6, fun z hz ↦ ?_, ?_,
          j, a1, ξ, a2, A, a3, B, a4, ZFSet.mem_insert _ _, j', b1, ξ', b2, A', b3, B', b4,
          ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _), j'', c1, ξ'', c2, A'', c3, B'', c4,
          ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)),
          hcl⟩
        · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
          · exact hx
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
          · exact hx'
          · exact ZFSet.mem_singleton.mp hz ▸ hx''
        · exact hasInjectionIn_trans m6 hω h1 (isCountableIn_insert m1 m5
            (isCountableIn_insert m2 m4 (isCountableIn_singleton m3)))
            (hasInjectionIn_of_subset hω omega_subset_aleph1In)
  exact hnc L hLH hL

end Collapse

/-- The last step keeps small testing families. -/
theorem _root_.TopologyByExample.Forcing.LastStep.smallTestsIn {W N : CTM.{u}} (h : LastStep W N)
    (hc : ContinuumEqAleph2In W.carrier) (hW : SmallTestsIn W.carrier) :
    SmallTestsIn N.carrier := by
  cases h with
  | refl => exact hW
  | souslinTree hS hT hG =>
    exact hW.extend (souslinTree_small hS hT) (fun H hH ↦
      souslinTree_powersetIn_omega_eq W hS hT hH) hG (souslinTree_aleph1In_eq W hS hT hG)
  | collapse hG => exact hW.collapse hc _ hG

/-- The last step keeps the splitting columns condition if `2 ^ ℵ₁ = 𝔠` in the last model. -/
theorem _root_.TopologyByExample.Forcing.LastStep.splittingColumnsIn {W N : CTM.{u}}
    (h : LastStep W N) (hc : ContinuumEqAleph2In W.carrier) (hW : SmallTestsIn W.carrier)
    (hp : PowerAleph1EqContinuumIn N.carrier) : SplittingColumnsIn N.carrier :=
  (splittingColumnsIn_iff (h.continuumEqAleph2In hc)).mpr ⟨hp, h.smallTestsIn hc hW⟩

end TopologyByExample.Forcing.SplittingColumns
