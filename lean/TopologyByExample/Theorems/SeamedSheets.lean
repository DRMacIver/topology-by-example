/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Compactness
public import Mathlib.Analysis.Convex.Extreme
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Separation.Connected

/-!
# Sheets glued along a set, with the set removed from the neighbourhoods of other points

Let `A` be a subset of a space `X` and `Λ` a type of labels. The space `SeamedSheets A Λ` has one
point over each point of `A`, and one point for each label over each point outside `A`. A
neighbourhood of a point over `a ∈ A` contains everything over a neighbourhood of `a`; a
neighbourhood of the point with label `l` over `x ∉ A` contains the points with label `l` over the
points *outside `A`* of a neighbourhood of `x`.

If `A` is closed and `Λ` is finite, this is the space obtained from `Λ` copies of `X` by gluing
them along `A`. The interesting case is that of a point `p` in the closure of `A` but not in `A`:
then the points over `p` cannot be separated from the closed set of points over `A`, and if there
are two labels, two points over `p` do not have disjoint closed neighbourhoods. Compactness-like
properties defined by sequences survive when `A` itself has them.

## Main definitions

* `TopologyByExample.SeamedSheets`: the space.
* `TopologyByExample.SeamedSheets.nbd`: the basic neighbourhoods.
* `TopologyByExample.SeamedSheets.ofBase`: the point over `x` in the sheet `l`.

## Main statements

* `TopologyByExample.SeamedSheets.not_regularSpace`, `not_t25Space`, `functionallyHausdorffSpace`,
  `semiregularSpace`, `not_semiregularSpace`.
