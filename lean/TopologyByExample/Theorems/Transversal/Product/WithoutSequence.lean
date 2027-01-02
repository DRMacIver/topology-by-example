/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Inducing.Bounded
import all TopologyByExample.Theorems.Transversal.FullCover
import all TopologyByExample.Theorems.AlphaProductsHalf
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A factor without a sequence of distinct points converging in it

Over the intersection of the neighbourhoods of the second coordinate,
the first projection accounts for all neighbourhoods of the pair.
Only finitely many points of each converging set lie outside this subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.Alpha

variable {X Y : Type*} [σ : TopologicalSpace X] [τ : TopologicalSpace Y]
  {x : X} {y : Y}

/-- For a uniformly finite-to-one map the lifting theorem needs the induced
neighbourhood filter only at the point being tested. -/
theorem FullAt.of_nhds_eq_comap {f : X → Y} {d : ℕ} (h : FullAt (f x))
    (he : 𝓝 x = comap f (𝓝 (f x))) (hb : ∀ z, Nonempty ((f ⁻¹' {z}) ↪ Fin d)) :
    FullAt x := by
  have ht : @FullAt X (.induced f τ) x := by
    let : TopologicalSpace X := .induced f τ
    exact h.of_inducing (.induced _) hb
  refine @FullAt.restrict X X (.induced f τ) σ x x id ht injective_id ?_
  intro A
  rw [image_id]
  unfold Converges
  rw [nhds_induced, he]

/-- On the subspace over a finite part of the intersection of the
neighbourhoods of y, the first projection has uniformly bounded fibres. -/
private theorem fullAt_over_finite {K : Set Y} (hk : K.Finite) (hy : y ∈ K)
    (hK : ∀ V ∈ 𝓝 y, K ⊆ V) (hx : FullAt x) :
    FullAt (⟨(x, y), hy⟩ : ↥((Prod.snd : X × Y → Y) ⁻¹' K)) := by
  let D := (Prod.snd : X × Y → Y) ⁻¹' K
  let p : D := ⟨(x, y), hy⟩
  let f : D → X := fun a ↦ a.val.1
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have he : 𝓝 p = comap f (𝓝 (f p)) := by
    refine le_antisymm (hf.tendsto p).le_comap ?_
    intro W hw
    rw [nhds_subtype] at hw
    obtain ⟨A, ha, haw⟩ := mem_comap.mp hw
    obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp ha
    exact mem_comap.mpr ⟨U, hu, fun a h ↦ haw (hsub ⟨h, hK _ hv a.property⟩)⟩
  let := hk.fintype
  refine FullAt.of_nhds_eq_comap (f := f) (x := p) (d := Fintype.card ↥K) hx he ?_
  intro z
  let g : ↥(f ⁻¹' {z}) → ↥K := fun a ↦ ⟨a.val.val.2, a.val.property⟩
  have hg : Injective g := by
    intro a b h
    exact Subtype.ext (Subtype.ext (Prod.ext
      ((show f a.val = z from a.property).trans (show f b.val = z from b.property).symm)
      (congrArg Subtype.val h)))
  exact ⟨(⟨g, hg⟩ : ↥(f ⁻¹' {z}) ↪ ↥K).trans (Fintype.equivFin _).toEmbedding⟩

/-- A space without a nontrivial convergent sequence can be multiplied into
the full dichotomy at any given point of the first factor. -/
theorem FullAt.prod_of_no_sequence (hx : FullAt x) (hy : ¬HasNontrivialConvergentSequence Y) :
    FullAt (x, y) := by
  let K := {z | ∀ U ∈ 𝓝 y, z ∈ U}
  have h : y ∈ K := fun _ hu ↦ mem_of_mem_nhds hu
  have ht := fullAt_over_finite (finite_saturation hy y) h (fun V hv _ hz ↦ hz V hv) hx
  refine fullAt_of_cover fun _ _ _ ↦ ⟨fun _ ↦ Prod.snd ⁻¹' K, ?_, fun _ ↦ ⟨h, ht⟩⟩
  exact fun A _ ha ↦ ⟨0, almost_saturation continuous_snd hy ha⟩

/-- Products with a space having no convergent sequence of distinct points
preserve the full transversal dichotomy. -/
theorem FullTransversalDichotomy.prod_of_no_sequence (hx : FullTransversalDichotomy X)
    (hy : ¬HasNontrivialConvergentSequence Y) : FullTransversalDichotomy (X × Y) :=
  ⟨fun p ↦ (hx.out p.1).prod_of_no_sequence hy⟩

end TopologyByExample.Alpha
