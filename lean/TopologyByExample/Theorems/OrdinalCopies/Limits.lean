/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Dense
import Mathlib.Data.Set.FiniteExhaustion

/-!
# Cluster points in the generic chain

A sequence cofinal below a marked support eventually sees each token
of that support. Consequently every cluster point lies in its trace.
The open tests impose the required relation on these cluster points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

namespace Guide

variable {Y : Type} [TopologicalSpace Y] [CountablyCompactSpace Y] {D : Guide Y}

open Token

/-- All the labels occurring in a family of conditions. -/
def labels (G : Set D.Chain) := ⋃ p ∈ G, p.val

/-- A filter meeting the specified cofinal sets. -/
def Generic (D : Guide Y) (F : OmegaOne → Set Y) (G : Set D.Chain) :=
  IsGenericFilter (Chain.requests D F) G

namespace Generic

variable {F : OmegaOne → Set Y} {G : Set D.Chain} {a b : D.Label}

theorem common (hg : Generic D F G) (ha : a ∈ labels G) (hb : b ∈ labels G) :
    ∃ p ∈ G, a ∈ p.val ∧ b ∈ p.val := by
  obtain ⟨p, hp, ha⟩ := mem_iUnion₂.mp ha
  obtain ⟨q, hq, hb⟩ := mem_iUnion₂.mp hb
  obtain ⟨r, hr, hpr, hqr⟩ := hg.1.2.1 p hp q hq
  exact ⟨r, hr, hpr.1 ha, hqr.1 hb⟩

theorem uniq (hg : Generic D F G) : (labels G).InjOn Label.ht := by
  intro a ha b hb
  obtain ⟨p, _, h₁, h₂⟩ := hg.common ha hb
  exact p.uniq h₁ h₂

theorem nested (hg : Generic D F G) (ha : a ∈ labels G) (hb : b ∈ labels G)
    (hlt : a.ht < b.ht) : a.atoms ⊆ b.base.val := by
  obtain ⟨p, _, h₁, h₂⟩ := hg.common ha hb
  exact p.nested a h₁ b h₂ hlt

theorem earlier_count (hg : Generic D F G) (a : D.Label) :
    {b ∈ labels G | b.ht < a.ht}.Countable := by
  exact MapsTo.countable_of_injOn (fun _ h ↦ h.2) (hg.uniq.mono (fun _ h ↦ h.1))
    (OmegaOne.countable_Iio a.ht)

theorem guard_mem (hg : Generic D F G) (ha : a ∈ labels G) (n : ℕ) (i : OmegaOne) :
    ∃ p ∈ G, a ∈ p.val ∧ p.guards a (fun b ↦ a.base.codes n ∈ b.base.val) ∧
      p.guards a (fun b ↦ b.x ∈ a.base.basis i) := by
  obtain ⟨p, hp, _, h⟩ := hg.2 _ (mem_range_self (a.ht, n, i))
  rcases h with h | ⟨c, hc, he, ht, hv⟩
  · obtain ⟨q, hq, hqa⟩ := mem_iUnion₂.mp ha
    obtain ⟨r, _, hpr, hqr⟩ := hg.1.2.1 p hp q hq
    exact (h r hpr a (hqr.1 hqa) rfl).elim
  · have : c = a := hg.uniq (mem_iUnion₂.mpr ⟨p, hp, hc⟩) ha he
    exact this ▸ ⟨p, hp, hc, ht, hv⟩

theorem high (hg : Generic D F G) (δ : OmegaOne) :
    ∃ b ∈ labels G, δ < b.ht ∧ set (F δ) ∈ b.tag := by
  obtain ⟨p, hp, ⟨b, hb, hlt, ht⟩, _⟩ := hg.2 _ (mem_range_self (δ, 0, δ))
  exact ⟨b, mem_iUnion₂.mpr ⟨p, hp, hb⟩, hlt, ht⟩

