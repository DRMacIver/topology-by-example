/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Coordinate
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.RandomEscape.Evaluation
public import TopologyByExample.Forcing.RandomEscape.Requirements
public import TopologyByExample.Forcing.RandomEscape.Successor
import TopologyByExample.Forcing.RandomEscape.Gaps

/-!
# Reading the zero requirements in the generic filter

A condition below the required zero tags witnesses a bounded assertion
about the ground-model graphs of the reserved stages and the bit labels.
Genericity gives such a witness inside the filter. Upward closure then
places both the answer and the conditions certifying the zeros in the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

private def seesZero (P le κ l j I z a q m i : ZFSet.{u}) : Prop :=
  ∃ t ∈ P, ZFSet.pair q t ∈ le ∧ hit κ l j I z z t a m i

private theorem seesZero_delta (P le κ l j I z a q m i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ seesZero (ρ P) (ρ le) (ρ κ) (ρ l) (ρ j) (ρ I)
      (ρ z) (ρ a) (ρ q) (ρ m) (ρ i)) :=
  PureDelta0.bex P ((PureDelta0.pair_mem (q + 1) 0 (le + 1)).and
    (hit_delta (κ + 1) (l + 1) (j + 1) (I + 1) (z + 1) (z + 1) 0 (a + 1) (m + 1) (i + 1)))

private def success (P le κ l j I z a U N q : ZFSet.{u}) : Prop :=
  ∃ m ∈ ZFSet.omega, m ∉ N ∧ ∃ k ∈ ZFSet.omega, ∃ r ∈ P,
    ZFSet.pair (ZFSet.pair m k) r ∈ U ∧ ZFSet.pair q r ∈ le ∧
    seesZero P le κ l j I z a q m k ∧ ∀ i ∈ k, seesZero P le κ l j I z a q m i

