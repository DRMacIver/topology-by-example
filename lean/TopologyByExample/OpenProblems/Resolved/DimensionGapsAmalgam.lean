/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsCovers
import Mathlib.Tactic

/-!
# Amalgamation for factorizations

Pasting two squares preserves joint injectivity and the prescribed vertex.
The two projections retain the factorization types of the opposite sides,
so a prescribed connected generator still has connected fibers after base
change along an arbitrary composite.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172

variable {A B C D : Graph} {f : GraphEpi B A} {g : GraphEpi C A} {i j k : Shape}

private theorem paste {e : GraphEpi D B}
    (h : Joint f g i k)
    (h' : ∀ {T : Graph} {p : GraphEpi T B}, Has p k → Joint e p j k) :
    Joint (f.comp e) g (.comp i j) k := by
  intro x y hxy
  obtain ⟨T, p, q, hp, hq, eq, inj, z, hz, hy⟩ := h (e x) y hxy
  obtain ⟨U, r, s, hr, hs, eq', inj', w, hw, hw'⟩ := h' hp x z hz.symm
  refine ⟨U, r, q.comp s, hr, hq.comp hs, fun a ↦ ?_, ?_, w, hw, ?_⟩
  · rw [GraphEpi.comp_apply, eq', eq, GraphEpi.comp_apply]
  · intro a b he hk
    exact inj' a b he (inj _ _ (by rw [← eq', ← eq', he]) hk)
  · rw [GraphEpi.comp_apply, hw', hy]

private theorem against_con {e : CEpi C A} (he : Relative e) (hf : Has f i) :
    Joint f e.toGraphEpi i .connected := by
  induction hf generalizing C with
  | con _ h => exact joint_con h he
  | cov _ h => exact (joint_mixed he h).symm
  | comp _ _ h k =>
    apply paste (h he)
    intro T p hp
    cases hp with
    | con _ ht => exact k ht

private theorem against_cover {e : Cover A} (he : Flat e) (hf : Has f i) :
    Joint f (proj e) i .covering := by
  induction hf with
  | con _ h => exact joint_mixed h he
  | cov _ h => exact joint_flat h he
  | comp _ _ h k =>
    apply paste (h he)
    intro T p hp
    cases hp with
    | cov _ ht => exact k ht

/-- Pointed amalgamation of arbitrary factorizations. -/
theorem Has.joint (hf : Has f i) (hg : Has g j) : Joint f g i j := by
  induction hf generalizing C with
  | con _ h => exact (against_con h hg).symm
  | cov _ h => exact (against_cover h hg).symm
  | comp _ _ h k => exact paste (h hg) (fun hp ↦ k hp)

/-- The unpointed size bound for scheduling generic extensions. -/
theorem Good.amalgamate (hf : Good f) (hg : Good g) :
    ∃ D : Graph, Nat.card D.V ≤ Nat.card B.V * Nat.card C.V ∧
      ∃ (p : GraphEpi D B) (q : GraphEpi D C), Good p ∧ Good q ∧ f.comp p = g.comp q := by
  let x := Classical.arbitrary B.V
  obtain ⟨y, hy⟩ := g.onto (f x)
  obtain ⟨D, p, q, hp, hq, he, hi, -⟩ :=
    hf.choose_spec.joint hg.choose_spec x y hy.symm
  refine ⟨D, ?_, p, q, ⟨_, hp⟩, ⟨_, hq⟩, GraphEpi.ext he⟩
  rw [← Nat.card_prod]
  exact Nat.card_le_card_of_injective (fun z ↦ (p z, q z)) fun u v h ↦
    hi u v (congrArg Prod.fst h) (congrArg Prod.snd h)

/-- Pull back a relative epimorphism while preserving a specified lift. -/
theorem Good.pull {e : CEpi C A} (hf : Good f) (he : Relative e)
    {x : B.V} {y : C.V} (h : f x = e y) :
    ∃ (D : Graph) (t : CEpi D B) (u : GraphEpi D C), Relative t ∧ Good u ∧
      (∀ z, f (t z) = e (u z)) ∧ ∃ z, t z = x ∧ u z = y := by
  obtain ⟨D, p, q, hp, hq, eq, -, hz⟩ := against_con he hf.choose_spec x y h
  cases hp with
  | con t ht => exact ⟨_, t, q, ht, ⟨_, hq⟩, eq, hz⟩

end TopologyByExample.OpenProblems.Resolved.SquareTower
