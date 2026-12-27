/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CrossingFamilies
public import TopologyByExample.Theorems.CellLike.IndependentProduct
public import TopologyByExample.Theorems.CellLike.LiftedIndependent

/-!
# Basis and restriction at the next stage

The comparison theorem applies to the splitting of the looped
system. The product map sends the resulting basis, by restriction,
to an independent family of external products. In particular,
restriction on the whole cohomology ring is injective.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X Y : SSet.{0}} {I : Type*} {U : Family X I}

theorem Family.Basis.covers {k : Y ⟶ X} (hw : (U.pull k).Basis) : Covers k := by
  intro p x hx
  obtain ⟨s, _, e⟩ := hw.spans p x hx
  exact ⟨U.total s, (U.total_pull k s).symm.trans e⟩

theorem Family.Basis.injective (h : U.Basis) {g : Y ⟶ X}
    (hg : ∀ n, (U.pull g).Independent n) : Injective (act g) := by
  intro x y he
  apply grade_ext
  intro n
  obtain ⟨s, hs, es⟩ := h.spans n _ (pure_grade n x)
  obtain ⟨t, ht, et⟩ := h.spans n _ (pure_grade n y)
  have e : (U.pull g).total s = (U.pull g).total t := by
    rw [U.total_pull, U.total_pull, es, et, ← grade_act, ← grade_act, he]
  rw [← es, ← et, (U.pull g).injective (hg n) hs ht e]

namespace Generators.Crossing

variable {S B E : SSet.{0}} {P : Generators} {k : S ⟶ B} {f : E ⟶ B}
  {A : P.Values B} (C : Crossing f A k) (hp : P.Starts 2)

variable (hs : Covers k) {W : Family B I}

theorem basis (hr : A.Reduced) (ha : A.FreeOver W) :
    ((W.pull f).times (C.lifts hp hs).classes).Basis := by
  refine (C.transgressive hp).total_basis W (C.lifts_closed hp hs) ?_ ?_ ?_
  · rw [Transgressive.attached, C.transgressive_fibre]
    exact A.killed.classes_finite.simple.times A.surviving.classes_finite.simple
  · rw [Transgressive.attached, C.transgressive_fibre]
    exact A.surviving.adapted_basis hp.loop
  · rw [Transgressive.extended, C.transgressive_base]
    exact A.polynomial (fun i ↦ le_trans (by decide : 1 ≤ 2) (hp i)) hr ha

theorem restriction (W : Family B I) :
    (((W.pull f).times (C.lifts hp hs).classes).pull C.rho) =
      (((W.pull k).pull (fst S P.loop.space)).times
        (A.surviving.classes.simple.pull (snd S P.loop.space))) := by
  refine Family.ext (fun _ ↦ rfl) fun z ↦ ?_
  simp only [Family.pull, Family.times]
  rw [act_mul, ← act_comp, C.proj, act_comp, C.lifts_along]

include hp in
theorem injective (hr : A.Reduced) (ha : A.FreeOver W) (hw : (W.pull k).Basis) :
    Injective (act C.rho) := by
  apply (C.basis hp hw.covers hr ha).injective
  rw [C.restriction]
  exact A.surviving.product_independent hp.loop hw

end Generators.Crossing

end TopologyByExample.CellLike
