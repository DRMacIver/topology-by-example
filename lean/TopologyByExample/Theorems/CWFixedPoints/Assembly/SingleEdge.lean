/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Assembly.Builder
public import TopologyByExample.Theorems.CWFixedPoints.Blocks.SegmentCover
public import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Analysis.Convex.Contractible

/-!
# The remaining one-dimensional pieces

A segment with distinct endpoints is contractible. If the endpoints
coincide, a half-turn descends to a fixed point free map on its image.
Neither sort of segment can have both Euler characteristic zero and
the fixed point property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cells

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Cells X}

theorem cw_point (x : X) : CWComplexSpace ({x} : Set X) := by
  refine Piece.cw (fun _ : Unit ↦ Piece.vertex x) (singleton_nonempty x) ?_ ?_ ?_
  · exact fun _ _ h ↦ (h (Subsingleton.elim _ _)).elim
  · intro i y hy
    rw [Piece.vertex_rim] at hy
    exact hy.elim
  · simp [Piece.vertex_whole]

omit [T2Space X] in
theorem point_nonzero (x : X) : ¬ EulerCharacteristicZeroSpace ({x} : Set X) := by
  have : RationallyAcyclicSpace ({x} : Set X) := CWComplexes.contractible_rationallyAcyclic
  exact CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero

namespace Segment

variable (a : C.Segment)

/-- A single edge and its one or two endpoints. -/
def skeleton : Skeleton X where
  points := {a.arc 0, a.arc 1}
  finite := (finite_singleton _).insert _
  E := Unit
  edge _ := a.arc
  left _ := by simp
  right _ := by simp
  away := by
    intro _ t ht h
    apply disjoint_left.mp a.away (mem_image_of_mem _ ht)
    rcases h with h | h
    · exact h.symm ▸ a.left
    rw [mem_singleton_iff] at h
    exact h.symm ▸ a.right
  inj _ := a.inj
  separate := fun _ _ h ↦ (h (Subsingleton.elim _ _)).elim

theorem skeleton_space : a.skeleton.space = a.closed := by
  change {a.arc 0, a.arc 1} ∪ (⋃ _ : Unit, a.arc '' I) = a.arc '' I
  rw [iUnion_const]
  apply union_eq_self_of_subset_left
  rw [insert_subset_iff, singleton_subset_iff]
  exact ⟨mem_image_of_mem _ unitInterval.zero_mem, mem_image_of_mem _ unitInterval.one_mem⟩

theorem cw : CWComplexSpace a.closed := by
  rw [← a.skeleton_space]
  exact a.skeleton.cw (by rw [a.skeleton_space]; exact a.pathConnected.nonempty)

/-- The interval surjection onto this edge. -/
def path : C(I, a.closed) :=
  ⟨fun t ↦ ⟨a.arc t.val, mem_image_of_mem _ t.property⟩, by fun_prop⟩

theorem surj : Function.Surjective a.path := by
  rintro ⟨_, t, ht, rfl⟩
  exact ⟨⟨t, ht⟩, rfl⟩

