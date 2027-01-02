/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Inducing
import TopologyByExample.Operators.ProductTransfers
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Distinct labels on the support of a matrix

On a countable subspace a convergent sequence of distinct labels turns an
inducing map into an injection preserving and reflecting convergence of sets
at the relevant point. This deals simultaneously with all thinnings.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.Alpha

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {x : X} {y : Y} {z : Z} {b : ℕ → Y} {f : Z → X}

/-- Labelling a countable domain point by point preserves and reflects
convergence to the prescribed pair. The label at the limit may differ from y. -/
private theorem labelled_convergence (hf : IsInducing f) (ht : Tendsto b atTop (𝓝 y))
    {e : Z → ℕ} (he : Injective e) (hg : Injective fun w ↦ (f w, b (e w))) (A : Set Z) :
    Converges (f z, y) ((fun w ↦ (f w, b (e w))) '' A) ↔ Converges z A := by
  let g (w : Z) := (f w, b (e w))
  constructor
  · intro ha U hu
    rw [hf.nhds_eq_comap] at hu
    obtain ⟨V, hv, hsub⟩ := mem_comap.mp hu
    have hv' : Prod.fst ⁻¹' V ∈ 𝓝 (f z, y) :=
      continuous_fst.continuousAt.preimage_mem_nhds hv
    exact ((ha _ hv').preimage hg.injOn).subset fun _ hw ↦
      ⟨mem_image_of_mem _ hw.1, fun h ↦ hw.2 (hsub h)⟩
  intro ha W hw
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp hw
  have hl : {i | b i ∉ V}.Finite := mem_cofinite.mp (by
    rw [Nat.cofinite_eq_atTop]
    exact ht hv)
  have h₁ := ha _ (hf.continuous.continuousAt.preimage_mem_nhds hu)
  refine ((h₁.union (hl.preimage he.injOn)).image g).subset ?_
  rintro _ ⟨⟨w, ha, rfl⟩, hn⟩
  refine ⟨w, ?_, rfl⟩
  by_cases hb : b (e w) ∈ V
  · exact .inl ⟨ha, fun h ↦ hn (hsub ⟨h, hb⟩)⟩
  exact .inr hb

/-- A sequence of distinct labels at the second coordinate forces the full
dichotomy on any topology induced by a map to the first coordinate. -/
theorem FullAt.inducing_of_prod (h : FullAt (f z, y)) (hf : IsInducing f)
    (hi : Injective b) (ht : Tendsto b atTop (𝓝 y)) : FullAt z := by
  intro s hs hd hm
  let D := insert z (⋃ i, s i)
  let p : D := ⟨z, mem_insert _ _⟩
  have hD : D.Countable := (countable_iUnion fun i ↦ (hs i).1).insert _
  obtain ⟨r, hr⟩ := countable_iff_exists_injOn.mp hD
  let e : D → ℕ := fun w ↦ r w
  have he : Injective e := fun a c ha ↦ Subtype.ext (hr a.property c.property ha)
  let g : D → X × Y := fun w ↦ (f w, b (e w))
  have hg : Injective g := fun _ _ hg' ↦ he (hi (Prod.mk.inj hg').2)
  have hp : FullAt p := h.restrict hg
    (labelled_convergence (z := p) (hf.comp IsInducing.subtypeVal) ht he hg)
  refine hp.on_matrix hs hd IsEmbedding.subtypeVal rfl ?_ hm
  exact fun i w hw ↦ ⟨⟨w, mem_insert_of_mem _ (subset_iUnion s i hw)⟩, rfl⟩

/-- A convergent sequence of distinct labels makes every overlap pattern
in the opposite coordinate subject to the full dichotomy. -/
theorem FullAt.unrestricted_of_prod (h : FullAt (x, y)) (hi : Injective b)
    (ht : Tendsto b atTop (𝓝 y)) : UnrestrictedFullAt x :=
  (fullAt_indiscrete_prod_iff (y := (⟨0⟩ : IndiscreteNat.{0}))).mp
    (FullAt.inducing_of_prod (f := Prod.fst) (z := (x, (⟨0⟩ : IndiscreteNat.{0})))
      h isInducing_fst_of_indiscreteTopology hi ht)

/-- Necessity of the unrestricted dichotomy opposite a nontrivial convergent sequence. -/
theorem FullTransversalDichotomy.unrestricted_of_prod (h : FullTransversalDichotomy (X × Y))
    (hy : HasNontrivialConvergentSequence Y) : UnrestrictedFullTransversalDichotomy X := by
  obtain ⟨b, y, hi, ht⟩ := hy
  exact ⟨fun x ↦ (h.out (x, y)).unrestricted_of_prod hi ht⟩

end TopologyByExample.Alpha
