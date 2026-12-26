/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Attach
public import TopologyByExample.OpenProblems.Resolved.Stack
import Mathlib.Tactic

/-!
# Gluing blocks to a compact space along closed subsets

Let blocks `P i` with maps `g i` to `B` be attached to the compact Hausdorff space `B`, and let
`M i` be a closed subset of `P i`. We identify each point `m` of `M i` with the point `g i m` of
`B`. The result is a compact Hausdorff space which contains `B`, and in which the sets `P i \ M i`
are open. We give a criterion for its closed subsets consisting of `B` and of closed subsets of the
blocks to have large inductive dimension at most one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Glued

open Attach ClosedUnions

variable {B : Type} {ι : Type} {P : ι → Type}

/-- The points of `B` and the points of the sets `M i`. -/
def seam (g : ∀ i, P i → B) (M : ∀ i, Set (P i)) : Set (Space g) :=
  {x | ∀ i p, x = block g i p → p ∈ M i}

/-- The identification of the points of `M i` with points of `B`. -/
def glue (g : ∀ i, P i → B) (M : ∀ i, Set (P i)) : Setoid (Space g) where
  r x y := x = y ∨ (x ∈ seam g M ∧ y ∈ seam g M) ∧ proj g x = proj g y
  iseqv := by
    refine ⟨fun x ↦ .inl rfl, ?_, ?_⟩
    · rintro x y (rfl | ⟨⟨h1, h2⟩, h3⟩)
      · exact .inl rfl
      · exact .inr ⟨⟨h2, h1⟩, h3.symm⟩
    · rintro x y z (rfl | ⟨⟨h1, h2⟩, h3⟩) (rfl | ⟨⟨h4, h5⟩, h6⟩)
      · exact .inl rfl
      · exact .inr ⟨⟨h4, h5⟩, h6⟩
      · exact .inr ⟨⟨h1, h2⟩, h3⟩
      · exact .inr ⟨⟨h1, h5⟩, h3.trans h6⟩

/-- The space `B` with the glued blocks. -/
def Glue (g : ∀ i, P i → B) (M : ∀ i, Set (P i)) : Type := Quotient (glue g M)

variable (g : ∀ i, P i → B) (M : ∀ i, Set (P i))

/-- The quotient map. -/
def mk (x : Space g) : Glue g M := Quotient.mk (glue g M) x

/-- The points of `B`. -/
def pt (b : B) : Glue g M := mk g M (base g b)

/-- The points of the blocks. -/
def blk (i : ι) (p : P i) : Glue g M := mk g M (block g i p)

/-- The retraction to `B`. -/
def prj : Glue g M → B := Quotient.lift (proj g) (by
  rintro x y (rfl | ⟨-, h⟩)
  · rfl
  · exact h)

variable {g M}

theorem base_mem_seam (b : B) : base g b ∈ seam g M :=
  fun _ _ h ↦ (block_ne_base g _ _ _ h.symm).elim

theorem block_mem_seam {i : ι} {p : P i} : block g i p ∈ seam g M ↔ p ∈ M i := by
  refine ⟨fun h ↦ h i p rfl, fun h j q hq ↦ ?_⟩
  obtain rfl := block_index g hq
  rwa [← block_injective g i hq]

theorem mk_eq {x y : Space g} :
    mk g M x = mk g M y ↔ x = y ∨ (x ∈ seam g M ∧ y ∈ seam g M) ∧ proj g x = proj g y :=
  Quotient.eq

theorem surjective_mk : Function.Surjective (mk g M) := Quotient.mk_surjective

@[simp] theorem prj_pt (b : B) : prj g M (pt g M b) = b := rfl

@[simp] theorem prj_blk (i : ι) (p : P i) : prj g M (blk g M i p) = g i p := rfl

theorem pt_injective : Function.Injective (pt g M) := fun _ _ h ↦ congrArg (prj g M) h

theorem blk_seam {i : ι} {p : P i} (h : p ∈ M i) : blk g M i p = pt g M (g i p) :=
  mk_eq.2 (.inr ⟨⟨block_mem_seam.2 h, base_mem_seam _⟩, rfl⟩)

