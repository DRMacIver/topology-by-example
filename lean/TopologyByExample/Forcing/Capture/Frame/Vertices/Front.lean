/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Forest
public import TopologyByExample.Forcing.Sacks.Fusion
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Finite fronts of products of perfect trees

A fusion step simultaneously narrows the trees attached to the finitely many leaves in
each coordinate. Every further perfect subtree has a cylinder restriction lying in one
of the narrowed pieces. That cylinder is based at a node of length at least the height
of the front.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J T R t : ZFSet.{u}} {k l : ℕ}

omit [TransitiveModel V] in
/-- Every perfect tree contained in a cone contains the node defining that cone. -/
theorem mem_of_sub_cone (ht : IsSacksTree V T) (ht' : t ∈ T)
    (hr : IsSacksTree V R) (hle : R ⊆ subtreeAt T t) : t ∈ R := by
  obtain ⟨v, hv, -, hsplit⟩ := hr.exists_split hr.2.2.1
  exact hr.prefix_mem hv (ht.subset_finSeqs ht')
    (SacksSplit.subtree_extends ht ht' (hle hv) (hsplit.mono hle))

omit [TransitiveModel V] in
/-- A node of the `k`th front has length at least `k`. -/
theorem branch_length (hT : IsSacksTree V T) (w : Fin k → Bool) :
    zfNat k ⊆ dom (sacksBranch T k w) := by
  have ht := sacksBranch_mem hT k w
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hT.subset_finSeqs ht))
  rw [hn]
  refine zfNat_subset_iff.mpr (le_of_not_gt fun h ↦ ?_)
  exact not_sacksHasSplitsOn_of_dom hT ht hn
    (sacksHasSplitsOn_mono_level (zfNat_subset_iff.mpr h)
      (sacksHasSplitsOn_of_branch (w := w) hT fun _ h ↦ h))

/-- A leaf of the product consists of a coordinate and a path in that coordinate. -/
abbrev Leaf (l k : ℕ) := Fin l × (Fin k → Bool)

/-- The cone of a leaf before it is narrowed. -/
def leaf (p : Fin l → ZFSet.{u}) (e : Leaf l k) : ZFSet.{u} :=
  subtreeAt (p e.1) (sacksBranch (p e.1) k e.2)

/-- The new tree in a coordinate is the union of its narrowed pieces. -/
def glue (A : Leaf l k → ZFSet.{u}) (i : Fin l) : ZFSet.{u} :=
  sacksUnion k (fun w ↦ A (i, w))

/-- The pieces all belong to the old order. -/
theorem Forest.leaf (hJ : Forest V J) {p : Fin l → ZFSet.{u}} (hp : ∀ i, p i ∈ J)
    (e : Leaf l k) : CaptureVertices.leaf p e ∈ J :=
  hJ.cone _ (hp _) _ (sacksBranch_mem (hJ.tree (hp _)) _ _)

/-- Any union indexed by the paths of a finite binary tree belongs to the order. -/
theorem Forest.sacksUnion (hJ : Forest V J) {B : (Fin k → Bool) → ZFSet.{u}}
    (hb : ∀ w, B w ∈ J) : Forcing.sacksUnion k B ∈ J := by
  induction k with
  | zero => exact hb _
  | succ k ih =>
    rw [Forcing.sacksUnion]
    exact hJ.union _ (ih fun w ↦ hb (Fin.snoc w false)) _ (ih fun w ↦ hb (Fin.snoc w true))

/-- The result of gluing is an old condition at each coordinate. -/
theorem Forest.glue (hJ : Forest V J) {A : Leaf l k → ZFSet.{u}} (ha : ∀ e, A e ∈ J)
    (i : Fin l) : CaptureVertices.glue A i ∈ J :=
  hJ.sacksUnion fun w ↦ ha (i, w)

/-- A simultaneous refinement of all the leaves. -/
structure Pieces (V : Set ZFSet.{u}) (p : Fin l → ZFSet.{u}) (A : Leaf l k → ZFSet.{u}) :
    Prop where
  tree : ∀ i, IsSacksTree V (p i)
  piece : ∀ e, IsSacksTree V (A e)
  sub : ∀ e, A e ⊆ leaf p e

namespace Pieces

variable {p : Fin l → ZFSet.{u}} {A : Leaf l k → ZFSet.{u}} (h : Pieces V p A)
include h

/-- The gluing preserves the first `k` fusion levels. -/
theorem keep (i : Fin l) : SacksLeAt V (zfNat k) (glue A i) (p i) := by
  have hle (w : Fin k → Bool) : (sacksPoset V).Le (A (i, w))
      (subtreeAt (p i) (sacksBranch (p i) k w)) :=
    sacksPoset_le_iff.mpr ⟨h.piece _, (h.tree i).subtree (sacksBranch_mem (h.tree i) _ _),
      h.sub _⟩
  exact SacksLeAt.mono (zfNat_subset_iff.mpr (Nat.le_succ k))
    (sacks_keep_pieces (h.tree i) (k + 1) _ hle).1

omit [TransitiveModel V] in
private theorem unique {i : Fin l} {w v : Fin k → Bool} {x : ZFSet.{u}}
    (hs : sacksBranch (p i) k w ⊆ x) (hx : x ∈ A (i, v)) : w = v := by
  have ht := h.tree i
  have hm : x ∈ subtreeAt (p i) (sacksBranch (p i) k v) := h.sub (i, v) hx
  obtain ⟨hxt, h' | h'⟩ := ZFSet.mem_sep.mp hm
  · exact Classical.byContradiction fun h ↦ sacksBranch_incomparable ht h fun _ hx ↦ h' (hs hx)
  rcases finSeqs_prefix_linear (ht.subset_finSeqs (sacksBranch_mem ht _ _))
    (ht.subset_finSeqs (sacksBranch_mem ht _ _)) (ht.subset_finSeqs hxt) hs h' with h | h
  · exact Classical.byContradiction fun hne ↦ sacksBranch_incomparable ht hne h
  exact Classical.byContradiction fun hne ↦ sacksBranch_incomparable ht (Ne.symm hne) h

/-- Every stronger tree has a cylinder restriction contained in a single leaf. -/
theorem cone {i : Fin l} (hr : IsSacksTree V R) (hle : R ⊆ glue A i) :
    ∃ w : Fin k → Bool, sacksBranch (p i) k w ∈ R ∧
      subtreeAt R (sacksBranch (p i) k w) ⊆ A (i, w) := by
  have ht := h.tree i
  have hp (w : Fin k → Bool) : (sacksPoset V).Le (A (i, w))
      (subtreeAt (p i) (sacksBranch (p i) k w)) :=
    sacksPoset_le_iff.mpr ⟨h.piece _, ht.subtree (sacksBranch_mem ht _ _), h.sub _⟩
  obtain ⟨w, R', hr', ha⟩ := (sacks_keep_pieces ht (k + 1) _ hp).2 R
    (sacksPoset_le_iff.mpr ⟨hr, (sacksPoset_le_iff.mp (h.keep i).le).1, hle⟩)
  obtain ⟨hR', -, hrr⟩ := sacksPoset_le_iff.mp hr'
  have hra := (sacksPoset_le_iff.mp ha).2.2
  have hm := mem_of_sub_cone ht (sacksBranch_mem ht k w) hR'
    (fun _ hx ↦ h.sub (i, w) (hra hx))
  refine ⟨w, hrr hm, fun x hx ↦ ?_⟩
  obtain ⟨hx, hxt | htx⟩ := ZFSet.mem_sep.mp hx
  · exact (h.piece _).prefix_mem (hra hm) (hr.subset_finSeqs hx) hxt
  obtain ⟨v, hv⟩ := mem_sacksUnion_iff.mp (hle hx)
  obtain rfl := h.unique htx hv
  exact hv

end Pieces

end TopologyByExample.Forcing.CaptureVertices
