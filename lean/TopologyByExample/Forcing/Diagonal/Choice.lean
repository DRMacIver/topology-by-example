/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Diagonal.Inclusion
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Choosing a lift inside the extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Diagonal

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {R S A x y F : ZFSet.{u}}

local notation "ω₀" => ZFSet.omega
local notation "v" => read (genericSet P G)

/-- A function in the extension obtained by choosing any name for each real
and returning the diagonal reading of that name. -/
structure Lift (P : ForcingPoset M.carrier) (A : ZFSet.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (F : ZFSet.{u}) : Prop where
  mem : F ∈ (M.extend P hG).carrier
  func : ZFSet.IsFunc (powersetIn (M.extend P hG).carrier ω₀)
    (powersetIn (M.extend P hG).carrier ω₀) F
  chooses : ∀ x ∈ powersetIn (M.extend P hG).carrier ω₀,
    ∃ R ∈ tables P, read (genericSet P G) R = x ∧
      read (genericSet P G) (twist P.P A R) = apply F x

theorem exists_lift (a : Orbit.Action P ω₀ A) (hG : IsGeneric P G) : ∃ F, Lift P A hG F := by
  let N := (M.extend P hG).carrier
  let H := genericSet P G
  let U := powersetIn N ω₀
  have hu : U ∈ N := powersetIn_mem omega_mem
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hh : H ∈ N := genericSet_mem_genericExtension _ hG.toIsFilter
  have ht : tables P ∈ N := hsub tables_mem
  have ha := hsub a.table
  let B (x y : ZFSet.{u}) := ∃ R ∈ tables P, ∀ n ∈ ω₀,
    (n ∈ x ↔ ∃ p ∈ H, ZFSet.pair n p ∈ R) ∧
    (n ∈ y ↔ ∃ p ∈ H, ZFSet.pair n (apply (apply A {n}) p) ∈ R)
  have hb : Definable2 N B := by unfold B; zfdef
  have hspec (x y) (hx : x ∈ U) (hy : y ∈ U) : B x y ↔
      ∃ R ∈ tables P, v R = x ∧ v (twist P.P A R) = y := by
    have hxs := ((mem_powersetIn (M := N) omega_mem).mp hx).2
    have hys := ((mem_powersetIn (M := N) omega_mem).mp hy).2
    refine exists_congr fun R ↦ and_congr_right fun _ ↦ ?_
    have he (n) (hn : n ∈ ω₀) : n ∈ v (twist P.P A R) ↔
        ∃ p ∈ H, ZFSet.pair n (apply (apply A {n}) p) ∈ R := by
      rw [mem_read hG hn]
      simp only [H, mem_genericSet hG.subset]
      exact exists_congr fun p ↦ and_congr_right fun hp ↦
        pair_mem_pairSep.trans ((and_iff_right hn).trans (and_iff_right (hG.subset hp)))
    constructor
    · intro h
      refine ⟨ZFSet.ext fun n ↦ ?_, ZFSet.ext fun n ↦ ?_⟩
      · by_cases hn : n ∈ ω₀
        · rw [read, ZFSet.mem_sep, and_iff_right hn]
          exact (h n hn).1.symm
        exact iff_of_false (fun h' ↦ hn (ZFSet.sep_subset h')) (fun h' ↦ hn (hxs h'))
      by_cases hn : n ∈ ω₀
      · exact (he n hn).trans (h n hn).2.symm
      exact iff_of_false (fun h' ↦ hn (ZFSet.sep_subset h')) (fun h' ↦ hn (hys h'))
    rintro ⟨rfl, rfl⟩ n hn
    exact ⟨ZFSet.mem_sep.trans (and_iff_right hn), he n hn⟩
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable hu hu hb (by
    intro x hx
    obtain ⟨hm, hxs⟩ := (mem_powersetIn (M := N) omega_mem).mp hx
    obtain ⟨R, hr, rfl⟩ := exists_table hG hm hxs
    have hy : v (twist P.P A R) ∈ U :=
      (mem_powersetIn omega_mem).mpr ⟨read_mem hh
        (hsub (mem_tables.mp (twist_mem (P := P) a.table (mem_tables.mp hr).1)).1),
        ZFSet.sep_subset⟩
    exact ⟨_, hy, (hspec _ _ hx hy).mpr ⟨R, hr, rfl, rfl⟩⟩)
  exact ⟨F, hF, hf, fun x hx ↦ (hspec _ _ hx (apply_mem_codomain hf hx)).mp (hs _ hx)⟩

end TopologyByExample.Forcing.Diagonal
