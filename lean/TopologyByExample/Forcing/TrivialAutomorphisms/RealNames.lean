/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OCAZFC.Reflect
public import TopologyByExample.Forcing.IndependentSplitting.Quotient
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer030
import TopologyByExample.Forcing.Miller.ReflectBound
import all TopologyByExample.Forcing.Examples.OCAModel
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Numbering the reals of an iteration by names

Over a model `M` of GCH there are `ω₂` nice names for subsets of `ω` in finite support iterations of
length `ω₂`. We fix an enumeration `E` of these names. Every sequence of length `ω₂` of subsets
of `ω` in the extension is then given by a function from `ω₂` to `ω₂` in `M`: the sequence has one
nice name, which is cut into names for its entries.

At the stages `α < ω₂` of uncountable cofinality which are closed under a suitable test, the names
with numbers below `α` are exactly those which are needed for the subsets of `ω` at the stage `α`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.Book Forcing.MillerReflect Forcing.OCAZFC
  Forcing.PartitionForcing IndependentSplitting

section Tests

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A closure test on `ω₂`: a definable relation which is monotone in the second place and has
large witnesses. -/
structure ClosureTest (M : Set ZFSet.{u}) [TransitiveModel M]
    (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The test is definable. -/
  definable : Definable2 M P
  /-- Each ordinal is tested positively by a larger one. -/
  cofinal : ∀ x ∈ aleph2In M, ∃ y ∈ aleph2In M, x ∈ y ∧ P x y
  /-- Larger ordinals test positively. -/
  mono : ∀ x ∈ aleph2In M, ∀ y ∈ aleph2In M, ∀ z ∈ aleph2In M, y ∈ z → P x y → P x z

/-- The ordinal `α` is a limit of ordinals which `α` tests positively. -/
@[expose] def ClosedFor (P : ZFSet.{u} → ZFSet.{u} → Prop) (α : ZFSet.{u}) : Prop :=
  ∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ P γ α

theorem ClosedFor.mono {α : ZFSet.{u}} (h : ClosedFor P α) (hPQ : ∀ γ ∈ α, P γ α → Q γ α) :
    ClosedFor Q α := fun β hβ ↦ let ⟨γ, h1, h2, h3⟩ := h β hβ; ⟨γ, h1, h2, hPQ γ h1 h3⟩

theorem ClosureTest.and (hP : ClosureTest M P) (hQ : ClosureTest M Q) :
    ClosureTest M (fun x y ↦ P x y ∧ Q x y) where
  definable := by
    have h1 := hP.definable
    have h2 := hQ.definable
    zfdef [h1, h2]
  cofinal x hx := by
    obtain ⟨y, hy, hxy, h1⟩ := hP.cofinal x hx
    obtain ⟨z, hz, hxz, h2⟩ := hQ.cofinal x hx
    rcases (isOrdinal_aleph2In.mem hy).mem_trichotomous (isOrdinal_aleph2In.mem hz) with h | h | h
    · exact ⟨z, hz, hxz, hP.mono x hx y hy z hz h h1, h2⟩
    · exact ⟨z, hz, hxz, h ▸ h1, h2⟩
    · exact ⟨y, hy, hxy, h1, hQ.mono x hx z hz y hy h h2⟩
  mono x hx y hy z hz h h1 := ⟨hP.mono x hx y hy z hz h h1.1, hQ.mono x hx y hy z hz h h1.2⟩

/-- A relation which has bounded witnesses for each ordinal gives a closure test. -/
theorem ClosureTest.of_bound {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (h : ∀ i ∈ aleph2In M, ∃ j ∈ aleph2In M, R i j) :
    ClosureTest M (fun x y ↦ ∀ i ∈ x, ∃ j ∈ y, R i j) where
  definable := by zfdef [hR]
  cofinal x hx := by
    have h2 := aleph2In_mem (M := M)
    obtain ⟨β, hβ, hb⟩ := regular_bound h2 aleph2_regular aleph1In_mem_aleph2In (trans h2 hx)
      (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hx) hR
      fun i hi ↦ h i (isOrdinal_aleph2In.isTransitive _ hx hi)
    have hu := union_mem_of_isOrdinal isOrdinal_aleph2In hβ hx
    exact ⟨_, isLimitOrdinal_aleph2In.2.2 _ hu, ord_mem_zfSucc_of_subset
      (isOrdinal_aleph2In.mem hx) (isOrdinal_aleph2In.mem hu)
        fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun i hi ↦ let ⟨j, hj, h⟩ := hb i hi
          ⟨j, ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inl hj)), h⟩⟩
  mono x _ y _ z hz hyz h i hi :=
    let ⟨j, hj, h⟩ := h i hi; ⟨j, (isOrdinal_aleph2In.mem hz).isTransitive _ hyz hj, h⟩

