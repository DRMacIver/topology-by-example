/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.GluedHeights.Supremum
public import TopologyByExample.OpenProblems.Resolved.GluedHeights.Successor
import Mathlib.Tactic

/-!
# All locally compact scattered heights below the third uncountable ordinal

Under Martin’s axiom at ℵ₁, compactifying countable sums at successor
steps and identifying isolated points at limit steps realizes every
positive height below ω₃ while keeping exactly ℵ₁ isolated points.

The construction follows I. Juhász, S. Shelah, L. Soukup and Z. Szentmiklóssy (*A tall space
with a small bottom*, Proc. Amer. Math. Soc. 131 (2003) 1907–1916, Theorem 2.20). They glue
along an almost disjoint family on `ω` and obtain all heights below `(2^ℵ₀)⁺` with countably
many isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GluedHeights

open Set Filter Topology
open Cardinal hiding univ

open SetTheory

theorem size_below {α : Ordinal.{0}} (h : α < Ordinal.omega 3) :
    #α.ToType ≤ Order.succ ℵ₁ := by
  have he : (Order.succ (Order.succ (ℵ₁ : Cardinal.{0}))).ord = Ordinal.omega 3 := by
    rw [succ_aleph, succ_aleph, ord_aleph]
    norm_num
  rw [← he, lt_ord] at h
  rw [mk_toType]
  exact Order.le_of_lt_succ h

theorem heights (hMA : MartinsAxiomKappa ℵ₁) (α : Ordinal.{0}) (hp : 0 < α)
    (ha : α < Ordinal.omega 3) : Nonempty (Example α) := by
  induction α using Ordinal.limitRecOn with
  | zero => exact (lt_irrefl _ hp).elim
  | add_one α ih =>
    rcases eq_or_ne α 0 with h | h
    · subst α
      rw [zero_add]
      refine supreme hMA (I := Empty) (by simp) (fun _ ↦ 0) (fun i ↦ i.elim)
        zero_lt_one (fun _ ↦ zero_le) ?_
      intro γ hγ hγ'
      have h : γ < Order.succ 0 := by simpa only [Order.succ_eq_add_one, zero_add] using hγ
      exact False.elim (hγ'.not_ge (Order.le_of_lt_succ h))
    have hα := pos_of_ne_zero h
    obtain ⟨P⟩ := ih hα ((Order.lt_succ α).trans ha)
    exact successor P hα
  | limit α hl ih =>
    let a (i : α.ToType) := (Ordinal.ToType.mk.symm i).val + 1
    have hs (i) : a i < α := hl.succ_lt (Ordinal.ToType.mk.symm i).property
    have hn (i) := ih (a i) (hs i) (show 0 < a i from
      (zero_le.trans_lt (Order.lt_succ _))) ((hs i).trans ha)
    refine supreme hMA (size_below ha) a (fun i ↦ (hn i).some)
      hp (fun i ↦ (hs i).le) ?_
    intro γ hγ _
    refine ⟨Ordinal.ToType.mk ⟨γ, hγ⟩, ?_⟩
    simp [a]

/-- TBE-OP-2539, the positive consistency direction. -/
theorem op2539 (hMA : MartinsAxiomKappa ℵ₁) :
    CardinalInvariantsAndPartitions.LcsSpaceAlephOneIsolatedEveryHeightLtOmegaThreeZfc := by
  intro α hp ha
  obtain ⟨P⟩ := heights hMA α hp ha
  refine ⟨P.X, inferInstance, inferInstance, inferInstance, ?_, P.size, P.stop, P.alive⟩
  refine ⟨fun S hs ↦ subset_empty_iff.mp fun x hx ↦ P.stop.subset ?_⟩
  exact iteratedDerivedSet_mono (subset_univ S) α
    ((iteratedDerivedSet_constant_iff_preperfect.mp hs α).symm.subset hx)

end TopologyByExample.OpenProblems.Resolved.GluedHeights
