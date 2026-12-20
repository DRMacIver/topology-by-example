/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FortissimoPowers
import all TopologyByExample.Theorems.FortissimoPowers
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.LeafBundle006
import all TopologyByExample.Theorems.LeafBundle027
import Mathlib.Order.Preorder.Finite
import Mathlib.Data.Finset.Piecewise
import Mathlib.Topology.Homeomorph.Lemmas
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Two prescribed covers suffice on all finite powers of the Fortissimo space on ω₁

Assign to each cover an ordinal bound controlling the open sets near the
distinguished point in each coordinate. At inning `pair i j`, consult cover `i`
and the current cover. Guess the `j`th finite target below the bound at inning
`i`. Each target is captured when that guess is its truncation at the most
informative bound in the entire play.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

namespace CoverGames

/-- A schedule reading only the current move and one designated earlier or current move.
Every move is available in an infinite sequence of innings. -/
def pairSchedule (n : ℕ) : Finset ℕ := {n, n.unpair.1}

/-- The schedule is causal and consults at most two covers. -/
theorem pairSchedule_spec (n : ℕ) :
    n ∈ pairSchedule n ∧ (∀ i ∈ pairSchedule n, i ≤ n) ∧ (pairSchedule n).card ≤ 2 := by
  refine ⟨Finset.mem_insert_self _ _, fun i hi ↦ ?_, Finset.card_le_two⟩
  rcases Finset.mem_insert.mp hi with rfl | hi
  · exact le_rfl
  rw [Finset.mem_singleton.mp hi]
  exact Nat.unpair_left_le _

/-- If each move can use only the current cover, the strategy is Markov. -/
theorem WinsWith.current {X : Type*} [TopologicalSpace X] {k : Kind} {r : Size}
    {s : ℕ → Finset ℕ} (h : WinsWith k r s X) (hs : ∀ n, n ∈ s n)
    (hc : ∀ n, (s n).card ≤ 1) : Wins k r .current X := by
  obtain ⟨F, he, hw⟩ := h
  exact ⟨F, fun U V n h ↦ he U V n fun i hi ↦
    h i (Finset.card_le_one_iff.mp (hc n) hi (hs n)), hw⟩

/-- Replacing a point cover by all finite unions of its members lets a
finite-choice strategy for either larger class of targets handle point covers. -/
theorem Wins.points {X : Type*} [TopologicalSpace X] {k : Kind} {m : Memory}
    (h : Wins k .fin m X) : Wins .point .fin m X := by
  cases k with
  | point => exact h
  | omega =>
    exact point_of_finite_choices (k := .omega) (fun s hs ↦ (show s.Finite from hs).isCompact)
      finite_singleton (SatX3.sees_self m) h
  | compact =>
    exact point_of_finite_choices (k := .compact) (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton)
      (SatX3.sees_self m) h

end CoverGames

namespace Fortissimo

open CoverGames

variable {ι : Type*} {k : Kind}

/-- A winning strategy in a positive power of an uncountable Fortissimo space
cannot use just the current cover, even with finite choices. -/
theorem power_not_markov [Nonempty ι] {A : Type*} [Uncountable A] :
    ¬ Wins k .fin .current (ι → Fortissimo A) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty ι›
  have hp : Wins .point .fin .current (Fortissimo A) :=
    SatX3.wins_of_surjective (continuous_apply i) (fun x ↦ ⟨fun _ ↦ x, rfl⟩) h.points
  let := sigmaRelative_of_markov hp
  have hc := countable_image (X := Fortissimo A) continuous_id
    (fun _ hs ↦ isClosed_of_countable (hs.preimage some_injective))
  rw [range_id, countable_univ_iff] at hc
  exact not_countable hc

