/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PerfectDiagonal
import all TopologyByExample.Theorems.LocallyCountableLayers
import Mathlib.Tactic.TypeStar

/-!
# Closed networks from finite stars

In a submetacompact space with compact neighbourhoods and a Gδ diagonal,
take a sequence of open covers subordinate to compact sets and giving
finite order at each point at some stage. Each finite star determines
a compact closed set of points whose stars are contained in it. Only
countably many of these compact sets meet a given cover member. Split
their countable closed networks into locally finite layers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.GDeltaSpace

variable {X : Type*} [TopologicalSpace X]

private theorem compact_closed_network (hd : IsGδ (diagonal X)) {C : Set X}
    (hc : IsCompact C) (hcl : IsClosed C) :
    ∃ N : Set (Set X), N.Countable ∧ (∀ b ∈ N, IsClosed b ∧ b ⊆ C) ∧
      ∀ x ∈ C, ∀ U : Set X, IsOpen U → x ∈ U → ∃ b ∈ N, x ∈ b ∧ b ⊆ U := by
  classical
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have hd' : IsGδ (diagonal C) := by
    have h : diagonal C = (fun z : C × C ↦ (z.1.val, z.2.val)) ⁻¹' diagonal X := by
      ext z
      exact ⟨fun he ↦ congrArg Subtype.val he, fun he ↦ Subtype.ext he⟩
    rw [h]
    exact hd.preimage (by fun_prop)
  obtain ⟨B, hb, hbcl, hsep⟩ := closed_separating hd'
  have : Countable B := hb
  let N (s : Finset B) := ((↑) : C → X) '' (⋂ i ∈ s, i.val)
  refine ⟨range N, countable_range _, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    refine ⟨hcl.isClosedEmbedding_subtypeVal.isClosedMap _
      (isClosed_biInter fun i _ ↦ hbcl _ i.property), ?_⟩
    rintro _ ⟨x, -, rfl⟩
    exact x.property
  intro x hx U hu hxu
  let I := {b : B // (⟨x, hx⟩ : C) ∈ b.val}
  have hcov : (((↑) : C → X) ⁻¹' U)ᶜ ⊆ ⋃ i : I, i.val.valᶜ := by
    intro y hy
    obtain ⟨b, hb', hxb, hyb⟩ := hsep ⟨x, hx⟩ y (fun h ↦
      hy (show y.val ∈ U from congrArg Subtype.val h ▸ hxu))
    exact mem_iUnion.mpr ⟨⟨⟨b, hb'⟩, hxb⟩, hyb⟩
  have hcomp : IsCompact (((↑) : C → X) ⁻¹' U)ᶜ :=
    (hu.preimage continuous_subtypeVal).isClosed_compl.isCompact
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover _
    (fun i : I ↦ (hbcl _ i.val.property).isOpen_compl) hcov
  let s := t.image (fun i : I ↦ i.val)
  refine ⟨N s, mem_range_self _, ⟨⟨x, hx⟩, mem_iInter₂.mpr ?_, rfl⟩, image_subset_iff.mpr ?_⟩
  · intro b h
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp h
    exact i.property
  intro y hy
  by_contra h
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (ht h)
  exact hyi (mem_iInter₂.mp hy i.val (Finset.mem_image_of_mem _ hi))

private def star (V : Set (Set X)) (x : X) := {v ∈ V | x ∈ v}

private abbrev Label (V : Set (Set X)) :=
  {s : Set (Set X) // s.Finite ∧ ∃ x : X, s = star V x}

private def piece {V : Set (Set X)} (s : Label V) := (⋃₀ (V \ s.val))ᶜ

variable {V : Set (Set X)}

private theorem piece_compact (hv : ∀ v ∈ V, IsOpen v) (hcov : ⋃₀ V = univ)
    (hk : ∀ v ∈ V, ∃ K, IsCompact K ∧ v ⊆ K) (s : Label V) :
    IsCompact (piece s) ∧ IsClosed (piece s) := by
  have hc : IsClosed (piece s) :=
    (isOpen_sUnion (s := V \ s.val) fun v h ↦ hv v h.1).isClosed_compl
  choose! K hK hs using hk
  obtain ⟨p, hp⟩ := s.property.2
  have hsub : s.val ⊆ V := hp ▸ sep_subset ..
  refine ⟨(s.property.1.isCompact_biUnion fun v h ↦ hK v (hsub h)).of_isClosed_subset hc ?_, hc⟩
  intro x hx
  obtain ⟨v, hv', hxv⟩ := Refinements.member hcov x
  have hvs : v ∈ s.val := by_contra fun h ↦ hx (mem_sUnion.mpr ⟨v, ⟨hv', h⟩, hxv⟩)
  exact mem_iUnion₂.mpr ⟨v, hvs, hs v hv' hxv⟩

private theorem piece_countable (hd : IsGδ (diagonal X)) (hv : ∀ v ∈ V, IsOpen v)
    (hk : ∀ v ∈ V, ∃ K, IsCompact K ∧ v ⊆ K) {v : Set X} (hv' : v ∈ V) :
    {s : Label V | (piece s ∩ v).Nonempty}.Countable := by
  let P := {x ∈ v | (star V x).Finite}
  obtain ⟨K, hK, hs⟩ := hk v hv'
  have := network_of_compact_diagonal hd hK
  have := CountableNetwork.of_isInducing (IsEmbedding.inclusion
    (show P ⊆ K from (sep_subset ..).trans hs)).isInducing
  have := CountableNetwork.hereditarilySeparable (X := P)
  have := CompactHausdorff.hereditarilySeparable_separable (X := P)
  obtain ⟨D, hd', hD⟩ := exists_countable_dense P
  have hct := hd'.biUnion fun y _ ↦ y.property.2.countable
  refine ((countable_ofPred_finite_subset hct).preimage Subtype.val_injective).mono ?_
  rintro s ⟨x, hx, hxv⟩
  have hvs : v ∈ s.val := by_contra fun h ↦ hx (mem_sUnion.mpr ⟨v, ⟨hv', h⟩, hxv⟩)
  obtain ⟨p, hp⟩ := s.property.2
  have hpf : (star V p).Finite := hp ▸ s.property.1
  have hpv : p ∈ v := (show v ∈ star V p from hp ▸ hvs).2
  refine ⟨s.property.1, fun w hw ↦ ?_⟩
  have hw' : w ∈ star V p := hp ▸ hw
  obtain ⟨z, hzw, hz⟩ := hD.inter_open_nonempty _
    ((hv _ hw'.1).preimage continuous_subtypeVal) ⟨⟨p, hpv, hpf⟩, hw'.2⟩
  exact mem_iUnion₂.mpr ⟨z, hz, hw'.1, hzw⟩

variable [SubmetacompactSpace X]

private theorem closed_layers (hd : IsGδ (diagonal X)) (hv : ∀ v ∈ V, IsOpen v)
    (hcov : ⋃₀ V = univ) (hk : ∀ v ∈ V, ∃ K, IsCompact K ∧ v ⊆ K) :
    ∃ L : ℕ → Set (Set X), (∀ n, LocallyFinite (fun b : L n ↦ b.val)) ∧
      (∀ n, ∀ b ∈ L n, IsClosed b) ∧ ∀ x, (star V x).Finite →
        ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, ∃ b ∈ L n, x ∈ b ∧ b ⊆ U := by
  choose N hc hcl hn using fun s : Label V ↦
    compact_closed_network hd (piece_compact hv hcov hk s).1 (piece_compact hv hcov hk s).2
  let B := ⋃ s, N s
  have hclosed (b : B) : IsClosed b.val := by
    obtain ⟨s, hs⟩ := mem_iUnion.mp b.property
    exact (hcl s b.val hs).1
  have hloc (x : X) : ∃ t ∈ 𝓝 x, {b : B | (b.val ∩ t).Nonempty}.Countable := by
    obtain ⟨v, hv', hx⟩ := Refinements.member hcov x
    refine ⟨v, (hv v hv').mem_nhds hx,
      (((piece_countable hd hv hk hv').biUnion fun s _ ↦ hc s).preimage
        Subtype.val_injective).mono ?_⟩
    rintro b ⟨y, hy, hyv⟩
    obtain ⟨s, hs⟩ := mem_iUnion.mp b.property
    exact mem_iUnion₂.mpr ⟨s, ⟨y, (hcl s _ hs).2 hy, hyv⟩, hs⟩
  obtain ⟨F, hf, hs, hl, hmem⟩ := Burke.splitClosed (fun b : B ↦ b.val) hclosed hloc
  refine ⟨fun n ↦ range (F n), fun n ↦ (hl n).on_range, ?_, ?_⟩
  · rintro n _ ⟨b, rfl⟩
    exact hf n b
  intro x hx U hu hxu
  let s : Label V := ⟨star V x, hx, x, rfl⟩
  have hxs : x ∈ piece s := by
    rintro ⟨v, ⟨hv', hvs⟩, hxv⟩
    exact hvs ⟨hv', hxv⟩
  obtain ⟨b, hb, hxb, hbu⟩ := hn s x hxs U hu hxu
  let j : B := ⟨b, mem_iUnion.mpr ⟨s, hb⟩⟩
  obtain ⟨n, hxj⟩ := hmem j x hxb
  exact ⟨n, _, mem_range_self j, hxj, (hs _ j).trans hbu⟩

variable [WeaklyLocallyCompactSpace X]

/-- Submetacompactness, compact neighbourhoods and a Gδ diagonal give a
σ-locally finite network of closed sets. -/
theorem closed_network_of_submeta_diagonal (hd : IsGδ (diagonal X)) :
    ∃ L : ℕ → Set (Set X), Cardinals.IsNetwork (⋃ n, L n) ∧
      (∀ n, LocallyFinite (fun b : L n ↦ b.val)) ∧ ∀ n, ∀ b ∈ L n, IsClosed b := by
  let U := {u : Set X | IsOpen u ∧ ∃ K, IsCompact K ∧ u ⊆ K}
  have hc : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
    exact mem_sUnion.mpr ⟨interior K, ⟨isOpen_interior, K, hk, interior_subset⟩,
      mem_interior_iff_mem_nhds.mpr hx⟩
  obtain ⟨V, hv, ho⟩ := (‹SubmetacompactSpace X›).refineCover U (fun _ h ↦ h.1) hc
  have hk (n : ℕ) : ∀ v ∈ V n, ∃ K, IsCompact K ∧ v ⊆ K := by
    intro v h
    obtain ⟨u, ⟨-, K, hk, hus⟩, hsub⟩ := (hv n).refines v h
    exact ⟨K, hk, hsub.trans hus⟩
  choose L hl hcl hn using fun n ↦ closed_layers hd (hv n).isOpen (hv n).cover (hk n)
  refine ⟨fun n ↦ L n.unpair.1 n.unpair.2, ?_, fun _ ↦ hl _ _, fun _ ↦ hcl _ _⟩
  intro x W hw hx
  obtain ⟨n, hnx⟩ := ho x
  obtain ⟨m, b, hb, hxb, hbw⟩ := hn n x hnx W hw hx
  exact ⟨b, mem_iUnion.mpr ⟨n.pair m, by simpa only [Nat.unpair_pair]⟩, hxb, hbw⟩

/-- A submetacompact space with compact neighbourhoods and a Gδ diagonal
has a σ-locally finite network. -/
theorem sigmaNetwork_of_submeta_diagonal (hd : IsGδ (diagonal X)) :
    SigmaLocallyFiniteNetwork X := by
  obtain ⟨L, hn, hl, -⟩ := closed_network_of_submeta_diagonal hd
  exact ⟨L, hn, hl⟩

/-- A submetacompact space with compact neighbourhoods and a Gδ diagonal
has all closed sets Gδ. -/
theorem of_submeta_diagonal (hd : IsGδ (diagonal X)) : GDeltaSpace X := by
  obtain ⟨L, hn, hl, hcl⟩ := closed_network_of_submeta_diagonal hd
  constructor
  intro F hf
  let I (n : ℕ) := {b : L n // b.val ⊆ Fᶜ}
  let C (n : ℕ) := ⋃ i : I n, i.val.val
  have hc (n : ℕ) : IsClosed (C n) :=
    ((hl n).comp_injective Subtype.val_injective).isClosed_iUnion
      fun i ↦ hcl n i.val.val i.val.property
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ (C n)ᶜ, fun n ↦ (hc n).isOpen_compl, ?_⟩
  ext x
  refine ⟨fun hx ↦ mem_iInter.mpr fun n h ↦ ?_, fun hx ↦ by_contra fun h ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact i.property hi hx
  obtain ⟨b, hb, hxb, hbf⟩ := hn x Fᶜ hf.isOpen_compl h
  obtain ⟨n, hbn⟩ := mem_iUnion.mp hb
  exact mem_iInter.mp hx n (mem_iUnion.mpr ⟨⟨⟨b, hbn⟩, hbf⟩, hxb⟩)

end TopologyByExample.GDeltaSpace
