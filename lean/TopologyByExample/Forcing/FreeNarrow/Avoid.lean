/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Copy
import TopologyByExample.Forcing.FreeHechler.OpenCover
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Definability.Operations

/-!
# Avoiding a narrow set from another model

A sequence of finite lists determines a set of width at most `k`. Put a digit in the set
if it is among the first `k` entries of the list at each of its levels. A finite stem
avoids this set for an open set of sequences, since one level per fresh digit witnesses
avoidance. This lets us meet dense sets while avoiding an external narrow set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Narrow

open TransitiveModel Hechler

variable {V : Set ZFSet.{u}} [TransitiveModel V] {L Q s Y : ZFSet.{u}}

local notation "ω" => ZFSet.omega

/-- If members of `Q` extend `s` avoiding any narrow set in the model, they can also avoid
any narrow set not in the model. -/
theorem avoid_external (hL : L ∈ V) (hs : s ∈ natSeqs.{u}) (hQ : Q ∈ V) (hsub : Q ⊆ natSeqs.{u})
    (hall : ∀ Z ∈ V, IsNarrow ω natSeqs L Z → ∃ t ∈ Q, NLe ω t Z s Z)
    (hY : IsNarrow ω natSeqs L Y) : ∃ t ∈ Q, NLe ω t Y s Y := by
  have hω := omega_mem (M := V)
  have hF := natSeqs_mem (V := V)
  have hS := trans hF hs
  obtain ⟨hy, k, hk, h⟩ := hY
  choose! g hg hgy using h
  have hK := trans hω hk
  let P (B : ZFSet.{u}) := ∃ t ∈ Q, s ⊆ t ∧ ∀ i ∈ ω, ∀ j ∈ ω,
    ZFSet.pair i j ∈ t → ZFSet.pair i j ∉ s →
    ∃ n ∈ ω, ∃ a ∈ natSeqs.{u}, ZFSet.pair n a ∈ B ∧ ZFSet.pair j n ∈ L ∧
      ¬ ∃ l ∈ k, ZFSet.pair l j ∈ a
  have cover (f) (hf : f ∈ V) (hff : ZFSet.IsFunc ω natSeqs f) :
      ∃ B ∈ finSubsetsIn V f, P B := by
    let Z := ZFSet.sep (fun j ↦ ∀ n ∈ ω, ZFSet.pair j n ∈ L →
      ∃ l ∈ k, ZFSet.pair l j ∈ apply f n) ω
    have hz : Z ∈ V := sep_mem_of_definable (by zfdef) hω
    have hn : IsNarrow ω natSeqs L Z := ⟨ZFSet.sep_subset, k, hk, fun n hn ↦
      ⟨_, apply_mem_codomain hff hn, fun _ hj ↦ (ZFSet.mem_sep.mp hj).2 n hn⟩⟩
    obtain ⟨t, ht, hst, -, ha⟩ := hall Z hz hn
    have hft := hsub ht
    let I := {i | i ∈ dom t ∧ ZFSet.pair i (apply t i) ∉ s}
    have fin : I.Finite := (finite_of_mem_omega (finSeqs_dom_mem_omega hft)).subset fun _ hi ↦ hi.1
    have step (i) (hi : i ∈ I) :
        ∃ n ∈ ω, ZFSet.pair (apply t i) n ∈ L ∧
          ¬ ∃ l ∈ k, ZFSet.pair l (apply t i) ∈ apply f n := by
      by_contra! hf'
      have hi' := isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega hft) hi.1
      exact hi.2 (ha _ (ZFSet.mem_sep.mpr ⟨finSeqs_apply_mem_omega hft hi.1, hf'⟩) _ hi'
        (pair_apply_mem_of_isFunc (finSeqs_isFunc_dom hft) hi.1))
    choose! n hn hx using step
    obtain ⟨B, hb, hb'⟩ := exists_mem_finSubsetsIn hf
      (fin.image fun i ↦ ZFSet.pair (n i) (apply f (n i))) fun _ ⟨i, hi, eq⟩ ↦
        eq ▸ pair_apply_mem_of_isFunc hff (hn i hi)
    refine ⟨B, hb, t, ht, hst, fun i _ j _ hj hj' ↦ ?_⟩
    have eq := apply_eq_of_mem (finSeqs_isFunction hft) hj
    have hi : i ∈ I := ⟨mem_dom.mpr ⟨j, hj⟩, by rwa [eq]⟩
    exact ⟨_, hn i hi, _, apply_mem_codomain hff (hn i hi), (hb' _).mpr ⟨i, hi, rfl⟩,
      eq ▸ hx i hi⟩
  obtain ⟨B, -, ⟨t, ht, hst, ha⟩, hb⟩ := external_open_cover hω hF isCountableIn_omega
    isCountableIn_finSeqs_omega (fun e ↦ ZFSet.notMem_empty _ (e ▸ ZFSet.omega_zero))
    (P := P) (by unfold P; zfdef) cover hg
  refine ⟨t, ht, hst, subset_rfl, fun j hj i hi hij ↦ ?_⟩
  by_contra hno
  obtain ⟨n, hn, a, -, hna, hjn, hne⟩ := ha i hi j (hy hj) hij hno
  exact hne (hb n a hna ▸ hgy n hn j hj hjn)

end TopologyByExample.Forcing.Narrow
