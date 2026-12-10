/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0932.Levels
public import TopologyByExample.OpenProblems.Solutions.TbeOp0932.WhitneySize
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic

/-!
# Simultaneous diameter inequalities

Two rational thresholds select a compact family of nested pairs of subcontinua. For a
continuous family of candidate diameters, strict inequality on this whole compact family
defines an open condition on the parameter. An intermediate Whitney level reduces density
to a perturbation separating members inside one fiber from continua meeting several fibers.
The Baire category theorem imposes all the inequalities at once.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

variable {X D : Type*} [MetricSpace X] [MetricSpace D]

private def pairs (w : NonemptyCompacts X → ℝ) (a b : ℝ) :
    Set (NonemptyCompacts X × NonemptyCompacts X) :=
  {p | (IsConnected (p.1 : Set X) ∧ IsConnected (p.2 : Set X)) ∧
    p.1 ≤ p.2 ∧ w p.1 ≤ a ∧ b ≤ w p.2}

private theorem pairs_closed (w : NonemptyCompacts X → ℝ) (hw : Continuous w) (a b : ℝ) :
    IsClosed (pairs w a b) :=
  ((isClosed_connected_compacts.preimage continuous_fst).inter
    (isClosed_connected_compacts.preimage continuous_snd)).inter
      ((isClosed_le continuous_fst continuous_snd).inter
        ((isClosed_le (hw.comp continuous_fst) continuous_const).inter
          (isClosed_le continuous_const (hw.comp continuous_snd))))

variable [CompactSpace X]

private theorem isOpen_separating_parameters (f : D → NonemptyCompacts X → ℝ)
    (hf : Continuous (fun p : D × NonemptyCompacts X ↦ f p.1 p.2))
    (w : NonemptyCompacts X → ℝ) (hw : Continuous w) (a b : ℝ) :
    IsOpen {d | ∀ p ∈ pairs w a b, f d p.1 < f d p.2} := by
  let bad : Set (D × (NonemptyCompacts X × NonemptyCompacts X)) :=
    Prod.snd ⁻¹' pairs w a b ∩ {z | f z.1 z.2.2 ≤ f z.1 z.2.1}
  have hbad : IsClosed bad := ((pairs_closed w hw a b).preimage continuous_snd).inter
    (isClosed_le (hf.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd)))
      (hf.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))))
  convert (isClosedMap_fst_of_compactSpace bad hbad).isOpen_compl using 1
  ext d
  constructor
  · rintro hd ⟨⟨_, p⟩, ⟨hp, hle⟩, rfl⟩
    exact (hd p hp).not_ge hle
  · intro hd p hp
    exact lt_of_not_ge fun h ↦ hd ⟨(d, p), ⟨hp, h⟩, rfl⟩

variable [ConnectedSpace X] [BaireSpace D] [Nonempty D]

