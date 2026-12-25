/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.MetricSpace.Basic
import TopologyByExample.Spaces.SparseTwin012
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Tactic.Linarith

/-!
# Connected subsets of the simple triod

We describe the simple triod by three coordinates, the distances from the centre along the legs, and
study the ways in which connected sets and sequences leave a connected subset of the triod. If there
are three different exits, then there is one in each leg.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TriodCleavable

/-! ### Small sets -/

/-- A set is small if it has fewer than continuum many points. -/
def Small {X : Type} (s : Set X) : Prop := #s < 𝔠

theorem Small.mono {X : Type} {s t : Set X} (h : s ⊆ t) (ht : Small t) : Small s :=
  (mk_le_mk_of_subset h).trans_lt ht

theorem Small.image {X Y : Type} {s : Set X} (hs : Small s) (f : X → Y) : Small (f '' s) :=
  mk_image_le.trans_lt hs

theorem Small.union {X : Type} {s t : Set X} (hs : Small s) (ht : Small t) : Small (s ∪ t) :=
  (mk_union_le s t).trans_lt (add_lt_of_lt aleph0_le_continuum hs ht)

theorem small_of_finite {X : Type} {s : Set X} (hs : s.Finite) : Small s :=
  (lt_aleph0_iff_set_finite.2 hs).trans aleph0_lt_continuum

theorem Small.iUnion {X : Type} {s : ℕ → Set X} (hs : ∀ n, Small (s n)) : Small (⋃ n, s n) := by
  refine (mk_iUnion_le s).trans_lt (mul_lt_of_lt aleph0_le_continuum ?_ ?_)
  · rw [mk_nat]
    exact aleph0_lt_continuum
  · exact Wallace.iSup_nat_lt_continuum hs

theorem not_small_of_values {X : Type} {s : Set X} (g : X → ℝ) {a b : ℝ} (hab : a < b)
    (h : ∀ t ∈ Ioo a b, ∃ x ∈ s, g x = t) : ¬ Small s := by
  intro hs
  refine ((mk_le_mk_of_subset (s := Ioo a b) (t := g '' s) fun t ht ↦ h t ht).trans_lt
    (hs.image g)).ne ?_
  exact mk_Ioo_real hab

theorem subsingleton_of_small {X : Type} [MetricSpace X] {s : Set X} (hs : IsPreconnected s)
    (h : Small s) : s.Subsingleton := by
  intro x hx y hy
  by_contra hxy
  refine not_small_of_values (dist x) (dist_pos.2 hxy) (fun t ht ↦ ?_) h
  have h1 := hs.intermediate_value hx hy (f := dist x) (by fun_prop)
  rw [dist_self] at h1
  exact h1 (Ioo_subset_Icc_self ht)

/-! ### The triod -/

