/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Spaces.OmegaOne

/-!
# Collapsing a pair under countably many retractions

Support for TBE-OP-3889.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3889

/-- The retractions and monotone networks assigned to countable sets. -/
structure Scheme (X : Type) [TopologicalSpace X] where
  /-- The retraction chosen for each countable set. -/
  r : Set X → X → X
  /-- The network of each retraction. -/
  net : Set X → Set (Set X)
  /-- Continuity on countable inputs. -/
  cont : ∀ A, A.Countable → Continuous (r A)
  /-- Every point in the input is fixed. -/
  fixes : ∀ A, A.Countable → ∀ x ∈ A, r A x = x
  /-- The network is countable. -/
  count : ∀ A, A.Countable → (net A).Countable
  /-- The network refines inverse images of open sets. -/
  refines : ∀ A, A.Countable → ∀ x W, IsOpen W → r A x ∈ W →
    ∃ M ∈ net A, x ∈ M ∧ r A '' M ⊆ W
  /-- Networks increase on countable inputs. -/
  mono : ∀ A B, A.Countable → B.Countable → A ⊆ B → net A ⊆ net B
  /-- Networks preserve countable increasing unions. -/
  unions : ∀ A : ℕ → Set X, Monotone A → (∀ n, (A n).Countable) →
    net (⋃ n, A n) = ⋃ n, net (A n)

variable {X : Type} [TopologicalSpace X] (s : Scheme X)

omit [TopologicalSpace X] in
private theorem sample (P Q : Set (Set X)) (hp : P.Countable) (hq : Q.Countable) :
    ∃ C : Set X, C.Countable ∧
      ∀ M ∈ P, ∀ K ∈ Q, (M ∩ K).Nonempty → ∃ z ∈ C, z ∈ M ∧ z ∈ K := by
  classical
  let J := {p : P × Q // (p.1.val ∩ p.2.val).Nonempty}
  let := hp.to_subtype
  let := hq.to_subtype
  let f (j : J) : X := j.property.choose
  refine ⟨range f, countable_range _, ?_⟩
  intro M hM K hK h
  let j : J := ⟨(⟨M, hM⟩, ⟨K, hK⟩), h⟩
  exact ⟨f j, mem_range_self j, j.property.choose_spec⟩

private theorem closed_sample (Q : Set (Set X)) (hq : Q.Countable) :
    ∃ C : Set X, C.Countable ∧
      ∀ M ∈ s.net C, ∀ K ∈ Q, (M ∩ K).Nonempty → ∃ z ∈ C, z ∈ M ∧ z ∈ K := by
  classical
  let add (A : {B : Set X // B.Countable}) := sample (s.net A.val) Q (s.count _ A.property) hq
  let step (A : {B : Set X // B.Countable}) : {B : Set X // B.Countable} :=
    ⟨A.val ∪ (add A).choose, A.property.union (add A).choose_spec.1⟩
  let D (n : ℕ) := step^[n] ⟨∅, countable_empty⟩
  have ds (n) : D (n+1) = step (D n) := iterate_succ_apply' ..
  let A (n : ℕ) := (D n).val
  have inc : Monotone A := monotone_nat_of_le_succ fun n => by
    dsimp only [A]
    rw [ds]
    exact subset_union_left
  refine ⟨⋃ n, A n, countable_iUnion (fun n => (D n).property), ?_⟩
  rw [s.unions A inc (fun n => (D n).property)]
  intro M hM K hK h
  obtain ⟨n, hn⟩ := mem_iUnion.mp hM
  obtain ⟨z, hz, hzm, hzk⟩ := (add (D n)).choose_spec.2 M hn K hK h
  refine ⟨z, mem_iUnion.mpr ⟨n+1, ?_⟩, hzm, hzk⟩
  change z ∈ (D (n+1)).val
  rw [ds]
  exact Or.inr hz

/-- In a space without a countable network, any countable family of the specified retractions
collapses some pair of distinct points simultaneously. -/
theorem exists_pair [T2Space X] (hn : ¬ HasCountableNetwork X) {I : Type} [Countable I]
    (A : I → Set X) (hA : ∀ i, (A i).Countable) :
    ∃ p : X × X, p.1 ≠ p.2 ∧ ∀ i, s.r (A i) p.1 = s.r (A i) p.2 := by
  let Q := ⋃ i, s.net (A i)
  obtain ⟨C, hc, hs⟩ := closed_sample s Q (countable_iUnion fun i => s.count _ (hA i))
  have hne : ∃ x, x ≠ s.r C x := by
    by_contra! h
    apply hn
    refine ⟨s.net C, s.count _ hc, ?_⟩
    intro U hU x hx
    obtain ⟨M, hm, hxm, him⟩ := s.refines C hc x U hU (h x ▸ hx)
    exact ⟨M, hm, hxm, fun y hy => h y ▸ him (mem_image_of_mem _ hy)⟩
  obtain ⟨x, hx⟩ := hne
  refine ⟨(x, s.r C x), hx, ?_⟩
  intro i
  by_contra he
  obtain ⟨U, V, hu, hv, hxu, hxv, huv⟩ := t2_separation he
  have ho : IsOpen (s.r (A i) ⁻¹' V) := hv.preimage (s.cont _ (hA i))
  obtain ⟨M, hm, hxm, hmv⟩ := s.refines C hc x _ ho hxv
  obtain ⟨K, hk, hxk, hku⟩ := s.refines _ (hA i) x U hu hxu
  obtain ⟨z, hzc, hzm, hzk⟩ := hs M hm K (mem_iUnion.mpr ⟨i, hk⟩) ⟨x, hxm, hxk⟩
  have hz := hmv (mem_image_of_mem _ hzm)
  rw [s.fixes _ hc z hzc] at hz
  exact disjoint_left.mp huv (hku (mem_image_of_mem _ hzk)) hz

end TopologyByExample.OpenProblems.Solutions.TbeOp3889
