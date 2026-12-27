/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Resolved.BoolBoxes
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Theorems.ClosedPointCovering
import TopologyByExample.Theorems.Refinements
import TopologyByExample.OpenProblems.Resolved.BoolSupport
import TopologyByExample.Theorems.LeafBundle025
import Mathlib.Topology.Piecewise

/-!
# Collectionwise normality of normal Boolean function spaces

Arhangel'skii's Problem 8 in Chapter 31 of *Open Problems in Topology* asks
whether normality of Cₚ(X, 2) implies collectionwise normality. We prove this
for every zero-dimensional Tychonoff space X, including the compact case.

Suppose D is an uncountable closed discrete family. Fix a finite set of
coordinates isolating each member. Almost all these tests must meet any
given uncountable open set U. Otherwise, for uncountably many members d
we can choose distinct points x_d in U and change d inside U at x_d.
The resulting family has closure disjoint from the selected members of D,
yet no countable set of coordinates distinguishes them from this closure.

Consequently D cannot contain a sequence of functions pairwise differing on
uncountable sets. A single finite isolating test would have to distinguish
all its terms at once. This leaves an uncountable subfamily with countable
supports relative to one fixed function. The partition lemma in BoolSupport
contradicts countable separation for such a subfamily.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BoolExtent

open BoolBoxes

private theorem embed {Y : Type} {S : Set Y} (hs : ¬S.Countable) : Nonempty (OmegaOne ↪ S) := by
  rw [← Cardinal.le_def]
  change Cardinal.mk (Ordinal.omega 1).ToType ≤ _
  rw [Cardinal.mk_toType, Ordinal.card_omega, Cardinal.aleph_one_le_iff, Cardinal.aleph0_lt_mk_iff]
  exact not_countable_iff.mp (mt countable_coe_iff.mp hs)

variable {X : Type} [TopologicalSpace X] [T1Space X] [ZeroDimensionalSpace X]
  [NormalSpace (Space X)] {D : Set (Space X)}

/-- Only countably many of the isolating tests can miss an uncountable open set. -/
private theorem few_miss (hc : IsClosed D) (hd : IsDiscrete D) (F : D → Finset X)
    (hf : ∀ d e : D, EqOn d.val.val e.val.val (F d : Set X) → d = e)
    {U : Set X} (hu : IsOpen U) (hn : ¬U.Countable) :
    {d : D | ∀ x ∈ F d, x ∉ U}.Countable := by
  classical
  by_contra h
  obtain ⟨p⟩ := embed h
  obtain ⟨q⟩ := embed hn
  let d (i : OmegaOne) : D := (p i).val
  let x (i : OmegaOne) : X := (q i).val
  have hd' : Function.Injective d := Subtype.val_injective.comp p.injective
  have hx : Function.Injective x := Subtype.val_injective.comp q.injective
  let A := range fun i ↦ (d i).val
  let B := {b : Space X | ∃ i, EqOn (d i).val.val b.val Uᶜ ∧
    (d i).val.val (x i) ≠ b.val (x i)}
  have ha : IsClosed A := isClosed_of_subset_discrete_closed (by
    rintro _ ⟨i, rfl⟩
    exact (d i).property) hd hc
  have hab : Disjoint A (closure B) := by
    rw [disjoint_left]
    rintro _ ⟨i, rfl⟩ hi
    obtain ⟨b, hb, j, hj, hne⟩ := mem_closure_iff.mp hi _
      (open_cylinder (d i).val (insert (x i) (F (d i)))) (fun _ _ ↦ rfl)
    have he : i = j := by
      refine hd' (hf _ _ fun y hy ↦ ?_)
      exact (hb (Finset.mem_insert_of_mem hy)).trans (hj ((p i).property y hy)).symm
    subst j
    exact hne (hb (Finset.mem_insert_self _ _))
  obtain ⟨E, he, hsep⟩ := boxes ha isClosed_closure hab
  obtain ⟨i, _, hi⟩ := not_subset.mp (show ¬(univ : Set OmegaOne) ⊆ x ⁻¹' E from
    fun h ↦ not_countable_univ ((he.preimage hx).mono h))
  obtain ⟨T, hT, ht⟩ := hsep _ (mem_range_self i)
  have hxi : x i ∈ U \ (T : Set X) := ⟨(q i).property, fun h ↦ hi (hT h)⟩
  obtain ⟨V, hv, hxv, hV⟩ := exists_isClopen_mem_of_isOpen (hu.sdiff T.finite_toSet.isClosed) hxi
  let a := (d i).val
  let b : Space X := ⟨fun y ↦ if y ∈ V then !(a.val (x i)) else a.val y,
    continuous_if (fun _ hz ↦ by simp [hv.frontier_eq] at hz)
      continuousOn_const a.property.continuousOn⟩
  have hb : b ∈ B := by
    refine ⟨i, fun y hy ↦ (ite_eq_right (fun h ↦ hy (hV h).1)).symm, ?_⟩
    change a.val (x i) ≠ if x i ∈ V then !(a.val (x i)) else a.val (x i)
    rw [ite_eq_left hxv]
    cases a.val (x i) <;> decide
  exact ht b (subset_closure hb) fun y hy ↦ (ite_eq_right (fun h ↦ (hV h).2 hy)).symm

