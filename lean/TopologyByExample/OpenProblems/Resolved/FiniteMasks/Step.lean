/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialMasks.Cover
import all TopologyByExample.OpenProblems.Resolved.Masks.Detect
import Mathlib.Topology.Ultrafilter

/-!
# Detecting finite blocks while preserving finite tuples

In each row use a bounded forward shift to find a visible position.
Imposing vanishing on a tuple of length N identifies at most 2 ^ N
formerly distinguishable positions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function


namespace TopologyByExample.OpenProblems.Resolved.FiniteMasks

open RowForms Masks SequentialMasks

/-- Shift a position along its own row. -/
def shift (j : ℕ) (i : I) : I := (i.1, i.2 + j)

/-- Allow uniformly bounded shifts in the ideal of covered positions. -/
def stretched (C : Set Character) : Rule where
  small S := ∃ T p, (ideal C).small T ∧ ∀ i ∈ S, ∃ j ≤ p, shift j i ∈ T
  mono := by
    rintro _ _ ⟨T, p, ht, hm⟩ h
    exact ⟨T, p, ht, fun i hi ↦ hm i (h hi)⟩
  union := by
    rintro _ _ ⟨S, p, hs, hm⟩ ⟨T, q, ht, hn⟩
    refine ⟨S ∪ T, max p q, (ideal C).union hs ht, ?_⟩
    rintro i (hi | hi)
    · obtain ⟨j,hj,he⟩ := hm i hi
      exact ⟨j, hj.trans (le_max_left _ _), .inl he⟩
    obtain ⟨j,hj,he⟩ := hn i hi
    exact ⟨j, hj.trans (le_max_right _ _), .inr he⟩
  rows := fun p ↦ ⟨_, 0, (ideal C).rows p, fun _ h ↦ ⟨0,le_rfl,h⟩⟩

theorem lift_small {C D : Set Character} (h : C ⊆ D) {S : Set I}
    (hs : (stretched C).small S) : (stretched D).small S := by
  obtain ⟨T,p,ht,hm⟩ := hs
  exact ⟨T,p,enlarge h ht,hm⟩

theorem lift_suitable {C D : Set Character} (h : C ⊆ D) {A : Set (ℕ → K)}
    (ha : Suitable (stretched C) A) : Suitable (stretched D) A :=
  fun B hb hf p d ↦ lift_small h (ha B hb hf p d)

private theorem block_small {C : Set Character} {S : Set I} (k : ℕ)
    (h : (stretched C).small S) : (stretched C).small {i | ∃ j ≤ k, shift j i ∈ S} := by
  obtain ⟨T,p,ht,hm⟩ := h
  refine ⟨T,k + p,ht,?_⟩
  rintro i ⟨j,hj,hi⟩
  obtain ⟨l,hl,he⟩ := hm _ hi
  exact ⟨j + l, Nat.add_le_add hj hl, by simpa only [shift, Nat.add_assoc] using he⟩

private theorem light_unit (i : I) : Light 1 (unit i.1 i.2) :=
  ⟨{i}, by simp, fun j hj ↦ Pi.single_eq_of_ne
    (show j ≠ i from fun e ↦ hj (e ▸ Finset.mem_singleton_self i)) _⟩

private theorem cut_sum {L : Dual} {V : Set K} {W : Finset K} {y : K}
    (h : Silent (cut L (V ∪ (W : Set K))) y) :
    ∃ U ∈ W.powerset, Silent (cut L V) (y - ∑ u ∈ U, u) := by
  classical
  induction W using Finset.induction_on generalizing y with
  | empty =>
    exact ⟨∅, by simp, by simpa using h⟩
  | @insert x W hx ih =>
    rw [Finset.coe_insert, union_insert] at h
    rcases cut_step h with h | h
    · obtain ⟨U,hU,hu⟩ := ih h
      exact ⟨U, Finset.mem_powerset.mpr ((Finset.mem_powerset.mp hU).trans
        (Finset.subset_insert _ _)), hu⟩
    obtain ⟨U,hU,hu⟩ := ih h
    have hsub := Finset.mem_powerset.mp hU
    refine ⟨insert x U, Finset.mem_powerset.mpr (Finset.insert_subset_insert x hsub), ?_⟩
    rw [Finset.sum_insert (fun e ↦ hx (hsub e)), ← sub_sub]
    exact hu

