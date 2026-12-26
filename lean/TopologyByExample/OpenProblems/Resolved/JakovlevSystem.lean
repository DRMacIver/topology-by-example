/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat

/-!
# Ranked neighbourhood systems of length `ω₁` under CH

Under the continuum hypothesis we construct an uncountable set `I` with a decreasing sequence of
sets `N x m` at each point `x` and a rank `r x` in `ℕ`, such that the sets `N x m` are compact and
open in the resulting topology, all other points of `N x 0` have smaller rank than `x`, and each
infinite set of points of bounded rank has an accumulation point. Spaces of this kind were first
constructed by N. N. Jakovlev, as recalled in the notes for this proof.

The points are added one by one. At stage `x` we are given a countable set `T` of earlier points
of bounded rank. If `T` has no accumulation point among the earlier points, then we choose points
of `T` with small neighbourhoods that move away from each earlier point, and let `x` be their limit.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal

namespace TopologyByExample.RankedSystem

variable {I : Type} [LinearOrder I]

/-- The requirements on the neighbourhoods and the rank of a new point `x`, given those of the
earlier points and a set `T` of earlier points. -/
public structure Step (T : Set I) (x : I) (old : Iio x → (ℕ → Set I) × ℕ)
    (e : (ℕ → Set I) × ℕ) : Prop where
  /-- The neighbourhoods decrease. -/
  anti : Antitone e.1
  /-- The point lies in its neighbourhoods. -/
  self : ∀ m, x ∈ e.1 m
  /-- The other points of the neighbourhoods are earlier and have smaller rank. -/
  lower : ∀ y ∈ e.1 0, y ≠ x → ∃ h : y < x, (old ⟨y, h⟩).2 < e.2
  /-- The neighbourhoods are neighbourhoods of the earlier points in them. -/
  nbhd : ∀ m, ∀ y : Iio x, y.val ∈ e.1 m → ∃ j, (old y).1 j ⊆ e.1 m
  /-- Some neighbourhood is disjoint from the first neighbourhood of a given earlier point. -/
  sep : ∀ y : Iio x, ∃ m, Disjoint (e.1 m) ((old y).1 0)
  /-- The neighbourhoods are closed. -/
  clos : ∀ m, ∀ y : Iio x, y.val ∉ e.1 m → ∃ j, Disjoint ((old y).1 j) (e.1 m)
  /-- Finitely many earlier points give the compactness of the first neighbourhood. -/
  comp : ∀ m, ∃ F : Set (Iio x), F.Finite ∧ e.1 0 ⊆ e.1 m ∪ ⋃ y ∈ F, (old y).1 0
  /-- The given set has an accumulation point. -/
  acc : T ⊆ Iio x → T.Infinite → (∃ n, ∀ y : Iio x, y.val ∈ T → (old y).2 ≤ n) →
    (∃ y : Iio x, ∀ j, ((old y).1 j ∩ T).Infinite) ∨ ∀ j, (e.1 j ∩ T).Infinite

variable {S : I → Set I} {N : I → (ℕ → Set I) × ℕ}

/-- The requirement at the point `x`, for neighbourhoods and ranks of all points. -/
public abbrev Good (S : I → Set I) (N : I → (ℕ → Set I) × ℕ) (x : I) : Prop :=
  Step (S x) x (fun y ↦ N y.val) (N x)

public theorem Good.lt {x y : I} (h : Good S N x) (hy : y ∈ (N x).1 0) (hyx : y ≠ x) :
    y < x ∧ (N y).2 < (N x).2 :=
  let ⟨h1, h2⟩ := h.lower y hy hyx
  ⟨h1, h2⟩

public theorem Good.le {x y : I} (h : Good S N x) (hy : y ∈ (N x).1 0) : y ≤ x := by
  by_cases hyx : y = x
  exacts [hyx.le, (h.lt hy hyx).1.le]

public theorem Good.sub {x : I} (h : Good S N x) (m : ℕ) : (N x).1 m ⊆ (N x).1 0 :=
  h.anti (Nat.zero_le m)

public theorem Good.exists_subset {x y : I} (h : Good S N x) {m : ℕ} (hy : y ∈ (N x).1 m) :
    ∃ j, (N y).1 j ⊆ (N x).1 m := by
  by_cases hyx : y = x
  · exact ⟨m, by rw [hyx]⟩
  · exact h.nbhd m ⟨y, (h.lt (h.sub m hy) hyx).1⟩ hy

