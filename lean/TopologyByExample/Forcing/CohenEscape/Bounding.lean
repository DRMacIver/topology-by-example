/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenEscape.Records
public import TopologyByExample.Forcing.CohenEscape.Statement
public import TopologyByExample.Forcing.Combinatorics.ClubIntersections
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Finite observations give an unbounded family in the model

Read each function on the natural numbers from the code of its graph.
A single positive bit certifies each value. At a closure point above ω
every value is visible, so some member of the escaping family beats the
function infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenEscape

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem closed_stage {b : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc (aleph1In M) (aleph1In M) b) :
    ∃ a ∈ aleph1In M, ZFSet.omega ∈ a ∧ ∀ i ∈ a, apply b i ∈ a := by
  let R (x y : ZFSet.{u}) := ∃ n i, x = ZFSet.pair n i ∧ ZFSet.pair i y ∈ b
  have hd : Definable2 M R := by
    have d := (PureDelta0.bex_pair 0 (PureDelta0.pair_mem.{u} 0 3 4)).toDefinable2
      (M := M) [b] (by simpa)
    exact d.of_iff fun _ _ ↦ by
      simp only [R, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
  obtain ⟨φ, hp, hpf, he⟩ := Singular.select_rel (prod_mem omega_mem aleph1In_mem)
    aleph1In_mem hd (by
      intro x hx
      obtain ⟨n, _, i, hi, rfl⟩ := ZFSet.mem_prod.mp hx
      exact ⟨_, apply_mem_codomain hf hi, n, i, rfl, pair_apply_mem_of_isFunc hf hi⟩)
  obtain ⟨_, hc⟩ := isClubIn_closedUnder_omega_prod hp hpf
  obtain ⟨a, ha, hwa⟩ := hc.2.1 _ omega_mem_aleph1In
  refine ⟨a, hc.1 ha, hwa, ?_⟩
  intro i hi
  have hi' := isOrdinal_aleph1In.isTransitive _ (hc.1 ha) hi
  obtain ⟨n, j, h, hj⟩ := he _ _ (pair_apply_mem_of_isFunc hpf
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hi'⟩))
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) hj]
  exact (ZFSet.mem_sep.mp ha).2 _ ZFSet.omega_zero _ hi

private theorem graph_rule {π : ZFSet.{u}} (hp : π ∈ M) :
    ∃ R ∈ M, ∀ a n k s, ZFSet.pair a (ZFSet.pair n (ZFSet.pair k s)) ∈ R ↔
      ZFSet.pair a (ZFSet.pair n (ZFSet.pair k s)) ∈ records M ∧
      ∃ i ∈ s, ZFSet.pair (ZFSet.pair n k) i ∈ π := by
  have d := (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0
    (PureDelta0.bex 0 (rnd_pureDelta0_pairPairMem.{u} 4 2 0 8))))).toDefinable1
      (M := M) [π] (by simpa)
  refine ⟨_, sep_mem_of_definable d records_mem, ?_⟩
  intro a n k s
  rw [ZFSet.mem_sep]
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨_, _, rfl, _, _, rfl, _, _, rfl, h⟩⟩
  rintro ⟨_, _, h, _, _, h', _, _, h'', hi⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h''
  exact hi

/-- The escape condition forces the bounding number down to ℵ₁ in any transitive model. -/
theorem bounding (h : EscapeIn M) : BoundingNumberEqAleph1In M := by
  obtain ⟨π, hp, hinj⟩ := hasInjectionIn_omega_prod_omega (M := M)
  obtain ⟨R, hr, hR⟩ := graph_rule hp
  obtain ⟨g, hg, he⟩ := h R hr
  obtain ⟨hgm, hgf⟩ := (mem_funsIn aleph1In_mem omegaFunsIn_mem).mp hg
  refine ⟨ran g, ran_mem hgm, hasInjectionIn_ran_of_func aleph1In_mem hgm hgf, ?_, ?_⟩
  · intro y hy
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hgf.1 hx)).2
  intro f hf
  obtain ⟨hfm, hff⟩ := mem_omegaFunsIn.mp hf
  let X := ran (restrict π f)
  have hx : X ⊆ aleph1In M := by
    intro i hi
    obtain ⟨p, hpi⟩ := mem_ran.mp hi
    exact omega_subset_aleph1In
      (ZFSet.pair_mem_prod.mp (hinj.1.1 (pair_mem_restrict.mp hpi).1)).2
  obtain ⟨b, hb, hbf, hbe⟩ := he X (ran_mem (restrict_mem hp hfm)) hx
  obtain ⟨a, ha, hw, hc⟩ := closed_stage hb hbf
  have total : ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, Offers R X a n k := by
    intro n hn
    have hk := apply_mem_codomain hff hn
    have hi := ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩
    let i := apply π (ZFSet.pair n (apply f n))
    have hia : i ∈ a := (isOrdinal_aleph1In.mem ha).isTransitive _ hw
      (apply_mem_codomain hinj.1 hi)
    have hix : i ∈ X := mem_ran.mpr ⟨_, pair_mem_restrict.mpr ⟨pair_apply_mem_of_isFunc hinj.1 hi,
      pair_apply_mem_of_isFunc hff hn⟩⟩
    have hs : ({i} : ZFSet.{u}) ⊆ a := fun j hj ↦ (ZFSet.mem_singleton.mp hj).symm ▸ hia
    have hfin : Set.Finite {j | j ∈ ({i} : ZFSet.{u})} := by
      exact (Set.finite_singleton i).subset fun _ hj ↦ ZFSet.mem_singleton.mp hj
    exact ⟨_, hk, {i}, hfin, hs, fun j hj ↦ (ZFSet.mem_singleton.mp hj).symm ▸ hix,
      (hR _ _ _ _).mpr ⟨record_mem ha hn hk (observation_mem ha hfin hs),
        i, ZFSet.mem_singleton.mpr rfl, pair_apply_mem_of_isFunc hinj.1 hi⟩⟩
  refine ⟨_, mem_ran.mpr ⟨a, pair_apply_mem_of_isFunc hgf ha⟩, ?_⟩
  rintro ⟨N, hN, hbound⟩
  obtain ⟨n, hn, hnN, k, hk, ⟨s, _, _, hs, hrec⟩, hlt⟩ := hbe a ha hc total N hN
  obtain ⟨i, his, hi⟩ := ((hR _ _ _ _).mp hrec).2
  obtain ⟨p, hpi⟩ := mem_ran.mp (hs his)
  obtain ⟨hpπ, hpf⟩ := pair_mem_restrict.mp hpi
  obtain rfl := hinj.2 p (hff.1 hpf) _ (ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩) i
    (ZFSet.pair_mem_prod.mp (hinj.1.1 hi)).2 hpπ hi
  have ho := isOrdinal_aleph1In.mem (omega_mem_aleph1In (M := M))
  have hle := hbound n hn (((ho.mem hn).notMem_iff_subset (ho.mem hN)).mp hnN)
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) hpf] at hle
  exact ZFSet.mem_irrefl k (hle hlt)

end TopologyByExample.Forcing.CohenEscape
