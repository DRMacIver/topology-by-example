/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchCover
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# Covering properties and regular open sets on the binary tree with two limits

Words containing a specified bit give neighbourhoods separating the limits
by regular open sets. Words with a single true bit at the end support an
unbounded locally constant function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BranchPair

open Space

instance : Nontrivial Space := ⟨left, right, by simp⟩

private theorem open_no_right : IsOpen ({right}ᶜ : Set Space) := by
  constructor <;> simp

private theorem open_no_left : IsOpen ({left}ᶜ : Set Space) := by
  constructor <;> simp

instance : ScatteredSpace Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases hd : ∃ s, dot s ∈ S
  · obtain ⟨s, h⟩ := hd
    exact ⟨_, h, _, (open_dot s).mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hs
  cases x with
  | dot s => exact (hd ⟨s, hx⟩).elim
  | left =>
    refine ⟨_, hx, _, open_no_right.mem_nhds (by simp), ?_⟩
    rintro (s | _ | _) ⟨hn, hm⟩
    · exact (hd ⟨s, hm⟩).elim
    · rfl
    exact (hn rfl).elim
  | right =>
    refine ⟨_, hx, _, open_no_left.mem_nhds (by simp), ?_⟩
    rintro (s | _ | _) ⟨hn, hm⟩
    · exact (hd ⟨s, hm⟩).elim
    · exact (hn rfl).elim
    rfl

private theorem zero : Left (fun _ ↦ false) := Eventually.of_forall fun _ ↦ rfl

private theorem one : ¬ Left (fun _ ↦ true) := by
  intro h
  obtain ⟨n, hn⟩ := h.exists
  cases hn

private theorem eventually_contains {b : Branch} {v : Bool} (h : ∃ i, b i = v) :
    ∀ᶠ n in atTop, v ∈ «prefix» b n := by
  obtain ⟨i, rfl⟩ := h
  exact (eventually_gt_atTop i).mono fun n hn ↦
    List.mem_map.mpr ⟨i, List.mem_range.mpr hn, rfl⟩

private def side (v : Bool) : Set Space := {p | match p with
  | dot s => v ∈ s
  | left => v = false
  | right => v = true}

private theorem open_side (v : Bool) : IsOpen (side v) := by
  constructor
  · intro h b hb
    obtain rfl : v = false := h
    exact eventually_contains hb.exists
  intro h b hb
  obtain rfl : v = true := h
  apply eventually_contains
  by_contra! hn
  exact hb (Eventually.of_forall fun i ↦ Bool.eq_false_iff.mpr (hn i))

private theorem dot_test {s : List Bool} {S : Set Space} (h : dot s ∈ closure S) :
    dot s ∈ S := by
  obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp h _ (open_dot s) rfl
  exact hm

private theorem regular_piece {U : Set Space} (hu : IsOpen U) (v : Bool)
    (hl : v = false → left ∈ U) (hr : v = true → right ∈ U) : IsRegularOpen (U ∩ side v) := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (hu.inter (open_side v)))
  have ho : IsOpen (interior (closure (U ∩ side v))) := isOpen_interior
  rintro (s | _ | _) hx
  · exact dot_test (interior_subset hx)
  · obtain ⟨n, hn⟩ := (ho.1 hx _ zero).exists
    have hm : v ∈ «prefix» (fun _ ↦ false) n := (dot_test (interior_subset hn)).2
    obtain ⟨_, _, he⟩ := List.mem_map.mp hm
    exact ⟨hl he.symm, he.symm⟩
  obtain ⟨n, hn⟩ := (ho.2 hx _ one).exists
  have hm : v ∈ «prefix» (fun _ ↦ true) n := (dot_test (interior_subset hn)).2
  obtain ⟨_, _, he⟩ := List.mem_map.mp hm
  exact ⟨hr he.symm, he.symm⟩

private theorem regular_dot (s : List Bool) : IsRegularOpen ({dot s} : Set Space) := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (open_dot s))
  have ho : IsOpen (interior (closure {dot s})) := isOpen_interior
  have hn (b : Branch) (h : ∀ᶠ n in atTop, dot («prefix» b n) ∈ interior (closure {dot s})) :
      False := by
    obtain ⟨n, h₁, h₂⟩ := (h.and (eventually_gt_atTop s.length)).exists
    have he : «prefix» b n = s := dot.inj (dot_test (interior_subset h₁))
    rw [← he, length_prefix] at h₂
    exact lt_irrefl _ h₂
  rintro (t | _ | _) hx
  · exact dot_test (interior_subset hx)
  · exact (hn _ (ho.1 hx _ zero)).elim
  exact (hn _ (ho.2 hx _ one)).elim

instance : SemiregularSpace Space := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h) ?_⟩
  rintro (s | _ | _) U hx hu
  · exact ⟨_, regular_dot s, rfl, singleton_subset_iff.mpr hx⟩
  · exact ⟨_, regular_piece hu false (fun _ ↦ hx) (by simp), ⟨hx, rfl⟩, inter_subset_left⟩
  exact ⟨_, regular_piece hu true (by simp) (fun _ ↦ hx), ⟨hx, rfl⟩, inter_subset_left⟩

