/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeFan

/-!
# Limits of families of parameter points


This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology

namespace TopologyByExample.HeDcpo

open He


namespace Param

variable {s : ℚ} {α : Type} (f : Ultrafilter α)

/-- An ultrafilter picks out a unique value at every coordinate. -/
theorem array_choice (g : α → Data) : ∃ h : Data, ∀ i, ∀ᶠ r in (f : Filter α), g r i = h i := by
  have he (i : Coord) : ∃ S, ∀ᶠ r in (f : Filter α), g r i = S :=
    Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun _ ↦ ⟨_,rfl⟩)
  exact ⟨fun i ↦ (he i).choose,fun i ↦ (he i).choose_spec⟩

variable (v : α → Param s)

/-- Limits may be taken coordinatewise on arrays and on upper sets. -/
theorem exists_lim : ∃ w : Param s, (∀ i, ∀ᶠ r in (f : Filter α), (v r).g i = w.g i) ∧
    ∀ y, y ∈ w.E ↔ ∀ᶠ r in (f : Filter α), y ∈ (v r).E := by
  obtain ⟨g,hg⟩ := array_choice f (fun r ↦ (v r).g)
  refine ⟨⟨g,{y | ∀ᶠ r in (f : Filter α), y ∈ (v r).E},?_,?_,?_,?_⟩,hg,fun _ ↦ Iff.rfl⟩
  · intro i
    obtain ⟨r,hr⟩ := (hg i).exists
    rw [← hr]
    exact (v r).ok i
  · intro x y hxy hx
    exact Eventually.mono hx fun r hr ↦ (v r).good.upper hxy hr
  · intro y hy
    obtain ⟨r,hr⟩ := Eventually.exists hy
    exact (v r).good.height y hr
  · intro y hy i hi
    obtain ⟨r,hr,hr'⟩ := (Eventually.and hy (hg i)).exists
    rw [← hr']
    exact (v r).good.fits y hr i hi

/-- The parameter obtained by taking coordinatewise limits. -/
def lim := (exists_lim f v).choose

theorem lim_g (i) : ∀ᶠ r in (f : Filter α), (v r).g i = (lim f v).g i :=
  (exists_lim f v).choose_spec.1 i

theorem lim_E (y) : y ∈ (lim f v).E ↔ ∀ᶠ r in (f : Filter α), y ∈ (v r).E :=
  (exists_lim f v).choose_spec.2 y

theorem lim_agree (y) : ∀ᶠ r in (f : Filter α), (y ∈ (v r).E ↔ y ∈ (lim f v).E) := by
  by_cases h : y ∈ (lim f v).E
  · exact ((lim_E f v _).mp h).mono fun _ hr ↦ iff_of_true hr h
  · exact (Ultrafilter.eventually_not.mpr (mt (lim_E f v _).mpr h)).mono fun _ hr ↦
      iff_of_false hr h

theorem avoid (y) (hy : ¬(lim f v).x ≤ y) : ∀ᶠ r in (f : Filter α), ¬(v r).x ≤ y := by
  apply Ultrafilter.eventually_not.mpr
  intro he
  simp only [fun q : Param s ↦ q.label.cone, Ultrafilter.eventually_or] at he
  rcases he with h|h
  · obtain ⟨q,rfl⟩ := h.exists
    have hh := h.mono fun _ hr ↦ x_injective hr
    have hq : lim f v = v q := by
      apply Param.ext
      · funext i
        obtain ⟨r,hr,h'⟩ := ((lim_g f v i).and hh).exists
        rw [← hr,h']
      · ext w
        obtain ⟨r,hr,h'⟩ := ((lim_agree f v w).and hh).exists
        rw [← hr,h']
    exact hy (congrArg x hq).le
  exact hy (((lim f v).label.cone y).mpr (Or.inr ((lim_E f v _).mpr h)))


/-- Information contributing to the marker bounds at coordinate i. -/
def mask (q : Param s) (i : Coord) : Finset (Letter i.2.2) :=
  if s = i.1 then Γ q.rank i.2.1 i.2.2 else q.g i

theorem mask_bound (q : Param s) (i) : (q.mask i).card ≤ width (p s) (weight i) := by
  unfold mask
  split
  · exact (marker_le _ i).trans (by have := margin s i; omega)
  exact q.ok i

theorem mask_cone (q : Param s) (i : Coord) (w) (hw : q.x ≤ w) (he : w.ht = i.1) :
    Γ w.rk i.2.1 i.2.2 ⊆ q.mask i := by
  rcases (q.label.cone w).mp hw with rfl|h
  · rw [mask, ite_eq_left (q.label.height.symm.trans he),q.label.rank]
  · rw [mask, ite_eq_right (fun e ↦ (q.good.height w h).ne (e.trans he.symm))]
    exact q.good.fits w h i he

/-- Under a common marker bound, any open neighbourhood of the limit must meet the
family. -/
theorem hits {a : Rank} (ha : (lim f v).rank < a) (hr : ∀ r, (v r).rank < a)
    (h : ∀ i : Coord, ∃ S : Finset (Letter i.2.2), S.card ≤ width (u s) (weight i) ∧
      (s = i.1 → Γ a i.2.1 i.2.2 ⊆ S) ∧ (lim f v).mask i ⊆ S ∧ ∀ r, (v r).mask i ⊆ S)
    {U : Set HeDcpo} (ho : IsOpen U) (hz : (lim f v).x ∈ U) : ∃ r, (v r).x ∈ U := by
  by_contra! hbad
  have b : Fan (lim f v).x (range (fun r ↦ (v r).x)) a := by
    constructor
    · rintro _ ⟨r,rfl⟩
      exact (v r).label.height.trans (lim f v).label.height.symm
    · rintro _ ⟨r,rfl⟩ he
      exact hbad r (ho.1 he hz)
    · rintro _ (rfl|⟨r,rfl⟩)
      · exact (lim f v).label.rank.trans_lt ha
      exact (v r).label.rank.trans_lt (hr r)
    · intro F hF
      have he : ∀ᶠ r in (f : Filter α), ∀ w ∈ (F : Set HeDcpo), ¬(v r).x ≤ w :=
        (eventually_all_finite F.finite_toSet).mpr fun w hw ↦ avoid f v w (hF w hw)
      obtain ⟨r,hr'⟩ := he.exists
      exact ⟨_,mem_range_self r,hr'⟩
    · intro i
      rw [(lim f v).label.height]
      obtain ⟨S,hS,ha',hw,hv⟩ := h i
      refine ⟨S,hS,ha',?_⟩
      rintro _ (rfl|⟨r,rfl⟩) y hy he
      · exact ((lim f v).mask_cone i y hy he).trans hw
      exact ((v r).mask_cone i y hy he).trans (hv r)
  obtain ⟨_,⟨r,rfl⟩,h'⟩ := b.hits ho hz
  exact hbad r h'


/-- At the parameter height we can budget for the new block, the limiting rank and
one further rank at once. At other heights we need only the array of the limit. -/
theorem base (w : Param s) (a b : Rank) (i : Coord) : ∃ S : Finset (Letter i.2.2),
    S.card ≤ width (p s) (weight i) ∧ (s = i.1 → Γ a i.2.1 i.2.2 ⊆ S) ∧
      w.mask i ⊆ S ∧ (s = i.1 → Γ b i.2.1 i.2.2 ⊆ S) := by
  by_cases he : s = i.1
  · let m := fun r ↦ Γ r i.2.1 i.2.2
    refine ⟨m a ∪ (m w.rank ∪ m b),?_,fun _ ↦ Finset.subset_union_left,?_,
      fun _ ↦ Finset.subset_union_right.trans Finset.subset_union_right⟩
    · apply (Finset.card_union_le _ _).trans
      apply (add_le_add le_rfl (Finset.card_union_le _ _)).trans
      have ha : (m a).card ≤ _ := marker_le a i
      have hw : (m w.rank).card ≤ _ := marker_le w.rank i
      have hb : (m b).card ≤ _ := marker_le b i
      have := margin s i
      omega
    · rw [mask,ite_eq_left he]
      exact Finset.subset_union_left.trans Finset.subset_union_right
  exact ⟨w.mask i,w.mask_bound i,fun h ↦ (he h).elim,Finset.Subset.refl _,fun h ↦ (he h).elim⟩

theorem fixed_hits (hg : ∀ r, (v r).g = (lim f v).g)
    {U : Set HeDcpo} (ho : IsOpen U) (hz : (lim f v).x ∈ U) : ∃ r, (v r).x ∈ U := by
  obtain ⟨a,ha⟩ := later fun _ ↦ (lim f v).rank
  apply hits f v (ha 0) (fun r ↦ (rank_eq (hg r)).trans_lt (ha 0)) _ ho hz
  intro i
  obtain ⟨S,hS,hm,hw,_⟩ := (lim f v).base a a i
  refine ⟨S,hS.trans (width_mono (p_lt s).le _),hm,hw,fun r ↦ ?_⟩
  simpa only [mask, hg r, rank_eq (hg r)] using hw

end Param

end TopologyByExample.HeDcpo
