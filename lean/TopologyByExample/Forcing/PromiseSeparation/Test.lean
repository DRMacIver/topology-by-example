/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PromiseSeparation.Iteration
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.Forces.AtomicDefinable
import TopologyByExample.Forcing.Forces.Truth

/-!
# A test for separation

Reserve one distinct coordinate for each countable ordinal above a specified stage. The test
records whether the generic at that coordinate contains the zero cone. Each single-coordinate
change toggles precisely the corresponding entry in the test and leaves the extension up to the
specified stage unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PromiseSeparation

open TransitiveModel PPointLimit Unpredictable ProperIteration PartitionPromise

variable {M : CTM.{u}} {κ W v t α : ZFSet.{u}} {G : Set ZFSet.{u}}

private theorem exists_name (S : CSIterSpec M κ) (hW : W ∈ M.carrier) (hv : v ∈ M.carrier)
    (hvk : ∀ e ∈ W, apply v e ∈ κ) (ht : t ∈ M.carrier) :
    ∃ A ∈ M.carrier, IsName (P S (ZFSet.mem_insert κ κ)).P A ∧
      ∀ H, IsGeneric (P S (ZFSet.mem_insert κ κ)) H →
        ∀ e, e ∈ val H A ↔ e ∈ W ∧ t ∈ coord H (apply v e) := by
  have hk := ZFSet.mem_insert κ κ
  let Q := P S hk
  have hQ := Q.P_mem
  have hc := check_mem Q.one_mem ht
  have hcn := isName_check Q.one_mem_P t
  let R (e q : ZFSet.{u}) := ∃ r ∈ Q.P, Q.Le q r ∧ apply v e ∈ dom r ∧
    ForcesEq Q q (apply r (apply v e)) (check Q.one t)
  have hR : Definable2 M.carrier R := by
    zfdef [definable_le Q, definable3_forcesEq Q]
  have hZ := pairSep_mem hR hW hQ
  obtain ⟨A, hA, hn, hm⟩ := exists_set_name Q hW hZ fun _ h ↦ by
    obtain ⟨e, he, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨he, hq⟩
  refine ⟨A, hA, hn, fun H hH e ↦ (hm H hH e).trans ?_⟩
  have key (he : e ∈ W) {r} (hr : r ∈ Q.P) (hd : apply v e ∈ dom r) :
      val H (apply r (apply v e)) = t ↔
        ∃ q ∈ H, ForcesEq Q q (apply r (apply v e)) (check Q.one t) := by
    have hdκ := hvk _ he
    obtain ⟨hσ, hσn⟩ := coord_name hk hdκ hr hd (ZFSet.mem_insert_of_mem κ hdκ)
    have hσn' := isName_of_subset (fun _ hp ↦ mem_mono hk (S.κ_ord.isTransitive _ hdκ) hp) hσn
    rw [← truth_eq hH hσ hc hσn' hcn, val_check hH.one_mem]
  constructor
  · rintro ⟨q, hq, h⟩
    obtain ⟨he, -, r, hr, hqr, hd, hf⟩ := pair_mem_pairSep.mp h
    exact ⟨he, r, hH.upward hq hr hqr, hd, (key he hr hd).mpr ⟨q, hq, hf⟩⟩
  · rintro ⟨he, r, hr, hd, heq⟩
    obtain ⟨p, hp, hf⟩ := (key he (hH.subset hr) hd).mp heq
    obtain ⟨q, hq, hqp, hqr⟩ := hH.directed hp hr
    exact ⟨q, hq, pair_mem_pairSep.mpr
      ⟨he, hH.subset hq, r, hH.subset hr, hqr, hd, hf.mono hqp⟩⟩

private theorem exists_indices {V : Set ZFSet.{u}} [TransitiveModel V] (hα : α ∈ aleph2In V) :
    ∃ v ∈ V, (∀ e ∈ aleph1In V, apply v e ∈ aleph2In V) ∧
      (∀ e ∈ aleph1In V, apply v e ∉ α) ∧ ∀ e ∈ aleph1In V, ∀ f ∈ aleph1In V,
        apply v e = apply v f → e = f := by
  have hκ : aleph2In V ∈ V := aleph2In_mem
  have hw : aleph1In V ∈ V := aleph1In_mem
  have hαV := trans hκ hα
  let I := ZFSet.sep (fun d ↦ d ∉ α) (aleph2In V)
  have hI : I ∈ V := sep_mem_of_definable (by zfdef) hκ
  have hu : ¬ IsCountableIn V I := by
    intro hc
    have hI' := hasInjectionIn_trans hI omega_mem hw hc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    have h := hasInjectionIn_union_aleph1 hαV hI (hasInjectionIn_of_mem_cardSuccIn hw hα) hI'
    refine not_hasInjectionIn_aleph2In_aleph1In
      (hasInjectionIn_trans hκ (union_mem hαV hI) hw (hasInjectionIn_of_subset hκ ?_) h)
    intro d hd
    exact ZFSet.mem_union.mpr (or_iff_not_imp_left.mpr fun hn ↦ ZFSet.mem_sep.mpr ⟨hd, hn⟩)
  obtain ⟨v, hv, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hI hu
  exact ⟨v, hv, fun _ he ↦ (ZFSet.mem_sep.mp (apply_mem_codomain hi.1 he)).1,
    fun _ he ↦ (ZFSet.mem_sep.mp (apply_mem_codomain hi.1 he)).2,
    fun _ he _ hf ↦ hi.apply_inj he hf⟩

variable {S : CSIterSpec M (aleph2In M.carrier)}

/-- A test with one entry changed at a time, using only coordinates from stage `α` on. -/
theorem exists_test (hp : Supplies S fun N Q ↦ Q = promisePoset N.carrier)
    (hprop : CSIterAllProper M S) (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G)
    (hα : α ∈ aleph2In M.carrier) :
    ∃ A ∈ M.carrier, IsName (P S (ZFSet.mem_insert _ _)).P A ∧ val G A ⊆ aleph1In M.carrier ∧
      ∃ K, Stable (P S (ZFSet.mem_insert _ _)) G (aleph1In M.carrier) K ∧
        ∀ e ∈ aleph1In M.carrier,
          upTo S (ZFSet.mem_insert_of_mem _ hα) (K e) = upTo S (ZFSet.mem_insert_of_mem _ hα) G ∧
          (e ∈ val (K e) A ↔ e ∉ val G A) ∧
          ∀ b ∈ aleph1In M.carrier, b ≠ e → (b ∈ val G A ↔ b ∈ val (K e) A) := by
  obtain ⟨v, hv, hδ, hαv, hi⟩ := exists_indices hα
  obtain ⟨t, ht, K, R, h⟩ := exists_family hp hG hδ
  obtain ⟨A, hA, hn, hm⟩ := exists_name S aleph1In_mem hv hδ ht
  refine ⟨A, hA, hn, fun _ ha ↦ ((hm _ hG _).mp ha).1, K, h.stable hp hprop hv hi,
    fun e he ↦ ⟨?_, ?_, fun b hb hbe ↦ ?_⟩⟩
  · have hακ := isOrdinal_aleph2In.isTransitive α hα
    refine eq_of_coord (upTo_generic _ hακ (h.filters _ he)) (upTo_generic _ hακ hG)
      fun d hd ↦ ?_
    rw [coord_upTo hακ (h.filters _ he) hd, coord_upTo hακ hG hd]
    exact (h.changes e he d (hακ hd)).2 fun h ↦ hαv _ he (h ▸ hd)
  · rw [hm _ (h.filters _ he), hm _ hG, and_iff_right he, and_iff_right he]
    exact h.flips _ he
  · rw [hm _ (h.filters _ he), hm _ hG, (h.changes e he _ (hδ b hb)).2
      (fun h ↦ hbe (hi _ hb _ he h))]

end TopologyByExample.Forcing.PromiseSeparation
