/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Compactness.Bundle06
import Mathlib.Topology.TietzeExtension

/-!
# Normality from a compact Hausdorff exhaustion

A separating function on two closed sets extends over one compact stage at a time.
The final topology makes the resulting function continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ForbiddenTriples

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem extendStage (K D : Set X) [NormalSpace K] (hk : IsClosed K) (hd : IsClosed D)
    (f : X → ℝ) (hf : ContinuousOn f D) :
    ∃ g : X → ℝ, ContinuousOn g (D ∪ K) ∧ EqOn g f D := by
  let S := (Subtype.val : K → X) ⁻¹' D
  have hs : IsClosed S := hd.preimage continuous_subtypeVal
  let φ : C(S, ℝ) := ⟨fun y ↦ f y.val.val, hf.comp_continuous
    (continuous_subtypeVal.comp continuous_subtypeVal) fun y ↦ y.property⟩
  obtain ⟨ψ, hψ⟩ := φ.exists_restrict_eq hs
  let g : X → ℝ := Function.extend (Subtype.val : K → X) ψ f
  have he (y : K) : g y = ψ y := Subtype.val_injective.extend_apply _ _ y
  have hg : EqOn g f D := by
    intro x hx
    by_cases hxk : x ∈ K
    · exact (he ⟨x, hxk⟩).trans (DFunLike.congr_fun hψ (⟨⟨x, hxk⟩, hx⟩ : S))
    · exact Function.extend_apply' _ _ x fun ⟨y, hy⟩ ↦ hxk (hy ▸ y.property)
  refine ⟨g, (hf.congr hg).union_of_isClosed ?_ hd hk, hg⟩
  rw [continuousOn_iff_continuous_domRestrict]
  exact ψ.continuous.congr fun y ↦ (he y).symm

