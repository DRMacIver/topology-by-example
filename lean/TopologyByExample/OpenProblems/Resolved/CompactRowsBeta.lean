/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07

/-!
# A compact sequentially discrete non-Baire space

We coarsen the topology of `βℕ`: a nonempty open set must also contain, for all sufficiently large
rows `a` (via `Nat.pair`), all but finitely many principal points of row `a`. The space stays
compact, the principal tails of rows `≥ k` are dense open with empty intersection, and convergent
sequences still converge in `βℕ`, hence are eventually constant.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter Topology Set

namespace TopologyByExample.OpenProblems.Resolved.CompactRowsBeta

/-- The row condition on a set of ultrafilters. -/
def RowsGood (U : Set (Ultrafilter ℕ)) : Prop :=
  ∃ k : ℕ, ∀ a ≥ k, {b : ℕ | (pure (Nat.pair a b) : Ultrafilter ℕ) ∉ U}.Finite

/-- The carrier: ultrafilters on `ℕ` with the coarsened topology. -/
def RowsBeta : Type := Ultrafilter ℕ

instance : TopologicalSpace RowsBeta where
  IsOpen U := IsOpen (X := Ultrafilter ℕ) U ∧ (U = ∅ ∨ RowsGood U)
  isOpen_univ := ⟨isOpen_univ, Or.inr ⟨0, fun a _ => (finite_empty).subset fun b hb => hb trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, ?_⟩
    rcases hU.2 with h | ⟨k, hk⟩
    · left; simp [h]
    rcases hV.2 with h | ⟨l, hl⟩
    · left; simp [h]
    right
    refine ⟨max k l, fun a ha =>
      ((hk a (le_of_max_le_left ha)).union (hl a (le_of_max_le_right ha))).subset ?_⟩
    intro b hb
    by_contra h
    simp only [mem_union, not_or] at h
    exact hb ⟨not_not.1 h.1, not_not.1 h.2⟩
  isOpen_sUnion S hS := by
    refine ⟨isOpen_sUnion fun U hU => (hS U hU).1, ?_⟩
    by_cases h : ∃ U ∈ S, U ≠ ∅
    · obtain ⟨U, hUS, hne⟩ := h
      rcases (hS U hUS).2 with h | ⟨k, hk⟩
      · exact absurd h hne
      right
      exact ⟨k, fun a ha => (hk a ha).subset fun b hb hbU => hb (mem_sUnion_of_mem hbU hUS)⟩
    · left
      push Not at h
      exact sUnion_eq_empty.mpr h

theorem isOpen_iff (U : Set RowsBeta) :
    IsOpen U ↔ IsOpen (X := Ultrafilter ℕ) U ∧ (U = ∅ ∨ RowsGood U) := Iff.rfl

theorem isOpen_pureSet (s : Set ℕ) :
    IsOpen (X := Ultrafilter ℕ) {u | ∃ z ∈ s, u = pure z} := by
  have : {u : Ultrafilter ℕ | ∃ z ∈ s, u = pure z} = ⋃ z ∈ s, {u | ({z} : Set ℕ) ∈ u} := by
    ext u
    simp only [mem_ofPred_eq, mem_iUnion, exists_prop]
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact ⟨z, hz, Ultrafilter.mem_pure.2 rfl⟩
    · rintro ⟨z, hz, h⟩
      obtain ⟨x, hx, hux⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton z) h
      rw [mem_singleton_iff] at hx
      exact ⟨z, hz, hx ▸ hux⟩
  rw [this]
  exact isOpen_biUnion fun z _ => ultrafilter_isOpen_basic _

/-- Identity into the coarser space. -/
def toR : Ultrafilter ℕ → RowsBeta := id

/-- Identity out of the coarser space. -/
def ofR : RowsBeta → Ultrafilter ℕ := id

theorem continuous_toRows : Continuous toR :=
  continuous_def.2 fun _ hU => hU.1

