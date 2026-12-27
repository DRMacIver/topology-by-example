/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Stability
public import TopologyByExample.Theorems.MaltsevCompact.K.ConvolutionEval

/-!
# Range of the Bott homomorphism for a character line

Every clutching symbol is a Bott class by polynomial approximation and
the polynomial index theorem. Decomposing a bundle along its two disks
shows that the image is exactly the kernel of restriction at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

/-- Every equatorial symbol is the Bott class of a virtual bundle. -/
theorem symbol_range (a : Clutch χ E F) : ∃ c : K₀ X, symbol a = bott χ c := by
  obtain ⟨ε, hε, h⟩ := stable_tolerance a
  obtain ⟨n, hn⟩ := Poly.approximate a.f hε
  let T := Poly.convolution a.f n
  have e : Close a n T.rim ε := hn
  let b := h.bridge e
  have hb : T.Matches b := fun _ _ _ _ ↦ rfl
  obtain ⟨P, -, hp⟩ := T.index (Poly.convolution_degree a.f n) hb
  obtain ⟨c, hc⟩ := power_index χ F n
  refine ⟨k P - c, ?_⟩
  have he : symbol a + symbol (power χ F n) = bott χ (k P) :=
    (symbol_trans a (power χ F n)).symm.trans ((h.symbol b e).trans hp)
  rw [map_sub, ← he, hc, add_sub_cancel_right]

theorem bundle_decomposition (P : Bundle (X.prod (sphere χ))) :
    ∃ c : K₀ X, k P = bott χ c + pull (X.fst (sphere χ)) (pull (north X χ) (k P)) := by
  obtain ⟨a, ⟨d⟩⟩ := decomposition P
  obtain ⟨c, hc⟩ := symbol_range a
  refine ⟨c, ?_⟩
  rw [← hc, symbol, pull_k, pull_k, sub_add_cancel]
  exact d.eq

/-- Equivariant K on the product with a representation sphere splits
into a Bott class and a constant summand. -/
theorem bott_decomposition (q : K₀ (X.prod (sphere χ))) :
    ∃ c : K₀ X, q = bott χ c + pull (X.fst (sphere χ)) (pull (north X χ) q) := by
  obtain ⟨P, Q, rfl⟩ := represent q
  obtain ⟨c, hc⟩ := bundle_decomposition P
  obtain ⟨d, hd⟩ := bundle_decomposition Q
  exact ⟨c - d, (congrArg₂ (· - ·) hc hd).trans
    (by rw [map_sub, map_sub, map_sub, add_sub_add_comm])⟩

/-- The Bott image consists of exactly those classes vanishing at infinity. -/
theorem bott_range (q : K₀ (X.prod (sphere χ))) :
    (∃ c : K₀ X, q = bott χ c) ↔ pull (north X χ) q = 0 := by
  constructor
  · rintro ⟨c, rfl⟩
    exact north_bott χ c
  · intro h
    obtain ⟨c, e⟩ := bott_decomposition q
    exact ⟨c, by simpa only [h, map_zero, add_zero] using e⟩

end TopologyByExample.MaltsevCompact.K