theorem cases (x : Glue g M) : (∃ b, x = pt g M b) ∨ ∃ i, ∃ p ∉ M i, x = blk g M i p := by
  obtain ⟨y, rfl⟩ := surjective_mk x
  rcases Attach.cases g y with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
  · exact .inl ⟨b, rfl⟩
  · by_cases h : p ∈ M i
    · exact .inl ⟨_, blk_seam h⟩
    · exact .inr ⟨i, p, h, rfl⟩

theorem blk_ne_pt {i : ι} {p : P i} (h : p ∉ M i) (b : B) : blk g M i p ≠ pt g M b := fun h1 ↦ by
  rcases mk_eq.1 h1 with h2 | h2
  · exact block_ne_base g _ _ _ h2
  · exact h (block_mem_seam.1 h2.1.1)

theorem blk_eq {i j : ι} {p : P i} {q : P j} (h : p ∉ M i) (h1 : blk g M i p = blk g M j q) :
    block g i p = block g j q :=
  (mk_eq.1 h1).resolve_right fun h2 ↦ h (block_mem_seam.1 h2.1.1)

variable [TopologicalSpace B] [∀ i, TopologicalSpace (P i)]

instance (g : ∀ i, P i → B) (M : ∀ i, Set (P i)) : TopologicalSpace (Glue g M) :=
  inferInstanceAs (TopologicalSpace (Quotient _))

theorem continuous_mk : Continuous (mk g M) := continuous_quotient_mk'

theorem continuous_pt : Continuous (pt g M) := continuous_mk.comp (continuous_base g)

theorem continuous_blk (hg : ∀ i, Continuous (g i)) (i : ι) : Continuous (blk g M i) :=
  continuous_mk.comp (continuous_block hg i)

theorem continuous_prj : Continuous (prj g M) := Continuous.quotient_lift (continuous_proj g) _

theorem isClosed_seam (hg : ∀ i, Continuous (g i)) (hM : ∀ i, IsClosed (M i)) [T2Space B]
    [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)] : IsClosed (seam g M) := by
  rw [← isOpen_compl_iff, isOpen_iff hg]
  refine ⟨fun i ↦ ?_, fun b hb ↦ (hb (base_mem_seam b)).elim⟩
  convert (hM i).isOpen_compl using 1
  ext p
  exact not_congr block_mem_seam

variable [CompactSpace B] [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]

omit [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)] in
theorem compactSpace (hg : ∀ i, Continuous (g i)) : CompactSpace (Glue g M) := by
  have := Attach.compactSpace hg
  exact inferInstanceAs (CompactSpace (Quotient _))

theorem t2Space (hg : ∀ i, Continuous (g i)) (hM : ∀ i, IsClosed (M i)) : T2Space (Glue g M) := by
  have := Attach.compactSpace hg
  refine t2Space_quotient (glue g M) ?_
  have h := isClosed_seam hg hM
  exact (isClosed_eq continuous_fst continuous_snd).union (((h.preimage continuous_fst).inter
    (h.preimage continuous_snd)).inter (isClosed_eq ((continuous_proj g).comp continuous_fst)
      ((continuous_proj g).comp continuous_snd)))

