/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Stage
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Unbounded
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A single label for an unbounded family

With the empty set as the only label, every question is allowed.
A name for a partial relation can be made total by adding a value
wherever the condition has no extension giving a value. No such
additional values are used below a condition forcing totality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel CanjarQSet

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O B R F : ZFSet.{u}}

/-- There is no loss in giving an ordinary unbounded family the single empty label. -/
theorem Unbounded.labelled (h : Unbounded N O B) (hF : F ∈ N) :
    LabelledUnbounded N O B {∅} F := by
  intro D hD
  let T := ZFSet.pairSep (fun n v ↦ ∃ U ∈ F, ZFSet.pair n (ZFSet.pair v U) ∈ D)
    ZFSet.omega ZFSet.omega
  have hw := omega_mem (M := N)
  have ht : T ∈ N := pairSep_mem (by zfdef) hw hw
  have he (n) (hn : n ∈ ZFSet.omega) (v) (hv : v ∈ ZFSet.omega) :
      ZFSet.pair n v ∈ T ↔ At F D ∅ n v :=
    pair_mem_pairSep.trans ⟨fun ⟨_, _, u, hu, e⟩ ↦
      ⟨u, hu, fun _ _ ↦ ZFSet.notMem_empty _, e⟩, fun ⟨u, hu, _, e⟩ ↦ ⟨hn, hv, u, hu, e⟩⟩
  by_cases ht' : ∀ n ∈ ZFSet.omega, ∃ v ∈ ZFSet.omega, ZFSet.pair n v ∈ T
  · obtain ⟨ρ, hρ, hit⟩ := h T ht ht'
    refine ⟨ρ, hρ, fun y hy _ ↦ ?_⟩
    obtain rfl := ZFSet.mem_singleton.mp hy
    exact Hits.mono hit (fun n hn v hv ↦ (he n hn v hv).mp)
  obtain ⟨ρ, hρ, _⟩ := h _ (prod_mem hw hw)
    (fun n hn ↦ ⟨n, hn, ZFSet.pair_mem_prod.mpr ⟨hn, hn⟩⟩)
  refine ⟨ρ, hρ, fun y hy hall ↦ (ht' fun n hn ↦ ?_).elim⟩
  obtain rfl := ZFSet.mem_singleton.mp hy
  obtain ⟨v, hv, hv'⟩ := hall n hn
  exact ⟨v, hv, (he n hn v hv).mpr hv'⟩

/-- A forcing preserving ordinary unboundedness preserves the single-label version. -/
theorem KeepsFamily.labelled (h : KeepsFamily N O R O B) (hO : O ∈ N) (hF : F ∈ N)
    (hR : R ∈ N) (hr : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) :
    Keep N O B {∅} F R := by
  intro D hD
  let P (ξ n v : ZFSet.{u}) := ∃ U ∈ F, ZFSet.pair ξ (ZFSet.pair n (ZFSet.pair v U)) ∈ D
  let E (ξ n : ZFSet.{u}) :=
    ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ v ∈ ZFSet.omega, P η n v
  let T := ZFSet.pairSep (fun ξ p ↦ ∃ n ∈ ZFSet.omega, ∃ v ∈ ZFSet.omega,
    p = ZFSet.pair n v ∧ (P ξ n v ∨ ¬ E ξ n)) O (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hw := omega_mem (M := N)
  have ht : T ∈ N := pairSep_mem (by unfold E P; zfdef) hO (prod_mem hw hw)
  have he {ξ n v} (hξ : ξ ∈ O) (hn : n ∈ ZFSet.omega) (hv : v ∈ ZFSet.omega) :
      ZFSet.pair ξ (ZFSet.pair n v) ∈ T ↔ P ξ n v ∨ ¬ E ξ n := by
    refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩,
      n, hn, v, hv, rfl, h⟩⟩
    rintro ⟨_, _, n', _, v', _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  obtain ⟨ρ, hρ, hit⟩ := h T ht fun ξ hξ n hn ↦ by
    by_cases hd : E ξ n
    · obtain ⟨η, hη, hηξ, v, hv, hp⟩ := hd
      exact ⟨η, hη, hηξ, v, hv, (he hη hn hv).mpr (.inl hp)⟩
    exact ⟨ξ, hξ, hr _ hξ, n, hn, (he hξ hn hn).mpr (.inr hd)⟩
  refine ⟨ρ, hρ, fun y hy ξ _ hall η hη hηξ m hm ↦ ?_⟩
  obtain rfl := ZFSet.mem_singleton.mp hy
  obtain ⟨n, hn, hmn, θ, hθ, v, hv, hT, hB, ζ, hζ, hζθ, hζη⟩ := hit η hη m hm
  refine ⟨n, hn, hmn, θ, hθ, v, hv, ?_, hB, ζ, hζ, hζθ, hζη⟩
  rcases (he hθ hn hv).mp hT with ⟨u, hu, e⟩ | hno
  · exact ⟨u, hu, fun _ _ ↦ ZFSet.notMem_empty _, e⟩
  obtain ⟨σ, hσ, hσζ, w, hw, u, hu, _, e⟩ := hall ζ hζ (htr _ _ _ hζη hηξ) n hn
  exact (hno ⟨σ, hσ, htr _ _ _ hσζ hζθ, w, hw, u, hu, e⟩).elim

assert_standard_axioms KeepsFamily.labelled

end TopologyByExample.Forcing.CanjarIteration
