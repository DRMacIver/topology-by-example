/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.SouslinResolution.Labels
import TopologyByExample.Theorems.SouslinResolution.Step

/-!
# Resolutions which split sequences

In the limit space of a Souslin tree the points `y` with `y o = m`, for the first index `o` and a
natural number `m`, form a clopen set. We choose one point from each of these sets. The chosen
points and the points `y` with `y o = ∞` form a closed subspace, which is compact and countably
tight. We show that no subsequence of the chosen points converges if the resolutions are chosen
with the help of a guess.

A guess, or fan, at the stage `c` consists of finite sets `H c n` which increase to the set of all
stages below `c`, and of intervals `(lo c n, hi c n]` of natural numbers, which are pairwise
disjoint. A function `y` is caught at `x`, `c` and `n` if `y o` belongs to the interval with the
number `n` and the coordinates of `y` with respect to `x` at the stages in `H c n` are close to the
values of `x`. Away from `x` the sets of functions which are caught are locally finite. So the map
which resolves `x` at `c` may be changed on them, and we let it take two different values for the
two colours of the number `n`. The requirements which come from the tree are not affected, since
they concern functions that agree with `x` at `o`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SouslinResolution

variable {Ω : Type*} [LinearOrder Ω]

/-- The value `u` is equal to `v`, or `v` is infinite and `u` is larger than `l`. -/
@[expose] def Near (l : ℕ) (v u : ℕ∞) : Prop := u = v ∨ v = ⊤ ∧ (l : ℕ∞) < u

theorem isClopen_Ioi_enat (l : ℕ) : IsClopen (Ioi (l : ℕ∞)) := by
  refine ⟨⟨?_⟩, isOpen_Ioi⟩
  rw [compl_Ioi, isOpen_iff_mem_nhds]
  exact fun c hc ↦ (ENat.mem_nhds_iff (lt_of_le_of_lt hc (ENat.natCast_lt_top l)).ne).mpr hc

theorem isClopen_near (l : ℕ) (v : ℕ∞) : IsClopen {u | Near l v u} := by
  by_cases hv : v = ⊤
  · subst hv
    convert isClopen_Ioi_enat l using 1
    ext u
    refine ⟨fun h ↦ h.elim (fun h ↦ h ▸ ENat.natCast_lt_top l) fun h ↦ h.2, fun h ↦ Or.inr ⟨rfl, h⟩⟩
  · have : {u | Near l v u} = {v} := by
      ext u
      simp [Near, hv]
    exact this ▸ ⟨isClosed_singleton, ENat.isOpen_singleton hv⟩

/-- A value other than `v` has a neighbourhood which is not close to `v`. -/
theorem exists_eventually_not_near {v w : ℕ∞} (h : v ≠ w) :
    ∃ N : ℕ, ∀ᶠ u in 𝓝 w, ∀ l, N ≤ l → ¬ Near l v u := by
  by_cases hw : w = ⊤
  · refine ⟨0, ?_⟩
    have hv : v ≠ ⊤ := hw ▸ h
    filter_upwards [isOpen_ne.mem_nhds h.symm] with u hu l _ hn
    exact hn.elim hu fun h ↦ hv h.1
  · lift w to ℕ using hw
    refine ⟨w, ?_⟩
    filter_upwards [(ENat.isOpen_singleton (ENat.natCast_ne_top w)).mem_nhds rfl] with u hu l hl hn
    obtain rfl : u = w := hu
    exact hn.elim (fun h' ↦ h h'.symm) fun h' ↦ (ENat.natCast_lt_natCast.mp h'.2).not_ge hl

/-- The finite sets `H c n` increase to the initial segment of `c`, and the intervals
`(lo c n, hi c n]` are disjoint and unbounded. -/
structure IsFan (H : Ω → ℕ → Finset Ω) (lo hi : Ω → ℕ → ℕ) (c : Ω) : Prop where
  /-- The finite sets exhaust the initial segment. -/
  mem_iff : ∀ d, (∃ n, d ∈ H c n) ↔ d < c
  /-- The finite sets increase. -/
  monotone : Monotone (H c)
  /-- The lower bounds increase. -/
  monotone_lo : Monotone (lo c)
  /-- The intervals are disjoint. -/
  hi_le : ∀ n, hi c n ≤ lo c (n + 1)
  /-- The lower bounds are unbounded. -/
  exists_le : ∀ k, ∃ n, k ≤ lo c n

