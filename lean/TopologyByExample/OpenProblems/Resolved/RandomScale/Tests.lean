/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiagonalCovers
public import TopologyByExample.Theorems.GammaSelection

/-!
# Finite choices from ω-covers of scale spaces

Test a member of the cover on finitely many truncations. Any omitted scale point
must meet a corresponding finite interval. Disjoint intervals then permit a list
of choices indexed by tuples with one coordinate for each possible early term
of a scale point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.RandomScale

@[expose] public noncomputable section

open CardinalCharacteristics.DiagonalScale SelectionPrinciples

variable {I : Type} {f : I → ℕ → ℕ}

/-- The point of the space belonging to a scale index. -/
def pt (f : I → ℕ → ℕ) (i : I) : space f :=
  ⟨fun n => (f i n : ℕ∞), Or.inl (mem_range_self i)⟩

private def trunc (x : ℕ → ℕ) (t n : ℕ) : ℕ∞ :=
  if x n < t then ↑(x n) else ⊤

private theorem trunc_mem (hm : ∀ i, StrictMono (f i)) (t : ℕ) (i : I) :
    trunc (f i) t ∈ space f := by
  refine Or.inr ⟨?_, fun n hn => ?_⟩
  · filter_upwards [eventually_ge_atTop t] with n hn
    exact ite_eq_right (not_lt.mpr (hn.trans ((hm i).id_le n)))
  unfold trunc at hn ⊢
  split_ifs with h h'
  · exact_mod_cast (hm i) (Nat.lt_succ_self n)
  · exact ENat.natCast_lt_top _
  all_goals simp [h] at hn

private theorem finite_trunc (hm : ∀ i, StrictMono (f i)) (t : ℕ) :
    (range fun i => (⟨trunc (f i) t, trunc_mem hm t i⟩ : space f)).Finite := by
  let w (c : Fin t → Fin (t + 1)) (n : ℕ) : ℕ∞ :=
    if hn : n < t then
      if (c ⟨n, hn⟩).val < t then ((c ⟨n, hn⟩).val : ℕ∞) else ⊤
    else ⊤
  apply ((finite_range w).preimage (Subtype.val_injective (p := (· ∈ space f))).injOn).subset
  rintro _ ⟨i, rfl⟩
  refine ⟨fun n => ⟨min (f i n) t, Nat.lt_succ_of_le (min_le_right _ _)⟩, ?_⟩
  funext n
  by_cases h : n < t
  · by_cases h' : f i n < t
    · simp [w, h, trunc, h', min_eq_left h'.le]
    · simp [w, h, trunc, h', min_eq_right (not_lt.mp h')]
  · simp [w, h, trunc, not_lt.mpr ((not_lt.mp h).trans ((hm i).id_le n))]

/-- The eventually infinite points form a countable subset. -/
theorem core_countable (f : I → ℕ → ℕ) :
    {x : space f | ∀ᶠ n in atTop, x.val n = ⊤}.Countable := by
  let w (m : ℕ) (c : Fin m → ℕ∞) (n : ℕ) := if h : n < m then c ⟨n, h⟩ else ⊤
  have hc := countable_iUnion fun m => countable_range (w m)
  apply (hc.preimage (Subtype.val_injective (p := (· ∈ space f)))).mono
  intro x hx
  obtain ⟨m, hm⟩ := eventually_atTop.mp hx
  refine mem_iUnion.mpr ⟨m, fun i => x.val i, ?_⟩
  funext n
  by_cases h : n < m
  · simp [w, h]
  · simp [w, h, hm n (not_lt.mp h)]

private theorem at_trunc {V : Set (space f)} (hv : IsOpen V) (t : ℕ)
    (x : space f) (hx : x ∈ V) :
    ∃ m : ℕ, ∀ i : I, trunc (f i) t = x.val →
      pt f i ∉ V → ∃ k, t ≤ f i k ∧ f i k < m := by
  by_contra! h
  choose i hi ho he using h
  have ht : Tendsto (fun m => pt f (i m)) atTop (𝓝 x) := by
    rw [IsInducing.subtypeVal.tendsto_nhds_iff]
    apply tendsto_pi_nhds.mpr
    intro k
    change Tendsto (fun m => (f (i m) k : ℕ∞)) atTop (𝓝 (x.val k))
    by_cases htop : x.val k = ⊤
    · rw [htop, ENat.tendsto_nhds_top_iff_natCast_lt]
      intro a
      filter_upwards [eventually_gt_atTop a] with m hm
      have hle : t ≤ f (i m) k := by
        by_contra! hn
        have := congrFun (hi m) k
        simp [trunc, hn, htop] at this
      exact_mod_cast hm.trans_le (he m k hle)
    · refine tendsto_const_nhds.congr' (Eventually.of_forall fun m => ?_)
      have hh := congrFun (hi m) k
      unfold trunc at hh
      split at hh
      · exact hh.symm
      · exact (htop hh.symm).elim
  obtain ⟨m, hm⟩ := (ht.eventually (hv.eventually_mem hx)).exists
  exact ho m hm

