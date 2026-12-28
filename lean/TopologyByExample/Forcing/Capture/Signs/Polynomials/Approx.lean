/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Transport
import Mathlib.Tactic.Linarith

/-!
# Finite approximations to absolutely summable expansions

For any finite set of polynomials a single finite set of signs suffices to
approximate them all. Further enlarging that set preserves the error bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter Topology
variable {ι κ α : Type*} {d : ℕ} {C ε : ℝ} {f : Series κ}

theorem Weight.tail (h : Weight f d C) (he : 0 < ε) :
    ∃ T : Finset (Finset κ), ∀ S : Finset (Finset κ), T ⊆ S → ∀ z,
      |value f z - ∑ a ∈ S, f a * char a z| < ε := by
  let c := ∑' a, |f a|
  have ht : Tendsto (fun S : Finset (Finset κ) ↦ ∑ a ∈ S, |f a|) atTop (𝓝 c) :=
    h.summable.hasSum
  obtain ⟨T, hT⟩ := eventually_atTop.mp (ht.eventually (lt_mem_nhds (sub_lt_self c he)))
  refine ⟨T, fun S hS z ↦ ?_⟩
  have hs : ∑' a : (Sᶜ : Set (Finset κ)), |f a| < ε := by
    have hh := h.summable.sum_add_tsum_compl (s := S)
    change _ + _ = c at hh
    linarith [hT S hS]
  rw [value, ← (h.eval_sum z).sum_add_tsum_compl (s := S), add_sub_cancel_left]
  have hn : Summable (fun a : (Sᶜ : Set (Finset κ)) ↦ ‖f a * char a z‖) := by
    simpa only [Real.norm_eq_abs, abs_mul, abs_char, mul_one] using!
      h.summable.subtype (· ∈ (Sᶜ : Set (Finset κ)))
  have hh := norm_tsum_le_tsum_norm hn
  simp only [Real.norm_eq_abs, abs_mul, abs_char, mul_one] at hh
  exact hh.trans_lt hs

theorem map_cover (p : ι ↪ κ) (a : Finset κ) (ha : ∀ i ∈ a, i ∈ Set.range p) :
    ∃ b : Finset ι, b.map p = a := by
  let b := a.preimage p p.injective.injOn
  refine ⟨b, Finset.ext fun i ↦ ?_⟩
  constructor
  · intro h
    obtain ⟨x, hx, rfl⟩ := Finset.mem_map.mp h
    exact Finset.mem_preimage.mp hx
  intro hi
  obtain ⟨x, rfl⟩ := ha i hi
  exact Finset.mem_map.mpr ⟨x, Finset.mem_preimage.mpr hi, rfl⟩

theorem Weight.approx (h : Weight f d C) (he : 0 < ε) :
    ∃ T : Finset κ, ∀ S : Finset κ, T ⊆ S → ∀ z,
      |value f z - Walsh.cut (Function.Embedding.subtype (· ∈ S)) f (fun i ↦ z i)| < ε := by
  classical
  obtain ⟨T, hT⟩ := h.tail he
  refine ⟨T.biUnion id, fun S hS z ↦ ?_⟩
  let p := Function.Embedding.subtype (· ∈ S)
  let g : Finset S ↪ Finset κ := ⟨Finset.map p, Finset.map_injective _⟩
  have hsub : T ⊆ Finset.univ.map g := by
    intro a ha
    obtain ⟨b, hb⟩ := map_cover p a fun i hi ↦
      ⟨⟨i, hS (Finset.mem_biUnion.mpr ⟨a, ha, hi⟩)⟩, rfl⟩
    exact Finset.mem_map.mpr ⟨b, Finset.mem_univ _, hb⟩
  have hh := hT _ hsub z
  rw [Finset.sum_map] at hh
  change |value f z - ∑ a : Finset S, f (a.map p) * char (a.map p) z| < ε at hh
  simp only [char_map] at hh
  exact hh

theorem approx_family [Finite α] (F : α → Series κ) (h : ∀ a, Weight (F a) d C)
    (he : 0 < ε) : ∃ T : Finset κ, ∀ S : Finset κ, T ⊆ S → ∀ a z,
      |value (F a) z - Walsh.cut (Function.Embedding.subtype (· ∈ S)) (F a) (fun i ↦ z i)| < ε := by
  classical
  let := Fintype.ofFinite α
  choose K hk using fun a ↦ (h a).approx he
  refine ⟨Finset.univ.biUnion K, fun S hS a ↦ hk a S ?_⟩
  exact fun _ hi ↦ hS (Finset.mem_biUnion.mpr ⟨a, Finset.mem_univ _, hi⟩)

end Walsh

end TopologyByExample.Forcing.CaptureSmall
