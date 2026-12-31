/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.Forcing.Preservation.Hitting
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Filling families as sequences of sets to hit

Regard each graph as a subset of `ω × ω`. For every `k`, a set which meets each column
`{n} × n` for `n > k` must meet all but a bounded initial segment of the graphs. Otherwise
the missed graphs witness failure of filling, and conversely one can take all the missing
values as such a set. The same argument with conditions gives the dense version used at an
iteration step.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Filling

open TransitiveModel

local notation "X" => ZFSet.prod ZFSet.omega ZFSet.omega

/-- The demands are columns with index above `k`. The tests are the graphs,
restricted to values below the column index. -/
structure Tests (f O k E T : ZFSet.{u}) : Prop where
  columns : ∀ P : ZFSet.{u} → Prop, (∀ e ∈ E, ∃ i ∈ e, P i) ↔
    ∀ n ∈ ZFSet.omega, k ∈ n → ∃ v ∈ n, P (ZFSet.pair n v)
  graphs : ∀ P : ZFSet.{u} → Prop, ∀ ξ ∈ O, (∀ a, ZFSet.pair ξ a ∈ T → ∃ i ∈ a, P i) ↔
    ∃ n ∈ ZFSet.omega, ∃ v ∈ n, Val f ξ n v ∧ P (ZFSet.pair n v)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {f O k E T W R : ZFSet.{u}}

/-- Both tables can be chosen once in the ground model. -/
theorem exists_tests (hf : f ∈ N) (hO : O ∈ N) (k : ZFSet.{u}) (hk : k ∈ ZFSet.omega) :
    ∃ E ∈ N, ∃ T ∈ N, Tests f O k E T := by
  have hw : ZFSet.omega ∈ N := omega_mem
  have hx := prod_mem hw hw
  have hp := powersetIn_mem hx
  have hkN := trans hw hk
  refine ⟨ZFSet.sep (fun e ↦ ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∀ i ∈ X,
      i ∈ e ↔ ∃ v ∈ n, i = ZFSet.pair n v) (powersetIn N X),
    sep_mem_of_definable (by zfdef) hp,
    ZFSet.pairSep (fun ξ a ↦ ∀ i ∈ X, i ∈ a ↔ ∃ n ∈ ZFSet.omega, ∃ v ∈ n,
      i = ZFSet.pair n v ∧ Val f ξ n v) O (powersetIn N X),
    pairSep_mem (by unfold Val; zfdef) hO hp, fun P ↦ ⟨fun h n hn hkn ↦ ?_, fun h e he ↦ ?_⟩,
    fun P ξ hξ ↦ ⟨fun h ↦ ?_, fun h a ha ↦ ?_⟩⟩
  · have hnN := trans hw hn
    obtain ⟨i, hi, hP⟩ := h (ZFSet.sep (fun i ↦ ∃ v ∈ n, i = ZFSet.pair n v) X)
      (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hx).mpr
        ⟨sep_mem_of_definable (by zfdef) hx, ZFSet.sep_subset⟩, n, hn, hkn,
          fun i hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)⟩)
    obtain ⟨-, v, hv, rfl⟩ := ZFSet.mem_sep.mp hi
    exact ⟨v, hv, hP⟩
  · obtain ⟨-, n, hn, hkn, he⟩ := ZFSet.mem_sep.mp he
    obtain ⟨v, hv, hP⟩ := h n hn hkn
    exact ⟨_, (he _ (ZFSet.pair_mem_prod.mpr
      ⟨hn, isOrdinal_omega.isTransitive _ hn hv⟩)).mpr ⟨v, hv, rfl⟩, hP⟩
  · have hξN := trans hO hξ
    obtain ⟨i, hi, hP⟩ := h (ZFSet.sep (fun i ↦ ∃ n ∈ ZFSet.omega, ∃ v ∈ n,
      i = ZFSet.pair n v ∧ Val f ξ n v) X) (pair_mem_pairSep.mpr ⟨hξ,
        (mem_powersetIn hx).mpr ⟨sep_mem_of_definable (by unfold Val; zfdef) hx,
          ZFSet.sep_subset⟩, fun i hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)⟩)
    obtain ⟨-, n, hn, v, hv, rfl, hf⟩ := ZFSet.mem_sep.mp hi
    exact ⟨n, hn, v, hv, hf, hP⟩
  · obtain ⟨n, hn, v, hv, hf, hP⟩ := h
    exact ⟨_, ((pair_mem_pairSep.mp ha).2.2 _ (ZFSet.pair_mem_prod.mpr
      ⟨hn, isOrdinal_omega.isTransitive _ hn hv⟩)).mpr ⟨n, hn, v, hv, rfl, hf⟩, hP⟩

