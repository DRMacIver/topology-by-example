/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Fusion
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.Tactic.Choose

/-!
# Pasting cuts with fixed open sides

We isolate a condition on cuts which rules out analytic families of witnesses for
all binary colourings in a space connected after finite deletions of marks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- It suffices that each mark be clopen-separable from all sufficiently late ones.
Taking marks to be points allows finite repetition within a quasicomponent. -/
theorem splitMarks_of_eventually_separate {d : ℕ → Set Y}
    (h : ∀ i : ℕ, ∃ k : ℕ, ∀ j ≥ k, ∃ H : Set Y, IsClopen H ∧ d i ⊆ H ∧ d j ⊆ Hᶜ) :
    SplitMarks d := by
  classical
  choose k hk using h
  intro m
  let n := max m ((Finset.range m).sup k)
  refine ⟨n, le_max_left _ _, fun l ↦ ?_⟩
  have he (i) (hi : i ∈ Iio m) (j) (hj : j ∈ Ico n l) :=
    hk i j (le_trans (Finset.le_sup (f := k) (Finset.mem_range.mpr hi))
      ((le_max_right m _).trans hj.1))
  choose! H hc ha hb using he
  refine ⟨⋃ i ∈ Iio m, ⋂ j ∈ Ico n l, H i j, ?_, ?_, ?_⟩
  · exact (finite_Iio m).isClopen_biUnion fun i hi ↦
      (finite_Ico n l).isClopen_biInter fun j hj ↦ hc i hi j hj
  · intro i hi y hy
    exact mem_iUnion₂.mpr ⟨i, hi, mem_iInter₂.mpr fun j hj ↦ ha i hi j hj hy⟩
  · intro j hj hj' y hy hmem
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hmem
    exact hb i hi j ⟨hj, hj'⟩ hy (mem_iInter₂.mp hi' j ⟨hj, hj'⟩)

/-- A continuous coordinate separating the marks in a totally separated space suffices. -/
theorem splitMarks_of_coordinate {d : ℕ → Set Y} [TotallySeparatedSpace Z]
    {q : Y → Z} (hq : Continuous q) {t : ℕ → Z} (ht : Function.Injective t)
    (he : ∀ i, ∀ y ∈ d i, q y = t i) : SplitMarks d := by
  apply splitMarks_of_eventually_separate
  intro i
  refine ⟨i + 1, fun j hj ↦ ?_⟩
  obtain ⟨H, hc, hi, hj'⟩ := exists_isClopen_of_totally_separated
    (ht.ne (show i ≠ j by omega))
  exact ⟨q ⁻¹' H, hc.preimage hq, fun y hy ↦ show q y ∈ H by rwa [he i y hy],
    fun y hy ↦ show q y ∈ Hᶜ by rwa [he j y hy]⟩

/-- The two open sides common to all cuts under consideration. The diagonal
selection only has to be continuous on their common closed complement. -/
structure Frame (d : ℕ → X) where
  /-- Open part on the first side. -/
  left : Set X
  /-- Open part on the second side. -/
  right : Set X
  /-- The first anchor is open. -/
  left_open : IsOpen left
  /-- The second anchor is open. -/
  right_open : IsOpen right
  /-- A cut retains a point on the first side. -/
  left_ne : left.Nonempty
  /-- A cut retains a point on the second side. -/
  right_ne : right.Nonempty
  /-- The sides are disjoint. -/
  disjoint : Disjoint left right

/-- A pair of fixed open sides with only finitely many marks in each
remaining quasicomponent. -/
structure Anchors (d : ℕ → X) extends Frame d where
  /-- The marked points outside the two anchors can be separated in finite batches. -/
  split : SplitMarks (fun i ↦ {x : ↥(left ∪ right)ᶜ | x.val = d i})

variable {d : ℕ → X}

/-- Colourings of the countable list of marks. -/
abbrev Colouring := ℕ → Bool

/-- A cut with the given anchors, omitting only marked points of colour b. -/
def Frame.Allows (a : Frame d) (b : Bool) (c : Colouring) (U V : Set X) : Prop :=
  a.left ⊆ U ∧ a.right ⊆ V ∧ Disjoint U V ∧
    ∀ x ∉ U ∪ V, ∃ i, x = d i ∧ c i = b

namespace Anchors

/-- A relatively open decision made on the remaining region is open after adjoining
its fixed side, provided each individual decision misses the opposite anchor. -/
theorem paste_open {A B : Set X} (hA : IsOpen A)
    {U : Set (Z × X)} (hu : IsOpen U) (hb : ∀ z : Z, ∀ x ∈ B, (z, x) ∉ U)
    (f : ↥(A ∪ B)ᶜ → Z) (hf : Continuous f) :
    IsOpen (A ∪ {x | ∃ hx : x ∈ (A ∪ B)ᶜ, (f ⟨x, hx⟩, x) ∈ U}) := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  rcases hx with hx | ⟨h, hx⟩
  · exact ⟨A, subset_union_left, hA, hx⟩
  obtain ⟨W, hw, hwe⟩ := IsInducing.subtypeVal.isOpen_iff.mp
    (hu.preimage (hf.prodMk continuous_subtypeVal))
  let T := (fun y ↦ (f ⟨x, h⟩, y)) ⁻¹' U
  have ht : IsOpen T := hu.preimage (continuous_const.prodMk continuous_id)
  have hxw : (⟨x, h⟩ : ↥(A ∪ B)ᶜ) ∈ Subtype.val ⁻¹' W := by rw [hwe]; exact hx
  refine ⟨W ∩ T, ?_, hw.inter ht, hxw, hx⟩
  intro y hy
  by_cases hay : y ∈ A
  · exact Or.inl hay
  have hn : y ∈ (A ∪ B)ᶜ := fun h' ↦ hb _ _ (h'.resolve_left hay) hy.2
  refine Or.inr ⟨hn, ?_⟩
  have hw' : (⟨y, hn⟩ : ↥(A ∪ B)ᶜ) ∈ Subtype.val ⁻¹' W := hy.1
  rw [hwe] at hw'
  exact hw'

