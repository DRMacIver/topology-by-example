/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.LocalPiBaseCriteria
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.CompactHausdorffCore
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.TypeStar

/-!
# Locally finite layers from covers of finite order at each point

For an open cover and a family meeting each cover member countably, number
the sets meeting each cover member. Bounds on the numbers suffice to split
each set into locally finite layers at every point of finite order. In a
submetacompact space this applies to every locally countable family. For
isolated singletons this gives a π-base under the local chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace SubmetacompactSpace

/-- Refine each set at every point of finite order in an open cover whose
members meet only countably many of the sets. -/
theorem layers_at_finite_order {V B : Set (Set X)}
    (ho : ∀ v ∈ V, IsOpen v) (hc : ⋃₀ V = univ)
    (hl : ∀ v ∈ V, {b ∈ B | (b ∩ v).Nonempty}.Countable) :
    ∃ L : ℕ → Set (Set X), (∀ n, LocallyFinite (fun s : L n ↦ s.val)) ∧
      ∀ x : X, {v ∈ V | x ∈ v}.Finite → ∀ b ∈ B, x ∈ b →
        ∃ s ∈ ⋃ n, L n, x ∈ s ∧ s ⊆ b := by
  choose! number hinj using fun v hv ↦ countable_iff_exists_injOn.mp (hl v hv)
  let piece (k : ℕ) (b : B) := {x ∈ b.val | ∀ v ∈ V, x ∈ v → number v b.val ≤ k}
  have hf (k : ℕ) : LocallyFinite (piece k) := by
    intro x
    obtain ⟨v, hv, hx⟩ := Refinements.member hc x
    refine ⟨v, (ho v hv).mem_nhds hx, (finite_le_nat k).of_injOn
      (f := fun b : B ↦ number v b.val) ?_ ?_⟩
    · rintro b ⟨y, hy, hyv⟩
      exact hy.2 v hv hyv
    rintro b ⟨y, hy, hyv⟩ c ⟨z, hz, hzv⟩ he
    exact Subtype.ext (hinj v hv ⟨b.property, y, hy.1, hyv⟩ ⟨c.property, z, hz.1, hzv⟩ he)
  refine ⟨fun k ↦ range (piece k), fun k ↦ (hf k).on_range, fun x hx b hb hxb ↦ ?_⟩
  obtain ⟨k, hk⟩ := (hx.image fun v ↦ number v b).bddAbove
  exact ⟨piece k ⟨b, hb⟩, mem_iUnion.mpr ⟨k, mem_range_self _⟩,
    ⟨hxb, fun v hv hxv ↦ hk (mem_image_of_mem _ ⟨hv, hxv⟩)⟩, fun _ h ↦ h.1⟩

variable [SubmetacompactSpace X]

/-- A σ-locally finite family refining every member of a locally countable
family at each of its points. -/
theorem locallyFinite_refinement {B : Set (Set X)}
    (hl : ∀ x, ∃ t ∈ 𝓝 x, {b ∈ B | (b ∩ t).Nonempty}.Countable) :
    ∃ L : ℕ → Set (Set X), (∀ n, LocallyFinite (fun s : L n ↦ s.val)) ∧
      ∀ b ∈ B, ∀ x ∈ b, ∃ s ∈ ⋃ n, L n, x ∈ s ∧ s ⊆ b := by
  let U := {u : Set X | IsOpen u ∧ {b ∈ B | (b ∩ u).Nonempty}.Countable}
  have hc : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨t, ht, h⟩ := hl x
    refine mem_sUnion.mpr ⟨interior t, ⟨isOpen_interior, h.mono ?_⟩,
      mem_interior_iff_mem_nhds.mpr ht⟩
    exact fun _ hb ↦ ⟨hb.1, hb.2.mono (inter_subset_inter_right _ interior_subset)⟩
  obtain ⟨V, hv, hf⟩ := (‹SubmetacompactSpace X›).refineCover U (fun _ h ↦ h.1) hc
  have hm (n : ℕ) (v) (h : v ∈ V n) : {b ∈ B | (b ∩ v).Nonempty}.Countable := by
    obtain ⟨u, hu, hs⟩ := (hv n).refines v h
    refine hu.2.mono ?_
    exact fun _ hb ↦ ⟨hb.1, hb.2.mono (inter_subset_inter_right _ hs)⟩
  choose L hL hs using fun n ↦ layers_at_finite_order (hv n).isOpen (hv n).cover (hm n)
  refine ⟨fun i ↦ L i.unpair.1 i.unpair.2, fun _ ↦ hL _ _, fun b hb x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := hf x
  obtain ⟨s, h, hxs, hsb⟩ := hs n x hn b hb hx
  obtain ⟨k, hk⟩ := mem_iUnion.mp h
  exact ⟨s, mem_iUnion.mpr ⟨n.pair k, by simpa only [Nat.unpair_pair]⟩, hxs, hsb⟩