public theorem Good.exists_disjoint {x y : I} (hx : Good S N x) (hy : Good S N y) {m : ℕ}
    (h : y ∉ (N x).1 m) : ∃ j, Disjoint ((N y).1 j) ((N x).1 m) := by
  rcases lt_trichotomy y x with hyx | rfl | hyx
  · exact hx.clos m ⟨y, hyx⟩ h
  · exact (h (hx.self m)).elim
  · obtain ⟨j, hj⟩ := hy.sep ⟨x, hyx⟩
    exact ⟨j, hj.mono_right (hx.sub m)⟩

/-- A set without accumulation points up to `x` has finite intersections with neighbourhoods. -/
private theorem finite_inter [WellFoundedLT I] {T : Set I} {x : I}
    (h : ∀ y ≤ x, Good S N y) (hT : ∀ y ≤ x, ∃ j, ((N y).1 j ∩ T).Finite) :
    ((N x).1 0 ∩ T).Finite := by
  induction x using WellFoundedLT.induction with | ind x ih =>
  obtain ⟨j, hj⟩ := hT x le_rfl
  obtain ⟨F, hF, hFN⟩ := (h x le_rfl).comp j
  have h1 : (⋃ y ∈ F, (N y.val).1 0 ∩ T).Finite := hF.biUnion fun y _ ↦
    ih y.val y.property (fun z hz ↦ h z (hz.trans (mem_Iio.mp y.property).le))
      fun z hz ↦ hT z (hz.trans (mem_Iio.mp y.property).le)
  refine (hj.union h1).subset ?_
  rintro z ⟨hz, hzT⟩
  rcases hFN hz with hz | hz
  · exact .inl ⟨hz, hzT⟩
  · obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp hz
    exact .inr (mem_iUnion₂.mpr ⟨y, hy, hzy, hzT⟩)

