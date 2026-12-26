/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniformCpPerfect
import TopologyByExample.Theorems.CpInterpolation
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Testing closed sets by perturbations at a spare coordinate

Given a closed set in a uniformly dense, hereditarily normal subspace Y, use
a countable family of auxiliary closed sets in the full product. Removing the
intersection of such a set with the given closed set leaves a normal dense
subspace. The two remaining closed traces have a countable separating test.

The auxiliary sets will be chosen so that an approximant can be moved outside
the set at an extra coordinate, keeping its values on the test. This gives a
countable test for the original closed set.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.UniformCpPerfect

open TkachukCpOpenProblems

variable {X : Type} [TopologicalSpace X] {Y : Set (CpSpace X)}

/-- At scale r choose countably many closed subsets of the product. Each
function f has an approximant in one of them. At some coordinate outside any
given finite test the constraint can be violated by a value within r of f. -/
@[expose] def SpareCoordinates (Y : Set (CpSpace X)) (r : ℝ) : Prop :=
  ∃ (ι : Type) (_ : Countable ι) (S : Set X) (_ : S.Countable) (L : ι → Set (X → ℝ)),
    (∀ i, IsClosed (L i)) ∧
    (∀ i (F : Finset X), ∃ x ∉ F, ∃ v : ℝ, ∀ z : X → ℝ, z x = v → z ∉ L i) ∧
    ∀ f : CpSpace X, ∃ (i : ι) (y : Y), y.val.val ∈ L i ∧
      (∀ x, |y.val.val x - f.val x| < r) ∧
      ∀ F : Finset X, ∃ x ∈ S, x ∉ F ∧ ∃ v : ℝ, |v - f.val x| < r ∧
        ∃ δ : ℝ, 0 < δ ∧ ∀ z : X → ℝ, |z x - v| < δ → z ∉ L i

