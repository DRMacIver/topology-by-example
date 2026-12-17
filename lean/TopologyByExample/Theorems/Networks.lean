/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin053
import Mathlib.Tactic.TypeStar

/-!
# Networks and k-networks

Both notions are hereditary, with no separation assumptions. Countability and
σ-local finiteness give two hierarchies which coincide on Lindelöf spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open Cardinals

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every compact subset of an open set is covered inside it by finitely many members. -/
def IsKNetwork (N : Set (Set X)) : Prop :=
  ∀ K : Set X, IsCompact K → ∀ U : Set X, IsOpen U → K ⊆ U →
    ∃ F ⊆ N, F.Finite ∧ K ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U

/-- A space admitting a countable network. -/
class CountableNetwork (X : Type*) [TopologicalSpace X] : Prop where
  /-- A countable family refining the open neighbourhoods of every point. -/
  out : ∃ N : Set (Set X), N.Countable ∧ IsNetwork N

/-- A space admitting a countable k-network. -/
class CountableKNetwork (X : Type*) [TopologicalSpace X] : Prop where
  /-- A countable family giving finite covers inside open sets. -/
  out : ∃ N : Set (Set X), N.Countable ∧ IsKNetwork N

/-- A network formed from countably many locally finite families. -/
class SigmaLocallyFiniteNetwork (X : Type*) [TopologicalSpace X] : Prop where
  /-- The layers, locally finite in the ambient topology. -/
  out : ∃ B : ℕ → Set (Set X), IsNetwork (⋃ n, B n) ∧
    ∀ n, LocallyFinite (fun b : B n ↦ (b : Set X))

/-- A k-network formed from countably many locally finite families. -/
class SigmaLocallyFiniteKNetwork (X : Type*) [TopologicalSpace X] : Prop where
  /-- The layers, locally finite in the ambient topology. -/
  out : ∃ B : ℕ → Set (Set X), IsKNetwork (⋃ n, B n) ∧
    ∀ n, LocallyFinite (fun b : B n ↦ (b : Set X))

variable {N : Set (Set X)}

/-- Apply the k-network property to a singleton. -/
theorem IsKNetwork.network (h : IsKNetwork N) : IsNetwork N := by
  intro x U ho hx
  obtain ⟨F, hf, _, hc, hu⟩ := h _ isCompact_singleton U ho (singleton_subset_iff.2 hx)
  obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp (hc (mem_singleton x))
  exact ⟨s, hf hs, hxs, (subset_sUnion_of_mem hs).trans hu⟩

/-- A basis supplies the finite covers required of a k-network. -/
theorem IsKNetwork.of_basis (h : IsTopologicalBasis N) : IsKNetwork N := by
  intro K hK U ho hKU
  let I := {s ∈ N | s ⊆ U}
  have hc : K ⊆ ⋃ s : I, s.val := by
    intro x hx
    obtain ⟨s, hs, hxs, hsu⟩ := h.exists_subset_of_mem_open (hKU hx) ho
    exact mem_iUnion.mpr ⟨⟨s, hs, hsu⟩, hxs⟩
  obtain ⟨F, hf⟩ := hK.elim_finite_subcover _ (fun s ↦ h.isOpen s.property.1) hc
  refine ⟨Subtype.val '' (F : Set I), image_subset_iff.mpr fun s _ ↦ s.property.1,
    F.finite_toSet.image _, ?_, sUnion_subset fun _ hs ↦ ?_⟩
  · simpa only [sUnion_image, Finset.mem_coe] using hf
  · obtain ⟨s, _, rfl⟩ := hs
    exact s.property.2

/-- With only finite compact sets, networks already suffice. -/
theorem IsKNetwork.of_anticompact [AnticompactSpace X] (h : IsNetwork N) : IsKNetwork N := by
  intro K hK U ho hKU
  choose s hs hx hu using fun x : K ↦ h x.val U ho (hKU x.property)
  have : Finite K := (AnticompactSpace.finite_of_isCompact K hK).to_subtype
  refine ⟨range s, range_subset_iff.mpr hs, finite_range _, fun x hKx ↦ ?_,
    sUnion_subset (forall_mem_range.mpr hu)⟩
  exact mem_sUnion.mpr ⟨_, mem_range_self _, hx ⟨x, hKx⟩⟩

