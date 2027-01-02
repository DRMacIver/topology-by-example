/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Columns

/-!
# The Scott topology on the two lattices

First lower the height while keeping the profile. If a finite list
of absences does not suffice, take an ultrafilter limit of the bad
profiles. Thinning these to an ordinary sequence and using the system's
tail property gives a directed family of bad points with good supremum.

The finite-set ultrafilter argument follows SequentialScott.TokenBasis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.SequentialScott.Tokens

namespace TopologyByExample.ScottGame.Columns

variable {P : System} {U : Set (X P)}

/-- Lower the height to a positive rational, leaving the support unchanged. -/
def lower (x : X P) (r : {t : ℚ // 0 < (t : ℝ) ∧ (t : ℝ) < x.ht}) : X P where
  ht := r.val
  E := x.E
  pos := r.property.1.le
  bound := r.property.2.le.trans x.bound
  zero h := (r.property.1.ne' h).elim
  deps := x.deps
  fit t ht he := x.fit t ht (he.trans r.property.2)

theorem lower_hit (ho : IsOpen U) {x : X P} (hx : x ∈ U) (hp : 0 < x.ht) :
    ∃ r, lower x r ∈ U := by
  let D := range (lower x)
  obtain ⟨r, hr, he⟩ := exists_rat_btwn hp
  have hn : D.Nonempty := ⟨_, mem_range_self (f := lower x) ⟨r, hr, he⟩⟩
  have hd : DirectedOn (· ≤ ·) D := directedOn_range.mpr
    (show Monotone (lower x) from
      fun a b h ↦ ⟨Rat.cast_le.mpr (show a.val ≤ b.val from h), Subset.rfl⟩).directed_le
  have hl : IsLUB D x := by
    constructor
    · rintro _ ⟨a, rfl⟩
      exact ⟨a.property.2.le, Subset.rfl⟩
    intro z hz
    refine ⟨?_, (hz (mem_range_self ⟨r, hr, he⟩)).2⟩
    by_contra! h
    obtain ⟨s, hs, ht⟩ := exists_rat_btwn h
    have hz' := hz (mem_range_self (f := lower x) ⟨s, z.pos.trans_lt hs, ht⟩)
    exact hs.not_ge hz'.1
  obtain ⟨_, ⟨a, rfl⟩, h⟩ := (scott_open.mp ho).2 hn hd hl hx
  exact ⟨a, h⟩

/-- A rational height test with finitely many forbidden ordinals. -/
def basic (P : System) (t : ℚ) (F : Finset OmegaOne) :=
  {x : X P | (t : ℝ) < x.ht ∧ ∀ a ∈ F, a ∉ x.E}

theorem open_basic (P : System) {t : ℚ} (h : 0 ≤ (t : ℝ)) (F : Finset OmegaOne) :
    IsOpen (basic P t F) := by
  rw [show basic P t F = high P t ∩ ⋂ a ∈ F, miss P a by ext; simp [basic, high, miss]]
  exact (open_high P t h).inter (isOpen_biInter_finset fun _ _ ↦ open_miss _ _)

private theorem tail_hit {x : X P} {s : {t : ℚ // 0 < (t : ℝ) ∧ (t : ℝ) < x.ht}}
    {t : ℚ} (hst : (s.val : ℝ) < t) (ho : IsOpen U) (hs : lower x s ∈ U)
    {ι : Type} (f : Ultrafilter ι) (y : ι → X P) (hy : ∀ i, (t : ℝ) < (y i).ht)
    (he : limSet f (X.E ∘ y) ⊆ x.E) : ∃ i, y i ∈ U := by
  have hp := s.property.1
  have hr := s.property.2.trans_le x.bound
  obtain ⟨e, B, hB, ha, hcover, hi⟩ := P.tails (Rat.cast_lt.mp hst)
    (by exact_mod_cast hr) f (X.E ∘ y) (fun i ↦ (y i).fit t (hp.trans hst) (hy i))
    ((x.countable (hp.trans s.property.2)).mono he)
  -- The exact tail union obeys the same dependencies as every member.
  let C (n : ℕ) := ⋃ i ≥ n, (y (e i)).E
  have hb (n) : C n ⊆ B n := iUnion₂_subset fun i h ↦ (hcover i).trans (ha h)
  let z (n : ℕ) : X P := {
    ht := s.val
    E := C n
    pos := hp.le
    bound := hr.le
    zero h := (hp.ne' h).elim
    fit q _ h := P.restrict (Rat.cast_lt.mp h).le (hb n) (hB n)
    deps := by
      intro a h j
      obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp h
      exact mem_iUnion₂.mpr ⟨i, hi, (y _).deps _ he j⟩
  }
  have hm : Monotone z := fun n m h ↦ ⟨le_rfl, iUnion₂_subset fun i hi ↦
    subset_iUnion₂_of_subset i (h.trans hi) Subset.rfl⟩
  have hu : sSup (range z) ∈ U := by
    refine (scott_open.mp ho).1 (show lower x s ≤ sSup (range z) from ?_) hs
    refine ⟨(le_sSup (mem_range_self (f := z) 0)).1, fun a h ↦ ?_⟩
    exact he ((hi a).mp fun n ↦ hb n (h _ (mem_range_self n)))
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (scott_open.mp ho).2 (range_nonempty z)
    (directedOn_range.mpr hm.directed_le) (isLUB_sSup _) hu
  exact ⟨e n, (scott_open.mp ho).1
    (show z n ≤ y (e n) from
      ⟨(hst.trans (hy _)).le, subset_iUnion₂_of_subset n le_rfl Subset.rfl⟩) hn⟩

theorem basis (ho : IsOpen U) {x : X P} (hx : x ∈ U) (hp : 0 < x.ht) :
    ∃ t : ℚ, ∃ F, 0 < (t : ℝ) ∧ x ∈ basic P t F ∧ basic P t F ⊆ U := by
  classical
  obtain ⟨s, hs⟩ := lower_hit ho hx hp
  obtain ⟨t, hst, ht⟩ := exists_rat_btwn s.property.2
  by_contra! hn
  let I := {a | a ∉ x.E}
  have hex (F : Finset I) : ∃ y : X P, (t : ℝ) < y.ht ∧ y ∉ U ∧ ∀ z ∈ F, z.val ∉ y.E := by
    have hw : x ∈ basic P t (F.image Subtype.val) := by
      refine ⟨ht, fun z hz ↦ ?_⟩
      obtain ⟨w, _, rfl⟩ := Finset.mem_image.mp hz
      exact w.property
    obtain ⟨y, ⟨hy, ha⟩, hout⟩ := not_subset.mp (hn t _ (s.property.1.trans hst) hw)
    exact ⟨y, hy, hout, fun z h ↦ ha _ (Finset.mem_image_of_mem _ h)⟩
  choose y hy hout havoid using hex
  let f := Ultrafilter.of (atTop : Filter (Finset I))
  have he : limSet f (X.E ∘ y) ⊆ x.E := by
    intro z hz
    by_contra h
    let w : I := ⟨z, h⟩
    obtain ⟨F, hF, hF'⟩ := ((show ∀ᶠ F in (f : Filter (Finset I)), z ∈ (y F).E from hz).and
      ((eventually_ge_atTop ({w} : Finset I)).filter_mono (Ultrafilter.of_le _))).exists
    exact havoid F w (hF' (Finset.mem_singleton_self _)) hF
  obtain ⟨i, hi⟩ := tail_hit hst ho hs f y hy he
  exact hout i hi

end TopologyByExample.ScottGame.Columns
