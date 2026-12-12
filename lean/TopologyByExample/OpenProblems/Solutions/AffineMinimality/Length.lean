/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Algebra.FilterBasis

/-!
# Conjugates of a continuous length on a topological group

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Filter Topology
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.AffineMinimality

variable {G : Type*} [Group G]

private def tube (l : G → ℝ) (F : Finset G) (r : ℝ) : Set G :=
  {g | ∀ x ∈ F, l (x⁻¹ * g * x) < r}

@[instance_reducible] private noncomputable def tubes (l : G → ℝ) (h1 : l 1 = 0)
    (hm : ∀ a b, l (a * b) ≤ l a + l b) (hi : ∀ a, l a⁻¹ = l a) :
    GroupFilterBasis G := by
  classical
  refine { sets := {U | ∃ F r, 0 < r ∧ U = tube l F r}
           nonempty := ⟨tube l ∅ 1, ∅, 1, one_pos, rfl⟩
           inter_sets := ?_, one' := ?_, mul' := ?_, inv' := ?_, conj' := ?_ }
  · rintro _ _ ⟨F,r,hr,rfl⟩ ⟨F',r',hr',rfl⟩
    refine ⟨_, ⟨F ∪ F', min r r', lt_min hr hr', rfl⟩, ?_⟩
    intro g hg
    exact ⟨fun x hx => (hg x (Finset.mem_union_left _ hx)).trans_le (min_le_left ..),
      fun x hx => (hg x (Finset.mem_union_right _ hx)).trans_le (min_le_right ..)⟩
  · rintro _ ⟨F,r,hr,rfl⟩ x hx
    simpa [h1] using hr
  · rintro _ ⟨F,r,hr,rfl⟩
    refine ⟨_, ⟨F, r/2, by positivity, rfl⟩, ?_⟩
    rintro _ ⟨g,hg,h,hh,rfl⟩ x hx
    have e : x⁻¹ * (g*h) * x = (x⁻¹*g*x) * (x⁻¹*h*x) := by group
    rw [e]
    have a := hm (x⁻¹*g*x) (x⁻¹*h*x)
    linarith [hg x hx, hh x hx]
  · rintro _ ⟨F,r,hr,rfl⟩
    refine ⟨_, ⟨F,r,hr,rfl⟩, ?_⟩
    intro g hg x hx
    change l (x⁻¹*g⁻¹*x) < r
    rw [show x⁻¹*g⁻¹*x = (x⁻¹*g*x)⁻¹ by group, hi]
    exact hg x hx
  · rintro y _ ⟨F,r,hr,rfl⟩
    refine ⟨_, ⟨F.image (fun x => y⁻¹*x),r,hr,rfl⟩, ?_⟩
    intro g hg x hx
    convert hg (y⁻¹*x) (Finset.mem_image_of_mem _ hx) using 2; group

/-- A continuous length whose conjugates separate points yields a strictly coarser Hausdorff
group topology if its finitely many conjugate tests can be simultaneously arbitrarily small
outside one fixed identity neighborhood. -/
theorem not_minimal_of_length [t : TopologicalSpace G] [IsTopologicalGroup G]
    (l : G → ℝ) (h1 : l 1 = 0) (hm : ∀ a b, l (a * b) ≤ l a + l b)
    (hi : ∀ a, l a⁻¹ = l a) (hc : Continuous l)
    (hsep : ∀ g ≠ 1, ∃ x, 0 < l (x⁻¹ * g * x))
    (U : Set G) (hU : U ∈ 𝓝 (1 : G))
    (hF : ∀ (F : Finset G) (r : ℝ), 0 < r → ∃ g ∉ U, ∀ x ∈ F, l (x⁻¹ * g * x) < r) :
    ¬ IsMinimalGroup G := by
  classical
  let B := tubes l h1 hm hi
  have hle : t ≤ B.topology := by
    apply le_of_nhds_le_nhds
    intro g
    apply B.nhds_hasBasis g |>.ge_iff.mpr
    rintro _ ⟨F,r,hr,rfl⟩
    have h0 : IsOpen (tube l F r) := by
      have he : tube l F r = ⋂ x ∈ (F : Set G), {g : G | l (x⁻¹*g*x) < r} := by
        ext; simp [tube]
      rw [he]
      exact isOpen_biInter_finset fun x _ => isOpen_lt (hc.comp (by fun_prop)) continuous_const
    exact (isOpenMap_mul_left _ _ h0).mem_nhds ⟨1,B.one ⟨F,r,hr,rfl⟩,mul_one _⟩
  have ht2 : @T2Space G B.topology := by
    apply (@GroupFilterBasis.t2Space_iff_sInter_subset _ _ B.topology B rfl).mpr
    intro g hg
    by_contra hn
    obtain ⟨x,hx⟩ := hsep g hn
    have h := hg _ (show tube l {x} (l (x⁻¹*g*x)) ∈ B.sets from ⟨_,_,hx,rfl⟩)
    exact (lt_irrefl _) (h x (Finset.mem_singleton_self _))
  intro h
  have he := h.2.2 B.topology hle B.isTopologicalGroup ht2
  have hN : U ∈ @nhds G B.topology 1 := he ▸ hU
  obtain ⟨_, ⟨F,r,hr,rfl⟩, hsub⟩ := B.nhds_one_hasBasis.mem_iff.mp hN
  obtain ⟨g, hg, hh⟩ := hF F r hr
  exact hg (hsub hh)

end TopologyByExample.OpenProblems.Solutions.AffineMinimality
