/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.BabelTranslate

/-!
# From a single test to a common finite factor

Given X = G × Y supporting the joint test, exchange the two Y coordinates
in X × Y. This homeomorphism preserves the joint test pulled back from X,
so decoding shows that it preserves every member of the original family.
Thus each of those sets is already independent of the Y coordinate.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Function Topology
open TopologyByExample.BabelCubeRefinement

namespace TopologyByExample.OpenProblems.Resolved.BabelMarker

variable {ι X G Y Z : Type} {m : ℕ} [Finite ι] [TopologicalSpace X]
  [TopologicalSpace G] [TopologicalSpace Y] [TopologicalSpace Z]
  [TopologicalSpace (Fin (m + 1))] [Topology.IsUpperSet (Fin (m + 1))]

private theorem exchange [T0Space Z] [T0Space Y] (e : X ≃ₜ Box ι m Z) (f : X ≃ₜ G × Y)
    {l : ι ↪ ℕ} (hm : ∀ i, 2 * l i + 2 ≤ m) (U : ι → Set Z) (V : Set G)
    (he : ∀ x, marked l U (e x) ↔ (f x).1 ∈ V) (x : X) (y : Y) (i : ι) :
    (e (f.symm ((f x).1, y))).2 ∈ U i ↔ (e x).2 ∈ U i := by
  let M : X × Y ≃ₜ Box ι m (Z × Y) :=
    (e.prodCongr (Homeomorph.refl Y)).trans (Homeomorph.prodAssoc _ Z Y)
  let N : X × Y ≃ₜ G × Y × Y :=
    (f.prodCongr (Homeomorph.refl Y)).trans (Homeomorph.prodAssoc G Y Y)
  let σ := N.trans (((Homeomorph.refl G).prodCongr (Homeomorph.prodComm Y Y)).trans N.symm)
  let θ := M.symm.trans (σ.trans M)
  let A (j) : Set (Z × Y) := Prod.fst ⁻¹' U j
  have eq (u : X × Y) : θ (M u) = M (σ u) := by
    change M (σ (M.symm (M u))) = _
    rw [M.symm_apply_apply]
  have ht (v : Box ι m (Z × Y)) : marked l A (θ v) ↔ marked l A v := by
    obtain ⟨⟨a, b⟩, rfl⟩ := M.surjective v
    rw [eq]
    change marked l U (e (f.symm ((f a).1, b))) ↔ marked l U (e a)
    rw [he, he, f.apply_symm_apply]
  have h := decode_homeo θ hm ht (M (x, y)) i
  rw [eq] at h
  exact h

public theorem common [Nonempty X] [CompactSpace X] [QuasiSeparatedSpace X] [T0Space X]
    (hs : DependsOnSingleFiniteFactor X) (e : X ≃ₜ Box ι m Z)
    {l : ι ↪ ℕ} (hm : ∀ i, 2 * l i + 2 ≤ m)
    (A : ι → Set X) (ha : ∀ i, IsCompact (A i) ∧ IsOpen (A i))
    (U : ι → Set Z) (hu : ∀ i x, (e x).2 ∈ U i ↔ x ∈ A i) :
    ∃ (G : Type) (_ : TopologicalSpace G) (_ : Finite G) (_ : T0Space G)
      (Y : Type) (_ : TopologicalSpace Y) (f : X ≃ₜ G × Y),
      ∀ i, ∃ V : Set G, IsOpen V ∧ A i = f ⁻¹' (V ×ˢ Set.univ) := by
  obtain ⟨hc, ho⟩ := joint e A ha U hu l
  obtain ⟨G, _, _, _, Y, _, f, V, _, heq⟩ := hs _ hc ho
  have : T0Space Z := residual e
  have : T0Space Y := residual f
  have he (x : X) : marked l U (e x) ↔ (f x).1 ∈ V := by
    have h := Set.ext_iff.mp heq x
    simpa only [mem_ofPred_eq, mem_preimage, mem_prod, mem_univ, and_true] using h
  let y := (f (Classical.arbitrary X)).2
  refine ⟨G, inferInstance, inferInstance, inferInstance, Y, inferInstance, f, fun i ↦ ?_⟩
  refine ⟨(fun g ↦ f.symm (g, y)) ⁻¹' A i,
    (ha i).2.preimage (f.symm.continuous.comp (continuous_id.prodMk continuous_const)), ?_⟩
  ext x
  simp only [mem_preimage, mem_prod, mem_univ, and_true]
  exact (hu i x).symm.trans ((exchange e f hm U V he x y i).symm.trans (hu i _))

end TopologyByExample.OpenProblems.Resolved.BabelMarker
