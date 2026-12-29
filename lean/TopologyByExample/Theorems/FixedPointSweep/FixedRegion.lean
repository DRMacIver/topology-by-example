/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Local
import Mathlib.Tactic.Linarith

/-!
# A neighbourhood of the fixed set with a single finite rule list

Combine local affine lists by compactness and choose a uniform
perturbation bound away from their union. Throughout this
neighbourhood a cutoff translation can be taken to be constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {S U : Set (E m)} {f : E m → E m}

theorem Rules.union (hs : Rules S f) (hu : Rules U f) : Rules (S ∪ U) f := by
  obtain ⟨F, hf, h⟩ := hs
  obtain ⟨G, hg, h'⟩ := hu
  refine ⟨F ∪ G, hf.union hg, ?_⟩
  rintro x (hx | hx)
  · obtain ⟨a, ha, e⟩ := h x hx
    exact ⟨a, Or.inl ha, e⟩
  · obtain ⟨a, ha, e⟩ := h' x hx
    exact ⟨a, Or.inr ha, e⟩

theorem local_rules_cover (hs : IsCompact S) (h : ∀ x ∈ S, LocalRules f x) :
    ∃ U, IsOpen U ∧ S ⊆ U ∧ Rules U f := by
  refine hs.induction_on ?_ ?_ ?_ ?_
  · exact ⟨∅, isOpen_empty, Subset.rfl, ⟨∅, finite_empty, fun _ h ↦ (notMem_empty _ h).elim⟩⟩
  · rintro A B h ⟨U, u, b, r⟩
    exact ⟨U, u, h.trans b, r⟩
  · rintro A B ⟨U, u, a, r⟩ ⟨V, v, b, s⟩
    exact ⟨U ∪ V, u.union v, union_subset_union a b, r.union s⟩
  · intro x hx
    obtain ⟨U, hu, r⟩ := h _ hx
    exact ⟨interior U, mem_nhdsWithin_of_mem_nhds (interior_mem_nhds.mpr hu),
      interior U, isOpen_interior, Subset.rfl, r.mono interior_subset⟩

theorem fixed_region (hc : Continuous f) (h : ∀ x ∈ cylinder m, f x = x → LocalRules f x) :
    ∃ U, IsOpen U ∧ Rules U f ∧ (∀ x ∈ U, ‖f x‖ < 3 / 2) ∧
      ∃ a : ℝ, 0 < a ∧ ∀ x ∈ cylinder m, dist (f x) x < a → x ∈ U := by
  have hk := (compact_cylinder m).inter_right (isClosed_eq hc continuous_id)
  obtain ⟨V, hv, hsub, hr⟩ := local_rules_cover (f := f) hk (fun x hx ↦ h x hx.1 hx.2)
  let U := V ∩ {x | ‖f x‖ < 3 / 2}
  have hu : IsOpen U := hv.inter (isOpen_lt hc.norm continuous_const)
  refine ⟨U, hu, hr.mono inter_subset_left, fun _ h ↦ h.2, ?_⟩
  have he : ∀ᶠ a : ℝ in 𝓝 0, ∀ x ∈ cylinder m, a < dist (f x) x ∨ x ∈ U := by
    apply (compact_cylinder m).eventually_forall_of_forall_eventually
    intro x hx
    have ho : IsOpen {p : ℝ × E m | p.1 < dist (f p.2) p.2 ∨ p.2 ∈ U} :=
      (isOpen_lt continuous_fst ((hc.comp continuous_snd).dist continuous_snd)).union
        (hu.preimage continuous_snd)
    apply ho.eventually_mem
    by_cases hf : f x = x
    · refine Or.inr ⟨hsub ⟨hx, hf⟩, ?_⟩
      change ‖f x‖ < 3 / 2
      rw [hf, Prod.norm_def, Real.norm_eq_abs, abs_of_nonneg hx.2.1]
      exact (max_le hx.1 hx.2.2).trans_lt (by norm_num)
    exact Or.inl (dist_pos.mpr hf)
  obtain ⟨a, ha, ht⟩ := ((he.filter_mono nhdsWithin_le_nhds).and
    (self_mem_nhdsWithin : ∀ᶠ a : ℝ in 𝓝[>] 0, 0 < a)).exists
  exact ⟨a, ht, fun x hx h ↦ (ha x hx).resolve_left h.not_gt⟩

end TopologyByExample.FixedPointIndex.Sweep