/-- The next point can be added. -/
private theorem exists_step [WellFoundedLT I] {x : I} (hx : (Iio x).Countable)
    (h : ∀ y < x, Good S N y) : ∃ e, Step (S x) x (fun y ↦ N y.val) e := by
  classical
  by_cases hT : S x ⊆ Iio x ∧ (S x).Infinite ∧
      (∃ n, ∀ y : Iio x, y.val ∈ S x → (N y.val).2 ≤ n) ∧
      ∀ y : Iio x, ∃ j, ((N y.val).1 j ∩ S x).Finite
  swap
  · refine ⟨(fun _ ↦ {x}, 0), fun _ _ _ ↦ subset_rfl, fun _ ↦ rfl, fun y hy hyx ↦ (hyx hy).elim,
      fun m y hy ↦ ((mem_Iio.mp y.property).ne hy).elim, fun y ↦ ⟨0, ?_⟩, fun m y hy ↦ ⟨0, ?_⟩,
      fun m ↦ ⟨∅, finite_empty, subset_union_left⟩, fun h1 h2 h3 ↦ .inl ?_⟩
    · exact disjoint_singleton_left.mpr fun h1 ↦
        ((h y.val y.property).le h1).not_gt y.property
    · exact disjoint_singleton_right.mpr fun h1 ↦
        ((h y.val y.property).le h1).not_gt y.property
    · by_contra! h4
      exact hT ⟨h1, h2, h3, fun y ↦ let ⟨j, hj⟩ := h4 y; ⟨j, hj⟩⟩
  obtain ⟨hTx, hTi, ⟨n, hn⟩, hTf⟩ := hT
  obtain ⟨t₀, ht₀⟩ := hTi.nonempty
  obtain ⟨y, hy⟩ := hx.exists_eq_range ⟨t₀, hTx ht₀⟩
  have hyx (i : ℕ) : y i < x := hy.ge (mem_range_self i)
  have hfin (i : ℕ) : ((N (y i)).1 0 ∩ S x).Finite :=
    finite_inter (fun z hz ↦ h z (hz.trans_lt (hyx i)))
      fun z hz ↦ hTf ⟨z, hz.trans_lt (hyx i)⟩
  -- the points that converge to `x`
  have hs (k : ℕ) : ∃ s ∈ S x, ∀ i < k, s ∉ (N (y i)).1 0 := by
    obtain ⟨s, hs, hs'⟩ := hTi.exists_notMem_finite
      ((finite_Iio k).biUnion fun i _ ↦ hfin i)
    exact ⟨s, hs, fun i hi h1 ↦ hs' (mem_iUnion₂.mpr ⟨i, hi, h1, hs⟩)⟩
  choose s hsT hs using hs
  have hsx (k : ℕ) : s k < x := hTx (hsT k)
  have hj (k : ℕ) : ∃ j, ∀ i < k, Disjoint ((N (s k)).1 j) ((N (y i)).1 0) := by
    have h1 (i : ℕ) : ∃ j, i < k → Disjoint ((N (s k)).1 j) ((N (y i)).1 0) := by
      by_cases hi : i < k
      · obtain ⟨j, hj⟩ := (h _ (hyx i)).exists_disjoint (h _ (hsx k)) (hs k i hi)
        exact ⟨j, fun _ ↦ hj⟩
      · exact ⟨0, fun h ↦ (hi h).elim⟩
    choose j hj using h1
    exact ⟨(Finset.range k).sup j, fun i hi ↦ (hj i hi).mono_left
      ((h _ (hsx k)).anti (Finset.le_sup (Finset.mem_range.mpr hi)))⟩
  choose j hj using hj
  let V (k : ℕ) : Set I := (N (s k)).1 (j k)
  have hV (k : ℕ) : V k ⊆ (N (s k)).1 0 := (h _ (hsx k)).sub _
  have hVx {k : ℕ} {z : I} (hz : z ∈ V k) : z < x := ((h _ (hsx k)).le (hV k hz)).trans_lt (hsx k)
  let M (m : ℕ) : Set I := insert x (⋃ k ≥ m, V k)
  have hMV {m : ℕ} {z : I} (hz : z ∈ M m) (hzx : z ≠ x) : ∃ k ≥ m, z ∈ V k := by
    obtain ⟨k, hk, h1⟩ := mem_iUnion₂.mp (hz.resolve_left hzx)
    exact ⟨k, hk, h1⟩
  have hxN (z : Iio x) : x ∉ (N z.val).1 0 := fun h1 ↦
    ((h z.val z.property).le h1).not_gt z.property
  refine ⟨(M, n + 1), fun a b hab ↦ insert_subset_insert (iUnion₂_subset fun k hk ↦
    subset_iUnion₂ (s := fun k (_ : k ≥ a) ↦ V k) k (hab.trans hk)), fun m ↦ mem_insert _ _,
    fun z hz hzx ↦ ?_, fun m z hz ↦ ?_, fun z ↦ ?_, fun m z hz ↦ ?_, fun m ↦ ?_,
    fun _ _ _ ↦ .inr fun m hf ↦ ?_⟩
  · obtain ⟨k, -, hk⟩ := hMV hz hzx
    refine ⟨hVx hk, Nat.lt_succ_of_le (show (N z).2 ≤ n from ?_)⟩
    have h1 : (N (s k)).2 ≤ n := hn ⟨s k, hsx k⟩ (hsT k)
    by_cases hzs : z = s k
    · rw [hzs]
      exact h1
    · exact ((h _ (hsx k)).lt (hV k hk) hzs).2.le.trans h1
  · obtain ⟨k, hk, hzk⟩ := hMV hz (mem_Iio.mp z.property).ne
    obtain ⟨i, hi⟩ := (h _ (hsx k)).exists_subset hzk
    exact ⟨i, hi.trans fun w hw ↦ .inr (mem_iUnion₂.mpr ⟨k, hk, hw⟩)⟩
  · obtain ⟨i, hi⟩ := hy.le z.property
    refine ⟨i + 1, disjoint_left.mpr fun w hw hwz ↦ ?_⟩
    rcases hw with rfl | hw
    · exact hxN z hwz
    · obtain ⟨k, hk, hwk⟩ := mem_iUnion₂.mp hw
      rw [← hi] at hwz
      exact disjoint_left.mp (hj k i hk) hwk hwz
  · obtain ⟨i, hi⟩ := hy.le z.property
    have h1 (k : ℕ) : ∃ l, m ≤ k → Disjoint ((N z.val).1 l) (V k) := by
      by_cases hk : m ≤ k
      · have h2 : z.val ∉ V k := fun h3 ↦ hz (.inr (mem_iUnion₂.mpr ⟨k, hk, h3⟩))
        obtain ⟨l, hl⟩ := (h _ (hsx k)).exists_disjoint (h _ z.property) h2
        exact ⟨l, fun _ ↦ hl⟩
      · exact ⟨0, fun h ↦ (hk h).elim⟩
    choose l hl using h1
    refine ⟨(Finset.range (i + 1)).sup l, disjoint_left.mpr fun w hw hwM ↦ ?_⟩
    have hw0 := (h _ z.property).sub _ hw
    rcases hwM with rfl | hwM
    · exact hxN z hw0
    · obtain ⟨k, hk, hwk⟩ := mem_iUnion₂.mp hwM
      by_cases hki : k < i + 1
      · exact disjoint_left.mp (hl k hk) ((h _ z.property).anti
          (Finset.le_sup (Finset.mem_range.mpr hki)) hw) hwk
      · rw [← hi] at hw0
        exact disjoint_left.mp (hj k i (Nat.lt_of_succ_le (not_lt.mp hki))) hwk hw0
  · refine ⟨(fun k ↦ ⟨s k, hsx k⟩) '' Iio m, (finite_Iio m).image _, ?_⟩
    rintro w (rfl | hw)
    · exact .inl (.inl rfl)
    · obtain ⟨k, -, hwk⟩ := mem_iUnion₂.mp hw
      by_cases hk : m ≤ k
      · exact .inl (.inr (mem_iUnion₂.mpr ⟨k, hk, hwk⟩))
      · exact .inr (mem_iUnion₂.mpr ⟨_, ⟨k, not_le.mp hk, rfl⟩, hV k hwk⟩)
  · -- the points `s k` leave every finite set
    choose i hi using fun w : ↥(M m ∩ S x) ↦ hy.le (hTx w.property.2)
    have := hf.to_subtype
    obtain ⟨b, hb⟩ := (finite_range i).bddAbove
    let k := max m (b + 1)
    have hk : s k ∈ M m ∩ S x := ⟨.inr (mem_iUnion₂.mpr
      ⟨k, le_max_left _ _, (h _ (hsx k)).self _⟩), hsT k⟩
    have h1 : i ⟨_, hk⟩ < k :=
      (Nat.lt_succ_of_le (hb (mem_range_self _))).trans_le (le_max_right _ _)
    refine hs k _ h1 ?_
    rw [hi]
    exact (h _ (hsx k)).self 0

