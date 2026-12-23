/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.HereditaryRows3.NormalCopies
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HereditaryRows.FreeFormula

/-!
# Normal copies are given by a formula

The normal copies of Hechler forcing and of the posets of finite free sets are given by formulas in
the relation, the first uncountable cardinal and the coding.

* `Hechler.exists_normal_property`, `FreePoset.exists_normal_property`: the formulas.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration

namespace Hechler

private theorem pure_isCopy' : PureFormula.{u} fun _ ρ ↦
    -- the variables are `φ, e, G, ω, FS, Q, L, J, R, S, O`
    (∀ ξ ∈ ρ 10, ∃ s ∈ ρ 4, ∃ F ∈ ρ 2, ZFSet.pair ξ (ZFSet.pair s F) ∈ ρ 1) ∧
    (∀ s ∈ ρ 4, ∀ F ∈ ρ 2, ∃ ξ ∈ ρ 10, ZFSet.pair ξ (ZFSet.pair s F) ∈ ρ 1) ∧
    (∃ z ∈ ρ 4, z = ∅ ∧ ∃ F ∈ ρ 2, (∀ u ∈ ρ 4, ZFSet.pair u z ∈ F) ∧
      ZFSet.pair z (ZFSet.pair z F) ∈ ρ 1) ∧
    ∀ ξ ∈ ρ 10, ∀ η ∈ ρ 10, ∀ s ∈ ρ 4, ∀ t ∈ ρ 4, ∀ F ∈ ρ 2, ∀ H ∈ ρ 2,
      ZFSet.pair ξ (ZFSet.pair s F) ∈ ρ 1 → ZFSet.pair η (ZFSet.pair t H) ∈ ρ 1 →
        (ZFSet.pair ξ η ∈ ρ 8 ↔ t ⊆ s ∧
          (∀ u ∈ ρ 4, ∀ a ∈ ρ 3, ZFSet.pair u a ∈ H → ∀ b ∈ ρ 3, ZFSet.pair u b ∈ F → a ⊆ b) ∧
          ∀ u ∈ ρ 4, ∀ k ∈ ρ 3, t ⊆ u → (∃ v ∈ ρ 4, v = snoc u k ∧ v ⊆ s) →
            ∀ a ∈ ρ 3, ZFSet.pair u a ∈ H → a ⊆ k) := by
  have h1 : PureFormula.{u} (fun _ ρ ↦ ∀ ξ ∈ ρ 10, ∃ s ∈ ρ 4, ∃ F ∈ ρ 2,
    ZFSet.pair ξ (ZFSet.pair s F) ∈ ρ 1) := by pure_terms
  have h2 : PureFormula.{u} (fun _ ρ ↦ ∀ s ∈ ρ 4, ∀ F ∈ ρ 2, ∃ ξ ∈ ρ 10,
    ZFSet.pair ξ (ZFSet.pair s F) ∈ ρ 1) := by pure_terms
  have h3 : PureFormula.{u} (fun _ ρ ↦ ∃ z ∈ ρ 4, z = ∅ ∧ ∃ F ∈ ρ 2,
    (∀ u ∈ ρ 4, ZFSet.pair u z ∈ F) ∧ ZFSet.pair z (ZFSet.pair z F) ∈ ρ 1) := by pure_terms
  have h4 := PureDelta0.ball 10 (PureDelta0.ball 11 (PureDelta0.ball 6 (PureDelta0.ball 7
    (PureDelta0.ball 6 (PureDelta0.ball 7 ((code.{u} 5 3 1 7).imp ((code 4 2 0 7).imp
      ((PureDelta0.pair_mem 5 4 14).iff (delta0_le 9 10 2 3 1 0)))))))))
  exact h1.and (h2.and (h3.and h4.toPureFormula))

