/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismPieces.PointAtZero
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.CompactOpen

/-!
# Homeomorphism groups after adding a fixed point

Let `φ` be a continuous positive function on a metric space `C`, and suppose that all
homeomorphisms of the space `Ext φ`, which has one additional point, fix this point. Then every
homeomorphism of `Ext φ` is the extension of a homeomorphism of `C`, and several properties of the
homeomorphism group of `C` pass to `Ext φ`. If homeomorphisms of `C` preserve `φ` and converge to
the identity in the compact-open topology, then their extensions converge to the identity as well.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample.PointAtZero.Ext

variable {C : Type} [MetricSpace C] {φ : Height C}

/-- The homeomorphism group is abelian if the group of the given space is. -/
theorem abelian (hfix : ∀ f : Ext φ ≃ₜ Ext φ, f pt = pt) (h : AbelianHomeomorphismGroup C) :
    AbelianHomeomorphismGroup (Ext φ) := by
  refine ⟨fun f g ↦ ?_⟩
  obtain ⟨f', hf⟩ := exists_restrict (hfix f)
  obtain ⟨g', hg⟩ := exists_restrict (hfix g)
  ext x
  change g (f x) = f (g x)
  rcases cases' x with rfl | ⟨x, rfl⟩
  · rw [hfix f, hfix g, hfix f]
  · rw [hf, hg, hg, hf]
    exact congrArg of (DFunLike.congr_fun (h.out f' g') x)

/-- The homeomorphism group is periodic if the group of the given space is. -/
theorem torsion (hfix : ∀ f : Ext φ ≃ₜ Ext φ, f pt = pt) (h : TorsionHomeomorphismGroup C) :
    TorsionHomeomorphismGroup (Ext φ) := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨g, hg⟩ := exists_restrict (hfix f)
  obtain ⟨n, hn, hgn⟩ := h.out g
  refine ⟨n, hn, funext fun x ↦ ?_⟩
  rcases cases' x with rfl | ⟨x, rfl⟩
  · exact iterate_fixed (hfix f) n
  · have h1 (m : ℕ) : f^[m] (of x) = of (g^[m] x) := by
      induction m with
      | zero => rfl
      | succ m ih => rw [iterate_succ_apply', iterate_succ_apply', ih, hg]
    rw [h1, hgn]
    rfl