theorem same {s t : ℝ} (hs : s ∈ I) (ht : t ∈ I) (h : a.arc s = a.arc t) :
    s = t ∨ s = 0 ∧ t = 1 ∨ s = 1 ∧ t = 0 := by
  have hi (s t : ℝ) (hs : s ∈ Ioo (0 : ℝ) 1) (ht : t ∈ I) (he : a.arc s = a.arc t) :
      s = t := by
    have hn : a.arc t ∉ C.markers :=
      disjoint_left.mp a.away (show a.arc t ∈ a.zone from ⟨s, hs, he⟩)
    exact a.inj hs ⟨ht.1.lt_of_ne (fun h ↦ hn (h ▸ a.left)),
      ht.2.lt_of_ne (fun h ↦ hn (h.symm ▸ a.right))⟩ he
  rcases hs.1.eq_or_lt with hs' | hs'
  · rcases ht.1.eq_or_lt with ht' | ht'
    · exact Or.inl (hs'.symm.trans ht')
    rcases ht.2.eq_or_lt with ht'' | ht''
    · exact Or.inr (Or.inl ⟨hs'.symm, ht''⟩)
    exact Or.inl (hi _ _ ⟨ht', ht''⟩ hs h.symm).symm
  rcases hs.2.eq_or_lt with hs'' | hs''
  · rcases ht.1.eq_or_lt with ht' | ht'
    · exact Or.inr (Or.inr ⟨hs'', ht'.symm⟩)
    rcases ht.2.eq_or_lt with ht'' | ht''
    · exact Or.inl (hs''.trans ht''.symm)
    exact Or.inl (hi _ _ ⟨ht', ht''⟩ hs h.symm).symm
  exact Or.inl (hi _ _ ⟨hs', hs''⟩ ht h)

theorem contractible (hne : a.arc 0 ≠ a.arc 1) : ContractibleSpace a.closed := by
  have hinj : Function.Injective a.path := by
    intro s t h
    have he : a.arc s.val = a.arc t.val := congrArg Subtype.val h
    rcases a.same s.property t.property he with h | ⟨h, h'⟩ | ⟨h, h'⟩
    · exact Subtype.ext h
    · rw [h, h'] at he
      exact (hne he).elim
    rw [h, h'] at he
    exact (hne he.symm).elim
  let e := Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective a.path ⟨hinj, a.surj⟩) a.path.continuous
  have : ContractibleSpace I := (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩
  exact e.symm.contractibleSpace

theorem loop (h : a.arc 0 = a.arc 1) : ¬ FixedPointProperty a.closed := by
  let b (t : I) := if t.val ≤ 1 / 2 then t.val + 1 / 2 else t.val - 1 / 2
  have hb (t : I) : b t ∈ I := by
    obtain ⟨h₁, h₂⟩ := t.property
    unfold b
    split <;> constructor <;> linarith
  have hc : Continuous (fun t : I ↦ a.arc (b t)) := by
    simp only [b, apply_ite a.arc]
    refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_subtypeVal continuous_const ?_
    intro t ht
    rw [ht, sub_self, show (1 / 2 + 1 / 2 : ℝ) = 1 by norm_num]
    exact h.symm
  let g : C(I, a.closed) := ⟨fun t ↦ ⟨a.arc (b t), mem_image_of_mem _ (hb t)⟩,
    hc.subtype_mk _⟩
  have he {s t : I} (hst : a.path s = a.path t) : g s = g t := by
    refine Subtype.ext (congrArg a.arc (show b s = b t from ?_))
    rcases a.same s.property t.property (congrArg Subtype.val hst) with h | ⟨h, h'⟩ | ⟨h, h'⟩
    · rw [Subtype.ext h]
    · norm_num [b, h, h']
    norm_num [b, h, h']
  have hq := IsQuotientMap.of_surjective_continuous a.surj a.path.continuous
  obtain ⟨u, hu⟩ := a.surj.hasRightInverse
  have hcomp : g ∘ u ∘ a.path = g := funext fun t ↦ he (hu _)
  have hf : Continuous (g ∘ u) := hq.continuous_iff.mpr (hcomp.symm ▸ g.continuous)
  intro hp
  obtain ⟨z, hz⟩ := hp.out _ hf
  let t := u z
  have he' : g t = a.path t := hz.trans (hu z).symm
  have hh := a.same (hb t) t.property (congrArg Subtype.val he')
  unfold b at hh
  split at hh <;> rcases hh with h | ⟨h, h'⟩ | ⟨h, h'⟩ <;> linarith

theorem motion (hχ : EulerCharacteristicZeroSpace a.closed) : ¬ FixedPointProperty a.closed := by
  by_cases h : a.arc 0 = a.arc 1
  · exact a.loop h
  have := a.contractible h
  have : RationallyAcyclicSpace a.closed := CWComplexes.contractible_rationallyAcyclic
  exact (CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero hχ).elim

end Segment

end TopologyByExample.FixedPointIndex.Cells
