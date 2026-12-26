/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Ordinal.Exponential
public import Mathlib.SetTheory.Ordinal.Topology
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.NatEmbedding
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.ParticularPointTopologies
import Mathlib.Topology.Order.SuccPred

/-!
# Elementary witnesses for subspace questions

The open and closed extensions control the closure of the original space. A product
with a space having a generic point gives a dense copy of the first factor, with
openness and compactness of the closure controlled by the second factor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SubspaceExperiment

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A nonisolated singleton and its proper dense complement in any nondiscrete space. -/
theorem nonisolated (h : ¬DiscreteTopology X) :
    ∃ x : X, ¬IsOpen ({x} : Set X) ∧ {x}ᶜ ≠ (univ : Set X) ∧ Dense ({x}ᶜ : Set X) := by
  obtain ⟨x, hx⟩ := not_forall.mp (mt discreteTopology_iff_isOpen_singleton.mpr h)
  exact ⟨x, hx, compl_ne_univ.mpr (singleton_nonempty x),
    dense_compl_singleton_iff_not_open.mpr hx⟩

/-- Failure of the Tᴅ axiom is witnessed on a singleton. -/
theorem notTD (h : ¬TDSpace X) : ∃ x : X, ¬IsLocallyClosed ({x} : Set X) :=
  not_forall.mp fun h' ↦ h ⟨h'⟩

/-- In a product of two nondiscrete spaces, keep the corner at two nonisolated
points while deleting the rest of the two slices through the corner. -/
theorem denseNonopenProduct (hx : ¬DiscreteTopology X) (hy : ¬DiscreteTopology Y) :
    ∃ s : Set (X × Y), Dense s ∧ ¬IsOpen s := by
  obtain ⟨x, _, _, hx⟩ := nonisolated hx
  obtain ⟨y, hy, _, hd⟩ := nonisolated hy
  let s : Set (X × Y) := insert (x, y) ({x}ᶜ ×ˢ {y}ᶜ)
  have ht : (fun t ↦ (x, t)) ⁻¹' s = {y} := by
    ext t
    simp [s]
  refine ⟨s, (hx.prod hd).mono (subset_insert _ _), fun h ↦ hy ?_⟩
  rw [← ht]
  exact h.preimage (continuous_const.prodMk continuous_id)

private theorem ordinalWindow {α : Ordinal} {x : Iio α} {s : Set (Iio α)}
    (h : s ∈ 𝓝 x) (hmin : ¬IsMin x.val) :
    ∃ b < x.val, ∀ y : Iio α, b < y.val → y.val ≤ x.val → y ∈ s := by
  rw [IsEmbedding.subtypeVal.nhds_eq_comap x] at h
  obtain ⟨v, hv, hsub⟩ := h
  obtain ⟨b, hb, hbv⟩ :=
    (SuccOrder.hasBasis_nhds_Ioc_of_exists_lt (not_isMin_iff.mp hmin)).mem_iff.mp hv
  exact ⟨b, hb, fun _ h₁ h₂ ↦ hsub (hbv ⟨h₁, h₂⟩)⟩

