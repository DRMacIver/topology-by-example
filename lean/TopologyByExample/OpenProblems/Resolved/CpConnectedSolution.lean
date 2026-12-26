/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpConnectedMatrix
import TopologyByExample.OpenProblems.Resolved.CpMatrix
import TopologyByExample.OpenProblems.Resolved.CpNoCondensation

/-!
# A connected domain whose interval-valued function space has a dense ω-bounded subspace

This gives negative ZFC answers to Problems 56 and 57 on p. 113 of
V. V. Tkachuk, *Cp-theory in 2022*, Questions and Answers in General
Topology 41 (2023).

Take a matrix realizing all countable prescriptions on both rows and
columns. Extend the rows to the countably supported ultrafilters on the
column set. By the row argument the resulting space X is connected.
Evaluation maps the ultrafilters continuously into Cₚ(X, [0,1]).
Principal ultrafilters already realize all finite prescriptions on X by
column universality. The whole image is ω-bounded since a countable family
of these ultrafilters is contained in a compact piece.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology
open TopologyByExample.OpenProblems.QagtPartQ3

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CpConnected

variable {T : Type}

private def point (t : T) : Q T :=
  ⟨pure t, {t}, countable_singleton _, by simp⟩

private theorem row_point (e : T → T → unitInterval) (x t : T) :
    row e x (point t) = e x t := ultrafilter_extend_pure (e x) t

private theorem two_rows [Nonempty T] (e : T → T → unitInterval)
    (hr : ∀ S : Set T, S.Countable → ∀ g : T → unitInterval, ∃ x : T, ∀ t ∈ S, e x t = g t) :
    Nontrivial (range (row e)) := by
  obtain ⟨t⟩ := ‹Nonempty T›
  obtain ⟨x, hx⟩ := hr _ (countable_singleton t) (fun _ ↦ 0)
  obtain ⟨y, hy⟩ := hr _ (countable_singleton t) (fun _ ↦ 1)
  refine ⟨⟨⟨_, mem_range_self x⟩, ⟨_, mem_range_self y⟩, fun h ↦ ?_⟩⟩
  have he : row e x (point t) = row e y (point t) := congrFun (congrArg Subtype.val h) _
  rw [row_point, row_point, hx t (mem_singleton _), hy t (mem_singleton _)] at he
  exact zero_ne_one he

private def ev (e : T → T → unitInterval) (p : Q T) : CpUnitInterval (range (row e)) :=
  ⟨fun a ↦ a.val p, (continuous_apply p).comp continuous_subtypeVal⟩

private theorem continuous_ev (e : T → T → unitInterval) : Continuous (ev e) := by
  have hs : IsInducing (Subtype.val : CpUnitInterval (range (row e)) →
      range (row e) → unitInterval) := ⟨rfl⟩
  refine hs.continuous_iff.mpr ?_
  apply continuous_pi
  rintro ⟨_, x, rfl⟩
  exact (continuous_ultrafilter_extend (e x)).comp continuous_subtypeVal

private theorem dense_ev (e : T → T → unitInterval)
    (hc : ∀ S : Set T, S.Countable → ∀ g : T → unitInterval, ∃ t : T, ∀ x ∈ S, e x t = g x) :
    Dense (range (ev e)) := by
  classical
  choose i hi using fun a : range (row e) ↦ a.property
  have hinj : Function.Injective i := fun a b h ↦
    Subtype.ext ((hi a).symm.trans ((congrArg (row e) h).trans (hi b)))
  intro z
  have hs : IsInducing (Subtype.val : CpUnitInterval (range (row e)) →
      range (row e) → unitInterval) := ⟨rfl⟩
  rw [hs.closure_eq_preimage_closure_image]
  refine mem_closure_iff.mpr fun U hu hz ↦ ?_
  obtain ⟨F, V, hv, hf⟩ := isOpen_pi_iff.mp hu _ hz
  obtain ⟨t, ht⟩ := hc _ (F.countable_toSet.image i) (Function.extend i z.val (fun _ ↦ 0))
  refine ⟨(ev e (point t)).val, hf ?_, _, mem_range_self (point t), rfl⟩
  intro a ha
  have he : (ev e (point t)).val a = z.val a := by
    change a.val (point t) = _
    rw [← hi a, row_point, ht _ (mem_image_of_mem i ha), hinj.extend_apply]
  rw [he]
  exact (hv a ha).2

/-- A nontrivial connected Tychonoff space with an ω-bounded dense family
of interval-valued functions for pointwise convergence. -/
public theorem example_space :
    ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧ PreconnectedSpace X ∧ Nontrivial X ∧
      ∃ D : Set (CpUnitInterval X), Dense D ∧ IsOmegaBounded D := by
  obtain ⟨T, ht, e, hr, hc⟩ := matrix
  exact ⟨range (row e), inferInstance, inferInstance, connected_rows e hr, two_rows e hr,
    range (ev e), dense_ev e hc, image_bounded _ (continuous_ev e)⟩

/-- TBE-OP-3149. The dense family can be ω-bounded even when X has no
condensation onto a Tychonoff P-space. -/
public theorem op3149 : ¬ TkachukCpIDenseOmegaBoundedImpliesCondensesPSpace := by
  intro h
  obtain ⟨X, t, hx, hconn, hne, hd⟩ := example_space
  exact no_condensation X (h X hx hd)

/-- TBE-OP-3148. The same space refutes the countably compact version. -/
public theorem op3148 : ¬ TkachukCpIDenseCountablyCompactImpliesCondensesPSpace := by
  intro h
  apply op3149
  rintro X _ hx ⟨D, hd, hb⟩
  exact h X hx ⟨D, hd, compact_of_bounded hb⟩

end TopologyByExample.OpenProblems.Resolved.CpConnected
