/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileKatetov
import all TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart03
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.OrdinalCardinalities
import Mathlib.Order.Disjointed
import Mathlib.Tactic

/-!
# Tight Katětov-uniform MAD families under CH

Construct a family and its maps together. At each stage we can add a
row orthogonal to the earlier family and preserve every earlier map.
Indeed, the countable orbit of the row under images and inverse images
consists of sets orthogonal to that family. Replacing each member of this
orbit by its difference from its finitely many predecessors preserves
the ideal it generates.

We use Evgenii Pavlov's diagonal lemma for TBE-OP-0425 to obtain tightness
and Lucas Wiman's lemmas on ideals of almost disjoint families for TBE-OP-0201.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.ProfileKatetov

open RecentProgress3Part2 Solutions.TbeOp0201 Solutions.AgySetTheoryWave6B

noncomputable section

private abbrev Family := Set (Set ℕ)
private abbrev Maps := Set (ℕ → ℕ)
private abbrev State := Family × Maps
private abbrev Task := ℕ → Set ℕ

private structure Valid (A : Family) (M : Maps) : Prop where
  ad : CardinalCharacteristics.IsAlmostDisjointFamily A
  seed : range initPart ⊆ A
  maps : ∀ f ∈ M, Good A f

private def Small (s : State) := s.1.Countable ∧ s.2.Countable

variable {A : Family} {M : Maps} {Y : Set ℕ}

