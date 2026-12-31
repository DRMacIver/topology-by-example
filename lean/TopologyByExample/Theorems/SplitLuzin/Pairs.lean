/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Projection
public import TopologyByExample.Theorems.SmallDiagonalTests

/-!
# Closure at the diagonal for uncountably many split pairs

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

variable {S : Set ℝ} {A : Set (Twin S)} {P : Set (A × A)}

private theorem around {x : A} (hd : closure P ⊆ (diagonal A)ᶜ) :
    ∃ V : Set A, IsOpen V ∧ x ∈ V ∧
      ∀ p ∈ P, p.1 ∈ V → p.1.val.label = p.2.val.label → p.1.val.label = x.val.label := by
  obtain ⟨U, W, hu, hw, hx, hy, hs⟩ := isOpen_prod_iff.mp
    (isClosed_closure (s := P)).isOpen_compl x x (fun h ↦ hd h rfl)
  obtain ⟨T, ht, he⟩ := isOpen_induced_iff.mp (hu.inter hw)
  have hm : x.val ∈ T := (show x ∈ Subtype.val ⁻¹' T from he.symm ▸ ⟨hx, hy⟩)
  obtain ⟨B, hb, ho, hx', hi⟩ := paired ht hm
  refine ⟨Subtype.val ⁻¹' B, ho.preimage continuous_subtypeVal, hx', ?_⟩
  rintro ⟨a, b⟩ hp ha hab
  by_contra hn
  have h' : b.val ∈ B := by
    have hh := hi a.val ha hn b.val.side
    change a.val.label = b.val.label at hab
    rw [hab] at hh
    exact hh
  have hs' : Subtype.val ⁻¹' B ⊆ U ∩ W := he ▸ preimage_mono hb
  exact hs ⟨(hs' ha).1, (hs' h').2⟩ (subset_closure hp)

variable [LindelofSpace A]

/-- Every uncountable family of pairs with equal label in a Lindelöf
subspace accumulates on the diagonal. -/
theorem few_pairs (hd : closure P ⊆ (diagonal A)ᶜ)
    (hp : ∀ p ∈ P, p.1.val.label = p.2.val.label) : P.Countable := by
  choose V ho hx hv using fun x : A ↦ around (x := x) hd
  obtain ⟨D, hc, hs⟩ := isLindelof_univ.elim_countable_subcover V ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  let E := (fun x : A ↦ x.val.label) '' D
  have he : (Subtype.val ⁻¹' (Twin.label ⁻¹' E) : Set A).Countable :=
    (fibres _ (hc.image _)).preimage Subtype.val_injective
  apply (he.prod he).mono
  intro p hm
  obtain ⟨x, hx, ht⟩ := mem_iUnion₂.mp (hs (mem_univ p.1))
  have hl := hv x p hm ht (hp p hm)
  exact ⟨⟨x, hx, hl.symm⟩, ⟨x, hx, hl.symm.trans (hp p hm)⟩⟩

/-- Ordered pairs in a common label fibre distinguished by a map. -/
def distinguished {Y : Type*} (f : A → Y) :=
  {p : A × A | p.1.val.label = p.2.val.label ∧ f p.1 ≠ f p.2}

/-- A continuous map to any T₁ space with a small diagonal can
distinguish at most countably many twin pairs. -/
theorem countable_distinguished {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    {f : A → Y} (hf : Continuous f) (h : SmallDiagonal Y) : (distinguished f).Countable := by
  let g := Prod.map f f
  let D := distinguished f
  by_cases hu : (g '' D).Countable
  · have aux (p : Y × Y) (hp : p ∈ g '' D) : (D ∩ g ⁻¹' {p}).Countable := by
      refine few_pairs ?_ (fun _ ht ↦ ht.1.1)
      obtain ⟨q, hq, rfl⟩ := hp
      have hc : IsClosed (g ⁻¹' {g q}) := isClosed_singleton.preimage (hf.prodMap hf)
      intro t ht he
      have eq : g t = g q := closure_minimal inter_subset_right hc ht
      have h' : f t.1 = f t.2 := congrArg f (show t.1 = t.2 from he)
      exact hq.2 ((congrArg Prod.fst eq).symm.trans (h'.trans (congrArg Prod.snd eq)))
    apply (hu.biUnion aux).mono
    exact fun q hq ↦ mem_iUnion₂.mpr ⟨g q, mem_image_of_mem _ hq, hq, rfl⟩
  obtain ⟨T, ht, hc, hd⟩ := SmallDiagonal.of_uncountable_projection hf h
    (show D ⊆ g ⁻¹' (diagonal Y)ᶜ from fun _ hp ↦ hp.2) hu
  exact (hc (few_pairs hd fun _ hp ↦ (ht hp).1)).elim

end TopologyByExample.SplitLuzin
