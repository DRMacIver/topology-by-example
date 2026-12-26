/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalHomotopy
public import TopologyByExample.Spaces.DirectionalIntervalProducts
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.HomologyPairs

/-!
# Weak contractibility in every power

Homotopies from a separable metric domain can be chosen independently
on the coordinates of a product. Apply this in each basic open box.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open ContinuousMap LocalHomotopy

variable {ι X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {f : Y → (ι → Point)} {B : ι → Block}

/-- Every map from a second countable metrizable space to a box contracts,
by using the same time parameter in every coordinate. -/
theorem null_of_box [MetrizableSpace X] [SecondCountableTopology X]
    (hf : IsEmbedding f) (hr : range f = box B) (F : C(X, Y)) : F.Nullhomotopic := by
  have hm (y : Y) : f y ∈ box B := hr ▸ mem_range_self y
  let u (i : ι) : C(X, (B i).carrier) :=
    ⟨fun x ↦ ⟨f (F x) i, hm _ i⟩,
      ((continuous_apply i).comp (hf.continuous.comp F.continuous)).subtype_mk _⟩
  let H (i : ι) := ((B i).contract (u i)).some
  let h : I × X → ι → Point := fun z i ↦ (H i z).val
  have hc : Continuous h := continuous_pi fun i ↦
    continuous_subtypeVal.comp (H i).continuous
  have hs : ∀ z, h z ∈ range f := fun z ↦ by
    rw [hr]
    exact fun i ↦ (H i z).property
  choose g hg using hs
  have he : f ∘ g = h := funext hg
  have hv : Continuous g := hf.toIsInducing.continuous_iff.mpr (he.symm ▸ hc)
  have hb : (fun i ↦ (B i).base.val) ∈ range f := by
    rw [hr]
    exact fun i ↦ (B i).base.property
  obtain ⟨y, hy⟩ := hb
  refine ⟨y, ⟨⟨⟨g, hv⟩, ?_, ?_⟩⟩⟩
  · intro x
    apply hf.injective
    change f (g (0, x)) = f (F x)
    rw [hg]
    funext i
    exact congrArg Subtype.val ((H i).apply_zero x)
  intro x
  apply hf.injective
  change f (g (1, x)) = f y
  rw [hg, hy]
  funext i
  exact congrArg Subtype.val ((H i).apply_one x)

/-- A product of blocks is weakly contractible. -/
theorem weak_of_box (hf : IsEmbedding f) (hr : range f = box B) : WeakContractible Y := by
  have hb : (fun i ↦ (B i).base.val) ∈ range f := by
    rw [hr]
    exact fun i ↦ (B i).base.property
  obtain ⟨y, -⟩ := hb
  exact ⟨⟨y⟩, fun _ F ↦ null_of_box hf hr F⟩

/-- All powers are weakly contractible, irrespective of the index set. -/
theorem weakContractible (ι : Type*) : WeakContractible (ι → Space) :=
  weak_of_box embedding_incl range_incl

/-- The open boxes give a basis of weakly contractible sets. -/
theorem basis_weakContractible (ι : Type*) :
    LocalHomotopy.Basis (fun V : Set (ι → Space) ↦ WeakContractible V) := by
  intro x S hs
  obtain ⟨U, ht, ho, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨V, hv, hxv, hsub, B, he⟩ := refine_box ho hx
  exact ⟨V, hv.mem_nhds hxv, hv, hsub.trans ht,
    weak_of_box (embedding_incl.comp IsEmbedding.subtypeVal) he⟩

/-- Each power is locally simply connected. -/
theorem locallySimplyConnected (ι : Type*) : LocalSimple (ι → Space) := by
  intro x S hs
  obtain ⟨V, hv, ho, ht, hw⟩ := basis_weakContractible ι x S hs
  exact ⟨V, hv, ho, ht, simplyConnected_of_weak hw⟩

end TopologyByExample.DirectionalInterval