private theorem definable_success {T : Set ZFSet.{u}} [TransitiveModel T]
    {P le κ l j I a U N : ZFSet.{u}} (hp : P ∈ T) (hl : le ∈ T) (hκ : κ ∈ T) (hl' : l ∈ T)
    (hj : j ∈ T) (hI : I ∈ T) (ha : a ∈ T) (hU : U ∈ T) (hN : N ∈ T) :
    Definable1 T (success P le κ l j I (zfNat 0) a U N) := by
  have hw : ZFSet.omega.{u} ∈ T := omega_mem
  have hz : zfNat.{u} 0 ∈ T := trans hw (zfNat_mem_omega 0)
  -- The environment after choosing m, k and r is [r,k,m,q,ω,P,le,κ,l,j,I,z,a,U,N].
  have zeros := (seesZero_delta.{u} 5 6 7 8 9 10 11 12 3 2 1).and
    (PureDelta0.ball 1 (seesZero_delta 6 7 8 9 10 11 12 13 4 3 0))
  have d := (PureDelta0.bex 1 ((PureDelta0.mem 0 12).not.and
    (PureDelta0.bex 2 (PureDelta0.bex 4 ((rnd_pureDelta0_pairPairMem 2 1 0 13).and
      ((PureDelta0.pair_mem 3 0 6).and zeros)))))).toDefinable1
        (M := T) [ZFSet.omega, P, le, κ, l, j, I, zfNat 0, a, U, N] (by
          intro x hx
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
          rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
            assumption)
  exact d.of_iff fun _ _ ↦ Iff.rfl

/-- Full-stage hits give arbitrarily late answers in the generic filter. All
the designated random reals through the answer have first bit zero. -/
theorem meets_hits {M : CTM.{u}} (b : Book M) {I j a U N : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hI : I ∈ M.carrier)
    (hf : ZFSet.IsFunc (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega (zfNat 2)))
      (aleph1In M.carrier) I)
    (hspec : BitSpec b I) (hj : j ∈ M.carrier)
    (hi : IsInjection (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
      (aleph2In M.carrier) j)
    (ha : a ∈ aleph1In M.carrier) (hU : U ∈ M.carrier)
    (h : Hits M.carrier b.order (aleph2In M.carrier) U
      (Marks b I (zfNat 0) (fun m i ↦ apply j (ZFSet.pair a (ZFSet.pair m i)))
        (aleph2In M.carrier)))
    (hg : IsGeneric (b.poset (ZFSet.mem_insert _ _)) G) (hN : N ∈ ZFSet.omega) :
    ∃ m ∈ ZFSet.omega, m ∉ N ∧ ∃ k ∈ ZFSet.omega, ∃ r ∈ G,
      ZFSet.pair (ZFSet.pair m k) r ∈ U ∧ ∀ i ∈ insert k k,
        ZFSet.pair (zfNat 0) (zfNat 0) ∈ fsRndReal I
          (genericSet (b.poset (ZFSet.mem_insert _ _)) G)
          (apply j (ZFSet.pair a (ZFSet.pair m i))) := by
  let P := b.poset (ZFSet.mem_insert _ _)
  have hz := zfNat_mem_omega.{u} 0
  have hz' : zfNat.{u} 0 ∈ zfNat 2 := mem_zfNat_two.mpr (.inl rfl)
  have hd := definable_success P.P_mem P.le_mem aleph2In_mem aleph1In_mem hj hI
    (trans aleph1In_mem ha) hU (trans omega_mem hN)
  obtain ⟨q, hq, hs, _⟩ := hg.meets_definable_denseBelow hg.one_mem hd (by
    intro p hp _
    obtain ⟨m, hm, hl, k, hk, r, hr, hur, q, hq, hqp, hqr, hzeros⟩ := h p hp N hN
    have zero (i) (hki : i ∈ insert k k) :
        seesZero P.P P.le (aleph2In M.carrier) (aleph1In M.carrier) j I (zfNat 0) a q m i := by
      have hiw : i ∈ ZFSet.omega := by
        rcases ZFSet.mem_insert_iff.mp hki with rfl | hki
        · exact hk
        exact isOrdinal_omega.isTransitive _ hk hki
      have hx := ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hm, hiw⟩⟩
      have hβ := apply_mem_codomain hi.1 hx
      have hξ := ZFSet.pair_mem_prod.mpr ⟨hβ, ZFSet.pair_mem_prod.mpr ⟨hz, hz'⟩⟩
      exact ⟨_, tag_mem hspec (ZFSet.mem_insert _ _) hβ hz', hzeros i hki hβ,
        _, hβ, pair_apply_mem_of_isFunc hi.1 hx, _, apply_mem_codomain hf hξ,
        pair_apply_mem_of_isFunc hf hξ,
        ZFSet.mem_singleton.mpr rfl⟩
    exact ⟨q, hq, hqp, m, hm, fun h ↦ ZFSet.mem_irrefl m (hl h), k, hk, r, hr, hur, hqr,
      zero k (ZFSet.mem_insert _ _), fun i h ↦ zero i (ZFSet.mem_insert_of_mem _ h)⟩)
  obtain ⟨m, hm, hl, k, hk, r, hr, hur, hqr, hkz, hzero⟩ := hs
  refine ⟨m, hm, hl, k, hk, r, hg.upward hq hr hqr, hur, fun i hi' ↦ ?_⟩
  have hzi := (ZFSet.mem_insert_iff.mp hi').elim (fun h ↦ h.symm ▸ hkz) (hzero i)
  obtain ⟨t, ht, hqt, β, _, hβ, ξ, _, hξ, hbit⟩ := hzi
  rw [apply_eq_of_mem (isFunction_of_isFunc hi.1) hβ]
  refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hz'⟩, _, hz, _, hz', rfl,
    t, (mem_genericSet hg.subset).mpr (hg.upward hq ht hqt), ?_⟩
  rwa [apply_eq_of_mem (isFunction_of_isFunc hf) hξ]

end TopologyByExample.Forcing.RandomEscape
