/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Poset
public import TopologyByExample.Forcing.TreePoset.Definable
import all TopologyByExample.Forcing.RandomTrees.Product

/-!
# A uniform definition of the poset for all good ideals

One first-order formula without parameters defines the set of good ideals in every transitive model,
and another one the order of the poset. So the poset can be evaluated over the successive models of
an iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel TreePoset

/-! ### Operations on uniformly definable sets -/

section Operations

variable {F F' : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u}}
  (hm : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], F V ∈ V)
  (hF : Uniform fun V _ ρ ↦ ρ 0 = F V)
  (hm' : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], F' V ∈ V)
  (hF' : Uniform fun V _ ρ ↦ ρ 0 = F' V)

include hm hF

/-- The power set in the model of a uniformly definable set is uniformly definable. -/
theorem uniform_powersetIn : Uniform.{u} fun V _ ρ ↦ ρ 0 = powersetIn V (F V) := by
  refine .eq_value (fun V _ ↦ powersetIn_mem (hm V))
    ((Uniform.subst hm hF (.bounded (PureDelta0.subset 1 0))).of_iff fun V _ ρ hρ ↦ ?_)
  rw [mem_powersetIn (hm V)]
  exact ⟨fun h ↦ ⟨hρ 0, h⟩, fun h ↦ h.2⟩

/-- The set of countable subsets of a uniformly definable set is uniformly definable. -/
theorem uniform_ctbl : Uniform.{u} fun V _ ρ ↦ ρ 0 = ctbl V (F V) := by
  refine .eq_value (fun V _ ↦ ctbl_mem (hm V)) ((Uniform.subst hm hF
    ((Uniform.bounded (PureDelta0.subset 1 0)).and
      (uniform_countable.reindex fun _ ↦ 1))).of_iff fun V _ ρ hρ ↦ ?_)
  rw [mem_ctbl (hm V)]
  exact ⟨fun h ↦ ⟨hρ 0, h⟩, fun h ↦ h.2⟩

/-- The set of finite subsets of a uniformly definable set is uniformly definable. -/
theorem uniform_finSubsetsIn : Uniform.{u} fun V _ ρ ↦ ρ 0 = b3FinSubsetsIn V (F V) := by
  refine .eq_value (fun V _ ↦ b3FinSubsetsIn_mem (hm V)) ((Uniform.subst hm hF
    ((Uniform.bounded (PureDelta0.subset 1 0)).and
      (uniform_finite.reindex fun _ ↦ 1))).of_iff fun V _ ρ hρ ↦ ?_)
  rw [mem_b3FinSubsetsIn (hm V)]
  exact ⟨fun h ↦ ⟨hρ 0, h⟩, fun h ↦ h.2⟩

include hm' hF'

