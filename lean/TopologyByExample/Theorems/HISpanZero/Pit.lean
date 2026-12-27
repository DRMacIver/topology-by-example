/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HISpanZero.Fold

/-!
# Moving an extra pair of sheets past a level

This is a finite closed-set version of the step in Proposition 19 of Hoehn and
Oversteegen, A complete classification of homogeneous plane continua, Acta Math.
216 (2016). The two extra sheets are carried along a sequence of choices. Their
turns are controlled by disjoint closed sets, so no geometric graph is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HISpanZero

variable {X ι : Type*} [TopologicalSpace X] {P : ι → Set X} {R : ι → ι → Prop}

/-- A current level W has a left neighbour V, with compatibility prescribed on C,
and a right neighbour to come, on D. Two extra sheets S and T join W through a
second left branch. Its successive turns occur on A and B. -/
structure Pit (C A B D : Set X) (V S T W : Sheet P R) : Prop where
  hc : IsClosed C
  ha : IsClosed A
  hb : IsClosed B
  hd : IsClosed D
  ca : C ⊆ A
  ab : Disjoint A B
  bd : Disjoint B D
  cd : Disjoint C D
  first : S.Available A
  second : T.Available (A ∪ B)
  level : W.Available (C ∪ B ∪ D)
  vs : C ⊆ V.compatible W
  st : A ⊆ S.compatible T
  tw : B ⊆ T.compatible W

namespace Pit

variable {C A B D : Set X} {V S T W : Sheet P R}
  (h : Pit C A B D V S T W)
  (F : Fold A B (S.compatible T) (T.compatible W ∩ Dᶜ))

include h

/-- Fold the three sheets together, retaining only the part of D on the right. -/
theorem stitch_available : (S.stitch T W F).Available (C ∪ F.right ∩ D) := by
  intro x hx
  have hx' : x ∈ F.left ∪ F.middle ∪ F.right := F.cover.symm ▸ mem_univ _
  rcases hx' with (hl | hm) | hr
  · obtain ⟨i, hi⟩ := h.first (disjoint_left.mp F.leftMiss (.inl hl))
    exact ⟨i, .inl (.inl ⟨hi, hl⟩)⟩
  · obtain ⟨i, hi⟩ := h.second (x := x) (by
      rintro (ha | hb)
      · exact disjoint_left.mp F.leftMiss (.inr hm) ha
      · exact disjoint_left.mp F.rightMiss (.inl hm) hb)
    exact ⟨i, .inl (.inr ⟨hi, hm⟩)⟩
  · obtain ⟨i, hi⟩ := h.level (x := x) (by
      rintro ((hc | hb) | hd)
      · exact hx (.inl hc)
      · exact disjoint_left.mp F.rightMiss (.inr hr) hb
      · exact hx (.inr ⟨hr, hd⟩))
    exact ⟨i, .inr ⟨hi, hr⟩⟩

/-- The original left neighbour is still compatible on the prescribed set. -/
theorem stitch_left : C ⊆ V.compatible (S.stitch T W F) := by
  intro x hx i j hi hj
  rw [Sheet.region_stitch] at hj
  rcases hj with (hl | hm) | hr
  · exact (disjoint_left.mp F.leftMiss (.inl hl.2) (h.ca hx)).elim
  · exact (disjoint_left.mp F.leftMiss (.inr hm.2) (h.ca hx)).elim
  · exact h.vs hx hi hr.1

/-- The unconsumed pieces of T and W form the two sheets of the next pit.
The incoming hole D at the next level splits between the two left branches. -/
theorem advance {E : Set X} {Y : Sheet P R} (he : IsClosed E) (hde : Disjoint D E)
    (hy : Y.Available (D ∪ E)) (hwy : D ⊆ W.compatible Y) :
    Pit (F.right ∩ D) (B ∪ F.right) ((F.left ∪ F.middle) ∩ D) E (S.stitch T W F)
      (T.restrict (F.hl.union F.hm)) (W.restrict (F.hl.union F.hm)) Y := by
  refine ⟨F.hr.inter h.hd, h.hb.union F.hr, (F.hl.union F.hm).inter h.hd, he,
    fun _ hx ↦ .inr hx.1, ?_, hde.mono_left inter_subset_right,
    hde.mono_left inter_subset_right, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [disjoint_left]
    rintro x (hb | hr) ⟨hl | hm, hd⟩
    · exact disjoint_left.mp h.bd hb hd
    · exact disjoint_left.mp h.bd hb hd
    · exact disjoint_left.mp F.separate hl hr
    · exact (F.second ⟨hm, hr⟩).2 hd
  · intro x hx
    have hl : x ∈ F.left ∪ F.middle :=
      (show x ∈ F.left ∪ F.middle ∪ F.right from F.cover.symm ▸ mem_univ _).resolve_right
        (fun hr ↦ hx (.inr hr))
    obtain ⟨i, hi⟩ := h.second (x := x) (by
      rintro (ha | hb)
      · exact disjoint_left.mp F.leftMiss hl ha
      · exact hx (.inl hb))
    exact ⟨i, hi, hl⟩
  · intro x hx
    have hl : x ∈ F.left ∪ F.middle :=
      (show x ∈ F.left ∪ F.middle ∪ F.right from F.cover.symm ▸ mem_univ _).resolve_right
        (fun hr ↦ hx (.inl (.inr hr)))
    obtain ⟨i, hi⟩ := h.level (x := x) (by
      rintro ((hc | hb) | hd)
      · exact disjoint_left.mp F.leftMiss hl (h.ca hc)
      · exact hx (.inl (.inl hb))
      · exact hx (.inr ⟨hl, hd⟩))
    exact ⟨i, hi, hl⟩
  · intro x hx
    apply hy
    rintro (hd | he')
    · have hc : x ∈ F.left ∪ F.middle ∪ F.right := F.cover.symm ▸ mem_univ _
      exact hc.elim (fun hl ↦ hx (.inl (.inr ⟨hl, hd⟩))) (fun hr ↦ hx (.inl (.inl ⟨hr, hd⟩)))
    · exact hx (.inr he')
  · rintro x ⟨hr, hd⟩ i j hi hj
    rw [Sheet.region_stitch] at hi
    rcases hi with (hl | hm) | hr'
    · exact (disjoint_left.mp F.separate hl.2 hr).elim
    · exact ((F.second ⟨hm.2, hr⟩).2 hd).elim
    · exact hwy hd hr'.1 hj
  · rintro x (hb | hr) i j hi hj
    · exact h.tw hb hi.1 hj.1
    · rcases hi.2 with hl | hm
      · exact (disjoint_left.mp F.separate hl hr).elim
      · exact (F.second ⟨hm, hr⟩).1 hi.1 hj.1
  · rintro x ⟨_, hd⟩ i j hi hj
    exact hwy hd hi.1 hj

end Pit

end TopologyByExample.HISpanZero
