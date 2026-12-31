/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Basic

/-!
# Finite defects on the prime torsion control a bounded group

If an endomorphism has finite image on each prime torsion subgroup,
some iterate has finite image on the whole group. Pass to the multiples
by one prime and use induction on the exponent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

variable {D : Type} [AddCommGroup D] {N p : ℕ}

theorem finite_step (T : D →+ D) {S : Set D}
    (hp : (T '' (killed D p : Set D)).Finite) (hs : ((fun x ↦ p • x) '' S).Finite) :
    (T '' S).Finite := by
  let A := (fun x ↦ p • x) '' S
  have : Finite A := hs.to_subtype
  have hex (a : A) : ∃ y, p • y = a.val := by
    obtain ⟨y, -, h⟩ := a.property
    exact ⟨y, h⟩
  choose y hy using hex
  let U (a : A) := (fun z ↦ T (y a) + z) '' (T '' (killed D p : Set D))
  refine (finite_iUnion (show ∀ i, (U i).Finite from fun _ ↦ hp.image _)).subset ?_
  rintro _ ⟨x, hx, rfl⟩
  let a : A := ⟨p • x, x, hx, rfl⟩
  have hz : (x - y a) ∈ killed D p := by
    change p • (x - y a) = 0
    rw [smul_sub, hy, sub_self]
  exact mem_iUnion.mpr ⟨a, _, ⟨_, hz, rfl⟩, by rw [map_sub]; exact add_sub_cancel _ _⟩

theorem finite_iterate (T : D →+ D) (hn : N ≠ 0) {S : Set D}
    (hs : ∀ x ∈ S, N • x = 0)
    (h : ∀ p ∈ N.primeFactors, (T '' (killed D p : Set D)).Finite) :
    ∃ n : ℕ, ((T^[n]) '' S).Finite := by
  induction N using Nat.strong_induction_on generalizing S with
  | ind N ih =>
    by_cases h₁ : N = 1
    · refine ⟨0, (finite_singleton (0 : D)).subset ?_⟩
      rintro _ ⟨x, hx, rfl⟩
      exact (show x = 0 by simpa [h₁] using hs x hx)
    obtain ⟨p, hp, hd⟩ := Nat.exists_prime_and_dvd h₁
    obtain ⟨m, hm⟩ := hd
    have h0 : m ≠ 0 := by intro he; simp [he] at hm; contradiction
    have hm' : m < N := by rw [hm]; exact lt_mul_of_one_lt_left (Nat.pos_of_ne_zero h0) hp.one_lt
    let a (x : D) := p • x
    have ha (x) (hx : x ∈ a '' S) : m • x = 0 := by
      obtain ⟨y, hy, rfl⟩ := hx
      unfold a
      rw [← mul_smul, mul_comm, ← hm, hs _ hy]
    have hq (q) (hq : q ∈ m.primeFactors) : q ∈ N.primeFactors := by
      obtain ⟨hprime, hd⟩ := (Nat.mem_primeFactors_of_ne_zero h0).mp hq
      exact (Nat.mem_primeFactors_of_ne_zero hn).mpr
        ⟨hprime, hd.trans (hm ▸ dvd_mul_left m p)⟩
    obtain ⟨n, hfin⟩ := ih m hm' h0 ha (fun q hqm ↦ h q (hq _ hqm))
    have he : Function.Commute a T := fun x ↦ (map_nsmul T p x).symm
    have hv : (a '' ((T^[n]) '' S)).Finite := by
      rw [← Set.image_comp, show a ∘ T^[n] = T^[n] ∘ a from funext (he.iterate_right n),
        Set.image_comp]
      exact hfin
    refine ⟨n + 1, ?_⟩
    rw [Function.iterate_succ', Set.image_comp]
    exact finite_step T (h p ((Nat.mem_primeFactors_of_ne_zero hn).mpr
      ⟨hp, hm ▸ dvd_mul_right p m⟩)) hv

end TopologyByExample.OpenProblems.Resolved.BohrLayers
