/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Ordinary
public import TopologyByExample.Forcing.Capture.Frame.Base.Witness
import TopologyByExample.Forcing.CohenSymmetry.Rows

/-!
# Measurability of block hits

A successful guess for a recoded vertex is still successful in a whole
cylinder about that vertex. The cylinders witnessing success at all choices
of length bound and letter form a single countable test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X C e f k l s : ZFSet.{u}}

/-- Finite sequences of integers are configurations. -/
theorem Domain.words (h : Domain S) : finSeqs ZFSet.omega ⊆ S := by
  intro s hs
  have hf := finSeqs_isFunc_dom hs
  have hd := finSeqs_dom_mem_omega hs
  have hu := finSeqs_isFunction hs
  refine h.finite ?_ ?_
  · refine ((nat_finite hd).image (fun i ↦ ZFSet.pair i (apply s i))).subset ?_
    intro p hp
    obtain ⟨i, hi, j, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ⟨i, hi, congrArg (ZFSet.pair i) (apply_eq_of_mem hu hp)⟩
  · intro p hp
    obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact h.pair (h.nat (isOrdinal_omega.isTransitive _ hd hi)) (h.nat hj)

/-- Membership of a recoded vertex in the hit set. -/
def Hit (C e f x k l : ZFSet.{u}) : Prop := l ∈ request e f (apply C x) k

/-- A successful guess is witnessed by a finite prefix. -/
theorem hit_nearby (hc : Recoding V X C) (hx : x ∈ X) (h : Hit C e f x k l) :
    ∃ s ∈ finSeqs ZFSet.omega, s ⊆ x ∧ ∀ y ∈ X, s ⊆ y → Hit C e f y k l := by
  obtain ⟨hl, w, hw, he, hk, j, hj, i, hi, heq, t, ht, hit, a, ha, hxa, hja⟩ := mem_request.mp h
  obtain ⟨s, hs, hsx, hloc⟩ := hc.agrees x hx t ht
  have hf {y} (hy : y ∈ X) := (mem_omegaFunsIn.mp (apply_mem_codomain hc.func hy)).2
  refine ⟨s, hs, hsx, fun y hy hsy ↦ mem_request.mpr ⟨hl, w, hw, he, hk, j, hj, i, hi,
    heq, t, ht, hit, a, ha, ?_, hja⟩⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc (hf hx)) hxa, hloc y hy hsy]
  exact pair_apply_mem (isFunction_of_isFunc (hf hy)) ((dom_eq_of_isFunc (hf hy)).symm ▸ ht)

