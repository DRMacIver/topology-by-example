/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart04
public import TopologyByExample.Slices.FiniteT0.BundlePart06
public import TopologyByExample.Slices.FiniteT0.FiniteT0FullFixedPointCoboundary
public import TopologyByExample.Slices.FiniteT0.FiniteT0FullFixedPointForest
public import TopologyByExample.Slices.FiniteT0.FiniteT0FullFixedPointPotential
public import TopologyByExample.Slices.FiniteT0.UpperBoundMaps

/-!
# Finite spaces of dimension at most one with the fixed-point property are simply connected

Let `P` be a finite partial order with the upper set topology. Suppose that

* the minimal-point graph `minGraph P` is acyclic, and
* for distinct minimal points `m, n`, the set of points above both cannot be split into two
  nonempty pieces with no comparisons between them (`OverlapsUnsplit P`).

Then every edge labelling of `P` satisfying the triangle condition is a coboundary
(`cocyclesAreCoboundaries_of_isAcyclic`), so a nonempty connected such `P` is simply connected.
On each principal upper set `Ici m` of a minimal point the labelling is the coboundary of
`x ↦ ε(m, x)`; the transition `ε(m, x) ε(n, x)⁻¹` is constant on the points above `m` and `n`,
and these constants, a labelling of a forest, are themselves a coboundary.

A finite space of covering dimension at most one with the fixed-point property satisfies both
conditions (`TopologyByExample.FinitePoset.minGraph_isAcyclic_of_orderFixedPointProperty`,
`TopologyByExample.FinitePoset.mem_of_orderFixedPointProperty`), and it is nonempty and
connected. Hence it is simply connected (`simplyConnectedSpace_of_dimAtMostOne_of_fixedPoint`),
which gives the exclusion rule `dimAtMostOneFixedPointSimplyConnected`.

## Main results

* `TopologyByExample.FinitePoset.cocyclesAreCoboundaries_of_isAcyclic`
* `TopologyByExample.FinitePoset.simplyConnectedSpace_of_isAcyclic`
* `TopologyByExample.FinitePoset.simplyConnectedSpace_of_dimAtMostOne_of_fixedPoint`
* `TopologyByExample.FinitePoset.dimAtMostOneFixedPointSimplyConnected`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set EdgePath

universe u

variable (P : Type u) [PartialOrder P]

/-- For distinct minimal points `m, n`, a nonempty set of points above both that is closed under
comparison among such points contains every point above both. -/
def OverlapsUnsplit : Prop :=
  ∀ ⦃m n : P⦄, IsMin m → IsMin n → m ≠ n → ∀ C : Set P, (∀ x ∈ C, m ≤ x ∧ n ≤ x) →
    (∀ x ∈ C, ∀ y, x ≤ y → y ∈ C) → (∀ x y, y ∈ C → x ≤ y → m ≤ x → n ≤ x → x ∈ C) →
    C.Nonempty → ∀ b, m ≤ b → n ≤ b → b ∈ C

variable {P}

