/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecMartin.Decisions

/-!
# Coherent open decisions along the first uncountable ordinal

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecMartin

open Cardinal SetTheory

variable {X : Type} [TopologicalSpace X] {R : Set X}

private structure Condition (R : Set X) where
  val : Set X
  sub : val ⊆ R
  open_val : IsOpen val
  witness : val.Nonempty

private instance : Preorder (Condition R) where
  le p q := q.val ⊆ p.val
  le_refl _ := Subset.rfl
  le_trans _ _ _ h k := Subset.trans k h

private theorem compatible (p q : Condition R) (h : (p.val ∩ q.val).Nonempty) :
    Compatible p q :=
  ⟨⟨p.val ∩ q.val, inter_subset_left.trans p.sub, p.open_val.inter q.open_val, h⟩,
    inter_subset_left, inter_subset_right⟩

private theorem chain
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : CCC (Condition R) := by
  intro S hS
  have hi : InjOn Condition.val S := by
    intro p hp q hq he
    by_contra hn
    exact hS _ hp _ hq hn ⟨q, he.ge, le_rfl⟩
  apply countable_of_injective_of_countable_image hi
  apply hc
  · rintro _ ⟨p, -, rfl⟩
    exact ⟨p.open_val, p.witness⟩
  · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hn
    exact disjoint_left.mpr fun x hx hy ↦ hS _ hp _ hq (fun he ↦ hn (he ▸ rfl))
      (compatible p q ⟨x, hx, hy⟩)

/-- Choose pairwise intersecting open regions in R, deciding all tests
through stage α on the region chosen for α. -/
theorem coherent (hm : MartinsAxiomKappa ℵ₁)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    (ht : ∀ D : Set X, IsNowhereDense D → D.Countable)
    (hr : IsOpen R) (he : R.Nonempty)
    (hs : ∀ V ⊆ R, IsOpen V → V.Nonempty → ¬ V.Countable)
    (U : OmegaOne → Set X) (hu : ∀ i, IsOpen (U i)) :
    ∃ W : OmegaOne → Set X, (∀ i, W i ⊆ R) ∧ (∀ i, IsOpen (W i)) ∧
      (∀ i j, (W i ∩ W j).Nonempty) ∧ ∀ i j, j ≤ i → Decides (W i) (U j) := by
  have : Nonempty (Condition R) := ⟨⟨R, Subset.rfl, hr, he⟩⟩
  let D (i : OmegaOne) := {p : Condition R | ∀ j ≤ i, Decides p.val (U j)}
  have hd : ∀ d ∈ range D, IsCofinal d := by
    rintro _ ⟨i, rfl⟩ p
    have : Countable (Iic i) := (OmegaOne.countable_Iic i).to_subtype
    obtain ⟨V, hV, ho, hn, h⟩ := decide_open hm hc ht
      (fun j : Iic i ↦ U j) (fun _ ↦ hu _) p.open_val (hs _ p.sub p.open_val p.witness)
    exact ⟨⟨V, hV.trans p.sub, ho, hn⟩, fun j hj ↦ h ⟨j, hj⟩, hV⟩
  obtain ⟨G, ⟨-, dir, -⟩, hit⟩ := (martinsAxiomKappa_iff_cofinal ℵ₁).mp hm _
    (chain hc) _ hd (mk_range_le.trans cardinal.le)
  choose p hp hp' using fun i ↦ hit _ (mem_range_self i)
  refine ⟨fun i ↦ (p i).val, fun i ↦ (p i).sub, fun i ↦ (p i).open_val,
    fun i j ↦ ?_, fun i ↦ hp' i⟩
  obtain ⟨r, -, hi, hj⟩ := dir _ (hp i) _ (hp j)
  obtain ⟨x, hx⟩ := r.witness
  exact ⟨x, hi hx, hj hx⟩

end TopologyByExample.NodecMartin