/-- The cylinder specified by `s` consists entirely of vertices hit by this letter. -/
private def inside (X C e f k l s : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, s ⊆ x → ∀ y ∈ ran C, row C x y → l ∈ request e f y k

private theorem inside_iff (hc : Recoding V X C) :
    inside X C e f k l s ↔ ∀ x ∈ X, s ⊆ x → Hit C e f x k l := by
  constructor
  · intro h x hx hs
    have hp := pair_apply_mem (isFunction_of_isFunc hc.func) ((dom_eq_of_isFunc hc.func).symm ▸ hx)
    exact h x hx hs _ (mem_ran.mpr ⟨x, hp⟩) hp
  · intro h x hx hs y _ he
    rw [← apply_eq_of_mem (isFunction_of_isFunc hc.func) he]
    exact h x hx hs

private theorem inside_def (hx : X ∈ V) (hc : C ∈ V) (he : e ∈ V) (hf : f ∈ V) :
    Definable3 V (inside X C e f) := by
  have hr := ran_mem hc
  have hw : finSeqs ZFSet.omega ∈ V := finSeqs_mem_of_mem omega_mem
  have hω := omega_mem (M := V)
  have hd : Definable3 V (fun k l s ↦ ∀ x ∈ X, s ⊆ x → ∀ y ∈ ran C, row C x y →
      l ∈ ZFSet.omega ∧ ∃ w ∈ finSeqs ZFSet.omega, ZFSet.pair w l ∈ e ∧ k ⊆ dom w ∧
        Hits f y w) := by
    unfold row
    zfdef [definable_hits hf]
  exact hd.of_iff fun _ _ ↦ by simp only [inside, mem_request]

/-- All the relevant cylinders belong to one test. -/
private theorem cylinders (F : Frame V S X B) (hs : Stored V S B) (hc : Recoding V X C)
    (he : e ∈ V) (hf : f ∈ V) :
    ∃ D ∈ B, ∀ k l s, ZFSet.pair k (ZFSet.pair l s) ∈ D ↔
      k ∈ ZFSet.omega ∧ l ∈ ZFSet.omega ∧ s ∈ finSeqs ZFSet.omega ∧ inside X C e f k l s := by
  have hw : finSeqs ZFSet.omega ∈ V := finSeqs_mem_of_mem omega_mem
  have hω := omega_mem (M := V)
  have hd := inside_def (trans hs.tests F.vertices) hc.mem he hf
  let H := ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega (finSeqs ZFSet.omega.{u}))
  let D := ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, ∃ s ∈ finSeqs ZFSet.omega,
    z = ZFSet.pair k (ZFSet.pair l s) ∧ inside X C e f k l s) H
  have hH : H ∈ V := prod_mem hω (prod_mem hω hw)
  have hD : D ∈ V := sep_mem_of_definable (by zfdef [hd]) hH
  have hcnt := CohenSymmetry.countable_prod hω (prod_mem hω hw) isCountableIn_omega
    (CohenSymmetry.countable_prod hω hw isCountableIn_omega isCountableIn_finSeqs_omega)
  refine ⟨D, hs.countable F.alg hD (isCountableIn_of_subset hD hH ZFSet.sep_subset hcnt) ?_, ?_⟩
  · intro z hz
    obtain ⟨_, k, hk, l, hl, s, hs, rfl, _⟩ := ZFSet.mem_sep.mp hz
    exact F.alg.pair (F.alg.nat hk) (F.alg.pair (F.alg.nat hl) (F.alg.words hs))
  intro k l s
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, a, ha, b, hb, t, ht, he, hh⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨ha, hb, ht, hh⟩
  · rintro ⟨hk, hl, hw, hh⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hk, ZFSet.pair_mem_prod.mpr ⟨hl, hw⟩⟩,
      k, hk, l, hl, s, hw, rfl, hh⟩

/-- Block hits at vertices can be queried measurably. -/
theorem hit_test (F : Frame V S X B) (hs : Stored V S B) (hc : Recoding V X C)
    (he : e ∈ V) (hf : f ∈ V) :
    Ternary S B fun x k l ↦ x ∈ X → k ∈ ZFSet.omega → Hit C e f x k l := by
  obtain ⟨D, hd, hh⟩ := cylinders F hs hc he hf
  have h := F.alg
  have hX := F.vertices
  have hω := F.naturals
  have ht : Ternary S B (fun x k l ↦ x ∈ X → k ∈ ZFSet.omega →
      ∃ s ∈ S, ZFSet.pair k (ZFSet.pair l s) ∈ D ∧ ∀ u ∈ s, u ∈ x) := by trace_def h
  refine Read.of_iff h.toDomain ht fun ρ _ ↦ imp_congr_right fun hx ↦ imp_congr_right fun hk ↦ ?_
  constructor
  · rintro ⟨s, _, hd, he⟩
    exact (inside_iff hc).mp ((hh _ _ _).mp hd).2.2.2 _ hx he
  · intro h'
    obtain ⟨s, hs, hsx, he⟩ := hit_nearby hc hx h'
    exact ⟨s, h.words hs, (hh _ _ _).mpr ⟨hk, (mem_request.mp h').1, hs,
      (inside_iff hc).mpr he⟩, hsx⟩

end Trace

end TopologyByExample.Forcing.Capture
