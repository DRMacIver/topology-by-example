/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.VanMillEberlein.Homogeneous
public import TopologyByExample.Spaces.VanMillEberlein.Corson
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03

/-!
# TBE-OP-7090, 7422 and 7839: van Mill's homogeneous Corson compactum

Van Mill's space [van Mill, *A homogeneous Eberlein compact space which is not metrizable*,
Pacific J. Math. 101 (1982)], in the coordinate model `TopologyByExample.VanMillEberlein.Space`, is
Corson compact, homogeneous and first countable, and it has an uncountable family of pairwise
disjoint nonempty open sets. Hence it is not ccc, not perfectly normal and not metrizable. This
settles three catalogue statements positively:

* `curated100Frontier7090`: Corson compact, homogeneous, not metrizable;
* `curated100Frontier7422`: Corson compact, homogeneous, not perfectly normal;
* `curated100Frontier7839`: Corson compact, homogeneous, not ccc.

The construction and the homogeneity argument are van Mill's; this is a formalization of a
published result.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.VanMillEberlein

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-7090: a Corson compact homogeneous space that is not metrizable. -/
theorem curated100Frontier7090 : Curated100Frontier7090 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_metrizableSpace⟩

/-- TBE-OP-7422: a Corson compact homogeneous space that is not perfectly normal. -/
theorem curated100Frontier7422 : Curated100Frontier7422 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_perfectlyNormalSpace⟩

/-- TBE-OP-7839: a Corson compact homogeneous space that does not satisfy the countable chain
condition. -/
theorem curated100Frontier7839 : Curated100Frontier7839 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_countableChainCondition⟩

end TopologyByExample.VanMillEberlein
