/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Inducing
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# The unrestricted full dichotomy in binary products

Select first in the topology induced by one projection, then in the topology
induced by the other projection on an infinite sequence of successful rows.
Intersecting the two witnesses preserves cofinite capture on the final rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.Alpha

open Transversal

variable {X Y : Type*} [TopologicalSpace X] [τ : TopologicalSpace Y]
  {x : X} {y : Y} {f : X → Y} {s : ℕ → Set X}

/-- Convergence in a space implies convergence in the coarser topology
induced by any continuous coordinate. -/
theorem Converges.induced_of_continuous {A : Set X} (h : Converges x A) (hf : Continuous f) :
    @Converges X (.induced f τ) x A := by
  intro W hw
  rw [nhds_induced] at hw
  obtain ⟨V, hv, hsub⟩ := mem_comap.mp hw
  exact (h _ (hf.continuousAt.preimage_mem_nhds hv)).subset (sdiff_subset_sdiff Subset.rfl hsub)

/-- The unrestricted dichotomy in one coordinate captures cofinite parts of
infinitely many rows by a set converging in that coordinate. -/
theorem UnrestrictedFullAt.capture_coordinate (h : UnrestrictedFullAt (f x))
    (hf : Continuous f) (hs : Rows x s) (ht : HasFull x s) :
    ∃ A, (∀ U ∈ 𝓝 (f x), (A \ f ⁻¹' U).Finite) ∧ Captures s A .half := by
  have hi : @IsInducing X Y (.induced f τ) τ f := .induced _
  have hr : @Rows X (.induced f τ) x s := fun i ↦
    ⟨(hs i).1, (hs i).2.1, (hs i).2.2.induced_of_continuous hf⟩
  have hm : @HasFull X (.induced f τ) x s := by
    intro t hsub hin
    obtain ⟨A, ha, hm⟩ := ht t hsub hin
    exact ⟨A, ha.induced_of_continuous hf, hm⟩
  let : TopologicalSpace X := .induced f τ
  obtain ⟨A, ha, hc⟩ := h.of_inducing hi s hr hm
  exact ⟨A, fun _ hu ↦ ha _ (hi.continuous.continuousAt.preimage_mem_nhds hu), hc⟩

/-- Intersecting witnesses for convergence in the two coordinates gives
convergence in the product. -/
theorem converges_prod_inter {A B : Set (X × Y)}
    (ha : ∀ U ∈ 𝓝 x, (A \ Prod.fst ⁻¹' U).Finite)
    (hb : ∀ V ∈ 𝓝 y, (B \ Prod.snd ⁻¹' V).Finite) : Converges (x, y) (A ∩ B) := by
  intro W hw
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp hw
  refine ((ha U hu).union (hb V hv)).subset ?_
  intro z hz
  by_cases h : z.1 ∈ U
  · exact .inr ⟨hz.1.2, fun e ↦ hz.2 (hsub ⟨h, e⟩)⟩
  exact .inl ⟨hz.1.1, h⟩

/-- The unrestricted full dichotomy at two points gives the unrestricted
full dichotomy at their pair. -/
theorem UnrestrictedFullAt.prod (hx : UnrestrictedFullAt x) (hy : UnrestrictedFullAt y) :
    UnrestrictedFullAt (x, y) := by
  intro s hs ht
  obtain ⟨A, ha, hA⟩ := UnrestrictedFullAt.capture_coordinate (x := (x, y))
    hx continuous_fst hs ht
  change {i | (s i \ A).Finite}.Infinite at hA
  let u := hA.natEmbedding _
  let e (i : ℕ) := (u i).val
  have he : Injective e := Subtype.val_injective.comp u.injective
  have hm : HasFull (x, y) (s ∘ e) := ht.reindex hs he fun _ ↦ Subset.rfl
  obtain ⟨B, hb, hB⟩ := UnrestrictedFullAt.capture_coordinate (x := (x, y))
    hy continuous_snd (fun i ↦ hs (e i)) hm
  change {i | (s (e i) \ B).Finite}.Infinite at hB
  refine ⟨A ∩ B, converges_prod_inter ha hb, (hB.image he.injOn).mono ?_⟩
  rintro _ ⟨i, hi, rfl⟩
  refine ((u i).property.union hi).subset ?_
  intro z hz
  by_cases h : z ∈ A
  · exact .inr ⟨hz.1, fun e ↦ hz.2 ⟨h, e⟩⟩
  exact .inl ⟨hz.1, h⟩

/-- Binary products preserve the unrestricted full dichotomy. -/
theorem UnrestrictedFullTransversalDichotomy.prod
    (hx : UnrestrictedFullTransversalDichotomy X) (hy : UnrestrictedFullTransversalDichotomy Y) :
    UnrestrictedFullTransversalDichotomy (X × Y) :=
  ⟨fun p ↦ (hx.out p.1).prod (hy.out p.2)⟩

end TopologyByExample.Alpha
