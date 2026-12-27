/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.Submetrizable
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Tactic.TypeStar

/-!
# A non-Baire H-closed refinement of Cantor space

At each point retain the traces of the original neighbourhoods on a
countable dense set, together with the point itself. The countable set
is open and crowded and the uncountable remainder has no accumulation
point. Closures of refined neighbourhoods are still neighbourhoods for
the compact topology, which suffices for H-closedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CantorTraceRefinement

/-- The ordinary Cantor space. -/
abbrev C := ℕ → Bool

/-- A countable dense subset of Cantor space. -/
def D : Set C := range (denseSeq C)

private theorem dense_D : Dense D := denseRange_denseSeq C

/-- The points of the refined space. -/
structure Space where
  /-- The underlying binary sequence. -/
  val : C

open Space

instance : Nontrivial Space :=
  ⟨⟨fun _ ↦ false⟩, ⟨fun _ ↦ true⟩, fun h ↦ Bool.false_ne_true (congrArg (fun x ↦ x.val 0) h)⟩

instance : TopologicalSpace Space where
  IsOpen W := ∀ x ∈ W, ∃ U : Set C, IsOpen U ∧ x.val ∈ U ∧ val ⁻¹' (U ∩ D) ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter _ _ hv hw x hx := by
    obtain ⟨A, ha, hxA, hs⟩ := hv x hx.1
    obtain ⟨B, hb, hxB, ht⟩ := hw x hx.2
    exact ⟨A ∩ B, ha.inter hb, ⟨hxA, hxB⟩, fun _ hy ↦
      ⟨hs ⟨hy.1.1, hy.2⟩, ht ⟨hy.1.2, hy.2⟩⟩⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨W, hw, hm⟩ := mem_sUnion.mp hx
    obtain ⟨U, ho, hu, hs⟩ := h W hw x hm
    exact ⟨U, ho, hu, hs.trans (subset_sUnion_of_mem hw)⟩

private theorem continuous_val : Continuous val :=
  continuous_def.mpr fun U ho _ hx ↦ ⟨U, ho, hx, preimage_mono inter_subset_left⟩

private theorem val_injective : Function.Injective val :=
  fun ⟨_⟩ ⟨_⟩ h ↦ congrArg mk h

instance : T2Space Space := T2Space.of_injective_continuous val_injective continuous_val

/-- The original Cantor topology witnesses submetrizability. -/
theorem submetrizable : SubmetrizableSpace Space := by
  refine ⟨_, continuous_iff_le_induced.mp continuous_val, ?_⟩
  let : TopologicalSpace Space := induced val inferInstance
  exact (IsEmbedding.induced val_injective).metrizableSpace

