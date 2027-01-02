/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Persistence
public import TopologyByExample.Theorems.ScottGames.WAnchors.Exclusion

/-!
# A strong anchor above an actual request

We put an extra point below the compact set of labels meeting all the
positive conditions and excluding high packets. One final minimal point
allows the preceding window to make a request at this new point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.WAnchors

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

open PacketScott FirstCountableScott

namespace Prep

/-- Low cells receive initial patterns and high cells receive exclusion patterns. -/
abbrev Test := ℕ ⊕ Cell

/-- The location of a test. -/
def pos : Test → Cell
  | .inl n => cell n
  | .inr c => c

/-- The finite pattern prescribed by a test. -/
def required : Test → Pattern
  | .inl n => (sw n).first
  | .inr c => (exclusion c).choose

/-- The test applies on the indicated side of the height of the fixed peak. -/
def active : Test → Prop
  | .inl n => q n < topPoint.ht
  | .inr c => topPoint.ht < c.1

/-- The closed set imposing a pattern when the test is active. -/
def good (i : Test) : Set Y :=
  by
    classical
    exact if active i then
      (up '' {x : Space | ¬∀ z ∈ required i, (pos i, z) ∈ x.E})ᶜ else univ

theorem good_closed (i : Test) : IsClosed (good i) := by
  unfold good
  split
  · apply IsOpen.isClosed_compl
    apply Add.open_old
    have e : {x : Space | ¬∀ z ∈ required i, (pos i, z) ∈ x.E} =
        ⋃ z ∈ required i, {x : Space | (pos i, z) ∉ x.E} := by
      ext
      simp
    rw [e]
    exact isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ open_miss _
  exact isClosed_univ

theorem good_iff (x : Space) (i : Test) (h : active i) :
    up x ∈ good i ↔ ∀ z ∈ required i, (pos i, z) ∈ x.E := by
  simp [good, h, up]

/-- The compact part of the piece satisfying all active tests. -/
def core := piece.carrier ∩ ⋂ i, good i

theorem compact_core : IsCompact core :=
  piece.compact.inter_right (isClosed_iInter good_closed)

theorem low_demand {y : Y} (hy : y ∈ core) (n : ℕ) (hn : q n < topPoint.ht) :
    y ∈ demand n := by
  obtain ⟨u, rfl⟩ := in_piece hy.1
  exact (demand_iff _ _).mpr ((good_iff _ (.inl n) hn).mp (mem_iInter.mp hy.2 _))

/-- A label in the core cannot lie below any point of height above one. -/
theorem core_low {y : Y} (hy : y ∈ core) {x : Space} (h : SpecLE y (up x)) :
    x.ht ≤ topPoint.ht := by
  by_contra! hh
  obtain ⟨u, rfl⟩ := in_piece hy.1
  obtain ⟨l, hl⟩ := x.bounds.2.1
  let c : Cell := (x.ht, l)
  have eq (z) (hz : (c, z) ∈ (copy u True).E) : (c, z) ∈ u.val :=
    Or.resolve_left hz fun he ↦ (zero_lt_one.trans hh).ne' (congrArg Prod.fst he.1)
  have e := (good_iff _ (.inr c) hh).mp (mem_iInter.mp hy.2 _)
  exact (exclusion c).choose_spec.2 _ u.property.2.1 (fun z hz ↦ eq z (e z hz))
    x.rk (fun i ↦ eq _ (spec_iff.mp (Add.old_old.mp h) (hl i)))

theorem pos_inj : InjOn pos {i | active i} := by
  rintro (n | c) hn (m | e) hm h
  · exact congrArg Sum.inl (cell_inj h)
  · exact ((show q n < topPoint.ht from hn).not_ge
      ((show topPoint.ht < e.1 from hm).le.trans_eq (congrArg Prod.fst h.symm))).elim
  · exact ((show q m < topPoint.ht from hm).not_ge
      ((show topPoint.ht < c.1 from hn).le.trans_eq (congrArg Prod.fst h))).elim
  exact congrArg Sum.inr h

theorem active_empty (i : Test) (hi : active i) :
    0 < (pos i).1 ∧ ∀ z, (pos i, z) ∉ topPoint.E := by
  cases i with
  | inl n =>
    exact ⟨q_pos n, fun _ h ↦ (show q n < topPoint.ht from hi).not_ge
      (topPoint.bounds.2.2.1 _ h)⟩
  | inr c =>
    have hh : topPoint.ht < c.1 := hi
    exact ⟨zero_lt_one.trans hh, fun _ h ↦
      hh.ne' (congrArg Prod.fst (Or.resolve_right h (by simp)).1)⟩

