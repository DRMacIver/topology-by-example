/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.Spaces.BranchSpace
import TopologyByExample.Spaces.HausdorffBranchSpace

/-!
# Hereditarily separable semiregular spaces that are not Lindelöf: three questions

The branch space over `ω₁` is hereditarily separable and semiregular, but not Lindelöf, hence
not hereditarily Lindelöf and, being separable, not metacompact. This answers TBE-OP-7484, 7466
and 7749 positively, with no set-theoretic hypothesis. The branch space is `T₀` but not `T₁`.

The Hausdorff branch space over `ω₁` has the same properties and is totally separated. So the
three answers do not depend on the absence of a separation axiom from the definition of a
semiregular space (`op7484_hausdorff`, `op7466_hausdorff`, `op7749_hausdorff`).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.BranchSpaceSweep

open FrontierMined

/-! ### The branch space over `ω₁` -/

/-- TBE-OP-7484. The branch space over `ω₁` is hereditarily separable and semiregular but not
Lindelöf. -/
theorem op7484 : Curated100Frontier7484 :=
  ⟨BranchSpace, inferInstance, inferInstance, inferInstance, BranchSpace.not_lindelofSpace⟩

/-- TBE-OP-7466. The branch space over `ω₁` is hereditarily separable and semiregular but not
hereditarily Lindelöf. -/
theorem op7466 : Curated100Frontier7466 :=
  ⟨BranchSpace, inferInstance, inferInstance, inferInstance,
    BranchSpace.not_hereditarilyLindelofSpace⟩

/-- TBE-OP-7749. The branch space over `ω₁` is hereditarily separable and semiregular but not
metacompact. -/
theorem op7749 : Curated100Frontier7749 :=
  ⟨BranchSpace, inferInstance, inferInstance, inferInstance, BranchSpace.not_metacompactSpace⟩

/-! ### The Hausdorff branch space over `ω₁` -/

/-- TBE-OP-7484 with a Hausdorff witness. The Hausdorff branch space over `ω₁` is hereditarily
separable, semiregular and Hausdorff but not Lindelöf. -/
theorem op7484_hausdorff : ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilySeparableSpace X ∧ SemiregularSpace X ∧ T2Space X ∧ ¬LindelofSpace X :=
  ⟨HausdorffBranchSpace, inferInstance, inferInstance, inferInstance, inferInstance,
    HausdorffBranchSpace.not_lindelofSpace⟩

/-- TBE-OP-7466 with a Hausdorff witness. The Hausdorff branch space over `ω₁` is hereditarily
separable, semiregular and Hausdorff but not hereditarily Lindelöf. -/
theorem op7466_hausdorff : ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilySeparableSpace X ∧ SemiregularSpace X ∧ T2Space X ∧
      ¬HereditarilyLindelofSpace X :=
  ⟨HausdorffBranchSpace, inferInstance, inferInstance, inferInstance, inferInstance,
    HausdorffBranchSpace.not_hereditarilyLindelofSpace⟩

/-- TBE-OP-7749 with a Hausdorff witness. The Hausdorff branch space over `ω₁` is hereditarily
separable, semiregular and Hausdorff but not metacompact. -/
theorem op7749_hausdorff : ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilySeparableSpace X ∧ SemiregularSpace X ∧ T2Space X ∧ ¬MetacompactSpace X :=
  ⟨HausdorffBranchSpace, inferInstance, inferInstance, inferInstance, inferInstance,
    HausdorffBranchSpace.not_metacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.BranchSpaceSweep
