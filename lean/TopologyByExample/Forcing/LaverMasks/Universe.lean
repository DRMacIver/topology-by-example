/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.LaverIntersections
public import TopologyByExample.Forcing.LaverMasks.In
public import TopologyByExample.Forcing.LaverBlocks.Universe

/-!
# Interpreting selection for finite intersections

Natural number codes preserve the order, the finite subfamilies, and
the eventual quantifiers in the principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

open UniverseCode MillerBridge Set Filter

private theorem funs_eq : omegaFunsIn U = funsIn U ZFSet.omega ZFSet.omega :=
  ZFSet.ext fun _ ↦ by rw [mem_omegaFunsIn, mem_funsIn (mem_univ _) (mem_univ _)]

private theorem eventually_iff {P : ZFSet.{0} → Prop} :
    (∃ N ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, N ⊆ i → P i) ↔
      ∀ᶠ i in atTop, P (nat.enc i) := by
  rw [eventually_atTop, nat.ex_iff]
  exact exists_congr fun N ↦ nat.all_iff.trans (forall_congr' fun n ↦
    imp_congr zfNat_subset_iff Iff.rfl)

private theorem exists_lt {P : ZFSet.{0} → Prop} {n : ℕ} :
    (∃ i ∈ nat.enc n, P i) ↔ ∃ i < n, P (nat.enc i) := by
  refine ⟨?_, fun ⟨i, hi, hp⟩ ↦ ⟨_, nat_mem_nat.mpr hi, hp⟩⟩
  rintro ⟨i, hi, hp⟩
  obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp hi
  exact ⟨j, hj, hp⟩

private theorem empty_iff (n : ℕ) : nat.enc n = ∅ ↔ n = 0 :=
  nat.inj.eq_iff (a := n) (b := 0)

variable (H : Set (Set ℕ))

private theorem finite_iff {P : ZFSet.{0} → Prop} :
    (∀ E ∈ finSubsetsIn U (R.subsetCode H), P E) ↔
      ∀ E ⊆ H, E.Finite → P (R.subsetCode E) := by
  have he (E : Set (Set ℕ)) : {x | x ∈ R.subsetCode E} = R.enc '' E :=
    Set.ext fun _ ↦ R.mem_subsetCode
  constructor
  · exact fun hs E hh hf ↦ hs _ (mem_finSubsetsIn_of_finite (mem_univ _)
      ((he E).symm ▸ hf.image R.enc) (R.subsetCode_subset_iff.mpr hh))
  intro hs E hE
  have hsub := subset_of_mem_finSubsetsIn (mem_univ _) hE
  obtain ⟨E, rfl⟩ := (R.pow.mem_iff E).mp (mem_powersetIn_univ.mpr
    (fun _ h ↦ R.subsetCode_subset H (hsub h)))
  have hf := finite_of_mem_finSubsetsIn (mem_univ _) hE
  change {x | x ∈ R.subsetCode E}.Finite at hf
  rw [he] at hf
  exact hs E (R.subsetCode_subset_iff.mp hsub) ((finite_image_iff R.inj.injOn).mp hf)

private theorem meets_iff (D : ZFSet.{0}) :
    Meets U (R.subsetCode H) D ↔ TopologyByExample.LaverMasks.Meets H (nat.rel nat D) := by
  refine (finite_iff H).trans (forall_congr' fun E ↦ imp_congr_right fun _ ↦
    imp_congr_right fun _ ↦ nat.all_iff.trans (forall_congr' fun n ↦
      nat.ex_iff.trans (exists_congr fun j ↦ and_congr Iff.rfl ?_)))
  exact R.all_subset_iff.trans (forall_congr' fun _ ↦ imp_congr_right fun _ ↦ nat.enc_mem)

private theorem detects_iff (A : ZFSet.{0}) (f : ℕ → ℕ) :
    Detects (R.subsetCode H) A (nat.graph nat f) ↔
      TopologyByExample.LaverMasks.Detects H (nat.rel nat A) f := by
  refine and_congr (nat.all_iff.trans (forall_congr' fun i ↦ ?_))
    (R.all_subset_iff.trans (forall_congr' fun x ↦ imp_congr_right fun _ ↦
      eventually_iff.trans (eventually_congr <| Eventually.of_forall fun i ↦ ?_)))
  · rw [nat.apply_graph, empty_iff]
    refine imp_congr_right fun _ ↦ R.ex_subset_iff.trans (exists_congr fun x ↦
      and_congr_right fun _ ↦ ?_)
    exact nat.all_subset_iff
  rw [nat.apply_graph, empty_iff, exists_lt]
  exact or_congr Iff.rfl (exists_congr fun _ ↦ and_congr_right fun _ ↦
    and_congr nat.enc_mem Iff.rfl)

private theorem bounded_iff :
    Bounded U (R.subsetCode H) ↔ TopologyByExample.LaverMasks.Bounded H := by
  refine nat.all_rel_iff nat fun A ↦ ?_
  rw [funs_eq, (nat.maps nat).ex_iff]
  exact exists_congr (detects_iff H A)

private theorem hits_iff (D : ZFSet.{0}) (d : ℕ → ℕ) :
    Hits U (R.subsetCode H) D (nat.graph nat d) ↔
      TopologyByExample.LaverMasks.Hits H (nat.rel nat D) d := by
  refine (finite_iff H).trans (forall_congr' fun E ↦ imp_congr_right fun _ ↦
    imp_congr_right fun _ ↦ eventually_iff.trans (eventually_congr <|
      Eventually.of_forall fun n ↦
      nat.ex_iff.trans (exists_congr fun j ↦ and_congr Iff.rfl ?_)))
  rw [nat.apply_graph]
  exact and_congr nat_mem_nat (R.all_subset_iff.trans (forall_congr' fun _ ↦
    imp_congr_right fun _ ↦ nat.enc_mem))

private theorem hit_exists_iff (D : ZFSet.{0}) :
    (∃ d ∈ omegaFunsIn U, Hits U (R.subsetCode H) D d) ↔
      ∃ d, TopologyByExample.LaverMasks.Hits H (nat.rel nat D) d := by
  rw [funs_eq, (nat.maps nat).ex_iff]
  exact exists_congr (hits_iff H D)

/-- Selection for finite intersections has the expected meaning in the full universe. -/
theorem intersections_univ_iff :
    Intersections U ↔ TopologyByExample.LaverMasks.Intersections := by
  constructor
  · intro h E D hc hb
    let Z := (nat.pairs nat).subsetCode {p | p.2 ∈ D p.1}
    have he : nat.rel nat Z = D :=
      funext fun i ↦ Set.ext fun j ↦ (nat.pairs nat).enc_mem (a := (i, j))
    have hz := mem_powersetIn_univ.mpr ((nat.pairs nat).subsetCode_subset {p | p.2 ∈ D p.1})
    rw [← he] at hc ⊢
    exact (hit_exists_iff E Z).mp (h _ (mem_univ _) (fun _ he ↦
      mem_powersetIn_univ.mp (R.subsetCode_subset E he))
      _ hz ((meets_iff E Z).mpr hc) ((bounded_iff E).mpr hb))
  intro h E _ hs D _ hc hb
  obtain ⟨E, rfl⟩ := (R.pow.mem_iff E).mp (mem_powersetIn_univ.mpr
    (fun x hx ↦ mem_powersetIn_univ.mpr (hs x hx)))
  exact (hit_exists_iff E D).mpr (h E _ ((meets_iff E D).mp hc) ((bounded_iff E).mp hb))

end LaverMasks

end TopologyByExample.Forcing
