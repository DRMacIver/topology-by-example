/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairAction.Markers
public import Mathlib.Data.Finset.Max

/-!
# Independent finite colours respecting the marker sets

Use one palette for each finite set outside the hereditary family. Its
colours are the nonempty proper subsets of that set. We prescribe finitely
many colours at a time, with each request made at an arbitrary translate
of a common vertex. A sufficiently late odd root permits every finite
prescription.

At a bad set b, first give each vertex in b its own singleton colour.
Use fresh odd roots to satisfy all the scheduled prescriptions. Elsewhere
allow all but one value. An occurrence of all the singleton colours in
a good set would either contain b or involve a last prescription, which
the bound on odd roots excludes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.PairAction

-- The two actions intentionally use different local configurations.
set_option linter.concreteInstances false

variable [Config]

private theorem large_root {n : ℕ} {l : List ℕ} (h : Before n l)
    {x : X} (hx : n ≤ x.1) : (run l x).1 = x.1 := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    have hi := h i List.mem_cons_self
    have he := ih fun _ hj ↦ h _ (List.mem_cons_of_mem _ hj)
    have hs : run l x ∉ special i := fun hs ↦
      (hi.trans_le hx).not_ge (he.ge.trans (special_old hs).1.le)
    rw [run_cons, step, ite_eq_right hs]
    split
    · split <;> exact he
    · split <;> exact he

/-- A fresh vertex with an odd root cannot occur among eight or more
members of a good set with no other new root and no new letters. -/
theorem excludes_fresh {s : Finset X} (hs : 7 < s.card) (hg : Good s)
    {n z : ℕ} (hlo : ∀ v ∈ s, Low n v)
    (hroot : ∀ v ∈ s, v.1 < n ∨ v.1 = 2 * z + 1) :
    ∀ v ∈ s, v.1 < n := by
  obtain ⟨x, g, h⟩ := hg.resolve_left hs.not_ge
  obtain ⟨l, hl, he⟩ := represented g
  rw [← he] at h
  have hb : Before (max n (rank x)) l := before_of_five (s := s) (by omega)
    (fun v hv ↦ (hlo v hv).mono (le_max_left _ _)) hl
    (fun v hv ↦ (marker_low (h _ hv)).mono (le_max_right _ _))
  have hn : rank x < n := by
    by_contra! hn
    rw [max_eq_right hn] at hb
    have hc : ∀ v ∈ s, run l v ∈ core x := by
      intro v hv
      rcases marker_cases (h v hv) with ht | ⟨m, hm⟩
      · exact ht
      have hh : rank x ≤ v.1 := by
        by_contra! h'
        have ht := hb.old (x := v) ⟨h', (hlo v hv).mono hn⟩
        rw [hm] at ht
        exact (aux_ge x m).not_gt ht.1
      have ht := large_root hb hh
      rw [hm, (hroot v hv).resolve_left (hn.trans hh).not_gt] at ht
      change 2 * Nat.pair (rank x) m = 2 * z + 1 at ht
      omega
    have ht := Finset.card_le_card_of_injOn (run l) (s := s) (t := core x)
      (fun _ ↦ hc _) (run l).injective.injOn
    rw [card_core] at ht
    omega
  rw [max_eq_left hn.le] at hb
  intro v hv
  by_contra! ht
  have hu := large_root hb ht
  rcases marker_cases (h _ hv) with hm | ⟨m, hm⟩
  · have hh := (core_old hm).1
    omega
  · rw [hm, (hroot v hv).resolve_left ht.not_gt] at hu
    change 2 * Nat.pair (rank x) m = 2 * z + 1 at hu
    omega

