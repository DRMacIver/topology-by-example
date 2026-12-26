/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetricExtension.Lift
import Mathlib.Tactic.Tauto

/-!
# Lifting symmetries of labelled graphs

The underlying permutation transports the tests. At each test we may independently reverse the
bits at all active vertices. To extend a partial isometry we choose one prescribed active vertex
per test and arrange to send its bit to the required value. The edge condition then sends all
other prescribed bits correctly as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.MetricExtension.Graph

variable {A V : Type} [MetricSpace A] {G : Graph A V} {σ : Equiv.Perm V}

/-- Permute the endpoints of a test, keeping its length. -/
def permute (σ : Equiv.Perm V) : Equiv.Perm (Test A V) :=
  σ.prodCongr (σ.prodCongr (Equiv.refl _))

/-- Activity is invariant under graph automorphisms. -/
theorem Aut.active (hp : G.Aut σ) (i : Test A V) (x : V) :
    G.Active (permute σ i) (σ x) ↔ G.Active i x := by
  change (¬ ∃ s t, G.Edge (σ i.1) (σ x) s ∧ G.Edge (σ x) (σ i.2.1) t ∧ length i ≤ s + t) ↔ _
  simp only [hp _ _ _, Active]

/-- The distinguished edge is transported with the test. -/
theorem mark_permute (σ : Equiv.Perm V) (i : Test A V) (x y : V) (r : ℝ) :
    Mark (permute σ i) (σ x) (σ y) r ↔ Mark i x y r := by
  change ((_ ∨ _) ∧ r = length i) ↔ _
  simp only [Mark, permute, Equiv.prodCongr_apply, Prod.map_fst, Prod.map_snd, σ.injective.eq_iff]

/-- Transport a valuation and reverse all active bits at tests where `keep` fails. -/
def transport (G : Graph A V) (σ : Equiv.Perm V) (keep : Test A V → Prop)
    (x : Cover A V) : Cover A V :=
  (σ x.1, fun j ↦ let i := (permute σ).symm j
                  x.2 i ↔ (G.Active i x.1 → keep i))

/-- Evaluation at the image of a test. -/
theorem transport_apply (G : Graph A V) (σ : Equiv.Perm V) (keep : Test A V → Prop)
    (x : Cover A V) (i : Test A V) :
    (G.transport σ keep x).2 (permute σ i) ↔ (x.2 i ↔ (G.Active i x.1 → keep i)) := by
  simp only [transport, Equiv.symm_apply_apply]

private theorem cancel {a b c : Prop} : ((a ↔ c) ↔ (b ↔ c)) ↔ (a ↔ b) := by tauto

/-- The lifted action is injective, even before imposing the edge constraints. -/
theorem transport_injective (G : Graph A V) (σ : Equiv.Perm V) (keep : Test A V → Prop) :
    Function.Injective (G.transport σ keep) := by
  intro x y h
  have hxy : x.1 = y.1 := σ.injective (congrArg Prod.fst h)
  refine Prod.ext hxy (funext fun i ↦ propext ?_)
  have h' := congrArg (fun z : Cover A V ↦ z.2 (permute σ i)) h
  change (G.transport σ keep x).2 _ = (G.transport σ keep y).2 _ at h'
  have he := Iff.of_eq h'
  rwa [transport_apply, transport_apply, hxy, cancel] at he

/-- Uniform flips on active vertices preserve the edge constraints. -/
theorem Aut.transport_edge (hp : G.Aut σ) (keep : Test A V → Prop) (x y : Cover A V) (r : ℝ) :
    G.lift.Edge (G.transport σ keep x) (G.transport σ keep y) r ↔ G.lift.Edge x y r := by
  change (G.Edge (σ x.1) (σ y.1) r ∧ ∀ j, G.Active j (σ x.1) → G.Active j (σ y.1) →
    (((G.transport σ keep x).2 j ↔ (G.transport σ keep y).2 j) ↔ ¬ Mark j (σ x.1) (σ y.1) r))
    ↔ _
  rw [hp _ _ _, ← (permute σ).forall_congr_right]
  refine and_congr_right fun _ ↦ forall_congr' fun i ↦ ?_
  rw [hp.active, hp.active, transport_apply, transport_apply, mark_permute]
  refine imp_congr_right fun hx ↦ imp_congr_right fun hy ↦ ?_
  simp only [hx, hy, true_implies, cancel]