private theorem separate [T35Space X] [CompletelyNormalSpace Y] (hY : IsUniformlyDenseInCp Y)
    {B : Set Y} (hB : IsClosed B) {L : Set (X → ℝ)} (hL : IsClosed L)
    (ht : ∀ F : Finset X, ∃ x ∉ F, ∃ v : ℝ, ∀ z : X → ℝ, z x = v → z ∉ L) :
    ∃ D : Set X, D.Countable ∧ ∀ y : Y, y.val.val ∈ L → y ∉ B →
      ∃ F : Finset X, (F : Set X) ⊆ D ∧ ∃ s : ℝ, 0 < s ∧
        ∀ b ∈ B, b.val.val ∉ L → ¬∀ x ∈ F, |b.val.val x - y.val.val x| < s := by
  classical
  let Z := {f : CpSpace X | ∃ hf : f ∈ Y, f.val ∈ L → (⟨f, hf⟩ : Y) ∉ B}
  have hs : Z ⊆ Y := fun _ hf ↦ hf.choose
  have hi := IsEmbedding.inclusion hs
  have : CompletelyNormalSpace Z := hi.isInducing.completelyNormalSpace
  have hd : IsDenseInducing (fun z : Z ↦ z.val.val) := by
    have he : IsInducing (fun z : Z ↦ z.val.val) := (dense hY).isInducing.comp hi.isInducing
    refine ⟨he, fun f ↦ mem_closure_iff.mpr ?_⟩
    intro U hu hf
    obtain ⟨F, _, ho, hF⟩ := isOpen_pi_iff.mp hu f hf
    obtain ⟨x, hx, v, hv⟩ := ht F
    let g := Function.update f x v
    have hg : g ∈ U ∩ Lᶜ := by
      refine ⟨hF fun z hz ↦ ?_, hv g (Function.update_self ..)⟩
      rw [show g z = f z from Function.update_of_ne (by rintro rfl; contradiction) _ _]
      exact (ho z hz).2
    obtain ⟨y, hy, hy'⟩ := (dense hY).dense.exists_mem_open (hu.inter hL.isOpen_compl) ⟨g, hg⟩
    refine ⟨_, hy, ⟨y.val, y.property, fun h ↦ (hy' h).elim⟩, rfl⟩
  let T := (fun z : Z ↦ z.val.val) ⁻¹' L
  have hdj : Disjoint T (inclusion hs ⁻¹' B) :=
    disjoint_left.mpr fun y hy hz ↦ y.property.choose_spec hy hz
  obtain ⟨D, hD, hd'⟩ := test_pair_dense hd (hB.preimage hi.continuous) T
    (hL.preimage hd.continuous) hdj
  refine ⟨D, hD, fun y hy hy' ↦ ?_⟩
  let z : Z := ⟨y.val, y.property, fun _ ↦ hy'⟩
  obtain ⟨F, hF, s, hs', ht'⟩ := hd' z hy
  exact ⟨F, hF, s, hs', fun b hb hb' ↦ ht' ⟨b.val, b.property, fun h ↦ (hb' h).elim⟩ hb⟩

private theorem one_scale [T35Space X] [CompletelyNormalSpace Y] (hY : IsUniformlyDenseInCp Y)
    (A : Set (CpSpace X)) {r : ℝ} (hr : 0 < r) (h : SpareCoordinates Y r) :
    ∃ D : Set X, D.Countable ∧ ∀ f : CpSpace X,
      (∀ y : Y, (∀ x, |y.val.val x - f.val x| < r) → y ∉ thick Y A r) →
      ∃ F : Finset X, (F : Set X) ⊆ D ∧ ∀ a ∈ A, ¬∀ x ∈ F, |a.val x - f.val x| < r := by
  classical
  obtain ⟨ι, _, S, hS, L, hc, ht, ha⟩ := h
  choose E he hsep using fun i ↦ separate hY
    (show IsClosed (thick Y A r) from isClosed_closure) (hc i) (ht i)
  refine ⟨S ∪ ⋃ i, E i, hS.union (countable_iUnion he), fun f hf ↦ ?_⟩
  obtain ⟨i, y, hy, hy', hmove⟩ := ha f
  obtain ⟨F, hF, s, hs, hs'⟩ := hsep i y hy (hf y hy')
  obtain ⟨x, hx, hx', v, hv, δ, hδ, hδ'⟩ := hmove F
  refine ⟨insert x F, fun t ht' ↦ ?_, fun a ha' he' ↦ ?_⟩
  · rcases Finset.mem_insert.mp ht' with rfl | ht'
    · exact .inl hx
    · exact .inr (mem_iUnion.mpr ⟨i, hF ht'⟩)
  let u := Function.update y.val.val x v
  obtain ⟨g, hg⟩ := PointwiseFunctionSpace.exists_interpolant (insert x F).finite_toSet u
  let w : CpSpace X := ⟨g.toFun, g.toContinuousMap.continuous⟩
  have hxw : w.val x = v := (hg x (Finset.mem_insert_self ..)).trans (Function.update_self ..)
  have hfw : ∀ t ∈ F, w.val t = y.val.val t := fun t ht' ↦
    (hg t (Finset.mem_insert_of_mem ht')).trans (Function.update_of_ne
      (by rintro rfl; contradiction) _ _)
  have hclose : ∀ t ∈ insert x F, |w.val t - a.val t| < 2 * r := by
    intro t ht'
    have hu : |w.val t - f.val t| < r := by
      rcases Finset.mem_insert.mp ht' with rfl | ht'
      · rwa [hxw]
      · rw [hfw t ht']
        exact hy' t
    obtain ⟨h₁, h₂⟩ := abs_lt.mp (he' t ht')
    rw [abs_lt] at hu ⊢
    constructor <;> linarith
  obtain ⟨b, hb, hb'⟩ := clamp hY hr ha' w hclose (lt_min hs hδ)
  have hbx := (lt_min_iff.mp (hb' x (Finset.mem_insert_self ..))).2
  rw [hxw] at hbx
  refine hs' b hb (hδ' _ hbx) fun t ht' ↦ ?_
  rw [← hfw t ht']
  exact (lt_min_iff.mp (hb' t (Finset.mem_insert_of_mem ht'))).1

/-- A uniformly dense hereditarily normal piece admitting spare coordinates
at every scale forces perfect normality of the full space. -/
theorem perfect_of_spare [T35Space X] [CompletelyNormalSpace Y] (hY : IsUniformlyDenseInCp Y)
    (h : ∀ r : ℝ, 0 < r → SpareCoordinates Y r) : PerfectlyNormalSpace (CpSpace X) := by
  apply criterion
  intro A _ r hr
  let B := thick Y A r
  let C := closure ((Subtype.val : Y → CpSpace X) '' B)
  choose E he ht using fun n : ℕ ↦ one_scale hY C Nat.one_div_pos_of_nat
    (h (1 / (n + 1 : ℝ)) Nat.one_div_pos_of_nat)
  refine ⟨⋃ n, E n, countable_iUnion he, fun f hf ↦ ?_⟩
  obtain ⟨y, hy⟩ := approx hY f hr
  have hyC : y.val ∉ C := by
    have hc : IsClosed B := isClosed_closure
    have hi : IsInducing (Subtype.val : Y → CpSpace X) := IsInducing.subtypeVal
    have heq := hi.closure_eq_preimage_closure_image B
    rw [hc.closure_eq] at heq
    exact fun h' ↦ hf Y y hy ((Set.ext_iff.mp heq y).mpr h')
  obtain ⟨n, hn⟩ := avoid (show IsClosed C from isClosed_closure) hyC
  obtain ⟨F, hF, ht'⟩ := ht n y.val (hn Y)
  exact ⟨Y, hY, y, hy, F, hF.trans (subset_iUnion _ n), _, Nat.one_div_pos_of_nat,
    fun b hb ↦ ht' b.val (subset_closure (mem_image_of_mem _ hb))⟩

end TopologyByExample.OpenProblems.Resolved.UniformCpPerfect