/-- A finite set outside the hereditary family. -/
abbrev Bad := {s : Finset X // ¬ Good s}

/-- A bad set has at least eight members. -/
theorem bad_card (b : Bad) : 7 < b.val.card :=
  lt_of_not_ge fun h ↦ b.prop (.inl h)

/-- The nonempty proper subsets form the palette. -/
abbrev Colour (b : Bad) := {r : Finset X // r.Nonempty ∧ r ⊂ b.val}

/-- The colour allowing just one value. -/
def single (b : Bad) (v : b.val) : Colour b := ⟨{v.val}, Finset.singleton_nonempty _,
  Finset.ssubset_iff_of_subset (Finset.singleton_subset_iff.mpr v.prop) |>.mpr (by
    have := bad_card b
    by_contra! h
    have hh : b.val ⊆ {v.val} := fun x hx ↦ h x hx
    have hc := Finset.card_le_card hh
    rw [Finset.card_singleton] at hc
    omega)⟩

/-- The colour excluding just one value. -/
def except (b : Bad) (v : b.val) : Colour b := ⟨b.val.erase v.val, by
  have := bad_card b
  rw [← Finset.card_pos, Finset.card_erase_of_mem v.prop]
  omega, Finset.erase_ssubset v.prop⟩

/-- The colour excluding one value always has at least two members. -/
theorem except_not_single (b : Bad) (v : b.val) (x : X) : (except b v).val ≠ {x} := by
  have := bad_card b
  intro h
  have hh : (b.val.erase v.val).card = 1 := congrArg Finset.card h
  rw [Finset.card_erase_of_mem v.prop] at hh
  omega

/-- A coordinate is a bad set together with a translating permutation. -/
abbrev Coord := Bad × G

/-- A simultaneous finite prescription. -/
abbrev Task := Σ s : Finset Coord, (p : s) → Colour p.val.1

instance : Nonempty Task := ⟨⟨∅, fun p ↦ (Finset.notMem_empty _ p.prop).elim⟩⟩

/-- A level bounding both the bad sets and the words of one prescription. -/
def Fits (t : Task) (n : ℕ) : Prop :=
  ∀ p ∈ t.1, (∀ x ∈ p.1.val, Old n x) ∧ ∃ l, Reduced l ∧ run l = p.2.val ∧ Before n l

private theorem fits_some (t : Task) : ∃ n, Fits t n := by
  classical
  obtain ⟨j, hj⟩ := old_bound (t.1.biUnion fun p ↦ p.1.val)
  obtain ⟨k, hk⟩ := word_bound (t.1.image Prod.snd)
  refine ⟨max j k, fun p hp ↦ ⟨fun x hx ↦ ?_, ?_⟩⟩
  · exact (hj x (Finset.mem_biUnion.mpr ⟨p, hp, hx⟩)).mono (le_max_left _ _)
  · obtain ⟨l, hl, he, hb⟩ := hk p.2 (Finset.mem_image.mpr ⟨p, hp, rfl⟩)
    exact ⟨l, hl, he, fun i hi ↦ (hb i hi).trans_le (le_max_right _ _)⟩

/-- Enumerate all prescriptions and give each its own sufficiently late
odd root. -/
theorem schedule : ∃ (e : ℕ → Task) (r : ℕ → ℕ), Surjective e ∧ Injective r ∧
    ∀ i, Fits (e i) (2 * r i + 1) := by
  obtain ⟨e, he⟩ := exists_surjective_nat Task
  choose b hb using fun i ↦ fits_some (e i)
  refine ⟨e, fun i ↦ Nat.pair i (b i), he, fun _ _ h ↦ (Nat.pair_eq_pair.mp h).1,
    fun i p hp ↦ ?_⟩
  have hr : b i ≤ 2 * Nat.pair i (b i) + 1 := by
    have := Nat.right_le_pair i (b i)
    omega
  obtain ⟨hx, l, hl, he, hw⟩ := hb i p hp
  exact ⟨fun x h ↦ (hx x h).mono hr, l, hl, he, fun j hj ↦ (hw j hj).trans_le hr⟩

/-- The i-th prescription. -/
def task : ℕ → Task := schedule.choose

/-- The odd root assigned to the i-th prescription. -/
def location (i : ℕ) := 2 * schedule.choose_spec.choose i + 1

/-- Every finite prescription occurs. -/
theorem task_surjective : Surjective task := schedule.choose_spec.choose_spec.1

/-- Different tasks receive different roots. -/
theorem location_injective : Injective location := by
  intro i j h
  apply schedule.choose_spec.choose_spec.2.1
  unfold location at h
  omega

/-- Each prescription is carried out above its own bounds. -/
theorem task_fits (i : ℕ) : Fits (task i) (location i) :=
  schedule.choose_spec.choose_spec.2.2 i

/-- The site at which a coordinate of a task is read. -/
def site (i : ℕ) (p : Coord) : X := p.2.val (root (location i))

/-- Each site retains the new root and has a list of older letters. -/
theorem site_shape {i : ℕ} {p : Coord} (hp : p ∈ (task i).1) :
    (site i p).1 = location i ∧ Low (location i) (site i p) ∧ run (site i p).2 = p.2.val := by
  obtain ⟨l, hl, he, hb⟩ := (task_fits i p hp).2
  unfold site
  rw [← he, fresh_root hl hb]
  exact ⟨rfl, hb, rfl⟩

/-- Reading a prescription at a site determines its index and its
translating permutation. -/
theorem site_unique {i j : ℕ} {p q : Coord} (hp : p ∈ (task i).1) (hq : q ∈ (task j).1)
    (he : site i p = site j q) : i = j ∧ p.2 = q.2 := by
  obtain ⟨hi, -, hg⟩ := site_shape hp
  obtain ⟨hj, -, hh⟩ := site_shape hq
  rw [he] at hi hg
  exact ⟨location_injective (hi.symm.trans hj), Subtype.ext (hg.symm.trans hh)⟩

/-- An assignment required by one of the schedules. -/
def Scheduled (b : Bad) (v : X) (r : Finset X) : Prop :=
  ∃ (i : ℕ) (p : (task i).1), p.val.1 = b ∧ site i p.val = v ∧
    ((task i).2 p).val = r

private theorem scheduled_unique {b : Bad} {v : X} {r t : Finset X}
    (h : Scheduled b v r) (h' : Scheduled b v t) : r = t := by
  obtain ⟨i, p, he, hv, rfl⟩ := h
  obtain ⟨j, q, hf, hw, rfl⟩ := h'
  obtain ⟨hij, hpq⟩ := site_unique p.prop q.prop (hv.trans hw.symm)
  subst j
  have : p = q := Subtype.ext (Prod.ext (he.trans hf.symm) hpq)
  rw [this]

private theorem scheduled_shape {b : Bad} {v : X} {r : Finset X} (h : Scheduled b v r) :
    (∀ x ∈ b.val, Old v.1 x) ∧ Low v.1 v ∧ ∃ z, v.1 = 2 * z + 1 := by
  obtain ⟨i, p, rfl, rfl, -⟩ := h
  obtain ⟨he, hl, -⟩ := site_shape p.prop
  rw [he]
  exact ⟨(task_fits i p.val p.prop).1, hl, _, rfl⟩

private theorem scheduled_valid {b : Bad} {v : X} {r : Finset X} (h : Scheduled b v r) :
    r.Nonempty ∧ r ⊂ b.val := by
  obtain ⟨i, p, rfl, -, rfl⟩ := h
  exact ((task i).2 p).prop

/-- Select one value in the palette. -/
def first (b : Bad) : b.val :=
  ⟨_, (Finset.card_pos.mp (lt_trans (by decide) (bad_card b))).choose_spec⟩

open Classical in
/-- The underlying colouring for a bad set. -/
def paint (b : Bad) (v : X) : Finset X :=
  if v ∈ b.val then {v} else
  if h : ∃ r, Scheduled b v r then h.choose else (except b (first b)).val

/-- Distinguished vertices carry their singleton colours. -/
theorem paint_self (b : Bad) {v : X} (hv : v ∈ b.val) : paint b v = {v} := by
  rw [paint, ite_eq_left hv]

/-- Every prescription is respected. -/
theorem paint_scheduled {b : Bad} {v : X} {r : Finset X} (h : Scheduled b v r) :
    paint b v = r := by
  have hn : v ∉ b.val := fun hv ↦ lt_irrefl _ ((scheduled_shape h).1 v hv).1
  have he : ∃ r, Scheduled b v r := ⟨r, h⟩
  rw [paint, ite_eq_right hn, dite_eq_left he]
  exact scheduled_unique he.choose_spec h

/-- Each colour is a nonempty proper subset. -/
theorem paint_valid (b : Bad) (v : X) : (paint b v).Nonempty ∧ paint b v ⊂ b.val := by
  by_cases hv : v ∈ b.val
  · rw [paint_self b hv]
    exact (single b ⟨v, hv⟩).prop
  by_cases h : ∃ r, Scheduled b v r
  · rw [paint_scheduled h.choose_spec]
    exact scheduled_valid h.choose_spec
  rw [paint, ite_eq_right hv, dite_eq_right h]
  exact (except b (first b)).prop

private theorem singleton_scheduled {b : Bad} {v x : X}
    (h : paint b v = {x}) (hv : v ∉ b.val) : Scheduled b v {x} := by
  by_cases he : ∃ r, Scheduled b v r
  · rw [← h, paint_scheduled he.choose_spec]
    exact he.choose_spec
  rw [paint, ite_eq_right hv, dite_eq_right he] at h
  exact (except_not_single b _ _ h).elim

/-- A good set consisting of singleton colours, with at least one vertex
outside the palette, has at most seven members. -/
theorem small_singletons {b : Bad} {s : Finset X} (hs : Good s)
    (h : ∀ x ∈ s, ∃ y, paint b x = {y}) (hsub : ¬ s ⊆ b.val) :
    s.card ≤ 7 := by
  classical
  let d := s \ b.val
  have hd : d.Nonempty := by
    obtain ⟨x, hx, hn⟩ := Finset.not_subset.mp hsub
    exact ⟨x, Finset.mem_sdiff.mpr ⟨hx, hn⟩⟩
  obtain ⟨v, hv, hm⟩ := d.exists_max_image Prod.fst hd
  obtain ⟨hvs, hvb⟩ := Finset.mem_sdiff.mp hv
  obtain ⟨y, hy⟩ := h v hvs
  obtain ⟨hold, -, z, hz⟩ := scheduled_shape (singleton_scheduled hy hvb)
  have hlo (x) (hx : x ∈ s) : Low v.1 x := by
    by_cases hb : x ∈ b.val
    · exact (hold x hb).2
    obtain ⟨u, hu⟩ := h x hx
    exact (scheduled_shape (singleton_scheduled hu hb)).2.1.mono
      (hm x (Finset.mem_sdiff.mpr ⟨hx, hb⟩))
  have hroot (x) (hx : x ∈ s) : x.1 < v.1 ∨ x.1 = 2 * z + 1 := by
    by_cases hb : x ∈ b.val
    · exact .inl (hold x hb).1
    rw [← hz]
    exact lt_or_eq_of_le (hm x (Finset.mem_sdiff.mpr ⟨hx, hb⟩))
  by_contra! hcard
  exact lt_irrefl _ (excludes_fresh hcard hs hlo hroot v hvs)

/-- A good set misses at least one singleton colour. -/
theorem missed_value (b : Bad) {s : Finset X} (hs : Good s) :
    ∃ a : b.val, ∀ x ∈ s, paint b x ≠ {a.val} := by
  by_contra! h
  choose w hw he using h
  have hi : Function.Injective w := by
    intro p q hpq
    have h' := he p
    rw [hpq, he q] at h'
    exact Subtype.ext (Finset.singleton_inj.mp h').symm
  let t := b.val.attach.image w
  have ht : t ⊆ s := by
    intro x hx
    obtain ⟨p, -, rfl⟩ := Finset.mem_image.mp hx
    exact hw p
  have hc : t.card = b.val.card := by
    exact (Finset.card_image_of_injective _ hi).trans Finset.card_attach
  have hsing : ∀ x ∈ t, ∃ y, paint b x = {y} := by
    intro x hx
    obtain ⟨p, -, rfl⟩ := Finset.mem_image.mp hx
    exact ⟨_, he p⟩
  by_cases hsub : t ⊆ b.val
  · have ht' := Finset.eq_of_subset_of_card_le hsub hc.ge
    exact b.prop (ht' ▸ hs.mono ht)
  · exact (bad_card b).not_ge (hc ▸ small_singletons (hs.mono ht) hsing hsub)

/-- The colours at a translated coordinate. -/
def values (p : Coord) (x : X) := paint p.1 (p.2.val x)

/-- Simultaneous independent prescriptions at finitely many coordinates. -/
theorem realise (s : Finset Coord) (r : (p : s) → Colour p.val.1) :
    ∃ x : X, ∀ p : s, values p.val x = (r p).val := by
  obtain ⟨i, hi⟩ := task_surjective ⟨s, r⟩
  have hat (t : Task) (ht : task i = t) :
      ∀ p : t.1, values p.val (root (location i)) = (t.2 p).val := by
    subst t
    intro p
    exact paint_scheduled ⟨i, p, rfl, rfl, rfl⟩
  exact ⟨_, hat _ hi⟩

end TopologyByExample.PairAction
