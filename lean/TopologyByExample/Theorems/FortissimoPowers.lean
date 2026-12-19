/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FortissimoSquare
public import TopologyByExample.Theorems.LeafBundle016
import TopologyByExample.Theorems.LeafBundle006
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Nat.Find

/-!
# Which covers must a strategy remember?

If each cover is available at only finitely many later innings, a finite-choice strategy
can be compressed to a 2-Markov strategy by repeating covers on suitable finite intervals.
In contrast, a Rothberger strategy on a finite product of spaces with a distinguished
point having cocountable neighbourhoods can use very few covers, provided that it is
allowed to consult the same cover infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

namespace CoverGames

variable {X : Type*} [TopologicalSpace X] {k : Kind} {r : Size} {s : ℕ → Finset ℕ}

/-- At inning `n` the rule can consult the entries of the play at the indices in `s n`. -/
def Reads {A B : Type*} (s : ℕ → Finset ℕ) (F : (ℕ → A) → ℕ → B) : Prop :=
  ∀ U V n, (∀ i ∈ s n, U i = V i) → F U n = F V n

/-- A winning selection rule with a prescribed set of visible moves in each inning. -/
def WinsWith (k : Kind) (r : Size) (s : ℕ → Finset ℕ) (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ F : (ℕ → Set (Set X)) → ℕ → Set (Set X), Reads s F ∧
    ∀ U, (∀ n, Legal k (U n)) →
      (∀ n, F U n ⊆ U n ∧ r.allows (F U n)) ∧ Covers k (⋃ n, F U n)

/-- A schedule restricted to past and current moves gives an ordinary strategy. -/
theorem WinsWith.history (h : WinsWith k r s X) (hs : ∀ n, ∀ i ∈ s n, i ≤ n) :
    Wins k r .history X := by
  obtain ⟨F, he, hw⟩ := h
  exact ⟨F, fun U V n hd ↦ he U V n fun i hi ↦ hd i (hs n i hi), hw⟩

/-- If the current move is visible, choosing a finitely coverable set, as in
Clontz and Dow's Menger game, is equivalent to choosing finitely many cover members. -/
theorem winsWith_iff_finitely_coverable (hs : ∀ n, n ∈ s n) :
    WinsWith .point .fin s X ↔
      ∃ F : (ℕ → Set (Set X)) → ℕ → Set X, Reads s F ∧
        ∀ U, (∀ n, Legal .point (U n)) →
          (∀ n, ∃ T ⊆ U n, T.Finite ∧ F U n ⊆ ⋃₀ T) ∧ ⋃ n, F U n = univ := by
  classical
  constructor
  · rintro ⟨F, he, hw⟩
    refine ⟨fun U n ↦ ⋃₀ F U n, fun U V n h ↦ congrArg sUnion (he U V n h), ?_⟩
    intro U hu
    obtain ⟨hs, hc⟩ := hw U hu
    refine ⟨fun n ↦ ⟨_, (hs n).1, (hs n).2, subset_rfl⟩, eq_univ_of_forall fun x ↦ ?_⟩
    obtain ⟨u, hm, hx⟩ := hc {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hm
    exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr ⟨u, hn, hx rfl⟩⟩
  rintro ⟨F, he, hw⟩
  let pick (A : Set (Set X)) (B : Set X) :=
    Classical.epsilon fun T ↦ T ⊆ A ∧ T.Finite ∧ B ⊆ ⋃₀ T
  refine ⟨fun U n ↦ pick (U n) (F U n), fun U V n h ↦ ?_, fun U hu ↦ ?_⟩
  · exact congrArg₂ pick (h n (hs n)) (he U V n h)
  have hp (n : ℕ) : pick (U n) (F U n) ⊆ U n ∧ (pick (U n) (F U n)).Finite ∧
      F U n ⊆ ⋃₀ pick (U n) (F U n) := Classical.epsilon_spec ((hw U hu).1 n)
  refine ⟨fun n ↦ ⟨(hp n).1, (hp n).2.1⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hx⟩ := mem_iUnion.mp (show x ∈ ⋃ n, F U n by rw [(hw U hu).2]; trivial)
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp ((hp n).2.2 hx)
  exact ⟨u, mem_iUnion.mpr ⟨n, hu⟩, singleton_subset_iff.mpr hxu⟩

/-- Partition the innings into finite intervals so a visible move belongs to either
the current interval or its immediate predecessor. -/
private theorem blocks (hs : ∀ n, ∀ i ∈ s n, i ≤ n)
    (hf : ∀ i, {n | i ∈ s n}.Finite) :
    ∃ p : ℕ → ℕ, (∀ j, {n | p n = j}.Finite) ∧
      ∀ n, ∀ i ∈ s n, p i = p n ∨ p i + 1 = p n := by
  have step (a : ℕ) : ∃ b > a, ∀ n ≥ b, ∀ i ∈ s n, a ≤ i := by
    obtain ⟨d, hd⟩ := ((finite_Iio a).biUnion fun i _ ↦ hf i).bddAbove
    refine ⟨max a d + 1, by omega, fun n hn i hi ↦ ?_⟩
    by_contra! h
    have hnd : n ≤ d := hd (mem_iUnion₂.mpr ⟨i, h, hi⟩)
    omega
  choose next hlt hskip using step
  let b (j : ℕ) : ℕ := Nat.rec 0 (fun _ a ↦ next a) j
  have hmono : StrictMono b := strictMono_nat_of_lt_succ fun j ↦ hlt (b j)
  have hex (n : ℕ) : ∃ j, n < b (j + 1) := ⟨n, hmono.id_le (n + 1)⟩
  let p (n : ℕ) := Nat.find (hex n)
  have hu (n : ℕ) : n < b (p n + 1) := Nat.find_spec (hex n)
  have hl (n : ℕ) : b (p n) ≤ n := by
    cases h : p n with
    | zero => exact Nat.zero_le _
    | succ j => exact le_of_not_gt (Nat.find_min (hex n) (show j < p n by omega))
  refine ⟨p, fun j ↦ (finite_Iio (b (j + 1))).subset fun n hn ↦ ?_, ?_⟩
  · change p n = j at hn
    exact hn ▸ hu n
  intro n i hi
  have hupper : p i < p n + 1 :=
    hmono.lt_iff_lt.mp (((hl i).trans (hs n i hi)).trans_lt (hu n))
  have hlower : p n < p i + 2 := by
    by_contra! h
    exact (hu i).not_ge (hskip (b (p i + 1)) n ((hmono.monotone h).trans (hl n)) i hi)
  omega

/-- A finite-choice strategy which eventually loses access to each individual
move can be replaced by a 2-Markov strategy. This permits unbounded window widths. -/
theorem WinsWith.two (h : WinsWith k .fin s X) (hs : ∀ n, ∀ i ∈ s n, i ≤ n)
    (hf : ∀ i, {n | i ∈ s n}.Finite) : Wins k .fin .two X := by
  obtain ⟨p, hp, hread⟩ := blocks hs hf
  obtain ⟨F, he, hw⟩ := h
  let G (U : ℕ → Set (Set X)) (j : ℕ) := ⋃ n ∈ {n | p n = j}, F (U ∘ p) n
  refine ⟨G, fun U V j hd ↦ ?_, fun U hu ↦ ?_⟩
  · refine iUnion_congr fun n ↦ iUnion_congr fun hn ↦ he _ _ n fun i hi ↦ hd (p i) ?_
    change p n = j at hn
    exact hn ▸ hread n i hi
  obtain ⟨hr, hc⟩ := hw (U ∘ p) fun n ↦ hu _
  refine ⟨fun j ↦ ⟨iUnion₂_subset fun n hn ↦ ?_, (hp j).biUnion fun n _ ↦ (hr n).2⟩, ?_⟩
  · change p n = j at hn
    exact hn ▸ (show F (U ∘ p) n ⊆ U (p n) from (hr n).1)
  intro t ht
  obtain ⟨u, hm, hu⟩ := hc t ht
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  exact ⟨u, mem_iUnion.mpr ⟨p n, mem_iUnion₂.mpr ⟨n, rfl, hn⟩⟩, hu⟩

/-- A 2-Markov win is equivalent to a win with some prescribed schedule of
past and current moves in which every move is visible only finitely often. -/
theorem two_iff_finite_visibility :
    Wins k .fin .two X ↔ ∃ s : ℕ → Finset ℕ, (∀ n, n ∈ s n) ∧
      (∀ n, ∀ i ∈ s n, i ≤ n) ∧ (∀ i, {n | i ∈ s n}.Finite) ∧ WinsWith k .fin s X := by
  constructor
  · rintro ⟨F, he, hw⟩
    refine ⟨fun n ↦ {n, n - 1}, fun n ↦ Finset.mem_insert_self _ _, ?_, ?_, F, ?_, hw⟩
    · intro n i hi
      simp only [Finset.mem_insert, Finset.mem_singleton] at hi
      omega
    · refine fun i ↦ (finite_Iic (i + 1)).subset fun n hn ↦ ?_
      simp only [mem_ofPred_eq, Finset.mem_insert, Finset.mem_singleton] at hn
      change n ≤ i + 1
      omega
    · refine fun U V n h ↦ he U V n fun i hi ↦ h i ?_
      change i = n ∨ i + 1 = n at hi
      simp only [Finset.mem_insert, Finset.mem_singleton]
      omega
  rintro ⟨s, -, hs, hf, h⟩
  exact h.two hs hf

/-- Clontz's reduction for windows of fixed finite width. The width here is `d + 1`. -/
theorem two_of_window {d : ℕ} (h : WinsWith k .fin (fun n ↦ Finset.Icc (n - d) n) X) :
    Wins k .fin .two X := by
  refine h.two (fun _ _ hi ↦ (Finset.mem_Icc.mp hi).2) fun i ↦ ?_
  refine (finite_Iic (i + d)).subset fun n hn ↦ ?_
  exact Nat.sub_le_iff_le_add.mp (Finset.mem_Icc.mp hn).1

/-- For a product of `d` spaces, remember the first cover and use the schedule
for `d-1` spaces on each of countably many disjoint subplays. -/
def productSchedule : ℕ → ℕ → Finset ℕ
  | 0, n => {n}
  | _ + 1, 0 => {0}
  | d + 1, n + 1 =>
    insert 0 ((productSchedule d n.unpair.2).image fun j ↦ Nat.pair n.unpair.1 j + 1)

/-- At most `d + 1` covers, including the current one, suffice for this schedule. -/
theorem productSchedule_spec (d n : ℕ) :
    n ∈ productSchedule d n ∧ (∀ i ∈ productSchedule d n, i ≤ n) ∧
      (productSchedule d n).card ≤ d + 1 := by
  induction d generalizing n with
  | zero => simp only [productSchedule, Finset.mem_singleton, forall_eq, le_refl,
      Finset.card_singleton, zero_add, and_self]
  | succ d ih =>
    cases n with
    | zero => simp only [productSchedule, Finset.mem_singleton, forall_eq, le_refl,
        Finset.card_singleton, Nat.succ_le_succ_iff, Nat.zero_le, and_self]
    | succ n =>
      obtain ⟨hm, hl, hc⟩ := ih n.unpair.2
      rw [productSchedule]
      refine ⟨Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨_, hm, ?_⟩), ?_,
        (Finset.card_insert_le _ _).trans (Nat.succ_le_succ (Finset.card_image_le.trans hc))⟩
      · rw [Nat.pair_unpair]
      intro i hi
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact Nat.zero_le _
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hi
      have hp : StrictMono (Nat.pair n.unpair.1) := fun _ _ ↦ Nat.pair_lt_pair_right _
      exact Nat.succ_le_succ ((hp.monotone (hl j hj)).trans_eq (Nat.pair_unpair n))

private def Aim (d : ℕ) (S : Set X) : Prop :=
  ∃ F : (ℕ → Set (Set X)) → ℕ → Set X, Reads (productSchedule d) F ∧
    ∀ U, (∀ n, Legal .point (U n)) →
      (∀ n, F U n ∈ U n) ∧ ∀ x ∈ S, ∃ n, x ∈ F U n

private theorem aim_step {d : ℕ} {S : Set X}
    (h : ∀ U : Set (Set X), Legal .point U →
      ∃ u ∈ U, ∃ C : Set (Set X), C.Countable ∧ (∀ T ∈ C, Aim d T) ∧ S \ u ⊆ ⋃₀ C) :
    Aim (d + 1) S := by
  classical
  have aux (U : Set (Set X)) (hu : Legal .point U) :
      ∃ u ∈ U, ∃ T : ℕ → Set X, (∀ i, Aim d (T i)) ∧ ∀ x ∈ S \ u, ∃ i, x ∈ T i := by
    obtain ⟨u, hum, C, hc, hw, ht⟩ := h U hu
    refine ⟨u, hum, ?_⟩
    rcases C.eq_empty_or_nonempty with rfl | hne
    · rw [sUnion_empty, subset_empty_iff] at ht
      choose! f hf using fun (V : Set (Set X)) (hv : Legal .point V) ↦ hv.1
      refine ⟨fun _ ↦ ∅, fun _ ↦ ⟨fun V n ↦ f (V n), ?_, ?_⟩, ?_⟩
      · exact fun V W n he ↦ congrArg f (he n (productSchedule_spec d n).1)
      · exact fun V hv ↦ ⟨fun _ ↦ hf _ (hv _), fun _ hx ↦ hx.elim⟩
      · rw [ht]
        exact fun _ hx ↦ hx.elim
    obtain ⟨T, rfl⟩ := hc.exists_eq_range hne
    rw [sUnion_range] at ht
    exact ⟨T, fun i ↦ hw _ (mem_range_self i), fun _ hx ↦ mem_iUnion.mp (ht hx)⟩
  choose! u hu T hw ht using aux
  choose! F he hf using hw
  let play (U : ℕ → Set (Set X)) (i j : ℕ) := U (Nat.pair i j + 1)
  let G (U : ℕ → Set (Set X)) (n : ℕ) := match n with
    | 0 => u (U 0)
    | t + 1 => if Legal .point (U 0) then
        F (U 0) t.unpair.1 (play U t.unpair.1) t.unpair.2 else ∅
  refine ⟨G, fun U V n h ↦ ?_, fun U hv ↦ ?_⟩
  · cases n with
    | zero => exact congrArg u (h 0 (productSchedule_spec _ 0).1)
    | succ n =>
      have hz := h 0 (by rw [productSchedule]; exact Finset.mem_insert_self _ _)
      by_cases hl : Legal .point (U 0)
      · simp only [G, ← hz, ite_eq_left hl]
        apply he _ hl
        intro j hj
        apply h
        rw [productSchedule]
        exact Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨j, hj, rfl⟩)
      · simp only [G, ← hz, ite_eq_right hl]
  have hs (i : ℕ) := hf _ (hv 0) i (play U i) fun _ ↦ hv _
  refine ⟨fun n ↦ ?_, fun x hx ↦ ?_⟩
  · cases n with
    | zero => exact hu _ (hv 0)
    | succ n =>
      simpa only [G, ite_eq_left (hv 0), play, Nat.pair_unpair] using (hs n.unpair.1).1 n.unpair.2
  by_cases hx' : x ∈ u (U 0)
  · exact ⟨0, hx'⟩
  obtain ⟨i, hi⟩ := ht _ (hv 0) x ⟨hx, hx'⟩
  obtain ⟨j, hj⟩ := (hs i).2 x hi
  exact ⟨Nat.pair i j + 1, by simpa only [G, ite_eq_left (hv 0), Nat.unpair_pair] using hj⟩

