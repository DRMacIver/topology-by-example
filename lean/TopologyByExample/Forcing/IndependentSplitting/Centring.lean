/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.HechlerQSet.Separate
public import TopologyByExample.Forcing.IndependentSplitting.Cohen
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# Centred relations on `ω₁`

A relation on `ω₁` is `σ`-centred if there are countably many sets which cover `ω₁` and which are
directed for the relation. The copies of the Laver-Prikry posets have this property, and an almost
disjoint family of `ℵ₁` sets of natural numbers shows that the poset of finite partial functions
from `ω₁` to `2` has it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Hechler CccPrecaliber

variable {N : Set ZFSet.{u}} [TransitiveModel N] {F O R I W e : ZFSet.{u}}

/-- The finite partial functions which are separated by a finite set of numbers. -/
@[expose] def Sep (N : Set ZFSet.{u}) [TransitiveModel N] (B A p : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ aleph1In N, (ZFSet.pair ξ {∅} ∈ p → ∃ k ∈ A, ZFSet.pair ξ k ∈ B) ∧
    (ZFSet.pair ξ ∅ ∈ p → ∀ k ∈ A, ZFSet.pair ξ k ∉ B)

theorem exists_sep {x i B p : ZFSet.{u}} (h : Avoid.Codes N x i B) (hp : p ∈ cohen N) :
    ∃ A ∈ finSubsetsIn N ZFSet.omega, Sep N B A p := by
  obtain ⟨hf, hs, hd⟩ := mem_cohen.mp hp
  have hT : {ξ : ZFSet.{u} | ZFSet.pair ξ {∅} ∈ p}.Finite :=
    (hf.preimage (f := fun ξ ↦ ZFSet.pair ξ {∅}) fun a _ b _ h ↦ (ZFSet.pair_inj.mp h).1)
  have hZ : {ξ : ZFSet.{u} | ZFSet.pair ξ ∅ ∈ p}.Finite :=
    (hf.preimage (f := fun ξ ↦ ZFSet.pair ξ ∅) fun a _ b _ h ↦ (ZFSet.pair_inj.mp h).1)
  have key (ξ : ZFSet.{u}) (hξ : ZFSet.pair ξ {∅} ∈ p) : ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair ξ k ∈ B ∧ ∀ η, ZFSet.pair η ∅ ∈ p → ZFSet.pair η k ∉ B := by
    have hξO := (ZFSet.pair_mem_prod.mp (hs hξ)).1
    by_contra hno
    push Not at hno
    -- some `η` has infinitely many numbers in common with `ξ`
    suffices ∀ Z : Set ZFSet.{u}, Z.Finite → (∀ η ∈ Z, ZFSet.pair η ∅ ∈ p) →
        ¬ Often fun k ↦ ZFSet.pair ξ k ∈ B ∧ ∃ η ∈ Z, ZFSet.pair η k ∈ B by
      refine this _ hZ (fun _ h ↦ h) ((h.often hξO).mono fun k hk h1 ↦ ⟨h1, ?_⟩)
      obtain ⟨η, h2, h3⟩ := hno k hk h1
      exact ⟨η, h2, h3⟩
    intro Z hZ
    induction Z, hZ using Set.Finite.induction_on with
    | empty =>
      intro _ ho
      obtain ⟨k, _, _, _, η, hη, _⟩ := ho _ ZFSet.omega_zero
      exact hη
    | @insert η Z _ _ ih =>
      intro hZp ho
      have hη := hZp η (.inl rfl)
      have : Often fun k ↦ (ZFSet.pair ξ k ∈ B ∧ ZFSet.pair η k ∈ B) ∨
          (ZFSet.pair ξ k ∈ B ∧ ∃ η ∈ Z, ZFSet.pair η k ∈ B) := ho.mono fun k _ ⟨h1, ζ, h2, h3⟩ ↦ by
        rcases h2 with rfl | h2
        exacts [.inl ⟨h1, h3⟩, .inr ⟨h1, ζ, h2, h3⟩]
      rcases Avoid.often_or this with h1 | h1
      · refine h.almost_disjoint hξO (ZFSet.pair_mem_prod.mp (hs hη)).1 (fun he ↦ ?_) h1
        exact hd η hη (he ▸ hξ)
      · exact ih (fun ζ hζ ↦ hZp ζ (.inr hζ)) h1
  choose! k hk h1 h2 using key
  obtain ⟨A, hA, hAk⟩ := exists_mem_finSubsetsIn (M := N) omega_mem (hT.image k) (by
    rintro _ ⟨ξ, hξ, rfl⟩
    exact hk ξ hξ)
  refine ⟨A, hA, fun ξ _ ↦ ⟨fun h3 ↦ ⟨k ξ, (hAk _).mpr ⟨ξ, h3, rfl⟩, h1 ξ h3⟩, fun h3 j hj ↦ ?_⟩⟩
  obtain ⟨η, h4, rfl⟩ := (hAk _).mp hj
  exact h2 η h4 ξ h3

/-- The order of the finite partial functions, coded by countable ordinals, has a centring. -/
theorem isCentring_cohen {x i B c : ZFSet.{u}} (h : Avoid.Codes N x i B) (hc : c ∈ N)
    (ht : ∀ ξ ∈ aleph1In N, ∃ q ∈ cohen N, ZFSet.pair ξ q ∈ c)
    (hs : ∀ q ∈ cohen N, ∃ ξ ∈ aleph1In N, ZFSet.pair ξ q ∈ c)
    (hR : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ZFSet.pair ξ η ∈ R ↔ ∃ p ∈ cohen N, ∃ q ∈ cohen N,
      ZFSet.pair ξ p ∈ c ∧ ZFSet.pair η q ∈ c ∧ q ⊆ p) :
    ∃ I W, IsCentring N (aleph1In N) R I W := by
  have hB := h.B_mem
  have hO := aleph1In_mem (M := N)
  have hQ := cohen_mem (N := N)
  have h0 := empty_mem N
  have h1 := one_mem N
  have hw := omega_mem (M := N)
  have hD : Definable2 N (Sep N B) := by
    unfold Sep
    generalize aleph1In N = O, ({∅} : ZFSet.{u}) = o at *
    tvdef
  refine ⟨finSubsetsIn N ZFSet.omega, ZFSet.pairSep (fun A ξ ↦ ∃ p ∈ cohen N,
    ZFSet.pair ξ p ∈ c ∧ Sep N B A p) (finSubsetsIn N ZFSet.omega) (aleph1In N),
    finSubsetsIn_mem hw, pairSep_mem ?_ (finSubsetsIn_mem hw) hO,
    hasInjectionIn_finSubsetsIn hw hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega, fun ξ hξ ↦ ?_, fun A hA ↦ ?_, fun A hA ξ hξ η hη h2 h3 ↦ ?_⟩
  · generalize cohen N = Q at *
    tvdef [hD]
  · obtain ⟨p, hp, h2⟩ := ht ξ hξ
    obtain ⟨A, hA, h3⟩ := exists_sep h hp
    exact ⟨A, hA, pair_mem_pairSep.mpr ⟨hA, hξ, p, hp, h2, h3⟩⟩
  · have hz : (∅ : ZFSet.{u}) ∈ cohen N := mem_cohen.mpr ⟨by simp, ZFSet.empty_subset _,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    obtain ⟨ξ, hξ, h2⟩ := hs ∅ hz
    exact ⟨ξ, hξ, pair_mem_pairSep.mpr ⟨hA, hξ, _, hz, h2, fun η _ ↦
      ⟨fun h ↦ (ZFSet.notMem_empty _ h).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩⟩
  · obtain ⟨-, -, p, hp, h2, h4⟩ := pair_mem_pairSep.mp h2
    obtain ⟨-, -, q, hq, h3, h5⟩ := pair_mem_pairSep.mp h3
    have hpq : p ∪ q ∈ cohen N := by
      refine union_mem_cohen hp hq fun ζ j hj l hl h6 h7 ↦ ?_
      have hζ := (ZFSet.pair_mem_prod.mp ((mem_cohen.mp hp).2.1 h6)).1
      rcases mem_two.mp hj with rfl | rfl <;> rcases mem_two.mp hl with rfl | rfl
      · rfl
      · obtain ⟨k, hk, h8⟩ := (h5 ζ hζ).1 h7
        exact ((h4 ζ hζ).2 h6 k hk h8).elim
      · obtain ⟨k, hk, h8⟩ := (h4 ζ hζ).1 h6
        exact ((h5 ζ hζ).2 h7 k hk h8).elim
      · rfl
    obtain ⟨ζ, hζ, h6⟩ := hs _ hpq
    refine ⟨ζ, hζ, pair_mem_pairSep.mpr ⟨hA, hζ, _, hpq, h6, fun θ hθ ↦
      ⟨fun h ↦ (ZFSet.mem_union.mp h).elim (h4 θ hθ).1 (h5 θ hθ).1,
        fun h ↦ (ZFSet.mem_union.mp h).elim (h4 θ hθ).2 (h5 θ hθ).2⟩⟩,
      (hR ζ hζ ξ hξ).mpr ⟨_, hpq, p, hp, h6, h2, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
      (hR ζ hζ η hη).mpr ⟨_, hpq, q, hq, h6, h3, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

end TopologyByExample.IndependentSplitting
