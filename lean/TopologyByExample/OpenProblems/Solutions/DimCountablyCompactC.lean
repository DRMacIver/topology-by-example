/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.ParovicenkoConditions
public import Mathlib.Topology.Order.IsLUB

/-!
# A closed map with singleton fibers onto a weakly infinite-dimensional space

For the C-space case of Question 6.1 of V. V. Fedorchuk, *Questions on dimensions
modulo simplicial complexes. II. Infinite-dimensional spaces* (2010), p. 50,
take the identity on the countable ordinals. The space is countably compact.
Of two disjoint closed sets at least one is compact, giving clopen separation.
But the cover by bounded initial segments has no σ-disjoint open refinement.
V. A. Chatyrko records this example in *On factorization theorem for transfinite
dimension dimC* (2000), p. 357.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CountableOrdinals

open QagtPartQ1

private theorem compact_or_compact {A B : Set OmegaOne} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) : IsCompact A ∨ IsCompact B := by
  have compact {S : Set OmegaOne} (hc : IsClosed S) (hs : BddAbove S) : IsCompact S := by
    obtain ⟨b, h⟩ := hs
    exact (OmegaOne.isCompact_Iic b).of_isClosed_subset hc fun _ hx ↦ h hx
  by_cases hA : BddAbove A
  · exact Or.inl (compact ha hA)
  by_cases hB : BddAbove B
  · exact Or.inr (compact hb hB)
  obtain ⟨a, ha', hl⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove hA hB
  have mem {S : Set OmegaOne} (hc : IsClosed S)
      (h : ∀ b < a, ∃ x ∈ S, b < x ∧ x < a) : a ∈ S := by
    have hsup : IsLUB (S ∩ Iio a) a := by
      refine ⟨fun _ hx ↦ hx.2.le, fun b hb ↦ le_of_not_gt fun hba ↦ ?_⟩
      obtain ⟨x, hx, hbx, hxa⟩ := h b hba
      exact hbx.not_ge (hb ⟨hx, hxa⟩)
    obtain ⟨x, hx, _, hxa⟩ := h ⊥ (bot_lt_iff_ne_bot.mpr fun e ↦ ha'.not_isMin (e ▸ isMin_bot))
    exact hc.closure_eq ▸ closure_mono inter_subset_left
      (hsup.mem_closure ⟨x, hx, hxa⟩)
  exact False.elim (disjoint_left.mp hd (mem ha fun b h ↦ (hl b h).1)
    (mem hb fun b h ↦ (hl b h).2))

/-- Any disjoint closed pair on the countable ordinals admits an empty partition. -/
theorem weak : IsWeaklyInfiniteDimensional OmegaOne := by
  intro A B h
  have sep (n : ℕ) : ∃ U V : Set OmegaOne, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      A n ⊆ U ∧ B n ⊆ V ∧ U ∪ V = univ := by
    obtain ⟨ha, hb, hd⟩ := h n
    rcases compact_or_compact ha hb hd with hA | hB
    · obtain ⟨C, hac, hcb⟩ := ClopenPatterns.exists_clopen_between hA hb.isOpen_compl
        (fun _ hx hy ↦ disjoint_left.mp hd hx hy)
      exact ⟨C, (C : Set OmegaOne)ᶜ, C.isClopen.isOpen, C.isClopen.isClosed.isOpen_compl,
        disjoint_compl_right, hac, fun _ hx hy ↦ hcb hy hx, union_compl_self _⟩
    · obtain ⟨C, hbc, hca⟩ := ClopenPatterns.exists_clopen_between hB ha.isOpen_compl
        (fun _ hx hy ↦ disjoint_left.mp hd hy hx)
      exact ⟨(C : Set OmegaOne)ᶜ, C, C.isClopen.isClosed.isOpen_compl, C.isClopen.isOpen,
        disjoint_compl_left, fun _ hx hy ↦ hca hy hx, hbc, compl_union_self _⟩
  choose U V ho hp hd ha hb hu using sep
  refine ⟨U, V, fun n ↦ ⟨ho n, hp n, hd n, ha n, hb n⟩, ?_⟩
  exact eq_empty_of_subset_empty ((iInter_subset _ 0).trans (by rw [hu, compl_univ]))

/-- The cover by bounded initial segments has no σ-disjoint open refinement. -/
theorem not_propertyC : ¬ IsCSpace OmegaOne := by
  intro hc
  have hcov : ⋃₀ range (Iic : OmegaOne → Set OmegaOne) = univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, self_mem_Iic⟩
  obtain ⟨V, hv, hu⟩ := hc (fun _ ↦ range Iic) (fun _ ↦
    ⟨by rintro _ ⟨x, rfl⟩; exact OmegaOne.isOpen_Iic x, hcov⟩)
  have step (x : OmegaOne) : ∃ y, x < y ∧ ∀ n, ∀ W ∈ V n, x ∈ W → y ∉ W := by
    have bound (n : ℕ) : ∃ b : OmegaOne, ∀ W ∈ V n, x ∈ W → W ⊆ Iic b := by
      by_cases hx : x ∈ ⋃₀ V n
      · obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
        obtain ⟨_, ⟨b, rfl⟩, hb⟩ := ((hv n).1 U hU).2
        refine ⟨b, fun W hW hxW ↦ ?_⟩
        have he : U = W := by
          by_contra hn
          exact disjoint_left.mp ((hv n).2 hU hW hn) hxU hxW
        exact he ▸ hb
      exact ⟨x, fun W hW hxW ↦ (hx (mem_sUnion.mpr ⟨W, hW, hxW⟩)).elim⟩
    choose b hb using bound
    obtain ⟨y, hy, hby⟩ := OmegaOne.exists_gt_and_forall_gt x b
    exact ⟨y, hy, fun n W hW hxW hyW ↦ (hby n).not_ge (hb n W hW hxW hyW)⟩
  choose f hf hmiss using step
  let x : ℕ → OmegaOne := Nat.rec ⊥ fun _ a ↦ f a
  have hx : StrictMono x := strictMono_nat_of_lt_succ fun n ↦ hf (x n)
  have ht := tendsto_atTop_ciSup hx.monotone (OmegaOne.bddAbove_of_countable (countable_range x))
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ (⨆ k, x k) : (⨆ k, x k) ∈ ⋃ n, ⋃₀ V n)
  obtain ⟨W, hw, hW⟩ := mem_sUnion.mp hn
  obtain ⟨k, hk⟩ := eventually_atTop.1 (ht.eventually (((hv n).1 W hw).1.mem_nhds hW))
  exact hmiss (x k) n W hw (hk k le_rfl) (hk (k + 1) k.le_succ)