/-- There are arbitrarily large closed stages of uncountable cofinality. -/
theorem ClosureTest.exists_closed (hP : ClosureTest M P) {β : ZFSet.{u}} (hβ : β ∈ aleph2In M) :
    ∃ α ∈ aleph2In M, β ∈ α ∧ CountablyBounded M α ∧ ClosedFor P α := by
  have hβM := trans aleph2In_mem hβ
  have hT : ClosureTest M (fun _ y ↦ β ∈ y) := by
    refine ⟨by zfdef, fun x hx ↦ ?_, fun x _ y _ z hz hyz h ↦
      (isOrdinal_aleph2In.mem hz).isTransitive _ hyz h⟩
    have hu := union_mem_of_isOrdinal isOrdinal_aleph2In hβ hx
    exact ⟨_, isLimitOrdinal_aleph2In.2.2 _ hu, ord_mem_zfSucc_of_subset
      (isOrdinal_aleph2In.mem hx) (isOrdinal_aleph2In.mem hu)
        fun _ h ↦ ZFSet.mem_union.mpr (.inr h), ord_mem_zfSucc_of_subset
      (isOrdinal_aleph2In.mem hβ) (isOrdinal_aleph2In.mem hu)
        fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩
  have hPT := hP.and hT
  obtain ⟨α, hα, hb, hc⟩ := exists_closure aleph2In_mem aleph2_regular aleph1In_mem_aleph2In
    hPT.definable hPT.cofinal hPT.mono
  obtain ⟨γ, hγ⟩ := countablyBounded_nonempty hb
  obtain ⟨-, -, -, -, h⟩ := hc γ hγ
  exact ⟨α, hα, h, hb, fun β hβ ↦
    let ⟨γ, h1, h2, h3, _⟩ := hc β hβ; ⟨γ, h1, h2, h3⟩⟩

/-- Being a limit of closed stages of uncountable cofinality is a closure test. -/
theorem ClosureTest.limit (hP : ClosureTest M P) : ClosureTest M (fun x y ↦
    ∃ α ∈ y, x ∈ α ∧ CountablyBounded M α ∧ ClosedFor P α) where
  definable := by
    have h1 := hP.definable
    have h2 := definable1_countablyBounded (M := M)
    unfold ClosedFor
    zfdef [h1, h2]
  cofinal x hx := by
    obtain ⟨α, hα, h1, h2⟩ := hP.exists_closed hx
    have hs := isLimitOrdinal_aleph2In.2.2 _ hα
    exact ⟨_, hs, ZFSet.mem_insert_of_mem _ h1, α, ZFSet.mem_insert _ _, h1, h2⟩
  mono x _ y _ z hz hyz := fun ⟨α, hα, h⟩ ↦
    ⟨α, (isOrdinal_aleph2In.mem hz).isTransitive _ hyz hα, h⟩

end Tests

section Names

variable {M : Set ZFSet.{u}} [TransitiveModel M] {E s i n : ZFSet.{u}}

/-- An enumeration in type `ω₂` of the nice names for subsets of `ω`. The names are those for
subsets of the countable set `codeIndex`, which contains the pairs `(n, ∅)`. -/
structure RealNames (M : Set ZFSet.{u}) [TransitiveModel M] (E : ZFSet.{u}) : Prop where
  /-- The enumeration belongs to the model. -/
  mem : E ∈ M
  /-- The enumeration is a function on `ω₂`. -/
  func : ZFSet.IsFunc (aleph2In M) (ocaNamesT M) E
  /-- All names are listed. -/
  surj : ∀ r ∈ ocaNamesT M, ∃ i ∈ aleph2In M, apply E i = r

/-- The subset of `ω` given by the name with number `i` and the generic set `s`. -/
@[expose] noncomputable def realAt (E s i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n ↦ ∃ t ∈ apply (apply E i) (ZFSet.pair n ∅), t ∈ s) ZFSet.omega