/-- A continuous spatial choice of anchored cuts must omit some point outside
any prescribed set whose deletion leaves the space preconnected. -/
theorem omitted [Nonempty Z] {A B : Set X} (ho : IsOpen A) (ho' : IsOpen B)
    (hne : A.Nonempty) (hne' : B.Nonempty)
    {U V : Set (Z × X)} (hu : IsOpen U) (hv : IsOpen V)
    (ha : ∀ z, A ⊆ {x | (z, x) ∈ U} ∧ B ⊆ {x | (z, x) ∈ V} ∧
      Disjoint {x | (z, x) ∈ U} {x | (z, x) ∈ V})
    (f : ↥(A ∪ B)ᶜ → Z) (hf : Continuous f)
    {F : Set X} (hm : F ⊆ (A ∪ B)ᶜ) (hx : IsPreconnected Fᶜ) :
    ∃ y : ↥(A ∪ B)ᶜ, y.val ∉ F ∧
      y.val ∉ {x | (f y, x) ∈ U} ∪ {x | (f y, x) ∈ V} := by
  let W := (A ∪ B)ᶜ
  let L := A ∪ {x | ∃ h : x ∈ W, (f ⟨x, h⟩, x) ∈ U}
  let R := B ∪ {x | ∃ h : x ∈ W, (f ⟨x, h⟩, x) ∈ V}
  have hl : IsOpen L := paste_open ho hu
    (fun z _ h h' ↦ disjoint_left.mp (ha z).2.2 h' ((ha z).2.1 h)) f hf
  have hr : IsOpen R := by
    have h := paste_open (B := A) ho' hv
      (fun z _ h h' ↦ disjoint_left.mp (ha z).2.2 ((ha z).1 h) h')
    rw [union_comm B A] at h
    exact h f hf
  by_contra! hn
  have hc : Fᶜ ⊆ L ∪ R := by
    intro x h
    by_cases e : x ∈ A ∪ B
    · exact e.imp (fun h ↦ Or.inl h) (fun h ↦ Or.inl h)
    exact (hn ⟨x, e⟩ h).imp (fun u ↦ Or.inr ⟨e, u⟩) (fun v ↦ Or.inr ⟨e, v⟩)
  obtain ⟨l, hll⟩ := hne
  obtain ⟨r, hrr⟩ := hne'
  obtain ⟨x, -, hL, hR⟩ := hx L R hl hr hc
    ⟨l, fun e ↦ hm e (Or.inl hll), Or.inl hll⟩ ⟨r, fun e ↦ hm e (Or.inr hrr), Or.inl hrr⟩
  rcases hL with h | ⟨h, h'⟩ <;> rcases hR with k | ⟨k, k'⟩
  · obtain ⟨z⟩ := ‹Nonempty Z›
    exact disjoint_left.mp (ha z).2.2 ((ha z).1 h) ((ha z).2.1 k)
  · exact k (Or.inl h)
  · exact h (Or.inr k)
  · exact disjoint_left.mp (ha (f ⟨x, h⟩)).2.2 h' k'

/-- Continuously parametrised cuts with common open sides can account for only
a meagre set of colourings. -/
theorem range_meagre (a : Anchors d) (b : Bool)
    (hx : ∀ F : Set X, F.Finite → F ⊆ range d → IsPreconnected Fᶜ)
    {p : (ℕ → ℕ) → Colouring} (hp : Continuous p)
    {U V : Set ((ℕ → ℕ) × X)} (hu : IsOpen U) (hv : IsOpen V)
    (ha : ∀ z, a.Allows b (p z) {x | (z, x) ∈ U} {x | (z, x) ∈ V}) :
    IsMeagre (range p) := by
  by_contra hn
  obtain ⟨f, m, hf, hh⟩ := Fusion.continuous_choice a.split hp hn (!b)
  let W := (a.left ∪ a.right)ᶜ
  let F := (d '' Iio m) ∩ W
  obtain ⟨y, hy, hm⟩ := omitted a.left_open a.right_open a.left_ne a.right_ne
    hu hv (fun z ↦ ⟨(ha z).1, (ha z).2.1, (ha z).2.2.1⟩) f hf
    (show F ⊆ W from inter_subset_right)
    (hx F (((finite_Iio m).image d).inter_of_left W)
      (fun _ e ↦ image_subset_range _ _ e.1))
  obtain ⟨i, hi, hi'⟩ := (ha (f y)).2.2.2 y.val hm
  have hmi : m ≤ i := le_of_not_gt fun him ↦ hy ⟨⟨i, him, hi.symm⟩, y.property⟩
  have he := (hh i hmi y hi).symm.trans hi'
  cases b <;> contradiction

end Anchors
end TopologyByExample.LiphamComplexity
