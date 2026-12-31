/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Resolved.BranchSelections.Junction
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010

/-!
# A properly continuous selection without weak orderability

In the Hrušák–Martínez-Ruiz family space of the solution to TBE-OP-0906
each limit point is associated with a binary branch. The pair of convergent
sequences for a fixed branch forms a compact open set. Approximate it by
adding the cylinder of its prefix of length n. Outside that cylinder the
two sequences contribute just finitely many isolated points. Thus there are
only countably many approximants. Apply the extension construction to retain
the obstruction to weak orderability and obtain a properly continuous weak
selection.

The family space, its weak selection and the obstruction to weak orderability are
imported from Lucas Wiman's formalisation for TBE-OP-0906.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchSelections

open RecentProgress3Part2 Sum


open TopologyByExample.PsiSpace
open Solutions.TbeOp0906

private abbrev Y := TopologyByExample.PsiSpace family

private def label (r : Orders) (b : Bool) : family :=
  ⟨member r b, ⟨(r, b), rfl⟩⟩

private def idx (a : family) : Orders := a.property.choose.1

private theorem idx_label (r : Orders) (b : Bool) : idx (label r b) = r := by
  let q := (label r b).property.choose
  have e : member q.1 q.2 = member r b := (label r b).property.choose_spec
  by_contra hn
  have hne : branch q.1.val ≠ branch r.val :=
    fun h => hn (Subtype.ext (branch_injective h))
  have hfin : (member q.1 q.2 ∩ member r b).Finite := inter_node_finite hne _ _
  rw [e, inter_self] at hfin
  exact member_infinite r b hfin

private def observe (n : ℕ) : Y → List Bool
  | .nat k => (code.symm k).take n
  | .point a => pre (branch (idx a).val) n

private theorem observe_node (r : Orders) {k n : ℕ} (h : n ≤ k) :
    observe n (nat (node (branch r.val) k)) = pre (branch r.val) n := by
  simp [observe, node, pre, ← List.map_take, List.take_range, min_eq_left h]

private theorem observe_near (n : ℕ) (x : Y) :
    ∀ᶠ y in 𝓝 x, observe n y = observe n x := by
  rcases x with k | ⟨_, ⟨r, b⟩, rfl⟩
  · filter_upwards [(isOpen_singleton_nat k).mem_nhds rfl] with y hy
    rw [mem_singleton_iff.mp hy]
  change ∀ᶠ y in 𝓝 (point (label r b)), observe n y = observe n (point (label r b))
  let F := (finite_Iio n).image (node (branch r.val))
  filter_upwards [(isOpen_basic (label r b) F.toFinset).mem_nhds (mem_basic _ _)] with y hy
  rcases y with k | a
  · obtain ⟨⟨j, -, rfl⟩, hj⟩ := inl_mem_basic_iff.mp hy
    have h : n ≤ j := le_of_not_gt fun h => hj (F.mem_toFinset.mpr ⟨j, h, rfl⟩)
    rw [observe_node r h, observe, idx_label]
  · rw [inr_mem_basic_iff.mp hy]

private def block (r : Orders) : Set Y :=
  basic (label r false) ∅ ∪ basic (label r true) ∅

private theorem compact_block (r : Orders) : IsCompact (block r) :=
  (isCompact_basic _ _).union (isCompact_basic _ _)

private theorem clopen_block (r : Orders) : IsClopen (block r) :=
  (isClopen_basic family_pairwise _ _).union (isClopen_basic family_pairwise _ _)

private def cylinder (r : Orders) (n : ℕ) : Set Y :=
  {x | observe n x = pre (branch r.val) n}

private theorem clopen_cylinder (r : Orders) (n : ℕ) : IsClopen (cylinder r n) := by
  constructor
  · refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx => ?_)
    filter_upwards [observe_near n x] with y hy
    exact fun h => hx (hy.symm.trans h)
  · refine isOpen_iff_mem_nhds.mpr fun x hx => ?_
    filter_upwards [observe_near n x] with y hy
    exact hy.trans hx

private theorem diff_basic (r : Orders) (b : Bool) (n : ℕ) :
    basic (label r b) ∅ \ cylinder r n ⊆
      nat '' (node (branch r.val) '' Iio n) := by
  rintro (k | a) ⟨h, hn⟩
  · obtain ⟨⟨j, -, rfl⟩, -⟩ := inl_mem_basic_iff.mp h
    exact ⟨_, ⟨j, lt_of_not_ge (fun h => hn (observe_node r h)), rfl⟩, rfl⟩
  · rw [inr_mem_basic_iff.mp h] at hn
    exact (hn (show observe n _ = _ by rw [observe, idx_label])).elim

private theorem small :
    (⋃ r, range fun n => block r ∪ cylinder r n).Countable := by
  classical
  let g (z : ℕ × List Bool × Finset ℕ) : Set Y :=
    nat '' (z.2.2 : Set ℕ) ∪ {x | observe z.1 x = z.2.1}
  apply (countable_range g).mono
  intro A hA
  obtain ⟨r, n, rfl⟩ := mem_iUnion.mp hA
  let T := nat ⁻¹' (block r \ cylinder r n)
  have h : block r \ cylinder r n ⊆ nat '' (node (branch r.val) '' Iio n) :=
    fun _ hz => hz.1.elim (fun h => diff_basic r false n ⟨h, hz.2⟩)
      (fun h => diff_basic r true n ⟨h, hz.2⟩)
  have ht : T.Finite :=
    (((finite_Iio n).image _).image _ |>.subset h).preimage
      (show Injective (nat : ℕ → Y) from fun _ _ he => nat.inj he).injOn
  have he : nat '' T = block r \ cylinder r n := by
    rw [image_preimage_eq_of_subset]
    exact h.trans (image_subset_range _ _)
  refine ⟨(n, pre (branch r.val) n, ht.toFinset), ?_⟩
  change nat '' (ht.toFinset : Set ℕ) ∪ cylinder r n = _
  rw [Set.Finite.coe_toFinset, he]
  grind

