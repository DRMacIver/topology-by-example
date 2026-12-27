/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProductWinding
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Linarith

/-!
# Pairs of minimum points in a level relation

For a real function on a continuum, the pairs of points with equal
value form a closed relation. All pairs of minimum points lie in its
diagonal component. This is a connected version of climbing both sides
of a mountain at the same height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ProductWinding

variable {X : Type*} [TopologicalSpace X] [PreconnectedSpace X] [CompactSpace X]

private theorem mem_slit_of_nonneg {z : ℂ} (hn : z ≠ 0) (h : 0 ≤ z.re) :
    z ∈ Complex.slitPlane := by
  rcases h.eq_or_lt with he | he
  · exact Or.inr fun hi ↦ hn (Complex.ext he.symm hi)
  exact Or.inl he

private theorem minimum_obstruction {u : X → ℝ} (hu : Continuous u) (a b : X)
    (ha : ∀ x, u a ≤ u x) (hb : ∀ x, u b ≤ u x)
    {g : X × X → ℝ} (hg : Continuous g) (hd : ∀ x, 0 < g (x, x))
    (hne : ∀ x y, u x = u y → g (x, y) ≠ 0) (hn : g (a, b) < 0) : False := by
  let f (z : X × X) : ℂ := ⟨u z.1 - u z.2, g z⟩
  have hf : Continuous f := Complex.equivRealProdCLM.symm.continuous.comp
    (((hu.comp continuous_fst).sub (hu.comp continuous_snd)).prodMk hg)
  have hzero (z) : f z ≠ 0 := by
    intro he
    exact hne z.1 z.2 (sub_eq_zero.mp (congrArg Complex.re he)) (congrArg Complex.im he)
  have hl (y) : -f (a, y) ∈ Complex.slitPlane :=
    mem_slit_of_nonneg (neg_ne_zero.mpr (hzero _)) (neg_nonneg.mpr (sub_nonpos.mpr (ha y)))
  have hr (x) : f (x, b) ∈ Complex.slitPlane :=
    mem_slit_of_nonneg (hzero _) (sub_nonneg.mpr (hb x))
  have h₁ : IsPreconnected (range fun x : X ↦ (x, b)) :=
    isPreconnected_range (continuous_id.prodMk continuous_const)
  have h₂ : IsPreconnected (range fun x : X ↦ (x, x)) :=
    isPreconnected_range (continuous_id.prodMk continuous_id)
  refine no_turn hf hzero a b a hl hr hn (hd a)
    (h₁.union (b, b) (show (b, b) ∈ range (fun x : X ↦ (x, b)) from ⟨b, rfl⟩)
      (show (b, b) ∈ range (fun x : X ↦ (x, x)) from ⟨b, rfl⟩) h₂)
    (Or.inl ⟨a, rfl⟩) (Or.inr ⟨a, rfl⟩) ?_
  rintro _ (⟨x, rfl⟩ | ⟨x, rfl⟩)
  · exact hr x
  exact Or.inr (hd x).ne'

/-- Every pair of minimum points lies in the component of the diagonal
in the relation of equal values. The conclusion persists for any closed
relation containing that relation. -/
theorem minimum_pair [T2Space X] {u : X → ℝ} (hu : Continuous u)
    {M : Set (X × X)} (hm : IsClosed M) (he : ∀ x y, u x = u y → (x, y) ∈ M)
    (a b : X) (ha : ∀ x, u a ≤ u x) (hb : ∀ x, u b ≤ u x) :
    (a, b) ∈ connectedComponentIn M (a, a) := by
  have : CompactSpace M := isCompact_iff_compactSpace.mp hm.isCompact
  let d (x : X) : M := ⟨(x, x), he _ _ rfl⟩
  have hd : Continuous d := (continuous_id.prodMk continuous_id).subtype_mk _
  let c : M := ⟨(a, b), he _ _ ((ha b).antisymm (hb a))⟩
  rw [connectedComponentIn_eq_image (he a a rfl)]
  refine ⟨c, ?_, rfl⟩
  rw [connectedComponent_eq_iInter_isClopen, mem_iInter]
  rintro ⟨A, hA, haA⟩
  change c ∈ A
  by_contra hc
  have hdiag (x) : d x ∈ A :=
    ((hA.preimage hd).eq_univ ⟨a, haA⟩).symm.subset (mem_univ x)
  let i := Subtype.val (p := (· ∈ M))
  have hsep : Disjoint (i '' Aᶜ) (i '' A) :=
    disjoint_image_of_injective Subtype.val_injective disjoint_compl_left
  obtain ⟨v, hv₀, hv₁, -⟩ := exists_continuous_zero_one_of_isClosed
    (hm.isClosedMap_subtypeVal Aᶜ hA.compl.1) (hm.isClosedMap_subtypeVal A hA.1) hsep
  let g (z : X × X) := 2 * v z - 1
  have h₀ (z : M) (hz : z ∉ A) : g z = -1 := by
    have hv : v z = 0 := hv₀ (mem_image_of_mem _ hz)
    simp [g, hv]
  have h₁ (z : M) (hz : z ∈ A) : g z = 1 := by
    have hv : v z = 1 := hv₁ (mem_image_of_mem _ hz)
    unfold g
    rw [hv]
    linarith
  refine minimum_obstruction hu a b ha hb
    (g := g) ((continuous_const.mul v.continuous).sub continuous_const)
    (fun x ↦ zero_lt_one.trans_eq (h₁ _ (hdiag x)).symm) ?_ ?_
  · intro x y hxy
    let z : M := ⟨(x, y), he x y hxy⟩
    change g z ≠ 0
    by_cases hz : z ∈ A
    · rw [h₁ z hz]
      exact one_ne_zero
    rw [h₀ z hz]
    exact neg_ne_zero.mpr one_ne_zero
  change g c < 0
  rw [h₀ c hc]
  exact neg_neg_of_pos zero_lt_one

end TopologyByExample.ProductWinding
