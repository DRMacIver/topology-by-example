/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Separation
public import TopologyByExample.Forcing.Internal.BasicFormula
public import TopologyByExample.Forcing.Internal.Language.Expansions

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

interpret_membership L from MembershipModel.Topology.L using Language.l_iff
interpret_membership N from MembershipModel.Topology.N using Language.n_iff
interpret_membership K from MembershipModel.Topology.K using Language.k_iff
interpret_membership B from MembershipModel.Topology.B using Language.b_iff
interpret_membership J from MembershipModel.Topology.J using Language.j_iff
interpret_membership F from MembershipModel.Topology.F using Language.f_iff

end TopologyByExample.Forcing.Internal
