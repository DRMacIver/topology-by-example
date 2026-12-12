/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.Realized
public import TopologyByExample.OpenProblems.Solutions.Dimension.LindelofProd
public import Mathlib.Topology.UrysohnsLemma

/-!
# Countably many switches detect a compact remainder

For a fixed pair of test functions and a fixed reading, each point of the input paired
with a point of the compact remainder fails some switch test. Failure is open on the
product. Lindelöfness of the input and compactness of the remainder therefore reduce
the switches to a countable family.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CoordinateDim0015
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.LindelofLabels0077
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Blend two functions on the original space using a switch on its compactification. -/
def rawBlend (u v : CpSpace Y) (s : C(StoneCech Y, I)) : CpSpace Y :=
  let t (y : Y) := (s (stoneCechUnit y)).val
  have ct : Continuous t := continuous_subtypeVal.comp (s.continuous.comp continuous_stoneCechUnit)
  ⟨fun y ↦ (1 - t y) * u.val y + t y * v.val y,
    ((continuous_const.sub ct).mul u.prop).add (ct.mul v.prop)⟩

private theorem point_bad (P : Set (StoneCech Y)) (disj : ∀ y, stoneCechUnit y ∉ P)
    (u v : CpSpace Y) (δ : ℚ) (pos : 0 < δ) (o : CpSpace Y → I) (cont : Continuous o)
    (p : StoneCech Y) (hp : p ∈ P) : ∃ s : C(StoneCech Y, I),
    ¬ (((s p).val < δ → o (rawBlend u v s) = 0) ∧
      (1 - (s p).val < δ → o (rawBlend u v s) = 1)) := by
  classical
  have hd : (0 : ℝ) < δ := by exact_mod_cast pos
  by_cases low : o u = 0
  · let T := fun f : CpSpace Y ↦ (o f).val
    have tube := tubes_on_family id id (fun f : CpSpace Y ↦ f.val) (fun _ _ ↦ rfl)
      T (continuous_subtypeVal.comp cont)
    obtain ⟨F, d, hpos, force⟩ := tube u 1 zero_lt_one
    let W := stoneCechUnit '' (F : Set Y)
    have cw : IsClosed W := (F.finite_toSet.image _).isClosed
    have sep : Disjoint W {p} := disjoint_singleton_right.mpr fun h ↦ by
      obtain ⟨y, _, he⟩ := h
      exact disj y (he ▸ hp)
    obtain ⟨s, s0, s1, sr⟩ := exists_continuous_zero_one_of_isClosed cw isClosed_singleton sep
    let t : C(StoneCech Y, I) := ⟨fun z ↦ ⟨s z, sr z⟩, s.continuous.subtype_mk _⟩
    have t1 : t p = 1 := Subtype.ext (s1 (mem_singleton p))
    refine ⟨t, fun h ↦ ?_⟩
    have h1 := h.2 (by simpa [t1] using hd)
    have short := force (rawBlend u v t) (fun y hy ↦ by
      have h0 : t (stoneCechUnit y) = 0 := Subtype.ext (s0 ⟨y, hy, rfl⟩)
      simpa [rawBlend, h0] using hpos)
    change dist (o (rawBlend u v t)).val (o u).val < 1 at short
    norm_num [h1, low, Real.dist_eq] at short
  · refine ⟨ContinuousMap.const _ 0, fun h ↦ low ?_⟩
    have z : rawBlend u v (ContinuousMap.const _ 0) = u := by
      apply Subtype.ext; funext y; simp [rawBlend]
    simpa only [z] using h.1 (by simpa using hd)

/-- Countably many switches exclude every pair consisting of an actual input point and a
point of a compact part of the output remainder. The switch family may depend on the label. -/
theorem select_switches [LindelofSpace X] (P : Set (StoneCech Y)) (hc : IsClosed P)
    (disj : ∀ y, stoneCechUnit y ∉ P) (u v : CpSpace Y) (δ : ℚ) (pos : 0 < δ)
    (o : CpSpace Y → X → I) (cf : ∀ x, Continuous (fun f ↦ o f x)) (cx : ∀ f, Continuous (o f)) :
    ∃ S : Set C(StoneCech Y, I), S.Countable ∧ ∀ (x : X) (p : StoneCech Y), p ∈ P →
      ∃ s ∈ S, ¬ (((s p).val < δ → o (rawBlend u v s) x = 0) ∧
        (1 - (s p).val < δ → o (rawBlend u v s) x = 1)) := by
  let Bad (s : C(StoneCech Y, I)) : Set (X × StoneCech Y) :=
    {z | (s z.2).val < δ ∧ o (rawBlend u v s) z.1 ≠ 0} ∪
    {z | 1 - (s z.2).val < δ ∧ o (rawBlend u v s) z.1 ≠ 1}
  have op (s) : IsOpen (Bad s) := by
    have c := (continuous_subtypeVal.comp (s.continuous.comp (continuous_snd (X := X))))
    have d := (cx (rawBlend u v s)).comp (continuous_fst (Y := StoneCech Y))
    exact ((isOpen_lt c continuous_const).inter (isOpen_ne_fun d continuous_const)).union
      ((isOpen_lt (continuous_const.sub c) continuous_const).inter
        (isOpen_ne_fun d continuous_const))
  have cov : (univ : Set X) ×ˢ P ⊆ ⋃ s, Bad s := by
    rintro ⟨x, p⟩ ⟨_, hp⟩
    obtain ⟨s, hs⟩ := point_bad P disj u v δ pos (fun f ↦ o f x) (cf x) p hp
    refine mem_iUnion.mpr ⟨s, ?_⟩
    change (_ ∧ _) ∨ (_ ∧ _)
    tauto
  obtain ⟨S, count, hits⟩ := (TopologyByExample.Dimension.IsLindelof.prod_isCompact
    (isLindelof_univ (X := X)) hc.isCompact).elim_countable_subcover Bad op cov
  refine ⟨S, count, fun x p hp ↦ ?_⟩
  obtain ⟨s, hs, bad⟩ := mem_iUnion₂.mp (hits (show (x, p) ∈ (univ : Set X) ×ˢ P from
    ⟨mem_univ x, hp⟩))
  refine ⟨s, hs, ?_⟩
  change (_ ∧ _) ∨ (_ ∧ _) at bad
  tauto

end TopologyByExample.OpenProblems.Solutions.LindelofLabels0077
