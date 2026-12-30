/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Tree
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.Real.Cardinality

/-!
# Schedules of colours and binary markers

Every fibre in either schedule must be unbounded. For colours in
the unit interval this uses the continuum hypothesis. The marker
schedule needs only the size of the tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

open Cardinal hiding univ

/-- Cardinality of the height set. -/
theorem mk_height : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [mk_toType, Ordinal.card_omega]

/-- Countable levels and a node at every height give exactly
aleph one nodes. -/
theorem mk_tree (T : SouslinDowker.Tree) : #T.Node = ℵ₁ := by
  have ex (a : OmegaOne) : ∃ f : {s | T.height s = a} → ℕ, Injective f := by
    have := (T.countable_level a).to_subtype
    exact Countable.exists_injective_nat _
  choose f hf using ex
  let e (s : T.Node) := (T.height s,f (T.height s) ⟨s,rfl⟩)
  have he : Injective e := by
    intro s t h
    have hu (u : T.Node) (a : OmegaOne) (ha : T.height u = a) :
        (e u).2 = f a ⟨u,ha⟩ := by subst a; rfl
    have hst : T.height s = T.height t := congrArg Prod.fst h
    exact congrArg Subtype.val (hf (T.height t)
      ((hu s _ hst).symm.trans (congrArg Prod.snd h)))
  have hb : #(OmegaOne × ℕ) = #OmegaOne := by
    rw [mk_prod,lift_id,lift_id,mk_nat,mul_eq_left (aleph0_le_mk _)
      (aleph0_le_mk _) aleph0_ne_zero]
  rw [← mk_height]
  exact le_antisymm ((mk_le_of_injective he).trans_eq hb) (mk_le_of_surjective T.onto)

/-- Every nonempty set of size at most aleph one admits a listing
on the countable ordinals in which each value recurs cofinally. -/
theorem recurring {A : Type} [Nonempty A] (ha : #A ≤ ℵ₁) :
    ∃ f : OmegaOne → A, ∀ x a, ∃ b, a ≤ b ∧ f b = x := by
  have hc : #(A × OmegaOne) ≤ #OmegaOne := by
    rw [mk_prod,lift_id,lift_id,mk_height]
    calc
      #A * ℵ₁ ≤ ℵ₁ * ℵ₁ := by gcongr
      _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  obtain ⟨e⟩ := (le_def _ _).mp hc
  refine ⟨Prod.fst ∘ invFun e,fun x a ↦ ?_⟩
  have hu : ∃ i, a ≤ e (x,i) := by
    by_contra! h
    let g (i : OmegaOne) : Iio a := ⟨_,h i⟩
    have := (OmegaOne.countable_Iio a).to_subtype
    have hg : Injective g := fun _ _ he ↦
      (Prod.mk.inj (e.injective (congrArg Subtype.val he))).2
    exact not_countable_univ (α := OmegaOne)
      (countable_of_injective_of_countable_image hg.injOn (to_countable _))
  obtain ⟨i,hi⟩ := hu
  exact ⟨_,hi,by rw [comp_apply,leftInverse_invFun e.injective]⟩

/-- A binary tree with cofinal schedules of markers and colours. -/
structure Data (Y : Type) where
  /-- The normal binary Souslin tree. -/
  tree : BinarySouslinTree
  /-- A marker at each height. -/
  mark : OmegaOne → tree.Node
  /-- Every node is marked at unboundedly many heights. -/
  fresh : ∀ x a, ∃ b, a ≤ b ∧ mark b = x
  /-- The colour used for each level. -/
  paint : OmegaOne → Y
  /-- Above every height every colour occurs. -/
  colours : ∀ y a, ∃ b, a ≤ b ∧ paint b = y

/-- The two schedules exist whenever there are at most aleph one colours. -/
def data {Y : Type} [Nonempty Y] (ht : ExistsBinarySouslinTree) (hc : #Y ≤ ℵ₁) : Data Y := by
  let T := Classical.choice ht
  have hm : #T.Node ≤ ℵ₁ := (mk_tree (SouslinDowker.ofBinary T)).le
  exact ⟨T,(recurring hm).choose,(recurring hm).choose_spec,
    (recurring hc).choose,(recurring hc).choose_spec⟩

/-- Under CH the entire unit interval can serve as the colour space. -/
def interval (ht : ExistsBinarySouslinTree) (ch : 𝔠 = ℵ₁) : Data unitInterval :=
  data ht ((mk_set_le _).trans_eq (mk_real.trans ch))

end TopologyByExample.ProjectiveTree