variable {𝓔 𝓣 : {k : ZFSet.{u} // k ∈ ZFSet.omega} → ZFSet.{u}}

/-- A counterexample to hitting is equivalent to a set of indices missing some value
at every sufficiently large column. -/
theorem fills_iff (hf : f ∈ N) (hO : O ∈ N) (ht : ∀ k, Tests f O k.val (𝓔 k) (𝓣 k)) :
    Fills N O f ↔ ∀ k, EventuallyHits N X (𝓔 k) (𝓣 k) O := by
  have hw : ZFSet.omega ∈ N := omega_mem
  constructor
  · intro h k D hD _ hd
    let S := ZFSet.sep (fun ξ ↦ ∀ n ∈ ZFSet.omega, ∀ v ∈ n,
      Val f ξ n v → ZFSet.pair n v ∉ D) O
    have hS : S ∈ N := sep_mem_of_definable (by unfold Val; zfdef) hO
    by_contra! hbad
    have hu : ∀ γ ∈ O, ∃ ξ ∈ S, γ ∈ ξ := by
      intro γ hγ
      obtain ⟨ξ, hξ, hγξ, a, ha, hmiss⟩ := hbad γ hγ
      refine ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, fun n hn v hv hval hi ↦ ?_⟩, hγξ⟩
      obtain ⟨i, hi, hD⟩ := ((ht k).graphs (· ∈ D) _ hξ).mpr
        ⟨n, hn, v, hv, hval, hi⟩ a ha
      exact hmiss i hi hD
    obtain ⟨n, hn, hl, hh⟩ := h S hS ZFSet.sep_subset hu k.val k.property
    obtain ⟨v, hv, hD⟩ := ((ht k).columns _).mp hd n hn hl
    obtain ⟨ξ, hξ, hval⟩ := hh v hv
    exact (ZFSet.mem_sep.mp hξ).2 n hn v hv hval hD
  · intro h S hS hs hu k hk
    let D := ZFSet.pairSep (fun n v ↦ ∀ ξ ∈ S, ¬ Val f ξ n v) ZFSet.omega ZFSet.omega
    have hD : D ∈ N := pairSep_mem (by unfold Val; zfdef) hw hw
    by_contra! hbad
    have hd : ∀ e ∈ 𝓔 ⟨k, hk⟩, ∃ i ∈ e, i ∈ D := by
      refine ((ht _).columns _).mpr fun n hn hl ↦ ?_
      obtain ⟨v, hv, hm⟩ := hbad n hn hl
      exact ⟨v, hv, pair_mem_pairSep.mpr ⟨hn, isOrdinal_omega.isTransitive _ hn hv, hm⟩⟩
    obtain ⟨γ, hγ, he⟩ := h ⟨k, hk⟩ D hD pairSep_subset hd
    obtain ⟨ξ, hξ, hγξ⟩ := hu γ hγ
    obtain ⟨n, -, v, -, hval, hi⟩ := ((ht _).graphs _ _ (hs hξ)).mp (he _ (hs hξ) hγξ)
    exact (pair_mem_pairSep.mp hi).2.2 ξ hξ hval

/-- If one order fills, any decreasing table dense in each demanded column
must hit the graphs densely from some index on. -/
theorem Tests.hitsBelow (ht : Tests f O k E T) (hf : f ∈ N) (hO : O ∈ N)
    (hk : k ∈ ZFSet.omega) (hW : W ∈ N) (hR : R ∈ N) (hs : R ⊆ ZFSet.prod W W)
    (htr : ∀ x ∈ W, ∀ y ∈ W, ∀ z ∈ W, ZFSet.pair x y ∈ R → ZFSet.pair y z ∈ R →
      ZFSet.pair x z ∈ R) (h : FillsRel N O f W R) :
    HitsBelow N W R X E T O := by
  intro Y hY _ _ hd
  have hw : ZFSet.omega ∈ N := omega_mem
  let A := ZFSet.pairSep (fun ξ p ↦ ∀ q ∈ W, ZFSet.pair q p ∈ R → ∀ n ∈ ZFSet.omega,
    ∀ v ∈ n, Val f ξ n v → ZFSet.pair q (ZFSet.pair n v) ∉ Y) O W
  have hA : A ∈ N := pairSep_mem (by unfold Val; zfdef) hO hW
  by_contra! hbad
  have hu : ∀ γ ∈ O, ∃ ξ ∈ O, ∃ p ∈ W, γ ∈ ξ ∧ ZFSet.pair ξ p ∈ A := by
    intro γ hγ
    obtain ⟨ξ, hξ, hγξ, a, ha, p, hp, hmiss⟩ := hbad γ hγ
    refine ⟨ξ, hξ, p, hp, hγξ, pair_mem_pairSep.mpr ⟨hξ, hp, fun q _ hqp n hn v hv hval hi ↦ ?_⟩⟩
    obtain ⟨i, hi, hY⟩ := (ht.graphs (fun i ↦ ZFSet.pair q i ∈ Y) _ hξ).mpr
      ⟨n, hn, v, hv, hval, hi⟩ a ha
    exact hmiss q hqp i hi hY
  obtain ⟨n, hn, hl, r, hr, hh⟩ := h A hA pairSep_subset hu k hk
  obtain ⟨v, hv, q, hqr, hY⟩ := (ht.columns
    (fun i ↦ ∃ q, ZFSet.pair q r ∈ R ∧ ZFSet.pair q i ∈ Y)).mp (fun e he ↦ by
      obtain ⟨q, hqr, i, hi, hy⟩ := hd r hr e he
      exact ⟨i, hi, q, hqr, hy⟩) n hn hl
  obtain ⟨ξ, -, p, hp, ha, hval, hrp⟩ := hh v hv
  have hq := (ZFSet.pair_mem_prod.mp (hs hqr)).1
  exact (pair_mem_pairSep.mp ha).2.2 q hq (htr q hq r hr p hp hqr hrp) n hn v hv hval hY

end TopologyByExample.Forcing.Filling
