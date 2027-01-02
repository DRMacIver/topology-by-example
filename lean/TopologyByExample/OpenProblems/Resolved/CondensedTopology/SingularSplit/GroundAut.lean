/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.GroundChain
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Extending partial isomorphisms in a countable model

The external recursion enumerates all internal countable sets. Each step covers
one more such set in the domain and range of each of the two partial permutations.
Their unions give an automorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}

private theorem enumerate (hc : V.Countable) {X : ZFSet.{u}} (hX : X ∈ V) :
    ∃ e : ℕ → ZFSet.{u}, (∀ n, e n ∈ cntSubsetsIn V X) ∧
      ∀ s ∈ cntSubsetsIn V X, ∃ n, e n = s := by
  let U : Set ZFSet.{u} := {s | s ∈ cntSubsetsIn V X}
  have hu : U ⊆ V := fun _ hs ↦ ((mem_cntSubsetsIn hX).mp hs).1
  have : Countable U := (hc.mono hu).to_subtype
  have : Nonempty U := ⟨⟨∅, (mem_cntSubsetsIn hX).mpr
    ⟨empty_mem _, fun _ he ↦ (ZFSet.notMem_empty _ he).elim, isCountableIn_empty⟩⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat U
  refine ⟨fun n ↦ (e n).val, fun n ↦ (e n).property, fun s hs ↦ ?_⟩
  obtain ⟨n, hn⟩ := he ⟨s, hs⟩
  exact ⟨n, congrArg Subtype.val hn⟩

variable {f g : ZFSet.{u}}

/-- Carry out the back-and-forth simultaneously in the two sorts. -/
theorem Part.chains (h : Part D f g) (hc : V.Countable) :
    ∃ F G, F 0 = f ∧ G 0 = g ∧ (∀ n, Part D (F n) (G n)) ∧
      Chain V D.I F ∧ Chain V D.L G := by
  obtain ⟨s, hs, hse⟩ := enumerate hc D.memI
  obtain ⟨t, ht, hte⟩ := enumerate hc D.memL
  let U := {p : ZFSet.{u} × ZFSet.{u} // Part D p.1 p.2}
  have step (n : ℕ) (p : U) :
      ∃ q : U, p.val.1 ⊆ q.val.1 ∧ p.val.2 ⊆ q.val.2 ∧
        s n ⊆ dom q.val.1 ∧ t n ⊆ dom q.val.2 ∧ s n ⊆ ran q.val.1 ∧ t n ⊆ ran q.val.2 := by
    obtain ⟨i, b, hi, hb, hp, he⟩ := p.property.cover (hs n) (ht n)
    exact ⟨⟨(i, b), hp⟩, hi, hb, he⟩
  choose next hnext using step
  let c : ℕ → U := fun n ↦ Nat.rec (motive := fun _ ↦ U) ⟨(f,g), h⟩ next n
  let F := fun n ↦ (c n).val.1
  let G := fun n ↦ (c n).val.2
  have mono {m n : ℕ} (hmn : m ≤ n) : F m ⊆ F n ∧ G m ⊆ G n := by
    induction hmn with
    | refl => exact ⟨subset_rfl, subset_rfl⟩
    | @step n _ ih =>
      exact ⟨fun _ hz ↦ (hnext n (c n)).1 (ih.1 hz), fun _ hz ↦ (hnext n (c n)).2.1 (ih.2 hz)⟩
  refine ⟨F, G, rfl, rfl, fun n ↦ (c n).property,
    ⟨fun n ↦ (c n).property.i, fun he ↦ (mono he).1, ?_, ?_⟩,
    ⟨fun n ↦ (c n).property.b, fun he ↦ (mono he).2, ?_, ?_⟩⟩
  · intro a ha
    obtain ⟨n, rfl⟩ := hse a ha
    exact ⟨n + 1, (hnext n (c n)).2.2.1⟩
  · intro a ha
    obtain ⟨n, rfl⟩ := hse a ha
    exact ⟨n + 1, (hnext n (c n)).2.2.2.2.1⟩
  · intro a ha
    obtain ⟨n, rfl⟩ := hte a ha
    exact ⟨n + 1, (hnext n (c n)).2.2.2.1⟩
  · intro a ha
    obtain ⟨n, rfl⟩ := hte a ha
    exact ⟨n + 1, (hnext n (c n)).2.2.2.2.2⟩

theorem Chain.at_point {X : ZFSet.{u}} {F : ℕ → ZFSet.{u}} (h : Chain V X F)
    (hX : X ∈ V) {e : Equiv.Perm ZFSet.{u}}
    (he : ∀ {n x y}, ZFSet.pair x y ∈ F n → e x = y) {x} (hx : x ∈ X) :
    ∃ n, ZFSet.pair x (e x) ∈ F n := by
  have hv := trans hX hx
  obtain ⟨n, hn⟩ := h.forth ((mem_cntSubsetsIn hX).mpr
    ⟨singleton_mem hv, fun _ h' ↦ ZFSet.mem_singleton.mp h' ▸ hx, isCountableIn_singleton hv⟩)
  obtain ⟨y, hy⟩ := mem_dom.mp (hn (ZFSet.mem_singleton.mpr rfl))
  exact ⟨n, (he hy).symm ▸ hy⟩

/-- Extend a pair of internal countable partial isomorphisms to an automorphism,
still internal on all countable sets of the model. -/
theorem extend (D : Memory V) (hc : V.Countable) (h : Part D f g) :
    ∃ e : Aut D, (∀ {x y}, ZFSet.pair x y ∈ f → e.i x = y) ∧
      ∀ {a b}, ZFSet.pair a b ∈ g → e.b a = b := by
  obtain ⟨F, G, rfl, rfl, hpart, hF, hG⟩ := h.chains hc
  obtain ⟨i, hi, hie, hif, hib⟩ := hF.perm D.memI
  obtain ⟨b, hb, hbe, hbf, hbb⟩ := hG.perm D.memL
  refine ⟨⟨i, b, hi, hb, ?_, ?_, hif, hbf, hib, hbb⟩, fun hp ↦ hie hp, fun hp ↦ hbe hp⟩
  · intro x y hx hy
    obtain ⟨m, hm⟩ := hF.at_point D.memI hie hx
    obtain ⟨n, hn⟩ := hF.at_point D.memI hie hy
    exact (hpart (max m n)).rem (hF.incl (le_max_left _ _) hm) (hF.incl (le_max_right _ _) hn)
  · intro x a hx ha
    obtain ⟨m, hm⟩ := hF.at_point D.memI hie hx
    obtain ⟨n, hn⟩ := hG.at_point D.memL hbe ha
    exact (hpart (max m n)).label (hF.incl (le_max_left _ _) hm) (hG.incl (le_max_right _ _) hn)

assert_standard_axioms extend

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory
