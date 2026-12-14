/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.SpikeSpace

/-!
# A second countable Hausdorff space that is not countably metacompact: nineteen questions

The Cantor spike space is second countable, so it is Lindelöf, hereditarily Lindelöf and
hereditarily separable, and it has a σ-locally finite base. It is totally separated, so totally
disconnected and Hausdorff, and it is semiregular. It is not regular and not countably
metacompact, hence not metacompact. With no set-theoretic hypothesis this answers positively:

* TBE-OP-11085, which asks for a semiregular, totally separated space that is not regular;
* eighteen questions that ask for a space with one of these countability properties and one of
  these separation properties that is not (countably) metacompact: TBE-OP-7718, 7873, 8067,
  8075, 8269, 8489, 8939, 8959, 9087, 9125, 9126, 9198, 9412, 9482, 9890, 9942, 9958 and 10134.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep

open FrontierMined

/-! ### Not regular -/

/-- TBE-OP-11085. The Cantor spike space is semiregular and totally separated but not
regular. -/
theorem op11085 : Curated100Frontier11085 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_regularSpace⟩

/-! ### Not countably metacompact -/

/-- TBE-OP-7718. The Cantor spike space is second countable and totally separated but not
countably metacompact. -/
theorem op7718 : Curated100Frontier7718 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-8075. The Cantor spike space is second countable and totally disconnected but not
countably metacompact. -/
theorem op8075 : Curated100Frontier8075 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-8269. The Cantor spike space is second countable and semiregular but not countably
metacompact. -/
theorem op8269 : Curated100Frontier8269 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-8959. The Cantor spike space has a σ-locally finite base and is totally disconnected
but not countably metacompact. -/
theorem op8959 : Curated100Frontier8959 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-9198. The Cantor spike space has a σ-locally finite base and is totally separated
but not countably metacompact. -/
theorem op9198 : Curated100Frontier9198 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-9087. The Cantor spike space is hereditarily separable and semiregular but not
countably metacompact. -/
theorem op9087 : Curated100Frontier9087 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-10134. The Cantor spike space is hereditarily separable and totally separated but
not countably metacompact. -/
theorem op10134 : Curated100Frontier10134 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-9890. The Cantor spike space is hereditarily separable and totally disconnected but
not countably metacompact. -/
theorem op9890 : Curated100Frontier9890 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-9958. The Cantor spike space is semiregular with a σ-locally finite base but not
countably metacompact. -/
theorem op9958 : Curated100Frontier9958 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-! ### Not metacompact -/

/-- TBE-OP-7873. The Cantor spike space is Lindelöf and totally disconnected but not
metacompact. -/
theorem op7873 : Curated100Frontier7873 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-8067. The Cantor spike space is Lindelöf and semiregular but not metacompact. -/
theorem op8067 : Curated100Frontier8067 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-8489. The Cantor spike space is Lindelöf and totally separated but not
metacompact. -/
theorem op8489 : Curated100Frontier8489 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-8939. The Cantor spike space has a σ-locally finite base and is totally disconnected
but not metacompact. -/
theorem op8939 : Curated100Frontier8939 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9125. The Cantor spike space is hereditarily Lindelöf and totally disconnected but
not metacompact. -/
theorem op9125 : Curated100Frontier9125 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9126. The Cantor spike space is hereditarily Lindelöf and totally separated but not
metacompact. -/
theorem op9126 : Curated100Frontier9126 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9412. The Cantor spike space is hereditarily Lindelöf and semiregular but not
metacompact. -/
theorem op9412 : Curated100Frontier9412 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9482. The Cantor spike space has a σ-locally finite base and is totally separated
but not metacompact. -/
theorem op9482 : Curated100Frontier9482 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9942. The Cantor spike space is semiregular with a σ-locally finite base but not
metacompact. -/
theorem op9942 : Curated100Frontier9942 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep
