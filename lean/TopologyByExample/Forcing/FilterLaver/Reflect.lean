/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.Internal
public import TopologyByExample.Forcing.FilterLaver.Stationary

/-!
# Sequential families at closed stages

Let a family of `ℵ₁` sets of natural numbers be sequential in the last model of a finite support
iteration of length `ω₂` over a model of GCH. There is a test in the ground model such that the
family is sequential in the models of all closed stages of uncountable cofinality which contain it.
The property of splitting sets passes to smaller models. The two other properties assert the
existence of certain subsets of countable sets, and such subsets are found at the closed stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver

open TransitiveModel OCAZFC MillerReflect PartitionForcing Book IndependentSplitting
  TrivialAutomorphisms

variable {N : Set ZFSet.{u}} [TransitiveModel N] {o v A : ZFSet.{u}}

private theorem trace_mem {J : ZFSet.{u}} (hA : A ∈ N) (hJ : J ∈ N) :
    ZFSet.sep (· ∈ A) J ∈ N := sep_mem_of_definable (by zfdef) hJ

private theorem mem_trace_pair {i n : ZFSet.{u}} (hi : i ∈ ZFSet.omega.{u})
    (hn : n ∈ ZFSet.omega.{u}) :
    ZFSet.pair i n ∈ ZFSet.sep (· ∈ A) (ZFSet.prod ZFSet.omega ZFSet.omega) ↔
      ZFSet.pair i n ∈ A :=
  ZFSet.mem_sep.trans (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩))

private theorem mem_trace {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
    n ∈ ZFSet.sep (· ∈ A) ZFSet.omega ↔ n ∈ A := ZFSet.mem_sep.trans (and_iff_right hn)

private theorem positiveOn_congr {P Q : ZFSet.{u} → Prop}
    (h : ∀ n ∈ ZFSet.omega.{u}, P n ↔ Q n) : PositiveOn o v P ↔ PositiveOn o v Q :=
  forall₄_congr fun _ _ _ _ ↦ exists_congr fun n ↦ and_congr_right fun hn ↦
    and_congr_right fun _ ↦ and_congr_left fun _ ↦ h n hn

/-- The conclusion for a decreasing sequence of positive sets. -/
private def Dec (o v A B : ZFSet.{u}) : Prop :=
  (∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ i, ∀ n ∈ ZFSet.omega.{u},
    ZFSet.pair i n ∈ A → ZFSet.pair j n ∈ A) →
  (∀ i ∈ ZFSet.omega.{u}, PositiveOn o v fun n ↦ ZFSet.pair i n ∈ A) →
  PositiveOn o v (· ∈ B) ∧
    ∀ i ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
      k ∈ n → n ∈ B → ZFSet.pair i n ∈ A

/-- The conclusion for a positive set. -/
private def Seq (N : Set ZFSet.{u}) (o v B E : ZFSet.{u}) : Prop :=
  PositiveOn o v (· ∈ B) →
  (∀ i ∈ ZFSet.omega.{u}, (∀ n ∈ ZFSet.omega.{u}, ZFSet.pair i n ∈ E → n ∈ B) ∧
    ∀ k ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, k ∈ n ∧ ZFSet.pair i n ∈ E) ∧
  ∀ C ∈ N, (∀ n ∈ ZFSet.omega.{u}, n ∈ C → n ∈ B) →
    (∀ i ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u},
      k ∈ n ∧ n ∈ C ∧ ZFSet.pair i n ∈ E) → PositiveOn o v (· ∈ C)

private theorem dec_def (ho : o ∈ N) (hv : v ∈ N) : Definable2 N (Dec o v) := by
  unfold Dec PositiveOn
  zfdef

private theorem seq_def (ho : o ∈ N) (hv : v ∈ N) : Definable2 N (Seq N o v) := by
  unfold Seq PositiveOn
  zfdef

