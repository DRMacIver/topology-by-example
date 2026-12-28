/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.AlmostHereditarilyLindelof
public import TopologyByExample.Theorems.BasisMultiplicityFinite
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.TypeStar

/-!
# Finite families of labels with exclusions

Each label names a real number and excludes some other numbers. A finite
compatible family can be extended by any new number outside its exclusions.
This gives compact selections. Conversely a single label can exclude all the
numbers of a small selection, obstructing star covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ExclusionFamilies

/-- A positive coordinate and a set of negative coordinates. -/
structure Label (b : ClosureCoverSize) where
  /-- The number required to be present. -/
  pos : ℝ
  /-- The numbers required to be absent. -/
  neg : Set ℝ
  /-- The size bound on the exclusions. -/
  small : b.Small neg
  /-- A label does not exclude its own number. -/
  valid : pos ∉ neg

/-- Nonempty finite compatible families of labels. -/
@[ext] structure Space (b : ClosureCoverSize) where
  /-- The labels required together. -/
  labels : Set (Label b)
  /-- A family is finite. -/
  fin : labels.Finite
  /-- Every point has at least one label. -/
  ne : labels.Nonempty
  /-- No number present in the family is excluded by it. -/
  consistent : ∀ a ∈ labels, ∀ c ∈ labels, a.pos ∉ c.neg

variable {b : ClosureCoverSize}

/-- A label that excludes nothing. -/
def plain (b : ClosureCoverSize) (r : ℝ) : Label b :=
  ⟨r, ∅, by
    cases b
    · exact finite_empty
    exact countable_empty, notMem_empty _⟩

/-- A one-label point. -/
def single (a : Label b) : Space b :=
  ⟨{a}, finite_singleton _, singleton_nonempty _,
    by simp [a.valid]⟩

instance : Nonempty (Space b) := ⟨single (plain b 0)⟩

instance : Nontrivial (Space b) := by
  refine ⟨single (plain b 0), single (plain b 1), fun h ↦ ?_⟩
  have he : plain b 0 = plain b 1 := singleton_eq_singleton_iff.mp (congrArg Space.labels h)
  exact zero_ne_one (congrArg Label.pos he)

instance : TopologicalSpace (Space b) where
  IsOpen U := ∀ x ∈ U, ∀ y, x.labels ⊆ y.labels → y ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hu hv x hx y h := ⟨hu x hx.1 y h, hv x hx.2 y h⟩
  isOpen_sUnion _ h x hx y he := by
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp hx
    exact mem_sUnion.mpr ⟨U, hu, h _ hu x hm y he⟩

instance : AlexandrovDiscrete (Space b) where
  isOpen_sInter _ h x hx y he U hu := h U hu x (hx U hu) y he

/-- The open set requiring one given label. -/
def patch (a : Label b) : Set (Space b) := {x | a ∈ x.labels}

theorem open_patch (a : Label b) : IsOpen (patch a) := fun _ hx _ hs ↦ hs hx

private theorem subset_of_specializes {x y : Space b} (h : x ⤳ y) : y.labels ⊆ x.labels :=
  fun a ha ↦ specializes_iff_forall_open.mp h _ (open_patch a) ha

instance : T0Space (Space b) :=
  (t0Space_iff_inseparable _).mpr fun _ _ h ↦ Space.ext (Subset.antisymm
    (subset_of_specializes h.symm.specializes) (subset_of_specializes h.specializes))

/-- The predecessors of a finite family come from its finite power set. -/
theorem pointFiniteBase : HasPointFiniteBase (Space b) := by
  have hi : Function.Injective (Space.labels : Space b → Set (Label b)) :=
    fun _ _ h ↦ Space.ext h
  refine HasPointFiniteBase.of_finite_closure fun x ↦
    (x.fin.powerset.preimage hi.injOn).subset ?_
  exact fun y hy ↦ subset_of_specializes (specializes_iff_mem_closure.mpr hy)

private theorem countable_of_small {X : Type*} {s : Set X} (h : b.Small s) : s.Countable := by
  cases b
  · exact (show s.Finite from h).countable
  exact h

private theorem outside {s : Set ℝ} (hs : s.Countable) : ∃ r, r ∉ s := by
  by_contra! h
  exact Cardinal.not_countable_real (hs.mono fun r _ ↦ h r)

