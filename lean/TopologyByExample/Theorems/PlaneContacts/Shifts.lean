/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneContacts.Seams
public import TopologyByExample.Theorems.FixedPointSweep.FixedRegion
public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Tactic.Abel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Avoiding exceptional heights along an edge

Compactness controls which open region contains the contacts, uniformly
for small shifts in both domain and target. Choose the domain shift
first. Only finitely many target heights then have to be avoided.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
variable {m : ℕ} {K U : Set (E m)} {f : E m → E m}

private theorem stable_contacts (hk : IsCompact K) (hc : Continuous f) (hu : IsOpen U)
    (hs : K ∩ {x | (f x).2 = 0} ⊆ U) :
    ∃ δ > 0, ∀ v : E m, ‖v‖ < δ → ∀ c ∈ Ioo (0 : ℝ) δ,
      ∀ x ∈ K, (f (x + v)).2 + c = 0 → x + v ∈ U := by
  have he : ∀ᶠ q : E m × ℝ in 𝓝 0, ∀ x ∈ K,
      (f (x + q.1)).2 + q.2 ≠ 0 ∨ x + q.1 ∈ U := by
    apply hk.eventually_forall_of_forall_eventually
    intro x hx
    have ht : Continuous fun p : (E m × ℝ) × E m ↦ p.2 + p.1.1 := by fun_prop
    have ho : IsOpen {p : (E m × ℝ) × E m |
        (f (p.2 + p.1.1)).2 + p.1.2 ≠ 0 ∨ p.2 + p.1.1 ∈ U} :=
      (isOpen_ne_fun ((hc.comp ht).snd.add continuous_fst.snd) continuous_const).union
        (hu.preimage ht)
    apply ho.eventually_mem
    change (f (x + 0)).2 + 0 ≠ 0 ∨ x + 0 ∈ U
    rw [add_zero, add_zero]
    exact or_iff_not_imp_left.mpr fun h ↦ hs ⟨hx, not_not.mp h⟩
  obtain ⟨δ, hδ, ht⟩ := Metric.mem_nhds_iff.mp he
  refine ⟨δ, hδ, fun v hv c hc x hx e ↦ ?_⟩
  have hh : (v, c) ∈ ball (0 : E m × ℝ) δ := by
    rw [mem_ball, dist_zero_right, Prod.norm_def, Real.norm_eq_abs, abs_of_pos hc.1]
    exact max_lt hv hc.2
  exact (ht hh x hx).resolve_left (not_not.mpr e)

/-- Small shifts making the map affine at all contacts of a compact
part of a horizontal segment with the shifted plane. -/
theorem contact_shifts {a b : V m} {ε : ℝ} (hk : IsCompact K) (hc : Continuous f)
    (hs : K ⊆ base m '' segment ℝ a b) (hl : ∀ x ∈ K, (f x).2 = 0 → LocalRules f x)
    (hε : 0 < ε) :
    ∃ v : E m, ‖v‖ < ε ∧ ∃ c ∈ Ioo (0 : ℝ) ε,
      ∀ x ∈ K, (f (x + v)).2 + c = 0 → AffineAt f (x + v) := by
  obtain ⟨U, hu, hs', hr⟩ := local_rules_cover (f := f)
    (hk.inter_right (isClosed_eq hc.snd continuous_const)) (fun x hx ↦ hl x hx.1 hx.2)
  obtain ⟨δ, hδ, ht⟩ := stable_contacts hk hc hu hs'
  let d := base m b - base m a
  obtain ⟨G, -, hd, hg⟩ := line_seams d hr hu hc
  obtain ⟨y, hy, hy'⟩ := Metric.mem_closure_iff.mp (hd (base m a)) _ (lt_min hε hδ)
  let v := y - base m a
  have hv : ‖v‖ < min ε δ := by rwa [← dist_eq_norm, dist_comm]
  let h (t : ℝ) := -(f (y + t • d)).2
  obtain ⟨c, hc', hc''⟩ := not_subset_iff_exists_mem_notMem.mp
    (fun hsub ↦ Ioo_infinite (lt_min hε hδ) (((hg _ hy).image h).subset hsub))
  refine ⟨v, (lt_min_iff.mp hv).1, c, ⟨hc'.1, (lt_min_iff.mp hc'.2).1⟩, fun x hx he ↦ ?_⟩
  have hu' := ht v (lt_min_iff.mp hv).2 c ⟨hc'.1, (lt_min_iff.mp hc'.2).2⟩ x hx he
  obtain ⟨t, heq⟩ : ∃ t : ℝ, y + t • d = x + v := by
    have hz := hs hx
    rw [segment_eq_image'] at hz
    obtain ⟨_, ⟨t, -, rfl⟩, rfl⟩ := hz
    refine ⟨t, ?_⟩
    rw [map_add, map_smul, map_sub]
    unfold d v
    abel
  by_contra hn
  apply hc''
  refine ⟨t, ?_, ?_⟩
  · rw [mem_ofPred_eq, heq]
    exact ⟨hu', hn⟩
  unfold h
  rw [heq]
  exact (eq_neg_of_add_eq_zero_right he).symm

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