theorem finite_good (J : Finset Test) :
    ∃ y ∈ W.region, SpecLE y piece.bound ∧
      ∀ z ∈ piece.carrier, SpecLE z y → z ∈ ⋂ n ∈ J, good n := by
  classical
  have h (i) : Possible (pos i) (required i) := by
    cases i with
    | inl n => exact (sw n).yes
    | inr c => exact (exclusion c).choose_spec.1
  obtain ⟨w, hw, hwx, hmw⟩ := force_at topPoint zero_lt_one pos required h
    (J.filter active) (pos_inj.mono (fun _ hi ↦ (Finset.mem_filter.mp hi).2))
    (fun i hi ↦ active_empty i (Finset.mem_filter.mp hi).2)
  refine ⟨up w, mem_image_of_mem _ hw, Add.old_old.mpr (spec_iff.mpr hwx), ?_⟩
  intro z hz hzy
  obtain ⟨u, rfl⟩ := in_piece hz
  have hs := spec_iff.mp (Add.old_old.mp hzy)
  refine mem_iInter₂.mpr fun i hi ↦ ?_
  by_cases ha : active i
  · apply (good_iff _ _ ha).mpr
    exact fun a hh ↦ hs (hmw i (Finset.mem_filter.mpr ⟨hi, ha⟩) a hh)
  simp [good, ha]

theorem core_nonempty : core.Nonempty := by
  apply piece.compact.inter_iInter_nonempty good good_closed
  intro J
  obtain ⟨y, hy, he, h⟩ := finite_good J
  obtain ⟨z, hz, hz'⟩ := piece.covers y hy he
  exact ⟨z, hz, h z hz hz'⟩

theorem core_le (x : Y) (hx : x ∈ core) : SpecLE (point none) x := by
  obtain ⟨u, rfl⟩ := in_piece hx.1
  apply (point_iff _ _).mpr
  cases h : u.cut with
  | some N => exact ⟨N, N, le_rfl, h⟩
  | none =>
    have hc := u.cert
    rw [h] at hc
    have hm := low_demand hx _ hc.1
    exact (u.property.2.1.omit _ (fun z hz ↦ (above_mem u True u.witness z).mp
      ((demand_iff _ _).mp hm z hz)) hc.2).elim

/-- Adjoin a point below the compact core. -/
abbrev First := Add (fun _ : Unit ↦ core)
/-- The new point below the compact core. -/
abbrev start : First := Add.atom ()
/-- The first inclusion of the space carrying the tests. -/
abbrev liftY : Y → First := Add.old

/-- The actual request sits below both the start and the previous request. -/
def pair : Set First := {start, liftY (point none)}
/-- The space obtained by adding the request point below the pair. -/
abbrev Z := Add (fun _ : Unit ↦ pair)
/-- The composite embedding into the enlarged space. -/
abbrev j : Y → Z := Add.old ∘ liftY
/-- The starting anchor in the enlarged space. -/
abbrev a : Z := Add.old start
/-- The point specifying the obstructed request. -/
abbrev d : Z := Add.atom ()

theorem lc : LocallyCompactSpace Z := by
  have : LocallyCompactSpace Y := local_Y
  have : LocallyCompactSpace First := Add.locallyCompact fun _ ↦ compact_core
  exact Add.locallyCompact fun _ ↦ isCompact_singleton.insert _

theorem jc : Continuous j := Add.continuous_old.comp Add.continuous_old

theorem ji : Function.Injective j := fun _ _ h ↦ Add.old.inj (Add.old.inj h)

theorem jj {x y : Y} : SpecLE (j x) (j y) ↔ SpecLE x y :=
  Add.old_old.trans Add.old_old

theorem ja (x : Y) : ¬SpecLE (j x) a :=
  fun h ↦ Add.old_atom x () (Add.old_old.mp h)

theorem aj {x : Y} : SpecLE a (j x) ↔ ∃ y ∈ core, SpecLE y x :=
  Add.old_old.trans Add.atom_old

theorem da : SpecLE d a :=
  Add.atom_old.mpr ⟨_, mem_insert _ _, specLE_refl _⟩

theorem dj {x : Y} : SpecLE d (j x) ↔ SpecLE (point none) x := by
  refine ⟨?_, fun h ↦ Add.atom_old.mpr ⟨liftY (point none), by simp [pair], Add.old_old.mpr h⟩⟩
  intro h
  obtain ⟨u, hu, h'⟩ := Add.atom_old.mp h
  rcases hu with rfl | he
  · obtain ⟨y, hy, hy'⟩ := Add.atom_old.mp h'
    exact (core_le y hy).trans hy'
  obtain rfl := mem_singleton_iff.mp he
  exact Add.old_old.mp h'

