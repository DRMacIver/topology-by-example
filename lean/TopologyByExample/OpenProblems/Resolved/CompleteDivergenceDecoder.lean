/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceStable
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Ground coding of the tests at each countable height

For the list construction following A. Dow's *Compact C-closed spaces need not be
sequential*, we choose a single decoder of natural numbers for all countable
heights. A singleton test uses a tag which cannot be a countable level.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Vote

open TopologyByExample.Forcing TransitiveModel

/-- Singleton tests are tagged with the height bound. -/
def singles (O : ZFSet.{u}) := ZFSet.prod {O} ZFSet.omega

/-- Level and singleton tests with binary outputs. -/
def actions (O j : ZFSet.{u}) := ZFSet.prod (j ∪ singles O) (zfNat 2)

/-- At every height the decoder lists exactly the actions at that height. -/
def Decoder (O A : ZFSet.{u}) :=
  ∀ j ∈ O, ∃ f, IsSurjection ZFSet.omega (actions O j) f ∧
    ∀ n z, ZFSet.pair (ZFSet.pair j n) z ∈ A ↔ ZFSet.pair n z ∈ f

variable {V : Set ZFSet.{u}} [TransitiveModel V] {O j f : ZFSet.{u}}

/-- A natural number tag cannot be confused with a level. -/
theorem single_not_level (ho : ZFSet.IsOrdinal O) (hj : j ∈ O) {k : ZFSet.{u}} :
    ZFSet.pair O k ∉ j := by
  intro h
  have hx : ({O} : ZFSet.{u}) ∈ ZFSet.pair O k := ZFSet.mem_pair.mpr (.inl rfl)
  exact ZFSet.mem_irrefl O (ho.isTransitive _ (ho.isTransitive _ (ho.isTransitive _ hj h) hx)
    (ZFSet.mem_singleton.mpr rfl))

private theorem incl (hs : j ⊆ O) : actions O j ⊆ actions O O := by
  intro z hz
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp
    (fun h ↦ hs h) id), hy⟩

private theorem onto (hj : j ∈ aleph1In V) :
    HasSurjectionIn V ZFSet.omega (actions (aleph1In V) j) := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hm := trans ho hj
  have hk := prod_mem (singleton_mem ho) omega_mem
  have hc := isCountableIn_prod (singleton_mem ho) omega_mem
    (isCountableIn_singleton ho) isCountableIn_omega
  have ht := trans (omega_mem (M := V)) (zfNat_mem_omega 2)
  have hi := isCountableIn_prod (union_mem hm hk) ht (isCountableIn_union hm hk
    (isCountableIn_of_mem_aleph1In hj) hc)
    (isCountableIn_of_mem_aleph1In (omega_subset_aleph1In (zfNat_mem_omega 2)))
  have hx : ZFSet.pair (ZFSet.pair (aleph1In V) ∅) (zfNat 0) ∈ actions (aleph1In V) j :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (.inr
      (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.omega_zero⟩)),
        zfNat_mem_iff.mpr (by decide)⟩
  exact hasSurjectionIn_of_hasInjectionIn (prod_mem (union_mem hm hk) ht) omega_mem hx hi

private def Valid (O j f : ZFSet.{u}) :=
  ZFSet.IsFunc ZFSet.omega (actions O O) f ∧
    ∀ l ∈ O ∪ singles O, ∀ u ∈ zfNat 2,
      (∃ n ∈ ZFSet.omega, ZFSet.pair n (ZFSet.pair l u) ∈ f) ↔ (l ∈ j ∨ l ∈ singles O)

private theorem valid_iff (hs : j ⊆ O) :
    Valid O j f ↔ IsSurjection ZFSet.omega (actions O j) f := by
  constructor
  · rintro ⟨hf, he⟩
    refine ⟨⟨?_, hf.2⟩, ?_⟩
    · intro x hx
      obtain ⟨n, hn, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hx)
      obtain ⟨l, hl, u, hu, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_union.mpr ((he l hl u hu).mp ⟨n, hn, hx⟩), hu⟩⟩
    · intro z hz
      have h := incl hs hz
      obtain ⟨l, hl, u, hu, rfl⟩ := ZFSet.mem_prod.mp hz
      exact (he l (ZFSet.pair_mem_prod.mp h).1 u hu).mpr (ZFSet.mem_union.mp hl)
  · rintro ⟨hf, he⟩
    refine ⟨⟨?_, hf.2⟩, fun l _ u hu ↦ ⟨?_, ?_⟩⟩
    · intro x hx
      obtain ⟨n, hn, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hx)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, incl hs hz⟩
    · rintro ⟨n, -, hx⟩
      exact ZFSet.mem_union.mp (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hf.1 hx)).2).1
    · exact fun hl ↦ he _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr hl, hu⟩)

/-- Choose all the level enumerations simultaneously and flatten their graphs. -/
theorem exists_decoder (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ A ∈ V, Decoder (aleph1In V) A := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hw : ZFSet.omega ∈ V := omega_mem
  have hk : singles (aleph1In V) ∈ V := prod_mem (singleton_mem ho) hw
  have ht := trans hw (zfNat_mem_omega 2)
  have hu := union_mem ho hk
  have ha : actions (aleph1In V) (aleph1In V) ∈ V := prod_mem hu ht
  have hf := prod_mem hw ha
  have hv : Definable2 V (Valid (aleph1In V)) := by unfold Valid; zfdef
  obtain ⟨F, hm, hF, hh⟩ := exists_selector_of_definable ho (powersetIn_mem hf) hv (by
    intro j hj
    obtain ⟨f, hfm, he⟩ := onto hj
    have hx := (valid_iff (isOrdinal_aleph1In.isTransitive _ hj)).mpr he
    exact ⟨f, (mem_powersetIn hf).mpr ⟨hfm, hx.1.1⟩, hx⟩)
  let Q (x z : ZFSet.{u}) := ∃ j ∈ aleph1In V, ∃ n ∈ ZFSet.omega,
    x = ZFSet.pair j n ∧ ∃ f ∈ powersetIn V (ZFSet.prod ZFSet.omega
      (actions (aleph1In V) (aleph1In V))), ZFSet.pair j f ∈ F ∧ ZFSet.pair n z ∈ f
  have hp := powersetIn_mem hf
  have hq : Definable2 V Q := by unfold Q; zfdef
  refine ⟨_, pairSep_mem hq (prod_mem ho hw) ha, fun j hj ↦ ?_⟩
  have h := (hh j hj).1
  refine ⟨_, (valid_iff (isOrdinal_aleph1In.isTransitive _ hj)).mp (hh j hj), fun n z ↦ ?_⟩
  constructor
  · intro hx
    obtain ⟨_, -, _, -, he, _, -, _, -, he', f, -, hjf, hnz⟩ := ZFSet.mem_pairSep.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    rw [apply_eq_of_mem (isFunction_of_isFunc hF) hjf]
    exact hnz
  · intro hx
    have hs := ZFSet.pair_mem_prod.mp (h.1 hx)
    exact ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hj, hs.1⟩, _, hs.2, rfl,
      j, hj, n, hs.1, rfl, _, apply_mem_codomain hF hj,
      pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hj), hx⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Vote
