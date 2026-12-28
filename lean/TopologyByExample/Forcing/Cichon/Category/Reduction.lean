/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Agreement
public import TopologyByExample.Forcing.Cichon.Category.Codes
public import TopologyByExample.Forcing.Cichon.Category.Sequential

/-!
# Eventual difference computes meagre covering and uniformity

The section of eventual difference at a real is meagre. Conversely, escaping
two successive eventual-difference challenges supplies a real outside a given
meagre set. The second challenge may depend on the answer to the first one.
The comparisons are proved as Boolean inequalities, so they hold below
every condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory

open Point Preparation BooleanRelation Filter

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- A name carrying the first agreement challenge. -/
def budgetName (c : MeagreCode B) : RealName B :=
  (real_name (f := fun w => (c.atPoint w).budgetRequest) c.represented.budgetRequest).choose

theorem budgetName_eval (c : MeagreCode B) :
    ∀ᶠ w in evaluations B, real w (budgetName c) = (c.atPoint w).budgetRequest :=
  (real_name (f := fun w => (c.atPoint w).budgetRequest) c.represented.budgetRequest).choose_spec

/-- A name carrying the second challenge, after the first answer is known. -/
def tableName (c : MeagreCode B) (f : RealName B) : RealName B :=
  (real_name (f := fun w => (c.atPoint w).tableRequest (real w f))
    (c.represented.tableRequest (f := fun w => real w f) fun n => readable_read (f n))).choose

theorem tableName_eval (c : MeagreCode B) (f : RealName B) :
    ∀ᶠ w in evaluations B, real w (tableName c f) = (c.atPoint w).tableRequest (real w f) :=
  (real_name (f := fun w => (c.atPoint w).tableRequest (real w f))
    (c.represented.tableRequest (f := fun w => real w f) fun n => readable_read (f n))).choose_spec

/-- A real name computed from the two answers. -/
def outputName (f g : RealName B) : RealName B :=
  (real_name (f := fun w => response (real w f) (real w g))
    (readable_response (f := fun w => real w f) (g := fun w => real w g)
      (fun n => readable_read (f n)) fun n => readable_read (g n))).choose

theorem outputName_eval (f g : RealName B) :
    ∀ᶠ w in evaluations B, real w (outputName f g) = response (real w f) (real w g) :=
  (real_name (f := fun w => response (real w f) (real w g))
    (readable_response (f := fun w => real w f) (g := fun w => real w g)
      (fun n => readable_read (f n)) fun n => readable_read (g n))).choose_spec

theorem section_le (c : MeagreCode B) (f g : RealName B) :
    sectionValue (outputName f g) c ≤ rel 3 f (budgetName c) ⊔ rel 3 g (tableName c f) := by
  refine (c.section_rep _).le ((rel_three_rep _ _).sup (rel_three_rep _ _)) ?_
  filter_upwards [c.eventually_dense, outputName_eval f g, budgetName_eval c,
    tableName_eval c f] with w hd ho hf hg
  rw [ho, hf, hg]
  intro hm
  by_contra! h
  exact avoids hd h.1 h.2 hm

theorem meagre_from_disagreement : Tukey (@sectionValue B _) (@rel B _ 3) :=
  ⟨id, disagreement, fun x y => (section_disagreement x y).ge⟩

theorem disagreement_from_meagre :
    Tukey (sequential (@rel B _ 3)) (@sectionValue B _) :=
  ⟨fun p => outputName p.1 p.2, fun c => (budgetName c, tableName c),
    fun p c => section_le c p.1 p.2⟩

open Cardinal

theorem code_covering {κ : Cardinal.{u}} (h : Minimum (@rel B _ 3) κ) :
    Minimum (@sectionValue B _) κ :=
  h.between h.sequential meagre_from_disagreement disagreement_from_meagre

theorem code_uniformity {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (h : Minimum (dual (@rel B _ 3)) κ) : Minimum (dual (@sectionValue B _)) κ :=
  (h.dual_sequential hκ).between h disagreement_from_meagre.dual meagre_from_disagreement.dual

end TopologyByExample.Forcing.BooleanCategory
