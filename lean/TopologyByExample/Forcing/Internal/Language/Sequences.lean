/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Language.Covers
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Sequences on a transitive model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Language

open TransitiveModel ZFFormula
open scoped MembershipModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

open MembershipModel.Topology

variable {w x y n X Y A B τ U V g f D : Obj M}

theorem valueIn (hf : (view M).Maps X Y f) (hn : n ∈ X) :
    ValueIn (view M) f n U ↔ apply f.val n.val ∈ U.val := by
  have h := maps.mp hf
  constructor
  · rintro ⟨y, hy, he⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc h) (edge_iff.mp he)]
    exact hy
  intro hv
  exact ⟨⟨_, trans U.property hv⟩, hv, edge_iff.mpr (pair_apply_mem_of_isFunc h hn)⟩

theorem cofinal : Cofinal (view M) (omega M) A ↔ ∀ n ∈ ZFSet.omega, ∃ k ∈ A.val, n ∈ k :=
  all_mem (a := omega M) fun _ _ ↦ ex_mem fun _ _ ↦ mem

theorem along (hf : (view M).Maps (omega M) X f) (ha : A ⊆ omega M) :
    Along (view M) (omega M) τ f A y ↔
      Internal.ConvergesAlong τ.val f.val A.val y.val :=
  all_mem fun _ _ ↦ imp_congr mem (ex_mem (a := omega M) fun _ _ ↦
    all_mem fun _ hn ↦ imp_congr mem (valueIn hf (ha _ hn)))

theorem seqCompact : SeqCompact (view M) (omega M) X τ ↔ Internal.SeqCompact M X.val τ.val := by
  refine all_maps (a := omega M) fun f hf ↦ ex_sub (a := omega M) fun A ha ↦ ?_
  refine and_congr ?_ (ex_mem fun _ _ ↦ along hf ha)
  exact cofinal.trans (and_iff_right (included.mp ha)).symm

theorem sequential : Sequential (view M) (omega M) X τ ↔ Internal.Sequential M X.val τ.val :=
  all_sub fun _ _ ↦ imp_congr (all_maps (a := omega M) fun _ hf ↦ all_mem fun _ _ ↦
    imp_congr (along hf (fun _ h ↦ h)) mem) closed

theorem t_iff : T (view M) ↔ Internal.T M :=
  exists_naturals.trans (spaces fun _ _ _ ↦ imp_congr compact (imp_congr hausdorff
    (imp_congr small seqCompact)))

theorem a_iff : MembershipModel.Topology.A (view M) ↔ Internal.A M :=
  exists_naturals.trans (spaces fun _ _ _ ↦ imp_congr compact (imp_congr hausdorff
    (imp_congr countablyTight sequential)))

theorem v_iff : MembershipModel.Topology.V (view M) ↔ Internal.V M :=
  exists_naturals.trans (spaces fun _ _ _ ↦ imp_congr compact (imp_congr hausdorff
    (imp_congr separable (imp_congr seqCompact small))))

end TopologyByExample.Forcing.Language
