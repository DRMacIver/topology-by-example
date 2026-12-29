/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
import all TopologyByExample.Theorems.SmallNetworkBases
import Mathlib.Data.Set.Finite.Powerset
import Mathlib.Order.Preorder.Finite

/-!
# Small bases from a σ-locally finite k-network

In a first countable space interiors of finite unions of members of a
σ-locally finite k-network form a base. By retaining only minimal families
whose union has nonempty interior, one gets a σ-locally finite π-base
without any separation hypothesis. We also give criteria using sequences of
sets that eventually contain each compact subset of a given open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaLocallyFiniteKNetwork

variable {X : Type*} [TopologicalSpace X]

private def minimalFamilies (C : Set (Set X)) : Set (Set (Set X)) :=
  {F | F ⊆ C ∧ Minimal (fun G ↦ (interior (⋃₀ G)).Nonempty) F}

/-- Every open set meeting the interior must meet every member of a minimal family. -/
private theorem locallyFinite_interiors {B : ℕ → Set (Set X)}
    (hl : ∀ i, LocallyFinite (fun b : B i ↦ (b : Set X))) (n : ℕ) :
    LocallyFinite (fun F : minimalFamilies (⋃ i ∈ Iic n, B i) ↦ interior (⋃₀ F.val)) := by
  intro x
  choose W hw hf using fun i ↦ hl i x
  let L := ⋃ i ∈ Iic n, Subtype.val '' {b : B i | ((b : Set X) ∩ W i).Nonempty}
  have hL : L.Finite := (finite_Iic n).biUnion fun i _ ↦ (hf i).image _
  let V := interior (⋂ i ∈ Iic n, W i)
  have hv : V ∈ 𝓝 x :=
    interior_mem_nhds.mpr ((biInter_mem (finite_Iic n)).mpr fun i _ ↦ hw i)
  refine ⟨V, hv, Set.Finite.of_finite_image (f := Subtype.val) (hL.powerset.subset ?_)
    Subtype.val_injective.injOn⟩
  rintro _ ⟨F, ⟨y, hy⟩, rfl⟩
  have hs : interior (⋃₀ F.val) ∩ V ⊆ ⋃₀ (F.val ∩ L) := by
    rintro z ⟨hz, hzV⟩
    obtain ⟨b, hb, hzb⟩ := mem_sUnion.mp (interior_subset hz)
    obtain ⟨i, hi, hbi⟩ := mem_iUnion₂.mp (F.property.1 hb)
    have hbL : b ∈ L := mem_iUnion₂.mpr
      ⟨i, hi, ⟨b, hbi⟩, ⟨z, hzb, mem_iInter₂.mp (interior_subset hzV) i hi⟩, rfl⟩
    exact mem_sUnion.mpr ⟨b, ⟨hb, hbL⟩, hzb⟩
  have hn : (interior (⋃₀ (F.val ∩ L))).Nonempty :=
    ⟨y, interior_maximal hs (isOpen_interior.inter isOpen_interior) hy⟩
  exact (show F.val ⊆ F.val ∩ L from F.property.2.2 hn inter_subset_left).trans
    inter_subset_right

