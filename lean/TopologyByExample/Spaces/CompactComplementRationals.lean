/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.RatLemmas
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A compact homogeneous space that is not locally compact

The witness is the set of rational numbers with the topology whose nonempty open sets are the
usual open sets with compact complement. Every homeomorphism of the rationals, in particular
every translation, is a homeomorphism of this topology, so the space is homogeneous. It is
compact: a nonempty member of an open cover leaves only a compact set of rationals to cover, and
the other members are open in the usual sense.

It is not locally compact at `0`. A neighbourhood of `0` contains a nonempty open set `V` whose
complement is a compact set of rationals, hence has empty interior, so `1` is a limit of a sequence
`q` in `V`. If a compact neighbourhood `s` of `0` avoided `1`, the sequence would have a cluster
point `y ≠ 1` in `s`; but a tail of the sequence together with `1` is a compact set of rationals
avoiding `y`, and its complement is an open neighbourhood of `y` missing that tail.

The declarations are in the namespace `TopologyByExample.CompactComplementRationals`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.CompactComplementRationals

/-- The openness condition of the witness: empty, or open with compact complement in the usual
topology of the rationals. -/
def IsCoOpen (U : Set ℚ) : Prop := U = ∅ ∨ (IsOpen U ∧ IsCompact Uᶜ)

/-- A union of sets satisfying `IsCoOpen` satisfies `IsCoOpen`. -/
theorem isCoOpen_sUnion (S : Set (Set ℚ)) (hS : ∀ s ∈ S, IsCoOpen s) : IsCoOpen (⋃₀ S) := by
  have ho : IsOpen (⋃₀ S) := isOpen_sUnion fun t ht ↦ by
    rcases hS t ht with h | h
    · rw [h]; exact isOpen_empty
    · exact h.1
  by_cases h : ∃ s ∈ S, s ≠ ∅
  · obtain ⟨s, hs, hne⟩ := h
    exact Or.inr ⟨ho, ((hS s hs).resolve_left hne).2.of_isClosed_subset ho.isClosed_compl
      (compl_subset_compl.2 (subset_sUnion_of_mem hs))⟩
  · push Not at h
    exact Or.inl (sUnion_eq_empty.2 h)

/-- The topology on the rationals whose nonempty open sets are the usual open sets with compact
complement. -/
@[instance_reducible]
def coTop : TopologicalSpace ℚ where
  IsOpen := IsCoOpen
  isOpen_univ := Or.inr ⟨isOpen_univ, by simp⟩
  isOpen_inter U V hU hV := by
    rcases hU with hU | hU
    · exact Or.inl (by simp [hU])
    rcases hV with hV | hV
    · exact Or.inl (by simp [hV])
    exact Or.inr ⟨hU.1.inter hV.1, by rw [compl_inter]; exact hU.2.union hV.2⟩
  isOpen_sUnion := isCoOpen_sUnion

/-- The carrier of the witness: a copy of the rational numbers. -/
structure CQ : Type where
  /-- A rational number as a point of the witness. -/
  toCQ ::
  /-- The rational number underlying a point of the witness. -/
  val : ℚ

open CQ

/-- The topology of the witness, transported from `coTop`. -/
instance : TopologicalSpace CQ := coTop.coinduced toCQ