/-- The normal copies of Hechler forcing are given by a formula in the set of natural numbers, the
set `FS`, an unused variable, the coding, an unused variable, the relation, an unused variable and
the first uncountable cardinal. -/
theorem exists_normal_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (ρ : ℕ → ZFSet.{u}), ρ 0 = ZFSet.omega → ρ 1 = FS →
      (Φ N ρ ↔ ∃ e ∈ N, IsCopy N (ρ 5) (ρ 7) e ∧ ∃ φ ∈ N,
        Normal (funsIn N FS ZFSet.omega) (ρ 7) (ρ 3) e φ) := by
  have h1 : PureFormula.{u} fun T ρ ↦
      FreePoset.Lists T (ρ 2) (fun f ↦ ZFSet.IsFunc (ρ 4) (ρ 3) f) :=
    FreePoset.pure_lists (PureDelta0.isFunc 5 4 0).toPureFormula 2
  have h2 : PureFormula.{u} (fun _ ρ ↦ ∀ i ∈ ρ 10, ∃ F ∈ ρ 2, ZFSet.pair i F ∈ ρ 0) := by
    pure_terms
  have h3 : PureFormula.{u} (fun _ ρ ↦ ∀ ζ ∈ ρ 10, ∀ s ∈ ρ 4, ∀ i ∈ ρ 10, ∀ F ∈ ρ 2,
      ZFSet.pair ζ (ZFSet.pair s i) ∈ ρ 6 → ZFSet.pair i F ∈ ρ 0 →
        ZFSet.pair ζ (ZFSet.pair s F) ∈ ρ 1) := by pure_terms
  refine ⟨_, (h1.and (pure_isCopy'.and (h2.and h3))).ex.ex.ex, fun N _ ρ hω hFS ↦ ?_⟩
  have hF {φ : ZFSet.{u}} := mem_funsIn (M := N) (f := φ) FS_mem omega_mem
  have hG := funsIn_mem (FS_mem (N := N)) (omega_mem (M := N))
  have hl {G : ZFSet.{u}} (h : G ∈ N) := FreePoset.lists_iff trans h hG
    (P := fun f ↦ ZFSet.IsFunc FS.{u} ZFSet.omega.{u} f) fun f hf ↦ hF.trans (and_iff_right hf)
  simp only [envCons_zero, envCons_succ, hω, hFS]
  constructor
  · rintro ⟨G, hG', e, he, φ, hφ, h, ⟨ha, hb, ⟨_, -, rfl, F, hF', hz, hF0⟩, hd⟩, hv, hc⟩
    obtain rfl := (hl hG').mp h
    refine ⟨e, he, ⟨ha, hb, ⟨F, hF', fun u hu ↦ ((mem_iff_apply (hF.mp hF').2 hu).mp
      (hz u hu)).symm, hF0⟩, fun ξ hξ η hη s hs t ht F hF' H hH h h' ↦ ?_⟩, φ, hφ, hv, hc⟩
    rw [hd ξ hξ η hη s hs t ht F hF' H hH h h', raw_le_iff (hF.mp hF').2 (hF.mp hH).2]
  · rintro ⟨e, he, ⟨ha, hb, ⟨F, hF', hz, hF0⟩, hd⟩, φ, hφ, hv, hc⟩
    refine ⟨_, hG, e, he, φ, hφ, (hl hG).mpr rfl, ⟨ha, hb, ⟨∅, empty_mem_finSeqs_omega, rfl, F,
      hF', fun u hu ↦ (mem_iff_apply (hF.mp hF').2 hu).mpr (hz u hu).symm, hF0⟩,
      fun ξ hξ η hη s hs t ht F hF' H hH h h' ↦ ?_⟩, hv, hc⟩
    rw [raw_le_iff (hF.mp hF').2 (hF.mp hH).2]
    exact hd ξ hξ η hη s hs t ht F hF' H hH h h'

end Hechler

namespace FreePoset

private theorem pure_normal : PureFormula.{u} fun _ ρ ↦
    -- the variables are `φ, e, P, D, A, ω, FS, Q, L, J, R, S, O`
    Normal (ρ 4) (ρ 3) (ρ 2) (ρ 12) (ρ 7) (ρ 9) (ρ 1) (ρ 0) := by
  have h1 : PureFormula.{u} (fun _ ρ ↦ ∀ i ∈ ρ 12, ∃ F ∈ ρ 2, ZFSet.pair i F ∈ ρ 0) := by
    pure_terms
  have h2 : PureFormula.{u} (fun _ ρ ↦ ∀ ζ ∈ ρ 12, ∀ a ∈ ρ 7, ∀ i ∈ ρ 12, ∀ F ∈ ρ 2,
      ZFSet.pair ζ (ZFSet.pair a i) ∈ ρ 9 → ZFSet.pair i F ∈ ρ 0 → a ∈ ρ 4 →
        ZFSet.pair ζ (ZFSet.pair a F) ∈ ρ 1) := by pure_terms
  have h3 : PureFormula.{u} (fun _ ρ ↦ ∀ ζ ∈ ρ 12, ∀ a ∈ ρ 7, ∀ i ∈ ρ 12, ∀ F ∈ ρ 2,
      ZFSet.pair ζ (ZFSet.pair a i) ∈ ρ 9 → ZFSet.pair i F ∈ ρ 0 → ¬a ∈ ρ 4 →
        ∃ z ∈ ρ 7, z = ∅ ∧ ZFSet.pair ζ (ZFSet.pair z F) ∈ ρ 1) := by pure_terms
  have h4 : PureFormula.{u} (fun _ ρ ↦ ∀ i ∈ ρ 12, ∀ F ∈ ρ 2, ZFSet.pair i F ∈ ρ 0 →
      ∀ z ∈ F, z ⊆ i) := by pure_terms
  have h5 : PureFormula.{u} (fun _ ρ ↦ ∀ i ∈ ρ 12, ∀ c ∈ ρ 7, ∀ j ∈ ρ 12,
      ZFSet.pair i (ZFSet.pair c j) ∈ ρ 9 → ¬c = ∅ → c ⊆ i → ∀ F ∈ ρ 2, ZFSet.pair i F ∈ ρ 0 →
        (c ∈ ρ 3 → c ∈ F) ∧ (¬c ∈ ρ 3 → F = ∅)) := by pure_terms
  exact (h1.and (h2.and (h3.and (h4.and h5)))).of_iff fun _ _ _ _ ↦
    ⟨fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩, fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩⟩

/-- The normal copies of the posets of finite free sets are given by a formula in the set of natural
numbers, an unused variable, the set of finite subsets, an unused variable, the coding, the
relation, the relation `S` and the first uncountable cardinal. -/
theorem exists_normal_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (ρ : ℕ → ZFSet.{u}), ρ 0 = ZFSet.omega →
      ρ 7 = aleph1In N → ρ 6 ∈ N → (Φ N ρ ↔ ∃ e ∈ N, IsCopy (freeParts N (ρ 6)) (promises N (ρ 6))
        (ρ 5) (aleph1In N) e ∧ ∃ φ ∈ N, Normal (freeParts N (ρ 6)) (boundedSets N (ρ 6))
          (promises N (ρ 6)) (aleph1In N) (ρ 2) (ρ 4) e φ) := by
  have h1 : PureFormula.{u} fun T ρ ↦ Lists T (ρ 4) (fun s ↦ (s ⊆ ρ 12 ∧
      ∃ n ∈ ρ 5, HasInjectionIn T s n) ∧ ∀ α ∈ s, ∀ β ∈ s, α ∈ β → ZFSet.pair α β ∉ ρ 11) :=
    pure_lists ((finitePart_def 0 13 6).and (PureDelta0.ball 0 (PureDelta0.ball 1
      ((PureDelta0.mem 1 0).imp (PureDelta0.pair_mem 1 0 14).not))).toPureFormula) 4
  have h2 : PureFormula.{u} fun T ρ ↦ Lists T (ρ 3) (fun x ↦ x ⊆ ρ 12 ∧
      (ρ 5 = ZFSet.omega → BoundedSetIn T (ρ 12) (ρ 11) x)) :=
    pure_lists ((PureDelta0.subset 0 13).toPureFormula.and (BoundedSetIn.pureFormula 13 6 12 0)) 3
  have h3 : PureFormula.{u} fun T ρ ↦ Lists T (ρ 2) (fun F ↦ F ⊆ ρ 3 ∧
      ∃ n ∈ ρ 5, HasInjectionIn T F n) := pure_lists (finitePart_def 0 4 6) 2
  have h4 : PureFormula.{u} fun _ ρ ↦ IsCopy (ρ 4) (ρ 2) (ρ 10) (ρ 12) (ρ 1) :=
    pure_isCopy.reindex (fun | 0 => 1 | 1 => 2 | 3 => 4 | 4 => 10 | _ => 12)
  refine ⟨_, (h1.and (h2.and (h3.and (h4.and pure_normal)))).ex.ex.ex.ex.ex,
    fun N _ ρ hω hO hS ↦ ?_⟩
  simp only [envCons_zero, envCons_succ, hω, hO]
  generalize ρ 6 = S at *
  have hA := freeParts_mem hS
  have hD := boundedSets_mem hS
  have hP := promises_mem hS
  have h1 {A : ZFSet.{u}} (h : A ∈ N) := lists_iff trans h hA (P := fun s ↦
    FinitePartIn N (aleph1In N) s ∧ ∀ α ∈ s, ∀ β ∈ s, α ∈ β → ZFSet.pair α β ∉ S) fun s hs ↦ by
      rw [finitePartIn_iff hs, mem_freeParts, and_assoc]
      exact and_iff_right hs
  have h2 {A : ZFSet.{u}} (h : A ∈ N) := lists_iff trans h hD (P := fun x ↦ x ⊆ aleph1In N ∧
    (True → BoundedSetIn N (aleph1In N) S x)) fun x hx ↦ by
      rw [boundedSets, ZFSet.mem_sep, mem_powersetIn aleph1In_mem]
      exact ⟨fun h ↦ ⟨h.1.2, fun _ ↦ h.2⟩, fun h ↦ ⟨⟨hx, h.1⟩, h.2 trivial⟩⟩
  have h3 {A : ZFSet.{u}} (h : A ∈ N) := lists_iff trans h hP
    (P := fun F ↦ FinitePartIn N (boundedSets N S) F) fun x hx ↦ by
      rw [finitePartIn_iff hx, mem_promises hD]
      exact and_iff_right hx
  constructor
  · rintro ⟨A, hA', D, hD', P, hP', e, he, φ, hφ, h, h', h'', hc, hn⟩
    obtain rfl := (h1 hA').mp h
    obtain rfl := (h2 hD').mp h'
    obtain rfl := (h3 hP').mp h''
    exact ⟨e, he, hc, φ, hφ, hn⟩
  · rintro ⟨e, he, hc, φ, hφ, hn⟩
    exact ⟨_, hA, _, hD, _, hP, e, he, φ, hφ, (h1 hA).mpr rfl, (h2 hD).mpr rfl, (h3 hP).mpr rfl,
      hc, hn⟩

end FreePoset

end TopologyByExample.Forcing