private theorem orbit (hm : M.Countable) (h : Valid A M) (hy : ∀ a ∈ A, (Y ∩ a).Finite)
    {P : Set ℕ → Prop} (hp : P Y) (stable : ∀ Z, P Z → ∀ f ∈ M, P (f '' Z) ∧ P (f ⁻¹' Z)) :
    ∃ O : Family, O.Countable ∧ Y ∈ O ∧ (∀ Z ∈ O, P Z) ∧
      (∀ Z ∈ O, ∀ a ∈ A, (Z ∩ a).Finite) ∧
      ∀ Z ∈ O, ∀ f ∈ M, f '' Z ∈ O ∧ f ⁻¹' Z ∈ O := by
  let T (p : M × Bool) (Z : Set ℕ) :=
    if p.2 then p.1.val '' Z else p.1.val ⁻¹' Z
  let R (w : List (M × Bool)) := w.foldr T Y
  have : Countable M := hm
  refine ⟨range R, countable_range _, ⟨[], rfl⟩, ?_, ?_, ?_⟩
  · rintro _ ⟨w, rfl⟩
    induction w with
    | nil => exact hp
    | cons p w ih =>
      rcases p with ⟨⟨f, hf⟩, _ | _⟩
      · exact (stable _ ih f hf).2
      exact (stable _ ih f hf).1
  · rintro _ ⟨w, rfl⟩
    induction w with
    | nil => exact hy
    | cons p w ih =>
      rcases p with ⟨⟨f, hf⟩, _ | _⟩
      · intro a ha
        have hs := orthogonal ih ((h.maps _ hf).row a ha).1
        apply ((h.maps _ hf).proper _ hs).subset
        exact fun x hx ↦ ⟨hx.1, mem_image_of_mem _ hx.2⟩
      intro a ha
      have hs := orthogonal ih ((h.maps _ hf).row a ha).2
      apply (hs.image f).subset
      rintro _ ⟨⟨x, hx, rfl⟩, hfx⟩
      exact ⟨x, ⟨hx, hfx⟩, rfl⟩
  rintro _ ⟨w, rfl⟩ f hf
  exact ⟨⟨(⟨f, hf⟩, true) :: w, rfl⟩, ⟨(⟨f, hf⟩, false) :: w, rfl⟩⟩

private theorem enlarge_with (hc : A.Countable) (hm : M.Countable) (h : Valid A M)
    (hy : ∀ a ∈ A, (Y ∩ a).Finite) {P : Set ℕ → Prop} (hp : P Y)
    (stable : ∀ Z, P Z → ∀ f ∈ M, P (f '' Z) ∧ P (f ⁻¹' Z))
    (down : ∀ s t, s ⊆ t → P t → P s) :
    ∃ B, A ⊆ B ∧ B.Countable ∧ Valid B M ∧ InIdeal B Y ∧ ∀ b ∈ B, b ∈ A ∨ P b := by
  obtain ⟨O, ho, hyO, hpO, hort, closed⟩ := orbit hm h hy hp stable
  obtain ⟨e, he⟩ := ho.exists_surjective ⟨Y, hyO⟩
  let b := fun n ↦ (e n).val
  let c := disjointed b
  let B := A ∪ {s ∈ range c | s.Infinite}
  have sub : A ⊆ B := subset_union_left
  have hs (n) : InIdeal B (c n) := by
    by_cases h : (c n).Finite
    · exact inIdeal_of_finite h
    exact inIdeal_of_mem (Or.inr ⟨mem_range_self n, h⟩)
  have small (Z) (hz : Z ∈ O) : InIdeal B Z := by
    obtain ⟨n, hn⟩ := he ⟨Z, hz⟩
    have hi := small_union (u := c) (A := B) (Finset.Iic n).finite_toSet (fun i _ ↦ hs i)
    change InIdeal B (⋃ i ∈ Finset.Iic n, disjointed b i) at hi
    rw [biUnion_Iic_disjointed] at hi
    have hb : b n = Z := congrArg Subtype.val hn
    rw [← hb]
    exact hi.mono (le_partialSups b n)
  have ht (i) (a) (ha : a ∈ A) : (c i ∩ a).Finite :=
    (hort _ (e i).property a ha).subset (inter_subset_inter_left _ (disjointed_le b i))
  have inherit_rows : ∀ a ∈ B, a ∈ A ∨ P a := by
    rintro a (ha | ⟨⟨i, rfl⟩, _⟩)
    · exact Or.inl ha
    exact Or.inr (down _ _ (disjointed_le b i) (hpO _ (e i).property))
  refine ⟨B, sub, hc.union ((countable_range c).mono fun _ hs ↦ hs.1),
    ⟨⟨?_, ?_⟩, h.seed.trans sub, ?_⟩, small Y hyO, inherit_rows⟩
  · rintro x (hx | hx)
    · exact h.ad.1 _ hx
    exact hx.2
  · rintro x (hx | ⟨⟨i, rfl⟩, _⟩) y (hy | ⟨⟨j, rfl⟩, _⟩) hn
    · exact h.ad.2 _ hx _ hy hn
    · rw [AlmostDisjoint, inter_comm]
      exact ht j _ hx
    · exact ht i _ hy
    have hne : i ≠ j := fun he ↦ hn (congrArg c he)
    rw [AlmostDisjoint, disjoint_iff_inter_eq_empty.mp (disjoint_disjointed b hne)]
    exact finite_empty
  intro f hf
  refine ⟨(h.maps _ hf).proper, ?_⟩
  rintro x (hx | ⟨⟨i, rfl⟩, _⟩)
  · obtain ⟨h1, h2⟩ := (h.maps _ hf).row x hx
    exact ⟨h1.mono_family sub, h2.mono_family sub⟩
  obtain ⟨h1, h2⟩ := closed _ (e i).property f hf
  exact ⟨(small _ h1).mono (image_mono (disjointed_le b i)),
    (small _ h2).mono (preimage_mono (disjointed_le b i))⟩

private theorem enlarge (hc : A.Countable) (hm : M.Countable) (h : Valid A M)
    (hy : ∀ a ∈ A, (Y ∩ a).Finite) :
    ∃ B, A ⊆ B ∧ B.Countable ∧ Valid B M ∧ InIdeal B Y := by
  obtain ⟨B, hs, hb, hv, hi, _⟩ := enlarge_with hc hm h hy (P := fun _ ↦ True)
    trivial (by simp) (by simp)
  exact ⟨B, hs, hb, hv, hi⟩

private def TightAt (A : Family) (I : Task) : Prop :=
  (∀ i, ¬ InIdeal A (I i)) → ∃ Y, InIdeal A Y ∧ ∀ i, (Y ∩ I i).Infinite

private def Handles (s : State) (I : Task) :=
  TightAt s.1 I ∧ ({a ∈ s.1 | (a ∩ I 0).Infinite}.Infinite → ∃ f ∈ s.2, range f ⊆ I 0)

private def Done (s : State) (I : Task) (t : State) :=
  s ≤ t ∧ (Small s → Valid s.1 s.2 → Small t ∧ Valid t.1 t.2 ∧ Handles t I)

private theorem step (s : State) (I : Task) : ∃ t, Done s I t := by
  obtain ⟨A, M⟩ := s
  by_cases hv : (A.Countable ∧ M.Countable) ∧ Valid A M
  case neg => exact ⟨(A, M), le_rfl, fun h k ↦ (hv ⟨h, k⟩).elim⟩
  obtain ⟨⟨hc, hm⟩, h⟩ := hv
  have extend : ∃ B, A ⊆ B ∧ B.Countable ∧ Valid B M ∧ TightAt B I := by
    by_cases hi : ∀ i, ¬ InIdeal A (I i)
    · obtain ⟨Y, _, hy, hh⟩ := exists_strong_mad_step A hc
        ((range_nonempty initPart).mono h.seed) I (fun i F hf hs ↦ hi i ⟨F, hf, hs⟩)
      obtain ⟨B, hsub, hb, hv, hs⟩ := enlarge hc hm h hy
      exact ⟨B, hsub, hb, hv, fun _ ↦ ⟨Y, hs, hh⟩⟩
    exact ⟨A, Subset.rfl, hc, h, fun he ↦ (hi he).elim⟩
  obtain ⟨B, hs, hb, hv, ht⟩ := extend
  by_cases hx : {a ∈ B | (a ∩ I 0).Infinite}.Infinite
  · obtain ⟨f, hf, hr⟩ := countable_map hb hv.ad.2 hx
    refine ⟨(B, insert f M), ⟨hs, subset_insert _ _⟩, fun _ _ ↦
      ⟨⟨hb, hm.insert _⟩, ⟨hv.ad, hv.seed, ?_⟩, ht, fun _ ↦ ⟨f, Or.inl rfl, hr⟩⟩⟩
    rintro g (rfl | hg)
    · exact hf
    exact hv.maps _ hg
  exact ⟨(B, M), ⟨hs, Subset.rfl⟩, fun _ _ ↦ ⟨⟨hb, hm⟩, hv, ht, fun h ↦ (hx h).elim⟩⟩

private def join (S : Set OmegaOne) (s : OmegaOne → State) : State :=
  (range initPart ∪ ⋃ i ∈ S, (s i).1, ⋃ i ∈ S, (s i).2)

private lemma below (S : Set OmegaOne) (s : OmegaOne → State) {i : OmegaOne} (hi : i ∈ S) :
    s i ≤ join S s :=
  ⟨fun _ h ↦ Or.inr (mem_iUnion₂.mpr ⟨i, hi, h⟩), fun _ h ↦ mem_iUnion₂.mpr ⟨i, hi, h⟩⟩

private lemma seed_ad : CardinalCharacteristics.IsAlmostDisjointFamily (range initPart) := by
  constructor
  · exact forall_mem_range.mpr initPart_infinite
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hn
  rw [AlmostDisjoint, disjoint_iff_inter_eq_empty.mp
    (initPart_disjoint (fun he ↦ hn (congrArg _ he)))]
  exact finite_empty

private lemma join_valid (S : Set OmegaOne) (s : OmegaOne → State) (hm : Monotone s)
    (hv : ∀ i ∈ S, Valid (s i).1 (s i).2) : Valid (join S s).1 (join S s).2 := by
  have pair {i : OmegaOne} (hi : i ∈ S) {a} (ha : a ∈ (join S s).1) :
      ∃ j ∈ S, s i ≤ s j ∧ a ∈ (s j).1 := by
    rcases ha with ha | ha
    · exact ⟨i, hi, le_rfl, (hv i hi).seed ha⟩
    obtain ⟨j, hj, ha⟩ := mem_iUnion₂.mp ha
    rcases le_total i j with hij | hji
    · exact ⟨j, hj, hm hij, ha⟩
    exact ⟨i, hi, le_rfl, (hm hji).1 ha⟩
  refine ⟨⟨?_, ?_⟩, subset_union_left, ?_⟩
  · rintro a (ha | ha)
    · exact seed_ad.1 _ ha
    obtain ⟨i, hi, hs⟩ := mem_iUnion₂.mp ha
    exact (hv i hi).ad.1 a hs
  · rintro a (ha | ha) b hb hn
    · rcases hb with hb | hb
      · exact seed_ad.2 _ ha _ hb hn
      obtain ⟨i, hi, hs⟩ := mem_iUnion₂.mp hb
      exact (hv i hi).ad.2 _ ((hv i hi).seed ha) _ hs hn
    obtain ⟨i, hi, hs⟩ := mem_iUnion₂.mp ha
    obtain ⟨j, hj, hij, h⟩ := pair hi hb
    exact (hv j hj).ad.2 _ (hij.1 hs) _ h hn
  intro f hf
  obtain ⟨i, hi, hs⟩ := mem_iUnion₂.mp hf
  refine ⟨((hv i hi).maps _ hs).proper, ?_⟩
  intro a ha
  obtain ⟨j, hj, hij, h⟩ := pair hi ha
  obtain ⟨h1, h2⟩ := ((hv j hj).maps _ (hij.2 hs)).row a h
  exact ⟨h1.mono_family (below S s hj).1, h2.mono_family (below S s hj).1⟩

section Recursion

variable (T : OmegaOne → Task)

private def stages (T : OmegaOne → Task) : OmegaOne → State :=
  (wellFounded_lt (α := OmegaOne)).fix (C := fun _ ↦ State) fun i u ↦
    (step (range initPart ∪ ⋃ j, ⋃ h : j < i, (u j h).1, ⋃ j, ⋃ h : j < i, (u j h).2)
      (T i)).choose

private theorem stages_done (i : OmegaOne) :
    Done (join (Iio i) (stages T)) (T i) (stages T i) := by
  conv => arg 3; rw [stages, WellFounded.fix_eq]
  exact (step _ _).choose_spec

private theorem stages_mono : Monotone (stages T) := by
  intro i j hij
  rcases hij.eq_or_lt with rfl | h
  · exact le_rfl
  exact (below (Iio j) (stages T) h).trans (stages_done T j).1

private theorem stages_result (i : OmegaOne) :
    Small (stages T i) ∧ Valid (stages T i).1 (stages T i).2 ∧ Handles (stages T i) (T i) := by
  induction i using (wellFounded_lt (α := OmegaOne)).induction with
  | h i ih =>
    refine (stages_done T i).2 ⟨?_, ?_⟩
      (join_valid _ _ (stages_mono T) fun j hj ↦ (ih j hj).2.1)
    · exact (countable_range _).union
        ((OmegaOne.countable_Iio i).biUnion fun j hj ↦ (ih j hj).1.1)
    exact (OmegaOne.countable_Iio i).biUnion fun j hj ↦ (ih j hj).1.2

end Recursion

private theorem later {T : OmegaOne → Task} (ht : Function.Surjective T)
    (x : Set ℕ) (b : OmegaOne) : ∃ i ≥ b, T i 0 = x := by
  by_contra! h
  have hc : (univ : Family).Countable := by
    apply ((OmegaOne.countable_Iio b).image (fun i ↦ T i 1)).mono
    intro y _
    obtain ⟨i, hi⟩ := ht (fun n ↦ if n = 0 then x else y)
    refine ⟨i, mem_Iio.mpr (lt_of_not_ge fun he ↦ h i he ?_), ?_⟩
    · simp [hi]
    simp [hi]
  have hcard := le_aleph0_iff_set_countable.mpr hc
  rw [mk_univ, mk_set_nat] at hcard
  exact (not_le_of_gt aleph0_lt_continuum) hcard

private theorem mad (h : Valid A M) (ht : ∀ I, TightAt A I) : IsMADFamily A := by
  have hi : Function.Injective initPart := by
    intro i j he
    by_contra hne
    have hd := initPart_disjoint hne
    rw [he, disjoint_self] at hd
    exact (initPart_infinite j).nonempty.ne_empty hd
  refine ⟨(infinite_range_of_injective hi).mono h.seed, h.ad, ?_⟩
  intro B hb hs
  refine Subset.antisymm (fun b hB ↦ ?_) hs
  by_contra hn
  have ha : ∀ a ∈ A, (b ∩ a).Finite :=
    fun a ha ↦ hb.2 b hB a (hs ha) (by rintro rfl; contradiction)
  obtain ⟨Y, hy, hh⟩ := ht (fun _ ↦ b)
    (fun _ ↦ not_inIdeal_of_ad (hb.1 b hB) ha)
  exact hh 0 (by rw [inter_comm]; exact orthogonal ha hy)

private theorem ready {T : OmegaOne → Task} (ht : Function.Surjective T) {X : Set ℕ}
    (hx : {a ∈ (join univ (stages T)).1 | (a ∩ X).Infinite}.Infinite) :
    ∃ f ∈ (join univ (stages T)).2, range f ⊆ X := by
  let e := hx.natEmbedding _
  have early (n) : ∃ i, (e n).val ∈ (stages T i).1 := by
    rcases (e n).property.1 with he | he
    · obtain ⟨i, _⟩ := ht (fun _ ↦ X)
      exact ⟨i, (stages_result T i).2.1.seed he⟩
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp he
    exact ⟨i, hi⟩
  choose α hα using early
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
  obtain ⟨i, hbi, hi⟩ := later ht X b
  have hp : {a ∈ (stages T i).1 | (a ∩ T i 0).Infinite}.Infinite := by
    apply (infinite_range_of_injective (Subtype.val_injective.comp e.injective)).mono
    rintro _ ⟨n, rfl⟩
    rw [hi]
    exact ⟨(stages_mono T ((hb (mem_range_self n)).trans hbi)).1 (hα n), (e n).property.2⟩
  obtain ⟨f, hf, hr⟩ := (stages_result T i).2.2.2 hp
  exact ⟨f, (below univ (stages T) (mem_univ i)).2 hf, hi ▸ hr⟩

/-- Under CH one MAD family can be both tight and Katětov-uniform. -/
public theorem tight_uniform (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ A, IsTightMAD A ∧ IsKatetovUniformMAD A := by
  have hcard : #Task ≤ #OmegaOne := by
    rw [Task, mk_arrow, lift_id, lift_id, mk_set_nat, mk_nat, continuum_power_aleph0,
      OrdinalCardinalities.omegaOne, ch]
  obtain ⟨u⟩ : Nonempty (Task ↪ OmegaOne) := hcard
  let T := Function.invFun u
  have ht : Function.Surjective T := Function.invFun_surjective u.injective
  let s := join univ (stages T)
  have hs : Valid s.1 s.2 :=
    join_valid _ _ (stages_mono T) fun i _ ↦ (stages_result T i).2.1
  have tight (I) : TightAt s.1 I := by
    obtain ⟨i, rfl⟩ := ht I
    have sub : (stages T i).1 ⊆ s.1 := (below univ (stages T) (mem_univ i)).1
    intro hp
    obtain ⟨Y, hy, hh⟩ := (stages_result T i).2.2.1 (fun j h ↦ hp j (h.mono_family sub))
    exact ⟨Y, hy.mono_family sub, hh⟩
  have hm := mad hs tight
  refine ⟨s.1, ⟨hm, tight⟩, hm, fun X hx ↦ ?_⟩
  obtain ⟨f, hf, hr⟩ := ready ht (mad_infinite_options hm hx)
  exact ⟨f, fun Y hy ↦ ((hs.maps f hf).small hy).2.mono fun n hn ↦ ⟨hn, hr (mem_range_self n)⟩⟩

/-- Under CH a Katětov-uniform MAD family exists. -/
public theorem op2139 (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    HrusakKatetovUniformMadFamilyZfc := by
  obtain ⟨A, _, hu⟩ := tight_uniform ch
  exact ⟨A, hu⟩

/-- Under CH a Katětov-maximal MAD family exists. -/
public theorem op975 (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    HrusakKatetovMaximalMadFamilyZfc := by
  obtain ⟨A, ht, hu⟩ := tight_uniform ch
  exact ⟨A, maximal ht hu⟩

assert_standard_axioms op2139
assert_standard_axioms op975

end

end TopologyByExample.OpenProblems.Resolved.ProfileKatetov
