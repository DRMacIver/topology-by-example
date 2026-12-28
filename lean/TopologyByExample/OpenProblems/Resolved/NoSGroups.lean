/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Theorems.CpCountability
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.PfaCompactness.Main
import TopologyByExample.Theorems.SpreadLindelofPFA
import TopologyByExample.OpenProblems.Resolved.GDeltaIdentity

/-!
# Topological groups of countable spread under the Proper Forcing Axiom

Under the Proper Forcing Axiom every regular space of countable spread is hereditarily Lindelöf, a
theorem of Todorčević which is formalised in the library. Every topological group is regular. We
obtain the following statements under this axiom.

* A hereditarily separable topological group is hereditarily Lindelöf, and so Lindelöf, normal and
  perfectly normal.
* A countably compact Hausdorff group without uncountable discrete subspaces is compact, and its
  points are `G_δ` sets. So it is metrizable.
* If a countably compact Hausdorff group is hereditarily separable, it is compact and metrizable,
  and the space of continuous real functions with the topology of pointwise convergence has a
  countable network. So the function space is Lindelöf and normal.
* A hereditarily normal countably compact Hausdorff group is compact. By a theorem of Nyikos,
  Soukup and Veličković, formalised in the library, it is sequentially compact. So if it is
  infinite, it has a sequence converging to a different point, and the identity is a `G_δ` point
  by Katětov's argument. This deduction is due to Eisworth and to Buzyakova.

## References

* S. Todorčević, *Forcing positive partition relations*, Trans. Amer. Math. Soc. 280 (1983),
  703–720.
* P. Nyikos, L. Soukup, B. Veličković, *Hereditary normality of γℕ-spaces*, Topology Appl. 65
  (1995), 9–19.
* R. Z. Buzyakova, *On hereditarily normal topological groups*, Fund. Math. 219 (2012), 245–251.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.NoSGroups

open SetTheory

section Frontier

variable {X : Type} [TopologicalSpace X]

private theorem regular_of_group (h : AdmitsTopologicalGroupStructure X) : RegularSpace X := by
  obtain ⟨_, _⟩ := h.out
  infer_instance

private theorem hereditarilyLindelof (h : PFA) (hg : AdmitsTopologicalGroupStructure X)
    (hs : HereditarilySeparableSpace X) : HereditarilyLindelofSpace X := by
  have := regular_of_group hg
  have : CountableSpread X := countableSpread_of_hereditarilySeparable
  exact NoS.pfa_regular h

/-- Under the Proper Forcing Axiom every hereditarily separable topological group is hereditarily
Lindelöf. -/
public theorem op8596_not (h : PFA) : ¬ FrontierMined.Curated100Frontier8596 := by
  rintro ⟨X, _, hg, hs, hn⟩
  exact hn (hereditarilyLindelof h hg hs)

/-- Under the Proper Forcing Axiom every hereditarily separable topological group is perfectly
normal. -/
public theorem op8411_not (h : PFA) : ¬ FrontierMined.Curated100Frontier8411 := by
  rintro ⟨X, _, hg, hs, hn⟩
  have := hereditarilyLindelof h hg hs
  have := regular_of_group hg
  exact hn perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

/-- Under the Proper Forcing Axiom every hereditarily separable topological group is normal. -/
public theorem op7898_not (h : PFA) : ¬ FrontierMined.Curated100Frontier7898 := by
  rintro ⟨X, _, hg, hs, hn⟩
  have := hereditarilyLindelof h hg hs
  have := regular_of_group hg
  exact hn inferInstance

/-- Under the Proper Forcing Axiom every hereditarily separable topological group is Lindelöf. -/
public theorem op7527_not (h : PFA) : ¬ FrontierMined.Curated100Frontier7527 := by
  rintro ⟨X, _, hg, hs, hn⟩
  have := hereditarilyLindelof h hg hs
  exact hn inferInstance

end Frontier

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  [CountablyCompactSpace G]

