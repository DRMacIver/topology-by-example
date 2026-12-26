/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.TubeFunctions
import Mathlib.Tactic
import Mathlib.Topology.UrysohnsLemma

/-!
# A surface with one point at infinity

If every continuous real function on a space is constant outside a compact set, then every Hausdorff
compactification adds at most one point. This applies to the twisted long plane, a noncompact
connected surface. Hence it has no compactification by two points, and the remainder of its
Stone–Čech compactification is not a nondegenerate continuum.

The question is Problem 167 (D. P. Bellamy) of the Houston Problem Book. The surface is not
metrizable, so the example does not concern manifolds with a countable base.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.PointRemainder

theorem subsingleton_remainder {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y]
    (hX : ∀ f : X → ℝ, Continuous f → ∃ K : Set X, IsCompact K ∧ ∃ c, ∀ x ∉ K, f x = c)
    {e : X → Y} (he : Continuous e) (hd : Dense (range e)) : ((range e)ᶜ).Subsingleton := by
  intro y hy z hz
  by_contra hyz
  obtain ⟨g, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed (isClosed_singleton (x := y))
    (isClosed_singleton (x := z)) (disjoint_singleton.2 hyz)
  obtain ⟨K, hK, c, hc⟩ := hX _ (g.continuous.comp he)
  have key {w : Y} (hw : w ∈ (range e)ᶜ) : g w = c := by
    have hO : IsOpen (e '' K)ᶜ := (hK.image he).isClosed.isOpen_compl
    have hwO : w ∈ (e '' K)ᶜ := fun h ↦ hw (image_subset_range _ _ h)
    have hcl : w ∈ closure ((e '' K)ᶜ ∩ range e) := hd.open_subset_closure_inter hO hwO
    refine closure_minimal ?_ (isClosed_eq g.continuous continuous_const) hcl
    rintro _ ⟨h, x, rfl⟩
    exact hc x fun hx ↦ h (mem_image_of_mem _ hx)
  have h2 : g y = 0 := h0 rfl
  have h3 : g z = 1 := h1 rfl
  rw [key hy] at h2
  rw [key hz, h2] at h3
  exact zero_ne_one h3

open HoustonAndNadlerContinua in
/-- A noncompact connected surface without a two-point compactification need not have a
nondegenerate Stone–Čech remainder. -/
theorem op2882 :
    ¬BellamyNoncompactManifoldNoTwoPointCompactificationAposyndeticRemainder := by
  intro h
  have hs {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] {e : TwistedTube.Tube → Y}
      (he : Continuous e) (hd : Dense (range e)) : ((range e)ᶜ).Subsingleton :=
    subsingleton_remainder (fun _ hf ↦ TwistedTube.exists_const hf) he hd
  have h1 := h 2 le_rfl TwistedTube.Tube ⟨inferInstance, inferInstance, TwistedTube.exists_plane⟩
    TwistedTube.not_compactSpace (by
      rintro ⟨K, _, e, _, _, he, hd, hf, h2⟩
      have := hf.to_subtype
      have h3 := ncard_le_one_iff_subsingleton.2 (hs he.continuous hd)
      omega)
  have h2 := hs continuous_stoneCechUnit denseRange_stoneCechUnit
  obtain ⟨x, y, hxy⟩ : Nontrivial _ := h1.1.1
  exact hxy (Subtype.ext (h2 x.property y.property))

end TopologyByExample.OpenProblems.Resolved.PointRemainder