/-- Deleting the nonzero limits below ω² leaves a dense set which is not open at ω². -/
theorem denseNonopenOrdinal {α : Ordinal}
    (hα : Ordinal.omega0 ^ (2 : Ordinal) < α) :
    ∃ s : Set (Iio α), Dense s ∧ ¬IsOpen s := by
  have hs : Ordinal.omega0 ^ (2 : Ordinal) = Ordinal.omega0 * Ordinal.omega0 := by
    rw [show (2 : Ordinal) = ((2 : ℕ) : Ordinal) by norm_num, Ordinal.opow_natCast, sq]
  rw [hs] at hα
  let a : Iio α := ⟨Ordinal.omega0 * Ordinal.omega0, hα⟩
  let s := {x : Iio α | Order.IsSuccLimit x.val → a ≤ x}
  refine ⟨s, dense_iff_inter_open.mpr ?_, ?_⟩
  · rintro U hu ⟨x, hx⟩
    by_cases h : Order.IsSuccLimit x.val
    · obtain ⟨b, hb, hsub⟩ := ordinalWindow (hu.mem_nhds hx) h.not_isMin
      let y : Iio α := ⟨Order.succ b, (h.succ_lt hb).trans x.property⟩
      exact ⟨y, hsub y (Order.lt_succ b) (h.succ_lt hb).le,
        fun h' ↦ (Order.not_isSuccLimit_succ b h').elim⟩
    · exact ⟨x, hx, fun h' ↦ (h h').elim⟩
  · intro ho
    have hlim : Order.IsSuccLimit a.val :=
      Ordinal.isSuccLimit_mul_right Ordinal.omega0_pos Ordinal.isSuccLimit_omega0
    obtain ⟨b, hb, hsub⟩ := ordinalWindow (ho.mem_nhds (show a ∈ s from fun _ ↦ le_rfl))
      hlim.not_isMin
    let k := Order.succ (b / Ordinal.omega0)
    have hk : k < Ordinal.omega0 :=
      Ordinal.isSuccLimit_omega0.succ_lt ((Ordinal.lt_mul_iff_div_lt Ordinal.omega0_ne_zero).mp hb)
    have hlt : Ordinal.omega0 * k < a.val := mul_lt_mul_of_pos_left hk Ordinal.omega0_pos
    let y : Iio α := ⟨Ordinal.omega0 * k, hlt.trans hα⟩
    have hy := hsub y (Ordinal.lt_mul_succ_div b Ordinal.omega0_ne_zero) hlt.le
    exact hlt.not_ge (hy (Ordinal.isSuccLimit_mul_left Ordinal.isSuccLimit_omega0
      (lt_of_le_of_lt zero_le (Order.lt_succ _))))

/-- An infinite Hausdorff space contains a proper, locally closed copy of the discrete
naturals. Pass to the tail of a discrete sequence to ensure properness. -/
theorem discreteNaturals (X : Type*) [TopologicalSpace X] [T2Space X] [Infinite X] :
    ∃ f : ℕ → X, IsEmbedding f ∧ range f ≠ univ ∧ IsLocallyClosed (range f) := by
  obtain ⟨f, hf⟩ := exists_topology_isEmbedding_nat X
  have hs : IsEmbedding Nat.succ :=
    (show Function.LeftInverse Nat.pred Nat.succ from Nat.pred_succ).isEmbedding
      continuous_of_discreteTopology continuous_of_discreteTopology
  have he := hf.comp hs
  refine ⟨_, he, ?_, he.isInducing.isDiscrete_range.isLocallyClosed⟩
  intro hall
  obtain ⟨n, hn⟩ : f 0 ∈ range (f ∘ Nat.succ) := hall.symm ▸ mem_univ (f 0)
  exact Nat.succ_ne_zero n (hf.injective hn)

/-- A nonempty space is open and dense in its compact ultraconnected open extension. -/
theorem openExtension (Y : Type*) [TopologicalSpace Y] [Nonempty Y] :
    CompactSpace (OpenExtension Y) ∧ UltraconnectedSpace (OpenExtension Y) ∧
      HasFocalPoint (OpenExtension Y) ∧
      ∃ f : Y → OpenExtension Y, IsOpenEmbedding f ∧ range f ≠ univ ∧ Dense (range f) := by
  refine ⟨inferInstance, inferInstance, OpenExtension.hasFocalPoint, _,
    OpenExtension.isOpenEmbedding_some, ?_, OpenExtension.denseRange_some⟩
  rw [OpenExtension.range_some]
  exact compl_ne_univ.mpr (singleton_nonempty _)

/-- Every space is closed and nowhere dense in its separable closed extension. -/
theorem closedExtension (Y : Type*) [TopologicalSpace Y] :
    SeparableSpace (ClosedExtension Y) ∧ HasGenericPoint (ClosedExtension Y) ∧
      ∃ f : Y → ClosedExtension Y, IsClosedEmbedding f ∧ range f ≠ univ ∧
        IsNowhereDense (range f) := by
  refine ⟨inferInstance, ClosedExtension.hasGenericPoint, _,
    ClosedExtension.isClosedEmbedding_some, ?_, ?_⟩
  · rw [ClosedExtension.range_some]
    exact compl_ne_univ.mpr (singleton_nonempty _)
  · rw [ClosedExtension.range_some]
    exact (isClosed_compl_and_isNowhereDense_compl.mpr
      ⟨ClosedExtension.isOpen_singleton_point, ClosedExtension.dense_singleton_point⟩).2

