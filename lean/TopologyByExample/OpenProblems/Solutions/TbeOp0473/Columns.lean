/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0473.Basic
public import TopologyByExample.OpenProblems.Solutions.TbeOp0326.Blocks
public import TopologyByExample.Spaces.MooreLSpace.Walks
public import TopologyByExample.Spaces.MooreLSpace.Oscillation
import TopologyByExample.OpenProblems.Solutions.TbeOp0326.Color

/-!
# Countable levels for columns of oscillation counts

We adapt the countable-levels argument of Justin Tatch Moore's *A solution to the L space
problem and related ZFC constructions* to the integer oscillation count. At zero we keep
the count itself, since no bound on the trace there follows from the abstract axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open Set Topology MooreLSpace TbeOp0326

open Order

/-- Ignore the trace at zero. Its oscillation count will be recorded separately. -/
def cutTrace (L : Ω → Ω → Finset Ω) (α β : Ω) : Finset Ω :=
  if ⊥ < α then L α β else ∅

private theorem tail_trace {L : Ω → Ω → Finset Ω} (hL : LowerTraceAxioms L)
    {δ β : Ω} (hδ : ⊥ < δ) (hβ : δ ≤ β) :
    ∃ γ < δ, ∀ α, γ < α → α < δ → cutTrace L α β = L α δ ∪ L δ β := by
  by_cases hl : IsSuccLimit δ
  · obtain ⟨θ, hθ, ht⟩ := exists_gt_of_finite hl (L δ β).finite_toSet (hL.lt δ β hδ)
    obtain ⟨γ, hγ, hg⟩ := hL.limit δ hl θ hθ
    refine ⟨γ, hγ, fun α ha hd ↦ ?_⟩
    rw [cutTrace, ite_eq_left (bot_le.trans_lt ha)]
    exact hL.concat _ _ _ hd.le hβ fun x hx y hy ↦
      (ht x hx).trans (hg α ha hd y hy)
  have hp : ¬IsSuccPrelimit δ :=
    fun h ↦ hl (isSuccLimit_iff_of_orderBot.mpr ⟨hδ.ne', h⟩)
  obtain ⟨γ, hγ⟩ := not_isSuccPrelimit_iff.mp hp
  exact ⟨γ, hγ.1, fun _ ha hd ↦ (hγ.2 ha hd).elim⟩

/-- At a limit, the tail of the column is determined by a single finite trace.
The same formula works at a successor with an empty tail. -/
theorem countableColumns_cutTrace {L : Ω → Ω → Finset Ω} (hL : LowerTraceAxioms L) :
    CountableColumns (cutTrace L) := by
  intro δ
  induction δ using WellFoundedLT.induction with
  | ind δ ih =>
    by_cases hδ : ⊥ < δ
    · let C := fun (θ β : Ω) (α : Iio θ) ↦ cutTrace L α β
      let A := {s : Finset Ω | ∀ x ∈ s, x < δ}
      let join (γ : Ω) (u : (Iio γ → Finset Ω) × Finset Ω × Finset Ω)
          (α : Iio δ) : Finset Ω :=
        if h : α.val < γ then u.1 ⟨α, h⟩
        else if α.val = γ then u.2.1 else L α δ ∪ u.2.2
      have hA : A.Countable := countable_finset_lt δ
      refine (((OmegaOne.countable_Iio δ).image (C δ)).union
        ((OmegaOne.countable_Iio δ).biUnion fun γ hγ ↦
          ((ih γ hγ).prod (hA.prod hA)).image (join γ))).mono ?_
      rintro _ ⟨β, rfl⟩
      rcases lt_or_ge β δ with hb | hb
      · exact Or.inl ⟨β, hb, rfl⟩
      obtain ⟨γ, hγ, ht⟩ := tail_trace hL hδ hb
      refine Or.inr (mem_biUnion (x := γ) hγ
        ⟨(C γ β, cutTrace L γ β, L δ β), ⟨⟨β, rfl⟩, ?_, hL.lt δ β hδ⟩, ?_⟩)
      · intro x hx
        by_cases hg : ⊥ < γ
        · rw [cutTrace, ite_eq_left hg] at hx
          exact (hL.lt γ β hg _ hx).trans hγ
        simp only [cutTrace, ite_eq_right hg, Finset.notMem_empty] at hx
      funext α
      rcases lt_trichotomy α.val γ with ha | ha | ha
      · simp only [join, dite_eq_left ha, C]
      · simp only [join, ha, lt_self_iff_false, ↓reduceDIte, ↓reduceIte]
      · simp only [join, dite_eq_right ha.not_gt, ite_eq_right ha.ne']
        exact (ht α ha α.property).symm
    · apply Set.Subsingleton.countable
      exact fun _ _ _ _ ↦ funext fun α ↦ (hδ (bot_le.trans_lt α.property)).elim

/-- The oscillations inherit countably many column restrictions from the traces and
the coherent sequence. -/
theorem countableColumns_osc {L : Ω → Ω → Finset Ω} {e : Ω → Ω → ℕ}
    (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    CountableColumns (osc e L) := by
  intro δ
  let build (u : (Iio δ → Finset Ω) × (Ω → ℕ) × ℕ) (α : Iio δ) :=
    if ⊥ < α.val then oscList (e α) u.2.1 ((u.1 α).sort (· ≤ ·)) else u.2.2
  refine (((countableColumns_cutTrace hL δ).prod
    ((countable_range_restr he δ).prod (countable_univ (α := ℕ)))).image build).mono ?_
  rintro _ ⟨β, rfl⟩
  refine ⟨((fun α ↦ cutTrace L α β), restr e δ β, osc e L ⊥ β),
    ⟨⟨β, rfl⟩, ⟨β, rfl⟩, mem_univ _⟩, ?_⟩
  funext α
  by_cases ha : ⊥ < α.val
  · simp only [build, ite_eq_left ha, cutTrace, osc]
    refine oscList_congr (fun _ _ ↦ rfl) fun x hx ↦ ?_
    exact ite_eq_left ((hL.lt _ _ ha _ (by simpa using hx)).trans α.property)
  simp only [build, ite_eq_right ha, show α.val = ⊥ from le_bot_iff.mp (not_lt.mp ha)]

/-- The same coloring of pairs has the block and the countable column properties. -/
theorem exists_oscillation : ∃ o, BlockOsc o ∧ CountableColumns o :=
  ⟨_, blockOsc_of _ _ coherentFTO_coherentSeq lowerTraceAxioms,
    countableColumns_osc coherentFTO_coherentSeq lowerTraceAxioms⟩

/-- Color all columns by the number of the selected test. The lookup table for
arbitrary patterns on a finite set of columns is unnecessary here. -/
theorem exists_coloring :
    ∃ (d : Ω → ℕ) (c : Ω → Ω → Color), RowConstant d c ∧ CountableColumns c := by
  obtain ⟨o, ho, hcount⟩ := exists_oscillation
  obtain ⟨d, ψ, hd, hψ⟩ := exists_rowTests ho
  obtain ⟨p, hp⟩ := exists_surjective_nat Color
  refine ⟨d, fun α β ↦ p (ψ α (o α β)), ⟨hd, ?_⟩, ?_⟩
  · intro k l _ _ A B hA hB ha _ hdeg M
    choose t ht using fun i ↦ hp (M i)
    obtain ⟨a, h₁, b, h₂, hlt, ht'⟩ := hψ k l A B hA hB ha hdeg t
    exact ⟨a, h₁, b, h₂, hlt, fun i j ↦ (congrArg p (ht' i j)).trans (ht i)⟩
  · intro δ
    refine ((hcount δ).image (fun u (α : Iio δ) ↦ p (ψ α (u α)))).mono ?_
    rintro _ ⟨β, rfl⟩
    exact ⟨_, ⟨β, rfl⟩, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0473
