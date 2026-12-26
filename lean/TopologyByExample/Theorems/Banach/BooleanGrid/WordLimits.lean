/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.ChainSpace.WordPerm

/-!
# A permutation obstruction to injective reflexive representations

Two points are indistinguishable by reflexive representations if
arbitrarily small neighbourhoods of them contain all increasing-index
evaluations of two permuted words of commuting sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Topology Metric
open TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.Banach

variable {G V : Type*} [Group G] [TopologicalSpace G] [NormedAddCommGroup V]
  [NormedSpace ℝ V]

/-- Two group elements that can be simultaneously approximated by all
increasing-index evaluations of a word and a permutation of that word. -/
def HasPermutedWords (x y : G) : Prop :=
  ∀ U ∈ 𝓝 x, ∀ W ∈ 𝓝 y, ∃ a : ℕ → ℕ → G, (∀ i j n m, Commute (a i n) (a j m)) ∧
    ∃ w z : List ℕ, w.Perm z ∧
      (∀ ns : List ℕ, ns.length = w.length → ns.Pairwise (· < ·) →
        wordProd (w.map a) ns ∈ U) ∧
      ∀ ms : List ℕ, ms.length = z.length → ms.Pairwise (· < ·) →
        wordProd (z.map a) ms ∈ W

/-- Continuous homomorphisms preserve the simultaneous approximations. -/
theorem HasPermutedWords.map {H : Type*} [Group H] [TopologicalSpace H] {x y : G}
    (h : HasPermutedWords x y) (f : G →* H) (hf : Continuous f) : HasPermutedWords (f x) (f y) := by
  intro U hU W hW
  obtain ⟨a, ha, w, z, hw, hx, hy⟩ := h _ (hf.continuousAt.preimage_mem_nhds hU)
    _ (hf.continuousAt.preimage_mem_nhds hW)
  refine ⟨fun i ↦ f ∘ a i, fun i j n m ↦ (ha i j n m).map f, w, z, hw, ?_, ?_⟩
  · intro ns hn hn'
    simpa only [Set.mem_preimage, map_wordProd, List.map_map, Function.comp_def] using hx ns hn hn'
  · intro ms hm hm'
    simpa only [Set.mem_preimage, map_wordProd, List.map_map, Function.comp_def] using hy ms hm hm'

/-- A reflexive representation has the same matrix coefficients at
any two points approximable by permuted words. -/
theorem HasPermutedWords.coefficient_eq {x y : G} (h : HasPermutedWords x y)
    (hV : IsReflexive V) (π : StrongLinearAction G V) (v : V) (f : StrongDual ℝ V) :
    π.coefficient v f x = π.coefficient v f y := by
  let F := π.coefficient v f
  by_contra hn
  let ε := dist (F x) (F y) / 3
  have hε : 0 < ε := div_pos (dist_pos.mpr hn) (by norm_num)
  have hc (g : G) : F ⁻¹' ball (F g) ε ∈ 𝓝 g :=
    (π.continuous_coefficient v f).continuousAt.preimage_mem_nhds (ball_mem_nhds _ hε)
  obtain ⟨a, ha, w, z, hw, hx, hy⟩ := h _ (hc x) _ (hc y)
  obtain ⟨ns, ms, hn, hn', hm, hm', hh⟩ :=
    π.exists_permuted_words hV a ha hw (fun _ : Unit ↦ v) (fun _ ↦ f) (fun _ ↦ ε) (fun _ ↦ hε)
  let b := wordProd (w.map a) ns
  let c := wordProd (z.map a) ms
  have h₁ : dist (F x) (F b) < ε := (dist_comm ..).trans_lt (mem_ball.mp (hx ns hn hn'))
  have h₂ : dist (F b) (F c) < ε := by rw [Real.dist_eq]; exact hh ()
  have h₃ : dist (F c) (F y) < ε := mem_ball.mp (hy ms hm hm')
  have he := (dist_triangle4 (F x) (F b) (F c) (F y)).trans_lt
    (add_lt_add (add_lt_add h₁ h₂) h₃)
  unfold ε at he
  linarith

/-- No strongly continuous representation on a reflexive space separates
two points with this permutation property. -/
theorem HasPermutedWords.act_eq {x y : G} (h : HasPermutedWords x y)
    (hV : IsReflexive V) (π : StrongLinearAction G V) : π.act x = π.act y := by
  ext v
  exact (SeparatingDual.eq_iff_forall_dual_eq (R := ℝ)).mpr fun f ↦
    h.coefficient_eq hV π v f

end TopologyByExample.Banach