/-- Pull a network back along an inducing map. -/
theorem network_preimage {f : Y → X} (hf : IsInducing f) (h : IsNetwork N) :
    IsNetwork (Set.preimage f '' N) := by
  intro y U ho hy
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp ho
  obtain ⟨s, hs, hys, hsv⟩ := h (f y) V hv hy
  exact ⟨_, mem_image_of_mem _ hs, hys, preimage_mono hsv⟩

/-- Pull a k-network back along an inducing map. -/
theorem IsKNetwork.preimage {f : Y → X} (hf : IsInducing f) (h : IsKNetwork N) :
    IsKNetwork (Set.preimage f '' N) := by
  intro K hK U ho hKU
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp ho
  obtain ⟨F, hfN, hfin, hc, hu⟩ :=
    h _ (hK.image hf.continuous) V hv (image_subset_iff.mpr hKU)
  refine ⟨_, image_mono hfN, hfin.image (Set.preimage f), ?_⟩
  rw [sUnion_image, ← preimage_sUnion]
  exact ⟨image_subset_iff.mp hc, preimage_mono hu⟩

/-- Inducing maps preserve local finiteness of the pulled back layers. -/
theorem locallyFinite_preimage_layer {f : Y → X} (hf : Continuous f)
    (h : LocallyFinite (fun a : N ↦ (a : Set X))) :
    LocallyFinite (fun a : Set.preimage f '' N ↦ (a : Set Y)) := by
  have he : Set.preimage f '' N = range (fun b : N ↦ f ⁻¹' (b : Set X)) := by
    ext s
    simp
  rw [he]
  exact (h.preimage_continuous hf).on_range

/-- A locally finite family of subsets of a Lindelöf space is countable. -/
theorem countable_layer [LindelofSpace X] (h : LocallyFinite (fun a : N ↦ (a : Set X))) :
    N.Countable := by
  choose U hu hf using h
  obtain ⟨D, hd, hc⟩ := countable_cover_nhds hu
  have hcount := hd.biUnion (fun x _ ↦ (hf x).countable)
  refine ((hcount.image Subtype.val).insert ∅).mono fun s hs ↦ ?_
  rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact mem_insert _ _
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ y ∈ D, U y)
  exact mem_insert_of_mem _ ⟨⟨s, hs⟩, mem_iUnion₂.mpr ⟨y, hy, ⟨x, hx, hxy⟩⟩, rfl⟩

omit [TopologicalSpace X] in
/-- Split a countable family into finite layers. -/
theorem finite_layers (hc : N.Countable) :
    ∃ B : ℕ → Set (Set X), (⋃ n, B n) = N ∧ ∀ n, (B n).Finite := by
  let _ := hc.to_subtype
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat N
  let B := fun n ↦ Subtype.val '' {s : N | i s = n}
  refine ⟨B, Subset.antisymm (iUnion_subset fun n ↦ image_subset_iff.mpr fun s _ ↦ s.property)
    (fun s hs ↦ mem_iUnion.mpr ⟨i ⟨s, hs⟩, ⟨s, hs⟩, rfl, rfl⟩), fun n ↦ ?_⟩
  exact (Set.Subsingleton.finite (s := {s : N | i s = n})
    fun _ ha _ hb ↦ hi (Eq.trans ha (Eq.symm hb))).image _

namespace CountableNetwork

/-- An inducing map pulls back a countable network. -/
theorem of_isInducing {f : Y → X} (hf : IsInducing f) [CountableNetwork X] :
    CountableNetwork Y := by
  obtain ⟨N, hc, hn⟩ := out (X := X)
  exact ⟨⟨_, hc.image _, network_preimage hf hn⟩⟩

/-- Invariance of the existence of a countable network. -/
theorem invariant (e : X ≃ₜ Y) : CountableNetwork X ↔ CountableNetwork Y :=
  ⟨fun _ ↦ of_isInducing e.symm.isInducing, fun _ ↦ of_isInducing e.isInducing⟩

end CountableNetwork

namespace Networks.Cosmic