private theorem piBase_of_finite_unions {B : ℕ → Set (Set X)}
    (hl : ∀ i, LocallyFinite (fun b : B i ↦ (b : Set X)))
    (h : ∀ U : Set X, IsOpen U → U.Nonempty →
      ∃ F ⊆ ⋃ i, B i, F.Finite ∧ (interior (⋃₀ F)).Nonempty ∧ ⋃₀ F ⊆ U) :
    SigmaLocallyFinitePiBase X := by
  refine SigmaLocallyFinitePiBase.of_indexed (fun _ _ ↦ isOpen_interior)
    (locallyFinite_interiors hl) ?_
  intro U hu hn
  obtain ⟨F, hs, hf, hm, hU⟩ := h U hu hn
  have he : ∀ᶠ n in atTop, F ⊆ ⋃ i ∈ Iic n, B i := by
    apply eventually_subset_of_finite hf
    intro b hb
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hs hb)
    exact (eventually_ge_atTop i).mono fun _ h ↦ mem_iUnion₂.mpr ⟨i, h, hi⟩
  obtain ⟨n, hn⟩ := he.exists
  let A := {G : Set (Set X) | G ⊆ F ∧ (interior (⋃₀ G)).Nonempty}
  have ha : A.Finite := hf.powerset.subset fun _ h ↦ h.1
  obtain ⟨G, ⟨hg, hG⟩, hmin⟩ := ha.exists_minimal ⟨F, subset_rfl, hm⟩
  have hg' : G ∈ minimalFamilies (⋃ i ∈ Iic n, B i) :=
    ⟨hg.trans hn, hG, fun _ h hc ↦ hmin ⟨Subset.trans hc hg, h⟩ hc⟩
  exact ⟨n, ⟨G, hg'⟩, hG, interior_subset.trans ((sUnion_mono hg).trans hU)⟩

/-- First countability suffices to obtain a σ-locally finite π-base from
a σ-locally finite k-network. -/
public theorem piBase [FirstCountableTopology X] [SigmaLocallyFiniteKNetwork X] :
    SigmaLocallyFinitePiBase X := by
  obtain ⟨B, hk, hl⟩ := out (X := X)
  apply piBase_of_finite_unions hl
  rintro U hu ⟨x, hx⟩
  obtain ⟨F, hs, hf, hm, hU⟩ := finite_union_mem_nhds hk hl hu hx
  exact ⟨F, hs, hf, ⟨x, mem_interior_iff_mem_nhds.mpr hm⟩, hU⟩

private def stage (B : ℕ → Set (Set X)) (U : Set X) (n : ℕ) : Set X :=
  ⋃₀ {b ∈ ⋃ i ∈ Iic n, B i | b ⊆ U}

private theorem eventually_stage {B : ℕ → Set (Set X)} (hk : IsKNetwork (⋃ n, B n))
    {U : Set X} (hu : IsOpen U) (K : Set X) (hs : K ⊆ U) (hc : IsCompact K) :
    ∀ᶠ n in atTop, K ⊆ stage B U n := by
  obtain ⟨F, hF, hf, he, hm⟩ := hk K hc U hu hs
  suffices ∀ᶠ n in atTop, F ⊆ {b ∈ ⋃ i ∈ Iic n, B i | b ⊆ U} from
    this.mono fun _ h ↦ he.trans (sUnion_mono h)
  apply eventually_subset_of_finite hf
  intro b hb
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hF hb)
  exact (eventually_ge_atTop i).mono fun _ h ↦
    ⟨mem_iUnion₂.mpr ⟨i, h, hi⟩, (subset_sUnion_of_mem hb).trans hm⟩