/-- On powers with two or more factors, none of the three finite-choice games
allows a winning schedule which eventually forgets each inning. -/
theorem power_requires_reuse [Nontrivial ι] {s : ℕ → Finset ℕ}
    (h : WinsWith k .fin s (ι → Fortissimo OmegaOne))
    (hs : ∀ n, ∀ i ∈ s n, i ≤ n) : ∃ i, {n | i ∈ s n}.Infinite := by
  by_contra! hf
  exact power_not_twoMarkov (h.two hs hf).points

private abbrev P (ι : Type*) := ι → Fortissimo OmegaOne

/-- The tuple `x` comes from `y` by replacing some distinguished coordinates
by ordinals at or above the cut. -/
private def Replaces (a : OmegaOne) (y x : P ι) : Prop :=
  ∀ i, x i = y i ∨ (y i = point ∧ ∃ j ≥ a, x i = some j)

private theorem Replaces.mono {a b : OmegaOne} {y x : P ι} (h : Replaces b y x) (hab : a ≤ b) :
    Replaces a y x := by
  intro i
  rcases h i with he | ⟨hp, j, hj, he⟩
  · exact Or.inl he
  exact Or.inr ⟨hp, j, hab.trans hj, he⟩

variable [Finite ι]

private theorem local_cut {u : Set (P ι)} {y : P ι} (hu : IsOpen u) (hy : y ∈ u) :
    ∃ (v : Set (P ι)) (a : OmegaOne), IsOpen v ∧ y ∈ v ∧
      ∀ z ∈ v, ∀ x, Replaces a z x → x ∈ u := by
  obtain ⟨V, hv, ht⟩ := isOpen_pi_iff'.mp hu y hy
  let T (i : ι) := {j : OmegaOne | point ∈ V i ∧ some j ∉ V i}
  have hc (i : ι) : (T i).Countable := by
    by_cases h : point ∈ V i
    · exact (isOpen_iff.mp (hv i).1 h).mono fun _ hj ↦ hj.2
    exact countable_empty.mono fun _ hj ↦ (h hj.1).elim
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_iUnion hc)
  obtain ⟨a, ha⟩ := exists_gt b
  refine ⟨univ.pi V, a, isOpen_set_pi finite_univ (fun i _ ↦ (hv i).1),
    fun i _ ↦ (hv i).2, fun z hz x hx ↦ ht fun i hi ↦ ?_⟩
  rcases hx i with he | ⟨hp, j, hj, he⟩
  · rw [he]
    exact hz i hi
  rw [he]
  by_contra hn
  exact (ha.trans_le hj).not_ge (hb (mem_iUnion.mpr ⟨i, hp ▸ hz i hi, hn⟩))

private theorem target_finite {t : Set (P ι)} (h : k.target t) : t.Finite := by
  cases k with
  | point => obtain ⟨x, rfl⟩ := h; exact finite_singleton x
  | omega => exact h
  | compact =>
    let : AnticompactSpace (P ι) := anticompact_pi
    exact AnticompactSpace.finite_of_isCompact _ h