theorem realAt_subset : realAt E s i ⊆ ZFSet.omega := ZFSet.sep_subset

theorem pair_empty_mem_codeIndex (hn : n ∈ ZFSet.omega) : ZFSet.pair n ∅ ∈ codeIndex.{u} :=
  ZFSet.pair_mem_prod.mpr ⟨hn, mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩

private theorem names_inj (hGCH : GCHIn M) : HasInjectionIn M (ocaNamesT M) (aleph2In M) := by
  have h2 := aleph2In_mem (M := M)
  have hc := codeIndex_mem (M := M)
  have hD := fsDomain_mem h2
  have hK := cntSubsetsIn_mem hD
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hKi : HasInjectionIn M (cntSubsetsIn M (fsDomain M (aleph2In M))) (aleph2In M) :=
    hasInjectionIn_cntSubsets_aleph2_of_gch hGCH hD (empty_mem_fsDomain h2)
      hasInjectionIn_fsDomain_aleph2
  have hPi : HasInjectionIn M (ZFSet.prod codeIndex (cntSubsetsIn M (fsDomain M (aleph2In M))))
      (aleph2In M) :=
    hasInjectionIn_trans (prod_mem hc hK) (prod_mem h2 h2) h2
      (hasInjectionIn_prod_map hc hK h2 h2 (hasInjectionIn_trans hc hW h2
        isCountableIn_codeIndex (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 2))) hKi)
      (hasInjectionIn_card_prod_self h2 isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  have h0 : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M (aleph2In M)) :=
    (mem_cntSubsetsIn hD).mpr ⟨empty_mem M, ZFSet.empty_subset _,
      hasInjectionIn_of_subset (empty_mem M) (ZFSet.empty_subset _)⟩
  refine hasInjectionIn_trans ocaNamesT_mem (cntSubsetsIn_mem (prod_mem hc hK)) h2
    (hasInjectionIn_of_subset ocaNamesT_mem fun r hr ↦ ?_)
    (hasInjectionIn_cntSubsets_aleph2_of_gch hGCH (prod_mem hc hK)
      (ZFSet.pair_mem_prod.mpr ⟨pair_empty_mem_codeIndex ZFSet.omega_zero, h0⟩) hPi)
  obtain ⟨hrM, hrf⟩ := (mem_ocaNames hc).mp hr
  exact (mem_cntSubsetsIn (prod_mem hc hK)).mpr ⟨hrM, hrf.1, isCountableIn_ocaNamesT hr⟩

/-- Under GCH the names can be enumerated in type `ω₂`. -/
theorem exists_realNames (hGCH : GCHIn M) : ∃ E, RealNames M E := by
  have h2 := aleph2In_mem (M := M)
  have hc := codeIndex_mem (M := M)
  have h0 : ZFSet.prod codeIndex {∅} ∈ ocaNamesT M := by
    refine (mem_ocaNames hc).mpr ⟨prod_mem hc (singleton_mem (empty_mem M)), fun p hp ↦ ?_,
      fun k hk ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hk, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨k, hk, v, hv, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain rfl := ZFSet.mem_singleton.mp hv
    exact ZFSet.pair_mem_prod.mpr ⟨hk, (mem_cntSubsetsIn (fsDomain_mem h2)).mpr ⟨empty_mem M,
      ZFSet.empty_subset _, hasInjectionIn_of_subset (empty_mem M) (ZFSet.empty_subset _)⟩⟩
  obtain ⟨E, hE, hEf, hEs⟩ := hasSurjectionIn_of_hasInjectionIn ocaNamesT_mem h2 h0 (names_inj hGCH)
  exact ⟨E, hE, hEf, fun r hr ↦ let ⟨i, hi, h⟩ := hEs r hr
    ⟨i, hi, apply_eq_of_mem (isFunction_of_isFunc hEf) h⟩⟩

variable (hE : RealNames M E)

include hE

theorem RealNames.name_mem (hi : i ∈ aleph2In M) : apply E i ∈ ocaNamesT M :=
  apply_mem_codomain hE.func hi