/-- Near x, all finite initial segments can be treated using the same countable family. -/
private theorem local_members {B : ℕ → Set (Set X)}
    (hl : ∀ i, LocallyFinite (fun b : B i ↦ (b : Set X))) (x : X) :
    ∃ L ⊆ ⋃ i, B i, L.Countable ∧ ∀ (U : Set X) (n : ℕ), stage B U n ∈ 𝓝 x →
      ∃ F ⊆ L, F.Finite ∧ ⋃₀ F ∈ 𝓝 x ∧ ⋃₀ F ⊆ U := by
  choose W hw hf using fun i ↦ hl i x
  let P (i : ℕ) := Subtype.val '' {b : B i | ((b : Set X) ∩ W i).Nonempty}
  have hp (i : ℕ) : (P i).Finite := (hf i).image _
  refine ⟨⋃ i, P i, iUnion_mono ?_, countable_iUnion fun i ↦ (hp i).countable, ?_⟩
  · rintro i _ ⟨b, -, rfl⟩
    exact b.property
  intro U n hn
  let F := {b ∈ ⋃ i ∈ Iic n, P i | b ⊆ U}
  refine ⟨F, fun _ h ↦ iUnion₂_subset_iUnion _ _ h.1,
    ((finite_Iic n).biUnion fun i _ ↦ hp i).subset fun _ h ↦ h.1, ?_,
    sUnion_subset fun _ h ↦ h.2⟩
  refine mem_of_superset (inter_mem hn ((biInter_mem (finite_Iic n)).mpr fun i _ ↦ hw i)) ?_
  rintro y ⟨hy, hy'⟩
  obtain ⟨b, ⟨hb, hs⟩, hyb⟩ := mem_sUnion.mp hy
  obtain ⟨i, hi, hbi⟩ := mem_iUnion₂.mp hb
  exact mem_sUnion.mpr ⟨b, ⟨mem_iUnion₂.mpr
    ⟨i, hi, ⟨b, hbi⟩, ⟨y, hyb, mem_iInter₂.mp hy' i hi⟩, rfl⟩, hs⟩, hyb⟩

variable [SigmaLocallyFiniteKNetwork X]

/-- If every sequence eventually containing the compact subsets of a nonempty
open set has a term with interior, a σ-locally finite π-base exists. -/
public theorem piBase_of_compact_covers
    (h : ∀ U : Set X, IsOpen U → U.Nonempty → ∀ D : ℕ → Set X,
      (∀ K ⊆ U, IsCompact K → ∀ᶠ n in atTop, K ⊆ D n) → ∃ n, (interior (D n)).Nonempty) :
    SigmaLocallyFinitePiBase X := by
  obtain ⟨B, hk, hl⟩ := out (X := X)
  apply piBase_of_finite_unions hl
  intro U hu hn
  obtain ⟨n, x, hx⟩ := h U hu hn _ (eventually_stage hk hu)
  obtain ⟨L, hs, -, hf⟩ := local_members hl x
  obtain ⟨F, hF, hfin, hm, hU⟩ := hf U n (mem_interior_iff_mem_nhds.mp hx)
  exact ⟨F, hF.trans hs, hfin, ⟨x, mem_interior_iff_mem_nhds.mpr hm⟩, hU⟩

/-- First countability follows if sequences eventually containing the compact
subsets of an open set cover it by their interiors. -/
public theorem firstCountable_of_compact_covers
    (h : ∀ U : Set X, IsOpen U → ∀ D : ℕ → Set X,
      (∀ K ⊆ U, IsCompact K → ∀ᶠ n in atTop, K ⊆ D n) → ∀ x ∈ U, ∃ n, D n ∈ 𝓝 x) :
    FirstCountableTopology X where
  nhds_generated_countable x := by
    obtain ⟨B, hk, hl⟩ := out (X := X)
    obtain ⟨L, -, hc, hf⟩ := local_members hl x
    let A := {F : Set (Set X) | F.Finite ∧ F ⊆ L}
    have : Countable A := (countable_ofPred_finite_subset hc).to_subtype
    suffices (𝓝 x).HasBasis (fun F : A ↦ ⋃₀ F.val ∈ 𝓝 x) (fun F ↦ ⋃₀ F.val) from
      this.isCountablyGenerated
    refine ⟨fun T ↦ ⟨fun ht ↦ ?_, fun ⟨_, hm, hs⟩ ↦ mem_of_superset hm hs⟩⟩
    obtain ⟨U, hs, hu, hx⟩ := mem_nhds_iff.mp ht
    obtain ⟨n, hn⟩ := h U hu _ (eventually_stage hk hu) x hx
    obtain ⟨F, hF, hfin, hm, hU⟩ := hf U n hn
    exact ⟨⟨F, hfin, hF⟩, hm, hU.trans hs⟩

end TopologyByExample.SigmaLocallyFiniteKNetwork
