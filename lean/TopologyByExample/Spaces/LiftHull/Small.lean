/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiftHull.Hull
public import Mathlib.Order.Filter.Ultrafilter.Cardinality

/-!
# Countability of compact subsets of the lift space

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LiftHull

open Cardinal

/-- A sequence escaping finite sets has infinite range. -/
theorem range_infinite {s : ℕ → Point} (hs : Tendsto s atTop cofinite) :
    (range s).Infinite := by
  intro hf
  obtain ⟨i, hi⟩ := (hs.eventually hf.compl_mem_cofinite).exists
  exact hi (mem_range_self i)

/-- The image of a converging sequence has only finitely many terms outside a
neighborhood of the limit, counted as distinct points. -/
theorem finite_exceptions {s : ℕ → Point} {P : Point → Prop}
    (hp : ∀ᶠ n in atTop, P (s n)) : {x ∈ range s | ¬ P x}.Finite := by
  obtain ⟨N, hn⟩ := eventually_atTop.mp hp
  refine ((finite_Iio N).image s).subset ?_
  rintro _ ⟨⟨i, rfl⟩, h⟩
  exact ⟨i, lt_of_not_ge fun hi ↦ h (hn i hi), rfl⟩

/-- The upper and lower pieces of a generator are separated by their hulls. -/
theorem disjoint_hull_of_disjoint {A : Gen} (hs : Disjoint A.carrier (desc A.carrier))
    {B C : Set Point} (hb : B ⊆ A.carrier) (hc : C ⊆ A.carrier) (hd : Disjoint B C) :
    Disjoint (hull B) (hull C) := by
  have empty (U V : Set Point) (hu : U ⊆ A.carrier) (hv : V ⊆ A.carrier)
      (h : Disjoint U V) : U ∩ hull V = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    exact (mem_hull.mp hx.2).elim (disjoint_left.mp h hx.1)
      (fun he ↦ disjoint_left.mp hs (hu hx.1) (desc_mono hv he))
  have hh := hull_inter_subset B C
  rw [empty B C hb hc hd, empty C B hc hb hd.symm, union_empty, hull_of_finite finite_empty]
    at hh
  exact disjoint_iff_inter_eq_empty.mpr (eq_empty_of_subset_empty hh)

-- We work with any chosen family before maximizing it.
set_option linter.concreteInstances false

variable [F : Family] {A : Gen} {K : Set Point}

/-- The hull of every subset of a generator is closed. -/
theorem closed_hull_subset (ha : A ∈ F.member) {B : Set Point} (hb : B ⊆ A.carrier) :
    IsClosed (hull B) := by
  rcases B.finite_or_infinite with hf | hi
  · rw [hull_of_finite hf]
    exact hf.isClosed
  exact closed_hull (F.ok.sub A ha (A.restrict B hb hi) rfl hb)

/-- A compact set containing a generator must contain uncountably many
points strictly above its level. -/
theorem uncountable_above (hk : IsCompact K) (ha : A ∈ F.member) (hs : A.carrier ⊆ K) :
    ¬ {x ∈ K | A.level < height x}.Countable := by
  intro h
  let e := (Subtype.val : A.carrier → Point)
  have hp (p : Ultrafilter A.carrier) : K ∈ p.map e :=
    Ultrafilter.mem_map.mpr <| mem_of_superset univ_mem fun x _ ↦ hs x.property
  choose z hz ht using fun p ↦ hk.ultrafilter_le_nhds' _ (hp p)
  have lim (p : Ultrafilter A.carrier) (B : Set A.carrier) (hb : B ∈ p) :
      z p ∈ hull (e '' B) := by
    refine isClosed_iff_ultrafilter.mp (closed_hull_subset ha ?_) _ (p.map e) (ht p) ?_
    · rintro _ ⟨x, _, rfl⟩
      exact x.property
    · exact Ultrafilter.mem_map.mpr (mem_of_superset hb fun x hx ↦
        subset_hull _ (mem_image_of_mem _ hx))
  have hi : Function.Injective z := by
    intro p q he
    apply Ultrafilter.eq_of_le
    intro B hb
    by_contra hn
    have hd : Disjoint (e '' Bᶜ) (e '' B) := disjoint_image_of_injective
      (show Function.Injective e from Subtype.val_injective) disjoint_compl_left
    exact disjoint_left.mp (disjoint_hull_of_disjoint (F.ok.self A ha)
      (by rintro _ ⟨x, _, rfl⟩; exact x.property) (by rintro _ ⟨x, _, rfl⟩; exact x.property)
      hd) (lim p _ (Ultrafilter.compl_mem_iff_notMem.mpr hn)) (he.symm ▸ lim q B hb)
  have hc : (range z).Countable := by
    refine (A.countable.union h).mono ?_
    rintro _ ⟨p, rfl⟩
    have hm := lim p univ univ_mem
    have hh : e '' univ ⊆ A.carrier := by rintro _ ⟨x, _, rfl⟩; exact x.property
    exact (mem_hull.mp (hull_mono hh hm)).imp_right fun hn ↦
      ⟨hz p, A.lt_height_of_mem_desc hn⟩
  have : Infinite A.carrier := A.infinite.to_subtype
  have : Countable (range z) := hc.to_subtype
  have hc' : #(Ultrafilter A.carrier) ≤ ℵ₀ := mk_le_aleph0_iff.mpr
    (Equiv.ofInjective z hi).injective.countable
  rw [mk_ultrafilter_of_infinite] at hc'
  exact ((aleph0_le_mk A.carrier).trans_lt ((cantor _).trans (cantor _))).not_ge hc'

