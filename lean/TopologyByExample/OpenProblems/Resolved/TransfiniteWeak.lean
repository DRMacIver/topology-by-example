/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.RelativeScreens
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer071
import all TopologyByExample.OpenProblems.Resolved.WeakCClosedFamilies

/-!
# Transfinite small inductive dimension and complete paracompactness

For Fedorchuk's Question 2.5 in *Questions and Answers in General
Topology* 28 (2010), prove the stronger conclusion of property C.
Keep the space fixed throughout and cover a closed subspace S of given
rank by open refinements in the ambient space.

Refine the first cover by neighbourhoods with low-rank relative boundary.
Use countably many locally constant labels from this refinement. The
boundary for each label at each index can be dealt with by induction,
using independent refinements on the clopen fibers. Allocate the tail
of the cover sequence to all these boundaries.

On the remaining closed set, the first index whose label contains a
point is locally constant. Expand that partition disjointly using
collectionwise normality, then intersect with the original first cover.

The last step from property C to weak infinite dimension uses Lucas
Wiman's screening lemmas. Collectionwise normality of a paracompact
Hausdorff space is taken from Deklan Webster's `WeakCClosedFamilies`.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.StarInd

open QagtPartQ1

variable {X : Type} [TopologicalSpace X]

/-- The boundary of the trace of an open neighbourhood in S. -/
def edge (S V : Set X) : Set X := (S ∩ closure (S ∩ V)) \ V

