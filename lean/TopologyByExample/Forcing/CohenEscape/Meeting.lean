/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.PureBridges
public import TopologyByExample.Forcing.Definability.PurePairs
public import TopologyByExample.Forcing.Model.Naturals

/-!
# A definable set of successful Cohen conditions

A success consists of witnesses for one positive test and for all the
bits it requests, together with a gap in the designated column beating
the test value. All quantifiers in the check can be bounded by ground sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenEscape

open TransitiveModel

/-- A condition contains a witness to membership in a nice name. -/
def Seen (F d q : ZFSet.{u}) : Prop :=
  ∃ A ∈ ran F, ZFSet.pair d A ∈ F ∧ ∃ p ∈ A, p ⊆ q

/-- An assigned bit at the specified column and position. -/
def Written (w π ξ n r v q : ZFSet.{u}) : Prop :=
  ∃ j ∈ w, ZFSet.pair (ZFSet.pair n r) j ∈ π ∧ ZFSet.pair (ZFSet.pair ξ j) v ∈ q

/-- A successful finite test above the given threshold. The parameters
`w,z,o` stand for the natural numbers, zero and one. -/
def Success (w z o U F H a N π ξ q : ZFSet.{u}) : Prop :=
  ∃ n ∈ w, n ∉ N ∧ ∃ k ∈ w, ∃ s ∈ U, s ⊆ a ∧
    Seen F (ZFSet.pair a (ZFSet.pair n (ZFSet.pair k s))) q ∧
    (∀ i ∈ s, Seen H i q) ∧ ∃ l ∈ w, k ∈ l ∧
      Written w π ξ n l o q ∧ ∀ r ∈ l, Written w π ξ n r z q

theorem record_pair_mem (a n k s A F : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ZFSet.pair (ρ a) (ZFSet.pair (ρ n) (ZFSet.pair (ρ k) (ρ s)))) (ρ A) ∈ ρ F) := by
  refine (PureDelta0.bex_pair_mem F ((PureDelta0.eq 0 (A + 2)).and
    (PureDelta0.bex_pair 1 ((PureDelta0.eq 1 (a + 4)).and
      (PureDelta0.bex_pair 0 ((PureDelta0.eq 1 (n + 6)).and
        (PureDelta0.isPair (k + 6) (s + 6) 0))))))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨u, _, hu, rfl, x, v, rfl, rfl, y, t, rfl, rfl, rfl⟩
    exact hu
  exact fun h ↦ ⟨_, _, h, rfl, _, _, rfl, rfl, _, _, rfl, rfl, rfl⟩

private theorem written_delta (w π ξ n r v q : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Written (ρ w) (ρ π) (ρ ξ) (ρ n) (ρ r) (ρ v) (ρ q)) :=
  PureDelta0.bex w ((rnd_pureDelta0_pairPairMem (n + 1) (r + 1) 0 (π + 1)).and
    (rnd_pureDelta0_pairPairMem (ξ + 1) 0 (v + 1) (q + 1)))

/-- Genericity may be applied to the success predicate with ground parameters. -/
theorem success_definable {M : Set ZFSet.{u}} [TransitiveModel M]
    {U F H a N π ξ : ZFSet.{u}} (hu : U ∈ M) (hf : F ∈ M) (hh : H ∈ M)
    (ha : a ∈ M) (hn : N ∈ M) (hp : π ∈ M) (hx : ξ ∈ M) :
    Definable1 M (Success ZFSet.omega (zfNat 0) (zfNat 1) U F H a N π ξ) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hz : zfNat.{u} 0 ∈ M := trans hw (zfNat_mem_omega 0)
  have ho : zfNat.{u} 1 ∈ M := trans hw (zfNat_mem_omega 1)
  -- After choosing n, k and s the environment is [s,k,n,q,w,z,o,U,F,H,a,N,π,ξ].
  have record := PureDelta0.bex_ran 8 ((record_pair_mem.{u} 11 3 2 1 0 9).and
    (PureDelta0.bex 0 (PureDelta0.subset 0 5)))
  have bits := PureDelta0.ball 0 (PureDelta0.bex_ran 10
    ((PureDelta0.pair_mem.{u} 1 0 11).and (PureDelta0.bex 0 (PureDelta0.subset 0 6))))
  have gap := PureDelta0.bex 4 ((PureDelta0.mem.{u} 2 0).and
    ((written_delta 5 13 14 3 0 7 4).and (PureDelta0.ball 0 (written_delta 6 14 15 4 0 7 5))))
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      Success (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 0)) :=
    PureDelta0.bex 1 ((PureDelta0.mem 0 9).not.and (PureDelta0.bex 2
      (PureDelta0.bex 6 ((PureDelta0.subset 0 10).and (record.and (bits.and gap))))))
  have hd := h.toDefinable1 (M := M)
    [ZFSet.omega, zfNat 0, zfNat 1, U, F, H, a, N, π, ξ] (fun t ht ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
      rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
  exact hd.of_iff fun _ _ ↦ by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]

end TopologyByExample.Forcing.CohenEscape
