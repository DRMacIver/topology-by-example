/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Language.Ordinals
public import TopologyByExample.Forcing.Internal.Language.Separation
public import TopologyByExample.Forcing.Internal.Language.Operations
public import TopologyByExample.Forcing.Logic.Expansions

/-!
# Assignments of open sets on a transitive model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Language

open TransitiveModel ZFFormula
open scoped MembershipModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

open MembershipModel.Topology

variable {w x y n X Y A B τ U V g f D : Obj M}

theorem disjointExpansion :
    DisjointExpansion (view M) X τ D ↔ Internal.DisjointExpansion M X.val τ.val D.val :=
  ex_subsets fun _ hf ↦ and_congr (all_mem fun _ hx ↦ (at_iff hf hx).trans
    (and_congr mem mem)) (all_mem fun _ hx ↦ all_mem fun _ hy ↦
    imp_congr (not_congr Subtype.ext_iff) ((at_iff hf hx).trans ((at_iff hf hy).trans
      (all_mem fun _ _ ↦ not_congr mem))))

theorem f_iff : F (view M) ↔ Internal.F M :=
  exists_naturals.trans (exists_hartogs.trans (spaces fun _ _ _ ↦ imp_congr normal
    (imp_congr t1 (imp_congr firstCountable (all_sub fun _ _ ↦ imp_congr closed
      (imp_congr discreteIn (imp_congr (bounded (b := firstUncountable M))
        disjointExpansion)))))))

end TopologyByExample.Forcing.Language
