/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofBranches.Arrows

/-!
# Uniform comparisons around every pair

For distinct branches, incomparable prefixes provide the required comparisons. A fixed
word on a branch sees the eventual comparison prescribed by the profile. The two endpoints
on one special branch use the cross-comparisons along their tracks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LindelofBranches

open TopologicalSpace

open Solutions.TbeOp0906

namespace Canopy

variable {P : Palette} {x y : Canopy P}

private theorem incomparable {u v : List Bool} (h : ¬ (u <+: v ∨ v <+: u))
    {U V : Set (Canopy P)} (hU : U ∈ 𝓝 x) (hV : V ∈ 𝓝 y)
    (hu : ∀ w, word w ∈ U → u <+: w) (hv : ∀ w, word w ∈ V → v <+: w) :
    Arrow x y ∨ Arrow y x := by
  have hn : u ≠ v := by
    rintro rfl
    exact h (Or.inl (List.prefix_refl _))
  by_cases hh : tree u v
  · exact Or.inl ⟨U, hU, V, hV, fun w t hw ht =>
      (tree_extend h (hu _ hw) (hv _ ht)).mpr hh⟩
  · exact Or.inr ⟨V, hV, U, hU, fun t w ht hw =>
      (tree_extend (fun h' => h h'.symm) (hv _ ht) (hu _ hw)).mpr
        ((isTournament_tree _ _ hn.symm).mpr hh)⟩

private theorem against_word (u : List Bool) (h : word u ≠ x) :
    Arrow (word u) x ∨ Arrow x (word u) := by
  have hU : ({word u} : Set (Canopy P)) ∈ 𝓝 (word u) := (word_open _).mem_nhds rfl
  by_cases hx : ∃ v, x = word v
  · obtain ⟨v, rfl⟩ := hx
    have hV : ({word v} : Set (Canopy P)) ∈ 𝓝 (word v) := (word_open _).mem_nhds rfl
    have hn : v ≠ u := fun e => h (by rw [e])
    by_cases hh : tree u v
    · refine Or.inl ⟨_, hU, _, hV, ?_⟩
      rintro w t hw ht
      rwa [word.inj hw, word.inj ht]
    · refine Or.inr ⟨_, hV, _, hU, ?_⟩
      intro w t hw ht
      rw [word.inj hw, word.inj ht]
      exact (isTournament_tree _ _ hn).mpr hh
  obtain ⟨V, hV, hv⟩ := near_head (not_exists.mp hx) u.length
  by_cases hu : u = pre (tag x).1 u.length
  · have hp {v : List Bool} (ht : word v ∈ V) : u <+: v :=
      hu.symm ▸ (hv v ht).1
    by_cases hb : (tag x).2 u.length = true
    · refine Or.inl ⟨_, hU, V, hV, ?_⟩
      intro w t hw ht
      rw [word.inj hw, tree_of_comparable (Or.inl (hp ht))]
      exact (hv t ht).2.2.mpr hb
    · refine Or.inr ⟨V, hV, _, hU, ?_⟩
      intro t w ht hw
      rw [word.inj hw, tree_of_comparable (Or.inr (hp ht))]
      exact (isTournament_tau _ _ (hv t ht).2.1.ne').mpr fun h => hb ((hv t ht).2.2.mp h)
  · have hn : ¬(u <+: pre (tag x).1 u.length ∨ pre (tag x).1 u.length <+: u) := by
      rintro (ht | ht)
      · exact hu (ht.eq_of_length (by simp))
      · exact hu (ht.eq_of_length (by simp)).symm
    exact incomparable hn hU hV (fun _ hw =>
      (word.inj hw).symm ▸ List.prefix_refl u) (fun w hw => (hv w hw).1)

private theorem tip_arrow (r : Orders) :
    Arrow (tip r false : Canopy P) (tip r true) := by
  refine ⟨_, (tip_open r false 0).mem_nhds (mem_insert _ _),
    _, (tip_open r true 0).mem_nhds (mem_insert _ _), ?_⟩
  rintro w t (hw | ⟨m, _, hm⟩) (ht | ⟨n, _, hn⟩) <;> try contradiction
  rw [← word.inj hm, ← word.inj hn, path, path, tree_of_comparable (pre_comparable _ _ _),
    length_pre, length_pre]
  exact (P.track r).cross m n

/-- Distinct non-word points on the same branch are its two special endpoints. -/
theorem same_branch (hx : ∀ w, x ≠ word w) (hy : ∀ w, y ≠ word w) (hne : x ≠ y)
    (he : (tag x).1 = (tag y).1) :
    ∃ r b c, x = tip r b ∧ y = tip r c ∧ b ≠ c := by
  cases x with
  | word w => exact (hx w rfl).elim
  | tip r b =>
    cases y with
    | word w => exact (hy w rfl).elim
    | tip s c =>
      have h : r = s := P.inj he
      subst s
      exact ⟨r, b, c, rfl, rfl, fun h => hne (by rw [h])⟩
    | plain q => exact (P.apart _ q.property _ he.symm).elim
  | plain q =>
    cases y with
    | word w => exact (hy w rfl).elim
    | tip r b => exact (P.apart _ q.property _ he).elim
    | plain t => exact (hne (congrArg plain (Subtype.ext (P.graph q.property t.property he)))).elim

/-- The orientation defined by rectangles compares every two distinct points. -/
theorem total_arrow (h : x ≠ y) : Arrow x y ∨ Arrow y x := by
  by_cases hx : ∃ w, x = word w
  · obtain ⟨w, rfl⟩ := hx
    exact against_word w h
  by_cases hy : ∃ w, y = word w
  · obtain ⟨w, rfl⟩ := hy
    exact (against_word w h.symm).symm
  by_cases he : (tag x).1 = (tag y).1
  · obtain ⟨r, b, c, rfl, rfl, hbc⟩ := same_branch (not_exists.mp hx) (not_exists.mp hy) h he
    cases b <;> cases c
    · contradiction
    · exact Or.inl (tip_arrow _)
    · exact Or.inr (tip_arrow _)
    · contradiction
  obtain ⟨m, hm⟩ := Function.ne_iff.mp he
  obtain ⟨U, hU, hu⟩ := near_head (not_exists.mp hx) (m + 1)
  obtain ⟨V, hV, hv⟩ := near_head (not_exists.mp hy) (m + 1)
  exact incomparable (fun h => h.elim (not_pre_prefix hm m.lt_succ_self)
    (not_pre_prefix (Ne.symm hm) m.lt_succ_self)) hU hV
      (fun w hw => (hu w hw).1) (fun w hw => (hv w hw).1)

/-- The branch space is Hausdorff. -/
instance : T2Space (Canopy P) := t2Space_iff_disjoint_nhds.mpr fun _ _ h =>
  (total_arrow h).elim Arrow.disjoint fun h' => h'.disjoint.symm

/-- The tree tournament induces a continuous weak selection. -/
theorem selection (P : Palette) : HasWeakSelection (Canopy P) :=
  hasWeakSelection_of_tournament Arrow
    (fun _ _ h => ⟨Arrow.asymm, fun h' => (total_arrow h).resolve_right h'⟩)
    (fun _ _ _ ha => ha.eventually.mono fun _ h => ⟨h, h.ne⟩)

end Canopy

end TopologyByExample.OpenProblems.Resolved.LindelofBranches
