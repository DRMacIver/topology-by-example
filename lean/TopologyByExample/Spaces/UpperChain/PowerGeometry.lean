/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UpperChain.Local
public import TopologyByExample.Theorems.ScottPairs
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.ScottPairs
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Spaces.SierpinskiPowerGroup

/-!
# The continuum Sierpiński power below a Scott chain

The order distinguishes the upper layer. Every neighbourhood meeting the
lower layer contains incomparable points. The lower layer has a chain of
size continuum, which witnesses failure of countable dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SierpinskiPower

/-- Initial segments of a well-order form an uncountable chain. -/
theorem not_countableDimensional : ¬CountableDimensionalSpace Space := by
  intro h
  obtain ⟨A, hc, hz⟩ := h.out
  let c : Set ℕ → Space := fun a b ↦ WellOrderingRel b a
  choose n hn using fun a ↦ mem_iUnion.mp (show c a ∈ ⋃ n, A n by rw [hc]; trivial)
  have diff {a b : Set ℕ} (hab : WellOrderingRel a b) : n a ≠ n b := by
    intro he
    let x : A (n b) := ⟨c a, he ▸ hn a⟩
    let y : A (n b) := ⟨c b, hn b⟩
    have hxy : y ⤳ x :=
      (IsEmbedding.subtypeVal (p := (· ∈ A (n b)))).isInducing.specializes_iff.mp
        (specLE_iff_specializes.mp ((spec (x := c a) (y := c b)).mpr
          fun i hi ↦ trans_of WellOrderingRel hi hab))
    have ho : IsOpen {z : A (n b) | z.val a} :=
      continuous_Prop.mp ((continuous_apply a : Continuous (fun z : Space ↦ z a)).comp
        continuous_subtypeVal)
    obtain ⟨C, hC, hy, hsub⟩ :=
      (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp (hz (n b))).exists_subset_of_mem_open
        (show y ∈ {z : A (n b) | z.val a} from hab) ho
    exact irrefl_of WellOrderingRel a (hsub (hxy.mem_closed hC.isClosed hy))
  have hinj : Function.Injective n := by
    intro a b e
    rcases trichotomous_of WellOrderingRel a b with h | h | h
    · exact (diff h e).elim
    · exact h
    · exact (diff h e.symm).elim
  exact Function.cantor_injective n hinj

open UpperChain

/-- The embedded power already prevents countable dimension. -/
theorem chain_not_countableDimensional : ¬CountableDimensionalSpace (Point Space) :=
  fun _ ↦ not_countableDimensional
    (PolishSpaces.countableDimensionalSpace_of_isEmbedding lowerEmbedding.isEmbedding)

private theorem incomparable {U : Set Space} (ho : IsOpen U) (h : U.Nonempty) :
    ∃ x ∈ U, ∃ y ∈ U, ¬x ⤳ y ∧ ¬y ⤳ x := by
  classical
  obtain ⟨p, hp⟩ := h
  obtain ⟨F, hf⟩ := basic ho hp
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset F
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset (insert i F)
  simp only [Finset.mem_insert, not_or] at hj
  let x (k : Set ℕ) : Space := fun a ↦ a = k ∨ a ∈ F
  have hx (k) : x k ∈ U :=
    (specLE_iff_forall_isOpen.mp ((spec (x := fun a ↦ a ∈ F ∧ p a)
      (y := x k)).mpr fun _ h ↦ Or.inr h.1)) U ho hf
  refine ⟨x i, hx i, x j, hx j, fun h ↦ ?_, fun h ↦ ?_⟩
  · exact (spec.mp (specLE_iff_specializes.mpr h) j (.inl rfl)).elim hj.1 hj.2
  · exact (spec.mp (specLE_iff_specializes.mpr h) i (.inl rfl)).elim (Ne.symm hj.1) hi

local notation "ι₀" => Point.lower (K := Space)
local notation "ι₁" => Point.upper (K := Space)

private theorem lower_preserved (e : Point Space ≃ₜ Point Space) (z : Point Space)
    (hz : z ∈ range ι₀) : e z ∈ range ι₀ := by
  by_contra hn
  have he : e z ∈ range ι₁ := by
    have : e z ∈ range ι₀ ∪ range ι₁ := by rw [cover]; trivial
    exact this.resolve_left hn
  have ho := (upperEmbedding (K := Space)).isOpen_range.preimage e.continuous
  obtain ⟨p, rfl⟩ := hz
  obtain ⟨x, ⟨a, ha⟩, y, hy, hxy, hyx⟩ :=
    incomparable (ho.preimage lowerEmbedding.continuous) ⟨p, he⟩
  have h := comparable a (e (ι₀ y))
  rw [show ι₁ a = e (ι₀ x) from ha] at h
  rcases h with h | h
  · exact hxy (lowerEmbedding.isInducing.specializes_iff.mp
      (e.isEmbedding.isInducing.specializes_iff.mp h))
  · exact hyx (lowerEmbedding.isInducing.specializes_iff.mp
      (e.isEmbedding.isInducing.specializes_iff.mp h))

/-- The upper layer is invariant as exactly the points admitting a chain
neighbourhood. Hence the two compact-open tests split. -/
theorem chain_compactOpen :
    CompactOpenHomeoGroup (Point Space) := by
  have := compactOpen
  apply compactOpen_of_invariant
  intro e z
  exact ⟨fun h ↦ by simpa using lower_preserved e.symm (e z) h, lower_preserved e z⟩

end TopologyByExample.SierpinskiPower
