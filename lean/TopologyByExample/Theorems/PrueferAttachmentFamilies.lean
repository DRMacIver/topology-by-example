/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferAttachmentEnvelope
public import Mathlib.Topology.LocallyFinite

/-!
# Locally finite families of controlled fibre envelopes

Compact heads of earlier fibres are enclosed using their retained insertion
charts. Disjoint locally finite open supports give disjoint locally finite
compact envelopes, each with a compact clopen origin trace. A continuous
blowdown supplies local finiteness when the supports converge to a boundary
point absent from the old stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} {Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z] [T2Space Z]

/-- Supports converging under a continuous blowdown to a missing boundary point are locally
finite in the old stage. No properness assumption on the blowdown is needed. -/
theorem locallyFinite_of_missing_limit {f : Y → Z} (hf : Continuous f) {z : Z}
    (hz : z ∉ range f) {D : ℕ → Set Y}
    (hD : ∀ V ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, D n ⊆ f ⁻¹' V) : LocallyFinite D := by
  intro y
  have hy : f y ≠ z := fun h ↦ hz ⟨y, h⟩
  obtain ⟨U, V, hU, hV, hUV⟩ := t2_separation_nhds hy
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hD V hV)
  refine ⟨f ⁻¹' U, hf.continuousAt.preimage_mem_nhds hU, (finite_Iio N).subset ?_⟩
  intro n hn
  obtain ⟨p, hpD, hpU⟩ := hn
  change n < N
  by_contra hnN
  exact disjoint_left.mp hUV hpU (hN n (le_of_not_gt hnN) hpD)

variable [T2Space Y]

/-- A locally finite family of compact envelopes has a closed union. -/
theorem isClosed_union_envelopes {D : ℕ → Set Y} (hD : LocallyFinite D)
    (hcompact : ∀ n, IsCompact (D n)) : IsClosed (⋃ n, D n) :=
  hD.isClosed_iUnion fun n ↦ (hcompact n).isClosed

variable {A : Type*} [TopologicalSpace A] [Countable A]
  {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]

/-- Retained insertion charts construct a disjoint locally finite sequence of compact fibre
envelopes inside specified open supports, with compact clopen traces on the origins. -/
theorem exists_originEnvelope_family (e : ∀ n, X n ≃ₜ Complex.slitPlane)
    (t : ℕ → Fibre) (j : ∀ n, Attached (e n) → Y)
    (hj : ∀ n, IsOpenEmbedding (j n)) {o : A → Y} (ho : IsClosedEmbedding o)
    (V : ℕ → Set Y) (hV : ∀ n, IsOpen (V n))
    (hhead : ∀ n, (j n ∘ fibre (e n)) '' Iic (t n) ⊆ V n)
    (hloc : LocallyFinite V) (hdisj : Pairwise fun m n ↦ Disjoint (V m) (V n)) :
    ∃ ε : ℕ → ℝ,
      (∀ n, 0 < ε n ∧ j n '' fibreTube (e n) (t n) (ε n) ⊆ V n ∧
        IsCompact (j n '' fibreTube (e n) (t n) (ε n)) ∧
        (j n ∘ fibre (e n)) '' Iic (t n) ⊆
          interior (j n '' fibreTube (e n) (t n) (ε n)) ∧
        IsClopen (o ⁻¹' (j n '' fibreTube (e n) (t n) (ε n))) ∧
        IsCompact (o ⁻¹' (j n '' fibreTube (e n) (t n) (ε n)))) ∧
      LocallyFinite (fun n ↦ j n '' fibreTube (e n) (t n) (ε n)) ∧
      Pairwise (fun m n ↦ Disjoint (j m '' fibreTube (e m) (t m) (ε m))
        (j n '' fibreTube (e n) (t n) (ε n))) := by
  choose ε hε hsub hclopen hcompact using
    fun n ↦ exists_originEnvelope (e n) (t n) (hj n) ho (hV n) (hhead n)
  refine ⟨ε, fun n ↦ ?_, hloc.subset hsub, ?_⟩
  · have htube := transported_fibreTube (e n) (t n) (hj n) (hε n)
    exact ⟨hε n, hsub n, htube.1, htube.2, hclopen n, hcompact n⟩
  · intro m n hmn
    exact (hdisj hmn).mono (hsub m) (hsub n)

end TopologyByExample.PrueferAttachment
