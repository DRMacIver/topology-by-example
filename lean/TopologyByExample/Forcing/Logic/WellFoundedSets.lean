/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Ordinals
public import TopologyByExample.Forcing.Logic.SetAlgebra
public import TopologyByExample.Forcing.Logic.NaturalOrder

/-!
# Internal well-foundedness and transitive sets

All quantification over subsets and predicates is internal. A
well-founded fragment can occur inside a model which fails Foundation.
In particular the natural numbers and their power set give such a
fragment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable {w A B T x : M.Domain}

theorem wellFoundedOn_of_foundation [M.Has .foundation] (A : M.Domain) : M.WellFoundedOn A := by
  have h : M.Holds zfcFoundation := Has.holds (a := .foundation) _ rfl
  have h' := h (fun _ => A)
  simp only [zfcFoundation, eval_all, eval_ex, eval_imp, eval_bex, eval_not, eval_mem,
    cons_zero, cons_succ] at h'
  intro B _ he
  obtain ⟨x, hx, hn⟩ := h' B he
  exact ⟨x, hx, fun y hy h => hn ⟨y, hy, h⟩⟩

theorem WellFoundedOn.subset (h : M.WellFoundedOn A) (hs : B ⊆ A) : M.WellFoundedOn B :=
  fun _ hb => h _ (subset_trans hb hs)

theorem WellFoundedOn.induction [M.Has .separation] (h : M.WellFoundedOn A)
    {P : M.Domain → Prop}
    (step : ∀ x ∈ A, (∀ y ∈ x, y ∈ A → P y) → P x)
    (hd : M.ClassDef P := by set_definable) : ∀ x ∈ A, P x := by
  let D := M.cut A P hd
  intro x hx
  apply Classical.byContradiction
  intro he
  have bad : x ∈ M.diff A D := mem_diff.mpr ⟨hx, fun k => he (mem_cut.mp k).2⟩
  obtain ⟨t, ht, hm⟩ := h _ (fun _ hk => (mem_diff.mp hk).1) ⟨x, bad⟩
  obtain ⟨ha, hn⟩ := mem_diff.mp ht
  apply hn
  refine mem_cut.mpr ⟨ha, step t ha fun y hy hy' => ?_⟩
  exact Classical.byContradiction fun k =>
    hm y (mem_diff.mpr ⟨hy', fun h => k (mem_cut.mp h).2⟩) hy

theorem TransitiveSet.power [M.Has .powerset] (h : M.TransitiveSet T) :
    M.TransitiveSet (M.power T) :=
  fun _ hx _ hy => mem_power.mpr (h _ (mem_power.mp hx _ hy))

theorem WellFoundedOn.power [M.Has .separation] [M.Has .powerset] (h : M.WellFoundedOn T) :
    M.WellFoundedOn (M.power T) := by
  intro B hs he
  by_cases k : ∃ x, x ∈ M.meet B T
  · obtain ⟨x, hx, e⟩ := h _ (fun _ ht => (mem_meet.mp ht).2) k
    have hb := (mem_meet.mp hx).1
    exact ⟨x, hb, fun y hy a => e y (mem_meet.mpr ⟨hy, mem_power.mp (hs _ hb) _ a⟩) a⟩
  · obtain ⟨x, hx⟩ := he
    exact ⟨x, hx, fun y hy a => k ⟨y, mem_meet.mpr ⟨hy, mem_power.mp (hs _ hx) _ a⟩⟩⟩

variable [M.Has .separation]

theorem Naturals.transitiveSet (hw : M.Naturals w) : M.TransitiveSet w :=
  fun _ hi => hw.down hi

theorem Naturals.wellFoundedOn [M.Has .extensionality] (hw : M.Naturals w) :
    M.WellFoundedOn w := by
  intro A ha he
  obtain ⟨i, hi, e⟩ := hw.least_member ha he
  refine ⟨i, hi, fun j hj h => ?_⟩
  rcases e j hj with rfl | hij
  · exact hw.irrefl (ha _ hi) h
  · exact hw.irrefl (ha _ hi) (hw.transitive (ha _ hi) h _ hij)

end TopologyByExample.Forcing.MembershipModel
