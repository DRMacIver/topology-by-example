/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermGraph

/-!
# Disjoint refinements at a countable set of coordinates

Reserve distinct output values for finite graph prescriptions. Each
prescription can be extended by assigning its own value at one unused
coordinate from a fixed sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal Equiv

namespace Data

variable (d : Data)

theorem extend_graph (q : Finset (d.I × d.I)) {x y : d.I}
    (hx : x ∉ Prod.fst '' (q : Set (d.I × d.I)))
    (hy : y ∉ Prod.snd '' (q : Set (d.I × d.I))) (hg : (d.prescribe q).Nonempty) :
    (d.prescribe q ∩ d.window x y).Nonempty := by
  classical
  obtain ⟨g, hg⟩ := hg
  refine ⟨d.transposition (d.act g x) y * g, ?_, ?_⟩
  · intro p hp
    have h1 : d.act g p.1 ≠ d.act g x := (d.act g).injective.ne
      (fun he ↦ hx ⟨p, hp, he⟩)
    have h2 : d.act g p.1 ≠ y := fun he ↦ hy ⟨p, hp, (hg p hp).symm.trans he⟩
    exact (swap_apply_of_ne_of_ne h1 h2).trans (hg p hp)
  exact swap_apply_left _ _

theorem reserve :
    ∃ (a : ℕ → d.I) (n : Finset (d.I × d.I) → ℕ)
      (b : Finset (d.I × d.I) → d.I), Function.Injective b ∧
      ∀ q, (d.prescribe q).Nonempty → (d.prescribe q ∩ d.window (a (n q)) (b q)).Nonempty := by
  obtain ⟨a⟩ : Nonempty (ℕ ↪ d.I) := mk_nat.le.trans (aleph0_le_mk d.I)
  obtain ⟨r⟩ : Nonempty (Finset (d.I × d.I) × ℕ ↪ d.I) := by
    change #(Finset (d.I × d.I) × ℕ) ≤ #d.I
    rw [mk_prod, lift_id, lift_id, mk_nat, d.graph_card]
    exact mul_le_of_le (aleph0_le_mk _) le_rfl (aleph0_le_mk _)
  have fresh (q : Finset (d.I × d.I)) : ∃ k : ℕ,
      a k ∉ Prod.fst '' (q : Set (d.I × d.I)) ∧
      r (q, k) ∉ Prod.snd '' (q : Set (d.I × d.I)) := by
    let f (k : ℕ) := r (q, k)
    have hi : Function.Injective f := fun _ _ h ↦ congrArg Prod.snd (r.injective h)
    obtain ⟨k, hk⟩ :=
      (((q.finite_toSet.image Prod.fst).preimage a.injective.injOn).union
        ((q.finite_toSet.image Prod.snd).preimage hi.injOn)).exists_notMem
    exact ⟨k, mt Or.inl hk, mt Or.inr hk⟩
  choose n hn hy using fresh
  exact ⟨a, n, fun q ↦ r (q, n q),
    fun _ _ he ↦ congrArg Prod.fst (r.injective he),
    fun q ↦ d.extend_graph q (hn q) (hy q)⟩

end Data

end TopologyByExample.PointwisePerm
