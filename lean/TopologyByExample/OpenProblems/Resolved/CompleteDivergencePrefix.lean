/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceDecide
public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceReflect
import TopologyByExample.Forcing.Submodels.Elementary
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Simultaneous prefix decisions in a reflected condition

For A. Dow's *Compact C-closed spaces need not be sequential*, a condition from the
countable model can be required to decide a prescribed earlier value at every
coordinate of its final support. We reduce this to a single request relation for
fixed coordinates and values, given by a formula on generic filters.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Iteration

open TopologyByExample.Forcing TransitiveModel

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {p q N : ZFSet.{u}}

/-- For a finite-support condition, membership in the hull is equivalent
to membership of all its pairs. -/
theorem in_hull (h : Hull (B.poset B.index_top) N) (hp : p ∈ (B.poset B.index_top).P) :
    p ∈ N ↔ ∀ a ∈ p, a ∈ N := by
  have ho := aleph2In_mem (M := M.carrier)
  obtain ⟨θ, ht, hr, hθ, he⟩ := h.model
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In hθ
  obtain ⟨-, hs, hf, hd⟩ := (mem_fsDomain ho).mp hp
  constructor
  · intro hn a ha
    obtain ⟨x, -, y, -, rfl⟩ := ZFSet.mem_prod.mp (hs ha)
    obtain ⟨hx, hy⟩ := h.support ho hp hn (mem_dom.mpr ⟨y, ha⟩)
    rw [apply_eq_of_mem hf ha] at hy
    exact elemSubmodel_pair_mem ht hr hw he.2.2 hx (ZFSet.mem_inter.mp hy).1
  · have hfin : Set.Finite {x | x ∈ p} := by
      refine ((IsFiniteIn.finite hd).image (fun x ↦ ZFSet.pair x (apply p x))).subset ?_
      intro y hy
      obtain ⟨x, -, z, -, rfl⟩ := ZFSet.mem_prod.mp (hs hy)
      exact ⟨x, mem_dom.mpr ⟨z, hy⟩, congrArg (ZFSet.pair x) (apply_eq_of_mem hf hy)⟩
    have aux (s : Set ZFSet.{u}) (hfin : s.Finite) (hs : ∀ a ∈ s, a ∈ N) :
        ∃ Q ∈ N, ∀ x, x ∈ Q ↔ x ∈ s := by
      induction s, hfin using Set.Finite.induction_on with
      | empty =>
        exact ⟨_, elemSubmodel_empty_mem ht hr hw he.2.2 ⟨_, h.domain⟩, fun _ ↦ by simp⟩
      | @insert x s _ _ ih =>
        obtain ⟨Q, hq, hQ⟩ := ih fun a ha ↦ hs a (.inr ha)
        exact ⟨_, elemSubmodel_insert_mem ht hr hw he.2.2 (hs x (.inl rfl)) hq,
          fun a ↦ by rw [ZFSet.mem_insert_iff, hQ, Set.mem_insert_iff]⟩
    intro hn
    obtain ⟨Q, hq, hQ⟩ := aux _ hfin hn
    exact (show Q = p from ZFSet.ext hQ) ▸ hq

/-- The generic filter intersected with the hull is directed. -/
theorem common (h : Hull (B.poset B.index_top) N) (hg : IsGeneric (B.poset B.index_top) G)
    (hp : p ∈ G) (hpn : p ∈ N) (hq : q ∈ G) (hqn : q ∈ N) :
    ∃ r ∈ G, r ∈ N ∧ (B.poset B.index_top).Le r p ∧ (B.poset B.index_top).Le r q := by
  let Q := B.poset B.index_top
  let D := ZFSet.sep (fun r ↦ Q.Le r p ∧ Q.Le r q) Q.P
  have hl : Q.le ∈ N := h.order
  have hd : D ∈ N := h.sep h.domain
    ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 2 3))
    [p, q, Q.le] (by simp [hpn, hqn, hl]) (fun _ _ ↦ Iff.rfl)
  obtain ⟨r, hr, h1, h2⟩ := hg.directed hp hq
  obtain ⟨t, ht, ha⟩ := h.reflect (fsIter_hasCCC M B.mem B.func _ B.index_top) hg hd
    ZFSet.sep_subset ⟨r, hr, ZFSet.mem_sep.mpr ⟨hg.subset hr, h1, h2⟩⟩
  exact ⟨t, ht, (ZFSet.mem_inter.mp ha).2, (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ha).1).2⟩

