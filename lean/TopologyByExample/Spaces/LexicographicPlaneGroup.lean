/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.LeftRightNhds
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The lexicographic plane

The lexicographic plane `ℝ ×ₗ ℝ` (`RDisc ×ₗ ℝ`, with the first coordinate discrete), equipped with
the order topology of the lexicographic linear order, is:
* **Linearly orderable** by construction.
* **A topological group** under coordinatewise addition `(x₁, y₁) + (x₂, y₂) = (x₁ + x₂, y₁ + y₂)`:
  the lexicographic order topology coincides with `Discrete ℝ × Euclidean ℝ`, since every open
  interval `((x, a), (x, b))` is `{x} × (a, b)`.
* **Without a countable dispersion set:** for any countable `D ⊆ ℝ × ℝ`, there exists `x ∈ ℝ`
  with `{x} × ℝ ⊆ Dᶜ`, and `{x} × ℝ` is a nontrivial connected subset of `Dᶜ`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LexicographicPlane

/-- A copy of `ℝ` with the discrete topology and the usual linear order. -/
public structure RDisc where
  /-- The underlying real number. -/
  val : ℝ

public noncomputable instance : LinearOrder RDisc := LinearOrder.lift' RDisc.val fun _ _ h ↦ by
  cases ‹RDisc›; cases ‹RDisc›; congr

public instance : TopologicalSpace RDisc := ⊥

public instance : DiscreteTopology RDisc := ⟨rfl⟩

/-- The lexicographic plane `ℝ_discrete ×ₗ ℝ` as a type with the lexicographic order. -/
public abbrev X : Type := RDisc ×ₗ ℝ

/-- The product topology `Discrete ℝ × Euclidean ℝ` on `RDisc ×ₗ ℝ`. -/
public instance productTopology : TopologicalSpace X :=
  inferInstanceAs (TopologicalSpace (RDisc × ℝ))

/-- The product topology `Discrete ℝ × Euclidean ℝ` has the same open sets as the lexicographic
order topology. -/
public theorem isOpen_iff_lexOrder (U : Set X) :
    @IsOpen X productTopology U ↔ @IsOpen X (Preorder.topology X) U := by
  have hOrd : @OrderTopology X (Preorder.topology X) _ :=
    @OrderTopology.mk X (Preorder.topology X) _ rfl
  constructor
  · intro hU
    rw [@isOpen_iff_forall_mem_open X (Preorder.topology X)]
    intro p hpU
    have hcont : Continuous (fun y : ℝ ↦ (toLex ((ofLex p).1, y) : X)) :=
      show Continuous (fun y : ℝ ↦ ((ofLex p).1, y)) from
        continuous_const.prodMk continuous_id
    have hslice_open : IsOpen {y : ℝ | toLex ((ofLex p).1, y) ∈ U} :=
      hU.preimage hcont
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hslice_open (ofLex p).2 (by simpa using hpU)
    have hOC : @OrderClosedTopology X (Preorder.topology X) _ :=
      @OrderTopology.to_orderClosedTopology X (Preorder.topology X) _ hOrd
    refine ⟨Ioo (toLex ((ofLex p).1, (ofLex p).2 - ε)) (toLex ((ofLex p).1, (ofLex p).2 + ε)),
      ?_, @isOpen_Ioo X (Preorder.topology X) _ hOC _ _, ?_⟩
    · intro q hq
      have h1_ge : (ofLex p).1 ≤ (ofLex q).1 := by
        rcases Prod.Lex.lt_iff.1 hq.1 with h | ⟨h, _⟩ <;> exact h.le
      have h1_le : (ofLex q).1 ≤ (ofLex p).1 := by
        rcases Prod.Lex.lt_iff.1 hq.2 with h | ⟨h, _⟩ <;> exact h.le
      have h1_eq : (ofLex q).1 = (ofLex p).1 := le_antisymm h1_le h1_ge
      have h2_gt : (ofLex p).2 - ε < (ofLex q).2 := by
        rcases Prod.Lex.lt_iff.1 hq.1 with h | ⟨_, h⟩
        · exact absurd h1_eq h.ne'
        · exact h
      have h2_lt : (ofLex q).2 < (ofLex p).2 + ε := by
        rcases Prod.Lex.lt_iff.1 hq.2 with h | ⟨_, h⟩
        · exact absurd h1_eq h.ne
        · exact h
      have hq_mem : (ofLex q).2 ∈ Metric.ball (ofLex p).2 ε := by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        exact ⟨by linarith, by linarith⟩
      have hq_eq : q = toLex ((ofLex p).1, (ofLex q).2) := by
        cases q; exact congrArg toLex (Prod.ext h1_eq rfl)
      rw [hq_eq]
      exact hball hq_mem
    · refine ⟨Prod.Lex.lt_iff.2 (Or.inr ⟨rfl, ?_⟩), Prod.Lex.lt_iff.2 (Or.inr ⟨rfl, ?_⟩)⟩
      · change (ofLex p).2 - ε < (ofLex p).2; linarith
      · change (ofLex p).2 < (ofLex p).2 + ε; linarith
  · intro hU
    have hle : productTopology ≤ Preorder.topology X := by
      rw [hOrd.topology_eq_generate_intervals]
      refine le_generateFrom ?_
      rintro S ⟨a, rfl | rfl⟩
      · have hEq : Ioi a =
            ofLex ⁻¹' ((Ioi (ofLex a).1 ×ˢ univ) ∪ ({(ofLex a).1} ×ˢ Ioi (ofLex a).2)) := by
          ext q
          simp only [mem_Ioi, Prod.Lex.lt_iff, mem_preimage, mem_union, mem_prod, mem_univ,
            and_true, mem_singleton_iff]
          constructor
          · rintro (h | ⟨h1, h2⟩)
            · exact Or.inl h
            · exact Or.inr ⟨h1.symm, h2⟩
          · rintro (h | ⟨h1, h2⟩)
            · exact Or.inl h
            · exact Or.inr ⟨h1.symm, h2⟩
        rw [hEq]
        exact ((isOpen_discrete _).prod isOpen_univ).union ((isOpen_discrete _).prod isOpen_Ioi)
      · have hEq : Iio a =
            ofLex ⁻¹' ((Iio (ofLex a).1 ×ˢ univ) ∪ ({(ofLex a).1} ×ˢ Iio (ofLex a).2)) := by
          ext q
          simp only [mem_Iio, Prod.Lex.lt_iff, mem_preimage, mem_union, mem_prod, mem_univ,
            and_true, mem_singleton_iff]
        rw [hEq]
        exact ((isOpen_discrete _).prod isOpen_univ).union ((isOpen_discrete _).prod isOpen_Iio)
    exact hle U hU

