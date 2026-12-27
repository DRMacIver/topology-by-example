/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.FiniteCellularity
import Mathlib.Tactic.TypeStar

/-!
# Compact witnesses and finite cellularity

In anticompact spaces the weak condition forces a single point to
belong to infinitely many terms. A converse uses the Baire property
and the finitely many irreducible components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace WeaklyCompactBoundedSpace

/-- Anticompactness reduces the compact witness to a point occurring infinitely often. -/
theorem point [AnticompactSpace X] (h : WeaklyCompactBoundedSpace X)
    {U : ℕ → Set X} (ho : ∀ n, IsOpen (U n)) (hn : ∀ n, (U n).Nonempty) :
    ∃ x, ∃ᶠ n in atTop, x ∈ U n := by
  obtain ⟨K, hk, hm⟩ := h U ho hn
  have he : ∃ᶠ n in atTop, ∃ x ∈ K, x ∈ U n :=
    hm.mono fun _ ⟨x, hx, hk⟩ ↦ ⟨x, hk, hx⟩
  obtain ⟨x, -, hx⟩ := ((AnticompactSpace.finite_of_isCompact _ hk).frequently_exists).mp he
  exact ⟨x, hx⟩

/-- Anticompact weakly compact-bounded spaces have only finitely many regular opens. -/
theorem regularOpens [AnticompactSpace X] (h : WeaklyCompactBoundedSpace X) :
    CountablyManyRegularOpenSets X := by
  apply NoCellularSequence.countablyManyRegularOpenSets
  intro U ho hn hd
  obtain ⟨x, hx⟩ := h.point ho hn
  obtain ⟨n, hm⟩ := hx.exists
  obtain ⟨k, hk, hh⟩ := frequently_atTop'.mp hx n
  exact disjoint_left.mp (hd hk.ne) hm hh

/-- A point recurring in the finite initial intersections witnesses the Baire property. -/
theorem baire [AnticompactSpace X] (h : WeaklyCompactBoundedSpace X) : BaireSpace X := by
  refine ⟨fun D ho hd ↦ dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
  let V (n : ℕ) : Set X := Nat.rec U (fun i S ↦ S ∩ D i) n
  have hv (n : ℕ) : IsOpen (V n) ∧ (V n).Nonempty := by
    induction n with
    | zero => exact ⟨hu, hn⟩
    | succ n ih =>
      exact ⟨ih.1.inter (ho n), (hd n).inter_open_nonempty _ ih.1 ih.2⟩
  have ha : Antitone V := antitone_nat_of_succ_le fun _ ↦ inter_subset_left
  obtain ⟨x, hx⟩ := h.point (fun n ↦ (hv n).1) (fun n ↦ (hv n).2)
  have hh (n : ℕ) : x ∈ V n := by
    obtain ⟨k, hk, hm⟩ := frequently_atTop.mp hx n
    exact ha hk hm
  exact ⟨x, hh 0, mem_iInter.mpr fun n ↦ (show x ∈ V n ∩ D n from hh (n + 1)).2⟩

end WeaklyCompactBoundedSpace

namespace CompactBoundedSpace

/-- One point of the component belongs to all terms of the sequence that meet it. -/
private theorem point_of_component [BaireSpace X] (hf : (irreducibleComponents X).Finite)
    {U : ℕ → Set X} (ho : ∀ n, IsOpen (U n)) (Z : irreducibleComponents X) :
    ∃ x : X, ∀ n, (Z.val ∩ U n).Nonempty → x ∈ U n := by
  classical
  let G := (⋃₀ (irreducibleComponents X \ {Z.val}))ᶜ
  have hg : IsOpen G := (hf.sdiff.isClosed_sUnion fun W hw ↦
    isClosed_of_mem_irreducibleComponents W hw.1).isOpen_compl
  have he : closure G = Z.val :=
    closure_sUnion_irreducibleComponents_sdiff_singleton hf Z.val Z.property
  have hs : G ⊆ Z.val := subset_closure.trans he.subset
  have hn : G.Nonempty := by
    obtain ⟨x, hx⟩ := Z.property.1.1
    have hx' : x ∈ closure G := he.symm ▸ hx
    exact mem_closure_iff.mp hx' _ isOpen_univ (mem_univ x) |>.mono inter_subset_right
  let I := {n | (Z.val ∩ U n).Nonempty}
  let D (i : I) := U i.val ∪ Z.valᶜ
  have hd (i : I) : Dense (D i) := by
    refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
    by_cases h : (Z.val ∩ V).Nonempty
    · obtain ⟨x, -, hx, hx'⟩ := Z.property.1.2 V (U i.val) hv (ho _) h i.property
      exact ⟨x, hx, .inl hx'⟩
    obtain ⟨x, hx⟩ := hn
    exact ⟨x, hx, .inr fun hz ↦ h ⟨x, hz, hx⟩⟩
  have hd' : Dense (⋂ i, D i) := dense_iInter_of_isOpen
    (fun i ↦ (ho i.val).union (isClosed_of_mem_irreducibleComponents _ Z.property).isOpen_compl)
    hd
  obtain ⟨x, hx, hh⟩ := hd'.inter_open_nonempty G hg hn
  exact ⟨x, fun n h ↦ (mem_iInter.mp hh (⟨n, h⟩ : I)).resolve_right fun hc ↦ hc (hs hx)⟩

/-- In a Baire space of finite cellularity one finite set meets the whole sequence. -/
theorem of_baire [BaireSpace X] [hc : CountablyManyRegularOpenSets X] :
    CompactBoundedSpace X := by
  intro U ho hn
  have hf := countablyManyRegularOpenSets_iff_components.mp hc
  have : Finite (irreducibleComponents X) := hf.to_subtype
  choose x hx using point_of_component hf ho
  refine ⟨range x, (finite_range x).isCompact, fun n ↦ ?_⟩
  obtain ⟨y, hy⟩ := hn n
  let Z : irreducibleComponents X :=
    ⟨irreducibleComponent y, irreducibleComponent_mem_irreducibleComponents y⟩
  exact ⟨x Z, hx Z n ⟨y, mem_irreducibleComponent, hy⟩, mem_range_self Z⟩

end CompactBoundedSpace

end TopologyByExample
