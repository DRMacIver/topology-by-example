/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.OpenColouring.CliquePoset
import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Orders on `ω₁` which add uncountable cliques

Let `A` be a relation on a set `O` of ordinals. A clique map for `A` assigns to each condition of an
order on `O` a clique of `A` which grows with the condition and can be made to contain arbitrarily
large elements. This is a first-order property (`isCliqueMap_def`), and a sufficiently generic
filter of an order on `ω₁` with a clique map gives an uncountable clique
(`IsCliqueMap.exists_clique`). The poset of finite cliques for an open colouring, transferred to
`ω₁`, has a clique map (`IsCliquePoset.exists_cliqueMap`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureVertices

/-- The relation `e` gives to each condition of the order `R` on `O` a subset of `O` with all pairs
in `A`, which grows with the condition and can be extended to contain large elements. -/
structure IsCliqueMap (O A R e : ZFSet.{u}) : Prop where
  mono : ∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair ξ η ∈ R → ∀ ζ ∈ O, ZFSet.pair η ζ ∈ e → ZFSet.pair ξ ζ ∈ e
  clique : ∀ ξ ∈ O, ∀ ζ ∈ O, ∀ ζ' ∈ O, ZFSet.pair ξ ζ ∈ e → ZFSet.pair ξ ζ' ∈ e → ζ ≠ ζ' →
    ZFSet.pair ζ ζ' ∈ A
  dense : ∀ ξ ∈ O, ∀ γ ∈ O, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ ζ ∈ O, γ ∈ ζ ∧ ZFSet.pair η ζ ∈ e

theorem isCliqueMap_def : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    IsCliqueMap (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have h1 := PureDelta0.ball.{u} 0 (.ball 1 (.imp (.pair_mem 1 0 4) (.ball 2
    (.imp (.pair_mem 1 0 6) (.pair_mem 2 0 6)))))
  have h2 := PureDelta0.ball.{u} 0 (.ball 1 (.ball 2 (.imp (.pair_mem 2 1 6)
    (.imp (.pair_mem 2 0 6) (.imp (PureDelta0.eq 1 0).not (.pair_mem 1 0 4))))))
  have h3 := PureDelta0.ball.{u} 0 (.ball 1 (.bex 2 (.and (.pair_mem 0 2 5) (.bex 3
    (.and (.mem 2 0) (.pair_mem 1 0 7))))))
  exact (h1.and (h2.and h3)).of_iff fun _ ↦
    ⟨fun ⟨a, b, c⟩ ↦ ⟨a, b, c⟩, fun ⟨a, b, c⟩ ↦ ⟨a, b, c⟩⟩

/-- Let `H` be a directed set for the order `R` of a model `K` which meets the dense sets of `K`. If
`R` has a clique map in `K`, then a larger model containing `H` has an uncountable clique. -/
theorem IsCliqueMap.exists_clique {K N : Set ZFSet.{u}} [TransitiveModel K] [TransitiveModel N]
    (hKN : K ⊆ N) (h1 : aleph1In N = aleph1In K) {A R e H : ZFSet.{u}}
    (hem : IsCliqueMap (aleph1In K) A R e) (he : e ∈ K) (hH : H ∈ N) (hHs : H ⊆ aleph1In K)
    (hHd : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hHm : ∀ D ∈ K, (∀ ξ ∈ aleph1In K, ∃ η ∈ D, η ∈ aleph1In K ∧ ZFSet.pair η ξ ∈ R) →
      ∃ ξ ∈ H, ξ ∈ D) :
    ∃ X ∈ N, X ⊆ aleph1In N ∧ ¬ IsCountableIn N X ∧
      ∀ ζ ∈ X, ∀ ζ' ∈ X, ζ ≠ ζ' → ZFSet.pair ζ ζ' ∈ A := by
  have hO := aleph1In_mem (M := K)
  have hON := hKN hO
  have heN := hKN he
  let X := ZFSet.sep (fun ζ ↦ ∃ ξ ∈ H, ZFSet.pair ξ ζ ∈ e) (aleph1In K)
  have hX : X ∈ N := sep_mem_of_definable (by zfdef) hON
  have hXs : X ⊆ aleph1In N := h1.symm ▸ ZFSet.sep_subset
  refine ⟨X, hX, hXs, fun hXc ↦ ?_, fun ζ hζ ζ' hζ' hne ↦ ?_⟩
  · obtain ⟨γ, hγ, hXγ⟩ := exists_bound_of_isCountableIn_aleph1 hX hXs hXc
    rw [h1] at hγ
    have hγK := trans hO hγ
    obtain ⟨η, hη, hηD⟩ := hHm (ZFSet.sep (fun η ↦ ∃ ζ ∈ aleph1In K, γ ∈ ζ ∧
      ZFSet.pair η ζ ∈ e) (aleph1In K)) (sep_mem_of_definable (by zfdef) hO) fun ξ hξ ↦ by
        obtain ⟨η, hη, h2, h3⟩ := hem.dense ξ hξ γ hγ
        exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h3⟩, hη, h2⟩
    obtain ⟨-, ζ, hζ, hγζ, h⟩ := ZFSet.mem_sep.mp hηD
    exact ZFSet.mem_asymm hγζ (hXγ ζ (ZFSet.mem_sep.mpr ⟨hζ, η, hη, h⟩))
  · obtain ⟨hζ1, ξ, hξ, h2⟩ := ZFSet.mem_sep.mp hζ
    obtain ⟨hζ1', ξ', hξ', h3⟩ := ZFSet.mem_sep.mp hζ'
    obtain ⟨η, hη, h4, h5⟩ := hHd ξ hξ ξ' hξ'
    exact hem.clique η (hHs hη) ζ hζ1 ζ' hζ1' (hem.mono η (hHs hη) ξ (hHs hξ) h4 ζ hζ1 h2)
      (hem.mono η (hHs hη) ξ' (hHs hξ') h5 ζ' hζ1' h3) hne

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X A B y r idx π l : ZFSet.{u}}
  {Q : ForcingPoset M}

