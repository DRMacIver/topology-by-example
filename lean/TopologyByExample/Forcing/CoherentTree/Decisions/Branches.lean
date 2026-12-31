/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Decisions.Binary
public import TopologyByExample.Forcing.CoherentTree.Branchless
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# A cofinal branch gives an uncountable chain

A cofinal branch through the decision tree is generic over the original model.
It therefore answers one unboundedly often. The splitters at those positions form
an uncountable chain in the original tree order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel SouslinPair

namespace SouslinOrder

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X D B r t s b : ZFSet.{u}}

/-- The branch has a positive answer just after this node. -/
private def Yes (b t : ZFSet.{u}) := ∃ s ∈ b, ZFSet.pair (dom t) (zfNat 1) ∈ s

private def yeses (b : ZFSet.{u}) := ZFSet.sep (Yes b) b

private theorem yeses_mem (hb : b ∈ W) : yeses b ∈ W :=
  sep_mem_of_definable (by unfold Yes; zfdef) hb

namespace History

variable (H : History V X D r B) (hb : IsBranch V (decisionTree V X D B) {t | t ∈ b})
include H hb

private theorem unbounded_yes (α) (hα : α ∈ aleph1In V) :
    ∃ t ∈ yeses b, α ⊆ dom t := by
  have hu := H.tree_mem
  have hs := H.souslin
  have hv := trans aleph1In_mem hα
  have he : Definable1 V (fun t ↦ ∃ s ∈ decisionTree V X D B, s ⊆ t ∧ α ⊆ dom s ∧
      ZFSet.pair (dom s) (zfNat 1) ∈ t) := by zfdef
  obtain ⟨t, ht, ⟨s, hu', hst, hd, h⟩, -⟩ :=
    (hb.isGeneric hu hs).meets_definable_denseBelow (hb.isGeneric hu hs).one_mem he
      fun p hp _ ↦ by
        have hp' : p ∈ decisionTree V X D B := hp
        obtain ⟨γ, hγ, hαγ, hγp⟩ := exists_aleph1In_upper hα (mem_tree hp').2.1
        obtain ⟨s, hs', hd, hps⟩ := hs.2.2.2.2.1 p hp γ hγ hγp
        have h' := H.successor hs' (mem_zfNat_two_iff.mpr (.inr rfl))
        exact ⟨_, h', (souslinTreePoset_le_iff hu hs).mpr
          ⟨h', hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ (hps h)⟩, s, hs',
          fun _ h ↦ ZFSet.mem_insert_of_mem _ h, hd.symm ▸ hαγ, ZFSet.mem_insert _ _⟩
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hb.down _ ht _ hu' hst, _, ht, h⟩, hd⟩

private theorem ordered (ht : t ∈ yeses b) (hs : s ∈ yeses b) (hne : t ≠ s) :
    ZFSet.pair (apply r (fibre X D B t)) (apply r (fibre X D B s)) ∈ D ∨
      ZFSet.pair (apply r (fibre X D B s)) (apply r (fibre X D B t)) ∈ D := by
  have aux {t s} (ht : t ∈ yeses b) (hs : s ∈ yeses b) (hle : t ⊆ s) (hne : t ≠ s) :
      ZFSet.pair (apply r (fibre X D B t)) (apply r (fibre X D B s)) ∈ D := by
    obtain ⟨ht, u, hu, htu⟩ := ZFSet.mem_sep.mp ht
    have hs' := hb.subset _ (ZFSet.mem_sep.mp hs).1
    obtain ⟨-, hd, hf⟩ := mem_tree (hb.subset _ ht)
    obtain ⟨hv, hd', hg⟩ := mem_tree hs'
    have hds : dom t ∈ dom s := by
      rcases (isOrdinal_aleph1In.mem hd).mem_trichotomous (isOrdinal_aleph1In.mem hd') with
        h | h | h
      · exact h
      · exact (hne ((restrictBin_of_subset hf hg hle).symm.trans
          (h.symm ▸ restrictBin_eq_self hg))).elim
      exact (ZFSet.mem_irrefl _ (hf.dom_subset hg hle h)).elim
    have hbit : ZFSet.pair (dom t) (zfNat 1) ∈ s := by
      rcases hb.chain _ hu _ (ZFSet.mem_sep.mp hs).1 with h | h
      · exact h htu
      exact hg.mem_of_subset (mem_tree (hb.subset _ hu)).2.2 h hds htu
    have hy := (H.split _ (H.fibre_pow hv) ((H.many_fibre hv).mp (ZFSet.mem_sep.mp hs').2)).1
    have ha := (ZFSet.mem_sep.mp hy).2 _ hds
    rw [H.same _ hd _ hf _ (fibre_anti hf hg hle hy),
      (pair_mem_iff_apply_eq hg hds).mp hbit] at ha
    exact (ha.resolve_left fun h ↦ zfNat_ne_of_ne (m := 1) (n := 0) (by decide) h.1).2
  rcases hb.chain _ (ZFSet.mem_sep.mp ht).1 _ (ZFSet.mem_sep.mp hs).1 with h | h
  exacts [.inl (aux ht hs h hne), .inr (aux hs ht h (fun e ↦ hne e.symm))]

omit hb in
/-- The binary tree stays branchless wherever the original order has no uncountable chains. -/
theorem branchless (hvw : V ⊆ W) (h₁ : aleph1In W = aleph1In V)
    (hd : ThinOrder W X D) : Branchless W (decisionTree V X D B) := by
  intro b hbv hb
  have h : IsBranch V (decisionTree V X D B) {t | t ∈ b} :=
    ⟨hb.subset, hb.chain, hb.down, h₁ ▸ hb.cofinal⟩
  have hX := hvw H.points
  have hr := hvw H.selector_mem
  have hD := hvw H.order
  have hB := hvw H.assignments
  have hy := yeses_mem hbv
  let R (x t : ZFSet.{u}) := ∃ Y ∈ W, Y ⊆ X ∧ (∀ z ∈ X, z ∈ Y ↔ Follows D B t z) ∧
    x = apply r Y
  have hR : Definable2 W R := by unfold R Follows Answer test Apart; zfdef
  have he {x t} (ht : t ∈ yeses b) : R x t ↔ x = apply r (fibre X D B t) := by
    refine ⟨fun ⟨Y, _, hs, hf, hh⟩ ↦ ?_, fun e ↦ ⟨_,
      hvw (H.fibre_mem (mem_tree (h.subset _ (ZFSet.mem_sep.mp ht).1)).1),
      ZFSet.sep_subset, fun z hz ↦ by simp [fibre, hz], e⟩⟩
    have eq : Y = fibre X D B t := ZFSet.ext fun z ↦
      ⟨fun hz ↦ ZFSet.mem_sep.mpr ⟨hs hz, (hf _ (hs hz)).mp hz⟩, fun hz ↦
        (hf _ (ZFSet.mem_sep.mp hz).1).mpr (ZFSet.mem_sep.mp hz).2⟩
    exact eq ▸ hh
  let C := ZFSet.sep (fun x ↦ ∃ t ∈ yeses b, R x t) X
  have hc : C ∈ W := sep_mem_of_definable (by zfdef [hR]) hX
  have hcc : IsCountableIn W C := by
    refine hd.chain _ hc ZFSet.sep_subset fun x hx y hy hne ↦ ?_
    obtain ⟨-, t, ht, ht'⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨-, s, hs, hs'⟩ := ZFSet.mem_sep.mp hy
    obtain rfl := (he ht).mp ht'
    obtain rfl := (he hs).mp hs'
    exact H.ordered h ht hs (fun e ↦ hne (e ▸ rfl))
  have hyc : IsCountableIn W (yeses b) := by
    refine isCountableIn_of_injective hy hc hcc hR (fun t ht ↦ ?_) fun x _ t ht s hs hx hy ↦ ?_
    · have hf := H.fibre_pow (mem_tree (h.subset _ (ZFSet.mem_sep.mp ht).1)).1
      exact ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain H.selector_func hf, _, ht,
        (he ht).mpr rfl⟩, (he ht).mpr rfl⟩
    by_contra hn
    have ho := H.ordered h ht hs hn
    rw [← (he ht).mp hx, ← (he hs).mp hy] at ho
    exact ho.elim (hd.irrefl x) (hd.irrefl x)
  obtain ⟨α, hα, ha⟩ := exists_countable_bound hy hyc (R := fun t i ↦ dom t = i) (by zfdef)
    fun t ht ↦ ⟨_, h₁.symm ▸ (mem_tree (h.subset _ (ZFSet.mem_sep.mp ht).1)).2.1, rfl⟩
  obtain ⟨t, ht, hl⟩ := H.unbounded_yes h _ (h₁ ▸ hα)
  obtain ⟨_, hi, rfl⟩ := ha t ht
  exact ZFSet.mem_irrefl _ (hl hi)

end History

end SouslinOrder

end TopologyByExample.Forcing.CoherentTree