/-- Membership in the subset with number `i`, in terms of bounded quantifiers. -/
theorem RealNames.mem_realAt (hi : i ∈ aleph2In M) : n ∈ realAt E s i ↔ n ∈ ZFSet.omega ∧
    ∃ r ∈ ocaNamesT M, ZFSet.pair i r ∈ E ∧ ∃ v ∈ cntSubsetsIn M (fsDomain M (aleph2In M)),
      ZFSet.pair (ZFSet.pair n ∅) v ∈ r ∧ ∃ t ∈ v, t ∈ s := by
  have hr := hE.name_mem hi
  have hrf := ((mem_ocaNames codeIndex_mem).mp hr).2
  rw [realAt, ZFSet.mem_sep]
  refine and_congr_right fun hn ↦ ?_
  have hx := pair_empty_mem_codeIndex hn
  constructor
  · rintro ⟨t, ht, hs⟩
    exact ⟨_, hr, (pair_mem_iff_apply hE.func hi).mpr rfl, _, apply_mem_codomain hrf hx,
      (pair_mem_iff_apply hrf hx).mpr rfl, t, ht, hs⟩
  · rintro ⟨r, -, h1, v, -, h2, t, ht, hs⟩
    obtain rfl := (pair_mem_iff_apply hE.func hi).mp h1
    obtain rfl := (pair_mem_iff_apply hrf hx).mp h2
    exact ⟨t, ht, hs⟩

/-- Membership in the subset with a given number is definable in all models which contain the
generic set. -/
theorem RealNames.definable {N : Set ZFSet.{u}} [TransitiveModel N] (hN : M ⊆ N) (hs : s ∈ N) :
    Definable2 N (fun i n ↦ i ∈ aleph2In M ∧ n ∈ realAt E s i) := by
  have h1 := hN (ocaNamesT_mem (M := M))
  have h2 := hN (cntSubsetsIn_mem (fsDomain_mem (aleph2In_mem (M := M))))
  have h3 := hN (aleph2In_mem (M := M))
  have h4 := hN hE.mem
  have h0 := empty_mem N
  have h : Definable2 N (fun i n ↦ i ∈ aleph2In M ∧ n ∈ (ZFSet.omega : ZFSet.{u}) ∧
      ∃ r ∈ ocaNamesT M, ZFSet.pair i r ∈ E ∧ ∃ v ∈ cntSubsetsIn M (fsDomain M (aleph2In M)),
        ZFSet.pair (ZFSet.pair n ∅) v ∈ r ∧ ∃ t ∈ v, t ∈ s) := by
    zfdef
  exact h.of_iff fun _ _ ↦ and_congr_right fun hi ↦ (hE.mem_realAt hi).symm

theorem RealNames.realAt_mem {N : Set ZFSet.{u}} [TransitiveModel N] (hN : M ⊆ N) (hs : s ∈ N)
    (hi : i ∈ aleph2In M) : realAt E s i ∈ N := by
  have hiN := trans (hN aleph2In_mem) hi
  have h := hE.definable hN hs
  have h' : Definable1 N (fun n ↦ i ∈ aleph2In M ∧ n ∈ realAt E s i) := by zfdef [h]
  have := sep_mem_of_definable h' (omega_mem (M := N))
  convert this using 1
  ext n
  rw [ZFSet.mem_sep]
  exact ⟨fun h ↦ ⟨realAt_subset h, hi, h⟩, fun h ↦ h.2.2⟩

/-- The closure test for names: `y` bounds the numbers of the names with support in `x`, and the
supports of the names with numbers in `x`. -/
@[expose] def RealClosed (M : Set ZFSet.{u}) [TransitiveModel M] (E x y : ZFSet.{u}) : Prop :=
  (∀ r ∈ ocaNamesT M, SuppIn M r x → ∃ i ∈ y, ZFSet.pair i r ∈ E) ∧
    ∀ i ∈ x, ∀ r ∈ ocaNamesT M, ZFSet.pair i r ∈ E → SuppIn M r y

