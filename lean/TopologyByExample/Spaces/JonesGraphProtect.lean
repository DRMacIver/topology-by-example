/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphBarriers

/-!
# Simultaneously securing the marked cycles

Absence of a constrained cycle with a specified marked input
persists by compactness. A fully marked simple cycle is stable
under changes that preserve those inputs. These alternatives can
be enforced for every pair of a mark and a position.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Draft (Frozen)

private theorem finite_protection {I : Type} {A : Set I} (h : A.Finite)
    (P : Set ℝ) (R : I → Draft → Prop)
    (step : ∀ i ∈ A, ∀ (d : Draft) (U : Set Draft), U ∈ 𝓝 d →
      ∃ e ∈ U, Frozen P d e ∧ ∀ᶠ f in 𝓝 e, Frozen P e f → R i f) :
    ∀ (d : Draft) (U : Set Draft), U ∈ 𝓝 d →
      ∃ e ∈ U, Frozen P d e ∧ ∀ᶠ f in 𝓝 e, Frozen P e f → ∀ i ∈ A, R i f := by
  induction A, h using Set.Finite.induction_on with
  | empty =>
    intro d U hu
    exact ⟨d, mem_of_mem_nhds hu, .refl _ _, Eventually.of_forall (by simp)⟩
  | @insert i A _ _ ih =>
    intro d U hu
    obtain ⟨e, he, hf, hr⟩ := step i (mem_insert _ _) d (interior U)
      (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr hu))
    obtain ⟨g, ⟨hg, hg'⟩, he', ht⟩ := ih (fun j hj ↦ step j (Or.inr hj)) e _
      (inter_mem (mem_interior_iff_mem_nhds.mp he) hr.eventually_nhds)
    refine ⟨g, hg, hf.trans he', ?_⟩
    filter_upwards [ht, hg'] with f h₁ h₂ hgf j hj
    rcases hj with rfl | hj
    · exact h₂ (he'.trans hgf)
    exact h₁ hgf _ hj

namespace Pattern

variable {G : Set Skew} {n : ℕ} (p : Pattern G n) (k : Bands n) (P : Set ℝ)

/-- Every solution visiting this mark is fully marked and simple. -/
def Protected (a : Edge n × ℝ) (d : Draft) : Prop :=
  ∀ u ∈ p.solutions k d, u a.1 = a.2 → (∀ i, u i ∈ P) ∧ p.Simple d (u 0)

variable {P}

theorem protect (hp : P.Finite) (a : Edge n × ℝ) (ha : a ∈ univ ×ˢ P)
    (d : Draft) (U : Set Draft) (hn : U ∈ 𝓝 d) :
    ∃ e ∈ U, Frozen P d e ∧ ∀ᶠ f in 𝓝 e, Frozen P e f → p.Protected k P a f := by
  by_cases h : ∃ u ∈ p.solutions k d, u a.1 = a.2
  · obtain ⟨u, hu, ht⟩ := h
    by_cases hm : ∀ i, u i ∈ P
    · obtain ⟨e, he, hf, hs, hr⟩ := simple_cycle hu hp hm hn
      refine ⟨e, he, hf, ?_⟩
      filter_upwards [p.simple_near hr] with f hx hgf v hv hj
      have heq : v = u := Solves.unique hv.2 (Solves.freeze hs.2 hgf hm) (hj.trans ht.symm)
      exact heq.symm ▸ (show (∀ i, u i ∈ P) ∧ p.Simple f (u 0) from ⟨hm, hx⟩)
    push Not at hm
    obtain ⟨l, hl⟩ := hm
    have hj : u a.1 ∈ P := ht.symm ▸ ha.2
    obtain ⟨e, he, hf, hs⟩ := break_cycle hu hp hj hl hn
    refine ⟨e, he, hf, ?_⟩
    filter_upwards [miss_input hs] with f hx _ v hv hj
    exact (hx v hv (hj.trans ht.symm)).elim
  push Not at h
  refine ⟨d, mem_of_mem_nhds hn, .refl _ _, ?_⟩
  filter_upwards [miss_input h] with f hx _ v hv hj
  exact (hx v hv hj).elim

theorem protect_all (hp : P.Finite) (d : Draft) {U : Set Draft} (hn : U ∈ 𝓝 d) :
    ∃ e ∈ U, Frozen P d e ∧ ∀ᶠ f in 𝓝 e, Frozen P e f →
      ∀ u ∈ p.solutions k f, ∀ j, u j ∈ P → (∀ i, u i ∈ P) ∧ p.Simple f (u 0) := by
  obtain ⟨e, he, hf, hs⟩ := finite_protection ((finite_univ (α := Edge n)).prod hp)
    P (p.Protected k P) (p.protect k hp) d U hn
  refine ⟨e, he, hf, ?_⟩
  filter_upwards [hs] with f ht hgf u hu j hj
  exact ht hgf (j, u j) ⟨mem_univ _, hj⟩ u hu rfl

end Pattern

end TopologyByExample.JonesGraph
