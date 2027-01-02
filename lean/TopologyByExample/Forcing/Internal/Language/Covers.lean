/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Language.Topology

/-!
# Covers, separation and density on a transitive model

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

theorem covers : Covers (view M) X D ↔ Internal.Covers X.val D.val :=
  all_mem fun _ _ ↦ ex_mem fun _ _ ↦ mem

theorem subcover : Subcover (view M) (omega M) X D ↔
    ∃ B ∈ finSubsetsIn M D.val, Internal.Covers X.val B := by
  constructor
  · rintro ⟨B, hs, hf, hc⟩
    exact ⟨_, (mem_finSubsetsIn D.property).mpr
      ⟨B.property, included.mp hs, finite.mp hf⟩, covers.mp hc⟩
  · rintro ⟨B, hb, hc⟩
    obtain ⟨hm, hs, hf⟩ := (mem_finSubsetsIn D.property).mp hb
    exact ⟨⟨B, hm⟩, included.mpr hs, finite.mpr hf, covers.mpr hc⟩

theorem compact : Compact (view M) (omega M) X τ ↔ Internal.Compact M X.val τ.val :=
  all_sub fun _ _ ↦ imp_congr covers subcover

theorem countablyCompact :
    CountablyCompact (view M) (omega M) X τ ↔ Internal.CountablyCompact M X.val τ.val :=
  all_sub fun _ _ ↦ imp_congr countable (imp_congr covers subcover)

theorem hausdorff : Hausdorff (view M) X τ ↔ Internal.Hausdorff X.val τ.val :=
  all_mem fun _ _ ↦ all_mem fun _ _ ↦ imp_congr (not_congr Subtype.ext_iff)
    (ex_mem fun _ _ ↦ and_congr mem (ex_mem fun _ _ ↦ and_congr mem
      (all_mem fun _ _ ↦ not_congr mem)))

theorem adherent : Adherent (view M) τ A x ↔ Internal.Adherent τ.val A.val x.val :=
  all_mem fun _ _ ↦ imp_congr mem (ex_mem fun _ _ ↦ mem)

theorem countablyTight :
    CountablyTight (view M) (omega M) X τ ↔ Internal.CountablyTight M X.val τ.val :=
  all_sub fun _ _ ↦ all_mem fun _ _ ↦ imp_congr adherent
    (ex_sub fun _ _ ↦ and_congr countable adherent)

theorem separable : Separable (view M) (omega M) X τ ↔ Internal.Separable M X.val τ.val :=
  ex_sub fun _ _ ↦ and_congr countable (all_mem fun _ _ ↦ adherent)

theorem hereditarilySeparable :
    HereditarilySeparable (view M) (omega M) X τ ↔ Internal.HereditarilySeparable M X.val τ.val :=
  all_sub fun _ _ ↦ separable

end TopologyByExample.Forcing.Language