private theorem survive {L : Dual} {V : Set K} {i : I} {N : ℕ}
    (hi : ∀ j ≤ 2 ^ N, shift j i ∉ bad (cut L V) 2) (x : Fin N → K) :
    ∃ (g : Character) (k : I), g ∈ cut L (V ∪ range x) ∧ (∃ j ≤ 2 ^ N, k = shift j i) ∧
      g (unit k.1 k.2) ≠ 0 := by
  classical
  by_contra! h
  let W := Finset.univ.image x
  have hW : (W : Set K) = range x := by simp [W]
  let u (j : Fin (2 ^ N + 1)) := unit i.1 (i.2 + j.val)
  have hs (j : Fin (2 ^ N + 1)) : Silent (cut L (V ∪ (W : Set K))) (u j) := by
    rw [hW]
    exact fun g hg ↦ h g (shift j i) hg ⟨j, Nat.le_of_lt_succ j.isLt, rfl⟩
  choose U hU hu using fun j ↦ cut_sum (hs j)
  let f (j : Fin (2 ^ N + 1)) : ↥W.powerset := ⟨U j,hU j⟩
  have hne : ¬ Injective f := by
    intro hf
    have hc := Fintype.card_le_of_injective f hf
    have hw : W.card ≤ N := Finset.card_image_le.trans (by simp)
    rw [Fintype.card_fin, Fintype.card_coe, Finset.card_powerset] at hc
    exact Nat.not_succ_le_self _ (hc.trans (Nat.pow_le_pow_right (by decide) hw))
  obtain ⟨a,b,hab,hne⟩ := not_injective_iff.mp hne
  have he := (hu a).sub (hu b)
  have hU' : U a = U b := congrArg Subtype.val hab
  rw [hU', sub_sub_sub_cancel_right] at he
  refine hi a (Nat.le_of_lt_succ a.isLt) ⟨_, (light_unit (shift a i)).sub
    (light_unit (shift b i)), he, ?_⟩
  have hdiff : shift a i ≠ shift b i := by
    intro he'
    exact hne (Fin.ext (Nat.add_left_cancel (congrArg Prod.snd he')))
  simp only [Pi.sub_apply, unit, Prod.mk.eta, Pi.single_eq_same, Pi.single_eq_of_ne hdiff,
    sub_zero, ne_eq]
  decide

variable {N : ℕ}

/-- Thin indices for a sequence of exceptional positions. The new character
will detect one shift per block and kill all the selected terms. -/
private theorem choose_forms {A : Set (ℕ → K)} {C : Set Character}
    (ha : Suitable (stretched C) A) (hc : A.Countable) (x : ℕ → Fin N → K)
    (hx : ∀ a, Tendsto (fun k ↦ x k a) atTop (𝓝 0))
    (f : ℕ → I) {S : Set ℕ} (hs : ¬ (stretched C).small (f '' S)) :
    ∃ (t : ℕ → ℕ) (g : ℕ → Character) (i : ℕ → I),
      (∀ n, n ≤ t n ∧ t n ∈ S ∧ ∃ j ≤ 2 ^ N, i n = shift j (f (t n))) ∧
      (∀ n, Continuous (g n)) ∧
      (∀ z ∈ A, ∀ᶠ n in atTop, ∀ k, g n (z k) = 0) ∧
      (∀ r, ∀ᶠ n in atTop, ∀ k, g n (unit r k) = 0) ∧
      (∀ n, g n (unit (i n).1 (i n).2) ≠ 0) ∧
      (∀ n m, n ≠ m → g n (unit (i m).1 (i m).2) = 0) ∧
      ∀ n m a, g n (x (t m) a) = 0 := by
  classical
  obtain ⟨j,hj⟩ := hc.exists_injective_nat
  let B (n : ℕ) := Subtype.val '' (j ⁻¹' Iic n)
  have hb (n : ℕ) : (B n).Finite := ((finite_Iic n).preimage hj.injOn).image _
  let Data := ℕ × Character × I
  let R (n : ℕ) (s : Iio n → Data) (p : Data) :=
    n ≤ p.1 ∧ p.1 ∈ S ∧ (∃ j ≤ 2 ^ N, p.2.2 = shift j (f p.1)) ∧
    p.2.1 ∈ allowed (B n) n ∧ p.2.1 (unit p.2.2.1 p.2.2.2) ≠ 0 ∧ (∀ a, p.2.1 (x p.1 a) = 0) ∧
    ∀ m, (∀ a, p.2.1 (x (s m).1 a) = 0) ∧
     p.2.1 (unit (s m).2.2.1 (s m).2.2.2) = 0 ∧
      (Continuous (s m).2.1 → (∀ a, (s m).2.1 (x p.1 a) = 0) ∧
        (s m).2.1 (unit p.2.2.1 p.2.2.2) = 0)
  have step (n) (s : Iio n → Data) : ∃ p, R n s p := by
    have aux (m : Iio n) : ∃ b : ℕ, (s m).2.2.1 < b ∧
        (Continuous (s m).2.1 → ∀ i : I, b ≤ i.1 → (s m).2.1 (unit i.1 i.2) = 0) := by
      by_cases h : Continuous (s m).2.1
      · obtain ⟨b, hh⟩ := Masks.bound (s m).2.1 h
        exact ⟨max ((s m).2.2.1 + 1) b, (Nat.lt_succ_self _).trans_le (le_max_left _ _),
          fun _ i hi ↦ hh i ((le_max_right _ _).trans hi)⟩
      exact ⟨_, Nat.lt_succ_self _, fun h' ↦ (h h').elim⟩
    choose b hlt he using aux
    obtain ⟨p, hp⟩ := ((finite_range b).insert n).bddAbove
    have hn : n ≤ p := hp (mem_insert _ _)
    have hbp (m) : b m ≤ p := hp (mem_insert_of_mem _ (mem_range_self m))
    have ho (m : Iio n) (a : Fin N) :
        ∀ᶠ k in atTop, Continuous (s m).2.1 → (s m).2.1 (x k a) = 0 := by
      by_cases h : Continuous (s m).2.1
      · have ht := (h.tendsto _).comp (hx a)
        rw [map_zero] at ht
        exact (ht.eventually ((isOpen_discrete ({0} : Set F)).mem_nhds rfl)).mono
          fun _ e _ ↦ e
      exact .of_forall fun _ h' ↦ (h h').elim
    obtain ⟨R,hR⟩ := eventually_atTop.mp ((eventually_ge_atTop n).and
      (eventually_all.mpr fun m ↦ eventually_all.mpr (ho m)))
    let V := range (fun m : Iio n × Fin N ↦ x (s m.1).1 m.2)
    let L := allowed (B n) p
    let J := stretched C
    have hv := (ha _ (image_subset_iff.mpr fun u _ ↦ u.property) (hb n) p).restrict
      (show V.Finite from finite_range _) 2
    have hd := J.union (block_small (2 ^ N) hv)
      (J.union (J.rows p) (J.finite ((finite_Iio R).image f)))
    obtain ⟨_, ⟨k,hk,rfl⟩, hu⟩ := not_subset.mp (fun h ↦ hs (J.mono hd h))
    obtain ⟨h₁,h₂⟩ := not_or.mp hu
    have hi (j : ℕ) (hj : j ≤ 2 ^ N) : shift j (f k) ∉ bad (cut L V) 2 :=
      fun h ↦ h₁ ⟨j,hj,h⟩
    have hkp : p ≤ (f k).1 := le_of_not_gt fun h ↦ h₂ (.inl h)
    have hkn := hR k (le_of_not_gt fun h ↦ h₂ (.inr ⟨k,h,rfl⟩))
    obtain ⟨g,i,hg,heq,hne⟩ := survive hi (x k)
    have hpi : p ≤ i.1 := by obtain ⟨j,_,rfl⟩ := heq; exact hkp
    refine ⟨(k,g,i), hkn.1,hk,heq,
      ⟨hg.1.1,fun l hl ↦ hg.1.2.1 l (hl.trans_le hn),hg.1.2.2⟩,
      hne,fun a ↦ hg.2 _ (.inr (mem_range_self a)),fun m ↦ ?_⟩
    exact ⟨fun a ↦ hg.2 _ (.inl (mem_range_self (m,a))),
      hg.1.2.1 _ ((hlt m).trans_le (hbp m)),
      fun h ↦ ⟨fun a ↦ hkn.2 m a h,he m h i ((hbp m).trans hpi)⟩⟩
  obtain ⟨p,hp⟩ := select R step
  have h (n) := (hp n).2.2.2
  refine ⟨fun n ↦ (p n).1,fun n ↦ (p n).2.1,fun n ↦ (p n).2.2,
    fun n ↦ ⟨(hp n).1,(hp n).2.1,(hp n).2.2.1⟩,fun n ↦ (h n).1.1,
    fun z hz ↦ ?_,fun r ↦ ?_,fun n ↦ (h n).2.1,?_,?_⟩
  · exact (eventually_ge_atTop (j ⟨z,hz⟩)).mono fun n hn ↦ (h n).1.2.2 z ⟨⟨z,hz⟩,hn,rfl⟩
  · exact (eventually_gt_atTop r).mono fun n hn k ↦ (h n).1.2.1 (r,k) hn
  · intro n m hnm
    rcases lt_or_gt_of_ne hnm with hl | hl
    · exact ((h m).2.2.2 ⟨n,hl⟩).2.2 (h n).1.1 |>.2
    exact ((h n).2.2.2 ⟨m,hl⟩).2.1
  intro n m
  rcases lt_trichotomy n m with hl | rfl | hl
  · exact ((h m).2.2.2 ⟨n,hl⟩).2.2 (h n).1.1 |>.1
  · exact (h n).2.2.1
  exact ((h n).2.2.2 ⟨m,hl⟩).1

/-- Cover the positions belonging to an infinite subsequence and preserve
the new sequence on exactly the chosen terms. -/
theorem thin_one {A : Set (ℕ → K)} {C : Set Character}
    (ha : Suitable (stretched C) A) (hc : A.Countable) (hz : ∀ z ∈ A, Tendsto z atTop (𝓝 0))
    (x : ℕ → Fin N → K)
    (hx : ∀ a, Tendsto (fun k ↦ x k a) atTop (𝓝 0)) (f : ℕ → I) {S : Set ℕ} (hs : S.Infinite) :
    ∃ (χ : Character) (T : Set ℕ), admits A χ ∧ T ⊆ S ∧ T.Infinite ∧
      (stretched (insert χ C)).small (f '' T) ∧ ∀ m ∈ T, ∀ a, χ (x m a) = 0 := by
  by_cases he : (stretched C).small (f '' S)
  · exact ⟨0,S,⟨fun _ _ ↦ .of_forall fun _ ↦ rfl,fun _ ↦ .of_forall fun _ ↦ rfl⟩,
      Subset.rfl,hs,lift_small (subset_insert _ _) he,fun _ _ _ ↦ rfl⟩
  obtain ⟨t,g,i,hg,hc',hA,hr,hn,hd,hx'⟩ := choose_forms ha hc x hx f he
  let P (n : ℕ) : Character :=
    ⟨⟨fun y ↦ ∑ m ∈ Finset.range n, g m y, by simp⟩,
      fun u v ↦ by simp [Finset.sum_add_distrib]⟩
  have hp (n : ℕ) (y : K) : P n y = ∑ m ∈ Finset.range n, g m y := rfl
  obtain ⟨u, _, h⟩ := isCompact_univ.isCountablyCompact.seq_clusterPt
    (fun n : ℕ ↦ ⇑(P n)) (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨l, hl, hl'⟩ := mapClusterPt_iff_ultrafilter.mp h
  have ht (y : K) : Tendsto (fun n ↦ P n y) l (𝓝 (u y)) := tendsto_pi_nhds.mp hl' y
  have eq (y : K) (v : F) (h : ∀ᶠ n in atTop, P n y = v) : u y = v :=
    tendsto_nhds_unique (ht y)
      (tendsto_const_nhds.congr' ((h.filter_mono hl).mono fun _ he ↦ he.symm))
  let χ : Character := ⟨⟨u, eq 0 0 (.of_forall fun n ↦ map_zero (P n))⟩,
    fun y z ↦ tendsto_nhds_unique (ht _) (((ht y).add (ht z)).congr'
      (Eventually.of_forall fun n ↦ (map_add (P n) y z).symm))⟩
  have vanish (z : ℕ → K) (ht : Tendsto z atTop (𝓝 0))
      (hv : ∀ᶠ n in atTop, ∀ k, g n (z k) = 0) : ∀ᶠ k in atTop, χ (z k) = 0 := by
    obtain ⟨n, hn⟩ := eventually_atTop.mp hv
    have h0 (m : ℕ) : ∀ᶠ k in atTop, g m (z k) = 0 := by
      have h := ((hc' m).tendsto _).comp ht
      rw [map_zero] at h
      exact h.eventually ((isOpen_discrete ({0} : Set F)).mem_nhds rfl)
    filter_upwards [(eventually_all_finite (finite_Iio n)).mpr fun m _ ↦ h0 m] with k hk
    refine eq _ _ (Eventually.of_forall fun j ↦ ?_)
    rw [hp]
    exact Finset.sum_eq_zero fun m _ ↦ (lt_or_ge m n).elim (hk m) fun h ↦ hn m h k
  have hhit (n) : i n ∈ hits χ := by
    apply ne_of_eq_of_ne _ (hn n)
    refine eq _ _ ?_
    filter_upwards [eventually_gt_atTop n] with m hm
    rw [hp, Finset.sum_eq_single_of_mem n (Finset.mem_range.mpr hm)
      (fun k _ hk ↦ hd k n hk)]
  refine ⟨χ,range t,⟨fun z h ↦ vanish z (hz z h) (hA z h),
    fun r ↦ vanish _ (unit_null r) (hr r)⟩, range_subset_iff.mpr fun n ↦ (hg n).2.1,
    ?_, ⟨hits χ, 2 ^ N, hits_small (mem_insert _ _), ?_⟩, ?_⟩
  · intro hf
    obtain ⟨N,hN⟩ := hf.bddAbove
    exact (Nat.not_succ_le_self N) (((hg (N + 1)).1).trans (hN (mem_range_self _)))
  · rintro _ ⟨_,⟨n,rfl⟩,rfl⟩
    obtain ⟨j,hj,he⟩ := (hg n).2.2
    exact ⟨j,hj,he ▸ hhit n⟩
  rintro _ ⟨m,rfl⟩ a
  refine eq _ _ (.of_forall fun n ↦ ?_)
  rw [hp]
  exact Finset.sum_eq_zero fun j _ ↦ hx' j m a

end TopologyByExample.OpenProblems.Resolved.FiniteMasks
