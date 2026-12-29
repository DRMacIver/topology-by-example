/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Join

/-!
# Matching the full filtration

Induct downwards from the first layer forced to vanish. At each
step use the comparison for complements and adjoin those maps
to the matched pair already constructed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {p i b t N : ℕ}
    {L : AddSubgroup D} {K : AddSubgroup E} {e : D ≃ E}

/-- A matching of two subgroups respecting all layers. -/
def Paired (p : ℕ) (L : AddSubgroup D) (K : AddSubgroup E) : Prop :=
  ∃ (f : L →+ K) (g : K →+ L), Respects p f ∧ Respects p g ∧ Almost f g ∧ Almost g f

theorem Paired.finite [Finite L] [Finite K] : Paired p L K :=
  ⟨0, 0, fun j _ _ ↦ (layer E p j).zero_mem, fun j _ _ ↦ (layer D p j).zero_mem,
    Almost.zero, Almost.zero⟩

theorem Paired.compatible (h : Paired p (killed D p) (killed E p)) : Compatible D E p := by
  obtain ⟨f, g, hf, hg, ht, hu⟩ := h
  exact ⟨f, g, fun j x hx ↦ (hf j x ⟨x.property, hx⟩).2,
    fun j x hx ↦ (hg j x ⟨x.property, hx⟩).2, ht, hu⟩

variable [NeZero N]

theorem paired_step (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : BohrEmbedding.Matches e) (hg : BohrEmbedding.Matches e.symm) (hp : p.Prime)
    (h : Paired p (layer D p (i + 1)) (layer E p (i + 1))) :
    Paired p (layer D p i) (layer E p i) := by
  obtain ⟨C, hc⟩ := split_exists (D := D) hp i
  obtain ⟨B, hb⟩ := split_exists (D := E) hp i
  obtain ⟨u, v, hu, hv⟩ := pair_step hD hE hf hg hp hc hb
  obtain ⟨f, g, ha, hb', ht, ht'⟩ := h
  exact ⟨_, _, combine_respects hc hb u ha, combine_respects hb hc v hb',
    combine_almost hc hb hu ht, combine_almost hb hc hv ht'⟩

theorem compatible (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : BohrEmbedding.Matches e) (hg : BohrEmbedding.Matches e.symm) (h : Part N p b t) :
    Compatible D E p := by
  have aux (j : ℕ) (hj : j ≤ b) : Paired p (layer D p j) (layer E p j) := by
    induction hj using Nat.decreasingInduction with
    | self =>
      rw [h.bottom hD, h.bottom hE]
      exact Paired.finite
    | of_succ _ _ ih => exact paired_step hD hE hf hg h.prime ih
  apply Paired.compatible
  simpa only [layer_zero] using aux 0 (Nat.zero_le _)

theorem almost_iso (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : BohrEmbedding.Matches e) (hg : BohrEmbedding.Matches e.symm) :
    ∃ (L : AddSubgroup D) (M : AddSubgroup E), L.FiniteIndex ∧ M.FiniteIndex ∧
      Nonempty (L ≃+ M) := by
  apply algebra hD hE
  intro p
  obtain ⟨b, t, h⟩ := part_exists (NeZero.ne N) (Nat.prime_of_mem_primeFactors p.property)
    (Nat.dvd_of_mem_primeFactors p.property)
  exact compatible hD hE hf hg h

end TopologyByExample.OpenProblems.Resolved.BohrLayers
