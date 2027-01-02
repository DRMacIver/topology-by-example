/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Separation
public import TopologyByExample.Forcing.Internal.BasicFormula

/-!
# Uniformity of separation properties

The assertion about disjoint expansions uses the model's own first uncountable
ordinal. No parameter naming the ground model occurs in its sentence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.Internal

derive_zf Separates
derive_zf Normal
derive_zf GDelta
derive_zf PerfectlyNormal
derive_zf CompletelyNormal
derive_zf T1
derive_zf FirstCountable
derive_zf DiscreteIn
derive_zf DisjointExpansion

derive_zf L unfolding ForSpaces
derive_zf N unfolding ForSpaces
derive_zf K unfolding ForSpaces
derive_zf B unfolding ForSpaces
derive_zf J unfolding ForSpaces
derive_zf F unfolding ForSpaces

end TopologyByExample.Forcing.Internal
