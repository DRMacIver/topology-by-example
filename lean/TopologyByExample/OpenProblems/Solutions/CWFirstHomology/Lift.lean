/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CWFirstHomology.Overlap
public import Mathlib.Topology.Algebra.Order.Floor
public import Mathlib.Topology.Instances.Int
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# Lifting circle coordinates on spaces with the fixed-point property

Represent a map into the circle by an arbitrary choice of real coordinates
modulo integers. Two branches of the coordinate differ by a locally constant
integer. The path intersection theorem lets us extend a branch over one path
component at a time, starting with the usual two charts of the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.CWFirstHomology

universe u

variable {X : Type u} [TopologicalSpace X]

/-- An integer adjustment that makes real coordinates continuous on an open set. -/
def Branch (p : X → ℝ) (U : Set X) (f : X → ℤ) : Prop :=
  ∀ x ∈ U, ContinuousAt (fun y ↦ p y - f y) x

/-- Differences of branches are locally constant. -/
theorem branch_difference {p : X → ℝ} {f g : X → ℤ} {x : X}
    (hf : ContinuousAt (fun y ↦ p y - f y) x) (hg : ContinuousAt (fun y ↦ p y - g y) x) :
    ∀ᶠ y in 𝓝 x, f y - g y = f x - g x := by
  have h : ContinuousAt (fun y ↦ f y - g y) x := by
    rw [Int.isClosedEmbedding_coe_real.isEmbedding.continuousAt_iff]
    convert hg.sub hf using 1
    ext y
    simp
  exact h ((isOpen_discrete {f x - g x}).mem_nhds (mem_singleton _))

private theorem difference_eq {p : X → ℝ} {U V : Set X} {f g : X → ℤ}
    (hf : Branch p U f) (hg : Branch p V g) {x y : X} (h : JoinedIn (U ∩ V) x y) :
    f x - g x = f y - g y := by
  obtain ⟨γ, hγ⟩ := h
  have hc : IsLocallyConstant (fun t ↦ f (γ t) - g (γ t)) := by
    rw [IsLocallyConstant.iff_eventually_eq]
    exact fun t ↦ γ.continuous.continuousAt.eventually
      (branch_difference (hf _ (hγ t).1) (hg _ (hγ t).2))
  simpa using hc.apply_eq_of_preconnectedSpace 0 1

variable [LocallyPathConnectedSpace X] (hX : PathOverlap X)

include hX

private theorem extend_component [NormalSpace X] {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∪ V = univ) {p : X → ℝ} {f g : X → ℤ} (hf : Branch p U f)
    (hg : Branch p V g) (x : X) (hx : x ∈ U) :
    ∃ k, Branch p (pathComponentIn U x ∪ V) k := by
  classical
  let A := pathComponentIn U x
  have ho : IsOpen A := hU.pathComponentIn x
  have aux : ∀ D : Set X, ∃ n : ℤ, ∀ y ∈ A ∩ V, pathComponentIn V y = D → f y - g y = n := by
    intro D
    by_cases hd : ∃ z ∈ A ∩ V, pathComponentIn V z = D
    · obtain ⟨z, hz, rfl⟩ := hd
      refine ⟨f z - g z, fun y hy he ↦ difference_eq hf hg ?_⟩
      have hcov : A ∪ (V ∪ (U \ A)) = univ := by
        have : A ⊆ U := pathComponentIn_subset
        grind
      have hpath := hX ho (hV.union (open_diff_component hU x)) hcov
        ((isPathConnected_pathComponentIn hx).joinedIn y hy.1 z hz.1)
        (JoinedIn.mono (U := V) (show z ∈ pathComponentIn V y by
          rw [he]; exact mem_pathComponentIn_self hz.2) subset_union_left)
      exact hpath.mono fun a ha ↦
        ⟨pathComponentIn_subset ha.1, ha.2.resolve_right fun h ↦ h.2 ha.1⟩
    · exact ⟨0, fun y hy he ↦ (hd ⟨y, hy, he⟩).elim⟩
  choose n hn using aux
  let k := fun y ↦ if y ∈ A then f y else g y + n (pathComponentIn V y)
  refine ⟨k, fun y hy ↦ ?_⟩
  rcases hy with ha | hv
  · apply (hf y (pathComponentIn_subset ha)).congr
    filter_upwards [ho.mem_nhds ha] with z hz
    simp [k, hz]
  · apply ((hg y hv).sub (continuousAt_const (y := (n (pathComponentIn V y) : ℝ)))).congr
    filter_upwards [(hV.pathComponentIn y).mem_nhds (mem_pathComponentIn_self hv)] with z hz
    have he := pathComponentIn_congr hz
    have hk : k z = g z + n (pathComponentIn V y) := by
      unfold k
      split
      · rename_i ha
        have := hn _ z ⟨ha, pathComponentIn_subset hz⟩ he
        omega
      · rw [he]
    dsimp
    rw [hk, Int.cast_add, sub_sub]

