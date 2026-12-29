/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Iteration
public import TopologyByExample.Forcing.ConvergenceModels.StageReflect

/-!
# The two stages of a compact point argument

The first forcing prepares a point list and a sequence of levels.
One can impose an extra condition on this data when choosing the
second forcing, provided the first forcing ensures that a choice
exists. The second forcing may then use any presentation satisfying
that condition for the listed relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open TransitiveModel ProperIteration StageReflect FarRelationRows NoNewReals
open PointProduct.Single (aux)

variable {M : CTM.{u}} {b : ZFSet.{u}}

/-- An iteration with two consecutive stages for each listed far relation. -/
structure Paired (hb : b ∈ M.carrier) (S : CSIterSpec M (aleph2In M.carrier)) where
  /-- Additional requirement on the relation, list and levels at the point stage. -/
  test : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  pic : AllPic S
  small : CHIn M.carrier → ∀ α (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
    (csIterPoset M S hα).P ⊆ PartitionForcing.Small M.carrier
  noNew : ∀ {α} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
    NoNew (csIterPoset M S hα)
  first : ∀ {β}, β ∈ limits (aleph2In M.carrier) →
    SameStage S (firstScheme.choice M hb).orders.spec β
  prepare : ∀ {β} (hβ : β ∈ aleph2In M.carrier) {G} (hG : IsGeneric (before S hβ) G)
    (A : Preparation ((csIterStageQ M S hβ).eval hG)), CHIn (M.extend _ hG).carrier →
      ∀ {H} (hH : IsGeneric ((csIterStageQ M S hβ).eval hG) H),
        NoFree ((M.extend _ hG).extend _ hH).carrier A.R →
          ∃ k I, Prepared ((M.extend _ hG).extend _ hH).carrier A.R k I ∧
            test ((M.extend _ hG).extend _ hH).carrier A.R k I
  select : ∀ {β}, β ∈ aleph2In M.carrier → IsLimitOrdinal β →
    ∀ (hs : insert β β ∈ aleph2In M.carrier) {G} (hG : IsGeneric (before S hs) G),
      HasAleph2CC M.carrier (before S hs) →
      (before S hs).P ⊆ PartitionForcing.Small M.carrier →
      aleph1In (M.extend _ hG).carrier = aleph1In M.carrier →
      ∀ {R k I}, val G (aux b (insert β β) (before S hs).P) = R →
        Prepared (M.extend _ hG).carrier R k I → test (M.extend _ hG).carrier R k I →
        R ⊆ ZFSet.prod (realsIn (M.extend _ hG).carrier) (realsIn (M.extend _ hG).carrier) →
          ∃ A : Presentation ((csIterStageQ M S hs).eval hG), A.R = R

/-- The compact point iteration with no restriction on the prepared list. -/
@[expose] def unguarded (hb : b ∈ M.carrier) : Paired hb (iteration hb) where
  test _ _ _ _ _ := True
  pic := pic hb
  small := small_conditions hb
  noNew := noNew_iteration hb
  first := same_first hb
  prepare := by
    intro β hβ G hG A hCH H hH hn
    obtain ⟨k, I, h⟩ := A.prepared hCH hH hn
    exact ⟨k, I, h, trivial⟩
  select := by
    intro β hβ hl hs G hG hcc hm h₁ R k I he E _ hR
    rw [(secondScheme.choice M hb).orders.eval_of_sameStage (same_second hb hβ hl) hs hG]
    exact chosen_second hb (trans aleph2In_mem hs) _ rfl hcc hm hG h₁ he E hR

end TopologyByExample.Forcing.CompactPoints.Cells