/-- Openness in the witness unfolds to its defining condition. -/
theorem isOpen_iff (U : Set CQ) : IsOpen U ↔ IsCoOpen (toCQ ⁻¹' U) := Iff.rfl

/-- Open sets of the witness are open in the usual topology. -/
theorem isOpen_usual {U : Set CQ} (hU : IsOpen U) : IsOpen (toCQ ⁻¹' U) := by
  rcases hU with h | h
  · rw [h]; exact isOpen_empty
  · exact h.1

/-- Preimages under homeomorphisms of the rationals preserve `IsCoOpen`. -/
theorem isCoOpen_preimage (h : ℚ ≃ₜ ℚ) {W : Set ℚ} (hW : IsCoOpen W) : IsCoOpen (h ⁻¹' W) := by
  rcases hW with hW | hW
  · exact Or.inl (by simp [hW])
  · refine Or.inr ⟨hW.1.preimage h.continuous, ?_⟩
    rw [← preimage_compl, h.isCompact_preimage]
    exact hW.2

/-- Every homeomorphism of the rationals is continuous for the witness topology. -/
theorem continuous_of_homeomorph (h : ℚ ≃ₜ ℚ) : Continuous (fun x : CQ ↦ toCQ (h x.val)) :=
  ⟨fun _ hU ↦ isCoOpen_preimage h hU⟩

/-- A homeomorphism of the rationals as a homeomorphism of the witness. -/
def lift (h : ℚ ≃ₜ ℚ) : CQ ≃ₜ CQ where
  toFun x := toCQ (h x.val)
  invFun x := toCQ (h.symm x.val)
  left_inv x := by simp
  right_inv x := by simp
  continuous_toFun := continuous_of_homeomorph h
  continuous_invFun := continuous_of_homeomorph h.symm

/-- The witness is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace CQ :=
  ⟨fun x y ↦ ⟨lift (Homeomorph.addRight (y.val - x.val)), by
    change toCQ (x.val + (y.val - x.val)) = y
    simp⟩⟩

/-- The witness is compact. -/
instance : CompactSpace CQ := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (mem_univ (toCQ 0)))
  have hne : toCQ ⁻¹' U i₀ ≠ ∅ := ne_of_mem_of_not_mem' (show (0 : ℚ) ∈ toCQ ⁻¹' U i₀ from hi₀)
    (notMem_empty _)
  have h₀ := (hU i₀).resolve_left hne
  obtain ⟨t, ht⟩ := h₀.2.elim_finite_subcover (fun i ↦ toCQ ⁻¹' U i) (fun i ↦ isOpen_usual (hU i))
    (fun x _ ↦ by simpa using hcov (mem_univ (toCQ x)))
  refine ⟨insert i₀ t, fun x _ ↦ ?_⟩
  by_cases hx : x.val ∈ toCQ ⁻¹' U i₀
  · exact mem_biUnion (Finset.mem_insert_self _ _) hx
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht hx)
    exact mem_biUnion (Finset.mem_insert_of_mem hi) hxi

/-- The witness is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace CQ := by
  intro hlc
  have hn : ({toCQ 1}ᶜ : Set CQ) ∈ 𝓝 (toCQ 0) := by
    refine IsOpen.mem_nhds (Or.inr ⟨?_, ?_⟩) (by simp)
    · have : toCQ ⁻¹' ({toCQ 1}ᶜ : Set CQ) = {(1 : ℚ)}ᶜ := by ext; simp
      rw [this]; exact isOpen_compl_singleton
    · have : (toCQ ⁻¹' ({toCQ 1}ᶜ : Set CQ))ᶜ = {(1 : ℚ)} := by ext; simp
      rw [this]; exact isCompact_singleton
  obtain ⟨s, hs, hsn, hsc⟩ := local_compact_nhds hn
  obtain ⟨V, hVs, hVo, hV0⟩ := mem_nhds_iff.1 hs
  have hVne : toCQ ⁻¹' V ≠ ∅ :=
    ne_of_mem_of_not_mem' (show (0 : ℚ) ∈ toCQ ⁻¹' V from hV0) (notMem_empty _)
  have hK := (hVo.resolve_left hVne).2
  -- `1` lies in the usual closure of `V`
  have h1 : (1 : ℚ) ∈ closure (toCQ ⁻¹' V) := by
    by_contra h
    have : (1 : ℚ) ∈ interior (toCQ ⁻¹' V)ᶜ := by rw [interior_compl]; exact h
    rw [Rat.interior_compact_eq_empty hK] at this
    exact this
  obtain ⟨q, hqV, hq1⟩ := mem_closure_iff_seq_limit.1 h1
  have hqs : ∀ n, toCQ (q n) ∈ s := fun n ↦ hVs (hqV n)
  obtain ⟨y, hys, hy⟩ := hsc (f := map (fun n ↦ toCQ (q n)) atTop)
    (le_principal_iff.2 (mem_map.2 (Eventually.of_forall hqs)))
  have hy1 : y.val ≠ 1 := fun h ↦ hsn hys (by cases y; simp_all)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hq1.eventually (isOpen_compl_singleton.mem_nhds hy1.symm))
  have hT : Tendsto (fun n ↦ q (n + N)) atTop (𝓝 1) :=
    hq1.comp (tendsto_add_atTop_nat N)
  set C : Set ℚ := insert 1 (range fun n ↦ q (n + N))
  have hC : IsCompact C := hT.isCompact_insert_range
  have hW : IsOpen (toCQ '' C)ᶜ := by
    have : toCQ ⁻¹' (toCQ '' C)ᶜ = Cᶜ := by ext; simp
    exact Or.inr ⟨this ▸ hC.isClosed.isOpen_compl, by rw [this, compl_compl]; exact hC⟩
  have hyW : y ∈ (toCQ '' C)ᶜ := by
    rintro ⟨x, (h | ⟨n, rfl⟩), rfl⟩
    · exact hy1 h
    · exact hN (n + N) (Nat.le_add_left N n) rfl
  obtain ⟨z, hzW, n, hn, rfl⟩ := clusterPt_iff_nonempty.1 hy (hW.mem_nhds hyW)
    (mem_map.2 (eventually_atTop.2 ⟨N, fun n hn ↦ ⟨n, hn, rfl⟩⟩) :
      (fun n ↦ toCQ (q n)) '' Ici N ∈ map (fun n ↦ toCQ (q n)) atTop)
  refine hzW ⟨q n, Or.inr ⟨n - N, ?_⟩, rfl⟩
  simp only [Nat.sub_add_cancel (mem_Ici.1 hn)]

end TopologyByExample.CompactComplementRationals