private theorem first_row (h : IsCollectionwiseNormal X)
    {U T : Set (Set X)} (hu : ∀ u ∈ U, IsOpen u)
    (ht : ∀ v ∈ T, IsOpen v ∧ ∃ u ∈ U, v ⊆ u)
    {L : ℕ → X → Set X} (hl : ∀ n, IsLocallyConstant (L n))
    (hm : ∀ n x, L n x ∈ T ∨ L n x = ∅) (hc : ∀ x, ∃ n, x ∈ L n x)
    {F S : Set X} (hf : IsClosed F) (hs : F ⊆ S)
    (he : ∀ x ∈ F, ∀ n, x ∉ edge S (L n x)) :
    ∃ V, Row U V ∧ F ⊆ ⋃₀ V := by
  classical
  let W (k : ℕ) := {x | x ∉ closure (S ∩ L k x)}
  have hw (k) : IsOpen (W k) := by
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    refine ⟨(L k ⁻¹' {L k x}) ∩ (closure (S ∩ L k x))ᶜ, ?_,
      (hl k _).inter isClosed_closure.isOpen_compl, rfl, hx⟩
    rintro y ⟨hy, hy'⟩
    change y ∉ closure (S ∩ L k y)
    rw [show L k y = L k x from hy]
    exact hy'
  let P (i : ℕ × T) := (L i.1 ⁻¹' {i.2.val} ∩ i.2.val) ∩ ⋂ k ∈ Finset.range i.1, W k
  have hmin {x : X} (hx : x ∈ F) {i j : ℕ × T} (hi : x ∈ P i) (hj : x ∈ P j) :
      i.1 ≤ j.1 := by
    by_contra! hlt
    have hn : x ∉ closure (S ∩ L j.1 x) :=
      mem_iInter₂.mp hi.2 j.1 (Finset.mem_range.mpr hlt)
    rw [show L j.1 x = j.2.val from hj.1.1] at hn
    exact hn (subset_closure ⟨hs hx, hj.1.2⟩)
  refine expand h hf hu P (fun i ↦ ?_) (fun i ↦ ?_) (fun x hx ↦ ?_) (fun x hx i j hi hj ↦ ?_)
  · exact ((hl i.1 {i.2.val}).inter (ht _ i.2.property).1).inter
      (isOpen_biInter_finset fun k _ ↦ hw k)
  · obtain ⟨u, hu', hv⟩ := (ht _ i.2.property).2
    exact ⟨u, hu', inter_subset_left.trans (inter_subset_right.trans hv)⟩
  · let n := Nat.find (hc x)
    have hn : x ∈ L n x := Nat.find_spec (hc x)
    have hm' : L n x ∈ T := (hm n x).resolve_right (fun h' ↦ by rw [h'] at hn; exact hn)
    refine mem_iUnion.mpr ⟨(n, ⟨L n x, hm'⟩), ⟨rfl, hn⟩, mem_iInter₂.mpr ?_⟩
    intro k hk hy
    exact he x hx k ⟨⟨hs hx, hy⟩, Nat.find_min (hc x) (Finset.mem_range.mp hk)⟩
  · have hij := le_antisymm (hmin hx hi hj) (hmin hx hj hi)
    refine Prod.ext hij (Subtype.ext ?_)
    exact (show L i.1 x = i.2.val from hi.1.1).symm.trans
      ((congrArg (fun n ↦ L n x) hij).trans (show L j.1 x = j.2.val from hj.1.1))

private theorem step (h : IsCompletelyParacompact X) (hw : IsCollectionwiseNormal X)
    {S : Set X} (hs : IsClosed S)
    (hlow : ∀ x ∈ S, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ Selects (edge S V)) : Selects S := by
  intro U hu
  let T := {v : Set X | (IsOpen v ∧ ∃ u ∈ U 0, v ⊆ u) ∧ Selects (edge S v)}
  have ht : ⋃₀ T = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu', hx⟩ := mem_sUnion.mp ((hu 0).2.ge (mem_univ x))
    by_cases hx' : x ∈ S
    · obtain ⟨v, hv, hvx, hvu, hh⟩ := hlow x hx' u ((hu 0).1 _ hu') hx
      exact mem_sUnion.mpr ⟨v, ⟨⟨hv, u, hu', hvu⟩, hh⟩, hvx⟩
    · have he : S ∩ (u \ S) = ∅ :=
        eq_empty_iff_forall_notMem.mpr fun _ hy ↦ hy.2.2 hy.1
      refine mem_sUnion.mpr ⟨u \ S, ⟨⟨((hu 0).1 _ hu').sdiff hs, u, hu', sdiff_subset⟩,
        ?_⟩, hx, hx'⟩
      simpa [edge, he] using (selects_empty (X := X))
  obtain ⟨L, hl, hm, hc⟩ := selections h T (fun _ hv ↦ hv.1.1) ht
  let B (n : ℕ) := {x | x ∈ edge S (L n x)}
  have hb (n) : Selects (B n) := by
    apply selects_paste (hl n) (edge S)
    rintro _ ⟨x, rfl⟩
    rcases hm n x with hv | hv
    · exact hv.2
    · simpa [edge, hv] using (selects_empty (X := X))
  obtain ⟨V, hv, hg⟩ := selects_union hb (fun n ↦ U (n+1)) fun n ↦ hu (n+1)
  let O := ⋃ n, ⋃₀ V n
  have ho : IsOpen O := isOpen_iUnion fun n ↦ isOpen_sUnion fun _ hv' ↦ ((hv n).1 _ hv').1
  obtain ⟨W, hw', hcov⟩ := first_row (T := T) hw (hu 0).1 (fun v hv' ↦ hv'.1) hl hm hc
    (hs.sdiff ho) sdiff_subset (fun x hx n he ↦ hx.2 (hg (mem_iUnion.mpr ⟨n, he⟩)))
  let Z : ℕ → Set (Set X)
    | 0 => W
    | n + 1 => V n
  refine ⟨Z, ?_, fun x hx ↦ ?_⟩
  · rintro (_ | n)
    · exact hw'
    · exact hv n
  · by_cases hx' : x ∈ O
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hx'
      exact mem_iUnion.mpr ⟨n + 1, hn⟩
    exact mem_iUnion.mpr ⟨0, hcov ⟨hx, hx'⟩⟩

/-- A regular Hausdorff completely paracompact space with defined trind
has property C. No metrizability or cardinality assumption is needed. -/
theorem propertyC [T2Space X] [RegularSpace X] (h : IsCompletelyParacompact X)
    {α : Ordinal.{0}} (ht : TransfiniteSmallIndLe α X) : IsCSpace X := by
  have : ParacompactSpace X := para h
  obtain ⟨R, htop, hzero, hsucc⟩ := ht
  have aux (β : Ordinal.{0}) : ∀ S, IsClosed S → R β S → Selects S := by
    induction β using WellFoundedLT.induction with
    | ind β ih =>
      intro S hs hr
      rcases eq_or_lt_of_le (show 0 ≤ β from bot_le) with he | hb
      · subst β
        rw [hzero _ hr]
        exact selects_empty
      refine step h WeakCClosedFamilies.cwn hs (fun x hx U hu hxu ↦ ?_)
      obtain ⟨V, hv, hxv, hvu, γ, hγ, hR⟩ := hsucc β S hb hr x hx U hu hxu
      exact ⟨V, hv, hxv, hvu, ih γ hγ _ ((hs.inter isClosed_closure).sdiff hv) hR⟩
  intro U hu
  obtain ⟨V, hv, hh⟩ := aux _ _ isClosed_univ htop U hu
  exact ⟨V, hv, univ_subset_iff.mp hh⟩

/-- TBE-OP-4236. In particular the space is weakly infinite-dimensional. -/
theorem op4236 : FedorchukCompletelyParacompactTransfiniteIndIsWid := by
  rintro X t h₂ hr hc ⟨α, hα⟩
  have : ParacompactSpace X := para hc
  exact CoverTests.weak_of_binary_screens fun _ hu ↦
    CoverTests.screens_of_propertyC (propertyC hc hα) hu

end TopologyByExample.OpenProblems.Resolved.StarInd