/-- Regular open sets distinguish the two limits, but no clopen set can. -/
theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected Space := by
  intro _
  have hr := regular_piece isOpen_univ false (fun _ ↦ trivial) (by simp)
  let W := (univ : Set Space) ∩ side false
  have he : closure W = W :=
    (ExtremallyDisconnected.open_closure W hr.isOpen).interior_eq.symm.trans hr
  have hc : IsClosed W := closure_eq_iff_isClosed.mp he
  have h : right ∉ W := fun hx ↦ Bool.false_ne_true hx.2
  have hn := not_t2
  apply hn
  constructor
  intro x y hxy
  have sep (s : List Bool) : IsClosed ({dot s} : Set Space) :=
    closure_eq_iff_isClosed.mp ((ExtremallyDisconnected.open_closure _
      (open_dot s)).interior_eq.symm.trans (regular_dot s))
  cases x with
  | dot s => exact ⟨_, _, open_dot s, (sep s).isOpen_compl, rfl, Ne.symm hxy, disjoint_compl_right⟩
  | _ => cases y with
    | dot s => exact ⟨_, _, (sep s).isOpen_compl, open_dot s, hxy, rfl, disjoint_compl_left⟩
    | _ => first | exact (hxy rfl).elim | exact ⟨W, _, hr.isOpen, hc.isOpen_compl,
          ⟨trivial, rfl⟩, h, disjoint_compl_right⟩ | exact ⟨_, W, hc.isOpen_compl, hr.isOpen, h,
          ⟨trivial, rfl⟩, disjoint_compl_left⟩

instance : ParacompactSpace Space := by
  constructor
  intro α U ho hc
  have cov (x : Space) : ∃ a, x ∈ U a := mem_iUnion.mp (hc.symm ▸ mem_univ x)
  choose a ha using cov
  let S := U (a left) ∪ U (a right)
  let V : Space → Set Space
    | left => U (a left)
    | right => U (a right)
    | dot s => {dot s} \ S
  have hdot (s) : V (dot s) ⊆ {dot s} := sdiff_subset
  refine ⟨_, V, ?_, eq_univ_of_forall fun x ↦ ?_, ?_, ?_⟩
  · rintro (s | _ | _)
    · by_cases h : dot s ∈ S
      · rw [show V (dot s) = ∅ from sdiff_eq_empty.mpr (singleton_subset_iff.mpr h)]
        exact isOpen_empty
      rw [show V (dot s) = {dot s} from Subset.antisymm (hdot s)
        (singleton_subset_iff.mpr ⟨rfl, h⟩)]
      exact open_dot s
    · exact ho _
    exact ho _
  · by_cases h : x ∈ S
    · rcases h with h | h
      · exact mem_iUnion.mpr ⟨left, h⟩
      exact mem_iUnion.mpr ⟨right, h⟩
    cases x with
    | left => exact (h (.inl (ha _))).elim
    | right => exact (h (.inr (ha _))).elim
    | dot s => exact mem_iUnion.mpr ⟨dot s, rfl, h⟩
  · intro x
    by_cases hx : x ∈ S
    · refine ⟨S, ((ho _).union (ho _)).mem_nhds hx,
        ((finite_singleton right).insert left).subset ?_⟩
      rintro (s | _ | _) ⟨y, hy, hm⟩
      · exact (hy.2 hm).elim
      · simp
      simp
    cases x with
    | left => exact (hx (.inl (ha _))).elim
    | right => exact (hx (.inr (ha _))).elim
    | dot s =>
      refine ⟨_, (open_dot s).mem_nhds rfl, (finite_singleton (dot s)).subset ?_⟩
      rintro (t | _ | _) ⟨y, hy, rfl⟩
      · exact (show dot s = dot t from hy.1).symm
      · exact (hx (.inl hy)).elim
      exact (hx (.inr hy)).elim
  rintro (s | _ | _)
  · exact ⟨_, (hdot s).trans (singleton_subset_iff.mpr (ha _))⟩
  · exact ⟨_, Subset.rfl⟩
  exact ⟨_, Subset.rfl⟩

private def spike (s : List Bool) : Prop :=
  true ∈ s ∧ ∀ i : ℕ, ∀ hi : i + 1 < s.length, s[i]'(by omega) = false

private theorem eventually_avoid (b : Branch) :
    ∀ᶠ n in atTop, ¬ spike («prefix» b n) := by
  by_cases h : ∃ i, b i = true
  · obtain ⟨i, hi⟩ := h
    refine (eventually_gt_atTop (i + 1)).mono fun n hn hs ↦ ?_
    have hf := hs.2 i (by simpa using hn)
    simp [«prefix», hi] at hf
  refine Eventually.of_forall fun n hs ↦ h ?_
  obtain ⟨i, _, hi⟩ := List.mem_map.mp hs.1
  exact ⟨i, hi⟩

/-- Words whose first true bit comes last support an unbounded continuous function. -/
theorem not_pseudocompact : ¬ PseudocompactSpace Space := by
  classical
  intro _
  let f : Space → ℝ
    | dot s => if spike s then (s.length : ℝ) else 0
    | _ => 0
  have hc : Continuous f := by
    apply continuous_def.mpr
    intro U _
    constructor
    · intro hl b _
      exact (eventually_avoid b).mono fun n hn ↦
        show f (dot («prefix» b n)) ∈ U from by simpa [f, hn] using (show (0 : ℝ) ∈ U from hl)
    intro hr b _
    exact (eventually_avoid b).mono fun n hn ↦
      show f (dot («prefix» b n)) ∈ U from by simpa [f, hn] using (show (0 : ℝ) ∈ U from hr)
  obtain ⟨M, hm⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range ⟨f, hc⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  let s := List.replicate n false ++ [true]
  have hs : spike s := by
    refine ⟨by simp [s], fun i hi ↦ ?_⟩
    have h : i < n := by simpa [s] using hi
    unfold s
    rw [List.getElem_append_left (by simpa using h)]
    simp
  have hle : f (dot s) ≤ M := hm ⟨dot s, rfl⟩
  have hbound : (n : ℝ) + 1 ≤ M := by simpa [f, hs, s] using hle
  exact hn.not_ge (le_trans (by simp) hbound)

end TopologyByExample.BranchPair
