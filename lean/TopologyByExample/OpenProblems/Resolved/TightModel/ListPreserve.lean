/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ListMaster

/-!
# Preservation for the finite list construction

Representing tokens and reflection of finite patterns give the
isomorphism condition, properness and preservation of the tree.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

variable {D : Deck V} {x y z a b c d e f i j k p q r u v w m n K L θ h α β δ γ : ZFSet.{u}}

namespace Copies

variable (A : Copies D)

open PartitionForcing

/-- The data still required of the specific arrays in the space forcing. -/
structure Realizes (T : ZFSet.{u}) : Prop where
  /-- The tree belongs to the model. -/
  tree : T ∈ V
  /-- It is initially Souslin. -/
  souslin : IsBinarySouslinTreeIn V T
  /-- Each pair of isomorphic models admits a shared choice of label.
  The first token reflects patterns at its height. -/
  choose : ∀ θ K L h, IsoPair V θ K L h → powersetIn V D.lists ∈ heredCardLtIn V θ →
    D.lists ∈ K → D.order ∈ K → apply h D.lists = D.lists → apply h D.order = D.order →
    ∃ m n, A.Pair K L h m n ∧ A.Reflects K m T

namespace Realizes

variable {A} {T E : ZFSet.{u}} (S : A.Realizes T)

include S

/-- The isomorphism condition with literal movement for the finite lists. -/
theorem pic : IsPicIn V D.poset := by
  apply A.pic
  intro θ K L h I hw hl ho hf he
  obtain ⟨m, n, hh, hr⟩ := S.choose θ K L h I hw hl ho hf he
  exact ⟨m, n, hh, fun _ hp hk ↦ hh.left.master I.model₁ hl hr S.tree S.souslin hp hk⟩

/-- Properness of the list order. -/
theorem proper : IsProperIn V D.poset := S.pic.proper

/-- Bound the marking in the ground model. -/
theorem bounded (hm : Marks D.poset p T E) (hp : p ∈ D.poset.P) :
    ∃ q, D.poset.Le q p ∧ ∃ δ ∈ aleph1In V, Bounded D.poset T E q δ := by
  obtain ⟨θ, hθ, hr, h1, hw, K, hk, hP, hl, hE, hpk⟩ :=
    RowHitting.exists_submodel D.poset hm.mem hp
  obtain ⟨i, hi, ha⟩ := IsoPair.refl hθ hr h1 hk
  obtain ⟨m, _, hh, hf⟩ := S.choose θ K K i hi hw hP hl (ha _ hP) (ha _ hl)
  have H := hh.left
  exact ⟨_, H.append hp (subset_model hi.model₁ hp hpk), _, D.countable _ H.valid,
    H.bounded hi.model₁ hP hf hp hpk hE hm⟩

end Realizes

/-- The fixed binary tree is Souslin after the finite list step. -/
theorem Realizes.preserve {M : CTM.{u}} {D : Deck M.carrier} {A : Copies D}
    {T : ZFSet.{u}} (S : A.Realizes T) {G : Set ZFSet.{u}} (hg : IsGeneric D.poset G) :
    IsBinarySouslinTreeIn (M.extend _ hg).carrier T :=
  souslin_of_bounded M hg S.tree S.souslin (proper_preserves_aleph1 M _ S.proper hg)
    fun _ _ ↦ S.bounded

end Copies

end TopologyByExample.Forcing.LevelSelection
