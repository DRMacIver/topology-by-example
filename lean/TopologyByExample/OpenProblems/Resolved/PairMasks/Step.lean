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
# Detecting a pair while preserving an additional limit

Pair neighbouring positions on each row. If their images under a family
of forms are independent, one member remains visible even after imposing
vanishing on one additional vector.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function


namespace TopologyByExample.OpenProblems.Resolved.PairMasks

open RowForms Masks SequentialMasks

/-- The other position of a pair. -/
def mate (i : I) : I := (i.1, if i.2 % 2 = 0 then i.2 + 1 else i.2 - 1)

theorem mate_mate (i : I) : mate (mate i) = i := by
  apply Prod.ext
  · rfl
  simp only [mate]
  split_ifs <;> omega

theorem mate_ne (i : I) : mate i ≠ i := by
  intro h
  have he := congrArg Prod.snd h
  simp only [mate] at he
  split_ifs at he <;> omega

/-- A position is covered if either of its pair is covered. -/
def paired (C : Set Character) : Rule where
  small S := ∃ T, (ideal C).small T ∧ ∀ i ∈ S, i ∈ T ∨ mate i ∈ T
  mono := by
    rintro _ _ ⟨T, ht, hm⟩ h
    exact ⟨T, ht, fun i hi ↦ hm i (h hi)⟩
  union := by
    rintro _ _ ⟨S, hs, hm⟩ ⟨T, ht, hn⟩
    refine ⟨S ∪ T, (ideal C).union hs ht, ?_⟩
    rintro i (hi | hi)
    · exact (hm i hi).imp Or.inl Or.inl
    exact (hn i hi).imp Or.inr Or.inr
  rows := fun p ↦ ⟨_, (ideal C).rows p, fun _ h ↦ Or.inl h⟩

theorem lift_small {C D : Set Character} (h : C ⊆ D) {S : Set I}
    (hs : (paired C).small S) : (paired D).small S := by
  obtain ⟨T,ht,hm⟩ := hs
  exact ⟨T, enlarge h ht, hm⟩

theorem lift_suitable {C D : Set Character} (h : C ⊆ D) {A : Set (ℕ → K)}
    (ha : Suitable (paired C) A) : Suitable (paired D) A :=
  fun B hb hf p d ↦ lift_small h (ha B hb hf p d)