/-- The product topology is the order topology of the lexicographic order. -/
public theorem topEq : productTopology = Preorder.topology X :=
  TopologicalSpace.ext_iff.2 isOpen_iff_lexOrder

/-- The lexicographic plane is linearly orderable. -/
public theorem linearlyOrderable_X : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  ⟨inferInstance, ⟨topEq⟩⟩

/-- The lexicographic plane is a topological group under coordinatewise addition. -/
public theorem admitsTopologicalGroupStructure_X : AdmitsTopologicalGroupStructure X := by
  let e : X ≃ Multiplicative (ℝ × ℝ) :=
    { toFun := fun p ↦ Multiplicative.ofAdd ((ofLex p).1.val, (ofLex p).2)
      invFun := fun q ↦ toLex (⟨(Multiplicative.toAdd q).1⟩, (Multiplicative.toAdd q).2)
      left_inv := fun ⟨⟨_⟩, _⟩ ↦ rfl
      right_inv := fun ⟨_, _⟩ ↦ rfl }
  let G : Group X := e.group
  refine ⟨G, ?_⟩
  let _ : Group X := G
  have hfst : Continuous (fun p : X ↦ (ofLex p).1) := continuous_fst
  have hsnd : Continuous (fun p : X ↦ (ofLex p).2) := continuous_snd
  refine { continuous_mul := ?_, continuous_inv := ?_ }
  · have hf1 :
        Continuous (fun pq : X × X ↦ (⟨(ofLex pq.1).1.val + (ofLex pq.2).1.val⟩ : RDisc)) :=
      (continuous_of_discreteTopology
        (f := fun ab : RDisc × RDisc ↦ (⟨ab.1.val + ab.2.val⟩ : RDisc))).comp
        ((hfst.comp continuous_fst).prodMk (hfst.comp continuous_snd))
    have hf2 : Continuous (fun pq : X × X ↦ (ofLex pq.1).2 + (ofLex pq.2).2) :=
      (hsnd.comp continuous_fst).add (hsnd.comp continuous_snd)
    exact hf1.prodMk hf2
  · have hi1 : Continuous (fun p : X ↦ (⟨-(ofLex p).1.val⟩ : RDisc)) :=
      (continuous_of_discreteTopology (f := fun a : RDisc ↦ (⟨-a.val⟩ : RDisc))).comp hfst
    have hi2 : Continuous (fun p : X ↦ -(ofLex p).2) := hsnd.neg
    exact hi1.prodMk hi2

/-- The lexicographic plane has no countable dispersion set. -/
public theorem not_hasCountableDispersionSet_X : ¬ HasCountableDispersionSet X := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hfst_cnt : ((fun p : X ↦ (ofLex p).1.val) '' D).Countable := hDcnt.image _
  have hnot_univ : ((fun p : X ↦ (ofLex p).1.val) '' D) ≠ univ := fun h ↦
    Cardinal.not_countable_real (h ▸ hfst_cnt)
  obtain ⟨x, hx⟩ : ∃ x : ℝ, x ∉ (fun p : X ↦ (ofLex p).1.val) '' D := by
    by_contra h
    push Not at h
    exact hnot_univ (eq_univ_of_forall h)
  let f : ℝ → X := fun y ↦ toLex (⟨x⟩, y)
  have hf_cont : Continuous f :=
    show Continuous (fun y : ℝ ↦ ((⟨x⟩ : RDisc), y)) from continuous_const.prodMk continuous_id
  have hrange_sub : range f ⊆ Dᶜ := by
    rintro _ ⟨y, rfl⟩ hyD
    exact hx ⟨toLex (⟨x⟩, y), hyD, rfl⟩
  have hsub := hDtd (range f) hrange_sub (isPreconnected_range hf_cont)
  have h01 : toLex ((⟨x⟩ : RDisc), (0 : ℝ)) = toLex ((⟨x⟩ : RDisc), (1 : ℝ)) :=
    hsub ⟨0, rfl⟩ ⟨1, rfl⟩
  exact zero_ne_one (congrArg (fun p : X ↦ (ofLex p).2) h01)

/-- The lexicographic plane has more than one point. -/
instance : Nontrivial X := ⟨⟨toLex (⟨0⟩, 0), toLex (⟨0⟩, 1), by simp⟩⟩

end TopologyByExample.LexicographicPlane
