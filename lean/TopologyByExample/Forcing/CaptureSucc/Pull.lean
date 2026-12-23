/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSucc.Read

/-!
# Pulling Borel events to the last forcing

The assembled successor extension is the iterated extension by the
prefix and the final tree forcing. Thus a Borel event on the successor
pulls back to a Borel event on the tree forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSucc

open TransitiveModel CaptureTraces CaptureIteration CapturePatterns
open CaptureStart CaptureEvents

variable {M : CTM.{u}} {C : Plan M.carrier} {G H K : Set ZFSet.{u}}
  {X i j b w x y z v m n A B D S T E F Y L f g α β a p q r s t u U R : ZFSet.{u}}

open CaptureIteration.Plan

variable {J : C.Iter f (insert i i)} (L : Link J a U Y)

/-- A Borel test is still a Borel test in a larger model. -/
theorem test_up {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {P : ZFSet.{u} → Prop} (h : V ⊆ W) (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (hp : Test V X m P) : Test W X m P := by
  rw [CaptureTraces.Test, tuples_ext h hx hm]
  exact borel_ext h hx hm hp

/-- The two extensions agree when the prefix and the last tree filter are given first. -/
theorem assemble_extension (hG : IsGeneric J.prev.poset G) (hK : IsGeneric (L.system hG).poset K) :
    (M.extend _ (L.assemble_generic hG hK)).carrier =
      ((M.extend _ hG).extend _ hK).carrier := by
  have same (G' K' : Set ZFSet.{u}) (hg : IsGeneric J.prev.poset G')
      (hk : IsGeneric (L.system hg).poset K') (eg : G' = G) (ek : K' = K) :
      ((M.extend _ hg).extend _ hk).carrier = ((M.extend _ hG).extend _ hK).carrier := by
    subst G' K'
    rfl
  exact (L.extension (L.assemble_generic hG hK)).trans
    (same _ _ _ _ (L.project_assemble hG hK) (L.trees_assemble hG hK))

/-- The pullback of a Borel name to the final tree forcing is Borel. -/
theorem pull_borel (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hG : IsGeneric J.prev.poset G) (he : Borel J.poset X m E) :
    Borel (L.system hG).poset X m (L.pull hG (tuples M.carrier X m) E) := by
  have h₁ : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  apply Borel.of_happens _ (h₁ hx) hm
  · intro K hK
    have ha := L.assemble_generic hG hK
    have h₂ : M.carrier ⊆ (M.extend _ ha).carrier := subset_genericExtension _ ha.one_mem
    have hv : (M.extend _ ha).carrier ⊆ ((M.extend _ hG).extend _ hK).carrier :=
      (assemble_extension L hG hK).subset
    refine (test_up hv (h₂ hx) hm (he.happens hx hm ha)).of_iff fun t ht ↦ ?_
    rw [tuples_ext (h₂.trans hv) hx hm] at ht
    exact (L.happens_pull hG hK ht).symm
  rw [tuples_ext h₁ hx hm]
  exact L.pull_code hG hT he.mem

end TopologyByExample.Forcing.CaptureSucc