/-- In a Baire space of continuous candidate diameters, the ability to separate continua
on opposite sides of a single continuous decomposition gives one parameter separating all
properly nested pairs of subcontinua. -/
theorem exists_strict_parameter (hnest : HasNestedSubcontinua X)
    (f : D → NonemptyCompacts X → ℝ)
    (hf : Continuous (fun p : D × NonemptyCompacts X ↦ f p.1 p.2))
    (improve : ∀ (d : D) {ε : ℝ}, 0 < ε → ∀ q : X → NonemptyCompacts X,
      Continuous q → (∀ x, x ∈ q x) → (∀ x z, z ∈ q x → q z = q x) →
      ∃ d' : D, dist d' d < ε ∧ ∀ A B : NonemptyCompacts X,
        IsConnected (B : Set X) → A ≤ B → (∀ x ∈ A, ∀ y ∈ A, q x = q y) →
        (∀ y ∈ B, q y ≤ B) → (∃ x ∈ B, ∃ y ∈ B, q x ≠ q y) → f d' A < f d' B) :
    ∃ d : D, ∀ A B : NonemptyCompacts X, IsConnected (A : Set X) →
      IsConnected (B : Set X) → A < B → f d A < f d B := by
  obtain ⟨w, hw, hzero, hpos, hm⟩ := exists_whitney_size X
  let I := {p : ℚ × ℚ // 0 ≤ (p.1 : ℝ) ∧ (p.1 : ℝ) < p.2 ∧ (p.2 : ℝ) ≤ w ⊤}
  let U (i : I) := {d | ∀ p ∈ pairs w i.val.1 i.val.2, f d p.1 < f d p.2}
  have hopen (i : I) : IsOpen (U i) := isOpen_separating_parameters f hf w hw _ _
  have hdense (i : I) : Dense (U i) := by
    rcases i with ⟨⟨a, b⟩, ha, hab, hb⟩
    let t : ℝ := ((a : ℝ) + b) / 2
    have hat : (a : ℝ) < t := by dsimp [t]; linarith
    have htb : t < (b : ℝ) := by dsimp [t]; linarith
    obtain ⟨q, hq, hpoint⟩ := exists_continuous_level hnest w hw hm hzero
      (ha.trans_lt hat) (htb.trans_le hb)
    have hfib (x z : X) (hz : z ∈ q x) : q z = q x :=
      level_unique hnest hm (hpoint z).2.1 (hpoint x).2.1 ⟨z, (hpoint z).1, hz⟩
        ((hpoint z).2.2.trans (hpoint x).2.2.symm)
    apply Metric.dense_iff.mpr
    intro d ε hε
    obtain ⟨d', hd', hs⟩ := improve d hε q hq (fun x ↦ (hpoint x).1) hfib
    refine ⟨d', hd', ?_⟩
    rintro ⟨A, B⟩ ⟨⟨hA, hB⟩, hAB, hAa, hbB⟩
    have below (x : X) (hx : x ∈ A) : A ≤ q x := by
      have hc : A ≤ q x ∨ q x ≤ A := hnest A (q x) A.isCompact hA.2 (q x).isCompact
        (hpoint x).2.1.2 ⟨x, hx, (hpoint x).1⟩
      exact hc.resolve_right fun h ↦ hat.not_ge
        ((hpoint x).2.2.symm.trans_le ((hm.monotone h).trans hAa))
    have above (x : X) : ¬ B ≤ q x := fun h ↦ htb.not_ge
      (hbB.trans ((hm.monotone h).trans_eq (hpoint x).2.2))
    apply hs A B hB hAB
    · exact fun x hx y hy ↦ (hfib x y (below x hx hy)).symm
    · intro y hy
      have hc : q y ≤ B ∨ B ≤ q y := hnest (q y) B (q y).isCompact (hpoint y).2.1.2
        B.isCompact hB.2 ⟨y, (hpoint y).1, hy⟩
      exact hc.resolve_right (above y)
    · obtain ⟨x, hx⟩ := B.nonempty
      obtain ⟨y, hy, hy'⟩ := Set.not_subset.mp (show ¬ (B : Set X) ⊆ q x from above x)
      exact ⟨x, hx, y, hy, fun heq ↦ hy' (heq ▸ (hpoint y).1)⟩
  obtain ⟨d, hd⟩ := (dense_iInter_of_isOpen hopen hdense).nonempty
  refine ⟨d, fun A B hA hB hAB ↦ ?_⟩
  obtain ⟨a, hAa, haB⟩ := exists_rat_btwn (hm hAB)
  obtain ⟨b, hab, hbB⟩ := exists_rat_btwn haB
  let i : I := ⟨(a, b), (hpos A).trans hAa.le, hab, hbB.le.trans (hm.monotone le_top)⟩
  exact (mem_iInter.mp hd i) (A, B) ⟨⟨hA, hB⟩, hAB.le, hAa.le, hbB.le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0932