/-- A single additional label is compatible with any countable collection of points. -/
private theorem fresh (x : ℕ → Space b) :
    ∃ (a : Label b) (y : ℕ → Space b),
      ∀ n, (x n).labels ⊆ (y n).labels ∧ a ∈ (y n).labels := by
  obtain ⟨r, hr⟩ := outside (countable_iUnion fun n ↦
    (x n).fin.countable.biUnion fun c _ ↦ countable_of_small c.small)
  let a := plain b r
  have h (n : ℕ) : ∃ y : Space b, (x n).labels ⊆ y.labels ∧ a ∈ y.labels := by
    refine ⟨⟨insert a (x n).labels, (x n).fin.insert _, insert_nonempty _ _, ?_⟩,
      subset_insert _ _, mem_insert _ _⟩
    rintro z hz c (rfl | hc)
    · exact fun he ↦ notMem_empty _ he
    rcases hz with rfl | hz
    · exact fun he ↦ hr (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨c, hc, he⟩⟩)
    exact (x n).consistent z hz c hc
  choose y hy using h
  exact ⟨a, y, hy⟩

instance : SuperconnectedSpace (Space b) := by
  constructor
  intro C hf hn ho
  have := hf.to_subtype
  have := hn.to_subtype
  obtain ⟨f, hsur⟩ := exists_surjective_nat C
  choose x hx using fun n ↦ (ho _ (f n).property).2
  obtain ⟨a, y, hy⟩ := fresh x
  refine ⟨single a, fun U hu ↦ mem_closure_iff.mpr fun V hv hm ↦ ?_⟩
  obtain ⟨n, hn⟩ := hsur ⟨U, hu⟩
  have hmem : x n ∈ U := by simpa [hn] using hx n
  exact ⟨y n, hv _ hm _ (singleton_subset_iff.mpr (hy n).2),
    (ho U hu).1 _ hmem _ (hy n).1⟩

private theorem selection {U : ℕ → Set (Space b)} (ho : ∀ n, IsOpen (U n))
    (hn : ∀ n, (U n).Nonempty) :
    ∃ (u : ℕ → Space b) (x : Space b), (∀ n, u n ∈ U n) ∧ Tendsto u atTop (𝓝 x) := by
  choose x hx using hn
  obtain ⟨a, y, hy⟩ := fresh x
  exact ⟨y, single a, fun n ↦ ho n _ (hx n) _ (hy n).1, tendsto_nhds.mpr fun V hv hm ↦
    Eventually.of_forall fun n ↦ hv _ hm _ (singleton_subset_iff.mpr (hy n).2)⟩

/-- Extend all the choices by a common label to obtain convergence. -/
theorem selectivelySequential : SelectivelySequentiallyPseudocompactSpace (Space b) := by
  intro U ho hn
  obtain ⟨u, x, hu, ht⟩ := selection ho hn
  exact ⟨u, hu, x, id, strictMono_id, ht⟩

/-- The converging selection and its limit form a compact transversal. -/
theorem compactBounded : CompactBoundedSpace (Space b) := by
  intro U ho hn
  obtain ⟨u, x, hu, ht⟩ := selection ho hn
  exact ⟨_, ht.isCompact_insert_range, fun n ↦
    ⟨_, hu n, mem_insert_of_mem _ (mem_range_self _)⟩⟩

private theorem cover (x : Space b) : ∃ a, x ∈ patch a := x.ne

/-- A single label can exclude all the numbers named by a small subfamily. -/
theorem not_familyStar (b : ClosureCoverSize) : ¬ StarCover.FamilyStar b (Space b) := by
  intro h
  obtain ⟨A, ha, hc⟩ := StarCover.FamilyStar.elim h patch open_patch cover
  let E := Label.pos '' A
  have he : b.Small E := ha.image _
  obtain ⟨r, hr⟩ := outside (countable_of_small he)
  let c : Label b := ⟨r, E, he, hr⟩
  obtain ⟨a, hm, d, hd, x, hx, hx'⟩ := hc (single c)
  have hca : a = c := hm
  exact x.consistent d hx' c (hca ▸ hx) (mem_image_of_mem Label.pos hd)

/-- Finite exclusions prevent star-compactness. -/
theorem not_starCompact : ¬ StarCover.StarCompact (Space .finite) := not_familyStar _

/-- Countable exclusions prevent star-Lindelöfness. -/
theorem not_starLindelof : ¬ StarCover.StarLindelof (Space .countable) := not_familyStar _