variable {F F' : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞} {H : Ω → ℕ → Finset Ω} {lo hi : Ω → ℕ → ℕ}
  {o c : Ω} {x y z : Ω → ℕ∞} {n k : ℕ}

/-- The function `y` is caught by the fan at `c`, `x` and `n`. -/
@[expose] def Caught (F : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞) (H : Ω → ℕ → Finset Ω)
    (lo hi : Ω → ℕ → ℕ) (o c : Ω) (x : Ω → ℕ∞) (n : ℕ) (y : Ω → ℕ∞) : Prop :=
  x o = ⊤ ∧ (lo c n : ℕ∞) < y o ∧ y o ≤ hi c n ∧
    ∀ e ∈ H c n, Near (lo c n) (x e) (coord F e x y)

theorem Caught.unique (hf : IsFan H lo hi c) (h : Caught F H lo hi o c x n y)
    (h' : Caught F H lo hi o c x k y) : n = k := by
  have key {n k : ℕ} (hlt : n < k) (h : Caught F H lo hi o c x n y)
      (h' : Caught F H lo hi o c x k y) : False := by
    have h1 : hi c n ≤ lo c k := (hf.hi_le n).trans (hf.monotone_lo hlt)
    exact ((h.2.2.1.trans (ENat.natCast_le_natCast.mpr h1)).trans_lt h'.2.1).false
  rcases lt_trichotomy n k with hlt | rfl | hlt
  exacts [(key hlt h h').elim, rfl, (key hlt h' h).elim]

theorem Caught.ne (h : Caught F H lo hi o c x n y) : y o ≠ x o := fun he ↦
  (ENat.natCast_ne_top (hi c n)) (top_le_iff.mp ((he.trans h.1) ▸ h.2.2.1))

theorem caught_congr (hf : IsFan H lo hi c) (h : ∀ d < c, F d = F' d) :
    Caught F H lo hi o c x n y ↔ Caught F' H lo hi o c x n y := by
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    forall₂_congr fun e he ↦ ?_
  simp only [coord, h e ((hf.mem_iff e).mp ⟨n, he⟩)]

/-- The predicate depends only on the values of `x` below `c`. -/
theorem caught_congr_left (hF : ∀ d < c, IsResolving F d (F d)) (hf : IsFan H lo hi c) (ho : o < c)
    (h : EqOn x z (Iio c)) : Caught F H lo hi o c x n y ↔ Caught F H lo hi o c z n y := by
  refine and_congr (by rw [h ho]) (and_congr_right fun _ ↦ and_congr_right fun _ ↦
    forall₂_congr fun e he ↦ ?_)
  have hec : e < c := (hf.mem_iff e).mp ⟨n, he⟩
  rw [coord_congr_left (hF e hec) (h.mono (Iio_subset_Iio hec.le)), h hec]

theorem coord_of_isBot (ho : IsBot o) (x y : Ω → ℕ∞) : coord F o x y = y o :=
  coord_of_eqOn fun e he ↦ ((ho e).not_gt he).elim

theorem tendsto_apply_of_isBot (ho : IsBot o) (hoc : o < c) :
    Tendsto (fun y : Ω → ℕ∞ ↦ y o) (nhdsAt F (Iio c) z) (𝓝 (z o)) := by
  have h := tendsto_coord (F := F) (S := Iio c) hoc z z
  have hz : coord F o z = fun y ↦ y o := funext (coord_of_isBot ho z)
  rwa [hz] at h

variable [WellFoundedLT Ω]

/-- **The functions which are caught form a locally constant family away from `x`.** -/
theorem eventually_caught_iff (ho : IsBot o) (hoc : o < c)
    (hf : IsFan H lo hi c) (h : ¬ EqOn x z (Iio c)) :
    ∀ᶠ y in nhdsAt F (Iio c) z, ∀ n, Caught F H lo hi o c x n y ↔ Caught F H lo hi o c x n z := by
  obtain ⟨d, hd, hs⟩ := exists_splitAt (IsLowerSet.Iio c) h
  obtain ⟨N, hN⟩ := exists_eventually_not_near hs.2
  have h1 : ∀ᶠ y in nhdsAt F (Iio c) z, ∀ l, N ≤ l → ¬ Near l (x d) (coord F d x y) := by
    have := tendsto_coord (F := F) (S := Iio c) hd x z
    rw [coord_of_eqOn hs.1] at this
    exact this.eventually hN
  obtain ⟨n₁, hn₁⟩ := (hf.mem_iff d).mpr hd
  obtain ⟨n₂, hn₂⟩ := hf.exists_le N
  have key {y : Ω → ℕ∞} (hy : ∀ l, N ≤ l → ¬ Near l (x d) (coord F d x y)) (n : ℕ)
      (hn : max n₁ n₂ ≤ n) : ¬ Caught F H lo hi o c x n y := fun hc ↦
    hy _ (hn₂.trans (hf.monotone_lo ((le_max_right _ _).trans hn)))
      (hc.2.2.2 d (hf.monotone ((le_max_left _ _).trans hn) hn₁))
  have hz : ∀ l, N ≤ l → ¬ Near l (x d) (coord F d x z) := mem_of_mem_nhdsAt h1
  have clopen {f : (Ω → ℕ∞) → ℕ∞} {K : Set ℕ∞} (hK : IsClopen K)
      (hfz : Tendsto f (nhdsAt F (Iio c) z) (𝓝 (f z))) :
      ∀ᶠ y in nhdsAt F (Iio c) z, f y ∈ K ↔ f z ∈ K := by
    by_cases hm : f z ∈ K
    · exact (hfz.eventually (hK.isOpen.mem_nhds hm)).mono fun y hy ↦ iff_of_true hy hm
    · exact (hfz.eventually (hK.compl.isOpen.mem_nhds hm)).mono fun y hy ↦ iff_of_false hy hm
  have h2 : ∀ᶠ y in nhdsAt F (Iio c) z, ∀ n ∈ Finset.range (max n₁ n₂),
      (Caught F H lo hi o c x n y ↔ Caught F H lo hi o c x n z) := by
    refine (Finset.eventually_all _).mpr fun n _ ↦ ?_
    have h3 : ∀ᶠ y in nhdsAt F (Iio c) z, ∀ e ∈ H c n,
        (Near (lo c n) (x e) (coord F e x y) ↔ Near (lo c n) (x e) (coord F e x z)) :=
      (Finset.eventually_all _).mpr fun e he ↦ clopen (isClopen_near (lo c n) (x e))
        (tendsto_coord (F := F) (S := Iio c) ((hf.mem_iff e).mp ⟨n, he⟩) x z)
    have ht := tendsto_apply_of_isBot (F := F) (z := z) ho hoc
    filter_upwards [h3, clopen (isClopen_Ioi_enat (lo c n)) ht,
      clopen (isClopen_Ioi_enat (hi c n)) ht] with y h4 h5 h6
    refine and_congr_right fun _ ↦ and_congr h5 (and_congr ?_ (forall₂_congr h4))
    simpa only [mem_Ioi, not_lt] using not_congr h6
  filter_upwards [h1, h2] with y hy hy' n
  by_cases hn : max n₁ n₂ ≤ n
  · exact iff_of_false (key hy n hn) (key hz n hn)
  · exact hy' n (Finset.mem_range.mpr (not_le.mp hn))

namespace Levels

variable {T : Levels Ω}

/-- **A step which splits sequences.** -/
theorem exists_isStep_caught (ho : IsBot o) (hoc : o < c) (hc : (Iio c).Countable)
    (hF : ∀ d < c, T.IsStep F d (F d)) (hf : IsFan H lo hi c) (v : ℕ → ℕ∞) :
    ∃ f, T.IsStep F c f ∧ ∀ x n y, Caught F H lo hi o c x n y → f x y = v n := by
  classical
  obtain ⟨f, h⟩ := exists_isStep hc hF
  let f' (x y : Ω → ℕ∞) : ℕ∞ :=
    if h : ∃ n, Caught F H lo hi o c x n y then v h.choose else f x y
  have h1 {x y : Ω → ℕ∞} {n : ℕ} (hn : Caught F H lo hi o c x n y) : f' x y = v n := by
    have hex : ∃ n, Caught F H lo hi o c x n y := ⟨n, hn⟩
    have : f' x y = v hex.choose := dite_eq_left hex
    rw [this, hex.choose_spec.unique hf hn]
  have h2 {x y : Ω → ℕ∞} (hn : ¬ ∃ n, Caught F H lo hi o c x n y) : f' x y = f x y :=
    dite_eq_right hn
  have h3 {x y : Ω → ℕ∞} (hxy : y o = x o) : f' x y = f x y := h2 fun ⟨_, hn⟩ ↦ hn.ne hxy
  have h4 {x y : Ω → ℕ∞} {d : Ω} (hd : o < d) (hs : SplitAt x y d) : f' x y = f x y :=
    h3 (hs.1 hd).symm
  refine ⟨f', ⟨⟨fun x x' hx ↦ funext fun y ↦ ?_, fun x z hz ↦ ?_⟩, fun hg x q ↦ ?_,
    fun x h' p ha hh ↦ ?_, fun x b hb n m N O hO ↦ ?_⟩, fun x n y ↦ h1⟩
  · have hiff (n : ℕ) := caught_congr_left (y := y) (n := n)
      (fun d hd ↦ (hF d hd).toIsResolving) hf hoc hx
    by_cases hn : ∃ n, Caught F H lo hi o c x n y
    · obtain ⟨n, hn⟩ := hn
      rw [h1 hn, h1 ((hiff n).mp hn)]
    · rw [h2 hn, h2 fun ⟨n, hn'⟩ ↦ hn ⟨n, (hiff n).mpr hn'⟩, h.congr x x' hx]
  · have hev := eventually_caught_iff (F := F) ho hoc hf hz
    by_cases hn : ∃ n, Caught F H lo hi o c x n z
    · obtain ⟨n, hn⟩ := hn
      rw [h1 hn]
      exact tendsto_const_nhds.congr' (hev.mono fun y hy ↦ (h1 ((hy n).mpr hn)).symm)
    · rw [h2 hn]
      exact (h.continuousAt x z hz).congr' (hev.mono fun y hy ↦
        (h2 fun ⟨n, hn'⟩ ↦ hn ⟨n, (hy n).mp hn'⟩).symm)
  · obtain ⟨a, ha, h5⟩ := h.eq_node hg x q
    refine ⟨a, ha, fun y hy ↦ ?_⟩
    rw [← h5 y hy]
    obtain ⟨d, had, -, hs, -⟩ := hy
    exact h4 ((ho a).trans_lt had) hs
  · obtain ⟨a, ha', h5⟩ := h.eq_zero x h' p ha hh
    refine ⟨a, ha', fun y hy ↦ ?_⟩
    rw [← h5 y hy]
    obtain ⟨d, had, -, hs, -⟩ := hy
    exact h4 ((ho a).trans_lt had) hs
  · refine (h.finite x b hb n m N O hO).subset fun d ⟨hd, hbd, hn⟩ ↦ ⟨hd, hbd, fun hle ↦ hn ?_⟩
    refine hle.trans (encard_le_encard fun t ⟨t1, t2, t3, t4⟩ ↦ ⟨t1, t2, t3, fun y hy ↦ ?_⟩)
    exact (h3 (hy.1 ((ho b).trans_lt hbd)).symm).trans (t4 y hy)

/-- **Resolutions at all stages which split sequences.** -/
theorem exists_isStep_all_caught (T : Levels Ω) (hc : ∀ g : Ω, (Iio g).Countable) (ho : IsBot o)
    (H : Ω → ℕ → Finset Ω) (lo hi : Ω → ℕ → ℕ) (v : ℕ → ℕ∞) :
    ∃ F : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞, (∀ g, T.IsStep F g (F g)) ∧
      ∀ c, o < c → IsFan H lo hi c → ∀ x n y, Caught F H lo hi o c x n y → F c x y = v n := by
  obtain ⟨F, hF⟩ := exists_forall_of_step (Ω := Ω) (A := (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞)
    (fun c F f ↦ T.IsStep F c f ∧
      (o < c → IsFan H lo hi c → ∀ x n y, Caught F H lo hi o c x n y → f x y = v n))
    (fun g F F' f h ⟨hf, hf'⟩ ↦ by
    have hn : nhdsAt F (Iio g) = nhdsAt F' (Iio g) := by
      funext z
      rw [nhdsAt, nhdsAt, stage_congr h]
    exact ⟨⟨⟨hf.congr, fun x z hz ↦ hn ▸ hf.continuousAt x z hz⟩, hf.eq_node, hf.eq_zero,
      fun x b hb n m N O hO ↦ hf.finite x b hb n m N O (hn ▸ hO)⟩,
      fun hog hfan x n y hcy ↦ hf' hog hfan x n y ((caught_congr hfan fun d hd ↦ h hd).mpr hcy)⟩)
    fun g F hF ↦ by
    by_cases hg : o < g ∧ IsFan H lo hi g
    · obtain ⟨f, h1, h2⟩ := exists_isStep_caught ho hg.1 (hc g) (fun d hd ↦ (hF d hd).1) hg.2 v
      exact ⟨f, h1, fun _ _ ↦ h2⟩
    · obtain ⟨f, h1⟩ := exists_isStep (hc g) fun d hd ↦ (hF d hd).1
      exact ⟨f, h1, fun h h' ↦ (hg ⟨h, h'⟩).elim⟩
  exact ⟨F, fun g ↦ (hF g).1, fun g ↦ (hF g).2⟩

end Levels

end TopologyByExample.SouslinResolution