/-- Singletons of a set that meets suitable neighbourhoods countably form
a σ-locally finite family in the ambient space. -/
theorem singleton_layers {D : Set X} (h : ∀ x, ∃ t ∈ 𝓝 x, (D ∩ t).Countable) :
    ∃ L : ℕ → Set (Set X), (⋃ n, L n) = (fun d ↦ ({d} : Set X)) '' D ∧
      ∀ n, LocallyFinite (fun s : L n ↦ s.val) := by
  let B := (fun d ↦ ({d} : Set X)) '' D
  have hl (x : X) : ∃ t ∈ 𝓝 x, {b ∈ B | (b ∩ t).Nonempty}.Countable := by
    obtain ⟨t, ht, hc⟩ := h x
    refine ⟨t, ht, (hc.image fun d ↦ ({d} : Set X)).mono ?_⟩
    rintro _ ⟨⟨d, hd, rfl⟩, y, hy, hyt⟩
    exact ⟨d, ⟨hd, (mem_singleton_iff.mp hy) ▸ hyt⟩, rfl⟩
  obtain ⟨L, hf, hs⟩ := locallyFinite_refinement hl
  refine ⟨fun n ↦ L n ∩ B, Subset.antisymm (iUnion_subset fun _ ↦ inter_subset_right) ?_,
    fun n ↦ (hf n).comp_injective (inclusion_injective inter_subset_left)⟩
  rintro _ ⟨d, hd, rfl⟩
  have hb : {d} ∈ B := mem_image_of_mem _ hd
  obtain ⟨s, h, hx, hsub⟩ := hs _ hb d rfl
  obtain rfl : s = {d} := hsub.antisymm (singleton_subset_iff.mpr hx)
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact mem_iUnion.mpr ⟨n, hn, hb⟩

end SubmetacompactSpace

variable [SubmetacompactSpace X]

/-- Under the local chain condition the isolated singletons are locally
countable and hence form a σ-locally finite π-base when dense. -/
theorem DenseIsolatedPoints.sigmaLocallyFinitePiBase_of_submetacompact
    [LocallyCCCSpace X] (h : DenseIsolatedPoints X) : SigmaLocallyFinitePiBase X := by
  let D := {x : X | IsOpen ({x} : Set X)}
  let f := fun x : X ↦ ({x} : Set X)
  have hl (x : X) : ∃ t ∈ 𝓝 x, (D ∩ t).Countable := by
    obtain ⟨U, ho, hx, hc⟩ := LocallyCCCSpace.exists_open x
    have hp : (f '' D).PairwiseDisjoint id := by
      rintro _ ⟨a, _, rfl⟩ _ ⟨b, _, rfl⟩ hne
      exact disjoint_singleton.mpr (fun h ↦ hne (h ▸ rfl))
    have hm := countable_setOf_preimage_nonempty_of_ccc continuous_subtypeVal hc
      (by rintro _ ⟨a, ha, rfl⟩; exact ha) hp
    have hi : Function.Injective f := fun _ _ he ↦ singleton_eq_singleton_iff.mp he
    refine ⟨U, ho.mem_nhds hx, (hm.preimage hi).mono ?_⟩
    exact fun d hd ↦ ⟨mem_image_of_mem _ hd.1, ⟨d, hd.2⟩, rfl⟩
  obtain ⟨L, he, hf⟩ := SubmetacompactSpace.singleton_layers hl
  refine ⟨L, ?_, hf⟩
  rw [he]
  constructor
  · rintro _ ⟨d, hd, rfl⟩
    exact ⟨hd, singleton_nonempty d⟩
  intro U ho hn
  obtain ⟨x, hx, hi⟩ := DenseIsolatedPoints.iff.mp h U ho hn
  exact ⟨_, mem_image_of_mem _ (show x ∈ D from hi), singleton_subset_iff.mpr hx⟩

/-- Refine each layer of a σ-locally countable basis separately. -/
theorem HasSigmaLocallyCountableBase.network_of_submetacompact
    (h : HasSigmaLocallyCountableBase X) : SigmaLocallyFiniteNetwork X := by
  obtain ⟨B, hb, hc⟩ := h
  choose L hl hs using fun n ↦ SubmetacompactSpace.locallyFinite_refinement (hc n)
  refine ⟨fun i ↦ L i.unpair.1 i.unpair.2, ?_, fun _ ↦ hl _ _⟩
  intro x U ho hx
  obtain ⟨b, h, hxb, hbu⟩ := hb.exists_subset_of_mem_open hx ho
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  obtain ⟨s, h, hxs, hsb⟩ := hs n b hn x hxb
  obtain ⟨k, hk⟩ := mem_iUnion.mp h
  exact ⟨s, mem_iUnion.mpr ⟨n.pair k, by simpa only [Nat.unpair_pair]⟩, hxs, hsb.trans hbu⟩

