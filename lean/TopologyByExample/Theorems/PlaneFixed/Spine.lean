/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneFixed.Cuts
import Mathlib.Tactic.Linarith

/-!
# Finite trees and the two graph closures

A finite collection of cuts forms a compact tree. Show how to follow compatible
banks along this tree. Introduce the compact closures of the canonical and exterior
graphs in the space with one real coordinate per cut.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PlaneFixed

/-! ## Selecting a common finite pattern from a chain

In a totally ordered family of bit vectors, all finite coordinate requirements
are satisfied together if each lower bound is compatible with each upper bound.
-/

section

open Set Function Topology unitInterval

/-- Finite directed selection, for predicates increasing in a total preorder. -/
theorem finite_select {X ι : Type*} {R : X → X → Prop}
    (ht : ∀ x y, R x y ∨ R y x) (h : Nonempty X) (F : Finset ι)
    {P : ι → X → Prop} (hP : ∀ i x y, R x y → P i x → P i y)
    (he : ∀ i ∈ F, ∃ x, P i x) : ∃ x, ∀ i ∈ F, P i x := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨h.some, fun _ hi ↦ (Finset.notMem_empty _ hi).elim⟩
  | @insert i F _ ih =>
    obtain ⟨x, hx⟩ := he i (Finset.mem_insert_self _ _)
    obtain ⟨y, hy⟩ := ih (fun j hj ↦ he _ (Finset.mem_insert_of_mem hj))
    rcases ht x y with h | h
    · refine ⟨y, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | h'
      · exact hP _ _ _ h hx
      exact hy _ h'
    refine ⟨x, fun j hj ↦ ?_⟩
    rcases Finset.mem_insert.mp hj with rfl | h'
    · exact hx
    exact hP _ _ _ h (hy j h')

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

/-- Points of the truncated domain which can be approached in the specified
banks on a finite set of cuts. -/
def compatible (F : Finset ι) (b : ι → ℝ) : Set ℂ :=
  {x | x ∈ A.core ∧ ∃ c, A.Arrives x c ∧ ∀ i ∈ F, c i = b i}

variable {A} {F G : Finset ι} {b c : ι → ℝ} {x : ℂ}

theorem compatible_congr (h : ∀ i ∈ F, b i = c i) :
    A.compatible F b = A.compatible F c := by
  ext z
  exact and_congr_right fun _ ↦ exists_congr fun d ↦ and_congr_right fun _ ↦
    forall_congr' fun i ↦ forall_congr' fun hi ↦ by rw [h i hi]

theorem compatible_mono (h : F ⊆ G) : A.compatible G b ⊆ A.compatible F b := by
  rintro _ ⟨hz, d, hd, he⟩
  exact ⟨hz, d, hd, fun _ hi ↦ he _ (h hi)⟩

theorem Arrives.compatible (hb : A.Arrives x b) (hx : x ∈ A.core) (F : Finset ι) :
    x ∈ A.compatible F b := ⟨hx, b, hb, fun _ _ ↦ rfl⟩

theorem compatible_of_pairs (hx : x ∈ A.core)
    (he : ∀ i ∈ F, ∀ j ∈ F, ∃ d, A.Arrives x d ∧ b i ≤ d i ∧ d j ≤ b j) :
    x ∈ A.compatible F b := by
  let B := {d : ι → ℝ // A.Arrives x d}
  have hn : Nonempty B := nonempty_subtype.mpr (arrival_exists hx)
  have ht (d e : B) : d.val ≤ e.val ∨ e.val ≤ d.val :=
    (d.property.label hx).chain (e.property.label hx)
  have hstep (i) (hi : i ∈ F) :
      ∃ d : B, b i ≤ d.val i ∧ ∀ j ∈ F, d.val j ≤ b j := by
    let D := {d : B // b i ≤ d.val i}
    obtain ⟨z, hz, hzi, -⟩ := he i hi i hi
    have hd : Nonempty D := ⟨⟨⟨z, hz⟩, hzi⟩⟩
    obtain ⟨d, h⟩ := finite_select (R := fun d e : D ↦ e.val.val ≤ d.val.val)
      (fun d e ↦ ht e.val d.val) hd F (P := fun j e ↦ e.val.val j ≤ b j)
      (fun j _ _ h k ↦ (h j).trans k) (by
        intro j hj
        obtain ⟨u, hu, hui, huj⟩ := he i hi j hj
        exact ⟨⟨⟨u, hu⟩, hui⟩, huj⟩)
    exact ⟨d.val, d.property, h⟩
  let D := {d : B // ∀ j ∈ F, d.val j ≤ b j}
  by_cases h : F.Nonempty
  · obtain ⟨i, hi⟩ := h
    obtain ⟨d, -, hd⟩ := hstep i hi
    obtain ⟨e, he'⟩ := finite_select (R := fun d e : D ↦ d.val.val ≤ e.val.val)
      (fun d e ↦ ht d.val e.val) ⟨⟨d, hd⟩⟩ F (P := fun j e ↦ b j ≤ e.val.val j)
      (fun j _ _ h k ↦ k.trans (h j)) (by
        intro j hj
        obtain ⟨u, hu, hu'⟩ := hstep j hj
        exact ⟨⟨u, hu'⟩, hu⟩)
    exact ⟨hx, e.val.val, e.val.property,
      fun j hj ↦ le_antisymm (e.property j hj) (he' j hj)⟩
  exact ⟨hx, hn.some.val, hn.some.property, fun j hj ↦ (h ⟨j, hj⟩).elim⟩

end Arms

end

/-! ## Which banks occur at a point

A cut which contains the point permits both choices. Testing the other cuts,
including the cuts between pairs of tips, characterizes feasibility.
-/

section

open Set Function Topology unitInterval

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

/-- A prescribed bit, tested off the corresponding cut. -/
def Matches (x : ℂ) (i j : Option ι) (k : ℝ) : Prop :=
  x ∉ range (A.cut i j) → change (A.cut i j) x - A.value i j x = k

/-- All tests for the finite set of prescribed cuts. -/
structure Tests (F : Finset ι) (b : ι → ℝ) (x : ℂ) : Prop where
  /-- The anchor cuts. -/
  single : ∀ i ∈ F, A.Matches x none (some i) (b i)
  /-- The remaining pair cuts. -/
  pair : ∀ i ∈ F, ∀ j ∈ F, i ≠ j →
    A.Matches x (some j) (some i) (A.offset i j + (b i - b j))

variable {A} {F : Finset ι} {b c : ι → ℝ} {x : ℂ}

theorem Arrives.matches (h : A.Arrives x c) (i : ι) :
    A.Matches x none (some i) (c i) := by
  intro hi
  exact sub_eq_iff_eq_add'.mpr (h.away hi).symm

theorem Arrives.matches_pair (h : A.Arrives x c) (hx : x ∈ A.core) {i j : ι} (hij : i ≠ j) :
    A.Matches x (some j) (some i) (A.offset i j + (c i - c j)) := by
  intro hi
  exact sub_eq_iff_eq_add'.mpr (h.pair_away hx hij hi).symm

theorem tests_of_compatible (h : x ∈ A.compatible F b) : A.Tests F b x := by
  obtain ⟨hx, c, hc, he⟩ := h
  refine ⟨fun i hi ↦ ?_, fun i hi j hj h ↦ ?_⟩
  · rw [← he _ hi]
    exact hc.matches i
  rw [← he _ hi, ← he _ hj]
  exact hc.matches_pair hx h

theorem Tests.select (h : A.Tests F b x) (hx : x ∈ A.core) (hb : A.Label b)
    {i : ι} (hi : i ∈ F) : ∃ d, A.Arrives x d ∧ d i = b i := by
  by_cases ht : x ∈ A.trace i
  · exact arrival_single hx ht (hb.bit i)
  obtain ⟨d, hd⟩ := arrival_exists hx
  exact ⟨d, hd, ((hd.matches i) ht).symm.trans (h.single i hi ht)⟩

theorem Tests.select_pair (h : A.Tests F b x) (hx : x ∈ A.core) (hb : A.Label b)
    {i j : ι} (hi : i ∈ F) (hj : j ∈ F) (hij : i ≠ j) :
    ∃ d, A.Arrives x d ∧ d i - d j = b i - b j := by
  by_cases ht : x ∈ A.bridge i j
  · obtain ⟨d, hd, he⟩ := arrival_pair hx hij ht (hb.pair hij)
    exact ⟨d, hd, add_left_cancel he⟩
  obtain ⟨d, hd⟩ := arrival_exists hx
  exact ⟨d, hd, add_left_cancel (((hd.matches_pair hx hij) ht).symm.trans
    (h.pair i hi j hj hij ht))⟩

theorem Tests.compatible (h : A.Tests F b x) (hx : x ∈ A.core) (hb : A.Label b) :
    x ∈ A.compatible F b := by
  apply compatible_of_pairs hx
  intro i hi j hj
  rcases hb.bit i with ei | ei
  · obtain ⟨d, hd, he⟩ := h.select hx hb hj
    exact ⟨d, hd, ei ▸ (hd.bit hx i).bounds.1, he.le⟩
  rcases hb.bit j with ej | ej
  · have hij : i ≠ j := fun e ↦ zero_ne_one ((ej.symm.trans (congrArg b e.symm)).trans ei)
    obtain ⟨d, hd, he⟩ := h.select_pair hx hb hi hj hij
    exact ⟨d, hd, by constructor <;> linarith [(hd.bit hx i).bounds, (hd.bit hx j).bounds]⟩
  obtain ⟨d, hd, he⟩ := h.select hx hb hi
  exact ⟨d, hd, he.ge, ej ▸ (hd.bit hx j).bounds.2⟩

end Arms

end

/-! ## Propagation along arcs

Each bank requirement off a fixed cut is constant on paths there. On a simple
arc meeting the cut, the only outside pieces are the two end pieces.
-/

section

open Set Function Topology unitInterval

namespace Arms

variable {ι : Type} {A : Arms ι} {x y : ℂ} {i j : ι} {k : ℝ}

/-- The difference between measured and canonical values is constant off the cut. -/
theorem Matches.propagate_gen {D : Set ℂ} (h : i ≠ j) (hs : D ⊆ A.core)
    (hx : x ∉ range (A.cut i j) → change (A.cut i j) x - A.value i j x = k)
    (hxy : JoinedIn (D \ range (A.cut i j)) x y) :
    change (A.cut i j) y - A.value i j y = k := by
  obtain ⟨p, hp⟩ := hxy
  have hD : range p ⊆ A.core := range_subset_iff.mpr fun t ↦ hs (hp t).1
  have ho : range p ⊆ (range (A.cut i j))ᶜ := range_subset_iff.mpr fun t ↦ (hp t).2
  have hm : x ∈ range p := ⟨0, p.source⟩
  have hc : y ∈ range p := ⟨1, p.target⟩
  have h' := turn_sub_const (isPreconnected_range p.continuous)
    ((change_continuousOn (A.cut i j).continuous).mono ho) (A.value_along i j p p.continuous hD)
    (fun z hz ↦ (change_coe (A.cut i j).continuous (ho hz)).trans (A.banks h (hD hz)).coe.symm)
    hc hm
  exact h'.trans (hx (ho hm))

theorem matches_between_gen [Nonempty ι] (h : i ≠ j) {a : I → ℂ} (ha : Continuous a)
    (hi : Injective a) (hs : range a ⊆ A.core)
    (h₀ : a 0 ∉ range (A.cut i j) → change (A.cut i j) (a 0) - A.value i j (a 0) = k)
    (h₁ : a 1 ∉ range (A.cut i j) → change (A.cut i j) (a 1) - A.value i j (a 1) = k)
    (t : I) (ht : a t ∉ range (A.cut i j)) :
    change (A.cut i j) (a t) - A.value i j (a t) = k := by
  by_cases h' : ∃ s ≤ t, a s ∈ range (A.cut i j)
  · obtain ⟨s, hst, hs'⟩ := h'
    apply Matches.propagate_gen h hs h₁
    apply (joined_interval ha 1 t).mono
    rw [uIcc_of_ge (show t ≤ 1 from t.property.2)]
    rintro _ ⟨u, hu, rfl⟩
    exact ⟨mem_range_self _, fun e ↦ ht (A.carrier_tree.between ha hi
      (hs.trans A.core_carrier) (A.cut_le _ _) (curve_path (A.cut i j).continuous)
      hs' e ⟨hst, hu.1⟩)⟩
  apply Matches.propagate_gen h hs h₀
  apply (joined_interval ha 0 t).mono
  rw [uIcc_of_le (show 0 ≤ t from t.property.1)]
  rintro _ ⟨u, hu, rfl⟩
  exact ⟨mem_range_self _, fun e ↦ h' ⟨u, hu.2, e⟩⟩

section

variable {A : Arms (Option ι)} {F : Finset ι} {b : ι → ℝ}

/-- A simple arc with compatible endpoints is entirely compatible. -/
theorem compatible_arc (hb : A.Label b) {a : I → ℂ} (ha : Continuous a)
    (hi : Injective a) (hs : range a ⊆ A.core)
    (h₀ : a 0 ∈ A.compatible F b) (h₁ : a 1 ∈ A.compatible F b) :
    range a ⊆ A.compatible F b := by
  have e₀ := tests_of_compatible h₀
  have e₁ := tests_of_compatible h₁
  rintro _ ⟨t, rfl⟩
  refine Tests.compatible ?_ (hs (mem_range_self t)) hb
  refine ⟨fun i h ↦ ?_, fun i h j h' hij ↦ ?_⟩
  · exact matches_between_gen anchor_ne ha hi hs (e₀.single _ h) (e₁.single _ h) t
  exact matches_between_gen ((Option.some_injective _).ne hij.symm) ha hi hs
    (e₀.pair _ h _ h' hij) (e₁.pair _ h _ h' hij) t

theorem compatible_join (hb : A.Label b) {D : Set ℂ} (hs : D ⊆ A.core)
    (h : JoinedIn D x y) (hx : x ∈ A.compatible F b) (hy : y ∈ A.compatible F b) :
    JoinedIn (D ∩ A.compatible F b) x y := by
  by_cases e : x = y
  · subst y
    exact JoinedIn.refl ⟨h.source_mem, hx⟩
  obtain ⟨p, hi, hp⟩ := simple_in h e
  have h' := compatible_arc hb p.continuous hi (hp.trans hs)
    (p.source.symm ▸ hx) (p.target.symm ▸ hy)
  exact ⟨p, fun t ↦ ⟨hp (mem_range_self t), h' (mem_range_self t)⟩⟩

end

end Arms

end

/-! ## The finite tree of cuts

A finite family of cuts contains one common stem. Its union has no additional
paths in the full domain and every circle map on a closed subset lifts.
-/

section

open Set Function Topology unitInterval

/-- Circle maps on arbitrary closed subsets of a set admit real lifts. -/
def HasLifts {X : Type*} [TopologicalSpace X] (T : Set X) : Prop :=
  ∀ {K : Set X}, IsClosed K → K ⊆ T → ∀ {f : X → Turn}, ContinuousOn f K → LiftsOn f K

theorem HasLifts.union {A B : Set ℂ} (hA : HasLifts A) (hB : HasLifts B)
    (ha : IsClosed A) (hb : IsClosed B) (hc : IsPreconnected (A ∩ B)) :
    HasLifts (A ∪ B) := by
  intro K hk hs f hf
  obtain ⟨u, hu, he⟩ := hA (hk.inter ha) inter_subset_right (hf.mono inter_subset_left)
  obtain ⟨v, hv, hvu⟩ := extend_real (hk.inter ha) hu
  obtain ⟨g, hg, hgk, hga⟩ := glue hk ha hf (turn_cover.continuous.comp hv).continuousOn
    (fun x hx ↦ (he _ hx).symm.trans (congrArg ((↑) : ℝ → Turn) (hvu hx).symm))
  have hl : LiftsOn g A := ⟨v, hv.continuousOn, fun _ hx ↦ (hga hx).symm⟩
  have hd := hb.inter (hk.union ha)
  have h' : IsPreconnected (A ∩ (B ∩ (K ∪ A))) := by
    rw [show A ∩ (B ∩ (K ∪ A)) = A ∩ B by grind]
    exact hc
  have h := hl.union ha hd h' (hB hd inter_subset_left (hg.mono inter_subset_right))
  refine (h.mono ?_).congr hgk
  intro x hx
  exact (hs hx).imp id fun h' ↦ ⟨h', .inl hx⟩

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

/-- The finite cut tree. -/
def cuts (F : Finset ι) := {A.root} ∪ ⋃ i ∈ F, A.trace i

/-- Its trace on the compactum. -/
def spine (F : Finset ι) := A.base ∩ A.cuts F

theorem root_base : A.root ∈ A.base := A.start none

theorem root_trace (i : ι) : A.root ∈ A.trace i := A.root_on_left anchor_ne

theorem root_cuts (F : Finset ι) : A.root ∈ A.cuts F := .inl rfl

theorem root_spine (F : Finset ι) : A.root ∈ A.spine F := ⟨A.root_base, A.root_cuts F⟩

theorem trace_cuts {i : ι} {F : Finset ι} (hi : i ∈ F) : A.trace i ⊆ A.cuts F :=
  fun _ hx ↦ .inr (mem_biUnion hi hx)

theorem bridge_cuts {i j : ι} {F : Finset ι} (hi : i ∈ F) (hj : j ∈ F) (h : i ≠ j) :
    A.bridge i j ⊆ A.cuts F :=
  (A.cut_triangle none ((Option.some_injective _).ne h.symm)).trans
    (union_subset (A.trace_cuts hj) (A.trace_cuts hi))

theorem cuts_insert [DecidableEq ι] (i : ι) (F : Finset ι) :
    A.cuts (insert i F) = A.cuts F ∪ A.trace i := by
  rw [cuts, Finset.set_biUnion_insert, union_comm (A.trace i), ← union_assoc]
  rfl

theorem cuts_le (F : Finset ι) : A.cuts F ⊆ A.carrier := by
  rintro _ (rfl | hx)
  · exact A.base_carrier A.root_base
  obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hx
  exact A.cut_le _ _ hi

theorem cuts_props (F : Finset ι) :
    IsCompact (A.cuts F) ∧ IsPathConnected (A.cuts F) ∧ HasLifts (A.cuts F) := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    rw [show A.cuts ∅ = {A.root} by simp [cuts]]
    refine ⟨isCompact_singleton, isPathConnected_singleton _, ?_⟩
    intro K _ hs f _
    exact ⟨_, (continuousOn_singleton (fun z ↦ principal (f z)) _).mono hs,
      fun _ _ ↦ principal_coe _⟩
  | @insert i F _ ih =>
    rw [A.cuts_insert]
    have hc : IsCompact (A.trace i) := isCompact_range (A.cut none (some i)).continuous
    have hp : IsPathConnected (A.trace i) := curve_path (A.cut none (some i)).continuous
    have hh : HasLifts (A.trace i) := fun {_} hk hs {_} hf ↦
      lift_subarc (A.cut none (some i)).continuous (A.cut_inj anchor_ne) hk hs hf
    exact ⟨ih.1.union hc, ih.2.1.union hp ⟨_, A.root_cuts F, A.root_trace i⟩,
      HasLifts.union ih.2.2 hh ih.1.isClosed hc.isClosed
        (A.carrier_tree.preconnected (A.cuts_le F) (A.cut_le _ _) ih.2.1 hp)⟩

theorem cuts_path (F : Finset ι) : IsPathConnected (A.cuts F) := (A.cuts_props F).2.1

theorem cuts_compact (F : Finset ι) : IsCompact (A.cuts F) := (A.cuts_props F).1

theorem spine_path (F : Finset ι) : IsPathConnected (A.spine F) :=
  A.carrier_tree.meet A.base_carrier (A.cuts_le F) A.tree.path (A.cuts_path F)
    ⟨_, A.root_spine F⟩

theorem spine_compact (F : Finset ι) : IsCompact (A.spine F) :=
  A.compact.inter_right (A.cuts_compact F).isClosed

theorem spine_lifts (F : Finset ι) : HasLifts (A.spine F) :=
  fun {_} hk hs {_} hf ↦ (A.cuts_props F).2.2 hk (hs.trans inter_subset_right) hf

end Arms

end

/-! ## Continuity along the cut tree

A canonical lift is continuous on the intersection of the base with a finite tree
of cuts, since these intersections consist of finitely many compact subarcs.
-/

section

open Set Function Topology unitInterval

theorem Along.on_subarc {D T : Set ℂ} {Y : Type*} [TopologicalSpace Y] {u : ℂ → Y} (h : Along D u)
    (ht : T ⊆ D) {a : I → ℂ} (ha : Continuous a) (hi : Injective a)
    (hs : T ⊆ range a) (hc : IsCompact T) (hp : IsConnected T) :
    ContinuousOn u T := by
  have hk := (hc.isClosed.preimage ha).isCompact
  obtain ⟨z, hz⟩ := hp.nonempty
  obtain ⟨x, rfl⟩ := hs hz
  obtain ⟨l, hl, hle⟩ := hk.exists_isLeast ⟨x, hz⟩
  obtain ⟨r, hr, hre⟩ := hk.exists_isGreatest ⟨x, hz⟩
  have he : a ⁻¹' T = uIcc l r := by
    refine Subset.antisymm (fun _ hx ↦ mem_uIcc_of_le (hle hx) (hre hx)) ?_
    rw [uIcc_of_le (hle hr)]
    exact hp.isPreconnected.preimage_of_isClosedMap hi ha.isClosedMap hs |>.Icc_subset hl hr
  let p : Path (a 0) (a 1) := ⟨⟨a, ha⟩, rfl, rfl⟩
  have h' : range (p.subpath l r) = T :=
    (p.range_subpath l r).trans (by
      change a '' uIcc l r = T
      rw [← he, image_preimage_eq_of_subset hs])
  exact h' ▸ h _ (p.subpath l r).continuous (h'.subset.trans ht)

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

theorem canonical_along : Along A.core A.canonical := by
  intro p hp hs
  exact continuousOn_pi.mpr fun i ↦ A.value_along _ _ p hp hs

theorem along_spine {Y : Type*} [TopologicalSpace Y] {f : ℂ → Y}
    (h : Along A.core f) (F : Finset ι) : ContinuousOn f (A.spine F) := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    apply (continuousOn_singleton _ A.root).mono
    exact fun x hx ↦ by simpa [cuts] using hx.2
  | @insert i F _ ih =>
    have h' : IsConnected (A.base ∩ A.trace i) :=
      (A.carrier_tree.meet A.base_carrier (A.cut_le none (some i)) A.tree.path
        (curve_path (A.cut _ _).continuous) ⟨_, A.root_base, A.root_trace i⟩).isConnected
    have hc : IsCompact (A.base ∩ A.trace i) :=
      A.compact.inter_right (isCompact_range (A.cut none (some i)).continuous).isClosed
    have ht := h.on_subarc (inter_subset_left.trans A.base_core)
      (A.cut none (some i)).continuous (A.cut_inj anchor_ne) inter_subset_right hc h'
    rw [spine, A.cuts_insert, inter_union_distrib_left]
    exact ih.union_of_isClosed ht (A.spine_compact F).isClosed hc.isClosed

theorem canonical_spine (F : Finset ι) : ContinuousOn A.canonical (A.spine F) :=
  A.along_spine A.canonical_along F

end Arms

end

/-! ## Canonical and arrival compacta

We use two closures of graphs over the same compact plane set. One is the closure
of the arcwise lift and the other records the limiting values from outside the
whole family of cuts. Translation in the real coordinates compares the two.
-/

section

open Set Function Filter Topology unitInterval

/-- A plane point with one real coordinate per cut. -/
abbrev Point (ι : Type) := ℂ × (ι → ℝ)

variable {ι : Type}

/-- Translation in the real coordinates. -/
def shift (b : ι → ℝ) (y : Point ι) : Point ι := (y.1, y.2 + b)

theorem continuous_shift (b : ι → ℝ) : Continuous (shift b) :=
  continuous_fst.prodMk (continuous_snd.add continuous_const)

theorem shift_cont {D : Type*} [TopologicalSpace D] {b : D → ι → ℝ} {y : D → Point ι}
    (hb : Continuous b) (hy : Continuous y) : Continuous fun x ↦ shift (b x) (y x) :=
  hy.fst.prodMk (hy.snd.add hb)

@[simp] theorem shift_cancel (b : ι → ℝ) (y : Point ι) : shift (-b) (shift b y) = y := by
  simp [shift]

@[simp] theorem shift_cancel' (b : ι → ℝ) (y : Point ι) : shift b (shift (-b) y) = y := by
  simp [shift]

theorem shift_injective (b : ι → ℝ) : Injective (shift b) :=
  (show LeftInverse (shift (-b)) (shift b) from shift_cancel b).injective

namespace Arms

variable (A : Arms (Option ι))

/-- The arcwise lift with its plane coordinate. -/
def lift (x : ℂ) : Point ι := (x, A.canonical x)

/-- The graph closure of the canonical lift. -/
def Y : Set (Point ι) := closure (A.lift '' A.base)

/-- The graph closure from the exterior restricted to the given compactum. -/
def Z : Set (Point ι) :=
  Prod.fst ⁻¹' A.base ∩ closure ((fun z ↦ (z, A.raw z)) '' A.carrierᶜ)

/-- A piece in a finite decomposition of the canonical graph closure. -/
def piece (F : Finset ι) (b : ι → ℝ) :=
  closure (A.lift '' (A.base ∩ A.compatible F b))

/-- The closed set satisfying every finite requirement on the label. -/
def block (b : ι → ℝ) := ⋂ F, A.piece F b

theorem closed_Y : IsClosed A.Y := isClosed_closure

theorem closed_Z : IsClosed A.Z :=
  (A.compact.isClosed.preimage continuous_fst).inter isClosed_closure

theorem lift_along : Along A.core A.lift :=
  fun p hp hs ↦ continuousOn_id.prodMk (A.canonical_along p hp hs)

theorem lift_spine (F : Finset ι) : ContinuousOn A.lift (A.spine F) :=
  A.along_spine A.lift_along F

theorem lift_base {x : ℂ} (hx : x ∈ A.base) : A.lift x ∈ A.Y :=
  subset_closure (mem_image_of_mem _ hx)

theorem lift_injective : Injective A.lift :=
  (show LeftInverse Prod.fst A.lift from fun _ ↦ rfl).injective

theorem proj_Y {y : Point ι} (hy : y ∈ A.Y) : y.1 ∈ A.base :=
  closure_minimal (image_subset_iff.mpr fun _ h ↦ h) (A.compact.isClosed.preimage continuous_fst) hy

theorem proj_Z {y : Point ι} (hy : y ∈ A.Z) : y.1 ∈ A.base := hy.1

theorem proj_Y_eq : Prod.fst '' A.Y = A.base :=
  Subset.antisymm (image_subset_iff.mpr fun _ h ↦ A.proj_Y h)
    (fun x h ↦ ⟨A.lift x, A.lift_base h, rfl⟩)

variable {A} {x : ℂ} {b c : ι → ℝ} {F G : Finset ι} {y : Point ι}

theorem Arrives.mem_Z (h : A.Arrives x b) (hx : x ∈ A.base) : shift b (A.lift x) ∈ A.Z := by
  obtain ⟨U, ⟨hs, hu⟩, ht⟩ := h
  exact ⟨hx, mem_graph_closure.mpr ⟨U, hs, hu, tendsto_pi_nhds.mpr ht⟩⟩

theorem arrival_of_Z (h : y ∈ A.Z) : A.Arrives y.1 (y.2 - A.canonical y.1) := by
  obtain ⟨U, hs, hu, ht⟩ := mem_graph_closure.mp h.2
  refine ⟨U, ⟨hs, hu⟩, fun i ↦ ?_⟩
  rw [Pi.sub_apply, add_sub_cancel]
  exact tendsto_pi_nhds.mp ht i

theorem allowed_Z (h : y ∈ A.Z) : A.Label (y.2 - A.canonical y.1) :=
  (arrival_of_Z h).label (A.base_core (A.proj_Z h))

theorem repr_Z (h : y ∈ A.Z) : ∃ b, A.Arrives y.1 b ∧ y = shift b (A.lift y.1) :=
  ⟨_, arrival_of_Z h, by simp [shift, lift]⟩

theorem arrival_shift (h : shift b (A.lift x) ∈ A.Z) : A.Arrives x b := by
  simpa [shift, lift] using arrival_of_Z h

theorem bound_raw (A : Arms (Option ι)) (i : ι) :
    ∃ R : ℝ, ∀ y ∈ A.Z, |y.2 i| ≤ R := by
  let U (R : ℝ) := interior {z | z ∉ A.trace i → |A.raw z i| ≤ R}
  have ho (R : ℝ) : IsOpen (U R) := isOpen_interior
  have hs : A.base ⊆ ⋃ R, U R := by
    intro x hx
    exact mem_iUnion.mpr ⟨_, mem_interior_iff_mem_nhds.mpr
      (A.banks (i := none) (j := some i) anchor_ne (A.base_core hx)).bounded⟩
  have hd : Directed (· ⊆ ·) U :=
    directed_of_isDirected_le fun _ _ h ↦ interior_mono fun _ e hn ↦ (e hn).trans h
  obtain ⟨R, hR⟩ := A.compact.elim_directed_cover U ho hs hd
  refine ⟨R, fun y hy ↦ ?_⟩
  obtain ⟨V, hv, hx, ht⟩ := mem_graph_closure.mp hy.2
  have hr : ∀ᶠ z in V, z ∉ A.trace i → |A.raw z i| ≤ R :=
    hx (mem_interior_iff_mem_nhds.mp (hR (A.proj_Z hy)))
  have he : ∀ᶠ z in V, z ∉ A.trace i :=
    (show A.Observes y.1 V from ⟨hv, hx⟩).off none (some i)
  exact le_of_tendsto (tendsto_pi_nhds.mp ht i).abs
    (hr.mp (he.mono fun _ hz h ↦ h hz))

theorem compact_Z (A : Arms (Option ι)) : IsCompact A.Z := by
  choose R hR using A.bound_raw
  have hc := A.compact.prod (isCompact_univ_pi fun i ↦ isCompact_Icc (a := -R i) (b := R i))
  exact hc.of_isClosed_subset A.closed_Z fun _ h ↦
    ⟨A.proj_Z h, fun i _ ↦ abs_le.mp (hR i _ h)⟩

theorem compact_Y (A : Arms (Option ι)) : IsCompact A.Y := by
  let f (q : Point ι × (ι → ℝ)) := shift (-q.2) q.1
  have hc : IsCompact (f '' (A.Z ×ˢ A.labels)) :=
    (A.compact_Z.prod A.compact_labels).image (shift_cont continuous_snd.neg continuous_fst)
  refine hc.of_isClosed_subset A.closed_Y (closure_minimal ?_ hc.isClosed)
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨b, hb⟩ := arrival_exists (A.base_core hx)
  exact ⟨(shift b (A.lift x), b), ⟨hb.mem_Z hx, hb.label (A.base_core hx)⟩,
    shift_cancel _ _⟩

/-- The actual lifted finite tree. -/
def upperSpine (A : Arms (Option ι)) (F : Finset ι) := A.lift '' A.spine F

theorem upperSpine_Y (A : Arms (Option ι)) (F : Finset ι) : A.upperSpine F ⊆ A.Y := by
  rintro _ ⟨x, hx, rfl⟩
  exact A.lift_base hx.1

theorem upperSpine_compact (A : Arms (Option ι)) (F : Finset ι) :
    IsCompact (A.upperSpine F) :=
  (A.spine_compact F).image_of_continuousOn (A.lift_spine F)

theorem upperSpine_connected (A : Arms (Option ι)) (F : Finset ι) :
    IsConnected (A.upperSpine F) :=
  (A.spine_path F).isConnected.image _ (A.lift_spine F)

end Arms

end

end TopologyByExample.PlaneFixed