omit F in
private theorem countable_of_finite_levels {S : Set Point}
    (h : ∀ q : ℝ, {x ∈ S | height x = q}.Finite) : S.Countable := by
  refine (countable_iUnion fun q : ℚ ↦ (h q).countable).mono ?_
  rintro x hx
  cases x with
  | leaf q | node q => exact mem_iUnion.mpr ⟨q.val, hx, rfl⟩

omit F in
private theorem injective_choices {T : ℕ → Set Point} (h : ∀ n, (T n).Infinite) :
    ∃ s : ℕ → Point, Function.Injective s ∧ ∀ n, s n ∈ T n := by
  have pick (n : ℕ) (u : Fin n → Point) : ∃ x ∈ T n, x ∉ range u :=
    not_subset.mp fun hs ↦ h n ((finite_range u).subset hs)
  choose next hn he using pick
  let f (n : ℕ) (u : ∀ i < n, Point) := next n fun i ↦ u i i.isLt
  let s := Nat.lt_wfRel.wf.fix f
  have eq (n) : s n = next n (fun i ↦ s i) := WellFounded.fix_eq _ _ _
  have ne {i j : ℕ} (hlt : i < j) : s i ≠ s j := by
    intro h
    exact he j (fun k ↦ s k) ⟨⟨i, hlt⟩, h.trans (eq j)⟩
  exact ⟨s, fun i j hij ↦ le_antisymm (le_of_not_gt fun h ↦ ne h hij.symm)
    (le_of_not_gt fun h ↦ ne h hij), fun n ↦ by rw [eq]; exact hn n _⟩

/-- A compact set meets every height fiber in a finite set. -/
theorem finite_levels (hk : IsCompact K) (q : ℝ) : {x ∈ K | height x = q}.Finite := by
  by_contra hi
  let T := {r : ℝ | {x ∈ K | height x = r}.Infinite}
  have hn : T.Nonempty := ⟨q, hi⟩
  have hb : BddAbove T := by
    refine ⟨1, fun r hr ↦ ?_⟩
    obtain ⟨x, _, rfl⟩ := Set.Infinite.nonempty hr
    exact (height_lt_one x).le
  obtain ⟨a, _, ht, ha⟩ := exists_seq_tendsto_sSup hn hb
  obtain ⟨s, hs, hmem⟩ := injective_choices
    (T := fun n ↦ {x ∈ K | height x = a n}) (fun n ↦ ha n)
  let G : Gen := {
    carrier := range s
    level := sSup T
    down := false
    infinite := infinite_range_of_injective hs
    countable := countable_range _
    limit := fun V hv ↦ finite_exceptions (P := fun x ↦ height x ∈ V)
      ((ht.eventually hv).mono fun n hh ↦ (hmem n).2.symm ▸ hh)
    side := by
      rintro _ ⟨n, rfl⟩
      exact (hmem n).2.le.trans (le_csSup hb (ha n)) }
  refine uncountable_above hk (F.ok.up G rfl)
    (by rintro _ ⟨n, rfl⟩; exact (hmem n).1) (countable_of_finite_levels ?_)
  intro r
  by_cases hh : sSup T < r
  · have hf : {x ∈ K | height x = r}.Finite := by
      by_contra he
      exact hh.not_ge (le_csSup hb he)
    exact hf.subset fun _ hx ↦ ⟨hx.1.1, hx.2⟩
  · exact (finite_empty (α := Point)).subset fun _ hx ↦
      (hh (hx.2 ▸ hx.1.2)).elim

/-- Compact sets in the lift topology are countable. -/
theorem compact_countable (hk : IsCompact K) : K.Countable :=
  countable_of_finite_levels (finite_levels hk)

/-- A compact set cannot contain a whole generator. -/
theorem not_subset_compact (hk : IsCompact K) (ha : A ∈ F.member) : ¬ A.carrier ⊆ K :=
  fun hs ↦ uncountable_above hk ha hs ((compact_countable hk).mono fun _ hx ↦ hx.1)

end TopologyByExample.LiftHull
