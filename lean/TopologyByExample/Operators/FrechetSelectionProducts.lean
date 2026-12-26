/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StrongFrechetUrysohn

/-!
# Sums and products for strong and strict Fréchet–Urysohn spaces

A decreasing neighbourhood basis on one factor keeps the projected rows
decreasing on the other. Open embeddings allow the selection problem to be
solved separately in each component of a sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem lift_product [FirstCountableTopology Y] (A : ℕ → Set (X × Y))
    (x : X) (y : Y) (hx : ∀ n, (x, y) ∈ closure (A n))
    (h : ∀ B : ℕ → Set X, (Antitone A → Antitone B) → (∀ n, x ∈ closure (B n)) →
      ∃ a : ℕ → X, (∀ n, a n ∈ B n) ∧ Tendsto a atTop (𝓝 x)) :
    ∃ c : ℕ → X × Y, (∀ n, c n ∈ A n) ∧ Tendsto c atTop (𝓝 (x, y)) := by
  obtain ⟨V, hV⟩ := (𝓝 y).exists_antitone_basis
  let B (n : ℕ) := {z | ∃ w ∈ V n, (z, w) ∈ A n}
  have hd (ha : Antitone A) : Antitone B := by
    rintro _ _ h _ ⟨w, hw, hz⟩
    exact ⟨w, hV.antitone h hw, ha h hz⟩
  have hc (n) : x ∈ closure (B n) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨p, hp, ha⟩ := mem_closure_iff_nhds.mp (hx n) _ (prod_mem_nhds hu (hV.mem n))
    exact ⟨p.1, hp.1, p.2, hp.2, ha⟩
  obtain ⟨a, ha, ht⟩ := h B hd hc
  choose b hb hm using ha
  refine ⟨fun n ↦ (a n, b n), hm, ht.prodMk_nhds ?_⟩
  exact hV.toHasBasis.tendsto_right_iff.mpr fun n _ ↦
    (eventually_ge_atTop n).mono fun i hi ↦ hV.antitone hi (hb i)

/-- Strong Fréchet–Urysohn selection is preserved by a first-countable factor. -/
theorem StronglyFrechetUrysohn.prod [FirstCountableTopology Y] (h : StronglyFrechetUrysohn X) :
    StronglyFrechetUrysohn (X × Y) := by
  rintro A ⟨x, y⟩ hd hx
  exact lift_product A x y hx fun B hb ↦ h B x (hb hd)

/-- Strict Fréchet–Urysohn selection is preserved by a first-countable factor. -/
theorem StrictlyFrechetUrysohn.prod [FirstCountableTopology Y] (h : StrictlyFrechetUrysohn X) :
    StrictlyFrechetUrysohn (X × Y) := by
  rintro A ⟨x, y⟩ hx
  exact lift_product A x y hx fun B _ ↦ h B x

/-- A sum is strongly Fréchet–Urysohn exactly when each summand is. -/
theorem StronglyFrechetUrysohn.sum_iff :
    StronglyFrechetUrysohn (X ⊕ Y) ↔ StronglyFrechetUrysohn X ∧ StronglyFrechetUrysohn Y := by
  refine ⟨fun h ↦
    ⟨h.inducing IsEmbedding.inl.isInducing, h.inducing IsEmbedding.inr.isInducing⟩, ?_⟩
  rintro ⟨hx, hy⟩ A (x | y)
  · exact hx.at_open_image continuous_inl isOpenMap_inl A x
  exact hy.at_open_image continuous_inr isOpenMap_inr A y

/-- A sum is strictly Fréchet–Urysohn exactly when each summand is. -/
theorem StrictlyFrechetUrysohn.sum_iff :
    StrictlyFrechetUrysohn (X ⊕ Y) ↔ StrictlyFrechetUrysohn X ∧ StrictlyFrechetUrysohn Y := by
  refine ⟨fun h ↦
    ⟨h.inducing IsEmbedding.inl.isInducing, h.inducing IsEmbedding.inr.isInducing⟩, ?_⟩
  rintro ⟨hx, hy⟩ A (x | y)
  · exact hx.at_open_image continuous_inl isOpenMap_inl A x
  exact hy.at_open_image continuous_inr isOpenMap_inr A y

end TopologyByExample
