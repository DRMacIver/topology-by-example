/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Pins
import Mathlib.Tactic.Choose

/-!
# Separating two alternatives

Although a prescribed list entry can move, there are only two cases. It can be
made constant on a positive subfamily or there are positive choices on both sides
of a clopen test. In the latter case the other node can be made to avoid the new
pins of both choices before we decide which one to use.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace PiNat

namespace TopologyByExample.LiphamComplexity
namespace Variable

variable {ι : Type*} {d : ℕ → (ℕ → ℕ) → ι} {b : Bool}

variable {Y : Type*} [TopologicalSpace Y] {e : ι → Y}

/-- Each pair of positions can be separated in the whole space on which the
selection will be made. -/
def Distinguishes (e : ι → Y) : Prop :=
  ∀ i j : ι, i ≠ j → ∃ C : Set Y, IsClopen C ∧ e i ∈ C ∧ e j ∉ C

/-- The parameters in a node which can still omit a point outside the original pins
always put its position inside the indicated set. -/
def Within (e : ι → Y) (F : Set ι) (n : ℕ) (a : Node d b) (C : Set Y) : Prop :=
  ∀ z ∈ a.params, d n z ∉ F → e (d n z) ∈ C

/-- A single clopen separates the possible positions in two nodes. -/
def Separated (e : ι → Y) (F : Set ι) (n : ℕ) (a c : Node d b) : Prop :=
  ∃ C : Set Y, IsClopen C ∧ Within e F n a C ∧ Within e F n c Cᶜ

