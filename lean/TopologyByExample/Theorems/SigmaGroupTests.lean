/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupShrink
public import TopologyByExample.Spaces.OrdinalFunctionIntersection

/-!
# Finite identity tests with countable exceptions

An embedding into a Σ-product supplies countably many open tests at
each coordinate. Every point passes all tests except possibly at
countably many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open OrdinalFunction

variable {G I : Type} [Group G] [TopologicalSpace G]

/-- Finite intersections of the tests form a local base at the identity. -/
structure Presentation (G I : Type) [Group G] [TopologicalSpace G] where
  /-- Elementary tests. -/
  test : I → ℕ → Set G
  basic : ∀ i n, IsOpen (test i n) ∧ 1 ∈ test i n
  /-- Possible exceptional coordinates of each point. -/
  support : G → Set I
  countable : ∀ x, (support x).Countable
  passes : ∀ x i, i ∉ support x → ∀ n, x ∈ test i n
  refines : ∀ U ∈ 𝓝 (1 : G), ∃ F : Finset I, ∃ l : I → ℕ,
    ∀ x, (∀ i ∈ F, x ∈ test i (l i)) → x ∈ U

theorem presentation (h : SigmaEmbedding G) : ∃ I : Type, Nonempty (Presentation G I) := by
  classical
  obtain ⟨I, Y, t, a, e, hfirst, he, hs⟩ := h
  choose B hb using fun i ↦ (𝓝 (e 1 i)).exists_antitone_basis
  let T (i : I) (n : ℕ) := {x | e x i ∈ interior (B i n)}
  have ht (i : I) (n : ℕ) : IsOpen (T i n) ∧ 1 ∈ T i n :=
    ⟨isOpen_interior.preimage ((continuous_apply i).comp he.continuous),
      mem_interior_iff_mem_nhds.mpr ((hb i).mem n)⟩
  refine ⟨I, ⟨⟨T, ht, fun x ↦ {i | e x i ≠ e 1 i}, ?_, ?_, ?_⟩⟩⟩
  · intro x
    refine ((hs x).union (hs 1)).mono ?_
    intro i hi
    by_contra hmiss
    exact hi ((not_not.mp (mt Or.inl hmiss)).trans (not_not.mp (mt Or.inr hmiss)).symm)
  · intro x i hi n
    have hx : e x i = e 1 i := not_not.mp hi
    change e x i ∈ interior (B i n)
    rw [hx]
    exact (ht i n).2
  · intro U hu
    rw [he.isInducing.nhds_eq_comap, nhds_pi] at hu
    obtain ⟨⟨F, l⟩, ⟨hf, -⟩, hsub⟩ :=
      ((hasBasis_pi fun i ↦ (hb i).toHasBasis).comap e).mem_iff.mp hu
    exact ⟨hf.toFinset, l, fun x h ↦ hsub (show e x ∈ F.pi (fun i ↦ B i (l i))
      from fun i hi ↦ interior_subset (h i (hf.mem_toFinset.mpr hi)))⟩

namespace Presentation

variable (p : Presentation G I)

/-- The neighbourhood cut out by a finite conjunction of elementary tests. -/
def region (F : Finset I) (l : I → ℕ) : Region G :=
  ⟨⋂ i ∈ F, p.test i (l i), (isOpen_biInter_finset
    fun i _ ↦ (p.basic i (l i)).1).mem_nhds
      (mem_iInter₂.mpr fun i _ ↦ (p.basic i (l i)).2)⟩

theorem mem_region {F : Finset I} {l : I → ℕ} {x : G} :
    x ∈ (p.region F l).val ↔ ∀ i ∈ F, x ∈ p.test i (l i) :=
  mem_iInter₂

theorem open_region (F : Finset I) (l : I → ℕ) : IsOpen (p.region F l).val :=
  isOpen_biInter_finset fun i _ ↦ (p.basic i (l i)).1

theorem region_congr (F : Finset I) {l k : I → ℕ} (h : ∀ i ∈ F, l i = k i) :
    p.region F l = p.region F k := by
  ext x
  rw [mem_region, mem_region]
  exact forall_congr' fun i ↦ forall_congr' fun hi ↦ by rw [h i hi]

end Presentation

end TopologyByExample.SigmaGroup
