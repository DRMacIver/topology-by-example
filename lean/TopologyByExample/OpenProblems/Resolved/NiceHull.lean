/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Constructible.Condensation
public import TopologyByExample.OpenProblems.Resolved.ElementarySets
import Mathlib.Tactic.DeriveCountable

/-!
# Constructible levels and Skolem functions

If every set is constructible, there are limit levels of the constructible hierarchy which contain
all subsets of their elements and which are limits of levels growing as fast as we like. We define
Skolem functions for such a level and show that a set of functions which is closed under
composition with Skolem functions has an elementary set of values at each point. An elementary
subset of a limit level is isomorphic to a level.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Order

namespace TopologyByExample.OpenProblems.Resolved.NiceFamilies

open Forcing KurepaPairs

deriving instance Countable for ZFFormula

/-- Levels growing as fast as a given function which contain the subsets of earlier levels. -/
theorem exists_levels (hL : SatisfiesAxLProp (univ : Set ZFSet.{0})) (p : ZFSet.{0})
    (Θ : Ordinal.{0} → Ordinal.{0}) : ∃ b : ℕ → Ordinal.{0}, StrictMono b ∧ p ⊆ lStage (b 0) ∧
      Ordinal.omega0 < b 0 ∧
      ∀ n, Θ (b n) ≤ b (n + 1) ∧ ∀ s ⊆ lStage (b n), s ∈ lStage (b (n + 1)) := by
  obtain ⟨-, -, -, -, -, hV⟩ := condensation_class (T := univ) (fun _ _ _ _ => trivial) hL
  have hstage (x : ZFSet.{0}) : ∃ a, x ∈ lStage a := by
    obtain ⟨a, -, h⟩ := (hV x).mp trivial
    exact ⟨a, h⟩
  have hstep (a : Ordinal.{0}) : ∃ a', a < a' ∧ Θ a ≤ a' ∧ ∀ s ⊆ lStage a, s ∈ lStage a' := by
    obtain ⟨c, hc⟩ := hstage (ZFSet.powerset (lStage a))
    refine ⟨max (succ a) (max (Θ a) c), (lt_succ a).trans_le (le_max_left _ _),
      (le_max_left _ _).trans (le_max_right _ _), fun s hs => ?_⟩
    exact lStage_mono ((le_max_right _ _).trans (le_max_right _ _))
      (isTransitive_lStage c _ hc (ZFSet.mem_powerset.mpr hs))
  choose g h1 h2 h3 using hstep
  obtain ⟨a₀, ha₀⟩ := hstage p
  let b (n : ℕ) : Ordinal.{0} := g^[n] (max a₀ (succ Ordinal.omega0))
  have hb (n : ℕ) : b (n + 1) = g (b n) := Function.iterate_succ_apply' g n _
  refine ⟨b, strictMono_nat_of_lt_succ fun n => (h1 _).trans_eq (hb n).symm, fun x hx => ?_,
    (lt_succ _).trans_le (le_max_right _ _), fun n => ?_⟩
  · exact lStage_mono (le_max_left _ _) (isTransitive_lStage a₀ _ ha₀ hx)
  · rw [hb]
    exact ⟨h2 _, h3 _⟩

section Skolem

variable {N : Set ZFSet.{0}}

/-- The assignment given by a list of elements, with a default value. -/
private def env (d : N) (l : List N) (i : ℕ) : ZFSet.{0} := (l.getD i d).val

open Classical in
/-- A Skolem function for the class `N`. -/
noncomputable def skolem (d : N) (φ : ZFFormula) (l : List N) : N :=
  if h : ∃ z : N, Realize N φ (envCons z.val (env d l)) then h.choose else d

