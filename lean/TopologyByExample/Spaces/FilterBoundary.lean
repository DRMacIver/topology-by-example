/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Compactification.StoneCech

/-!
# Attaching the natural numbers via the free ultrafilters

Send the free ultrafilters into a given boundary. The boundary and the
space of all ultrafilters together detect openness. If every infinite
set of natural numbers forces a non-Hausdorff part of the boundary into
any compact set containing it, the compact Hausdorff subspaces fail to
detect closedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.FilterBoundary

variable {Y : Type} [TopologicalSpace Y] (f : Ultrafilter ℕ → Y)

/-- The isolated natural numbers and their boundary. -/
inductive Space (f : Ultrafilter ℕ → Y)
  /-- An isolated point. -/
  | left (n : ℕ)
  /-- A boundary point. -/
  | right (y : Y)

open Space

instance : Nontrivial (Space f) := ⟨left 0, left 1, by simp⟩

instance : TopologicalSpace (Space f) where
  IsOpen U := IsOpen (right ⁻¹' U) ∧ ∀ p : Ultrafilter ℕ, p.toFilter ≤ cofinite →
    right (f p) ∈ U → left ⁻¹' U ∈ p
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ univ_mem⟩
  isOpen_inter _ _ h g := ⟨h.1.inter g.1,
    fun p hp h' ↦ inter_mem (h.2 p hp h'.1) (g.2 p hp h'.2)⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U h ↦ (hs U h).1
    rintro p hp ⟨U, hu, h⟩
    exact mem_of_superset ((hs U hu).2 p hp h) (preimage_mono (subset_sUnion_of_mem hu))

/-- A free ultrafilter containing A admits local exclusions of every
boundary point other than x. -/
def Forced (A : Set ℕ) (x : Y) : Prop :=
  ∃ p : Ultrafilter ℕ, p.toFilter ≤ cofinite ∧ A ∈ p ∧
    ∀ y : Y, y ≠ x → ∃ U : Set Y, IsOpen U ∧ y ∈ U ∧
      ∃ C ∈ p, ∀ q : Ultrafilter ℕ, q.toFilter ≤ cofinite → C ∈ q → f q ∉ U

private def patch (A : Set ℕ) (U : Set Y) : Set (Space f) := {x | match x with
  | left n => n ∈ A
  | right y => y ∈ U}

private theorem patch_open (U : Set Y) (ho : IsOpen U) : IsOpen (patch f univ U) :=
  ⟨ho, fun _ _ _ ↦ univ_mem⟩

private theorem right_continuous : Continuous (right (f := f)) :=
  continuous_def.mpr fun _ h ↦ h.1

private theorem open_left (n : ℕ) : IsOpen ({left n} : Set (Space f)) := by
  refine ⟨?_, fun _ _ h ↦ by cases h⟩
  rw [show right ⁻¹' ({left n} : Set (Space f)) = ∅ by ext; simp]
  exact isOpen_empty

private theorem omit_point {p : Ultrafilter ℕ} (hp : p.toFilter ≤ cofinite) (n : ℕ) :
    ({n} : Set ℕ)ᶜ ∈ p := hp (mem_cofinite.mpr (by simp))

/-- Freeness lets us omit any single natural number. -/
theorem t1 [T1Space Y] : T1Space (Space f) := by
  constructor
  rintro (n | y)
  · apply isOpen_compl_iff.mp
    refine ⟨?_, fun p hp _ ↦ ?_⟩
    · have he : right ⁻¹' ({left n} : Set (Space f))ᶜ = (univ : Set Y) := by
        ext
        simp
      rw [he]
      exact isOpen_univ
    exact mem_of_superset (omit_point hp n) fun i hi h ↦ hi (left.inj h)
  apply isOpen_compl_iff.mp
  have he : ({right y} : Set (Space f))ᶜ = patch f univ {y}ᶜ := by
    ext p
    cases p <;> simp [patch]
  rw [he]
  exact patch_open _ _ isClosed_singleton.isOpen_compl

/-- An irreducible closed set is a singleton at an isolated point or is
entirely contained in the sober boundary. -/
theorem sober [T1Space Y] [SoberSpace Y] : SoberSpace (Space f) := by
  have := t1 f
  refine { toQuasiSober := ⟨?_⟩, toT0Space := inferInstance }
  intro S hi hc
  by_cases h : ∃ n, left n ∈ S
  · obtain ⟨n, hn⟩ := h
    refine ⟨left n, ?_⟩
    change closure {left n} = S
    rw [closure_singleton]
    refine Subset.antisymm (singleton_subset_iff.mpr hn) fun y hy ↦ ?_
    by_contra he
    obtain ⟨_, _, hg, hh⟩ := hi.2 _ _ (open_left f n) isClosed_singleton.isOpen_compl
      ⟨_, hn, rfl⟩ ⟨y, hy, he⟩
    exact hh hg
  have hi' : IsIrreducible (right ⁻¹' S) := by
    constructor
    · obtain ⟨x, hx⟩ := hi.nonempty
      cases x with
      | left n => exact False.elim (h ⟨n, hx⟩)
      | right y => exact ⟨y, hx⟩
    rintro U V hu hv ⟨u, hsu, hU⟩ ⟨v, hsv, hV⟩
    obtain ⟨x, hs, ha, hb⟩ := hi.2 _ _ (patch_open f U hu) (patch_open f V hv)
      ⟨right u, hsu, hU⟩ ⟨right v, hsv, hV⟩
    cases x with
    | left n => exact False.elim (h ⟨n, hs⟩)
    | right y => exact ⟨y, hs, ha, hb⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hi' (hc.preimage (right_continuous f))
  change closure {x} = right ⁻¹' S at hx
  rw [closure_singleton] at hx
  refine ⟨right x, ?_⟩
  change closure {right x} = S
  rw [closure_singleton]
  ext p
  cases p with
  | left n => exact iff_of_false (by simp) (fun hn ↦ h ⟨n, hn⟩)
  | right y => simpa only [mem_singleton_iff, right.injEq, mem_preimage] using
      (Set.ext_iff.mp hx y)

private def attach (p : Ultrafilter ℕ) : Space f := by
  classical
  exact if h : p.toFilter ≤ cofinite then right (f p)
    else left ((p.le_cofinite_or_eq_pure.resolve_left h).choose)

omit [TopologicalSpace Y] in
private theorem attach_free {p : Ultrafilter ℕ} (hp : p.toFilter ≤ cofinite) :
    attach f p = right (f p) := by simp [attach, hp]

omit [TopologicalSpace Y] in
private theorem attach_pure (n : ℕ) : attach f (pure n) = left n := by
  have h : ¬ (pure n : Ultrafilter ℕ).toFilter ≤ cofinite := by
    intro hp
    exact Ultrafilter.mem_pure.mp (omit_point hp n) rfl
  rw [attach, dite_eq_right h]
  exact congrArg left (Ultrafilter.pure_injective
    (((pure n : Ultrafilter ℕ).le_cofinite_or_eq_pure.resolve_left h).choose_spec.symm))

private theorem attach_continuous
    (hf : ContinuousOn f {p : Ultrafilter ℕ | p.toFilter ≤ cofinite}) :
    Continuous (attach f) := by
  apply continuous_def.mpr
  intro U ho
  apply isOpen_iff_mem_nhds.mpr
  intro p hp
  change attach f p ∈ U at hp
  rcases p.le_cofinite_or_eq_pure with h | ⟨n, rfl⟩
  · rw [attach_free f h] at hp
    obtain ⟨V, hv, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp
      ((hf p h).preimage_mem_nhdsWithin (ho.1.mem_nhds hp))
    have hB := (ultrafilter_isOpen_basic (left ⁻¹' U)).mem_nhds (ho.2 p h hp)
    refine mem_of_superset (inter_mem hv hB) ?_
    rintro q ⟨hq, hq'⟩
    change attach f q ∈ U
    rcases q.le_cofinite_or_eq_pure with hg | ⟨k, rfl⟩
    · rw [attach_free f hg]
      exact hs ⟨hq, hg⟩
    rw [attach_pure]
    exact Ultrafilter.mem_pure.mp hq'
  refine mem_of_superset ((ultrafilter_isOpen_basic {n}).mem_nhds
    (Ultrafilter.mem_pure.mpr rfl)) ?_
  intro q hq
  obtain ⟨k, hk, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) hq
  obtain rfl : k = n := hk
  exact hp

/-- Compact generation passes to the attachment even if continuity is
only assumed on the free ultrafilters. -/
theorem two_of_continuousOn [CompactlyGeneratedSpace Y]
    (hf : ContinuousOn f {p : Ultrafilter ℕ | p.toFilter ≤ cofinite}) :
    CompactlyGeneratedSpace (Space f) := by
  apply compactlyGeneratedSpace_of_isOpen
  intro U hU
  constructor
  · apply CompactlyGeneratedSpace.isOpen'
    intro K _ _ _ g hg
    exact hU K (right ∘ g) ((right_continuous f).comp hg)
  intro p hp hg
  have ho := hU (Ultrafilter ℕ) (attach f) (attach_continuous f hf)
  have ha : p ∈ attach f ⁻¹' U := by rwa [mem_preimage, attach_free f hp]
  obtain ⟨_, ⟨A, rfl⟩, hm, hs⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp (ho.mem_nhds ha)
  refine mem_of_superset (show A ∈ p from hm) ?_
  intro n hn
  have h := hs (show pure n ∈ {q : Ultrafilter ℕ | A ∈ q} from Ultrafilter.mem_pure.mpr hn)
  rwa [mem_preimage, attach_pure] at h

/-- The attachment along a continuous map is compactly generated. -/
theorem two [CompactlyGeneratedSpace Y] (hf : Continuous f) :
    CompactlyGeneratedSpace (Space f) :=
  two_of_continuousOn f hf.continuousOn

/-- Compact sets contain every boundary point forced by their trace
on the isolated points. -/
theorem forced_mem {K : Set (Space f)} (hk : IsCompact K) {x : Y}
    (h : Forced f (left ⁻¹' K) x) : right x ∈ K := by
  obtain ⟨p, hp, ha, hs⟩ := h
  obtain ⟨z, hz, hl⟩ := hk.ultrafilter_le_nhds' (p.map left) ha
  cases z with
  | left n =>
    have hmem : left ⁻¹' ({left n} : Set (Space f)) ∈ p :=
      hl ((open_left f n).mem_nhds rfl)
    exact False.elim (Ultrafilter.compl_notMem_iff.mpr
      (show ({n} : Set ℕ) ∈ p from mem_of_superset hmem fun _ he ↦ left.inj he)
      (omit_point hp n))
  | right y =>
    by_cases he : y = x
    · exact he ▸ hz
    obtain ⟨U, ho, hy, C, hm, hu⟩ := hs y he
    have hopen : IsOpen (patch f Cᶜ U) := by
      refine ⟨ho, fun q hq hg ↦ ?_⟩
      exact Ultrafilter.compl_mem_iff_notMem.mpr fun hC ↦ hu q hq hC hg
    have hmem : Cᶜ ∈ p := hl (hopen.mem_nhds hy)
    exact False.elim (Ultrafilter.compl_notMem_iff.mpr hm hmem)

/-- Infinite traces forcing non-Hausdorff sets make the compact
Hausdorff subspace test insufficient. -/
theorem not_three [T1Space Y]
    (h : ∀ A : Set ℕ, A.Infinite → ¬T2Space {x | Forced f A x}) :
    ¬CompactTests.KThree (Space f) := by
  have := t1 f
  intro ht
  let A := range (left (f := f))
  have hc : IsClosed A := by
    apply ht.out
    intro K hk hK
    let B := left ⁻¹' K
    have hfin : B.Finite := by
      by_contra hb
      let e (x : {x | Forced f B x}) : K := ⟨right x.val, forced_mem f hk x.property⟩
      have he : Function.Injective e :=
        fun _ _ hg ↦ Subtype.ext (right.inj (congrArg Subtype.val hg))
      exact h B hb (T2Space.of_injective_continuous he
        (((right_continuous f).comp continuous_subtypeVal).subtype_mk _))
    apply Set.Finite.isClosed
    apply ((hfin.image (left (f := f))).preimage Subtype.val_injective.injOn).subset
    rintro ⟨z, hz⟩ ⟨n, he⟩
    change left n = z at he
    subst z
    exact ⟨n, hz, rfl⟩
  let p : Ultrafilter ℕ := Ultrafilter.of cofinite
  have hmem : left ⁻¹' Aᶜ ∈ p :=
    hc.isOpen_compl.2 p (Ultrafilter.of_le _) (by simp [A, mem_range])
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (show left ⁻¹' Aᶜ ∈ p.toFilter from hmem)
  exact hn (mem_range_self n)

/-- The image of the ultrafilter space and the compact boundary suffice
to cover the entire attachment. -/
theorem compact [CompactSpace Y] (hf : Continuous f) : CompactSpace (Space f) := by
  have he : (univ : Set (Space f)) = range (attach f) ∪ range right := by
    symm
    apply eq_univ_of_forall
    rintro (n | y)
    · exact .inl ⟨pure n, attach_pure f n⟩
    exact .inr (mem_range_self y)
  constructor
  rw [he]
  exact (isCompact_range (attach_continuous f hf.continuousOn)).union
    (isCompact_range (right_continuous f))

end TopologyByExample.FilterBoundary