theorem below_a {z : Z} (hz : SpecLE z a) : z = a ∨ z = d := by
  cases z with
  | old v => exact Or.inl (congrArg Add.old (Add.minimal (Add.old_old.mp hz)))
  | atom i => exact Or.inr rfl

theorem min_level {z : Z} {n : ℕ} (hz : SpecLE z (j (point (some n)))) :
    z = j (point (some n)) := by
  cases z with
  | old v =>
    have he := Add.old_old.mp hz
    cases v with
    | old y => exact congrArg j (Add.minimal (Add.old_old.mp he))
    | atom i =>
      obtain ⟨y, hy, hy'⟩ := Add.atom_old.mp he
      obtain rfl := Add.minimal hy'
      obtain ⟨u, hu⟩ := in_piece hy.1
      cases hu
  | atom i =>
    have h : SpecLE d (j (point (some n))) := hz
    have e := Add.minimal (dj.mp h)
    cases e

/-- An open window in the old part. -/
def WW : Window Z where
  region := j '' W.region
  isOpen := by
    rw [show j = (Add.old : First → Z) ∘ liftY from rfl, image_comp]
    exact Add.open_old (Add.open_old W.isOpen)
  level n := j '' W.level n
  compact n := (W.compact n).image jc
  inside n := by
    refine subset_trans (image_mono (W.inside n)) (interior_maximal
      (image_mono interior_subset) ?_)
    rw [show j = (Add.old : First → Z) ∘ liftY from rfl, image_comp]
    exact Add.open_old (Add.open_old isOpen_interior)
  sub n := image_mono (W.sub n)
  exhausts := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := W.exhausts x hx
    exact ⟨n, mem_image_of_mem _ hn⟩

/-- Enlarge a window to include a single new point under a compact
set already covered at every level. -/
def enlarge {B : Type} [TopologicalSpace B] {K : Set B} (T : Window B)
    (h : ∀ n, K ⊆ T.level n) : Window (Add (fun _ : Unit ↦ K)) where
  region := insert (Add.atom ()) (Add.old '' T.region)
  isOpen := Add.open_one T.isOpen ((h 0).trans (T.sub _))
  level n := insert (Add.atom ()) (Add.old '' T.level n)
  compact n := ((T.compact n).image Add.continuous_old).insert _
  inside n := subset_trans (insert_subset_insert (image_mono (T.inside n)))
    (interior_maximal (insert_subset_insert (image_mono interior_subset))
      (Add.open_one isOpen_interior ((h n).trans (T.inside n))))
  sub n := insert_subset_insert (image_mono (T.sub _))
  exhausts := by
    rintro _ (rfl | ⟨x, hx, rfl⟩)
    · exact ⟨0, mem_insert _ _⟩
    obtain ⟨n, hn⟩ := T.exhausts _ hx
    exact ⟨n, Or.inr (mem_image_of_mem _ hn)⟩

/-- The earlier window extended by the two new points. -/
def VV : Window Z := by
  have hc (n) : core ⊆ V.level n := by
    intro x hx
    obtain ⟨u, rfl⟩ := in_piece hx.1
    exact Or.inl (mem_image_of_mem _ (in_layer (low_neg n)))
  exact enlarge (enlarge V hc) (K := pair) (fun n ↦ insert_subset (mem_insert _ _)
    (singleton_subset_iff.mpr (Or.inr (mem_image_of_mem _ (Or.inr
      (mem_image_of_mem _ (mem_insert _ _)))))))

theorem level_point (n : ℕ) : j (point (some n)) ∈ VV.level n :=
  Or.inr (mem_image_of_mem _ (Or.inr (mem_image_of_mem _ (level_mem n))))

theorem d_mem (n : ℕ) : d ∈ VV.level n := mem_insert _ _

theorem d_in : d ∈ VV.region := VV.sub _ (d_mem 0)

/-- Adjoining the start to the piece gives an anchor at which the
request can be made. -/
def P : Piece WW where
  carrier := insert a (j '' piece.carrier)
  compact := (piece.compact.image jc).insert _
  bound := j piece.bound
  mem := mem_image_of_mem _ piece.mem
  below := by
    rintro _ (rfl | ⟨x, hx, rfl⟩)
    · obtain ⟨u, hu⟩ := core_nonempty
      exact aj.mpr ⟨_, hu, piece.below _ hu.1⟩
    exact jj.mpr (piece.below _ hx)
  covers := by
    rintro _ ⟨y, hy, rfl⟩ he
    obtain ⟨x, hx, hxy⟩ := piece.covers _ hy (jj.mp he)
    exact ⟨_, Or.inr (mem_image_of_mem _ hx), jj.mpr hxy⟩

end Prep

end TopologyByExample.WAnchors
