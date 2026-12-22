/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GroupableSubcovers
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.PSpaceCovers

/-!
# γ-subcovers in Lindelöf P-spaces

Every ω-cover of a Lindelöf P-space contains a γ-cover. A countable ω-subcover is
determined by its traces on a countable set of points, and members containing longer and
longer initial parts of this set form a γ-cover. In particular the space has groupable
ω-subcovers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.PSpace

open SelectionPrinciples CoverGames

variable {X : Type*} [TopologicalSpace X] [PSpace X] [LindelofSpace X]

/-- Every ω-cover of a Lindelöf P-space contains a γ-cover. -/
theorem omegaGamma : OmegaGamma X := by
  classical
  intro U hU
  obtain ⟨V, hVU, hVc, hV⟩ := (omegaLindelof (X := X)).out U ⟨hU.1.nonempty, hU.1.isOpen,
    fun _ ↦ hU.1.not_univ, fun s (hs : s.Finite) ↦ by
      simpa only [hs.coe_toFinset] using hU.2.finite_subset hs.toFinset⟩
  have hVo : V ∈ omegaCovers X := mem_omegaCovers_of_forall_finset_subset
    (fun u hu ↦ hU.1.isOpen u (hVU hu)) (fun h ↦ hU.1.not_univ (hVU h)) fun s ↦
      hV s s.finite_toSet
  obtain ⟨u₀, hu₀⟩ := hVo.1.nonempty
  obtain ⟨x₀, _⟩ := (ne_univ_iff_exists_notMem _).mp fun h : u₀ = univ ↦ hVo.1.not_univ (h ▸ hu₀)
  -- the points belonging to all members of `V` that contain a given point
  let O (x : X) : Set X := ⋂ u ∈ {u ∈ V | x ∈ u}, u
  have hO (x) : IsOpen (O x) := TopologyByExample.isOpen_of_isGδ
    (IsGδ.biInter (hVc.mono (sep_subset _ _)) fun u hu ↦ (hU.1.isOpen u (hVU hu.1)).isGδ)
  obtain ⟨D, hD, _, hcov⟩ := isLindelof_univ.elim_nhds_subcover O fun x _ ↦
    (hO x).mem_nhds (mem_iInter₂.mpr fun _ hu ↦ hu.2)
  obtain ⟨p, hp⟩ := (hD.insert x₀).exists_eq_range (insert_nonempty _ _)
  have hnext (n : ℕ) (A : Set (Set X)) (hA : A.Finite) :
      ∃ u ∈ V \ A, ((Finset.range n).image p : Set X) ⊆ u := by
    simpa only [Finset.coe_image] using hVo.2.finite_subset_avoid ((Finset.range n).image p) hA
  choose! w hw hpw using hnext
  let A : ℕ → Set (Set X) := Nat.rec ∅ fun n a ↦ insert (w n a) a
  have hA (n) : (A n).Finite := by
    induction n with
    | zero => exact finite_empty
    | succ n ih => exact ih.insert _
  refine ⟨range fun n ↦ w n (A n), range_subset_iff.mpr fun n ↦ hVU (hw n _ (hA n)).1,
    range_mem_gammaCovers_of_eventually _ (fun n ↦ hU.1.isOpen _ (hVU (hw n _ (hA n)).1))
      (fun n h ↦ hVo.1.not_univ (h ▸ (hw n _ (hA n)).1)) fun x ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
  obtain ⟨i, rfl⟩ : y ∈ range p := hp ▸ Or.inr hy
  filter_upwards [eventually_gt_atTop i] with n hn
  exact mem_iInter₂.mp hxy _ ⟨(hw n _ (hA n)).1, hpw n _ (hA n)
    (Finset.mem_coe.mpr (Finset.mem_image_of_mem p (Finset.mem_range.mpr hn)))⟩

/-- Every ω-cover of a Lindelöf P-space has a groupable ω-subcover. -/
theorem omegaChooseGroupable : OmegaChooseGroupable X := .of_omegaGamma omegaGamma

end TopologyByExample.PSpace