instance : CompactSpace RowsBeta := by
  refine ⟨?_⟩
  have h := isCompact_univ.image continuous_toRows
  rwa [image_univ_of_surjective (fun u => ⟨ofR u, rfl⟩)] at h

instance : Nonempty RowsBeta := ⟨(pure 0 : Ultrafilter ℕ)⟩

/-- Principal points in rows at least `k`. -/
def tail (k : ℕ) : Set RowsBeta := {u | ∃ z ∈ {z : ℕ | k ≤ z.unpair.1}, u = pure z}

theorem isOpen_tail (k : ℕ) : IsOpen (tail k) := by
  refine ⟨isOpen_pureSet _, Or.inr ⟨k, fun a ha => ?_⟩⟩
  refine (finite_empty).subset fun b hb => hb ⟨Nat.pair a b, by simpa using ha, rfl⟩

theorem dense_tail (k : ℕ) : Dense (tail k) := by
  refine dense_iff_inter_open.2 fun U hU hne => ?_
  rcases hU.2 with h | ⟨l, hl⟩
  · exact absurd h hne.ne_empty
  obtain ⟨b, hb⟩ := (hl (max k l) (le_max_right _ _)).infinite_compl.nonempty
  refine ⟨(pure (Nat.pair (max k l) b) : Ultrafilter ℕ), not_not.1 hb,
    Nat.pair (max k l) b, by simp, rfl⟩

