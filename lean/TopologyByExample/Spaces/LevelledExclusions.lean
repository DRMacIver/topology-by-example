/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ExclusionFamilies
import Mathlib.Analysis.Real.Cardinality

/-!
# Compatible labels at distinct levels

Imposing uniqueness of a label on each occupied level gives a σ-disjoint
basis. An unused level is available for every finite list of points, so
superconnectedness persists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LevelledExclusions

open ExclusionFamilies (Label)

/-- A negative required number is assigned level zero. -/
noncomputable def level (a : Label .countable) : ℕ := ⌊a.pos⌋₊

/-- Two members of a family must occupy distinct levels. -/
abbrev Space := {x : ExclusionFamilies.Space .countable // InjOn level x.labels}

private def one (a : Label .countable) : Space :=
  ⟨ExclusionFamilies.single a, injOn_singleton _ _⟩

instance : Nonempty Space := ⟨one (ExclusionFamilies.plain _ 0)⟩

instance : Nontrivial Space := by
  refine ⟨one (ExclusionFamilies.plain _ 0), one (ExclusionFamilies.plain _ 1), fun h ↦ ?_⟩
  have he : ExclusionFamilies.plain .countable 0 = ExclusionFamilies.plain .countable 1 :=
    singleton_eq_singleton_iff.mp (congrArg (fun x : Space ↦ x.val.labels) h)
  exact zero_ne_one (congrArg Label.pos he)

private theorem upper {U : Set Space} (ho : IsOpen U) {x y : Space} (hx : x ∈ U)
    (h : x.val.labels ⊆ y.val.labels) : y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  exact hv _ hx _ h

private def cone (x : Space) : Set Space := {y | x.val.labels ⊆ y.val.labels}

private theorem cone_open (x : Space) : IsOpen (cone x) :=
  isOpen_induced_iff.mpr ⟨{y | x.val.labels ⊆ y.labels}, fun _ h _ k ↦ Subset.trans h k, rfl⟩

/-- Predecessors of a family correspond to subsets of its finite label set. -/
theorem pointFiniteBase : HasPointFiniteBase Space := by
  have hi : Function.Injective (fun x : Space ↦ x.val.labels) :=
    fun _ _ h ↦ Subtype.ext (ExclusionFamilies.Space.ext h)
  refine HasPointFiniteBase.of_finite_closure fun x ↦
    (x.val.fin.powerset.preimage hi.injOn).subset ?_
  intro y hy
  exact specializes_iff_forall_open.mp (specializes_iff_mem_closure.mpr hy)
    (cone y) (cone_open y) (Subset.refl _)

private noncomputable def occupied (x : Space) := level '' x.val.labels

private theorem occupied_finite (x : Space) : (occupied x).Finite :=
  x.val.fin.image _

private theorem subset_of_occupied {x y z : Space} (h : occupied x = occupied y)
    (hx : z ∈ cone x) (hy : z ∈ cone y) : x.val.labels ⊆ y.val.labels := by
  intro a ha
  have hm : level a ∈ occupied y := h ▸ (mem_image_of_mem level ha : level a ∈ occupied x)
  obtain ⟨c, hc, he⟩ := hm
  exact z.property (hy hc) (hx ha) he ▸ hc

/-- Partition the least open neighbourhoods by their finite sets of occupied levels. -/
theorem sigmaDisjointBase : HasSigmaDisjointBase Space := by
  classical
  obtain ⟨d, hd⟩ := exists_surjective_nat (Finset ℕ)
  let B (n : ℕ) := cone '' {x | occupied x = (d n : Set ℕ)}
  refine ⟨B, ?_, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · rintro n _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ h
    apply disjoint_left.mpr
    intro z hz hz'
    have he : occupied x = occupied y := Eq.trans hx (Eq.symm hy)
    exact h (congrArg cone (Subtype.ext (ExclusionFamilies.Space.ext (Subset.antisymm
      (subset_of_occupied he hz hz') (subset_of_occupied he.symm hz' hz)))))
  · intro V hv
    obtain ⟨_, x, _, rfl⟩ := mem_iUnion.mp hv
    exact cone_open x
  · intro x U hx ho
    obtain ⟨n, hn⟩ := hd (occupied_finite x).toFinset
    refine ⟨cone x, mem_iUnion.mpr ⟨n, x, ?_, rfl⟩, Subset.refl _, fun _ he ↦ upper ho hx he⟩
    change occupied x = (d n : Set ℕ)
    rw [hn, Finite.coe_toFinset]

private theorem fresh {ι : Type} [Finite ι] (x : ι → Space) :
    ∃ a : Label .countable, ∀ i, ∃ y : Space, y ∈ cone (x i) ∧ y ∈ cone (one a) := by
  obtain ⟨n, _, hn⟩ := (infinite_univ (α := ℕ)).exists_notMem_finite
    (finite_iUnion (fun i ↦ occupied_finite (x i)))
  let E := ⋃ i, ⋃ c ∈ (x i).val.labels, c.neg
  have he : E.Countable := countable_iUnion fun i ↦
    (x i).val.fin.countable.biUnion fun c _ ↦ c.small
  obtain ⟨r, hr, hr'⟩ : ∃ r ∈ Ioo (n : ℝ) (n + 1), r ∉ E := by
    by_contra! h
    exact (not_le_of_gt (lt_add_one (n : ℝ))) (Cardinal.Real.Ioo_countable_iff.mp (he.mono h))
  let a := ExclusionFamilies.plain .countable r
  have hlev : level a = n := (Nat.floor_eq_iff ((Nat.cast_nonneg _).trans hr.1.le)).mpr
    ⟨hr.1.le, hr.2⟩
  refine ⟨a, fun i ↦ ?_⟩
  have unused : level a ∉ occupied (x i) :=
    fun h ↦ hn (mem_iUnion.mpr ⟨i, hlev ▸ h⟩)
  refine ⟨⟨⟨insert a (x i).val.labels, (x i).val.fin.insert _, insert_nonempty _ _, ?_⟩,
    ?_⟩, subset_insert _ _, singleton_subset_iff.mpr (mem_insert _ _)⟩
  · rintro z hz c (rfl | hc)
    · exact fun h ↦ notMem_empty _ h
    rcases hz with rfl | hz
    · exact fun h ↦ hr' (mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨c, hc, h⟩⟩)
    exact (x i).val.consistent z hz c hc
  · rintro b (rfl | hb) c (rfl | hc) h
    · rfl
    · exact (unused ⟨c, hc, h.symm⟩).elim
    · exact (unused ⟨b, hb, h⟩).elim
    exact (x i).property hb hc h

instance : SuperconnectedSpace Space := by
  constructor
  intro C hf _ ho
  have := hf.to_subtype
  choose x hx using fun i : C ↦ (ho _ i.property).2
  obtain ⟨a, ha⟩ := fresh x
  refine ⟨one a, fun U hu ↦ mem_closure_iff.mpr fun V hv hm ↦ ?_⟩
  obtain ⟨y, hy, hy'⟩ := ha ⟨U, hu⟩
  exact ⟨y, upper hv hm hy', upper (ho _ hu).1 (hx ⟨U, hu⟩) hy⟩

/-- A single label can exclude all the positive numbers of a countable selection. -/
theorem not_starLindelof : ¬ StarCover.StarLindelof Space := by
  intro h
  let U (a : Label .countable) := cone (one a)
  have hc (x : Space) : ∃ a, x ∈ U a := by
    obtain ⟨a, ha⟩ := x.val.ne
    exact ⟨a, singleton_subset_iff.mpr ha⟩
  obtain ⟨A, ha, hm⟩ := StarCover.FamilyStar.elim (b := .countable) h U
    (fun _ ↦ cone_open _) hc
  let E := Label.pos '' A
  have he : E.Countable := (show A.Countable from ha).image _
  obtain ⟨r, hr⟩ : ∃ r, r ∉ E := by
    by_contra! h
    exact Cardinal.not_countable_real (he.mono fun r _ ↦ h r)
  let c : Label .countable := ⟨r, E, he, hr⟩
  obtain ⟨a, hm', d, hd, x, hx, hx'⟩ := hm (one c)
  have hca : a = c := hm' (mem_singleton _)
  exact x.val.consistent d (hx' (mem_singleton _)) c (hx (hca ▸ mem_singleton _))
    (mem_image_of_mem Label.pos hd)

end TopologyByExample.LevelledExclusions
