/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupSchedule
import TopologyByExample.Theorems.TinyBundle004

/-!
# Finding a common root among the registered tests

A Δ-system of test sets can be thinned to make the labels constant
on the root. Failure of a whole pattern inside its root requires a
coordinate specific to that pattern.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open Cardinal Cardinals

variable {G I J : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Patterns with the same root neighbourhood and pairwise disjoint petals. -/
structure Rooted (p : Presentation G I) (U : J → Set G)
    {κ : Cardinal.{0}} (e : J ↪ κ.ord.ToType) where
  /-- Retained indices. -/
  indices : Set κ.ord.ToType
  large : κ ≤ #indices
  /-- One retained index used to register the root. -/
  start : κ.ord.ToType
  /-- The common root. -/
  root : Region G
  isOpen : IsOpen root.val
  /-- Residual coordinates. -/
  petal : κ.ord.ToType → Set I
  finite : ∀ i, (petal i).Finite
  disjoint : indices.Pairwise fun i j ↦ Disjoint (petal i) (petal j)
  /-- Whole tests at each retained index. -/
  pattern : κ.ord.ToType → Pattern I
  passes : ∀ i ∈ indices, ∀ x ∈ root.val,
    Disjoint (petal i) (p.support x) → x ∈ (p.full (pattern i)).val
  escapes : ∀ i ∈ indices, start < i → ∀ j, e j < i → ∀ n,
    p.escapes U (pattern i) j root n

theorem rooted (p : Presentation G I) (U : J → Set G)
    {κ : Cardinal.{0}} (e : J ↪ κ.ord.ToType)
    (hU : ∀ j, U j ∈ 𝓝 (1 : G)) (hk : ℵ₀ < κ) (hr : κ.IsRegular)
    (hg : κ ≤ localCharacter G 1) : Nonempty (Rooted p U e) := by
  classical
  obtain ⟨a, ha⟩ := schedule p U e hU hk hg
  obtain ⟨D, -, hd, R, hs, hdis⟩ :=
    Morita.exists_deltaSystem hr hk (S := (univ : Set κ.ord.ToType))
      (by rw [mk_univ, mk_ord_toType]) (fun i ↦ (a i).coords)
  let label (i : κ.ord.ToType) (j : R) := (a i).label j
  obtain ⟨l, hl⟩ := Morita.exists_fiber_card_le hr hd label (mk_le_aleph0.trans_lt hk)
  let T := D ∩ label ⁻¹' {l}
  have ht : κ ≤ #T := hl
  have hn : T.Nonempty := by
    by_contra h
    have h0 := Set.not_nonempty_iff_eq_empty.mp h
    have := hk.trans_le ht
    simp [h0] at this
  obtain ⟨m, hm⟩ := hn
  let b (j : I) := if h : j ∈ R then l ⟨j, h⟩ else 0
  have he (i) (hi : i ∈ T) (j : I) (hj : j ∈ R) : (a i).label j = b j := by
    simp only [b, dite_eq_left hj]
    exact congrFun (show label i = l from hi.2) ⟨j, hj⟩
  let P := p.region R b
  have hp : P ∈ p.parts (a m) := ⟨R, hs m hm.1, p.region_congr _ (he m hm)⟩
  let F (i) := (a i).coords \ R
  refine ⟨⟨T, ht, m, P, p.open_region _ _, fun i ↦ (F i : Set I),
    fun i ↦ (F i).finite_toSet, ?_, a, ?_, ?_⟩⟩
  · intro i hi j hj hij
    exact Finset.disjoint_coe.mpr (hdis hi.1 hj.1 hij)
  · intro i hi x hx hd'
    apply p.mem_region.mpr
    intro j hj
    by_cases h : j ∈ R
    · rw [he i hi j h]
      exact p.mem_region.mp hx j h
    exact p.passes x j (fun h' ↦ disjoint_left.mp hd' (Finset.mem_sdiff.mpr ⟨hj, h⟩) h') _
  exact fun i _ him j hj n ↦ ha i j hj m him P hp n

end TopologyByExample.SigmaGroup
