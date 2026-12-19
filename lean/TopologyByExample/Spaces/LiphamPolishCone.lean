/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LiphamCompleteCone
public import TopologyByExample.Theorems.PolishBiconnectedVL.MetricIdentification
public import TopologyByExample.Spaces.RSWPol
import TopologyByExample.Theorems.StripDimension
import TopologyByExample.Operators.CountablePower

/-!
# A Polish cone with points of different local dimension

Every open set meeting the fibre contains a copy of the Rubin–Schori–Walsh–Pol space.
The unmarked graph, on the other hand, embeds in a strip over a zero-dimensional space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.LiphamPolishCone

open PolishBiconnectedVL

/-- The fibre used to obstruct homogeneity. -/
abbrev Fibre := ℕ → RSWSpace

local instance : Infinite RSWSpace := rswSpace_infinite
local instance : IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
local instance : TotallyDisconnectedSpace RSWSpace := rswSpace_totallyDisconnected

/-- Any nonempty open subset of a countable power contains a copy of the factor. -/
private theorem contains_factor {X : Type} [TopologicalSpace X] {U : Set (ℕ → X)}
    (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ f : X → (ℕ → X), IsInducing f ∧ ∀ x, f x ∈ U := by
  obtain ⟨a, ha⟩ := hu
  obtain ⟨I, s, hs, hsub⟩ := isOpen_pi_iff.mp ho a ha
  obtain ⟨n, hn⟩ := I.finite_toSet.exists_notMem
  let f : X → ℕ → X := Function.update a n
  refine ⟨f, ?_, fun x ↦ hsub fun i hi ↦ ?_⟩
  · have hc : Continuous f := continuous_const.update n continuous_id
    refine IsInducing.of_comp hc (continuous_apply n) ?_
    have he : (fun z : ℕ → X ↦ z n) ∘ f = id := by ext; simp [f]
    rw [he]
    exact IsInducing.id
  · have hne : i ≠ n := fun h ↦ hn (h ▸ hi)
    simpa only [f, Function.update_of_ne hne] using (hs i hi).2

/-- The unmarked part of the metric identification embeds in a strip. -/
private theorem strip :
    ∃ f : ↥(setAᶜ : Set BaseY) → (TestIndex × Cantor) × ℝ, IsInducing f := by
  let e := Homeomorph.prodAssoc TestIndex Cantor ℝ
  exact ⟨_, e.symm.isInducing.comp
    ((IsInducing.id.prodMap (IsInducing.subtypeVal (t := ZSet))).comp IsInducing.subtypeVal)⟩

variable (data : TestFamilyData) (p : QuotX data)

/-- Cone over the metric identification with a power of the strongly infinite-dimensional
space as fibre. -/
abbrev Blow := ConeBlowUp (QuotX data) p Fibre

/-- No homeomorphism can take a point of the fibre to an unmarked point of the graph. -/
theorem not_homogeneous (hp : p ∉ setDX data) : ¬HomogeneousSpace (Blow data p) := by
  let A := ↥(setAᶜ : Set BaseY)
  let u : A → QuotX data := QuotX.unm
  let W := u ⁻¹' ({p}ᶜ : Set (QuotX data))
  have ho : IsOpen W := isOpen_compl_singleton.preimage (isOpenEmbedding_unm data).continuous
  let j : W → ↥({p}ᶜ : Set (QuotX data)) := fun x ↦ ⟨u x, x.property⟩
  have hj : IsOpenEmbedding j := by
    apply (IsOpenEmbedding.of_comp_iff j isOpen_compl_singleton.isOpenEmbedding_subtypeVal).mp
    exact (isOpenEmbedding_unm data).comp ho.isOpenEmbedding_subtypeVal
  let g : W → Blow data p := ConeBlowUp.graph ∘ j
  have hg : IsOpenEmbedding g := ConeBlowUp.isOpenEmbedding_graph.comp hj
  intro hh
  obtain ⟨w⟩ := show Nonempty W from by
    have hu : ∃ y : A, u y = p := by
      cases p with
      | mark d => exact (hp (mem_range_self d)).elim
      | unm y => exact ⟨y, rfl⟩
    obtain ⟨y, hy⟩ := hu
    obtain ⟨i, hi⟩ := exists_ne y.val.1
    let z : A := ⟨(i, y.val.2), fun hz ↦ y.property ⟨trivial, hz.2⟩⟩
    have hz : z ≠ y := fun h ↦ hi (congrArg (fun w : A ↦ w.val.1) h)
    refine ⟨⟨z, ?_⟩⟩
    intro he
    exact hz ((isOpenEmbedding_unm data).injective ((show u z = p from he).trans hy.symm))
  let k : Fibre → Blow data p := ConeBlowUp.fibre
  have hk : IsEmbedding k := ConeBlowUp.isClosedEmbedding_fibre.isEmbedding
  let a : Fibre := Classical.arbitrary _
  obtain ⟨e, he⟩ := hh.out (k a) (g w)
  obtain ⟨f, hf, hsub⟩ := contains_factor
    (hg.isOpen_range.preimage (e.continuous.comp hk.continuous)) ⟨a, w, he.symm⟩
  choose r hr using hsub
  have hri : IsInducing r := by
    apply hg.isInducing.of_comp_iff.mp
    rw [show g ∘ r = e ∘ k ∘ f from funext hr]
    exact e.isInducing.comp (hk.isInducing.comp hf)
  obtain ⟨t, ht⟩ := strip
  exact rswSpace_not_dimAtMostOne
    (PolishSpaces.dimAtMostOne_of_strip (ht.comp (IsInducing.subtypeVal.comp hri)))

end TopologyByExample.LiphamPolishCone
