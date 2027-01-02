/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Ground
public import TopologyByExample.Forcing.HechlerQSet.Poset
public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Poset
import TopologyByExample.Forcing.HechlerQSet.Step
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Growth sets with new possible values

At each stem select an infinite subset of one growth set along which there are new possible values,
if such a subset exists. At all other stems we may forbid every such step. The test sets for a name
come from `Avoid.exists_test_sets_of_selects`. This is used for the forcing of Dow (1997).

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster, and by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O B : ZFSet.{u}}

/-- All sections of `E` are contained in one growth set. -/
private def Growth (O B E : ZFSet.{u}) : Prop :=
  ∃ i ∈ O, ∀ l ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair l k ∈ E → ZFSet.pair i k ∈ B

/-- At every stem all numbers outside the stem can be excluded. -/
@[expose] def Limited (F O e Neg : ZFSet.{u}) : Prop :=
  ∀ t ∈ natSeqs.{u}, ∀ j ∈ ZFSet.omega.{u}, j ∉ ran t →
    ∃ ξ ∈ O, ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair t φ) ∈ e ∧ ZFSet.pair j ξ ∈ Neg

variable {R e : ZFSet.{u}}

/-- The two countable lists of tests for a name. In the limited case each infinite
test is contained in one growth set apart from finitely many stem entries. -/
theorem exists_test_sets (h : IsCopy (blocks N O B) R O e) (hB : B ∈ N) (hO : O ∈ N)
    (he : e ∈ N) {Neg Pos : ZFSet.{u}} (hn : Neg ∈ N)
    (hnm : ∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Neg)
    (hpm : ∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos)
    (hnp : ∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos) (hRO : R ⊆ ZFSet.prod O O)
    {ξ₀ : ZFSet.{u}} (hex : ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) :
    ∃ V ∈ N, ∃ W ∈ N,
      (Limited (blocks N O B) O e Neg → ∀ t ∈ natSeqs.{u},
        (∀ j, ZFSet.pair t j ∈ V → j ∈ ran t) ∧
        (Often (fun j ↦ ZFSet.pair t j ∈ W) → ∃ i ∈ O, ∀ j ∈ ZFSet.omega.{u},
          ZFSet.pair t j ∈ W → j ∈ ran t ∨ ZFSet.pair i j ∈ B)) ∧
      ∀ a : ZFSet.{u}, Hechler.Meets V natSeqs a → Hechler.Meets W natSeqs a →
      ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
        ∃ j ∈ a, m ∈ j ∧ ZFSet.pair j ξ ∉ Neg := by
  have hsel (V K : ZFSet.{u}) (_ : V ∈ N) (hK : K ∈ N) (hKs : K ⊆ ZFSet.prod natSeqs ZFSet.omega)
      (hgap : ∀ t ∈ natSeqs.{u}, ∀ j ∈ ZFSet.omega.{u}, ∃ ψ ∈ blocks N O B, ∀ k ∈ ZFSet.omega.{u},
        Gap V t k j → ZFSet.pair t k ∈ ψ)
      (hno : ∀ t ∈ natSeqs.{u}, ∀ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega),
        Growth O B E → ¬ Selects (blocks N O B) K V t E) : K ∈ blocks N O B := by
    refine mem_blocks.mpr ⟨hK, hKs, fun t ht i hi ho ↦ ?_⟩
    have hiN : i ∈ N := trans hO hi
    have htN : t ∈ N := trans natSeqs_mem ht
    have hs := selects_prod (N := N) (F := blocks N O B) (V := V)
      (D := ZFSet.sep (fun k ↦ ZFSet.pair i k ∈ B ∧ ZFSet.pair t k ∈ K) ZFSet.omega)
      (sep_mem_of_definable (by zfdef) omega_mem) ZFSet.sep_subset
      (ho.mono fun _ hk h ↦ ZFSet.mem_sep.mpr ⟨hk, h⟩) (fun _ h ↦ (ZFSet.mem_sep.mp h).2.2)
      (fun φ hφ ho ↦ (mem_blocks.mp hφ).2.2 t ht i hi
        (ho.mono fun _ _ h ↦ ⟨(ZFSet.mem_sep.mp h.1).2.1, h.2⟩)) (hgap t ht)
    exact hno t ht _ hs.1 ⟨i, hi, fun _ _ k _ h ↦
      (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp h).2).2.1⟩ hs.2
  obtain ⟨V, hV, W, hW, hVo, hWC, h⟩ := exists_test_sets_of_selects (C := Growth O B) h
    (blocks_mem hO hB) (fun _ h _ h' ↦ union_blocks h h') hO he (by unfold Growth; zfdef) hsel
    hn hnm hpm hnp hRO hex
  refine ⟨V, hV, W, hW, fun hl t ht ↦ ?_, h⟩
  have hv {t j : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hj : ZFSet.pair t j ∈ V) : j ∈ ran t := by
    obtain ⟨hjw, hj'⟩ := (hVo t ht j).mp hj
    by_contra hn
    obtain ⟨ξ, hξ, φ, hφ, hc, hneg⟩ := hl t ht j hjw hn
    exact hj' ξ hξ φ hφ hc hneg
  refine ⟨fun _ hj ↦ hv ht hj, fun ho ↦ ?_⟩
  obtain ⟨j, -, -, hj⟩ := ho _ ZFSet.omega_zero
  obtain ⟨t, ht', l, hl, rfl, E, ⟨i, hi, hE⟩, hs⟩ := hWC _ ⟨j, hj⟩
  refine ⟨i, hi, fun j _ hjW ↦ ?_⟩
  obtain ⟨k, hk, hlk, hg⟩ := hs j hjW
  obtain ⟨n, hn⟩ := mem_ran.mp (hv (snoc_mem_finSeqs ht' hk) hg.1)
  rcases mem_snoc.mp hn with h | h
  · exact .inr ((ZFSet.pair_inj.mp h).2.symm ▸ hE l hl k hk hlk)
  · exact .inl (mem_ran.mpr ⟨n, mem_snoc.mpr (.inr h)⟩)

end TopologyByExample.Forcing.Dow
