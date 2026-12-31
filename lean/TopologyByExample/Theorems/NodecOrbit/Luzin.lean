/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbitDegree
public import TopologyByExample.Theorems.NodecOrbit.Direction
public import TopologyByExample.Theorems.RigidTraces.Luzin
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.LocalToGlobal
public import TopologyByExample.Theorems.TinyBundle057
public import TopologyByExample.ForbiddenTriples.GamesMenger
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.Separation

/-!
# Remote refinements of dense Luzin sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open RigidTraces (Branch Free)
open BooleanLuzin CoverGames

variable (r : Free) {S : Set Branch}

theorem uncountable (hl : IsLuzinSet S) : ¬ Countable (Lift r S) := by
  intro h
  exact hl.not_countable_type (label r S).surjective.countable

theorem submetrizable : SubmetrizableSpace (Lift r S) :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_project project_injective

theorem no_sequence (hd : Dense S) : ¬ HasNontrivialConvergentSequence (Lift r S) := by
  have := extremal r hd
  have : SequentiallyDiscreteSpace (Lift r S) := SequentiallyDiscreteSpace.of_extremallyDisconnected
  exact CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence

theorem no_isolated (hd : Dense S) : ¬ HasIsolatedPoint (Lift r S) := by
  rintro ⟨x, hx⟩
  obtain ⟨V, hv, hm, ht⟩ := (model _ _).isOpen_iff.mp hx _ (mem_singleton x)
  have hs : V ⊆ {project x} := by
    intro y hy
    have hc : V ⊆ closure (V ∩ S) := fun _ h ↦ hv.inter_closure ⟨h, hd _⟩
    refine closure_minimal ?_ isClosed_singleton (hc hy)
    rintro z ⟨hz, ha⟩
    have he : (⟨⟨z, ha⟩⟩ : Lift r S) = x := ht (mem_trace hv hz)
    exact congrArg project he
  obtain ⟨z, hz⟩ := Ultrafilter.nonempty_of_mem
    (show V ∈ (direction r).point (project x) from hm)
  have he : z = project x := hs hz
  obtain ⟨n, hn⟩ := RigidTraces.cyl_basis (hv.mem_nhds (he ▸ hz))
  obtain ⟨y, hy, hny⟩ := RigidTraces.nonempty_shell (project x) n
  exact hny ((mem_singleton_iff.mp (hs (hn hy))).symm ▸ RigidTraces.self_mem_cyl _ _)

theorem pytkeev (hd : Dense S) : PytkeevSpace (Lift r S) := by
  have := pi_weight r hd
  exact RigidTraces.crowded_weight (nodec r hd) (no_isolated r hd)

theorem hereditary (hd : Dense S) (hl : IsLuzinSet S) :
    HereditarilyLindelofSpace (Lift r S) ∧ HereditarilySeparableSpace (Lift r S) ∧
      Wins .point .one .sequence (Lift r S) ∧
      ∀ A : Set (Lift r S), Wins .point .one .sequence A := by
  have := pi_weight r hd
  have h := RigidTraces.equivalent (nodec r hd) .id
  have hs (M : Set (Lift r S)) (hm : IsNowhereDense M) : (id ⁻¹' M).Countable :=
    countable_nowhereDense _ hd hl hm
  exact ⟨(h.out 8 4).mp hs, (h.out 8 3).mp hs, (h.out 8 6).mp hs, (h.out 8 7).mp hs⟩

theorem perfectly_normal (hd : Dense S) (hl : IsLuzinSet S) :
    PerfectlyNormalSpace (Lift r S) := by
  have := (hereditary r hd hl).1
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

theorem van_douwen (hd : Dense S) (hl : IsLuzinSet S) : VanDouwenDSpace (Lift r S) :=
  by_contra fun h ↦ ForbiddenTriples.k6_1 _ inferInstance
    (hereditary r hd hl).2.2.1.finite h

theorem strongly_paracompact (hd : Dense S) (hl : IsLuzinSet S) :
    StronglyParacompactSpace (Lift r S) := by
  have := (hereditary r hd hl).1
  exact SatV1.stronglyParacompactSpace_of_regular_lindelof

theorem no_network (hd : Dense S) (hl : IsLuzinSet S) : ¬ CountableNetwork (Lift r S) :=
  fun _ ↦ uncountable r hl (Network.countable_of_network (no_sequence r hd))

theorem no_sigma (hd : Dense S) (hl : IsLuzinSet S) :
    ¬ SigmaLocallyFiniteNetwork (Lift r S) := by
  have := (hereditary r hd hl).1
  exact fun _ ↦ uncountable r hl (Network.countable (no_sequence r hd))

theorem no_local (hd : Dense S) (hl : IsLuzinSet S) : ¬ LocallyCountableNetwork (Lift r S) := by
  have := (hereditary r hd hl).1
  exact fun _ ↦ no_network r hd hl LocallyCountableNetwork.countableNetwork

end TopologyByExample.NodecOrbit
