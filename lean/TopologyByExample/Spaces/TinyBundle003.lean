/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.Normed.Module.RCLike.Real
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.DenseEmbedding
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.KannanHausdorff
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.MADLabelled
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle005

/-!
# `TopologyByExample.Spaces.TinyBundle003`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.KannanConvergence
section _Consolidated_001

/-!
# Local constancy on trees with incomparable ultrafilters

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

open Space

/-- Only one child of y lies below a given proper descendant. -/
theorem unique_child {d e : D} {y z : Node} (h : d :: y <:+ z) (k : e :: y <:+ z) :
    d = e := by
  rcases List.suffix_or_suffix_of_suffix h k with h' | h'
  · exact (List.cons.inj (h'.eq_of_length rfl)).1
  exact (List.cons.inj (h'.eq_of_length rfl)).1.symm

/-- Read the first letter beyond a node in its layer. -/
def project (i : ℤ) (y : Node) (p : Space) : D :=
  Classical.epsilon fun d ↦ ∃ z, p = pt i z ∧ d :: y <:+ z

theorem project_eq {i : ℤ} {y z : Node} {d : D} (h : d :: y <:+ z) :
    project i y (pt i z) = d := by
  have hp : ∃ e : D, ∃ w, pt i z = pt i w ∧ e :: y <:+ w := ⟨d, z, rfl, h⟩
  obtain ⟨w, he, hw⟩ := Classical.epsilon_spec hp
  rw [← (pt.inj he).2] at hw
  exact unique_child hw h

/-- On its own layer every tree-open set is the trace of an open set. -/
theorem trace_open (i : ℤ) (A : Set Node) (ha : TreeOpen i A) :
    ∃ U : Set Space, IsOpen U ∧ ∀ x, pt i x ∈ U ↔ x ∈ A := by
  let U : Set Space := {p | match p with
    | pt j x => if j = i then x ∈ A else j % 2 = 1
    | _ => False}
  have hh (j : ℤ) (x : Node) : pt j x ∈ U ↔ if j = i then x ∈ A else j % 2 = 1 := Iff.rfl
  refine ⟨U, open_iff.mpr ⟨?_, ?_, False.elim, False.elim⟩, fun x ↦ by simp [hh]⟩
  · intro j x hx
    by_cases he : j = i
    · subst i
      simpa only [hh, ↓reduceIte] using ha x (by simpa only [hh, ↓reduceIte] using hx)
    exact Eventually.of_forall fun d ↦ by simpa [hh, he] using hx
  intro j hj x _ hx s
  have he : j = i := by
    by_contra hn
    simp [hh, hn, hj] at hx
  apply Eventually.of_forall
  intro b z _
  rw [hh]
  unfold adj
  split <;> split <;> omega

/-- Neighbourhoods in a layer may prescribe any large set of child letters. -/
theorem test_child (i : ℤ) (x : Node) {S : Set D} (hs : S ∈ u i x) :
    ∀ᶠ p in 𝓝 (pt i x), p ∈ layer i → p ≠ pt i x → project i x p ∈ S := by
  let A := insert x (flare x (· ∈ S))
  have ha : TreeOpen i A := by
    rintro y (hy | hy)
    · subst y
      exact (show ∀ᶠ d in (u i x : Filter D), d ∈ S from hs).mono
          fun d hd ↦ Or.inr ⟨d, hd, by rfl⟩
    exact ((flare_open i _ _ y hy)).mono fun _ h ↦ Or.inr h
  obtain ⟨U, ho, hU⟩ := trace_open _ _ ha
  filter_upwards [ho.mem_nhds ((hU x).mpr (mem_insert _ _))] with p hp
  rintro ⟨z, rfl⟩ hn
  rcases (hU _).mp hp with rfl | ⟨d, hd, h⟩
  · exact (hn rfl).elim
  rw [project_eq h]
  exact hd

/-- Along a tree's immediate children the assigned ultrafilter converges. -/
theorem child_tendsto (i : ℤ) (x : Node) :
    Tendsto (fun d ↦ pt i (d :: x)) (u i x : Filter D) (𝓝 (pt i x)) := by
  apply tendsto_nhds.mpr
  exact fun _ ho h ↦ (open_iff.mp ho).tree i x h

/-- A moved point whose nearby children map into the target layer has
ultrafilter-many children with exactly the same image. -/
theorem constant_children {f : Space → Space} (hf : Continuous f)
    {i j : ℤ} {x y : Node} (he : f (pt i x) = pt j y) (hn : pt i x ≠ pt j y)
    (h : ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) ∈ layer j) :
    ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) = pt j y := by
  by_contra ha
  have hb : ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) ≠ pt j y :=
    Ultrafilter.compl_mem_iff_notMem.mpr ha
  apply u_ne hn (fun d ↦ project j y (f (pt i (d :: x))))
  apply Ultrafilter.eq_of_le
  intro S hs
  have ht := (hf.tendsto _).comp (child_tendsto i x)
  rw [he] at ht
  apply Ultrafilter.mem_map.mpr
  filter_upwards [h, hb, ht.eventually (test_child j y hs)] with d hd hd' h'
  exact h' hd hd'

/-- No sequence of letters converges along one of the free ultrafilters. -/
private theorem no_sequence (i : ℤ) (x : Node) (g : ℕ → D)
    (hg : Tendsto g atTop (u i x : Filter D)) : False := by
  have ht : Tendsto (fun n ↦ (g n).1) atTop atTop :=
    tendsto_atTop.2 fun n ↦ (hg.eventually (late i x n)).mono fun _ hn ↦ hn.le
  obtain ⟨φ, hφ, hm⟩ := strictMono_subseq_of_tendsto_atTop ht
  let B := range fun n : ℕ ↦ g (φ (2 * n))
  by_cases hb : B ∈ u i x
  · obtain ⟨n, hn⟩ := eventually_atTop.1 ((hg.comp hφ.tendsto_atTop).eventually
      (show ∀ᶠ a in (u i x : Filter D), a ∈ B from hb))
    obtain ⟨k, hk⟩ := hn (2 * n + 1) (by omega)
    have he : 2 * k = 2 * n + 1 := hm.injective (congrArg Prod.fst hk)
    omega
  obtain ⟨n, hn⟩ := eventually_atTop.1 ((hg.comp hφ.tendsto_atTop).eventually
    (show ∀ᶠ a in (u i x : Filter D), a ∉ B from Ultrafilter.compl_mem_iff_notMem.mpr hb))
  exact hn (2 * n) (by omega) (mem_range_self n)

/-- A sequence avoiding a point cannot converge to it from its own layer. -/
theorem no_layer_limit {i : ℤ} {x : Node} (g : ℕ → Space)
    (hg : Tendsto g atTop (𝓝 (pt i x))) (hs : ∀ n, g n ∈ layer i)
    (hn : ∀ n, g n ≠ pt i x) : False := by
  apply no_sequence i x (project i x ∘ g)
  intro S hS
  exact (hg.eventually (test_child i x hS)).mono fun n h ↦ h (hs n) (hn n)

end TopologyByExample.Kannan
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.SolomonMaximality
section _Consolidated_002

/-!
# Consequences of maximality in Solomon's construction

Containing an entire middle fibre forces an open set's isolated trace to contain
an ordinary deleted neighbourhood of the level. No continuity is asserted for
the inclusion of the usual interval into the isolated stratum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter
open TopologyByExample.SolomonSystem.Space

namespace TopologyByExample.Solomon

/-- The isolated trace, viewed in the usual real line. -/
def trace (U : Set SolomonScattered) : Set ℝ :=
  (fun x : SolomonInterval ↦ (x : ℝ)) '' (isolated ⁻¹' U)

/-- Membership of an interval point in the real trace. -/
@[simp] theorem mem_trace {U : Set SolomonScattered} {x : SolomonInterval} :
    (x : ℝ) ∈ trace U ↔ isolated x ∈ U := by
  constructor
  · rintro ⟨y, hy, hyx⟩
    exact Subtype.ext hyx ▸ hy
  · intro hx
    exact ⟨x, hx, rfl⟩

/-- The trace lies in the isolated interval. -/
theorem trace_subset (U : Set SolomonScattered) : trace U ⊆ Ioo 0 1 := by
  rintro x ⟨y, _, rfl⟩
  exact y.property

/-- The trace of a complement is the relative complement in the isolated interval. -/
theorem trace_compl (U : Set SolomonScattered) : trace Uᶜ = Ioo 0 1 \ trace U := by
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact ⟨y.property, fun h ↦ hy (mem_trace.mp h)⟩
  · rintro ⟨hxI, hxU⟩
    exact ⟨⟨x, hxI⟩, fun h ↦ hxU (mem_trace.mpr h), rfl⟩

/-- Openness at a middle point gives a cofinite subset of its real support. -/
theorem finite_support_diff_trace {U : Set SolomonScattered} (hU : IsOpen U)
    {a : Middle} (ha : middle a ∈ U) : (realSupport a.1 a.2 \ trace U).Finite := by
  apply ((hU.1 a ha).image (fun x : SolomonInterval ↦ (x : ℝ))).subset
  intro x hx
  have hxI := (family_leftSequence a.2.property).support_bounds.1 hx.1
  refine ⟨⟨x, hxI⟩, ⟨hx.1, ?_⟩, rfl⟩
  exact fun h ↦ hx.2 (mem_trace.mpr h)

/-- A set approaching a level from below contains a permitted increasing sequence. -/
theorem exists_leftSequence_subset {r : SolomonInterval} {B : Set ℝ}
    (hB : ∀ a < (r : ℝ), ∃ x ∈ B, a < x ∧ x < r) :
    ∃ s, LeftSequence r s ∧ s ⊆ B := by
  let l : ℝ := r - min (r : ℝ) (1 - r)
  have hl : l < r := by
    have hm : 0 < min (r : ℝ) (1 - r) := lt_min r.property.1 (sub_pos.mpr r.property.2)
    dsimp [l]
    linarith
  let C : Set ℝ := B ∩ Ioo l r
  have hne : C.Nonempty := by
    obtain ⟨x, hx, hlx, hxr⟩ := hB l hl
    exact ⟨x, hx, hlx, hxr⟩
  have hlub : IsLUB C (r : ℝ) := by
    constructor
    · exact fun x hx ↦ hx.2.2.le
    · intro b hb
      by_contra hbr
      obtain ⟨x, hxB, hmax, hxr⟩ := hB (max l b) (max_lt hl (lt_of_not_ge hbr))
      have hxC : x ∈ C := ⟨hxB, (le_max_left _ _).trans_lt hmax, hxr⟩
      exact (not_lt_of_ge (hb hxC)) ((le_max_right _ _).trans_lt hmax)
  obtain ⟨u, hu, _, hut, huC⟩ := hlub.exists_seq_strictMono_tendsto_of_notMem
    (fun h ↦ (lt_irrefl (r : ℝ)) h.2.2) hne
  exact ⟨range u, ⟨u, hu, fun n ↦ (huC n).2, hut, rfl⟩,
    by rintro x ⟨n, rfl⟩; exact (huC n).1⟩

/-- Containing the full middle fibre forces a left interval into the isolated trace. -/
theorem exists_left_interval_subset_trace {U : Set SolomonScattered} (hU : IsOpen U)
    (r : SolomonInterval) (hf : ∀ s : family r, middle (d := system) ⟨r, s⟩ ∈ U) :
    ∃ l : ℝ, l < r ∧ Ioo l (r : ℝ) ⊆ trace U := by
  by_contra hn
  have hbad : ∀ l < (r : ℝ), ∃ x ∈ (trace U)ᶜ, l < x ∧ x < r := by
    intro l hl
    have hnot : ¬ Ioo l (r : ℝ) ⊆ trace U := fun h ↦ hn ⟨l, hl, h⟩
    obtain ⟨x, hx, hxU⟩ := not_subset.mp hnot
    exact ⟨x, hxU, hx⟩
  obtain ⟨s, hs, hsB⟩ := exists_leftSequence_subset hbad
  obtain ⟨t, ht, hts⟩ := family_meets hs
  have hfin := finite_support_diff_trace hU (hf ⟨t, ht⟩)
  apply hts
  apply hfin.subset
  intro x hx
  exact ⟨Or.inl hx.1, hsB hx.2⟩

/-- Reflection interchanges the two sides of its level. -/
@[simp] theorem reflect_reflect (r x : ℝ) : reflect r (reflect r x) = x := by
  dsimp [reflect]
  ring

/-- The full middle fibre also forces a right interval into the isolated trace. -/
theorem exists_right_interval_subset_trace {U : Set SolomonScattered} (hU : IsOpen U)
    (r : SolomonInterval) (hf : ∀ s : family r, middle (d := system) ⟨r, s⟩ ∈ U) :
    ∃ b : ℝ, (r : ℝ) < b ∧ Ioo (r : ℝ) b ⊆ trace U := by
  by_contra hn
  have hbad : ∀ l < (r : ℝ),
      ∃ x ∈ {x | reflect r x ∉ trace U}, l < x ∧ x < r := by
    intro l hl
    have hnot : ¬ Ioo (r : ℝ) (2 * r - l) ⊆ trace U :=
      fun h ↦ hn ⟨2 * r - l, by linarith, h⟩
    obtain ⟨x, hx, hxU⟩ := not_subset.mp hnot
    refine ⟨reflect r x, by simpa using hxU, ?_, ?_⟩ <;> dsimp [reflect] <;> linarith [hx.1, hx.2]
  obtain ⟨s, hs, hsB⟩ := exists_leftSequence_subset hbad
  obtain ⟨t, ht, hts⟩ := family_meets hs
  have hfin := finite_support_diff_trace hU (hf ⟨t, ht⟩)
  apply hts.image (reflect_injective r).injOn
  apply hfin.subset
  rintro x ⟨y, hy, rfl⟩
  exact ⟨Or.inr ⟨y, hy.1, rfl⟩, hsB hy.2⟩

/-- A whole middle fibre forces a genuinely deleted ordinary neighbourhood into the trace. -/
theorem exists_deleted_interval_subset_trace {U : Set SolomonScattered} (hU : IsOpen U)
    (r : SolomonInterval) (hf : ∀ s : family r, middle (d := system) ⟨r, s⟩ ∈ U) :
    ∃ l b : ℝ, l < r ∧ (r : ℝ) < b ∧ Ioo l b \ {(r : ℝ)} ⊆ trace U := by
  obtain ⟨l, hl, hlU⟩ := exists_left_interval_subset_trace hU r hf
  obtain ⟨b, hb, hbU⟩ := exists_right_interval_subset_trace hU r hf
  refine ⟨l, b, hl, hb, ?_⟩
  intro x hx
  rcases lt_or_gt_of_ne hx.2 with hxr | hrx
  · exact hlU ⟨hx.1.1, hxr⟩
  · exact hbU ⟨hrx, hx.1.2⟩

/-- A full middle fibre puts its level in the closure of the ordinary trace's interior. -/
theorem mem_closure_interior_trace {U : Set SolomonScattered} (hU : IsOpen U)
    (r : SolomonInterval) (hf : ∀ s : family r, middle (d := system) ⟨r, s⟩ ∈ U) :
    (r : ℝ) ∈ closure (interior (trace U)) := by
  obtain ⟨l, hl, hlU⟩ := exists_left_interval_subset_trace hU r hf
  apply closure_mono (interior_maximal hlU isOpen_Ioo)
  rw [closure_Ioo hl.ne]
  exact ⟨hl.le, le_rfl⟩

end TopologyByExample.Solomon
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.VanDouwenTopology
section _Consolidated_003

/-!
# The topology of van Douwen's countable space

For each member of the labelled maximal almost-disjoint family, every subset
together with the assigned limit is declared closed. Their complements
generate the topology on the actual carrier of natural numbers. The family
members converge along their cofinite filters, so adjoining their assigned
limits produces compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.VanDouwen

open MADSlicing

/-- The countable carrier equipped below with the topology of a labelled family. -/
def Space (_d : LabelledFamily) := ℕ

/-- Complements of subsets of family members with their assigned limit adjoined. -/
def subbasis (d : LabelledFamily) : Set (Set (Space d)) :=
  {U | ∃ A ∈ d.family, ∃ B ⊆ A, U = (insert (d.label A) B)ᶜ}

instance (d : LabelledFamily) : TopologicalSpace (Space d) := generateFrom (subbasis d)

/-- Every prescribed subset with its assigned limit is closed. -/
theorem isClosed_insert_label (d : LabelledFamily) {A B : Set ℕ}
    (hA : A ∈ d.family) (hB : B ⊆ A) :
    IsClosed (insert (d.label A) B : Set (Space d)) := by
  apply isOpen_compl_iff.mp
  exact isOpen_generateFrom_of_mem ⟨A, hA, B, hB, rfl⟩

/-- Surjectivity of the labels makes every singleton closed. -/
instance (d : LabelledFamily) : T1Space (Space d) := by
  constructor
  intro x
  obtain ⟨A, hA, hL⟩ := d.label_surjective x
  convert isClosed_insert_label d hA (empty_subset A) using 1
  ext y
  rw [hL]
  exact ⟨Or.inl, fun h ↦ h.elim id False.elim⟩

/-- Each family member converges cofinally to its assigned limit. -/
theorem tendsto_member (d : LabelledFamily) {A : Set ℕ} (hA : A ∈ d.family) :
    Tendsto (fun x : A ↦ (x.val : Space d)) cofinite
      (@nhds (Space d) inferInstance (d.label A)) := by
  apply tendsto_nhds_generateFrom_iff.mpr
  rintro U ⟨C, hC, B, hB, rfl⟩ hx
  have hAC : A ≠ C := by
    intro h
    subst C
    exact hx (mem_insert _ _)
  have hfin : (A ∩ insert (d.label C) B).Finite := by
    apply ((d.maximal.finite_inter hA hC hAC).union (finite_singleton (d.label C))).subset
    rintro x ⟨hxA, hx⟩
    rcases hx with rfl | hx
    · exact Or.inr rfl
    · exact Or.inl ⟨hxA, hB hx⟩
  apply mem_cofinite.mpr
  apply (hfin.preimage Subtype.val_injective.injOn).subset
  intro x hx
  exact ⟨x.property, by simpa only [mem_compl_iff, mem_preimage, not_not] using hx⟩

/-- A family member with its assigned limit adjoined is compact. -/
theorem isCompact_insert_label (d : LabelledFamily) {A : Set ℕ} (hA : A ∈ d.family) :
    IsCompact (insert (d.label A) A : Set (Space d)) := by
  have h := @Tendsto.isCompact_insert_range_of_cofinite (Space d) A inferInstance
    (fun x : A ↦ x.val) (d.label A) (tendsto_member d hA)
  convert h using 1
  ext x
  constructor
  · rintro (hx | hx)
    · exact Or.inl hx
    · exact Or.inr ⟨⟨x, hx⟩, rfl⟩
  · rintro (hx | ⟨y, rfl⟩)
    · exact Or.inl hx
    · exact Or.inr y.property

/-- The union of finitely many whole family members and their labels. -/
def hull (d : LabelledFamily) (F : Set (Set ℕ)) : Set (Space d) :=
  ⋃ A ∈ F, insert (d.label A) A

/-- A finite family hull is compact. -/
theorem isCompact_hull (d : LabelledFamily) {F : Set (Set ℕ)}
    (hF : F.Finite) (hFA : F ⊆ d.family) : IsCompact (hull d F) :=
  hF.isCompact_biUnion (fun _ hA ↦ isCompact_insert_label d (hFA hA))

/-- Enlarging the finite family enlarges its hull. -/
theorem hull_mono (d : LabelledFamily) {F G : Set (Set ℕ)} (hFG : F ⊆ G) :
    hull d F ⊆ hull d G := by
  rintro x hx
  obtain ⟨A, hA, hx⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨A, hFG hA, hx⟩

/-- The complement of each nonempty open set lies in a finite family hull. -/
theorem exists_finite_hull_of_isOpen (d : LabelledFamily) {U : Set (Space d)}
    (hU : IsOpen U) {x : Space d} (hx : x ∈ U) :
    ∃ F : Set (Set ℕ), F.Finite ∧ F ⊆ d.family ∧ Uᶜ ⊆ hull d F := by
  induction hU with
  | basic U hU =>
    obtain ⟨A, hA, B, hB, rfl⟩ := hU
    refine ⟨{A}, finite_singleton _, singleton_subset_iff.mpr hA, ?_⟩
    intro y hy
    apply mem_iUnion₂.mpr
    refine ⟨A, mem_singleton A, ?_⟩
    exact insert_subset_insert hB (not_not.mp hy)
  | univ => exact ⟨∅, finite_empty, empty_subset _, by simp⟩
  | inter U V _ _ ihU ihV =>
    obtain ⟨F, hF, hFA, hUF⟩ := ihU hx.1
    obtain ⟨G, hG, hGA, hVG⟩ := ihV hx.2
    refine ⟨F ∪ G, hF.union hG, union_subset hFA hGA, ?_⟩
    intro y hy
    rcases not_and_or.mp hy with hy | hy
    · exact hull_mono d subset_union_left (hUF hy)
    · exact hull_mono d subset_union_right (hVG hy)
  | sUnion S _ ih =>
    obtain ⟨V, hV, hxV⟩ := hx
    obtain ⟨F, hF, hFA, hVF⟩ := ih V hV hxV
    exact ⟨F, hF, hFA, fun y hy ↦ hVF (fun hyV ↦ hy ⟨V, hV, hyV⟩)⟩

end TopologyByExample.VanDouwen
end
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.BernsteinPlane
section _Consolidated_004

/-!
# The exact plane construction of Bernstein's connected set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Cardinal Topology TopologicalSpace
namespace TopologyByExample.BernsteinPlane

/-- Nondegenerate closed connected subsets of the Euclidean plane. -/
abbrev ClosedConnected :=
  {C : Set (ℝ × ℝ) // IsClosed C ∧ IsPreconnected C ∧ C.Nontrivial}

/-- Every member of the enumerated family has cardinality continuum. -/
theorem cardinal_member (C : ClosedConnected) : #C.val = continuum := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨x, hx, y, hy, hxy⟩ := C.property.2.2
  let : PreconnectedSpace C.val := Subtype.preconnectedSpace C.property.2.1
  let f : C.val → ℝ := fun z ↦ dist z.val x
  have hf : Continuous f := continuous_subtypeVal.dist continuous_const
  have hd : 0 < dist y x := dist_pos.mpr hxy.symm
  have hx' : 0 ∈ range f := ⟨⟨x, hx⟩, dist_self x⟩
  have hy' : dist y x ∈ range f := ⟨⟨y, hy⟩, rfl⟩
  have hi := (isPreconnected_range hf).Icc_subset hx' hy'
  have hc : continuum ≤ #(range f) :=
    (mk_Icc_real hd).symm ▸ mk_le_mk_of_subset hi
  exact hc.trans mk_range_le

/-- Countable basis coding bounds the number of closed connected plane subsets. -/
theorem cardinal_family_le : #ClosedConnected ≤ continuum := by
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis (ℝ × ℝ)
  let : Countable B := hBc.to_subtype
  let code : ClosedConnected → Set B := fun C ↦ {b | (b : Set (ℝ × ℝ)) ⊆ C.valᶜ}
  have hi : Function.Injective code := by
    intro C D he
    apply Subtype.ext
    apply compl_injective
    apply hB.eq_of_forall_subset_iff C.property.1.isOpen_compl D.property.1.isOpen_compl
    intro U hU
    exact Set.ext_iff.mp he ⟨U, hU⟩
  calc
    #ClosedConnected ≤ #(Set B) := mk_le_of_injective hi
    _ = 2 ^ #B := mk_set
    _ ≤ 2 ^ aleph0 := power_le_power_left two_ne_zero mk_le_aleph0
    _ = continuum := two_power_aleph0

/-- A vertical line is a member of the enumerated family. -/
def vertical (r : ℝ) : ClosedConnected :=
  ⟨{p | p.1 = r}, isClosed_eq continuous_fst continuous_const, by
    have he : {p : ℝ × ℝ | p.1 = r} = range (fun t : ℝ ↦ (r, t)) := by
      ext p
      simp only [mem_ofPred_eq, mem_range]
      aesop
    rw [he]
    exact isPreconnected_range (continuous_const.prodMk continuous_id),
    ⟨(r, 0), rfl, (r, 1), rfl, by simp⟩⟩

/-- Distinct real numbers determine distinct vertical lines. -/
theorem vertical_injective : Function.Injective vertical := by
  intro r s he
  have h : (r, (0 : ℝ)) ∈ (vertical s).val := by rw [← he]; rfl
  exact h

/-- The closed connected nondegenerate plane subsets form a continuum-sized family. -/
theorem cardinal_family : #ClosedConnected = continuum := by
  apply le_antisymm cardinal_family_le
  simpa only [mk_real] using mk_le_of_injective vertical_injective

/-- A bijective continuum-length enumeration, with no repetitions. -/
def enumeration : BernsteinRecursion.Index ≃ ClosedConnected :=
  (Cardinal.eq.mp (BernsteinRecursion.cardinal_index.trans cardinal_family.symm)).some

/-- The source recursion with both fresh points chosen inside the meagre reservoir. -/
def pairs : BernsteinRecursion.Index → (ℝ × ℝ) × (ℝ × ℝ) :=
  BernsteinRecursion.pairs
    (fun a ↦ (enumeration a).val ∩ BernsteinMeagreReservoir.planeReservoir)
    (fun a ↦ BernsteinMeagreReservoir.cardinal_inter_continuum (enumeration a))

/-- The selected pairs satisfy the unrestricted source recursion's fresh-point conditions. -/
theorem pairs_source_spec (a : BernsteinRecursion.Index) :
    (pairs a).1 ∈ (enumeration a).val ∧ (pairs a).2 ∈ (enumeration a).val ∧
      (pairs a).1 ≠ (pairs a).2 ∧ ∀ b < a,
        (pairs a).1 ≠ (pairs b).1 ∧ (pairs a).1 ≠ (pairs b).2 ∧
        (pairs a).2 ≠ (pairs b).1 ∧ (pairs a).2 ≠ (pairs b).2 := by
  have h := BernsteinRecursion.pairs_spec _
    (fun a ↦ BernsteinMeagreReservoir.cardinal_inter_continuum (enumeration a)) a
  exact ⟨h.1.1, h.2.1.1, h.2.2⟩

/-- The first-coordinate range of the paired recursion. -/
def carrier : Set (ℝ × ℝ) := range (fun a ↦ (pairs a).1)

/-- Every nondegenerate closed connected plane set meets the chosen subset. -/
theorem meets (C : ClosedConnected) : (C.val ∩ carrier).Nonempty := by
  obtain ⟨a, rfl⟩ := enumeration.surjective C
  exact ⟨(pairs a).1, (BernsteinRecursion.pairs_spec
    (fun a ↦ (enumeration a).val ∩ BernsteinMeagreReservoir.planeReservoir)
    (fun a ↦ BernsteinMeagreReservoir.cardinal_inter_continuum (enumeration a)) a).1.1,
    mem_range_self a⟩

/-- Every nondegenerate closed connected plane set also meets the complement. -/
theorem meets_compl (C : ClosedConnected) : (C.val ∩ carrierᶜ).Nonempty := by
  obtain ⟨a, rfl⟩ := enumeration.surjective C
  refine ⟨(pairs a).2, (BernsteinRecursion.pairs_spec
    (fun a ↦ (enumeration a).val ∩ BernsteinMeagreReservoir.planeReservoir)
    (fun a ↦ BernsteinMeagreReservoir.cardinal_inter_continuum (enumeration a)) a).2.1.1, ?_⟩
  intro hx
  exact (BernsteinRecursion.disjoint_ranges _ _).le_bot ⟨hx, mem_range_self a⟩

/-- Meeting every nondegenerate closed connected plane set implies density. -/
theorem dense_of_meets {S : Set (ℝ × ℝ)}
    (hS : ∀ C : ClosedConnected, (C.val ∩ S).Nonempty) : Dense S := by
  refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
  obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hU x hx
  have hh : 0 < r / 2 := half_pos hr
  obtain ⟨y, hy⟩ := (NormedSpace.sphere_nonempty
    (x := x) (r := r / 2)).mpr hh.le
  have hxy : x ≠ y := by
    intro he
    subst y
    have hz : (0 : ℝ) = r / 2 := by simpa using hy
    linarith
  have hn : (Metric.closedBall x (r / 2)).Nontrivial :=
    ⟨x, Metric.mem_closedBall_self hh.le, y, Metric.sphere_subset_closedBall hy, hxy⟩
  obtain ⟨z, hz, hzs⟩ := hS ⟨Metric.closedBall x (r / 2),
    Metric.isClosed_closedBall, Metric.isPreconnected_closedBall, hn⟩
  exact ⟨z, hsub ((Metric.closedBall_subset_ball (half_lt_self hr)) hz), hzs⟩

/-- The chosen subset is dense in the plane. -/
theorem dense_carrier : Dense carrier := dense_of_meets meets

/-- The complement of the chosen subset is dense in the plane. -/
theorem dense_compl_carrier : Dense carrierᶜ := dense_of_meets meets_compl

/-- Compact subsets have empty interior in the chosen subspace. -/
theorem interior_compact_eq_empty {K : Set carrier} (hK : IsCompact K) :
    interior K = ∅ := by
  apply dense_carrier.isDenseInducing_val.interior_compact_eq_empty _ hK
  simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using dense_compl_carrier

/-- No point of the chosen subspace has a compact neighbourhood. -/
theorem not_compact_mem_nhds (x : carrier) {K : Set carrier} (hK : IsCompact K) :
    K ∉ nhds x := by
  intro hx
  have hi := mem_interior_iff_mem_nhds.mpr hx
  rw [interior_compact_eq_empty hK] at hi
  exact hi

/-- The chosen subspace is not weakly locally compact. -/
theorem not_weakly_locally_compact : ¬ WeaklyLocallyCompactSpace carrier := by
  intro h
  let := h
  obtain ⟨x, _, hx⟩ := meets (vertical 0)
  obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds (⟨x, hx⟩ : carrier)
  exact not_compact_mem_nhds _ hK hKx

/-- The chosen subset has cardinality continuum. -/
theorem cardinal_carrier : #carrier = continuum :=
  (mk_range_eq _ (BernsteinRecursion.first_injective _ _)).trans
    BernsteinRecursion.cardinal_index

/-- A closed connected subset contained in the chosen set has at most one point. -/
theorem subsingleton_of_isClosed_of_isPreconnected {K : Set (ℝ × ℝ)}
    (hK : IsClosed K) (hc : IsPreconnected K) (hs : K ⊆ carrier) :
    K.Subsingleton := by
  by_contra hn
  have hnt : K.Nontrivial := Set.not_subsingleton_iff.mp hn
  obtain ⟨x, hx, hxc⟩ := meets_compl ⟨K, hK, hc, hnt⟩
  exact hxc (hs hx)

/-- Every compact connected subset of the chosen set has at most one point. -/
theorem subsingleton_of_isCompact_of_isPreconnected {K : Set (ℝ × ℝ)}
    (hK : IsCompact K) (hc : IsPreconnected K) (hs : K ⊆ carrier) :
    K.Subsingleton :=
  subsingleton_of_isClosed_of_isPreconnected hK.isClosed hc hs

/-- Every path in the chosen subset is constant. -/
theorem totally_path_disconnected : TotallyPathDisconnectedSpace carrier := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  let f : unitInterval → ℝ × ℝ := fun t ↦ (p t).val
  have hf : Continuous f := continuous_subtypeVal.comp p.continuous
  have hs : range f ⊆ carrier := by
    rintro z ⟨t, rfl⟩
    exact (p t).property
  have h := subsingleton_of_isCompact_of_isPreconnected
    (isCompact_range hf) (isPreconnected_range hf) hs
  apply Subtype.ext
  simpa [f] using h (mem_range_self (f := f) 0) (mem_range_self (f := f) 1)

/-- A disconnection of a dense subset yields a disjoint closed separator. -/
theorem exists_closed_separator {X : Type*} [TopologicalSpace X] {S : Set X}
    (hS : Dense S) (hn : ¬ IsPreconnected S) :
    ∃ F : Set X, IsClosed F ∧ Disjoint F S ∧ ¬ IsPreconnected Fᶜ := by
  classical
  simp only [IsPreconnected, not_forall] at hn
  obtain ⟨U, V, hn⟩ := hn
  push Not at hn
  obtain ⟨hU, hV, hcover, hSU, hSV, hempty⟩ := hn
  have hd : Disjoint U V := by
    apply Set.disjoint_left.mpr
    intro x hxU hxV
    obtain ⟨z, hz, hzS⟩ := hS.inter_open_nonempty (U ∩ V) (hU.inter hV)
      ⟨x, hxU, hxV⟩
    exact Set.notMem_empty z (hempty ▸ ⟨hzS, hz⟩)
  refine ⟨(U ∪ V)ᶜ, (hU.union hV).isClosed_compl, ?_, ?_⟩
  · exact Set.disjoint_left.mpr fun x hxF hxS ↦ hxF (hcover hxS)
  · rw [compl_compl]
    intro hc
    obtain ⟨x, hxS, hxU⟩ := hSU
    obtain ⟨y, hyS, hyV⟩ := hSV
    obtain ⟨z, _, hzU, hzV⟩ := hc U V hU hV Subset.rfl
      ⟨x, Or.inl hxU, hxU⟩ ⟨y, Or.inr hyV, hyV⟩
    exact Set.disjoint_left.mp hd hzU hzV

/-- Closed sets disjoint from the chosen set are totally disconnected. -/
theorem isTotallyDisconnected_of_closed_disjoint {F : Set (ℝ × ℝ)}
    (hF : IsClosed F) (hd : Disjoint F carrier) : IsTotallyDisconnected F := by
  intro K hKF hK
  by_contra hn
  have hnt : (closure K).Nontrivial :=
    (Set.not_subsingleton_iff.mp hn).mono subset_closure
  obtain ⟨x, hx, hxc⟩ := meets ⟨closure K, isClosed_closure, hK.closure, hnt⟩
  exact Set.disjoint_left.mp hd ((closure_minimal hKF hF) hx) hxc

/-- A failure of connectedness would give a closed totally disconnected plane separator. -/
theorem closed_totally_disconnected_separator_of_not_preconnected
    (hn : ¬ IsPreconnected carrier) :
    ∃ F : Set (ℝ × ℝ), IsClosed F ∧ IsTotallyDisconnected F ∧
      ¬ IsPreconnected Fᶜ := by
  obtain ⟨F, hF, hd, hc⟩ := exists_closed_separator dense_carrier hn
  exact ⟨F, hF, isTotallyDisconnected_of_closed_disjoint hF hd, hc⟩

/-- A plane subset meeting every nondegenerate closed connected set is preconnected. -/
theorem isPreconnected_of_meets {S : Set (ℝ × ℝ)}
    (hS : ∀ C : ClosedConnected, (C.val ∩ S).Nonempty) : IsPreconnected S := by
  intro U V hU hV hcover hSU hSV
  by_contra hempty
  have hd : Disjoint U V := by
    apply Set.disjoint_left.mpr
    intro x hxU hxV
    obtain ⟨z, hz, hzS⟩ := (dense_of_meets hS).inter_open_nonempty (U ∩ V)
      (hU.inter hV) ⟨x, hxU, hxV⟩
    exact hempty ⟨z, hzS, hz⟩
  obtain ⟨a, _, ha⟩ := hSU
  obtain ⟨b, _, hb⟩ := hSV
  obtain ⟨K, hK, hc, hnt, hsub⟩ := PlaneRectangle.exists_compact_connected_outside
    hU hV ⟨a, ha⟩ ⟨b, hb⟩ hd
  obtain ⟨x, hxK, hxS⟩ := hS ⟨K, hK.isClosed, hc, hnt⟩
  exact hsub hxK (hcover hxS)

/-- The exact paired-choice Bernstein subset of the plane is preconnected. -/
theorem isPreconnected_carrier : IsPreconnected carrier := isPreconnected_of_meets meets

/-- The complement of the chosen carrier is preconnected. -/
theorem isPreconnected_compl_carrier : IsPreconnected carrierᶜ :=
  isPreconnected_of_meets meets_compl

/-- The exact paired-choice Bernstein subset of the plane is connected. -/
theorem isConnected_carrier : IsConnected carrier := by
  obtain ⟨x, _, hx⟩ := meets (vertical 0)
  exact ⟨⟨x, hx⟩, isPreconnected_carrier⟩

/-- Intersections of the chosen set with open convex plane sets are preconnected. -/
theorem isPreconnected_inter_open_convex {O : Set (ℝ × ℝ)}
    (hO : IsOpen O) (hcO : Convex ℝ O) : IsPreconnected (carrier ∩ O) := by
  intro U V hU hV hcover hSU hSV
  by_contra hempty
  have hd : Disjoint (U ∩ O) (V ∩ O) := by
    apply Set.disjoint_left.mpr
    intro x hxU hxV
    obtain ⟨z, hz, hzS⟩ := dense_carrier.inter_open_nonempty ((U ∩ V) ∩ O)
      ((hU.inter hV).inter hO) ⟨x, ⟨hxU.1, hxV.1⟩, hxU.2⟩
    exact hempty ⟨z, ⟨hzS, hz.2⟩, hz.1⟩
  obtain ⟨a, haS, haU⟩ := hSU
  obtain ⟨b, hbS, hbV⟩ := hSV
  obtain ⟨K, hK, hc, hnt, hsub, hKO⟩ := PlaneRectangle.exists_compact_connected_outside_within
    (hU.inter hO) (hV.inter hO) ⟨a, haU, haS.2⟩ ⟨b, hbV, hbS.2⟩ hd
    hO hcO inter_subset_right inter_subset_right
  obtain ⟨x, hxK, hxS⟩ := meets ⟨K, hK.isClosed, hc, hnt⟩
  have hxO := hKO hxK
  rcases hcover ⟨hxS, hxO⟩ with hxU | hxV
  · exact hsub hxK (Or.inl ⟨hxU, hxO⟩)
  · exact hsub hxK (Or.inr ⟨hxV, hxO⟩)

/-- Every metric ball in the chosen subspace is preconnected. -/
theorem isPreconnected_ball (x : carrier) (r : ℝ) :
    IsPreconnected (Metric.ball x r) := by
  apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
  have he : ((↑) : carrier → ℝ × ℝ) '' Metric.ball x r =
      carrier ∩ Metric.ball x.val r := by
    ext z
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.property, hy⟩
    · rintro ⟨hz, hball⟩
      exact ⟨⟨z, hz⟩, hball, rfl⟩
  rw [he]
  exact isPreconnected_inter_open_convex Metric.isOpen_ball (convex_ball _ _)

/-- The chosen Bernstein subspace is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace carrier := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hU
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp hU
  exact ⟨Metric.ball x r, Metric.ball_mem_nhds x hr, isPreconnected_ball x r, hsub⟩

end TopologyByExample.BernsteinPlane
end

end _Consolidated_004