theorem RealNames.closureTest (hCH : CHIn M) : ClosureTest M (RealClosed M E) where
  definable := by
    have h1 := hE.mem
    have h2 := ocaNamesT_mem (M := M)
    unfold RealClosed SuppIn
    zfdef
  cofinal x hx := by
    have h1 := aleph1In_mem (M := M)
    have h2 := aleph2In_mem (M := M)
    have h2o := isOrdinal_aleph2In (M := M)
    have hEM := hE.mem
    have hT := ocaNamesT_mem (M := M)
    have hW : ZFSet.omega.{u} ∈ M := omega_mem
    obtain ⟨hAM, hAi⟩ := namesBelow_small hCH hx
    obtain ⟨β₁, hβ₁, hb₁⟩ := regular_bound h2 aleph2_regular aleph1In_mem_aleph2In hAM hAi
      (P := fun r i ↦ ZFSet.pair i r ∈ E) (by zfdef) fun r hr ↦ by
        obtain ⟨i, hi, h⟩ := hE.surj r (ZFSet.mem_sep.mp hr).1
        exact ⟨i, hi, (pair_mem_iff_apply hE.func hi).mpr h.symm⟩
    obtain ⟨β₂, hβ₂, hb₂⟩ := regular_bound h2 aleph2_regular aleph1In_mem_aleph2In
      (trans h2 hx) (hasInjectionIn_of_mem_cardSuccIn h1 hx)
      (P := fun i y ↦ ∀ r ∈ ocaNamesT M, ZFSet.pair i r ∈ E → SuppIn M r y)
      (by unfold SuppIn; zfdef) fun i hi ↦ by
        have hi := h2o.isTransitive _ hx hi
        obtain ⟨β, hβ, h⟩ := exists_suppIn codeIndex_mem (hasInjectionIn_trans codeIndex_mem hW h1
          isCountableIn_codeIndex (hasInjectionIn_of_subset hW omega_subset_aleph1In))
          (hE.name_mem hi)
        exact ⟨β, hβ, fun r _ hr ↦ (pair_mem_iff_apply hE.func hi).mp hr ▸ h⟩
    have hu := union_mem_of_isOrdinal h2o hβ₁ (union_mem_of_isOrdinal h2o hβ₂ hx)
    have hle (z) (h : z ∈ β₁ ∪ (β₂ ∪ x)) := ZFSet.mem_insert_of_mem (β₁ ∪ (β₂ ∪ x)) h
    simp only [ZFSet.mem_union] at hle
    refine ⟨_, isLimitOrdinal_aleph2In.2.2 _ hu, ord_mem_zfSucc_of_subset (h2o.mem hx) (h2o.mem hu)
      fun _ h ↦ by simp only [ZFSet.mem_union]; tauto, fun r hr hs ↦ ?_, fun i hi r hr hir ↦ ?_⟩
    · obtain ⟨i, hi, h⟩ := hb₁ r (ZFSet.mem_sep.mpr ⟨hr, hs⟩)
      exact ⟨i, hle i (.inl hi), h⟩
    · obtain ⟨y, hy, h⟩ := hb₂ i hi
      exact (h r hr hir).mono fun z hz ↦ hle z (.inr (.inl ((h2o.mem hβ₂).isTransitive _ hy hz)))
  mono x _ y _ z hz hyz h := by
    have hs : y ⊆ z := (isOrdinal_aleph2In.mem hz).isTransitive _ hyz
    exact ⟨fun r hr hrs ↦ let ⟨i, hi, h⟩ := h.1 r hr hrs; ⟨i, hs hi, h⟩,
      fun i hi r hr hir ↦ (h.2 i hi r hr hir).mono hs⟩

end Names

section Extension

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {E α X i : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G) (hE : RealNames M.carrier E)

include hE

