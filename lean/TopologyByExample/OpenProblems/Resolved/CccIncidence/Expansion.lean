/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Centres

/-!
# Expansion of sequences of basic neighbourhoods

We state the combined sequential compactness and expansion condition on
a base as a selection along a cofinal subset of a countable limit ordinal.
The input has no cofinal constant subsequence. Taking the tail unions of
the selected neighbourhoods gives the outer expansions used in fusion.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit

/-- No point occurs cofinally often in this list. -/
def Escapes (V : Set ZFSet.{u}) [TransitiveModel V] (δ A f : ZFSet.{u}) : Prop :=
  ∀ x ∈ aleph1In V, ∃ ε ∈ δ, ∀ β ∈ A, ε ∈ β → ZFSet.pair β x ∉ f

/-- A list of basic neighbourhoods around the selected terms converges to w. -/
def Neighbourhoods (δ B f w c D : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc B D c ∧
  (∀ β ∈ B, ∀ x, ZFSet.pair β x ∈ f → ∀ U, ZFSet.pair β U ∈ c → x ∈ U) ∧
  ∀ U ∈ D, w ∈ U → ∃ ε ∈ δ, ∀ β ∈ B, ε ∈ β → ∀ W, ZFSet.pair β W ∈ c → W ⊆ U

/-- Sequential compactness with expansion on a base of subsets of the point ordinal. -/
def Selection (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) : Prop :=
  ∀ δ ∈ aleph1In V, IsLimitOrdinal δ → ∀ A ∈ cofinals V δ, ∀ f ∈ V,
    ZFSet.IsFunc A (aleph1In V) f → Escapes V δ A f →
      ∃ B ∈ cofinals V δ, B ⊆ A ∧ ∃ w ∈ aleph1In V, ∃ c ∈ V, Neighbourhoods δ B f w c D

namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {A B W D c θ K : ZFSet.{u}}

/-- Topological data at one coordinate. A neighbourhood means a member of the given base. -/
structure NeighbourhoodBase (i D : ZFSet.{u}) : Prop where
  /-- The base forms a set in the model. -/
  mem : D ∈ V
  /-- Basic sets are subsets of the point ordinal. -/
  subset : ∀ U ∈ D, U ⊆ aleph1In V
  /-- The sequential expansion property. -/
  selection : Selection V D
  /-- Decreasing filter members. -/
  decreasing : ∀ γ ∈ aleph1In V, ∀ β ∈ aleph1In V, γ ∈ β →
    ∀ x ∈ aleph1In V, T.InCore i β x → T.InCore i γ x
  /-- The filter has empty intersection in a specified way. -/
  escapes : ∀ β ∈ aleph1In V, ∀ x ∈ aleph1In V, T.InCore i β x → x ∉ β
  /-- The filter members are closed. -/
  closed : ∀ γ ∈ aleph1In V, ∀ w ∈ aleph1In V, ¬ T.InCore i γ w →
    ∃ U ∈ D, w ∈ U ∧ ∀ y ∈ U, ¬ T.InCore i γ y
  /-- Every point has a small basic neighbourhood. -/
  small : ∀ w ∈ aleph1In V, ∃ U ∈ D, w ∈ U ∧ ZFSet.pair i U ∈ T.ideal
  /-- Complements of the forbidden sections are open. -/
  open_rule : ∀ u ∈ T.supports, i ∈ u → ∀ α ∈ aleph1In V, ∀ z ∈ T.scheme.sets,
    ZFSet.pair u (ZFSet.pair α z) ∈ T.rules → ∀ w ∈ aleph1In V, ZFSet.pair i w ∉ z →
      ∃ U ∈ D, w ∈ U ∧ ∀ x ∈ U, ZFSet.pair i x ∉ z
  /-- Every basic neighbourhood of a point of the filter member is an available test. -/
  test : ∀ β ∈ aleph1In V, ∀ x ∈ aleph1In V, T.InCore i β x → ∀ U ∈ D, x ∈ U →
    ∃ u ∈ T.supports, i ∈ u ∧ ∃ z ∈ T.scheme.sets,
      ZFSet.pair u (ZFSet.pair β z) ∈ T.rules ∧ ZFSet.pair i x ∉ z ∧
      ∀ y ∈ aleph1In V, y ∉ U → ZFSet.pair i y ∈ z
  /-- The precomputed inner tests have a limit in each filter member. -/
  centres : ∀ β ∈ aleph1In V, ∃ w ∈ aleph1In V, T.Centre i β w

/-- The list of inner centres has no cofinal constant subsequence. -/
theorem escapes (H : NeighbourhoodBase T i D) (hd : δ ∈ aleph1In V) (hl : IsLimitOrdinal δ)
    (ha : A ⊆ δ) (hf : ZFSet.IsFunc A δ f)
    (hc : ∀ β x, ZFSet.pair β x ∈ f → T.Centre i β x) : Escapes V δ A f := by
  intro x hx
  by_cases h : x ∈ δ
  · exact ⟨x, h, fun β hβ he hm ↦ H.escapes β
      (isOrdinal_aleph1In.isTransitive.mem_trans (ha hβ) hd) x hx (hc _ _ hm).1 he⟩
  rcases ZFSet.eq_empty_or_nonempty δ with hδ | ⟨ε, he⟩
  · exact (hl.2.1 hδ).elim
  exact ⟨ε, he, fun _ _ _ hm ↦ h (ZFSet.pair_mem_prod.mp (hf.1 hm)).2⟩

/-- The limit of outer centres is in each filter member below the height. -/
theorem limit_core (H : NeighbourhoodBase T i D) (hd : δ ∈ aleph1In V)
    (hB : B ∈ cofinals V δ) (hs : B ⊆ A) (hf : ZFSet.IsFunc A (aleph1In V) f)
    (hc : ∀ β x, ZFSet.pair β x ∈ f → T.Centre i β x)
    (hw : w ∈ aleph1In V) (hn : Neighbourhoods δ B f w c D) :
    ∀ γ ∈ δ, T.InCore i γ w := by
  intro γ hg
  have hgo := isOrdinal_aleph1In.isTransitive.mem_trans hg hd
  by_contra h
  obtain ⟨U, hu, hwu, hnot⟩ := H.closed γ hgo w hw h
  obtain ⟨ε, he, hε⟩ := hn.2.2 U hu hwu
  obtain ⟨α, ha, ht⟩ := threshold (isOrdinal_aleph1In.mem hd) hg he
  obtain ⟨hb, hcof⟩ := ZFSet.mem_sep.mp hB
  obtain ⟨β, hβ, hαβ⟩ := hcof α ha
  have hβδ := ((mem_powersetIn (trans aleph1In_mem hd)).mp hb).2 hβ
  obtain ⟨hγβ, hεβ⟩ := ht β hβδ hαβ
  obtain ⟨x, hx, -⟩ := hf.2 β (hs hβ)
  obtain ⟨W, hW, -⟩ := hn.1.2 β hβ
  have hxu := hε β hβ hεβ W hW (hn.2.1 β hβ x hx W hW)
  exact hnot x hxu (H.decreasing γ hgo β (isOrdinal_aleph1In.isTransitive.mem_trans hβδ hd)
    hγβ x (ZFSet.pair_mem_prod.mp (hf.1 hx)).2 (hc _ _ hx).1)

/-- Form the unions of all sufficiently late selected neighbourhoods. -/
def unions (V : Set ZFSet.{u}) [TransitiveModel V] (δ B c D : ZFSet.{u}) :=
  ZFSet.pairSep (fun ε x ↦ ∃ β ∈ B, ε ∈ β ∧ ∃ U ∈ D, ZFSet.pair β U ∈ c ∧ x ∈ U)
    δ (aleph1In V)

/-- The table of tail unions belongs to the model. -/
theorem unions_mem (hd : δ ∈ V) (hb : B ∈ V) (hc : c ∈ V) (hD : D ∈ V) :
    unions V δ B c D ∈ tails V δ := by
  refine (mem_powersetIn (prod_mem hd aleph1In_mem)).mpr
    ⟨pairSep_mem (by zfdef) hd aleph1In_mem, fun t ht ↦ ?_⟩
  obtain ⟨ε, he, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp ht
  exact ZFSet.pair_mem_prod.mpr ⟨he, hx⟩

end SpaceData

end TopologyByExample.Forcing.ENS
