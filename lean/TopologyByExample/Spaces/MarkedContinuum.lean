/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.RigidPseudoArcTree

/-!
# Rigid trees made from a marked continuum without cut points

The triangular schedule used for the pseudo-arc depends only on the indices of
the marks. At a marked point the number of puncture components is one plus its
number of children. All other points have connected complement. Thus any marked
continuum without cut points gives a rigid tree by the same construction.

The pseudo-arc argument was written by Codex (OpenAI's AI model) working under the
direction of Lucas Wiman. Codex generalised it under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RigidPseudoArcTree

/-- A basepoint and a dense sequence of distinct other points in a space without cut points. -/
structure Marking (P : Type*) [TopologicalSpace P] where
  /-- Basepoint through which a child is attached. -/
  base : P
  /-- Dense enumeration of sites for the next generation of copies. -/
  marks : ℕ → P
  injective : Injective marks
  dense : DenseRange marks
  ne : ∀ k, marks k ≠ base
  puncture : ∀ p : P, IsPreconnected ({p}ᶜ : Set P)

namespace Marking

open Schedule (parent markIndex parent_lt cutoff)

variable {P : Type*} [TopologicalSpace P] (s : Marking P)

/-- Use the same mark index for every member of one block of siblings. -/
def label (n : ℕ) : P := s.marks (markIndex n)

/-- The space of compatible tuples for the marked tree. -/
abbrev Tree := Attached s.base parent s.label

/-- The point labelled by a pair consisting of a piece index and a mark index. -/
def point (i k : ℕ) : s.Tree := stagePiece parent_lt s.base s.label i (s.marks k)

/-- The finite stages are dense and the marks are dense on each piece. -/
theorem dense_points : DenseRange (fun p : ℕ × ℕ ↦ s.point p.1 p.2) := by
  have h := Schedule.dense_iUnion_range_marks (continuous_stagePiece (o := s.base)
    (attachment := s.label) parent_lt) s.dense
    (dense_iUnion_stagePiece parent_lt (fun _ _ ↦ s.ne _))
  apply h.mono
  intro x hx
  obtain ⟨i, k, rfl⟩ := mem_iUnion.mp hx
  exact ⟨(i, k), rfl⟩

/-- An attachment occurs at the same pair of indices for every marking. -/
theorem attaches_iff {n i k : ℕ} (hn : n ≠ 0) :
    stagePiece parent_lt s.base s.label n s.base = s.point i k ↔
      stagePiece parent_lt Schedule.base Schedule.attachment n Schedule.base =
        Schedule.markPoint i k := by
  rw [Schedule.stagePieceBase_eq_mark_iff hn, stagePiece_base parent_lt hn, point]
  constructor
  · intro h
    have hp : parent n = i := stagePiece_index_eq parent_lt (s.ne _) (s.ne _) h
    have he : s.marks (markIndex n) = s.marks k :=
      stagePiece_injective parent_lt i (by simpa only [hp, label] using h)
    exact ⟨hp, congrArg Schedule.marks (s.injective he)⟩
  · rintro ⟨hp, hk⟩
    have h : markIndex n = k := Schedule.injective_marks hk
    rw [hp, label, h]

variable [CompactSpace P] [T2Space P] [ConnectedSpace P] [Nontrivial P]

/-- A punctured piece is connected, so the one-point attachment count applies. -/
def stages : PunctureStages s.Tree where
  stage := finiteStage
  piece n := range (stagePiece parent_lt s.base s.label n)
  attach n := stagePiece parent_lt s.base s.label n s.base
  stage_closed := isClosed_finiteStage
  piece_closed n := (isCompact_range (continuous_stagePiece parent_lt n)).isClosed
  piece_connected n := isConnected_range (continuous_stagePiece parent_lt n)
  piece_puncture n c := by
    let f := stagePiece parent_lt s.base s.label n
    have hf : Continuous f := continuous_stagePiece parent_lt n
    by_cases hc : c ∈ range f
    · obtain ⟨p, rfl⟩ := hc
      obtain ⟨q, hq⟩ := exists_ne p
      have hp : IsConnected ({p}ᶜ : Set P) :=
        ⟨⟨q, hq⟩, s.puncture p⟩
      have he : f '' ({p}ᶜ : Set P) = range f \ {f p} := by
        rw [compl_eq_univ_sdiff, image_sdiff (stagePiece_injective parent_lt n), image_univ,
          image_singleton]
      exact he ▸ hp.image f hf.continuousOn
    · rw [sdiff_eq_left.mpr (Set.disjoint_singleton_right.mpr hc)]
      exact isConnected_range hf
  stage_one := finiteStage_one_eq parent_lt
  stage_succ n _ := finiteStage_succ_eq parent_lt (fun _ _ ↦ s.ne _) n
  piece_inter n _ := finiteStage_inter_piece parent_lt n

/-- The number of components after deleting a mark determines its two indices. -/
theorem mark_count (i k : ℕ) :
    punctureComponentCount (s.point i k) = 1 + (Nat.pair i k + 1) := by
  classical
  have hN : 0 < cutoff i k := (Nat.zero_le _).trans_lt (Schedule.lt_start _)
  have hc : s.point i k ∈ finiteStage (cutoff i k) := by
    have hi : i < cutoff i k :=
      (Nat.left_le_pair i k).trans_lt ((Nat.lt_succ_self _).trans (Schedule.lt_start _))
    intro j hj
    exact stagePiece_mem parent_lt i (s.marks k) j (hi.trans_le hj)
  have hlate (n : ℕ) (hn : cutoff i k ≤ n) :
      stagePiece parent_lt s.base s.label n s.base ≠ s.point i k := by
    have hn' := (hN.trans_le hn).ne'
    intro he
    obtain ⟨hp, ha⟩ := (Schedule.stagePieceBase_eq_mark_iff hn').mp ((s.attaches_iff hn').mp he)
    exact (Schedule.child_lt_cutoff hn' hp ha).not_ge hn
  have hf := fibre_of_no_late_attachment parent_lt (fun _ _ ↦ s.ne _) hlate
  rw [punctureComponentCount_eq_of_finite_equiv parent_lt hc hf
    (s.stages.puncturePartition hN hc).componentsEquiv]
  simp only [PunctureStages.punctureCount, stages]
  apply congrArg (1 + ·)
  refine Eq.trans (congrArg Finset.card ?_) (Schedule.card_attachments_before_cutoff i k)
  refine (Finset.filter_congr_decidable _
    (fun n ↦ stagePiece parent_lt s.base s.label n s.base = s.point i k) _).trans ?_
  exact Finset.filter_congr fun _ hn ↦ s.attaches_iff (Finset.mem_Ioo.mp hn).1.ne'

/-- Every point outside the set of marks has exactly one puncture component. -/
theorem unmarked_component_count {c : s.Tree} (h : ∀ i k, s.point i k ≠ c) :
    punctureComponentCount c = 1 := by
  classical
  by_cases hex : ∃ N, c ∈ finiteStage N
  · obtain ⟨N, hc⟩ := hex
    have ha {n : ℕ} (hn : n ≠ 0) : stagePiece parent_lt s.base s.label n s.base ≠ c := by
      rw [stagePiece_base parent_lt hn]
      exact h (parent n) (markIndex n)
    have hlate (n : ℕ) (hn : N + 1 ≤ n) := ha (n := n) (by omega)
    have hf := fibre_of_no_late_attachment parent_lt (fun _ _ ↦ s.ne _) hlate
    have hc' := mem_later_stage (Nat.le_succ _) hc
    rw [punctureComponentCount_eq_of_finite_equiv parent_lt hc' hf
      (s.stages.puncturePartition (Nat.succ_pos _) hc').componentsEquiv]
    simp only [PunctureStages.punctureCount, stages]
    simp only [Nat.add_eq_left, Finset.card_eq_zero]
    refine (Finset.filter_congr_decidable _ (fun n ↦
      stagePiece parent_lt s.base s.label n s.base = c) _).trans ?_
    exact Finset.filter_eq_empty_iff.mpr fun n hn ↦ ha (Finset.mem_Ioo.mp hn).1.ne'
  · exact punctureComponentCount_of_infinite parent_lt (fun N hN ↦ hex ⟨N, hN⟩)

/-- Every homeomorphism fixes the dense set of marks pointwise. -/
theorem rigid : RigidSpace s.Tree := by
  classical
  apply rigidSpace_of_dense_unique_punctureComponentCount s.dense_points
  rintro _ ⟨⟨i, k⟩, rfl⟩ y hy
  change punctureComponentCount y = punctureComponentCount (s.point i k) at hy
  rw [s.mark_count] at hy
  by_cases hm : ∃ j l, s.point j l = y
  · obtain ⟨j, l, rfl⟩ := hm
    rw [s.mark_count] at hy
    have hij : (j, l) = (i, k) := Schedule.multiplicity_injective (Nat.add_left_cancel hy)
    exact congrArg (fun p : ℕ × ℕ ↦ s.point p.1 p.2) hij
  · rw [s.unmarked_component_count (fun j l h ↦ hm ⟨j, l, h⟩)] at hy
    omega

end Marking
end TopologyByExample.RigidPseudoArcTree