/-- There can be no infinite sequence of pairwise inequivalent members modulo
countable disagreement. -/
private theorem no_sequence (hc : IsClosed D) (hd : IsDiscrete D) (hn : ¬D.Countable)
    (g : ℕ → D) (hg : ∀ i j, i < j → ¬{x | (g i).val.val x ≠ (g j).val.val x}.Countable) :
    False := by
  classical
  have test (d : D) : ∃ F : Finset X, ∀ e : D, EqOn d.val.val e.val.val (F : Set X) → d = e := by
    obtain ⟨U, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd d.val d.property
    obtain ⟨F, hF⟩ := basis ho ((he.ge rfl).1)
    exact ⟨F, fun e h ↦ Subtype.ext (show e.val = d.val from he.le ⟨hF h, e.property⟩).symm⟩
  choose F hf using test
  let bad (j i : ℕ) := {d : D | ∀ x ∈ F d, (g i).val.val x = (g j).val.val x}
  have hbad : (⋃ j, ⋃ i ∈ Iio j, bad j i).Countable := by
    refine countable_iUnion fun j ↦ (to_countable (Iio j)).biUnion fun i hij ↦ ?_
    have ho : IsOpen {x | (g i).val.val x ≠ (g j).val.val x} :=
      (isClosed_eq (g i).val.property (g j).val.property).isOpen_compl
    refine Set.Countable.mono ?_ (few_miss hc hd F hf ho (hg i j hij))
    intro d h x hx hne
    exact hne (h x hx)
  obtain ⟨d, _, hd'⟩ := not_subset.mp
    (show ¬(univ : Set D) ⊆ ⋃ j, ⋃ i ∈ Iio j, bad j i from fun h ↦
      hn (countable_univ_iff.mp (hbad.mono h)).to_set)
  let code (n : ℕ) (x : F d) := (g n).val.val x.val
  have ne (i j : ℕ) (hij : i < j) (he : code i = code j) : False :=
    hd' (mem_iUnion.mpr ⟨j, mem_iUnion₂.mpr ⟨i, hij, fun x hx ↦ congrFun he ⟨x, hx⟩⟩⟩)
  exact not_injective_infinite_finite code fun i j he ↦
    le_antisymm (not_lt.mp (fun h ↦ ne j i h he.symm)) (not_lt.mp (fun h ↦ ne i j h he))

