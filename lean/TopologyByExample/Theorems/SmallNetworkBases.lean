/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.LeafBundle027
import Mathlib.Topology.GDelta.Basic

/-!
# Small bases from k-networks in first countable spaces

Interiors of finite unions from a σ-locally finite k-network give a base.
For weakly Lindelöf spaces discarding the nowhere dense members before
taking finite unions gives a countable π-base. With semiregularity
one can also obtain a countable base. Using a small dense subset instead
gives bounds on weight and cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X] [FirstCountableTopology X]

private theorem finite_union_mem_nhds {B : ℕ → Set (Set X)} (hk : IsKNetwork (⋃ n, B n))
    (hl : ∀ n, LocallyFinite (fun b : B n ↦ (b : Set X))) {x : X} {U : Set X}
    (hu : IsOpen U) (hx : x ∈ U) :
    ∃ F ⊆ ⋃ n, B n, F.Finite ∧ ⋃₀ F ∈ 𝓝 x ∧ ⋃₀ F ⊆ U := by
  choose W hw hfw using fun i ↦ hl i x
  let L (i : ℕ) := Subtype.val '' {b : B i | ((b : Set X) ∩ W i).Nonempty}
  let F (n : ℕ) := {b ∈ ⋃ i ∈ Iic n, L i | b ⊆ U}
  have hs (n) : F n ⊆ ⋃ i, B i := by
    rintro b ⟨hb, -⟩
    obtain ⟨i, -, z, -, rfl⟩ := mem_iUnion₂.mp hb
    exact mem_iUnion.mpr ⟨i, z.property⟩
  have hf (n) : (F n).Finite :=
    ((finite_Iic n).biUnion fun i _ ↦ (hfw i).image Subtype.val).subset fun _ h ↦ h.1
  obtain ⟨V, hv⟩ := exists_antitone_basis (𝓝 x)
  by_contra h
  have hex (n) : ∃ y ∈ V n ∩ U, y ∉ ⋃₀ F n := by
    refine not_subset.mp fun hsub ↦ h ⟨F n, hs n, hf n, ?_, sUnion_subset fun _ ha ↦ ha.2⟩
    exact mem_of_superset (inter_mem (hv.mem n) (hu.mem_nhds hx)) hsub
  choose y hy hmiss using hex
  have ht := hv.tendsto (fun n ↦ (hy n).1)
  obtain ⟨G, hg, hfin, hcov, hsub⟩ := hk _ ht.isCompact_insert_range U hu
    (insert_subset hx (range_subset_iff.mpr fun n ↦ (hy n).2))
  have avoid : ∀ᶠ n in atTop, ∀ b ∈ G, y n ∉ b := by
    refine (eventually_all_finite hfin).mpr fun b hb ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hg hb)
    filter_upwards [eventually_ge_atTop i, ht (hw i)] with n hi' hw' hy'
    exact hmiss n (mem_sUnion.mpr ⟨b, ⟨mem_iUnion₂.mpr ⟨i, hi', ⟨b, hi⟩, ⟨y n, hy', hw'⟩,
      rfl⟩, (subset_sUnion_of_mem hb).trans hsub⟩, hy'⟩)
  obtain ⟨n, hn⟩ := avoid.exists
  obtain ⟨b, hb, hyb⟩ := mem_sUnion.mp (hcov (mem_insert_of_mem _ (mem_range_self n)))
  exact hn b hb hyb

/-- Interiors of finite unions of members of a countable k-network give
a countable base in a first countable space. -/
public theorem CountableKNetwork.secondCountable_of_firstCountable
    [CountableKNetwork X] : SecondCountableTopology X := by
  obtain ⟨N, hn, hk⟩ := out (X := X)
  obtain ⟨B, rfl, hfin⟩ := finite_layers hn
  have hl (i) : LocallyFinite (fun b : B i ↦ (b : Set X)) := by
    have := (hfin i).to_subtype
    exact locallyFinite_of_finite _
  let D := (fun F ↦ interior (⋃₀ F)) '' {F : Set (Set X) | F.Finite ∧ F ⊆ ⋃ i, B i}
  suffices IsTopologicalBasis D from
    this.secondCountableTopology ((countable_ofPred_finite_subset hn).image _)
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hu ↦ ?_
  · rintro _ ⟨_, _, rfl⟩
    exact isOpen_interior
  obtain ⟨F, hf, hf', hm, hs⟩ := finite_union_mem_nhds hk hl hu hx
  exact ⟨_, ⟨F, ⟨hf', hf⟩, rfl⟩, mem_interior_iff_mem_nhds.mpr hm, interior_subset.trans hs⟩

namespace SigmaLocallyFiniteKNetwork

variable [SigmaLocallyFiniteKNetwork X]

private theorem parts {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (hs : ∀ {ι : Type u} {f : ι → Set X}, LocallyFinite f → (∀ i, IsOpen (f i)) →
      #{i | (f i).Nonempty} ≤ κ) :
    ∃ P : Set (Set X), #P ≤ κ ∧ ∀ x U, IsOpen U → x ∈ U →
      ∃ F ⊆ P, F.Finite ∧ (interior (⋃₀ F)).Nonempty ∧ closure (⋃₀ F) ∈ 𝓝 x ∧ ⋃₀ F ⊆ U := by
  obtain ⟨B, hk, hl⟩ := out (X := X)
  let C (i : ℕ) := {b : B i | (interior (closure (b : Set X))).Nonempty}
  have hc (i) : #(C i) ≤ κ :=
    hs ((hl i).closure.subset (fun _ ↦ interior_subset)) (fun _ ↦ isOpen_interior)
  let P := ⋃ i, Subtype.val '' C i
  have hp : #P ≤ κ := by
    have hm := mk_iUnion_le_lift (fun i ↦ Subtype.val '' C i)
    simp only [lift_uzero, mk_nat, lift_aleph0] at hm
    exact hm.trans (mul_le_of_le hκ hκ (ciSup_le' fun i ↦ mk_image_le.trans (hc i)))
  refine ⟨P, hp, fun x U hu hx ↦ ?_⟩
  obtain ⟨F, hf, hfin, hm, hs⟩ := finite_union_mem_nhds hk hl hu hx
  let E := F \ P
  have : Finite E := (hfin.subset sdiff_subset).to_subtype
  let A := ⋃ b : E, (b : Set X)
  have ha : IsNowhereDense A := by
    refine IsNowhereDense.iUnion fun b ↦ not_nonempty_iff_eq_empty.mp fun h ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hf b.property.1)
    exact b.property.2 (mem_iUnion.mpr ⟨i, ⟨b.val, hi⟩, h, rfl⟩)
  have hda := interior_eq_empty_iff_dense_compl.mp ha
  have hw : interior (⋃₀ F) \ closure A ⊆ ⋃₀ (F ∩ P) := by
    rintro z ⟨hz, hz'⟩
    obtain ⟨b, hb, hzb⟩ := mem_sUnion.mp (interior_subset hz)
    exact mem_sUnion.mpr ⟨b, ⟨hb, by_contra fun h ↦
      hz' (subset_closure (mem_iUnion.mpr ⟨⟨b, hb, h⟩, hzb⟩))⟩, hzb⟩
  refine ⟨F ∩ P, inter_subset_right, hfin.inter_of_left _, ?_, ?_,
    (sUnion_mono inter_subset_left).trans hs⟩
  · obtain ⟨y, hy, hy'⟩ := hda.inter_open_nonempty
      _ isOpen_interior ⟨x, mem_interior_iff_mem_nhds.mpr hm⟩
    exact ⟨y, interior_maximal hw (isOpen_interior.sdiff isClosed_closure) ⟨hy, hy'⟩⟩
  · exact mem_of_superset (interior_mem_nhds.mpr hm)
      ((hda.open_subset_closure_inter isOpen_interior).trans (closure_mono hw))

section WeaklyLindelof

variable [WeaklyLindelofSpace X]

private theorem countable_parts :
    ∃ P : Set (Set X), P.Countable ∧ ∀ x U, IsOpen U → x ∈ U →
      ∃ F ⊆ P, F.Finite ∧ (interior (⋃₀ F)).Nonempty ∧ closure (⋃₀ F) ∈ 𝓝 x ∧ ⋃₀ F ⊆ U := by
  obtain ⟨P, hp, h⟩ := parts (X := X) le_rfl (fun hl ho ↦ le_aleph0_iff_set_countable.mpr
    (WeaklyLindelofSpace.countable_nonempty hl ho))
  exact ⟨P, le_aleph0_iff_set_countable.mp hp, h⟩

/-- In a weakly Lindelöf first countable space, a σ-locally finite k-network
gives a countable π-base. -/
public theorem countablePiWeight_of_firstCountable : CountablePiWeight X := by
  obtain ⟨P, hp, h⟩ := countable_parts (X := X)
  let D := (fun F ↦ interior (⋃₀ F)) '' {F : Set (Set X) | F.Finite ∧ F ⊆ P}
  have hd : D.Countable := (countable_ofPred_finite_subset hp).image _
  refine ⟨{d ∈ D | d.Nonempty}, ⟨?_, ?_⟩, hd.mono fun _ h ↦ h.1⟩
  · rintro _ ⟨⟨_, _, rfl⟩, h⟩
    exact ⟨isOpen_interior, h⟩
  rintro U hu ⟨x, hx⟩
  obtain ⟨F, hf, hfin, hne, -, hs⟩ := h x U hu hx
  exact ⟨_, ⟨⟨F, ⟨hfin, hf⟩, rfl⟩, hne⟩, interior_subset.trans hs⟩

/-- With semiregularity, interiors of the closures of finite unions suffice. -/
public theorem secondCountable_of_semiregular [SemiregularSpace X] :
    SecondCountableTopology X := by
  obtain ⟨P, hp, h⟩ := countable_parts (X := X)
  let D := (fun F ↦ interior (closure (⋃₀ F))) '' {F : Set (Set X) | F.Finite ∧ F ⊆ P}
  suffices IsTopologicalBasis D from
    this.secondCountableTopology ((countable_ofPred_finite_subset hp).image _)
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hu ↦ ?_
  · rintro _ ⟨_, _, rfl⟩
    exact isOpen_interior
  obtain ⟨V, hv, hxv, hvu⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open hx hu
  obtain ⟨F, hf, hfin, -, hm, hs⟩ := h x V (SemiregularSpace.isTopologicalBasis.isOpen hv) hxv
  have he : interior (closure V) = V := hv
  exact ⟨_, ⟨F, ⟨hfin, hf⟩, rfl⟩, mem_interior_iff_mem_nhds.mpr hm,
    (interior_mono (closure_mono hs)).trans (he.subset.trans hvu)⟩

end WeaklyLindelof

private theorem regular_parts (hd : Cardinals.density X ≤ 𝔠) :
    ∃ B : Set (Set X), #B ≤ 𝔠 ∧ (∀ V ∈ B, IsOpen V) ∧
      ∀ x U, IsOpen U → x ∈ U → ∃ V : B, x ∈ V.val ∧ V.val ⊆ interior (closure U) := by
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density X
  have small {ι : Type u} {f : ι → Set X} (hl : LocallyFinite f) (ho : ∀ i, IsOpen (f i)) :
      #{i | (f i).Nonempty} ≤ 𝔠 := by
    let W (x : X) := {i | x ∈ f i}
    have hs : #(⋃ x ∈ D, W x) ≤ 𝔠 :=
      (mk_biUnion_le W D).trans (mul_le_of_le aleph0_le_continuum (hc.trans hd)
        (ciSup_le' fun x ↦ (le_aleph0_iff_set_countable.mpr
          (hl.point_finite x.val).countable).trans aleph0_le_continuum))
    refine (mk_le_mk_of_subset ?_).trans hs
    intro i hi
    obtain ⟨x, hx, hx'⟩ := hD.inter_open_nonempty _ (ho i) hi
    exact mem_iUnion₂.mpr ⟨x, hx', hx⟩
  obtain ⟨P, hp, h⟩ := parts (X := X) aleph0_le_continuum small
  let A := {F : Set (Set X) | F ⊆ P ∧ F.Finite}
  let B := (fun F ↦ interior (closure (⋃₀ F))) '' A
  have hsub : A ⊆ {F : Set (Set X) | F ⊆ P ∧ #F ≤ ℵ₀} :=
    fun _ hf ↦ ⟨hf.1, le_aleph0_iff_set_countable.mpr hf.2.countable⟩
  refine ⟨B, mk_image_le.trans ((mk_le_mk_of_subset hsub).trans ?_), ?_, fun x U hu hx ↦ ?_⟩
  · exact (mk_bounded_subset_le P ℵ₀).trans
      ((power_le_power_right (max_le hp aleph0_le_continuum)).trans_eq continuum_power_aleph0)
  · rintro _ ⟨_, _, rfl⟩
    exact isOpen_interior
  obtain ⟨F, hf, hfin, -, hm, hs⟩ := h x U hu hx
  exact ⟨⟨_, ⟨F, ⟨hf, hfin⟩, rfl⟩⟩, mem_interior_iff_mem_nhds.mpr hm,
    interior_mono (closure_mono hs)⟩

/-- Small density bounds the weight when the regular open sets form a basis. -/
public theorem weight_of_semiregular [SemiregularSpace X] (hd : Cardinals.density X ≤ 𝔠) :
    WeightAtMostContinuum X := by
  obtain ⟨B, hB, ho, h⟩ := regular_parts hd
  refine ⟨B, isTopologicalBasis_of_isOpen_of_nhds ho ?_, hB⟩
  intro x U hx hu
  obtain ⟨V, hv, hxv, hvu⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open hx hu
  obtain ⟨W, hw, hs⟩ := h x V (SemiregularSpace.isTopologicalBasis.isOpen hv) hxv
  have he : interior (closure V) = V := hv
  exact ⟨W.val, W.property, hw, hs.trans (he.subset.trans hvu)⟩

/-- A countable list of regular open neighbourhoods determines each point. -/
public theorem cardinality_of_semiHausdorff [SemiHausdorffSpace X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 := by
  obtain ⟨B, hB, -, h⟩ := regular_parts hd
  choose U hU hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  choose R hR hs using fun x n ↦ h x (U x n) (hU x n).2 (hU x n).1
  have hi : Function.Injective R := by
    intro x y he
    by_contra hxy
    obtain ⟨V, hv, hx, hy⟩ := SemiHausdorffSpace.out hxy
    obtain ⟨n, hn⟩ := (hb x).mem_iff.mp (hv.isOpen.mem_nhds hx)
    have hsub := (hs x n).trans ((interior_mono (closure_mono hn)).trans
      (isRegularOpen_iff.mp hv).subset)
    rw [he] at hsub
    exact hy (hsub (hR y n))
  exact (mk_le_of_injective hi).trans (PiBounds.seq_size hB)

end SigmaLocallyFiniteKNetwork

end TopologyByExample