/-- The space is not countable dense homogeneous if the given space is not. -/
theorem not_cdh (hfix : ∀ f : Ext φ ≃ₜ Ext φ, f pt = pt)
    (h0 : ∀ ε > 0, ∃ x, φ.toFun x < ε) (h : ¬CountableDenseHomogeneousSpace C) :
    ¬CountableDenseHomogeneousSpace (Ext φ) := by
  refine fun hX ↦ h ⟨fun D₁ D₂ h₁ h₁' h₂ h₂' ↦ ?_⟩
  have hd : DenseRange (of : C → Ext φ) := fun x ↦ by
    rcases cases' x with rfl | ⟨x, rfl⟩
    · rw [← image_univ]
      exact pt_mem_closure fun ε hε ↦ (h0 ε hε).imp fun x hx ↦ ⟨mem_univ x, hx⟩
    · exact subset_closure (mem_range_self x)
  have hc := (isOpenEmbedding_of (φ := φ)).continuous
  obtain ⟨f, hf⟩ := hX.out (of '' D₁) (of '' D₂) (h₁.image _) (hd.dense_image hc h₁')
    (h₂.image _) (hd.dense_image hc h₂')
  obtain ⟨r, hr⟩ := exists_restrict (hfix f)
  refine ⟨r, (of_injective (φ := φ)).image_injective ?_⟩
  rw [← hf, image_image, image_image]
  exact image_congr fun x _ ↦ (hr x).symm

/-- If homeomorphisms that preserve the function converge to the identity in the compact-open
topology, then so do their extensions. -/
theorem tendsto_extension {ι : Type} {l : Filter ι} {s : ι → C ≃ₜ C} {S : ι → Ext φ ≃ₜ Ext φ}
    (hS : ∀ i x, S i (of x) = of (s i x)) (hpt : ∀ i, S i pt = pt)
    (hφ : ∀ᶠ i in l, ∀ x, φ.toFun (s i x) = φ.toFun x)
    (hs : Tendsto (fun i ↦ (s i).toContinuousMap) l (𝓝 (ContinuousMap.id C))) :
    Tendsto (fun i ↦ (S i).toContinuousMap) l (𝓝 (ContinuousMap.id (Ext φ))) := by
  rw [ContinuousMap.tendsto_nhds_compactOpen] at hs ⊢
  intro K hK U hU hKU
  have hKU : K ⊆ U := hKU
  have h1 : ∃ ε > 0, ∀ x, φ.toFun x < ε → of x ∈ K → ∀ y, φ.toFun y < ε → (of y : Ext φ) ∈ U := by
    by_cases h : pt ∈ K
    · obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.1 hU pt (hKU h)
      exact ⟨ε, hε, fun _ _ _ y hy ↦ h hy⟩
    · obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.1 hK.isClosed.isOpen_compl pt h
      exact ⟨ε, hε, fun x hx hxK ↦ (h (show of x ∈ Metric.ball pt ε from hx) hxK).elim⟩
  obtain ⟨ε, hε, h1⟩ := h1
  have h2 : IsCompact (K ∩ (Metric.ball pt ε)ᶜ) := hK.inter_right Metric.isOpen_ball.isClosed_compl
  have h3 : IsCompact (of ⁻¹' (K ∩ (Metric.ball pt ε)ᶜ) : Set C) :=
    isOpenEmbedding_of.isInducing.isCompact_preimage' h2 fun x hx ↦ by
      rcases cases' x with rfl | ⟨x, rfl⟩
      · exact (hx.2 (Metric.mem_ball_self hε)).elim
      · exact mem_range_self x
  filter_upwards [hφ, hs _ h3 (of ⁻¹' U) (hU.preimage isOpenEmbedding_of.continuous)
    fun x hx ↦ hKU hx.1] with i hi h4 x hx
  rcases cases' x with rfl | ⟨x, rfl⟩
  · exact (hpt i).symm ▸ hKU hx
  · change S i (of x) ∈ U
    rw [hS]
    by_cases h5 : φ.toFun x < ε
    · exact h1 x h5 hx _ ((hi x).trans_lt h5)
    · exact h4 ⟨hx, h5⟩

/-- Suppose that two families of homeomorphisms that preserve the function converge to the identity
in the compact-open topology, but their compositions do not converge to the identity at some point.
Then the homeomorphism group of the extended space is not a topological group. -/
theorem not_compactOpen
    (hext : ∀ g : C ≃ₜ C, ∀ ε > 0, ∃ δ > 0, ∀ x, φ.toFun x < δ → φ.toFun (g x) < ε)
    {ι : Type} {l : Filter ι} {s t : ι → C ≃ₜ C} {o : C}
    (hsφ : ∀ᶠ i in l, ∀ x, φ.toFun (s i x) = φ.toFun x)
    (htφ : ∀ᶠ i in l, ∀ x, φ.toFun (t i x) = φ.toFun x)
    (hs : Tendsto (fun i ↦ (s i).toContinuousMap) l (𝓝 (ContinuousMap.id C)))
    (ht : Tendsto (fun i ↦ (t i).toContinuousMap) l (𝓝 (ContinuousMap.id C)))
    (hst : ¬Tendsto (fun i ↦ s i (t i o)) l (𝓝 o)) : ¬CompactOpenHomeoGroup (Ext φ) := by
  intro hG
  let : TopologicalSpace (Ext φ ≃ₜ Ext φ) := compactOpenHomeoTopology _
  let E (g : C ≃ₜ C) : Ext φ ≃ₜ Ext φ := mapHomeo g (hext g) (hext g.symm)
  have key {r : ι → C ≃ₜ C} (hr : ∀ᶠ i in l, ∀ x, φ.toFun (r i x) = φ.toFun x)
      (h : Tendsto (fun i ↦ (r i).toContinuousMap) l (𝓝 (ContinuousMap.id C))) :
      Tendsto (fun i ↦ E (r i)) l (𝓝 (Homeomorph.refl (Ext φ))) := by
    rw [nhds_induced, tendsto_comap_iff]
    exact tendsto_extension (S := fun i ↦ E (r i)) (fun _ _ ↦ rfl) (fun _ ↦ rfl) hr h
  have h₃ := (hG.continuous_comp.tendsto (Homeomorph.refl _, Homeomorph.refl _)).comp
    ((key htφ ht).prodMk_nhds (key hsφ hs))
  have h₄ := ((continuous_eval_const (F := C(Ext φ, Ext φ))
    (of o : Ext φ)).comp continuous_induced_dom).tendsto _ |>.comp h₃
  exact hst (isOpenEmbedding_of.isInducing.tendsto_nhds_iff.2 h₄)

end TopologyByExample.PointAtZero.Ext
