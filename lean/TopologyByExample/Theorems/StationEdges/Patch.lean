/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationEdges.Model
import Mathlib.Tactic.Linarith

/-!
# Combining disjoint families of edge contacts

Choose a neighbourhood of each family before fixing the requested
precision. For two disjoint compact families there are disjoint
working regions, so their corrections preserve one another's germs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.FixedPointIndex.Stations
open Cancellation

variable {X : Type} [MetricSpace X] {a b : P → X} {K D C T : Set P}

/-- The transition to b is affine at every contact with its panel. -/
def Correct (a b : P → X) (D : Set P) (x : P) : Prop :=
  a x ∈ b '' D → Regular a b x

omit [MetricSpace X] in
theorem Correct.congr {c : P → X} {x : P} (h : Correct a b D x)
    (he : c =ᶠ[𝓝 x] a) : Correct c b D x := by
  intro hc
  obtain ⟨H, hh, hf⟩ := h (he.eq_of_nhds ▸ hc)
  exact ⟨H, hh, he.trans (show a =ᶠ[𝓝 x] b ∘ H from hf)⟩

/-- Correct the contacts near C by arbitrarily small movements of a,
restricted to a prescribed open set surrounding a(C). -/
def Patch (a b : P → X) (K D C : Set P) : Prop :=
  ∀ O, IsOpen O → MapsTo a C O → ∃ W, IsOpen W ∧ C ⊆ W ∧ MapsTo a W O ∧
    ∀ ε : ℝ, 0 < ε → ∃ G : X ≃ₜ X, Inside G O ∧ (∀ y, dist (G y) y < ε) ∧
      ∀ x ∈ K, x ∈ W → Correct (G ∘ a) b D x

theorem Patch.empty (a b : P → X) (K D : Set P) : Patch a b K D ∅ := by
  intro O _ _
  exact ⟨∅, isOpen_empty, Subset.rfl, fun _ h ↦ h.elim, fun ε hε ↦
    ⟨_, Inside.refl O, fun z ↦ (dist_self z).trans_lt hε, fun _ _ h ↦ h.elim⟩⟩

/-- Corrections can be combined over disjoint compact subsets. -/
theorem Patch.union (ha : IsOpenEmbedding a)
    (hc : IsCompact C) (ht : IsCompact T) (hd : Disjoint C T)
    (h₁ : Patch a b K D C) (h₂ : Patch a b K D T) : Patch a b K D (C ∪ T) := by
  intro O ho hm
  have hd' : Disjoint (a '' C) (a '' T) := by
    rw [disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, hyx⟩
    exact disjoint_left.mp hd hx (ha.injective hyx ▸ hy)
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ := normal_separation
    (hc.image ha.continuous).isClosed (ht.image ha.continuous).isClosed hd'
  obtain ⟨W, hw, hw', hW, hG⟩ := h₁ _ (ho.inter hu)
    fun x hx ↦ ⟨hm (.inl hx), hU (mem_image_of_mem _ hx)⟩
  obtain ⟨R, hr, hr', hR, hH⟩ := h₂ _ (ho.inter hv)
    fun x hx ↦ ⟨hm (.inr hx), hV (mem_image_of_mem _ hx)⟩
  refine ⟨W ∪ R, hw.union hr, union_subset_union hw' hr',
    fun x hx ↦ hx.elim (fun h ↦ (hW h).1) (fun h ↦ (hR h).1), fun ε hε ↦ ?_⟩
  obtain ⟨G, hg, hgd, hgc⟩ := hG _ (half_pos hε)
  obtain ⟨H, hh, hhd, hhc⟩ := hH _ (half_pos hε)
  refine ⟨G.trans H, (hg.mono inter_subset_left).trans (hh.mono inter_subset_left),
    fun y ↦ (dist_triangle _ (G y) _).trans_lt
      ((add_lt_add (hhd _) (hgd _)).trans_eq (add_halves ε)), fun x hx hwx ↦ ?_⟩
  rcases hwx with hwx | hrx
  · apply (hgc x hx hwx).congr
    have hne : G (a x) ∉ O ∩ V :=
      fun h ↦ disjoint_left.mp huv (hg.maps (hW hwx)).2 h.2
    exact ((G.continuous.comp ha.continuous).tendsto x).eventually (hh.germ hne)
  apply (hhc x hx hrx).congr
  have hne : a x ∉ O ∩ U := fun h ↦ disjoint_left.mp huv h.2 (hR hrx).2
  filter_upwards [(ha.continuous.tendsto x).eventually (hg.germ hne)] with z hz
  exact congrArg H hz

end TopologyByExample.FixedPointIndex.Stations
