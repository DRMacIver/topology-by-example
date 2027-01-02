/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Separation
public import TopologyByExample.Forcing.Internal.Language.Sequences
public import TopologyByExample.Forcing.Logic.Separation

/-!
# Separation and local bases on a transitive model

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

theorem separates : Separates (view M) τ A B ↔ Internal.Separates τ.val A.val B.val :=
  ex_mem fun _ _ ↦ ex_mem fun _ _ ↦ and_congr included
    (and_congr included (all_mem fun _ _ ↦ not_congr mem))

theorem normal : Normal (view M) X τ ↔ Internal.Normal M X.val τ.val :=
  all_sub fun _ _ ↦ all_sub fun _ _ ↦ imp_congr closed (imp_congr closed
    (imp_congr (all_mem fun _ _ ↦ not_congr mem) separates))

theorem gDelta : GDelta (view M) (omega M) X τ A ↔ Internal.GDelta M X.val τ.val A.val :=
  ex_sub fun _ _ ↦ and_congr countable (all_mem fun _ _ ↦ iff_congr mem
    (all_mem fun _ _ ↦ mem))

theorem perfectlyNormal :
    PerfectlyNormal (view M) (omega M) X τ ↔ Internal.PerfectlyNormal M X.val τ.val :=
  and_congr normal (all_sub fun _ _ ↦ imp_congr closed gDelta)

theorem completelyNormal :
    CompletelyNormal (view M) X τ ↔ Internal.CompletelyNormal M X.val τ.val :=
  all_sub fun _ _ ↦ all_sub fun _ _ ↦ imp_congr (all_mem fun _ _ ↦ not_congr adherent)
    (imp_congr (all_mem fun _ _ ↦ not_congr adherent) separates)

theorem t1 : T1 (view M) X τ ↔ Internal.T1 X.val τ.val :=
  all_mem fun _ _ ↦ all_mem fun _ _ ↦ imp_congr (not_congr Subtype.ext_iff)
    (ex_mem fun _ _ ↦ and_congr mem (not_congr mem))

theorem firstCountable :
    FirstCountable (view M) (omega M) X τ ↔ Internal.FirstCountable M X.val τ.val :=
  all_mem fun _ _ ↦ ex_sub fun _ _ ↦ and_congr countable
    (and_congr (all_mem fun _ _ ↦ mem)
      (all_mem fun _ _ ↦ imp_congr mem (ex_mem fun _ _ ↦ included)))

theorem discreteIn : DiscreteIn (view M) τ D ↔ Internal.DiscreteIn τ.val D.val :=
  all_mem fun _ _ ↦ ex_mem fun _ _ ↦ and_congr mem
    (all_mem fun _ _ ↦ imp_congr mem Subtype.ext_iff)

theorem l_iff : L (view M) ↔ Internal.L M :=
  exists_naturals.trans (spaces fun _ _ _ ↦ imp_congr compact (imp_congr hausdorff
    (imp_congr perfectlyNormal separable)))

theorem n_iff : N (view M) ↔ Internal.N M :=
  exists_naturals.trans (spaces fun _ _ _ ↦ imp_congr perfectlyNormal
    (imp_congr countablyCompact compact))

theorem k_iff : K (view M) ↔ Internal.K M :=
  exists_naturals.trans (spaces fun _ _ _ ↦ imp_congr compact (imp_congr hausdorff
    (imp_congr hereditarilySeparable perfectlyNormal)))

theorem b_iff : MembershipModel.Topology.B (view M) ↔ Internal.B M :=
  exists_naturals.trans (spaces fun _ _ _ ↦ imp_congr compact (imp_congr hausdorff
    (imp_congr completelyNormal seqCompact)))

theorem j_iff : J (view M) ↔ Internal.J M :=
  exists_naturals.trans (spaces fun _ _ _ ↦ imp_congr compact (imp_congr hausdorff
    (imp_congr separable (imp_congr completelyNormal countablyTight))))

end TopologyByExample.Forcing.Language