omit [TopologicalSpace Y] [TopologicalSpace Z] in
/-- A horizontal slice is the fibre of the second projection. -/
theorem range_slice (p : Z) :
    range (fun y : Y ↦ (y, p)) = Prod.snd ⁻¹' {p} := by
  ext ⟨y, z⟩
  exact ⟨fun ⟨_, h⟩ ↦ (congrArg Prod.snd h).symm, fun h ↦ ⟨y, Prod.ext rfl (Eq.symm h)⟩⟩

/-- In a product with a generic point in the second factor, the slice at that point
is dense. If the second factor has another point, this slice is proper. -/
theorem genericSlice [Nonempty Y] [Nontrivial Z] {p : Z} (hp : Dense ({p} : Set Z)) :
    IsEmbedding (fun y : Y ↦ (y, p)) ∧ range (fun y : Y ↦ (y, p)) ≠ univ ∧
      Dense (range (fun y : Y ↦ (y, p))) ∧
      (IsOpen (range (fun y : Y ↦ (y, p))) ↔ IsOpen ({p} : Set Z)) := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨q, hq⟩ := exists_ne p
  rw [range_slice]
  refine ⟨isEmbedding_prodMkLeft p, ?_, hp.preimage isOpenMap_snd,
    fun h ↦ h.preimage (continuous_const (y := y) |>.prodMk continuous_id),
    fun h ↦ h.preimage continuous_snd⟩
  exact fun he ↦ hq (show (y, q) ∈ Prod.snd ⁻¹' {p} from he.symm ▸ mem_univ _)

/-- A slice of the indiscrete double is dense but not open. -/
theorem indiscreteDouble (Y : Type*) [TopologicalSpace Y] [Nonempty Y] :
    ¬T0Space (Y × WithTopology Bool ⊤) ∧
      ∃ f : Y → Y × WithTopology Bool ⊤, IsEmbedding f ∧ range f ≠ univ ∧
        Dense (range f) ∧ ¬IsOpen (range f) := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨p, q, hpq⟩ := exists_pair_ne (WithTopology Bool ⊤)
  obtain ⟨he, hne, hd, ho⟩ := genericSlice (Y := Y) (dense_indiscrete (singleton_nonempty p))
  refine ⟨fun _ ↦ IndiscreteTopology.not_t0Space (X := WithTopology Bool ⊤)
      (isEmbedding_prodMkRight y).t0Space,
    _, he, hne, hd, fun h ↦ ?_⟩
  rcases (_root_.IndiscreteTopology.isOpen_iff _).mp (ho.mp h) with h | h
  · exact (singleton_nonempty p).ne_empty h
  · exact hpq.symm (show q ∈ ({p} : Set _) from h.symm ▸ mem_univ _)

/-- A nonempty space embeds as a proper open dense subset with noncompact closure.
Use the special point in the particular point topology on a countably infinite set. -/
theorem particularPointProduct (Y : Type*) [TopologicalSpace Y] [Nonempty Y] :
    ∃ f : Y → Y × ClosedExtension ℕ, IsOpenEmbedding f ∧ range f ≠ univ ∧
      Dense (range f) ∧ ¬IsCompact (closure (range f)) := by
  obtain ⟨he, hne, hd, ho⟩ := genericSlice (Y := Y) (Z := ClosedExtension ℕ)
    ClosedExtension.dense_singleton_point
  refine ⟨_, ⟨he, ho.mpr ClosedExtension.isOpen_singleton_point⟩, hne, hd, ?_⟩
  rw [hd.closure_eq, isCompact_univ_iff]
  intro _
  have h : CompactSpace (ClosedExtension ℕ) :=
    Function.Surjective.compactSpace (continuous_snd (X := Y)) Prod.snd_surjective
  exact not_finite_iff_infinite.mpr (inferInstance : Infinite ℕ)
    (ClosedExtension.compactSpace_iff_finite.mp h)

end TopologyByExample.SubspaceExperiment