private theorem interval (hm : ∀ i, StrictMono (f i)) {U : Set (Set (space f))}
    (hu : U ∈ omegaCovers (space f)) {E : Set (space f)} (he : E.Finite) (t : ℕ) :
    ∃ V ∈ U, E ⊆ V ∧ ∃ m > t, ∀ i, pt f i ∉ V → ∃ k, t ≤ f i k ∧ f i k < m := by
  classical
  let T := range fun i => (⟨trunc (f i) t, trunc_mem hm t i⟩ : space f)
  have ht : T.Finite := finite_trunc hm t
  obtain ⟨V, hv, hs⟩ := hu.2.finite_subset (he.union ht).toFinset
  rw [Finite.coe_toFinset] at hs
  choose! M hM using fun x (hx : x ∈ T) => at_trunc (hu.1.isOpen _ hv) t x (hs (.inr hx))
  obtain ⟨N, hN⟩ := (ht.image M).bddAbove
  refine ⟨V, hv, subset_union_left.trans hs, max (t + 1) N, Nat.lt_succ_self t |>.trans_le
    (le_max_left _ _), fun i hi => ?_⟩
  have hx : (⟨trunc (f i) t, trunc_mem hm t i⟩ : space f) ∈ T := mem_range_self i
  obtain ⟨k, hk, hk'⟩ := hM _ hx i rfl hi
  exact ⟨k, hk, hk'.trans_le ((hN (mem_image_of_mem M hx)).trans (le_max_right _ _))⟩

/-- One field for each potentially obstructing index. -/
abbrev Choice (j n : ℕ) := ∀ r : Fin n, Fin (2 ^ Nat.pair j r)

/-- Each tuple names a cover member. When the nth term is sufficiently large, missing the
member requires agreement with a fixed obstruction in at least one field of the tuple. -/
def Test (f : I → ℕ → ℕ) (U : Set (Set (space f))) (E : Set (space f)) (j n h : ℕ)
    (V : Choice j n → Set (space f)) : Prop :=
  (∀ u, V u ∈ U) ∧ (∀ u, E ⊆ V u) ∧
    ∀ i, ∃ w : ℕ → ℕ, h < f i n →
      ∀ u, (∀ r : Fin n, (u r).val ≠ w r) → pt f i ∈ V u

theorem exists_test (hm : ∀ i, StrictMono (f i)) {U : Set (Set (space f))}
    (hu : U ∈ omegaCovers (space f)) {E : Set (space f)} (he : E.Finite) (j n : ℕ) :
    ∃ h V, Test f U E j n h V := by
  classical
  choose W hW hE m hm' hmiss using interval hm hu he
  let a (k : ℕ) := m^[k] 0
  have ha (k) : a (k + 1) = m (a k) := Function.iterate_succ_apply' _ _ _
  have hmono : StrictMono a := strictMono_nat_of_lt_succ fun k => by rw [ha]; exact hm' _
  let e := Fintype.equivFin (Choice j n)
  let N := Fintype.card (Choice j n)
  let Hit (u : Choice j n) (x : ℕ) := a (e u) ≤ x ∧ x < a ((e u).val + 1)
  have unique {x : ℕ} {u v : Choice j n} (hu : Hit u x) (hv : Hit v x) : u = v := by
    apply e.injective
    apply Fin.ext
    exact le_antisymm
      (Nat.le_of_lt_succ (hmono.lt_iff_lt.mp (hu.1.trans_lt hv.2)))
      (Nat.le_of_lt_succ (hmono.lt_iff_lt.mp (hv.1.trans_lt hu.2)))
  refine ⟨a N, fun u => W (a (e u)), fun u => hW _, fun u => hE _, fun i => ?_⟩
  let b (r : ℕ) : Choice j n := if h : ∃ u, Hit u (f i r) then h.choose
    else fun _ => ⟨0, by positivity⟩
  refine ⟨fun r => if h : r < n then (b r ⟨r, h⟩).val else 0, fun hi u hu => ?_⟩
  by_contra hx
  obtain ⟨r, hr, hr'⟩ := hmiss (a (e u)) i hx
  rw [← ha] at hr'
  have hu' : Hit u (f i r) := ⟨hr, hr'⟩
  have hlt : r < n := (hm i).lt_iff_lt.mp <|
    (hr'.trans_le (hmono.monotone (show (e u).val + 1 ≤ N from (e u).isLt))).trans hi
  have h : ∃ v, Hit v (f i r) := ⟨u, hu'⟩
  have heq : u = b r := by
    unfold b
    rw [dite_eq_left h]
    exact unique hu' h.choose_spec
  apply hu ⟨r, hlt⟩
  simp [hlt, heq]

end

end TopologyByExample.OpenProblems.Resolved.RandomScale
