/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Efimov
public import TopologyByExample.OpenProblems.Resolved.EfimovSimple
import Mathlib.Order.Prod.Lex.Basic

/-!
# The Dow–Shelah space as an inverse limit of simple extensions

The space of branches of the tree of Dow and Shelah (*An Efimov space from Martin's Axiom*) is the
limit of a continuous inverse system of two-point simple extensions which starts with a one-point
space. The sets `near t γ`, for the nodes of the tree, are added in an order which extends the order
of the tree. When the set of a node is added, only the class of the branches through this node is
split. So if the bounding number is the continuum, then such limits need not have nontrivial
convergent sequences.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CoherentEfimov

section Nodes

variable {Ω : Type} [LinearOrder Ω] [WellFoundedLT Ω] {h : Ω → Set Ω}

/-- The active nodes of the tree. A node is given by a stage and a branch through it which has the
value `false` from this stage on. -/
@[expose] def Node (h : Ω → Set Ω) : Type :=
  {n : Ω × Branches h // (∀ β, n.1 ≤ β → n.2.val β = false) ∧ Active h n.2.val n.1}

/-- The clopen set belonging to a node. -/
@[expose] def nodeSet (n : Node h) : Set (Branches h) := near n.val.2 n.val.1

/-- The initial part of a branch, continued by `false`. -/
@[expose] noncomputable def truncate (x : Branches h) (ε : Ω) : Branches h :=
  open Classical in
  ⟨fun β ↦ if β < ε then x.val β else false, fun α hα ↦ by
    have hα : (if α < ε then x.val α else false) = true := hα
    by_cases h1 : α < ε
    · rw [ite_eq_left h1] at hα
      exact (x.property α hα).congr fun β hβ ↦ (ite_eq_left (hβ.trans h1)).symm
    · rw [ite_eq_right h1] at hα
      exact absurd hα (by simp)⟩

theorem truncate_of_lt (x : Branches h) {ε β : Ω} (hβ : β < ε) : (truncate x ε).val β = x.val β :=
  ite_eq_left hβ

theorem truncate_of_le (x : Branches h) {ε β : Ω} (hβ : ε ≤ β) : (truncate x ε).val β = false :=
  ite_eq_right hβ.not_gt

/-- A branch through a node lies in its set if and only if it has the value `true` there. -/
theorem mem_near_truncate_iff (hb : Bounding Ω) {x z : Branches h} {ε : Ω} (hx : Active h x.val ε)
    (hz : ∀ β < ε, z.val β = x.val β) : z ∈ near (truncate x ε) ε ↔ z.val ε = true := by
  have hlive : Live h (truncate x ε).val ε := hx.2.congr fun β hβ ↦ (truncate_of_lt x hβ).symm
  constructor
  · rintro ⟨δ, hδ, h1⟩
    rcases ((hlive.good_and_splits hb).1.le_of_mem hδ).eq_or_lt with rfl | h2
    · have h3 := h1.1
      rw [truncate_of_le x le_rfl] at h3
      simpa using h3
    · exact absurd ((hz δ h2).trans (truncate_of_lt x h2).symm) h1.1
  · intro h1
    refine mem_near_self ⟨?_, fun β hβ ↦ (hz β hβ).trans (truncate_of_lt x hβ).symm⟩
    rw [truncate_of_le x le_rfl, h1]
    simp

/-- If an order of the nodes refines the order of their stages, then two branches which are first
separated by a node pass through this node. -/
theorem node_step (hb : Bounding Ω) [LinearOrder (Node h)]
    (hlt : ∀ m n : Node h, m.val.1 < n.val.1 → m < n) (n : Node h) (x y : Branches h)
    (hxy : ∀ m < n, x ∈ nodeSet m ↔ y ∈ nodeSet m) (hx : x ∈ nodeSet n) (hy : y ∉ nodeSet n) :
    ∀ m < n, x ∈ nodeSet m ↔ n.val.2 ∈ nodeSet m := by
  obtain ⟨⟨γ, t⟩, htf, htγ⟩ := n
  have hxt : ∀ β < γ, x.val β = t.val β := by
    by_contra! hne
    let P := {β | β < γ ∧ (x.val β ≠ t.val β ∨ y.val β ≠ t.val β)}
    have hP : P.Nonempty := hne.imp fun β hβ ↦ ⟨hβ.1, Or.inl hβ.2⟩
    let ε := wellFounded_lt.min P hP
    have hε : ε < γ ∧ (x.val ε ≠ t.val ε ∨ y.val ε ≠ t.val ε) := wellFounded_lt.min_mem P hP
    have hmin : ∀ β < ε, x.val β = t.val β ∧ y.val β = t.val β := by
      intro β hβ
      by_contra h1
      refine wellFounded_lt.not_lt_min P ⟨hβ.trans hε.1, ?_⟩ hβ
      tauto
    have hact : Active h t.val ε := by
      rcases hε.2 with h1 | h1
      · exact active_of_first (r := x) ⟨h1, fun β hβ ↦ (hmin β hβ).1⟩
      · exact active_of_first (r := y) ⟨h1, fun β hβ ↦ (hmin β hβ).2⟩
    let m : Node h := ⟨(ε, truncate t ε), fun β hβ ↦ truncate_of_le t hβ,
      hact.congr fun β hβ ↦ (truncate_of_lt t hβ).symm⟩
    have h1 : x.val ε = true ↔ y.val ε = true :=
      (mem_near_truncate_iff hb hact fun β hβ ↦ (hmin β hβ).1).symm.trans
        ((hxy m (hlt _ _ hε.1)).trans (mem_near_truncate_iff hb hact fun β hβ ↦ (hmin β hβ).2))
    have h2 : x.val ε = y.val ε := Bool.eq_iff_iff.mpr h1
    have h3 : First x.val t.val ε := ⟨hε.2.elim id fun h4 ↦ h2 ▸ h4, fun β hβ ↦ (hmin β hβ).1⟩
    have h4 : First y.val t.val ε := ⟨h2 ▸ h3.1, fun β hβ ↦ (hmin β hβ).2⟩
    obtain ⟨δ, hδ, h5⟩ := hx
    exact hy ⟨δ, hδ, h5.unique h3 ▸ h4⟩
  rintro ⟨⟨γ', t'⟩, htf', htγ'⟩ hm
  have hle : γ' ≤ γ := not_lt.mp fun h1 ↦ (hlt _ _ h1).asymm hm
  have hgood := (htγ'.2.good_and_splits hb).1
  change x ∈ near t' γ' ↔ t ∈ near t' γ'
  by_cases htt : t = t'
  · subst htt
    refine iff_of_false ?_ (not_mem_near_self t γ')
    rintro ⟨δ, hδ, h1⟩
    rcases (hgood.le_of_mem hδ).trans hle |>.eq_or_lt with h2 | h2
    · have h3 : γ' = γ := hle.antisymm (h2 ▸ hgood.le_of_mem hδ)
      subst h3
      exact hm.false
    · exact h1.1 (hxt δ h2)
  · obtain ⟨δ, hδ⟩ := exists_first (r := t.val) (t := t'.val) fun h1 ↦ htt (Subtype.ext h1)
    have hδγ : δ < γ := by
      by_contra! h1
      exact hδ.1 ((htf δ h1).trans (htf' δ (hle.trans h1)).symm)
    have hx' : First x.val t'.val δ := ⟨by rw [hxt δ hδγ]; exact hδ.1,
      fun β hβ ↦ (hxt β (hβ.trans hδγ)).trans (hδ.2 β hβ)⟩
    exact ⟨fun ⟨δ', h1, h2⟩ ↦ ⟨δ', h1, h2.unique hx' ▸ hδ⟩,
      fun ⟨δ', h1, h2⟩ ↦ ⟨δ', h1, h2.unique hδ ▸ hx'⟩⟩

/-- The sets of the nodes separate the branches. -/
theorem nodeSet_separates (hb : Bounding Ω) (x y : Branches h)
    (hxy : ∀ n : Node h, x ∈ nodeSet n ↔ y ∈ nodeSet n) : x = y := by
  by_contra hne
  obtain ⟨ε, hε⟩ := exists_first (r := x.val) (t := y.val) fun h1 ↦ hne (Subtype.ext h1)
  have hact := active_of_first hε
  let m : Node h := ⟨(ε, truncate y ε), fun β hβ ↦ truncate_of_le y hβ,
    hact.congr fun β hβ ↦ (truncate_of_lt y hβ).symm⟩
  have h1 : x.val ε = true ↔ y.val ε = true := (mem_near_truncate_iff hb hact hε.2).symm.trans
    ((hxy m).trans (mem_near_truncate_iff hb hact fun _ _ ↦ rfl))
  exact hε.1 (Bool.eq_iff_iff.mpr h1)

/-- The nodes have a well-order which refines the order of their stages. -/
theorem exists_node_order (h : Ω → Set Ω) : ∃ (_ : LinearOrder (Node h)),
    WellFoundedLT (Node h) ∧ ∀ m n : Node h, m.val.1 < n.val.1 → m < n := by
  classical
  let _ : LinearOrder (Branches h) := linearOrderOfSTO WellOrderingRel
  have : WellFoundedLT (Branches h) := ⟨WellOrderingRel.isWellOrder.wf.apply⟩
  let f : Node h → Ω ×ₗ Branches h := fun n ↦ toLex n.val
  have hf : Injective f := fun m n hmn ↦ Subtype.ext (toLex.injective hmn)
  let L : LinearOrder (Node h) := LinearOrder.lift' f hf
  refine ⟨L, ⟨(InvImage.wf f wellFounded_lt).apply⟩, fun m n hmn ↦ ?_⟩
  exact Prod.Lex.toLex_lt_toLex.mpr (Or.inl hmn)

end Nodes

/-- TBE-OP-0583: if Martin's axiom holds at `ℵ₁` and the continuum is `ℵ₂`, then there is an
infinite limit of a continuous inverse system of two-point simple extensions without nontrivial
convergent sequences. -/
theorem op0583 (h : SetTheory.MartinsAxiomKappa (aleph 1) ∧ (𝔠 : Cardinal.{0}) = aleph 2) :
    ¬ Opit2Ch18To37.HartSimpleInverseLimitConvergentSequence := by
  intro H
  have hMA := Forcing.martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2 h
  obtain ⟨Ω, _, _, h, hb, hinf, hseq⟩ := exists_branches (boundingNumber_eq_of_martinsAxiom hMA.1)
  obtain ⟨_, hwf, hlt⟩ := exists_node_order h
  have := compactSpace_branches hb h
  have := t2Space_branches h
  exact hseq (hasNontrivialConvergentSequence_of_simple (A := nodeSet (h := h))
    (fun n ↦ isClopen_near n.property.2.2) (nodeSet_separates hb)
    (fun n ↦ ⟨n.val.2, node_step hb hlt n⟩) H)

end TopologyByExample.OpenProblems.Resolved.CoherentEfimov
