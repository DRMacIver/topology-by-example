/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Maximal

/-!
# From a p-height map to a homomorphism on the whole group

A multiple of the complementary divisor of the exponent acts as
the identity on the p-torsion and kills all other prime torsion.
Evaluate the maximal graph on these multiples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {N p b t : ℕ}

theorem Part.project (h : Part N p b t) (hD : ∀ x : D, N • x = 0) :
    ∃ a : D →+ D, (∀ x, p ^ b • a x = 0) ∧ (∀ x : killed D p, a x = x.val) ∧
      ∀ q : ℕ, q.Prime → q ∣ N → q ≠ p → ∀ x : killed D q, a x = 0 := by
  obtain ⟨u, v, he⟩ := h.coprime.isCoprime
  refine ⟨v • (t • AddMonoidHom.id D), fun x ↦ ?_, fun x ↦ ?_, fun q hq hd hne x ↦ ?_⟩
  · change p ^ b • (v • (t • x)) = 0
    rw [smul_comm, ← mul_smul, ← h.eqn, hD, smul_zero]
  · change v • (t • x.val) = x.val
    have hx : p • x.val = 0 := x.property
    have hz := congrArg (fun n : ℤ ↦ n • x.val) he
    simpa only [add_smul, mul_smul, natCast_zsmul, hx, smul_zero, zero_add, one_smul] using hz
  rw [h.eqn] at hd
  have ht : q ∣ t := (hq.dvd_mul.mp hd).resolve_left fun hv ↦
    hne ((Nat.dvd_prime h.prime).mp (hq.dvd_of_dvd_pow hv) |>.resolve_left hq.ne_one)
  change v • (t • x.val) = 0
  rw [killed_of_dvd (show q • x.val = 0 from x.property) ht, smul_zero]

theorem Preserves.extend_one (hn : Part N p b t) (hD : ∀ x : D, N • x = 0)
    {f : killed D p →+ killed E p} (hf : Preserves p f) :
    ∃ g : D →+ E, (∀ x : killed D p, g x = (f x).val) ∧
      ∀ q : ℕ, q.Prime → q ∣ N → q ≠ p → ∀ x : killed D q, g x = 0 := by
  obtain ⟨R, hr, hs⟩ := initial hn.positive hf
  obtain ⟨S, hle, hv, hm⟩ := hr.maximal
  obtain ⟨a, ha, hp, hq⟩ := hn.project hD
  obtain ⟨g, hg⟩ := hv.evaluate a fun x ↦ hv.full hm hn hD (ha x)
  refine ⟨g, fun x ↦ hv.unique (hg x) ?_, fun q hq' hd he x ↦ ?_⟩
  · rw [hp]
    exact hle (hs x)
  exact (hv _ _ (hg x)).zero (hq _ hq' hd he x)

end TopologyByExample.OpenProblems.Resolved.BohrLayers
