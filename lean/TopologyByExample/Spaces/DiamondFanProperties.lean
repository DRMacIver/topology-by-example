/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColouredFan
public import TopologyByExample.Spaces.CompactSelectionSpace
public import TopologyByExample.Spaces.LadderFan
public import TopologyByExample.Spaces.TowerFan
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits
import all TopologyByExample.Spaces.ColouredFan
import all TopologyByExample.Spaces.LadderFan
import all TopologyByExample.Spaces.TowerFan

/-!
# Isolated points and limits in ladder fans

The ladder fan and the tower fan have a single point that is not isolated.
The coloured fans have countably many. Supports of different colours have
finite intersection, so a sequence cannot converge to two tips. A support of
another colour also shows that no neighbourhood of a tip is way below the
tip together with the isolated points.

This file was written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The tip is the only point of the ladder fan that is not isolated. -/
theorem LadderFan.almostDiscrete {d : LadderFan.System} :
    AlmostDiscreteSpace (LadderFan.Fan d) := by
  refine ⟨.tip, fun h ↦ ?_, ?_⟩
  · obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable
      (LadderFan.missed_countable h rfl)
    exact lt_irrefl b (hb (by simp))
  rintro (_|a) hx
  · exact (hx rfl).elim
  exact LadderFan.isolated a

/-- The tip is the only point of the tower fan that is not isolated. -/
theorem TowerFan.almostDiscrete {d : TowerFan.System} :
    AlmostDiscreteSpace (TowerFan.Fan d) := by
  refine ⟨.tip, fun h ↦ TowerFan.not_weaklyLocallyCompact (d := d) ⟨fun x ↦ ?_⟩, ?_⟩
  · refine ⟨{x}, isCompact_singleton, ?_⟩
    rcases x with _|a
    · exact h.mem_nhds rfl
    exact (TowerFan.isolated a).mem_nhds rfl
  rintro (_|a) hx
  · exact (hx rfl).elim
  exact TowerFan.isolated a

/-- Every subset of the labelled ladder space omitting a single point is open. -/
theorem LabelledLadders.t1 {d : LabelledLadders.System} : T1Space (LabelledLadders.Point d) := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp fun a _ ↦ (finite_singleton x.idx).subset ?_⟩
  rintro i ⟨_, hi⟩
  exact congrArg LabelledLadders.Point.idx (not_not.mp hi)

namespace Coloured

open Fan

variable {d : Supports}

/-- A nonempty set containing no isolated ordinal consists of tips, and these
are isolated from each other. -/
theorem scattered : ScatteredSpace (Fan d) := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_
  by_cases h : ∃ a, pt a ∈ s
  · obtain ⟨a, ha⟩ := h
    exact ⟨_, ha, _, (isolated a).mem_nhds rfl, inter_subset_left⟩
  obtain ⟨n|a, hx⟩ := hs
  · refine ⟨_, hx, insert (tip n) (range pt), ?_, ?_⟩
    · exact IsOpen.mem_nhds (fun i _ ↦ by simp) (mem_insert _ _)
    rintro _ ⟨rfl|⟨a, rfl⟩, hy⟩
    · rfl
    exact (h ⟨a, hy⟩).elim
  exact (h ⟨a, hx⟩).elim

/-- A tip together with the isolated ordinals outside a support of another
colour is open. -/
private theorem open_off {i : I} {n : ℕ} (h : n ≠ d.t i) :
    IsOpen (insert (tip n) (pt '' (d.A i)ᶜ) : Set (Fan d)) := by
  intro j hj
  have he : d.t j = n := by simpa using hj
  have hne : j ≠ i := by rintro rfl; exact h he.symm
  exact (d.almost j i hne).subset fun a ha ↦ ⟨ha.1, by simpa using ha.2⟩

/-- A sequence of isolated ordinals converging to a tip takes infinitely many
values in some support of its colour. -/
private theorem one_support {f : ℕ → I} {n : ℕ}
    (h : Tendsto (fun k ↦ (pt (f k) : Fan d)) atTop (𝓝 (tip n))) :
    ∃ i, d.t i = n ∧ (d.A i ∩ range f).Infinite := by
  by_contra! hf
  have hv : IsOpen (insert (tip n) (pt '' (range f)ᶜ) : Set (Fan d)) := by
    intro j hj
    have he : d.t j = n := by simpa using hj
    exact (hf j he).subset fun a ha ↦ ⟨ha.1, by simpa using ha.2⟩
  obtain ⟨k, hk⟩ := (h.eventually (hv.mem_nhds (mem_insert _ _))).exists
  rcases hk with hk|⟨a, ha, hk⟩
  · exact nomatch hk
  exact ha ⟨k, (pt.inj hk).symm⟩