/-- A set of functions which is closed under Skolem functions has an elementary set of values. -/
theorem elem_values {X : Type} {𝒦 : Set (X → N)} (d : N)
    (h : ∀ φ, ∀ l : List (X → N), (∀ g ∈ l, g ∈ 𝒦) →
      (fun y => skolem d φ (l.map fun g => g y)) ∈ 𝒦) (x : X) :
    Elem {z | ∃ g ∈ 𝒦, (g x).val = z} N := by
  refine .of_witness ?_ fun φ ρ hρ hr => ?_
  · rintro _ ⟨g, -, rfl⟩
    exact (g x).property
  choose r hr𝒦 hrx using hρ
  let l : List (X → N) := (List.range φ.freeBound).map r
  have hl : ∀ g ∈ l, g ∈ 𝒦 := by
    intro g hg
    obtain ⟨i, -, rfl⟩ := List.mem_map.mp hg
    exact hr𝒦 i
  have he (z : ZFSet.{0}) : Realize N φ (envCons z ρ) ↔
      Realize N φ (envCons z (env d (l.map fun g => g x))) := by
    refine realize_congr fun i hi => ?_
    cases i with
    | zero => rfl
    | succ i =>
      have h1 : i < φ.freeBound := by lia
      simp [env, l, h1, hrx]
  obtain ⟨z, hz, hzr⟩ := hr
  have H : ∃ z : N, Realize N φ (envCons z.val (env d (l.map fun g => g x))) :=
    ⟨⟨z, hz⟩, (he z).mp hzr⟩
  refine ⟨_, ⟨_, h φ l hl, rfl⟩, (he _).mpr ?_⟩
  simp only [skolem, dite_eq_left H]
  exact H.choose_spec

end Skolem

/-- An isomorphism of an elementary subset with a transitive class preserves definable notions. -/
theorem pureFormula_iff {N H : Set ZFSet.{0}} (hN : IsTransitiveClass N) (hH : Elem H N)
    {π : ZFSet.{0} → ZFSet.{0}} (hi : InjOn π H) (hm : ∀ x ∈ H, ∀ y ∈ H, π x ∈ π y ↔ x ∈ y)
    (hT : IsTransitiveClass (π '' H)) {P : Set ZFSet.{0} → (ℕ → ZFSet.{0}) → Prop}
    (hP : PureFormula P) {ρ : ℕ → ZFSet.{0}} (hρ : ∀ i, ρ i ∈ H) :
    P (π '' H) (π ∘ ρ) ↔ P N ρ := by
  obtain ⟨φ, hφ⟩ := hP.exists_formula
  rw [← hφ _ hT (π ∘ ρ) fun i => mem_image_of_mem π (hρ i), realize_image hi hm subset_rfl φ ρ hρ,
    hH.2 φ ρ hρ, hφ N hN ρ fun i => hH.1 (hρ i)]

/-- The collapse of an elementary subset of a limit level. -/
theorem exists_collapse {θ : Ordinal.{0}} (hLim : IsSuccLimit θ) (hW : Ordinal.omega0 < θ)
    {H : Set ZFSet.{0}} (hH : Elem H {x | x ∈ lStage θ}) (hne : H.Nonempty) :
    InjOn (mostowskiCollapse H) H ∧
      (∀ x ∈ H, ∀ y ∈ H, mostowskiCollapse H x ∈ mostowskiCollapse H y ↔ x ∈ y) ∧
      ∃ η : Ordinal.{0}, mostowskiCollapse H '' H = {x | x ∈ lStage η} := by
  have hN : IsTransitiveClass {x | x ∈ lStage θ} := fun _ _ ha hb =>
    isTransitive_lStage θ _ ha hb
  have hns (β : Ordinal.{0}) : θ ≠ succ β := fun h => hLim.isSuccPrelimit β (h ▸ covBy_succ β)
  have hExt := hH.isExtensionalIn hN
  obtain ⟨p, hp⟩ := hne
  obtain ⟨β, -, -, hβ⟩ := condensation_mostowski (B := lStage θ) (fun x hx => hH.1 hx) hExt
    ⟨p, hp⟩ (by
      have h := satisfies_axL_lStage_limit hW hns
      rw [← realize_of_isSentence isSentence_axL fun _ => p] at h ⊢
      exact (hH.2 _ _ fun _ => hp).mpr h)
  exact ⟨mostowskiCollapse_injOn hExt, fun x hx y _ => mostowskiCollapse_mem_iff hExt hx, β, hβ⟩

end TopologyByExample.OpenProblems.Resolved.NiceFamilies
