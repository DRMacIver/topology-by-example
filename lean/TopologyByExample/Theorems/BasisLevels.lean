/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityComponents
public import TopologyByExample.Theorems.AlmostPCountability
public import TopologyByExample.Theorems.NodecStrategy
public import TopologyByExample.Theorems.CompleteProperties
import all TopologyByExample.Theorems.BasisMultiplicityComponents
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.FunctionallyCountableGames
import TopologyByExample.Theorems.LocalVolterra

/-!
# Clopen cuts in spaces with a locally countable base

A level missed by a continuous function may be chosen separately in
each component of the intersection graph of a suitable basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HasLocallyCountableBase

variable {X : Type*} [TopologicalSpace X]

private theorem avoiding (h : HasLocallyCountableBase X)
    (hp : ∀ U : Set X, IsOpen U → SecondCountableTopology U → FunctionallyCountable U)
    {g : X → ℝ} (hg : Continuous g) :
    ∃ t : X → ℝ, Continuous t ∧ ∀ x, t x ∈ Ioo (0 : ℝ) 1 ∧ t x ≠ g x := by
  obtain ⟨B, hb, hc⟩ := h.star_countable
  have hcount (V : Set X) (hv : V ∈ B) : (g '' V).Countable := by
    have hs : SecondCountableTopology V := by
      apply (IsInducing.subtypeVal.isTopologicalBasis hb).sdiff_empty.secondCountableTopology
      refine ((hc V hv).image (Set.preimage Subtype.val)).mono ?_
      rintro _ ⟨⟨U, hu, rfl⟩, hn⟩
      obtain ⟨y, hy⟩ := ne_empty_iff_nonempty.mp hn
      exact ⟨U, ⟨hu, y.val, hy, y.property⟩, rfl⟩
    simpa only [range_comp, Subtype.range_val] using
      hp V (hb.isOpen hv) hs _ (hg.comp continuous_subtypeVal)
  let F (U : Set X) := ⋃ V ∈ component B U, g '' V
  have hF (U : Set X) (hu : U ∈ B) : (F U).Countable :=
    (countable_component hc hu).biUnion fun V hv ↦ hcount V (hv B hu fun _ _ _ e _ ↦ e)
  choose U hu hm _ using fun x : X ↦
    hb.mem_nhds_iff.mp (Filter.univ_mem (f := 𝓝 x))
  choose! r hr hn using fun A : Set ℝ ↦ fun ha : A.Countable ↦
    (ha.dense_compl ℝ).inter_open_nonempty _ isOpen_Ioo (nonempty_Ioo.mpr zero_lt_one)
  refine ⟨fun x ↦ r (F (U x)), continuous_def.mpr ?_, fun x ↦ ⟨hr _ (hF _ (hu x)), ?_⟩⟩
  · intro W _
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ⟨U x, ?_, hb.isOpen (hu x), hm x⟩
    intro y hy
    change r (F (U y)) ∈ W
    unfold F
    rw [component_eq (hu y) (hu x) ⟨y, hm y, hy⟩]
    exact hx
  intro he
  exact hn _ (hF _ (hu x)) (mem_iUnion₂.mpr ⟨U x, self_mem _ _, x, hm x, he.symm⟩)

/-- Strong zero-dimensionality follows if every second countable open
subspace has countable continuous real images. -/
theorem stronglyZeroDimensional (h : HasLocallyCountableBase X)
    (hp : ∀ U : Set X, IsOpen U → SecondCountableTopology U → FunctionallyCountable U) :
    StronglyZeroDimensionalSpace X := by
  constructor
  rintro _ _ ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩ hd
  have hpos (x : X) : 0 < |f x| + |g x| := by
    by_cases he : f x = 0
    · exact add_pos_of_nonneg_of_pos (abs_nonneg _) (abs_pos.mpr (disjoint_left.mp hd he))
    exact add_pos_of_pos_of_nonneg (abs_pos.mpr he) (abs_nonneg _)
  let u (x : X) := |f x| / (|f x| + |g x|)
  have hu : Continuous u := hf.abs.div (hf.abs.add hg.abs) fun x ↦ (hpos x).ne'
  obtain ⟨t, ht, hm⟩ := h.avoiding hp hu
  refine ⟨{x | u x < t x}, ⟨?_, isOpen_lt hu ht⟩, ?_, ?_⟩
  · have he : {x | u x < t x} = {x | u x ≤ t x} :=
      Set.ext fun x ↦ show u x < t x ↔ u x ≤ t x from
        ⟨le_of_lt, fun hle ↦ lt_of_le_of_ne hle (hm x).2.symm⟩
    rw [he]
    exact isClosed_le hu ht
  · intro x hx
    change f x = 0 at hx
    change u x < t x
    simpa [u, hx] using (hm x).1.1
  intro x hx
  change g x = 0 at hx
  have he : f x ≠ 0 := disjoint_left.mp hd.symm hx
  change ¬u x < t x
  simp [u, he, hx, (hm x).1.2.le]

/-- Apply the countable chain condition on each second countable open set. -/
theorem stronglyZeroDimensional_of_almostP (h : HasLocallyCountableBase X)
    (ha : AlmostPSpace X) : StronglyZeroDimensionalSpace X := by
  refine h.stronglyZeroDimensional fun U ho _ ↦ ?_
  exact (ha.of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal).functionallyCountable
    countableChainCondition_of_separableSpace

/-- On each second countable piece use the Rothberger game on nodec Lindelöf
Σ-spaces. -/
theorem stronglyZeroDimensional_of_nodec (h : HasLocallyCountableBase X)
    (hn : NodecSpace X) : StronglyZeroDimensionalSpace X := by
  refine h.stronglyZeroDimensional fun U _ _ ↦ ?_
  have : CountableKNetwork U := CountableKNetwork.of_secondCountable
  have : CountableNetwork U := CountableKNetwork.network
  exact FunctionallyCountable.of_strategicallyRothberger
    ((hn.of_isEmbedding IsEmbedding.subtypeVal).strategic LindelofSigma.of_countableNetwork)

end TopologyByExample.HasLocallyCountableBase