omit [SubmetacompactSpace X] in
/-- Take networks on the finite-order part of each cover member. There
each member meets countably many other members of the cover. -/
private theorem network_at_finite_order {V : Set (Set X)}
    (ho : ∀ v ∈ V, IsOpen v) (hc : ⋃₀ V = univ) (hn : ∀ v ∈ V, CountableNetwork v) :
    ∃ L : ℕ → Set (Set X), (∀ n, LocallyFinite (fun s : L n ↦ s.val)) ∧
      ∀ x : X, {v ∈ V | x ∈ v}.Finite → ∀ U, IsOpen U → x ∈ U →
        ∃ s ∈ ⋃ n, L n, x ∈ s ∧ s ⊆ U := by
  let S := {x : X | {v ∈ V | x ∈ v}.Finite}
  let A (i : V) := i.val ∩ S
  have ha (i : V) : CountableNetwork (A i) := by
    have := hn _ i.property
    exact CountableNetwork.of_isInducing
      (IsEmbedding.inclusion (show A i ⊆ i.val from inter_subset_left)).isInducing
  choose N hcount hN using fun i ↦ (ha i).out
  let B (i : V) := (Subtype.val '' ·) '' N i
  have limited (v : Set X) (hv : v ∈ V) :
      {b ∈ ⋃ i, B i | (b ∩ v).Nonempty}.Countable := by
    let i : V := ⟨v, hv⟩
    have := ha i
    have := CountableNetwork.hereditarilySeparable (X := A i)
    have : SeparableSpace (A i) := CompactHausdorff.hereditarilySeparable_separable
    obtain ⟨D, hd, hdense⟩ := exists_countable_dense (A i)
    have ht : {j : V | (A i ∩ j.val).Nonempty}.Countable := by
      refine ((hd.biUnion fun x _ ↦ x.property.2.countable).preimage
        Subtype.val_injective).mono ?_
      rintro j ⟨y, hy, hyj⟩
      obtain ⟨z, hz, hzD⟩ := hdense.inter_open_nonempty _
        ((ho _ j.property).preimage continuous_subtypeVal) ⟨⟨y, hy⟩, hyj⟩
      exact mem_iUnion₂.mpr ⟨z, hzD, j.property, hz⟩
    have hb (j) : (B j).Countable := (hcount j).image _
    refine (ht.biUnion fun j _ ↦ hb j).mono ?_
    rintro b ⟨hb, x, hx, hxv⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hb
    refine mem_iUnion₂.mpr ⟨j, ?_, hj⟩
    obtain ⟨s, _, rfl⟩ := hj
    obtain ⟨y, _, rfl⟩ := hx
    exact ⟨_, ⟨hxv, y.property.2⟩, y.property.1⟩
  obtain ⟨L, hl, hr⟩ := SubmetacompactSpace.layers_at_finite_order ho hc limited
  refine ⟨L, hl, fun x hx U hu hxu ↦ ?_⟩
  obtain ⟨v, hv, hxv⟩ := Refinements.member hc x
  let i : V := ⟨v, hv⟩
  obtain ⟨s, hs, hxs, hsu⟩ := hN i ⟨x, hxv, hx⟩ _ (hu.preimage continuous_subtypeVal) hxu
  obtain ⟨b, hb, hxb, hbs⟩ := hr x hx _ (mem_iUnion.mpr ⟨i, s, hs, rfl⟩)
    ⟨_, hxs, rfl⟩
  exact ⟨b, hb, hxb, hbs.trans (image_subset_iff.mpr hsu)⟩

/-- Local countable networks give a σ-locally finite network in a
submetacompact space. -/
theorem LocallyCountableNetwork.sigmaLocallyFinite_of_submetacompact
    [h : LocallyCountableNetwork X] : SigmaLocallyFiniteNetwork X := by
  choose t ht hn using h.out
  have hc : ⋃₀ range (fun x ↦ interior (t x)) = univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (ht x)⟩
  obtain ⟨V, hv, hf⟩ := (‹SubmetacompactSpace X›).refineCover _
    (forall_mem_range.mpr fun _ ↦ isOpen_interior) hc
  have hn' (n) (v) (h : v ∈ V n) : CountableNetwork v := by
    obtain ⟨_, ⟨x, rfl⟩, hs⟩ := (hv n).refines v h
    have := hn x
    exact CountableNetwork.of_isInducing
      (IsEmbedding.inclusion (hs.trans interior_subset)).isInducing
  choose L hl hr using fun n ↦ network_at_finite_order (hv n).isOpen (hv n).cover (hn' n)
  refine ⟨fun i ↦ L i.unpair.1 i.unpair.2, ?_, fun _ ↦ hl _ _⟩
  intro x U ho hx
  obtain ⟨n, hfin⟩ := hf x
  obtain ⟨s, hs, hxs, hsu⟩ := hr n x hfin U ho hx
  obtain ⟨k, hk⟩ := mem_iUnion.mp hs
  exact ⟨s, mem_iUnion.mpr ⟨n.pair k, by simpa only [Nat.unpair_pair]⟩, hxs, hsu⟩

end TopologyByExample
