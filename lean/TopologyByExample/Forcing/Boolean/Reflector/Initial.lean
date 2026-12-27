/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reflector.Atoms
public import TopologyByExample.Forcing.Boolean.Reflector.Localization

/-!
# Initial objects before and after completion

The unique arrow from the one-point forcing to an arbitrary target
is inverted by completion precisely when all pairs of conditions
in the target are compatible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R S : ForcingPoset M}

open TransitiveModel CompleteEmbedding

variable {A p q : ZFSet.{u}}

/-- The one-point poset is an initial object for complete embeddings. -/
def initial (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M :=
  atomicChoice (empty_mem M)

theorem initial_eq_one (hp : p ∈ (initial M).P) : p = (initial M).one :=
  (mem_insert_iff.mp hp).resolve_right (notMem_empty _)

theorem initial_graph (Q : ForcingPoset M) :
    IsFunc (initial M).P Q.P (prod (initial M).P {Q.one}) := by
  refine ⟨?_, fun p hp => ⟨Q.one, pair_mem_prod.mpr ⟨hp, mem_singleton.mpr rfl⟩,
    fun _ hy => mem_singleton.mp (pair_mem_prod.mp hy).2⟩⟩
  intro x hx
  obtain ⟨p, hp, q, hq, rfl⟩ := mem_prod.mp hx
  obtain rfl := mem_singleton.mp hq
  exact pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩

theorem initial_graph_apply (hp : p ∈ (initial M).P) :
    apply (prod (initial M).P {Q.one}) p = Q.one :=
  apply_eq_of_mem (isFunction_of_isFunc (initial_graph Q))
    (pair_mem_prod.mpr ⟨hp, mem_singleton.mpr rfl⟩)

/-- Send the unique condition to the weakest condition of Q. -/
def fromInitial (Q : ForcingPoset M) : CompleteEmbedding (initial M) Q where
  fn := prod (initial M).P {Q.one}
  fn_mem := prod_mem (initial M).P_mem (singleton_mem Q.one_mem)
  isFunc := initial_graph Q
  map_one := initial_graph_apply (initial M).one_mem_P
  mono := by
    intro p hp q hq _
    rw [initial_graph_apply hp, initial_graph_apply hq]
    exact .refl Q.one_mem_P
  incompat := by
    intro p hp q hq he
    exfalso
    apply he
    rw [initial_eq_one hp, initial_eq_one hq]
    exact .refl (initial M).one_mem_P
  reduction := by
    intro q hq
    refine ⟨_, (initial M).one_mem_P, fun p hp _ => ?_⟩
    rw [initial_graph_apply hp]
    exact (Compat.of_le (le_one' hq)).symm

theorem fromInitial_unique (i : CompleteEmbedding (initial M) Q) : i = Q.fromInitial := by
  apply CompleteEmbedding.ext
  intro p hp
  rw [initial_eq_one hp, i.map_one, Q.fromInitial.map_one]

theorem fromInitial_apply (hp : p ∈ (initial M).P) : apply Q.fromInitial.fn p = Q.one :=
  initial_graph_apply hp

/-- An initial object in the reflective subcategory is the positive
completion of the one-point poset. -/
abbrev uniqueFromCompletedInitial (h : Local Q) :
    Unique (CompleteEmbedding (initial M).booleanPoset Q) where
  default := Q.fromInitial.descend ((local_iff Q).mp h)
  uniq _ := descend_unique ((local_iff Q).mp h) (fromInitial_unique _)

theorem fromInitial_isIso_iff (Q : ForcingPoset M) :
    Q.fromInitial.onPositive.IsIso ↔ ∀ p ∈ Q.P, ∀ q ∈ Q.P, Q.Compat p q := by
  rw [onPositive_isIso_iff]
  constructor
  · intro h p hp q hq
    obtain ⟨r, hr, he⟩ := h q hq
    rw [fromInitial_apply hr] at he
    obtain ⟨s, hs, hc⟩ := (mem_hull.mp (he (mem_basicOpen Q.one_mem_P))).2 p hp (le_one' hp)
    obtain rfl := mem_singleton.mp hs
    exact hc
  · intro h q hq
    refine ⟨_, (initial M).one_mem_P, ?_⟩
    rw [Q.fromInitial.map_one]
    intro p hp
    exact mem_hull.mpr ⟨(mem_hull.mp hp).1, fun r hr _ =>
      ⟨q, mem_singleton.mpr rfl, h _ hr _ hq⟩⟩

end TopologyByExample.Forcing.ForcingPoset