private theorem isOpen_of_contains_D {W : Set Space} (h : val ⁻¹' D ⊆ W) : IsOpen W :=
  fun _ _ ↦ ⟨univ, isOpen_univ, trivial, (preimage_mono inter_subset_right).trans h⟩

private theorem mem_closure_of_trace {V : Set C} {W : Set Space} (hv : IsOpen V)
    (hs : val ⁻¹' (V ∩ D) ⊆ W) {x : Space} (hx : x.val ∈ V) : x ∈ closure W := by
  refine mem_closure_iff.mpr fun O ho hxO ↦ ?_
  obtain ⟨U, hu, hU, hsub⟩ := ho x hxO
  obtain ⟨y, ⟨hy, hy'⟩, hd⟩ := dense_D.inter_open_nonempty _ (hu.inter hv) ⟨x.val, hU, hx⟩
  exact ⟨mk y, hsub ⟨hy, hd⟩, hs ⟨hy', hd⟩⟩

/-- Closures of finitely many members of any open cover suffice. -/
theorem hClosed : HClosedSpace Space := by
  refine ⟨inferInstance, fun 𝒰 ho hc ↦ ?_⟩
  choose W hw hx using fun x : C ↦
    mem_sUnion.mp (hc.symm ▸ mem_univ (mk x) : mk x ∈ ⋃₀ 𝒰)
  choose V hv hm hs using fun x ↦ ho (W x) (hw x) _ (hx x)
  obtain ⟨s, ht⟩ := isCompact_univ.elim_finite_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  refine ⟨W '' (s : Set C), image_subset_iff.mpr (fun x _ ↦ hw x), s.finite_toSet.image _,
    fun x ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (ht (mem_univ x.val))
  exact ⟨W y, mem_image_of_mem _ hy, mem_closure_of_trace (hv y) (hs y) hxy⟩

/-- The countable set stays dense in the refinement. -/
theorem separable : SeparableSpace Space := by
  refine ⟨⟨val ⁻¹' D, (countable_range _).preimage val_injective, fun x ↦ ?_⟩⟩
  exact mem_closure_of_trace isOpen_univ (preimage_mono inter_subset_right) (mem_univ x.val)

private theorem no_isolated (x : Space) : ¬ IsOpen ({x} : Set Space) := by
  intro h
  obtain ⟨U, hu, hx, hs⟩ := h x rfl
  obtain ⟨s, V, hv, hsub⟩ := isOpen_pi_iff.mp hu x.val hx
  obtain ⟨i, hi⟩ := s.finite_toSet.exists_notMem
  let y := Function.update x.val i (!x.val i)
  have hy : y ∈ U := hsub fun j hj ↦ by
    have hji : j ≠ i := fun he ↦ hi (he ▸ hj)
    simpa [y, hji] using (hv j hj).2
  have hne : y ≠ x.val := by
    intro he
    have h' := congrFun he i
    simp [y] at h'
  obtain ⟨z, ⟨hz, hz'⟩, hd⟩ := dense_D.inter_open_nonempty _
    (hu.sdiff (isClosed_singleton (x := x.val))) ⟨y, hy, hne⟩
  exact hz' (congrArg val (show mk z = x from hs ⟨hz, hd⟩))

/-- The open countable set contains no isolated point, precluding the Baire property. -/
theorem not_baire : ¬ BaireSpace Space := by
  intro h
  let W (n : ℕ) := ({mk (denseSeq C n)} : Set Space)ᶜ
  have hd := h.baire_property W (fun _ ↦ isClosed_singleton.isOpen_compl)
    fun _ ↦ dense_compl_singleton_iff_not_open.mpr (no_isolated _)
  obtain ⟨x, hx, hm⟩ := hd.inter_open_nonempty _ (isOpen_of_contains_D Subset.rfl)
    ⟨mk (denseSeq C 0), mem_range_self 0⟩
  obtain ⟨n, hn⟩ := hx
  exact mem_iInter.mp hm n (val_injective hn.symm)

/-- The uncountable complement of the trace set has no accumulation point. -/
theorem not_countableExtent :
    ¬ (∀ s : Set Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  have hn : ¬ (val ⁻¹' Dᶜ).Countable := by
    intro hc
    have hu : (univ : Set C).Countable := by
      refine ((hc.image val).union (countable_range (denseSeq C))).mono fun x _ ↦ ?_
      by_cases hx : x ∈ D
      · exact .inr hx
      exact .inl ⟨mk x, hx, rfl⟩
    obtain ⟨f, hf⟩ := hu.exists_eq_range univ_nonempty
    obtain ⟨i, he⟩ := (show (fun n ↦ !(f n n)) ∈ range f from hf ▸ mem_univ _)
    have := congrFun he i
    simp at this
  obtain ⟨x, hx⟩ := h _ hn
  have ho : IsOpen (insert x (val ⁻¹' D)) := isOpen_of_contains_D (subset_insert _ _)
  obtain ⟨y, ⟨hy, hd⟩, hne⟩ := accPt_iff_nhds.mp hx _ (ho.mem_nhds (mem_insert _ _))
  exact hd (hy.resolve_left hne)

end TopologyByExample.CantorTraceRefinement