theorem Separated.mono {F : Set ι} {n : ℕ} {a c a' c' : Node d b}
    (h : Separated e F n a c) (ha : a'.params ⊆ a.params)
    (hc : c'.params ⊆ c.params) : Separated e F n a' c' := by
  obtain ⟨C, hC, hu, hv⟩ := h
  exact ⟨C, hC, fun _ hz ↦ hu _ (ha hz), fun _ hz ↦ hv _ (hc hz)⟩

private theorem node_avoiding {P Q : Set (ℕ → ℕ)} {H : Set ι}
    (h : Q ⊆ avoid d P H) (hq : ¬IsMeagre (masks d b Q)) :
    ∃ a : Node d b, a.params = Q ∧ Disjoint a.pins H := by
  obtain ⟨a, he, ha⟩ := node_of_positive hq
  refine ⟨a, he, disjoint_left.mpr fun i hi hi' ↦ ?_⟩
  obtain ⟨z, hz, n, rfl⟩ := ha i hi
  exact (h hz).2 n hi'

private theorem positive_point {P : Set (ℕ → ℕ)} (hp : ¬IsMeagre (masks d b P)) :
    ∃ z ∈ P, ∀ U : Set (ℕ → ℕ), IsOpen U → z ∈ U → ¬IsMeagre (masks d b (P ∩ U)) := by
  by_contra! h
  choose U ho hz hu using fun z : P ↦ h z z.property
  obtain ⟨t, ht⟩ := positive_open_cover hp U ho
    fun z h ↦ mem_iUnion.mpr ⟨⟨z, h⟩, hz _⟩
  exact ht (hu t)

private theorem binary_test {P : Set (ℕ → ℕ)} (hp : ¬IsMeagre (masks d b P))
    (U : Set (ℕ → ℕ)) :
    ¬IsMeagre (masks d b (P ∩ U)) ∨ ¬IsMeagre (masks d b (P ∩ Uᶜ)) := by
  by_contra! h
  apply hp ((h.1.union h.2).mono ?_)
  rintro c ⟨z, hz, h⟩
  by_cases he : z ∈ U
  · exact .inl ⟨z, ⟨hz, he⟩, h⟩
  · exact .inr ⟨z, ⟨hz, he⟩, h⟩

private theorem dichotomy (he : Distinguishes e) (n : ℕ) (hd : Continuous (e ∘ d n))
    {P : Set (ℕ → ℕ)} (hp : ¬IsMeagre (masks d b P)) :
    (∃ i, ¬IsMeagre (masks d b (P ∩ (d n) ⁻¹' {i}))) ∨
    (∃ C : Set Y, IsClopen C ∧ ¬IsMeagre (masks d b (P ∩ (e ∘ d n) ⁻¹' C)) ∧
      ¬IsMeagre (masks d b (P ∩ (e ∘ d n) ⁻¹' Cᶜ))) := by
  obtain ⟨z, -, hz⟩ := positive_point hp
  rcases binary_test hp ((d n) ⁻¹' {d n z}) with h | h
  · exact .inl ⟨_, h⟩
  obtain ⟨w, hw, hw'⟩ := positive_point h
  obtain ⟨C, hc, h1, h2⟩ := he (d n z) (d n w) (Ne.symm hw.2)
  refine .inr ⟨C, hc, hz _ (hc.isOpen.preimage hd) h1, fun hm ↦ ?_⟩
  apply hw' _ (hc.compl.isOpen.preimage hd) h2
  apply hm.mono
  apply masks_mono
  exact fun _ hx ↦ ⟨hx.1.1, hx.2⟩

private theorem constant_case (he : Distinguishes e) (n : ℕ) (hd : Continuous (e ∘ d n))
    (F H : Set ι) (hh : H.Finite) (a c : Node d b) (hc : Disjoint c.pins H)
    {i : ι} (hp : ¬IsMeagre (masks d b
      (avoid d a.params (H ∪ (c.pins \ F)) ∩ (d n) ⁻¹' {i}))) :
    ∃ a' c' : Node d b, a'.params ⊆ a.params ∧ c'.params ⊆ c.params ∧
      Disjoint a'.pins H ∧ Disjoint c'.pins H ∧
      Disjoint a'.pins (c'.pins \ F) ∧ Separated e F n a' c' := by
  classical
  obtain ⟨a', ha', ha⟩ := node_avoiding inter_subset_left hp
  have hsub : a'.params ⊆ a.params := by rw [ha']; exact fun _ h ↦ h.1.1
  have hval (z) (hz : z ∈ a'.params) : d n z = i := by
    rw [ha'] at hz
    exact hz.2
  rw [disjoint_union_right] at ha
  by_cases hi : i ∈ F
  · refine ⟨a', c, hsub, Subset.rfl, ha.1, hc, ha.2, ∅, isClopen_empty, ?_, ?_⟩
    · exact fun z hz h ↦ (h ((hval z hz).symm ▸ hi)).elim
    · exact fun _ _ _ ↦ notMem_empty _
  let K := H ∪ ((insert i a'.pins) \ F)
  have hK : K.Finite := hh.union (a'.finite.insert i).sdiff
  have hck : Disjoint c.pins K := by
    refine disjoint_union_right.mpr ⟨hc, disjoint_left.mpr ?_⟩
    rintro j hj ⟨hj', hjf⟩
    rcases hj' with rfl | h
    · obtain ⟨z, hz⟩ := a'.nonempty
      have hzn := hval z hz
      rw [ha'] at hz
      exact hz.1.2 n (.inr (hzn.symm ▸ (show j ∈ c.pins \ F from ⟨hj, hjf⟩)))
    · exact disjoint_left.mp ha.2 h ⟨hj, hjf⟩
  obtain ⟨z, hz, hz'⟩ := positive_point (c.rich K hK hck)
  have hne : i ≠ d n z := by
    intro h
    apply hz.2 n
    exact .inr ⟨h ▸ mem_insert i _, h ▸ hi⟩
  obtain ⟨C, hC, hci, hcz⟩ := he _ _ hne
  obtain ⟨c', hc', hc''⟩ := node_avoiding inter_subset_left
    (hz' _ (hC.compl.isOpen.preimage hd) hcz)
  unfold K at hc''
  rw [disjoint_union_right] at hc''
  refine ⟨a', c', hsub, ?_, ha.1, hc''.1, disjoint_left.mpr ?_,
    C, hC, ?_, ?_⟩
  · rw [hc']
    exact fun _ h ↦ h.1.1
  · exact fun j hj h ↦ disjoint_left.mp hc''.2 h.1 ⟨.inr hj, h.2⟩
  · intro y hy _
    rwa [hval _ hy]
  · intro y hy _
    rw [hc'] at hy
    exact hy.2

/-- Two nodes with disjoint new pins can be refined so that a clopen also
separates the possible positions at index `n`. We can protect the new pins `H`
of an arbitrary third node throughout. -/
theorem refine_pair (he : Distinguishes e) (n : ℕ) (hd : Continuous (e ∘ d n))
    (F H : Set ι) (hh : H.Finite) (a c : Node d b)
    (ha : Disjoint a.pins H) (hc : Disjoint c.pins H) (h : Disjoint a.pins (c.pins \ F)) :
    ∃ a' c' : Node d b, a'.params ⊆ a.params ∧ c'.params ⊆ c.params ∧
      Disjoint a'.pins H ∧ Disjoint c'.pins H ∧
      Disjoint a'.pins (c'.pins \ F) ∧ Separated e F n a' c' := by
  have hp := a.rich (H ∪ (c.pins \ F)) (hh.union c.finite.sdiff)
    (disjoint_union_right.mpr ⟨ha, h⟩)
  rcases dichotomy he n hd hp with ⟨i, hi⟩ | ⟨C, hC, hp₀, hp₁⟩
  · exact constant_case he n hd F H hh a c hc hi
  obtain ⟨a₀, ha₀, h₀⟩ := node_avoiding inter_subset_left hp₀
  obtain ⟨a₁, ha₁, h₁⟩ := node_avoiding inter_subset_left hp₁
  rw [disjoint_union_right] at h₀ h₁
  let K := H ∪ ((a₀.pins ∪ a₁.pins) \ F)
  have hK : K.Finite := hh.union (a₀.finite.union a₁.finite).sdiff
  have hck : Disjoint c.pins K := by
    refine disjoint_union_right.mpr ⟨hc, disjoint_left.mpr ?_⟩
    rintro i hci ⟨h₀' | h₁', hif⟩
    · exact disjoint_left.mp h₀.2 h₀' ⟨hci, hif⟩
    · exact disjoint_left.mp h₁.2 h₁' ⟨hci, hif⟩
  rcases binary_test (c.rich K hK hck) ((e ∘ d n) ⁻¹' C) with h' | h'
  · obtain ⟨c', hc', hc''⟩ := node_avoiding inter_subset_left h'
    unfold K at hc''
    rw [disjoint_union_right] at hc''
    refine ⟨a₁, c', ?_, ?_, h₁.1, hc''.1, disjoint_left.mpr ?_, Cᶜ, hC.compl, ?_, ?_⟩
    · rw [ha₁]
      exact fun _ h ↦ h.1.1
    · rw [hc']
      exact fun _ h ↦ h.1.1
    · exact fun i hi hi' ↦ disjoint_left.mp hc''.2 hi'.1 ⟨.inr hi, hi'.2⟩
    · intro z hz _
      rw [ha₁] at hz
      exact hz.2
    · rw [compl_compl]
      intro z hz _
      rw [hc'] at hz
      exact hz.2
  · obtain ⟨c', hc', hc''⟩ := node_avoiding inter_subset_left h'
    unfold K at hc''
    rw [disjoint_union_right] at hc''
    refine ⟨a₀, c', ?_, ?_, h₀.1, hc''.1, disjoint_left.mpr ?_, C, hC, ?_, ?_⟩
    · rw [ha₀]
      exact fun _ h ↦ h.1.1
    · rw [hc']
      exact fun _ h ↦ h.1.1
    · exact fun i hi hi' ↦ disjoint_left.mp hc''.2 hi'.1 ⟨.inl hi, hi'.2⟩
    · intro z hz _
      rw [ha₀] at hz
      exact hz.2
    · intro z hz _
      rw [hc'] at hz
      exact hz.2

end Variable
end TopologyByExample.LiphamComplexity
