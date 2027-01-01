/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestNodes.Profile
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CanjarIteration.Ground
import TopologyByExample.Forcing.CanjarIteration.TracePreservation
import TopologyByExample.Forcing.CanjarNodes.Narrow
import TopologyByExample.Forcing.HechlerSouslin.Catch
import TopologyByExample.Forcing.PersistentTrees.Values
import TopologyByExample.Forcing.PnRows.CentredFormula
import TopologyByExample.Forcing.TraceForest.Nodes

/-!
# Covered nodes with a small bounding number

Intersperse the specialisation stages with a definable choice of σ-centred order.
Canjar forcing preserves a fixed unbounded family and adds unsplit reals. The forcing
avoiding narrow sets has a clustered colouring and keeps both the bounding number and
the splitting number small.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel FreeTower UniverseProfile CanjarQSet TreePoset Hechler

variable {M : CTM.{u}} {B : Book M} {P : Set ZFSet.{u} → ZFSet.{u} → Prop}

private def choice (M : CTM.{u}) (P : Set ZFSet.{u} → ZFSet.{u} → Prop) : Book.Rule M :=
  fun B _ F _ hα ↦ ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier) (B.listed (B.index_lt hα) F K) ∧
      P (M.extend _ hK).carrier (B.listed (B.index_lt hα) F K)

private theorem followable_choice (hCH : CHIn M.carrier) (h : CentredChoice M P) :
    (choice M P).Followable := by
  obtain ⟨p, hp, Φ, hΦ, hdef⟩ := h.formula
  obtain ⟨φ, hφ⟩ := (uniform_centredOrder.reindex (fun | 0 => 1 | _ => 0)).and
    (Uniform.of_pure hΦ)
  have he {V : Set ZFSet.{u}} [TransitiveModel V] (hv : M.carrier ⊆ V) {R} (hr : R ∈ V) :
      Realize V φ (FSBook.env R (aleph1In M.carrier) p) ↔
        IsCentredOrder V (aleph1In M.carrier) R ∧ P V R :=
    (hφ V _ fun | 0 => hr | 1 => hv aleph1In_mem | _ + 2 => hv hp).trans
      (and_congr_right fun _ ↦ hdef V hv R)
  have hΦ' : PureFormula fun V ρ ↦ Realize V φ ρ := ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩
  refine (Book.followable_has hΦ' hp ?_).congr fun B _ _ F hF α hα ↦
    forall₂_congr fun K hK ↦ he (V := (M.extend _ hK).carrier)
      (subset_genericExtension _ hK.one_mem) (B.listed_mem (B.index_lt hα) hF hK)
  intro B α hα K hK
  have hv : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨R, hr, hc, hP⟩ := h.order hv (B.aleph1_stage _ hK) (B.chIn_stage hCH hα hK)
  exact ⟨R, hr, hc.subset, (he hv hr).mpr ⟨hc, hP⟩⟩

private theorem often (h : Late B (choice M P)) : PersistentTrees.Often B P := by
  intro γ hγ
  obtain ⟨α, hα, hγα, _, -, hp⟩ := h γ hγ
  exact ⟨α, hα, hγα, fun K hK ↦ (hp K hK).2⟩

private theorem centred {α : ZFSet.{u}} {hα : α ∈ aleph2In M.carrier}
    (h : Uses B (choice M P) hα ∨ Uses B (choice M P) hα) : CentredAt B hα :=
  fun K hK ↦ ((or_self_iff.mp h).choose_spec.2 K hK).1

/-- Cell 3 with a strict power gap, no Souslin trees and covered nodes. -/
theorem exists_coveredNodes_canjar_power : ∃ N : CTM.{u},
    (withoutTree true false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ CoveredNodesIn N.carrier := by
  obtain ⟨M, A, S, h, hS, hs, hc⟩ := TraceForest.exists_ground_nodes.{u}
  obtain ⟨U, hU, hu, hi, hd, f, hf, hff, huf⟩ := CanjarIteration.exists_family h.ch
  have hh := followable_choice h.ch (PersistentTrees.canjar_choice hU hd)
  obtain ⟨B, ρ, hB⟩ := exists_forestSchedule h hh hh
  refine hB.profile h hS hs hc (fun _ _ ↦ centred) fun G hG ↦ ?_
  have hk : ∀ α, ∀ hα : B.Index α, ∀ K, ∀ hK : IsGeneric (B.poset hα) K,
      CanjarIteration.Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) U := by
    refine fun _ hα _ hK ↦ B.unbounded_of_traces_or_keep hU hi hu ?_ hα hK
    intro β hβ _ K hK hu'
    rcases hB.step β hβ with h' | h'
    · exact .inl (forest_traces h' hK)
    exact .inr (((or_self_iff.mp h').choose_spec.2 K hK).2 hu').keep
  obtain ⟨hsplit, hcov⟩ := (often hB.left).large hk hG
  have hb := CanjarIteration.boundingNumberEqAleph1In (K := (M.extend _ hG).carrier)
    (subset_genericExtension _ hG.one_mem) (B.aleph1_stage _ hG) (hk _ B.index_top G hG)
    hf hff huf
  exact .of_canjar hsplit hb hcov

/-- Cell 7 with a strict power gap, no Souslin trees and covered nodes. -/
theorem exists_coveredNodes_narrow_power : ∃ N : CTM.{u},
    (withoutTree true true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ CoveredNodesIn N.carrier := by
  obtain ⟨M, A, S, h, hS, hs, hc⟩ := TraceForest.exists_ground_nodes.{u}
  obtain ⟨J, hJ, hi⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
  have hL := Narrow.levels_mem hJ
  have hh := followable_choice h.ch (centredChoice_narrow hL)
  obtain ⟨B, ρ, hB⟩ := exists_forestSchedule h hh hh
  refine hB.profile h hS hs hc (fun _ _ ↦ centred) fun G hG ↦ ?_
  have ht : B.Traced questions := by
    intro β hβ hg K hK
    rcases hB.step β hβ with h' | h'
    · exact .inr (.inl (Book.uniformTraces_of_countable hβ hg hK (forest_traces h' hK)))
    obtain ⟨e, he, hk⟩ := ((or_self_iff.mp h').choose_spec.2 K hK).2
    have hv : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    obtain ⟨c, hcm, hcl, -⟩ := hk.exists_clustered (hv hL) (hv aleph1In_mem) he
    exact .inl ⟨c, hcm, hcl⟩
  obtain ⟨hb, hsplit, -⟩ := B.small_of_traced h.ch ht hG
  obtain ⟨hn, hcov⟩ := Narrow.not_meagreUniformity_and_not_meagreCovering hJ hi hL
    (often hB.left) hG
  exact .of_iteratedRandom hsplit hb hcov hn

assert_standard_axioms exists_coveredNodes_canjar_power
assert_standard_axioms exists_coveredNodes_narrow_power

end TopologyByExample.Forcing.PnRows
