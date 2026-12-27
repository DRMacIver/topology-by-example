/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.AndersonKadec
public import TopologyByExample.Theorems.Banach.Sublevel

/-!
# Adding boundary points to an open sublevel

The graph construction allows any completely metrizable set between a
strict sublevel and its closure. Indeed, adding points on the top rim
preserves both approximations of the identity in the compact model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A completely metrizable space embedded in a compact convex model
has the topology of the countable power of the line if maps into it
approximate the identity and it misses the open generating image. -/
theorem homeomorph_realPower_of_model [CompleteSpace E] (hi : ¬ FiniteDimensional ℝ E)
    {L : E →L[ℝ] F} (hl : Function.Injective L) {U : Set E} (ho : IsOpen U) (hc : Convex ℝ U)
    (hn : U.Nonempty) {K : Set F} (hk : IsCompact K) (he : K = closure (L '' U))
    {X : Type*} [TopologicalSpace X] [IsCompletelyMetrizableSpace X]
    {g : X → K} (hg : IsEmbedding g) (hm : ∀ x : K, x.val ∈ L '' U → x ∉ range g)
    (ha : ∀ ε : ℝ, 0 < ε → ∃ f : K → K, Continuous f ∧
      (∀ x, f x ∈ range g) ∧ ∀ x, dist (f x) x < ε) :
    Nonempty (X ≃ₜ (ℕ → ℝ)) := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hk' : Convex ℝ K := he.symm ▸ (hc.linear_image L.toLinearMap).closure
  have hsub : L '' U ⊆ K := he.symm ▸ subset_closure
  obtain ⟨d⟩ := homeomorph_realPower_of_compactConvex hk hk'
    (infinite_vectorSpan_of_open_image (L := L.toLinearMap) hl hi ho hn hsub)
    (isAbsorbingBoundary_compl_range hi hl ho hc hk he hg hm ha)
  exact ⟨hg.toHomeomorph.trans d⟩

namespace ConvexModel

variable {p : E → ℝ} {r : ℝ} {J : E →L[ℝ] F}

/-- The graph above the entire closed sublevel lies in the compact body. -/
theorem closed_graph_mem (J : E →L[ℝ] F) (hp : Continuous p) (hc : ConvexOn ℝ univ p)
    (hr : p 0 < r) {x : E} (hx : p x ≤ r) : (J x, p x) ∈ body J p r := by
  have ht : x ∈ closure {x | p x < r} := by rw [closure_sublevel hp hc hr]; exact hx
  have hf := (J.continuous.prodMk hp).continuousOn.image_closure (s := {x | p x < r})
  refine closure_minimal ?_ (show IsClosed (body J p r) from isClosed_closure)
    (hf (mem_image_of_mem _ ht))
  rintro _ ⟨y, hy, rfl⟩
  exact graph_mem hy

/-- The same compact model handles the open and closed sublevels and all
completely metrizable intermediate spaces. -/
theorem between_sublevels [CompleteSpace E] (hi : ¬ FiniteDimensional ℝ E)
    (hj : IsCompactOperator J) (hji : Function.Injective J) (hp : Continuous p)
    (hc : ConvexOn ℝ univ p) (hn : ∀ x, ‖x‖ ≤ p x) (hr : p 0 < r)
    (he : IsEmbedding (fun x ↦ (J x, p x))) {A : Set E} [IsCompletelyMetrizableSpace A]
    (ha : {x | p x < r} ⊆ A) (hb : A ⊆ {x | p x ≤ r}) :
    Nonempty (A ≃ₜ (ℕ → ℝ)) := by
  let g : A → body J p r := fun x ↦
    ⟨(J x.val, p x.val), closed_graph_mem J hp hc hr (hb x.property)⟩
  have hge : IsEmbedding g := IsEmbedding.subtypeVal.of_comp_iff.mp
    (he.comp IsEmbedding.subtypeVal)
  refine homeomorph_realPower_of_model (infinite_prod_left hi ℝ) (lift_injective hji)
    (strip_open hp) (strip_convex hc) (strip_nonempty hr) (body_compact hj hn) rfl hge ?_ ?_
  · rintro _ ⟨u, hu, huv⟩ ⟨a, rfl⟩
    have he' : u = (a.val, p a.val) := lift_injective hji huv
    exact (lt_irrefl (p a.val)) ((he' ▸ hu : (a.val, p a.val) ∈ strip p r).1)
  intro ε hε
  obtain ⟨f, hf, hm, hd⟩ := approximate_graph hi hj hp hc hn hr hε
  refine ⟨f, hf, fun x ↦ ?_, hd⟩
  obtain ⟨a, hx⟩ := hm x
  exact ⟨⟨a.val, ha a.property⟩, hx⟩

end ConvexModel

end TopologyByExample.Banach
