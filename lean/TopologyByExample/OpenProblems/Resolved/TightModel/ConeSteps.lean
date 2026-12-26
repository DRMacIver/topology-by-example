/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Restrictions

/-!
# Dense extensions respecting prescribed omissions

The combinatorial hypothesis is local. On the desired tree node, a
pattern from the submodel must admit arbitrarily late rows covering
the prescribed omissions on all positive points of the submodel.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit PartitionForcing

namespace Table

variable (D : Table V) {p q t a b z f u x y d g v r i : ZFSet.{u}}

variable {θ K L h Z E : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A pattern can simulate each restriction at arbitrarily late nodes
along any required branch to the height of K. -/
structure Reads (θ K L h Z : ZFSet.{u}) : Prop where
  /-- Directed restrictions on entries. -/
  limits : Limits D.forcing θ K L h Z
  /-- The tree is Souslin. -/
  souslin : IsBinarySouslinTreeIn V D.T
  /-- All the parameters needed for elementarity. -/
  present : D.Present K
  /-- The restrictions forbid only positive points. -/
  points : ∀ z ∈ Z, z ⊆ D.X
  /-- Every positive on the right of a merged condition is already on the left. -/
  same : ∀ q ∈ side D.forcing K, ∀ x ∈ both h q, x ∈ D.X → x ∈ q
  /-- Read a finite set of requirements by a single pattern. -/
  pattern : ∀ z ∈ Z, ∀ t ∈ level D.T (Model.height V K),
    ∃ u ∈ D.U, u ∈ K ∧ ∀ α ∈ Model.height V K, ∃ d ∈ D.T, d ∈ K ∧ d ⊆ t ∧
      α ⊆ dom d ∧ ∃ y ∈ D.toScheme.sets, y ∈ K ∧ ZFSet.pair u (ZFSet.pair d y) ∈ D.rules ∧
        ∀ x ∈ K, x ∈ z → x ∈ y

namespace Reads

variable {D} (C : D.Reads θ K L h Z)

include C

/-- The requested dense extension can be read at any prescribed node at
the height of the first model. -/
theorem extend (hr : D.Request R) (hi : Internal K R) (hp : p ∈ side D.forcing K)
    (ha : a ∈ bounds V K L Z) (hs : both h p ⊆ a)
    (ht : t ∈ level D.T (Model.height V K)) :
    ∃ q ∈ side D.forcing K, p ⊆ q ∧ both h q ⊆ a ∧ R t q := by
  have H := C.limits.iso.model₁
  obtain ⟨-, z, hz, hc⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨u, hu, huk, hu'⟩ := C.pattern z hz t ht
  obtain ⟨α, hα, hg⟩ := D.below C.souslin H C.present hu huk hp hr hi
  obtain ⟨d, hd, hdk, hdt, hαd, y, hy, hyk, htest, hxy⟩ := hu' α hα
  obtain ⟨q, hq, hsub, hv, hq'⟩ := D.solve H C.present hp hdk hyk hi (hg d hd hαd y hy htest)
  obtain ⟨hk, hqp⟩ := ZFSet.mem_inter.mp hq
  refine ⟨q, hq, hsub, C.limits.keep hq hs hc ?_,
    hr.up d hd t (ZFSet.mem_sep.mp ht).1 hdt q hqp hq'⟩
  intro x hx hxz
  have hxq := C.same q hq x hx (C.points z hz hxz)
  have hxk := H.countable_subset hk (D.forcing.mem_conds.mp hqp).2.2.1 hxq
  exact ZFSet.mem_union.mpr (.inl (hv x hxq (hxy x hxk hxz)))

/-- Ordinary dense sets. -/
theorem dense : DenseSteps D.forcing K h (bounds V K L Z) := by
  intro p hp a ha hs E he _ hd
  obtain ⟨t, ht⟩ := level_nonempty D.tree C.souslin C.limits.iso.model₁.height_mem
  exact C.extend (R := fun _ q ↦ q ∈ E) (D.dense_request (C.limits.iso.model₁.trans he) hd)
    (internal_dense he) hp ha hs ht

/-- Dense markings in the submodel. -/
theorem mark (hp : p ∈ side D.forcing K) (he : E ∈ K) (hm : Marks D.forcing.poset p D.T E) :
    TreeSteps D.forcing K h (bounds V K L Z) p D.T E (Model.height V K) := by
  intro q hq a ha hs t ht
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hp
  exact C.extend (D.mark_request hm hc) (D.internal_mark C.present hk he) hq ha hs ht

/-- The paired master including the prescribed insertions. -/
theorem master {Y W : ZFSet.{u}} {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (H : LocalTests D.forcing K L h Z Y W F) (hp : p ∈ side D.forcing K) :
    ∃ q, D.forcing.poset.Le q p ∧ Y ⊆ q ∧ PairedMaster D.forcing.poset K h q :=
  (C.limits.insertion H).master C.dense hp

end Reads

/-- It remains to give local tests and the combinatorial pattern calculation
for each pair. The resulting forcing is totally proper, satisfies the full
isomorphism condition and preserves the fixed tree. -/
theorem preserves_of_reads
    (H : ∀ θ K L h, IsoPair V θ K L h → powersetIn V D.forcing.poset.P ∈ heredCardLtIn V θ →
      D.forcing.poset.P ∈ K → D.forcing.poset.le ∈ K → apply h D.forcing.poset.P =
      D.forcing.poset.P → apply h D.forcing.poset.le = D.forcing.poset.le →
      ∃ Z W R, D.Reads θ K L h Z ∧ LocalTests D.forcing K L h Z ∅ W R) :
    Preserves D.forcing D.T := by
  constructor
  intro θ K L h hi hp hP hl hfix hfl
  obtain ⟨Z, W, R, C, H⟩ := H θ K L h hi hp hP hl hfix hfl
  exact ⟨_, C.limits.insertion H, C.dense, fun _ hp _ he hm ↦ C.mark hp he hm⟩

end Table

end TopologyByExample.Forcing.TreePromises
