/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.StageRule
public import TopologyByExample.Forcing.HechlerSplitting.Transfer
public import TopologyByExample.Forcing.CantorSpace.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A symmetric first coordinate

The table records the bits set to one by conditions in a presentation of tree forcing.
Every finite change of the generic branch is again covered by the same ground set of
nodes. Label these nodes by distinct reals and number them in order of height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTree

open TransitiveModel

/-- The support of the branch obtained from the filter `F` on the first coordinate. -/
def branch (W D F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun ξ ↦ ∃ i ∈ F, ZFSet.pair i ξ ∈ D) W

/-- The prefix through the bit at `ξ`, tagged by its last coordinate. -/
def node (A ξ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair ξ (A ∩ insert ξ ξ)

theorem branch_mem {V : Set ZFSet.{u}} [TransitiveModel V] {W D F : ZFSet.{u}}
    (hw : W ∈ V) (hd : D ∈ V) (hf : F ∈ V) : branch W D F ∈ V :=
  sep_mem_of_definable (by zfdef) hw

theorem node_mem_of_mem {V : Set ZFSet.{u}} [TransitiveModel V]
    {A ξ : ZFSet.{u}} (ha : A ∈ V) (hξ : ξ ∈ V) : node A ξ ∈ V :=
  pair_mem hξ (inter_mem ha (insert_mem hξ hξ))

/-- The first order, decision table, action, set of successor nodes, node labels and
height-respecting numbers, respectively. -/
structure Start (V : Set ZFSet.{u}) [TransitiveModel V] (R D π N z j : ZFSet.{u}) : Prop where
  mem : R ∈ V
  sub : R ⊆ ZFSet.prod (aleph1In V) (aleph1In V)
  order : StageRule.IsCountablePreorder V R
  table : D ∈ V
  action : π ∈ V
  func : ∀ g ∈ finSubsetsIn V (aleph1In V),
    ZFSet.IsFunc (aleph1In V) (aleph1In V) (apply π g)
  top : ∀ g ∈ finSubsetsIn V (aleph1In V), apply (apply π g) ∅ = ∅
  id : ∀ i ∈ aleph1In V, apply (apply π ∅) i = i
  mul : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ h ∈ finSubsetsIn V (aleph1In V),
    ∀ i ∈ aleph1In V, apply (apply π g) (apply (apply π h) i) =
      apply (apply π ((g \ h) ∪ (h \ g))) i
  order_iff : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ i ∈ aleph1In V, ∀ k ∈ aleph1In V,
    ZFSet.pair (apply (apply π g) i) (apply (apply π g) k) ∈ R ↔ ZFSet.pair i k ∈ R
  fixed : ∀ i ∈ aleph1In V, ∃ γ ∈ aleph1In V, ∀ δ ∈ aleph1In V,
    γ ∈ δ → apply (apply π {δ}) i = i
  nodes : N ∈ V
  labels : z ∈ V
  label : IsInjection N (cantorRealsIn V) z
  numbers : j ∈ V
  num : IsInjection N (aleph1In V) j
  num_mono : ∀ {ξ X η Y}, ZFSet.pair ξ X ∈ N → ZFSet.pair η Y ∈ N → ξ ∈ η →
    apply j (ZFSet.pair ξ X) ∈ apply j (ZFSet.pair η Y)
  node_mem : ∀ {F}, Hechler.IsGenericSet V (aleph1In V) R F →
    ∀ {g}, g ∈ finSubsetsIn V (aleph1In V) → ∀ {ξ}, ξ ∈ aleph1In V →
      node ((branch (aleph1In V) D F \ g) ∪ (g \ branch (aleph1In V) D F)) ξ ∈ N
  branch_flip : ∀ {g}, g ∈ finSubsetsIn V (aleph1In V) →
    ∀ {F F'}, Hechler.IsGenericSet V (aleph1In V) R F →
      Hechler.IsGenericSet V (aleph1In V) R F' →
      (∀ i ∈ aleph1In V, i ∈ F ↔ apply (apply π g) i ∈ F') →
        branch (aleph1In V) D F' =
          (branch (aleph1In V) D F \ g) ∪ (g \ branch (aleph1In V) D F)

end TopologyByExample.Forcing.OrbitTree
