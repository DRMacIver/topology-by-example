/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.PatchTest
public import TopologyByExample.Theorems.DomainQuasiMartin
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Countable tightness and convergent strong Choquet play

Use the approximation lemma of PR 3112. Points with countable
character below x meet every neighbourhood of x. Tightness suffices
to reduce them to a countable family. This also answers the local
version of the question at a single winning point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace ConvergentlyStronglyChoquetSpace

open ScottGame

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- This only assumes countable tightness at x. The proof works
with the countable tightness requirement restricted to the single
principal ideal of x. -/
theorem countable_at_tight (h : ConvergentlyStronglyChoquetSpace X)
    (ht : ∀ A : Set X, A ⊆ closure {x} → x ∈ closure A →
      ∃ C ⊆ A, C.Countable ∧ x ∈ closure C) : (𝓝 x).IsCountablyGenerated := by
  let D := {y : X | x ⤳ y ∧ ∃ B : ℕ → Set X, (𝓝 y).HasAntitoneBasis B}
  have hx : x ∈ closure D := by
    refine mem_closure_iff.mpr fun U ho hx ↦ ?_
    obtain ⟨y, hy, hu, B, hb⟩ := h.approximate x (fun _ ↦ U) fun _ ↦ ho.mem_nhds hx
    exact ⟨y, hu 0, hy, B, hb⟩
  obtain ⟨C, hc, ht', hh⟩ := ht D (fun _ hy ↦ specLE_iff_specializes.mpr hy.1) hx
  have := ht'.to_subtype
  choose B hb using fun y : C ↦ (hc y.property).2
  suffices (𝓝 x).HasBasis (fun _ : C × ℕ ↦ True) (fun i ↦ B i.1 i.2) from
    this.isCountablyGenerated
  rw [hasBasis_iff]
  intro V
  constructor
  · intro hv
    obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp hh _ isOpen_interior
      (mem_interior_iff_mem_nhds.mpr hv)
    obtain ⟨n, -, hn⟩ := (hb ⟨y, hm⟩).toHasBasis.mem_iff.mp (mem_interior_iff_mem_nhds.mp hy)
    exact ⟨(⟨y, hm⟩, n), trivial, hn⟩
  rintro ⟨⟨y, n⟩, _, hn⟩
  exact (hc y.property).1 (mem_of_superset ((hb y).mem n) hn)

/-- A convergent strong Choquet strategy upgrades countable tightness
to first countability. No separation hypothesis is used. -/
theorem first_of_tight [CountablyTightSpace X] (h : ConvergentlyStronglyChoquetSpace X) :
    FirstCountableTopology X :=
  ⟨fun x ↦ h.countable_at_tight fun A _ ↦ CountablyTightSpace.out A x⟩

theorem first_of_sequential [SequentialSpace X] (h : ConvergentlyStronglyChoquetSpace X) :
    FirstCountableTopology X := by
  have : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  exact h.first_of_tight

theorem countable_at_win (h : ConvergentlyStronglyChoquetSpace X)
    (hw : Batches.PointWin x) : (𝓝 x).IsCountablyGenerated := by
  classical
  obtain ⟨u, hu, he⟩ := hw
  apply h.countable_at_tight
  intro A _ hx
  have step (n : ℕ) (v : Fin n → X) : ∃ y ∈ A, y ∈ u n v := by
    obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hx _ isOpen_interior
      (mem_interior_iff_mem_nhds.mpr (hu n v))
    exact ⟨y, ha, interior_subset hy⟩
  choose r hr hl using step
  let F (n : ℕ) (v : ∀ i < n, X) := r n fun j ↦ v j j.isLt
  let z := Nat.lt_wfRel.wf.fix F
  have eq (n : ℕ) : z n = r n (fun i ↦ z i) := WellFounded.fix_eq _ _ _
  have ht := he z fun n ↦ (eq n).symm ▸ hl n (fun i ↦ z i)
  refine ⟨range z, fun y hy ↦ ?_, countable_range z, mem_closure_of_tendsto ht ?_⟩
  · obtain ⟨n, rfl⟩ := hy
    exact (eq n).symm ▸ hr n _
  exact Eventually.of_forall mem_range_self

theorem first_of_wSpace [WSpace X] (h : ConvergentlyStronglyChoquetSpace X) :
    FirstCountableTopology X := by
  have : FrechetUrysohnSpace X := WSpace.frechet
  exact h.first_of_sequential

end ConvergentlyStronglyChoquetSpace

namespace ScottGame

/-- The universal convergent play assertion of PR 3112. -/
def Choquet : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [FirstCountableTopology X] [LocallyCompactSpace X]
    [DSpace X] [ScottTopologySpace X], ConvergentlyStronglyChoquetSpace X

theorem choquet_of_covers (h : SmallCovers) : Choquet := by
  intro X _ _ _ _ _
  have : SoberSpace X := FirstCountableScott.soberSpace
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  apply QuasiMartin.convergent_of_countable_predecessors
  intro K U hk hu hi a ha
  have he : WayBelowOpen K U := by
    refine ⟨hi, fun S hs he ↦ ?_⟩
    simp only [sUnion_eq_biUnion] at he ⊢
    exact hk.elim_finite_subcover_image (c := id) hs (hi.trans he)
  obtain ⟨z, hz, hd⟩ := h X K U he hu a ha
  refine ⟨range z, countable_range z, range_subset_iff.mpr hz, fun i ↦ ?_⟩
  obtain ⟨n, hn⟩ := hd i
  exact mem_saturation_iff.mpr ⟨_, mem_range_self n, hn⟩

theorem choquet_of_sobriety (h : Sobriety) : Choquet :=
  choquet_of_covers (equivalences.2.2.2.2.2.2.1.mp h)

/-- In the PR 3112 game one can replace first countability by W
exactly when the W-space sobriety assertion holds. -/
theorem choquet_w_iff :
    (∀ (X : Type) [TopologicalSpace X] [WSpace X] [LocallyCompactSpace X]
      [DSpace X] [ScottTopologySpace X], ConvergentlyStronglyChoquetSpace X) ↔ Sobriety := by
  constructor
  · intro h
    apply equivalences.2.2.1.mpr
    intro X _ _ _ _ _
    exact (h X).first_of_wSpace
  intro h X _ _ _ _ _
  have := equivalences.2.2.1.mp h X
  exact choquet_of_sobriety h X

end ScottGame

end TopologyByExample