private theorem uniform_cut {U : Set (Set (P ι))} (hu : Legal k U) :
    ∃ a : OmegaOne, ∀ t : Set (P ι), k.target t →
      ∃ u ∈ U, ∀ y ∈ t, ∀ x, Replaces a y x → x ∈ u := by
  classical
  let W := {v : Set (P ι) | IsOpen v ∧ ∃ (a : OmegaOne) (u : Set (P ι)), u ∈ U ∧
    ∀ y ∈ v, ∀ x, Replaces a y x → x ∈ u}
  have hl : Legal k W := by
    obtain ⟨u, hm⟩ := hu.1
    refine ⟨⟨∅, isOpen_empty, ⊥, u, hm, fun _ h ↦ h.elim⟩, fun _ h ↦ h.1, ?_, ?_⟩
    · rintro hk ⟨-, a, v, hv, ht⟩
      have he : v = univ := eq_univ_of_forall fun x ↦ ht x (mem_univ x) x fun _ ↦ Or.inl rfl
      exact hu.2.2.1 hk (he ▸ hv)
    intro t ht
    obtain ⟨u, hm, hsub⟩ := hu.2.2.2 t ht
    choose! v a ho hy hx using fun y (h : y ∈ t) ↦ local_cut (hu.2.1 u hm) (hsub h)
    obtain ⟨b, hb⟩ := ((target_finite ht).image a).bddAbove
    refine ⟨⋃ y ∈ t, v y, ⟨isOpen_biUnion ho, b, u, hm, ?_⟩,
      fun y h ↦ mem_iUnion₂.mpr ⟨y, h, hy y h⟩⟩
    intro z hz x hr
    obtain ⟨y, h, hzy⟩ := mem_iUnion₂.mp hz
    exact hx y h z hzy x (hr.mono (hb (mem_image_of_mem a h)))
  obtain ⟨C, hc, hf, ht⟩ :=
    (power_wins (ι := ι) (A := OmegaOne) k).finite.selection.countable.out W hl
  choose! a u hm hr using fun v (h : v ∈ C) ↦ (hc h).2
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hf.image a)
  refine ⟨b, fun t h ↦ ?_⟩
  obtain ⟨v, hv, hs⟩ := ht t h
  exact ⟨u v, hm v hv, fun y hy x hx ↦ hr v hv y (hs hy) x
    (hx.mono (hb (mem_image_of_mem a hv)))⟩

private noncomputable def truncateAt (a : OmegaOne) (x : P ι) : P ι :=
  open Classical in fun i ↦ if x i ∈ some '' Iio a then x i else point

private theorem list_targets (a : OmegaOne) :
    ∃ f : ℕ → Set (P ι), ∀ t : Set (P ι), t.Finite → ∃ j, f j = truncateAt a '' t := by
  let L := insert point (some '' Iio a)
  have hc : {x : P ι | ∀ i, x i ∈ L}.Countable :=
    countable_pi fun _ ↦ ((OmegaOne.countable_Iio a).image some).insert point
  obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp (countable_ofPred_finite_subset hc)
  refine ⟨f, fun t ht ↦ hf ⟨ht.image _, ?_⟩⟩
  rintro _ ⟨x, -, rfl⟩ i
  simp only [truncateAt, L, mem_insert_iff]
  split_ifs with h
  · exact Or.inr h
  exact Or.inl rfl

private theorem best_cut {t : Set (P ι)} (ht : t.Finite) (a : ℕ → OmegaOne) :
    ∃ i, ∀ n, ∀ x ∈ t, Replaces (a n) (truncateAt (a i) x) x := by
  classical
  let := ht.to_subtype
  let seen (i : ℕ) := {p : t × ι | p.1.val p.2 ∈ some '' Iio (a i)}
  obtain ⟨_, ⟨i, rfl⟩, hmax⟩ := (range seen).toFinite.exists_maximal (range_nonempty _)
  have hle (m n : ℕ) (h : a m ≤ a n) : seen m ⊆ seen n :=
    fun _ hp ↦ image_mono (Iio_subset_Iio h) hp
  have hsub (n : ℕ) : seen n ⊆ seen i := by
    rcases le_total (a n) (a i) with h | h
    · exact hle _ _ h
    exact hmax (mem_range_self n) (hle _ _ h)
  refine ⟨i, fun n x hx j ↦ ?_⟩
  simp only [truncateAt]
  split_ifs with h
  · exact Or.inl rfl
  have hn : x j ∉ some '' Iio (a n) :=
    fun hm ↦ h (hsub n (show (⟨x, hx⟩, j) ∈ seen n from hm))
  cases he : x j with
  | point => exact Or.inl rfl
  | coe v => exact Or.inr ⟨rfl, v, le_of_not_gt fun h ↦ hn ⟨v, h, he.symm⟩, rfl⟩

