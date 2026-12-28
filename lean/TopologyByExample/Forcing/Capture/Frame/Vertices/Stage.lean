/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Act
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Guess
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Sealing

/-!
# One stage of the construction

First admit the predense family guessed at this stage. Choose the new vertex
and add the resulting sections. Finally enlarge the forest to carry out the
scheduled localization job, preserving predensity of every seal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J K X J' K' x α : ZFSet.{u}}

/-- Requirements on the data at one stage. -/
structure Progress (b : Plan V) (α J K X J' K' x : ZFSet.{u}) : Prop where
  forest : Forest V J'
  count : IsCountableIn V J'
  inc : J ⊆ J'
  sealed : Seals V J' K'
  countK : IsCountableIn V K'
  incK : K ⊆ K'
  vertex : x ∈ cantorRealsIn V
  fresh : x ∉ X
  hit : ∀ T ∈ J, b.target.At α T → InTreeBody x T
  disjoint : ∀ S ∈ J, ∀ T ∈ J, ¬ Common J S T → ¬ (InTreeBody x S ∧ InTreeBody x T)
  sections : Sections V K x K'
  accepts : b.Accepts α J K'
  acted : b.Acted α J J'

/-- The three entries in the record of a stage. -/
def entries (J K x : ZFSet.{u}) (i : Fin 3) : ZFSet.{u} :=
  if i.val = 0 then J else if i.val = 1 then K else x

/-- The record of a single stage. -/
def record (J K x : ZFSet.{u}) : ZFSet.{u} := zfFinSeq 3 (entries J K x)

/-- The first entry is the forest. -/
@[simp] theorem record_forest : apply (record J K x) (zfNat 0) = J :=
  tuple_apply (entries J K x) (0 : Fin 3)

/-- The second entry is the family of seals. -/
@[simp] theorem record_seals : apply (record J K x) (zfNat 1) = K :=
  tuple_apply (entries J K x) (1 : Fin 3)

/-- The third entry is the newly chosen vertex. -/
@[simp] theorem record_vertex : apply (record J K x) (zfNat 2) = x :=
  tuple_apply (entries J K x) (2 : Fin 3)

/-- A fixed set containing all the records. -/
def states (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.funs (zfNat 3)
    ((powersetIn V (sacksP V) ∪ powersetIn V (labels V)) ∪ cantorRealsIn V)

/-- The set of states belongs to the model. -/
theorem states_mem : states V ∈ V :=
  funs_mem (zfNat_mem_omega 3) (union_mem
    (union_mem (powersetIn_mem sacksP_mem) (powersetIn_mem labels_mem)) cantorRealsIn_mem)

/-- A default value for the recursion theorem. -/
theorem empty_record : record ∅ ∅ ∅ ∈ states V := by
  apply ZFSet.mem_funs.mpr
  apply tuple_func
  intro i
  have he : entries (∅ : ZFSet.{u}) ∅ ∅ i = ∅ := by simp [entries]
  rw [he]
  exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
    (.inl ((mem_powersetIn sacksP_mem).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩))))

/-- Every record satisfying the stage requirements is a permitted state. -/
theorem record_mem (hj : Forest V J) (hk : K ∈ V) (hs : Seals V J K) (hx : x ∈ cantorRealsIn V) :
    record J K x ∈ states V := by
  apply ZFSet.mem_funs.mpr
  apply tuple_func
  intro i
  unfold entries
  split
  · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
      (.inl ((mem_powersetIn sacksP_mem).mpr ⟨hj.mem, hj.sub⟩))))
  split
  · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
      (.inr ((mem_powersetIn labels_mem).mpr ⟨hk, hs.subset hj⟩))))
  exact ZFSet.mem_union.mpr (.inr hx)

namespace Plan

variable (b : Plan V)

/-- Choose a tree for this vertex respecting the schedule. -/
theorem target_tree (α : ZFSet.{u}) (hj : Forest V J) :
    ∃ T ∈ J, ∀ S ∈ J, b.target.At α S → T = S := by
  by_cases h : ∃ T ∈ J, b.target.At α T
  · obtain ⟨T, ht, h⟩ := h
    exact ⟨_, ht, fun _ _ he ↦ b.target.unique h he⟩
  exact ⟨_, hj.full, fun _ hs he ↦ (h ⟨_, hs, he⟩).elim⟩

/-- All requirements of one stage can be met. -/
theorem progress (α : ZFSet.{u}) (hj : Forest V J) (hc : IsCountableIn V J)
    (hk : K ∈ V) (hck : IsCountableIn V K) (hs : Seals V J K)
    (hx : X ∈ V) (hcx : IsCountableIn V X) (hx' : X ⊆ cantorRealsIn V) :
    ∃ y ∈ states V, Progress b α J K X (apply y (zfNat 0)) (apply y (zfNat 1))
      (apply y (zfNat 2)) := by
  obtain ⟨K₁, hk₁, hc₁, h₁, hs₁, ha⟩ := b.accept α hj hk hck hs
  obtain ⟨T, ht, he⟩ := b.target_tree α hj
  obtain ⟨x, hx, hne, hb, hdis, K₂, hk₂, hc₂, h₂, hs₂, hsec⟩ :=
    add_vertex hj hc hk₁ hc₁ hs₁ hx hcx hx' ht
  obtain ⟨J', hj', hc', hsub, hs', hact⟩ := b.act α hj hc hk₂ hc₂ hs₂
  refine ⟨_, record_mem hj' hk₂ hs' hx, ?_⟩
  rw [record_forest, record_seals, record_vertex]
  exact ⟨hj', hc', hsub, hs', hc₂, fun _ h ↦ h₂ (h₁ h), hx, hne,
    fun _ h h' ↦ he _ h h' ▸ hb, hdis, fun _ hm _ hd h ↦ hsec _ hm _ hd (h₁ h),
    ha.mono h₂, hact⟩

end Plan

end TopologyByExample.Forcing.CaptureVertices
