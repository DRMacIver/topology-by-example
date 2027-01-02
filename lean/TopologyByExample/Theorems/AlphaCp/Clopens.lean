/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Cutoffs
public import TopologyByExample.Theorems.AlphaBranch.Repeated
public import TopologyByExample.Theorems.AlphaCp.Boolean
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaReflection
import Mathlib.Topology.Clopen

/-!
# The five uniform clopen tests

Code clopen sets by characteristic functions. In the other direction
record the sets where a sequence of Boolean functions differs from its
limit. For all five α-properties, testing every orthogonal topology
with clopen memberships gives exactly the property of the pointwise
space of Boolean functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.PointwiseFunctionSpace

open Alpha Alpha.Orthogonal

variable {X : Type*} [TopologicalSpace X]

private theorem bool_tendsto {f : PointwiseFunctionSpace X Bool}
    {u : ℕ → PointwiseFunctionSpace X Bool} :
    Tendsto u atTop (𝓝 f) ↔ ∀ x, ∀ᶠ i in atTop, (u i).toFun x = f.toFun x := by
  rw [isEmbedding_toFun.tendsto_nhds_iff, tendsto_pi_nhds]
  exact forall_congr' fun x ↦ ⟨fun h ↦ h.eventually
    ((isOpen_discrete {f.toFun x}).mem_nhds rfl),
    fun h ↦ (tendsto_const_nhds (x := f.toFun x)).congr' (h.mono fun _ he ↦ he.symm)⟩

private theorem different (f g : PointwiseFunctionSpace X Bool) :
    IsClopen {x | f.toFun x ≠ g.toFun x} :=
  (isClopen_discrete {p : Bool × Bool | p.1 ≠ p.2}).preimage
    (f.toContinuousMap.continuous.prodMk g.toContinuousMap.continuous)

private theorem bool_array {V : ℕ → ℕ → Set X} (hv : ∀ i k, IsClopen (V i k))
    (he : ∀ x i, ∀ᶠ k in atTop, x ∉ V i k) :
    ∃ s : ℕ → ℕ → PointwiseFunctionSpace X Bool,
      (∀ i, Tendsto (s i) atTop (𝓝 (constant X false))) ∧
      ∀ i k x, (s i k).toFun x = false → x ∉ V i k := by
  refine ⟨fun i k ↦ ⟨⟨(V i k).boolIndicator,
    (continuous_boolIndicator_iff_isClopen _).mpr (hv i k)⟩⟩,
    fun i ↦ bool_tendsto.mpr fun x ↦ ?_, fun i k x ↦ (notMem_iff_boolIndicator _ _).mpr⟩
  exact (he x i).mono fun k h ↦ (notMem_iff_boolIndicator _ _).mp h

/-- The uniform cofinite test for clopen memberships amounts to α₁
in the Boolean-valued function space. -/
theorem one_clopen_iff :
    OnFamilies .one (fun U : Set X ↦ IsClopen U) ↔ Space .one (PointwiseFunctionSpace X Bool) := by
  constructor
  · intro h
    refine ⟨fun f ↦ one_iff_cone.mpr fun s hs ↦ ?_⟩
    obtain ⟨d, hd⟩ := h.cutoffs (fun i k ↦ {x | (s i k).toFun x ≠ f.toFun x})
      (fun _ _ ↦ different _ _)
      (fun x i ↦ (bool_tendsto.mp (hs i) x).mono fun _ he hn ↦ hn he)
    refine ⟨d, fun g hg ↦ bool_tendsto.mpr fun x ↦ ?_⟩
    filter_upwards [hd x, hg] with i hi hgi
    exact not_not.mp (hi _ hgi)
  intro h
  refine one_of_cutoffs fun V hv he ↦ ?_
  obtain ⟨s, hs, hV⟩ := bool_array hv he
  obtain ⟨d, hd⟩ := Selects.uniform (h.out _) hs
  refine ⟨d, fun x ↦ ?_⟩
  have hc : Continuous (fun u : PointwiseFunctionSpace X Bool ↦ u.toFun x) :=
    (continuous_apply x).comp isEmbedding_toFun.continuous
  exact (hd _ (((isOpen_discrete {false}).preimage hc).mem_nhds rfl)).mono
    fun i hi m hm ↦ hV i m x (hi m hm)

/-- The uniform hit test for clopen memberships amounts to α₂ in
the Boolean-valued function space. -/
theorem four_clopen_iff :
    OnFamilies .four (fun U : Set X ↦ IsClopen U) ↔ Space .two (PointwiseFunctionSpace X Bool) := by
  have hu : ∀ U : ℕ → Set X, (∀ i, IsClopen (U i)) → ∀ n, IsClopen (⋃ i ∈ Iic n, U i) :=
    fun _ h n ↦ (finite_Iic n).isClopen_biUnion fun i _ ↦ h i
  constructor
  · intro h
    refine ⟨fun f ↦ two_iff_diagonal.mpr fun s hs ↦ ?_⟩
    obtain ⟨g, hg⟩ := h.diagonal hu (fun i k ↦ {x | (s i k).toFun x ≠ f.toFun x})
      (fun _ _ ↦ different _ _)
      (fun x i ↦ (bool_tendsto.mp (hs i) x).mono fun _ he hn ↦ hn he)
    exact ⟨g, bool_tendsto.mpr fun x ↦ (hg x).mono fun _ hi ↦ not_not.mp hi⟩
  intro h
  refine (Orthogonal.two_iff_four hu).mp (Orthogonal.two_of_diagonal fun V hv he ↦ ?_)
  obtain ⟨s, hs, hV⟩ := bool_array hv he
  obtain ⟨g, hg⟩ := two_iff_diagonal.mp (h.out _) s hs
  exact ⟨g, fun x ↦ (bool_tendsto.mp hg x).mono fun _ hi ↦ hV _ _ _ hi⟩

/-- Exact correspondence for every level in the hierarchy. -/
theorem clopen_iff_bool (k : Kind) :
    OnFamilies k (fun U : Set X ↦ IsClopen U) ↔ Space k (PointwiseFunctionSpace X Bool) := by
  have aux (l : Kind) (h₂ : Kind.two.index ≤ l.index) (h₄ : l.index ≤ Kind.four.index) :
      OnFamilies l (fun U : Set X ↦ IsClopen U) ↔ Space l (PointwiseFunctionSpace X Bool) := by
    constructor
    · intro h
      refine (four_clopen_iff.mp fun A ha ↦ ?_).weaken h₂
      let := Orthogonal.topology (range A)
      exact (h A ha).weaken h₄
    intro h A ha
    have : Space .four (PointwiseFunctionSpace X Bool) := h.weaken h₄
    have ht := (Orthogonal.two_iff_four (P := fun U : Set X ↦ IsClopen U)
      (fun _ hu n ↦ (finite_Iic n).isClopen_biUnion fun i _ ↦ hu i)).mpr
      (four_clopen_iff.mpr two_bool_of_four)
    let := Orthogonal.topology (range A)
    exact (ht A ha).weaken h₂
  cases k
  · exact one_clopen_iff
  · rw [← Orthogonal.one_iff_half, one_clopen_iff]
    exact ⟨one_half, fun _ ↦ one_bool_of_half (Y := Bool)⟩
  · exact aux _ (by decide) (by decide)
  · exact aux _ (by decide) (by decide)
  · exact aux _ (by decide) (by decide)

end TopologyByExample.PointwiseFunctionSpace