theorem eventual_guard (hg : Generic D F G) {p : D.Chain} (hp : p ∈ G)
    (ha : a ∈ p.val) {P : D.Label → Prop} (h : p.guards a P)
    {f : ℕ → D.Label} (hf : ∀ n, f n ∈ labels G) (hb : ∀ n, (f n).ht < a.ht)
    (hl : ∀ c ∈ labels G, c.ht < a.ht → ∀ᶠ n in atTop, c.ht < (f n).ht) :
    ∀ᶠ n in atTop, P (f n) := by
  have he : ∀ᶠ n in atTop, ∀ c ∈ p.val, c.ht < a.ht → c.ht < (f n).ht := by
    rw [eventually_all_finite p.finite]
    intro c hc
    by_cases hca : c.ht < a.ht
    · exact (hl c (mem_iUnion₂.mpr ⟨p, hp, hc⟩) hca).mono fun _ hn _ ↦ hn
    · exact Eventually.of_forall fun _ hn ↦ (hca hn).elim
  filter_upwards [he] with n hn
  obtain ⟨q, hq, hqn⟩ := mem_iUnion₂.mp (hf n)
  obtain ⟨r, _, hpr, hqr⟩ := hg.1.2.1 p hp q hq
  exact h r hpr (f n) (hqr.1 hqn) (fun hc ↦ (hn _ hc (hb n)).false)
    ⟨ha, hb n, fun c hc hcf ↦ le_of_not_gt fun hca ↦ (hn c hc hca).not_ge hcf.le⟩

theorem cluster (hg : Generic D F G) (ha : a ∈ labels G)
    {f : ℕ → D.Label} (hf : ∀ n, f n ∈ labels G) (hb : ∀ n, (f n).ht < a.ht)
    (hl : ∀ c ∈ labels G, c.ht < a.ht → ∀ᶠ n in atTop, c.ht < (f n).ht)
    {z : Y} (hz : MapClusterPt z atTop (fun n ↦ (f n).x)) :
    D.rel a.x z := by
  apply a.base.basis_spec.2 z
  · refine mem_iInter₂.mpr fun A hA ↦ isClosed_closure.mem_of_mapClusterPt hz ?_
    obtain ⟨k, hk⟩ := show set A ∈ range a.base.codes from a.base.range_codes.symm ▸ hA.2
    obtain ⟨p, hp, hpa, ht, _⟩ := hg.guard_mem ha k a.ht
    filter_upwards [hg.eventual_guard hp hpa ht hf hb hl] with n hn
    have hm := hg.nested (hf n) ha (hb n)
    exact closure_mono (inter_subset_inter_right _ (preimage_mono (Label.base_mono hm)))
      (mem_iInter₂.mp (f n).base.point_mem A ⟨hA.1, show set A ∈ (f n).base.val from hk ▸ hn⟩)
  · intro i
    obtain ⟨p, hp, hpa, _, hu⟩ := hg.guard_mem ha 0 i
    exact isClosed_closure.mem_of_mapClusterPt hz
      ((hg.eventual_guard hp hpa hu hf hb hl).mono fun _ h ↦ subset_closure h)

theorem neighborhood {X : Type*} [TopologicalSpace X] (hg : Generic D F G) (ha : a ∈ labels G)
    {g : Y → X} (h : Continuous g) (hr : ∀ x y, D.rel x y → Inseparable (g x) (g y))
    {V : Set X} (hv : IsOpen V) (hm : g a.x ∈ V) :
    ∃ B ⊆ {b ∈ labels G | b.ht < a.ht}, B.Finite ∧
      ∀ b ∈ labels G, b.ht < a.ht → (∀ c ∈ B, c.ht < b.ht) → g b.x ∈ V := by
  by_contra! hn
  let E := (hg.earlier_count a).finiteExhaustion
  have he (n : ℕ) : E n ⊆ {b ∈ labels G | b.ht < a.ht} :=
    (subset_iUnion E n).trans E.iUnion_eq.subset
  choose f hf hb hl hm' using fun n ↦ hn (E n) (he n) (E.finite n)
  obtain ⟨z, _, hz⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (fun n ↦ (f n).x) (Eventually.of_forall fun _ ↦ mem_univ _)
  have hlim : ∀ c ∈ labels G, c.ht < a.ht → ∀ᶠ n in atTop, c.ht < (f n).ht := by
    intro c hc hca
    obtain ⟨m, hmc⟩ := mem_iUnion.mp (show c ∈ ⋃ i, E i by rw [E.iUnion_eq]; exact ⟨hc, hca⟩)
    filter_upwards [eventually_ge_atTop m] with n hmn
    exact hl n c (E.mono hmn hmc)
  have heq := hr _ _ (hg.cluster ha hf hb hlim hz)
  exact ((hv.preimage h).isClosed_compl.mem_of_mapClusterPt hz
    (Eventually.of_forall hm')) ((heq.mem_open_iff hv).mp hm)

end Generic

end Guide

end TopologyByExample.OrdinalCopies