private theorem tips_eq {u : ℕ → Fan d} {m n : ℕ} (hm : Tendsto u atTop (𝓝 (tip m)))
    (hn : Tendsto u atTop (𝓝 (tip n))) : m = n := by
  by_contra hne
  have ho (l : ℕ) : IsOpen (insert (tip l) (range pt) : Set (Fan d)) := fun i _ ↦ by simp
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((hm.eventually ((ho m).mem_nhds (mem_insert _ _))).and
      (hn.eventually ((ho n).mem_nhds (mem_insert _ _))))
  have hp (k : ℕ) : ∃ a, pt a = u (k + N) := by
    obtain ⟨h1|h1, h2|h2⟩ := hN (k + N) (Nat.le_add_left _ _)
    · exact (hne (tip.inj (h1.symm.trans h2))).elim
    all_goals first | exact h2 | exact h1
  choose f hf using hp
  have hs (l : ℕ) (h : Tendsto u atTop (𝓝 (tip l))) :
      Tendsto (fun k ↦ (pt (f k) : Fan d)) atTop (𝓝 (tip l)) := by
    simpa only [hf, Function.comp_def] using h.comp (tendsto_add_atTop_nat N)
  obtain ⟨i, rfl, hi⟩ := one_support (hs m hm)
  obtain ⟨M, hM⟩ := eventually_atTop.mp ((hs n hn).eventually
    ((open_off (d := d) (i := i) (Ne.symm hne)).mem_nhds (mem_insert _ _)))
  refine hi (((finite_Iio M).image f).subset ?_)
  rintro _ ⟨ha, k, rfl⟩
  refine ⟨k, mem_Iio.mpr (not_le.mp fun hk ↦ ?_), rfl⟩
  have := hM k hk
  simp [ha] at this

/-- Sequences in a coloured fan have at most one limit. -/
theorem uniqueLimits : UniqueSequentialLimitsSpace (Fan d) := by
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  have key {a : I} {x : Fan d} (h : Tendsto u atTop (𝓝 (pt a))) (h' : Tendsto u atTop (𝓝 x)) :
      pt a = x := by
    have he : ∀ᶠ k in atTop, u k = pt a := h.eventually ((isolated a).mem_nhds rfl)
    by_contra hne
    obtain ⟨k, hk, hk'⟩ := (he.and
      (h'.eventually (isOpen_compl_singleton.mem_nhds (Ne.symm hne)))).exists
    exact hk' hk
  rcases a with m|a
  · rcases b with n|b
    · exact congrArg _ (tips_eq ha hb)
    exact (key hb ha).symm
  exact key ha hb

/-- No neighbourhood of a tip is way below the tip with the isolated ordinals. -/
theorem not_coreCompact : ¬CoreCompactSpace (Fan d) := by
  intro h
  let U : Set (Fan d) := insert (tip 0) (range pt)
  have hU : IsOpen U := fun i _ ↦ by simp [U]
  obtain ⟨V, hV, h0, hw⟩ := h.exists_wayBelowOpen U hU (tip 0) (mem_insert _ _)
  have hB : ¬{a | pt a ∈ V}.Countable := fun hc ↦ uncountable_I <|
    (hc.union (missed_countable hV h0)).mono fun a _ ↦ em (pt a ∈ V)
  obtain ⟨i, hi, hinf⟩ := d.large _ hB 1
  let W : Set (Fan d) := insert (tip 0) (pt '' (d.A i)ᶜ)
  obtain ⟨F, hF, hfin, hcov⟩ := hw.2 (insert W (range fun a ↦ {pt a})) (by
    rintro _ (rfl|⟨a, rfl⟩)
    · exact open_off (by simp [hi])
    exact isolated a) (by
    rintro _ (rfl|⟨a, rfl⟩)
    · exact ⟨W, mem_insert _ _, mem_insert _ _⟩
    exact ⟨{pt a}, mem_insert_of_mem _ (mem_range_self a), rfl⟩)
  have hj : Function.Injective fun a ↦ ({pt a} : Set (Fan d)) :=
    fun _ _ he ↦ pt.inj (singleton_injective he)
  refine hinf ((hfin.preimage hj.injOn).subset ?_)
  rintro a ⟨ha, hai⟩
  obtain ⟨S, hS, haS⟩ := hcov ha
  rcases hF hS with rfl|⟨b, rfl⟩
  · exact absurd haS (by simp [W, hai])
  obtain rfl := pt.inj haS
  exact hS

end Coloured

end TopologyByExample