private theorem large_class (hc : IsClosed D) (hd : IsDiscrete D) (hn : ¬D.Countable) :
    ∃ c : X → Bool, ¬{d ∈ D | {x | d.val x ≠ c x}.Countable}.Countable := by
  classical
  by_contra! h
  have step (n : ℕ) (r : Iio n → D) :
      ∃ d : D, ∀ i : Iio n, ¬{x | (r i).val.val x ≠ d.val.val x}.Countable := by
    have hs := countable_iUnion fun i : Iio n ↦ h (r i).val.val
    obtain ⟨d, hd, hne⟩ := not_subset.mp (mt (fun h ↦ hs.mono h) hn)
    refine ⟨⟨d, hd⟩, fun i hi ↦ hne (mem_iUnion.mpr ⟨i, hd, hi.mono ?_⟩)⟩
    exact fun _ hx ↦ Ne.symm hx
  let g : ℕ → D := wellFounded_lt.fix fun n rec ↦ (step n fun i ↦ rec i.val i.property).choose
  apply no_sequence hc hd hn g
  intro i j hij
  have he : g j = (step j fun k ↦ g k.val).choose := by
    dsimp only [g]
    rw [WellFounded.fix_eq]
  rw [he]
  exact (step j fun k ↦ g k.val).choose_spec ⟨i, hij⟩

/-- Every closed discrete subset of a normal Boolean function space on a
zero-dimensional T₁ domain is countable. -/
theorem countable (hc : IsClosed D) (hd : IsDiscrete D) : D.Countable := by
  by_contra hu
  obtain ⟨c, hn⟩ := large_class hc hd hu
  let T := {d ∈ D | {x | d.val x ≠ c x}.Countable}
  have : Uncountable T := not_countable_iff.mp (mt countable_coe_iff.mp hn)
  obtain ⟨A, ha⟩ := BoolSupport.partition (fun d : T ↦ d.val.val) c fun d ↦ d.property.2
  have hcl (P : Set T) : IsClosed (Subtype.val '' P : Set (Space X)) := by
    refine isClosed_of_subset_discrete_closed ?_ hd hc
    rintro _ ⟨d, _, rfl⟩
    exact d.property.1
  obtain ⟨E, he, hsep⟩ := boxes (hcl A) (hcl Aᶜ)
    ((disjoint_image_iff Subtype.val_injective).mpr disjoint_compl_right)
  obtain ⟨a, haA, hmatch⟩ := ha E he
  obtain ⟨F, hF, hf⟩ := hsep _ (mem_image_of_mem _ haA)
  obtain ⟨b, hb, hab⟩ := hmatch F hF
  exact hf b.val ⟨b, hb, rfl⟩ hab

private theorem cwn : IsCollectionwiseNormal (Space X) := by
  have : CollectionwiseNormalSpace (Space X) :=
    collectionwiseNormal_of_countableExtent (countableExtent_iff.mpr fun _ ↦ countable)
      ⟨inferInstance, inferInstance⟩
  intro ι H hc hd
  obtain ⟨U, ho, hs, hp⟩ := CollectionwiseNormalSpace.disjoint_open_expansion H hc hd
  exact ⟨U, fun i ↦ ⟨ho i, hs i⟩, hp⟩

/-- TBE-OP-3106, Arhangel'skii's Problem 8. -/
theorem general : CpTheoryAndFunctionSpaces.CpBoolNormalImpliesCollectionwiseNormal :=
  fun _ _ _ _ _ ↦ cwn

/-- TBE-OP-2283, the compact case of Problem 8. -/
theorem compact : Opit1MobiOrderedCpMauldin.CpBoolCompactNormalImpliesCwn :=
  fun _ _ _ _ _ _ ↦ cwn

/-- TBE-OP-3528, the normal metacompact part of Tkachuk's Problem 4.5.19. -/
theorem lindelof : TkachukCpOpenProblems.CompactZdCpBoolNormalMetacompactImpliesLindelof := by
  intro Y _ _ _ _ _ _ _
  have : SubmetacompactSpace (Space Y) := submeta_of_metacompact
  exact lindelof_of_submetacompact_countableExtent_t0
    (countableExtent_iff.mpr fun _ ↦ countable)

end TopologyByExample.OpenProblems.Resolved.BoolExtent
