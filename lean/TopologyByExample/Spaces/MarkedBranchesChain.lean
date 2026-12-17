/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedBranches

/-!
# The countable chain condition for marked branches

For each open set record a finite set of tested array positions, the subset
carrying the distinguished value in a witness, and a dense sequence index
for the ambient product. Equal records allow the witnesses to be combined,
with a width bound obtained by adding the old bounds and the size of the
finite set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.StoneCechNaturals

namespace TopologyByExample.MarkedBranches

variable {X : Type} {p q : X}

private abbrev Code := Finset (ℕ × ℕ) × Finset (ℕ × ℕ) × ℕ

private def Records (d : ℕ → Ambient X) (U : Set (Space p q)) (c : Code) : Prop :=
  ∃ x : Space p q, (∀ i ∈ c.1, x.val.1 i = q ↔ i ∈ c.2.1) ∧
    ∀ z : Space p q,
      (∀ i ∈ c.1, z.val.1 i = if i ∈ c.2.1 then q else (d c.2.2).1 i) →
      (∀ f, z.val.2 f = (d c.2.2).2 f ∨ (z.val.2 f = p ∧ x.val.2 f = p)) →
      z ∈ U

private theorem records [TopologicalSpace X] {d : ℕ → Ambient X} (hd : DenseRange d)
    {U : Set (Space p q)} (ho : IsOpen U) (hn : U.Nonempty) : ∃ c, Records d U c := by
  classical
  obtain ⟨x, hx⟩ := hn
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp ho
  have h : x.val ∈ S := show x ∈ Subtype.val ⁻¹' S by rwa [he]
  obtain ⟨A, ha, B, hb, hsub⟩ := mem_nhds_prod_iff.mp (hs.mem_nhds h)
  obtain ⟨E, a, ha', hE⟩ := isOpen_pi_iff.mp isOpen_interior _
    (mem_interior_iff_mem_nhds.mpr ha)
  obtain ⟨F, b, hb', hF⟩ := isOpen_pi_iff.mp isOpen_interior _
    (mem_interior_iff_mem_nhds.mpr hb)
  obtain ⟨n, hn⟩ := hd.exists_mem_open (s := Set.pi (↑E) a ×ˢ Set.pi (↑F) b)
    ((isOpen_set_pi E.finite_toSet (fun i hi ↦ (ha' i hi).1)).prod
      (isOpen_set_pi F.finite_toSet (fun f hf ↦ (hb' f hf).1)))
    ⟨x.val, fun i hi ↦ (ha' i hi).2, fun f hf ↦ (hb' f hf).2⟩
  let R := E.filter fun i ↦ x.val.1 i = q
  refine ⟨(E, R, n), x, fun i hi ↦ ?_, fun z hz hm ↦ ?_⟩
  · exact ⟨fun e ↦ Finset.mem_filter.mpr ⟨hi, e⟩, fun hi ↦ (Finset.mem_filter.mp hi).2⟩
  · rw [← he]
    apply hsub
    refine ⟨interior_subset (hE ?_), interior_subset (hF ?_)⟩
    · intro i hi
      change z.val.1 i ∈ a i
      rw [hz i hi]
      split
      next hq => exact (Finset.mem_filter.mp hq).2 ▸ (ha' i hi).2
      next => exact hn.1 i hi
    · intro f hf
      change z.val.2 f ∈ b f
      rcases hm f with h | ⟨h, h'⟩
      · rw [h]; exact hn.2 f hf
      · rw [h, ← h']; exact (hb' f hf).2

private theorem overlap {d : ℕ → Ambient X} {U V : Set (Space p q)} {c : Code}
    (hu : Records d U c) (hv : Records d V c) : (U ∩ V).Nonempty := by
  classical
  obtain ⟨x, hx, hU⟩ := hu
  obtain ⟨y, hy, hV⟩ := hv
  let a (i : ℕ × ℕ) :=
    if x.val.1 i = q ∨ y.val.1 i = q then q else if i ∈ c.1 then (d c.2.2).1 i else p
  let b (f : C) := if x.val.2 f = p ∧ y.val.2 f = p then p else (d c.2.2).2 f
  have width : ∃ N, Width p N a := by
    obtain ⟨N, hN⟩ := x.property.1
    obtain ⟨M, hM⟩ := y.property.1
    refine ⟨N + M + c.1.card, fun n ↦ ?_⟩
    obtain ⟨S, hs, hs'⟩ := hN n
    obtain ⟨T, ht, ht'⟩ := hM n
    refine ⟨S ∪ T ∪ c.1.image Prod.snd, ?_, fun k hk ↦ ?_⟩
    · exact Finset.card_union_le _ _ |>.trans (Nat.add_le_add
        ((Finset.card_union_le _ _).trans (Nat.add_le_add hs ht)) Finset.card_image_le)
    by_cases hi : (n, k) ∈ c.1
    · exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨_, hi, rfl⟩)
    apply Finset.mem_union_left
    unfold a at hk
    split at hk
    next h =>
      rcases h with h | h
      · exact Finset.mem_union_left _ (hs' k (h.trans_ne hk))
      · exact Finset.mem_union_right _ (ht' k (h.trans_ne hk))
    next => simp at hk
  have valid : Valid p q (a, b) := by
    intro f hf n
    change b f ≠ p at hf
    have hn : ¬ (x.val.2 f = p ∧ y.val.2 f = p) := fun h ↦ hf (ite_eq_left h)
    change a _ = q
    apply ite_eq_left
    by_cases h : x.val.2 f = p
    · exact Or.inr (y.property.2 f (fun h' ↦ hn ⟨h, h'⟩) n)
    · exact Or.inl (x.property.2 f h n)
  let z : Space p q := ⟨(a, b), width, valid⟩
  have harray (i) (hi : i ∈ c.1) :
      z.val.1 i = if i ∈ c.2.1 then q else (d c.2.2).1 i := by
    change a i = _
    simp [a, hi, hx i hi, hy i hi]
  refine ⟨z, hU _ harray (fun f ↦ ?_), hV _ harray (fun f ↦ ?_)⟩
  · change b f = _ ∨ b f = _ ∧ _
    unfold b
    split
    next h => exact Or.inr ⟨rfl, h.1⟩
    next => exact Or.inl rfl
  · change b f = _ ∨ b f = _ ∧ _
    unfold b
    split
    next h => exact Or.inr ⟨rfl, h.2⟩
    next => exact Or.inl rfl

/-- Marking branches of a separable space preserves the countable chain condition. -/
theorem countableChainCondition [TopologicalSpace X] [SeparableSpace X] (p q : X) :
    ∀ S : Set (Set (Space p q)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have : Nonempty X := ⟨p⟩
  have : SeparableSpace (C → X) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective id Function.injective_id
  obtain ⟨d, hd⟩ := exists_dense_seq (Ambient X)
  intro S hs hpair
  choose c hc using fun s : S ↦ records hd (hs _ s.property).1 (hs _ s.property).2
  apply countable_coe_iff.mp
  refine Function.Injective.countable (f := c) ?_
  intro s t he
  by_contra hn
  have ht : Records d t.val (c s) := he.symm ▸ hc t
  obtain ⟨x, hx, hy⟩ := overlap (hc s) ht
  exact disjoint_left.mp (hpair s.property t.property (fun h ↦ hn (Subtype.ext h))) hx hy

end TopologyByExample.MarkedBranches
