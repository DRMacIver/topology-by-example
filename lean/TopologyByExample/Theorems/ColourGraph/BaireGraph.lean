/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Vertical

/-!
# The Baire property of graphs with dense fibres

Project countably many open rectangles to find a base point where
all vertical sections of the given dense open sets are dense.
After selecting one vertical value, use the P-space property to
obtain a common open neighbourhood in the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X D Y : Type*} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace Y]

namespace GraphMap

variable (g : GraphMap X D Y) {A B : Set X}

variable {g}

private theorem projected {V : Set (D × Y)} (h : g.Full)
    (hd : Dense ((fun x ↦ (g.base x, g.value x)) ⁻¹' V))
    {K : Set Y} (hk : IsOpen K) (hn : K.Nonempty) :
    Dense (Prod.fst '' (V ∩ Prod.snd ⁻¹' K)) := by
  refine dense_iff_inter_open.mpr fun H hH hne ↦ ?_
  obtain ⟨y,hy⟩ := hn
  obtain ⟨x,hx,hx'⟩ := h H hH hne y
  have h0 : (g.rect H K).Nonempty :=
    ⟨x,hx,show g.value x ∈ K from hx'.symm ▸ hy⟩
  obtain ⟨z,hz,hz'⟩ := hd.exists_mem_open (g.rect_open hH hk) h0
  exact ⟨_,hz'.1,(g.base z,g.value z),⟨hz,hz'.2⟩,rfl⟩

/-- A graph with all colours dense over a Baire P-space is Baire
when the colour space is Baire and second countable. -/
theorem Full.baire [BaireSpace D] [PSpace D] [SecondCountableTopology Y] [BaireSpace Y]
    (h : g.Full) : BaireSpace X := by
  refine ⟨fun F ho hd ↦ dense_iff_inter_open.mpr ?_⟩
  rintro U hu ⟨x,hx⟩
  obtain ⟨H,K,hH,hK,hx',hs⟩ := g.rectangle hu hx
  choose V hv he using fun n ↦ g.inducing.isOpen_iff.mp (ho n)
  obtain ⟨B,hb,hn,ht⟩ := exists_countable_basis Y
  have := hb.to_subtype
  let W (p : ℕ × B) := Prod.fst '' (V p.1 ∩ Prod.snd ⁻¹' p.2.val)
  have hw (p : ℕ × B) : IsOpen (W p) := isOpenMap_fst _ ((hv p.1).inter
    ((ht.isOpen p.2.property).preimage continuous_snd))
  have hw' (p : ℕ × B) : Dense (W p) := by
    have hn' : p.2.val.Nonempty :=
      ne_empty_iff_nonempty.mp fun h ↦ hn (h ▸ p.2.property)
    exact projected h (by rw [he]; exact hd _) (ht.isOpen p.2.property) hn'
  obtain ⟨d,hd',hdH⟩ := (dense_iInter_of_isOpen hw hw').exists_mem_open hH ⟨_,hx'.1⟩
  let R (n : ℕ) := (fun t ↦ (d,t)) ⁻¹' V n
  have hr (n : ℕ) : IsOpen (R n) := (hv n).preimage (continuous_const.prodMk continuous_id)
  have hr' (n : ℕ) : Dense (R n) := by
    refine dense_iff_inter_open.mpr ?_
    rintro O hO ⟨y,hy⟩
    obtain ⟨T,hT,-,hsub⟩ := ht.exists_subset_of_mem_open hy hO
    obtain ⟨⟨e,t⟩,⟨hm,hm'⟩,heq⟩ := mem_iInter.mp hd' (n,⟨T,hT⟩)
    change e = d at heq
    subst e
    exact ⟨t,hsub hm',hm⟩
  obtain ⟨t,ht',htK⟩ := (dense_iInter_of_isOpen hr hr').exists_mem_open hK ⟨_,hx'.2⟩
  let A (n : ℕ) := (fun z ↦ (z,t)) ⁻¹' V n
  have ha (n : ℕ) : IsOpen (A n) := (hv n).preimage (continuous_id.prodMk continuous_const)
  have ha' : (H ∩ ⋂ n, A n).Nonempty :=
    ⟨d,hdH,mem_iInter.mpr fun n ↦ mem_iInter.mp ht' n⟩
  obtain ⟨z,hz,hz'⟩ := h _ (hH.inter (PSpace.isOpen_iInter _ ha)) ha' t
  refine ⟨z,hs ⟨hz.1,show g.value z ∈ K from hz'.symm ▸ htK⟩,mem_iInter.mpr fun n ↦ ?_⟩
  rw [← he n]
  change (g.base z,g.value z) ∈ V n
  rw [hz']
  exact mem_iInter.mp hz.2 n

end GraphMap

end TopologyByExample.ColourGraph