omit [TransitiveModel N] in
/-- A family which is sequential in a larger model is sequential in each smaller model that is
closed under the two operations. -/
private theorem IsSequentialIn.of_closed {K : Set ZFSet.{u}} [TransitiveModel K] (hKN : K ⊆ N)
    (h : IsSequentialIn N o v)
    (h1 : ∀ A ∈ K, A ⊆ ZFSet.prod ZFSet.omega ZFSet.omega →
      ∃ B ∈ K, B ⊆ ZFSet.omega ∧ Dec o v A B)
    (h2 : ∀ B ∈ K, B ⊆ ZFSet.omega →
      ∃ E ∈ K, E ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ Seq N o v B E) :
    IsSequentialIn K o v where
  univ := h.univ
  split A hA Y hY := h.split A (hKN hA) Y (hKN hY)
  decreasing A hA hd hp := by
    have hw := omega_mem (M := K)
    obtain ⟨B, hB, -, h⟩ := h1 _ (trace_mem hA (prod_mem hw hw)) ZFSet.sep_subset
    obtain ⟨h3, h4⟩ := h (fun i hi j hj n hn hin ↦ (mem_trace_pair
      (isOrdinal_omega.isTransitive _ hi hj) hn).mpr
        (hd i hi j hj n hn ((mem_trace_pair hi hn).mp hin)))
      fun i hi ↦ (positiveOn_congr fun n hn ↦ mem_trace_pair hi hn).mpr (hp i hi)
    refine ⟨B, hB, h3, fun i hi ↦ ?_⟩
    obtain ⟨k, hk, h5⟩ := h4 i hi
    exact ⟨k, hk, fun n hn hkn hnB ↦ (mem_trace_pair hi hn).mp (h5 n hn hkn hnB)⟩
  sequences B hB hp := by
    obtain ⟨E, hE, -, h⟩ := h2 _ (trace_mem hB omega_mem) ZFSet.sep_subset
    obtain ⟨h3, h4⟩ := h ((positiveOn_congr fun n hn ↦ mem_trace hn).mpr hp)
    refine ⟨E, hE, fun i hi ↦ ⟨fun n hn hin ↦ (mem_trace hn).mp ((h3 i hi).1 n hn hin),
      (h3 i hi).2⟩, fun C hC hCB ↦ h4 C (hKN hC) fun n hn hnC ↦ (mem_trace hn).mpr (hCB n hn hnC)⟩

/-- **Reflection of sequential families.** -/
theorem exists_closureTest_sequential {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) (hGCH : GCHIn M.carrier)
    (ho : o ∈ St hG B.index_top) (hv : v ∈ St hG B.index_top)
    (h : IsSequentialIn (St hG B.index_top) o v) :
    ∃ P, ClosureTest M.carrier P ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      CountablyBounded M.carrier α → ClosedFor P α →
        IsSequentialIn (St hG (B.index_lt hα)) o v := by
  have hw := omega_mem (M := M.carrier)
  have hww := prod_mem hw hw
  have hwc : IsCountableIn M.carrier ZFSet.omega := hasInjectionIn_refl hw
  have h0 := empty_mem (St hG B.index_top)
  have hwN := omega_mem (M := St hG B.index_top)
  obtain ⟨P, hP, hPs⟩ := exists_closureTest hG hGCH hww hasInjectionIn_omega_prod_omega hw hwc
    (dec_def ho hv) fun A hA _ ↦ by
      by_cases h' : (∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ i, ∀ n ∈ ZFSet.omega.{u},
          ZFSet.pair i n ∈ A → ZFSet.pair j n ∈ A) ∧
          ∀ i ∈ ZFSet.omega.{u}, PositiveOn o v fun n ↦ ZFSet.pair i n ∈ A
      · obtain ⟨B, hB, h1, h2⟩ := h.decreasing A hA h'.1 h'.2
        refine ⟨_, trace_mem hB hwN, ZFSet.sep_subset, fun _ _ ↦
          ⟨(positiveOn_congr fun n hn ↦ mem_trace hn).mpr h1, fun i hi ↦ ?_⟩⟩
        obtain ⟨k, hk, h3⟩ := h2 i hi
        exact ⟨k, hk, fun n hn hkn hnB ↦ h3 n hn hkn ((mem_trace hn).mp hnB)⟩
      · exact ⟨∅, h0, ZFSet.empty_subset _, fun h1 h2 ↦ (h' ⟨h1, h2⟩).elim⟩
  obtain ⟨Q, hQ, hQs⟩ := exists_closureTest hG hGCH hw hwc hww hasInjectionIn_omega_prod_omega
    (seq_def ho hv) fun D hD _ ↦ by
      by_cases h' : PositiveOn o v (· ∈ D)
      · obtain ⟨E, hE, h1, h2⟩ := h.sequences D hD h'
        refine ⟨_, trace_mem hE (prod_mem hwN hwN), ZFSet.sep_subset, fun _ ↦
          ⟨fun i hi ↦ ⟨fun n hn hin ↦ (h1 i hi).1 n hn ((mem_trace_pair hi hn).mp hin),
            fun k hk ↦ ?_⟩, fun C hC hCB hCE ↦ h2 C hC hCB fun i hi k hk ↦ ?_⟩⟩
        · obtain ⟨n, hn, hkn, hin⟩ := (h1 i hi).2 k hk
          exact ⟨n, hn, hkn, (mem_trace_pair hi hn).mpr hin⟩
        · obtain ⟨n, hn, hkn, hnC, hin⟩ := hCE i hi k hk
          exact ⟨n, hn, hkn, hnC, (mem_trace_pair hi hn).mp hin⟩
      · exact ⟨∅, h0, ZFSet.empty_subset _, fun h1 ↦ (h' h1).elim⟩
  exact ⟨_, hP.and hQ, fun α hα hb hcl ↦ IsSequentialIn.of_closed
    (st_mono hG B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα))) h
      (hPs α hα hb (hcl.mono fun _ _ h ↦ h.1)) (hQs α hα hb (hcl.mono fun _ _ h ↦ h.2))⟩

end TopologyByExample.Forcing.FilterLaver
