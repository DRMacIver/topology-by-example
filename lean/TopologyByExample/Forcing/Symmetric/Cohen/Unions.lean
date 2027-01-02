/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Cohen.Model
public import TopologyByExample.Forcing.Symmetric.Rows.CCC
public import TopologyByExample.Forcing.Symmetric.Forces
public import TopologyByExample.Forcing.Logic.CountableUnions
import TopologyByExample.Forcing.Cohen.CCC

/-!
# Countable unions in the basic Cohen model

The full Cohen extension adds real numbers. Here we use the chain
condition to cover a countable set of representatives by a countable
ground set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Symmetric.Cohen

open TransitiveModel

theorem unions (M : CTM.{u}) {G : Set ZFSet.{u}} (hg : IsGeneric (forcing M.carrier) G) :
    CountableUnionsIn (model M hg).carrier :=
  RowForcing.FiniteSupports.unions_of_ccc (M := M) finiteSupports hg
    (cohenPoset_hasCCC omega_mem)

theorem forces_unions (M : CTM.{u}) :
    (system M.carrier).Forces (forcing M.carrier).one CountableUnionsIn.statement := by
  apply System.force_top M
  exact fun _ ↦ unions M

end TopologyByExample.Forcing.Symmetric.Cohen