/-- **Coding of sequences.** Each sequence of length `ω₂` of subsets of `ω` in the extension is
given by a function in the ground model from `ω₂` to the numbers of names. -/
theorem RealNames.exists_code {h : ZFSet.{u}} (hh : h ∈ St hG B.index_top)
    (hf : ZFSet.IsFunc (aleph2In M.carrier) (powersetIn (St hG B.index_top) ZFSet.omega) h) :
    ∃ f ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (aleph2In M.carrier) f ∧
      ∀ i ∈ aleph2In M.carrier,
        realAt E (gs (G := G) B.index_top) (apply f i) = apply h i := by
  classical
  have h2 := aleph2In_mem (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hD := prod_mem h2 hW
  have hN := ground_subset hG B.index_top
  have hc := codeIndex_mem (M := M.carrier)
  have hK := cntSubsetsIn_mem (fsDomain_mem h2)
  have hT := ocaNamesT_mem (M := M.carrier)
  have h0 := empty_mem M.carrier
  have hEM := hE.mem
  have hYm : ZFSet.sep (fun p ↦ ∃ i ∈ aleph2In M.carrier, ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
      p = ZFSet.pair i n ∧ ∃ X ∈ powersetIn (St hG B.index_top) ZFSet.omega,
        ZFSet.pair i X ∈ h ∧ n ∈ X) (ZFSet.prod (aleph2In M.carrier) ZFSet.omega) ∈
      St hG B.index_top := by
    have h1 := hN h2
    have h3 := powersetIn_mem (omega_mem (M := St hG B.index_top))
    exact sep_mem_of_definable (by zfdef) (hN hD)
  obtain ⟨τ, hτ, -, hτv⟩ := exists_ocaNames_stage B.index_top (fun _ h ↦ h) (res_gen hG B.index_top)
    hD hYm ZFSet.sep_subset
  obtain ⟨hτM, hτf⟩ := (mem_ocaNames hD).mp hτ
  have hd : Definable2 M.carrier (fun i η ↦ ∃ r ∈ ocaNamesT M.carrier, ZFSet.pair η r ∈ E ∧
      ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ v ∈ cntSubsetsIn M.carrier
        (fsDomain M.carrier (aleph2In M.carrier)),
          ZFSet.pair (ZFSet.pair n ∅) v ∈ r ↔ ZFSet.pair (ZFSet.pair i n) v ∈ τ) := by
    zfdef
  obtain ⟨f, hfM, hff, hfs⟩ := exists_selector_of_definable h2 h2 hd fun i hi ↦ by
    have hiM := trans h2 hi
    have hin {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
        ZFSet.pair i n ∈ ZFSet.prod (aleph2In M.carrier) ZFSet.omega :=
      ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
    obtain ⟨r, hr, hrf, hrs⟩ := exists_selector_of_definable hc hK
      (P := fun x v ↦ ∀ n ∈ (ZFSet.omega : ZFSet.{u}), x = ZFSet.pair n ∅ →
        ZFSet.pair (ZFSet.pair i n) v ∈ τ) (by zfdef) fun x _ ↦ by
      by_cases hx : ∃ n ∈ (ZFSet.omega : ZFSet.{u}), x = ZFSet.pair n ∅
      · obtain ⟨n, hn, rfl⟩ := hx
        refine ⟨_, apply_mem_codomain hτf (hin hn), fun m _ he ↦ ?_⟩
        obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
        exact (pair_mem_iff_apply hτf (hin hn)).mpr rfl
      · exact ⟨_, apply_mem_codomain hτf (hin ZFSet.omega_zero), fun n hn he ↦
          (hx ⟨n, hn, he⟩).elim⟩
    have hrT := (mem_ocaNames hc).mpr ⟨hr, hrf⟩
    obtain ⟨η, hη, he⟩ := hE.surj r hrT
    refine ⟨η, hη, r, hrT, (pair_mem_iff_apply hE.func hη).mpr he.symm, fun n hn v _ ↦ ?_⟩
    have hx := pair_empty_mem_codeIndex hn
    rw [pair_mem_iff_apply hrf hx, pair_mem_iff_apply hτf (hin hn),
      (pair_mem_iff_apply hτf (hin hn)).mp (hrs _ hx n hn rfl)]
  refine ⟨f, hfM, hff, fun i hi ↦ ZFSet.ext fun n ↦ ?_⟩
  have hη := apply_mem_codomain hff hi
  obtain ⟨r, hr, hηr, hrs⟩ := hfs i hi
  have hX := apply_mem_codomain hf hi
  have hXs := ((mem_powersetIn (omega_mem (M := St hG B.index_top))).mp hX).2
  have key (hn : n ∈ ZFSet.omega) : n ∈ apply h i ↔ ∃ t ∈ apply τ (ZFSet.pair i n),
      t ∈ gs (G := G) B.index_top := by
    have h1 := ZFSet.ext_iff.mp hτv (ZFSet.pair i n)
    rw [mem_ocaVal, ZFSet.mem_sep, and_congr_right_iff] at h1
    refine Iff.trans ⟨fun h3 ↦ ⟨i, hi, n, hn, rfl, _, hX, (pair_mem_iff_apply hf hi).mpr rfl, h3⟩,
      ?_⟩ (h1 (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩)).symm
    rintro ⟨i', -, n', -, he, X, -, h3, h4⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (pair_mem_iff_apply hf hi).mp h3 ▸ h4
  rw [hE.mem_realAt hη]
  constructor
  · rintro ⟨hn, r', -, h1, v, hv, h3, t, ht, hs⟩
    obtain rfl := (isFunction_of_isFunc hE.func).2 _ _ _ h1 hηr
    refine (key hn).mpr ⟨t, ?_, hs⟩
    exact (pair_mem_iff_apply hτf (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩)).mp
      ((hrs n hn v hv).mp h3) ▸ ht
  · intro hn'
    have hn := hXs hn'
    obtain ⟨t, ht, hs⟩ := (key hn).mp hn'
    have hin := ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
    have hv := apply_mem_codomain hτf hin
    exact ⟨hn, r, hr, hηr, _, hv, (hrs n hn _ hv).mpr ((pair_mem_iff_apply hτf hin).mpr rfl),
      t, ht, hs⟩

include hG in
/-- The names with numbers below a closed stage have the same values at this stage and at the
end. -/
theorem RealNames.realAt_stage (hα : α ∈ aleph2In M.carrier)
    (hcl : ClosedFor (RealClosed M.carrier E) α) (hi : i ∈ α) :
    realAt E (gs (G := G) (B.index_lt hα)) i = realAt E (gs (G := G) B.index_top) i := by
  have hi2 := isOrdinal_aleph2In.isTransitive _ hα hi
  obtain ⟨γ, -, hiγ, h⟩ := hcl i hi
  have hr := hE.name_mem hi2
  have hs := h.2 i hiγ _ hr ((pair_mem_iff_apply hE.func hi2).mpr rfl)
  ext n
  simp only [realAt, ZFSet.mem_sep]
  refine and_congr_right fun hn ↦ exists_congr fun t ↦ and_congr_right fun ht ↦ ?_
  have h1 := hs.mem_fsDomain codeIndex_mem hr hα (pair_empty_mem_codeIndex hn) ht
  rw [mem_gs hG, mem_gs hG, and_iff_left h1,
    and_iff_left (domain_mono B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα)) h1)]

