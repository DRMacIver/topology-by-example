/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Family

/-!
# Clopen cuts in the contact graph

A connected component of a restricted union that touches two members gives a
walk between them inside that union. Thus separation by connected components
in the original space supplies the clopen cut in the compact vertex space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058.Family

variable {X V : Type} [MetricSpace X] [TopologicalSpace V]

private theorem partition {A B Z : Set X} (hz : IsCompact Z)
    (ha : IsClosed A) (hb : IsClosed B) (haz : A ⊆ Z) (hbz : B ⊆ Z)
    (hn : ∀ K ⊆ Z, IsCompact K → IsConnected K → (K ∩ A).Nonempty → ¬ (K ∩ B).Nonempty) :
    ∃ U W : Set X, IsClosed U ∧ IsClosed W ∧ Disjoint U W ∧ A ⊆ U ∧ B ⊆ W ∧ Z ⊆ U ∪ W := by
  let : CompactSpace Z := isCompact_iff_compactSpace.mp hz
  let q : Z → ConnectedComponents Z := ConnectedComponents.mk
  have hq : Continuous q := ConnectedComponents.continuous_coe
  let M (T : Set X) := q '' (Subtype.val ⁻¹' T)
  have hma : IsClosed (M A) := ((ha.preimage continuous_subtypeVal).isCompact.image hq).isClosed
  have hmb : IsClosed (M B) := ((hb.preimage continuous_subtypeVal).isCompact.image hq).isClosed
  have hsub : M A ⊆ (M B)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    have hyx : y ∈ connectedComponent x := ConnectedComponents.coe_eq_coe'.mp he
    exact hn (Subtype.val '' connectedComponent x) (by rintro _ ⟨z, _, rfl⟩; exact z.property)
      (isClosed_connectedComponent.isCompact.image continuous_subtypeVal)
      (isConnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
      ⟨x.val, ⟨x, mem_connectedComponent, rfl⟩, hx⟩ ⟨y.val, ⟨y, hyx, rfl⟩, hy⟩
  obtain ⟨C, hc, hac, hbc⟩ := exists_clopen_of_closed_subset_open hma hmb.isOpen_compl hsub
  refine ⟨Subtype.val '' (q ⁻¹' C), Subtype.val '' (q ⁻¹' Cᶜ),
    ((hc.isClosed.preimage hq).isCompact.image continuous_subtypeVal).isClosed,
    ((hc.compl.isClosed.preimage hq).isCompact.image continuous_subtypeVal).isClosed,
    ?_, ?_, ?_, ?_⟩
  · apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact hy ((Subtype.ext he : y = x).symm ▸ hx)
  · exact fun x hx ↦ ⟨⟨x, haz hx⟩, hac ⟨⟨x, haz hx⟩, hx, rfl⟩, rfl⟩
  · exact fun y hy ↦ ⟨⟨y, hbz hy⟩, fun e ↦ hbc e ⟨⟨y, hbz hy⟩, hy, rfl⟩, rfl⟩
  · intro x hx
    by_cases h : q ⟨x, hx⟩ ∈ C
    · exact .inl ⟨⟨x, hx⟩, h, rfl⟩
    · exact .inr ⟨⟨x, hx⟩, h, rfl⟩

variable [CompactSpace X] [CompactSpace V] [T2Space V] [TotallySeparatedSpace V]

/-- A finite connected union suffices to join two members in any closed
connected union that contains them. -/
theorem finite_inside (d : Family X V) (hX : IsDendroid X)
    {B : Set V} (hb : IsClosed B) (hcb : IsConnected (d.body B)) (v w : V)
    (hv : v ∈ B) (hw : w ∈ B) :
    ∃ A ⊆ B, A.Finite ∧ IsConnected (d.body A) ∧ v ∈ A ∧ w ∈ A := by
  obtain ⟨A, ha, hc, h₁, h₂⟩ := d.finite_connection hX v w
  refine ⟨A ∩ B, inter_subset_right, ha.subset inter_subset_left, ?_, ⟨h₁, hv⟩, ⟨h₂, hw⟩⟩
  refine ⟨(d.conn v).nonempty.mono (subset ⟨h₁, hv⟩), ?_⟩
  rw [← inter_body (hereditary hX) ha hb hc hcb ⟨v, h₁, hv⟩]
  exact hereditary hX _ _ (d.compact ha.isClosed) hc.isPreconnected (d.compact hb)
    hcb.isPreconnected

/-- Closed unions containing a root and an endpoint contain all unavoidable vertices. -/
theorem required_closed (d : Family X V) (hX : IsDendroid X)
    {B : Set V} (hb : IsClosed B) (hcb : IsConnected (d.body B)) {o x y : V}
    (ho : o ∈ B) (hx : x ∈ B) (hy : d.required o y x) : y ∈ B := by
  obtain ⟨A, hsub, ha, hc, h₁, h₂⟩ := d.finite_inside hX hb hcb o x ho hx
  exact hsub (hy A ha hc h₁ h₂)

/-- Clopen cuts detect disconnection in every clopen induced contact graph. -/
theorem cuts (d : Family X V) (hX : IsDendroid X) (o : V) : (d.graph o).Cuts := by
  intro A B W ha hb hw haw hbw h
  have ha' : A ⊆ Wᶜ := fun _ e ↦ disjoint_left.mp haw e
  have hb' : B ⊆ Wᶜ := fun _ e ↦ disjoint_left.mp hbw e
  have hn (K : Set X) (hs : K ⊆ d.body (Wᶜ)) (hk : IsCompact K) (hkc : IsConnected K)
      (h₁ : (K ∩ d.body A).Nonempty) (h₂ : (K ∩ d.body B).Nonempty) : False := by
    obtain ⟨x, hx, hxa⟩ := h₁
    obtain ⟨y, hy, hyb⟩ := h₂
    obtain ⟨a, hax, hda⟩ := mem.mp hxa
    obtain ⟨b, hby, hdb⟩ := mem.mp hyb
    obtain ⟨L, hsub, hl, hc, hal, hbl⟩ := d.finite_inside hX
      (d.closed_hits hw.compl.isClosed hk.isClosed) (d.connected_hits hkc hs) a b
      ⟨ha' hax, x, hda, hx⟩ ⟨hb' hby, y, hdb, hy⟩
    obtain ⟨n, p, hp, he, hp'⟩ := walk_of_connected hl hc hal hbl o
    obtain ⟨i, hi, hwi⟩ := h a hax n p hp (he.symm ▸ hby)
    exact (hsub (hp' i hi)).1 hwi
  obtain ⟨U, T, hu, ht, hut, hau, hbt, hcov⟩ := partition (d.compact hw.compl.isClosed)
    (d.compact ha).isClosed (d.compact hb).isClosed (mono ha') (mono hb') hn
  let L := d.hits Wᶜ U
  have hl : IsClosed L := d.closed_hits hw.compl.isClosed hu
  have sub (v : V) (hv : v ∈ L) : d.D v ⊆ U := by
    intro x hx
    rcases hcov (subset hv.1 hx) with hxu | hxt
    · exact hxu
    obtain ⟨z, _, hzu, hzt⟩ :=
      isPreconnected_closed_iff.mp (d.conn v).isPreconnected U T hu ht
        ((subset hv.1).trans hcov) hv.2 ⟨x, hx, hxt⟩
    exact (disjoint_left.mp hut hzu hzt).elim
  have hc : Lᶜ = W ∪ d.hits Wᶜ T := by
    ext v
    constructor
    · intro hv
      by_cases e : v ∈ W
      · exact .inl e
      obtain ⟨x, hx⟩ := (d.conn v).nonempty
      exact .inr ⟨e, x, hx, (hcov (subset (show v ∈ Wᶜ from e) hx)).resolve_left
        fun he ↦ hv ⟨e, x, hx, he⟩⟩
    · rintro (hv | ⟨_, x, hx, hxt⟩) hv'
      · exact hv'.1 hv
      exact disjoint_left.mp hut (sub v hv' hx) hxt
  refine ⟨L, ⟨hl, isClosed_compl_iff.mp ?_⟩, ?_, ?_, ?_⟩
  · rw [hc]
    exact hw.isClosed.union (d.closed_hits hw.compl.isClosed ht)
  · intro v hv
    obtain ⟨x, hx⟩ := (d.conn v).nonempty
    exact ⟨ha' hv, x, hx, hau (subset hv hx)⟩
  · apply disjoint_left.mpr
    intro v hv hv'
    obtain ⟨x, hx⟩ := (d.conn v).nonempty
    exact disjoint_left.mp hut (sub v hv' hx) (hbt (subset hv hx))
  · rintro v hv w hww ⟨x, hx, hy⟩
    exact ⟨fun h₁ ↦ ⟨hww, x, hy, sub _ h₁ hx⟩, fun h₂ ↦ ⟨hv, x, hx, sub _ h₂ hy⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0058.Family
