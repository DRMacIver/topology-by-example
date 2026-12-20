/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiftHull.Hull
public import TopologyByExample.Theorems.WayBelowUltrafilter
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Basic.Denumerable
import Mathlib.Order.Filter.AtTopBot.Finset

/-!
# Core compactness of the lift topology

Every admissible family gives a core-compact topology. For a free ultrafilter carried
by a low open set, the essential step is to find a countably supported ultrafilter
agreeing on every generator hull. One more lift gives a limit at any prescribed
higher height, with the tag still free to avoid countably many exceptional points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LiftHull

variable {p : Ultrafilter Point} {b c : ℝ}

/-- An ultrafilter carried below a cutoff cannot contain the hull of a generator
converging above that cutoff. -/
theorem Gen.level_le_of_hull_mem (A : Gen) (hp : p.toFilter ≤ cofinite)
    (hb : {x | height x < b} ∈ p) (ha : hull A.carrier ∈ p) : A.level ≤ b := by
  by_contra! hn
  have hf := hp (A.limit _ (Ioi_mem_nhds hn)).compl_mem_cofinite
  obtain ⟨x, hx, hx', h⟩ :=
    Filter.nonempty_of_mem (inter_mem hf (inter_mem hb ha) : _ ∈ p.toFilter)
  rcases mem_hull.mp h with h | h
  · exact hx ⟨h, not_lt.mpr hx'.le⟩
  · exact (A.lt_height_of_mem_desc h).not_ge (hx'.le.trans hn.le)

private theorem infinite_of_hull_mem {S : Set Point} (hp : p.toFilter ≤ cofinite)
    (hs : hull S ∈ p) : S.Infinite := by
  intro hf
  rw [hull_of_finite hf] at hs
  exact (Ultrafilter.compl_mem_iff_notMem.mp (hp hf.compl_mem_cofinite : Sᶜ ∈ p)) hs

private theorem hull_sdiff_mem {S T : Set Point} (hs : hull S ∈ p) (ht : hull T ∉ p) :
    hull (S \ hull T) ∈ p := by
  have h : S ⊆ hull T ∪ (S \ hull T) :=
    fun _ hx ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨hx, hn⟩
  have hh : hull (hull T ∪ (S \ hull T)) ∈ p := mem_of_superset hs (hull_mono h)
  rw [hull_union, hull_hull] at hh
  exact (Ultrafilter.union_mem_iff.mp hh).resolve_left ht

-- The admissible family remains an arbitrary parameter until maximality is needed.
set_option linter.concreteInstances false

variable [F : Family]

/-- A generator is active when its hull belongs to the ultrafilter. -/
def activeHulls (p : Ultrafilter Point) : Set Gen := {A ∈ F.member | hull A.carrier ∈ p}

/-- Thin a high active generator until each primitive point agrees with the
ultrafilter on the given finite list of hulls. -/
private theorem finite_agreement (hp : p.toFilter ≤ cofinite) {A : Gen} (ha : A ∈ activeHulls p)
    (I : Finset F.member)
    (hr : ∀ B ∈ I, hull B.val.carrier ∈ p → B.val.rank ≤ A.rank) :
    ∃ S ⊆ A.carrier, hull S ∈ p ∧ ∀ x ∈ S, ∀ B ∈ I,
      (x ∈ hull B.val.carrier ↔ hull B.val.carrier ∈ p) := by
  classical
  induction I using Finset.induction_on with
  | empty => exact ⟨_, subset_rfl, ha.2, by simp⟩
  | @insert B I _ ih =>
    obtain ⟨S, hs, hm, h⟩ := ih fun C hc ↦ hr C (Finset.mem_insert_of_mem hc)
    by_cases hb : hull B.val.carrier ∈ p
    · let A' := A.restrict S hs (infinite_of_hull_mem hp hm)
      have ha' : A' ∈ F.member := F.ok.sub A ha.1 A' rfl hs
      refine ⟨S ∩ hull B.val.carrier, inter_subset_left.trans hs,
        hull_inter_mem ha' B.property (hr B (Finset.mem_insert_self _ _) hb) hp hm hb, ?_⟩
      intro x hx C hc
      rcases Finset.mem_insert.mp hc with rfl | hc
      · exact iff_of_true hx.2 hb
      exact h x hx.1 C hc
    refine ⟨S \ hull B.val.carrier, sdiff_subset.trans hs, hull_sdiff_mem hm hb, ?_⟩
    intro x hx C hc
    rcases Finset.mem_insert.mp hc with rfl | hc
    · exact iff_of_false hx.2 hb
    exact h x hx.1 C hc

/-- A single countable set of candidates suffices for all finite lists, even
after finitely many points have been discarded. -/
private theorem countable_agreement (hp : p.toFilter ≤ cofinite)
    (hb : {x | height x < b} ∈ p) (hbc : b < c) (ha : (activeHulls p).Nonempty) :
    ∃ S : Set Point, S.Countable ∧ S.Infinite ∧
      ∀ (I : Finset F.member) (T : Set Point), T.Finite →
        ∃ x ∈ S, x ∉ T ∧ height x < c ∧ ∀ B ∈ I,
          (x ∈ hull B.val.carrier ↔ hull B.val.carrier ∈ p) := by
  obtain ⟨v, hv, hcof⟩ := exists_cofinal ha
  refine ⟨⋃ n, (v n).carrier, countable_iUnion fun n ↦ (v n).countable,
    (v 0).infinite.mono (subset_iUnion _ 0), fun I T ht ↦ ?_⟩
  have hd : ∀ᶠ n in atTop, ∀ B ∈ I, hull B.val.carrier ∈ p → B.val.rank ≤ (v n).rank := by
    refine (eventually_all_finset I).mpr fun B _ ↦ ?_
    by_cases h : hull B.val.carrier ∈ p
    · exact (hcof B.val ⟨B.property, h⟩).mono fun _ hn _ ↦ hn
    exact Eventually.of_forall fun _ hn ↦ (h hn).elim
  obtain ⟨n, hn⟩ := hd.exists
  obtain ⟨R, hr, hm, h⟩ := finite_agreement hp (hv n) I hn
  have hl := ((v n).level_le_of_hull_mem hp hb (hv n).2).trans_lt hbc
  have hf := (v n).limit _ (Iio_mem_nhds hl)
  obtain ⟨x, hx, hx'⟩ := (infinite_of_hull_mem hp hm).exists_notMem_finite (ht.union hf)
  exact ⟨x, mem_iUnion.mpr ⟨n, hr hx⟩, fun h ↦ hx' (.inl h),
    Classical.byContradiction fun h ↦ hx' (.inr ⟨hr hx, h⟩), h x hx⟩

/-- Replace an ultrafilter by a countably supported one without changing any
generator hull test. Its points still satisfy the height bound with arbitrarily
small slack. -/
theorem exists_lift_data (hp : p.toFilter ≤ cofinite) (hb : {x | height x < b} ∈ p)
    (hbc : b < c) (ha : (activeHulls p).Nonempty) :
    ∃ (u : ℕ → Point) (g : Ultrafilter ℕ), Function.Injective u ∧ g.toFilter ≤ cofinite ∧
      {n | height (u n) < c} ∈ g ∧ ∀ A ∈ F.member,
        ({n | u n ∈ hull A.carrier} ∈ g ↔ hull A.carrier ∈ p) := by
  classical
  obtain ⟨S, hs, hi, hS⟩ := countable_agreement hp hb hbc ha
  have : Countable S := hs.to_subtype
  have : Infinite S := hi.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ S) := inferInstance
  let u : ℕ → Point := Subtype.val ∘ e
  have he : range u = S := by
    unfold u
    rw [e.surjective.range_comp, Subtype.range_coe]
  have H (i : Finset F.member × Finset ℕ) :
      ∃ n, n ∉ i.2 ∧ height (u n) < c ∧
        ∀ A ∈ i.1, (u n ∈ hull A.val.carrier ↔ hull A.val.carrier ∈ p) := by
    obtain ⟨x, hx, hx', hl, h⟩ := hS i.1 _ (i.2.finite_toSet.image u)
    obtain ⟨n, rfl⟩ := (he.symm ▸ hx : x ∈ range u)
    exact ⟨n, fun hn ↦ hx' ⟨n, hn, rfl⟩, hl, h⟩
  choose t ht ht' ht'' using H
  let g := Ultrafilter.map t (Ultrafilter.of atTop)
  refine ⟨u, g, Subtype.val_injective.comp e.injective, ?_, ?_, ?_⟩
  · apply le_cofinite_iff_eventually_ne.mpr
    intro n
    apply Ultrafilter.of_le
    filter_upwards [eventually_ge_atTop ((∅, {n}) : Finset F.member × Finset ℕ)]
      with i hi
    exact fun h ↦ ht i (h.symm ▸ hi.2 (Finset.mem_singleton_self _))
  · exact Ultrafilter.of_le _ (Eventually.of_forall ht')
  intro A hA
  have hh : {n | u n ∈ hull A.carrier ↔ hull A.carrier ∈ p} ∈ g := by
    apply Ultrafilter.of_le
    filter_upwards [eventually_ge_atTop (({⟨A, hA⟩}, ∅) : Finset F.member × Finset ℕ)] with i hi
    exact ht'' i _ (hi.1 (Finset.mem_singleton_self _))
  constructor
  · intro ha
    obtain ⟨n, hn, hn'⟩ := Filter.nonempty_of_mem (inter_mem hh ha : _ ∈ g.toFilter)
    exact hn.mp hn'
  · exact fun h ↦ mem_of_superset hh fun _ hn ↦ hn.mpr h

private theorem converges (hp : p.toFilter ≤ cofinite) (hb : {x | height x < b} ∈ p)
    {y : Point} (hy : b < height y) (hm : ∀ A ∈ activeHulls p, y ∈ desc A.carrier) :
    p.toFilter ≤ 𝓝 y := by
  intro S hs
  obtain ⟨_, ⟨a, L, P, hl, rfl⟩, ⟨ha, hL, _⟩, h⟩ := basis.mem_nhds_iff.mp hs
  have he : ∀ᶠ x in p.toFilter, ∀ A ∈ L, x ∉ hull A.carrier := by
    refine (eventually_all_finset L).mpr fun A hA ↦ ?_
    exact Ultrafilter.compl_mem_iff_notMem.mpr fun hn ↦
      hL A hA (desc_subset_hull _ (hm A ⟨hl A hA, hn⟩))
  filter_upwards [show _ ∈ p.toFilter from hb, he, hp P.finite_toSet.compl_mem_cofinite]
    with x hx hx' hx''
  exact h ⟨hx.trans (hy.trans ha), hx', hx''⟩

/-- At any prescribed higher height there is a real-indexed family of distinct limits
of the ultrafilter. Descendant membership in each generator is exactly activity. -/
theorem exists_limits (hp : p.toFilter ≤ cofinite) (hb : {x | height x < b} ∈ p)
    (q : Height) (hq : b < (q.val : ℝ)) :
    ∃ f : ℝ → Point, Function.Injective f ∧ ∀ t, height (f t) = (q.val : ℝ) ∧
      p.toFilter ≤ 𝓝 (f t) ∧ ∀ A ∈ F.member, (f t ∈ desc A.carrier ↔ hull A.carrier ∈ p) := by
  have aux : ∃ f : ℝ → Point, Function.Injective f ∧ ∀ t, height (f t) = (q.val : ℝ) ∧
      ∀ A ∈ F.member, (f t ∈ desc A.carrier ↔ hull A.carrier ∈ p) := by
    by_cases ha : (activeHulls p).Nonempty
    · obtain ⟨c, hbc, hcq⟩ := exists_between hq
      obtain ⟨u, g, hu, hg, hc, he⟩ := exists_lift_data hp hb hbc ha
      have hv : Valid q u g := ⟨hu, hg, c, hcq, hc⟩
      refine ⟨fun t ↦ .node q t u g, fun _ _ h ↦ (Point.node.inj h).2.1, fun t ↦
        ⟨rfl, fun A hA ↦ ⟨fun h ↦ (he A hA).mp h.2, fun h ↦ ⟨hv, (he A hA).mpr h⟩⟩⟩⟩
    exact ⟨Point.leaf q, fun _ _ h ↦ (Point.leaf.inj h).2,
      fun t ↦ ⟨rfl, fun A hA ↦ iff_of_false id fun h ↦ ha ⟨A, hA, h⟩⟩⟩
  obtain ⟨f, hf, h⟩ := aux
  exact ⟨f, hf, fun t ↦ ⟨(h t).1, converges hp hb ((h t).1.symm ▸ hq)
    (fun A hA ↦ ((h t).2 A hA.1).mpr hA.2), (h t).2⟩⟩

omit F in
private theorem fresh_tag {f : ℝ → Point} (hf : Function.Injective f)
    {S : Set Point} (hs : S.Countable) (L : Finset Gen) :
    ∃ t, f t ∉ S ∧ ∀ A ∈ L, f t ∉ A.carrier := by
  have hc := hs.union (L.finite_toSet.countable.biUnion (fun A _ ↦ A.countable))
  obtain ⟨t, _, ht⟩ := not_subset.mp (fun h ↦ not_countable_univ ((hc.preimage hf).mono h))
  exact ⟨t, fun h ↦ ht (.inl h), fun A hA h ↦ ht (.inr (mem_iUnion₂.mpr ⟨A, hA, h⟩))⟩

/-- Lowering a basic height cutoff gives a way-below pair. -/
theorem wayBelowOpen_basic {a : ℝ} (hba : b < min a 1) (L : Finset Gen) (P : Finset Point)
    (hl : ∀ A ∈ L, A ∈ F.member) : WayBelowOpen (basic b L P) (basic a L P) := by
  refine .of_free_ultrafilter (fun _ h ↦ ⟨h.1.trans (lt_min_iff.mp hba).1, h.2⟩)
    fun p hp hm ↦ ?_
  have hb : {x | height x < b} ∈ p := mem_of_superset hm fun _ h ↦ h.1
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (hb : _ ∈ p.toFilter)
  obtain ⟨q, hq, hq'⟩ := exists_height_between ((height_pos x).trans hx).le
    (min_le_right a 1) hba
  obtain ⟨f, hf, h⟩ := exists_limits hp hb q hq
  obtain ⟨t, ht, ht'⟩ := fresh_tag hf P.finite_toSet.countable L
  refine ⟨f t, ⟨(h t).1.trans_lt (lt_min_iff.mp hq').1, fun A hA ha ↦ ?_, ht⟩, (h t).2.1⟩
  have he := ((h t).2.2 A (hl A hA)).mp ((mem_hull.mp ha).resolve_left (ht' A hA))
  obtain ⟨y, hy, hy'⟩ := Filter.nonempty_of_mem (inter_mem hm he : _ ∈ p.toFilter)
  exact hy.2.1 A hA hy'

/-- Core compactness holds for every admissible family of generators. -/
instance : CoreCompactSpace Point where
  exists_wayBelowOpen U ho x hx := by
    obtain ⟨_, ⟨a, L, P, hl, rfl⟩, ⟨ha, h⟩, hsub⟩ := basis.mem_nhds_iff.mp (ho.mem_nhds hx)
    obtain ⟨b, hb, hba⟩ := exists_between (lt_min ha (height_lt_one x))
    exact ⟨_, open_basic b L P hl, ⟨hb, h⟩,
      WayBelowOpen.mono subset_rfl (wayBelowOpen_basic hba L P hl) hsub⟩

/-- No neighbourhood is countable. Leaves at the height of the centre allow
uncountably many choices of tag. -/
theorem not_countable_of_mem_nhds {U : Set Point} {x : Point} (hu : U ∈ 𝓝 x) :
    ¬ U.Countable := by
  intro hc
  obtain ⟨_, ⟨a, L, P, _, rfl⟩, ⟨ha, _⟩, hsub⟩ := basis.mem_nhds_iff.mp hu
  obtain ⟨q, he⟩ : ∃ q : Height, height x = (q.val : ℝ) := by
    cases x with
    | leaf q | node q => exact ⟨q, rfl⟩
  have hi : Function.Injective (Point.leaf q) := fun _ _ h ↦ (Point.leaf.inj h).2
  obtain ⟨t, ht, h⟩ := fresh_tag hi (hc.union P.finite_toSet.countable) L
  exact ht (.inl (hsub ⟨he.symm.trans_lt ha, fun A hA ↦ h A hA, fun h ↦ ht (.inr h)⟩))

/-- If compact sets are countable, no point has a compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace_of_countable
    (hc : ∀ K : Set Point, IsCompact K → K.Countable) : ¬ WeaklyLocallyCompactSpace Point := by
  intro h
  obtain ⟨q, _⟩ := exists_height_between (le_refl 0) (le_refl 1) zero_lt_one
  obtain ⟨K, hk, hm⟩ := h.exists_compact_mem_nhds (Point.leaf q 0)
  exact not_countable_of_mem_nhds hm (hc K hk)

end TopologyByExample.LiftHull