/-- Invariance of the regular Hausdorff version. -/
theorem invariant (e : X ≃ₜ Y) :
    ((RegularSpace X ∧ T2Space X) ∧ CountableNetwork X) ↔
      (RegularSpace Y ∧ T2Space Y) ∧ CountableNetwork Y :=
  and_congr (PropertyCombinations.RegularHausdorff.invariant e) (CountableNetwork.invariant e)

/-- Combine the separation and network conditions. -/
theorem intro [CountableNetwork X] (h : RegularSpace X ∧ T2Space X) :
    (RegularSpace X ∧ T2Space X) ∧ CountableNetwork X :=
  ⟨h, inferInstance⟩

/-- Extract the separation condition. -/
theorem regularHausdorff (h : (RegularSpace X ∧ T2Space X) ∧ CountableNetwork X) :
    RegularSpace X ∧ T2Space X := h.1

/-- Extract the network condition. -/
theorem network (h : (RegularSpace X ∧ T2Space X) ∧ CountableNetwork X) :
    CountableNetwork X := h.2

end Networks.Cosmic

namespace CountableKNetwork

/-- An inducing map pulls back a countable k-network. -/
theorem of_isInducing {f : Y → X} (hf : IsInducing f) [CountableKNetwork X] :
    CountableKNetwork Y := by
  obtain ⟨N, hc, hn⟩ := out (X := X)
  exact ⟨⟨_, hc.image _, IsKNetwork.preimage hf hn⟩⟩

/-- Invariance of the existence of a countable k-network. -/
theorem invariant (e : X ≃ₜ Y) : CountableKNetwork X ↔ CountableKNetwork Y :=
  ⟨fun _ ↦ of_isInducing e.symm.isInducing, fun _ ↦ of_isInducing e.isInducing⟩

end CountableKNetwork

namespace Networks.AlephZero

/-- Invariance of the regular Hausdorff version. -/
theorem invariant (e : X ≃ₜ Y) :
    ((RegularSpace X ∧ T2Space X) ∧ CountableKNetwork X) ↔
      (RegularSpace Y ∧ T2Space Y) ∧ CountableKNetwork Y :=
  and_congr (PropertyCombinations.RegularHausdorff.invariant e) (CountableKNetwork.invariant e)

/-- Combine the separation and network conditions. -/
theorem intro [CountableKNetwork X] (h : RegularSpace X ∧ T2Space X) :
    (RegularSpace X ∧ T2Space X) ∧ CountableKNetwork X :=
  ⟨h, inferInstance⟩

/-- Extract the separation condition. -/
theorem regularHausdorff (h : (RegularSpace X ∧ T2Space X) ∧ CountableKNetwork X) :
    RegularSpace X ∧ T2Space X := h.1

/-- Extract the network condition. -/
theorem network (h : (RegularSpace X ∧ T2Space X) ∧ CountableKNetwork X) :
    CountableKNetwork X := h.2

end Networks.AlephZero

namespace SigmaLocallyFiniteNetwork

/-- An inducing map pulls back a σ-locally finite network. -/
theorem of_isInducing {f : Y → X} (hf : IsInducing f) [SigmaLocallyFiniteNetwork X] :
    SigmaLocallyFiniteNetwork Y := by
  obtain ⟨B, hn, hfB⟩ := out (X := X)
  refine ⟨⟨fun n ↦ Set.preimage f '' B n, ?_, fun n ↦
    locallyFinite_preimage_layer hf.continuous (hfB n)⟩⟩
  simpa only [image_iUnion] using network_preimage hf hn

/-- Countable families can be split into finite layers. -/
theorem of_countable [CountableNetwork X] : SigmaLocallyFiniteNetwork X := by
  obtain ⟨N, hc, hn⟩ := CountableNetwork.out (X := X)
  obtain ⟨B, he, hf⟩ := finite_layers hc
  refine ⟨⟨B, he.symm ▸ hn, fun n ↦ ?_⟩⟩
  have := (hf n).to_subtype
  exact locallyFinite_of_finite _

/-- In a Lindelöf space each layer is countable. -/
theorem countable_of_lindelof [SigmaLocallyFiniteNetwork X] [LindelofSpace X] :
    CountableNetwork X := by
  obtain ⟨B, hn, hf⟩ := out (X := X)
  exact ⟨⟨_, countable_iUnion fun n ↦ countable_layer (hf n), hn⟩⟩

