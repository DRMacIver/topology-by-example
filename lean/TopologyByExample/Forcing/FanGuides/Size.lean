/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Poset
import TopologyByExample.Forcing.Cardinals.FiniteSequences
import TopologyByExample.Forcing.PartitionPromise.NewPoint
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Sequence.Binary
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Coding finite sequences of countable ordinals by perfect trees

For each point of Cantor space take the full tree with a single promise avoiding that point.
The point is determined by the promise. For the forcing without promises, encode a subset
of the natural numbers by a union of cones on mutually incompatible binary words. Each
forcing thus has room for all finite words on ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PartitionPromise

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Distinct points of Cantor space give distinct promises on the full tree. -/
private theorem cantor_injects_promise : HasInjectionIn V (cantorRealsIn V) (promisePoset V).P := by
  let P (x p : ZFSet.{u}) := ∃ F ∈ families V, p = ZFSet.pair rndBinSeqs.{u} F ∧
    ∀ t ∈ rndBinSeqs.{u}, (∃ a ∈ F, t ∈ a) ↔ t ⊆ x
  have hb := rndBinSeqs_mem (M := V)
  have hs := families_mem (V := V)
  have hd : Definable2 V P := by unfold P; zfdef
  refine hasInjectionIn_of_selector cantorRealsIn_mem (promisePoset V).P_mem hd ?_ ?_
  · intro x hx
    obtain ⟨hxV, hf⟩ := mem_cantorRealsIn.mp hx
    have hr := rows_point hxV
    refine ⟨_, mem_iff.mpr ⟨hr, thin_point hf rndBinSeqs_isSacksTree⟩, _, hr.mem_families, rfl,
      fun t ht ↦ ?_⟩
    simp only [ZFSet.mem_singleton, exists_eq_left, ZFSet.mem_sep, ht, true_and]
  · rintro x hx y hy p _ ⟨F, -, rfl, hF⟩ ⟨G, -, he, hG⟩
    obtain rfl := (ZFSet.pair_inj.mp he).2
    exact point_eq (mem_cantorRealsIn.mp hx).2 (mem_cantorRealsIn.mp hy).2 fun t ht h ↦
      (hG t ht).mp ((hF t ht).mpr h)

/-- The forcing with promises admits all finite words on ω₁ as indices. -/
theorem words_inject_promise :
    HasInjectionIn V (finSeqs (aleph1In V)) (promisePoset V).P := by
  have hf := finSeqs_mem_of_mem (aleph1In_mem (M := V))
  exact hasInjectionIn_trans hf aleph1In_mem (promisePoset V).P_mem
    (hasInjectionIn_finSeqs_card aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hf)
    (hasInjectionIn_trans aleph1In_mem cantorRealsIn_mem (promisePoset V).P_mem
      (hasInjectionIn_aleph1_of_not_isCountableIn cantorRealsIn_mem
        not_isCountableIn_cantorRealsIn) cantor_injects_promise)

/-- A word with its only one at position `i`. -/
private def Root (i t : ZFSet.{u}) : Prop :=
  ZFSet.pair i (zfNat 1) ∈ t ∧
    ∀ j ∈ ZFSet.omega, ZFSet.pair j (zfNat 1) ∈ t → j = i

private theorem exists_root {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega) :
    ∃ t ∈ rndBinSeqs.{u}, Root i t := by
  let z := ZFSet.prod i {∅}
  have hf : ZFSet.IsFunc i (zfNat 2) z := by
    refine ⟨fun x hx ↦ ?_, fun k hk ↦ ⟨∅, ZFSet.pair_mem_prod.mpr
      ⟨hk, ZFSet.mem_singleton.mpr rfl⟩, fun _ h ↦ ZFSet.mem_singleton.mp
        (ZFSet.pair_mem_prod.mp h).2⟩⟩
    obtain ⟨k, hk, y, hy, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hk, (ZFSet.mem_singleton.mp hy).symm ▸ empty_mem_zfNat_two⟩
  have hz : z ∈ rndBinSeqs := mem_finSeqs.mpr ⟨_, hi, hf⟩
  refine ⟨_, snoc_mem_rndBinSeqs hz (mem_zfNat_two_iff.mpr (.inr rfl)),
    mem_snoc.mpr (.inl (by rw [dom_eq_of_isFunc hf])), fun j _ h ↦ ?_⟩
  rcases mem_snoc.mp h with he | h
  · exact (ZFSet.pair_inj.mp he).1.trans (dom_eq_of_isFunc hf)
  exact (empty_ne_zfNat_one (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2).symm).elim