/-- Neighbourhoods and ranks for a well-ordered set with countable initial segments. -/
private theorem exists_good [WellFoundedLT I] (hI : ∀ x : I, (Iio x).Countable) (S : I → Set I) :
    ∃ N : I → (ℕ → Set I) × ℕ, ∀ x, Good S N x := by
  classical
  let Φ (x : I) (old : ∀ y, y < x → (ℕ → Set I) × ℕ) : (ℕ → Set I) × ℕ :=
    if h : ∃ e, Step (S x) x (fun y ↦ old y.val y.property) e then h.choose else (fun _ ↦ ∅, 0)
  let N : I → (ℕ → Set I) × ℕ := WellFoundedLT.fix Φ
  have hN (x : I) : N x = Φ x fun y _ ↦ N y := WellFoundedLT.fix_eq Φ x
  refine ⟨N, fun x ↦ ?_⟩
  induction x using WellFoundedLT.induction with | ind x ih =>
  have h1 := exists_step (hI x) ih
  have h2 : N x = h1.choose := (hN x).trans (dite_eq_left h1)
  rw [Good, h2]
  exact h1.choose_spec

/-- Injective choice from sets that are at least as large as the index set. -/
private theorem exists_choice {ι α : Type} (A : ι → Set α) (h : ∀ i, #ι ≤ #(A i)) :
    ∃ c : ι → α, Function.Injective c ∧ ∀ i, c i ∈ A i := by
  classical
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt ι
  have hex (i : ι) (p : ∀ j, j < i → α) : ∃ x ∈ A i, ∀ j (hj : j < i), p j hj ≠ x := by
    by_contra! H
    have h1 : A i ⊆ range fun j : Iio i ↦ p j.val j.property := fun x hx ↦ by
      obtain ⟨j, hj, h⟩ := H x hx
      exact ⟨⟨j, hj⟩, h⟩
    exact absurd ((mk_le_mk_of_subset h1).trans mk_range_le)
      (not_le.mpr ((mk_Iio_lt i hord).trans_le (h i)))
  choose g hg hne using hex
  let c : ι → α := WellFoundedLT.fix g
  have hc (i : ι) : c i = g i fun j _ ↦ c j := WellFoundedLT.fix_eq g i
  have hlt {i j : ι} (hij : i < j) : c i ≠ c j := by
    have h := hne j (fun k _ ↦ c k) i hij
    rwa [← hc j] at h
  refine ⟨c, fun i j hij ↦ ?_, fun i ↦ by rw [hc i]; exact hg _ _⟩
  by_contra h
  rcases lt_or_gt_of_ne h with h | h
  exacts [hlt h hij, hlt h hij.symm]

/-- Under CH there are neighbourhoods and ranks on an uncountable set with countable initial
segments such that each countable infinite subset is treated at some later point. -/
public theorem exists_system (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I) (S : I → Set I)
      (N : I → (ℕ → Set I) × ℕ), #I = ℵ₁ ∧ (∀ x : I, (Iio x).Countable) ∧
      ¬ (univ : Set I).Countable ∧ (∀ x, Good S N x) ∧
      ∀ T : Set I, T.Countable → T.Infinite → ∃ x, S x = T ∧ T ⊆ Iio x := by
  let I : Type := (ℵ₁ : Cardinal.{0}).out
  have hcard : #I = ℵ₁ := mk_out _
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt I
  have hI (x : I) : (Iio x).Countable := by
    have h1 := mk_Iio_lt x hord
    rw [hcard] at h1
    exact le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp h1)
  have hbig {A : Set I} (hA : ¬ A.Countable) : ℵ₁ ≤ #A :=
    aleph_one_le_iff.mpr (not_le.mp fun h ↦ hA (le_aleph0_iff_set_countable.mp h))
  have huniv : ¬ (univ : Set I).Countable := fun h ↦ by
    have h1 := le_aleph0_iff_set_countable.mpr h
    rw [mk_univ, hcard] at h1
    exact aleph0_lt_aleph_one.not_ge h1
  let ι := {T : Set I // T.Countable ∧ T.Infinite}
  have hι : #ι ≤ ℵ₁ := by
    choose f hf using fun T : ι ↦ T.property.1.exists_eq_range T.property.2.nonempty
    have h1 : #ι ≤ #(ℕ → I) := mk_le_of_injective (f := f) fun T T' h ↦
      Subtype.ext (by rw [hf T, hf T', h])
    refine h1.trans ?_
    rw [← power_def, hcard, mk_nat, ← hCH, continuum_power_aleph0]
  obtain ⟨c, hc, hcT⟩ := exists_choice (fun T : ι ↦ {x | T.val ⊆ Iio x}) fun T ↦
    hι.trans (hbig fun h ↦ huniv ((h.union (T.property.1.biUnion fun t _ ↦
      (hI t).insert t)).mono fun x _ ↦ by
        by_cases hx : T.val ⊆ Iio x
        · exact .inl hx
        · obtain ⟨t, ht, htx⟩ := not_subset.mp hx
          refine .inr (mem_iUnion₂.mpr ⟨t, ht, ?_⟩)
          exact (not_lt.mp htx).eq_or_lt))
  let S (x : I) : Set I := ⋃ (T : ι) (_ : c T = x), T.val
  obtain ⟨N, hN⟩ := exists_good hI S
  refine ⟨I, _, inferInstance, S, N, hcard, hI, huniv, hN, fun T hT hTi ↦ ?_⟩
  refine ⟨c ⟨T, hT, hTi⟩, Subset.antisymm (iUnion₂_subset fun T' h ↦ ?_) ?_, hcT ⟨T, hT, hTi⟩⟩
  · rw [hc h]
  · exact subset_iUnion₂ (s := fun (T' : ι) (_ : c T' = c ⟨T, hT, hTi⟩) ↦ T'.val) ⟨T, hT, hTi⟩ rfl

end TopologyByExample.RankedSystem
