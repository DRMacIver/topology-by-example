/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Data.Bool.Set
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.Order.Disjointed
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.SigmaCentred
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups1Part02
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups1Part03
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Resolved.ContinuaAndDimension
public import TopologyByExample.OpenProblems.Resolved.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedABC
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedDEF
import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedGHI
import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedJKLM
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedRS
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedOtherPropertiesPart03
import TopologyByExample.OpenProblems.Resolved.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Resolved.Helpers.Dimension
public import TopologyByExample.OpenProblems.Resolved.Helpers.General
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralPart03
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart11
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart12
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart14
public import TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCpPart02
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part02
public import TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.PorterWoodsMonkSetTheoryPart02
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part03
public import TopologyByExample.OpenProblems.Resolved.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Resolved.SpmAndArxivSurveysPart02
public import TopologyByExample.OpenProblems.Resolved.TkachukCpVol4
public import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.Operators.WedgeBlowUpCovering
public import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
public import TopologyByExample.Spaces.NiemytzkiOver
public import TopologyByExample.Theorems.ArcLikeOntoRepresentation
public import TopologyByExample.Theorems.Consolidated.Dimension
public import TopologyByExample.Theorems.Consolidated.General
public import TopologyByExample.Theorems.Consolidated.GeneralPart02
public import TopologyByExample.Theorems.Consolidated.GeneralPart03
public import TopologyByExample.Theorems.Consolidated.GeneralPart04
public import TopologyByExample.Theorems.Consolidated.GeneralPart09
public import TopologyByExample.Theorems.Consolidated.PseudoArcExtension
public import TopologyByExample.Theorems.Consolidated.Sweep29
public import TopologyByExample.Theorems.Consolidated.TbeOp0201
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
import TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
import TopologyByExample.Theorems.TriageBatch7Theorems
import all TopologyByExample.Theorems.PolishSpacesPseudoArc

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart15`

Consolidated from 51 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0985.lean
section _Consolidated_001

/-!
# The conditional remote point assertion and the continuum hypothesis

The countable disjoint sum of compact label spaces constructed for TBE-OP-0382
refutes the conclusion of Dow's conditional question even under CH.
As a material implication the assertion is equivalent to
the negation of CH. The two models supplied by the library disagree on the
negated CH sentence. The link with the topological implication is proved in the
ambient set universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0985

open PearlTopologyProceedings1

/-- Independence certificate for the material implication in TBE-OP-0985. -/
def independent :
    Forcing.IndependentOfZFC PearlNewClassicDowChOpenCccHasRemotePoints :=
  Forcing.chIndependentOfZFC.neg.congr TbeOp0382.dow_conditional_iff_not_ch.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0985

end
end _Consolidated_001

-- Source: TbeOp0432.lean
section _Consolidated_002

/-!
# TBE-OP-0432: no Lindelöf `C_p(X)` contains a closed Sorgenfrey line

We prove `disproved : ¬ SorgenfreyLineClosedInLindelofCp`. Under pointwise addition `C_p(X)` is a
Hausdorff topological group, so a closed copy of the Sorgenfrey line in a Lindelöf `C_p(X)` would
contradict `TbeOp0688.disproved` (the Sorgenfrey line is not a closed subspace of any Lindelöf
topological group). No published source recording this answer was found.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0432

/-- A closed embedding of the Sorgenfrey line into a Lindelöf `C_p(X)` would be a closed embedding
into a Lindelöf Hausdorff topological group (the additive group of `C_p(X)`). -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ CpTheoryAndFunctionSpaces.SorgenfreyLineClosedInLindelofCp := by
  rintro ⟨X, t, f, -, hL, hf⟩
  let A : AddSubgroup (X → ℝ) :=
    { carrier := {g | Continuous g}
      zero_mem' := continuous_const
      add_mem' := fun hx hy => hx.add hy
      neg_mem' := fun hx => hx.neg }
  let G := Multiplicative A
  have hL' : LindelofSpace G := hL
  have ht : IsTopologicalGroup G :=
    { continuous_mul := (continuous_add : Continuous fun p : A × A => p.1 + p.2)
      continuous_inv := (continuous_neg : Continuous fun x : A => -x) }
  have hT : T2Space G := inferInstanceAs (T2Space A)
  exact noGroup ⟨G, inferInstance, inferInstance, ht, hT, hL', f, hf⟩

/-- No Tychonoff space `X` has a Lindelöf `C_p(X)` containing a closed copy of the Sorgenfrey
line. -/
theorem disproved :
    ¬ CpTheoryAndFunctionSpaces.SorgenfreyLineClosedInLindelofCp :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp0432

end
end _Consolidated_002

-- Source: TbeOp0433.lean
section _Consolidated_003

/-!
# TBE-OP-0433: no Lindelöf topological vector space contains a closed Sorgenfrey line

We prove `disproved : ¬ SorgenfreyLineClosedInLindelofTvs`. The additive group of a Hausdorff real
topological vector space is a Hausdorff topological group, so this is a corollary of
`TbeOp0688.disproved` (the Sorgenfrey line is not a closed subspace of any Lindelöf topological
group). No published source recording this answer was found.

The argument for TBE-OP-0688 and its Lean proof were written by OpenAI's Codex (GPT-6.2 Astra);
this reduction was written by Claude (Anthropic's AI model). Both were checked by Claude agents
and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0433

/-- A closed embedding of the Sorgenfrey line into a Lindelöf Hausdorff real topological vector
space would be a closed embedding into a Lindelöf Hausdorff topological group (its additive
group). -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ Opit1MobiOrderedCpMauldin.SorgenfreyLineClosedInLindelofTvs := by
  rintro ⟨E, g, m, t, f, hE, hL, hf⟩
  let G := Multiplicative E
  have ht : IsTopologicalGroup G :=
    { continuous_mul := hE.2.1
      continuous_inv := hE.2.2.1 }
  exact noGroup ⟨G, inferInstance, inferInstance, ht, hE.1, hL, f, hf⟩

/-- No Lindelöf Hausdorff real topological vector space contains a closed copy of the Sorgenfrey
line. -/
theorem disproved :
    ¬ Opit1MobiOrderedCpMauldin.SorgenfreyLineClosedInLindelofTvs :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp0433

end
end _Consolidated_003

-- Source: TbeOp0632.lean
section _Consolidated_004

/-!
# TBE-OP-0632: no Lindelöf locally convex space contains a closed Sorgenfrey line

We prove `disproved : ¬ SorgenfreyLineClosedInLindelofLctvs`. The additive group of a Hausdorff
locally convex real topological vector space is a Hausdorff topological group, so this follows
from `TbeOp0688.disproved` (the Sorgenfrey line is not a closed subspace of any Lindelöf
topological group). Local convexity plays no role; the same argument applies to every Hausdorff
real topological vector space. No published source recording this answer was found.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0632

/-- A closed embedding of the Sorgenfrey line into a Lindelöf locally convex space would be a
closed embedding into a Lindelöf Hausdorff topological group (its additive group). -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ Opit1MobiOrderedCpMauldin.SorgenfreyLineClosedInLindelofLctvs := by
  rintro ⟨E, g, m, t, f, hE, hL, hf⟩
  let G := Multiplicative E
  have ht : IsTopologicalGroup G :=
    { continuous_mul := hE.1.2.1
      continuous_inv := hE.1.2.2.1 }
  exact noGroup ⟨G, inferInstance, inferInstance, ht, hE.1.1, hL, f, hf⟩

/-- No Lindelöf Hausdorff locally convex real topological vector space contains a closed copy of
the Sorgenfrey line. -/
theorem disproved :
    ¬ Opit1MobiOrderedCpMauldin.SorgenfreyLineClosedInLindelofLctvs :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp0632

end
end _Consolidated_004

-- Source: TbeOp0666.lean
section _Consolidated_005

/-!
# TBE-OP-0666: a Lindelöf space that is closed in no Lindelöf topological group

We prove `disproved : ¬ ArhangelskiiEveryLindelofClosedInLindelofGroup`. The Sorgenfrey line is a
Lindelöf Tychonoff space, and by `TbeOp0688.disproved` it is not a closed subspace of any
Lindelöf topological group. No published source recording this answer was found.

The argument for TBE-OP-0688 and its Lean proof were written by OpenAI's Codex (GPT-6.2 Astra);
this reduction was written by Claude (Anthropic's AI model). Both were checked by Claude agents
and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0666

/-- Not every Lindelöf Tychonoff space is a closed subspace of a Lindelöf Hausdorff topological
group: the Sorgenfrey line is a counterexample. -/
theorem disproved :
    ¬ Opit1GeneralContinuaAlgCp.ArhangelskiiEveryLindelofClosedInLindelofGroup := fun h =>
  TbeOp0688.disproved (h SorgenfreyLine inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp0666

end
end _Consolidated_005

-- Source: TbeOp1139.lean
section _Consolidated_006

/-!
# TBE-OP-1139: no Lindelöf group topology on `A_a(S)` with `S` closed

We prove `disproved : ¬ FreeAbelianGroupSorgenfreyLindelofTopologyClosed`. The abelianization of
the free group on the Sorgenfrey line `S` satisfies the universal property of the abstract free
abelian group; a Lindelöf Hausdorff group topology on it in which `S` is closed would contradict
`TbeOp0688.disproved` (the Sorgenfrey line is not a closed subspace of any Lindelöf topological
group). No published source recording this answer was found.

The argument for TBE-OP-0688 and its Lean proof were written by OpenAI's Codex (GPT-6.2 Astra);
this reduction was written by Claude (Anthropic's AI model). Both were checked by Claude agents
and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1139

/-- The abelianization of the free group on `X` is an abstract free abelian group on `X`. -/
theorem isAbstractFreeAbelianGroup_abelianization_freeGroup (X : Type) :
    ArhangelskiiTkachenkoGroups2.IsAbstractFreeAbelianGroup X (Group.Abelianization (FreeGroup X))
      (fun x => Group.Abelianization.of (FreeGroup.of x)) := by
  intro H _ f
  refine ⟨Group.Abelianization.lift (FreeGroup.lift f), fun x => by simp, fun g hg => ?_⟩
  refine Group.Abelianization.hom_ext _ _ (FreeGroup.ext_hom _ _ fun x => ?_)
  simp [hg]

/-- A Lindelöf Hausdorff group topology on the free abelian group over the Sorgenfrey line in
which the line is closed would give a closed embedding into a Lindelöf Hausdorff topological
group. -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ ArhangelskiiTkachenkoGroups2.FreeAbelianGroupSorgenfreyLindelofTopologyClosed := by
  intro h
  obtain ⟨t, hG, hT, hL, he⟩ := h _ _ (isAbstractFreeAbelianGroup_abelianization_freeGroup _)
  exact noGroup
    ⟨Group.Abelianization (FreeGroup SorgenfreyLine), inferInstance, t, hG, hT, hL, _, he⟩

/-- The abstract free abelian group over the Sorgenfrey line admits no Lindelöf Hausdorff group
topology in which the line is a closed subspace. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups2.FreeAbelianGroupSorgenfreyLindelofTopologyClosed :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp1139

end
end _Consolidated_006

-- Source: TbeOp1520.lean
section _Consolidated_007

/-!
# TBE-OP-1520: no Lindelöf group topology on `F_a(S)` with `S` closed

We prove `disproved : ¬ FreeGroupSorgenfreyLindelofTopologyClosed`. Mathlib's `FreeGroup` on the
Sorgenfrey line `S` satisfies the universal property of the abstract free group; a Lindelöf
Hausdorff group topology on it in which `S` is closed would contradict `TbeOp0688.disproved`
(the Sorgenfrey line is not a closed subspace of any Lindelöf topological group). The same
argument answers the abelian case (`A_a(S)`) negatively. No published source recording this
answer was found.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1520

/-- A Lindelöf Hausdorff group topology on the free group over the Sorgenfrey line in which the
line is closed would give a closed embedding into a Lindelöf Hausdorff topological group. -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ ArhangelskiiTkachenkoGroups2.FreeGroupSorgenfreyLindelofTopologyClosed := by
  intro h
  have hf : ArhangelskiiTkachenkoGroups2.IsAbstractFreeGroup SorgenfreyLine
      (FreeGroup SorgenfreyLine) FreeGroup.of := by
    intro H _ f
    exact ⟨FreeGroup.lift f, fun _ => FreeGroup.lift_apply_of, fun g hg =>
      MonoidHom.ext fun x => FreeGroup.lift_unique g hg⟩
  obtain ⟨t, hG, hT, hL, he⟩ := h _ _ hf
  exact noGroup ⟨FreeGroup SorgenfreyLine, inferInstance, t, hG, hT, hL, FreeGroup.of, he⟩

/-- The abstract free group over the Sorgenfrey line admits no Lindelöf Hausdorff group topology
in which the line is a closed subspace. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups2.FreeGroupSorgenfreyLindelofTopologyClosed :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp1520

end
end _Consolidated_007

-- Source: TbeOp0780.lean
section _Consolidated_008

/-!
# Homogeneous compacta of countable tightness are `p`-sequential for some `p ∈ ω*`

Problem TBE-OP-0780 asks Comfort and García-Ferreira's question (Comfort's Question 1A.13(b) in
*Open Problems in Topology*, p. 320; García-Ferreira's Question 3.13) whether every compact
Hausdorff homogeneous space of countable tightness is `p`-sequential for some free ultrafilter `p`
on `ℕ`. The answer is yes. García-Ferreira (Comment. Math. Univ. Carolin. 32 (1991), Theorem 3.12)
showed that a space of countable tightness with at most `𝔠` points is `FU(p)`, hence
`p`-sequential, for some `p ∈ ω*`, using the fact that any `𝔠` ultrafilters on `ℕ` have a common
Rudin–Keisler upper bound (Comfort–Negrepontis); and de la Vega's theorem (TBE-OP-0080) supplies
the cardinality bound. Both sources of the question remark that Arhangel'skiĭ's conjectured
cardinality bound would answer it in this way.

## Main results

* `exists_isPSequential_of_mk_le_continuum` (in `TbeOp0780/PSequential.lean`): a countably tight
  space with at most `𝔠` points is `p`-sequential for some `p ∈ ω*`.
* `proved`: the problem statement.

García-Ferreira's paper and the source question were read directly in writing these files; the
Rudin–Keisler upper bound is proved here with our own finite-pattern argument.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0780

/-- **TBE-OP-0780** holds: every compact Hausdorff homogeneous space of countable tightness is
`p`-sequential for some free ultrafilter `p` on `ℕ`. -/
theorem proved : Opit1GeneralContinuaAlgCp.ComfortCompactHomogeneousCountablyTightIsPSequential :=
  fun X _ _ _ hX _ ↦
    exists_isPSequential_of_mk_le_continuum X (TbeOp0080.mk_le_continuum_of_isHomogeneousSpace hX)

end TopologyByExample.OpenProblems.Solutions.TbeOp0780

end
end _Consolidated_008

-- Source: TbeOp0801.lean
section _Consolidated_009

/-!
# Failure of Michael's selection principle in complete metrizable vector spaces

TBE-OP-0801 and TBE-OP-1379 fail for the whole space of half-summable real sequences,
which also answers TBE-OP-0770 and TBE-OP-1001. The same compact test applied in an
arbitrary non-locally-convex metrizable vector space refutes TBE-OP-0771.

The construction uses the finite simplex obstruction suggested by Filippov's example
for Michael's question on convex Gδ sets. Here every face is compact in the ambient
space. The vertices become small while their convex hulls escape a fixed neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SelectionObstruction

open Half

/-- The general non-locally-convex absolute selector of TBE-OP-0771 cannot exist. -/
theorem disproved0771 :
    ¬ RecentProgress3Part2.RepovsSemenovNonLocallyConvexFSpaceAbsoluteSelector := by
  rintro ⟨E, ag, modE, top, hT, hcm, ha, hs, ⟨U, hU, hu, hbad⟩, hsel⟩
  let : ContinuousSMul ℝ E := ⟨hs⟩
  let : IsTopologicalAddGroup E := {
    continuous_add := ha
    continuous_neg := by
      have hneg : Continuous fun x : E => (-1 : ℝ) • x := continuous_const.smul continuous_id
      simpa only [neg_one_smul] using hneg }
  obtain ⟨X, t, F, hX, hm, hF, hopen, hno⟩ := counterexample U hU hu
    (fun V hV hv hc => hbad V hV hv fun _ hx _ hy _ ht ht' =>
      hc hx hy (sub_nonneg.mpr ht') ht (sub_add_cancel _ _))
  obtain ⟨f, hf, hf'⟩ := hsel X F inferInstance inferInstance (fun x =>
    ⟨(hF x).1, (hF x).2.1, fun _ hy _ hz _ ht ht' =>
      (hF x).2.2 hy hz (sub_nonneg.mpr ht') ht (sub_add_cancel _ _)⟩) hopen
  exact hno f hf hf'

private theorem half_test :
    ∃ (X : Type) (_ : TopologicalSpace X) (F : X → Set Space),
      CompactSpace X ∧ MetrizableSpace X ∧
      (∀ x, (F x).Nonempty ∧ IsClosed (F x) ∧ Convex ℝ (F x)) ∧
      (∀ V : Set Space, IsOpen V → IsOpen {x | (F x ∩ V).Nonempty}) ∧
      ∀ f : X → Space, Continuous f → (∀ x, f x ∈ F x) → False :=
  counterexample _ Metric.isOpen_ball (Metric.mem_ball_self one_pos) no_convex_nhds

/-- TBE-OP-1001 fails with the precise generated topology on half-summable sequences. -/
theorem disproved1001 :
    ¬ RecentProgress3Part2.DobrowolskiLHalfAbsoluteSelectorCompactMetric := by
  intro h
  obtain ⟨X, t, F, hX, hm, hF, hopen, hno⟩ := half_test
  have hp := h X F hX hm
  change (∀ x, (F x).Nonempty ∧ @IsClosed Space statedTopology (F x) ∧
    ∀ y ∈ F x, ∀ z ∈ F x, ∀ r : ℝ, 0 ≤ r → r ≤ 1 →
      ∃ u ∈ F x, ∀ i, coord u i = (1 - r) * coord y i + r * coord z i) →
    (∀ U : Set Space, @IsOpen Space statedTopology U → IsOpen {x | (F x ∩ U).Nonempty}) →
    ∃ f : X → Space, @Continuous X Space _ statedTopology f ∧ ∀ x, f x ∈ F x at hp
  rw [statedTopology_eq] at hp
  obtain ⟨f, hf, hf'⟩ := hp (fun x => ⟨(hF x).1, (hF x).2.1, fun y hy z hz r hr hr' =>
    ⟨(1 - r) • y + r • z, (hF x).2.2 hy hz (sub_nonneg.mpr hr') hr (sub_add_cancel _ _),
      fun _ => rfl⟩⟩) hopen
  exact hno f hf hf'

/-- TBE-OP-0770 already fails on compact metrizable spaces. -/
theorem disproved0770 :
    ¬ RecentProgress3Part2.DobrowolskiLHalfAbsoluteSelectorParacompact := by
  intro h
  apply disproved1001
  intro X t F hc hm
  exact h X F inferInstance inferInstance

/-- The compact metric variant of Michael's Question 3.4, TBE-OP-1379. -/
theorem disproved1379 :
    ¬ Opit1GeneralContinuaAlgCp.MichaelSelectionCompleteMetrizableTvsCompactMetric := by
  intro h
  obtain ⟨X, t, F, hX, hm, hF, hopen, hno⟩ := half_test
  let K : Set Space := univ
  let g (y : Space) : ↥K := ⟨y, mem_univ _⟩
  have hg : Continuous g := continuous_id.subtype_mk _
  let φ (x : X) := (Subtype.val : ↥K → Space) ⁻¹' F x
  have hl : Opit1GeneralContinuaAlgCp.IsLowerSemicontinuousMulti φ := by
    intro V hV
    have hhit : {x | (φ x ∩ V).Nonempty} = {x | (F x ∩ g ⁻¹' V).Nonempty} := by
      ext x
      exact ⟨fun ⟨y, hy, hyV⟩ => ⟨y.val, hy, hyV⟩, fun ⟨y, hy, hyV⟩ => ⟨g y, hy, hyV⟩⟩
    rw [hhit]
    exact hopen _ (hV.preimage hg)
  have hp := h X Space hX hm inferInstance continuous_add continuous_neg continuous_smul
    K isClosed_univ (fun _ _ _ _ _ _ _ => mem_univ _) φ hl
  have himage (x : X) : Subtype.val '' φ x = F x :=
    Subset.antisymm (image_preimage_subset _ _) fun y hy => ⟨g y, hy, rfl⟩
  have hp' : ∀ x, (φ x).Nonempty ∧ IsClosed (φ x) ∧
      Opit1GeneralContinuaAlgCp.IsRealConvex (Subtype.val '' φ x) := by
    intro x
    rw [himage]
    obtain ⟨⟨y, hy⟩, hcl, hc⟩ := hF x
    exact ⟨⟨g y, hy⟩, hcl.preimage continuous_subtypeVal, fun _ hz _ hw _ hr hr' =>
      hc hz hw hr (sub_nonneg.mpr hr') (add_sub_cancel _ _)⟩
  obtain ⟨f, hf, hf'⟩ := hp hp'
  exact hno _ (continuous_subtypeVal.comp hf) hf'

/-- Michael's selection question for complete metrizable real TVSs, TBE-OP-0801. -/
theorem disproved0801 :
    ¬ Opit1GeneralContinuaAlgCp.MichaelSelectionCompleteMetrizableTvs := by
  intro h
  apply disproved1379
  intro X Y tX a m tY hc hm
  exact h X Y inferInstance inferInstance

end TopologyByExample.OpenProblems.Solutions.SelectionObstruction

end
end _Consolidated_009

-- Source: TbeOp0930.lean
section _Consolidated_010

/-!
# TBE-OP-0930. Embedding hereditarily indecomposable continua in powers of the pseudo-arc

Write an arc-like compact metric target as a limit of intervals with surjective
bonding maps. At each level, the maps to a cube with small fibers form a dense
open subset of the continuous function space. The coordinatewise bonding maps
act on this space with dense range by approximate lifting. A compatible choice
of maps at all levels gives the desired embedding.

This file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Topology unitInterval
namespace TopologyByExample.OpenProblems.Bellamy

open TopologyByExample.ArcLike TopologyByExample.SequentialInverseLimit
open Opit2Ch18To37 PearlTopologyProceedings2

variable {X : Type*} [MetricSpace X] [CompactSpace X] {n m : ℕ}

private theorem small_fibers_open {Y : Type*} [MetricSpace Y] (ε : ℝ) :
    IsOpen {f : C(X, Y) | HasSmallFibers f ε} := by
  apply Metric.isOpen_iff.mpr
  intro f hf
  obtain ⟨δ, hδ, h⟩ := HasSmallFibers.exists_uniform_control f.continuous hf
  refine ⟨δ / 2, half_pos hδ, ?_⟩
  intro g hg x y he
  have hb := (ContinuousMap.dist_lt_iff (half_pos hδ)).mp (Metric.mem_ball.mp hg)
  apply h
  have hx := hb x
  rw [he, dist_comm] at hx
  exact (dist_triangle _ (g y) _).trans_lt
    ((add_lt_add hx (hb y)).trans_eq (add_halves _))

private def cubeMap (m : ℕ) (b : C(I, I)) : C(Fin m → I, Fin m → I) where
  toFun x i := b (x i)
  continuous_toFun := continuous_pi fun i ↦ b.continuous.comp (continuous_apply i)

private theorem dense_postcomp (hn : HasNestedSubcontinua X) {b : C(I, I)}
    (hb : Surjective b) :
    DenseRange ((cubeMap m b).comp : C(X, Fin m → I) → C(X, Fin m → I)) := by
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  apply Metric.denseRange_iff.mpr
  intro f ε hε
  let F (i : Fin m) : C(X, I) :=
    ⟨fun x ↦ f x i, (continuous_apply i).comp f.continuous⟩
  choose g hg using fun i ↦ approximate_lift hn b hb (F i) hε
  refine ⟨ContinuousMap.pi g, ?_⟩
  rw [dist_comm]
  exact (ContinuousMap.dist_lt_iff hε).mpr fun x ↦
    (dist_pi_lt_iff hε).mpr fun i ↦ hg i x

/-- A compact metric space of dimension at most `n` with nested intersecting
subcontinua embeds in the `m`th power of any arc-like compact metric space
when `m ≥ 2 * n + 1`. -/
theorem embeds_power_of_interval_maps {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    (hY : HasIntervalMaps Y) (hn : HasNestedSubcontinua X)
    (hd : CoveringDimLe n X) (hm : 2 * n + 1 ≤ m) :
    ∃ e : X → (Fin m → Y), IsEmbedding e := by
  obtain ⟨b, hb, ⟨H⟩⟩ := hY.exists_onto_inverse_limit_homeomorph
  let B (j : ℕ) : C(C(X, Fin m → I), C(X, Fin m → I)) :=
    ⟨(cubeMap m (b j)).comp, ContinuousMap.continuous_postcomp _⟩
  let D (j : ℕ) := {f : C(X, Fin m → I) | HasSmallFibers f (1 / (j + 1 : ℝ))}
  have hD (j) : Dense (D j) := by
    apply Metric.dense_iff.mpr
    intro f ε hε
    obtain ⟨g, hg, hgf⟩ :=
      approximate_small_fibers hd hm f (show 0 < 1 / (j + 1 : ℝ) by positivity) hε
    exact ⟨g, hgf, hg⟩
  obtain ⟨f, hf, hbond⟩ := compatible_sequence B D
    (fun j ↦ dense_postcomp hn (hb j)) (fun _ ↦ small_fibers_open _) hD
  let F (i : Fin m) (j : ℕ) : C(X, I) :=
    ⟨fun x ↦ f j x i, (continuous_apply i).comp (f j).continuous⟩
  have hF (i j x) : b j (F i (j + 1) x) = F i j x :=
    congrFun (DFunLike.congr_fun (hbond j) x) i
  let G (i : Fin m) := lift (X := fun _ ↦ I) b (F i) (hF i)
  let e (x : X) (i : Fin m) := H.symm (G i x)
  have he : Continuous e := continuous_pi fun i ↦ H.symm.continuous.comp (G i).continuous
  refine ⟨e, (he.isClosedEmbedding ?_).isEmbedding⟩
  intro x y hxy
  by_contra h
  obtain ⟨j, hj⟩ := exists_nat_one_div_lt (dist_pos.mpr h)
  apply hj.not_ge
  apply le_of_lt
  apply hf j x y
  funext i
  exact congrArg (fun z : Limit (X := fun _ ↦ I) b ↦ z.val j)
    (H.symm.injective (congrFun hxy i))

/-- In particular, any chainable metric continuum can be used in place of
the chosen model of the pseudo-arc. -/
theorem embeds_chainable_power {Y : Type*} [MetricSpace Y]
    (hy : IsChainableContinuum Y) (hi : IsHereditarilyIndecomposable X)
    (hd : CoveringDimLe n X) : ∃ e : X → (Fin (2 * n + 1) → Y), IsEmbedding e := by
  have : CompactSpace Y := hy.1.1.2.1
  refine embeds_power_of_interval_maps ?_ (nested_of_hi hi) hd le_rfl
  intro ε hε
  obtain ⟨f, hf, hs, hm⟩ := hy.2 ε hε
  exact ⟨⟨f, hf⟩, hs, fun x y h ↦ hm _ x y h rfl⟩

/-- Bellamy's Conjecture 6 for the repository's constructed pseudo-arc. -/
theorem bellamy_n_dim_hi : BellamyNDimHiEmbedsTwoNPlusOnePseudoArcs := by
  intro n X _ hx hi hd
  have : TopologicalSpace.MetrizableSpace X := hx.2
  let := TopologicalSpace.metrizableSpaceMetric X
  have : CompactSpace X := hx.1.2.1
  exact embeds_power_of_interval_maps PseudoArcConstruction.arc_like
    (nested_of_hi hi) hd le_rfl

/-- TBE-OP-0506. Bellamy's Conjecture 5 follows by choosing a dimension bound. -/
theorem bellamy_finite_dim_hi : BellamyFiniteDimHiEmbedsFiniteProductPseudoArcs := by
  rintro X _ hx hi ⟨n, hd⟩
  exact ⟨2 * n + 1, bellamy_n_dim_hi n X hx hi hd⟩

/-- TBE-OP-2516. Lewis's Problem 134 supplies the dimension bound explicitly. -/
theorem lewis134 : Lewis134BellamyFiniteDimHiEmbedsFiniteProductPseudoArcs := by
  intro X _ n hx hi hd
  exact ⟨2 * n + 1, bellamy_n_dim_hi n X hx hi hd⟩

/-- TBE-OP-2926. In dimension one the bound in Lewis's Problem 135 is three. -/
theorem lewis135 : Lewis135BellamyCurveHiEmbedsThreePseudoArcs := by
  intro X _ hx hi hd _
  exact bellamy_n_dim_hi 1 X hx hi hd

end TopologyByExample.OpenProblems.Bellamy

end
end
end _Consolidated_010

-- Source: TbeOp0460.lean
section _Consolidated_011

/-!
# Resolution of `TBE-OP-0460`

Refutes `ArhangelskiiUniversalSeparableMetricGroupDimN` (OPIT II, Ch. 41, Question 7, `τ = ω`,
non-abelian) at `n = 1` in ZFC: any Hausdorff topological group `G` admitting topological group
embeddings of both `Multiplicative ℝ` and `Circle` contains a closed copy of the square `[0, 1]²`
via `(s, t) ↦ φ (ofAdd s) * ψ (exp (π t))` (no commutativity of `G` is required), contradicting
`CoveringDimLe 1 G` via Brouwer's dimension theorem (`TbeOp0478`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Real TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.TbeOp0478

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0460

/-- If the real line and the circle embed as topological subgroups of a (not necessarily abelian)
Hausdorff topological group `G`, then the square `[0, 1]²` has a closed embedding into `G`. -/
theorem exists_isClosedEmbedding_square_nonabelian {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (φ : Multiplicative ℝ →* G) (hφ : IsEmbedding φ)
    (ψ : Circle →* G) (hψ : IsEmbedding ψ) :
    ∃ f : (Fin 2 → unitInterval) → G, IsClosedEmbedding f := by
  let f : (Fin 2 → unitInterval) → G := fun x ↦
    φ (Multiplicative.ofAdd (x 0 : ℝ)) * ψ (Circle.exp (π * (x 1 : ℝ)))
  have hf : Continuous f := by
    refine (hφ.continuous.comp ?_).mul (hψ.continuous.comp ?_)
    · exact continuous_ofAdd.comp (continuous_subtypeVal.comp (continuous_apply 0))
    · exact Circle.exp.continuous.comp
        (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply 1)))
  refine ⟨f, hf.isClosedEmbedding fun x y hxy ↦ ?_⟩
  have hφψ : φ ((Multiplicative.ofAdd (y 0 : ℝ))⁻¹ * Multiplicative.ofAdd (x 0 : ℝ)) =
      ψ (Circle.exp (π * (y 1 : ℝ)) * (Circle.exp (π * (x 1 : ℝ)))⁻¹) := by
    dsimp only [f] at hxy
    rw [map_mul, map_inv, map_mul, map_inv]
    calc (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ * φ (Multiplicative.ofAdd (x 0 : ℝ))
        = (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ *
            (φ (Multiplicative.ofAdd (x 0 : ℝ)) * ψ (Circle.exp (π * (x 1 : ℝ)))) *
            (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by group
      _ = (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ *
            (φ (Multiplicative.ofAdd (y 0 : ℝ)) * ψ (Circle.exp (π * (y 1 : ℝ)))) *
            (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by rw [hxy]
      _ = ψ (Circle.exp (π * (y 1 : ℝ))) * (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by group
  have h0 := eq_one_of_mem_range φ hφ ψ hψ.continuous ⟨_, hφψ.symm⟩
  have h0_eq : Multiplicative.ofAdd (x 0 : ℝ) = Multiplicative.ofAdd (y 0 : ℝ) :=
    (inv_mul_eq_one.1 h0).symm
  have h0' : x 0 = y 0 := Subtype.ext (Multiplicative.ofAdd.injective h0_eq)
  rw [h0, map_one, eq_comm, map_mul, map_inv, mul_inv_eq_one] at hφψ
  have h1 := Circle.exp_injOn_Icc (a := 0) (b := π) (by linarith [pi_pos])
    ⟨mul_nonneg pi_pos.le (x 1).property.1, mul_le_of_le_one_right pi_pos.le (x 1).property.2⟩
    ⟨mul_nonneg pi_pos.le (y 1).property.1, mul_le_of_le_one_right pi_pos.le (y 1).property.2⟩
    (hψ.injective hφψ.symm)
  have h1' : x 1 = y 1 := Subtype.ext (mul_left_cancel₀ pi_pos.ne' h1)
  funext i
  fin_cases i
  · exact h0'
  · exact h1'

/-- Refutation of `TBE-OP-0460`: there is no universal 1-dimensional separable metrizable
Hausdorff topological group. -/
theorem not_arhangelskiiUniversalSeparableMetricGroupDimN :
    ¬ Opit2Ch38To55.ArhangelskiiUniversalSeparableMetricGroupDimN := by
  intro h
  obtain ⟨H, _, _, _, _, _, _, hdim, huniv⟩ := h 1
  have : T2Space (Multiplicative ℝ) := inferInstanceAs (T2Space ℝ)
  have : SeparableSpace (Multiplicative ℝ) := inferInstanceAs (SeparableSpace ℝ)
  have : MetrizableSpace (Multiplicative ℝ) := inferInstanceAs (MetrizableSpace ℝ)
  obtain ⟨φ, hφ⟩ := huniv (Multiplicative ℝ) inferInstance inferInstance inferInstance
    inferInstance realLine_coveringDimLe_one
  obtain ⟨ψ, hψ⟩ := huniv Circle inferInstance inferInstance inferInstance inferInstance
    circle_coveringDimLe_one
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_square_nonabelian φ hφ ψ hψ
  exact not_coveringDimLe_one_of_isClosedEmbedding hf hdim

end TopologyByExample.OpenProblems.Solutions.TbeOp0460

end
end _Consolidated_011

-- Source: WeakDimension/Hierarchy.lean
section _Consolidated_012

/-!
# The finite-cover hierarchy of compact metrizable spaces

On compact metrizable spaces, weak infinite-dimensionality is the `2`-C condition.
We compare the two versions of `m`-C used by the catalogue and apply this comparison
to the hierarchy and product questions.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

variable {X : Type}

/-- Two refining sets containing the same point must be equal in a disjoint family. -/
private theorem pairwiseDisjoint_iff_encard (V : Set (Set X)) :
    V.PairwiseDisjoint id ↔ ∀ x : X, {v ∈ V | x ∈ v}.encard ≤ 1 := by
  constructor
  · intro h x
    apply encard_le_one_iff.mpr
    intro a b ha hb
    by_contra hne
    exact Set.disjoint_left.mp (h ha.1 hb.1 hne) ha.2 hb.2
  · intro h a ha b hb hne
    exact Set.disjoint_left.mpr fun x hxa hxb ↦
      hne (encard_le_one_iff.mp (h x) a b ⟨ha, hxa⟩ ⟨hb, hxb⟩)

variable [TopologicalSpace X] {m : ℕ}

/-- The two catalogue predicates for `m`-C agree. -/
theorem opit_mC_iff_qagt_mC : Opit2Ch57To70.IsMCSpace m X ↔ QagtPartQ1.IsMCSpace m X := by
  classical
  constructor
  · rintro ⟨hn, h₁, h⟩
    refine ⟨hn, h₁, fun U hU ↦ ?_⟩
    have hex := not_not.mp (h U hU)
    obtain ⟨V, hV, hc⟩ := hex
    exact ⟨V, fun n ↦ ⟨(hV n).1, (pairwiseDisjoint_iff_encard (V n)).mp (hV n).2⟩, hc⟩
  · rintro ⟨hn, h₁, h⟩
    refine ⟨hn, h₁, fun U hU hess ↦ ?_⟩
    obtain ⟨V, hV, hc⟩ := h U hU
    exact hess ⟨V, fun n ↦ ⟨(hV n).1, (pairwiseDisjoint_iff_encard (V n)).mpr (hV n).2⟩, hc⟩

private theorem exists_range_bool_eq {α : Type} {s : Set α} (hs : s.Finite)
    (hne : s.Nonempty) (hm : s.ncard ≤ 2) :
    ∃ f : Bool → α, range f = s := by
  classical
  by_cases htwo : s.ncard = 2
  · obtain ⟨a, b, _, rfl⟩ := ncard_eq_two.mp htwo
    exact ⟨fun i ↦ if i then b else a, by simp [Bool.range_eq]⟩
  · obtain h | ⟨a, h⟩ := (ncard_le_one_iff_eq hs).mp (by omega)
    · exact (hne.ne_empty h).elim
    · exact ⟨fun _ ↦ a, by simp [h]⟩

/-- Disjoint refinements can be indexed by the original covers. Compactness then
bounds the number of rows needed to cover the space. -/
private theorem selects_of_disjoint_refinement [CompactSpace X]
    {U : ℕ → Bool → Set X} {V : ℕ → Set (Set X)}
    (hV : ∀ n, (∀ v ∈ V n, IsOpen v ∧ ∃ u ∈ range (U n), v ⊆ u) ∧
        (V n).PairwiseDisjoint id) (hc : ⋃ n, ⋃₀ V n = univ) : Selects U := by
  have key (n : ℕ) (v : V n) : ∃ b, v.val ⊆ U n b := by
    obtain ⟨_, ⟨b, rfl⟩, hsub⟩ := ((hV n).1 _ v.property).2
    exact ⟨b, hsub⟩
  choose label hlabel using key
  let W (n : ℕ) (b : Bool) := ⋃ v : V n, ⋃ _ : label n v = b, v.val
  have hopen (n : ℕ) (b : Bool) : IsOpen (W n b) :=
    isOpen_iUnion fun v ↦ isOpen_iUnion fun _ ↦ ((hV n).1 _ v.property).1
  have hcover (x : X) : x ∈ ⋃ n, ⋃ b, W n b := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ n, ⋃₀ V n)
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp hn
    exact mem_iUnion₂.mpr ⟨n, label n ⟨v, hv⟩, mem_iUnion₂.mpr ⟨⟨v, hv⟩, rfl, hx⟩⟩
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (fun n ↦ ⋃ b, W n b)
    (fun n ↦ isOpen_iUnion (hopen n)) (fun x _ ↦ hcover x)
  obtain ⟨N, hN⟩ := F.finite_toSet.bddAbove
  refine ⟨W, N + 1, fun n b ↦ ⟨hopen n b, ?_⟩, ?_, fun x ↦ ?_⟩
  · intro x hx
    obtain ⟨v, rfl, hv⟩ := mem_iUnion₂.mp hx
    exact hlabel n v hv
  · intro n a b hab
    apply Set.disjoint_left.mpr
    intro x hxa hxb
    obtain ⟨v, rfl, hv⟩ := mem_iUnion₂.mp hxa
    obtain ⟨w, rfl, hw⟩ := mem_iUnion₂.mp hxb
    exact Set.disjoint_left.mp
      ((hV n).2 v.property w.property (fun h ↦ hab (congrArg (label n) (Subtype.ext h)))) hv hw
  · obtain ⟨n, hn, hx⟩ := mem_iUnion₂.mp (hF (mem_univ x))
    exact ⟨n, Nat.lt_succ_of_le (hN hn), mem_iUnion.mp hx⟩

/-- On compact spaces, `m`-C with `m ≥ 2` implies weak infinite-dimensionality. -/
theorem weak_of_opit_mC [CompactSpace X] (hm : 2 ≤ m)
    (h : Opit2Ch57To70.IsMCSpace m X) : IsWeaklyInfiniteDimensional X := by
  classical
  let := h.1
  apply weak_of_binaryTest
  intro U hU
  have hcov (n : ℕ) : ⋃₀ range (U n) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨b, hb⟩ := (hU n).2 x
    exact mem_sUnion.mpr ⟨_, mem_range_self b, hb⟩
  have hcard (n : ℕ) : (range (U n)).ncard ≤ 2 := by
    rw [Bool.range_eq]
    simpa using ncard_insert_le (U n false) {U n true}
  have hex := not_not.mp (h.2.2 (fun n ↦ range (U n)) (fun n ↦
    ⟨by rintro _ ⟨b, rfl⟩; exact (hU n).1 b, hcov n, finite_range _, (hcard n).trans hm⟩))
  obtain ⟨V, hV, hc⟩ := hex
  exact selects_of_disjoint_refinement hV hc

/-- On compact normal `T₁` spaces, weak infinite-dimensionality implies `2`-C. -/
theorem opit_twoC_of_weak [CompactSpace X] [NormalSpace X] [T1Space X]
    (h : IsWeaklyInfiniteDimensional X) : Opit2Ch57To70.IsMCSpace 2 X := by
  classical
  refine ⟨inferInstance, inferInstance, fun U hU hess ↦ hess ?_⟩
  rcases isEmpty_or_nonempty X with hEmpty | hNonempty
  · refine ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp, by simp⟩, eq_univ_of_forall isEmptyElim⟩
  · have hne (n : ℕ) : (U n).Nonempty := by
      obtain ⟨x⟩ := hNonempty
      obtain ⟨u, hu, _⟩ := mem_sUnion.mp ((hU n).2.1.symm ▸ mem_univ x : x ∈ ⋃₀ U n)
      exact ⟨u, hu⟩
    choose W hW using fun n ↦ exists_range_bool_eq (hU n).2.2.1 (hne n) (hU n).2.2.2
    have hopen : Covers W := by
      intro n
      refine ⟨fun b ↦ (hU n).1 _ (hW n ▸ mem_range_self b), fun x ↦ ?_⟩
      obtain ⟨u, hu, hx⟩ := mem_sUnion.mp ((hU n).2.1.symm ▸ mem_univ x : x ∈ ⋃₀ U n)
      obtain ⟨b, rfl⟩ := (show u ∈ range (W n) from (hW n).symm ▸ hu)
      exact ⟨b, hx⟩
    obtain ⟨V, N, hV, hd, hc⟩ := binaryTest_of_weak h W hopen
    refine ⟨fun n ↦ range (V n), fun n ↦ ⟨?_, ?_⟩, eq_univ_of_forall fun x ↦ ?_⟩
    · rintro _ ⟨b, rfl⟩
      exact ⟨(hV n b).1, W n b, hW n ▸ mem_range_self b, (hV n b).2⟩
    · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
      exact hd n (fun he ↦ hab (congrArg (V n) he))
    · obtain ⟨n, _, b, hb⟩ := hc x
      exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr ⟨_, mem_range_self b, hb⟩⟩

/-- The `2`-C predicate in OPIT is weak infinite-dimensionality on compact normal
`T₁` spaces. -/
theorem opit_twoC_iff_weak [CompactSpace X] [NormalSpace X] [T1Space X] :
    Opit2Ch57To70.IsMCSpace 2 X ↔ IsWeaklyInfiniteDimensional X :=
  ⟨weak_of_opit_mC le_rfl, opit_twoC_of_weak⟩

/-- The `2`-C predicate in QAGT is weak infinite-dimensionality on compact normal
`T₁` spaces. -/
theorem qagt_twoC_iff_weak [CompactSpace X] [NormalSpace X] [T1Space X] :
    QagtPartQ1.IsMCSpace 2 X ↔ IsWeaklyInfiniteDimensional X :=
  opit_mC_iff_qagt_mC.symm.trans opit_twoC_iff_weak

/-- The two catalogue predicates for property C agree. -/
theorem opit_C_iff : Opit2Ch57To70.IsCSpace X ↔ IsCSpace X := by
  classical
  exact ⟨fun h U hU ↦ not_not.mp (h U hU), fun h U hU hess ↦ hess (h U hU)⟩

/-- A normal `T₁` space with property C satisfies every `m`-C condition. -/
theorem opit_mC_of_propertyC [NormalSpace X] [T1Space X] (h : IsCSpace X) :
    Opit2Ch57To70.IsMCSpace m X :=
  ⟨inferInstance, inferInstance, fun U hU ↦ opit_C_iff.mpr h U fun n ↦ ⟨(hU n).1, (hU n).2.1⟩⟩

/-- TBE-OP-0091 is equivalent to the conjunction of TBE-OP-1643 and TBE-OP-1644. -/
theorem tbe_op_0091_iff_hierarchy :
    WeaklyInfiniteDimCompactMetricIsCSpace ↔
      Opit2Ch57To70.FedorchukCompactMetricCEqOmegaC ∧
      Opit2Ch57To70.FedorchukCompactMetricMCStability := by
  constructor
  · intro h
    constructor
    · intro X t hc hm hmc
      exact opit_C_iff.mpr (h X hc hm (weak_of_opit_mC le_rfl (hmc 2 le_rfl)))
    · intro m hm X t hc hmet hmc
      exact opit_mC_of_propertyC (h X hc hmet (weak_of_opit_mC hm hmc))
  · rintro ⟨heq, hstep⟩ X t hc hm hw
    apply opit_C_iff.mp
    refine heq X hc hm fun m h₂ ↦ ?_
    induction m, h₂ using Nat.le_induction with
    | base => exact opit_twoC_of_weak hw
    | succ m h₂ ih => exact hstep m h₂ X hc hm ih

/-- TBE-OP-0086 and TBE-OP-3651 are equivalent, as the latter includes `m = 2`. -/
theorem tbe_op_0086_iff_tbe_op_3651 :
    ContinuaAndDimension.ProductWeaklyInfiniteDimCompacta ↔
      QagtPartQ1.FedorchukProductMCAndWidCompacta := by
  constructor
  · intro h m X Y tx ty hm hcX hmX hcY hmY hmc hwY
    have hwX := weak_of_opit_mC hm (opit_mC_iff_qagt_mC.mpr hmc)
    exact weak_iff_partitions.mpr
      (h X Y hcX hmX hcY hmY (weak_iff_partitions.mp hwX) (weak_iff_partitions.mp hwY))
  · intro h X Y tx ty hcX hmX hcY hmY hpX hpY
    exact weak_iff_partitions.mp
      (h 2 X Y le_rfl hcX hmX hcY hmY (qagt_twoC_iff_weak.mpr (weak_iff_partitions.mpr hpX))
        (weak_iff_partitions.mpr hpY))

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_012

-- Source: WeakDimension/Residual.lean
section _Consolidated_013

/-!
# Weak infinite-dimensionality of compact light restrictions

A closed subspace of the domain of a continuous map between compact metrizable spaces maps onto
a closed subspace of the codomain. If its intersections with the fibers are totally disconnected,
the restricted fibers are zero-dimensional. Thus a positive answer to the zero-dimensional-fiber
question gives weak infinite-dimensionality of the closed subspace when the target has that
property.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

/-- Weak infinite-dimensionality is inherited by closed subspaces. -/
theorem weak_of_isClosed {X : Type*} [TopologicalSpace X] (hw : IsWeaklyInfiniteDimensional X)
    {S : Set X} (hs : IsClosed S) : IsWeaklyInfiniteDimensional S := by
  have := weak_iff_weaklyInfiniteDimensionalSpace.mp hw
  exact weak_iff_weaklyInfiniteDimensionalSpace.mpr
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      hs.isClosedEmbedding_subtypeVal)

/-- Assume TBE-OP-0699 and let the codomain be weakly infinite-dimensional. A closed
subspace meeting each fiber in a totally disconnected set is weakly infinite-dimensional. -/
theorem weak_of_light_restriction (h : ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim)
    {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [MetrizableSpace X] [MetrizableSpace Y]
    {f : X → Y} (hf : Continuous f) (hy : IsWeaklyInfiniteDimensional Y)
    {S : Set X} (hs : IsClosed S) (ht : ∀ y, IsTotallyDisconnected (S ∩ f ⁻¹' {y})) :
    IsWeaklyInfiniteDimensional S := by
  have : CompactSpace S := isCompact_iff_compactSpace.mp hs.isCompact
  have himage := hs.isCompact.image hf
  have : CompactSpace ↥(f '' S) := isCompact_iff_compactSpace.mp himage
  let g := imageFactorization f S
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hw := weak_iff_partitions.mp (weak_of_isClosed hy himage.isClosed)
  refine weak_iff_partitions.mpr
    (h S (f '' S) inferInstance inferInstance inferInstance inferInstance g hg
      imageFactorization_surjective ?_ hw)
  intro y
  let T : Set S := g ⁻¹' {y}
  have : CompactSpace T :=
    isCompact_iff_compactSpace.mp ((isClosed_singleton.preimage hg).isCompact)
  have hsub : Subtype.val '' T ⊆ S ∩ f ⁻¹' {y.val} := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨x.property, congrArg Subtype.val (mem_singleton_iff.mp hx)⟩
  have htd : IsTotallyDisconnected (Subtype.val '' T) :=
    fun C hC ↦ ht y.val C (hC.trans hsub)
  have : TotallyDisconnectedSpace T :=
    totallyDisconnectedSpace_subtype_iff.mpr (IsEmbedding.subtypeVal.isTotallyDisconnected htd)
  exact Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := T))

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_013

-- Source: TbeOp0769.lean
section _Consolidated_014

/-!
# TBE-OP-0769. A nonproper join of proper ideal forcings

We refute the proposition as formulated with Borel hulls and no descriptive
complexity hypothesis on the family of small sets. Both ideals have small
singletons and every positive condition splits. The space is the product
of Cantor space and the real line. The metric bridge follows TbeOp0573.

The catalogue attributes the question to J. Zapletal, *Forcing Idealized*.
The argument here concerns the stated hypotheses, without any additional
definability conventions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0769

open Set Function Filter Topology
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.OrdinalCombinatorics

open TopologicalSpace

private theorem polish (X : Type) [TopologicalSpace X] [IsCompletelyMetrizableSpace X]
    [SecondCountableTopology X] : IsPolishSpace X := by
  let := completelyMetrizableMetric X
  have := complete_completelyMetrizableMetric X
  refine ⟨inferInstance, dist, fun _ _ => dist_nonneg, fun _ _ => dist_eq_zero,
    dist_comm, dist_triangle, ?_, ?_⟩
  · intro U
    rw [Metric.isOpen_iff]
    refine forall₂_congr fun x _ => ?_
    constructor
    · rintro ⟨r, hr, h⟩
      exact ⟨r, hr, fun y hy => h (by rwa [Metric.mem_ball, dist_comm])⟩
    · rintro ⟨r, hr, h⟩
      exact ⟨r, hr, fun {y} hy => h y (by rwa [Metric.mem_ball, dist_comm] at hy)⟩
  · intro u hu
    obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete (Metric.cauchySeq_iff.mpr hu)
    exact ⟨x, Metric.tendsto_atTop.mp hx⟩

/-- A positive set splits into two positive pieces along an open set.
In particular each condition admits incompatible refinements. -/
theorem splits {X : Type} [TopologicalSpace X] [T1Space X] [SecondCountableTopology X]
    {I : Set (Set X)} (hi : IsSigmaIdealOn I) (hs : ∀ x : X, {x} ∈ I)
    (p : IdealPoset X I) : ∃ U, IsOpen U ∧ p.val ∩ U ∉ I ∧ p.val \ U ∉ I := by
  classical
  by_contra h
  obtain ⟨u, hu⟩ := ((countable_countableBasis X).insert ∅).exists_eq_range
    (insert_nonempty _ _)
  let f := fun n => if p.val ∩ u n ∈ I then p.val ∩ u n else p.val \ u n
  have hsmall (n) : f n ∈ I := by
    have hb : u n ∈ insert ∅ (countableBasis X) := hu.symm ▸ mem_range_self n
    have ho : IsOpen (u n) := by
      rcases hb with hn | hn
      · rw [hn]
        exact isOpen_empty
      · exact isOpen_of_mem_countableBasis hn
    unfold f
    split
    · assumption
    · exact Classical.byContradiction fun hn => h ⟨_, ho, by assumption, hn⟩
  have hU := hi.2.2.2 f hsmall
  have hex : ∃ x ∈ p.val, x ∉ ⋃ n, f n := by
    by_contra! hn
    exact p.property.2 (hi.2.2.1 _ _ hU fun x hx => hn x hx)
  obtain ⟨x, hx, hx'⟩ := hex
  apply p.property.2
  refine hi.2.2.1 _ _ (small_union hi (hs x) hU) ?_
  intro y hy
  by_cases hxy : x = y
  · exact Or.inl hxy.symm
  obtain ⟨V, hv, hxv, hsub⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
    (show x ∈ ({y} : Set X)ᶜ from hxy) isOpen_compl_singleton
  obtain ⟨n, rfl⟩ := (show V ∈ range u from hu ▸ mem_insert_of_mem ∅ hv)
  apply Or.inr
  apply mem_iUnion_of_mem n
  unfold f
  split
  next hmem =>
    apply (hx' (mem_iUnion.mpr ⟨n, ?_⟩)).elim
    unfold f
    rw [ite_eq_left hmem]
    exact ⟨hx, hxv⟩
  · exact ⟨hy, fun hmem => hsub hmem rfl⟩

/-- The concrete pair of Borel-generated σ-ideals. Both contain all singletons,
both force properly, and their nontrivial join fails properness. -/
theorem counterexample :
    ∃ I J : Set (Set (Base × ℝ)), IsBorelSigmaIdeal I ∧ IsBorelSigmaIdeal J ∧
      (∀ x, {x} ∈ I) ∧ (∀ x, {x} ∈ J) ∧
      IsProperIdealForcing (Base × ℝ) I ∧ IsProperIdealForcing (Base × ℝ) J ∧
      univ ∉ generated I J ∧ ¬IsProperIdealForcing (Base × ℝ) (generated I J) := by
  have hnt := nontrivial_generated inseparable
  have hi := fibres_ideal left_nonempty
  have hj := fibres_ideal right_nonempty
  refine ⟨fibres left, fibres right, hi, hj, singleton_small _, singleton_small _,
    fibres_proper left_nonempty, fibres_proper right_nonempty, hnt, ?_⟩
  refine not_proper_of_events (generated_sigma hi.1 hj.1 hnt)
    (fun s a => Prod.fst ⁻¹' event s a)
    (fun s a => (event_borel s a).preimage measurable_fst)
    (fun s a b x => event_unique s a b x.1) ?_
  intro a
  obtain ⟨C, hc, hleft, hright⟩ := separator a
  rw [← preimage_iUnion, ← preimage_compl]
  exact cylinder_small (MeasurableSet.iUnion fun s => event_borel s a).compl hc hleft hright

/-- TBE-OP-0769 is false for Borel-generated ideals as in the given statement. -/
theorem disproved : ¬UnionOfTwoProperIdealsGeneratesProperForcing := by
  intro h
  obtain ⟨I, J, hi, hj, _, _, hpi, hpj, hnt, hnp⟩ := counterexample
  exact hnp (h (Base × ℝ) I J (polish _) hi hj hpi hpj hnt)

end TopologyByExample.OpenProblems.Solutions.TbeOp0769

end
end _Consolidated_014

-- Source: NiemytzkiQSet.lean
section _Consolidated_015

/-!
# The Niemytzki plane over a `Q`-set of size `ℵ₁`

Under `MA(σ-centred) + ¬CH` every set of reals of size `ℵ₁` is a `Q`-set (Silver), so the
Niemytzki plane over such a set is a perfectly normal (hence normal and countably paracompact),
separable, first-countable Hausdorff space whose `x`-axis is a closed discrete set of size `ℵ₁`.
By separability no uncountable family of disjoint open sets exists, so the axis cannot be
separated, and the extent `ℵ₁` exceeds the cellularity `ℵ₀`.

This refutes, in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` (certified by
`TopologyByExample.Forcing.model7aConsistentWithZFC`), the statements of TBE-OP-1257, 1700,
3688, 3689 and 4256, so their negations are consistent.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.NiemytzkiQSet