/-- The cone at position zero is always present. The other cones code the chosen set. -/
private theorem reals_inject_sacks :
    HasInjectionIn V (powersetIn V ZFSet.omega) (sacksPoset V).P := by
  have ht := rndBinSeqs_mem (M := V)
  have hω := omega_mem (M := V)
  have h1 := trans hω (zfNat_mem_omega 1)
  let P (X T : ZFSet.{u}) := ∀ n ∈ ZFSet.omega, n ∈ X ↔
    ∃ i ∈ ZFSet.omega, i = insert n n ∧ ∃ t ∈ T, Root i t
  have hd : Definable2 V P := by unfold P Root; zfdef
  refine hasInjectionIn_of_selector (powersetIn_mem hω) (sacksPoset V).P_mem hd ?_ ?_
  · intro X hX
    have hx := ((mem_powersetIn hω).mp hX).1
    let T := ZFSet.sep (fun s ↦ ∃ i ∈ ZFSet.omega, (i = ∅ ∨ ∃ n ∈ X, i = insert n n) ∧
      ∃ t ∈ rndBinSeqs.{u}, Root i t ∧ (s ⊆ t ∨ t ⊆ s)) rndBinSeqs.{u}
    have hT : T ∈ V := sep_mem_of_definable (by unfold Root; zfdef) ht
    have hcone {s} (hs : s ∈ T) :
        ∃ U, IsSacksTree V U ∧ s ∈ U ∧ U ⊆ T := by
      obtain ⟨hs, i, hi, ha, t, ht', hr, hc⟩ := ZFSet.mem_sep.mp hs
      exact ⟨_, (rndBinSeqs_isSacksTree (M := V)).subtree ht',
        ZFSet.mem_sep.mpr ⟨hs, hc⟩, fun _ hu ↦ ZFSet.mem_sep.mpr
          ⟨(ZFSet.mem_sep.mp hu).1, i, hi, ha, t, ht', hr, (ZFSet.mem_sep.mp hu).2⟩⟩
    refine ⟨T, mem_sacksP.mpr ⟨hT, ZFSet.sep_subset, ?_, ?_, ?_⟩, fun n hn ↦ ⟨?_, ?_⟩⟩
    · obtain ⟨t, ht', hr⟩ := exists_root (ZFSet.omega_zero.{u})
      exact ZFSet.mem_sep.mpr ⟨(rndBinSeqs_isSacksTree (M := V)).2.2.1, ∅,
        ZFSet.omega_zero, .inl rfl, t, ht', hr, .inl (ZFSet.empty_subset _)⟩
    · intro s hs u hu hus
      obtain ⟨_, h, h', hu'⟩ := hcone hs
      exact hu' (h.prefix_mem h' hu hus)
    · intro s hs
      obtain ⟨_, h, h', hu⟩ := hcone hs
      obtain ⟨u, hu', hsu, hsplit⟩ := h.exists_split h'
      exact ⟨u, hu hu', hsu, hsplit.mono hu⟩
    · intro hnX
      obtain ⟨t, ht', hr⟩ := exists_root (ZFSet.omega_succ hn)
      exact ⟨_, ZFSet.omega_succ hn, rfl, t, ZFSet.mem_sep.mpr ⟨ht', _, ZFSet.omega_succ hn,
        .inr ⟨n, hnX, rfl⟩, t, ht', hr, .inl (fun _ h ↦ h)⟩, hr⟩
    · rintro ⟨i, hi, rfl, s, hs, hr⟩
      obtain ⟨_, j, hj, ha, t, -, hr', hc⟩ := ZFSet.mem_sep.mp hs
      have he : insert n n = j := hc.elim (fun h ↦ hr'.2 _ hi (h hr.1))
        (fun h ↦ (hr.2 _ hj (h hr'.1)).symm)
      rcases ha with h | ⟨m, hm, h⟩
      · exact (ZFSet.notMem_empty n (he.trans h ▸ ZFSet.mem_insert n n)).elim
      exact (insert_self_inj (he.trans h)).symm ▸ hm
  intro X hX Y hY T _ h h'
  exact ZFSet.ext fun n ↦ ⟨fun hn ↦
    let hi := ((mem_powersetIn hω).mp hX).2 hn
    (h' n hi).mpr ((h n hi).mp hn), fun hn ↦
    let hi := ((mem_powersetIn hω).mp hY).2 hn
    (h n hi).mpr ((h' n hi).mp hn)⟩

/-- The forcing with perfect trees admits all finite words on ω₁ as indices. -/
theorem words_inject_sacks :
    HasInjectionIn V (finSeqs (aleph1In V)) (sacksPoset V).P := by
  have hf := finSeqs_mem_of_mem (aleph1In_mem (M := V))
  have hw := powersetIn_mem (omega_mem (M := V))
  exact hasInjectionIn_trans hf aleph1In_mem (sacksPoset V).P_mem
    (hasInjectionIn_finSeqs_card aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hf)
    (hasInjectionIn_trans aleph1In_mem hw (sacksPoset V).P_mem
      (hasInjectionIn_aleph1_of_not_isCountableIn hw not_isCountableIn_powersetIn_omega)
      reals_inject_sacks)

assert_standard_axioms words_inject_sacks

end TopologyByExample.Forcing.FanIteration