/-- On each finite power of the Fortissimo space on the countable ordinals,
two prescribed cover lookups per inning suffice for all three single-choice games.
The earlier cover need not be recent. -/
theorem power_pairSchedule (k : Kind) :
    WinsWith k .one pairSchedule (ι → Fortissimo OmegaOne) := by
  classical
  choose! a ha using fun (U : Set (Set (P ι))) (hu : Legal k U) ↦ uniform_cut hu
  choose f hf using list_targets (ι := ι)
  have select (U : Set (Set (P ι))) (hu : Legal k U) (t : Set (P ι)) :
      ∃ u ∈ U, k.target t → ∀ y ∈ t, ∀ x, Replaces (a U) y x → x ∈ u := by
    by_cases ht : k.target t
    · obtain ⟨u, hm, hr⟩ := ha U hu t ht
      exact ⟨u, hm, fun _ ↦ hr⟩
    obtain ⟨u, hm⟩ := hu.1
    exact ⟨u, hm, fun h ↦ (ht h).elim⟩
  choose! g hg hw using select
  let G (U : ℕ → Set (Set (P ι))) (n : ℕ) :=
    g (U n) (f (a (U n.unpair.1)) n.unpair.2)
  refine ⟨fun U n ↦ {G U n}, fun U V n h ↦ ?_, fun U hu ↦ ⟨?_, ?_⟩⟩
  · have ht := h n.unpair.1 (Finset.mem_insert_of_mem (Finset.mem_singleton_self _))
    simp only [G, ht, h n (pairSchedule_spec n).1]
  · exact fun n ↦ ⟨singleton_subset_iff.mpr (hg _ (hu n) _), _, rfl⟩
  intro t ht
  have ht' := target_finite ht
  obtain ⟨i, hi⟩ := best_cut ht' (a ∘ U)
  obtain ⟨j, hj⟩ := hf (a (U i)) t ht'
  have htarget : k.target (truncateAt (a (U i)) '' t) := by
    cases k with
    | point => obtain ⟨x, rfl⟩ := ht; exact ⟨_, image_singleton⟩
    | omega => exact ht'.image _
    | compact => exact (ht'.image _).isCompact
  refine ⟨G U (Nat.pair i j), mem_iUnion.mpr ⟨_, rfl⟩, fun x hx ↦ ?_⟩
  simp only [G, Nat.unpair_pair, hj]
  exact hw _ (hu _) _ htarget _ (mem_image_of_mem _ hx) _ (hi _ _ hx)

end Fortissimo

end TopologyByExample

namespace TopologyByExample.CoverGames

variable {ι X : Type*} [Finite ι] [TopologicalSpace X] {k : Kind} {r : Size}

/-- A neighbourhood of the finite power of a compact set contains a uniform
open power about that set, without any separation hypotheses. -/
theorem compact_power_neighbourhood {K : Set X} (hk : IsCompact K) {W : Set (ι → X)}
    (ho : IsOpen W) (hw : univ.pi (fun _ : ι ↦ K) ⊆ W) :
    ∃ U : Set X, IsOpen U ∧ K ⊆ U ∧ univ.pi (fun _ : ι ↦ U) ⊆ W := by
  classical
  let D := univ.pi fun _ : ι ↦ K
  have hd : IsCompact D := isCompact_univ_pi fun _ ↦ hk
  have step (J : Finset ι) (V : Set (ι → X)) (hv : IsOpen V) (hs : D ⊆ V) :
      ∃ U : Set X, IsOpen U ∧ K ⊆ U ∧ ∀ x ∈ D, ∀ y ∈ univ.pi (fun _ : ι ↦ U),
        J.piecewise y x ∈ V := by
    induction J using Finset.induction_on generalizing V with
    | empty =>
      exact ⟨univ, isOpen_univ, subset_univ _, fun x hx _ _ ↦
        by simpa only [Finset.piecewise_empty] using hs hx⟩
    | @insert i J _ ih =>
      let f (z : (ι → X) × X) := Function.update z.1 i z.2
      have hint : D ×ˢ K ⊆ f ⁻¹' V := by
        rintro ⟨x, y⟩ ⟨hx, hy⟩
        apply hs
        intro j hj
        by_cases he : j = i
        · subst j
          simpa only [f, Function.update_self] using hy
        simpa only [f, Function.update_of_ne he] using hx j hj
      obtain ⟨B, C, hbo, hco, hb, hc, hf⟩ :=
        generalized_tube_lemma hd hk (hv.preimage (continuous_update i)) hint
      obtain ⟨A, hao, ha, he⟩ := ih B hbo hb
      refine ⟨A ∩ C, hao.inter hco, subset_inter ha hc, fun x hx y hy ↦ ?_⟩
      rw [Finset.piecewise_insert]
      exact hf (show (J.piecewise y x, y i) ∈ B ×ˢ C from
        ⟨he _ hx _ (fun j hj ↦ (hy j hj).1), (hy i (mem_univ _)).2⟩)
  rcases K.eq_empty_or_nonempty with rfl | ⟨z, hz⟩
  · exact ⟨∅, isOpen_empty, subset_rfl, hw⟩
  let := Fintype.ofFinite ι
  obtain ⟨U, hu, hs, hf⟩ := step Finset.univ W ho hw
  refine ⟨U, hu, hs, fun y hy ↦ ?_⟩
  simpa only [Finset.piecewise_univ] using hf (fun _ ↦ z) (fun _ _ ↦ hz) y hy

private theorem power_game (hk : k ≠ .point) (H : ℕ → ℕ → Prop) (hc : ∀ n, H n n)
    (F : (ℕ → Set (Set X)) → ℕ → Set (Set X))
    (he : ∀ U V n, (∀ i, H n i → U i = V i) → F U n = F V n)
    (hw : ∀ U, (∀ n, Legal k (U n)) →
      (∀ n, F U n ⊆ U n ∧ r.allows (F U n)) ∧ Covers k (⋃ n, F U n)) :
    ∃ G : (ℕ → Set (Set (ι → X))) → ℕ → Set (Set (ι → X)),
      (∀ U V n, (∀ i, H n i → U i = V i) → G U n = G V n) ∧
      ∀ U, (∀ n, Legal k (U n)) →
        (∀ n, G U n ⊆ U n ∧ r.allows (G U n)) ∧ Covers k (⋃ n, G U n) := by
  classical
  let box (t : Set X) := univ.pi fun _ : ι ↦ t
  let A (W : Set (Set (ι → X))) := {u : Set X | IsOpen u ∧ ∃ v ∈ W, box u ⊆ v}
  have target (t : Set X) (ht : k.target t) : IsCompact t ∧ k.target (box t) := by
    cases k with
    | point => exact (hk rfl).elim
    | omega => exact ⟨Set.Finite.isCompact ht, Set.Finite.pi fun _ ↦ ht⟩
    | compact => exact ⟨ht, isCompact_univ_pi fun _ ↦ ht⟩
  have legal (W : Set (Set (ι → X))) (hW : Legal k W) : Legal k (A W) := by
    have covers : Covers k (A W) := by
      intro t ht
      obtain ⟨v, hv, hs⟩ := hW.2.2.2 _ (target t ht).2
      obtain ⟨u, hu, he, hf⟩ := compact_power_neighbourhood (target t ht).1 (hW.2.1 _ hv) hs
      exact ⟨u, ⟨hu, v, hv, hf⟩, he⟩
    have hem : k.target (∅ : Set X) := by
      cases k with
      | point => exact (hk rfl).elim
      | omega => exact finite_empty
      | compact => exact isCompact_empty
    obtain ⟨u, hu, -⟩ := covers ∅ hem
    refine ⟨⟨_, hu⟩, fun _ h ↦ h.1, ?_, covers⟩
    rintro _ ⟨-, v, hv, hsub⟩
    have he : v = univ := eq_univ_of_forall fun _ ↦ hsub fun _ _ ↦ trivial
    exact hW.2.2.1 hk (he ▸ hv)
  choose! g hg hbox using fun W u (h : u ∈ A W) ↦ h.2
  refine ⟨fun U n ↦ g (U n) '' F (A ∘ U) n, fun U V n h ↦ ?_, fun U hu ↦ ?_⟩
  · exact congrArg₂ Set.image (congrArg g (h n (hc n)))
      (he _ _ _ fun i hi ↦ congrArg A (h i hi))
  obtain ⟨hsel, hcov⟩ := hw (A ∘ U) fun n ↦ legal _ (hu n)
  refine ⟨fun n ↦ ⟨image_subset_iff.mpr fun u hm ↦ hg _ _ ((hsel n).1 hm),
    SatX3.allows_image _ (hsel n).2⟩, fun t ht ↦ ?_⟩
  let K := ⋃ i : ι, (fun x : ι → X ↦ x i) '' t
  have ht' : k.target K := by
    cases k with
    | point => exact (hk rfl).elim
    | omega => exact finite_iUnion fun _ ↦ Set.Finite.image _ ht
    | compact => exact isCompact_iUnion fun i ↦ IsCompact.image ht (continuous_apply i)
  obtain ⟨u, hm, hs⟩ := hcov K ht'
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hn⟩, fun x hx ↦
    hbox _ _ ((hsel n).1 hn) fun i _ ↦ hs (mem_iUnion.mpr ⟨i, mem_image_of_mem _ hx⟩)⟩

/-- Finite- and compact-target covering games pass to finite powers without
increasing the permitted response size or changing any prescribed visible moves. -/
theorem WinsWith.finite_power {s : ℕ → Finset ℕ} (h : WinsWith k r s X)
    (hk : k ≠ .point) (hc : ∀ n, n ∈ s n) : WinsWith k r s (ι → X) := by
  obtain ⟨F, he, hw⟩ := h
  exact power_game hk (fun n i ↦ i ∈ s n) hc F he hw

/-- Finite powers preserve both strategy sizes and each information restriction
for finite- or compact-target games. -/
theorem Wins.finite_power {m : Memory} (h : Wins k r m X) (hk : k ≠ .point) :
    Wins k r m (ι → X) := by
  obtain ⟨F, he, hw⟩ := h.out
  exact ⟨power_game hk m.sees (SatX3.sees_self m) F he hw⟩

end TopologyByExample.CoverGames

namespace TopologyByExample

open CoverGames

/-- Homeomorphisms preserve winning schedules exactly. -/
theorem CoverGames.WinsWith.map {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {k : Kind} {r : Size} {s : ℕ → Finset ℕ} (h : WinsWith k r s X) (e : X ≃ₜ Y) :
    WinsWith k r s Y := by
  obtain ⟨F, he, hw⟩ := h
  let play (U : ℕ → Set (Set Y)) (n : ℕ) := Set.image e.symm '' U n
  refine ⟨fun U n ↦ Set.image e '' F (play U) n, fun U V n h ↦ ?_, fun U hu ↦ ?_⟩
  · exact congrArg (Set.image (Set.image e))
      (he (play U) (play V) n fun i hi ↦ congrArg (Set.image (Set.image e.symm)) (h i hi))
  obtain ⟨hs, hc⟩ := hw (play U) fun n ↦ legal_image e.symm (hu n)
  refine ⟨fun n ↦ ⟨push_subset e (hs n).1, SatX3.allows_image _ (hs n).2⟩, ?_⟩
  simpa only [image_iUnion] using push e hc

namespace Fortissimo

universe u

/-- An embedding of discrete sets gives a continuous surjection in the opposite
direction by sending the unused isolated points to the distinguished point. -/
theorem collapse_surjection {A B : Type*} (e : B ↪ A) :
    ∃ q : Fortissimo A → Fortissimo B, Continuous q ∧ Function.Surjective q ∧
      q point = point ∧ ∀ x, q (some (e x)) = some x := by
  classical
  let f : A → Fortissimo B := Function.extend e some fun _ ↦ point
  let q : Fortissimo A → Fortissimo B := Fortissimo.rec (C := fun _ ↦ Fortissimo B) point f
  have hx (x : B) : q (some (e x)) = some x :=
    e.injective.extend_apply some (fun _ ↦ point) x
  refine ⟨q, continuous_def.mpr fun s hs ↦ isOpen_iff.mpr fun hp ↦ ?_, ?_, rfl, hx⟩
  · apply ((isOpen_iff.mp hs (show point ∈ s from hp)).image e).mono
    intro a ha
    change f a ∉ s at ha
    by_cases h : ∃ b, e b = a
    · obtain ⟨b, rfl⟩ := h
      exact ⟨b, fun hb ↦ ha (by rw [show f (e b) = some b from hx b]; exact hb), rfl⟩
    rw [show f a = point from Function.extend_apply' _ _ _ h] at ha
    exact (ha hp).elim
  · intro y
    cases y with
    | point => exact ⟨point, rfl⟩
    | coe b => exact ⟨_, hx b⟩

/-- Every uncountable Fortissimo space maps continuously onto the one on ω₁. -/
theorem to_omegaOne {A : Type u} [Uncountable A] :
    ∃ q : Fortissimo A → Fortissimo OmegaOne, Continuous q ∧ Function.Surjective q := by
  have hc : Cardinal.mk (ULift.{u} OmegaOne) ≤ Cardinal.mk A := by
    rw [Cardinal.mk_uLift, OrdinalCardinalities.omegaOne, Cardinal.lift_aleph, Ordinal.lift_one]
    exact Cardinal.aleph_one_le_iff.mpr (Cardinal.aleph0_lt_mk_iff.mpr inferInstance)
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp hc
  obtain ⟨q, hq, hs, -⟩ := collapse_surjection (Equiv.ulift.symm.toEmbedding.trans f)
  exact ⟨q, hq, hs⟩

/-- On every power with at least two factors of an uncountable Fortissimo space,
TWO has no 2-Markov Menger win. -/
theorem power_not_twoMarkov_of_uncountable {ι A : Type*} [Nontrivial ι] [Uncountable A] :
    ¬ Wins .point .fin .two (ι → Fortissimo A) := by
  intro h
  obtain ⟨q, hq, hs⟩ := to_omegaOne (A := A)
  apply power_not_twoMarkov (ι := ι)
  refine SatX3.wins_of_surjective (f := fun x ↦ q ∘ x)
    (continuous_pi fun i ↦ hq.comp (continuous_apply i)) ?_ h
  intro y
  choose x hx using fun i ↦ hs (y i)
  exact ⟨x, funext hx⟩

/-- With finite or compact targets, even the single factor admits no 2-Markov win. -/
theorem not_twoMarkov_targets {A : Type*} [Uncountable A] {k : Kind} (hk : k ≠ .point) :
    ¬ Wins k .fin .two (Fortissimo A) := by
  intro h
  exact power_not_twoMarkov_of_uncountable (ι := Bool) (h.finite_power hk).points

/-- On the single factor, looking up the current cover and one prescribed cover
suffices for a winning single choice in each game. -/
theorem pairSchedule_factor (k : Kind) : WinsWith k .one pairSchedule (Fortissimo OmegaOne) :=
  (power_pairSchedule (ι := Unit) k).map (Homeomorph.funUnique Unit _)

/-- In the ordinary Menger game on a power indexed by one coordinate, the last
two covers suffice. -/
theorem power_twoMarkov_single {ι : Type*} [Unique ι] :
    Wins .point .fin .two (ι → Fortissimo OmegaOne) :=
  (wins_iff (Homeomorph.funUnique ι _)).mpr twoMarkov

end Fortissimo

end TopologyByExample