/-- Under the Proper Forcing Axiom a countably compact Hausdorff group of countable spread is
compact and metrizable. -/
theorem compact_metrizable (h : PFA) [CountableSpread G] : CompactSpace G ∧ MetrizableSpace G := by
  have : HereditarilyLindelofSpace G := NoS.pfa_regular h
  have : PerfectlyNormalSpace G := perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  obtain ⟨W, hW, he⟩ := isGδ_iff_eq_iInter_nat.mp (isClosed_singleton (x := (1 : G))).isGδ
  refine ⟨LindelofSpace.compactSpace,
    GDeltaIdentity.metrizableSpace W (fun n ↦ (hW n).mem_nhds ?_) fun x hx ↦ ?_⟩
  · exact mem_iInter.mp (he ▸ rfl : (1 : G) ∈ ⋂ n, W n) n
  · exact (he ▸ mem_iInter.mpr hx : x ∈ ({1} : Set G))

/-- Under the Proper Forcing Axiom every hereditarily normal countably compact Hausdorff group is
compact. -/
public theorem op0312_not (h : PFA) :
    ¬ ArhangelskiiTkachenkoGroups1.At421ZfcHereditarilyNormalCountablyCompactNonCompactGroup := by
  rintro ⟨G, _, _, _, _, _, hn⟩
  rcases finite_or_infinite G with hf | hi
  · exact hn inferInstance
  have : SeqCompactSpace G := CompactHausdorff.seqCompact_of_pfa_countablyCompact_t5 h
  obtain ⟨s, a, hs, ht⟩ :=
    (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence (X := G)
      (not_finite_iff_infinite.mpr hi)).out
  obtain ⟨W, hW, hW1⟩ := GDeltaIdentity.exists_nhds_of_injective hs ht
  have := GDeltaIdentity.metrizableSpace W hW hW1
  let _ : MetricSpace G := metrizableSpaceMetric G
  exact hn (compactSpace_iff_seqCompactSpace.mpr inferInstance)

/-- Under the Proper Forcing Axiom every sequentially compact Hausdorff group which is not
metrizable has an uncountable discrete subspace. -/
public theorem op1496 (h : PFA) :
    ArhangelskiiTkachenkoGroups1.At424NonMetrizableSeqCompactGroupUncountableDiscrete := by
  intro G _ _ _ _ _ hM
  by_contra! hno
  have : CountableSpread G := ⟨fun s hs ↦ by_contra fun hc ↦ hno s hc hs⟩
  exact hM (compact_metrizable h).2

private theorem cp_network (h : PFA) (hs : HereditarilySeparableSpace G) :
    CountableNetwork (CpSpace G) := by
  have : CountableSpread G := countableSpread_of_hereditarilySeparable
  obtain ⟨_, _⟩ := compact_metrizable (G := G) h
  have : SecondCountableTopology G := by
    let _ : MetricSpace G := metrizableSpaceMetric G
    infer_instance
  have hn : CountableNetwork G := ⟨⟨countableBasis G, countable_countableBasis G,
    fun x U hU hx ↦ (isBasis_countableBasis G).exists_subset_of_mem_open hx hU⟩⟩
  exact (CountableNetwork.invariant PointwiseFunctionSpace.homeomorphSubtype).mp
    (PointwiseFunctionSpace.countableNetwork hn inferInstance)

/-- Under the Proper Forcing Axiom the pointwise function space of a hereditarily separable
countably compact Hausdorff group is Lindelöf. -/
public theorem op2808 (h : PFA) :
    ArhangelskiiTkachenkoGroups2.HereditarilySeparableCountablyCompactGroupCpLindelof := by
  intro G _ _ _ _ hs _
  have := cp_network h hs
  have : HereditarilyLindelofSpace (CpSpace G) := CountableNetwork.hereditarilyLindelof
  infer_instance

/-- Under the Proper Forcing Axiom the pointwise function space of a hereditarily separable
countably compact Hausdorff group is normal. -/
public theorem op2809 (h : PFA) :
    ArhangelskiiTkachenkoGroups2.HereditarilySeparableCountablyCompactGroupCpNormal := by
  intro G _ _ _ _ hs _
  have := op2808 h G inferInstance inferInstance hs inferInstance
  have : RegularSpace (CpSpace G) :=
    inferInstanceAs (RegularSpace {f : G → ℝ // Continuous f})
  infer_instance

end TopologyByExample.OpenProblems.Resolved.NoSGroups