/-- Invariance of the existence of a σ-locally finite network. -/
theorem invariant (e : X ≃ₜ Y) : SigmaLocallyFiniteNetwork X ↔ SigmaLocallyFiniteNetwork Y :=
  ⟨fun _ ↦ of_isInducing e.symm.isInducing, fun _ ↦ of_isInducing e.isInducing⟩

end SigmaLocallyFiniteNetwork

namespace Networks.Sigma

/-- Invariance of the regular Hausdorff version. -/
theorem invariant (e : X ≃ₜ Y) :
    ((RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteNetwork X) ↔
      (RegularSpace Y ∧ T2Space Y) ∧ SigmaLocallyFiniteNetwork Y :=
  and_congr (PropertyCombinations.RegularHausdorff.invariant e)
    (SigmaLocallyFiniteNetwork.invariant e)

/-- Combine the separation and network conditions. -/
theorem intro [SigmaLocallyFiniteNetwork X] (h : RegularSpace X ∧ T2Space X) :
    (RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteNetwork X :=
  ⟨h, inferInstance⟩

/-- Extract the separation condition. -/
theorem regularHausdorff (h : (RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteNetwork X) :
    RegularSpace X ∧ T2Space X := h.1

/-- Extract the network condition. -/
theorem network (h : (RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteNetwork X) :
    SigmaLocallyFiniteNetwork X := h.2

end Networks.Sigma

namespace SigmaLocallyFiniteKNetwork

/-- An inducing map pulls back a σ-locally finite k-network. -/
theorem of_isInducing {f : Y → X} (hf : IsInducing f) [SigmaLocallyFiniteKNetwork X] :
    SigmaLocallyFiniteKNetwork Y := by
  obtain ⟨B, hn, hfB⟩ := out (X := X)
  refine ⟨⟨fun n ↦ Set.preimage f '' B n, ?_, fun n ↦
    locallyFinite_preimage_layer hf.continuous (hfB n)⟩⟩
  simpa only [image_iUnion] using IsKNetwork.preimage hf hn

/-- Countable families can be split into finite layers. -/
theorem of_countable [CountableKNetwork X] : SigmaLocallyFiniteKNetwork X := by
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.out (X := X)
  obtain ⟨B, he, hf⟩ := finite_layers hc
  refine ⟨⟨B, he.symm ▸ hn, fun n ↦ ?_⟩⟩
  have := (hf n).to_subtype
  exact locallyFinite_of_finite _

/-- In a Lindelöf space each layer is countable. -/
theorem countable_of_lindelof [SigmaLocallyFiniteKNetwork X] [LindelofSpace X] :
    CountableKNetwork X := by
  obtain ⟨B, hn, hf⟩ := out (X := X)
  exact ⟨⟨_, countable_iUnion fun n ↦ countable_layer (hf n), hn⟩⟩

/-- Invariance of the existence of a σ-locally finite k-network. -/
theorem invariant (e : X ≃ₜ Y) : SigmaLocallyFiniteKNetwork X ↔ SigmaLocallyFiniteKNetwork Y :=
  ⟨fun _ ↦ of_isInducing e.symm.isInducing, fun _ ↦ of_isInducing e.isInducing⟩

end SigmaLocallyFiniteKNetwork

namespace Networks.Aleph

/-- Invariance of the regular Hausdorff version. -/
theorem invariant (e : X ≃ₜ Y) :
    ((RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteKNetwork X) ↔
      (RegularSpace Y ∧ T2Space Y) ∧ SigmaLocallyFiniteKNetwork Y :=
  and_congr (PropertyCombinations.RegularHausdorff.invariant e)
    (SigmaLocallyFiniteKNetwork.invariant e)

/-- Combine the separation and network conditions. -/
theorem intro [SigmaLocallyFiniteKNetwork X] (h : RegularSpace X ∧ T2Space X) :
    (RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteKNetwork X :=
  ⟨h, inferInstance⟩

/-- Extract the separation condition. -/
theorem regularHausdorff (h : (RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteKNetwork X) :
    RegularSpace X ∧ T2Space X := h.1

/-- Extract the network condition. -/
theorem network (h : (RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteKNetwork X) :
    SigmaLocallyFiniteKNetwork X := h.2

end Networks.Aleph

/-- The singletons form a countable network on any countable space. -/
theorem CountableNetwork.of_countable [Countable X] : CountableNetwork X :=
  ⟨⟨_, countable_range (fun x : X ↦ ({x} : Set X)),
    fun x _ _ hx ↦ ⟨_, mem_range_self x, rfl, singleton_subset_iff.mpr hx⟩⟩⟩

/-- A countable basis is a countable k-network. -/
theorem CountableKNetwork.of_secondCountable [SecondCountableTopology X] : CountableKNetwork X :=
  ⟨⟨_, countable_countableBasis X, IsKNetwork.of_basis (isBasis_countableBasis X)⟩⟩

/-- A σ-locally finite basis is a σ-locally finite k-network. -/
theorem SigmaLocallyFiniteKNetwork.of_basis [SigmaLocallyFiniteBase X] :
    SigmaLocallyFiniteKNetwork X := by
  obtain ⟨B, hb, hf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  exact ⟨⟨B, IsKNetwork.of_basis hb, hf⟩⟩

/-- A countable k-network is a countable network. -/
theorem CountableKNetwork.network [CountableKNetwork X] : CountableNetwork X := by
  obtain ⟨_, hc, hn⟩ := out (X := X)
  exact ⟨⟨_, hc, hn.network⟩⟩

/-- A σ-locally finite k-network is a σ-locally finite network. -/
theorem SigmaLocallyFiniteKNetwork.network [SigmaLocallyFiniteKNetwork X] :
    SigmaLocallyFiniteNetwork X := by
  obtain ⟨_, hn, hf⟩ := out (X := X)
  exact ⟨⟨_, hn.network, hf⟩⟩

/-- In an anticompact space every countable network is a countable k-network. -/
theorem CountableKNetwork.of_anticompact [AnticompactSpace X] [CountableNetwork X] :
    CountableKNetwork X := by
  obtain ⟨_, hc, hn⟩ := CountableNetwork.out (X := X)
  exact ⟨⟨_, hc, IsKNetwork.of_anticompact hn⟩⟩

/-- In an anticompact space every σ-locally finite network is a σ-locally finite k-network. -/
theorem SigmaLocallyFiniteKNetwork.of_anticompact [AnticompactSpace X]
    [SigmaLocallyFiniteNetwork X] : SigmaLocallyFiniteKNetwork X := by
  obtain ⟨_, hn, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  exact ⟨⟨_, IsKNetwork.of_anticompact hn, hf⟩⟩

open Cardinal in
/-- A countable network bounds the network weight by ℵ₀. -/
theorem CountableNetwork.weight [CountableNetwork X] : networkWeight X ≤ ℵ₀ := by
  obtain ⟨N, hc, hn⟩ := out (X := X)
  exact (networkWeight_le_iff le_rfl).2 ⟨N, hn, Cardinal.mk_le_aleph0_iff.mpr hc⟩

/-- Spaces with a countable network are hereditarily separable. -/
theorem CountableNetwork.hereditarilySeparable [CountableNetwork X] :
    HereditarilySeparableSpace X := by
  refine ⟨fun S ↦ ?_⟩
  have := of_isInducing (IsInducing.subtypeVal (t := S))
  exact density_eq_aleph0_iff.mp
    (le_antisymm ((density_le_networkWeight S).trans weight) (aleph0_le_density _))

/-- Spaces with a countable network are hereditarily Lindelöf. -/
theorem CountableNetwork.hereditarilyLindelof [CountableNetwork X] :
    HereditarilyLindelofSpace X := by
  refine ⟨fun S _ ↦ ?_⟩
  have := of_isInducing (IsInducing.subtypeVal (t := S))
  exact isLindelof_iff_lindelofSpace.mpr (lindelofDegree_eq_aleph0_iff.mp
    (le_antisymm ((lindelofDegree_le_networkWeight S).trans weight) (aleph0_le_lindelofDegree _)))

end TopologyByExample