/-- The simple triod: triples of numbers in `[0, 1]` at most one of which does not vanish. -/
abbrev Tri : Type :=
  {v : Fin 3 → ℝ // (∀ i, v i ∈ Icc (0 : ℝ) 1) ∧ ∀ i j, i ≠ j → v i = 0 ∨ v j = 0}

namespace Tri

theorem nonneg (x : Tri) (i : Fin 3) : 0 ≤ x.val i := (x.property.1 i).1

theorem le_one (x : Tri) (i : Fin 3) : x.val i ≤ 1 := (x.property.1 i).2

theorem eq_zero {x : Tri} {i j : Fin 3} (hij : j ≠ i) (h : 0 < x.val i) : x.val j = 0 :=
  (x.property.2 j i hij).resolve_right h.ne'

theorem ext_pos {x y : Tri} {i : Fin 3} (h : x.val i = y.val i) (h0 : 0 < x.val i) : x = y := by
  refine Subtype.ext (funext fun j ↦ ?_)
  by_cases hj : j = i
  · rw [hj, h]
  · rw [eq_zero hj h0, eq_zero hj (h ▸ h0)]

theorem continuous_coord (i : Fin 3) : Continuous fun x : Tri ↦ x.val i :=
  (continuous_apply i).comp continuous_subtypeVal

theorem exists_coord {A : Set Tri} (hA : IsPreconnected A) {x y : Tri} (hx : x ∈ A) (hy : y ∈ A)
    {i : Fin 3} {s : ℝ} (hs : s ∈ Icc (x.val i) (y.val i)) : ∃ w ∈ A, w.val i = s :=
  hA.intermediate_value hx hy (continuous_coord i).continuousOn hs

/-- Two connected sets with small intersection have at most one common point. -/
theorem inter_subsingleton {A N : Set Tri} (hA : IsPreconnected A) (hN : IsPreconnected N)
    (h : Small (A ∩ N)) : (A ∩ N).Subsingleton := by
  have key : ∀ x ∈ A ∩ N, ∀ y ∈ A ∩ N, ∀ i, ¬ x.val i < y.val i := by
    intro x hx y hy i hlt
    refine not_small_of_values (fun w : Tri ↦ w.val i) hlt (fun t ht ↦ ?_) h
    obtain ⟨w, hw, hwt⟩ := exists_coord hA hx.1 hy.1 (Ioo_subset_Icc_self ht)
    obtain ⟨w', hw', hwt'⟩ := exists_coord hN hx.2 hy.2 (Ioo_subset_Icc_self ht)
    have h0 : 0 < w.val i := hwt ▸ (nonneg x i).trans_lt ht.1
    exact ⟨w, ⟨hw, ext_pos (hwt.trans hwt'.symm) h0 ▸ hw'⟩, hwt⟩
  intro x hx y hy
  exact Subtype.ext (funext fun i ↦ le_antisymm (not_lt.1 (key y hy x hx i))
    (not_lt.1 (key x hx y hy i)))

/-- The point `y` is an exit of the set `N` in the leg `i`, away from the centre or, if the second
argument is false, towards the centre. -/
def Exit (N : Set Tri) (e : Bool × Fin 3) (y : Tri) : Prop :=
  if e.1 then (∀ j, j ≠ e.2 → y.val j = 0) ∧ ∀ u ∈ N, u.val e.2 ≤ y.val e.2
  else 0 < y.val e.2 ∧ ∀ u ∈ N, y.val e.2 ≤ u.val e.2

/-- The set `A` contains the points of the leg close to an exit. -/
def Leaves (A : Set Tri) (e : Bool × Fin 3) (y : Tri) : Prop :=
  if e.1 then ∃ b, y.val e.2 < b ∧ ∀ s ∈ Ioo (y.val e.2) b, ∃ w ∈ A, w.val e.2 = s
  else ∃ b, 0 ≤ b ∧ b < y.val e.2 ∧ ∀ s ∈ Ioo b (y.val e.2), ∃ w ∈ A, w.val e.2 = s

theorem exists_exit_of_inter {A N : Set Tri} (hA : IsPreconnected A) (hN : IsPreconnected N)
    {y a : Tri} (hyA : y ∈ A) (hyN : y ∈ N) (haA : a ∈ A) (hay : a ≠ y)
    (h : ∀ w ∈ A, w ∈ N → w = y) : ∃ e, Exit N e y ∧ Leaves A e y := by
  by_cases hc : ∃ i, a.val i < y.val i
  · obtain ⟨i, hi⟩ := hc
    refine ⟨(false, i), ⟨(nonneg a i).trans_lt hi, fun u hu ↦ ?_⟩, a.val i, nonneg a i, hi,
      fun s hs ↦ exists_coord hA haA hyA (Ioo_subset_Icc_self hs)⟩
    change y.val i ≤ u.val i
    by_contra! hlt
    obtain ⟨s, hs, hsy⟩ := exists_between (max_lt hi hlt)
    obtain ⟨w, hw, hws⟩ := exists_coord hA haA hyA ⟨((le_max_left _ _).trans_lt hs).le, hsy.le⟩
    obtain ⟨w', hw', hws'⟩ := exists_coord hN hu hyN ⟨((le_max_right _ _).trans_lt hs).le, hsy.le⟩
    have h0 : 0 < w.val i := hws ▸ (nonneg a i).trans_lt ((le_max_left _ _).trans_lt hs)
    have h1 := h w hw (ext_pos (hws.trans hws'.symm) h0 ▸ hw')
    rw [h1] at hws
    exact hsy.ne' hws
  · push Not at hc
    obtain ⟨i, hi⟩ : ∃ i, y.val i < a.val i := by
      by_contra! hc'
      exact hay (Subtype.ext (funext fun i ↦ le_antisymm (hc' i) (hc i)))
    refine ⟨(true, i), ⟨fun j hj ↦ ?_, fun u hu ↦ ?_⟩, a.val i, hi,
      fun s hs ↦ exists_coord hA hyA haA (Ioo_subset_Icc_self hs)⟩
    · exact le_antisymm ((hc j).trans (eq_zero hj ((nonneg y i).trans_lt hi)).le) (nonneg y j)
    · change u.val i ≤ y.val i
      by_contra! hlt
      obtain ⟨s, hsy, hs⟩ := exists_between (lt_min hi hlt)
      obtain ⟨w, hw, hws⟩ := exists_coord hA hyA haA ⟨hsy.le, (hs.trans_le (min_le_left _ _)).le⟩
      obtain ⟨w', hw', hws'⟩ := exists_coord hN hyN hu
        ⟨hsy.le, (hs.trans_le (min_le_right _ _)).le⟩
      have h0 : 0 < w.val i := hws ▸ (nonneg y i).trans_lt hsy
      have h1 := h w hw (ext_pos (hws.trans hws'.symm) h0 ▸ hw')
      rw [h1] at hws
      exact hsy.ne hws

theorem exists_exit_of_tendsto {N : Set Tri} (hN : IsPreconnected N) {y : Tri} (hy : y ∈ N)
    {x : ℕ → Tri} (hx : Tendsto x atTop (𝓝 y)) (h : ∀ᶠ n in atTop, x n ∉ N) :
    ∃ e, Exit N e y := by
  have hx' : ∀ i, Tendsto (fun n ↦ (x n).val i) atTop (𝓝 (y.val i)) := fun i ↦
    ((continuous_coord i).tendsto y).comp hx
  by_cases hc : ∃ i, ∃ᶠ n in atTop, (x n).val i < y.val i
  · obtain ⟨i, hi⟩ := hc
    obtain ⟨n₀, hn₀⟩ := hi.exists
    refine ⟨(false, i), (nonneg _ i).trans_lt hn₀, fun u hu ↦ ?_⟩
    change y.val i ≤ u.val i
    by_contra! hlt
    obtain ⟨n, hn, hn', hnN⟩ := (hi.and_eventually (((hx' i).eventually_const_lt hlt).and h)).exists
    obtain ⟨w, hw, hws⟩ := exists_coord hN hu hy ⟨hn'.le, hn.le⟩
    exact hnN (ext_pos hws (hws ▸ (nonneg u i).trans_lt hn') ▸ hw)
  · push Not at hc
    obtain ⟨i, hi⟩ : ∃ i, ∃ᶠ n in atTop, y.val i < (x n).val i := by
      by_contra! hc'
      obtain ⟨n, h1, h2, h3⟩ := ((eventually_all.2 hc).and ((eventually_all.2 hc').and h)).exists
      exact h3 ((Subtype.ext (funext fun i ↦ le_antisymm (h2 i) (h1 i)) : x n = y) ▸ hy)
    refine ⟨(true, i), fun j hj ↦ ?_, fun u hu ↦ ?_⟩
    · obtain ⟨n, hn, hn'⟩ := (hi.and_eventually (hc j)).exists
      exact le_antisymm (hn'.trans (eq_zero hj ((nonneg y i).trans_lt hn)).le) (nonneg y j)
    · change u.val i ≤ y.val i
      by_contra! hlt
      obtain ⟨n, hn, hn', hnN⟩ := (hi.and_eventually
        (((hx' i).eventually_lt_const hlt).and h)).exists
      obtain ⟨w, hw, hws⟩ := exists_coord hN hy hu ⟨hn.le, hn'.le⟩
      exact hnN (ext_pos hws (hws ▸ (nonneg y i).trans_lt hn) ▸ hw)

theorem Exit.eq {N : Set Tri} {e : Bool × Fin 3} {y y' : Tri} (h : Exit N e y) (h' : Exit N e y')
    (hy : y ∈ N) (hy' : y' ∈ N) : y = y' := by
  obtain ⟨b, i⟩ := e
  cases b
  · exact ext_pos (le_antisymm (h.2 _ hy') (h'.2 _ hy)) h.1
  · refine Subtype.ext (funext fun j ↦ ?_)
    by_cases hj : j = i
    · rw [hj]
      exact le_antisymm (h'.2 _ hy) (h.2 _ hy')
    · rw [h.1 j hj, h'.1 j hj]

theorem Leaves.not_small {A A' : Set Tri} {e : Bool × Fin 3} {v : Tri} (h : Leaves A e v)
    (h' : Leaves A' e v) : ¬ Small ((A ∩ A') \ {v}) := by
  obtain ⟨c, i⟩ := e
  cases c
  · obtain ⟨b, hb0, hb, hA⟩ := h
    obtain ⟨b', -, hb', hA'⟩ := h'
    refine not_small_of_values (fun w : Tri ↦ w.val i) (max_lt hb hb') fun s hs ↦ ?_
    obtain ⟨w, hw, hws⟩ := hA s ⟨(le_max_left _ _).trans_lt hs.1, hs.2⟩
    obtain ⟨w', hw', hws'⟩ := hA' s ⟨(le_max_right _ _).trans_lt hs.1, hs.2⟩
    have h0 : 0 < w.val i := hws ▸ hb0.trans_lt ((le_max_left _ _).trans_lt hs.1)
    refine ⟨w, ⟨⟨hw, ext_pos (hws.trans hws'.symm) h0 ▸ hw'⟩, ?_⟩, hws⟩
    rintro rfl
    exact hs.2.ne hws.symm
  · obtain ⟨b, hb, hA⟩ := h
    obtain ⟨b', hb', hA'⟩ := h'
    refine not_small_of_values (fun w : Tri ↦ w.val i) (lt_min hb hb') fun s hs ↦ ?_
    obtain ⟨w, hw, hws⟩ := hA s ⟨hs.1, hs.2.trans_le (min_le_left _ _)⟩
    obtain ⟨w', hw', hws'⟩ := hA' s ⟨hs.1, hs.2.trans_le (min_le_right _ _)⟩
    have h0 : 0 < w.val i := hws ▸ (nonneg v i).trans_lt hs.1
    refine ⟨w, ⟨⟨hw, ext_pos (hws.trans hws'.symm) h0 ▸ hw'⟩, ?_⟩, hws⟩
    rintro rfl
    exact hs.1.ne hws

theorem Leaves.not_small_inter {A N : Set Tri} {i : Fin 3} {v : Tri} (h : Leaves A (true, i) v)
    (hN : IsPreconnected N) {u u' : Tri} (hu : u ∈ N) (hu' : u' ∈ N) (huv : u.val i ≤ v.val i)
    (hvu : v.val i < u'.val i) : ¬ Small ((A ∩ N) \ {v}) := by
  refine Leaves.not_small h ⟨u'.val i, hvu, fun s hs ↦ ?_⟩
  exact exists_coord hN hu hu' ⟨huv.trans hs.1.le, hs.2.le⟩

/-- If there are at least three different exits, then they lead away from the centre, in different
legs. -/
theorem all_out {κ : Type} [Fintype κ] (hκ : 3 ≤ Fintype.card κ) {N : Set Tri}
    {e : κ → Bool × Fin 3} (he : Function.Injective e) {y : κ → Tri} (hy : ∀ k, y k ∈ N)
    (h : ∀ k, Exit N (e k) (y k)) : (∀ k, (e k).1 = true) ∧
      Function.Bijective fun k ↦ (e k).2 := by
  have h1 : ∀ k, (e k).1 = true := by
    by_contra! hc
    obtain ⟨k, hk⟩ := hc
    have hk' : (e k).1 = false := by simpa using hk
    have hik := h k
    rw [Exit, hk'] at hik
    have hleg : ∀ l, (e l).2 = (e k).2 := by
      intro l
      by_contra hne
      have h2 : 0 < (y l).val (e k).2 := lt_of_lt_of_le hik.1 (hik.2 _ (hy l))
      have h3 : (y l).val (e l).2 = 0 := eq_zero hne h2
      have hl := h l
      rw [Exit] at hl
      split_ifs at hl
      · exact h2.ne' (hl.1 _ (Ne.symm hne))
      · exact hl.1.ne' h3
    have h4 : Function.Injective fun l ↦ (e l).1 := fun a b hab ↦
      he (Prod.ext hab ((hleg a).trans (hleg b).symm))
    have := Fintype.card_le_of_injective _ h4
    rw [Fintype.card_bool] at this
    omega
  have h2 : Function.Injective fun k ↦ (e k).2 := fun a b hab ↦
    he (Prod.ext ((h1 a).trans (h1 b).symm) hab)
  refine ⟨h1, (Fintype.bijective_iff_injective_and_card _).2 ⟨h2, le_antisymm ?_ ?_⟩⟩
  · exact Fintype.card_le_of_injective _ h2
  · rwa [Fintype.card_fin]

end Tri

end TopologyByExample.OpenProblems.Resolved.TriodCleavable