variable {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]

private theorem aim_slice [Finite ι] (p : ∀ i, Y i)
    (hp : ∀ i, ∀ u : Set (Y i), IsOpen u → p i ∈ u → uᶜ.Countable)
    (J : Finset ι) (S : Set (∀ i, Y i)) (q : ∀ i, Y i)
    (hq : ∀ x ∈ S, ∀ i ∉ J, x i = q i) : Aim J.card S := by
  classical
  induction J using Finset.strongInductionOn generalizing S q with
  | _ J ih =>
    rcases J.eq_empty_or_nonempty with rfl | hJ
    · choose! f hf using fun (U : Set (Set (∀ i, Y i))) (hu : Legal .point U) ↦
        SatX3.covers_point_iff.mp hu.2.2.2 q
      refine ⟨fun U n ↦ f (U n), fun U V n h ↦ congrArg f (h n (productSchedule_spec _ n).1),
        fun U hu ↦ ⟨fun n ↦ (hf _ (hu n)).1, fun x hx ↦ ⟨0, ?_⟩⟩⟩
      rw [show x = q from funext fun i ↦ hq _ hx i (Finset.notMem_empty i)]
      exact (hf _ (hu 0)).2
    let z (i : ι) := if i ∈ J then p i else q i
    rw [← Nat.sub_add_cancel (Finset.card_pos.mpr hJ)]
    refine aim_step fun U hu ↦ ?_
    obtain ⟨u, hm, hz⟩ := SatX3.covers_point_iff.mp hu.2.2.2 z
    obtain ⟨V, hv, ht⟩ := isOpen_pi_iff'.mp (hu.2.1 _ hm) z hz
    let C (i : ι) (v : Y i) := {x ∈ S | x i = v}
    refine ⟨u, hm, ⋃ i ∈ (J : Set ι), C i '' (V i)ᶜ, ?_, ?_, ?_⟩
    · refine J.countable_toSet.biUnion fun i hi ↦ (hp i _ (hv i).1 ?_).image _
      simpa only [z, ite_eq_left (Finset.mem_coe.mp hi)] using (hv i).2
    · intro T hT
      obtain ⟨i, hi, v, -, rfl⟩ := mem_iUnion₂.mp hT
      have hle := Finset.erase_ssubset (Finset.mem_coe.mp hi)
      rw [← Finset.card_erase_of_mem (Finset.mem_coe.mp hi)]
      refine ih (J.erase i) hle _ (Function.update q i v) ?_
      rintro x ⟨hx, hxi⟩ j hj
      by_cases he : j = i
      · subst j
        rw [Function.update_self, hxi]
      rw [Function.update_of_ne he]
      exact hq x hx _ fun hj' ↦ hj (Finset.mem_erase.mpr ⟨he, hj'⟩)
    rintro x ⟨hx, hn⟩
    by_contra ho
    apply hn
    apply ht
    intro i _
    by_cases hi : i ∈ J
    · by_contra hv'
      exact ho (mem_sUnion.mpr ⟨C i (x i),
        mem_iUnion₂.mpr ⟨i, hi, x i, hv', rfl⟩, hx, rfl⟩)
    rw [hq x hx i hi]
    simpa only [z, ite_eq_right hi] using (hv i).2

/-- A finite product of spaces with a point having cocountable neighbourhoods
admits a Rothberger strategy reading at most one more cover than the number of factors. -/
theorem winsWith_productSchedule [Fintype ι] (p : ∀ i, Y i)
    (hp : ∀ i, ∀ u : Set (Y i), IsOpen u → p i ∈ u → uᶜ.Countable) :
    WinsWith .point .one (productSchedule (Fintype.card ι)) (∀ i, Y i) := by
  obtain ⟨F, he, hw⟩ := aim_slice p hp Finset.univ univ p
    (fun _ _ i hi ↦ (hi (Finset.mem_univ i)).elim)
  refine ⟨fun U n ↦ {F U n}, fun U V n h ↦ by simp only [he U V n h], fun U hu ↦
    ⟨fun n ↦ ⟨singleton_subset_iff.mpr ((hw U hu).1 n), _, rfl⟩, ?_⟩⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := (hw U hu).2 x (mem_univ _)
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩

/-- A product with finitely many factors each having a point with cocountable
neighbourhoods is strategically Rothberger. -/
theorem strategic_pi_of_cocountable [Finite ι] (p : ∀ i, Y i)
    (hp : ∀ i, ∀ u : Set (Y i), IsOpen u → p i ∈ u → uᶜ.Countable) :
    Wins .point .one .history (∀ i, Y i) := by
  let := Fintype.ofFinite ι
  exact (winsWith_productSchedule p hp).history fun n ↦ (productSchedule_spec _ n).2.1

/-- Covering tuples of each length on its own subplay gives a strategy for covering
all finite sets. This includes the compact-cover game on an anticompact space. -/
theorem strategic_of_finite_powers (hk : ∀ t : Set X, k.target t ↔ t.Finite)
    (h : ∀ m : ℕ, Wins .point .one .history (Fin m → X)) : Wins k .one .history X := by
  classical
  let box (m : ℕ) (u : Set X) := univ.pi fun _ : Fin m ↦ u
  let play (U : ℕ → Set (Set X)) (m j : ℕ) := box m '' U (Nat.pair m j)
  have legal (U : ℕ → Set (Set X)) (hu : ∀ n, Legal k (U n)) (m j : ℕ) :
      Legal .point (play U m j) := by
    refine SatX3.legal_point_iff.mpr ⟨(hu _).1.image _, ?_, fun x ↦ ?_⟩
    · rintro _ ⟨u, hm, rfl⟩
      exact isOpen_set_pi (finite_univ) fun _ _ ↦ (hu _).2.1 _ hm
    obtain ⟨u, hm, ht⟩ := (hu (Nat.pair m j)).2.2.2 (range x) ((hk _).mpr (finite_range _))
    exact ⟨_, mem_image_of_mem _ hm, fun i _ ↦ ht (mem_range_self i)⟩
  choose F he hw using fun m ↦ (h m).out
  let lift (m : ℕ) (U : Set (Set X)) (D : Set (Set (Fin m → X))) :=
    Classical.epsilon fun u ↦ u ∈ U ∧ D = {box m u}
  let reply (U : ℕ → Set (Set X)) (m j : ℕ) :=
    lift m (U (Nat.pair m j)) (F m (play U m) j)
  let G (U : ℕ → Set (Set X)) (n : ℕ) := reply U n.unpair.1 n.unpair.2
  refine ⟨fun U n ↦ {G U n}, fun U V n h ↦ ?_, fun U hu ↦ ?_⟩
  · have hplay : F n.unpair.1 (play U n.unpair.1) n.unpair.2 =
        F n.unpair.1 (play V n.unpair.1) n.unpair.2 := by
      apply he
      intro i hi
      have hp : StrictMono (Nat.pair n.unpair.1) := fun _ _ ↦ Nat.pair_lt_pair_right _
      exact congrArg (Set.image (box n.unpair.1))
        (h _ ((hp.monotone hi).trans_eq (Nat.pair_unpair n)))
    simp only [G, reply, hplay, Nat.pair_unpair, h n le_rfl]
  have hr (m j : ℕ) :
      reply U m j ∈ U (Nat.pair m j) ∧ F m (play U m) j = {box m (reply U m j)} := by
    obtain ⟨hs, v, hv⟩ := (hw m _ (legal U hu m)).1 j
    obtain ⟨u, hum, rfl⟩ := hs (show v ∈ F m (play U m) j by rw [hv]; exact rfl)
    exact Classical.epsilon_spec (p := fun u ↦ u ∈ U (Nat.pair m j) ∧
      F m (play U m) j = {box m u}) ⟨u, hum, hv⟩
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr ?_, _, rfl⟩, fun t ht ↦ ?_⟩
  · simpa only [G, Nat.pair_unpair] using (hr n.unpair.1 n.unpair.2).1
  obtain ⟨m, x, -, rfl⟩ := ((hk _).mp ht).fin_param
  obtain ⟨v, hm, hx⟩ := SatX3.covers_point_iff.mp (hw m _ (legal U hu m)).2 x
  obtain ⟨j, hj⟩ := mem_iUnion.mp hm
  rw [(hr m j).2, mem_singleton_iff] at hj
  subst v
  refine ⟨reply U m j, mem_iUnion.mpr ⟨Nat.pair m j, ?_⟩, ?_⟩
  · simp only [G, Nat.unpair_pair, mem_singleton_iff]
  rintro _ ⟨i, rfl⟩
  exact hx i (mem_univ _)

/-- Every finite product of anticompact spaces is anticompact. -/
theorem anticompact_pi [Finite ι] [∀ i, AnticompactSpace (Y i)] :
    AnticompactSpace (∀ i, Y i) :=
  ⟨fun _ ht ↦ forall_finite_image_eval_iff.mp fun i ↦
    AnticompactSpace.finite_of_isCompact _ (ht.image (continuous_apply i))⟩

/-- A Menger power with infinitely many coordinates forces compactness of the factor. -/
theorem compact_of_infinite_power [Infinite ι] (h : Wins .point .fin .sequence (ι → X)) :
    CompactSpace X := by
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  let e := Infinite.natEmbedding ι
  exact compact_of_power (SatX3.wins_of_surjective
    (f := fun x : ι → X ↦ x ∘ e) (continuous_pi fun n ↦ continuous_apply (e n))
    e.injective.surjective_comp_right h)

end CoverGames

namespace Fortissimo

open CoverGames

variable {ι A : Type*}

private theorem countable_away (u : Set (Fortissimo A)) (hu : IsOpen u) (hm : point ∈ u) :
    uᶜ.Countable := by
  rw [← image_some_preimage_some (s := uᶜ) (not_not.mpr hm)]
  exact (isOpen_iff.mp hu hm).image _

/-- The Rothberger strategy on a finite Fortissimo power reads at most one more
cover than the number of factors. -/
theorem power_schedule [Fintype ι] :
    WinsWith .point .one (productSchedule (Fintype.card ι)) (ι → Fortissimo A) :=
  winsWith_productSchedule (fun _ ↦ point) fun _ ↦ countable_away

/-- On a finite Fortissimo power, TWO wins with a single choice for ordinary,
finite-set and compact-set covers alike. -/
theorem power_wins [Finite ι] (k : Kind) : Wins k .one .history (ι → Fortissimo A) := by
  have h (m : ℕ) : Wins .point .one .history (Fin m → ι → Fortissimo A) :=
    (wins_iff Homeomorph.piCurry).mp
      (strategic_pi_of_cocountable (fun _ ↦ point) fun _ ↦ countable_away)
  cases k with
  | point => exact strategic_pi_of_cocountable (fun _ ↦ point) fun _ ↦ countable_away
  | omega => exact strategic_of_finite_powers (fun _ ↦ Iff.rfl) h
  | compact =>
    let : AnticompactSpace (ι → Fortissimo A) := anticompact_pi
    exact strategic_of_finite_powers
      (fun t ↦ ⟨AnticompactSpace.finite_of_isCompact t, Set.Finite.isCompact⟩) h

/-- Projection onto any two distinct coordinates exhibits the obstruction on the square. -/
theorem power_not_twoMarkov [Nontrivial ι] :
    ¬ Wins .point .fin .two (ι → Fortissimo OmegaOne) := by
  classical
  obtain ⟨i, j, hij⟩ := exists_pair_ne ι
  intro h
  apply FortissimoSquare.not_twoMarkov
  refine SatX3.wins_of_surjective (f := fun x ↦ (x i, x j))
    ((continuous_apply i).prodMk (continuous_apply j)) ?_ h
  rintro ⟨x, y⟩
  exact ⟨fun a ↦ if a = i then x else y, by simp only [ite_eq_right hij.symm, ↓reduceIte]⟩

/-- On every power with at least two factors a winning Menger schedule must
consult some fixed cover infinitely often. -/
theorem infinite_visibility [Nontrivial ι] {s : ℕ → Finset ℕ}
    (h : WinsWith .point .fin s (ι → Fortissimo OmegaOne))
    (hs : ∀ n, ∀ i ∈ s n, i ≤ n) : ∃ i, {n | i ∈ s n}.Infinite := by
  by_contra! hf
  exact power_not_twoMarkov (h.two hs hf)

/-- Every infinite power of an infinite Fortissimo space fails even the
Menger selection principle. -/
theorem power_not_menger [Infinite ι] [Infinite A] :
    ¬ Wins .point .fin .sequence (ι → Fortissimo A) := by
  intro h
  have hfin := isCompact_iff_finite.mp (compact_of_infinite_power h).isCompact_univ
  exact Set.infinite_univ (hfin.preimage some_injective.injOn |>.subset
    (show (univ : Set A) ⊆ some ⁻¹' univ from fun _ _ ↦ trivial))

end Fortissimo

end TopologyByExample