open TopologyByExample.SetTheory TopologyByExample.SuslinLine
open EncyclopediaAndHandbook
  (JonesInequalityCountablyParacompactSeparableNoUncountableClosedDiscrete)

/-- Under `MA(σ-centred) + ¬CH` there is a `Q`-set of reals of size `ℵ₁`. -/
theorem exists_isRealQSet_mk_eq_aleph_one (hMA : MartinsAxiomSigmaCentredFull)
    (hCH : ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1)) :
    ∃ A : Set ℝ, IsRealQSet A ∧ #A = Cardinal.aleph 1 := by
  obtain ⟨A, hA⟩ := Cardinal.le_mk_iff_exists_set.1
    (Cardinal.mk_real ▸ Cardinal.aleph_one_le_continuum : Cardinal.aleph 1 ≤ #ℝ)
  exact ⟨A, fun S hS ↦ GruenhageNyikos.exists_fSigma_of_maSigmaCentred_not_ch hMA hCH hA.le hS,
    hA⟩

variable {A : Set ℝ}

/-- In a separable space, a closed discrete set separated by disjoint open sets is countable. -/
theorem countable_of_separated {X : Type} [TopologicalSpace X] [SeparableSpace X] {D : Set X}
    (U : D → Set X) (hU : ∀ x : D, IsOpen (U x) ∧ (x : X) ∈ U x)
    (hdisj : Pairwise fun x y ↦ Disjoint (U x) (U y)) : #D ≤ Cardinal.aleph0 := by
  have : Countable D := Pairwise.countable_of_isOpen_disjoint hdisj (fun x ↦ (hU x).1)
    fun x ↦ ⟨x, (hU x).2⟩
  exact Cardinal.mk_le_aleph0

/-- The axis of the Niemytzki plane over a set of size `ℵ₁` cannot be separated by disjoint open
sets. -/
theorem not_separated_axisOver (hA : #A = Cardinal.aleph 1) :
    ¬ ∃ U : NiemytzkiOver.axisOver A → Set (NiemytzkiOver A),
      (∀ x : NiemytzkiOver.axisOver A, IsOpen (U x) ∧ (x : NiemytzkiOver A) ∈ U x) ∧
        Pairwise (fun x y ↦ Disjoint (U x) (U y)) := by
  rintro ⟨U, hU, hdisj⟩
  have h := countable_of_separated U hU hdisj
  rw [NiemytzkiOver.mk_axisOver, hA] at h
  exact absurd h (not_le.2 Cardinal.aleph0_lt_aleph_one)

/-- The Model 7a hypotheses give the Niemytzki plane over a `Q`-set of size `ℵ₁`. -/
theorem exists_qSet (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ∃ A : Set ℝ, IsRealQSet A ∧ #A = Cardinal.aleph 1 :=
  exists_isRealQSet_mk_eq_aleph_one h.2.1 h.2.2.1

/-- TBE-OP-1257: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a regular separable
countably paracompact space with an uncountable closed discrete set. -/
theorem not_op1257 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ JonesInequalityCountablyParacompactSeparableNoUncountableClosedDiscrete := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  have hc := hP (NiemytzkiOver A) inferInstance inferInstance inferInstance
    (NiemytzkiOver.countablyParacompactSpace hQ) _ NiemytzkiOver.isClosed_axisOver
    NiemytzkiOver.isDiscrete_axisOver
  have h1 : #(NiemytzkiOver.axisOver A) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 hc.to_subtype
  rw [NiemytzkiOver.mk_axisOver, hA] at h1
  exact absurd h1 (not_le.2 Cardinal.aleph0_lt_aleph_one)

/-- TBE-OP-1700: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a separable
first-countable countably paracompact Hausdorff space that is not collectionwise Hausdorff. -/
theorem not_op1700 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ Opit1SetTheoretic.TallSeparableCountablyParacompactCwn := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  exact not_separated_axisOver hA (hP (NiemytzkiOver A) inferInstance inferInstance inferInstance
    (NiemytzkiOver.countablyParacompactSpace hQ) _ NiemytzkiOver.isClosed_axisOver
    NiemytzkiOver.isDiscrete_axisOver)

/-- TBE-OP-3688: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a normal
first-countable `T₁` space with a closed discrete set of size `ℵ₁` that cannot be separated. -/
theorem not_op3688 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ Opit1SetTheoretic.WatsonDiamondAllStationaryNormalFcAlephOneCwh := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  exact not_separated_axisOver hA (hP (NiemytzkiOver A) (NiemytzkiOver.normalSpace hQ)
    inferInstance inferInstance _ NiemytzkiOver.isClosed_axisOver
    NiemytzkiOver.isDiscrete_axisOver (by rw [NiemytzkiOver.mk_axisOver, hA]))

/-- TBE-OP-3689: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a countably
paracompact first-countable Hausdorff space with a closed discrete set of size `ℵ₁` that cannot be
separated. -/
theorem not_op3689 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ Opit1SetTheoretic.WatsonDiamondStarCountablyParacompactFcAlephOneCwh := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  exact not_separated_axisOver hA (hP (NiemytzkiOver A) inferInstance inferInstance
    (NiemytzkiOver.countablyParacompactSpace hQ) _ NiemytzkiOver.isClosed_axisOver
    NiemytzkiOver.isDiscrete_axisOver (by rw [NiemytzkiOver.mk_axisOver, hA]))

/-- TBE-OP-4256: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a countably
paracompact first-countable Hausdorff space whose extent exceeds its cellularity. -/
theorem not_op4256 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ Opit1SetTheoretic.WatsonInjectiveContinuumCountablyParacompactFcExtentLeCellularity := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  have hle := hP (NiemytzkiOver A) inferInstance inferInstance
    (NiemytzkiOver.countablyParacompactSpace hQ)
  have hc : topCellularity (NiemytzkiOver A) ≤ Cardinal.aleph0 :=
    TbeOp1917.topCellularity_le_aleph0 _
  have he : Cardinal.aleph 1 ≤ topExtent (NiemytzkiOver A) := by
    refine le_csSup ⟨#(NiemytzkiOver A), ?_⟩ ⟨_, NiemytzkiOver.isClosed_axisOver,
      NiemytzkiOver.isDiscrete_axisOver, by rw [NiemytzkiOver.mk_axisOver, hA]⟩
    rintro κ ⟨D, -, -, rfl⟩
    exact Cardinal.mk_set_le D
  have := (le_max_right _ _ |>.trans' he).trans (hle.trans (max_le le_rfl hc))
  exact absurd this (not_le.2 Cardinal.aleph0_lt_aleph_one)

end TopologyByExample.OpenProblems.Solutions.NiemytzkiQSet

end
end _Consolidated_015

-- Source: TbeOp1151/Character.lean
section _Consolidated_016

/-!
# A character detecting the identity map of the quaternionic sphere

Modulo null-homotopic maps, pointwise multiplication is commutative. Indeed each map can
be replaced in its homotopy class by one trivial on a prescribed hemisphere, so two maps
have representatives with disjoint nonidentity sets. The identity map has nontrivial
class. A character of the quotient detects it, and local constancy of the quotient map
gives continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1151

open Set TbeOp0464
open scoped Quaternion Topology

private abbrev Maps := C(ThreeSphere, ThreeSphere)

/-! ### Compressing a hemisphere to one point -/

private def northVec (x : ThreeSphere) : ℍ :=
  1 + max 0 (-2 * x.val.re) • x.val

private theorem northVec_ne (x : ThreeSphere) {r : ℝ} (hr : 0 ≤ r) :
    northVec x ≠ r • (-x.val) := by
  intro he
  let a := max 0 (-2 * x.val.re)
  have ha : 0 ≤ a := le_max_left _ _
  have h₁ : (1 : ℍ) = (r + a) • (-x.val) := by
    rw [add_smul, smul_neg a, ← sub_eq_add_neg]
    exact eq_sub_of_add_eq he
  have h₂ := congrArg norm h₁
  rw [norm_one, norm_smul, norm_neg, norm_eq_of_mem_sphere, mul_one,
    Real.norm_of_nonneg (add_nonneg hr ha)] at h₂
  rw [← h₂, one_smul] at h₁
  have hx : x.val = -1 := by rw [h₁, neg_neg]
  simp [a, hx] at h₂
  linarith

private theorem northVec_ne_zero (x : ThreeSphere) : northVec x ≠ 0 := by
  simpa using northVec_ne x (le_refl (0 : ℝ))

private def north : Maps where
  toFun x := ⟨NormedSpace.normalize (northVec x), mem_sphere_zero_iff_norm.mpr
    (NormedSpace.norm_normalize (northVec_ne_zero x))⟩
  continuous_toFun := by
    have h : Continuous northVec := by
      have hx : Continuous (fun x : ThreeSphere ↦ x.val) := continuous_subtypeVal
      exact continuous_const.add
        ((continuous_const.max
          (continuous_const.mul (Quaternion.continuous_re.comp hx))).smul hx)
    exact ((h.norm.inv₀ fun x ↦ norm_ne_zero_iff.mpr (northVec_ne_zero x)).smul h).subtype_mk _

private def south : Maps := ⟨fun x ↦ -north (-x), (north.continuous.comp continuous_neg).neg⟩

private theorem north_eq (x : ThreeSphere) (hx : 0 ≤ x.val.re) : north x = 1 := by
  apply Subtype.ext
  change NormedSpace.normalize (northVec x) = 1
  rw [northVec, max_eq_left (by linarith : -2 * x.val.re ≤ 0), zero_smul, add_zero]
  exact NormedSpace.normalize_eq_self_of_norm_eq_one norm_one

private theorem south_eq (x : ThreeSphere) (hx : x.val.re ≤ 0) : south x = -1 := by
  change -north (-x) = -1
  exact congrArg Neg.neg (north_eq _ (by simpa))

private theorem north_ne (x : ThreeSphere) : north x ≠ -x := by
  intro h
  apply northVec_ne x (norm_nonneg (northVec x))
  have hn : NormedSpace.normalize (northVec x) = -x.val := congrArg Subtype.val h
  simpa only [hn] using (NormedSpace.norm_smul_normalize (northVec x)).symm

private theorem north_homotopic : north.Homotopic (ContinuousMap.id ThreeSphere) :=
  homotopic_of_ne_neg _ _ north_ne

private theorem south_homotopic : south.Homotopic (ContinuousMap.id ThreeSphere) := by
  apply homotopic_of_ne_neg
  intro x h
  exact north_ne (-x) (by rw [neg_neg]; exact neg_inj.mp h)

/-! ### The quotient by null-homotopic maps -/

private instance nullNormal : nullGroup.Normal where
  conj_mem := by
    rintro f ⟨H⟩ g
    exact ⟨{
      toFun := fun z ↦ g z.2 * H z * (g z.2)⁻¹
      continuous_toFun := by fun_prop
      map_zero_left := by simp
      map_one_left := by simp
    }⟩

private abbrev Q := Maps ⧸ nullGroup

private def project : Maps →* Q := QuotientGroup.mk' nullGroup

private theorem project_eq {f g : Maps} (h : f.Homotopic g) : project f = project g := by
  obtain ⟨H⟩ := h.symm
  apply QuotientGroup.eq.mpr
  exact ⟨{
    toFun := fun z ↦ (f z.2)⁻¹ * H z
    continuous_toFun := by fun_prop
    map_zero_left := by simp
    map_one_left := by simp
  }⟩

private theorem project_const (a : ThreeSphere) : project (ContinuousMap.const _ a) = 1 := by
  have := CWManifolds.threeSphere_pathConnectedSpace
  apply QuotientGroup.eq_one_iff _ |>.mpr
  exact ContinuousMap.homotopic_const_iff.mpr (PathConnectedSpace.joined a 1)

private def based (f u : Maps) (a : ThreeSphere) : Maps :=
  f.comp u * (ContinuousMap.const _ (f a))⁻¹

private theorem project_based (f u : Maps) (a : ThreeSphere)
    (hu : u.Homotopic (ContinuousMap.id ThreeSphere)) : project (based f u a) = project f := by
  rw [based, map_mul, map_inv, project_const, inv_one, mul_one]
  exact project_eq ((ContinuousMap.Homotopic.refl f).comp hu)

private theorem project_comm (f g : Maps) : project f * project g = project g * project f := by
  have hc : based f north 1 * based g south (-1) = based g south (-1) * based f north 1 := by
    ext x : 1
    rcases le_total 0 x.val.re with h | h
    · simp [based, north_eq x h]
    · simp [based, south_eq x h]
  rw [← project_based f north 1 north_homotopic, ← project_based g south (-1) south_homotopic,
    ← map_mul, hc, map_mul]

private instance quotientComm : CommGroup Q where
  mul_comm a b := by
    obtain ⟨f, rfl⟩ := QuotientGroup.mk'_surjective nullGroup a
    obtain ⟨g, rfl⟩ := QuotientGroup.mk'_surjective nullGroup b
    exact project_comm f g

private theorem project_locallyConstant : IsLocallyConstant project := by
  rw [IsLocallyConstant.iff_eventually_eq]
  intro f
  have h : ∀ᶠ g : Maps in 𝓝 f, ∀ x ∈ (univ : Set ThreeSphere), g x ≠ -(f x) := by
    apply isCompact_univ.eventually_forall_of_forall_eventually
    intro x _
    have ho : IsOpen {z : Maps × ThreeSphere | z.1 z.2 ≠ -(f z.2)} :=
      isOpen_ne_fun continuous_eval (f.continuous.comp continuous_snd).neg
    exact ho.mem_nhds (fun he ↦ id_notMem_antipodeLocus ⟨f x, he⟩)
  filter_upwards [h] with g hg
  exact project_eq (homotopic_of_ne_neg g f fun x ↦ hg x (mem_univ _))

private theorem project_id_ne : project (ContinuousMap.id ThreeSphere) ≠ 1 := by
  intro h
  have h₀ : (ContinuousMap.id ThreeSphere).Homotopic 1 := (QuotientGroup.eq_one_iff _).mp h
  exact CWManifolds.threeSphere_not_contractible
    ((contractible_iff_id_nullhomotopic _).mpr ⟨1, h₀⟩)

/-- A continuous homomorphism to a compact Hausdorff abelian group kills all the
null-homotopic maps and detects the identity map of the sphere. We take the circle as
the target, using the separating characters from the solution to TBE-OP-1944. -/
theorem exists_character :
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K) (f : C(ThreeSphere, ThreeSphere) →* K),
      IsTopologicalGroup K ∧ T2Space K ∧ CompactSpace K ∧ Continuous f ∧
        (∀ g : G, f g.toMap = 1) ∧ f (ContinuousMap.id ThreeSphere) ≠ 1 := by
  let a := Additive.ofMul (project (ContinuousMap.id ThreeSphere))
  have ha : a ≠ 0 := project_id_ne
  let c : Additive Q →+ AddCircle (1 : ℚ) := TbeOp1944.separatingCharacter a
  let ψ : Q →* Multiplicative (AddCircle (1 : ℝ)) :=
    AddMonoidHom.toMultiplicativeRight (TbeOp1944.ratCircleToRealCircle.comp c)
  refine ⟨Multiplicative (AddCircle (1 : ℝ)), inferInstance, inferInstance, ψ.comp project,
    inferInstance, inferInstance, inferInstance, (project_locallyConstant.comp ψ).continuous,
    ?_, ?_⟩
  · intro g
    have hg : project g.toMap = 1 := (QuotientGroup.eq_one_iff _).mpr g.null
    rw [MonoidHom.comp_apply, hg, map_one]
  · change TbeOp1944.ratCircleToRealCircle (c a) ≠ 0
    rw [Ne, map_eq_zero_iff _ TbeOp1944.ratCircleToRealCircle_injective]
    exact TbeOp1944.separatingCharacter_apply_self ha

end TopologyByExample.OpenProblems.Solutions.TbeOp1151

end
end _Consolidated_016

-- Source: PolTypical.lean
section _Consolidated_017

/-!
# Typical interval functions on the domain of a light map

For a light map of compact Hausdorff spaces, a comeagre set of continuous functions
to the interval take each fiber to a zero-dimensional set. Finite images on each fiber
are sufficient for density. A compact subset of the real line has dimension zero if
it contains no nondegenerate closed interval.

This proves TBE-OP-2091, the category version of Pol's question, without a dimension
hypothesis on the target.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PolTypical

private theorem dim_zero_of_no_interval {K : Set unitInterval} (hc : IsCompact K)
    (h : ∀ a b : ℝ, a < b → ¬ Icc a b ⊆ Subtype.val '' K) :
    SmallInductiveDimLe 0 K := by
  have ht : IsTotallyDisconnected (Subtype.val '' K : Set ℝ) := by
    intro S hS hpre x hx y hy
    have hord := isPreconnected_iff_ordConnected.mp hpre
    rcases lt_trichotomy x y with hlt | heq | hgt
    · exact (h x y hlt ((hord.out hx hy).trans hS)).elim
    · exact heq
    · exact (h y x hgt ((hord.out hy hx).trans hS)).elim
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have : TotallyDisconnectedSpace K :=
    totallyDisconnectedSpace_subtype_iff.mpr (IsEmbedding.subtypeVal.isTotallyDisconnected ht)
  intro x U hU hx
  obtain ⟨V, hV, hxV, hVU⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hx hU
  change IsClopen V at hV
  exact ⟨V, hV.isOpen, hxV, hVU, hV.frontier_eq⟩

/-- For light maps between compact Hausdorff spaces, a comeagre set of functions
send all fibers to zero-dimensional sets. -/
theorem comeager_zero_dim {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y] {f : X → Y} (hf : IsLightMap f) :
    IsMeagre ({u : C(X, unitInterval) |
      ∀ y : Y, SmallInductiveDimLe 0 (u '' (f ⁻¹' {y}))}ᶜ) := by
  have hd (y : Y) : CoveringDimLe 0 ↥(f ⁻¹' {y}) := by
    have : CompactSpace ↥(f ⁻¹' {y}) :=
      isCompact_iff_compactSpace.mp (isClosed_singleton.preimage hf.1).isCompact
    have := hf.2 y
    exact TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
      PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero
  apply (PolResidual.comeager_no_interval hf.1 (PolLight.dense_interval hf.1 hd)).mono
  apply compl_subset_compl.mpr
  intro u hu y
  refine dim_zero_of_no_interval ((isClosed_singleton.preimage hf.1).isCompact.image
    u.continuous) ?_
  rw [image_image]
  exact hu y

/-- TBE-OP-2091 is the compact metrizable case. -/
theorem proved : RecentProgress2.PolTorunczykLightMapTypicalRealFunctionZeroDimFiberImages := by
  intro X Y _ _ f _ _ _ _ hf
  exact comeager_zero_dim hf

end TopologyByExample.OpenProblems.Solutions.PolTypical

end
end _Consolidated_017

-- Source: TbeOp2408.lean
section _Consolidated_018

/-!
# TBE-OP-2408: Polish `G`-completions need not preserve dimension

Megrelishvili asked (Open Problems in Topology II, Chapter 43, Question 2.10, Problem 995)
whether every second-countable `G`-Tychonoff space of covering dimension at most `n`, for a
Polish group `G`, embeds densely and equivariantly in a Polish `G`-space of covering dimension at
most `n`. J. van Mill, *On the `G`-compactifications of the rational numbers*, Monatsh. Math.
157 (2009) 257–266, answered this negatively: for a homogeneous metrizable compactum `X` such that
`X` minus any point is countable dense homogeneous, and a countable dense `D ⊆ X`, there is a
Polish group acting on `D` for which `X` is the only Čech-complete equivariant extension of `D`
in which `D` is dense; he takes `X` to be the Hilbert cube.

We formalize the case `n = 0` in an interval variant of van Mill's argument. The space is the
set `D` of rational points of `(0, 1)`, of covering dimension `0`; the group `Aut` is the group of
order automorphisms of `D` with the topology of pointwise convergence (a Polish group), acting
on `D` and, by increasing homeomorphisms, on the unit interval. We prove that every Polish space
`Y` containing `D` densely and equivariantly is connected (`connectedSpace_of_extension`), so
`Y` does not have covering dimension `0`. Van Mill proves more, that such a `Y` is equivalent
to `X`; the connectedness argument here, which uses the Baire category theorem on the set of
points where the embedding has a limit, and the use of the interval and of the order
automorphism group in place of van Mill's homeomorphism group with its Polish refinement, are
departures made for this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Filter Topology Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2408

open Opit2Ch38To55

/-- The action of `Aut` on `D` is a continuous action. -/
theorem isGAction_actD : IsGAction actD :=
  ⟨continuous_actD₂, fun _ ↦ rfl, fun _ _ _ ↦ rfl⟩

/-- The action of `Aut` on the unit interval is a continuous action. -/
theorem isGAction_act : IsGAction act :=
  ⟨continuous_act₂, fun x ↦ by rw [act_one, id], fun g h x ↦ by rw [act_mul, comp_apply]⟩

/-- `D` is `Aut`-Tychonoff: it embeds equivariantly in the unit interval. -/
theorem isGTychonoff_actD : IsGTychonoff actD :=
  ⟨isGAction_actD, I, inferInstance, act, Subtype.val, inferInstance, inferInstance,
    isGAction_act, IsEmbedding.subtypeVal, fun g d ↦ (act_apply g d).symm⟩

/-- Every Polish space containing `D` densely and equivariantly is connected. -/
theorem connectedSpace_of_extension {Y : Type} [TopologicalSpace Y] [PolishSpace Y]
    {actY : Aut → Y → Y} (hact : IsGAction actY) {e : D → Y} (he : Continuous e)
    (hd : DenseRange e) (heq : ∀ g d, e (actD g d) = actY g (e d)) : ConnectedSpace Y := by
  have hcont : ∀ g, Continuous (actY g) := fun g ↦
    hact.1.comp (continuous_const.prodMk continuous_id)
  obtain ⟨S, hS, hDS, hSlim⟩ := exists_isGδ_tendsto he
  -- A point of `S` in `(0, 1)` outside `D`, by the Baire category theorem.
  set C : Set I := D ∪ {0, 1}
  have hC : C.Countable := countable_D.union (toFinite _).countable
  have hCd : Dense Cᶜ := by
    have := dense_biInter_of_isOpen (f := fun c : I ↦ ({c}ᶜ : Set I))
      (fun c _ ↦ isOpen_compl_singleton) hC fun c _ ↦ dense_compl_singleton c
    convert this using 1
    ext x
    simp only [mem_compl_iff, mem_iInter₂]
    exact ⟨fun hx c hc h ↦ hx (h ▸ hc), fun h hx ↦ h x hx rfl⟩
  obtain ⟨a, haS, haC⟩ := (Dense.inter_of_Gδ hS hC.isGδ_compl (dense_D.mono hDS) hCd).nonempty
  simp only [C, mem_compl_iff, mem_union, mem_insert_iff, mem_singleton_iff, not_or] at haC
  obtain ⟨haD, ha0, ha1⟩ := haC
  have ha0' : 0 < a := lt_of_le_of_ne nonneg' (Ne.symm ha0)
  have ha1' : a < 1 := lt_of_le_of_ne le_one' ha1
  obtain ⟨y, hy⟩ := hSlim a haS
  refine connectedSpace_of_tendsto he hd fun x hx0 hx1 ↦ ?_
  by_cases hx : x ∈ D
  · refine ⟨e ⟨x, hx⟩, ?_⟩
    have := he.continuousAt (x := ⟨x, hx⟩)
    rwa [ContinuousAt, nhds_subtype] at this
  · obtain ⟨g, rfl⟩ := exists_act_eq haD hx ha0' ha1' hx0 hx1
    exact ⟨actY g y, tendsto_act hcont heq hy g⟩

/-- **Megrelishvili's Problem 995 has a negative answer** (van Mill, 2009): the Polish group
`Aut` acts on the zero-dimensional second-countable `Aut`-Tychonoff space `D`, and every Polish
dense equivariant extension of `D` is connected, hence not of covering dimension `0`. -/
theorem disproved : ¬ Opit2Ch38To55.MegrelishviliPolishGroupMetricGCompletionSameDim := by
  intro hP
  obtain ⟨Y, _, actY, e, hY, hact, hemb, hd, heq, hdim⟩ :=
    hP Aut D actD 0 inferInstance inferInstance inferInstance inferInstance isGTychonoff_actD
      coveringDimLe_zero_D
  have := connectedSpace_of_extension hact hemb.continuous hd heq
  obtain ⟨d, hd⟩ := dense_D.nonempty
  obtain ⟨d', hd', -, hd'd⟩ := dense_D.exists_between (mem_D_pos hd)
  have hne : e ⟨d', hd'⟩ ≠ e ⟨d, hd⟩ := fun h ↦
    hd'd.ne (congr_arg Subtype.val (hemb.injective h))
  exact not_coveringDimLe_zero hne hdim

end TopologyByExample.OpenProblems.Solutions.TbeOp2408

end
end
end _Consolidated_018

-- Source: TbeOp4560.lean
section _Consolidated_019

/-!
# TBE-OP-4560: The `Z`-Isbell topology `t_1^Z` on `C(Y, Z)` need not be completely regular

We disprove `QagtPartQ2.GeorgiouZIsbellTopologyCompletelyRegular`
(Georgiou, QAGT 32(1), Question 2, p. 31).

Immediate corollary of `TbeOp4561`: `Bool` is discrete (hence completely regular), while
`(C(ArensFort, Bool), zIsbellTopology ArensFort Bool)` is not regular and hence not completely
regular.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4560

open TopologyByExample.OpenProblems.QagtPartQ2
open TopologyByExample.OpenProblems.Solutions.TbeOp3110
open TopologyByExample.OpenProblems.Solutions.TbeOp4561

/-- Disproof of `QagtPartQ2.GeorgiouZIsbellTopologyCompletelyRegular` (TBE-OP-4560). -/
theorem disproved : ¬ GeorgiouZIsbellTopologyCompletelyRegular := by
  intro h
  have hCR : @CompletelyRegularSpace C(TbeOp3110.ArensFort, Bool)
      (zIsbellTopology TbeOp3110.ArensFort Bool) :=
    h TbeOp3110.ArensFort Bool inferInstance
  let _ : TopologicalSpace C(TbeOp3110.ArensFort, Bool) :=
    zIsbellTopology TbeOp3110.ArensFort Bool
  exact not_regular_of_isSplitting_of_isOpen_openGH
    (zIsbellTopology TbeOp3110.ArensFort Bool)
    isSplitting_zIsbell isOpen_openGH_zIsbell inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp4560

end
end _Consolidated_019

-- Source: TbeOp0646.lean
section _Consolidated_020

/-!
# A compact metrizable space failing both linear stability and S-stability

For TBE-OP-0646, TBE-OP-0448, TBE-OP-1482 and TBE-OP-1417 we use a compact
metric space in which every nonempty open set contains a whole graph that cannot
be embedded into its complement. These graphs are chains of parallel arcs of
different lengths.

Both stability conditions would give two independent output readings over each
point. Finite coordinate controls force a match away from that point. A Baire
argument on countably many closed matchings then gives a continuous injection
of an open set off itself.

The negative answers also follow from Krupski and Marciszewski (arXiv:1503.04229,
Proposition 5.5). For a Cook continuum they exclude even a continuous linear
surjection onto the square, strengthening the obstruction attributed there to R. Pol.
For linear stability take the whole space as the embedded subspace. For S-stability
restrict functions on the product to two isolated slices of the convergent sequence.
The graph construction here uses the linear homeomorphism in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open TopologicalSpace TopologyByExample.OpenProblems.TkachukCpVol4

namespace TopologyByExample.OpenProblems.Op0646

/-- One compact metric space built from planar graphs violates both stability conditions. -/
theorem exists_not_stable :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ CompactSpace X ∧ MetrizableSpace X ∧
      ¬ IsLStable X ∧ ¬ IsSStable X := by
  obtain ⟨X, t, hinf, hcomp, hmet, hr⟩ :=
    exists_compact_no_disjoint_injection (fun n ↦ ↥(Chain.graph n)) Chain.antichain
  refine ⟨X, t, hinf, hcomp, hmet, ?_, ?_⟩
  · intro h
    obtain ⟨V, ho, hv, g, hc, hi, hm⟩ := injection_of_lStable h
    obtain ⟨x, hx⟩ := hr V ho hv g hc hi
    exact hm x hx
  · intro h
    obtain ⟨V, ho, hv, g, hc, hi, hm⟩ := injection_of_sStable h
    obtain ⟨x, hx⟩ := hr V ho hv g hc hi
    exact hm x hx

/-- Negative answer to the linear stability part of Tkachuk's Problem 4.4.7. -/
theorem disproved : ¬ InfiniteCompactMetrizableIsLStable := by
  obtain ⟨X, _, hinf, hcomp, hmet, h, _⟩ := exists_not_stable
  exact fun hs ↦ h (hs X inferInstance hinf hcomp hmet)

/-- Negative answer to the S-stability part of Tkachuk's Problem 4.4.7. -/
theorem disproved_sStable : ¬ InfiniteCompactMetrizableIsSStable := by
  obtain ⟨X, _, hinf, hcomp, hmet, _, h⟩ := exists_not_stable
  exact fun hs ↦ h (hs X inferInstance hinf hcomp hmet)

/-- Negative answer to the linear stability part of Tkachuk's Problem 4.4.8. -/
theorem disproved_metrizable : ¬ InfiniteMetrizableIsLStable :=
  fun h ↦ disproved fun X _ hX hinf _ hmet ↦ h X hX hinf hmet

/-- Negative answer to the compact metrizable linear square problem. -/
theorem disproved_square : ¬ CpTheoryAndFunctionSpaces.CpSquareLinearHomeoCompactMetrizable := by
  obtain ⟨X, _, hinf, hcomp, hmet, hr⟩ :=
    exists_compact_no_disjoint_injection (fun n ↦ ↥(Chain.graph n)) Chain.antichain
  intro h
  let s : Bool → X → X ⊕ X
    | false => Sum.inl
    | true => Sum.inr
  have hc : ∀ i, Continuous (s i) := by
    rintro (_ | _)
    · exact continuous_inl
    · exact continuous_inr
  have hi : ∀ i, Function.Injective (s i) := by
    rintro (_ | _)
    · exact Sum.inl_injective
    · exact Sum.inr_injective
  obtain ⟨V, ho, hv, g, hcg, hig, hm⟩ :=
    injection_of_equiv s hc hi (by intro x; simp [s]) (h X inferInstance hinf hcomp hmet)
  obtain ⟨x, hx⟩ := hr V ho hv g hcg hig
  exact hm x hx

end TopologyByExample.OpenProblems.Op0646

end
end _Consolidated_020

-- Source: TbeOp3468.lean
section _Consolidated_021

/-!
# TBE-OP-3468: the square of a compactified `Ψ`-space of size `ℵ₁`

We prove `proved : OkunevOnePointCompactificationPsiSquareDegreeThree`, and the stronger
`psi_square_degree_three`: for every family `A ⊆ 𝒫(ℕ)` of size `ℵ₁`, the square of the
one-point compactification of `Ψ(A)` is `LΣ(≤ 3)` and not `LΣ(≤ 2)`.

The family points form a closed discrete subspace before compactification, so that
their cofinite filter tends to the new point. The remaining points are countable.
The graph cover and the two-point obstruction therefore both apply.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal
open TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3468

private def patch {A : Set (Set ℕ)} : (ℕ ⊕ A) → Set (ℕ ⊕ A)
  | .inl n => {Sum.inl n}
  | .inr a => {Sum.inr a} ∪ {p | ∃ n ∈ a.val, n ∉ (∅ : Finset ℕ) ∧ p = Sum.inl n}

private theorem patch_open {A : Set (Set ℕ)} (q : ℕ ⊕ A) :
    @IsOpen _ (psiTopology A) (patch q) := by
  apply isOpen_generateFrom_of_mem
  cases q with
  | inl n => exact Or.inl ⟨n, rfl⟩
  | inr a => exact Or.inr ⟨a, ∅, rfl⟩

private theorem mem_patch {A : Set (Set ℕ)} (q : ℕ ⊕ A) : q ∈ patch q := by
  cases q <;> simp [patch]

private theorem inr_patch {A : Set (Set ℕ)} {a : A} {q : ℕ ⊕ A} :
    Sum.inr a ∈ patch q ↔ q = Sum.inr a := by
  cases q <;> simp [patch, eq_comm]

private theorem compact_trace {A : Set (Set ℕ)} {C : Set (ℕ ⊕ A)}
    (hc : @IsCompact _ (psiTopology A) C) : (Sum.inr ⁻¹' C : Set A).Finite := by
  let _ := psiTopology A
  obtain ⟨F, hF⟩ := hc.elim_finite_subcover patch patch_open
    (fun x _ => mem_iUnion.2 ⟨x, mem_patch x⟩)
  apply (F.finite_toSet.preimage (f := Sum.inr) Sum.inr_injective.injOn).subset
  intro a ha
  obtain ⟨q, hq, he⟩ := mem_iUnion₂.1 (hF ha)
  change Sum.inr a ∈ F
  exact inr_patch.1 he ▸ hq

private theorem inr_closed {A : Set (Set ℕ)} (a : A) :
    @IsClosed _ (psiTopology A) ({Sum.inr a} : Set (ℕ ⊕ A)) := by
  let _ := psiTopology A
  apply isOpen_compl_iff.1
  apply isOpen_iff_forall_mem_open.2
  intro q hq
  refine ⟨patch q, ?_, patch_open q, mem_patch q⟩
  rintro p hp rfl
  exact hq (inr_patch.1 hp)

/-- For every family of size ℵ₁, the square of its compactified Psi topology has
Lindelöf Σ degree exactly three. In particular this holds for every almost disjoint family. -/
theorem psi_square_degree_three (A : Set (Set ℕ)) (hA : #A = ℵ₁) :
    let t := onePointCompactificationTopology (psiTopology A)
    @IsLSigmaLeFin (Option (ℕ ⊕ A) × Option (ℕ ⊕ A)) (@instTopologicalSpaceProd _ _ t t) 3 ∧
    ¬ @IsLSigmaLeFin (Option (ℕ ⊕ A) × Option (ℕ ⊕ A)) (@instTopologicalSpaceProd _ _ t t) 2 := by
  classical
  let _ := psiTopology A
  let _ := onePointCompactificationTopology (psiTopology A)
  let b (a : A) := some (Sum.inr a : ℕ ⊕ A)
  let d (n : ℕ) := some (Sum.inl n : ℕ ⊕ A)
  have ht : Tendsto b cofinite (𝓝 none) := by
    apply tendsto_nhds_generateFrom_iff.2
    rintro U (⟨V, _, rfl⟩ | ⟨K, hc, _, rfl⟩) hx
    · simp at hx
    · apply mem_cofinite.2
      apply (compact_trace hc).subset
      intro a ha
      by_contra hn
      exact ha (Or.inr ⟨_, hn, rfl⟩)
  have : Uncountable A := aleph0_lt_mk_iff.1 (hA ▸ aleph0_lt_aleph_one)
  refine ⟨square_cover_of_cofinite hA b none ht d ?_, not_square_degree_two b none (by simp [b])
    ?_ ?_⟩
  · rintro (_ | (n | a))
    · exact Or.inl rfl
    · exact Or.inr (Or.inr ⟨n, rfl⟩)
    · exact Or.inr (Or.inl ⟨a, rfl⟩)
  · rintro (_ | q) hq
    · exact (hq rfl).elim
    refine ⟨some '' patch q, isOpen_generateFrom_of_mem (Or.inl ⟨_, patch_open q, rfl⟩),
      ⟨q, mem_patch q, rfl⟩, ?_⟩
    have htq : b ⁻¹' (some '' patch q) ⊆ Sum.inr ⁻¹' ({q} : Set (ℕ ⊕ A)) := by
      rintro a ⟨v, hv, he⟩
      have : v = Sum.inr a := Option.some.inj he
      exact (inr_patch.1 (this ▸ hv)).symm
    exact ((finite_singleton q).preimage Sum.inr_injective.injOn).subset htq
  · intro a
    let U : Set (Option (ℕ ⊕ A)) := {none} ∪ some '' ({Sum.inr a} : Set (ℕ ⊕ A))ᶜ
    exact ⟨U, isOpen_generateFrom_of_mem (Or.inr ⟨_, isCompact_singleton, inr_closed a, rfl⟩),
      Or.inl rfl, by simp [U, b]⟩

/-- An almost disjoint family of size ℵ₁ witnesses the degree-three assertion. -/
theorem proved : OkunevOnePointCompactificationPsiSquareDegreeThree := by
  obtain ⟨A, hA, hc⟩ := TbeOp4756.exists_almostDisjointFamily_mk_eq_aleph_one
  exact ⟨A, ⟨hA.infinite_members, fun _ hx _ hy h => hA.finite_inter hx hy h⟩, hc,
    (psi_square_degree_three A hc).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3468

end
end _Consolidated_021

-- Source: TbeOp3286.lean
section _Consolidated_022

/-!
# TBE-OP-3286: a non-discrete minimal Hausdorff P-group

Arhangel'skii (*Recent Progress in General Topology II*, p. 46, as indexed in the catalogue) asks
whether there is a non-discrete minimal Hausdorff topological group in which every `G_δ` set is open
(catalogue statement `ArhangelskiiMinimalPGroupExists`). There is: the affine group `K ⋊ K*` over
the hyperreals `K = ℝ^ℕ / 𝒰` with the order topology.

Every sequence of positive hyperreals has a positive lower bound, so the order topology on `K` is a
non-discrete P-space topology, and so is the product `K × K*`
(`TopologyByExample.OpenProblems.Solutions.TbeOp3286.Pspace`). An ordered field is strictly minimal
(`TopologyByExample.OpenProblems.Solutions.TbeOp3286.Strict`), so the affine group is minimal by
`TopologyByExample.OpenProblems.Solutions.TbeOp4194.proved`. The witness is non-abelian; the
catalogue statement does not ask for an abelian group, and the abelian case is not addressed.

The construction and proof were found and formalized by an AI model (OpenAI's Codex, GPT-6.2 Astra)
and checked by Claude agents and by Lean. The printed source was not read. No published source
recording this answer was found; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3286

private abbrev K := Hyperreal
private abbrev NZ := {x : K // x ≠ 0}
private def Aff := K × NZ

private def product (x y : Aff) : Aff :=
  (x.1 + x.2.val * y.1, ⟨x.2.val * y.2.val, mul_ne_zero x.2.property y.2.property⟩)

private def inverse (x : Aff) : Aff :=
  (-(x.2.val⁻¹ * x.1), ⟨x.2.val⁻¹, inv_ne_zero x.2.property⟩)

private instance : Group Aff where
  one := (0, ⟨1, one_ne_zero⟩)
  mul := product
  inv := inverse
  mul_assoc x y z := by
    apply Prod.ext
    · change (x.1 + x.2.val * y.1) + (x.2.val * y.2.val) * z.1 =
        x.1 + x.2.val * (y.1 + y.2.val * z.1)
      ring
    · exact Subtype.ext (mul_assoc ..)
  one_mul x := by
    apply Prod.ext
    · change 0 + 1 * x.1 = x.1
      simp
    · exact Subtype.ext (one_mul _)
  mul_one x := by
    apply Prod.ext
    · change x.1 + x.2.val * 0 = x.1
      simp
    · exact Subtype.ext (mul_one _)
  inv_mul_cancel x := by
    apply Prod.ext
    · exact neg_add_cancel _
    · exact Subtype.ext (inv_mul_cancel₀ x.2.property)

private instance : TopologicalSpace Aff := inferInstanceAs (TopologicalSpace (K × NZ))

private def coords : Aff ≃ₜ K × NZ := Homeomorph.refl _

private instance : IsTopologicalGroup Aff where
  continuous_mul := by
    have b : Continuous (fun x : Aff ↦ x.1) := continuous_fst (X := K) (Y := NZ)
    have a : Continuous (fun x : Aff ↦ x.2.val) :=
      continuous_subtypeVal.comp (continuous_snd (X := K) (Y := NZ))
    exact ((b.comp continuous_fst).add
      ((a.comp continuous_fst).mul (b.comp continuous_snd))).prodMk
        (((a.comp continuous_fst).mul (a.comp continuous_snd)).subtype_mk _)
  continuous_inv := by
    have b : Continuous (fun x : Aff ↦ x.1) := continuous_fst (X := K) (Y := NZ)
    have a : Continuous (fun x : Aff ↦ x.2.val) :=
      continuous_subtypeVal.comp (continuous_snd (X := K) (Y := NZ))
    have ai := a.inv₀ (fun x ↦ x.2.property)
    exact (ai.mul b).neg.prodMk (ai.subtype_mk _)

private theorem nondiscrete : ¬ DiscreteTopology K := by
  intro hd
  have h := (isOpen_discrete ({0} : Set K)).mem_nhds (mem_singleton (0 : K))
  obtain ⟨r, hr, hs⟩ := (nhds_basis_abs_sub_lt (0 : K)).mem_iff.mp h
  have hp : 0 < r / 2 := by positivity
  have bad := hs (a := r / 2) (by
    change |r / 2 - 0| < r
    rw [sub_zero, abs_of_pos hp]
    linarith)
  exact hp.ne' bad

/-- The affine group over the ordered hyperreals is a nondiscrete minimal Hausdorff P-group. -/
theorem proved : RecentProgress2.ArhangelskiiMinimalPGroupExists := by
  have hm : IsMinimalGroup Aff := TbeOp4194.proved K inferInstance nondiscrete
    continuous_add continuous_neg continuous_mul
    (fun _ hx ↦ (continuousAt_inv₀ hx).continuousWithinAt)
    (ordered_strict K) Aff coords inferInstance (fun _ _ ↦ ⟨rfl, rfl⟩)
  refine ⟨Aff, inferInstance, inferInstance, hm.1, hm.2.1, hm, ?_, ?_⟩
  · exact induced_p coords.isInducing
      (prod_p hyperreal_p (induced_p (f := (Subtype.val : NZ → K))
        ⟨rfl⟩ hyperreal_p))
  · intro hd
    let f (x : K) : Aff := (x, ⟨1, one_ne_zero⟩)
    have hf : Continuous f := continuous_id.prodMk continuous_const
    have hopen := (isOpen_discrete ({f 0} : Set Aff)).preimage hf
    have eqn : f ⁻¹' {f 0} = {0} := by
      ext x
      exact ⟨fun h ↦ congrArg (fun a : Aff ↦ a.1) h, fun h ↦ congrArg f h⟩
    rw [eqn] at hopen
    exact nondiscrete (discreteTopology_of_isOpen_singleton_zero hopen)

end TopologyByExample.OpenProblems.Solutions.TbeOp3286

end
end _Consolidated_022

-- Source: TbeOp5523.lean
section _Consolidated_023

/-!
# TBE-OP-5523: the iterated sine continuum admits no compatible group structure

Translations make a topological group homogeneous, whereas the sine continuum has both
cut points and non-cut points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5523

open PolishSpaces SineInsertionConstruction FrontierMined

/-- No topological group has the iterated sine continuum as its underlying space. -/
theorem disproved :
    ¬PartialMatchArclessHereditarilyDecomposableContinuumHasAdmitsTopologicalGH5A1093 :=
  fun h ↦ by
    have : AdmitsTopologicalGroupStructure Space := h
    have : BihomogeneousSpace Space := admitsTopologicalGroupStructure_bihomogeneous
    exact TbeOp5525.disproved (bihomogeneous_homogeneous (X := Space))

end TopologyByExample.OpenProblems.Solutions.TbeOp5523

end
end _Consolidated_023

-- Source: TbeOp5037.lean
section _Consolidated_024

/-!
# TBE-OP-5037: a uniquely homogeneous space with uncountable, non-torsion homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x024NotCountableHomeomorphismGroupAndNotTorsionHDF11B9`.
The witness is the library's real layered space `Spaces.RealLayeredSpace.X`: it is $T_0$, uniquely
homogeneous and has an uncountable homeomorphism group (library facts), and its homeomorphism
group is not torsion (`TbeOp5713.disproved`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5037

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5037 holds, witnessed by the real layered space. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x024NotCountableHomeomorphismGroupAndNotTorsionHDF11B9 :=
  ⟨Spaces.RealLayeredSpace.X, inferInstance,
    Spaces.RealLayeredSpace.not_countableHomeomorphismGroup, Spaces.RealLayeredSpace.t0Space,
    TbeOp5713.disproved, Spaces.RealLayeredSpace.unique⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5037

end
end _Consolidated_024

-- Source: TbeOp0852.lean
section _Consolidated_025

/-!
# A Hausdorff countably compact paratopological group that is not a topological group, in ZFC

Problem TBE-OP-0852 (Arhangel'skii–Tkachenko, Open Problem 2.4.1, first part; Guran's question)
asks for a ZFC example of a Hausdorff countably compact paratopological group that is not a
topological group.

The group is the free abelian group `G` on the initial ordinal of `𝔠` with the Hausdorff countably
compact group topology `τ` of Fraga and Rodrigues (arXiv:2608.17317, preprint). Every injective
sequence in `G` has a subsequence converging along a free ultrafilter, in `τ`, to a basis vector
`e_i` with `i` above all coordinates of the sequence; this gives the property in the conclusion of
Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), which is what their Example 3.22 uses. Following
that example, let `S` consist of `0` and the elements whose coefficient at the largest coordinate of
their support is negative, and let `σ` be the topology whose neighbourhoods of `x` are the sets
`x + (U ∩ S)`, `U` a `τ`-neighbourhood of `0`. Then `(G, σ)` is a Hausdorff countably compact
paratopological group that is not a topological group.

Banakh and Ravsky constructed it under their hypothesis TT; Fraga and Rodrigues observe that their
theorem gives TT in ZFC (their corollary on paratopological groups).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0852

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A Hausdorff countably compact paratopological group that is not a topological group exists. -/
theorem proved : At241ZfcHausdorffCountablyCompactParaNotGroup :=
  continuumOrderedLimitTopology.at241_para

end TopologyByExample.OpenProblems.Solutions.TbeOp0852

end
end _Consolidated_025

-- Source: TbeOp1490.lean
section _Consolidated_026

/-!
# A Hausdorff countably compact paratopological group with non-countably-compact square

Problem TBE-OP-1490 (Arhangel'skii–Tkachenko, Open Problem 2.4.4) asks for a ZFC example of a
Hausdorff countably compact paratopological group `G` such that `G × G` is not countably
compact.

The group is the free abelian group `G` on the initial ordinal of `𝔠` with the Hausdorff countably
compact group topology `τ` of Fraga and Rodrigues (arXiv:2608.17317, preprint). Every injective
sequence in `G` has a subsequence converging along a free ultrafilter, in `τ`, to a basis vector
`e_i` with `i` above all coordinates of the sequence; this gives the property in the conclusion of
Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), which is what their Example 3.22 uses. Following
that example, let `S` consist of `0` and the elements whose coefficient at the largest coordinate of
their support is negative, and let `σ` be the topology whose neighbourhoods of `x` are the sets
`x + (U ∩ S)`, `U` a `τ`-neighbourhood of `0`. Then `(G, σ)` is a Hausdorff countably compact
paratopological group that is not a topological group.

Its square is not countably compact: the antidiagonal `{(g, -g)}` is closed, infinite, and
discrete, since `S ∩ (-S) = {0}`. Banakh and Ravsky note that the square of any such example
fails to be countably compact (after their Problem 3.23); the direct argument here is ours.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1490

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A Hausdorff countably compact paratopological group whose square is not countably compact
exists. -/
theorem proved : At244HausdorffCountablyCompactParaNonCountablyCompactSquare :=
  continuumOrderedLimitTopology.at244

end TopologyByExample.OpenProblems.Solutions.TbeOp1490

end
end _Consolidated_026

-- Source: TbeOp2334.lean
section _Consolidated_027

/-!
# Hausdorff countably compact paratopological groups need not be left precompact

Problem TBE-OP-2334 (Guran; Arhangel'skii–Tkachenko, Open Problem 2.4.3) asks whether every
Hausdorff countably compact paratopological group is left precompact.

The group is the free abelian group `G` on the initial ordinal of `𝔠` with the Hausdorff countably
compact group topology `τ` of Fraga and Rodrigues (arXiv:2608.17317, preprint). Every injective
sequence in `G` has a subsequence converging along a free ultrafilter, in `τ`, to a basis vector
`e_i` with `i` above all coordinates of the sequence; this gives the property in the conclusion of
Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), which is what their Example 3.22 uses. Following
that example, let `S` consist of `0` and the elements whose coefficient at the largest coordinate of
their support is negative, and let `σ` be the topology whose neighbourhoods of `x` are the sets
`x + (U ∩ S)`, `U` a `τ`-neighbourhood of `0`. Then `(G, σ)` is a Hausdorff countably compact
paratopological group that is not a topological group.

It is not left precompact: for a finite set `F`, a basis vector `e_i` with `i` above all
coordinates of `F` does not lie in `F + S`. Banakh and Ravsky state that their example is not
left ω-precompact, and Fraga and Rodrigues record the negative answer to Guran's question; the
direct argument here is ours.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2334

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- Not every Hausdorff countably compact paratopological group is left precompact. -/
theorem disproved : ¬ At243GuranHausdorffCountablyCompactParaPrecompact :=
  continuumOrderedLimitTopology.not_at243

end TopologyByExample.OpenProblems.Solutions.TbeOp2334

end
end _Consolidated_027

-- Source: TbeOp2335.lean
section _Consolidated_028

/-!
# A regular countably compact cancellative semigroup with non-countably-compact square, in ZFC

Problem TBE-OP-2335 (Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, Open
Problem 2.5.3) asks for a ZFC example of a regular `T₁` countably compact cancellative topological
semigroup whose square is not countably compact.

Take the Hausdorff countably compact group topology of Fraga and Rodrigues (arXiv:2608.17317,
preprint) on the free abelian group `G` on the initial ordinal of `𝔠`, and the cone `T` of
elements whose coefficient at the largest coordinate of their support is positive (together
with `0`), with the subspace topology. Every injective sequence in `T` has a subsequence
converging along a free ultrafilter to a basis vector above its coordinates, which lies in `T`,
so `T` is countably compact. In `T × T` the pairs `(x, y)` with `x + y = e_{i₀}`, where `i₀` is
the second element of the index order, form a closed set whose first projection is countable and
infinite. Were `T × T` countably compact, that projection would be a countable countably compact
subset of `G`, hence finite, since in `G` every convergent sequence is eventually constant.

The argument for the square is the agents' own: no published source stating this answer was
found, and it is not claimed as new. The cone is the negative of the cone used by Banakh and
Ravsky (arXiv:1003.5343, Example 3.22).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2335

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A regular `T₁` countably compact cancellative topological semigroup whose square is not
countably compact exists in ZFC. -/
theorem proved : At253ZfcRegularCountablyCompactCancelSemigroupNonCcSquare :=
  continuumOrderedLimitTopology.at253 exists_lt_iic_countable

end TopologyByExample.OpenProblems.Solutions.TbeOp2335

end
end _Consolidated_028

-- Source: TbeOp3920.lean
section _Consolidated_029

/-!
# Hausdorff countably compact paratopological groups need not be topologically periodic

Problem TBE-OP-3920 (Arhangel'skii–Tkachenko, Open Problem 2.4.1, second part) asks whether every
Hausdorff countably compact paratopological group is topologically periodic.

The group is the free abelian group `G` on the initial ordinal of `𝔠` with the Hausdorff countably
compact group topology `τ` of Fraga and Rodrigues (arXiv:2608.17317, preprint). Every injective
sequence in `G` has a subsequence converging along a free ultrafilter, in `τ`, to a basis vector
`e_i` with `i` above all coordinates of the sequence; this gives the property in the conclusion of
Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), which is what their Example 3.22 uses. Following
that example, let `S` consist of `0` and the elements whose coefficient at the largest coordinate of
their support is negative, and let `σ` be the topology whose neighbourhoods of `x` are the sets
`x + (U ∩ S)`, `U` a `τ`-neighbourhood of `0`. Then `(G, σ)` is a Hausdorff countably compact
paratopological group that is not a topological group.

It is not topologically periodic: for a basis vector `e_j`, the open set `e_j + S` contains no
multiple `n e_j` with `n ≥ 2`. Banakh and Ravsky note this property of any such example (after
their Problem 3.23); the direct argument here is ours.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3920

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- Not every Hausdorff countably compact paratopological group is topologically periodic. -/
theorem disproved : ¬ At241HausdorffCountablyCompactParaTopologicallyPeriodic :=
  continuumOrderedLimitTopology.not_at241_periodic

end TopologyByExample.OpenProblems.Solutions.TbeOp3920

end
end _Consolidated_029

-- Source: WeakDimension/Words.lean
section _Consolidated_030

/-!
# A diagram on finite binary words

The vertices at level `n` are the words of length `n`. Given a relation on binary
streams, join two words whenever they have related extensions, allowing the two
words to have different lengths.

For a continuous surjection of Cantor space onto a compact metrizable space,
use equality of images as the relation. A word determines an open set consisting
of points all of whose representatives have adjacent prefixes. The larger set
obtained by requiring just one representative gives a useful bound. The closed
and open sets can be made uniformly small together.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u

variable {X : Type u} [TopologicalSpace X]

namespace Words

/-- Binary streams. -/
abbrev Bits := ℕ → Bool

/-- Number of words of length `n`. -/
abbrev width (n : ℕ) := Fintype.card (Fin n → Bool)

/-- Words of length `n`, enumerated as a finite interval. -/
abbrev Word (n : ℕ) := Fin (width n)

/-- Code the first `n` bits as a single vertex. -/
noncomputable def initial (n : ℕ) (x : Bits) : Word n :=
  Fintype.equivFin (Fin n → Bool) (fun i ↦ x i)

theorem initial_eq_iff {n : ℕ} {x y : Bits} :
    initial n x = initial n y ↔ ∀ i < n, x i = y i := by
  unfold initial
  rw [Equiv.apply_eq_iff_eq]
  exact ⟨fun h i hi ↦ congrFun h ⟨i, hi⟩, fun h ↦ funext fun i ↦ h i i.isLt⟩

theorem initial_continuous (n : ℕ) : Continuous (initial n) := by
  have hc : Continuous (fun x : Bits ↦ fun i : Fin n ↦ x i) :=
    continuous_pi fun i ↦ continuous_apply i.val
  exact (continuous_of_discreteTopology (f := Fintype.equivFin (Fin n → Bool))).comp hc

theorem initial_surjective (n : ℕ) : Function.Surjective (initial n) := by
  intro a
  let v := (Fintype.equivFin (Fin n → Bool)).symm a
  let x : Bits := fun i ↦ if hi : i < n then v ⟨i, hi⟩ else false
  have hx : (fun i : Fin n ↦ x i) = v := by
    funext i
    simp [x, i.isLt]
  exact ⟨x, by rw [initial, hx]; exact Equiv.apply_symm_apply _ _⟩

/-- Words touch if they have related extensions. -/
def Touch (R : Bits → Bits → Prop) {k l : ℕ} (i : Word k) (j : Word l) : Prop :=
  ∃ x y, initial k x = i ∧ initial l y = j ∧ R x y

/-- Build the diagram using only touch relations of finite words.
Edges join words with a common neighbor. Containment requires the two-step
neighborhood in the target level to consist of neighbors of the target word. -/
def wordDiagram (R : Bits → Bits → Prop) : Diagram width where
  meet k i j := ∃ a : Word k, Touch R i a ∧ Touch R j a
  inside k l i j := ∀ (a : Word k) (b : Word l), Touch R i a → Touch R a b → Touch R j b

/-- All representatives of a point have prefixes touching the given word. -/
def star (q : Bits → X) (k : ℕ) (i : Word k) : Set X :=
  {z | ∀ x, q x = z → Touch (Function.onFun (· = ·) q) i (initial k x)}

/-- Some representative of a point has a prefix touching the given word. -/
def outer (q : Bits → X) (k : ℕ) (i : Word k) : Set X :=
  {z | ∃ x, q x = z ∧ Touch (Function.onFun (· = ·) q) i (initial k x)}

variable {q : Bits → X}

omit [TopologicalSpace X] in
theorem star_subset (hs : Function.Surjective q) (k : ℕ) (i : Word k) :
    star q k i ⊆ outer q k i := by
  intro z hz
  obtain ⟨x, hx⟩ := hs z
  exact ⟨x, hx, hz x hx⟩

theorem star_covers [T2Space X] (hq : Continuous q) (hs : Function.Surjective q) :
    Covers (star q) := by
  intro k
  constructor
  · intro i
    let S := {a : Word k | ¬ Touch (Function.onFun (· = ·) q) i a}
    have he : star q k i = (q '' (initial k ⁻¹' S))ᶜ := by
      ext z
      simp only [mem_compl_iff, mem_image, mem_preimage, not_exists, not_and]
      exact ⟨fun h x h₁ h₂ ↦ h₁ (h x h₂), fun h x hx ↦ Classical.byContradiction fun hn ↦ h x hn hx⟩
    rw [he]
    exact (hq.isClosedMap _ ((isClosed_discrete S).preimage
      (initial_continuous k))).isOpen_compl
  · intro z
    obtain ⟨x, rfl⟩ := hs z
    exact ⟨initial k x, fun y hy ↦ ⟨x, y, rfl, rfl, hy.symm⟩⟩

/-- Long common prefixes force the images of two streams to be uniformly close. -/
theorem small_prefix {Y : Type u} [MetricSpace Y] {f : Bits → Y}
    (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ n : ℕ, ∀ x y, initial n x = initial n y → dist (f x) (f y) < ε := by
  let S (n : ℕ) : Set (Bits × Bits) :=
    {p | dist (f p.1) (f p.2) < ε} ∪ {p | initial n p.1 = initial n p.2}ᶜ
  have ho (n : ℕ) : IsOpen (S n) :=
    (isOpen_lt ((hf.comp continuous_fst).dist (hf.comp continuous_snd)) continuous_const).union
      (isClosed_eq ((initial_continuous n).comp continuous_fst)
        ((initial_continuous n).comp continuous_snd)).isOpen_compl
  have hc : univ ⊆ ⋃ n, S n := by
    rintro ⟨x, y⟩ _
    by_cases he : x = y
    · exact mem_iUnion.mpr ⟨0, Or.inl (by simpa [he] using hε)⟩
    · obtain ⟨i, hi⟩ := Function.ne_iff.mp he
      exact mem_iUnion.mpr ⟨i + 1, Or.inr fun h ↦ hi (initial_eq_iff.mp h i (by omega))⟩
  have hmono : Monotone S := by
    intro n m hnm p hp
    exact hp.imp_right fun h he ↦ h (initial_eq_iff.mpr fun i hi ↦
      initial_eq_iff.mp he i (hi.trans_le hnm))
  obtain ⟨n, hn⟩ := isCompact_univ.elim_directed_cover S ho hc hmono.directed_le
  exact ⟨n, fun x y he ↦ (hn (mem_univ (x, y))).resolve_right fun h ↦ h he⟩

/-- The outer sets refine any open cover once the prefixes are sufficiently long. -/
theorem outer_refines [CompactSpace X] [MetrizableSpace X] (hq : Continuous q)
    {W : Set (Set X)} (ho : ∀ w ∈ W, IsOpen w) (hc : ⋃₀ W = univ) :
    ∃ k, ∀ i, ∃ w ∈ W, outer q k i ⊆ w := by
  let := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨δ, hδ, hl⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun w : W ↦ ho _ w.property) (by simpa [sUnion_eq_iUnion] using hc.ge)
  obtain ⟨k, hk⟩ := small_prefix hq (half_pos hδ)
  refine ⟨k, fun i ↦ ?_⟩
  obtain ⟨x, hx⟩ := initial_surjective k i
  obtain ⟨w, hw⟩ := hl (q x) (mem_univ _)
  refine ⟨w, w.property, fun z hz ↦ hw ?_⟩
  obtain ⟨y, rfl, a, b, ha, hb, hab⟩ := hz
  change q a = q b at hab
  apply Metric.mem_ball.mpr
  refine (dist_triangle (q y) (q b) (q x)).trans_lt ?_
  have h₁ := hk y b hb.symm
  have h₂ := hk a x (ha.trans hx.symm)
  rw [hab] at h₂
  linarith

theorem star_cofinal [CompactSpace X] [MetrizableSpace X]
    (hq : Continuous q) (hs : Function.Surjective q) : Cofinal (star q) := by
  refine ⟨star_covers hq hs, fun W ho hc ↦ ?_⟩
  obtain ⟨k, hk⟩ := outer_refines hq ho hc
  refine ⟨k, fun i ↦ ?_⟩
  obtain ⟨w, hw, hsub⟩ := hk i
  exact ⟨w, hw, (star_subset hs k i).trans hsub⟩


omit [TopologicalSpace X] in
private theorem outer_meet {k : ℕ} {i j : Word k}
    (h : (wordDiagram (Function.onFun (· = ·) q)).meet k i j) :
    (outer q k i ∩ outer q k j).Nonempty := by
  obtain ⟨a, hi, hj⟩ := h
  obtain ⟨x, rfl⟩ := initial_surjective k a
  exact ⟨q x, ⟨x, rfl, hi⟩, x, rfl, hj⟩

omit [TopologicalSpace X] in
private theorem inside_iff {k l : ℕ} {i : Word k} {j : Word l} :
    (wordDiagram (Function.onFun (· = ·) q)).inside k l i j ↔
      outer q k i ⊆ star q l j := by
  constructor
  · rintro h _ ⟨x, rfl, hi⟩ y hy
    exact h (initial k x) (initial l y) hi ⟨x, y, rfl, rfl, hy.symm⟩
  · rintro h a b hi ⟨x, y, rfl, rfl, he⟩
    exact h (show q x ∈ outer q k i from ⟨x, rfl, hi⟩) y (Eq.symm he)

/-- The coloring rule can be read from related prefixes alone. -/
theorem word_fits_iff [CompactSpace X] [MetrizableSpace X]
    (hq : Continuous q) (hs : Function.Surjective q) {L : Type} (d : ℕ → ℕ)
    (label : ∀ n, Word (d n) → L) :
    (wordDiagram (Function.onFun (· = ·) q)).Fits d label ↔
      (diagram (star q)).Fits d label := by
  constructor
  · intro h
    refine h.transfer fun k ↦ ⟨k, id, ?_, ?_⟩
    · rintro i j ⟨z, hi, hj⟩
      obtain ⟨x, rfl⟩ := hs z
      exact ⟨initial k x, hi x rfl, hj x rfl⟩
    · exact fun i _ _ h ↦ (star_subset hs k i).trans (inside_iff.mp h)
  · intro h
    apply h.transfer
    intro k
    have hc : ⋃₀ range (star q k) = univ := by
      refine eq_univ_of_forall fun z ↦ ?_
      obtain ⟨i, hi⟩ := ((star_covers hq hs) k).2 z
      exact mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩
    obtain ⟨l, hl⟩ := outer_refines hq
      (by rintro _ ⟨i, rfl⟩; exact ((star_covers hq hs) k).1 i) hc
    have aux (i : Word l) : ∃ j, outer q l i ⊆ star q k j := by
      obtain ⟨_, ⟨j, rfl⟩, hsub⟩ := hl i
      exact ⟨j, hsub⟩
    choose p hp using aux
    refine ⟨l, p, ?_, fun i _ _ hsub ↦ inside_iff.mpr ((hp i).trans hsub)⟩
    intro i j hij
    obtain ⟨z, hi, hj⟩ := outer_meet hij
    exact ⟨z, hp i hi, hp j hj⟩

/-- The stream relation of a compact metrizable image detects both covering properties. -/
theorem word_tests [CompactSpace X] [MetrizableSpace X]
    (hq : Continuous q) (hs : Function.Surjective q) :
    (IsWeaklyInfiniteDimensional X ↔ (wordDiagram (Function.onFun (· = ·) q)).Binary) ∧
    (IsCSpace X ↔ (wordDiagram (Function.onFun (· = ·) q)).Full) := by
  rw [weak_iff_binary (star_cofinal hq hs), propertyC_iff_full (star_cofinal hq hs)]
  exact ⟨forall_congr' fun d ↦ forall_congr' fun l ↦ (word_fits_iff hq hs d l).symm,
    forall_congr' fun d ↦ (word_fits_iff hq hs d _).symm⟩

end Words

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_030

-- Source: WeakDimension/Countable.lean
section _Consolidated_031

/-!
# Property C of countable-dimensional metrizable spaces

A clopen subcover of a Lindelöf zero-dimensional space can be indexed by the natural
numbers. Removing the earlier members from each clopen set gives a disjoint open
refinement. For a countable-dimensional space, use one such refinement on each
zero-dimensional subspace and extend it to the corresponding open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- A zero-dimensional Lindelöf space admits a disjoint open refinement of any open cover,
indexed by the original cover members. -/
theorem disjoint_open_refinement_of_zeroDimensional [ZeroDimensionalSpace X] [LindelofSpace X]
    {I : Type v} (U : I → Set X) (hu : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ V : I → Set X, (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧
      (Pairwise fun i j ↦ Disjoint (V i) (V j)) ∧ ∀ x, ∃ i, x ∈ V i := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨isOpen_empty, empty_subset _⟩,
      fun _ _ _ ↦ by simp, isEmptyElim⟩
  · have hlocal (x : X) : ∃ i B, IsClopen B ∧ x ∈ B ∧ B ⊆ U i := by
      obtain ⟨i, hi⟩ := hc x
      obtain ⟨B, hB, hx, hs⟩ := exists_isClopen_mem_of_isOpen (hu i) hi
      exact ⟨i, B, hB, hx, hs⟩
    choose label B hB hxB hBU using hlocal
    obtain ⟨e, he⟩ := isLindelof_univ.indexed_countable_subcover B
      (fun x ↦ (hB x).isOpen) (fun x _ ↦ mem_iUnion.mpr ⟨x, hxB x⟩)
    let C (n : ℕ) := B (e n)
    let D := disjointed C
    have hopen (n : ℕ) : IsOpen (D n) := by
      rw [show D n = C n \ (Finset.Iio n).sup C from rfl, Finset.sup_set_eq_biUnion]
      exact (hB (e n)).isOpen.sdiff (isClosed_biUnion_finset fun j _ ↦ (hB (e j)).isClosed)
    have hD (x : X) : x ∈ ⋃ n, D n := by
      rw [show (⋃ n, D n) = ⋃ n, C n from iUnion_disjointed]
      exact he (mem_univ x)
    let V (i : I) := ⋃ n, ⋃ _ : label (e n) = i, D n
    refine ⟨V, fun i ↦ ⟨isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ hopen n, ?_⟩,
      ?_, fun x ↦ ?_⟩
    · refine iUnion₂_subset fun n h ↦ ?_
      exact (disjointed_subset C n).trans (h ▸ hBU (e n))
    · intro i j hij
      refine disjoint_left.mpr fun x hxi hxj ↦ ?_
      obtain ⟨a, rfl, hxa⟩ := mem_iUnion₂.mp hxi
      obtain ⟨b, rfl, hxb⟩ := mem_iUnion₂.mp hxj
      exact disjoint_left.mp (disjoint_disjointed C
        (fun h ↦ hij (congrArg (fun n ↦ label (e n)) h))) hxa hxb
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (hD x)
      exact ⟨label (e n), mem_iUnion₂.mpr ⟨n, rfl, hn⟩⟩

/-- Second-countable metrizable countable-dimensional spaces have property C. -/
theorem propertyC_of_countableDimensional [SecondCountableTopology X] [MetrizableSpace X]
    [CountableDimensionalSpace X] : RecentProgress3Part1.IsCSpace X := by
  obtain ⟨S, hS, hdim⟩ := CountableDimensionalSpace.out (X := X)
  refine propertyC_of_screens fun {κ} U hu ↦ ?_
  have hrow (n : ℕ) : ∃ V : κ n → Set X, (∀ i, IsOpen (V i) ∧ V i ⊆ U n i) ∧
      (Pairwise fun i j ↦ Disjoint (V i) (V j)) ∧ ∀ x ∈ S n, ∃ i, x ∈ V i := by
    have : ZeroDimensionalSpace ↥(S n) := hdim n
    obtain ⟨W, hw, hd, hc⟩ := disjoint_open_refinement_of_zeroDimensional
      (fun i ↦ (Subtype.val : S n → X) ⁻¹' U n i)
      (fun i ↦ ((hu n).1 i).preimage continuous_subtypeVal) (fun x ↦ (hu n).2 x.val)
    obtain ⟨V, hv, hd'⟩ := extend_row (hu n).1 W hw hd
    refine ⟨V, fun i ↦ ⟨(hv i).1, (hv i).2.1⟩, hd', fun x hx ↦ ?_⟩
    obtain ⟨i, hi⟩ := hc ⟨x, hx⟩
    exact ⟨i, (hv i).2.2 hi⟩
  choose V hv hd hc using hrow
  refine ⟨V, hv, hd, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hS.symm ▸ mem_univ x : x ∈ ⋃ n, S n)
  obtain ⟨i, hi⟩ := hc n x hn
  exact ⟨n, i, hi⟩

/-- Compact metrizable spaces of finite covering dimension have property C. -/
theorem propertyC_of_coveringDimLe {X : Type} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] {d : ℕ} (h : CoveringDimLe d X) : RecentProgress3Part1.IsCSpace X := by
  have : FiniteDimensionalSpace X :=
    ⟨d, Solutions.TbeOp1242.coveringDimLe_shrink_of_coveringDimLe h⟩
  have : CountableDimensionalSpace X :=
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
  exact propertyC_of_countableDimensional

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_031

-- Source: TbeOp1477.lean
section _Consolidated_032

/-!
# Negative answers to the continuous-surjection part of Okunev's Problem 3.1

Take X to be a countable topological sum of double arrows and Y to be the one-point
compactification of a discrete space of cardinality continuum. There is a continuous
surjection from Cₚ(X) onto Cₚ(Y), although spread, hereditary density and hereditary
Lindelöf degree all increase. The separate question about open surjections is not addressed.

Source: Oleg Okunev, *Homeomorphisms of function spaces and hereditary cardinal invariants*,
Problem 3.1, Topology and its Applications 80 (1997), 177–188.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

/-- A surjection of the function spaces can increase hereditary density of the base spaces. -/
theorem TbeOp1477.disproved : ¬ TkachukCpVol4.CpSurjectionMonotoneHereditaryDensity := by
  intro h
  exact OkunevInvariants.not_mono_hd
    (h _ _ inferInstance inferInstance OkunevSeries.cp_surjection)

/-- A function-space surjection can increase the hereditary Lindelöf degree of the base. -/
theorem TbeOp1478.disproved : ¬ TkachukCpVol4.CpSurjectionMonotoneHereditaryLindelof := by
  intro h
  exact OkunevInvariants.not_mono_hl
    (h _ _ inferInstance inferInstance OkunevSeries.cp_surjection)

/-- A surjection of the function spaces can increase spread of the base spaces. -/
theorem TbeOp1479.disproved : ¬ TkachukCpVol4.CpSurjectionMonotoneSpread := by
  intro h
  exact OkunevInvariants.not_mono_spread
    (h _ _ inferInstance inferInstance OkunevSeries.cp_surjection)

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_032

-- Source: TbeOp1438.lean
section _Consolidated_033

/-!
# TBE-OP-1438: cofinally Polish `C_p(X, [0, 1])` is pseudocompact

Problem TBE-OP-1438 (V. V. Tkachuk, "`C_p`-theory in 2022", Quest. Answers Gen. Topology 41(2)
(2023), 75–133, Problem 87; text read) asks: if `C_p(X, [0, 1])` is cofinally Polish, must it be
pseudocompact?

The answer is yes. This is the implication (5) ⇒ (2) of Theorem 4.3 of A. V. Osipov, *On properties
close to Polish cofinality in spaces of Baire-one and continuous functions*, arXiv:2610.04487v1
(2026), an arXiv preprint (read in full), which states that the theorem answers Problems 87–90 of
the survey. Some steps of Osipov's proof cite papers we did not read (V. V. Tkachuk, RACSAM 115
(2021), Theorem 3.3; T. Banakh and O. Hryniv; T. Banakh and S. Gabriyelyan; V. V. Tkachuk, Topology
Appl. 22 (1986), Lemma 3.4). The formal proof does not follow those steps: it is the agents' own
argument (see `TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main`), showing that
`C(X, [0, 1])` is `ω`-full in `[0, 1]^X` and that `ω`-fullness implies pseudocompactness. The result
is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1438

open TopologyByExample.CpIntervalPseudocompact

/-- If `C_p(X, [0, 1])` is cofinally Polish, it is pseudocompact. -/
theorem proved : QagtPartQ3.TkachukCpICofinallyPolishImpliesPseudocompact :=
  fun _ _ _ h ↦ pseudocompactSpace_of_omegaFull (omegaFull_of_isCofinallyPolish h)

end TopologyByExample.OpenProblems.Solutions.TbeOp1438

end
end _Consolidated_033

-- Source: TbeOp3134.lean
section _Consolidated_034

/-!
# TBE-OP-3134: closed countable sets do not make `C_p(X, [0, 1])` cofinally Polish

Problem TBE-OP-3134 (V. V. Tkachuk, "`C_p`-theory in 2022", Quest. Answers Gen. Topology 41(2)
(2023), 75–133, Problem 89; text read) asks: if all countable subsets of a Tychonoff space `X` are
closed, must `C_p(X, [0, 1])` be cofinally Polish?

The answer is no. Example 6.4 of A. V. Osipov, *On properties close to Polish cofinality in spaces
of Baire-one and continuous functions*, arXiv:2610.04487v1 (2026), an arXiv preprint (read in full),
together with Osipov's Theorem 4.3, is stated there to answer Problems 89 and 90 of the survey; the
preprint attributes its space to T. Isiwata, Topology Proc. 11 (1986), Example 2 (not read). We use
the following subspace of `(ω₂ + 1) × (ω + 1)`, a variant of the space described there
(`TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.CountableClosed`): the points
`(β, n)` with `β < ω₂` a successor and `n < ω`, the points `(α, ω)` with `α < ω₂` of cofinality
`ω₁`, and the points `(ω₂, n)` with `n < ω`. All of its countable subsets are closed, but the
function equal to the parity of `n` at `(ω₂, n)` does not extend to a continuous function into
`[0, 1]`, so `C(X, [0, 1])` is not `ω`-full in `[0, 1]^X`; by
`TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main` (the agents' own replacement
for the steps of Osipov's proof that rest on papers we did not read) `C_p(X, [0, 1])` is not
cofinally Polish. The proofs are the agents' own. The result is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3134

open TopologyByExample.CpIntervalPseudocompact

/-- Some Tychonoff space has all countable subsets closed while `C_p(X, [0, 1])` is not cofinally
Polish. -/
theorem disproved : ¬ QagtPartQ3.TkachukAllCountableClosedImpliesCpICofinallyPolish :=
  fun h ↦ CountableClosed.not_omegaFull
    (omegaFull_of_isCofinallyPolish (h _ inferInstance CountableClosed.isClosed_of_countable))

end TopologyByExample.OpenProblems.Solutions.TbeOp3134

end
end _Consolidated_034

-- Source: TbeOp3135.lean
section _Consolidated_035

/-!
# TBE-OP-3135: closed countable sets do not give a dense cofinally Polish subspace

Problem TBE-OP-3135 (V. V. Tkachuk, "`C_p`-theory in 2022", Quest. Answers Gen. Topology 41(2)
(2023), 75–133, Problem 90; text read) asks: if all countable subsets of a Tychonoff space `X` are
closed, must `C_p(X, [0, 1])` have a dense cofinally Polish subspace?

The answer is no. Example 6.4 of A. V. Osipov, *On properties close to Polish cofinality in spaces
of Baire-one and continuous functions*, arXiv:2610.04487v1 (2026), an arXiv preprint (read in full),
together with Osipov's Theorem 4.3, is stated there to answer Problems 89 and 90 of the survey; the
preprint attributes its space to T. Isiwata, Topology Proc. 11 (1986), Example 2 (not read). We use
the following subspace of `(ω₂ + 1) × (ω + 1)`, a variant of the space described there
(`TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.CountableClosed`): the points
`(β, n)` with `β < ω₂` a successor and `n < ω`, the points `(α, ω)` with `α < ω₂` of cofinality
`ω₁`, and the points `(ω₂, n)` with `n < ω`. All of its countable subsets are closed, but the
function equal to the parity of `n` at `(ω₂, n)` does not extend to a continuous function into
`[0, 1]`, so `C(X, [0, 1])` is not `ω`-full in `[0, 1]^X`; by
`TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main` (the agents' own replacement
for the steps of Osipov's proof that rest on papers we did not read) `C_p(X, [0, 1])` has no dense
cofinally Polish subspace. The proofs are the agents' own. The result is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3135

open TopologyByExample.CpIntervalPseudocompact

/-- Some Tychonoff space has all countable subsets closed while `C_p(X, [0, 1])` has no dense
cofinally Polish subspace. -/
theorem disproved : ¬ QagtPartQ3.TkachukAllCountableClosedImpliesCpIDenseCofinallyPolish :=
  fun h ↦ by
    obtain ⟨_, hD, hDc⟩ := h _ inferInstance CountableClosed.isClosed_of_countable
    exact CountableClosed.not_omegaFull (omegaFull_of_dense_isCofinallyPolish hD hDc)

end TopologyByExample.OpenProblems.Solutions.TbeOp3135

end
end _Consolidated_035

-- Source: TbeOp3146.lean
section _Consolidated_036

/-!
# TBE-OP-3146: a dense cofinally Polish subspace makes `C_p(X, [0, 1])` pseudocompact

Problem TBE-OP-3146 (V. V. Tkachuk, "`C_p`-theory in 2022", Quest. Answers Gen. Topology 41(2)
(2023), 75–133, Problem 88; text read) asks: if `C_p(X, [0, 1])` has a dense cofinally Polish
subspace, must `C_p(X, [0, 1])` be pseudocompact?

The answer is yes. This is the implication (6) ⇒ (2) of Theorem 4.3 of A. V. Osipov, *On properties
close to Polish cofinality in spaces of Baire-one and continuous functions*, arXiv:2610.04487v1
(2026), an arXiv preprint (read in full), which states that the theorem answers Problems 87–90 of
the survey. Some steps of Osipov's proof cite papers we did not read (V. V. Tkachuk, RACSAM 115
(2021), Theorem 3.3; T. Banakh and O. Hryniv; T. Banakh and S. Gabriyelyan; V. V. Tkachuk, Topology
Appl. 22 (1986), Lemma 3.4). The formal proof does not follow those steps: it is the agents' own
argument (see `TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main`), showing that
`C(X, [0, 1])` is `ω`-full in `[0, 1]^X` and that `ω`-fullness implies pseudocompactness. The result
is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3146

open TopologyByExample.CpIntervalPseudocompact

/-- If `C_p(X, [0, 1])` has a dense cofinally Polish subspace, it is pseudocompact. -/
theorem proved : QagtPartQ3.TkachukCpIDenseCofinallyPolishImpliesPseudocompact :=
  fun _ _ _ ⟨_, hD, hDc⟩ ↦
    pseudocompactSpace_of_omegaFull (omegaFull_of_dense_isCofinallyPolish hD hDc)

end TopologyByExample.OpenProblems.Solutions.TbeOp3146

end
end _Consolidated_036

-- Source: TbeOp3912.lean
section _Consolidated_037

/-!
# TBE-OP-3912: pseudocomplete `C_p(X, [0, 1])` is pseudocompact

Problem TBE-OP-3912 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Topological and Function Spaces*,
Springer 2011, Open Problem 4.2.10; the book was not available to us, and only the catalogue's
statement was read) asks: if `C_p(X, [0, 1])` is pseudocomplete, must it be pseudocompact?
Pseudocompleteness is taken in Oxtoby's sense, without a separate regularity clause, which only
weakens the hypothesis.

The answer is yes. This is the implication (1) ⇒ (2) of Theorem 4.3 of A. V. Osipov, *On properties
close to Polish cofinality in spaces of Baire-one and continuous functions*, arXiv:2610.04487v1
(2026), an arXiv preprint (read in full); the preprint does not mention the problem book. Some steps
of Osipov's proof cite papers we did not read (V. V. Tkachuk, RACSAM 115 (2021), Theorem 3.3;
T. Banakh and O. Hryniv; T. Banakh and S. Gabriyelyan; V. V. Tkachuk, Topology Appl. 22 (1986),
Lemma 3.4). The formal proof does not follow those steps: it is the agents' own argument (see
`TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main`), showing that
`C(X, [0, 1])` is `ω`-full in `[0, 1]^X` and that `ω`-fullness implies pseudocompactness. The result
is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3912

open TopologyByExample.CpIntervalPseudocompact

/-- If `C_p(X, [0, 1])` is pseudocomplete, it is pseudocompact. -/
theorem proved : TkachukCpOpenProblems.CpUnitIntervalPseudocompleteImpliesPseudocompact :=
  fun _ _ _ h ↦ pseudocompactSpace_of_omegaFull (omegaFull_of_isPseudocomplete h)

end TopologyByExample.OpenProblems.Solutions.TbeOp3912

end
end _Consolidated_037

-- Source: CpDimensionQuotients/OutputCover.lean
section _Consolidated_038

/-!
# Testing covering dimension with finite coordinate families

An open cover of the compact output space can be tested by finitely many real-valued
functions. Any larger coordinate quotient with a dimension bound then supplies a
refinement of the original cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

/-- A finite open cover of a normal space can be refined by the positive sets
of finitely many real-valued continuous functions, one for each cover element. -/
theorem seed_coordinates {Y : Type} [TopologicalSpace Y] [NormalSpace Y]
    {k : ℕ} (U : Fin k → Set Y) (hU : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ f : Fin k → CpSpace Y, (∀ y, ∃ i, 0 < (f i).val y) ∧
      ∀ i y, 0 < (f i).val y → y ∈ U i := by
  obtain ⟨F, hcov, hcl, hsub⟩ := exists_iUnion_eq_closed_subset hU (fun _ ↦ Set.toFinite _) hc
  choose g hg₀ hg₁ _ using fun i ↦ exists_continuous_zero_one_of_isClosed
    (hU i).isClosed_compl (hcl i) (disjoint_left.mpr fun _ h h' ↦ h (hsub i h'))
  refine ⟨fun i ↦ ⟨g i, (g i).continuous⟩, fun y ↦ ?_, fun i y hy ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ▸ mem_univ y)
    exact ⟨i, zero_lt_one.trans_eq (hg₁ i hi).symm⟩
  · by_contra hn
    exact (hg₀ i hn).not_gt hy

/-- If each finite set of output coordinates is contained in a projection
whose image has covering dimension at most n, then the output space does too. -/
theorem coveringDimLe_of_low_images {Y : Type} [TopologicalSpace Y] [NormalSpace Y] {n : ℕ}
    (low : ∀ S : Set (CpSpace Y), S.Finite →
      ∃ B : Set (CpSpace Y), S ⊆ B ∧ CoveringDimLe n (Image B)) : CoveringDimLe n Y := by
  intro k U hU hc
  obtain ⟨f, hpos, hsub⟩ := seed_coordinates U hU hc
  obtain ⟨B, hB, hd⟩ := low (range f) (finite_range f)
  let b (i : Fin k) : B := ⟨f i, hB (mem_range_self i)⟩
  let W (i : Fin k) : Set (Image B) := {y | 0 < y.val (b i)}
  have hW (i : Fin k) : IsOpen (W i) :=
    isOpen_lt continuous_const ((continuous_apply (b i)).comp continuous_subtypeVal)
  have hcov : (⋃ i, W i) = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨z, rfl⟩ := onto_project B y
    obtain ⟨i, hi⟩ := hpos z
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨m, V, hopen, hall, horder⟩ := hd k W hW hcov
  refine ⟨m, fun j ↦ project B ⁻¹' V j, fun j ↦ ⟨(hopen j).1.preimage (project B).continuous,
    ?_⟩, ?_, fun y ↦ horder (project B y)⟩
  · obtain ⟨i, hi⟩ := (hopen j).2
    exact ⟨i, fun y hy ↦ hsub i y (hi hy)⟩
  · rw [← preimage_iUnion, hall, preimage_univ]

/-- The compact Hausdorff dimension question reduces to finding compatible
countable coordinate quotients with a dimension bound on the input quotient. -/
theorem compact_of_paired_models
    (factorize : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
      [CompactSpace X] [CompactSpace Y] [T35Space X] [T35Space Y] {n : ℕ},
      AreTEquivalent X Y → CoveringDimLe n X → ∀ S : Set (CpSpace Y), S.Finite →
      ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y)), A.Countable ∧ B.Countable ∧
        S ⊆ B ∧ CoveringDimLe n (Image A) ∧ AreTEquivalent (Image A) (Image B)) :
    CpTheoryAndFunctionSpaces.TEquivPreservesCoveringDimCompact := by
  intro X Y _ _ n tX tY cX _ cY _ he hx
  apply coveringDimLe_of_low_images
  intro S hS
  obtain ⟨A, B, hA, hB, hincl, hd, equiv⟩ := factorize he hx S hS
  let : Countable A := hA
  let : Countable B := hB
  refine ⟨B, hincl, ?_⟩
  exact (Solutions.TbeOp0056.proved (Image A) (Image B) inferInstance (modelMetric A)
    inferInstance (modelMetric B) equiv n).mp hd

end TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

end
end _Consolidated_038

-- Source: Dimension/TargetReductions.lean
section _Consolidated_039

/-!
# Reductions of four catalogue problems to a Sipacheva-type pair of groups

Sipacheva (arXiv:2303.08878) constructs a Lindelöf nonarchimedean Hausdorff group `G₁` and a
subgroup `H` of a σ-compact, second-countable, nonarchimedean Hausdorff group `K` such that
`G₁ × H` retracts onto a space `Z` that is not strongly zero-dimensional. This file shows that any
such data settles the following catalogue problems:

* TBE-OP-2815 (negatively): `G₁` is `ℝ`-factorizable and `H` is a subgroup of a σ-compact group,
  but `G₁ × H` is not `ℝ`-factorizable (`not_productRFactorizableAndSubgroupSigmaCompact`);
* TBE-OP-0901 (negatively) and TBE-OP-0676 (positively): `G₁` and `H` are Lindelöf with cozero
  covering dimension `0`, but `G₁ × H` has positive cozero covering dimension
  (`not_moscowLindelofGroupProductDimFormula`, `moscowTopologicalGroupProductDimExceedsSum`);
* TBE-OP-0243 (negatively): `G₁ × K` has cozero covering dimension `0` (it is Lindelöf), but its
  subgroup `G₁ × H` does not (`not_dikranjanShakhmatovSubgroupDimMonotonicity`).

For TBE-OP-0243 the ambient group differs from Sipacheva's (arXiv:2507.14889, Theorem 3), who
embeds free Boolean groups into products of second-countable groups, uses Morita's product
theorem, and shows that her subgroup is closed. Here the ambient group is `G₁ × K`, which is
Lindelöf, so of cozero dimension `0` by `cozeroCoveringDimLe_zero_of_lindelofSpace`; the subgroup
`G₁ × H` is not shown to be closed (the catalogue statement asks about arbitrary subgroups).

The concrete pair is assembled in `SipachevaPair` and `Wage.sipachevaSpaces_wage`; these
reductions only need the hypotheses listed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension.SipachevaReduction

variable (G₁ K Z : Type) [Group G₁] [TopologicalSpace G₁] [NonarchimedeanGroup G₁] [T2Space G₁]
  [LindelofSpace G₁] [Group K] [TopologicalSpace K] [NonarchimedeanGroup K] [T2Space K]
  [SigmaCompactSpace K] [SecondCountableTopology K] (H : Subgroup K) [TopologicalSpace Z]

omit [SecondCountableTopology K] in
/-- TBE-OP-2815 fails for a Sipacheva-type pair. -/
theorem not_productRFactorizableAndSubgroupSigmaCompact (hZ : ¬ StronglyZeroDimensional Z)
    (s : Z → G₁ × H) (r : G₁ × H → Z) (hs : Continuous s) (hr : Continuous r)
    (hrs : ∀ z, r (s z) = z) :
    ¬ ArhangelskiiTkachenkoGroups2.ProductRFactorizableAndSubgroupSigmaCompactRFactorizable := by
  intro h
  have := nonarchimedeanGroup_subgroup H
  exact not_isRFactorizableGroup_of_retract hZ hs hr hrs
    (h G₁ K H inferInstance inferInstance FreeBoolean.isRFactorizableGroup_of_lindelofSpace
      inferInstance inferInstance inferInstance)

omit [SigmaCompactSpace K] in
/-- TBE-OP-0901 fails for a Sipacheva-type pair. -/
theorem not_moscowLindelofGroupProductDimFormula (hZ : ¬ StronglyZeroDimensional Z)
    (s : Z → G₁ × H) (r : G₁ × H → Z) (hs : Continuous s) (hr : Continuous r)
    (hrs : ∀ z, r (s z) = z) :
    ¬ TopologicalGroups.MoscowLindelofGroupProductDimFormula := by
  intro h
  have := nonarchimedeanGroup_subgroup H
  have := h G₁ H inferInstance inferInstance inferInstance inferInstance inferInstance
    inferInstance 0 0 cozeroCoveringDimLe_zero_of_lindelofSpace
    cozeroCoveringDimLe_zero_of_lindelofSpace
  exact not_stronglyZeroDimensional_of_retract hZ hs hr hrs
    (cozeroCoveringDimLe_zero_iff.1 this)

omit [SigmaCompactSpace K] in
/-- TBE-OP-0676 holds for a Sipacheva-type pair. -/
theorem moscowTopologicalGroupProductDimExceedsSum (hZ : ¬ StronglyZeroDimensional Z)
    (s : Z → G₁ × H) (r : G₁ × H → Z) (hs : Continuous s) (hr : Continuous r)
    (hrs : ∀ z, r (s z) = z) :
    Opit2Ch57To70.MoscowTopologicalGroupProductDimExceedsSum := by
  have := nonarchimedeanGroup_subgroup H
  refine ⟨G₁, H, inferInstance, inferInstance, inferInstance, inferInstance, 0, 0,
    inferInstance, inferInstance, inferInstance, inferInstance,
    cozeroCoveringDimLe_zero_of_lindelofSpace, cozeroCoveringDimLe_zero_of_lindelofSpace,
    fun h => ?_⟩
  exact not_stronglyZeroDimensional_of_retract hZ hs hr hrs
    (cozeroCoveringDimLe_zero_iff.1 h)

omit [SecondCountableTopology K] in
/-- TBE-OP-0243 fails for a Sipacheva-type pair. -/
theorem not_dikranjanShakhmatovSubgroupDimMonotonicity (hZ : ¬ StronglyZeroDimensional Z)
    (s : Z → G₁ × H) (r : G₁ × H → Z) (hs : Continuous s) (hr : Continuous r)
    (hrs : ∀ z, r (s z) = z) :
    ¬ TopologicalGroups.DikranjanShakhmatovSubgroupDimMonotonicity := by
  intro h
  have : LindelofSpace (G₁ × K) := lindelofSpace_prod_of_sigmaCompactSpace
  let S : Subgroup (G₁ × K) := (⊤ : Subgroup G₁).prod H
  have hS := h (G₁ × K) inferInstance inferInstance S 0 cozeroCoveringDimLe_zero_of_lindelofSpace
  rw [cozeroCoveringDimLe_zero_iff] at hS
  -- `S` is homeomorphic to `G₁ × H`
  let e : ↥(S : Set (G₁ × K)) → G₁ × H := fun p =>
    (p.val.fst, ⟨p.val.snd, (Subgroup.mem_prod.1 p.property).2⟩)
  let e' : G₁ × H → ↥(S : Set (G₁ × K)) := fun q =>
    ⟨(q.fst, q.snd.val), Subgroup.mem_prod.2 ⟨Subgroup.mem_top _, q.snd.property⟩⟩
  have he : Continuous e := by fun_prop
  have he' : Continuous e' := by fun_prop
  exact not_stronglyZeroDimensional_of_retract hZ hs hr hrs
    (StronglyZeroDimensional.of_retract hS he' he fun q => rfl)

end TopologyByExample.Dimension.SipachevaReduction

end
end _Consolidated_039

-- Source: TbeOp0562/Faithfulness.lean
section _Consolidated_040

/-!
# Faithfulness and consistency for TBE-OP-0562

Decode the topological sentence in the ambient universe and combine that
equivalence with the countable transitive model satisfying the sentence.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open Cardinal Function Set Topology TopologicalSpace Filter PearlTopologyProceedings1
open TopologyByExample.Forcing PerfectNormal

variable {X : Type} [t : TopologicalSpace X] (e : X ↪ ZFSet.{0})

private theorem hausdorff_code :
    HausdorffIn (code e univ) (opensCode e) ↔ T2Space X := by
  simp only [HausdorffIn, opensCode, forall_code, exists_code, mem_code, mem_univ,
    forall_const, mem_ofPred_eq, ne_eq, e.injective.eq_iff]
  constructor
  · intro h
    refine ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨U, hU, V, hV, hx, hy, hd⟩ := h x y hxy
    exact ⟨U, V, hU, hV, hx, hy, disjoint_left.mpr fun z hz hz' ↦ hd z ⟨hz, hz'⟩⟩
  · intro h x y hxy
    obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation hxy
    exact ⟨U, hU, V, hV, hx, hy, fun _ ⟨hz, hz'⟩ ↦ disjoint_left.mp hd hz hz'⟩

/-- An infinite set almost contained in each neighbourhood supplies an
injective convergent sequence by taking any countably infinite subset. -/
theorem converges_code :
    ConvergesIn univ (code e univ) (opensCode e) ↔ HasNontrivialConvergentSequence X := by
  simp only [ConvergesIn, opensCode, mem_univ, true_and, exists_code, forall_code,
    exists_subcode, finite_code, subset_univ, mem_code, mem_ofPred_eq]
  constructor
  · rintro ⟨p, A, ha, h⟩
    let f := Set.Infinite.natEmbedding A ha
    let u : ℕ → X := Subtype.val ∘ f
    have hi : Injective u := Subtype.val_injective.comp f.injective
    refine ⟨⟨u, p, hi, tendsto_nhds.mpr fun U hU hp ↦ ?_⟩⟩
    obtain ⟨F, -, hf, hF⟩ := h U hU hp
    rw [← Nat.cofinite_eq_atTop]
    exact (hf.preimage hi.injOn).subset fun n hn ↦
      (hF _ (f n).property).resolve_left hn
  · rintro ⟨⟨u, p, hi, ht⟩⟩
    refine ⟨p, range u, infinite_range_of_injective hi, fun U hU hp ↦ ?_⟩
    have hf : (u ⁻¹' U)ᶜ.Finite := by
      change u ⁻¹' U ∈ cofinite
      rw [Nat.cofinite_eq_atTop]
      exact tendsto_nhds.mp ht U hU hp
    refine ⟨_, image_subset_range _ _, hf.image u, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact or_iff_not_imp_left.mpr fun hn ↦ ⟨n, hn, rfl⟩

private theorem family_code (D : Set (Set X)) :
    FamilyIn univ (code e univ) (opensCode e) (code (code e) D) ↔ CubeFamily D := by
  simp only [FamilyIn, opensCode, code_subset, exists_code, mem_ofPred_eq, forall_code,
    mem_code, mem_univ, forall_const, true_and, forall_subcode]
  constructor
  · rintro ⟨h, O, ho, hV, hpat⟩
    exact ⟨fun _ hU ↦ h hU, Oᶜ, ho.isClosed_compl, hV, hpat⟩
  · rintro ⟨h, K, hk, hV, hpat⟩
    refine ⟨fun _ hU ↦ h _ hU, Kᶜ, hk.isOpen_compl, ?_⟩
    simpa only [mem_compl_iff, not_not] using And.intro hV hpat

private theorem cube_code (b : Bool) :
    CubeIn univ (code e univ) (opensCode e) (TransitiveModel.powersetIn univ ZFSet.omega) b ↔
      ∃ D : Set (Set X), CubeFamily D ∧ (if b then 𝔠 ≤ #D else ¬ D.Countable) := by
  constructor
  · rintro ⟨D, -, hD, hc⟩
    obtain ⟨A, -, rfl⟩ := decode (code e) hD.1
    refine ⟨A, (family_code e A).mp hD, ?_⟩
    simpa only [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega,
      card_code, countable_code] using hc
  · rintro ⟨D, hD, hc⟩
    refine ⟨_, mem_univ _, (family_code e D).mpr hD, ?_⟩
    simpa only [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega,
      card_code, countable_code] using hc

/-- In the ambient universe the closed first-order sentence expresses exactly
the original trilemma. -/
theorem faithful :
    Satisfies (univ : Set ZFSet.{0}) sentence ↔
      PearlC52CompactContainsBetaNatOrPiCharOrConvSeq := by
  rw [satisfies_sentence, iff_cubeFamilies]
  constructor
  · intro h X tX hc ht hn hs
    let e' := points X
    have hT : IsTopologyIn univ (code e' univ) (opensCode e') :=
      (topology_code e' _).mpr ⟨tX, rfl⟩
    exact (cube_code e' true).mp (h _ (mem_univ _) _ (mem_univ _) hT
      ((compact_code e').mpr hc) ((hausdorff_code e').mpr ht)
      (mt (converges_code e').mp hn) ((cube_code e' false).mpr hs))
  · intro h X _ T _ hT hc ht hn hs
    obtain ⟨Y, _, f, rfl, rfl⟩ := decode_space hT
    exact (cube_code f true).mpr (h Y ((compact_code f).mp hc) ((hausdorff_code f).mp ht)
      (mt (converges_code f).mpr hn) ((cube_code f false).mp hs))

/-- The CH model satisfies the cube-image sentence. Its equivalence to the
trilemma is established in the ambient universe by `faithful`, using
Šapirovskiĭ's mapping theorem and its converse. -/
def consistent : ConsistentWithZFC PearlC52CompactContainsBetaNatOrPiCharOrConvSeq where
  sentence := sentence
  isSentence := sentence_closed
  faithful := faithful
  model := model

/-- The library's ZFC calculus cannot refute the cube-image sentence. -/
theorem not_provable_not : ¬ Provable zfcTheory (.not sentence) :=
  consistent.not_provable_not

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end
end _Consolidated_040

-- Source: PseudoArcExtension/Swaps.lean
section _Consolidated_041


/-!
# Interchanging points by extending a subcontinuum homeomorphism

Let K be the smallest subcontinuum containing two distinct points in the
same composant. Within K the two points lie in different composants.
Apply the extension theorem first to two singletons in K, then to K itself.
The latter extension can fix any specified point outside the composant.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set Topology TopologicalSpace PolishSpaces PseudoArcChains

noncomputable section

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X] [Nontrivial X]

omit [CompactSpace X] [ConnectedSpace X] [Nontrivial X] in
/-- Restricting to a subcontinuum preserves the existence of fine taut chains. -/
theorem FineChains.restrict (hf : FineChains X) {K : Set X} (hk : IsConnected K) :
    FineChains K := by
  intro ε hε
  obtain ⟨C, hcov, ht, hm⟩ := hf ε hε
  exact subchain hk C hcov ht hm

/-- Points in different composants can be interchanged by matching two singletons
and prescribing the other endpoint. -/
theorem swap_distinct (hNest : HasNestedSubcontinua X) (hf : FineChains X) {p q : X}
    (h : q ∉ composant p) : ∃ g : X ≃ₜ X, g p = q ∧ g q = p := by
  let x : ({p} : Set X) := ⟨p, rfl⟩
  let e := Homeomorph.homeomorphOfUnique ({p} : Set X) ({q} : Set X)
  have he : (e x : X) = q := (e x).property
  have h' : p ∉ composant (e x : X) := by
    rw [he]
    exact fun h' ↦ h (mem_composant_symm h')
  have hne (y : X) : ({y} : Set X) ≠ univ := by
    obtain ⟨z, hz⟩ := exists_ne y
    exact fun h ↦ hz (mem_singleton_iff.mp (h ▸ mem_univ z))
  obtain ⟨g, hg, hgq⟩ := extend_with_endpoint hNest hf
    isCompact_singleton isPreconnected_singleton (hne p)
    isCompact_singleton isPreconnected_singleton (hne q) e x h h'
  exact ⟨g, (hg x).trans he, hgq⟩

/-- A pair in a common composant can be interchanged while fixing a point
outside that composant. -/
theorem swap_with_fixed_point (hNest : HasNestedSubcontinua X) (hf : FineChains X)
    (hi : IndecomposableSpace X) {p q z : X} (h : q ∈ composant p) (hz : z ∉ composant p) :
    ∃ g : X ≃ₜ X, g p = q ∧ g q = p ∧ g z = z := by
  by_cases heq : p = q
  · exact ⟨Homeomorph.refl X, heq, heq.symm, rfl⟩
  obtain ⟨K, hk, hc, hne, hp, hq, hdist⟩ := minimal_pair hNest h
  let x : K := ⟨p, hp⟩
  let y : K := ⟨q, hq⟩
  have hcon : IsConnected K := ⟨⟨p, hp⟩, hc⟩
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let : ConnectedSpace K := isConnected_iff_connectedSpace.mp hcon
  let : Nontrivial K := ⟨x, y, fun hxy ↦ heq (congrArg Subtype.val hxy)⟩
  have hn : HasNestedSubcontinua K :=
    hNest.of_injective continuous_subtypeVal Subtype.val_injective
  obtain ⟨e, hex, hey⟩ := swap_distinct hn (hf.restrict hcon) hdist
  have hz' : z ∉ composant (e x : X) := by
    have he : (e x : X) = q := congrArg Subtype.val hex
    rw [he]
    exact fun hzq ↦ hz (hi.mem_composant_trans h hzq)
  obtain ⟨g, hg, hgz⟩ := extend_with_endpoint hNest hf hk hc hne hk hc hne e x hz hz'
  exact ⟨g, (hg x).trans (congrArg Subtype.val hex),
    (hg y).trans (congrArg Subtype.val hey), hgz⟩

open PseudoArcConstruction FrontierMined

/-- The planar construction provides fine taut covering chains. -/
theorem fineChains_pseudoArc : FineChains Space := by
  intro ε hε
  obtain ⟨C, hm⟩ := exists_stageChain_hasMesh hε
  exact ⟨C.toOpenChain, C.cover, C.taut, hm⟩

/-- TBE-OP-5697. The pseudo-arc is bihomogeneous. -/
theorem pseudoArc_bihomogeneous : PartialMatchPseudoArcHasBihomogeneous := by
  apply PseudoArcSwaps.bihomogeneous_iff_swaps_in_composants.mpr
  intro x y h
  obtain ⟨z, hz⟩ : ∃ z, z ∉ composant x := by
    by_contra! h
    exact pseudoArc_indecomposable.composant_ne_univ x (eq_univ_of_forall h)
  obtain ⟨g, hg, hg', _⟩ := swap_with_fixed_point hasNestedSubcontinua fineChains_pseudoArc
    pseudoArc_indecomposable h hz
  exact ⟨g, hg, hg'⟩

/-- TBE-OP-5586. The countable power of the pseudo-arc is bihomogeneous. -/
theorem countablePower_bihomogeneous : PartialMatchCountablePowerPseudoArcHasBihomogeneous :=
  PseudoArcSwaps.countablePower_bihomogeneous pseudoArc_bihomogeneous

/-- TBE-OP-5382. The pseudo-arc witnesses the Polish existence statement. -/
theorem polish_witness :
    PolishSpacesRowMUA3x029TotallyPathDisconnectedAndBihomogeneousAndNotCountH2ABE74 :=
  PseudoArcSwaps.polish_witness pseudoArc_bihomogeneous

end

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

end
end _Consolidated_041

-- Source: TbeOp0627.lean
section _Consolidated_042

/-!
# A realcompact non-Lindelöf space with Lindelöf function space

Masami Sakai constructed a variable-height subspace of the product of a second-countable
space and the first uncountable ordinal. Finite-tuple approximation by ordinal truncation
yields the Lindelöf property for its pointwise function space. Since the domain is
realcompact, its identity map also realizes its Hewitt realcompactification.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0627

open Topology Set Function

/-- The pointwise function space of Sakai's domain is Lindelöf for any height function. -/
theorem lindelof_cp (φ : ℝ → OmegaOne) : LindelofSpace (CpSpace (SakaiOrdinal.X φ)) := by
  let : Nonempty (SakaiOrdinal.X φ) := ⟨⟨(0, φ 0), le_rfl⟩⟩
  apply CpReflection.lindelof
  intro F
  obtain ⟨r, hr, -, E, hE⟩ := SakaiOrdinal.exists_reflection φ F
  exact ⟨r, hr, E, hE⟩

/-- Negative answer to TBE-OP-0627. -/
theorem disproved : ¬ CpTheoryAndFunctionSpaces.CpLindelofRealcompactImpliesLindelof := by
  intro h
  obtain ⟨φ, hφ⟩ := SakaiOrdinal.exists_height
  have := SakaiOrdinal.realcompact φ
  exact SakaiOrdinal.not_lindelof φ hφ (h _ inferInstance this (lindelof_cp φ))

/-- The same realcompact domain disproves TBE-OP-0841, taking its identity embedding. -/
theorem disproved_hewitt :
    ¬ TkachukCpOpenProblems.CpLindelofImpliesHewittRealcompactificationLindelof := by
  intro h
  apply disproved
  intro X _ hX hR hL
  exact h X X id hX hL hX hR IsEmbedding.id (by simp) (fun f => ⟨f, fun _ => rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0627

end
end _Consolidated_042

-- Source: TbeOp5022.lean
section _Consolidated_043

/-!
# TBE-OP-5022: a CDH, not strongly locally homogeneous space, uncountably many homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x009NotCountableHomeomorphismGroupAndNotStronglHF9ADD9`.
The witness is the either-or space (the sum of the open extension of the discrete reals and a
two-point discrete space): it is $T_0$, countable dense homogeneous and not strongly locally
homogeneous (`TbeOp5020.cdh_eitherOr`, `TbeOp5020.not_slh_eitherOr`), and its homeomorphism group
is uncountable (`TbeOp5599.disproved`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5022

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5022 holds, witnessed by the either-or space. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x009NotCountableHomeomorphismGroupAndNotStronglHF9ADD9 :=
  ⟨_, inferInstance, TbeOp5020.cdh_eitherOr, TbeOp5599.disproved, TbeOp5020.not_slh_eitherOr,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5022

end
end _Consolidated_043

-- Source: OrbitReuse.lean
section _Consolidated_044

/-!
# Homogeneity and homeomorphism group examples

We combine facts about specific spaces from earlier solutions with product
transfer theorems. The cofinite factor obstructs Hausdorffness, and the discrete
factor obstructs connectedness and the homeomorphism fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.OrbitReuse

open HomeoGroups PolishSpaces FrontierMined

private theorem disconnected (Y : Type) [TopologicalSpace Y] [Nonempty Y] :
    ¬PreconnectedSpace (ℕ × Y) := by
  intro h
  have : PreconnectedSpace ℕ := preconnectedSpace_of_prod_left (Y := Y)
  exact not_subsingleton ℕ subsingleton_of_preconnected_totallyDisconnected

private theorem noFixed (Y : Type) [TopologicalSpace Y] :
    ¬HomeomorphismFixedPointProperty (ℕ × Y) := by
  intro h
  have : HomeomorphismFixedPointProperty ℕ := (prod_hfpp_reflects (X := ℕ) (Y := Y)).1
  exact not_subsingleton ℕ discrete_hfpp_subsingleton

private theorem notHausdorff (X : Type) [TopologicalSpace X] [Nonempty X] :
    ¬T2Space (X × CofiniteTopology ℕ) :=
  fun h ↦ CofiniteNat.not_t2Space (t2Space_prod_iff.mp h).2

private theorem cofiniteProd : BihomogeneousSpace (ℕ × CofiniteTopology ℕ) := by
  have : StronglyTwoHomogeneousSpace ℕ := discrete_stronglyTwoHomogeneous
  have : StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := cofiniteNat_stronglyTwoHomogeneous
  have : BihomogeneousSpace ℕ := stronglyTwoHomogeneous_bihomogeneous
  have : BihomogeneousSpace (CofiniteTopology ℕ) := stronglyTwoHomogeneous_bihomogeneous
  exact prod_bihomogeneous

private theorem notTwo : ¬StronglyTwoHomogeneousSpace (ℕ × CofiniteTopology ℕ) := by
  intro h
  have := stronglyTwoHomogeneous_not_connected_totallySeparated (disconnected (CofiniteTopology ℕ))
  exact notHausdorff ℕ inferInstance

private theorem longNotMetric : ¬MetrizableSpace LongLine := by
  intro h
  let := pseudoMetrizableSpaceUniformity LongLine
  have := pseudoMetrizableSpaceUniformity_countably_generated LongLine
  exact LongLine.not_compactSpace (compactSpace_iff_seqCompactSpace.mpr inferInstance)

private theorem rayNotTwo : ¬StronglyTwoHomogeneousSpace OpenLongRay :=
  fun _ ↦ SpaceProperties.OpenLongRayHomeo.not_bihomogeneous_openLongRay
    stronglyTwoHomogeneous_bihomogeneous

private theorem fewOrbits : FinitelyManyOrbitsSpace (ℕ × Prop) := by
  have : StronglyTwoHomogeneousSpace ℕ := discrete_stronglyTwoHomogeneous
  have : BihomogeneousSpace ℕ := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace ℕ := bihomogeneous_homogeneous
  have : FinitelyManyOrbitsSpace ℕ := homogeneous_finitelyManyOrbits
  have : FinitelyManyOrbitsSpace Prop := finite_finitelyManyOrbits
  exact prod_finitelyManyOrbits

private theorem cubeFixed : HomeomorphismFixedPointProperty (ℕ → unitInterval) := by
  have := fixedPointProperty_hilbertCube
  exact fixedPointProperty_hfpp

public section

/-- TBE-OP-5026. A countable sum of cofinite spaces. -/
theorem op5026 :
    HomeomorphismGroupsRowMUA3x013BihomogeneousAndNotStrongly2HomogeneousAndNH07069E := by
  exact ⟨ℕ × CofiniteTopology ℕ, inferInstance, fun _ ↦ notHausdorff ℕ t0_admitsGroup_t2,
    cofiniteProd, notTwo, inferInstance⟩

/-- TBE-OP-5028. The open long ray is strongly locally homogeneous and nonmetrizable. -/
theorem op5028 :
    HomeomorphismGroupsRowMUA3x015StronglyLocallyHomogeneousAndT2AndNotMetrizable := by
  exact ⟨OpenLongRay, inferInstance,
    fun _ ↦ OpenLongRay.not_paracompactSpace paracompactSpace_of_pseudoMetrizableSpace,
    TbeOp5689.proved, inferInstance, inferInstance⟩

open Spaces.CompactT1NonCompactOpenHomeoSpace in
/-- TBE-OP-5030. The compact example with discontinuous inversion has a nonopen orbit. -/
theorem op5030 :
    HomeomorphismGroupsRowMUA3x017NotCompactOpenHomeoGroupAndNotStronglyLocalHC95CF8 := by
  exact ⟨Point, inferInstance, inversion_fails, fun _ ↦ TbeOp5569.disproved slh_openOrbits,
    inferInstance, inferInstance⟩

/-- TBE-OP-5041. A disconnected bihomogeneous space with no compatible group. -/
theorem op5041 :
    HomeomorphismGroupsRowMUA3x028BihomogeneousAndNotAdmitsTopologicalGroupStH93F7CA := by
  exact ⟨ℕ × CofiniteTopology ℕ, inferInstance, fun _ ↦ notHausdorff ℕ t0_admitsGroup_t2,
    cofiniteProd, disconnected _, inferInstance⟩

/-- TBE-OP-5044. A non-Hausdorff product separates two homogeneity conditions. -/
theorem op5044 :
    HomeomorphismGroupsRowMUA3x031BihomogeneousAndNotStrongly2HomogeneousAndNH048B5E := by
  exact ⟨ℕ × CofiniteTopology ℕ, inferInstance, cofiniteProd,
    fun _ ↦ notHausdorff ℕ inferInstance, notTwo, inferInstance⟩

/-- TBE-OP-5045. The long line is strongly 2-homogeneous and nonmetrizable. -/
theorem op5045 :
    HomeomorphismGroupsRowMUA3x032Strongly2HomogeneousAndT2AndNotMetrizable := by
  exact ⟨LongLine, inferInstance, longNotMetric, TbeOp5650.proved, inferInstance, inferInstance⟩

open Spaces.CompactT1NonCompactOpenHomeoSpace in
/-- TBE-OP-5056. Homeomorphisms fix the apex of the compact example. -/
theorem op5056 :
    HomeomorphismGroupsRowMUA3x043NotCompactOpenHomeoGroupAndHomeomorphismFixHAC9257 := by
  exact ⟨Point, inferInstance, inversion_fails, TbeOp5568.proved, inferInstance, inferInstance⟩

/-- TBE-OP-5058. Countably many copies of a convergent sequence. -/
theorem op5058 :
    HomeomorphismGroupsRowMUA3x045NotCompactOpenHomeoGroupAndNotOpenOrbitsAndHC30900 := by
  exact ⟨ℕ × OnePoint ℕ, inferInstance, SpaceProperties.NatProdOpcHomeo.not_compactOpenHomeoGroup,
    noFixed _, TbeOp5591.disproved, inferInstance⟩

/-- TBE-OP-5077. Apply the compact-open criterion to the open long ray. -/
theorem op5077 :
    HomeomorphismGroupsRowMUA4x064CompactOpenHomeoGroupAndNotStrongly2HomogenHE19E47 := by
  have := OpenLongRay.locallyInjectivelyPathConnectedSpace
  exact ⟨OpenLongRay, inferInstance, locallyCompact_locallyConnected_t2_compactOpenHomeoGroup,
    inferInstance, rayNotTwo, TbeOp5689.proved, inferInstance⟩

/-- TBE-OP-5083. The Hilbert cube has uncountably many homeomorphisms. -/
theorem op5083 :
    HomeomorphismGroupsRowMUA3x070NotCountableHomeomorphismGroupAndStrongly2HH2D3268 := by
  refine ⟨ℕ → unitInterval, inferInstance, ?_, cubeFixed, TbeOp5631.proved, inferInstance⟩
  intro h
  have : StronglyTwoHomogeneousSpace (ℕ → unitInterval) := TbeOp5631.proved
  have : BihomogeneousSpace (ℕ → unitInterval) := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace (ℕ → unitInterval) := bihomogeneous_homogeneous
  have : Finite (ℕ → unitInterval) := compact_t2_homogeneous_countableHomeo_finite
  exact not_finite (ℕ → unitInterval)

/-- TBE-OP-5085. A supported homeomorphism missing a whole horizontal
section cannot change any real coordinate, by constancy on cofinite fibres. -/
theorem op5085 :
    HomeomorphismGroupsRowMUA3x072BihomogeneousAndNotStronglyLocallyHomogeneoHF8B5A3 := by
  have : StronglyTwoHomogeneousSpace ℝ := real_stronglyTwoHomogeneous
  have : StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := cofiniteNat_stronglyTwoHomogeneous
  have : BihomogeneousSpace ℝ := stronglyTwoHomogeneous_bihomogeneous
  have : BihomogeneousSpace (CofiniteTopology ℕ) := stronglyTwoHomogeneous_bihomogeneous
  refine ⟨ℝ × CofiniteTopology ℕ, inferInstance, fun _ ↦ notHausdorff ℝ t0_admitsGroup_t2,
    prod_bihomogeneous, ?_, inferInstance⟩
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne (CofiniteTopology ℕ)
  obtain ⟨U, ho, hu, hs, ht⟩ := h.out (0, a) (Prod.snd ⁻¹' {b}ᶜ)
    (isClosed_singleton.isOpen_compl.preimage continuous_snd) hab
  have he : (fun x : ℝ ↦ (x, a)) ⁻¹' U = {0} := by
    ext x
    constructor
    · intro hx
      obtain ⟨e, he, hf⟩ := ht (x, a) hx (0, a) hu
      have hb := hf (x, b) (fun hxb ↦ hs hxb rfl)
      have eq := CofiniteNat.eq_of_continuous
        (f := fun y ↦ (e (x, y)).1)
        (continuous_fst.comp (e.continuous.comp (continuous_const.prodMk continuous_id))) b a
      rw [he, hb] at eq
      exact eq
    · rintro rfl
      exact hu
  have ho' := ho.preimage (show Continuous (fun x : ℝ ↦ (x, a)) from
    continuous_id.prodMk continuous_const)
  rw [he] at ho'
  have hc : IsClopen ({0} : Set ℝ) := ⟨isClosed_singleton, ho'⟩
  have h1 : (1 : ℝ) ∈ ({0} : Set ℝ) := hc.eq_univ (Set.singleton_nonempty _) ▸ trivial
  exact one_ne_zero h1

/-- TBE-OP-5086. The open long ray is not strongly 2-homogeneous. -/
theorem op5086 :
    HomeomorphismGroupsRowMUA4x073NotStrongly2HomogeneousAndStronglyLocallyHoH4CA8ED := by
  exact ⟨OpenLongRay, inferInstance, inferInstance, rayNotTwo, TbeOp5689.proved,
    inferInstance, inferInstance⟩

/-- TBE-OP-5093. Countably many copies of the Sierpiński space have finitely many orbits. -/
theorem op5093 :
    HomeomorphismGroupsRowMUA4x080FinitelyManyOrbitsAndNotOpenOrbitsAndNotHomH33B117 := by
  exact ⟨ℕ × Prop, inferInstance, disconnected _, fewOrbits, noFixed _,
    TbeOp5590.disproved, inferInstance⟩

/-- TBE-OP-5100. First countability rules out a compatible group on the long line. -/
theorem op5100 :
    HomeomorphismGroupsRowMUA4x087CompactOpenHomeoGroupAndStrongly2HomogeneouHAB93C1 := by
  have := LongLine.locallyInjectivelyPathConnectedSpace
  exact ⟨LongLine, inferInstance, fun _ ↦ longNotMetric firstCountable_t0_admitsGroup_metrizable,
    LongLine.not_compactSpace, locallyCompact_locallyConnected_t2_compactOpenHomeoGroup,
    TbeOp5650.proved, inferInstance⟩

/-- TBE-OP-5101. The real direct sum witnesses failure of the compact-open condition. -/
theorem op5101 :
    HomeomorphismGroupsRowMUA3x088NotCompactOpenHomeoGroupAndT2AndNotMetrizable := by
  exact ⟨RealDirectSum, inferInstance, RealDirectSum.not_compactOpenHomeoGroup,
    TbeOp5708.disproved, inferInstance, inferInstance⟩

/-- TBE-OP-5108. The nonopen orbit in the sum precludes strong local homogeneity. -/
theorem op5108 :
    HomeomorphismGroupsRowMUA4x095FinitelyManyOrbitsAndNotHomeomorphismFixedPHA08CB4 := by
  exact ⟨ℕ × Prop, inferInstance, disconnected _, fewOrbits, noFixed _,
    fun _ ↦ TbeOp5590.disproved slh_openOrbits, inferInstance⟩

/-- TBE-OP-5113. Use the countable power of the real line. -/
theorem op5113 :
    HomeomorphismGroupsRowMUA4x100NotCompactOpenHomeoGroupAndNotUniquelyHomogH848AE1 := by
  exact ⟨ℕ → ℝ, inferInstance, realPower_not_compactOpenHomeoGroup, inferInstance, inferInstance,
    inferInstance, TbeOp5716.disproved⟩

open Spaces.RationalAffinePlaneCoLineSpace in
/-- TBE-OP-5117. The rational affine plane with the co-line topology. -/
theorem op5117 :
    HomeomorphismGroupsRowMUA3x104NotTorsionHomeomorphismGroupAndStrongly2HomH4DBD1B := by
  have := t1Space
  exact ⟨Space, inferInstance, stronglyTwoHomogeneousSpace,
    not_stronglyLocallyHomogeneousSpace, inferInstance, TbeOp5702.disproved⟩

/-- TBE-OP-5118. The Hilbert cube has a nonabelian homeomorphism group. -/
theorem op5118 :
    HomeomorphismGroupsRowMUA3x105NotAbelianHomeomorphismGroupAndStrongly2HomHE677D2 := by
  refine ⟨ℕ → unitInterval, inferInstance, ?_, cubeFixed, TbeOp5631.proved, inferInstance⟩
  intro h
  have : StronglyTwoHomogeneousSpace (ℕ → unitInterval) := TbeOp5631.proved
  have : DiscreteTopology (ℕ → unitInterval) := stronglyTwoHomogeneous_abelian_t0_discrete
  have := cubeFixed
  exact not_subsingleton (ℕ → unitInterval) discrete_hfpp_subsingleton

end

end TopologyByExample.OpenProblems.Solutions.OrbitReuse

end _Consolidated_044

-- Source: FixedPointWedges.lean
section _Consolidated_045

/-!
# Eight Polish witnesses from a single closed-point wedge

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.FixedPointWedges

open PolishSpaces FrontierMined
open Spaces.TopologistsSineCurveChain
open Spaces.CountableMetricHedgehog (Hedgehog)

/-- Resolution of TBE-OP-5638. -/
theorem op5638 : PartialMatchIrrationalCoordinatePlaneHasDimAtMostOne :=
  Sweep29FIrrationalPlane.dimAtMostOne

/-- Resolution of TBE-OP-5639. -/
theorem op5639 : PartialMatchIrrationalCoordinatePlaneHasFiniteDimensional :=
  Sweep29FIrrationalPlane.finiteDimensional

/-- Resolution of TBE-OP-5776. -/
theorem op5776 : ¬ PartialMatchTopologistsSineCurveChainHasPathConnected :=
  not_pathPreconnectedSpace

/-- Resolution of TBE-OP-5771. -/
theorem op5771 : ¬ PartialMatchTopologistsSineCurveChainHasContractible :=
  fun (_ : ContractibleSpace Space) ↦ not_pathPreconnectedSpace contractible_pathPreconnected

private theorem connected : PreconnectedSpace Space := by
  let := fixedPoint
  exact fixedPointProperty_preconnected

/-- Resolution of TBE-OP-5389. -/
theorem op5389 : PolishSpacesRowMUA4x036ConnectedAndNotContractibleAndNotCompactAndLocallyCompact :=
  ⟨Space, inferInstance, not_compact, inferInstance, connected, op5771, inferInstance,
    separableSpace⟩

/-- Resolution of TBE-OP-5445. -/
theorem op5445 : PolishSpacesRowMUA4x094ConnectedAndNotPathConnectedAndNotCompactAndLocallHCC537D :=
  ⟨Space, inferInstance, not_compact, inferInstance, connected, inferInstance,
    not_pathPreconnectedSpace, separableSpace⟩

private abbrev Cube := ℕ → unitInterval
private abbrev Core := ClosedPointWedge Space Cube
private abbrev Bouquet := ClosedPointWedge Core Hedgehog

private structure Profile (X : Type) [TopologicalSpace X] : Prop where
  complete : IsCompletelyMetrizableSpace X
  sep : SeparableSpace X
  fpp : FixedPointProperty X
  noLocal : ¬ LocallyCompactSpace X
  noPath : ¬ PathPreconnectedSpace X
  noLC : ¬ LocallyConnectedSpace X
  noCount : ¬ CountableDimensionalSpace X
  noDisp : ¬ HasCountableDispersionSet X
  noBi : ¬ BihomogeneousSpace X

-- Each summand contributes a different obstruction, preserved by the two wedges.
private theorem profile : Profile Bouquet := by
  let := separableSpace
  let := fixedPoint
  let : Nonempty Space := nonempty_of_fixedPointProperty
  let : HasClosedPoint Space := hasClosedPoint_of_t1Space
  let : HasClosedPoint Cube := hasClosedPoint_of_t1Space
  let : HasClosedPoint Core := ClosedPointWedge.hasClosedPoint
  let := Spaces.CountableMetricHedgehog.isCompletelyMetrizableSpace
  let := Spaces.CountableMetricHedgehog.separable
  let := Spaces.CountableMetricHedgehog.fpp
  let : Nonempty Hedgehog := nonempty_of_fixedPointProperty
  let : HasClosedPoint Hedgehog := hasClosedPoint_of_t1Space
  let : IsCompletelyMetrizableSpace Bouquet :=
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.mpr
      ⟨ClosedPointWedge.isCompletelyMetrizableSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
        inferInstance⟩
  let : SeparableSpace Bouquet := ClosedPointWedge.separableSpace_iff.mpr
    ⟨ClosedPointWedge.separableSpace_iff.mpr ⟨inferInstance, inferInstance⟩, inferInstance⟩
  let : SigmaCompactSpace Bouquet := ClosedPointWedge.sigmaCompactSpace_iff.mpr
    ⟨ClosedPointWedge.sigmaCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
      Spaces.CountableMetricHedgehog.sigmaCompactSpace⟩
  have hn : ¬ LocallyCompactSpace Bouquet := by
    intro h
    let : WeaklyLocallyCompactSpace Hedgehog :=
      (ClosedPointWedge.weaklyLocallyCompactSpace_iff.mp
        (inferInstance : WeaklyLocallyCompactSpace Bouquet)).2
    exact HedgehogSweep.not_locallyCompact inferInstance
  refine ⟨inferInstance, inferInstance, wedge_fixedPointProperty_iff.mpr
    ⟨wedge_fixedPointProperty_iff.mpr ⟨fixedPoint, fixedPointProperty_hilbertCube⟩,
      inferInstance⟩, hn, ?_, ?_, ?_, ?_, ?_⟩
  · intro h
    exact not_pathPreconnectedSpace (ClosedPointWedge.pathPreconnectedSpace_iff.mp
      (ClosedPointWedge.pathPreconnectedSpace_iff.mp h).1).1
  · intro h
    let := (ClosedPointWedge.locallyConnectedSpace_iff.mp
      (ClosedPointWedge.locallyConnectedSpace_iff.mp h).1).1
    exact not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
      not_compact fixedPoint
  · intro h
    let : CountableDimensionalSpace Cube := (wedge_countableDimensional_iff.mp
      (wedge_countableDimensional_iff.mp h).1).2
    exact not_weaklyInfiniteDimensionalSpace_hilbertCube
      countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  · intro h
    exact hilbertCube_not_hasCountableDispersionSet (wedge_hasCountableDispersionSet_iff.mp
      (wedge_hasCountableDispersionSet_iff.mp h).1).2
  · intro h
    let : HomogeneousSpace Bouquet := bihomogeneous_homogeneous
    exact hn homogeneous_sigmaCompact_t2_baire_locallyCompact

private theorem noContract : ¬ ContractibleSpace Bouquet :=
  fun _ ↦ profile.noPath contractible_pathPreconnected

private theorem noFinite : ¬ FiniteDimensionalSpace Bouquet := by
  intro h
  let := profile.complete
  let := profile.sep
  exact profile.noCount finiteDimensional_secondCountable_regular_countableDimensional

private theorem noOne : ¬ DimAtMostOneSpace Bouquet :=
  fun _ ↦ noFinite dimAtMostOne_finiteDimensional

/-- Resolution of TBE-OP-5364. -/
theorem op5364 : PolishSpacesRowMUA3x009NotHasCountableDispersionSetAndFixedPointPropertyAHF557BD :=
  ⟨Bouquet, inferInstance,
    (fun _ ↦ by let := profile.complete; exact profile.noLocal inferInstance),
    profile.complete, profile.fpp, profile.noDisp,
    profile.sep⟩

/-- Resolution of TBE-OP-5373. -/
theorem op5373 : PolishSpacesRowMUA3x018NotLocallyConnectedAndFixedPointPropertyAndNotDimAH9C2BD5 :=
  ⟨Bouquet, inferInstance,
    profile.complete, noOne, profile.fpp, profile.noLC,
    profile.sep⟩

/-- Resolution of TBE-OP-5421. -/
theorem op5421 : PolishSpacesRowMUA3x069NotContractibleAndFixedPointPropertyAndNotFiniteDiH6C066C :=
  ⟨Bouquet, inferInstance,
    profile.complete, noContract, noFinite, profile.fpp,
    profile.sep⟩

/-- Resolution of TBE-OP-5480. -/
theorem op5480 : PolishSpacesRowMUA3x129NotContractibleAndFixedPointPropertyAndNotCountablHD924BE :=
  ⟨Bouquet, inferInstance,
    profile.complete, noContract, profile.noCount, profile.fpp,
    profile.sep⟩

/-- Resolution of TBE-OP-5481. -/
theorem op5481 : PolishSpacesRowMUA3x130NotHasCountableDispersionSetAndFixedPointPropertyAH3369A1 :=
  ⟨Bouquet, inferInstance,
    profile.complete, profile.fpp, profile.noDisp, profile.noLocal,
    profile.sep⟩

/-- Resolution of TBE-OP-5505. -/
theorem op5505 : PolishSpacesRowMUA4x154NotContractibleAndFixedPointPropertyAndNotBihomogeH1D646B :=
  ⟨Bouquet, inferInstance,
    profile.noBi, profile.complete, noContract, noOne, profile.fpp,
    profile.sep⟩

/-- Resolution of TBE-OP-5512. -/
theorem op5512 : PolishSpacesRowMUA3x161NotPathConnectedAndFixedPointPropertyAndNotDimAtMostOne :=
  ⟨Bouquet, inferInstance,
    profile.complete, noOne, profile.fpp, profile.noPath,
    profile.sep⟩

/-- Resolution of TBE-OP-5513. -/
theorem op5513 : PolishSpacesRowMUA3x162NotLocallyConnectedAndFixedPointPropertyAndNotFiniHA117B4 :=
  ⟨Bouquet, inferInstance,
    profile.complete, noFinite, profile.fpp, profile.noLC,
    profile.sep⟩

end TopologyByExample.OpenProblems.Solutions.FixedPointWedges

end
end _Consolidated_045

-- Source: TbeOp0336/Separate.lean
section _Consolidated_046

/-!
# Uniform separation over the minimal image

Lift a component outside the Baire patch through both points of a fiber.
The two lifts reach separated points over the patch, so they cannot both
meet a clopen neighborhood avoiding such pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua

variable {X Y : Type} [MetricSpace X] [CompactSpace X]
    [TopologicalSpace Y] [T2Space Y] {f : X → Y} {K : Set Y}

private theorem good_cell (hf : Continuous f) (hk : Reduced f K)
    {L : Set Y} (hl : IsClosed L) (hs : L ⊆ K) (hne : L ≠ K)
    (ε : ℝ) (he : 0 < ε) (a : f ⁻¹' L) :
    ∃ U : Set (f ⁻¹' L), IsClopen U ∧ a ∈ U ∧
      ∀ x ∈ U, ∀ y ∈ U, f x.val = f y.val → dist x.val y.val < ε := by
  let E := f ⁻¹' L
  let := isCompact_iff_compactSpace.mp (hl.preimage hf).isCompact
  let R : Set (E × E) := {w | f w.1.val = f w.2.val} ∩ {w | ε ≤ dist w.1.val w.2.val}
  have hc : Continuous (fun x : E => f x.val) := hf.comp continuous_subtypeVal
  have hr : IsClosed R := (isClosed_eq (hc.comp continuous_fst) (hc.comp continuous_snd)).inter
    (isClosed_le continuous_const continuous_dist)
  have aux (x : E) (hx : x ∈ connectedComponent a) (y : E)
      (hy : y ∈ connectedComponent a) : (x, y) ∉ R := by
    rintro ⟨hxy, hdist⟩
    let H := Subtype.val '' connectedComponent a
    have hsub : f '' H ⊆ L := by
      rintro _ ⟨_, ⟨z, _, rfl⟩, rfl⟩
      exact z.property
    have hi := hk.inj H (isClosed_connectedComponent.isCompact.image continuous_subtypeVal)
      (isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
      (hsub.trans hs) (fun e => hne (Subset.antisymm hs (e ▸ hsub)))
    exact (dist_pos.mp (he.trans_le hdist))
      (hi (mem_image_of_mem _ hx) (mem_image_of_mem _ hy) hxy)
  obtain ⟨U, hu, hau, hU⟩ := clopen_square hr a aux
  exact ⟨U, hu, hau, fun x hx y hy hxy =>
    lt_of_not_ge fun hd => hU x hx y hy ⟨hxy, hd⟩⟩

private theorem lift_in_cell [CompactSpace Y] (hn : HasNestedSubcontinua Y)
    (hf : Continuous f) (h : IsExactlyKToOne 2 f) (hk : Reduced f K)
    {L : Set Y} (hl : IsClosed L) (hs : L ⊆ K) {U : Set (f ⁻¹' L)} (hu : IsClopen U)
    {a : f ⁻¹' L} (ha : a ∈ U) {z : Y} (hz : z ∈ connectedComponentIn L (f a.val)) :
    ∃ x ∈ U, f x.val = z ∧ x.val ∈ connectedComponentIn (f ⁻¹' L) a.val := by
  have hp : f a.val ∈ L := a.property
  have hcc : IsCompact (connectedComponentIn L (f a.val)) := by
    rw [connectedComponentIn_eq_image hp]
    let := isCompact_iff_compactSpace.mp hl.isCompact
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  have hsub := connectedComponentIn_subset L (f a.val)
  have honto : connectedComponentIn L (f a.val) ⊆ f '' univ := by
    intro y _
    obtain ⟨x, _, _, hx, _⟩ := pair h y
    exact ⟨x, mem_univ _, hx⟩
  obtain ⟨H, _, _, hch, hah, he⟩ := TierS.Op0088.lift_through hn hf
    (hk.closed.preimage hf) hk.pre.2 (show connectedComponentIn L (f a.val) ⊆ f '' (f ⁻¹' K)
      from fun y hy => by
        obtain ⟨x, _, hxy⟩ := honto hy
        exact ⟨x, show f x ∈ K from hxy.symm ▸ hs (hsub hy), hxy⟩)
    hcc isPreconnected_connectedComponentIn (hs hp) (mem_connectedComponentIn hp)
  have hH : H ⊆ f ⁻¹' L := image_subset_iff.mp (he.subset.trans hsub)
  obtain ⟨x, hx, ex⟩ := (show z ∈ f '' H from he.symm ▸ hz)
  have hx' := hch.subset_connectedComponentIn hah hH hx
  refine ⟨⟨x, hH hx⟩, ?_, ex, hx'⟩
  rw [connectedComponentIn_eq_image (show a.val ∈ f ⁻¹' L from a.property)] at hx'
  obtain ⟨u, hum, rfl⟩ := hx'
  exact isPreconnected_connectedComponent.subset_isClopen hu
    ⟨a, mem_connectedComponent, ha⟩ hum

private theorem inj_cell [CompactSpace Y] (hn : HasNestedSubcontinua Y) (hf : Continuous f)
    (h : IsExactlyKToOne 2 f) (hk : Reduced f K) {W : Set Y} (hw : IsOpen W)
    (hwk : (K ∩ W).Nonempty) {ε : ℝ} (hg : ∀ z ∈ K ∩ closure W, Gap f ε z)
    {U : Set (f ⁻¹' (K \ W))} (hu : IsClopen U)
    (hU : ∀ x ∈ U, ∀ y ∈ U, f x.val = f y.val → dist x.val y.val < ε) :
    InjOn (fun a => f a.val) U := by
  intro a ha b hb he
  change f a.val = f b.val at he
  have hl := hk.closed.sdiff hw
  have hs : K \ W ⊆ K := sdiff_subset
  have hne : K \ W ≠ K := by
    obtain ⟨w, hkw, hww⟩ := hwk
    exact fun e => (show w ∈ K \ W from e.symm ▸ hkw).2 hww
  obtain ⟨z, hz, hz'⟩ := connectedComponentIn_diff_inter_closure_nonempty hk.conn.2
    hk.closed.isCompact hw hwk (show f a.val ∈ K \ W from a.property)
  have hzk := hs (connectedComponentIn_subset _ _ hz)
  obtain ⟨x, hx, ex, hxa⟩ := lift_in_cell hn hf h hk hl hs hu ha hz
  obtain ⟨y, hy, ey, hyb⟩ := lift_in_cell hn hf h hk hl hs hu hb (he ▸ hz)
  have hxy : x.val = y.val := by
    by_contra hne'
    exact (hU x hx y hy (ex.trans ey.symm)).not_ge (hg z ⟨hzk, hz'⟩ _ _ ex ey hne')
  let H := connectedComponentIn (f ⁻¹' (K \ W)) a.val
  have hsub : f '' H ⊆ K \ W := image_subset_iff.mpr (connectedComponentIn_subset _ _)
  have hc : IsCompact H := by
    unfold H
    rw [connectedComponentIn_eq_image a.property]
    let := isCompact_iff_compactSpace.mp (hl.preimage hf).isCompact
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  have hb' : b.val ∈ H := by
    have hh : x.val ∈ connectedComponentIn (f ⁻¹' (K \ W)) b.val := hxy.symm ▸ hyb
    rw [show H = connectedComponentIn (f ⁻¹' (K \ W)) x.val from
      connectedComponentIn_eq hxa]
    rw [← connectedComponentIn_eq hh]
    exact mem_connectedComponentIn b.property
  exact Subtype.ext (hk.inj H hc isPreconnected_connectedComponentIn
    (hsub.trans hs) (fun e => hne (Subset.antisymm hs (e ▸ hsub)))
    (mem_connectedComponentIn a.property) hb' he)

/-- Distinct members of each fiber over the minimal image have a common
positive lower bound on their distance. -/
theorem separated [CompactSpace Y] (hn : HasNestedSubcontinua Y)
    (hf : Continuous f) (h : IsExactlyKToOne 2 f) (hk : Reduced f K) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ z ∈ K, Gap f ρ z := by
  obtain ⟨ε, V, W, he, hv, hw, hkw, hs, hg⟩ := patch hf h hk
  have hg' : ∀ z ∈ K ∩ closure W, Gap f ε z :=
    fun z hz => hg z ⟨hz.1, hs hz.2⟩
  have hne : K \ W ≠ K := by
    obtain ⟨w, hkw', hww⟩ := hkw
    exact fun e => (show w ∈ K \ W from e.symm ▸ hkw').2 hww
  have aux (a : f ⁻¹' K) : ∃ U : Set X, IsOpen U ∧ a.val ∈ U ∧ InjOn f (U ∩ f ⁻¹' K) := by
    by_cases hV : f a.val ∈ V
    · refine ⟨ball a.val (ε / 2) ∩ f ⁻¹' V, isOpen_ball.inter (hv.preimage hf),
        ⟨mem_ball_self (by positivity), hV⟩, ?_⟩
      intro x hx y hy hxy
      by_contra heq
      have hd := hg (f x) ⟨hx.2, hx.1.2⟩ x y rfl hxy.symm heq
      linarith [dist_triangle_right x y a.val, mem_ball.mp hx.1.1, mem_ball.mp hy.1.1]
    have hcl : f a.val ∉ closure W := fun ht => hV (hs ht)
    let b : f ⁻¹' (K \ W) := ⟨a.val, a.property, fun ht => hcl (subset_closure ht)⟩
    obtain ⟨U, hu, hb, hU⟩ := good_cell hf hk (hk.closed.sdiff hw) sdiff_subset hne ε he b
    have hi := inj_cell hn hf h hk hw hkw hg' hu hU
    obtain ⟨O, ho, hO⟩ := isOpen_induced_iff.mp hu.2
    rw [← hO] at hi hb
    refine ⟨O ∩ f ⁻¹' (closure W)ᶜ, ho.inter (isClosed_closure.isOpen_compl.preimage hf),
      ⟨hb, hcl⟩, ?_⟩
    intro x hx y hy hxy
    let u : f ⁻¹' (K \ W) := ⟨x, hx.2, fun ht => hx.1.2 (subset_closure ht)⟩
    let v : f ⁻¹' (K \ W) := ⟨y, hy.2, fun ht => hy.1.2 (subset_closure ht)⟩
    exact congrArg Subtype.val (hi (x₁ := u) (x₂ := v) hx.1.1 hy.1.1 hxy)
  choose U hu ha hi using aux
  have cov : f ⁻¹' K ⊆ ⋃ a, U a := fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, ha _⟩
  obtain ⟨ρ, hr, hρ⟩ := lebesgue_number_lemma_of_metric
    (hk.closed.preimage hf).isCompact hu cov
  refine ⟨ρ, hr, ?_⟩
  intro z hz x y hx hy hne'
  subst z
  obtain ⟨a, hsub⟩ := hρ x hz
  by_contra! hlt
  exact hne' (hi a ⟨hsub (mem_ball_self hr), hz⟩
    ⟨hsub (mem_ball.mpr (by rwa [dist_comm])), show f y ∈ K from hy.symm ▸ hz⟩ hy.symm)

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end
end _Consolidated_046

-- Source: TbeOp0201/Bridge.lean
section _Consolidated_047

/-!
# From trees of lists to the statements of the problems

The main argument works with trees of finite sequences represented as lists. The two catalogue
statements of Hrušák's problem instead describe a tree by a family `T n` of functions
`Fin n → ℕ`, one family for each length, and one of them does not require closure under initial
segments. This file translates between the two presentations: a family `T` determines the set of
lists `List.ofFn t` with `t ∈ T n`, and the nodes all of whose initial segments lie in that set
form a tree with the same successor sets and the same branches. We also record a convenient
criterion for a family to be MAD, and deduce from `𝔞 < 𝔡` the existence of a MAD family with
the `⁺`-Ramsey property, in both forms of the statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Cardinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0201

/-- The `+`-Ramsey property for trees of finite sequences. -/
def PlusRamsey (𝒜 : Set (Set ℕ)) : Prop :=
  ∀ T : Set (List ℕ), IsTree T → (∀ s ∈ T, ¬ InIdeal 𝒜 (succSet T s)) →
    ∃ f, IsBranch T f ∧ ¬ InIdeal 𝒜 (range f)

/-- An infinite family of infinite, pairwise almost disjoint sets which meets every infinite set
in an infinite set is MAD. -/
theorem isMADFamily_of {𝒜 : Set (Set ℕ)} (hinf : 𝒜.Infinite) (hmem : ∀ A ∈ 𝒜, A.Infinite)
    (had : PairwiseAD 𝒜) (hmax : ∀ X : Set ℕ, X.Infinite → ∃ A ∈ 𝒜, (X ∩ A).Infinite) :
    IsMADFamily 𝒜 := by
  refine ⟨hinf, ⟨hmem, fun A hA B hB hAB => had A hA B hB hAB⟩, fun 𝒜' h𝒜' hsub => ?_⟩
  refine (subset_antisymm hsub fun X hX => ?_).symm
  by_contra hX𝒜
  obtain ⟨A, hA, hXA⟩ := hmax X (h𝒜'.1 X hX)
  exact hXA (h𝒜'.2 X hX A (hsub hA) fun h => hX𝒜 (h ▸ hA))

/-- If `𝔞 < 𝔡`, then some MAD family has the `⁺`-Ramsey property. -/
theorem exists_mad_plusRamsey_of_lt
    (h : almostDisjointNumber < CardinalCharacteristics.dominatingNumber) :
    ∃ 𝒜, IsMADFamily 𝒜 ∧ PlusRamsey 𝒜 := by
  obtain ⟨𝒜, h𝒜, hcard⟩ := almostDisjointNumber_exists_witness
  exact ⟨𝒜, h𝒜, fun T hT hpos =>
    exists_positive_branch_of_card_lt h𝒜 (hcard ▸ h) hT hpos⟩

/-! ### Trees given by families of functions on `Fin n` -/

/-- Extend `t : Fin n → ℕ` by the value `k` at position `n`. -/
def snocFn {n : ℕ} (t : Fin n → ℕ) (k : ℕ) : Fin (n + 1) → ℕ :=
  fun i => if h : i.val < n then t ⟨i.val, h⟩ else k

theorem ofFn_snocFn {n : ℕ} (t : Fin n → ℕ) (k : ℕ) :
    List.ofFn (snocFn t k) = List.ofFn t ++ [k] := by
  rw [List.ofFn_succ_last]
  simp [snocFn]

/-- The set of lists `List.ofFn t` with `t ∈ T n`. -/
def treeOf (T : ∀ n : ℕ, Set (Fin n → ℕ)) : Set (List ℕ) :=
  {l | ∃ n, ∃ t ∈ T n, List.ofFn t = l}

theorem ofFn_mem_treeOf {T : ∀ n : ℕ, Set (Fin n → ℕ)} {n : ℕ} {t : Fin n → ℕ} :
    List.ofFn t ∈ treeOf T ↔ t ∈ T n := by
  constructor
  · rintro ⟨m, s, hs, heq⟩
    have hmn : m = n := by simpa using congrArg List.length heq
    subst hmn
    rwa [List.ofFn_injective heq] at hs
  · exact fun ht => ⟨n, t, ht, rfl⟩

/-- The lists all of whose initial segments lie in `treeOf T`. -/
def prunedTreeOf (T : ∀ n : ℕ, Set (Fin n → ℕ)) : Set (List ℕ) :=
  {l | ∀ m ≤ l.length, l.take m ∈ treeOf T}

theorem prunedTreeOf_isTree {T : ∀ n : ℕ, Set (Fin n → ℕ)} (h0 : (T 0).Nonempty) :
    IsTree (prunedTreeOf T) := by
  refine ⟨fun m _ => ?_, fun s k hs m hm => ?_⟩
  · obtain ⟨t, ht⟩ := h0
    rw [List.take_nil]
    simpa using ofFn_mem_treeOf.2 ht
  · have := hs m (by simp; omega)
    rwa [List.take_append_of_le_length hm] at this

/-- A family of functions on `Fin n` in which every node has a positive set of one-step
extensions has a branch with positive range, provided the family is `⁺`-Ramsey. -/
theorem PlusRamsey.exists_branch_fin {𝒜 : Set (Set ℕ)} (hR : PlusRamsey 𝒜)
    {T : ∀ n : ℕ, Set (Fin n → ℕ)} (h0 : (T 0).Nonempty)
    (hpos : ∀ n, ∀ t ∈ T n, ¬ InIdeal 𝒜 {k | snocFn t k ∈ T (n + 1)}) :
    ∃ f : ℕ → ℕ, (∀ n, (fun i : Fin n => f i.val) ∈ T n) ∧ ¬ InIdeal 𝒜 (range f) := by
  have hP := prunedTreeOf_isTree h0
  refine (hR _ hP fun s hs => ?_).imp fun f ⟨hf, hrange⟩ => ⟨fun n => ?_, hrange⟩
  · set t : Fin s.length → ℕ := fun i => s[i] with htdef
    have hts : List.ofFn t = s := List.ofFn_getElem
    have ht : t ∈ T s.length := by
      have := hs s.length le_rfl
      rwa [List.take_length, ← hts, ofFn_mem_treeOf] at this
    refine (hpos _ t ht).imp fun hI => hI.mono fun k hk => ?_
    intro m hm
    rcases Nat.lt_or_ge s.length m with h | h
    · rw [List.take_of_length_le (by simp; omega), ← hts, ← ofFn_snocFn]
      exact ofFn_mem_treeOf.2 hk
    · rw [List.take_append_of_le_length h]
      exact hs m h
  · have := hf n n (by simp)
    rw [List.take_of_length_le (by simp)] at this
    exact ofFn_mem_treeOf.1 this

/-! ### The statements of the problems -/

/-- The ideal in the statements agrees with `InIdeal`. -/
theorem isInAdIdeal_iff (𝒜 : Set (Set ℕ)) (X : Set ℕ) :
    RecentProgress3Part2.IsInAdIdeal 𝒜 X ↔ InIdeal 𝒜 X := Iff.rfl

/-- A `⁺`-Ramsey MAD family witnesses Hrušák's problem in the form of *Open Problems in
Topology II*. -/
theorem hrusak0201_of {𝒜 : Set (Set ℕ)} (hmad : IsMADFamily 𝒜) (hR : PlusRamsey 𝒜) :
    Opit2Ch01To17.HrusakZfcPlusRamseyMadFamily := by
  refine ⟨𝒜, hmad, ?_⟩
  intro _ T h0 _ hpos
  exact hR.exists_branch_fin h0 fun n t ht => hpos n t ht

/-- A `⁺`-Ramsey MAD family witnesses Hrušák's problem in the form of *Recent Progress in
General Topology III*. -/
theorem hrusak0548_of {𝒜 : Set (Set ℕ)} (hmad : IsMADFamily 𝒜) (hR : PlusRamsey 𝒜) :
    RecentProgress3Part2.HrusakPlusRamseyMadFamilyZfc := by
  refine ⟨𝒜, hmad, fun T h0 hpos => ?_⟩
  refine hR.exists_branch_fin h0 fun n t ht => (hpos n t ht).imp fun hI => hI.mono ?_
  rintro k ⟨s, hs, hcs, hlast⟩
  have : s = snocFn t k := by
    funext i
    rcases Fin.eq_castSucc_or_eq_last i with ⟨j, rfl⟩ | rfl
    · simp [snocFn, hcs]
    · simp [snocFn, hlast]
  change snocFn t k ∈ T (n + 1)
  rw [← this]
  exact hs

end TopologyByExample.OpenProblems.Solutions.TbeOp0201

end
end _Consolidated_047

-- Source: ScottBool/Real.lean
section _Consolidated_048

/-!
# The regular open algebra of the real line is isomorphic to a square

Let `C = RegOpen ℝ` be the complete Boolean algebra of regular open subsets of `ℝ` and
`H = (-∞, 0)`. This file shows:

* `regOpenRealOrderIso`: `C` is order isomorphic to `Iic H × Iic H`. The Boolean decomposition
  `W ↦ (W ⊓ H, W ⊓ Hᶜ)` identifies `C` with `Iic H × Iic Hᶜ`, where `Hᶜ = (0, ∞)` in `C`, and
  the reflection `x ↦ -x` of `ℝ` identifies `Iic Hᶜ` with `Iic H`.
* `hasCountableVanishingBase_iic`: the complete Boolean algebra `Iic H` has the countable
  vanishing-base property of Xi, Shen and Zhao, with the open intervals with rational endpoints
  inside `H` as the order-dense sequence and their initial subintervals as vanishing sequences.

Xi, Shen and Zhao (arXiv:2608.00408, preprint, Propositions 3.2 and 3.9) prove the
vanishing-base property for `C` itself and identify `C` with `C × C` by identifying the regular
open algebra of a half-line with its algebra of regular open subsets of `ℝ` contained in that
half-line (their Lemma 3.8) and using a homeomorphism of each half-line with `ℝ`. The route here
works with the relative algebra `Iic H` instead, so neither Lemma 3.8 nor that homeomorphism is
needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.RegOpen

/-- A nonempty open interval as a regular open subset of `ℝ`. -/
def ioo {r s : ℝ} (h : r < s) : RegOpen ℝ :=
  ⟨Ioo r s, by rw [closure_Ioo h.ne, interior_Icc]⟩

@[simp] theorem ioo_val {r s : ℝ} (h : r < s) : (ioo h).val = Ioo r s := rfl

/-- The open half-line `(-∞, 0)` as a regular open subset of `ℝ`. -/
def negHalf : RegOpen ℝ :=
  ⟨Iio 0, by rw [closure_Iio, interior_Iic]⟩

@[simp] theorem negHalf_val : negHalf.val = Iio (0 : ℝ) := rfl

theorem compl_negHalf_val : negHalfᶜ.val = Ioi (0 : ℝ) := by
  rw [val_compl, negHalf_val, compl_Iio, interior_Ici]

/-- Preimages under a self-homeomorphism of a regular open set are regular open. -/
theorem preimage_regular {X : Type*} [TopologicalSpace X] (h : X ≃ₜ X) (U : RegOpen X) :
    interior (closure (h ⁻¹' U.val)) = h ⁻¹' U.val := by
  rw [← h.preimage_closure, ← h.preimage_interior, U.property]

/-- The reflection `x ↦ -x` acting on regular open subsets of `ℝ`. -/
def reflect : RegOpen ℝ ≃o RegOpen ℝ where
  toFun U := ⟨Neg.neg ⁻¹' U.val, preimage_regular (Homeomorph.neg ℝ) U⟩
  invFun U := ⟨Neg.neg ⁻¹' U.val, preimage_regular (Homeomorph.neg ℝ) U⟩
  left_inv U := ext (by ext x; simp)
  right_inv U := ext (by ext x; simp)
  map_rel_iff' {U V} := by
    change Neg.neg ⁻¹' U.val ⊆ Neg.neg ⁻¹' V.val ↔ U.val ⊆ V.val
    refine ⟨fun h x hx ↦ ?_, fun h ↦ preimage_mono h⟩
    have : -x ∈ Neg.neg ⁻¹' U.val := by simpa using hx
    simpa using h this

theorem reflect_compl_negHalf : reflect negHalfᶜ = negHalf := by
  refine ext ?_
  change Neg.neg ⁻¹' negHalfᶜ.val = Iio 0
  rw [compl_negHalf_val]
  ext x; simp

end TopologyByExample.RegOpen

namespace TopologyByExample.OpenProblems.Solutions.ScottBool

open RegOpen TopologyByExample.OpenProblems

/-- The regular open algebra of `ℝ` is order isomorphic to the square of its relative algebra
below `(-∞, 0)`. -/
def regOpenRealOrderIso : RegOpen ℝ ≃o Iic negHalf × Iic negHalf :=
  (iicProdIicCompl negHalf).trans <| OrderIso.prodCongr (OrderIso.refl _) <|
    (reflect.Iic negHalfᶜ).trans (Set.orderIsoOfEq _ _ (by rw [reflect_compl_negHalf]))

/-- The rational intervals inside `(-∞, 0)`. -/
def ratIntervals : Set (ℚ × ℚ) := {q | q.fst < q.snd ∧ q.snd ≤ 0}

theorem ratIntervals_countable : ratIntervals.Countable := Set.to_countable _

theorem ratIntervals_nonempty : ratIntervals.Nonempty := ⟨(-1, 0), by norm_num [ratIntervals]⟩

/-- An element of `Iic negHalf` is `⊥` exactly when it is empty as a set. -/
theorem iic_eq_bot_iff {b : Iic negHalf} : b = ⊥ ↔ (b : RegOpen ℝ).val = ∅ := by
  constructor
  · rintro rfl; rfl
  · intro h; exact Subtype.ext (ext h)

/-- **Xi–Shen–Zhao, Proposition 3.2**, for the relative algebra `Iic (-∞, 0)` of the regular open
algebra of `ℝ`: it has the countable vanishing-base property. -/
theorem hasCountableVanishingBase_iic : HasCountableVanishingBase (Iic negHalf) := by
  obtain ⟨f, hf⟩ := ratIntervals_countable.exists_eq_range ratIntervals_nonempty
  have hmem : ∀ n, f n ∈ ratIntervals := fun n ↦ hf ▸ mem_range_self n
  have hlt : ∀ n, ((f n).fst : ℝ) < (f n).snd := fun n ↦ by exact_mod_cast (hmem n).1
  have hle0 : ∀ n, ((f n).snd : ℝ) ≤ 0 := fun n ↦ by exact_mod_cast (hmem n).2
  -- the interval `(r, s)` attached to `n`, inside `(-∞, 0)`
  let g : ℕ → Iic negHalf := fun n ↦ ⟨ioo (hlt n), fun x hx ↦ by
    change x < 0; exact lt_of_lt_of_le hx.2 (hle0 n)⟩
  -- the lengths `δ / (j + 2)` of the vanishing subintervals
  have hδ : ∀ n (j : ℕ), (0 : ℝ) < ((f n).snd - (f n).fst) / (j + 2) := fun n j ↦
    div_pos (sub_pos.2 (hlt n)) (by positivity)
  have hδle : ∀ n (j : ℕ), ((f n).snd - (f n).fst : ℝ) / (j + 2) ≤ (f n).snd - (f n).fst :=
    fun n j ↦ div_le_self (sub_pos.2 (hlt n)).le (by linarith [(j.cast_nonneg : (0 : ℝ) ≤ j)])
  let a : ℕ → ℕ → Iic negHalf := fun n j ↦
    ⟨ioo (lt_add_of_pos_right ((f n).fst : ℝ) (hδ n j)), fun x hx ↦ by
      change x < 0
      have := hx.2
      linarith [hle0 n, hδle n j]⟩
  refine ⟨g, fun n h ↦ ?_, fun b hb ↦ ?_, fun n ↦ ⟨a n, ?_, fun j h ↦ ?_, fun j ↦ ?_, ?_⟩⟩
  · -- `g n ≠ ⊥`
    rw [iic_eq_bot_iff] at h
    exact (nonempty_Ioo.2 (hlt n)).ne_empty h
  · -- order density
    rw [Ne, iic_eq_bot_iff, ← ne_eq, ne_empty_iff_nonempty] at hb
    obtain ⟨x, hx⟩ := hb
    have hx0 : x < 0 := b.property hx
    obtain ⟨l, u, ⟨hlx, hxu⟩, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset.1
      ((b : RegOpen ℝ).isOpen.mem_nhds hx))
    obtain ⟨r, hlr, hrx⟩ := exists_rat_btwn hlx
    obtain ⟨s, hxs, hsu⟩ := exists_rat_btwn (lt_min hxu hx0)
    have hrs : (r, s) ∈ ratIntervals :=
      ⟨by exact_mod_cast hrx.trans hxs, by exact_mod_cast (hsu.trans_le (min_le_right _ _)).le⟩
    rw [hf] at hrs
    obtain ⟨n, hn⟩ := hrs
    refine ⟨n, fun y hy ↦ hsub ⟨?_, ?_⟩⟩
    · have : (r : ℝ) < y := by have := hy.1; rw [hn] at this; exact this
      exact hlr.trans this
    · have : y < (s : ℝ) := by have := hy.2; rw [hn] at this; exact this
      exact this.trans (hsu.trans_le (min_le_left _ _))
  · -- antitone
    intro i j hij x hx
    refine ⟨hx.1, hx.2.trans_le (add_le_add_right ?_ _)⟩
    exact div_le_div_of_nonneg_left (sub_pos.2 (hlt n)).le (by positivity)
      (by exact_mod_cast Nat.add_le_add_right hij 2)
  · -- nonzero
    rw [iic_eq_bot_iff] at h
    exact (nonempty_Ioo.2 (lt_add_of_pos_right _ (hδ n j))).ne_empty h
  · -- below `g n`
    intro x hx
    exact ⟨hx.1, hx.2.trans_le (by linarith [hδle n j])⟩
  · -- the meet is `⊥`
    refine le_antisymm ?_ bot_le
    set c := ⨅ j, a n j
    have hc : ∀ j, (c : RegOpen ℝ).val ⊆ Ioo ((f n).fst : ℝ) ((f n).fst + _) := fun j ↦
      iInf_le (a n) j
    refine le_of_eq (iic_eq_bot_iff.2 (eq_empty_of_forall_notMem fun x hx ↦ ?_))
    have hrx : ((f n).fst : ℝ) < x := (hc 0 hx).1
    obtain ⟨j, hj⟩ := exists_nat_gt (((f n).snd - (f n).fst) / (x - (f n).fst))
    have hpos : (0 : ℝ) < x - (f n).fst := sub_pos.2 hrx
    have h1 := (hc j hx).2
    have h2 : ((f n).snd - (f n).fst : ℝ) / (j + 2) < x - (f n).fst := by
      rw [div_lt_iff₀ (by positivity)]
      rw [div_lt_iff₀ hpos] at hj
      nlinarith
    linarith

/-- The regular open algebra of `ℝ` satisfies the catalogue's definition of a complete Boolean
lattice. -/
theorem isCompleteBooleanLattice_regOpenReal :
    SpmAndArxivSurveys.IsCompleteBooleanLattice (RegOpen ℝ) :=
  ⟨fun a b c ↦ inf_sup_left a b c, fun a ↦ ⟨aᶜ, inf_compl_self a, sup_compl_eq_top⟩⟩

/-- No topology on the regular open algebra of `ℝ` satisfying the catalogue's definition of the
Scott topology is sober (Xi–Shen–Zhao, Theorem 3.10). -/
theorem not_isSoberSpace_regOpenReal {t : TopologicalSpace (RegOpen ℝ)}
    (ht : SpmAndArxivSurveys.IsScottTopology t) : ¬ @IsSoberSpace (RegOpen ℝ) t :=
  not_isSoberSpace_of_orderIso hasCountableVanishingBase_iic regOpenRealOrderIso ht

end TopologyByExample.OpenProblems.Solutions.ScottBool

end
end
end _Consolidated_048

-- Source: TbeOp2253/Johnstone.lean
section _Consolidated_049

/-!
# Order facts about Johnstone's dcpo

For Johnstone's dcpo `J = ℕ × (ℕ ∪ {∞})` (the type `JPt` of `TbeOp4380`, with
`(m, n) ≤ (m', n')` iff `m = m'` and `n ≤ n'`, or `n' = ∞` and `n ≤ m'`) we prove:

* `JPt.isDcpo`: `J` is a dcpo;
* `JPt.exists_isLUB_of_ordIrred`: every irreducible set (with respect to Scott-closed sets) that
  is bounded above has a supremum;
* principal ideals of points `(m, n)` with `n` finite are finite, and `(m, 0)` is minimal;
* `JPt.eq_inf_of_unbounded`: an element above `(m, k)` for arbitrarily large `k` is `(m, ∞)`.

The second item is the one-factor case of the strong completeness used by Chen and He
(arXiv:2609.40191, preprint, Section 4.2, where it is derived from quasicontinuity of the
principal ideals of `J`); the case analysis here is our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2253

open TopologyByExample.OpenProblems.QagtPartQ3 TopologyByExample.OpenProblems.Solutions.TbeOp0221
open TopologyByExample.OpenProblems.Solutions.TbeOp4380
open TopologyByExample.OpenProblems.Solutions.TbeOp4380.JPt

/-- A finite nonempty directed set has a greatest element. -/
theorem exists_isGreatest_of_finite_directed {X : Type*} [PartialOrder X] {d : Set X}
    (hfin : d.Finite) (hne : d.Nonempty) (hdir : DirectedOn (· ≤ ·) d) :
    ∃ g, IsGreatest d g := by
  obtain ⟨g, hg⟩ := hfin.exists_maximal hne
  exact ⟨g, hg.1, fun x hx ↦ by
    obtain ⟨c, hc, hgc, hxc⟩ := hdir g hg.1 x hx
    exact hxc.trans (hg.2 hc hgc)⟩

namespace JPt

/-- The points `(m, ∞)` are maximal. -/
theorem eq_of_inf_le {m : ℕ} {y : JPt} (h : inf m ≤ y) : y = inf m := by
  cases y with
  | fin m' n' => exact absurd h not_inf_le_fin
  | inf m' => rw [inf_le_inf_iff.1 h]

/-- The points below `(m, n)` with `n` finite are the `(m, k)` with `k ≤ n`. -/
theorem le_fin_iff {x : JPt} {m n : ℕ} : x ≤ fin m n ↔ ∃ k ≤ n, x = fin m k := by
  cases x with
  | fin m' k =>
    rw [fin_le_fin_iff]
    constructor
    · rintro ⟨rfl, hk⟩; exact ⟨k, hk, rfl⟩
    · rintro ⟨k', hk', h⟩
      cases h
      exact ⟨rfl, hk'⟩
  | inf m' =>
    simp only [not_inf_le_fin, false_iff]
    rintro ⟨k, -, h⟩
    cases h

/-- `(m, 0)` is minimal. -/
theorem eq_of_le_fin_zero {x : JPt} {m : ℕ} (h : x ≤ fin m 0) : x = fin m 0 := by
  obtain ⟨k, hk, rfl⟩ := le_fin_iff.1 h
  rw [Nat.le_zero.1 hk]

/-- Principal ideals of points with finite second coordinate are finite. -/
theorem finite_Iic_fin (m n : ℕ) : (Iic (fin m n)).Finite := by
  refine ((finite_Iic n).image (fun k ↦ fin m k)).subset ?_
  intro x hx
  obtain ⟨k, hk, rfl⟩ := le_fin_iff.1 hx
  exact ⟨k, hk, rfl⟩

/-- An element above `(m, k)` for arbitrarily large `k` is `(m, ∞)`. -/
theorem eq_inf_of_unbounded {m : ℕ} {v : JPt} (h : ∀ N, ∃ k, N ≤ k ∧ fin m k ≤ v) :
    v = inf m := by
  cases v with
  | fin m' n' =>
    obtain ⟨k, hk, hle⟩ := h (n' + 1)
    rw [fin_le_fin_iff] at hle
    omega
  | inf m' =>
    obtain ⟨k, hk, hle⟩ := h (m' + 1)
    rw [fin_le_inf_iff] at hle
    rcases hle with rfl | hle
    · rfl
    · omega

/-- Two points with finite second coordinate and a common upper bound with finite second
coordinate lie in the same column. -/
theorem col_eq_of_le_fin {m k m' k' m'' j : ℕ} (h₁ : fin m k ≤ fin m'' j)
    (h₂ : fin m' k' ≤ fin m'' j) : m = m' := by
  rw [fin_le_fin_iff] at h₁ h₂
  omega

/-- A nonempty directed set of points with finite second coordinates lies in one column. -/
theorem exists_col_of_directed {d : Set JPt} (hne : d.Nonempty) (hdir : DirectedOn (· ≤ ·) d)
    (hfin : ∀ m, inf m ∉ d) : ∃ m, ∀ x ∈ d, ∃ k, x = fin m k := by
  obtain ⟨x₀, hx₀⟩ := hne
  cases x₀ with
  | inf m => exact absurd hx₀ (hfin m)
  | fin m n₀ =>
    refine ⟨m, fun x hx ↦ ?_⟩
    obtain ⟨c, hc, h₁, h₂⟩ := hdir _ hx₀ x hx
    cases c with
    | inf m'' => exact absurd hc (hfin m'')
    | fin m'' j =>
      cases x with
      | inf m' => exact absurd h₂ not_inf_le_fin
      | fin m' k => exact ⟨k, by rw [col_eq_of_le_fin h₂ h₁]⟩

/-- A lower set of points with finite second coordinates bounded by `M` is Scott-closed. -/
theorem scottClosed_of_bounded {G : Set JPt} (hG : IsLowerSet G) (M : ℕ)
    (hb : ∀ x ∈ G, ∃ m k, k ≤ M ∧ x = fin m k) : ScottClosed G := by
  refine ⟨hG, fun d hd hne hdir a ha ↦ ?_⟩
  have hfin : ∀ m, inf m ∉ d := fun m hm ↦ by
    obtain ⟨_, _, _, h⟩ := hb _ (hd hm)
    cases h
  obtain ⟨m, hm⟩ := exists_col_of_directed hne hdir hfin
  have hsub : d ⊆ Iic (fin m M) := fun x hx ↦ by
    obtain ⟨k, rfl⟩ := hm x hx
    obtain ⟨m', k', hk', h⟩ := hb _ (hd hx)
    cases h
    exact ⟨rfl, hk'⟩
  exact hd (mem_of_finite_directed ((finite_Iic_fin m M).subset hsub) hne hdir ha)

/-- Johnstone's dcpo is a dcpo. -/
theorem isDcpo : IsDcpo JPt := by
  intro d hne hdir'
  have hdir : DirectedOn (· ≤ ·) d := hdir'
  by_cases hinf : ∃ m, inf m ∈ d
  · obtain ⟨m, hm⟩ := hinf
    refine ⟨inf m, fun x hx ↦ ?_, fun u hu ↦ hu _ hm⟩
    obtain ⟨c, hc, h₁, h₂⟩ := hdir _ hm x hx
    rw [eq_of_inf_le h₁] at h₂
    exact h₂
  push Not at hinf
  obtain ⟨m, hm⟩ := exists_col_of_directed hne hdir hinf
  by_cases hbd : ∃ N, ∀ x ∈ d, x ≤ fin m N
  · obtain ⟨N, hN⟩ := hbd
    obtain ⟨g, hg⟩ := exists_isGreatest_of_finite_directed
      ((finite_Iic_fin m N).subset fun x hx ↦ hN x hx) hne hdir
    exact ⟨g, fun x hx ↦ hg.2 hx, fun u hu ↦ hu g hg.1⟩
  · push Not at hbd
    refine ⟨inf m, fun x hx ↦ ?_, fun u hu ↦ ?_⟩
    · obtain ⟨k, rfl⟩ := hm x hx
      exact Or.inl rfl
    · refine le_of_eq (eq_inf_of_unbounded fun N ↦ ?_).symm
      obtain ⟨x, hx, hxN⟩ := hbd N
      obtain ⟨k, rfl⟩ := hm x hx
      refine ⟨k, ?_, hu _ hx⟩
      by_contra hk
      exact hxN ⟨rfl, by omega⟩

/-- **Bounded irreducible sets in Johnstone's dcpo have suprema.** -/
theorem exists_isLUB_of_ordIrred {S : Set JPt} (hS : OrdIrred S) {u : JPt}
    (hu : S ⊆ Iic u) : ∃ a, IsLUB S a := by
  by_cases hinf : ∃ m, inf m ∈ S
  · obtain ⟨m, hm⟩ := hinf
    have hum : u = inf m := eq_of_inf_le (hu hm)
    exact ⟨inf m, (IsGreatest.isLUB ⟨hm, fun x hx ↦ hum ▸ hu hx⟩)⟩
  push Not at hinf
  have hfin : ∀ x ∈ S, ∃ m k, x = fin m k := fun x hx ↦ by
    cases x with
    | fin m k => exact ⟨m, k, rfl⟩
    | inf m => exact absurd hx (hinf m)
  by_cases hbd : ∃ M, ∀ x ∈ S, ∃ m k, k ≤ M ∧ x = fin m k
  · obtain ⟨M, hM⟩ := hbd
    obtain ⟨s₀, hs₀⟩ := hS.1
    obtain ⟨p, h₀, rfl⟩ := hfin s₀ hs₀
    let G₁ : Set JPt := {x | ∃ k, k ≤ M ∧ x = fin p k}
    let G₂ : Set JPt := {x | ∃ m k, k ≤ M ∧ m ≠ p ∧ x = fin m k}
    have hG₁ : ScottClosed G₁ := by
      refine scottClosed_of_bounded (fun a b hba ha ↦ ?_) M fun x ⟨k, hk, hx⟩ ↦ ⟨p, k, hk, hx⟩
      obtain ⟨k, hk, rfl⟩ := ha
      obtain ⟨k', hk', rfl⟩ := le_fin_iff.1 hba
      exact ⟨k', hk'.trans hk, rfl⟩
    have hG₂ : ScottClosed G₂ := by
      refine scottClosed_of_bounded (fun a b hba ha ↦ ?_) M
        fun x ⟨m, k, hk, _, hx⟩ ↦ ⟨m, k, hk, hx⟩
      obtain ⟨m, k, hk, hmp, rfl⟩ := ha
      obtain ⟨k', hk', rfl⟩ := le_fin_iff.1 hba
      exact ⟨m, k', hk'.trans hk, hmp, rfl⟩
    have hcov : S ⊆ G₁ ∪ G₂ := fun x hx ↦ by
      obtain ⟨m, k, hk, rfl⟩ := hM x hx
      by_cases hmp : m = p
      · exact Or.inl ⟨k, hk, by rw [hmp]⟩
      · exact Or.inr ⟨m, k, hk, hmp, rfl⟩
    rcases hS.2 G₁ G₂ hG₁ hG₂ hcov with h | h
    · have hsub : S ⊆ Iic (fin p M) := fun x hx ↦ by
        obtain ⟨k, hk, rfl⟩ := h hx
        exact ⟨rfl, hk⟩
      obtain ⟨g, hg⟩ := ((finite_Iic_fin p M).subset hsub).exists_maximal ⟨_, hs₀⟩
      refine ⟨g, IsGreatest.isLUB ⟨hg.1, fun x hx ↦ ?_⟩⟩
      obtain ⟨k, -, rfl⟩ := h hx
      obtain ⟨j, -, rfl⟩ := h hg.1
      rcases le_total k j with hkj | hjk
      · exact ⟨rfl, hkj⟩
      · exact hg.2 hx ⟨rfl, hjk⟩
    · obtain ⟨m, k, -, hmp, h'⟩ := h hs₀
      cases h'
      exact absurd rfl hmp
  · push Not at hbd
    cases u with
    | fin m' n' =>
      obtain ⟨x, hx, hxM⟩ := hbd n'
      obtain ⟨k, hk, rfl⟩ := le_fin_iff.1 (hu hx)
      exact (hxM m' k hk rfl).elim
    | inf m' =>
      refine ⟨inf m', fun x hx ↦ hu hx, fun v hv ↦ ?_⟩
      refine le_of_eq (eq_inf_of_unbounded fun N ↦ ?_).symm
      obtain ⟨x, hx, hxM⟩ := hbd (max N m')
      obtain ⟨p, k, rfl⟩ := hfin x hx
      have hk : max N m' < k := by
        by_contra hk
        exact hxM p k (by omega) rfl
      have hp : p = m' := by
        rcases (fin_le_inf_iff.1 (hu hx)) with h | h
        · exact h
        · omega
      subst hp
      exact ⟨k, by omega, hv hx⟩

end JPt

end TopologyByExample.OpenProblems.Solutions.TbeOp2253

end
end _Consolidated_049

-- Source: TbeOp2720.lean
section _Consolidated_050

/-!
# TBE-OP-2720: a Lindelöf space that is closed in no Lindelöf `C_p(X)`

We prove `disproved : ¬ EveryLindelofClosedInLindelofCp`. The Sorgenfrey line is a Lindelöf
Tychonoff space, and by `TbeOp0432.disproved` it is not a closed subspace of any Lindelöf
`C_p(X)`. No published source recording this answer was found.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2720

/-- Not every Lindelöf Tychonoff space is a closed subspace of a Lindelöf `C_p(X)`: the Sorgenfrey
line is a counterexample. -/
theorem disproved :
    ¬ CpTheoryAndFunctionSpaces.EveryLindelofClosedInLindelofCp := by
  intro h
  exact TbeOp0432.disproved (h SorgenfreyLine inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp2720

end
end _Consolidated_050

-- Source: TbeOp1071.lean
section _Consolidated_051

/-!
# TBE-OP-1071: a Lindelöf space that is closed in no Lindelöf topological vector space

We prove `disproved : ¬ EveryLindelofClosedInLindelofTvs`. The Sorgenfrey line is a Lindelöf
Tychonoff space, and by `TbeOp0433.disproved` it is not a closed subspace of any Lindelöf
Hausdorff real topological vector space (a corollary of `TbeOp0688.disproved`: the Sorgenfrey line
is not a closed subspace of any Lindelöf topological group). No published source recording this
answer was found.

The argument for TBE-OP-0688 and its Lean proof were written by OpenAI's Codex (GPT-6.2 Astra);
this reduction was written by Claude (Anthropic's AI model). Both were checked by Claude agents
and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1071

/-- Not every Lindelöf Tychonoff space is a closed subspace of a Lindelöf Hausdorff real
topological vector space: the Sorgenfrey line is a counterexample. -/
theorem disproved :
    ¬ Opit1MobiOrderedCpMauldin.EveryLindelofClosedInLindelofTvs := fun h =>
  TbeOp0433.disproved (h SorgenfreyLine inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp1071

end
end _Consolidated_051
