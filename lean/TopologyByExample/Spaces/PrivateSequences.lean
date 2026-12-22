/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Refinements

/-!
# A cocountable fan with private sequences

A countable family of tips shares an uncountable discrete set on which
each of their neighbourhoods has countable complement. A separate
sequence converging to each tip supplies regular open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrivateSequences

/-- A fan with a shared discrete set and one sequence per tip. -/
inductive Space
  /-- A tip. -/
  | tip (i : ℕ)
  /-- A term of the sequence at tip `i`. -/
  | term (i n : ℕ)
  /-- An isolated point of the shared set. -/
  | dot (r : ℝ)

open Space

instance : Nontrivial Space := ⟨tip 0, tip 1, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ i, tip i ∈ U → {r | dot r ∉ U}.Countable ∧ ∀ᶠ n in atTop, term i n ∈ U
  isOpen_univ := fun _ _ ↦ ⟨by simp, .of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hu hv i hi := by
    refine ⟨((hu i hi.1).1.union (hv i hi.2).1).mono ?_, (hu i hi.1).2.and (hv i hi.2).2⟩
    intro r hr
    by_cases h : dot r ∈ U
    · exact Or.inr fun h' ↦ hr ⟨h, h'⟩
    exact Or.inl h
  isOpen_sUnion S hs := by
    rintro i ⟨U, hu, hi⟩
    obtain ⟨_, he⟩ := hs U hu i hi
    exact ⟨(hs U hu i hi).1.mono (fun _ hn ↦ fun h ↦ hn (mem_sUnion_of_mem h hu)),
      he.mono fun _ h ↦ mem_sUnion_of_mem h hu⟩

instance : T1Space Space where
  t1 x := by
    rw [← isOpen_compl_iff]
    intro i _
    cases x with
    | tip j => exact ⟨by simp, .of_forall fun _ ↦ by simp⟩
    | dot r => exact ⟨by simp, .of_forall fun _ ↦ by simp⟩
    | term j m =>
      refine ⟨by simp, ?_⟩
      filter_upwards [eventually_gt_atTop m] with n hn
      simp [hn.ne']

private def star (i : ℕ) : Set Space := {x | match x with
  | tip j => j = i
  | term j _ => j = i
  | dot _ => True}

private theorem open_star (i : ℕ) : IsOpen (star i) :=
  fun _ h ↦ ⟨by simp [star], .of_forall fun _ ↦ h⟩

private theorem open_term (i n : ℕ) : IsOpen ({term i n} : Set Space) :=
  fun _ h ↦ by simp at h

private theorem open_dot (r : ℝ) : IsOpen ({dot r} : Set Space) :=
  fun _ h ↦ by simp at h

private theorem isolated {x : Space} (h : IsOpen ({x} : Set Space)) {U : Set Space}
    (hx : x ∈ closure U) : x ∈ U := by
  obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp hx _ h rfl
  exact (show y = x from hy) ▸ hm

private theorem regular_star {U : Set Space} (hu : IsOpen U) {i : ℕ} (hi : tip i ∈ U) :
    IsRegularOpen (U ∩ star i) := by
  refine Subset.antisymm ?_ (hu.inter (open_star i)).subset_interior_closure
  rintro (j | ⟨j, n⟩ | r) h
  · have ho : IsOpen (interior (closure (U ∩ star i))) := isOpen_interior
    obtain ⟨n, hn⟩ := (ho j h).2.exists
    have he : j = i := (isolated (open_term j n) (interior_subset hn)).2
    exact ⟨he.symm ▸ hi, he⟩
  · exact isolated (open_term j n) (interior_subset h)
  exact isolated (open_dot r) (interior_subset h)

instance : SemiregularSpace Space := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  rintro (i | ⟨i, n⟩ | r) U hx hu
  · exact ⟨_, regular_star hu hx, ⟨hx, rfl⟩, inter_subset_left⟩
  · exact ⟨_, IsClopen.isRegularOpen ⟨isClosed_singleton, open_term i n⟩, rfl,
      singleton_subset_iff.mpr hx⟩
  exact ⟨_, IsClopen.isRegularOpen ⟨isClosed_singleton, open_dot r⟩, rfl,
    singleton_subset_iff.mpr hx⟩

/-- A cover member at the first tip has countable complement. -/
theorem lindelof : LindelofSpace Space := by
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc (mem_univ (tip 0)))
  have h : (U j)ᶜ.Countable := by
    refine (((countable_range tip).union (countable_range (Function.uncurry term))).union
      (((ho j) 0 hj).1.image dot)).mono ?_
    rintro (i | ⟨i, n⟩ | r) hm
    · exact Or.inl (Or.inl (mem_range_self _))
    · exact Or.inl (Or.inr (mem_range_self (i, n)))
    exact Or.inr ⟨r, hm, rfl⟩
  choose f hf using fun x ↦ mem_iUnion.mp (hc (mem_univ x))
  refine ⟨_, (h.image f).insert j, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ U j
  · exact mem_iUnion₂.mpr ⟨j, mem_insert _ _, hx⟩
  exact mem_iUnion₂.mpr ⟨f x, mem_insert_of_mem _ (mem_image_of_mem _ hx), hf x⟩

/-- Members covering different tips must be distinct, yet have a common point. -/
theorem not_metacompact : ¬MetacompactSpace Space := by
  intro h
  have hc : ⋃₀ range star = univ := by
    apply eq_univ_of_forall
    rintro (i | ⟨i, n⟩ | r)
    · exact mem_sUnion.mpr ⟨_, mem_range_self i, rfl⟩
    · exact mem_sUnion.mpr ⟨_, mem_range_self i, rfl⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self 0, trivial⟩
  obtain ⟨V, ho, hv, hf, hr⟩ := h.pointFinite_refinement _
    (forall_mem_range.mpr open_star) hc
  choose W hw hp using fun i ↦ Refinements.member hv (tip i)
  let f : ℕ → V := fun i ↦ ⟨W i, hw i⟩
  have hi : Function.Injective f := by
    intro i j he
    obtain ⟨_, ⟨k, rfl⟩, hs⟩ := hr _ (hw i)
    have h' : W i = W j := congrArg Subtype.val he
    exact (show i = k from hs (hp i)).trans (show j = k from hs (h'.symm ▸ hp j)).symm
  have hcnt := countable_iUnion fun i ↦ (ho _ (hw i) i (hp i)).1
  obtain ⟨r, _, hr⟩ := not_subset.mp (show ¬(univ : Set ℝ) ⊆ ⋃ i, {r | dot r ∉ W i} from
    fun hh ↦ not_countable_univ (Set.Countable.mono hh hcnt))
  apply (infinite_range_of_injective hi)
  refine (hf (dot r)).subset ?_
  rintro _ ⟨i, rfl⟩
  exact by_contra fun hn ↦ hr (mem_iUnion.mpr ⟨i, hn⟩)

end TopologyByExample.PrivateSequences
