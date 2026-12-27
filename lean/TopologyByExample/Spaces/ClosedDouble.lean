/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Paracompact
public import TopologyByExample.Theorems.Refinements

/-!
# Doubling a closed set

Identify two copies of a space off a closed set. Each sheet is open and
projects homeomorphically onto the original space. Paracompactness and
the existence of a Gδ diagonal pass to the double. The open cover by the
two sheets obstructs subparacompactness whenever the doubled set is not Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

noncomputable section
namespace TopologyByExample.ClosedDouble

variable {Y : Type*} {B : Set Y}

/-- Points of the double of a set. The two labels coincide off the doubled set. -/
@[ext]
structure Point (B : Set Y) where
  /-- The projection to the original space. -/
  base : Y
  /-- The label, normalised off the doubled set. -/
  side : Bool
  /-- Off the doubled set there is only one point over each base point. -/
  outside : base ∉ B → side = false

open Classical in
/-- The inclusion of one copy of the original space. -/
def chart (B : Set Y) (b : Bool) (y : Y) : Point B :=
  ⟨y, if y ∈ B then b else false, fun h ↦ ite_eq_right h⟩

@[simp] theorem base_chart (b : Bool) (y : Y) : (chart B b y).base = y := rfl

@[simp] theorem chart_base (x : Point B) : chart B x.side x.base = x := by
  classical
  ext
  · rfl
  · exact ite_eq_left_iff.mpr fun h ↦ (x.outside h).symm

theorem chart_eq_of_notMem {y : Y} (hy : y ∉ B) (b c : Bool) : chart B b y = chart B c y := by
  simp [chart, hy]

/-- The image of one of the copies. -/
def sheet (B : Set Y) (b : Bool) : Set (Point B) := range (chart B b)

theorem mem_sheet (b : Bool) (y : Y) : chart B b y ∈ sheet B b := mem_range_self _

theorem chart_base_of_mem {b : Bool} {x : Point B} (h : x ∈ sheet B b) :
    chart B b x.base = x := by
  obtain ⟨y, rfl⟩ := h
  rfl

theorem chart_mem_sheet_iff {b c : Bool} {y : Y} :
    chart B b y ∈ sheet B c ↔ b = c ∨ y ∉ B := by
  constructor
  · intro h
    by_cases hy : y ∈ B
    · left
      simpa [chart, hy] using congrArg Point.side (chart_base_of_mem h).symm
    · exact Or.inr hy
  · rintro (rfl | hy)
    · exact mem_sheet _ _
    · rw [chart_eq_of_notMem hy b c]
      exact mem_sheet _ _

variable [TopologicalSpace Y]

