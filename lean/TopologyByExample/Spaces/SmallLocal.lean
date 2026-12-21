/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SmallAntipodal
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.SparseTwin004

/-!
# Fundamental groups and continuous real functions on the small envelope

Loops stay in the old copy or in contractible components of the remainder.
If the old copy is Baire without isolated points, every neighbourhood of
the tip is dense and all real-valued continuous functions are constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

namespace SmallEnvelope

variable {X : Type} [TopologicalSpace X]

private theorem finite_at {S : Set X} [hf : FiniteFundamentalGroupSpace S]
    {x : X} (hx : x ∈ S) (h : ∀ y, Joined x y → y ∈ S) :
    Finite (FundamentalGroup X x) := by
  let y : S := ⟨x, hx⟩
  have := hf.out y
  apply Finite.of_surjective (FundamentalGroup.map (ContinuousMap.subtypeVal S) y)
  rintro ⟨a⟩
  induction a using Path.Homotopic.Quotient.ind with | mk p =>
  let q : Path y y :=
    { toFun := fun t ↦ ⟨p t, h _ ⟨(p.subpath 0 t).cast p.source.symm rfl⟩⟩
      continuous_toFun := p.continuous.subtype_mk _
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  exact ⟨FundamentalGroup.fromPath ⟦q⟧, rfl⟩

variable [T2Space X]

/-- The original copy carries all possibly nontrivial fundamental groups. -/
theorem finiteFundamentalGroup [SequentialSpace X] [FiniteFundamentalGroupSpace X] :
    FiniteFundamentalGroupSpace (SmallEnvelope X) := by
  constructor
  intro y
  by_cases hy : y ∈ range old
  · have : FiniteFundamentalGroupSpace (range (old : X → SmallEnvelope X)) :=
      finiteFundamentalGroupSpace_of_homeomorph old_embedding.isEmbedding.toHomeomorph
    exact finite_at hy (fun _ h ↦ (path_mem h).mp hy)
  have hs : pathComponent y ⊆ rest X := fun _ h ↦ mt (path_mem h).mpr hy
  have := contractible_of_connected_rest hs isPathConnected_pathComponent.isConnected
  have : SimplyConnectedSpace (pathComponent y) := CWComplexes.contractible_simplyConnected
  have : FiniteFundamentalGroupSpace (pathComponent y) :=
    CWComplexes.simplyConnected_finiteFundamentalGroup
  exact finite_at (mem_pathComponent_self y) (fun _ h ↦ h)

variable [BaireSpace X] [PerfectSpace X]

/-- An open set containing the tip is dense if countable sets have dense
complements in the Baire space of original points. -/
theorem dense_tip {W : Set (SmallEnvelope X)} (ho : IsOpen W) (ht : tip ∈ W) : Dense W := by
  obtain ⟨D, hd, hc, hr⟩ := tip_bounds ho ht
  have hit {V K : Set X} (hv : IsOpen V) (hne : V.Nonempty) (hk : K.Countable) :
      ∃ x ∈ V, x ∉ K ∧ old x ∈ W := by
    obtain ⟨x, hx, hw⟩ :=
      (dense_compl_of_countable_of_baireSpace (hk.union hc)).inter_open_nonempty V hv hne
    exact ⟨x, hx, fun h ↦ hw (Or.inl h), Classical.byContradiction fun h ↦ hw (Or.inr h)⟩
  intro y
  by_cases hy : y ∈ W
  · exact subset_closure hy
  apply mem_closure_iff.mpr
  intro U hu hyu
  by_cases h : y ∈ range old
  · obtain ⟨a, rfl⟩ := h
    obtain ⟨x, hx, _, hw⟩ :=
      hit (hu.preimage old_embedding.continuous) ⟨a, hyu⟩ countable_empty
    exact ⟨old x, hx, hw⟩
  obtain ⟨u, huD, rfl⟩ := (hr h).resolve_left hy
  obtain ⟨A, V, K, _, _, ha, hv, hav, _, hk, hsub⟩ := added_basis hu hd huD hyu
  obtain ⟨x, hx, hn, hw⟩ := hit hv ((Filter.nonempty_of_mem ha).mono hav) hk
  exact ⟨old x, hsub ⟨Or.inl (mem_image_of_mem _ hx), by simpa using hn⟩, hw⟩

/-- Every continuous real function takes the value at the tip everywhere. -/
theorem stronglyConnected : StronglyConnectedSpace (SmallEnvelope X) := by
  constructor
  intro f x y
  have he (z : SmallEnvelope X) : f z = f tip := by
    by_contra hn
    obtain ⟨U, V, hu, hv, hz, ht, hd⟩ := t2_separation hn
    have h := dense_tip (hv.preimage f.continuous) ht
    obtain ⟨w, hw, hw'⟩ := h.inter_open_nonempty _ (hu.preimage f.continuous) ⟨z, hz⟩
    exact disjoint_left.mp hd hw hw'
  exact (he x).trans (he y).symm

end SmallEnvelope

namespace SmallAntipodal

attribute [local instance] AntipodalSequences.hausdorff AntipodalSequences.nontrivial
  AntipodalSequences.path_connected AntipodalSequences.baire AntipodalSequences.second_countable
  AntipodalSequences.finiteFundamentalGroup

/-- Every fundamental group is finite. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space :=
  SmallEnvelope.finiteFundamentalGroup

/-- No continuous real function separates any two points. -/
theorem stronglyConnected : StronglyConnectedSpace Space := by
  have : PathConnectedSpace AntipodalSequences.Space := PathPreconnectedSpace.pathConnectedSpace
  exact SmallEnvelope.stronglyConnected

/-- The only cozero sets are the empty set and the whole space. -/
theorem cozeroComplemented : CozeroComplementedSpace Space := by
  have := stronglyConnected
  have : BasicallyDisconnectedSpace Space := stronglyConnected_basicallyDisconnected
  exact basicallyDisconnected_cozeroComplemented

end SmallAntipodal

end TopologyByExample