/-- Require the prefix to decide a witness satisfying a fixed predicate
of the coordinate, value and generic filter restricted to that coordinate. -/
def Decides (B : Book M) (X : ZFSet.{u}) (T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} →
    Set ZFSet.{u} → Prop) (i v p : ZFSet.{u}) : Prop :=
  ∃ x ∈ X, ∀ hi : i ∈ aleph2In M.carrier, ∀ K, IsGeneric (B.poset (B.index_lt hi)) K →
    p ∈ K → T i v x K

variable {X : ZFSet.{u}} {T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Set ZFSet.{u} → Prop}

/-- A true witness forced over the full iteration is already forced by
the earlier restriction if the property depends only on the earlier filter. -/
theorem decides_of_full {i v : ZFSet.{u}} (hp : p ∈ (B.poset B.index_top).P)
    (h : ∃ x ∈ X, ∀ K, IsGeneric (B.poset B.index_top) K → p ∈ K → T i v x (B.res K i)) :
    Decides B X T i v (restrict p i) := by
  obtain ⟨x, hx, ht⟩ := h
  refine ⟨x, hx, fun hi K hK hpK ↦ ?_⟩
  obtain ⟨G, hg, hpg, he⟩ := Book.exists_extend B.index_top (B.index_lt hi)
    (B.index_subset (B.index_lt hi)) hK hp hpK
  exact he ▸ ht G hg hpg

/-- The decision requirement persists under strengthening. -/
theorem stable_decides : Stable B (Decides B X T) := by
  rintro i hi v p q hqp ⟨x, hx, ht⟩
  exact ⟨x, hx, fun hi' K hK hq ↦ ht hi' K hK (hK.upward hq hqp.mem_right hqp)⟩

/-- All earlier decisions can be made simultaneously by a condition in the
hull, provided the fixed-parameter requests reflect there individually. -/
theorem describe_in_hull (h : Hull (B.poset B.index_top) N)
    (hg : IsGeneric (B.poset B.index_top) G) (hp : p ∈ G) (hn : p ∈ N)
    (hstep : ∀ i ∈ aleph2In M.carrier, i ∈ N → ∀ v ∈ N ∩ aleph1In M.carrier,
      ∃ q ∈ G, q ∈ N ∧ ∃ x ∈ X, ∀ K, IsGeneric (B.poset B.index_top) K → q ∈ K →
        T i v x (B.res K i)) :
    ∃ q ∈ G, (B.poset B.index_top).Le q p ∧ q ∈ N ∧ Described (Decides B X T) q := by
  have hlocal (r) (hr : r ∈ G) (he : ∀ a ∈ r, a ∈ N) (i) (hi : i ∈ dom r) :
      ∃ q ∈ G, (B.poset B.index_top).Le q r ∧ (∀ a ∈ q, a ∈ N) ∧
        Decides B X T i (apply r i) (restrict q i) := by
    have hrn := (in_hull h (hg.subset hr)).mpr he
    have hr' := hg.subset hr
    obtain ⟨hin, hvn⟩ := h.support aleph2In_mem hr' hrn hi
    have hiκ := (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hr').2.1
      (Book.dom_apply B.index_top hr' hi).2)).1
    obtain ⟨s, hs, hsn, x, hx, ht⟩ := hstep i hiκ hin _ hvn
    obtain ⟨q, hq, hqn, hqr, hqs⟩ := common h hg hr hrn hs hsn
    exact ⟨q, hq, hqr, (in_hull h (hg.subset hq)).mp hqn,
      decides_of_full (hg.subset hq) ⟨x, hx, fun K hK hqK ↦
        ht K hK (hK.upward hqK (hg.subset hs) hqs)⟩⟩
  obtain ⟨q, hq, hqp, he, hd⟩ := describe hg (E := {x | x ∈ N}) stable_decides hlocal hp
    ((in_hull h (hg.subset hp)).mp hn)
  exact ⟨q, hq, hqp, (in_hull h (hg.subset hq)).mpr he, hd⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Iteration