/-- A clique poset over `ω₁` has size at most `ℵ₁`. -/
theorem IsCliquePoset.hasInjectionIn (hQ : IsCliquePoset (aleph1In M) B y r Q) :
    HasInjectionIn M Q.P (aleph1In M) := by
  have hO := aleph1In_mem (M := M)
  refine hasInjectionIn_trans Q.P_mem (b3FinSubsetsIn_mem hO) hO
    (hasInjectionIn_of_subset Q.P_mem fun F hF ↦ ?_)
      (b3_hasInjectionIn_finSubsetsIn hO hO isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
        (hasInjectionIn_of_subset hO fun _ h ↦ h))
  have hFM := trans Q.P_mem hF
  obtain ⟨-, h1, h2, -⟩ := (hQ.mem_iff F).mp hF
  exact (mem_b3FinSubsetsIn hO).mpr ⟨hFM, h1, CohenSymmetry.finite_in hFM h2⟩

/-- Let `idx` be an injection of `X` into `ω₁` which sends the pairs of the first colour to pairs in
`A`, and suppose that each condition of the clique poset can be extended by points with arbitrarily
large index. Then the order on `ω₁` induced by a surjection `π` onto the clique poset has a clique
map for `A`. -/
theorem IsCliquePoset.exists_cliqueMap (hQ : IsCliquePoset (aleph1In M) B y r Q) (hy : y ∈ M)
    (hyi : IsInjection (aleph1In M) X y) (hi : idx ∈ M) (hii : IsInjection X (aleph1In M) idx)
    (hub : ∀ F ∈ Q.P, ∀ γ ∈ aleph1In M, ∃ F' ∈ Q.P, F ⊆ F' ∧
      ∃ δ ∈ F', γ ∈ apply idx (apply y δ))
    (hA : ∀ x ∈ X, ∀ x' ∈ X, x ≠ x' → OCAOpenPair B x x' →
      ZFSet.pair (apply idx x) (apply idx x') ∈ A)
    (hπ : π ∈ M) (hπf : ZFSet.IsFunc (aleph1In M) Q.P π)
    (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In M, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    ∃ e ∈ M, IsCliqueMap (aleph1In M) A l e := by
  have hO := aleph1In_mem (M := M)
  have hyX {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M) : apply y δ ∈ X := apply_mem_codomain hyi.1 hδ
  have hπm {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) : apply π ξ ∈ Q.P := apply_mem_codomain hπf hξ
  let E := ZFSet.pairSep (fun ξ ζ ↦ ∃ δ ∈ apply π ξ, ζ = apply idx (apply y δ)) (aleph1In M)
    (aleph1In M)
  have hE : E ∈ M := pairSep_mem (by zfdef [def_app, app_mem]) hO hO
  have hEm {ξ ζ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) (hζ : ζ ∈ aleph1In M) :
      ZFSet.pair ξ ζ ∈ E ↔ ∃ δ ∈ apply π ξ, ζ = apply idx (apply y δ) := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, _, b, _, he, h⟩ ↦ ?_, fun h ↦ ⟨ξ, hξ, ζ, hζ, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  refine ⟨E, hE, fun ξ hξ η hη h ζ hζ h' ↦ ?_, fun ξ hξ ζ hζ ζ' hζ' h h' hne ↦ ?_,
    fun ξ hξ γ hγ ↦ ?_⟩
  · obtain ⟨δ, hδ, h2⟩ := (hEm hη hζ).mp h'
    exact (hEm hξ hζ).mpr ⟨δ, ((hQ.le_iff _ _).mp ((hl ξ hξ η hη).mp h)).2.2 hδ, h2⟩
  · obtain ⟨δ, hδ, rfl⟩ := (hEm hξ hζ).mp h
    obtain ⟨δ', hδ', rfl⟩ := (hEm hξ hζ').mp h'
    obtain ⟨-, hs, -, hc⟩ := (hQ.mem_iff _).mp (hπm hξ)
    exact hA _ (hyX (hs hδ)) _ (hyX (hs hδ')) (fun h ↦ hne (h ▸ rfl))
      (hc δ hδ δ' hδ' fun h ↦ hne (h ▸ rfl))
  · obtain ⟨F, hF, hFs, δ, hδ, hγδ⟩ := hub _ (hπm hξ) γ hγ
    obtain ⟨η, hη, rfl⟩ := hπs F hF
    have hjO := apply_mem_codomain hii.1 (hyX (((hQ.mem_iff _).mp hF).2.1 hδ))
    exact ⟨η, hη, (hl η hη ξ hξ).mpr ((hQ.le_iff _ _).mpr ⟨hF, hπm hξ, hFs⟩), _, hjO, hγδ,
      (hEm hη hjO).mpr ⟨δ, hδ, rfl⟩⟩

end TopologyByExample.Forcing
