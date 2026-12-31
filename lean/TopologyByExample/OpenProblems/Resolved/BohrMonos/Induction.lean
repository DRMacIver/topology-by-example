/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrMonos.Fold

/-!
# Embedding up to a finite kernel

At each source layer add the homomorphism from a complement to
the full target layer. The folding map keeps the new contribution
separate from the deeper layers up to a finite kernel. Extend the
result from prime torsion and avoid the residual finite kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrMonos

open BohrLayers

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {p i N b t : ℕ} {e : D → E}

/-- A homomorphism of filtered subgroups with finite kernel. -/
def Maps (p : ℕ) (L : AddSubgroup D) (K : AddSubgroup E) : Prop :=
  ∃ f : L →+ K, Finite f.ker ∧ Respects p f

theorem Maps.finite {L : AddSubgroup D} {K : AddSubgroup E} [Finite L] : Maps p L K :=
  ⟨0, inferInstance, fun j _ _ ↦ (layer E p j).zero_mem⟩

variable [NeZero N]

theorem maps_step (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : BohrEmbedding.Matches e) (hi : Injective e) (hp : p.Prime)
    (ha : Fold p (layer E p i))
    (h : Maps p (layer D p (i + 1)) (layer E p (i + 1))) :
    Maps p (layer D p i) (layer E p i) := by
  obtain ⟨a, hka, hra⟩ := ha
  obtain ⟨C, hc⟩ := split_exists (D := D) hp i
  obtain ⟨u, hu⟩ := into_layer hD hE hf hi hp hc.le
  obtain ⟨v, hv, hm⟩ := h
  let b := AddSubgroup.inclusion (show layer E p (i + 1) ≤ layer E p i
    from layer_mono (Nat.le_succ i))
  have hb : Injective b := fun _ _ h ↦
    Subtype.ext (congrArg (fun z : layer E p i ↦ z.val) h)
  let f := a.comp ((u.prodMap (b.comp v)).comp hc.parts.toAddMonoidHom)
  refine ⟨f, ker_comp hka (ker_comp (ker_prod hu (ker_comp (ker_of_injective hb) hv))
    (ker_of_injective hc.parts.injective)), ?_⟩
  intro j x hx
  rcases le_or_gt j i with h | h
  · exact layer_mono h (f x).property
  let z : layer D p (i + 1) := ⟨x.val, layer_mono h hx⟩
  change (a (u (hc.parts x).1, b (v (hc.parts x).2))).val ∈ layer E p j
  rw [hc.snd x z.property, map_zero]
  exact hra j _ _ (layer E p j).zero_mem (hm j z hx)

theorem maps_prime (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : BohrEmbedding.Matches e) (hi : Injective e) (h : Part N p b t) :
    ∃ f : killed D p →+ killed E p, Finite f.ker ∧ Preserves p f := by
  have aux (j : ℕ) (hj : j ≤ b) : Maps p (layer D p j) (layer E p j) := by
    induction hj using Nat.decreasingInduction with
    | self => rw [h.bottom hD]; exact Maps.finite
    | of_succ j hj ih =>
      exact maps_step hD hE hf hi h.prime (fold_layer hE h (Nat.le_of_succ_le hj)) ih
  have ht := aux 0 (Nat.zero_le _)
  rw [layer_zero, layer_zero] at ht
  obtain ⟨f, hk, hr⟩ := ht
  exact ⟨f, hk, fun j x hx ↦ (hr j x ⟨x.property, hx⟩).2⟩

theorem subgroup_embedding (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : BohrEmbedding.Matches e) (hi : Injective e) :
    ∃ L : AddSubgroup D, L.FiniteIndex ∧ ∃ f : L →+ E, Injective f := by
  have hp (p : N.primeFactors) :
      ∃ f : killed D p.val →+ killed E p.val, Finite f.ker ∧ Preserves p.val f := by
    obtain ⟨b, t, h⟩ := part_exists (NeZero.ne N) (Nat.prime_of_mem_primeFactors p.property)
      (Nat.dvd_of_mem_primeFactors p.property)
    exact maps_prime hD hE hf hi h
  choose f hk hr using hp
  obtain ⟨F, hF⟩ := extend_all (NeZero.ne N) hD f hr
  have := ker_prime (NeZero.ne N) hD hk hF
  obtain ⟨L, hL, h⟩ := avoid hD F
  exact ⟨L, hL, _, h⟩

end TopologyByExample.OpenProblems.Resolved.BohrMonos
