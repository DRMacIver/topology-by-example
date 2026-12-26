/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.Submetrizable
import Mathlib.Topology.Separation.Regular

/-!
# A totally separated space with a σ-locally finite base that is not submetrizable

The space has two points `(x, 0)` and `(x, 1)` for every real number `x`, a point `t = (x, y, i)`
for all real numbers `x ≠ y` and `i = 0, 1`, and isolated points `(t, j, s)` for natural numbers `j`
and `s = 0, 1`. The isolated points `(t, j, s)` converge to `t` as `j` tends to infinity. Those with
`s = 0` belong to `(x, i)` and those with `s = 1` belong to `(y, 0)`. A neighbourhood of `(x, i)`
contains all isolated points that belong to it and for which `|x - y|` is small.

If `f` is a continuous map to a metric space, then there are two real numbers `x ≠ y` for which
`f (x, 0)` and `f (x, 1)` are both close to `f (y, 0)`. So `f` is not injective.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OwnedSequences

open FrontierMined

/-- The two points over each real number. -/
private abbrev C : Type := ℝ × Bool

/-- The limits of the sequences of isolated points. -/
private abbrev T : Type := {t : ℝ × ℝ × Bool // t.1 ≠ t.2.1}

/-- The owner of the isolated points `(t, j, s)`. -/
private def own (t : T) (s : Bool) : C := if s then (t.val.2.1, false) else (t.val.1, t.val.2.2)

/-- The scale of a pair of different real numbers. -/
private def scale (t : T) : ℕ := ⌊1 / |t.val.1 - t.val.2.1|⌋₊

private inductive X : Type
  | big (c : C)
  | lim (t : T)
  | iso (t : T) (j : ℕ) (s : Bool)

/-- The basic sets. -/
private def bigNhd (n : ℕ) (c : C) : Set X :=
  {x | match x with
    | .big c' => c' = c
    | .lim _ => False
    | .iso t _ s => own t s = c ∧ n ≤ scale t}

private def limNhd (n : ℕ) (t : T) : Set X :=
  {x | match x with
    | .big _ => False
    | .lim t' => t' = t
    | .iso t' j _ => t' = t ∧ n ≤ j}

private instance : TopologicalSpace X where
  IsOpen U := (∀ c, X.big c ∈ U → ∃ n, bigNhd n c ⊆ U) ∧ ∀ t, X.lim t ∈ U → ∃ n, limNhd n t ⊆ U
  isOpen_univ := ⟨fun _ _ ↦ ⟨0, subset_univ _⟩, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    have h1 {m n : ℕ} (h : m ≤ n) (c : C) : bigNhd n c ⊆ bigNhd m c := by
      rintro (c' | t | ⟨t, j, s⟩) hx
      exacts [hx, hx, ⟨hx.1, h.trans hx.2⟩]
    have h2 {m n : ℕ} (h : m ≤ n) (t : T) : limNhd n t ⊆ limNhd m t := by
      rintro (c' | t | ⟨t, j, s⟩) hx
      exacts [hx, hx, ⟨hx.1, h.trans hx.2⟩]
    refine ⟨fun c hc ↦ ?_, fun t ht ↦ ?_⟩
    · obtain ⟨m, hm⟩ := hU.1 c hc.1
      obtain ⟨n, hn⟩ := hV.1 c hc.2
      exact ⟨max m n, subset_inter ((h1 (le_max_left _ _) c).trans hm)
        ((h1 (le_max_right _ _) c).trans hn)⟩
    · obtain ⟨m, hm⟩ := hU.2 t ht.1
      obtain ⟨n, hn⟩ := hV.2 t ht.2
      exact ⟨max m n, subset_inter ((h2 (le_max_left _ _) t).trans hm)
        ((h2 (le_max_right _ _) t).trans hn)⟩
  isOpen_sUnion S hS := by
    refine ⟨fun c ⟨U, hU, hc⟩ ↦ ?_, fun t ⟨U, hU, ht⟩ ↦ ?_⟩
    · exact ((hS U hU).1 c hc).imp fun n hn ↦ hn.trans (subset_sUnion_of_mem hU)
    · exact ((hS U hU).2 t ht).imp fun n hn ↦ hn.trans (subset_sUnion_of_mem hU)

private theorem isOpen_iff {U : Set X} : IsOpen U ↔ (∀ c, X.big c ∈ U → ∃ n, bigNhd n c ⊆ U) ∧
    ∀ t, X.lim t ∈ U → ∃ n, limNhd n t ⊆ U := Iff.rfl

private theorem isOpen_big (n : ℕ) (c : C) : IsOpen (bigNhd n c) :=
  isOpen_iff.mpr ⟨fun c' h ↦ ⟨n, (show c' = c from h) ▸ Subset.rfl⟩, fun _ h ↦ h.elim⟩

private theorem isOpen_lim (n : ℕ) (t : T) : IsOpen (limNhd n t) :=
  isOpen_iff.mpr ⟨fun _ h ↦ h.elim, fun t' h ↦ ⟨n, (show t' = t from h) ▸ Subset.rfl⟩⟩

private theorem isOpen_iso (t : T) (j : ℕ) (s : Bool) : IsOpen ({X.iso t j s} : Set X) :=
  isOpen_iff.mpr ⟨fun _ h ↦ (by cases h), fun _ h ↦ (by cases h)⟩

private theorem mem_big (n : ℕ) (c : C) : X.big c ∈ bigNhd n c := rfl

private theorem mem_lim (n : ℕ) (t : T) : X.lim t ∈ limNhd n t := rfl

/-! ### The base -/

/-- The three kinds of families of basic sets. -/
private def family : (ℕ × Bool × ℕ) ⊕ (ℕ × ℕ) ⊕ ℕ → Set (Set X)
  | .inl (j, s, m) => (fun t ↦ {X.iso t j s}) '' {t | scale t = m}
  | .inr (.inl (n, m)) => limNhd n '' {t | scale t = m}
  | .inr (.inr n) => range (bigNhd n)

private theorem family_finite (k) (x : X) :
    ∃ U ∈ 𝓝 x, {b ∈ family k | (b ∩ U).Nonempty}.Finite := by
  rcases k with ⟨j, s, m⟩ | ⟨n, m⟩ | n
  · rcases x with c | t | ⟨t, i, s'⟩
    · refine ⟨_, (isOpen_big (m + 1) c).mem_nhds (mem_big _ _), finite_empty.subset ?_⟩
      rintro _ ⟨⟨t, ht, rfl⟩, x, hx, hx'⟩
      rw [mem_singleton_iff.mp hx] at hx'
      exact absurd (hx'.2.trans_eq ht) (Nat.not_succ_le_self m)
    · refine ⟨_, (isOpen_lim (j + 1) t).mem_nhds (mem_lim _ _), finite_empty.subset ?_⟩
      rintro _ ⟨⟨t', ht, rfl⟩, x, hx, hx'⟩
      rw [mem_singleton_iff.mp hx] at hx'
      exact absurd hx'.2 (Nat.not_succ_le_self j)
    · refine ⟨_, (isOpen_iso t i s').mem_nhds rfl, (finite_singleton {X.iso t i s'}).subset ?_⟩
      rintro _ ⟨⟨t', ht, rfl⟩, x, hx, hx'⟩
      exact congrArg _ ((mem_singleton_iff.mp hx).symm.trans hx')
  · rcases x with c | t | ⟨t, i, s'⟩
    · refine ⟨_, (isOpen_big (m + 1) c).mem_nhds (mem_big _ _), finite_empty.subset ?_⟩
      rintro _ ⟨⟨t, ht, rfl⟩, x, hx, hx'⟩
      rcases x with c' | t' | ⟨t', i, s'⟩
      · exact hx
      · exact hx'
      · rw [show t' = t from hx.1] at hx'
        exact absurd (hx'.2.trans_eq ht) (Nat.not_succ_le_self m)
    · refine ⟨_, (isOpen_lim 0 t).mem_nhds (mem_lim _ _),
        (finite_singleton (limNhd n t)).subset ?_⟩
      rintro _ ⟨⟨t'', ht, rfl⟩, x, hx, hx'⟩
      rcases x with c' | t' | ⟨t', i, s'⟩
      · exact hx.elim
      · exact congrArg _ ((show t' = t'' from hx).symm.trans hx')
      · exact congrArg _ (hx.1.symm.trans hx'.1)
    · refine ⟨_, (isOpen_iso t i s').mem_nhds rfl, (finite_singleton (limNhd n t)).subset ?_⟩
      rintro _ ⟨⟨t'', ht, rfl⟩, x, hx, hx'⟩
      rw [mem_singleton_iff.mp hx'] at hx
      exact congrArg _ hx.1.symm
  · rcases x with c | t | ⟨t, i, s'⟩
    · refine ⟨_, (isOpen_big 0 c).mem_nhds (mem_big _ _),
        (finite_singleton (bigNhd n c)).subset ?_⟩
      rintro _ ⟨⟨c'', rfl⟩, x, hx, hx'⟩
      rcases x with c' | t' | ⟨t', i, s'⟩
      · exact congrArg _ ((show c' = c'' from hx).symm.trans hx')
      · exact hx.elim
      · exact congrArg _ (hx.1.symm.trans hx'.1)
    · refine ⟨_, (isOpen_lim 0 t).mem_nhds (mem_lim _ _),
        (finite_range fun s ↦ bigNhd n (own t s)).subset ?_⟩
      rintro _ ⟨⟨c'', rfl⟩, x, hx, hx'⟩
      rcases x with c' | t' | ⟨t', i, s'⟩
      · exact hx'.elim
      · exact hx.elim
      · exact ⟨s', congrArg _ (by rw [← hx.1, show t' = t from hx'.1])⟩
    · refine ⟨_, (isOpen_iso t i s').mem_nhds rfl,
        (finite_singleton (bigNhd n (own t s'))).subset ?_⟩
      rintro _ ⟨⟨c'', rfl⟩, x, hx, hx'⟩
      rw [mem_singleton_iff.mp hx'] at hx
      exact congrArg _ hx.1.symm

private theorem isTopologicalBasis : IsTopologicalBasis (⋃ k, family k) := by
  refine isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ ?_) fun x U hx hU ↦ ?_
  · obtain ⟨⟨j, s, m⟩ | ⟨n, m⟩ | n, hk⟩ := mem_iUnion.mp hU
    · obtain ⟨t, -, rfl⟩ := hk
      exact isOpen_iso t j s
    · obtain ⟨t, -, rfl⟩ := hk
      exact isOpen_lim n t
    · obtain ⟨c, rfl⟩ := hk
      exact isOpen_big n c
  · rcases x with c | t | ⟨t, j, s⟩
    · obtain ⟨n, hn⟩ := (isOpen_iff.mp hU).1 c hx
      exact ⟨_, mem_iUnion.mpr ⟨.inr (.inr n), c, rfl⟩, mem_big n c, hn⟩
    · obtain ⟨n, hn⟩ := (isOpen_iff.mp hU).2 t hx
      exact ⟨_, mem_iUnion.mpr ⟨.inr (.inl (n, scale t)), t, rfl, rfl⟩, mem_lim n t, hn⟩
    · exact ⟨_, mem_iUnion.mpr ⟨.inl (j, s, scale t), t, rfl, rfl⟩, rfl,
        singleton_subset_iff.mpr hx⟩

private theorem sigmaLocallyFiniteBase : SigmaLocallyFiniteBase X := by
  obtain ⟨f, hf⟩ := exists_surjective_nat ((ℕ × Bool × ℕ) ⊕ (ℕ × ℕ) ⊕ ℕ)
  refine ⟨fun n ↦ family (f n), ?_, fun n x ↦ ?_⟩
  · rw [hf.iUnion_comp]
    exact isTopologicalBasis
  · obtain ⟨U, hU, h⟩ := family_finite (f n) x
    exact ⟨U, hU, Set.Finite.of_finite_image (f := Subtype.val) (h.subset fun _ ⟨b, hb, h'⟩ ↦
      h' ▸ ⟨b.property, hb⟩) Subtype.val_injective.injOn⟩

/-! ### Total separation -/

/-- Two different owners have common sequences only at bounded scales. -/
private theorem exists_scale {c c' : C} (h : c ≠ c') :
    ∃ n, ∀ t s s', own t s = c → own t s' = c' → scale t < n := by
  refine ⟨⌊1 / |c.1 - c'.1|⌋₊ + 1, fun t s s' hs hs' ↦ Nat.lt_succ_of_le ?_⟩
  obtain ⟨⟨x, y, i⟩, hxy⟩ := t
  cases s <;> cases s' <;> subst hs <;> subst hs'
  · exact absurd rfl h
  · exact le_rfl
  · refine le_of_eq ?_
    change ⌊1 / |x - y|⌋₊ = ⌊1 / |y - x|⌋₊
    rw [abs_sub_comm]
  · exact absurd rfl h

private theorem isClopen_iso (t : T) (j : ℕ) (s : Bool) : IsClopen ({X.iso t j s} : Set X) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff.mpr ⟨fun c _ ↦ ⟨scale t + 1, ?_⟩,
    fun t' _ ↦ ⟨j + 1, ?_⟩⟩), isOpen_iso t j s⟩
  · intro x hx h
    rw [mem_singleton_iff.mp h] at hx
    exact Nat.not_succ_le_self _ hx.2
  · intro x hx h
    rw [mem_singleton_iff.mp h] at hx
    exact Nat.not_succ_le_self _ hx.2

private theorem isClopen_lim (n : ℕ) (t : T) : IsClopen (limNhd n t) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff.mpr ⟨fun c _ ↦ ⟨scale t + 1, ?_⟩,
    fun t' ht' ↦ ⟨0, ?_⟩⟩), isOpen_lim n t⟩
  · rintro (c' | t' | ⟨t', j, s⟩) hx h
    · exact h
    · exact hx
    · rw [show t' = t from h.1] at hx
      exact Nat.not_succ_le_self _ hx.2
  · rintro (c' | t'' | ⟨t'', j, s⟩) hx h
    · exact h
    · exact ht' ((show t'' = t' from hx).symm.trans h)
    · exact ht' (hx.1.symm.trans h.1)

/-- A clopen set that contains `c` and no other owner. -/
private def star (c : C) : Set X :=
  {x | match x with
    | .big c' => c' = c
    | .lim t => ∃ s, own t s = c
    | .iso t _ _ => ∃ s, own t s = c}

private theorem isClopen_star (c : C) : IsClopen (star c) := by
  constructor
  · refine isOpen_compl_iff.mp (isOpen_iff.mpr ⟨fun c' hc' ↦ ?_, fun t ht ↦ ⟨0, ?_⟩⟩)
    · obtain ⟨n, hn⟩ := exists_scale (show c' ≠ c from hc')
      refine ⟨n, ?_⟩
      rintro (c'' | t | ⟨t, j, s⟩) hx h
      · exact hc' ((show c'' = c' from hx).symm.trans h)
      · exact hx
      · obtain ⟨s', hs'⟩ := h
        exact (hn t s s' hx.1 hs').not_ge hx.2
    · rintro (c'' | t' | ⟨t', j, s⟩) hx h
      · exact hx
      · exact ht ((show t' = t from hx) ▸ h)
      · exact ht (hx.1 ▸ h)
  · refine isOpen_iff.mpr ⟨fun c' hc' ↦ ⟨0, ?_⟩, fun t ht ↦ ⟨0, ?_⟩⟩
    · rintro (c'' | t | ⟨t, j, s⟩) hx
      · exact (show c'' = c' from hx).trans hc'
      · exact hx.elim
      · exact ⟨s, hx.1.trans hc'⟩
    · rintro (c'' | t' | ⟨t', j, s⟩) hx
      · exact hx.elim
      · exact (show t' = t from hx) ▸ ht
      · exact hx.1.symm ▸ ht

private theorem totallySeparatedSpace : TotallySeparatedSpace X := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y hxy ↦ ?_
  -- points that are not owners have small clopen neighbourhoods
  have key (x y : X) (hxy : x ≠ y) (hx : ∀ c, x ≠ X.big c) :
      ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ y ∈ Uᶜ := by
    rcases x with c | t | ⟨t, j, s⟩
    · exact absurd rfl (hx c)
    · rcases y with c | t' | ⟨t', j, s⟩
      · exact ⟨_, isClopen_lim 0 t, mem_lim _ _, fun h ↦ h⟩
      · exact ⟨_, isClopen_lim 0 t, mem_lim _ _, fun h ↦ hxy (congrArg _ h.symm)⟩
      · exact ⟨_, isClopen_lim (j + 1) t, mem_lim _ _, fun h ↦ Nat.not_succ_le_self _ h.2⟩
    · exact ⟨_, isClopen_iso t j s, rfl, fun h ↦ hxy h.symm⟩
  by_cases hx : ∃ c, x = X.big c
  · by_cases hy : ∃ c, y = X.big c
    · obtain ⟨c, rfl⟩ := hx
      obtain ⟨c', rfl⟩ := hy
      exact ⟨_, isClopen_star c, rfl, fun h ↦ hxy (congrArg _ h.symm)⟩
    · push Not at hy
      obtain ⟨U, hU, h1, h2⟩ := key y x hxy.symm hy
      exact ⟨Uᶜ, hU.compl, h2, fun h ↦ h h1⟩
  · push Not at hx
    exact key x y hxy hx

/-! ### Continuous maps to metric spaces -/

private theorem not_injective {M : Type} [MetricSpace M] {f : X → M} (hf : Continuous f) :
    ¬ Function.Injective f := by
  intro hinj
  have h1 (x : ℝ) : ∃ k n : ℕ, 1 / ((k : ℝ) + 1) < dist (f (.big (x, false))) (f (.big (x, true)))
      ∧ ∀ i, ∀ z ∈ bigNhd n (x, i), dist (f z) (f (.big (x, i))) ≤ 1 / (5 * ((k : ℝ) + 1)) := by
    have h2 : 0 < dist (f (.big (x, false))) (f (.big (x, true))) :=
      dist_pos.mpr fun h ↦ Bool.false_ne_true (congrArg Prod.snd (X.big.inj (hinj h)))
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt h2
    have h3 (i : Bool) : ∃ n, ∀ z ∈ bigNhd n (x, i),
        dist (f z) (f (.big (x, i))) ≤ 1 / (5 * ((k : ℝ) + 1)) := by
      have h4 : (0 : ℝ) < 1 / (5 * ((k : ℝ) + 1)) := by positivity
      obtain ⟨n, hn⟩ := (isOpen_iff.mp (Metric.isOpen_ball.preimage hf)).1 (x, i)
        (Metric.mem_ball_self h4)
      exact ⟨n, fun z hz ↦ (show dist (f z) _ < _ from hn hz).le⟩
    choose n hn using h3
    refine ⟨k, max (n false) (n true), hk, fun i z hz ↦ hn i z ?_⟩
    have h5 : n i ≤ max (n false) (n true) := by
      cases i
      exacts [le_max_left _ _, le_max_right _ _]
    rcases z with c' | t | ⟨t, j, s⟩
    exacts [hz, hz, ⟨hz.1, h5.trans hz.2⟩]
  choose k n hk hn using h1
  -- two real numbers with the same data that are close to each other
  obtain ⟨x, y, hxy, hne⟩ : ∃ x y : ℝ, (k x, n x, ⌊x * (n x + 1)⌋) = (k y, n y, ⌊y * (n y + 1)⌋) ∧
      x ≠ y := by
    by_contra! h
    exact not_countable (α := ℝ) (Function.Injective.countable
      (f := fun x : ℝ ↦ (k x, n x, ⌊x * (n x + 1)⌋)) fun x y hxy ↦ h x y hxy)
  have hkk : k x = k y := congrArg Prod.fst hxy
  have hnn : n x = n y := congrArg (fun p ↦ p.2.1) hxy
  have hfl : ⌊x * (n x + 1)⌋ = ⌊y * (n y + 1)⌋ := congrArg (fun p ↦ p.2.2) hxy
  have hclose : (n x : ℝ) ≤ 1 / |x - y| := by
    rw [← hnn] at hfl
    have h2 := Int.abs_sub_lt_one_of_floor_eq_floor hfl
    have h3 : (0 : ℝ) < n x + 1 := by positivity
    rw [← sub_mul, abs_mul, abs_of_pos h3] at h2
    have h4 : 0 < |x - y| := abs_pos.mpr (sub_ne_zero.mpr hne)
    rw [le_div_iff₀ h4]
    nlinarith
  have key (i : Bool) : dist (f (.big (x, i))) (f (.big (y, false))) ≤
      2 * (1 / (5 * ((k x : ℝ) + 1))) := by
    let t : T := ⟨(x, y, i), hne⟩
    have ht : n x ≤ scale t := Nat.le_floor hclose
    have hlim (s : Bool) : Tendsto (fun j ↦ f (.iso t j s)) atTop (𝓝 (f (.lim t))) := by
      refine (hf.tendsto _).comp (tendsto_nhds.mpr fun U hU hU' ↦ ?_)
      obtain ⟨m, hm⟩ := (isOpen_iff.mp hU).2 t hU'
      exact eventually_atTop.mpr ⟨m, fun j hj ↦ hm ⟨rfl, hj⟩⟩
    have h2 : dist (f (.lim t)) (f (.big (x, i))) ≤ 1 / (5 * ((k x : ℝ) + 1)) :=
      le_of_tendsto ((hlim false).dist tendsto_const_nhds)
        (Eventually.of_forall fun j ↦ hn x i _ ⟨rfl, ht⟩)
    have h3 : dist (f (.lim t)) (f (.big (y, false))) ≤ 1 / (5 * ((k x : ℝ) + 1)) := by
      rw [hkk]
      exact le_of_tendsto ((hlim true).dist tendsto_const_nhds)
        (Eventually.of_forall fun j ↦ hn y false _ ⟨rfl, hnn ▸ ht⟩)
    linarith [dist_triangle_left (f (.big (x, i))) (f (.big (y, false))) (f (.lim t))]
  have h2 := dist_triangle_right (f (.big (x, false))) (f (.big (x, true))) (f (.big (y, false)))
  have h3 : 1 / (5 * ((k x : ℝ) + 1)) = 1 / ((k x : ℝ) + 1) / 5 := by
    rw [div_div, mul_comm]
  have h4 : 0 < 1 / ((k x : ℝ) + 1) := by positivity
  linarith [key false, key true, hk x]

private theorem not_submetrizableSpace : ¬ SubmetrizableSpace X := by
  intro h
  obtain ⟨t, hle, ht⟩ := h.exists_metrizable_le
  let := @metrizableSpaceMetric X t ht
  exact not_injective (f := fun x : X ↦ x) (continuous_id_iff_le.mpr hle) fun _ _ h ↦ h

/-- There is a totally separated space with a σ-locally finite base that has no coarser metrizable
topology. -/
public theorem op10869 : Curated100Frontier10869 :=
  ⟨X, inferInstance, sigmaLocallyFiniteBase, totallySeparatedSpace, not_submetrizableSpace⟩

/-- There is a functionally Hausdorff space with a σ-locally finite base that has no coarser
metrizable topology. -/
public theorem op10594 : Curated100Frontier10594 := by
  have := totallySeparatedSpace
  exact ⟨X, inferInstance, inferInstance, sigmaLocallyFiniteBase, not_submetrizableSpace⟩

end TopologyByExample.OpenProblems.Resolved.OwnedSequences