private theorem avoid (r : Orders) (x : Y) (h : x ∉ block r) :
    ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint V (block r ∪ cylinder r n) := by
  rcases x with k | ⟨_, ⟨s, b⟩, rfl⟩
  · refine ⟨{nat k}, (isOpen_singleton_nat _).mem_nhds rfl, ?_⟩
    filter_upwards [eventually_gt_atTop (code.symm k).length] with n hn
    refine disjoint_singleton_left.mpr fun hx => h (hx.resolve_right fun he => ?_)
    have he' := congrArg List.length (show (code.symm k).take n = pre (branch r.val) n from he)
    simp [min_eq_right hn.le, hn.ne] at he'
  change point (label s b) ∉ block r at h
  have hne : branch s.val ≠ branch r.val := by
    intro he
    obtain rfl : s = r := Subtype.ext (branch_injective he)
    cases b
    · exact h (Or.inl (mem_basic _ _))
    · exact h (Or.inr (mem_basic _ _))
  obtain ⟨m, hm⟩ := Function.ne_iff.mp hne
  let F := (finite_Iic m).image (node (branch s.val))
  refine ⟨(block r)ᶜ ∩ basic (label s b) F.toFinset,
    inter_mem ((clopen_block r).1.isOpen_compl.mem_nhds h)
      ((isOpen_basic _ _).mem_nhds (mem_basic _ _)), ?_⟩
  filter_upwards [eventually_gt_atTop m] with n hn
  apply disjoint_left.mpr
  rintro (k | a) ⟨hk, hy⟩ hz
  · obtain ⟨⟨j, -, rfl⟩, -⟩ := inl_mem_basic_iff.mp hy
    have e : observe n (nat (node (branch s.val) j)) = pre (branch r.val) n :=
      hz.resolve_left hk
    have hpre : pre (branch r.val) n <+: pre (branch s.val) j := by
      rw [← e, observe, node, Equiv.symm_apply_apply]
      exact List.take_prefix _ _
    exact not_pre_prefix hm.symm hn hpre
  · have e : observe n (point a) = pre (branch r.val) n := hz.resolve_left hk
    rw [inr_mem_basic_iff.mp hy, observe, idx_label] at e
    exact not_pre_prefix (l := n) hm hn (by rw [e])

private def tests : Tests block where
  U r n := block r ∪ cylinder r n
  small := small
  clopen r n := (clopen_block r).union (clopen_cylinder r n)
  op r := (clopen_block r).2
  sub _ _ := subset_union_left
  avoid := avoid


private theorem example_space :
    ∃ (Z : Type) (_ : TopologicalSpace Z), T2Space Z ∧ TopologicalSpace.SeparableSpace Z ∧
      FirstCountableTopology Z ∧ LocallyCompactSpace Z ∧ HasProperlyContWeakSelection Z ∧
      ¬ IsWeaklyOrderable Z := by
  have : T2Space Y := TopologyByExample.PsiSpace.t2Space family_pairwise
  have : TopologicalSpace.SeparableSpace Y :=
    TopologyByExample.PsiSpace.separableSpace family_infinite
  have hweak : HasWeakSelection Y :=
    Solutions.TbeOp0906.PsiSpace.hasWeakSelection_of_aligned isTournament_tt family_infinite
      family_pairwise family_dom family_aligned
  have hcover (x : Y) : x ∈ range nat ∨ ∃ r, x ∈ block r := by
    rcases x with n | ⟨_, ⟨r, b⟩, rfl⟩
    · exact Or.inl (mem_range_self _)
    refine Or.inr ⟨r, ?_⟩
    cases b
    · exact Or.inl (mem_basic _ _)
    · exact Or.inr (mem_basic _ _)
  obtain ⟨Z, t, h2, hs, hf, hl, hp, e, he, hi⟩ :=
    extension tests hweak nat isOpen_singleton_nat compact_block hcover
  refine ⟨Z, t, h2, hs, hf, hl, hp, ?_⟩
  rintro ⟨o, ho⟩
  let _ := o
  apply Solutions.TbeOp0906.PsiSpace.not_isWeaklyOrderable family_infinite family_defeats
  exact ⟨LinearOrder.lift' e hi, fun x =>
    ⟨(ho (e x)).1.preimage he, (ho (e x)).2.preimage he⟩⟩

/-- Proper continuity does not imply weak orderability, even in the separable
first-countable locally compact case. -/
public theorem op3745 :
    ¬ GutevNoguraSepFirstCountLocallyCompactProperlyContWeakOrderable := by
  obtain ⟨Z, _, h2, hs, hf, hl, hp, hn⟩ := example_space
  exact fun h => hn (h Z h2 hs hf hl hp)

/-- A Hausdorff space admitting a properly continuous weak selection need not
be weakly orderable. -/
public theorem op3435 : ¬ GutevNoguraProperlyContWeakSelectionWeaklyOrderable :=
  fun h => op3745 fun X _ h2 _ _ _ hp => h X h2 hp

end TopologyByExample.OpenProblems.Resolved.BranchSelections