/-- TBE-OP-4047. The identity on the countable ordinals is a counterexample. -/
theorem tbe_op_4047 : ¬ FedorchukClosedCMapOntoWidIsCSpace := by
  intro h
  apply not_propertyC
  refine h OmegaOne OmegaOne id inferInstance inferInstance inferInstance weak continuous_id
    (fun S hs ↦ by rwa [image_id]) Function.surjective_id ?_
  intro y U hu
  let z : ↥((id : OmegaOne → OmegaOne) ⁻¹' {y}) := ⟨y, rfl⟩
  have hall (n : ℕ) : univ ∈ U n := by
    obtain ⟨W, hw, hz⟩ := mem_sUnion.mp ((hu n).2.symm ▸ mem_univ z : z ∈ ⋃₀ U n)
    have he : W = univ := eq_univ_of_forall fun x ↦
      (show z = x from Subtype.ext (show x.val = y from x.property).symm) ▸ hz
    exact he ▸ hw
  refine ⟨fun _ ↦ {univ}, fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · rintro _ rfl
    exact ⟨isOpen_univ, _, hall n, Subset.rfl⟩
  · intro A ha B hb hne
    exact (hne ((mem_singleton_iff.mp ha).trans (mem_singleton_iff.mp hb).symm)).elim
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr
      ⟨0, mem_sUnion.mpr ⟨_, mem_singleton _, mem_univ x⟩⟩

end TopologyByExample.OpenProblems.CountableOrdinals
