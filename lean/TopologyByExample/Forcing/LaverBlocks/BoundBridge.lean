/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Universe

/-!
# Interpreting bounds for rapid selections

Turn the tests indexed by an arbitrary countable set into a sequence,
padding missing entries by the full family of blocks. A bound on
selections is then a function from the natural numbers to themselves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel UniverseCode MillerBridge Schreier Set Cardinal

variable {D : ZFSet.{0}} (F : Set (Set ℕ))

theorem capture_univ_iff (h : Blocks D) :
    LaverBlocks.Captures U D (R.subsetCode F) ↔ Schreier.Captures F := by
  constructor
  · intro hc W hw
    let X := (nat.pairs (family h)).subsetCode {p | p.2 ∈ W p.1}
    have he (n : ℕ) (a : Block) :
        ZFSet.pair (nat.enc n) ((family h).enc a) ∈ X ↔ a ∈ W n :=
      (nat.pairs (family h)).enc_mem (a := (n, a))
    obtain ⟨B, hb, ht⟩ := hc _ (mem_univ ZFSet.omega) isCountableIn_omega X (mem_univ _)
    obtain ⟨B, hB, rfl⟩ := R.mem_subsetCode.mp hb
    refine ⟨B, hB, fun n ↦ ?_⟩
    obtain ⟨a, ha, hx, hs⟩ := ht _ (nat.mem n) (by
      intro m hm
      obtain ⟨m, rfl⟩ := (nat.mem_iff m).mp hm
      obtain ⟨a, hwa, hm⟩ := hw n m
      exact ⟨_, (family h).mem a, (he _ _).mpr hwa, (above_iff h a m).mpr hm⟩)
    obtain ⟨a, rfl⟩ := ((family h).mem_iff a).mp ha
    exact ⟨a, (he n a).mp hx, MillerBridge.subset_iff.mp hs⟩
  rintro hc I _ ⟨f, _, hf⟩ X _
  let W (t : ZFSet.{0}) := {a : Block | ZFSet.pair t ((family h).enc a) ∈ X}
  let Y (n : ℕ) := {a : Block | ∀ t ∈ I, apply f t = nat.enc n → Late (W t) → a ∈ W t}
  have hy (n) : Late (Y n) := by
    intro m
    by_cases ht : ∃ t ∈ I, apply f t = nat.enc n ∧ Late (W t)
    · obtain ⟨t, ht, he, hl⟩ := ht
      obtain ⟨a, ha, hm⟩ := hl m
      exact ⟨a, fun u hu he' _ ↦ (hf.apply_inj ht hu (he.trans he'.symm)) ▸ ha, hm⟩
    exact ⟨⟨∅, by simp⟩, fun t ht' he hl ↦ (ht ⟨t, ht', he, hl⟩).elim, fun i hi ↦ hi.elim⟩
  obtain ⟨B, hb, he⟩ := hc Y hy
  refine ⟨_, R.enc_mem.mpr hb, fun t ht hw ↦ ?_⟩
  obtain ⟨n, hn⟩ := (nat.mem_iff _).mp (apply_mem_codomain hf.1 ht)
  obtain ⟨a, ha, hs⟩ := he n
  refine ⟨_, (family h).mem a, ha t ht hn.symm (fun m ↦ ?_), MillerBridge.subset_iff.mpr hs⟩
  obtain ⟨b, hb, hx, hm⟩ := hw _ (nat.mem m)
  obtain ⟨b, rfl⟩ := ((family h).mem_iff _).mp hb
  exact ⟨b, hx, (above_iff h b m).mp hm⟩

private theorem funs_eq : omegaFunsIn U = funsIn U ZFSet.omega ZFSet.omega :=
  ZFSet.ext fun _ ↦ by rw [mem_omegaFunsIn, mem_funsIn (mem_univ _) (mem_univ _)]

private theorem traps_graph_iff (d : ℕ → ℕ) :
    LaverBlocks.Traps U (R.subsetCode F) (nat.graph nat d) ↔ Schreier.Traps F d := by
  unfold LaverBlocks.Traps
  rw [funs_eq, (nat.maps nat).all_iff]
  refine forall_congr' fun g ↦ imp_congr (nat.all_iff.trans (forall_congr' fun i ↦ ?_))
    (R.ex_subset_iff.trans (exists_congr fun B ↦ and_congr_right fun _ ↦ nat.ex_iff.trans
      (exists_congr fun N ↦ nat.all_iff.trans (forall_congr' fun n ↦ ?_))))
  · change apply (nat.graph nat d) (nat.enc i) ∈ apply (nat.graph nat g) (nat.enc i) ↔ _
    rw [nat.apply_graph, nat.apply_graph]
    exact nat_mem_nat
  change (nat.enc N ⊆ nat.enc n → apply (nat.graph nat g) (nat.enc n) ∈ nat.subsetCode B) ↔ _
  rw [nat.apply_graph, nat.enc_mem]
  exact imp_congr zfNat_subset_iff Iff.rfl

private theorem trap_exists_iff :
    (∃ d ∈ omegaFunsIn U, LaverBlocks.Traps U (R.subsetCode F) d) ↔ ∃ d, Schreier.Traps F d := by
  rw [funs_eq, (nat.maps nat).ex_iff]
  exact exists_congr (traps_graph_iff F)

/-- The bound on selections has its usual meaning in the full universe. -/
theorem bound_univ_iff : LaverBlocks.Bound U ↔ Schreier.Bound := by
  constructor
  · intro ht F hi hc
    obtain ⟨D, hd, h⟩ := exists_blocks U
    exact (trap_exists_iff F).mp (ht D hd h _ (mem_univ (R.subsetCode F))
      (fun _ hb ↦ mem_powersetIn_univ.mp (R.subsetCode_subset F hb))
      (R.small_iff.mpr hi) ((capture_univ_iff F h).mpr hc))
  intro ht D _ h F _ hs hi hc
  have hsub : F ⊆ powersetIn U ZFSet.omega := fun B hb ↦ mem_powersetIn_univ.mpr (hs B hb)
  obtain ⟨F, rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hsub)
  exact (trap_exists_iff F).mpr (ht F (R.small_iff.mp hi) ((capture_univ_iff F h).mp hc))

end TopologyByExample.Forcing.LaverBlocks
