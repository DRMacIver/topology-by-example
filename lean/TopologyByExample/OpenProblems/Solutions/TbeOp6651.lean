/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Spaces.RigidTreeLayer

/-!
# Rigidity and separation in a tree layer

The clopen sets of the rigid layer separate any two distinct points.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6651

open FrontierMined RigidTreeLayer

/-- TBE-OP-6651. A nontrivial rigid totally disconnected space exists. -/
theorem op6651 : Curated100Frontier6651 :=
  ⟨X, inferInstance, nontrivialX, rigid, inferInstance⟩

/-- TBE-OP-6652. The same example is totally separated. -/
theorem op6652 : Curated100Frontier6652 :=
  ⟨X, inferInstance, nontrivialX, rigid, totallySeparated⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6651