omit [CompactSpace B] [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)] in
/-- Open subsets of the blocks which miss the seam are open. -/
theorem isOpen_image_blk {i : ι} {U : Set (P i)} (hU : IsOpen U) (h : Disjoint U (M i)) :
    IsOpen (blk g M i '' U) := by
  have h1 : IsOpen (mk g M ⁻¹' (blk g M i '' U)) := by
    convert isOpenMap_block (g := g) i U hU using 1
    ext x
    constructor
    · rintro ⟨p, hp, h1⟩
      obtain ⟨b, rfl⟩ | ⟨j, q, rfl⟩ := Attach.cases g x
      · exact (blk_ne_pt (disjoint_left.1 h hp) _ h1).elim
      · exact ⟨p, hp, blk_eq (M := M) (disjoint_left.1 h hp) h1⟩
    · rintro ⟨p, hp, rfl⟩
      exact ⟨p, hp, rfl⟩
  exact isQuotientMap_quotient_mk'.isOpen_preimage.1 h1

/-- Closed subsets of the space given by closed subsets of `B` and of the blocks. -/
theorem isClosed_union (hg : ∀ i, Continuous (g i)) (hM : ∀ i, IsClosed (M i)) {P₀ : Set B}
    (h0 : IsClosed P₀) {Q : ∀ i, Set (P i)} (hQ : ∀ i, IsClosed (Q i)) (N : Finset ι)
    (h : ∀ i ∉ N, Q i ⊆ g i ⁻¹' P₀) :
    IsClosed (pt g M '' P₀ ∪ ⋃ i, blk g M i '' Q i) := by
  have := Attach.compactSpace hg
  have := t2Space hg hM
  have h1 : IsClosed (base g '' P₀ ∪ ⋃ i, block g i '' Q i) := by
    rw [← isOpen_compl_iff, isOpen_iff hg]
    refine ⟨fun i ↦ ?_, fun b hb ↦
      ⟨P₀ᶜ, N, h0.isOpen_compl, fun h1 ↦ hb (.inl ⟨b, h1, rfl⟩), ?_, ?_⟩⟩
    · convert (hQ i).isOpen_compl using 1
      ext p
      refine not_congr ⟨?_, fun hp ↦ .inr (mem_iUnion.2 ⟨i, p, hp, rfl⟩)⟩
      rintro (⟨b, -, hb⟩ | hp)
      · exact (block_ne_base g _ _ _ hb.symm).elim
      · obtain ⟨j, q, hq, hqp⟩ := mem_iUnion.1 hp
        obtain rfl := block_index g hqp
        rwa [← block_injective g _ hqp]
    · rintro c hc (⟨b, hb, hbc⟩ | hp)
      · exact hc (base_injective g hbc ▸ hb)
      · obtain ⟨j, q, hq, hqp⟩ := mem_iUnion.1 hp
        exact block_ne_base g _ _ _ hqp
    · rintro i hi p hp (⟨b, -, hb⟩ | hp')
      · exact block_ne_base g _ _ _ hb.symm
      · obtain ⟨j, q, hq, hqp⟩ := mem_iUnion.1 hp'
        obtain rfl := block_index g hqp
        rw [← block_injective g _ hqp] at hp
        exact hp (h _ hi hq)
  have h2 := (h1.isCompact.image (continuous_mk (M := M))).isClosed
  convert h2 using 1
  rw [image_union, image_iUnion, ← image_comp]
  congr 1
  exact iUnion_congr fun i ↦ by rw [← image_comp]; rfl

omit [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] [CompactSpace B] [T2Space B]
  [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)] in
/-- The points of a set given by subsets of `B` and of the blocks. -/
theorem pt_mem_union {P₀ : Set B} {Q : ∀ i, Set (P i)} (h : ∀ i, ∀ p ∈ M i, p ∈ Q i → g i p ∈ P₀)
    {b : B} (hb : pt g M b ∈ pt g M '' P₀ ∪ ⋃ i, blk g M i '' Q i) : b ∈ P₀ := by
  rcases hb with ⟨c, hc, hcb⟩ | hp
  · exact pt_injective hcb ▸ hc
  · obtain ⟨i, p, hp, hpb⟩ := mem_iUnion.1 hp
    have hM : p ∈ M i := by_contra fun hM ↦ blk_ne_pt hM b hpb
    rw [blk_seam hM] at hpb
    exact pt_injective hpb ▸ h i p hM hp

omit [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] [CompactSpace B] [T2Space B]
  [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)] in
theorem blk_mem_union {P₀ : Set B} {Q : ∀ i, Set (P i)} {i : ι} {p : P i} (hM : p ∉ M i)
    (hp : blk g M i p ∈ pt g M '' P₀ ∪ ⋃ i, blk g M i '' Q i) : p ∈ Q i := by
  rcases hp with ⟨c, hc, hcb⟩ | hp
  · exact (blk_ne_pt hM _ hcb.symm).elim
  · obtain ⟨j, q, hq, hqp⟩ := mem_iUnion.1 hp
    have h1 := blk_eq hM hqp.symm
    obtain rfl := block_index g h1
    rwa [block_injective g _ h1]

/-- A closed set is zero-dimensional if its parts in `B` and in the blocks are. -/
theorem cut_one (hg : ∀ i, Continuous (g i)) (hM : ∀ i, IsClosed (M i)) {L : Set (Glue g M)}
    (hL : IsClosed L) (h0 : Cut 1 (pt g M ⁻¹' L)) {l : ∀ i, Set (P i)} (hl : ∀ i, IsClosed (l i))
    (h1 : ∀ i, Cut 1 (l i)) (hLl : ∀ i, ∀ p ∉ M i, blk g M i p ∈ L → p ∈ l i) : Cut 1 L := by
  have := compactSpace (M := M) hg
  have := t2Space hg hM
  rw [Splits.cut_one_iff hL]
  intro T hTL hT
  by_cases hpt : T ⊆ range (pt g M)
  · have hf : IsClosedEmbedding (pt g M) := continuous_pt.isClosedEmbedding pt_injective
    have h2 := Splits.cut_image hf h0
    refine (Splits.cut_one_iff (hf.isClosedMap _ (hL.preimage continuous_pt))).1 h2 T ?_ hT
    rw [image_preimage_eq_inter_range]
    exact subset_inter hTL hpt
  obtain ⟨y, hyT, hy⟩ := not_subset.1 hpt
  obtain ⟨i, p, hp, rfl⟩ : ∃ i, ∃ p ∉ M i, y = blk g M i p :=
    (cases y).resolve_left fun ⟨b, hb⟩ ↦ hy ⟨b, hb.symm⟩
  have : CompactSpace (l i) := isCompact_iff_compactSpace.1 (hl i).isCompact
  have : TotallyDisconnectedSpace (l i) :=
    totallyDisconnectedSpace_subtype_iff.2 ((Splits.cut_one_iff (hl i)).1 (h1 i))
  obtain ⟨c, hc, hpc, hcM⟩ := exists_isClopen_mem_of_isOpen
    ((hM i).isOpen_compl.preimage (continuous_subtypeVal (p := (· ∈ l i))))
    (x := ⟨p, hLl i p hp (hTL hyT)⟩) hp
  obtain ⟨O, hO, hOc⟩ := isOpen_induced_iff.1 hc.2
  have hcc : CompactSpace c := isCompact_iff_compactSpace.1 hc.1.isCompact
  let f : c → Glue g M := fun x ↦ blk g M i x.val.val
  have hfc : Continuous f := (continuous_blk hg i).comp (by fun_prop)
  have hf : IsClosedEmbedding f := hfc.isClosedEmbedding fun x x' h ↦
    Subtype.ext (Subtype.ext (block_injective g i (blk_eq (hcM x.property) h)))
  have h2 : T ⊆ range f := by
    have h3 : IsOpen (blk g M i '' (O \ M i)) :=
      isOpen_image_blk (hO.sdiff (hM i)) disjoint_sdiff_left
    refine (isPreconnected_iff_subset_of_disjoint.1 hT _ _ h3 hf.isClosed_range.isOpen_compl
      (fun z hz ↦ ?_) ?_).elim (fun h4 z hz ↦ ?_) fun h4 ↦ ?_
    · by_cases hzf : z ∈ range f
      · obtain ⟨x, rfl⟩ := hzf
        refine .inl ⟨_, ⟨?_, hcM x.property⟩, rfl⟩
        have : x.val ∈ Subtype.val ⁻¹' O := hOc ▸ x.property
        exact this
      · exact .inr hzf
    · refine eq_empty_of_forall_notMem ?_
      rintro _ ⟨hz, ⟨x, ⟨hxO, hxM⟩, rfl⟩, hxf⟩
      have hx : (⟨x, hLl i x hxM (hTL hz)⟩ : l i) ∈ c := hOc ▸ hxO
      exact hxf ⟨⟨_, hx⟩, rfl⟩
    · obtain ⟨x, ⟨hxO, hxM⟩, rfl⟩ := h4 hz
      have hx : (⟨x, hLl i x hxM (hTL hz)⟩ : l i) ∈ c := hOc ▸ hxO
      exact ⟨⟨_, hx⟩, rfl⟩
    · exact (h4 hyT ⟨⟨_, hpc⟩, rfl⟩).elim
  have h3 := Splits.cut_image hf (Splits.cut_one_of_totallyDisconnected isClosed_univ)
  rw [image_univ] at h3
  exact (Splits.cut_one_iff hf.isClosed_range).1 h3 T h2 hT

end TopologyByExample.OpenProblems.Resolved.Glued
