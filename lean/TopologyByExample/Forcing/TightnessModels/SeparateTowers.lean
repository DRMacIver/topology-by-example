/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TightnessModels.SeparateLines
public import TopologyByExample.Forcing.TightnessModels.TowerTasks

/-!
# Separation for all towers of the last model

Suppose that a countable support iteration of length `ω₂` with small conditions uses the coding
forcings for towers, and that every small set describes the task of arbitrarily late stages. Then in
the last model, for every tower with an almost disjoint family and every set of indices, a set of
natural numbers separates the rows of the family with index in the set from the other rows.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.TowerCoding

open TransitiveModel BoundedQSet
open PartitionForcing hiding stagePoset

variable {M : CTM.{u}} {e b : ZFSet.{u}} (he : e ∈ M.carrier) (hb : b ∈ M.carrier)

/-- Every small set with the element `∅` describes the coding forcing of arbitrarily late stages of
the iteration. -/
abbrev ServesTowers (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ServesLines he (empty_mem M.carrier) hb S

variable {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **All sets of indices can be separated for all towers of the last model.** -/
theorem separates_of_towers (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : ServesTowers he hb S) (hcode : IsCode e)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {B A Y : ZFSet.{u}}
    (hB : B ∈ (M.extend _ hG).carrier) (hA : A ∈ (M.extend _ hG).carrier)
    (hY : Y ∈ (M.extend _ hG).carrier) (hBK : B ⊆ ZFSet.prod (aleph1In M.carrier) ZFSet.omega)
    (hAK : A ⊆ ZFSet.prod (aleph1In M.carrier) ZFSet.omega) (hYI : Y ⊆ aleph1In M.carrier)
    (hT : IsTower (M.extend _ hG).carrier (aleph1In M.carrier) B A) :
    ∃ P ∈ (M.extend _ hG).carrier, Separates (aleph1In M.carrier) A Y P :=
  separates_of_lines he _ hb hprop hcc hPs hst hcode hG hB hA hY hBK hAK hYI hT (.inl rfl)

end TopologyByExample.Forcing.TowerCoding
