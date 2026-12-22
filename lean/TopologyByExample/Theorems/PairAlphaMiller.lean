/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GroupableSubcovers
public import TopologyByExample.Theorems.MillerProductPrinciples
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverPairs
import all TopologyByExample.Theorems.TargetFamilies
import Mathlib.Basic.Denumerable

/-!
# Grouping ω-covers using Rothberger selections in the Miller model

For an ungroupable ω-cover, reaping and grouping give a system of cut points
such that no colouring of the cut intervals splits the cover into two ω-covers.
The one-choice game on finite or compact targets gives just such a colouring.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples.OmegaChooseGroupable

open CoverGames

universe u

variable {X : Type u} [TopologicalSpace X] {v : ℕ → Set X}

private def GapFamily (v : ℕ → Set X) : Prop :=
  ∀ f : ℕ → ℕ, ∃ s : Finset X, ∀ k, ∃ n ≥ k, ∀ i ∈ Icc n (f n), ¬(s : Set X) ⊆ v i

private theorem gap_witness (hl : CountableSubcover .omega X)
    (h : ¬OmegaChooseGroupable X) :
    ∃ v : ℕ → Set X, range v ∈ omegaCovers X ∧ GapFamily v := by
  classical
  unfold OmegaChooseGroupable at h
  push Not at h
  obtain ⟨U, hu, hn⟩ := h
  have hw : Legal .omega U := by
    refine ⟨hu.1.nonempty, hu.1.isOpen, fun _ ↦ hu.1.not_univ, fun s hs ↦ ?_⟩
    change s.Finite at hs
    simpa only [hs.coe_toFinset] using hu.2.finite_subset hs.toFinset
  obtain ⟨V, hv, hc, hcov⟩ := hl.out U hw
  have hw' : V ∈ omegaCovers X :=
    mem_omegaCovers_of_forall_finset_subset (fun v hm ↦ hu.1.isOpen v (hv hm))
      (fun he ↦ hu.1.not_univ (hv he)) (fun s ↦ hcov s s.finite_toSet)
  have : Infinite V := hw'.2.infinite.to_subtype
  have : Countable V := hc.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ V) := nonempty_equiv_of_countable
  let u (n : ℕ) := (e n).val
  have he : range u = V := by
    refine Subset.antisymm (range_subset_iff.mpr fun i ↦ (e i).property) fun v hm ↦ ?_
    exact ⟨e.symm ⟨v, hm⟩, by simp [u]⟩
  refine ⟨u, he.symm ▸ hw', fun f ↦ ?_⟩
  by_contra! hf
  let k : ℕ → ℕ := Nat.rec 0 fun _ n ↦ max n (f n) + 1
  have hk (n) : k (n + 1) = max (k n) (f (k n)) + 1 := rfl
  have hm : StrictMono k := strictMono_nat_of_lt_succ fun _ ↦
    Nat.lt_succ_of_le (le_max_left _ _)
  let B (n : ℕ) := u '' Ico (k n) (k (n + 1))
  have hd {i j} (hij : i < j) : Disjoint (B i) (B j) := by
    refine Set.disjoint_left.mpr ?_
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, heq⟩
    have : b = a := e.injective (Subtype.ext heq)
    subst b
    exact ha.2.not_ge ((hm.monotone hij).trans hb.1)
  apply not_exists.mpr (fun V ↦ not_and.mpr (hn V))
  refine omegaGroupable_of_blocks hu B
    (fun n ↦ ⟨(finite_Ico _ _).image _, ⟨_, mem_image_of_mem u (left_mem_Ico.mpr
      (hm (Nat.lt_succ_self n)))⟩, image_subset_iff.mpr fun i _ ↦ hv (e i).property⟩)
    (fun _ _ h ↦ (lt_or_gt_of_ne h).elim hd (fun e ↦ (hd e).symm)) fun s ↦ ?_
  obtain ⟨j, hj⟩ := hf s
  filter_upwards [eventually_ge_atTop j] with n hn
  obtain ⟨i, ⟨hi, hi'⟩, hsi⟩ := hj (k n) (hn.trans (hm.id_le _))
  exact ⟨_, mem_image_of_mem u (show i ∈ Ico (k n) (k (n + 1)) from
    ⟨hi, by rw [hk]; exact Nat.lt_succ_of_le (hi'.trans (le_max_right _ _))⟩), hsi⟩

omit [TopologicalSpace X] in
private theorem cut_points (hm : MillerPrinciples) (hg : GapFamily v) :
    ∃ C : Set ℕ, C.Infinite ∧ ∀ R : Set ℕ,
      ∃ (b : Set ℕ) (s : Finset X) (k : ℕ), (b ⊆ R ∨ Disjoint b R) ∧
      ∀ n ∈ C, k ≤ n → ∀ i ≥ n, (s : Set X) ⊆ v i → ∃ j ∈ b, j ∈ Icc n i := by
  classical
  obtain ⟨B, hB, hi, hr⟩ := hm.1
  choose t ht ht' using fun (b : B) (n : ℕ) ↦ (hi _ b.property).exists_gt n
  let D (b : B) := {a : Set ℕ | ∃ s : Finset X,
    ∀ n ∈ a, ∀ i ∈ Icc n (t b n), ¬(s : Set X) ⊆ v i}
  have hd (d : Set (Set ℕ)) (hh : d ∈ range D) (f : ℕ → ℕ) :
      ∃ a ∈ d, ∀ k, ∃ n ≥ k, Icc n (f n) ⊆ a := by
    obtain ⟨b, rfl⟩ := hh
    let g n := (Finset.Iic (f n)).sup (t b)
    obtain ⟨s, hs⟩ := hg g
    refine ⟨{n | ∀ i ∈ Icc n (t b n), ¬(s : Set X) ⊆ v i}, ⟨s, fun _ hn ↦ hn⟩,
      fun k ↦ ?_⟩
    obtain ⟨n, hn, hm⟩ := hs k
    exact ⟨n, hn, fun j hj i hi ↦ hm i ⟨hj.1.trans hi.1,
      hi.2.trans (Finset.le_sup (f := t b) (Finset.mem_Iic.mpr hj.2))⟩⟩
  obtain ⟨C, hc, hh⟩ := hm.2.1 (range D) (Cardinal.mk_range_le.trans hB) hd
  refine ⟨C, hc, fun R ↦ ?_⟩
  obtain ⟨b, hb, he⟩ := hr R
  let z : B := ⟨b, hb⟩
  obtain ⟨a, ⟨s, hs⟩, k, hk⟩ := hh _ (mem_range_self z)
  refine ⟨b, s, k, he, fun n hn hkn i hi hsi ↦ ⟨t z n, ht z n, (ht' z n).le, ?_⟩⟩
  exact (lt_of_not_ge fun he ↦ hs n (hk n hn hkn) i ⟨hi, he⟩ hsi).le

private def Caught (v : ℕ → Set X) (n p q : ℕ) (W : Set X) :=
  ∀ s : Finset X, s.card ≤ n → (s : Set X) ⊆ W → ∃ i ∈ Ico p q, (s : Set X) ⊆ v i

private theorem compact_catch (hv : range v ∈ omegaCovers X) {C : Set ℕ} (hc : C.Infinite)
    {K : Set X} (hk : IsCompact K) (n p : ℕ) :
    ∃ q ∈ C, p < q ∧ ∃ W, IsOpen W ∧ K ⊆ W ∧ Caught v n p q W := by
  classical
  let U := range v \ v '' Iio p
  have hu : Legal .omega U := by
    obtain ⟨u, hm, -⟩ := hv.2.finite_subset_avoid ∅ ((finite_Iio p).image v)
    refine ⟨⟨u, hm⟩, fun u hu ↦ hv.1.isOpen u hu.1, fun _ hu ↦ hv.1.not_univ hu.1,
      fun s hs ↦ ?_⟩
    change s.Finite at hs
    obtain ⟨u, hm, hs'⟩ := hv.2.finite_subset_avoid hs.toFinset ((finite_Iio p).image v)
    exact ⟨u, hm, by simpa only [hs.coe_toFinset] using hs'⟩
  obtain ⟨W, ⟨hw, F, hf, hfin, ht⟩, hkw⟩ :=
    CoverGames.finite_piece (s := K) (fun V ho hx ↦ hk.elim_finite_subcover V ho
      (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)) hu n
  choose! f he using fun u (h : u ∈ F) ↦ (hf h).1
  obtain ⟨m, hm⟩ := (hfin.image f).bddAbove
  obtain ⟨q, hq, hq'⟩ := hc.exists_gt (max p m)
  refine ⟨q, hq, (le_max_left _ _).trans_lt hq', W, hw, hkw, fun s hs hsw ↦ ?_⟩
  obtain ⟨u, hu, hs'⟩ := ht s hs hsw
  refine ⟨f u, ⟨le_of_not_gt (fun hl ↦ (hf hu).2 ⟨_, hl, he _ hu⟩),
    (hm (mem_image_of_mem f hu)).trans_lt ((le_max_right _ _).trans_lt hq')⟩, ?_⟩
  rw [he _ hu]
  exact subset_union_right.trans hs'

omit [TopologicalSpace X] in
private theorem no_finite_interval (hg : GapFamily v) :
    ∃ d, ∀ p ≥ d, ∀ q, ¬Caught v p p q univ := by
  by_contra! h
  choose p hp q hq using h
  obtain ⟨s, hs⟩ := hg q
  obtain ⟨n, hn, ht⟩ := hs s.card
  obtain ⟨i, hi, hsi⟩ := hq n s (hn.trans (hp n)) (subset_univ _)
  exact ht i ⟨(hp n).trans hi.1, hi.2.le⟩ hsi

private theorem two_catches (hv : range v ∈ omegaCovers X) (hg : GapFamily v)
    {C : Set ℕ} (hc : C.Infinite) {K : Set X} (hk : IsCompact K) (m : ℕ) :
    ∃ W, K ⊆ W ∧ IsOpen W ∧ W ≠ univ ∧ ∃ p ∈ C, m ≤ p ∧ ∃ q ∈ C,
      p < q ∧ ∃ r, q < r ∧ Caught v p p q W ∧ Caught v p q r W := by
  obtain ⟨d, hd⟩ := no_finite_interval hg
  obtain ⟨p, hp, hmp⟩ := hc.exists_gt (max m d)
  obtain ⟨q, hq, hpq, U, hu, hku, hcu⟩ := compact_catch hv hc hk p p
  obtain ⟨r, -, hqr, V, hw, hkv, hcv⟩ := compact_catch hv hc hk p q
  refine ⟨U ∩ V, subset_inter hku hkv, hu.inter hw, ?_, p, hp,
    (le_max_left _ _).trans hmp.le, q, hq, hpq, r, hqr,
    fun s hs h ↦ hcu s hs (h.trans inter_subset_left),
    fun s hs h ↦ hcv s hs (h.trans inter_subset_right)⟩
  intro he
  apply hd p ((le_max_right _ _).trans hmp.le) q
  exact fun s hs h ↦ hcu s hs (h.trans (he ▸ inter_subset_left : univ ⊆ U))

private theorem split_play {k : Kind} (hw : Wins k .one .sequence X)
    (hf : ∀ s : Finset X, k.target (s : Set X))
    (hk : ∀ K : Set X, k.target K → IsCompact K)
    (hv : range v ∈ omegaCovers X) (hg : GapFamily v) {C : Set ℕ} (hc : C.Infinite) :
    ∃ R : Set ℕ, ∀ (s : Finset X) (l : ℕ),
      ∃ p ∈ C, l ≤ p ∧ ∃ q ∈ C, p < q ∧ ∃ r, q < r ∧
        Ico p q ⊆ R ∧ Disjoint (Ico q r) R ∧
        (∃ i ∈ Ico p q, (s : Set X) ⊆ v i) ∧ ∃ i ∈ Ico q r, (s : Set X) ⊆ v i := by
  classical
  let T := {K : Set X | k.target K}
  let U (m : ULift.{u} ℕ) := {W : Set X | IsOpen W ∧ W ≠ univ ∧
    ∃ p ∈ C, m.down ≤ p ∧ ∃ q ∈ C, p < q ∧ ∃ r, q < r ∧
      Caught v p p q W ∧ Caught v p q r W}
  have hl (m) : Selection.Move (Targets.allowed X (k ≠ .point))
      (Selection.CoversBy (Targets.box T)) (U m) := by
    refine ⟨?_, fun W h ↦ ⟨h.1, fun _ ↦ h.2.1⟩, fun K ↦ ?_⟩
    · obtain ⟨W, -, hh⟩ := two_catches hv hg hc isCompact_empty m.down
      exact ⟨W, hh⟩
    obtain ⟨W, hs, hh⟩ := two_catches hv hg hc (hk K.val K.mem) m.down
    exact ⟨W, hh, hs⟩
  choose P hP hmp Q hQ hpq L hql h₁ h₂ using
    fun m (W : U m) ↦ W.property.2.2
  obtain ⟨m, a, -, hm, ha⟩ := Targets.escapes (Targets.kind_iff.mpr hw) U hl
    ⟨0⟩ (fun n W ↦ ⟨L n W⟩)
  let p n := P (m n) (a n)
  let q n := Q (m n) (a n)
  let r n := L (m n) (a n)
  have hp (n) : p n < q n := hpq _ _
  have hq (n) : q n < r n := hql _ _
  have hr (n) : r n ≤ p (n + 1) := by
    apply le_trans _ (hmp _ _)
    rw [hm]
  have hmono : StrictMono p := strictMono_nat_of_lt_succ fun n ↦
    ((hp n).trans (hq n)).trans_le (hr n)
  let R := ⋃ n, Ico (p n) (q n)
  refine ⟨R, fun s l ↦ ?_⟩
  let W n := (a n).val
  have hw' : range W ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ (fun t ↦ ha ⟨t, hf t⟩)
    · rintro _ ⟨n, rfl⟩
      exact (a n).property.1
    rintro ⟨n, he⟩
    exact (a n).property.2.1 he
  obtain ⟨_, ⟨⟨n, rfl⟩, hn⟩, hsn⟩ :=
    hw'.2.finite_subset_avoid s ((finite_Iio (max s.card l)).image W)
  have hle := (show max s.card l ≤ n from
    le_of_not_gt fun hlt ↦ hn (mem_image_of_mem W hlt)).trans (hmono.id_le _)
  have hcard := (le_max_left _ _).trans hle
  refine ⟨p n, hP _ _, (le_max_right _ _).trans hle, q n, hQ _ _, hp n, r n, hq n,
    subset_iUnion (fun j ↦ Ico (p j) (q j)) n, Set.disjoint_left.mpr ?_,
    h₁ _ _ s hcard hsn, h₂ _ _ s hcard hsn⟩
  intro i hi hR
  obtain ⟨j, hj⟩ := mem_iUnion.mp hR
  rcases lt_trichotomy j n with h | rfl | h
  · exact hj.2.not_ge (((hq j).le.trans ((hr j).trans (hmono.monotone h))).trans
      ((hp n).le.trans hi.1))
  · exact hj.2.not_ge hi.1
  · exact hi.2.not_ge ((hr n).trans ((hmono.monotone h).trans hj.1))

private theorem of_one_choice (hm : MillerPrinciples) {k : Kind} (hw : Wins k .one .sequence X)
    (hl : CountableSubcover .omega X) (hf : ∀ s : Finset X, k.target (s : Set X))
    (hk : ∀ K : Set X, k.target K → IsCompact K) : OmegaChooseGroupable X := by
  by_contra h
  obtain ⟨v, hv, hg⟩ := gap_witness hl h
  obtain ⟨C, hc, hC⟩ := cut_points hm hg
  obtain ⟨R, hR⟩ := split_play hw hf hk hv hg hc
  obtain ⟨b, s, l, hb, ht⟩ := hC R
  obtain ⟨p, hp, hl, q, hq, hpq, r, -, hr, hd, ⟨i, hi, his⟩, j, hj, hjs⟩ := hR s l
  rcases hb with hb | hb
  · obtain ⟨z, hz, hz'⟩ := ht q hq (hl.trans hpq.le) j hj.1 hjs
    exact Set.disjoint_left.mp hd ⟨hz'.1, hz'.2.trans_lt hj.2⟩ (hb hz)
  obtain ⟨z, hz, hz'⟩ := ht p hp hl i hi.1 his
  exact Set.disjoint_left.mp hb hz (hr ⟨hz'.1, hz'.2.trans_lt hi.2⟩)

/-- Reaping and grouping force the groupable ω-subcover property on ω-Rothberger spaces. -/
theorem of_omegaRothberger (hm : MillerPrinciples) (h : Wins .omega .one .sequence X) :
    OmegaChooseGroupable X :=
  of_one_choice hm h h.finite.countable (fun s ↦ s.finite_toSet)
    (fun _ hs ↦ Set.Finite.isCompact hs)

/-- Reaping and grouping force the groupable ω-subcover property on k-Rothberger spaces. -/
theorem of_kRothberger (hm : MillerPrinciples) (h : Wins .compact .one .sequence X) :
    OmegaChooseGroupable X := by
  have : CountableSubcover .compact X := h.finite.countable
  exact of_one_choice hm h omega_of_kLindelof (fun s ↦ s.finite_toSet.isCompact)
    (fun _ hs ↦ hs)

end TopologyByExample.SelectionPrinciples.OmegaChooseGroupable
