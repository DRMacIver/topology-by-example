/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Saturation

/-!
# Reducing the fibres to a countable family

For each live path choose a height. At a countable limit closed under
this choice, all the active nodes have been assigned smaller heights.
Every path still live at that limit therefore belongs to one of the
chosen fibres. For terminal paths outside the union a common countable
family of basic sets suffices for their local bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H f x a : ZFSet.{u}}

private theorem exists_closed_nodes (hf : f ∈ V) (hfn : ZFSet.IsFunc (branches V) (aleph1In V) f) :
    ∃ a ∈ aleph1In V, ∀ p ∈ nodes V a, apply f p ∈ a := by
  have hr := branches_mem (V := V)
  have hbound (a) (ha : a ∈ aleph1In V) :
      ∃ b ∈ aleph1In V, ∀ p ∈ branches V, dom p ⊆ a → apply f p ∈ b := by
    obtain ⟨b, hb, h⟩ := exists_countable_bound (nodes_mem (trans aleph1In_mem ha))
      (countable_nodes ha) (R := fun p c ↦ c = apply f p) (by zfdef) fun p hp ↦
        ⟨_, apply_mem_codomain hfn (mem_nodes.mp hp).1, rfl⟩
    refine ⟨b, hb, fun p hp hs ↦ ?_⟩
    obtain ⟨c, hc, he⟩ := h p (mem_nodes.mpr ⟨hp, hs⟩)
    exact he ▸ hc
  obtain ⟨C, -, hC, he⟩ := exists_club_closed (M := V)
    (R := fun a b ↦ ∀ p ∈ branches V, dom p ⊆ a → apply f p ∈ b) (by zfdef) hbound
  obtain ⟨a, ha, -⟩ := hC.2.1 _ omega_mem_aleph1In
  have ho := isOrdinal_aleph1In.mem (hC.1 ha)
  obtain ⟨h0, hlim⟩ := he a ha
  refine ⟨a, hC.1 ha, fun p hp ↦ ?_⟩
  obtain ⟨hb, hs⟩ := mem_nodes.mp hp
  obtain ⟨i, hi, hn⟩ := exists_bound_of_finite (finite_dom (mem_branches.mp hb).2.1)
    hs (hC.1 ha) h0 fun j hj ↦ by
      obtain ⟨k, hk, hjk, -⟩ := hlim j hj
      exact ⟨k, hk, hjk⟩
  obtain ⟨j, hj, -, k, hk, h⟩ := hlim i hi
  exact ho.isTransitive.mem_trans (h p hb hn) (ho.isTransitive.mem_trans hk hj)

private theorem node_of_unbounded (hx : Path V x) (ha : a ∈ aleph1In V) (hd : ¬ dom x ⊆ a) :
    restrict x a ∈ nodes V a := by
  have hm := trans aleph1In_mem ha
  have ho := isOrdinal_aleph1In (M := V)
  have he : ∃ b ∈ dom x, b ∉ a := by
    by_contra! hn
    exact hd fun _ hb ↦ hn _ hb
  obtain ⟨b, hb, hn⟩ := he
  have hs : a ⊆ b := by
    have ho' := ho.mem (hx.dom_sub hb)
    rcases (ho.mem ha).mem_trichotomous ho' with h | rfl | h
    exacts [ho'.subset_of_mem h, subset_rfl, (hn h).elim]
  refine mem_nodes.mpr ⟨mem_branches.mpr ⟨hx.initial hm, (hx.prior _ hb).mono ?_⟩, ?_⟩
  · intro z hz
    obtain ⟨hz, c, hc, he⟩ := mem_restrict.mp hz
    exact mem_restrict.mpr ⟨hz, c, hs hc, he⟩
  rw [dom_restrict]
  exact fun _ hz ↦ (ZFSet.mem_inter.mp hz).2

/-- Countably many chosen fibres suffice outside a set with a countable base. -/
theorem Splits.cut (h : Splits V H (aleph1In V)) :
    ∀ f ∈ V, ZFSet.IsFunc (branches V) (aleph1In V) f →
    ∃ E ∈ V, E ⊆ branches V ∧ IsCountableIn V E ∧
      ∃ C ∈ V, C ⊆ base V H (aleph1In V) ∧ IsCountableIn V C ∧
        ∀ x ∈ ends V, (∃ p ∈ E, (space V H).At p (apply f p) x) ∨
          ∀ b ∈ base V H (aleph1In V), x ∈ b → ∃ c ∈ C, x ∈ c ∧ c ⊆ b := by
  intro f hf hfn
  obtain ⟨a, ha, hcl⟩ := exists_closed_nodes hf hfn
  have haV := trans aleph1In_mem ha
  have hs := isOrdinal_aleph1In.subset_of_mem ha
  refine ⟨_, nodes_mem haV, fun _ hp ↦ (mem_nodes.mp hp).1, countable_nodes ha,
    _, base_mem h.mem haV, base_mono h.mem haV aleph1In_mem hs, countable_base h.mem ha,
    fun x hx ↦ ?_⟩
  by_cases hd : dom x ⊆ a
  · exact .inr fun _ hb ↦ h.at_terminal hx ha hd hb
  have hp := node_of_unbounded (mem_ends.mp hx).1 ha hd
  have hm := hcl _ hp
  exact .inl ⟨_, hp, at_iff.mpr ⟨(mem_nodes.mp hp).1, hs hm, hx,
    (restrict_restrict_of_subset ((isOrdinal_aleph1In.mem ha).subset_of_mem hm)).symm⟩⟩

end TopologyByExample.Forcing.Tracked
