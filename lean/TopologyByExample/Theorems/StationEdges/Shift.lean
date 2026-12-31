/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationEdges.Lines
public import TopologyByExample.Theorems.StationEdges.Transfer
import TopologyByExample.Theorems.PlaneContacts.Translate
import Mathlib.Topology.Algebra.Module.Cardinality
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Making the contact set totally disconnected

Translate in the normal direction near the compact set of contacts.
A countable set of forbidden normal coordinates suffices to exclude
all rational levels of each source line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter Metric

namespace TopologyByExample.FixedPointIndex.Stations
open Cancellation

variable {X : Type} [MetricSpace X] {a b : P → X} {K D : Set P} {O : Set X}

/-- Move the first chart by a small normal translation in the coordinates
of the second, leaving only a totally disconnected set of contacts. -/
theorem cut_contacts (ha : IsOpenEmbedding a) (hb : IsOpenEmbedding b)
    (hk : IsCompact K) (hl : Lines K) (hd : IsCompact D) (hp : ∀ y ∈ D, y.2 = 0)
    (ho : IsOpen O) (hs : a '' K ∩ b '' D ⊆ O) {ε : ℝ} (hε : 0 < ε) :
    ∃ G : X ≃ₜ X, Inside G O ∧ (∀ z, dist (G z) z < ε) ∧
      IsTotallyDisconnected (K ∩ (G ∘ a) ⁻¹' (b '' D)) := by
  let C := D ∩ b ⁻¹' (a '' K)
  have hK := (hk.image ha.continuous).isClosed
  have hc : IsCompact C := hd.inter_right (hK.preimage hb.continuous)
  have hm : C ⊆ b ⁻¹' O := fun _ hy ↦ hs ⟨hy.2, mem_image_of_mem _ hy.1⟩
  obtain ⟨V, hv, hv', hv'', hvc⟩ := exists_open_between_and_isCompact_closure hc
    (ho.preimage hb.continuous) hm
  obtain ⟨W, hw, hw', hw'', hwc⟩ := exists_open_between_and_isCompact_closure hc hv hv'
  have hne : b '' (D ∩ Wᶜ) ⊆ (a '' K)ᶜ := by
    rintro _ ⟨y, hy, rfl⟩ he
    exact hy.2 (hw' ⟨hy.1, he⟩)
  obtain ⟨r, hr, hr'⟩ :=
    ((hd.inter_right hw.isClosed_compl).image hb.continuous).exists_cthickening_subset_open
      hK.isOpen_compl hne
  obtain ⟨δ, hδ, hδ'⟩ := lift_control hb hvc (lt_min hε hr)
  obtain ⟨s, hS, hT⟩ := Sweep.LocalIsolation.translate_compact hwc hv hw''
  have hcount := ((hl.countable.image a).preimage hb.injective).image Prod.snd
  obtain ⟨c, hmiss, ⟨hc', hc''⟩⟩ :=
    (hcount.dense_compl ℝ).exists_mem_open isOpen_Ioo (nonempty_Ioo.mpr (lt_min hδ hS))
  let v : P := (0, c)
  have hn : ‖v‖ = c := by
    rw [Prod.norm_def, norm_zero, Real.norm_eq_abs, abs_of_pos hc', max_eq_right hc'.le]
  obtain ⟨T, ht, hdist, ht'⟩ := hT v (hn.trans_lt (lt_min_iff.mp hc'').2)
  obtain ⟨G, hg, hG, he⟩ := hδ' T (ht.mono subset_closure)
    (fun z ↦ (hdist z).trans_lt (hn.trans_lt (lt_min_iff.mp hc'').1))
  refine ⟨G.symm, hg.symm.mono (image_subset_iff.mpr hv''), fun z ↦ ?_,
    hl.disconnected inter_subset_left ?_⟩
  · have h := (lt_min_iff.mp (hG (G.symm z))).1
    rwa [Homeomorph.apply_symm_apply, dist_comm] at h
  rintro x ⟨hx, y, hy, hxy⟩ q hq
  have h₀ : G (b y) = a x := G.eq_symm_apply.mp hxy
  have hyw : y ∈ W := by
    by_contra hyw
    exact hr' (mem_cthickening_of_dist_le _ _ _ _
      (mem_image_of_mem b (show y ∈ D ∩ Wᶜ from ⟨hy, hyw⟩))
      (lt_min_iff.mp (hG _)).2.le) ⟨x, hx, h₀.symm⟩
  refine hmiss ⟨T y, ⟨x, ⟨hx, q, hq⟩, h₀.symm.trans (he y)⟩, ?_⟩
  rw [(ht' y (subset_closure hyw)).self_of_nhds]
  change y.2 + c = c
  rw [hp y hy, zero_add]

assert_standard_axioms cut_contacts

end TopologyByExample.FixedPointIndex.Stations
