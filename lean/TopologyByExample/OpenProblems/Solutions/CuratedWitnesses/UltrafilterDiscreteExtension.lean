/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.UltrafilterDiscreteExtension
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.FullNormalSeparable
public import TopologyByExample.Theorems.HyperconnectedSobriety
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.Submetrizable

/-!
# Witnesses from the ultrafilter discrete extension by `ω₁`

Fix a free ultrafilter `F` on `ℕ` and topologise `ℕ ⊔ ω₁` by declaring a nonempty set open when
its trace on `ℕ` lies in `F`. The space is $T_1$, hyperconnected, locally connected, biconnected,
separable and countable dense homogeneous, but neither Hausdorff nor Lindelöf.

Every separation property that together with $T_1$ forces the Hausdorff property therefore fails.
A separable fully $T_4$ or metacompact space is Lindelöf, and so is a separable space with a
$\sigma$-locally finite base; a first-countable locally connected biconnected $T_1$ space is
trivial, as is a hyperconnected sober $T_1$ space; and a semiregular extremally disconnected
$T_0$ space is zero-dimensional and hence Hausdorff.

These facts settle in ZFC the twenty-two problems listed below, each asking for a separable
countable dense homogeneous space without a given property.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.UltrafilterDiscreteExtension

open FrontierMined TopologyByExample.UltrafilterDiscreteExtension TopologicalSpace

/-- The ultrafilter discrete extension by `ω₁`, as a carrier for the witnesses below. -/
abbrev X : Type := TopologyByExample.UltrafilterDiscreteExtension

attribute [local instance] separableSpace locallyConnectedSpace biconnectedSpace

private theorem not_of_t2 {P : Prop} (h : P → T2Space X) : ¬P := fun hP => not_t2Space (h hP)

private theorem not_of_lindelof {P : Prop} (h : P → LindelofSpace X) : ¬P := fun hP =>
  not_lindelofSpace (h hP)

private theorem not_fullyT4Space : ¬FullyT4Space X :=
  not_of_lindelof fun _ => lindelofSpace_of_separableSpace_of_fullyT4Space

private theorem not_metacompactSpace : ¬MetacompactSpace X :=
  not_of_lindelof fun _ => lindelofSpace_of_separableSpace_of_metacompactSpace

private theorem not_paracompactSpace : ¬ParacompactSpace X :=
  fun _ => not_metacompactSpace inferInstance

/-- The common shape of the problems below: a separable countable dense homogeneous space without
the property `P`. -/
private theorem witness {P : Prop} (h : ¬P) :
    CountableDenseHomogeneousSpace X ∧ SeparableSpace X ∧ ¬P :=
  ⟨countableDenseHomogeneousSpace, separableSpace, h⟩

/-- TBE-OP-7135: a separable countable dense homogeneous space that is not completely regular. -/
theorem op7135 : Curated100Frontier7135 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7141: a separable countable dense homogeneous space that is not regular. -/
theorem op7141 : Curated100Frontier7141 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7213: a separable countable dense homogeneous space that is not metrizable. -/
theorem op7213 : Curated100Frontier7213 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7220: a separable countable dense homogeneous space that is not fully normal. -/
theorem op7220 : Curated100Frontier7220 :=
  ⟨X, inferInstance, witness fun h => not_fullyT4Space h.1⟩

/-- TBE-OP-7226: a separable countable dense homogeneous space that is not perfectly normal. -/
theorem op7226 : Curated100Frontier7226 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7393: a separable countable dense homogeneous space that is not functionally
Hausdorff. -/
theorem op7393 : Curated100Frontier7393 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7401: a separable countable dense homogeneous space that is not Urysohn. -/
theorem op7401 : Curated100Frontier7401 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7406: a separable countable dense homogeneous space that is not Hausdorff. -/
theorem op7406 : Curated100Frontier7406 :=
  ⟨X, inferInstance, witness not_t2Space⟩

/-- TBE-OP-7592: a separable countable dense homogeneous space that is not realcompact. -/
theorem op7592 : Curated100Frontier7592 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7632: a separable countable dense homogeneous space that is not submetrizable. -/
theorem op7632 : Curated100Frontier7632 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7977: a separable countable dense homogeneous space without a `σ`-locally finite
base. -/
theorem op7977 : Curated100Frontier7977 :=
  ⟨X, inferInstance, witness <| not_of_lindelof fun _ =>
    have := secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc
      (countableChainCondition_of_separableSpace (X := X))
    inferInstance⟩

/-- TBE-OP-8154: a separable countable dense homogeneous space that is not fully `T₄`. -/
theorem op8154 : Curated100Frontier8154 :=
  ⟨X, inferInstance, witness not_fullyT4Space⟩

/-- TBE-OP-8254: a separable countable dense homogeneous space that is not sober. -/
theorem op8254 : Curated100Frontier8254 :=
  ⟨X, inferInstance, witness fun _ => not_subsingleton subsingleton_of_hyperconnected_t1_sober⟩

/-- TBE-OP-8357: a separable countable dense homogeneous space that is not hereditarily
paracompact. -/
theorem op8357 : Curated100Frontier8357 :=
  ⟨X, inferInstance, witness fun _ =>
    not_paracompactSpace CompactHausdorff.hereditarilyParacompact_paracompact⟩

/-- TBE-OP-8406: a separable countable dense homogeneous space that is not paracompact. -/
theorem op8406 : Curated100Frontier8406 :=
  ⟨X, inferInstance, witness not_paracompactSpace⟩

/-- TBE-OP-8856: a separable countable dense homogeneous space that is not first-countable. -/
theorem op8856 : Curated100Frontier8856 :=
  ⟨X, inferInstance, witness fun _ =>
    not_subsingleton subsingleton_of_firstCountable_locallyConnected_t1_biconnected⟩

/-- TBE-OP-8914: a separable countable dense homogeneous space that is not metacompact. -/
theorem op8914 : Curated100Frontier8914 :=
  ⟨X, inferInstance, witness not_metacompactSpace⟩

/-- TBE-OP-9061: a separable countable dense homogeneous space that is not Lindelöf. -/
theorem op9061 : Curated100Frontier9061 :=
  ⟨X, inferInstance, witness not_lindelofSpace⟩

/-- TBE-OP-9328: a separable countable dense homogeneous space that is not semiregular. -/
theorem op9328 : Curated100Frontier9328 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ =>
    have : ExtremallyDisconnected X := extremallyDisconnected_of_preirreducibleSpace
    have := zeroDimensionalSpace_of_extremallyDisconnected_of_semiregularSpace (X := X)
    inferInstance⟩

/-- TBE-OP-9347: a separable countable dense homogeneous space that is not completely normal. -/
theorem op9347 : Curated100Frontier9347 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-9645: a separable countable dense homogeneous space that is not normal. -/
theorem op9645 : Curated100Frontier9645 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-9683: a separable countable dense homogeneous space that is not hereditarily
Lindelöf. -/
theorem op9683 : Curated100Frontier9683 :=
  ⟨X, inferInstance, witness <| not_of_lindelof fun _ => inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.UltrafilterDiscreteExtension