/-- The product of uniformly definable sets is uniformly definable. -/
theorem uniform_prod : Uniform.{u} fun V _ ρ ↦ ρ 0 = ZFSet.prod (F V) (F' V) := by
  refine .eq_value (fun V _ ↦ prod_mem (hm V) (hm' V)) ((Uniform.subst hm hF
    (Uniform.subst hm' hF' (.bounded (.bex 1 (.bex 1 (PureDelta0.isPair 1 0 4)))))).of_iff
      fun V _ ρ _ ↦ ?_)
  exact ZFSet.mem_prod.symm

end Operations

/-! ### The poset -/

/-- The set of good ideals is uniformly definable. -/
theorem uniform_goods : Uniform.{u} fun V _ ρ ↦ ρ 0 = goods V := by
  have hW (V : Set ZFSet.{u}) [TransitiveModel V] : aleph1In V ∈ V := aleph1In_mem
  have hC (V : Set ZFSet.{u}) [TransitiveModel V] : ctbl V (aleph1In V) ∈ V := ctbl_mem (hW V)
  have h := pureDelta0_goodForm.{u}.reindex
    (fun | 0 => 5 | 1 => 4 | 2 => 3 | 3 => 2 | 4 => 1 | _ => 0)
  refine .eq_value (fun _ ↦ goods_mem) ((Uniform.subst hW uniform_aleph1
    (Uniform.subst hC (uniform_ctbl hW uniform_aleph1)
    (Uniform.subst (fun V _ ↦ b3FinSubsetsIn_mem (hW V)) (uniform_finSubsetsIn hW uniform_aleph1)
    (Uniform.subst (fun V _ ↦ ctbl_mem (hC V))
      (uniform_ctbl hC (uniform_ctbl hW uniform_aleph1))
    (Uniform.subst (fun V _ ↦ powersetIn_mem (hW V)) (uniform_powersetIn hW uniform_aleph1)
      (.bounded ((PureDelta0.subset 5 3).and h))))))).of_iff fun V _ ρ hρ ↦ ?_)
  rw [goods, ZFSet.mem_sep]
  constructor
  · rintro ⟨hs, h⟩
    have hI := (mem_powersetIn (hC V)).mpr ⟨hρ 0, hs⟩
    exact ⟨hI, (goodForm_iff hI).mp h⟩
  · rintro ⟨hI, h⟩
    exact ⟨((mem_powersetIn (hC V)).mp hI).2, (goodForm_iff hI).mpr h⟩

/-- The set of points is uniformly definable. -/
theorem uniform_points : Uniform.{u} fun V _ ρ ↦ ρ 0 = points V :=
  uniform_prod (fun _ ↦ goods_mem) uniform_goods (fun _ ↦ aleph1In_mem) uniform_aleph1

/-- The set of promises is uniformly definable. -/
theorem uniform_promises : Uniform.{u} fun V _ ρ ↦ ρ 0 = promises V :=
  uniform_prod (fun _ ↦ b3FinSubsetsIn_mem goods_mem)
    (uniform_finSubsetsIn (fun _ ↦ goods_mem) uniform_goods)
    (fun _ ↦ powersetIn_mem (ctbl_mem points_mem))
    (uniform_powersetIn (fun _ ↦ ctbl_mem points_mem)
      (uniform_ctbl (fun _ ↦ points_mem) uniform_points))

/-- The bounded form of the statement that a set of points keeps all promises in `S`. -/
private theorem forall_holds_iff {V : Set ZFSet.{u}} [TransitiveModel V] {x S : ZFSet.{u}}
    (hS : S ⊆ promises V) : (∀ F Y, ZFSet.pair F Y ∈ S → Holds V x F Y) ↔
      ∀ t ∈ S, ∃ F Y, t = ZFSet.pair F Y ∧
        HoldsForm (aleph1In V) (ctbl V (points V)) (b3FinSubsetsIn V (points V)) F Y x := by
  constructor
  · intro h t ht
    obtain ⟨F, -, Y, -, rfl⟩ := ZFSet.mem_prod.mp (hS ht)
    obtain ⟨hF, hf⟩ := (pair_mem_promises.mp (hS ht)).1
    exact ⟨F, Y, rfl, (holdsForm_iff hF hf).mpr (h F Y ht)⟩
  · intro h F Y ht
    obtain ⟨F', Y', he, h⟩ := h _ ht
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hF, hf⟩ := (pair_mem_promises.mp (hS ht)).1
    exact (holdsForm_iff hF hf).mp h

/-- The set of conditions is uniformly definable. -/
theorem uniform_idealConds : Uniform.{u} fun V _ ρ ↦ ρ 0 = idealConds V := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 8 = ZFSet.pair (ρ 1) (ρ 0) ∧
      ρ 1 ⊆ ρ 6 ∧ ρ 0 ⊆ ρ 5 ∧
      (∀ I ∈ ρ 7, ∃ s ∈ I, ∀ a ∈ ρ 4, ZFSet.pair I a ∈ ρ 1 → a ∈ s) ∧
      ∀ t ∈ ρ 0, ∃ F Y, t = ZFSet.pair F Y ∧ HoldsForm (ρ 4) (ρ 3) (ρ 2) F Y (ρ 1)) :=
    (PureDelta0.isPair 1 0 8).and ((PureDelta0.subset 1 6).and ((PureDelta0.subset 0 5).and
      ((PureDelta0.ball 7 (.bex 0 (.ball 6 ((PureDelta0.pair_mem 2 0 4).imp (.mem 0 1))))).and
        (.ball 0 (.bex_pair 0 (pureDelta0_holdsForm 7 6 5 1 0 4))))))
  refine .eq_value (fun _ ↦ idealConds_mem) ((Uniform.subst (fun _ ↦ goods_mem) uniform_goods
    (Uniform.subst (fun _ ↦ points_mem) uniform_points
    (Uniform.subst (fun _ ↦ promises_mem) uniform_promises
    (Uniform.subst (fun _ ↦ aleph1In_mem) uniform_aleph1
    (Uniform.subst (fun _ ↦ ctbl_mem points_mem) (uniform_ctbl (fun _ ↦ points_mem) uniform_points)
    (Uniform.subst (fun _ ↦ b3FinSubsetsIn_mem points_mem)
      (uniform_finSubsetsIn (fun _ ↦ points_mem) uniform_points)
      (((uniform_countable.reindex (fun _ ↦ 1)).and
        (uniform_countable.and (.bounded h))).ex.ex))))))).of_iff fun V _ ρ _ ↦ ?_)
  constructor
  · rintro ⟨x, hx, S, hS, hxc, hSc, he, hxs, hSs, hfit, h⟩
    rw [show ρ 0 = ZFSet.pair x S from he]
    exact mem_idealConds.mpr ⟨⟨hx, hxs, hxc⟩, ⟨hS, hSs, hSc⟩, hfit, (forall_holds_iff hSs).mpr h⟩
  · intro hp
    obtain ⟨x, S, he⟩ := exists_of_mem_idealConds hp
    obtain ⟨⟨hx, hxs, hxc⟩, ⟨hS, hSs, hSc⟩, hfit, h⟩ := mem_idealConds.mp (he ▸ hp)
    exact ⟨x, hx, S, hS, hxc, hSc, he, hxs, hSs, hfit, (forall_holds_iff hSs).mp h⟩

/-- **Uniform definability.** One formula without parameters defines the order of the poset in
every transitive model. -/
theorem uniform_idealLe : Uniform.{u} fun V _ ρ ↦ (idealPoset V).Le (ρ 0) (ρ 1) :=
  (Uniform.subst (fun _ ↦ idealConds_mem) uniform_idealConds (.bounded ((PureDelta0.mem 1 0).and
    ((PureDelta0.mem 2 0).and (pureDelta0_condLe 1 2))))).of_iff
      fun _ _ _ _ ↦ idealPoset_le_iff.symm

end TopologyByExample.Forcing.RandomTrees
