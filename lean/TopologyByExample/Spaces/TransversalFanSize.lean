/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanLists
public import TopologyByExample.Spaces.TransversalFanPseudo
public import TopologyByExample.Spaces.TransversalFanPairs

/-!
# Counting nodes by countable traces

A countable code distinguishes the nodes whenever all incident sets
are countable, or whenever different nodes meet in only finitely many tips.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Cardinal Function Set Space CompactTraceTests

variable {K : Type} {M : Data K}

/-- A sufficient condition for counting nodes by countable traces. -/
def ShortCodes (M : Data K) : Prop := (∀ u : M.Node, u.points.Countable) ∨ M.Sharp

private theorem node_trace (u : M.Node) :
    ∃ S : {S : Set (ℕ → K) // S.Countable}, S.val ⊆ u.points ∧
      (u.points.Countable → S.val = u.points) ∧ (¬u.points.Countable → S.val.Infinite) := by
  by_cases hc : u.points.Countable
  · exact ⟨⟨u.points, hc⟩, Subset.rfl, fun _ ↦ rfl, fun h ↦ False.elim (h hc)⟩
  obtain ⟨B, hb, hc', hi⟩ := Set.Infinite.exists_subset_countable_infinite
    (s := u.points) (fun hf ↦ hc hf.countable)
  exact ⟨⟨B, hc'⟩, hb, fun h ↦ False.elim (hc h), fun _ ↦ hi⟩

private theorem ShortCodes.nodes (hm : M.ShortCodes) (h : #(ℕ → K) ≤ 𝔠) :
    #M.Node ≤ 𝔠 := by
  choose S hs he hi using fun u : M.Node ↦ node_trace u
  let f (u : M.Node) := (u.n, S u)
  have hf : Injective f := by
    intro u v huv
    obtain ⟨hn, hc⟩ := Prod.mk.inj huv
    by_contra hne
    have heq (x y : M.Node) (hx : x ≠ y) (hxy : S x = S y) : (S x).val = x.points := by
      apply he
      rcases hm with h | h
      · exact h _
      by_contra hc'
      exact hi x hc' ((h x y hx).subset (subset_inter (hs x) (hxy.symm ▸ hs y)))
    exact hne (Node.ext hn ((heq u v hne hc).symm.trans
      ((congrArg Subtype.val hc).trans (heq v u (Ne.symm hne) hc.symm))))
  refine (mk_le_of_injective hf).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_nat]
  exact mul_le_of_le aleph0_le_continuum aleph0_le_continuum (countable_sets_le h)

theorem ShortCodes.upper (hm : M.ShortCodes) (hk : #K ≤ 𝔠) : #M.Space ≤ 𝔠 := by
  have h : #(ℕ → K) ≤ 𝔠 := by
    rw [mk_arrow, lift_id, lift_id, mk_nat]
    exact (power_le_power_right hk).trans_eq continuum_power_aleph0
  let f : (ℕ → K) ⊕ M.Node → M.Space := Sum.elim tip node
  have hf : Surjective f := by
    rintro (x | u)
    · exact ⟨Sum.inl x, rfl⟩
    exact ⟨Sum.inr u, rfl⟩
  refine (mk_le_of_surjective hf).trans ?_
  rw [mk_sum, lift_id, lift_id]
  exact add_le_of_le aleph0_le_continuum h (hm.nodes h)

theorem lower [Nontrivial K] (M : Data K) : 𝔠 ≤ #M.Space := by
  obtain ⟨a, b, h⟩ := exists_pair_ne K
  have ht : Injective (tip (M := M)) := fun _ _ he ↦ Space.tip.inj he
  exact mk_set_nat.ge.trans (mk_le_of_injective (ht.comp (binary_injective h)))

theorem ShortCodes.size [Nontrivial K] (hm : M.ShortCodes) (hk : #K ≤ 𝔠) :
    #M.Space = 𝔠 := (hm.upper hk).antisymm M.lower

end TopologyByExample.TransversalFans.Data