instance : TopologicalSpace (Point B) where
  IsOpen u := ∀ b, IsOpen (chart B b ⁻¹' u)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hu hv b := (hu b).inter (hv b)
  isOpen_sUnion S hS b := by
    rw [preimage_sUnion]
    exact isOpen_iUnion fun s ↦ isOpen_iUnion fun hs ↦ hS s hs b

theorem continuous_chart (b : Bool) : Continuous (chart B b) :=
  continuous_def.mpr fun _ hu ↦ hu b

theorem continuous_base : Continuous (Point.base (B := B)) :=
  continuous_def.mpr fun _ hu _ ↦ hu

theorem isOpen_sheet (hB : IsClosed B) (b : Bool) : IsOpen (sheet B b) := by
  intro c
  by_cases h : c = b
  · convert isOpen_univ
    ext
    simp [chart_mem_sheet_iff, h]
  · convert hB.isOpen_compl
    ext
    simp [chart_mem_sheet_iff, h]

/-- The double of a closed set has a Gδ diagonal if the original space does. Points with the
same projection are equal exactly when they share a sheet. -/
theorem isGδ_diagonal (hB : IsClosed B) (hY : IsGδ (diagonal Y)) :
    IsGδ (diagonal (Point B)) := by
  have he : diagonal (Point B) = Prod.map Point.base Point.base ⁻¹' diagonal Y ∩
      ⋃ b, sheet B b ×ˢ sheet B b := by
    ext ⟨x, y⟩
    change x = y ↔ x.base = y.base ∧ _
    constructor
    · rintro rfl
      have h : x ∈ sheet B x.side := ⟨x.base, chart_base x⟩
      exact ⟨rfl, mem_iUnion.mpr ⟨_, h, h⟩⟩
    · rintro ⟨h, hxy⟩
      obtain ⟨b, hx, hy⟩ := mem_iUnion.mp hxy
      exact (chart_base_of_mem hx).symm.trans ((congrArg (chart B b) h).trans
        (chart_base_of_mem hy))
  rw [he]
  exact (hY.preimage (continuous_base.prodMap continuous_base)).inter
    (isOpen_iUnion fun b ↦ (isOpen_sheet hB b).prod (isOpen_sheet hB b)).isGδ

/-- A locally finite refinement on each copy gives one on the double. -/
theorem paracompactSpace [ParacompactSpace Y] (hB : IsClosed B) :
    ParacompactSpace (Point B) := by
  constructor
  intro ι u ho hc
  choose v hvo hvc hvf hvu using fun b ↦ precise_refinement (fun i ↦ chart B b ⁻¹' u i)
    (fun i ↦ (ho i).preimage (continuous_chart b)) (by rw [← preimage_iUnion, hc, preimage_univ])
  let w (b : Bool) (i : ι) := sheet B b ∩ Point.base ⁻¹' v b i
  have hwo (b : Bool) (i : ι) : IsOpen (w b i) :=
    (isOpen_sheet hB b).inter ((hvo b i).preimage continuous_base)
  have hwu (b : Bool) (i : ι) : w b i ⊆ u i := by
    intro x hx
    have hm : chart B b x.base ∈ u i := hvu b i hx.2
    rwa [chart_base_of_mem hx.1] at hm
  have hwf (b : Bool) : LocallyFinite (w b) :=
    ((hvf b).preimage_continuous continuous_base).subset fun _ ↦ inter_subset_right
  refine ⟨ι, fun i ↦ w false i ∪ w true i, fun i ↦ (hwo false i).union (hwo true i),
    ?_, ?_, fun i ↦ ⟨i, union_subset (hwu false i) (hwu true i)⟩⟩
  · refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp (hvc x.side) x.base
    have h : x ∈ w x.side i := ⟨⟨x.base, chart_base x⟩, hi⟩
    refine ⟨i, ?_⟩
    cases hx : x.side <;> rw [hx] at h
    · exact Or.inl h
    · exact Or.inr h
  · intro x
    obtain ⟨s, hs, hsf⟩ := hwf false x
    obtain ⟨t, ht, htf⟩ := hwf true x
    refine ⟨s ∩ t, Filter.inter_mem hs ht, (hsf.union htf).subset ?_⟩
    rintro i ⟨z, hz | hz, hzs, hzt⟩
    · exact Or.inl ⟨z, hz, hzs⟩
    · exact Or.inr ⟨z, hz, hzt⟩

/-- Order one refinements of the two sheets detect the doubled set as a Gδ. -/
theorem isGδ_of_subparacompactSpace (hB : IsClosed B) (h : SubparacompactSpace (Point B)) :
    IsGδ B := by
  have hc : ⋃₀ range (sheet B) = univ := by
    rw [sUnion_range]
    exact iUnion_eq_univ_iff.mpr fun x ↦ ⟨x.side, x.base, chart_base x⟩
  obtain ⟨V, hv, hone⟩ := h.refineCover (range (sheet B))
    (by rintro _ ⟨b, rfl⟩; exact isOpen_sheet hB b) hc
  let H (n : ℕ) (b : Bool) := ⋃₀ {v ∈ V n | ¬ v ⊆ sheet B (!b)}
  have ho (n : ℕ) (b : Bool) : IsOpen (H n b) :=
    isOpen_sUnion fun _ h ↦ (hv n).isOpen _ h.1
  have he : B = ⋂ n, ⋂ b, chart B b ⁻¹' H n b := by
    ext y
    simp only [mem_iInter, mem_preimage]
    constructor
    · intro hy n b
      obtain ⟨v, hvn, hyv⟩ := Refinements.member (hv n).cover (chart B b y)
      exact mem_sUnion.mpr ⟨v, ⟨hvn, fun hs ↦ by
        simpa [chart_mem_sheet_iff, hy] using hs hyv⟩, hyv⟩
    · intro hy
      by_contra hby
      obtain ⟨n, hn⟩ := hone (chart B false y)
      obtain ⟨u, ⟨hu, hut⟩, hyu⟩ := mem_sUnion.mp (hy n false)
      obtain ⟨v, ⟨hv', hvf⟩, hyv⟩ := mem_sUnion.mp (hy n true)
      rw [chart_eq_of_notMem hby true false] at hyv
      have huv : u = v := hn ⟨hu, hyu⟩ ⟨hv', hyv⟩
      subst v
      obtain ⟨_, ⟨b, rfl⟩, hs⟩ := (hv n).refines u hu
      cases b
      · exact hvf hs
      · exact hut hs
  rw [he]
  exact IsGδ.iInter fun n ↦ IsGδ.iInter_of_isOpen fun b ↦
    (ho n b).preimage (continuous_chart b)

end TopologyByExample.ClosedDouble