/-- **Cocycles are coboundaries** when the minimal-point graph is a forest and the overlaps are
unsplit. -/
theorem cocyclesAreCoboundaries_of_isAcyclic [Finite P] (hacyc : (minGraph P).IsAcyclic)
    (hover : OverlapsUnsplit P) : CocyclesAreCoboundaries P := by
  classical
  intro G _ L hL
  -- The chart potentials and their transitions.
  let ψ (m x : P) : G := eps L m x
  let τ (m n x : P) : G := ψ m x * (ψ n x)⁻¹
  have hψ {m x y : P} (hmx : m ≤ x) (hxy : x ≤ y) : ψ m y = ψ m x * eps L x y :=
    (eps_mul hL hmx hxy).symm
  have hstep {m n x y : P} (hmx : m ≤ x) (hnx : n ≤ x) (hxy : x ≤ y) : τ m n y = τ m n x := by
    simp only [τ, hψ hmx hxy, hψ hnx hxy, mul_inv_rev, mul_assoc, mul_inv_cancel_left]
  have hconst {m n : P} (hm : IsMin m) (hn : IsMin n) (hmn : m ≠ n) {x y : P} (hmx : m ≤ x)
      (hnx : n ≤ x) (hmy : m ≤ y) (hny : n ≤ y) : τ m n y = τ m n x := by
    have hy := hover hm hn hmn {z | m ≤ z ∧ n ≤ z ∧ τ m n z = τ m n x} (fun z hz ↦ ⟨hz.1, hz.2.1⟩)
      (fun z hz w hzw ↦ ⟨hz.1.trans hzw, hz.2.1.trans hzw, (hstep hz.1 hz.2.1 hzw).trans hz.2.2⟩)
      (fun z w hw hzw hmz hnz ↦ ⟨hmz, hnz, (hstep hmz hnz hzw).symm.trans hw.2.2⟩)
      ⟨x, hmx, hnx, rfl⟩ y hmy hny
    exact hy.2.2
  -- The labelling of the minimal-point graph by the transitions.
  let t (m n : P) : G :=
    if h : (minGraph P).Adj m n then τ m n h.2.2.2.choose else 1
  have ht_eq {m n x : P} (h : (minGraph P).Adj m n) (hmx : m ≤ x) (hnx : n ≤ x) :
      t m n = τ m n x := by
    simp only [t, h, ↓reduceDIte]
    exact hconst h.2.1 h.2.2.1 h.1 hmx hnx h.2.2.2.choose_spec.1 h.2.2.2.choose_spec.2
  have ht (m n : P) (h : (minGraph P).Adj m n) : t n m = (t m n)⁻¹ := by
    obtain ⟨x, hmx, hnx⟩ := h.2.2.2
    rw [ht_eq h.symm hnx hmx, ht_eq h hmx hnx]
    simp only [τ, mul_inv_rev, inv_inv]
  obtain ⟨g, hg⟩ := hacyc.exists_potential t ht
  -- Glue the chart potentials.
  have hmin (x : P) : ∃ m, IsMin m ∧ m ≤ x := by
    obtain ⟨k, hkx, hk⟩ := exists_minimal_le_of_wellFoundedLT (fun _ : P ↦ True) x trivial
    exact ⟨k, fun _ hle ↦ hk.2 trivial hle, hkx⟩
  choose μ hμ hμx using hmin
  refine ⟨fun x ↦ g (μ x) * ψ (μ x) x, fun ⟨(a, b), hab⟩ ↦ ?_⟩
  have hL : L ⟨(a, b), hab⟩ = eps L a b := (eps_of_lt L hab).symm
  have hmb : μ a ≤ b := (hμx a).trans hab.le
  have hb : g (μ b) * ψ (μ b) b = g (μ a) * ψ (μ a) b := by
    by_cases hmn : μ a = μ b
    · rw [hmn]
    · have hadj : (minGraph P).Adj (μ a) (μ b) := ⟨hmn, hμ a, hμ b, b, hmb, hμx b⟩
      rw [hg _ _ hadj, ht_eq hadj hmb (hμx b)]
      simp only [τ, mul_assoc, inv_mul_cancel, mul_one]
  change _ = (g (μ a) * ψ (μ a) a)⁻¹ * (g (μ b) * ψ (μ b) b)
  rw [hb, hL, hψ (hμx a) hab.le]
  simp only [mul_inv_rev, mul_assoc, inv_mul_cancel_left]

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- A nonempty connected finite partial order with acyclic minimal-point graph and unsplit
overlaps is simply connected. -/
theorem simplyConnectedSpace_of_isAcyclic [Finite P] [Nonempty P] [PreconnectedSpace P]
    (hacyc : (minGraph P).IsAcyclic) (hover : OverlapsUnsplit P) : SimplyConnectedSpace P :=
  simplyConnectedSpace_of_cocyclesAreCoboundaries (cocyclesAreCoboundaries_of_isAcyclic hacyc hover)

/-- **Conjecture C1.** A finite partial order of covering dimension at most one with the
fixed-point property, in its upper set topology, is simply connected. -/
theorem simplyConnectedSpace_of_dimAtMostOne_of_fixedPoint [Finite P] [DimAtMostOneSpace P]
    [hF : FixedPointProperty P] : SimplyConnectedSpace P := by
  have hdim := dimAtMostOneSpace_iff.mp (inferInstance : DimAtMostOneSpace P)
  have h := fixedPointProperty_iff.mp hF
  have : Nonempty P := ⟨(hF.out id continuous_id).choose⟩
  have : PreconnectedSpace P := UpperBound.preconnectedSpace_of_fixedPointProperty P
  exact simplyConnectedSpace_of_isAcyclic (minGraph_isAcyclic_of_orderFixedPointProperty hdim h)
    fun _ _ hm hn hmn C hC hCup hCdown hne b hmb hnb ↦
      mem_of_orderFixedPointProperty hdim h hm hn hmn hC hCup hCdown hne hmb hnb

/-- The exclusion rule from conjecture C1: covering dimension at most one and the fixed-point
property force simple connectivity. -/
def dimAtMostOneFixedPointSimplyConnected : ExclusionRule.{u} True where
  name := "A finite T₀ space of covering dimension at most one with the fixed-point property \
    is simply connected"
  premises := [(.dimAtMostOne, true), (.fixedPointProperty, true)]
  conclusion := (.simplyConnected, true)
  sound := by
    intro X _ _ _ _ hp
    let _ := specializationOrder X
    have := TopologyByExample.FiniteT0.isUpperSet_specializationOrder X
    have : DimAtMostOneSpace X := hp (.dimAtMostOne, true) (by simp)
    have : FixedPointProperty X := hp (.fixedPointProperty, true) (by simp)
    exact simplyConnectedSpace_of_dimAtMostOne_of_fixedPoint

end TopologyByExample.FinitePoset
