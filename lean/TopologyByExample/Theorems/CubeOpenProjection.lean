/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProductDenseSections
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Open projections with Gδ image in a countable cube

Suppose a copy of a space in a compact cube has a left inverse
continuous at the points of that copy. There are arbitrarily large
countable coordinate selections for which projection of the copy is
open onto its image and this image is a Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Function unitInterval

namespace TopologyByExample.ProductCoordinates

variable {J Y : Type*} [TopologicalSpace Y]

private def near (F : (J → I) → J → I) (i : J) (n : ℕ) :=
  interior {x | dist (F x i) (x i) < 1 / (n + 1 : ℝ)}

private theorem dense_fixed {F : (J → I) → J → I} {M : Set J} [Countable M]
    (u : M → I) (h : ∀ i : M, ∀ n, Dense (replace M u ⁻¹' near F i.val n)) :
    Dense {x | project M (F (replace M u x)) = u} := by
  have ho (p : M × ℕ) : IsOpen (replace M u ⁻¹' near F p.1.val p.2) :=
    isOpen_interior.preimage (continuous_replace _ _)
  refine (dense_iInter_of_isOpen ho (fun p ↦ h p.1 p.2)).mono ?_
  intro x hx
  funext i
  by_contra hn
  obtain ⟨n, hlt⟩ := exists_nat_one_div_lt (dist_pos.mpr hn)
  have he : replace M u x ∈ near F i.val n := mem_iInter.mp hx (i, n)
  have ht : dist (F (replace M u x) i) (replace M u x i) < 1 / (n + 1 : ℝ) :=
    interior_subset he
  rw [replace_of_mem i.property] at ht
  exact hlt.not_ge ht.le

/-- An embedding in a cube with a left inverse continuous at the image
admits open projections with Gδ image retaining any prescribed countably
many coordinates. -/
theorem exists_open_projection {e : Y → J → I} (he : Continuous e)
    {f : (J → I) → Y} (hf : LeftInverse f e) (hc : ∀ y, ContinuousAt f (e y))
    {S : Set J} (hS : S.Countable) :
    ∃ M : Set J, S ⊆ M ∧ M.Countable ∧ IsGδ (range (project M ∘ e)) ∧
      IsOpenMap (rangeFactorization (project M ∘ e)) := by
  let W := near (e ∘ f)
  have ho (i : J) (n : ℕ) : IsOpen (W i n) := isOpen_interior
  obtain ⟨M, hs, hm, hd⟩ := exists_dense_sections W ho hS
  have : Countable M := hm.to_subtype
  let Z := ⋂ i : M, ⋂ n, project M '' W i.val n
  let p : Y → M → I := project M ∘ e
  have hsub : range p ⊆ Z := by
    rintro _ ⟨y, rfl⟩
    refine mem_iInter.mpr fun i ↦ mem_iInter.mpr fun n ↦ ⟨e y, ?_, rfl⟩
    have h₁ : ContinuousAt (fun x ↦ e (f x) i) (e y) :=
      ((continuous_apply i.val).comp he).continuousAt.comp (hc y)
    have h₂ : ContinuousAt (fun x ↦ dist (e (f x) i) (x i)) (e y) :=
      h₁.dist (continuous_apply i.val).continuousAt
    refine mem_interior_iff_mem_nhds.mpr (h₂.preimage_mem_nhds (isOpen_Iio.mem_nhds ?_))
    change dist (e (f (e y)) i) (e y i) < 1 / (n + 1 : ℝ)
    rw [hf y, dist_self]
    positivity
  have hd' (u) (hu : u ∈ Z) : Dense {x | p (f (replace M u x)) = u} := by
    apply dense_fixed (F := e ∘ f)
    intro i n
    obtain ⟨x, hx, rfl⟩ := mem_iInter.mp (mem_iInter.mp hu i) n
    exact hd i i.property n x hx
  refine ⟨M, hs, hm, ?_, ?_⟩
  · have heq : range p = Z := by
      refine Subset.antisymm hsub fun u hu ↦ ?_
      obtain ⟨x, hx⟩ := (hd' u hu).nonempty
      exact ⟨_, hx⟩
    change IsGδ (range p)
    rw [heq]
    exact IsGδ.iInter fun i ↦ IsGδ.iInter_of_isOpen fun n ↦ isOpenMap_project M _ (ho i n)
  intro U hu
  let V := interior (f ⁻¹' U)
  have hv : IsOpen V := isOpen_interior
  have heq : rangeFactorization p '' U = Subtype.val ⁻¹' (project M '' V) := by
    ext u
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨e y, mem_interior_iff_mem_nhds.mpr
        ((hc y).preimage_mem_nhds (hu.mem_nhds ((hf y).symm ▸ hy))), rfl⟩
    · rintro ⟨z, hz, hez⟩
      have hz' : replace M u.val z ∈ V := by rwa [← hez, replace_project]
      obtain ⟨x, hx, hxu⟩ := (hd' u.val (hsub u.property)).exists_mem_open
        (hv.preimage (continuous_replace M u.val)) ⟨z, hz'⟩
      exact ⟨_, show replace M u.val x ∈ f ⁻¹' U from interior_subset hxu, Subtype.ext hx⟩
  change IsOpen (rangeFactorization p '' U)
  rw [heq]
  exact (isOpenMap_project M _ hv).preimage continuous_subtypeVal

end TopologyByExample.ProductCoordinates