private theorem flip_small {C : Set Character} {S : Set I} (h : (paired C).small S) :
    (paired C).small (mate ⁻¹' S) := by
  obtain ⟨T,ht,hm⟩ := h
  exact ⟨T,ht,fun i hi ↦ (hm (mate i) hi).elim Or.inr fun he ↦ Or.inl (mate_mate i ▸ he)⟩

private theorem light_unit (i : I) : Light 1 (unit i.1 i.2) :=
  ⟨{i}, by simp, fun j hj ↦ Pi.single_eq_of_ne
    (show j ≠ i from fun e ↦ hj (e ▸ Finset.mem_singleton_self i)) _⟩

private theorem survive {L : Dual} {V : Set K} {i : I}
    (hi : i ∉ bad (cut L V) 2) (hj : mate i ∉ bad (cut L V) 2) (x : K) :
    ∃ (g : Character) (k : I), g ∈ cut L (insert x V) ∧ (k = i ∨ k = mate i) ∧
      g (unit k.1 k.2) ≠ 0 := by
  by_contra! h
  have hS (k : I) (hk : k = i ∨ k = mate i) :
      Silent (cut L V) (unit k.1 k.2 - x) := by
    refine (cut_step (fun g hg ↦ h g k hg hk)).resolve_left ?_
    intro hs
    have hbad : k ∈ bad (cut L V) 2 :=
      ⟨_, (light_unit k).mono (by decide), hs, by simpa [unit] using (show (1 : F) ≠ 0 by decide)⟩
    rcases hk with rfl | rfl
    · exact hi hbad
    exact hj hbad
  have he := (hS i (.inl rfl)).sub (hS (mate i) (.inr rfl))
  rw [sub_sub_sub_cancel_right] at he
  refine hi ⟨_, (light_unit i).sub (light_unit (mate i)), he, ?_⟩
  change unit i.1 i.2 i - unit (mate i).1 (mate i).2 i ≠ 0
  rw [unit, unit, Pi.single_eq_of_ne (mate_ne i).symm]
  simp only [Prod.mk.eta, Pi.single_eq_same, sub_zero, ne_eq]
  decide

/-- Thin indices for a sequence of exceptional positions. The new character
will detect one member of each pair and kill all the selected terms. -/
private theorem choose_forms {A : Set (ℕ → K)} {C : Set Character}
    (ha : Suitable (paired C) A) (hc : A.Countable) (x : ℕ → K) (hx : Tendsto x atTop (𝓝 0))
    (f : ℕ → I) {S : Set ℕ} (hs : ¬ (paired C).small (f '' S)) :
    ∃ (t : ℕ → ℕ) (g : ℕ → Character) (i : ℕ → I),
      (∀ n, n ≤ t n ∧ t n ∈ S ∧ (i n = f (t n) ∨ i n = mate (f (t n)))) ∧
      (∀ n, Continuous (g n)) ∧
      (∀ z ∈ A, ∀ᶠ n in atTop, ∀ k, g n (z k) = 0) ∧
      (∀ r, ∀ᶠ n in atTop, ∀ k, g n (unit r k) = 0) ∧
      (∀ n, g n (unit (i n).1 (i n).2) ≠ 0) ∧
      (∀ n m, n ≠ m → g n (unit (i m).1 (i m).2) = 0) ∧
      ∀ n m, g n (x (t m)) = 0 := by
  classical
  obtain ⟨j,hj⟩ := hc.exists_injective_nat
  let B (n : ℕ) := Subtype.val '' (j ⁻¹' Iic n)
  have hb (n : ℕ) : (B n).Finite := ((finite_Iic n).preimage hj.injOn).image _
  let Data := ℕ × Character × I
  let R (n : ℕ) (s : Iio n → Data) (p : Data) :=
    n ≤ p.1 ∧ p.1 ∈ S ∧ (p.2.2 = f p.1 ∨ p.2.2 = mate (f p.1)) ∧
    p.2.1 ∈ allowed (B n) n ∧ p.2.1 (unit p.2.2.1 p.2.2.2) ≠ 0 ∧ p.2.1 (x p.1) = 0 ∧
    ∀ m, p.2.1 (x (s m).1) = 0 ∧ p.2.1 (unit (s m).2.2.1 (s m).2.2.2) = 0 ∧
      (Continuous (s m).2.1 → (s m).2.1 (x p.1) = 0 ∧ (s m).2.1 (unit p.2.2.1 p.2.2.2) = 0)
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
    have ho (m : Iio n) : ∀ᶠ k in atTop, Continuous (s m).2.1 → (s m).2.1 (x k) = 0 := by
      by_cases h : Continuous (s m).2.1
      · have ht := (h.tendsto _).comp hx
        rw [map_zero] at ht
        exact (ht.eventually ((isOpen_discrete ({0} : Set F)).mem_nhds rfl)).mono
          fun _ e _ ↦ e
      exact .of_forall fun _ h' ↦ (h h').elim
    obtain ⟨N,hN⟩ := eventually_atTop.mp ((eventually_ge_atTop n).and (eventually_all.mpr ho))
    let V := range (fun m ↦ x (s m).1)
    let L := allowed (B n) p
    let J := paired C
    have hv := (ha _ (image_subset_iff.mpr fun u _ ↦ u.property) (hb n) p).restrict
      (show V.Finite from finite_range _) 2
    have hd := J.union (J.union hv (flip_small hv))
      (J.union (J.rows p) (J.finite ((finite_Iio N).image f)))
    obtain ⟨_, ⟨k,hk,rfl⟩, hu⟩ := not_subset.mp (fun h ↦ hs (J.mono hd h))
    obtain ⟨h₁,h₂⟩ := not_or.mp hu
    obtain ⟨hi,hj'⟩ := not_or.mp h₁
    have hkp : p ≤ (f k).1 := le_of_not_gt fun h ↦ h₂ (.inl h)
    have hkn := hN k (le_of_not_gt fun h ↦ h₂ (.inr ⟨k,h,rfl⟩))
    obtain ⟨g,i,hg,heq,hne⟩ := survive hi hj' (x k)
    have hpi : p ≤ i.1 := by rcases heq with rfl | rfl <;> exact hkp
    refine ⟨(k,g,i), hkn.1,hk,heq,
      ⟨hg.1.1,fun l hl ↦ hg.1.2.1 l (hl.trans_le hn),hg.1.2.2⟩,
      hne,hg.2 _ (mem_insert _ _),fun m ↦ ?_⟩
    exact ⟨hg.2 _ (.inr (mem_range_self _)),hg.1.2.1 _ ((hlt m).trans_le (hbp m)),
      fun h ↦ ⟨hkn.2 m h,he m h i ((hbp m).trans hpi)⟩⟩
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
    (ha : Suitable (paired C) A) (hc : A.Countable) (hz : ∀ z ∈ A, Tendsto z atTop (𝓝 0))
    (x : ℕ → K) (hx : Tendsto x atTop (𝓝 0)) (f : ℕ → I) {S : Set ℕ} (hs : S.Infinite) :
    ∃ (χ : Character) (T : Set ℕ), admits A χ ∧ T ⊆ S ∧ T.Infinite ∧
      (paired (insert χ C)).small (f '' T) ∧ ∀ m ∈ T, χ (x m) = 0 := by
  by_cases he : (paired C).small (f '' S)
  · exact ⟨0,S,⟨fun _ _ ↦ .of_forall fun _ ↦ rfl,fun _ ↦ .of_forall fun _ ↦ rfl⟩,
      Subset.rfl,hs,lift_small (subset_insert _ _) he,fun _ _ ↦ rfl⟩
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
    ?_, ⟨hits χ, hits_small (mem_insert _ _), ?_⟩, ?_⟩
  · intro hf
    obtain ⟨N,hN⟩ := hf.bddAbove
    exact (Nat.not_succ_le_self N) (((hg (N+1)).1).trans (hN (mem_range_self _)))
  · rintro _ ⟨_,⟨n,rfl⟩,rfl⟩
    rcases (hg n).2.2 with h | h
    · exact .inl (h ▸ hhit n)
    exact .inr (h ▸ hhit n)
  rintro _ ⟨m,rfl⟩
  refine eq _ _ (.of_forall fun n ↦ ?_)
  rw [hp]
  exact Finset.sum_eq_zero fun j _ ↦ hx' j m

end TopologyByExample.OpenProblems.Resolved.PairMasks
