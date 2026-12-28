/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Generic
public import TopologyByExample.Forcing.Cichon.Preparation.Restriction

/-!
# The filter read off at a coordinate

A one-coordinate assignment defines the event that its label belongs to the
generic filter. When a local strengthening is available on a dense family of
predecessors, splice one of these predecessors into the current assignment and
change that one label. This proves the genericity condition for each stage,
even in the presence of later coordinates depending on it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Preparation.Engine

open Assignment

variable {I L : Type*} [Zero L] {d : Layout I} {E : Engine d L}
variable {s t : Window d} {p q : Assignment I L} {i : I}

theorem basic_inf_le {a b : E.Val s}
    (h : ∀ q, E.Le s q p → E.basic s q ≤ a → E.basic s q ≤ b) :
    E.basic s p ⊓ a ≤ b := by
  refine RO.le_iff.mpr fun r hr => RO.mem_of_dense fun z hz => ?_
  obtain ⟨q, hq, hqp⟩ := RO.mem_principal_iff.mp (RO.mem_inf.mp hr).1 z hz
  exact ⟨q, hq, basic_le.mp (h q hqp
    (basic_le.mpr (RO.mem_of_le (le_trans hq hz) (RO.mem_inf.mp hr).2)))⟩

theorem Le.rel (h : E.Le s p q) (hi : i ∈ s) :
    E.basic (d.before i) p ≤ (E.atStep i).rel (p i) (q i) :=
  basic_le.mpr (h.test hi)

theorem put_le_off (p : Assignment I L) (hi : i ∉ s) (a : L) : E.Le s (p.put i a) p :=
  le_of_eqOn fun j hj => put_of_ne p (show j ≠ i from fun hji => hi (hji ▸ hj)) a

theorem put_le_of_rel {a : L} (h : E.basic (d.before i) p ≤ (E.atStep i).rel a (p i)) :
    E.Le s (p.put i a) p := by
  refine le_of_test fun j _ => basic_le.mp ?_
  by_cases hj : j = i
  · subst j
    rw [put_at]
    exact (put_le_off p (d.not_before i) a).basic.trans h
  · rw [put_of_ne p hj, Step.refl]
    exact le_top

/-- A local dense refinement above a given predecessor condition. -/
theorem refine_label {D : L → E.Val (d.before i)}
    (h : E.basic (d.before i) p ≤ ⨆ a, (E.atStep i).rel a (p i) ⊓ D a) :
    ∃ q, E.Le s q p ∧ E.basic (d.before i) q ≤ D (q i) := by
  obtain ⟨r, hr, a, ha⟩ := basic_iSup.mp h p (Le.refl _ _)
  let z := splice (d.before i) r p
  have hz : E.Le (d.before i) z r := splice_le_left _ _ _
  have hzp : E.Le s z p := splice_mono hr
  have hzi : z i = p i := splice_out r p (d.not_before i)
  refine ⟨z.put i a, Le.trans (put_le_of_rel ?_) hzp, ?_⟩
  · rw [hzi]
    exact hz.basic.trans (ha.trans inf_le_left)
  · rw [put_at]
    exact ((put_le_off z (d.not_before i) a).trans hz).basic.trans (ha.trans inf_le_right)

variable (E)

/-- The event that label a belongs to the filter at i. -/
def cell (s : Window d) (i : I) (a : L) : E.Val s := E.basic s ((0 : Assignment I L).put i a)

theorem basic_le_cell (s : Window d) (i : I) (p : Assignment I L) :
    E.basic s p ≤ E.cell s i (p i) := by
  apply Le.basic
  refine le_of_part fun j _ hj => ?_
  by_cases h : j = i
  · subst j
    rw [put_at]
  · exact (hj (put_of_ne _ h _)).elim

theorem emb_cell (h : s ≤ t) (hi : i ∈ s) (a : L) :
    E.emb h (E.cell s i a) = E.cell t i a := by
  rw [cell, emb_basic, cell]
  congr 1
  ext j
  by_cases hj : j ∈ s
  · exact keep_in _ hj
  · rw [keep_out _ hj, put_of_ne _ (show j ≠ i from fun hji => hj (hji.symm ▸ hi)),
      Assignment.zero_apply]

theorem cell_generic (hi : i ∈ s) :
    (E.atStep i).Generic (E.emb (Window.before_le hi)) (E.cell s i) where
  zero := by
    apply top_unique
    refine RO.le_iff.mpr fun p _ => basic_le.mp (Le.basic ?_)
    exact le_of_part fun j _ hj => False.elim (hj (by
      by_cases h : j = i
      · subst j; rw [put_at]
      · rw [put_of_ne _ h, Assignment.zero_apply]))
  mono a b := by
    refine basic_inf_le fun p hp haw => Le.basic (le_of_test fun j _ => basic_le.mp ?_)
    by_cases h : j = i
    · subst j
      rw [put_at]
      have hr := hp.rel hi
      rw [put_at] at hr
      exact (le_inf hr ((basic_emb _).mp haw)).trans ((E.atStep i).trans _ _ _)
    · rw [put_of_ne _ h, Assignment.zero_apply, Step.weakest]
      exact le_top
  directed a b := by
    refine basic_inf_le fun p hp hpb => basic_le_of_dense fun r hr => ?_
    obtain ⟨q, hqr, hqb⟩ : ∃ q, E.Le s q r ∧ E.Le s q ((0 : Assignment I L).put i b) :=
      RO.mem_principal_iff.mp (basic_le.mp hpb) _ hr
    have haa := ((Le.trans hqr hr).trans hp).rel hi
    have hbb := Le.rel hqb hi
    rw [put_at] at haa hbb
    exact ⟨q, hqr, le_iSup_of_le (q i)
      (le_inf (E.basic_le_cell _ _ _) ((basic_emb _).mpr (le_inf haa hbb)))⟩
  refine D a w hD := by
    refine basic_inf_le fun p hp hw => basic_iSup.mpr fun q hq => ?_
    have hr := (hq.trans hp).rel hi
    rw [put_at] at hr
    obtain ⟨r, hrq, hD'⟩ := refine_label (s := s)
      ((le_inf ((basic_emb _).mp (hq.basic.trans hw)) hr).trans (hD (q i)))
    exact ⟨r, hrq, r i, le_inf (E.basic_le_cell _ _ _) ((basic_emb _).mpr hD')⟩

end TopologyByExample.Forcing.Preparation.Engine
