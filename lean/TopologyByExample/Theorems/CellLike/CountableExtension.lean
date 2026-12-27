/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Exhaustion
public import TopologyByExample.Theorems.CellLike.ExtensionDescent
public import TopologyByExample.Theorems.CellLike.StageDescent

/-!
# Parametric extensions over a countable exhaustion

The extension property for successive inclusions passes to
the inclusion of the first stage in the union. In particular,
if every stage is good at each point, the union is good at
all points coming from the first stage.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B Z : SSet.{0}}

namespace Exhaustion

variable (D : Exhaustion B)

theorem good (h : ∀ n, Good Z (D.step n)) : Good Z (D.incl 0) := by
  apply Good.of_lifts
  intro X Y d _ u v he
  let V (n : ℕ) := {t : D.obj n ⟶ Maps Y Z // t ≫ restrictMap d Z = D.incl n ≫ v}
  let r (n : ℕ) (x : V n) (y : V (n + 1)) := D.step n ≫ y.val = x.val
  have hr (n : ℕ) (x : V n) : ∃ y, r n x y := by
    obtain ⟨w, hw, hw'⟩ := (h n).lift x.val (D.incl (n + 1) ≫ v) (d := d)
      (by rw [← Category.assoc, D.comm, x.property])
    exact ⟨⟨w, hw'⟩, hw⟩
  obtain ⟨a, ha, hr'⟩ := successive r ⟨u, he⟩ hr
  obtain ⟨w, hw⟩ := D.glue (fun n ↦ (a n).val) hr'
  refine ⟨w, (hw 0).trans (congrArg Subtype.val ha), D.ext ?_⟩
  intro n
  rw [← Category.assoc, hw, (a n).property]

theorem good_at (hz : Moves Z) (h : ∀ n (p : Simplex 0 ⟶ D.obj n), Good Z p)
    (q : Simplex 0 ⟶ D.obj 0) : Good Z (q ≫ D.incl 0) := by
  let a : ∀ n, Simplex 0 ⟶ D.obj n := Nat.rec q (fun n x ↦ x ≫ D.step n)
  apply (h 0 q).comp (D.good _)
  intro n
  exact (h (n + 1) (a n ≫ D.step n)).cancel_first hz (h n (a n))

end Exhaustion

end TopologyByExample.CellLike
