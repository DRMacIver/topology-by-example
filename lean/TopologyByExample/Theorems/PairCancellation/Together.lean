/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Dual
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Corrections at two disjoint ends

Choose open support regions with compact closures inside the
allowed region. Their disjointness preserves the fixed set for
the combined change. At the final time it has identity germ at
every original fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

variable {X : Type} [MetricSpace X] {x y : X} {U V O : Set X}
  {G D H : Isotopy X} {f : X ≃ₜ X} {e : Space → X}

/-- Corrections in disjoint regions combine without changing the fixed set. -/
theorem Correction.combine (h : Correction f G D x U) (h' : Correction f G H y V)
    (hx : U ∈ 𝓝 x) (hy : V ∈ 𝓝 y) (hd : Disjoint U V) :
    D.trans H ∈ Isotopy.supportedIn (U ∪ V) ∧ Agree (D.trans H) G x ∧
      Agree (D.trans H) G y ∧ ∀ z, (D.trans H).map 1 (f z) = z ↔ f z = z := by
  have hU (t) (z) (hz : z ∈ U) : (D.trans H).map t z = D.map t z :=
    h'.support t _ (Set.disjoint_left.mp hd (Isotopy.mapsTo_supportedIn h.support t hz))
  have hV (t) (z) (hz : z ∉ U) : (D.trans H).map t z = H.map t z :=
    congrArg (H.map t) (h.support t _ hz)
  refine ⟨fun t z hz ↦ (hV t z (fun h ↦ hz (.inl h))).trans
    (h'.support t z (fun h ↦ hz (.inr h))), ?_, ?_, ?_⟩
  · filter_upwards [hx, h.agrees] with z hz hz'
    exact fun t ↦ (hU t z hz).trans (hz' t)
  · filter_upwards [hy, h'.agrees] with z hz hz'
    exact fun t ↦ (hV t z (Set.disjoint_right.mp hd hz)).trans (hz' t)
  intro z
  by_cases hz : f z ∈ U
  · rw [hU 1 _ hz, h.fixed]
  rw [hV 1 _ hz, h'.fixed]

/-- A postcomposition preserving the fixed points and every fixed germ. -/
structure Preserves (f : X ≃ₜ X) (D : Isotopy X) (O : Set X) : Prop where
  /-- The region in which the correction takes place. -/
  support : D ∈ Isotopy.supportedIn O
  /-- No new or lost fixed points. -/
  fixed : ∀ z, D.map 1 (f z) = z ↔ f z = z
  /-- No change on a neighbourhood of each fixed point. -/
  last : ∀ z, f z = z → D.map 1 =ᶠ[𝓝 z] id

variable [CompactSpace X]

theorem both_ends (he : IsOpenEmbedding e) (ho : IsOpen O) (hx : e 0 ∈ O) (hy : e (1, 0) ∈ O)
    (hf : ∀ z ∈ O, f z = z → z = e 0 ∨ z = e (1, 0))
    (h₀ : ∀ᶠ z in 𝓝 (0 : Space), f (e z) = e ((2 : ℝ) • z))
    (h₁ : ∀ᶠ z in 𝓝 ((1, 0) : Space), f (e z) = e ((1, 0) + (1 / 2 : ℝ) • (z - (1, 0))))
    (hg : ∀ t, G.map t (e 0) = e 0) (hg' : ∀ t, G.map t (e (1, 0)) = e (1, 0))
    (hl : G.map 1 =ᶠ[𝓝 (e 0)] id) (hl' : G.map 1 =ᶠ[𝓝 (e (1, 0))] id) :
    ∃ D, Preserves f D O ∧ Agree D G (e 0) ∧ Agree D G (e (1, 0)) := by
  have hn : e 0 ≠ e (1, 0) := fun h ↦ zero_ne_one (congrArg Prod.fst (he.injective h))
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := t2_separation hn
  have hs : ({e 0, e (1, 0)} : Set X) ⊆ O := by
    rintro _ (rfl | h)
    · exact hx
    exact (mem_singleton_iff.mp h).symm ▸ hy
  obtain ⟨W, hw, hW, hcl, -⟩ := exists_open_between_and_isCompact_closure
    (isCompact_singleton.insert _) ho hs
  have hm := (hu.inter hw).mem_nhds (show e 0 ∈ U ∩ W from ⟨hxu, hW (.inl rfl)⟩)
  have hm' := (hv.inter hw).mem_nhds (show e (1, 0) ∈ V ∩ W from ⟨hyv, hW (.inr rfl)⟩)
  obtain ⟨D, hD⟩ := at_source he hm hg hl h₀
  obtain ⟨H, hH⟩ := at_sink he hm' hg' hl' h₁
  obtain ⟨K, ha, hb, hc⟩ := hD.combine hH hm hm' (hd.mono inter_subset_left inter_subset_left)
  have hsub : (U ∩ W) ∪ (V ∩ W) ⊆ O :=
    (union_subset inter_subset_right inter_subset_right).trans (subset_closure.trans hcl)
  refine ⟨D.trans H, ⟨fun t z hz ↦ K t z (fun h ↦ hz (hsub h)), hc, ?_⟩, ha, hb⟩
  intro z hz
  by_cases hzo : z ∈ O
  · rcases hf z hzo hz with rfl | rfl
    · filter_upwards [ha, hl] with w hw' hlw
      exact (hw' 1).trans hlw
    filter_upwards [hb, hl'] with w hw' hlw
    exact (hw' 1).trans hlw
  filter_upwards [isClosed_closure.isOpen_compl.mem_nhds
    (show z ∈ (closure W)ᶜ from fun h ↦ hzo (hcl h))] with w hw'
  exact K 1 w fun h ↦ hw' (subset_closure (h.elim And.right And.right))

end TopologyByExample.FixedPointIndex.Cancellation.Three
