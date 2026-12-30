/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledCylinders
public import Mathlib.Data.Nat.Pairing
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# A closed discrete set admitting no point-finite open expansion

The rows that split in the first letter give a closed discrete set. Colour them by a
function of their first prescribed length. The presence of all the sparse rows forces
every sequence of open supersets of the colour classes to have nonempty intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace PiNat

namespace TopologyByExample.LabelledCylinders

variable {ι : Type} [Infinite ι]

open Space

private theorem avoid_early (s : family ι) (hs : s.val.split = 0) (r : family ι) (b : ℕ) :
    ∃ a, ∀ j < b, Disjoint (s.val.tail a) (r.val.cell j) := by
  induction b with
  | zero => exact ⟨0, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
  | succ b ih =>
    obtain ⟨a, ha⟩ := ih
    obtain ⟨c, hc⟩ := s.val.avoids (r.val.word b)
    rw [hs] at hc
    refine ⟨max a c, fun j hj ↦ ?_⟩
    rcases (Nat.le_of_lt_succ hj).eq_or_lt with rfl | h
    · exact (hc.mono_left (s.val.tail_anti (le_max_right _ _))).mono_right
        ((r.val.cell_subset _).trans (cylinder_anti _ ((Nat.zero_le _).trans_lt (r.val.lt_len _))))
    · exact (ha j h).mono_left (s.val.tail_anti (le_max_left _ _))

