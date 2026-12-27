/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Dense
public import TopologyByExample.Forcing.Cichon.Reflection.Frame
public import TopologyByExample.Forcing.Cichon.Submodel.Graph

/-!
# Collapsing complete embeddings along with both posets

Whenever the carriers, orders, top elements and embedding graph belong
to the elementary hull, the collapsed graph is a complete embedding of
the collapsed posets. This argument works for arbitrary forcing posets,
independently of any Boolean presentation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Filter

namespace TopologyByExample.Forcing.Reflection

open Arrow

/-- A collapsed forcing poset with its original parameters visible in the hull. -/
structure Copy (s : Hull.{u}) (P : ForcingPoset (Set.univ : Set ZFSet.{u})) where
  /-- The three pieces of the original poset are available for bounded formulas. -/
  carrier : P.P ∈ s.carrier
  order : P.le ∈ s.carrier
  one : P.one ∈ s.carrier
  /-- The collapsed poset in the ground model. -/
  poset : ForcingPoset s.model.carrier
  restrict : Restriction s P poset

variable {s : Hull.{u}} {P Q : ForcingPoset (Set.univ : Set ZFSet.{u})}

namespace Copy

variable (a : Copy s P) (b : Copy s Q) {p q : ZFSet.{u}}

theorem mem_iff (hp : p ∈ s.carrier) : s.π p ∈ a.poset.P ↔ p ∈ P.P := by
  rw [a.restrict.1, s.mem_iff hp]

theorem lift (hp : p ∈ a.poset.P) : ∃ x ∈ s.carrier, x ∈ P.P ∧ s.π x = p := by
  rw [a.restrict.1] at hp
  exact s.mem.mp hp

theorem le_iff (hp : p ∈ s.carrier) (hq : q ∈ s.carrier) :
    a.poset.Le (s.π p) (s.π q) ↔ P.Le p q := by
  rw [ForcingPoset.Le, a.restrict.2.1, s.pair_iff hp hq]
  rfl

theorem compat_iff (hp : p ∈ s.carrier) (hq : q ∈ s.carrier) :
    a.poset.Compat (s.π p) (s.π q) ↔ P.Compat p q := by
  unfold ForcingPoset.Compat ForcingPoset.Le
  rw [a.restrict.1, a.restrict.2.1]
  exact Arrow.compat_iff a.carrier a.order hp hq

variable (i : CompleteEmbedding P Q) (hi : i.fn ∈ s.carrier)

theorem reduces (i : CompleteEmbedding P Q) : Reduces P.P P.le Q.P Q.le i.fn := by
  intro q hq
  obtain ⟨p, hp, h⟩ := i.reduction q hq
  exact ⟨p, hp, fun r hr hle ↦ ⟨_, i.apply_mem_P hr, i.graph_pair hr, h r hr hle⟩⟩

include hi in
theorem isFunc : ZFSet.IsFunc a.poset.P b.poset.P (s.π i.fn) := by
  rw [a.restrict.1, b.restrict.1]
  exact graph_collapse a.carrier b.carrier hi i.isFunc

include hi in
theorem reduction :
    ∀ q ∈ b.poset.P, ∃ p ∈ a.poset.P, ∀ r ∈ a.poset.P, a.poset.Le r p →
      b.poset.Compat (apply (s.π i.fn) r) q := by
  have h : Reduces a.poset.P a.poset.le b.poset.P b.poset.le (s.π i.fn) := by
    rw [a.restrict.1, a.restrict.2.1, b.restrict.1, b.restrict.2.1]
    exact (reduces_iff a.carrier a.order b.carrier b.order hi).mpr (reduces i)
  intro q hq
  obtain ⟨p, hp, h'⟩ := h q hq
  refine ⟨p, hp, fun r hr hle ↦ ?_⟩
  obtain ⟨w, _, hpair, hw⟩ := h' r hr hle
  rw [apply_eq_of_mem (isFunction_of_isFunc (a.isFunc b i hi)) hpair]
  exact hw

/-- The induced embedding, with the actual collapsed graph as its underlying function. -/
def arrow : CompleteEmbedding a.poset b.poset where
  fn := s.π i.fn
  fn_mem := s.mem_model hi
  isFunc := a.isFunc b i hi
  map_one := by
    rw [a.restrict.2.2, b.restrict.2.2,
      collapse_apply a.carrier b.carrier hi i.isFunc a.one P.one_mem_P, i.map_one]
  mono := by
    intro p hp q hq h
    obtain ⟨x, hx, hxP, rfl⟩ := a.lift hp
    obtain ⟨y, hy, hyP, rfl⟩ := a.lift hq
    rw [collapse_apply a.carrier b.carrier hi i.isFunc hx hxP,
      collapse_apply a.carrier b.carrier hi i.isFunc hy hyP]
    exact (b.le_iff (visible_apply hi i.isFunc hx hxP)
      (visible_apply hi i.isFunc hy hyP)).mpr (i.mono _ hxP _ hyP ((a.le_iff hx hy).mp h))
  incompat := by
    intro p hp q hq h hc
    obtain ⟨x, hx, hxP, rfl⟩ := a.lift hp
    obtain ⟨y, hy, hyP, rfl⟩ := a.lift hq
    rw [collapse_apply a.carrier b.carrier hi i.isFunc hx hxP,
      collapse_apply a.carrier b.carrier hi i.isFunc hy hyP] at hc
    exact h ((a.compat_iff hx hy).mpr (i.compat_of_apply hxP hyP
      ((b.compat_iff (visible_apply hi i.isFunc hx hxP)
        (visible_apply hi i.isFunc hy hyP)).mp hc)))
  reduction := a.reduction b i hi

theorem arrow_apply (hp : p ∈ s.carrier) (hpP : p ∈ P.P) :
    apply (a.arrow b i hi).fn (s.π p) = s.π (apply i.fn p) :=
  collapse_apply a.carrier b.carrier hi i.isFunc hp hpP

end Copy

theorem eventually_collapseEmbedding (i : CompleteEmbedding P Q) :
    ∀ᶠ s in hulls, ∀ (P' Q' : ForcingPoset s.model.carrier),
      Restriction s P P' → Restriction s Q Q' → ∃ j : CompleteEmbedding P' Q', j.fn = s.π i.fn := by
  filter_upwards [eventually_mem P.P, eventually_mem P.le, eventually_mem P.one,
    eventually_mem Q.P, eventually_mem Q.le, eventually_mem Q.one, eventually_mem i.fn]
    with s hP hl h1 hQ hm h2 hi P' Q' hp hq
  exact ⟨Copy.arrow ⟨hP, hl, h1, P', hp⟩ ⟨hQ, hm, h2, Q', hq⟩ i hi, rfl⟩

end TopologyByExample.Forcing.Reflection