/-- **Reals of a closed stage.** At a closed stage of uncountable cofinality the subsets of `ω`
are given by the names with numbers below the stage. -/
theorem RealNames.exists_realAt_stage (hα : α ∈ aleph2In M.carrier)
    (hb : CountablyBounded M.carrier α) (hcl : ClosedFor (RealClosed M.carrier E) α)
    (hX : X ∈ St hG (B.index_lt hα)) (hXs : X ⊆ ZFSet.omega) :
    ∃ i ∈ α, realAt E (gs (G := G) (B.index_lt hα)) i = X := by
  have hc := codeIndex_mem (M := M.carrier)
  have h0 := empty_mem (St hG (B.index_lt hα))
  have hαs := B.index_subset (B.index_lt hα)
  have hY : ZFSet.sep (fun p ↦ ∃ n ∈ X, p = ZFSet.pair n ∅) codeIndex ∈ St hG (B.index_lt hα) :=
    sep_mem_of_definable (by zfdef) (ground_subset hG _ hc)
  obtain ⟨r, hr, hrα, hrv⟩ := exists_ocaNames_stage (B.index_lt hα) hαs (res_gen hG (B.index_lt hα))
    hc hY ZFSet.sep_subset
  obtain ⟨β, hβ, hs⟩ := exists_suppIn_of_countablyBounded hα hb hr hrα
  obtain ⟨γ, hγ, hβγ, h⟩ := hcl β hβ
  have hγo := isOrdinal_aleph2In.mem (hαs hγ)
  obtain ⟨i, hi, hir⟩ := h.1 r hr (hs.mono (hγo.isTransitive _ hβγ))
  refine ⟨i, hi, ZFSet.ext fun n ↦ ?_⟩
  obtain rfl := (pair_mem_iff_apply hE.func (hαs hi)).mp hir
  rw [realAt, ZFSet.mem_sep]
  have key (hn : n ∈ ZFSet.omega) := ZFSet.ext_iff.mp hrv (ZFSet.pair n ∅)
  simp only [mem_ocaVal, ZFSet.mem_sep] at key
  constructor
  · rintro ⟨hn, h1⟩
    obtain ⟨-, m, hm, he⟩ := (key hn).mp ⟨pair_empty_mem_codeIndex hn, h1⟩
    exact (ZFSet.pair_inj.mp he).1 ▸ hm
  · intro hn
    exact ⟨hXs hn, ((key (hXs hn)).mpr ⟨pair_empty_mem_codeIndex (hXs hn), n, hn, rfl⟩).2⟩

end Extension

end TopologyByExample.TrivialAutomorphisms
