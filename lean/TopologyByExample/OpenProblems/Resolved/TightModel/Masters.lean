/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Level

/-!
# Paired total masters with an optional final insertion

The two kinds of dense extension problems can be treated separately.
Ordinary dense sets give the isomorphism condition. A dense marking
of a tree gives the preservation test for that tree.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : System V}
  {θ K L h U p q a b t w : ZFSet.{u}}
  {W : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {T E δ Z : ZFSet.{u}}

open PartitionForcing

/-- Data for inserting a fixed set Z of entries at the limit of a run.
The bound on future entries need not contain Z. -/
structure Insertion (S : System V) (θ K L h U Z : ZFSet.{u}) : Prop
    extends Frame S θ K L h U where
  /-- A schedule of inspections sufficient for the limit to admit Z. -/
  inspect : ∃ W R, Guards S K h U W R ∧ ∀ z ∈ V, IsCountableIn V z → z ⊆ S.base →
    Guarded U W R z → z ∪ Z ∈ S.poset.P

/-- The ordinary dense-extension problem in a pair of models. -/
def DenseSteps (S : System V) (K h U : ZFSet.{u}) : Prop :=
  ∀ p ∈ side S K, ∀ a ∈ U, both h p ⊆ a → ∀ D ∈ K, D ⊆ S.poset.P →
    S.poset.IsDense D → ∃ q ∈ side S K, p ⊆ q ∧ both h q ⊆ a ∧ q ∈ D

/-- The tree version for an individual marking below p. -/
def TreeSteps (S : System V) (K h U p T E δ : ZFSet.{u}) : Prop :=
  ∀ q ∈ side S K, ∀ a ∈ U, both h q ⊆ a → ∀ t ∈ level T δ,
    ∃ r ∈ side S K, q ⊆ r ∧ both h r ⊆ a ∧ MarkAt S p E t r

namespace Insertion

variable (I : Insertion S θ K L h U Z)

include I

/-- Fuse while retaining one other achievable family of tasks. -/
theorem fuse (hp : p ∈ side S K) {X : ZFSet.{u} → Prop} (hX : Achievable S K h U X) :
    ∃ z, S.poset.Le (z ∪ Z) p ∧ X z := by
  obtain ⟨W, R, G, hs⟩ := I.inspect
  obtain ⟨z, hv, hc, hb, hpz, hg, hx⟩ := I.toFrame.realize
    ((I.toFrame.protect G).and hX) hp
  exact ⟨z, S.le_iff.mpr ⟨hs z hv hc hb hg, (ZFSet.mem_inter.mp hp).2,
    fun _ h ↦ ZFSet.mem_union.mpr (.inl (hpz h))⟩, hx⟩

/-- Insert Z at a paired total master. -/
theorem master (hd : DenseSteps S K h U) (hp : p ∈ side S K) :
    ∃ q, S.poset.Le q p ∧ Z ⊆ q ∧ PairedMaster S.poset K h q := by
  obtain ⟨z, he, hm⟩ := I.fuse hp (I.toFrame.dense hd)
  exact ⟨_, he, fun _ h ↦ ZFSet.mem_union.mpr (.inr h),
    I.toFrame.paired he.mem_left (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hm⟩

/-- A lower bound that forces every node on and above a single level
into the marked dense open set. -/
theorem mark (hT : T ∈ V) (ht : IsBinarySouslinTreeIn V T)
    (hδ : δ ∈ aleph1In V) (hm : Marks S.poset p T E) (hp : p ∈ side S K)
    (he : TreeSteps S K h U p T E δ) :
    ∃ q, S.poset.Le q p ∧ Bounded S.poset T E q δ := by
  obtain ⟨z, hq, hz⟩ := I.fuse hp (marks_tasks hT ht hδ hm (ZFSet.mem_inter.mp hp).2 he)
  exact ⟨_, hq, hz _ hq.mem_left (S.le_iff.mp hq).2.2
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))⟩

end Insertion

/-- Sufficient data for a system with a distinguished tree. -/
structure Preserves (S : System V) (T : ZFSet.{u}) : Prop where
  /-- The insertion schedule for a pair of isomorphic submodels. -/
  schedule : ∀ θ K L h, IsoPair V θ K L h → powersetIn V S.poset.P ∈ heredCardLtIn V θ →
    S.poset.P ∈ K → S.poset.le ∈ K → apply h S.poset.P = S.poset.P →
    apply h S.poset.le = S.poset.le →
    ∃ U, Insertion S θ K L h U ∅ ∧ DenseSteps S K h U ∧
      ∀ p ∈ side S K, ∀ E ∈ K, Marks S.poset p T E →
        TreeSteps S K h U p T E (PPointLimit.Model.height V K)

namespace Preserves

variable (P : Preserves S T)

include P

/-- The total isomorphism condition, with no restriction on labels. -/
theorem totalPic (A : ZFSet.{u}) : TotalPicOn A S.poset := by
  intro θ K L h hi _ hp hP hl hfix hfl p hc hk
  obtain ⟨U, I, hd, -⟩ := P.schedule θ K L h hi hp hP hl hfix hfl
  obtain ⟨q, he, -, hm⟩ := I.master hd (ZFSet.mem_inter.mpr ⟨hk, hc⟩)
  exact ⟨q, he, hm⟩

/-- The unrestricted isomorphism condition used by ProperIteration. -/
theorem pic : IsPicIn V S.poset := by
  intro θ K L h hi
  exact (P.totalPic ∅).pic θ K L h hi fun x hx ↦ (ZFSet.notMem_empty x hx).elim

/-- Total properness for the countable capture argument. -/
theorem total : RowHitting.TotallyProper V S.poset := (P.totalPic ∅).total

/-- Properness for the countable support iteration. -/
theorem proper : IsProperIn V S.poset := (P.totalPic ∅).pic.proper

/-- The bounded marking criterion. -/
theorem bounded (hT : T ∈ V) (ht : IsBinarySouslinTreeIn V T)
    (hm : Marks S.poset p T E) (hp : p ∈ S.poset.P) :
    ∃ q, S.poset.Le q p ∧ ∃ δ ∈ aleph1In V, Bounded S.poset T E q δ := by
  obtain ⟨θ, hθ, hr, h1, hw, K, hk, hP, hl, hE, hpk⟩ :=
    RowHitting.exists_submodel S.poset hm.mem hp
  obtain ⟨i, hi, ha⟩ := IsoPair.refl hθ hr h1 hk
  obtain ⟨U, I, -, he⟩ := P.schedule θ K K i hi hw hP hl (ha _ hP) (ha _ hl)
  have hs : p ∈ side S K := ZFSet.mem_inter.mpr ⟨hpk, hp⟩
  have hδ := hi.model₁.height_mem
  obtain ⟨q, hq, hb⟩ := I.mark hT ht hδ hm hs (he p hs E hE hm)
  exact ⟨_, hq, _, hδ, hb⟩

end Preserves

/-- Preservation for one step, in the form required at successor stages. -/
theorem Preserves.souslin {M : CTM.{u}} {S : System M.carrier} (P : Preserves S T)
    (hT : T ∈ M.carrier) (ht : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}}
    (hg : IsGeneric S.poset G) : IsBinarySouslinTreeIn (M.extend _ hg).carrier T :=
  souslin_of_bounded M hg hT ht (proper_preserves_aleph1 M _ P.proper hg)
    fun _ _ ↦ P.bounded hT ht

end TopologyByExample.Forcing.TreePromises