/-- A countable set of points involves only countably many labels. -/
theorem not_stronglyStarLindelof : ¬ StarCover.StronglyStarLindelof (Space b) := by
  intro h
  obtain ⟨A, ha, hc⟩ := StarCover.PointStar.elim (b := .countable) h patch open_patch cover
  have he := (show A.Countable from ha).biUnion fun x _ ↦ x.fin.countable
  obtain ⟨r, hr⟩ := outside (he.image Label.pos)
  obtain ⟨a, hm, x, hx, hx'⟩ := hc (single (plain b r))
  have heq : a = plain b r := hm
  exact hr ⟨plain b r, mem_iUnion₂.mpr ⟨x, hx, heq ▸ hx'⟩, rfl⟩

private def fits (W : Set ℝ) (x : Space .finite) : Prop :=
  ∀ a ∈ x.labels, a.pos ∈ W ∧ ∀ r ∈ a.neg, r ∉ W

private theorem fit_cover :
    ∃ D : Set (Set ℝ), D.Countable ∧ ∀ x : Space .finite, ∃ W ∈ D, fits W x := by
  obtain ⟨B, hb, _, hB⟩ := exists_countable_basis ℝ
  let D := {t | Set.Finite t ∧ t ⊆ B}
  refine ⟨sUnion '' D, (countable_ofPred_finite_subset hb).image _, fun x ↦ ?_⟩
  let E := ⋃ a ∈ x.labels, a.neg
  have he : E.Finite := x.fin.biUnion fun a _ ↦ a.small
  have fresh (a : x.labels) : a.val.pos ∈ Eᶜ := by
    intro h
    obtain ⟨c, hc, hc'⟩ := mem_iUnion₂.mp h
    exact x.consistent _ a.property c hc hc'
  choose U hu hp hs using fun a : x.labels ↦
    hB.exists_subset_of_mem_open (fresh a) he.isClosed.isOpen_compl
  have := x.fin.to_subtype
  refine ⟨⋃₀ range U, mem_image_of_mem _ (show range U ∈ D from
    ⟨finite_range _, range_subset_iff.mpr hu⟩), ?_⟩
  intro a ha
  refine ⟨mem_sUnion.mpr ⟨_, mem_range_self ⟨a, ha⟩, hp _⟩, ?_⟩
  intro r hr hm
  obtain ⟨_, ⟨c, rfl⟩, hc⟩ := mem_sUnion.mp hm
  exact hs c hc (mem_iUnion₂.mpr ⟨a, ha, hr⟩)

private theorem meet {W : Set ℝ} {x y : Space .finite} (hx : fits W x) (hy : fits W y)
    {U : Set (Space .finite)} (ho : IsOpen U) (hu : y ∈ U) : x ∈ closure U := by
  have h (a : Label .finite) (ha : a ∈ x.labels ∪ y.labels) :
      a.pos ∈ W ∧ ∀ r ∈ a.neg, r ∉ W := ha.elim (hx a) (hy a)
  let z : Space .finite := ⟨_, x.fin.union y.fin, x.ne.mono subset_union_left,
    fun a ha c hc hn ↦ (h c hc).2 _ hn (h a ha).1⟩
  exact mem_closure_iff.mpr fun V hv hm ↦
    ⟨z, hv _ hm _ subset_union_left, ho _ hu _ subset_union_right⟩

/-- Under finite exclusions, countably many real open sets certify compatibility. -/
theorem almostHereditarilyLindelof : AlmostHereditarilyLindelof (Space .finite) := by
  intro C ho
  obtain ⟨D, hd, h⟩ := fit_cover
  let E := {W ∈ D | ∃ U ∈ C, ∃ x ∈ U, fits W x}
  have := (hd.mono (show E ⊆ D from fun _ hw ↦ hw.1)).to_subtype
  choose U hu x hx hf using fun W : E ↦ W.property.2
  refine ⟨range U, range_subset_iff.mpr hu, countable_range _, ?_⟩
  intro y hy
  obtain ⟨V, hv, hm⟩ := mem_sUnion.mp hy
  obtain ⟨W, hw, hg⟩ := h y
  let i : E := ⟨W, hw, V, hv, y, hm, hg⟩
  exact mem_iUnion₂.mpr ⟨_, mem_range_self i, meet hg (hf i) (ho _ (hu i)) (hx i)⟩

end TopologyByExample.ExclusionFamilies