private theorem same_added {s : family ι} (hs : s.val.split = 0) {r : family ι}
    (hm : added s ∈ basic (added r) 0) : s = r := by
  by_contra h
  obtain ⟨a, b, hab⟩ := family_pairwise s.property r.property (mt Subtype.ext h)
  obtain ⟨c, hc⟩ := avoid_early s hs r b
  obtain ⟨k, hk⟩ := hm
  obtain ⟨w, hw⟩ := s.val.tail_nonempty (max k (max a c))
  obtain ⟨j, _, hj⟩ := hk (s.val.tail_anti (le_max_left _ _) hw)
  have hw' := s.val.tail_anti (le_max_right _ _) hw
  rcases le_or_gt b j with hbj | hbj
  · exact disjoint_left.mp hab (s.val.tail_anti (le_max_left _ _) hw') ⟨j, hbj, hj⟩
  · exact disjoint_left.mp (hc j hbj) (s.val.tail_anti (le_max_right _ _) hw') hj

/-- The added points belonging to rows that split at the first letter. -/
def fringe (ι : Type) [Infinite ι] : Set (Space ι) :=
  {x | ∃ r : family ι, x = added r ∧ r.val.split = 0}

/-- Each word has a first-letter neighbourhood missing this set. A tail neighbourhood
of an added point meets it only, if at all, in its centre. -/
theorem fringe_closed_discrete : IsClosed (fringe ι) ∧ IsDiscrete (fringe ι) := by
  apply isClosed_and_discrete_iff.mpr
  intro x
  apply disjoint_iff.mpr
  apply not_neBot.mp
  change ¬ AccPt x (𝓟 (fringe ι))
  intro hx
  cases x with
  | ordinary d =>
    obtain ⟨_, ⟨h, s, rfl, hs⟩, _⟩ := accPt_iff_nhds.mp hx _ (mem_nhds_iff.mpr
      ⟨1, Subset.rfl⟩)
    obtain ⟨k, hk⟩ := h
    obtain ⟨a, ha⟩ := s.val.avoids d
    rw [hs] at ha
    obtain ⟨w, hw⟩ := s.val.tail_nonempty (max a k)
    exact disjoint_left.mp ha (s.val.tail_anti (le_max_left _ _) hw)
      (hk (s.val.tail_anti (le_max_right _ _) hw))
  | added r =>
    obtain ⟨_, ⟨hm, s, rfl, hs⟩, hne⟩ := accPt_iff_nhds.mp hx _ (mem_nhds_iff.mpr
      ⟨0, Subset.rfl⟩)
    exact hne (congrArg added (same_added hs hm))

/-- Colour rows so that each colour occurs at arbitrarily large lengths. -/
def colour : Space ι → ℕ
  | ordinary _ => 0
  | added r => (Nat.unpair (r.val.len 0 - 1)).1

/-- One colour class of the closed discrete set. -/
def layer (ι : Type) [Infinite ι] (n : ℕ) : Set (Space ι) :=
  {x ∈ fringe ι | colour x = n}

/-- Any subset of the first-letter rows is closed. -/
theorem closed_of_fringe {S : Set (Space ι)} (h : S ⊆ fringe ι) : IsClosed S :=
  isClosed_of_subset_discrete_closed h fringe_closed_discrete.2 fringe_closed_discrete.1

/-- First letters of cylinders of length m whose words all miss U. -/
def missing (U : Set (Space ι)) (m : ℕ) : Set (Letter ι) :=
  (fun d : Word ι ↦ d 0) '' {d | Disjoint (cylinder d m) (ordinary ⁻¹' U)}

/-- An open set containing one colour class can miss cylinders of a given length
in only countably many first-letter pieces. -/
theorem missing_countable {n : ℕ} {U : Set (Space ι)} (ho : IsOpen U) (hl : layer ι n ⊆ U)
    (m : ℕ) : (missing U m).Countable := by
  by_contra hbad
  obtain ⟨d, hd, hs⟩ := Row.exists_sparse (P := fun d : Word ι ↦
      Disjoint (cylinder d m) (ordinary ⁻¹' U)) (by
    intro S hS
    obtain ⟨_, ⟨d, hd, rfl⟩, ha⟩ := Set.not_subset.mp (fun h ↦ hbad (hS.mono h))
    exact ⟨d, ha, hd⟩)
  let r : family ι := ⟨_, seed_mem d hs (Nat.pair n m)⟩
  have hmem : added r ∈ U := by
    apply hl
    refine ⟨⟨r, rfl, rfl⟩, ?_⟩
    change (Nat.unpair (Nat.pair n m)).1 = n
    rw [Nat.unpair_pair]
  obtain ⟨k, hk⟩ := mem_nhds_iff.mp (ho.mem_nhds hmem)
  obtain ⟨w, hw⟩ := r.val.cell_nonempty k
  have hmk : m ≤ r.val.len k := (Nat.right_le_pair n m).trans (Nat.le_succ _)
  exact disjoint_left.mp (hd k) (cylinder_anti _ hmk (r.val.cell_subset k hw))
    (hk (show ordinary w ∈ basic (added r) k from ⟨k, le_rfl, hw⟩))

/-- The word space has a complete compatible ultrametric. -/
theorem baire_word (ι : Type) : BaireSpace (Word ι) := by
  let : MetricSpace (Word ι) := PiNat.metricSpace
  let : CompleteSpace (Word ι) := PiNat.completeSpace
  infer_instance

/-- Every sequence of open supersets of the colour classes has nonempty intersection.
Indeed, the intersection contains an ordinary point. -/
theorem layers_inter (U : ℕ → Set (Space ι)) (ho : ∀ n, IsOpen (U n))
    (hl : ∀ n, layer ι n ⊆ U n) : ∃ d : Word ι, ∀ n, ordinary d ∈ U n := by
  have hc := countable_iUnion fun n ↦ countable_iUnion (missing_countable (ho n) (hl n))
  obtain ⟨a, _, ha⟩ := Set.not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
  let C : Set (Word ι) := (fun d ↦ d 0) ⁻¹' {a}
  have hC : IsClopen C := (isClopen_discrete _).preimage (continuous_apply _)
  let V := fun n ↦ ordinary ⁻¹' U n ∪ Cᶜ
  have hv (n) : IsOpen (V n) :=
    ((ho n).preimage (denseEmbedding (ι := ι)).1.continuous).union hC.isClosed.isOpen_compl
  have hd (n) : Dense (V n) := by
    intro d
    by_cases h : d ∈ C
    · refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
      obtain ⟨m, hm⟩ := exists_cylinder hw
      have hmeet : ¬ Disjoint (cylinder d m) (ordinary ⁻¹' U n) :=
        fun hh ↦ ha (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨m, d, hh, h⟩⟩)
      obtain ⟨w, hw, hw'⟩ := not_disjoint_iff_nonempty_inter.mp hmeet
      exact ⟨w, hm hw, Or.inl hw'⟩
    · exact subset_closure (Or.inr h)
  have : BaireSpace (Word ι) := baire_word ι
  obtain ⟨d, hd, hU⟩ := (dense_iInter_of_isOpen hv hd).inter_open_nonempty C hC.isOpen
    ⟨fun _ ↦ a, rfl⟩
  exact ⟨d, fun n ↦ (mem_iInter.mp hU n).resolve_right fun h ↦ h hd⟩

end TopologyByExample.LabelledCylinders