* `TopologyByExample.SeamedSheets.seqCompactSpace`, `pseudocompactSpace`, `sigmaCompactSpace`.
* `TopologyByExample.SeamedSheets.locallyPathConnectedSpace` and
  `TopologyByExample.SeamedSheets.pathConnectedSpace`: the case in which `X` is a convex set and `A`
  consists of extreme points of `X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u v

variable {X : Type u} {A : Set X} {Λ : Type v}

/-- The points of the sheets labelled by `Λ` over `X`, glued along `A`: a point `base` of `X`, with
a label if it lies outside `A`. -/
@[ext]
structure SeamedSheets (A : Set X) (Λ : Type v) where
  /-- The point of `X` underneath. -/
  base : X
  /-- The label of the sheet, or `none` on the seam. -/
  label : Option Λ
  /-- Exactly the points over `A` have no label. -/
  label_eq_none_iff : label = none ↔ base ∈ A

namespace SeamedSheets

/-- The basic neighbourhood of `q` given by a set `V` in the base: everything over `V` if `q` lies
on the seam, and the points over `V` with the label of `q` otherwise. -/
def nbd (q : SeamedSheets A Λ) (V : Set X) : Set (SeamedSheets A Λ) :=
  {r | r.base ∈ V ∧ (q.label = none ∨ r.label = q.label)}

theorem mem_nbd {q r : SeamedSheets A Λ} {V : Set X} :
    r ∈ q.nbd V ↔ r.base ∈ V ∧ (q.label = none ∨ r.label = q.label) :=
  Iff.rfl

theorem nbd_mono (q : SeamedSheets A Λ) {V W : Set X} (h : V ⊆ W) : q.nbd V ⊆ q.nbd W :=
  fun _ hr ↦ ⟨h hr.1, hr.2⟩

theorem nbd_subset_nbd {q r : SeamedSheets A Λ} {V : Set X} (hr : r ∈ q.nbd V) :
    r.nbd V ⊆ q.nbd V := by
  rintro s ⟨hs, hs'⟩
  refine ⟨hs, ?_⟩
  rcases hr.2 with h | h
  · exact Or.inl h
  · rcases hs' with h' | h'
    · exact Or.inl (h ▸ h')
    · exact Or.inr (h'.trans h)

open Classical in
/-- The point over `x` in the sheet `l`, which lies on the seam if `x ∈ A`. -/
def ofBase (A : Set X) (l : Λ) (x : X) : SeamedSheets A Λ where
  base := x
  label := if x ∈ A then none else some l
  label_eq_none_iff := by by_cases h : x ∈ A <;> simp [h]

@[simp]
theorem base_ofBase (l : Λ) (x : X) : (ofBase A l x).base = x := rfl

theorem label_ofBase_of_mem (l : Λ) {x : X} (h : x ∈ A) : (ofBase A l x).label = none :=
  (label_eq_none_iff _).2 h

theorem label_ofBase_of_notMem (l : Λ) {x : X} (h : x ∉ A) : (ofBase A l x).label = some l := by
  simp [ofBase, h]

theorem eq_ofBase_of_label {q : SeamedSheets A Λ} {l : Λ} (h : q.label = some l) :
    q = ofBase A l q.base := by
  have hq : q.base ∉ A := fun h' ↦ by simp [(label_eq_none_iff q).2 h'] at h
  exact SeamedSheets.ext rfl (h.trans (label_ofBase_of_notMem l hq).symm)

theorem eq_ofBase_of_label_none {q : SeamedSheets A Λ} (h : q.label = none) (l : Λ) :
    q = ofBase A l q.base :=
  SeamedSheets.ext rfl (h.trans (label_ofBase_of_mem l ((label_eq_none_iff q).1 h)).symm)

theorem surjective_base [Nonempty Λ] : Function.Surjective (base : SeamedSheets A Λ → X) :=
  fun x ↦ ⟨ofBase A (Classical.arbitrary Λ) x, rfl⟩

theorem injective_base [Subsingleton Λ] : Function.Injective (base : SeamedSheets A Λ → X) := by
  intro q r h
  refine SeamedSheets.ext h ?_
  rcases hq : q.label with _ | l
  · rw [(label_eq_none_iff r).2 (h ▸ (label_eq_none_iff q).1 hq)]
  · rcases hr : r.label with _ | m
    · rw [(label_eq_none_iff q).2 (h ▸ (label_eq_none_iff r).1 hr)] at hq
      simp at hq
    · rw [Subsingleton.elim l m]

section Topology

variable [TopologicalSpace X]

instance instTopologicalSpace : TopologicalSpace (SeamedSheets A Λ) where
  IsOpen U := ∀ q ∈ U, ∃ V : Set X, IsOpen V ∧ q.base ∈ V ∧ q.nbd V ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, subset_univ _⟩
  isOpen_inter := by
    rintro U V hU hV q ⟨hqU, hqV⟩
    obtain ⟨S, hS, hqS, hSU⟩ := hU q hqU
    obtain ⟨T, hT, hqT, hTV⟩ := hV q hqV
    exact ⟨S ∩ T, hS.inter hT, ⟨hqS, hqT⟩, subset_inter
      ((nbd_mono q inter_subset_left).trans hSU) ((nbd_mono q inter_subset_right).trans hTV)⟩
  isOpen_sUnion := by
    rintro 𝒰 h𝒰 q ⟨U, hU, hq⟩
    obtain ⟨V, hV, hqV, hVU⟩ := h𝒰 U hU q hq
    exact ⟨V, hV, hqV, hVU.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set (SeamedSheets A Λ)} :
    IsOpen U ↔ ∀ q ∈ U, ∃ V : Set X, IsOpen V ∧ q.base ∈ V ∧ q.nbd V ⊆ U :=
  Iff.rfl

theorem isOpen_nbd (q : SeamedSheets A Λ) {V : Set X} (hV : IsOpen V) : IsOpen (q.nbd V) :=
  isOpen_iff.2 fun _ hr ↦ ⟨V, hV, hr.1, nbd_subset_nbd hr⟩

omit [TopologicalSpace X] in
theorem mem_nbd_self (q : SeamedSheets A Λ) {V : Set X} (h : q.base ∈ V) : q ∈ q.nbd V :=
  ⟨h, Or.inr rfl⟩

/-- The sets `q.nbd V`, for `V` an open set around the base point of `q`, are a neighbourhood
base at `q`. -/
theorem hasBasis_nhds (q : SeamedSheets A Λ) :
    (𝓝 q).HasBasis (fun V : Set X ↦ IsOpen V ∧ q.base ∈ V) q.nbd := by
  refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨V, hV, hs⟩ ↦
    mem_of_superset ((isOpen_nbd q hV.1).mem_nhds (mem_nbd_self q hV.2)) hs⟩⟩
  obtain ⟨U, hUs, hU, hq⟩ := mem_nhds_iff.1 hs
  obtain ⟨V, hV, hqV, hVU⟩ := isOpen_iff.1 hU q hq
  exact ⟨V, ⟨hV, hqV⟩, hVU.trans hUs⟩

theorem nbd_mem_nhds {q : SeamedSheets A Λ} {V : Set X} (hV : V ∈ 𝓝 q.base) : q.nbd V ∈ 𝓝 q := by
  obtain ⟨W, hWV, hW, hq⟩ := mem_nhds_iff.1 hV
  exact mem_of_superset ((hasBasis_nhds q).mem_of_mem ⟨hW, hq⟩) (nbd_mono q hWV)

/-- The projection to the base is continuous. -/
theorem continuous_base : Continuous (base : SeamedSheets A Λ → X) :=
  continuous_iff_continuousAt.2 fun _ _ hV ↦
    mem_map.2 (mem_of_superset (nbd_mem_nhds hV) fun _ hr ↦ And.left hr)

/-- A map to the sheets is continuous at `y` if its composition with the projection is, and its
label is locally constant at `y` or `y` is sent to the seam. -/
theorem tendsto_nhds {Y : Type*} {l : Filter Y} {f : Y → SeamedSheets A Λ} {q : SeamedSheets A Λ}
    (h : Tendsto (fun y ↦ (f y).base) l (𝓝 q.base))
    (hl : q.label = none ∨ ∀ᶠ y in l, (f y).label = q.label) : Tendsto f l (𝓝 q) := by
  refine (hasBasis_nhds q).tendsto_right_iff.2 fun V hV ↦ ?_
  have h1 := h (hV.1.mem_nhds hV.2)
  rcases hl with hl | hl
  · filter_upwards [h1] with y hy using ⟨hy, Or.inl hl⟩
  · filter_upwards [h1, hl] with y hy hy' using ⟨hy, Or.inr hy'⟩

/-- The points with a given label form an open set. -/
theorem isOpen_sheet (l : Λ) : IsOpen {q : SeamedSheets A Λ | q.label = some l} :=
  isOpen_iff.2 fun q hq ↦ ⟨univ, isOpen_univ, mem_univ _, fun r hr ↦ by
    rcases hr.2 with h | h
    · exact absurd (h.symm.trans hq) (by simp)
    · exact h.trans hq⟩

/-- The seam is closed. -/
theorem isClosed_seam : IsClosed {q : SeamedSheets A Λ | q.label = none} := by
  have h : {q : SeamedSheets A Λ | q.label = none}ᶜ
      = ⋃ l : Λ, {q : SeamedSheets A Λ | q.label = some l} := by
    ext q
    rcases hq : q.label with _ | l <;> simp [hq]
  exact ⟨h ▸ isOpen_iUnion fun l ↦ isOpen_sheet l⟩

/-- A curve in one sheet is continuous if the curve underneath is, and it meets `A` in a closed
set of parameters. -/
theorem continuous_ofBase_comp {Y : Type*} [TopologicalSpace Y] {g : Y → X} (hg : Continuous g)
    (h : IsClosed (g ⁻¹' A)) (l : Λ) : Continuous fun y ↦ ofBase A l (g y) := by
  refine continuous_iff_continuousAt.2 fun y ↦ tendsto_nhds hg.continuousAt ?_
  by_cases hy : g y ∈ A
  · exact Or.inl (label_ofBase_of_mem l hy)
  · right
    filter_upwards [h.isOpen_compl.mem_nhds hy] with z hz
    rw [label_ofBase_of_notMem l (A := A) (x := g z) hz, label_ofBase_of_notMem l hy]

/-- A point on the seam lies in the closure of every sheet, over any neighbourhood, if `A` has
empty interior. -/
theorem mem_closure_nbd (hA : Dense Aᶜ) {q r : SeamedSheets A Λ} {V : Set X} (hV : IsOpen V)
    (hr : r.base ∈ V) (hrA : r.label = none) (hq : q.label ≠ none) : r ∈ closure (q.nbd V) := by
  obtain ⟨l, hl⟩ := Option.ne_none_iff_exists'.1 hq
  refine (mem_closure_iff_nhds_basis (hasBasis_nhds r)).2 fun W hW ↦ ?_
  obtain ⟨x, hx, hxA⟩ := hA.exists_mem_open (hV.inter hW.1) ⟨r.base, hr, hW.2⟩
  exact ⟨ofBase A l x, ⟨hxA.1, Or.inr ((label_ofBase_of_notMem l hx).trans hl.symm)⟩,
    hxA.2, Or.inl hrA⟩

/-! ### Separation -/

instance [T2Space X] : T2Space (SeamedSheets A Λ) := by
  refine ⟨fun q r hqr ↦ ?_⟩
  by_cases h : q.base = r.base
  · have hl : q.label ≠ r.label := fun h' ↦ hqr (SeamedSheets.ext h h')
    rcases hq : q.label with _ | l
    · exact absurd (hq.trans ((label_eq_none_iff r).2 (h ▸ (label_eq_none_iff q).1 hq)).symm) hl
    · rcases hr : r.label with _ | m
      · exact absurd (((label_eq_none_iff q).2 (h ▸ (label_eq_none_iff r).1 hr)).trans hr.symm) hl
      · refine ⟨_, _, isOpen_sheet l, isOpen_sheet m, hq, hr, disjoint_left.2 fun s hs hs' ↦ hl ?_⟩
        rw [hq, hr]
        exact (Eq.symm hs).trans hs'
  · obtain ⟨U, V, hU, hV, hqU, hrV, hUV⟩ := t2_separation h
    exact ⟨_, _, hU.preimage continuous_base, hV.preimage continuous_base, hqU, hrV,
      hUV.preimage _⟩

/-- With at most one sheet, continuous functions separate points as they do in the base. -/
theorem functionallyHausdorffSpace [Subsingleton Λ] [FunctionallyHausdorffSpace X] :
    FunctionallyHausdorffSpace (SeamedSheets A Λ) := by
  refine ⟨fun q r hqr ↦ ?_⟩
  obtain ⟨f, hq, hr⟩ := FunctionallyHausdorffSpace.exists_continuousMap q.base r.base
    (injective_base.ne hqr)
  exact ⟨f.comp ⟨base, continuous_base⟩, hq, hr⟩

/-- A nonconstant continuous real function on the base lifts to the sheets. -/
theorem not_stronglyConnectedSpace [Nonempty Λ] {f : X → ℝ} (hf : Continuous f) {x y : X}
    (hxy : f x ≠ f y) : ¬ StronglyConnectedSpace (SeamedSheets A Λ) := by
  obtain ⟨l⟩ := ‹Nonempty Λ›
  exact fun h ↦ hxy (h.apply_eq_apply ⟨_, hf.comp continuous_base⟩ (ofBase A l x) (ofBase A l y))

/-- If a point outside `A` lies in the closure of `A`, and `A` has empty interior, then the
sheets are not regular. -/
theorem not_regularSpace [Nonempty Λ] (hA : Dense Aᶜ) {p : X} (hp : p ∈ closure A) (hpA : p ∉ A) :
    ¬ RegularSpace (SeamedSheets A Λ) := by
  intro _
  obtain ⟨l⟩ := ‹Nonempty Λ›
  have hl := label_ofBase_of_notMem l hpA
  have hnot : ofBase A l p ∉ {q : SeamedSheets A Λ | q.label = none} := fun h ↦
    absurd (hl.symm.trans h) (by simp)
  obtain ⟨s, hs, hsc, hss⟩ := exists_mem_nhds_isClosed_subset
    (isClosed_seam.isOpen_compl.mem_nhds hnot)
  obtain ⟨V, hV, hVs⟩ := (hasBasis_nhds _).mem_iff.1 hs
  obtain ⟨a, haV, haA⟩ := mem_closure_iff.1 hp V hV.1 hV.2
  have hmem : ofBase A l a ∈ closure ((ofBase A l p).nbd V) :=
    mem_closure_nbd hA hV.1 haV (label_ofBase_of_mem l haA) (by simp [hl])
  exact hss (closure_minimal hVs hsc hmem) (label_ofBase_of_mem l haA)

/-- If a point outside `A` lies in the closure of `A`, and `A` has empty interior, then two points
over it in different sheets do not have disjoint closed neighbourhoods. -/
theorem not_t25Space [Nontrivial Λ] (hA : Dense Aᶜ) {p : X} (hp : p ∈ closure A) (hpA : p ∉ A) :
    ¬ T25Space (SeamedSheets A Λ) := by
  intro _
  obtain ⟨l, m, hlm⟩ := exists_pair_ne Λ
  have hl := label_ofBase_of_notMem l hpA
  have hm := label_ofBase_of_notMem m hpA
  have hne : ofBase A l p ≠ ofBase A m p := fun h ↦
    hlm (Option.some_injective _ (hl.symm.trans ((congrArg label h).trans hm)))
  obtain ⟨s, hs, t, ht, hst⟩ : ∃ s ∈ 𝓝 (ofBase A l p), ∃ t ∈ 𝓝 (ofBase A m p),
      Disjoint (closure s) (closure t) := by
    simpa using exists_nhds_disjoint_closure hne
  obtain ⟨V, hV, hVs⟩ := (hasBasis_nhds _).mem_iff.1 hs
  obtain ⟨W, hW, hWt⟩ := (hasBasis_nhds _).mem_iff.1 ht
  obtain ⟨a, haV, haA⟩ := mem_closure_iff.1 hp _ (hV.1.inter hW.1) ⟨hV.2, hW.2⟩
  exact disjoint_left.1 hst
    (closure_mono hVs (mem_closure_nbd hA hV.1 (r := ofBase A l a) haV.1
      (label_ofBase_of_mem l haA) (by simp [hl])))
    (closure_mono hWt (mem_closure_nbd hA hW.1 (r := ofBase A l a) haV.2
      (label_ofBase_of_mem l haA) (by simp [hm])))

/-- If the base is regular and `A` has empty interior, then with at least two sheets the space is
semiregular. -/
theorem semiregularSpace [Nontrivial Λ] [RegularSpace X] (hA : Dense Aᶜ) :
    SemiregularSpace (SeamedSheets A Λ) := by
  -- The interior of the closure of a basic neighbourhood stays over the closure of its base set,
  -- and off the seam if the neighbourhood does.
  have key : ∀ (q : SeamedSheets A Λ) (V W : Set X), closure V ⊆ W →
      interior (closure (q.nbd V)) ⊆ q.nbd W := by
    intro q V W hVW r hr
    have hsub : q.nbd V ⊆ base ⁻¹' closure V := fun s hs ↦ subset_closure (And.left hs)
    have hb : r.base ∈ closure V := closure_minimal hsub
      (isClosed_closure.preimage continuous_base) (interior_subset hr)
    refine ⟨hVW hb, or_iff_not_imp_left.2 fun hq ↦ ?_⟩
    obtain ⟨l, hl⟩ := Option.ne_none_iff_exists'.1 hq
    -- A neighbourhood of `r` has no points in the other sheets.
    have hother : ∀ s ∈ interior (closure (q.nbd V)), ∀ m, s.label = some m → m = l := by
      intro s hs m hm
      obtain ⟨t, ht, ht'⟩ := mem_closure_iff.1 (interior_subset hs) _ (isOpen_sheet m) hm
      rcases ht'.2 with h | h
      · exact absurd h hq
      · exact Option.some_injective _ ((Eq.symm ht).trans (h.trans hl))
    rcases hr' : r.label with _ | m
    · obtain ⟨m, hm⟩ := exists_ne l
      obtain ⟨W', hW', hsub⟩ := (hasBasis_nhds r).mem_iff.1 (isOpen_interior.mem_nhds hr)
      obtain ⟨x, hx, hxA⟩ := hA.exists_mem_open hW'.1 ⟨_, hW'.2⟩
      exact absurd (hother (ofBase A m x) (hsub ⟨hxA, Or.inl hr'⟩) m
        (label_ofBase_of_notMem m hx)) hm
    · rw [hl, hother r hr m hr']
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) ?_⟩
  intro q U hq hU
  obtain ⟨W, hW, hWU⟩ := (hasBasis_nhds q).mem_iff.1 (hU.mem_nhds hq)
  obtain ⟨T, hT, hTc, hTW⟩ := exists_mem_nhds_isClosed_subset (hW.1.mem_nhds hW.2)
  refine ⟨interior (closure (q.nbd T)), ?_, ?_, ?_⟩
  · exact (interior_mono (closure_minimal interior_subset isClosed_closure)).antisymm
      (interior_maximal subset_closure isOpen_interior)
  · exact mem_interior_iff_mem_nhds.2 (mem_of_superset (nbd_mem_nhds hT) subset_closure)
  · exact (key q T W (hTc.closure_eq.subset.trans hTW)).trans hWU

/-- With one sheet, the space is not semiregular if a point outside `A` lies in the closure of `A`
and `A` has empty interior. -/
theorem not_semiregularSpace [Unique Λ] (hA : Dense Aᶜ) {p : X} (hp : p ∈ closure A)
    (hpA : p ∉ A) : ¬ SemiregularSpace (SeamedSheets A Λ) := by
  intro h
  have hl := label_ofBase_of_notMem (Λ := Λ) default hpA
  obtain ⟨s, hs, hps, hss⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show ofBase A default p ∈ {q : SeamedSheets A Λ | q.label = some default} from hl)
    (isOpen_sheet default)
  have hs' : interior (closure s) = s := hs
  obtain ⟨V, hV, hVs⟩ := (hasBasis_nhds _).mem_iff.1 ((hs' ▸ isOpen_interior).mem_nhds hps)
  obtain ⟨a, haV, haA⟩ := mem_closure_iff.1 hp V hV.1 hV.2
  have hn := label_ofBase_of_mem (Λ := Λ) default haA
  have hsub : base ⁻¹' V ⊆ closure s := by
    intro r hr
    rcases hr' : r.label with _ | m
    · exact closure_mono hVs (mem_closure_nbd hA hV.1 hr hr' (by simp [hl]))
    · exact subset_closure (hVs ⟨hr, Or.inr (by rw [hr', hl, Unique.eq_default m])⟩)
  have ha : ofBase A default a ∈ s :=
    hs' ▸ interior_maximal hsub (hV.1.preimage continuous_base) haV
  exact absurd (hn.symm.trans (hss ha)) (by simp)

/-! ### Compactness -/

/-- If the base and `A` are sequentially compact, so are finitely many sheets. -/
theorem seqCompactSpace [Finite Λ] [SeqCompactSpace X] (hA : IsSeqCompact A) :
    SeqCompactSpace (SeamedSheets A Λ) := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨o, ho⟩ : ∃ o : Option Λ, ∃ᶠ n in atTop, (u n).label = o := by
    by_contra! h
    have := (eventually_all.2 h).exists
    exact this.elim fun n hn ↦ hn _ rfl
  obtain ⟨φ, hφ, hφo⟩ := extraction_of_frequently_atTop ho
  rcases o with _ | l
  · obtain ⟨a, ha, ψ, hψ, hψa⟩ := hA (x := fun n ↦ (u (φ n)).base)
      fun n ↦ (label_eq_none_iff _).1 (hφo n)
    exact ⟨⟨a, none, by simpa using ha⟩, mem_univ _, φ ∘ ψ, hφ.comp hψ,
      tendsto_nhds hψa (Or.inl rfl)⟩
  · obtain ⟨x, -, ψ, hψ, hψx⟩ := isSeqCompact_univ (X := X) (x := fun n ↦ (u (φ n)).base)
      fun _ ↦ mem_univ _
    refine ⟨ofBase A l x, mem_univ _, φ ∘ ψ, hφ.comp hψ, tendsto_nhds hψx ?_⟩
    by_cases hx : x ∈ A
    · exact Or.inl (label_ofBase_of_mem l hx)
    · exact Or.inr (.of_forall fun n ↦
        (hφo (ψ n)).trans (label_ofBase_of_notMem l hx).symm)

/-- Finitely many sheets over a compact space are pseudocompact, if `A` has empty interior. -/
theorem pseudocompactSpace [Finite Λ] [Nonempty Λ] [CompactSpace X] (hA : Dense Aᶜ) :
    PseudocompactSpace (SeamedSheets A Λ) := by
  have key : ∀ f : C(SeamedSheets A Λ, ℝ), ∃ C, ∀ q, |f q| ≤ C := by
    intro f
    -- Every point of the base has a neighbourhood over which `f` is bounded.
    have hloc : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
        ∃ C, ∀ q : SeamedSheets A Λ, q.base ∈ V → |f q| ≤ C := by
      intro x
      have h1 : ∀ l : Λ, ∃ V : Set X, (IsOpen V ∧ x ∈ V) ∧
          (ofBase A l x).nbd V ⊆ {q | |f q| < |f (ofBase A l x)| + 1} := fun l ↦
        (hasBasis_nhds (ofBase A l x)).mem_iff.1
          ((isOpen_lt (by fun_prop) continuous_const).mem_nhds (lt_add_one _))
      choose V hV hVf using h1
      obtain ⟨C, hC⟩ := (finite_range fun l ↦ |f (ofBase A l x)| + 1).bddAbove
      have hopen : IsOpen (⋂ l, V l) := isOpen_iInter_of_finite fun l ↦ (hV l).1
      refine ⟨⋂ l, V l, hopen, mem_iInter.2 fun l ↦ (hV l).2, C, fun q hq ↦ ?_⟩
      have hcl : ∀ l, closure ((ofBase A l x).nbd (⋂ l, V l)) ⊆ {q | |f q| ≤ C} := fun l ↦
        closure_minimal (fun r hr ↦ ((hVf l (nbd_mono _ (iInter_subset _ l) hr)).le.trans
          (hC (mem_range_self l)) : |f r| ≤ C)) (isClosed_le (by fun_prop) continuous_const)
      by_cases hx : x ∈ A
      · obtain ⟨l⟩ := ‹Nonempty Λ›
        exact hcl l (subset_closure ⟨hq, Or.inl (label_ofBase_of_mem l hx)⟩)
      · rcases hq' : q.label with _ | l
        · obtain ⟨l⟩ := ‹Nonempty Λ›
          exact hcl l (mem_closure_nbd hA hopen hq hq' (by simp [label_ofBase_of_notMem l hx]))
        · exact hcl l (subset_closure ⟨hq, Or.inr (hq'.trans (label_ofBase_of_notMem l hx).symm)⟩)
    choose V hV hxV C hC using hloc
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover V hV fun x _ ↦ mem_iUnion.2 ⟨x, hxV x⟩
    obtain ⟨M, hM⟩ := (t.finite_toSet.image C).bddAbove
    refine ⟨M, fun q ↦ ?_⟩
    obtain ⟨x, hx, hq⟩ := mem_iUnion₂.1 (ht (mem_univ q.base))
    exact (hC x q hq).trans (hM (mem_image_of_mem C hx))
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨C, hC⟩ := key f
  exact ⟨⟨C, by rintro _ ⟨q, rfl⟩; exact (abs_le.1 (hC q)).2⟩,
    ⟨-C, by rintro _ ⟨q, rfl⟩; exact (abs_le.1 (hC q)).1⟩⟩

/-- Continuous real functions on the base lift to the sheets. -/
theorem not_pseudocompactSpace [Nonempty Λ] (h : ¬ PseudocompactSpace X) :
    ¬ PseudocompactSpace (SeamedSheets A Λ) := by
  refine fun hS ↦ h ⟨fun f ↦ ?_⟩
  have := hS.bddAbove_and_bddBelow_range (f.comp ⟨base, continuous_base⟩)
  have hr : range (f.comp ⟨base, continuous_base⟩ : C(SeamedSheets A Λ, ℝ)) = range f :=
    surjective_base.range_comp f
  rwa [hr] at this

/-- Countably many sheets are σ-compact if `A` and its complement are. -/
theorem sigmaCompactSpace [Countable Λ] [Nonempty Λ] (hA : IsSigmaCompact A)
    (hA' : IsSigmaCompact Aᶜ) : SigmaCompactSpace (SeamedSheets A Λ) := by
  obtain ⟨l₀⟩ := ‹Nonempty Λ›
  have h1 : ContinuousOn (ofBase A l₀) A := fun x hx ↦
    tendsto_nhds continuousWithinAt_id (Or.inl (label_ofBase_of_mem l₀ hx))
  have h2 : ∀ l : Λ, ContinuousOn (ofBase A l) Aᶜ := fun l x hx ↦
    tendsto_nhds continuousWithinAt_id (Or.inr (by
      filter_upwards [self_mem_nhdsWithin] with y hy
      rw [label_ofBase_of_notMem l hx, label_ofBase_of_notMem l hy]))
  refine isSigmaCompact_univ_iff.1 ?_
  have h3 : (univ : Set (SeamedSheets A Λ))
      = ⋃ o : Option Λ, o.elim (ofBase A l₀ '' A) fun l ↦ ofBase A l '' Aᶜ := by
    refine (eq_univ_of_forall fun q ↦ mem_iUnion.2 ⟨q.label, ?_⟩).symm
    rcases hq : q.label with _ | l
    · exact ⟨q.base, (label_eq_none_iff q).1 hq, (eq_ofBase_of_label_none hq l₀).symm⟩
    · exact ⟨q.base, mt (label_eq_none_iff q).2 (by simp [hq]), (eq_ofBase_of_label hq).symm⟩
  rw [h3]
  refine isSigmaCompact_iUnion _ fun o ↦ ?_
  rcases o with _ | l
  · exact hA.image_of_continuousOn h1
  · exact hA'.image_of_continuousOn (h2 l)

/-- Countably many sheets over a second countable space are second countable. -/
theorem secondCountableTopology [Countable Λ] [SecondCountableTopology X] :
    SecondCountableTopology (SeamedSheets A Λ) := by
  let B : Set (Set (SeamedSheets A Λ)) :=
    (fun V ↦ base ⁻¹' V) '' countableBasis X ∪
      ⋃ l : Λ, (fun V ↦ {q | q.base ∈ V ∧ q.label = some l}) '' countableBasis X
  have hB : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ (⟨V, hV, rfl⟩ | h)
      · exact ((isBasis_countableBasis X).isOpen hV).preimage continuous_base
      · obtain ⟨l, V, hV, rfl⟩ := mem_iUnion.1 h
        exact (((isBasis_countableBasis X).isOpen hV).preimage continuous_base).inter
          (isOpen_sheet l)
    · intro q U hq hU
      obtain ⟨W, hW, hWU⟩ := (hasBasis_nhds q).mem_iff.1 (hU.mem_nhds hq)
      obtain ⟨V, hV, hqV, hVW⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open hW.2 hW.1
      rcases hq' : q.label with _ | l
      · exact ⟨_, Or.inl ⟨V, hV, rfl⟩, hqV, fun r hr ↦ hWU ⟨hVW hr, Or.inl hq'⟩⟩
      · exact ⟨_, Or.inr (mem_iUnion.2 ⟨l, V, hV, rfl⟩), ⟨hqV, hq'⟩,
          fun r hr ↦ hWU ⟨hVW hr.1, Or.inr (hr.2.trans hq'.symm)⟩⟩
  exact hB.secondCountableTopology (((countable_countableBasis X).image _).union
    (countable_iUnion fun l ↦ (countable_countableBasis X).image _))

/-! ### Density and category -/

/-- Countably many sheets are separable if the base has a countable dense set outside `A`. -/
theorem separableSpace [Countable Λ] [Nonempty Λ] {D : Set X} (hD : D.Countable) (hDd : Dense D)
    (hDA : D ⊆ Aᶜ) : SeparableSpace (SeamedSheets A Λ) := by
  refine ⟨⋃ l : Λ, ofBase A l '' D, countable_iUnion fun l ↦ hD.image _, fun q ↦ ?_⟩
  refine (mem_closure_iff_nhds_basis (hasBasis_nhds q)).2 fun V hV ↦ ?_
  obtain ⟨x, hx, hxV⟩ := hDd.exists_mem_open hV.1 ⟨_, hV.2⟩
  obtain ⟨l, hl⟩ : ∃ l, q.label = none ∨ some l = q.label := by
    rcases hq : q.label with _ | l
    · exact ⟨Classical.arbitrary Λ, Or.inl rfl⟩
    · exact ⟨l, Or.inr rfl⟩
  exact ⟨ofBase A l x, mem_iUnion.2 ⟨l, mem_image_of_mem _ hx⟩, hxV,
    hl.imp_right (label_ofBase_of_notMem l (hDA hx)).trans⟩

/-- If the base is separable, `insert p A` is closed and its complement is dense, then the base has
a countable dense set outside `A`. -/
theorem exists_countable_dense_subset_compl [SeparableSpace X] {p : X} (hc : IsClosed (insert p A))
    (hd : Dense (insert p A)ᶜ) : ∃ D : Set X, D.Countable ∧ Dense D ∧ D ⊆ Aᶜ := by
  obtain ⟨D, hD, hDd⟩ := exists_countable_dense X
  exact ⟨D ∩ (insert p A)ᶜ, hD.mono inter_subset_left, hDd.inter_of_isOpen_right hd hc.isOpen_compl,
    fun x hx hxA ↦ hx.2 (mem_insert_of_mem p hxA)⟩

omit [TopologicalSpace X] in
/-- Countably many sheets over a set with the cardinality of the continuum have the cardinality of
the continuum. -/
theorem mk_eq_continuum {X : Type u} {A : Set X} {Λ : Type} [Countable Λ] [Nonempty Λ]
    (hX : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk (SeamedSheets A Λ) = Cardinal.continuum := by
  refine le_antisymm ?_ (hX ▸ Cardinal.mk_le_of_surjective surjective_base)
  have hinj : Function.Injective fun q : SeamedSheets A Λ ↦ (q.base, q.label) := fun q r h ↦
    SeamedSheets.ext (congrArg Prod.fst h) (congrArg Prod.snd h)
  refine (Cardinal.mk_le_of_injective hinj).trans ?_
  rw [Cardinal.mk_prod, hX]
  refine Cardinal.mul_le_of_le (by simp [Cardinal.aleph0_le_continuum]) (by simp) ?_
  exact (Cardinal.lift_le_aleph0.2 Cardinal.mk_le_aleph0).trans Cardinal.aleph0_le_continuum

/-- The sheets are of second category if the base is a Baire space with a nonempty open set
outside `A`. -/
theorem not_isMeagre_univ [Nonempty Λ] [BaireSpace X] {U : Set X} (hU : IsOpen U)
    (hne : U.Nonempty) (hUA : Disjoint U A) :
    ¬ IsMeagre (univ : Set (SeamedSheets A Λ)) := by
  obtain ⟨l⟩ := ‹Nonempty Λ›
  have hlab : ∀ x : U, (ofBase A l (x : X)).label = some l := fun x ↦
    label_ofBase_of_notMem l (disjoint_left.1 hUA x.property)
  have hc : Continuous fun x : U ↦ ofBase A l (x : X) :=
    continuous_iff_continuousAt.2 fun x ↦ tendsto_nhds continuous_subtypeVal.continuousAt
      (Or.inr (.of_forall fun y ↦ (hlab y).trans (hlab x).symm))
  have ho : IsOpenMap fun x : U ↦ ofBase A l (x : X) := by
    intro s hs
    have : (fun x : U ↦ ofBase A l (x : X)) '' s
        = base ⁻¹' (Subtype.val '' s) ∩ {q | q.label = some l} := by
      ext q
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact ⟨⟨x, hx, rfl⟩, hlab x⟩
      · rintro ⟨⟨x, hx, hxq⟩, hq⟩
        exact ⟨x, hx, (eq_ofBase_of_label hq ▸ hxq ▸ rfl)⟩
    rw [this]
    exact ((hU.isOpenMap_subtypeVal s hs).preimage continuous_base).inter (isOpen_sheet l)
  intro h
  have := h.preimage_of_isOpenMap hc ho
  rw [preimage_univ] at this
  have : Nonempty U := hne.to_subtype
  have : BaireSpace U := hU.baireSpace
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty ‹IsMeagre _›

/-- If a square can be embedded in the base without meeting `A`, no countable set of points of the
sheets has a totally disconnected complement. -/
theorem not_hasCountableDispersionSet [Nonempty Λ] {g : unitInterval × unitInterval → X}
    (hg : Continuous g) (hinj : Function.Injective g) (hgA : ∀ z, g z ∉ A) :
    ¬ HasCountableDispersionSet (SeamedSheets A Λ) := by
  intro h
  obtain ⟨D, hD, hDt⟩ := h.exists_set
  obtain ⟨l⟩ := ‹Nonempty Λ›
  let f : unitInterval × unitInterval → SeamedSheets A Λ := fun z ↦ ofBase A l (g z)
  have hf : Continuous f := continuous_ofBase_comp hg
    (by rw [eq_empty_of_forall_notMem (s := g ⁻¹' A) hgA]; exact isClosed_empty) l
  have hfi : Function.Injective f := fun z w h ↦ hinj (congrArg base h)
  have hhit : ∀ s : unitInterval, ∃ t, f (s, t) ∈ D := by
    by_contra! hs
    obtain ⟨s, hs⟩ := hs
    have hpre : IsPreconnected (range fun t ↦ f (s, t)) :=
      isPreconnected_range (hf.comp (by fun_prop))
    have h01 := hDt _ (range_subset_iff.2 hs) hpre (mem_range_self 0) (mem_range_self 1)
    exact zero_ne_one (congrArg Prod.snd (hfi h01))
  choose t ht using hhit
  have : Countable D := hD.to_subtype
  have hc : Countable unitInterval :=
    Function.Injective.countable (f := fun s ↦ (⟨f (s, t s), ht s⟩ : D)) fun s s' h' ↦
      congrArg Prod.fst (hfi (congrArg Subtype.val h'))
  have hle : Cardinal.mk (Icc (0 : ℝ) 1) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hc
  rw [Cardinal.mk_Icc_real zero_lt_one] at hle
  exact absurd Cardinal.aleph0_lt_continuum (not_lt.2 hle)

/-- Sheets over a totally disconnected space are totally disconnected. -/
theorem totallyDisconnectedSpace [TotallyDisconnectedSpace X] :
    TotallyDisconnectedSpace (SeamedSheets A Λ) := by
  refine ⟨fun t _ ht q hq r hr ↦ ?_⟩
  have hb : ∀ s ∈ t, s.base = q.base := fun s hs ↦
    (ht.image _ continuous_base.continuousOn).subsingleton (mem_image_of_mem _ hs)
      (mem_image_of_mem _ hq)
  refine SeamedSheets.ext (hb r hr).symm ?_
  by_contra hne
  have hqA : q.base ∉ A := fun h ↦ hne (by
    rw [(label_eq_none_iff q).2 h, (label_eq_none_iff r).2 (hb r hr ▸ h)])
  obtain ⟨l, hl⟩ := Option.ne_none_iff_exists'.1 (mt (label_eq_none_iff q).1 hqA)
  obtain ⟨s, hs, hs1, hs2⟩ := ht {s | s.label = some l}
    (⋃ m ∈ {m : Λ | m ≠ l}, {s | s.label = some m})
    (isOpen_sheet l) (isOpen_biUnion fun m _ ↦ isOpen_sheet m) (fun s hs ↦ by
      obtain ⟨m, hm⟩ := Option.ne_none_iff_exists'.1
        (mt (label_eq_none_iff s).1 (hb s hs ▸ hqA))
      by_cases h : m = l
      · exact Or.inl (h ▸ hm)
      · exact Or.inr (mem_biUnion (show m ∈ {m : Λ | m ≠ l} from h) hm)) ⟨q, hq, hl⟩ ⟨r, hr, by
      obtain ⟨m, hm⟩ := Option.ne_none_iff_exists'.1
        (mt (label_eq_none_iff r).1 (hb r hr ▸ hqA))
      exact mem_biUnion (show m ∈ {m : Λ | m ≠ l} from fun h ↦ hne (hl.trans (h ▸ hm.symm))) hm⟩
  obtain ⟨m, hm, hm'⟩ := mem_iUnion₂.1 hs2
  exact hm (Option.some_injective _ ((Eq.symm hm').trans hs1))

/-- Sheets over a scattered space are scattered. -/
theorem scatteredSpace [ScatteredSpace X] : ScatteredSpace (SeamedSheets A Λ) := by
  refine scatteredSpace_iff_exists_isolated.2 fun S hS ↦ ?_
  obtain ⟨_, ⟨q, hq, rfl⟩, V, hV, hVS⟩ :=
    scatteredSpace_iff_exists_isolated.1 ‹ScatteredSpace X› _ (hS.image base)
  refine ⟨q, hq, q.nbd V, nbd_mem_nhds hV, fun r hr ↦ ?_⟩
  have hb : r.base = q.base := hVS ⟨hr.1.1, mem_image_of_mem _ hr.2⟩
  refine SeamedSheets.ext hb ?_
  rcases hr.1.2 with h | h
  · rw [h, (label_eq_none_iff r).2 (hb ▸ (label_eq_none_iff q).1 h)]
  · exact h

/-! ### Sheets over a convex set, glued along extreme points -/

section Convex

variable {E : Type u} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E]
  [ContinuousSMul ℝ E] {K S : Set E}

/-- In sheets over a convex set, glued along extreme points, the part over a convex set `W` of a
basic neighbourhood of `q` is star-shaped around `q`: the segment towards `q` stays in the sheet. -/
theorem joinedIn_nbd [Nonempty Λ] (hK : Convex ℝ K) (hS : S ⊆ K.extremePoints ℝ) {W : Set E}
    (hW : Convex ℝ W) {q r : SeamedSheets (Subtype.val ⁻¹' S : Set K) Λ}
    (hq : (q.base : E) ∈ W) (hr : r ∈ q.nbd (Subtype.val ⁻¹' W)) :
    JoinedIn (q.nbd (Subtype.val ⁻¹' W)) q r := by
  -- A common sheet for the two points.
  obtain ⟨l, hql, hrl⟩ : ∃ l, q = ofBase _ l q.base ∧ r = ofBase _ l r.base := by
    rcases hq' : q.label with _ | l
    · rcases hr' : r.label with _ | l
      · obtain ⟨l⟩ := ‹Nonempty Λ›
        exact ⟨l, eq_ofBase_of_label_none hq' l, eq_ofBase_of_label_none hr' l⟩
      · exact ⟨l, eq_ofBase_of_label_none hq' l, eq_ofBase_of_label hr'⟩
    · refine ⟨l, eq_ofBase_of_label hq', eq_ofBase_of_label (hr.2.resolve_left ?_ |>.trans hq')⟩
      simp [hq']
  let g : unitInterval → K := fun t ↦
    ⟨AffineMap.lineMap (q.base : E) (r.base : E) (t : ℝ),
      hK.lineMap_mem q.base.property r.base.property t.property⟩
  have hg : Continuous g := by
    refine Continuous.subtype_mk ?_ _
    simp only [AffineMap.lineMap_apply_module]
    fun_prop
  -- The segment meets the extreme points at its ends only.
  have hext : ∀ t : unitInterval, (g t : E) ∈ S → t ≠ 0 → t ≠ 1 → q.base = r.base := by
    intro t ht h0 h1
    have hseg : (g t : E) ∈ openSegment ℝ (q.base : E) (r.base : E) := by
      rw [openSegment_eq_image_lineMap]
      exact ⟨t, ⟨unitInterval.pos_iff_ne_zero.2 h0, unitInterval.lt_one_iff_ne_one.2 h1⟩, rfl⟩
    have h := (mem_extremePoints.1 (hS ht)).2 _ q.base.property _ r.base.property hseg
    exact Subtype.ext (h.1.trans h.2.symm)
  have hclosed : IsClosed (g ⁻¹' (Subtype.val ⁻¹' S)) := by
    by_cases h : q.base = r.base
    · have hgc : ∀ t, g t = q.base := fun t ↦ Subtype.ext (by simp [g, ← h])
      by_cases hqS : (q.base : E) ∈ S
      · convert isClosed_univ
        exact eq_univ_of_forall fun t ↦ by simpa [hgc t] using hqS
      · convert isClosed_empty
        exact eq_empty_of_forall_notMem fun t ht ↦ hqS (by simpa [hgc t] using ht)
    · refine ((toFinite {0, 1}).subset fun t ht ↦ ?_).isClosed
      by_contra h'
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at h'
      exact h (hext t ht h'.1 h'.2)
  refine ⟨⟨⟨fun t ↦ ofBase _ l (g t), continuous_ofBase_comp hg hclosed l⟩, ?_, ?_⟩, fun t ↦ ?_⟩
  · change ofBase _ l (g 0) = q
    rw [hql]
    exact congrArg _ (Subtype.ext (by simp [g]))
  · change ofBase _ l (g 1) = r
    rw [hrl]
    exact congrArg _ (Subtype.ext (by simp [g]))
  · refine ⟨hW.lineMap_mem hq hr.1 t.property, or_iff_not_imp_left.2 fun hqn ↦ ?_⟩
    change (ofBase _ l (g t)).label = q.label
    have hqS : q.base ∉ (Subtype.val ⁻¹' S : Set K) := mt (label_eq_none_iff q).2 hqn
    have hrS : r.base ∉ (Subtype.val ⁻¹' S : Set K) :=
      mt (label_eq_none_iff r).2 (hr.2.resolve_left hqn ▸ hqn)
    rw [hql, label_ofBase_of_notMem l hqS]
    refine label_ofBase_of_notMem l fun ht ↦ ?_
    by_cases h0 : t = 0
    · subst h0
      exact hqS (by simpa [g] using ht)
    by_cases h1 : t = 1
    · subst h1
      exact hrS (by simpa [g] using ht)
    · have h := hext t ht h0 h1
      exact hqS (by simpa [g, ← h] using ht)

/-- Sheets over a convex set in a locally convex space, glued along extreme points, are locally
path-connected. -/
theorem locallyPathConnectedSpace [Nonempty Λ] [LocallyConvexSpace ℝ E] (hK : Convex ℝ K)
    (hS : S ⊆ K.extremePoints ℝ) :
    LocallyPathConnectedSpace (SeamedSheets (Subtype.val ⁻¹' S : Set K) Λ) := by
  have hb : ∀ q : SeamedSheets (Subtype.val ⁻¹' S : Set K) Λ, (𝓝 q).HasBasis
      (fun W : Set E ↦ W ∈ 𝓝 (q.base : E) ∧ Convex ℝ W) fun W ↦ q.nbd (Subtype.val ⁻¹' W) := by
    refine fun q ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨W, hW, hWs⟩ ↦ mem_of_superset
      (nbd_mem_nhds (continuous_subtypeVal.continuousAt.preimage_mem_nhds hW.1)) hWs⟩⟩
    obtain ⟨V, hV, hVs⟩ := (hasBasis_nhds q).mem_iff.1 hs
    obtain ⟨V', hV', rfl⟩ := isOpen_induced_iff.1 hV.1
    obtain ⟨W, hW, hWV⟩ := (LocallyConvexSpace.convex_basis (𝕜 := ℝ) (q.base : E)).mem_iff.1
      (hV'.mem_nhds hV.2)
    exact ⟨W, hW, (nbd_mono q (preimage_mono hWV)).trans hVs⟩
  refine LocallyPathConnectedSpace.of_bases hb fun q W hW ↦ ?_
  have hq : (q.base : E) ∈ W := mem_of_mem_nhds hW.1
  exact ⟨q, mem_nbd_self q hq, fun {r} hr ↦ joinedIn_nbd hK hS hW.2 hq hr⟩

/-- Sheets over a convex set, glued along a nonempty set of extreme points, are
path-connected. -/
theorem pathConnectedSpace [Nonempty Λ] (hK : Convex ℝ K) (hS : S ⊆ K.extremePoints ℝ)
    (hne : S.Nonempty) : PathConnectedSpace (SeamedSheets (Subtype.val ⁻¹' S : Set K) Λ) := by
  obtain ⟨a, ha⟩ := hne
  let q : SeamedSheets (Subtype.val ⁻¹' S : Set K) Λ :=
    ⟨⟨a, extremePoints_subset (hS ha)⟩, none, by simpa using ha⟩
  refine pathConnectedSpace_iff_univ.2 ⟨q, mem_univ _, fun {r} _ ↦ ?_⟩
  exact (joinedIn_nbd hK hS convex_univ (mem_univ _) (q := q) (r := r)
    ⟨mem_univ _, Or.inl rfl⟩).mono (subset_univ _)

/-- A set of extreme points of a convex set with two points has empty interior in it. -/
theorem dense_compl_of_subset_extremePoints [Nontrivial K] (hK : Convex ℝ K)
    (hS : S ⊆ K.extremePoints ℝ) : Dense (Subtype.val ⁻¹' S : Set K)ᶜ := by
  intro a
  obtain ⟨b, hb⟩ := exists_ne a
  let g : unitInterval → K := fun t ↦
    ⟨AffineMap.lineMap (a : E) (b : E) (t : ℝ), hK.lineMap_mem a.property b.property t.property⟩
  have hg : Continuous g := by
    refine Continuous.subtype_mk ?_ _
    simp only [AffineMap.lineMap_apply_module]
    fun_prop
  have h0 : g 0 = a := Subtype.ext (by simp [g])
  have hd : (0 : unitInterval) ∈ closure (Ioo 0 1) := by
    rw [closure_Ioo zero_ne_one]
    exact ⟨le_rfl, zero_le_one⟩
  rw [← h0]
  refine map_mem_closure hg hd fun t ht htS ↦ hb ?_
  have hseg : (g t : E) ∈ openSegment ℝ (a : E) (b : E) := by
    rw [openSegment_eq_image_lineMap]
    exact ⟨t, ht, rfl⟩
  have h := (mem_extremePoints.1 (hS htS)).2 _ a.property _ b.property hseg
  exact Subtype.ext (h.2.trans h.1.symm)

end Convex

end Topology

end SeamedSheets

end TopologyByExample