variable [CompactSpace X] [T2Space X]

private theorem combine_branches {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∪ V = univ) {p : X → ℝ} {f g : X → ℤ} (hf : Branch p U f) (hg : Branch p V g) :
    ∃ k, Branch p univ k := by
  let P := fun S : Set X ↦ ∀ W : Set X, IsOpen W → V ⊆ W → (∃ r, Branch p W r) →
    ∃ T : Set X, IsOpen T ∧ W ⊆ T ∧ S ⊆ T ∧ ∃ r, Branch p T r
  have h : P Vᶜ := by
    refine hV.isClosed_compl.isCompact.induction_on (p := P) ?_ ?_ ?_ ?_
    · exact fun W hw _ hr ↦ ⟨W, hw, Subset.rfl, empty_subset _, hr⟩
    · intro S T hst hT W hw hv hr
      obtain ⟨R, ho, hl, hs, hr⟩ := hT W hw hv hr
      exact ⟨R, ho, hl, hst.trans hs, hr⟩
    · intro S T hs ht W hw hv hr
      obtain ⟨R, ho, hl, hs', hr⟩ := hs W hw hv hr
      obtain ⟨Q, hq, hq', ht', hr⟩ := ht R ho (hv.trans hl) hr
      exact ⟨Q, hq, hl.trans hq', union_subset (hs'.trans hq') ht', hr⟩
    · intro x hx
      have hu : x ∈ U := (show x ∈ U ∪ V by rw [hUV]; trivial).resolve_right hx
      have ho := hU.pathComponentIn x
      refine ⟨_, mem_nhdsWithin_of_mem_nhds (ho.mem_nhds (mem_pathComponentIn_self hu)), ?_⟩
      rintro W hw hv ⟨r, hr⟩
      have hcov : U ∪ W = univ := univ_subset_iff.mp (hUV ▸ union_subset_union_right _ hv)
      exact ⟨_, ho.union hw, subset_union_right, subset_union_left,
        extend_component hX hU hw hcov hf hr x hu⟩
  obtain ⟨T, _, hv, hc, hr⟩ := h V hV Subset.rfl ⟨g, hg⟩
  rwa [show T = univ by grind] at hr

/-- Local real lifts of a circle coordinate give a global real lift on a compact
locally path connected Hausdorff space with the path intersection condition. The input
`p` is an arbitrary pointwise representative of a coordinate modulo `ℤ`. -/
theorem global_branch (p : X → ℝ)
    (h : ∀ x, ∃ f : X → ℤ, ContinuousAt (fun y ↦ p y - f y) x) :
    ∃ f : X → ℤ, Continuous (fun y ↦ p y - f y) := by
  let U := fun a : ℝ ↦ {x | Int.fract (p x + a) ≠ 0}
  have hc : ∀ a, ∀ x ∈ U a, ContinuousAt (fun y ↦ Int.fract (p y + a)) x := by
    intro a x hx
    obtain ⟨f, hf⟩ := h x
    have hn : p x - f x + a ≠ (⌊p x - f x + a⌋ : ℝ) := by
      intro he
      apply hx
      rw [← Int.fract_sub_intCast (p x + a) (f x), add_sub_right_comm, he, Int.fract_intCast]
    apply ((continuousAt_fract hn).comp
      (f := fun y ↦ p y - (f y : ℝ) + a) (hf.add continuousAt_const)).congr
    filter_upwards with y
    simp [sub_add_eq_add_sub, Int.fract_sub_intCast]
  have ho : ∀ a, IsOpen (U a) := fun a ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦
    (hc a x hx) (isOpen_ne.mem_nhds hx)
  have hb : ∀ a, Branch p (U a) (fun y ↦ ⌊p y + a⌋) := by
    intro a x hx
    apply ((hc a x hx).sub (continuousAt_const (y := a))).congr
    filter_upwards with y
    change Int.fract (p y + a) - a = p y - ↑⌊p y + a⌋
    rw [Int.fract]
    ring
  have hcov : U 0 ∪ U (1 / 2) = univ := by
    refine eq_univ_of_forall fun x ↦ or_iff_not_imp_left.mpr fun hx ↦ ?_
    have hz : Int.fract (p x) = 0 := by simpa [U] using hx
    have he : p x = (⌊p x⌋ : ℝ) := sub_eq_zero.mp hz
    change Int.fract (p x + 1 / 2) ≠ 0
    rw [he, add_comm, Int.fract_add_intCast, Int.fract_eq_self.mpr (by norm_num)]
    norm_num
  obtain ⟨k, hk⟩ := combine_branches hX (ho _) (ho _) hcov (hb _) (hb _)
  exact ⟨k, continuous_iff_continuousAt.mpr fun x ↦ hk x trivial⟩

end TopologyByExample.CWFirstHomology
