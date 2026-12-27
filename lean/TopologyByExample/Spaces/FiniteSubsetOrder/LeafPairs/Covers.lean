/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.LeafPairs.Order
public import TopologyByExample.Spaces.FiniteSubsetOrder.Upper

/-!
# Covering obstructions from the lowest level

Uncountably many minimal points have a common upper bound while the isolated
leaves attached to them have pairwise disjoint sets of predecessors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.FiniteSubsetOrder.LeafPairs

open Node Function Filter Set

variable {I : Type} [LinearOrder I]

private def left (i : I) : Point I := ⟨{Sum.inl i}, 0⟩

omit [LinearOrder I] in
private theorem left_inj : Injective (left (I := I)) :=
  fun _ _ h ↦ by simpa [left] using congrArg Point.set h

private theorem left_min {i : I} {p : Point I} (h : p ≤ left i) : p = left i := by
  rcases h with h | h
  · exact h
  · exact absurd h.1 (Fin.not_lt_zero _)

private theorem core_min {i : I} {x : Node I} (h : x ≤ core (left i)) : x = core (left i) := by
  cases x with
  | core p => exact congrArg core (left_min h)
  | leaf _ _ => cases h
  | pick _ => cases h

private theorem same {x : Node I} {i j : I}
    (hi : x ≤ leaf (left i) false) (hj : x ≤ leaf (left j) false) : i = j := by
  cases x with
  | core p => exact left_inj ((left_min hi).symm.trans (left_min hj))
  | leaf p b => exact left_inj (Node.leaf.inj ((leaf_le.mp hi).symm.trans (leaf_le.mp hj))).1
  | pick f => exact absurd (pick_le_leaf.mp hi).1 (show (0 : Fin 4) ≠ 3 by decide)

private theorem cover : ⋃₀ range (Ici (α := Node I)) = univ :=
  eq_univ_of_forall fun x ↦ ⟨Ici x, ⟨x, rfl⟩, self_mem_Ici⟩

variable [Uncountable I]

/-- Every dense union from the cover of principal open sets is uncountable. -/
theorem not_weaklyLindelof : ¬WeaklyLindelofSpace (Node I) := by
  intro h
  obtain ⟨V, hVU, hV, hd⟩ := h.out (range Ici) (by rintro _ ⟨x, rfl⟩; exact open_above x) cover
  have hv (i : I) : ∃ v ∈ V, leaf (left i) false ∈ v := by
    obtain ⟨p, hp, v, hv, hpv⟩ := hd.inter_open_nonempty _ (open_leaf (left i) false)
      (singleton_nonempty _)
    exact ⟨v, hv, mem_singleton_iff.mp hp ▸ hpv⟩
  choose v hvV hv using hv
  have hinj : Injective v := by
    intro i j hij
    obtain ⟨x, hx⟩ := hVU (hvV i)
    exact same (x := x) (mem_Ici.mp (hx.symm ▸ hv i))
      (mem_Ici.mp ((hx.trans hij).symm ▸ hv j))
  exact not_countable_univ ((hV.preimage_of_injOn hinj.injOn).mono fun i _ ↦ hvV i)

/-- All the neighbourhoods of the minimal points indexed by singletons on the
left meet at the same point of the fourth level. -/
theorem not_metaLindelof : ¬MetaLindelofSpace (Node I) := by
  intro h
  obtain ⟨V, hV, hc⟩ := h.refineCover (range Ici)
    (by rintro _ ⟨x, rfl⟩; exact open_above x) cover
  have hv (i : I) : ∃ v ∈ V 0, core (left i) ∈ v :=
    mem_sUnion.1 ((hV 0).cover ▸ mem_univ _)
  choose v hvV hv using hv
  have hinj : Injective v := by
    intro i j hij
    obtain ⟨_, ⟨x, rfl⟩, hsub⟩ := (hV 0).refines _ (hvV i)
    exact left_inj (Node.core.inj ((core_min (hsub (hv i))).symm.trans
      (core_min (hsub (hij ▸ hv j)))))
  have htop (i : I) : core (left i) ≤ core (upper ∅) :=
    Or.inr ⟨show (0 : Fin 4) < 3 by decide, Or.inr (Or.inl
      ⟨rfl, show (2 : Fin 4) ≤ 3 by decide, i, symmDiff_bot _⟩)⟩
  have hsub : (univ : Set I) ⊆ v ⁻¹' {w ∈ V 0 | core (upper ∅) ∈ w} := fun i _ ↦
    ⟨hvV i, isOpen_iff.mp ((hV 0).isOpen _ (hvV i)) (htop i) (hv i)⟩
  exact not_countable_univ (((hc _).preimage_of_injOn hinj.injOn).mono hsub)

/-- There is an uncountable set of minimal points without an accumulation point. -/
theorem not_countableExtent : ¬∀ D : Set (Node I), ¬ D.Countable → ∃ x, AccPt x (𝓟 D) := by
  intro h
  let f (i : I) := core (left i)
  have hi : Injective f := fun _ _ he ↦ left_inj (Node.core.inj he)
  obtain ⟨x, hx⟩ := h (range f) fun hc ↦ not_countable_univ
    ((hc.preimage_of_injOn hi.injOn).mono
      (show univ ⊆ f ⁻¹' range f from fun i _ ↦ ⟨i, rfl⟩))
  rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot,
    mem_closure_iff] at hx
  obtain ⟨y, hy, ⟨i, rfl⟩, hne⟩ := hx (Ici x) (open_above _) self_mem_Ici
  exact hne (core_min hy).symm

/-- The same set witnesses failure of limit point compactness. -/
theorem not_limitPointCompact : ¬∀ D : Set (Node I), D.Infinite → ∃ x, AccPt x (𝓟 D) :=
  fun h ↦ not_countableExtent fun D hD ↦ h D fun hf ↦ hD hf.countable

end TopologyByExample.FiniteSubsetOrder.LeafPairs
