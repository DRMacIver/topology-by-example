/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Resolved
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# The countable chain condition modulo small sets

A positive set has a tuple of distinct entries avoiding any countable set
of vertices. Positive Borel sets contain all sufficiently late distinct
tuples of some rectangle. Almost disjoint positive sets must therefore
give incompatible conditions in a finite power of the forest.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c : Construction V}
  {X m A B p q t : ZFSet.{u}} {l : ℕ}

/-- The test has witnesses on distinct tuples avoiding arbitrary countable
sets of vertices. -/
def Positive (V : Set ZFSet.{u}) [TransitiveModel V] (X m A : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, D ⊆ X → IsCountableIn V D →
    ∃ t ∈ tuples V X m, Distinct m t ∧ Avoids m t D ∧ t ∈ A

/-- Positivity is a definable condition. -/
theorem def_positive : Definable3 V (Positive V) := by
  unfold Positive
  zfdef [def_tuples, tuples_mem, definable1_isCountableIn, definable_distinct, definable_avoids]

/-- The countable chain condition on the Borel algebra of every finite
power, modulo the sets which are not positive. -/
def TraceCCC (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ C ∈ V, C ⊆ borel V X m →
    (∀ A ∈ C, Positive V X m A) →
    (∀ A ∈ C, ∀ B ∈ C, A ≠ B → ¬ Positive V X m (A ∩ B)) → IsCountableIn V C

/-- Every tuple of vertices lies in the full rectangle. -/
theorem on_full (c : Construction V) (l : ℕ) (t : ZFSet.{u}) :
    On (zfNat l) t (c.forest.power l).one := by
  intro i hi
  obtain ⟨i, rfl⟩ := index_cases hi
  change InTreeBody _ (apply (zfFinSeq l (fun _ ↦ rndBinSeqs)) _)
  rw [tuple_apply]
  exact fun _ h _ ↦ h

/-- A guarantee on a rectangle implies positivity. -/
theorem Ensures.positive (h : Ensures c m p A) (hm : m ∈ ZFSet.omega)
    (hp : ZFSet.IsFunc m c.J p) : Positive V c.X m A := by
  intro D hd hs hc
  obtain ⟨α, hα, h⟩ := h
  obtain ⟨β, hβ, he⟩ := c.bound hd hc hs
  obtain ⟨δ, hδ, h₁, h₂⟩ := exists_mem_aleph1In_above hα hβ
  obtain ⟨t, ht, ho⟩ := late_rectangle c hm hp hδ
  exact ⟨t, ht.1, ht.2.1, (ht.earlier (sub_stage hδ h₂)).2.2.mono he,
    h _ (ht.earlier (sub_stage hδ h₁)) ho⟩

/-- For resolved tests, a guarantee on a rectangle is also necessary. -/
theorem ensures_of_positive (c : Construction V) (hm : m ∈ ZFSet.omega)
    (ha : A ∈ borel V c.X m) (h : Positive V c.X m A) :
    ∃ p ∈ ZFSet.funs m c.J, Ensures c m p A := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  have hav := trans (borel_mem _ c.mem_X _ (trans omega_mem hm)) ha
  by_contra! hn
  obtain ⟨α, hα, h'⟩ := (resolved c hm ha).omit hm
    (c.forest.mem_power.mp (c.forest.power l).one_mem_P) hav
    fun _ hp _ ↦ hn _ (ZFSet.mem_funs.mpr hp)
  obtain ⟨t, ht, hd, he, ha⟩ := h _ (c.mem_old hα) (c.old_sub hα) (c.count_old hα)
  exact (mem_neg.mp (h' _ ⟨ht, hd, he⟩ (on_full c l t))).2 ha

/-- Compatible rectangles ensure a positive intersection. -/
theorem positive_inter (hm : m ∈ ZFSet.omega) (h : Ensures c m p A)
    (h' : Ensures c m q B) (hc : Compatible c.J m p q) : Positive V c.X m (A ∩ B) := by
  obtain ⟨r, hr, hp, hq⟩ := hc.witness hm
  exact ((h.below hp).inter (h'.below hq)).positive hm hr

/-- The vertex set has the countable chain condition on Borel traces modulo
the ideal of small sets. -/
theorem traceCCC (c : Construction V) : TraceCCC V c.X := by
  intro m hm C hc hs hp hd
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  have hv := trans (omega_mem (M := V)) hm
  have hr : Definable2 V fun A p ↦ Ensures c (zfNat l) p A := by zfdef [def_ensures c hv]
  obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable hc (funs_mem hm c.forest.mem) hr
    fun _ ha ↦ ensures_of_positive c hm (hs ha) (hp _ ha)
  have hq (A) (ha : A ∈ C) := ZFSet.mem_funs.mp (apply_mem_codomain hff ha)
  have hk (A) (ha : A ∈ C) (B) (hb : B ∈ C)
      (he : Compatible c.J (zfNat l) (apply f A) (apply f B)) : A = B :=
    by_contra fun hn ↦ hd _ ha _ hb hn (positive_inter hm (h _ ha) (h _ hb) he)
  have hi := isInjection_of_apply_inj (codomain hff (C := ran f)
    fun _ he ↦ mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff he⟩) fun _ ha _ hb he ↦
      hk _ ha _ hb (he ▸ compatible_self (hq _ ha))
  refine isCountableIn_of_hasInjectionIn hc (ran_mem hf) ⟨_, hf, hi⟩
    (c.ccc l _ (ran_mem hf) ⟨fun p h ↦ ?_, fun p hp q hq' hne he ↦ ?_⟩)
  · obtain ⟨A, ha, rfl⟩ := (CohenSymmetry.range_iff hff).mp h
    exact c.forest.mem_power.mpr (hq _ ha)
  obtain ⟨A, ha, rfl⟩ := (CohenSymmetry.range_iff hff).mp hp
  obtain ⟨B, hb, rfl⟩ := (CohenSymmetry.range_iff hff).mp hq'
  exact hne (congrArg (apply f) (hk _ ha _ hb
    ((c.forest.compat_iff (hq _ ha) (hq _ hb)).mp he)))

end TopologyByExample.Forcing.CaptureTraces