variable {e : A → V} {s : Set A} {f : s → A}

/-- If a pair of prescribed vertices is active, the two required changes of bit agree. -/
theorem Witness.agree (he : G.Witness e) (hf : Isometry f) (hp : G.Aut σ)
    (hs : ∀ a : s, σ (e a) = e (f a)) (i : Test A V) (a b : s)
    (ha : G.Active i (e a)) (hb : G.Active i (e b)) :
    ((bit e a i ↔ bit e b i) ↔ (bit e (f a) (permute σ i) ↔ bit e (f b) (permute σ i))) := by
  by_cases h : a = b
  · subst b
    exact iff_of_true Iff.rfl Iff.rfl
  have ha' := (hp.active i _).mpr ha
  have hb' := (hp.active i _).mpr hb
  rw [hs] at ha' hb'
  rw [bit_iff he (Subtype.val_injective.ne h) ha hb, bit_iff he (hf.injective.ne h) ha' hb',
    ← hs a, ← hs b, hf.dist_eq, mark_permute]
  rfl

private theorem flip {a b c d : Prop} (h : (a ↔ b) ↔ (c ↔ d)) :
    (b ↔ (a ↔ c)) ↔ d := by tauto

/-- There is a simultaneous choice of flips implementing a given partial isometry. -/
theorem Witness.exists_transport (he : G.Witness e) (hf : Isometry f) (hp : G.Aut σ)
    (hs : ∀ a : s, σ (e a) = e (f a)) :
    ∃ keep, ∀ a : s, G.transport σ keep (copy e a) = copy e (f a) := by
  classical
  have aux (i : Test A V) : ∃ k : Prop, ∀ a : s,
      (bit e a i ↔ (G.Active i (e a) → k)) ↔ bit e (f a) (permute σ i) := by
    have inactive (a : s) (ha : ¬ G.Active i (e a)) (k : Prop) :
        (bit e a i ↔ (G.Active i (e a) → k)) ↔ bit e (f a) (permute σ i) := by
      have h₁ : ¬ bit e a i := fun h ↦ ha (h.1.symm ▸ G.active_fst i)
      have h₂ : ¬ bit e (f a) (permute σ i) := by
        intro h
        apply ha
        rw [← hp.active i, hs, h.1]
        exact G.active_fst _
      simp only [h₁, h₂, ha, false_implies, iff_true]
    by_cases h : ∃ a : s, G.Active i (e a)
    · obtain ⟨a, ha⟩ := h
      refine ⟨bit e a i ↔ bit e (f a) (permute σ i), fun b ↦ ?_⟩
      by_cases hb : G.Active i (e b)
      · simp only [hb, true_implies]
        exact flip (he.agree hf hp hs i a b ha hb)
      exact inactive b hb _
    exact ⟨True, fun a ↦ inactive a (fun ha ↦ h ⟨a, ha⟩) _⟩
  choose keep hk using aux
  refine ⟨keep, fun a ↦ Prod.ext (hs a) (funext fun j ↦ propext ?_)⟩
  obtain ⟨i, rfl⟩ := (permute σ).surjective j
  rw [transport_apply]
  exact hk i a

/-- The lift still extends all partial isometries of the original finite space. -/
theorem Witness.lift [Finite A] [Finite V] (he : G.Witness e) :
    G.lift.Witness (copy e) where
  edge _ _ h := copy_edge he h
  extend s f hf := by
    obtain ⟨σ, hp, hs⟩ := he.extend s f hf
    obtain ⟨keep, hk⟩ := he.exists_transport hf hp hs
    exact ⟨Equiv.ofBijective _ (G.transport_injective σ keep).bijective_of_finite,
      hp.transport_edge keep, hk⟩

end TopologyByExample.MetricExtension.Graph
