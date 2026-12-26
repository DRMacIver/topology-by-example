/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Mix
public import TopologyByExample.Spaces.PengWuPowers.Spanning

/-!
# Simultaneous approximation in the span of the coefficients

Assign frequencies to spanning columns. The regular part has a limit at the joint pole.
The remaining terms can supply an arbitrary correction in the span.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

open PengWu (pulse wave_hits)

variable {n l : ℕ}

private theorem tune_one {V : Set ℝ} {c : ℝ} (hV : V ∈ 𝓝 (-c)) (t : ℝ) :
    ∃ x ∈ V, pulse (x + c) = t ∧ Int.fract (x + c) ≠ 0 := by
  obtain ⟨ε, hε, h⟩ := Metric.mem_nhds_iff.mp hV
  obtain ⟨u, hu, ht⟩ := wave_hits t (lt_min hε one_pos)
  refine ⟨u - c, h ?_, ?_⟩
  · rw [Metric.mem_ball, Real.dist_eq, sub_neg_eq_add, sub_add_cancel, abs_of_pos hu.1]
    exact hu.2.trans_le (min_le_left _ _)
  · rw [sub_add_cancel, pulse, Int.fract_eq_self.mpr
      ⟨hu.1.le, hu.2.trans_le (min_le_right _ _)⟩]
    exact ⟨ht, hu.1.ne'⟩

private theorem tune {s : Fin n → Fin l → ℝ} {p : Fin n → Fin l} {V : Set (Fin n → ℝ)}
    (hV : V ∈ 𝓝 (poles s p)) (t : Fin n → ℝ) :
    ∃ x ∈ V, ∀ r, pulse (x r + s r (p r)) = t r ∧ Int.fract (x r + s r (p r)) ≠ 0 := by
  obtain ⟨W, hw, ho, hp⟩ := mem_nhds_iff.mp hV
  obtain ⟨A, ha, hs⟩ := isOpen_pi_iff'.mp ho _ hp
  choose x hx ht using fun r ↦ tune_one (c := s r (p r))
    ((ha r).1.mem_nhds (ha r).2) (t r)
  exact ⟨x, hw (hs (fun i _ ↦ hx i)), ht⟩

private theorem avoid {s : Fin n → Fin l → ℝ} (hs : Offsets s) (p : Fin n → Fin l) :
    ∀ᶠ x in 𝓝 (poles s p), ∀ r j, p r ≠ j → Int.fract (x r + s r j) ≠ 0 := by
  refine eventually_all.mpr fun r ↦ eventually_all.mpr fun j ↦ ?_
  by_cases h : p r = j
  · exact Eventually.of_forall fun _ he ↦ (he h).elim
  have ht := hs r _ _ h
  have he : Continuous (fun x : Fin n → ℝ ↦ x r + s r j) :=
    (continuous_apply r).add continuous_const
  have hev := ((fract_continuous ht).tendsto.comp
    (he.tendsto (poles s p))).eventually (isOpen_ne.mem_nhds ht)
  exact hev.mono fun _ hx _ ↦ hx

/-- Hit an arbitrary neighbourhood of a value in the span while avoiding every pole. -/
theorem approximate (v : Fin (l + 1) → Fin n → ℝ) (z : Fin (l + 1) → ℝ)
    {s : Fin n → Fin (l + 1) → ℝ} (hs : Offsets s) {U : Set (Fin n → ℝ)}
    (hu : IsOpen U) (hn : (U ∩ ↑(Submodule.span ℝ (range v))).Nonempty) :
    ∃ x, mix v z s x ∈ U ∧ ∀ r j, Int.fract (x r + s r j) ≠ 0 := by
  obtain ⟨y, hy, hm⟩ := hn
  obtain ⟨p, hp⟩ := spanning_assignment v
  let q := poles s p
  let d := y - regular v z s p q
  obtain ⟨t, ht⟩ := hp d ((Submodule.span ℝ (range v)).sub_mem hm (regular_mem _ _ _ _ _))
  have hit : ∀ᶠ x in 𝓝 q, regular v z s p x + d ∈ U :=
    ((regular_continuous v z hs p).tendsto.add tendsto_const_nhds).eventually
      (hu.mem_nhds (by simpa only [d, q, add_sub_cancel] using hy))
  obtain ⟨x, ⟨hx, hg⟩, hx'⟩ := tune (hit.and (avoid hs p)) t
  refine ⟨x, ?_, fun r j ↦ ?_⟩
  · rw [mix_split _ _ _ p]
    simp_rw [fun r ↦ (hx' r).1]
    rwa [ht]
  · by_cases h : p r = j
    · exact h ▸ (hx' r).2
    · exact hg r j h

end TopologyByExample.PengWuPowers