private theorem stageClosed (K : ℕ → Set X) (hm : Monotone K)
    (hk : ∀ n, IsCompact (K n)) (ht : ∀ n, T2Space (K n))
    (hc : ∀ A : Set X, (∀ n, IsClosed ((Subtype.val : K n → X) ⁻¹' A)) → IsClosed A)
    (n : ℕ) : IsClosed (K n) := by
  apply hc
  intro m
  rcases le_total m n with h | h
  · have he : (Subtype.val : K m → X) ⁻¹' K n = univ :=
      eq_univ_of_forall fun y ↦ hm h y.property
    rw [he]
    exact isClosed_univ
  · have : CompactSpace (K n) := isCompact_iff_compactSpace.mp (hk n)
    have he : (Subtype.val : K m → X) ⁻¹' K n = range (Set.inclusion (hm h)) := by
      ext x
      exact ⟨fun hx ↦ ⟨⟨x, hx⟩, Subtype.ext rfl⟩, fun ⟨y, hy⟩ ↦ hy ▸ y.property⟩
    rw [he]
    exact (isCompact_range (continuous_inclusion _)).isClosed

private theorem extendExhaustion (K : ℕ → Set X) (hm : Monotone K)
    (hk : ∀ n, IsCompact (K n)) (ht : ∀ n, T2Space (K n))
    (hu : ⋃ n, K n = univ)
    (hc : ∀ A : Set X, (∀ n, IsClosed ((Subtype.val : K n → X) ⁻¹' A)) → IsClosed A)
    (D : Set X) (hd : IsClosed D) (f : X → ℝ) (hf : ContinuousOn f D) :
    ∃ g : X → ℝ, Continuous g ∧ EqOn g f D := by
  have hclosed := stageClosed K hm hk ht hc
  have hcs (n) : CompactSpace (K n) := isCompact_iff_compactSpace.mp (hk n)
  let F (n : ℕ) := {g : X → ℝ // ContinuousOn g (D ∪ K n)}
  have step (n : ℕ) (g : F n) : ∃ g' : F (n + 1), EqOn g'.val g.val (D ∪ K n) := by
    obtain ⟨k, hk', he⟩ := extendStage (K (n + 1)) _ (hclosed _) (hd.union (hclosed n))
      g.val g.property
    rw [union_assoc, union_eq_self_of_subset_left (hm (Nat.le_succ n))] at hk'
    exact ⟨⟨k, hk'⟩, he⟩
  obtain ⟨g₀, hg₀, he₀⟩ := extendStage (K 0) _ (hclosed 0) hd f hf
  let G : (n : ℕ) → F n := Nat.rec (motive := F) ⟨g₀, hg₀⟩ (fun n g ↦ (step n g).choose)
  have hcompat {n m : ℕ} (hle : n ≤ m) : EqOn (G m).val (G n).val (D ∪ K n) := by
    induction m, hle using Nat.le_induction with
    | base => exact fun _ _ ↦ rfl
    | succ m h ih =>
      exact fun _ hx ↦ ((step m (G m)).choose_spec
        (union_subset_union_right D (hm h) hx)).trans (ih hx)
  choose i hi using fun x : X ↦ mem_iUnion.mp (hu.symm ▸ mem_univ x : x ∈ ⋃ n, K n)
  let g := fun x ↦ (G (i x)).val x
  have he (n : ℕ) : EqOn g (G n).val (D ∪ K n) := by
    intro x hx
    rcases le_total n (i x) with h | h
    · exact hcompat h hx
    · exact (hcompat h (.inr (hi x))).symm
  refine ⟨g, continuous_iff_isClosed.mpr ?_, fun _ hx ↦ (he 0 (.inl hx)).trans (he₀ hx)⟩
  intro S hS
  apply hc
  intro n
  have hg : ContinuousOn g (K n) :=
    ((G n).property.congr (he n)).mono subset_union_right
  exact hS.preimage hg.domRestrict

/-- A compact Hausdorff exhaustion detecting closed sets makes the space normal Hausdorff. -/
theorem f20_1 (X : Type u) [TopologicalSpace X] (h : CompactTests.KOmega true X)
    (hn : ¬(NormalSpace X ∧ T2Space X)) : False := by
  classical
  obtain ⟨K, hm, hk, ht', hu, hc⟩ := h.out
  have ht := ht' rfl
  have : T1Space X := by
    constructor
    intro x
    apply hc
    intro n
    by_cases hx : x ∈ K n
    · have he : (Subtype.val : K n → X) ⁻¹' {x} = {⟨x, hx⟩} := by
        ext y
        exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
      rw [he]
      exact isClosed_singleton
    · have he : (Subtype.val : K n → X) ⁻¹' {x} = ∅ :=
        eq_empty_of_forall_notMem fun y hy ↦ hx ((show y.val = x from hy) ▸ y.property)
      rw [he]
      exact isClosed_empty
  have hnormal : NormalSpace X := by
    constructor
    intro A B ha hb hd
    let f := fun x ↦ if x ∈ A then (0 : ℝ) else 1
    have hfa : EqOn f (fun _ ↦ 0) A := fun _ hx ↦ ite_eq_left hx
    have hfb : EqOn f (fun _ ↦ 1) B := fun _ hx ↦ ite_eq_right (disjoint_left.mp hd.symm hx)
    have hf := (continuousOn_const.congr hfa).union_of_isClosed (continuousOn_const.congr hfb)
      ha hb
    obtain ⟨g, hg, he⟩ := extendExhaustion K hm hk ht hu hc _ (ha.union hb) f hf
    refine ⟨_, _, isOpen_lt hg (continuous_const (y := (1 : ℝ) / 2)),
      isOpen_lt (continuous_const (y := (1 : ℝ) / 2)) hg, ?_, ?_, ?_⟩
    · intro x hx
      change g x < 1 / 2
      rw [he (.inl hx), hfa hx]
      norm_num
    · intro x hx
      change 1 / 2 < g x
      rw [he (.inr hx), hfb hx]
      norm_num
    · exact disjoint_left.mpr fun _ ha hb ↦ (lt_asymm ha hb)
  exact hn ⟨hnormal, inferInstance⟩

end TopologyByExample.ForbiddenTriples