theorem iInter_tail : (⋂ k, tail k) = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun u hu => ?_
  rw [mem_iInter] at hu
  obtain ⟨z, -, hz⟩ := hu 0
  obtain ⟨w, hw, hw'⟩ := hu (z.unpair.1 + 1)
  have : z = w := Ultrafilter.pure_injective (hz.symm.trans hw')
  subst this
  exact absurd hw (by simp)

theorem not_baireSpace : ¬ BaireSpace RowsBeta := by
  intro _
  have h := dense_iInter_of_isOpen isOpen_tail dense_tail
  rw [iInter_tail] at h
  exact not_nonempty_empty h.nonempty

theorem tendsto_old {u : ℕ → RowsBeta} {x : RowsBeta} (ht : Tendsto u atTop (𝓝 x)) :
    Tendsto (fun n => ofR (u n)) atTop (𝓝 (ofR x)) := by
  rw [tendsto_nhds]
  intro U hU hxU
  by_contra hfreq
  have hf : ∃ᶠ n in atTop, ofR (u n) ∉ U := by
    rw [Filter.Frequently]; simpa using hfreq
  set S0 : Set ℕ := {z | (pure z : Ultrafilter ℕ) ∉ U}
  -- `u` is eventually in `U ∪ principal`.
  have hV : IsOpen (X := RowsBeta)
      ((U ∪ {v | ∃ z ∈ (univ : Set ℕ), v = pure z} : Set (Ultrafilter ℕ)) :
      Set RowsBeta) := by
    refine ⟨hU.union (isOpen_pureSet _), Or.inr ⟨0, fun a _ => (finite_empty).subset ?_⟩⟩
    intro b hb
    exact hb (Or.inr ⟨_, mem_univ _, rfl⟩)
  have hev := ht (hV.mem_nhds (Or.inl hxU))
  have hfz : ∃ᶠ n in atTop, ∃ z ∈ S0, ofR (u n) = pure z := by
    refine (hf.and_eventually hev).mono fun n ⟨h1, h2⟩ => ?_
    rcases h2 with h2 | ⟨z, -, hz⟩
    · exact absurd h2 h1
    · exact ⟨z, by simp only [S0, mem_ofPred_eq]; rw [← hz]; exact h1, hz⟩
  by_cases hrow : ∃ a, ∃ᶠ n in atTop, ∃ z ∈ S0, z.unpair.1 = a ∧ ofR (u n) = pure z
  · obtain ⟨a, ha⟩ := hrow
    have hW : IsOpen (X := RowsBeta) ((U ∪ {v | ∃ z ∈ {z : ℕ | z.unpair.1 ≠ a}, v = pure z} :
        Set (Ultrafilter ℕ)) : Set RowsBeta) := by
      refine ⟨hU.union (isOpen_pureSet _), Or.inr ⟨a + 1, fun a' ha' =>
        (finite_empty).subset ?_⟩⟩
      intro b hb
      exact hb (Or.inr ⟨Nat.pair a' b, by simp; omega, rfl⟩)
    have hev2 := ht (hW.mem_nhds (Or.inl hxU))
    obtain ⟨n, ⟨z, hzS, hza, hz⟩, hn⟩ := (ha.and_eventually hev2).exists
    rcases hn with hn | ⟨w, hw, hw'⟩
    · exact hzS (hz ▸ hn)
    · have : z = w := Ultrafilter.pure_injective (hz.symm.trans hw')
      exact hw (this ▸ hza)
  · push Not at hrow
    set S : Set ℕ := {z | z ∈ S0 ∧ ∃ n, ofR (u n) = pure z}
    have hW : IsOpen (X := RowsBeta)
        ((U ∪ {v | ∃ z ∈ Sᶜ, v = pure z} : Set (Ultrafilter ℕ)) : Set RowsBeta) := by
      refine ⟨hU.union (isOpen_pureSet _), Or.inr ⟨0, fun a _ => ?_⟩⟩
      obtain ⟨N, hN⟩ := eventually_atTop.1 (hrow a)
      refine (((Finset.range N).finite_toSet.biUnion fun n _ =>
        (show {b : ℕ | ofR (u n) = pure (Nat.pair a b)}.Subsingleton from
          fun b hb c hc => by
            have := Ultrafilter.pure_injective (hb.symm.trans hc)
            simpa using congrArg (fun z => z.unpair.2) this).finite)).subset ?_
      intro b hb
      simp only [mem_ofPred_eq, mem_union, not_or] at hb
      have hS : Nat.pair a b ∈ S := by
        by_contra hS
        exact hb.2 ⟨_, hS, rfl⟩
      obtain ⟨hS0, n, hn⟩ := hS
      have hnN : n < N := by
        by_contra hle
        exact hN n (not_lt.1 hle) (Nat.pair a b) hS0 (by simp) hn
      simp only [mem_iUnion, Finset.coe_range, mem_Iio, mem_ofPred_eq, exists_prop]
      exact ⟨n, hnN, hn⟩
    have hev2 := ht (hW.mem_nhds (Or.inl hxU))
    obtain ⟨n, ⟨z, hzS, hz⟩, hn⟩ := (hfz.and_eventually hev2).exists
    rcases hn with hn | ⟨w, hw, hw'⟩
    · exact hzS (hz ▸ hn)
    · have : z = w := Ultrafilter.pure_injective (hz.symm.trans hw')
      exact hw (this ▸ ⟨hzS, n, hz⟩)

instance : SequentiallyDiscreteSpace RowsBeta := by
  refine ⟨fun u x ht => ?_⟩
  have := StoneCechNaturals.extremallyDisconnected
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
  exact SequentiallyDiscreteSpace.eventually_eq_of_tendsto
    (X := Ultrafilter ℕ) (fun n => ofR (u n)) (ofR x) (tendsto_old ht)

theorem curated100Frontier8980 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8980 :=
  ⟨RowsBeta, inferInstance, inferInstance, inferInstance, not_baireSpace⟩

theorem curated100Frontier9914 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9914 :=
  ⟨RowsBeta, inferInstance, inferInstance, inferInstance, not_baireSpace⟩

theorem curated100Frontier10359 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10359 :=
  ⟨RowsBeta, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_baireSpace⟩

end TopologyByExample.OpenProblems.Resolved.CompactRowsBeta
