/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TournamentFilter.Space
public import TopologyByExample.OpenProblems.RecentProgress3Part2
import Mathlib.Topology.UnitInterval

/-!
# A normal Hausdorff space with a weak selection and no weaker linear order

Attach the two arms to zero in the unit interval. Choose the minimum within
each arm or the interval, prefer either arm to the interval, and compare
different arms by label membership. Each isolated point wins against a
neighbourhood of the interval.

In a coarser linear order, connectedness leaves no room for an isolated
point between the endpoints. Both arms must approach zero from the same
side, contradicting the finite-support obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TournamentFilter

open X

private abbrev W := X I

open scoped Classical in
private def pick : W → W → W
  | base i, base j => base (min i j)
  | low y, low z => low (min y z)
  | high b, high c => high (min b c)
  | low y, high b | high b, low y => if y ∈ labels b then low y else high b
  | low y, base _ | base _, low y => low y
  | high b, base _ | base _, high b => high b

private theorem symm (x y : W) : pick x y = pick y x := by
  cases x <;> cases y <;> simp [pick, min_comm]

private theorem either (x y : W) : pick x y = x ∨ pick x y = y := by
  cases x <;> cases y <;> simp [pick, le_total, Classical.em, or_comm]

private theorem wins_low (y : Y) : IsOpen {v : W | pick (low y) v = low y} := by
  refine open_iff.mpr ⟨?_, fun _ ↦ ⟨?_, ?_⟩⟩
  · simp [preimage, pick]
  · exact (tail y).mono fun z hz ↦ congrArg low (min_eq_left hz.le)
  exact (includes y).mono fun b hb ↦ by simp [pick, hb]

private theorem wins_high (b : B) : IsOpen {v : W | pick (high b) v = high b} := by
  refine open_iff.mpr ⟨?_, fun _ ↦ ⟨?_, ?_⟩⟩
  · simp [preimage, pick]
  · filter_upwards [small b] with y hy
    simp [pick, show y ∉ labels b from hy]
  exact (above b).mono fun c hc ↦ congrArg high (min_eq_left hc.le)

private theorem continuous_retract : Continuous (retract : W → I) := by
  apply continuous_def.mpr
  intro S hs
  exact open_iff.mpr ⟨hs, fun h ↦
    ⟨Eventually.of_forall fun _ ↦ h, Eventually.of_forall fun _ ↦ h⟩⟩

private theorem lesser {x y : W} (h : retract x < retract y) : pick x y = x := by
  cases x <;> cases y <;> simp [retract] at h <;> simp [pick, *, h.le]

private theorem wins {x y : W} (hne : x ≠ y) (h : pick x y = x) :
    ∀ᶠ p : W × W in 𝓝 (x, y), pick p.1 p.2 = p.1 := by
  have isolated (ho : IsOpen {x}) (hw : IsOpen {v : W | pick x v = x}) :
      ∀ᶠ p : W × W in 𝓝 (x, y), pick p.1 p.2 = p.1 := by
    filter_upwards [(ho.prod hw).mem_nhds (show (x, y) ∈ {x} ×ˢ {v | pick x v = x}
      from ⟨rfl, h⟩)] with p hp
    rw [show p.1 = x from hp.1]
    exact hp.2
  cases x with
  | low z => exact isolated (open_low z) (wins_low z)
  | high b => exact isolated (open_high b) (wins_high b)
  | base i =>
    have ht : i < retract y := by
      cases y with
      | base j =>
        exact lt_of_le_of_ne (min_eq_left_iff.mp (base.inj h)) (fun e ↦ hne (congrArg base e))
      | low z => cases h
      | high b => cases h
    have ho := isOpen_lt (continuous_retract.comp (continuous_fst (Y := W)))
      (continuous_retract.comp continuous_snd)
    filter_upwards [ho.mem_nhds (x := (base i, y)) ht] with p hp
    exact lesser hp

private theorem weak : HasWeakSelection W := by
  refine ⟨fun p ↦ pick p.1 p.2, continuous_iff_continuousAt.mpr ?_, symm, either⟩
  rintro ⟨x, y⟩
  by_cases he : x = y
  · subst y
    apply tendsto_nhds.mpr
    intro S hs hp
    have hx : x ∈ S := (show pick x x = x from (either x x).elim id id) ▸ hp
    filter_upwards [(hs.prod hs).mem_nhds (show (x, x) ∈ S ×ˢ S from ⟨hx, hx⟩)] with p h
    change pick p.1 p.2 ∈ S
    rcases either p.1 p.2 with e | e
    · exact e.symm ▸ h.1
    exact e.symm ▸ h.2
  rcases either x y with h | h
  · exact continuousAt_fst.congr (EventuallyEq.symm (wins he h))
  apply continuousAt_snd.congr
  have ht : Tendsto Prod.swap (𝓝 (x, y)) (𝓝 (y, x)) := continuous_swap.continuousAt
  filter_upwards [ht.eventually (wins (Ne.symm he) ((symm y x).trans h))] with p hp
  exact hp.symm.trans (symm p.2 p.1)

private theorem oriented (o : LinearOrder W)
    (ho : ∀ x : W, IsOpen (Iio x) ∧ IsOpen (Ioi x)) (h : (base 0 : W) < base 1) : False := by
  have side (x : W) (hx : ∀ t, base t ≠ x) (h1 : x < base 1) : x < base 0 := by
    by_contra! h0
    obtain ⟨t, -, hl, hr⟩ := isPreconnected_univ (base ⁻¹' Iio x) (base ⁻¹' Ioi x)
      ((ho x).1.preimage continuous_base) ((ho x).2.preimage continuous_base)
      (fun t _ ↦ lt_or_gt_of_ne (hx t)) ⟨0, trivial, lt_of_le_of_ne h0 (hx 0)⟩
      ⟨1, trivial, h1⟩
    exact (show base t < x from hl).not_ge (show x < base t from hr).le
  exact no_upper_bound (fun x ↦ (ho x).2) (ho (base 1)).1 h
    (fun _ ↦ side _ (by simp)) (fun _ ↦ side _ (by simp))

private theorem unordered : ¬ IsWeaklyOrderable W := by
  rintro ⟨o, ho⟩
  have hn : (base 0 : W) ≠ base 1 := by simp
  rcases lt_or_gt_of_ne hn with h | h
  · exact oriented o ho h
  exact oriented (inferInstanceAs (LinearOrder Wᵒᵈ)) (fun x ↦ ⟨(ho x).2, (ho x).1⟩) h

/-- TBE-OP-1327. Normality does not suffice for weak orderability. -/
public theorem op1327 : ¬ RecentProgress3Part2.GutevNoguraNormalWeakSelectionWeaklyOrderable :=
  fun h ↦ unordered (h W inferInstance inferInstance weak)

end TopologyByExample.OpenProblems.Resolved.TournamentFilter
