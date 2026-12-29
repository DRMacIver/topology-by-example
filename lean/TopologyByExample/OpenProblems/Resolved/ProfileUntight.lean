/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileThin
public import TopologyByExample.OpenProblems.Resolved.ProfilePatterns
import all TopologyByExample.OpenProblems.Resolved.ProfileUniform
import all TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart03
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.OrdinalCardinalities
import Mathlib.Tactic

/-!
# A Katětov-maximal MAD family that is not weakly tight

Under diamond, guess uncountable families of positive sets. For each
correct guess reflecting all earlier finite coordinate patterns, the
thin diagonal lemma gives a set meeting infinitely many guessed sets
infinitely. We make it small and preserve all earlier uniformity maps.
Every small set has infinite intersection with only finitely many columns,
while the columns remain positive.

We use Lucas Wiman's lemmas on ideals of almost disjoint families for TBE-OP-0201
and the initial partition from Evgenii Pavlov's construction for TBE-OP-0425.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.ProfileKatetov

open RecentProgress3Part2 Solutions.TbeOp0201 Solutions.AgySetTheoryWave6B ProfilePatterns

noncomputable section

private structure Sound (s : State) : Prop where
  valid : Valid s.1 s.2
  thin : ∀ a ∈ s.1, Thin col a
  inj : ∀ f ∈ s.2, Function.Injective f

private lemma seed_col (k : ℕ) : initPart k ⊆ {x | col x = k.unpair.1} := by
  rintro _ ⟨n, rfl⟩
  simp [col]

private lemma join_sound (S : Set OmegaOne) (s : OmegaOne → State) (hm : Monotone s)
    (hv : ∀ i ∈ S, Sound (s i)) : Sound (join S s) := by
  refine ⟨join_valid S s hm (fun i hi ↦ (hv i hi).valid), ?_, ?_⟩
  · rintro a (⟨k, rfl⟩ | ha)
    · apply (finite_singleton k.unpair.1).subset
      intro i hi
      obtain ⟨x, hx, he⟩ := hi.nonempty
      exact (show col x = i from he).symm.trans (seed_col k hx)
    obtain ⟨i, hi, hs⟩ := mem_iUnion₂.mp ha
    exact (hv i hi).thin _ hs
  intro f hf
  obtain ⟨i, hi, hs⟩ := mem_iUnion₂.mp hf
  exact (hv i hi).inj _ hs

private def Hits (C : Family) (Y : Set ℕ) : Prop :=
  (C = {⋃₀ C} ∧ (Y ∩ ⋃₀ C).Infinite) ∨ {X ∈ C | (Y ∩ X).Infinite}.Infinite

private def HandlesGuess (s : State) (C : Family) (t : State) : Prop :=
  ((∃ Y, (∀ a ∈ s.1, (Y ∩ a).Finite) ∧ Saturated s.2 Y ∧ Hits C Y) →
    ∃ Y, InIdeal t.1 Y ∧ Hits C Y) ∧
  ({a ∈ t.1 | (a ∩ ⋃₀ C).Infinite}.Infinite → ∃ f ∈ t.2, range f ⊆ ⋃₀ C)

private def ThinDone (s : State) (C : Family) (t : State) : Prop :=
  s ≤ t ∧ (Small s → Sound s → Small t ∧ Sound t ∧ HandlesGuess s C t)

private theorem thin_step (s : State) (C : Family) : ∃ t, ThinDone s C t := by
  by_cases hv : Small s ∧ Sound s
  case neg => exact ⟨s, le_rfl, fun h k ↦ (hv ⟨h, k⟩).elim⟩
  obtain ⟨⟨hc, hm⟩, h⟩ := hv
  let R := ∃ Y, (∀ a ∈ s.1, (Y ∩ a).Finite) ∧ Saturated s.2 Y ∧ Hits C Y
  have extend : ∃ B, s.1 ⊆ B ∧ B.Countable ∧ Sound (B, s.2) ∧
      (R → ∃ Y, InIdeal B Y ∧ Hits C Y) := by
    by_cases hr : R
    · obtain ⟨Y, hy, hs, hh⟩ := hr
      obtain ⟨B, hsub, hb, hv, hi, ha⟩ := enlarge_with hc hm h.valid hy hs
        (fun _ hp _ hf ↦ hp.stable hf (h.inj _ hf)) (fun _ _ hs hp ↦ hp.mono hs)
      refine ⟨B, hsub, hb, ⟨hv, ?_, h.inj⟩, fun _ ↦ ⟨Y, hi, hh⟩⟩
      intro a hA
      exact (ha _ hA).elim (h.thin a) (fun hp ↦ hp col col_mem)
    exact ⟨s.1, Subset.rfl, hc, h, fun he ↦ (hr he).elim⟩
  obtain ⟨B, hs, hb, hv, ht⟩ := extend
  by_cases hx : {a ∈ B | (a ∩ ⋃₀ C).Infinite}.Infinite
  · obtain ⟨f, hf, hr, hi⟩ := countable_injection hb hv.valid.ad.2 hx
    refine ⟨(B, insert f s.2), ⟨hs, subset_insert _ _⟩, fun _ _ ↦
      ⟨⟨hb, hm.insert _⟩, ⟨⟨hv.valid.ad, hv.valid.seed, ?_⟩, hv.thin, ?_⟩, ht,
        fun _ ↦ ⟨f, Or.inl rfl, hr⟩⟩⟩
    · rintro g (rfl | hg)
      · exact hf
      exact hv.valid.maps _ hg
    rintro g (rfl | hg)
    · exact hi
    exact hv.inj _ hg
  exact ⟨(B, s.2), ⟨hs, Subset.rfl⟩, fun _ _ ↦ ⟨⟨hb, hm⟩, hv, ht, fun h ↦ (hx h).elim⟩⟩

section Guessing

variable (T : OmegaOne → Family)

private def thinStages (T : OmegaOne → Family) : OmegaOne → State :=
  (wellFounded_lt (α := OmegaOne)).fix (C := fun _ ↦ State) fun i u ↦
    (thin_step (range initPart ∪ ⋃ j, ⋃ h : j < i, (u j h).1, ⋃ j, ⋃ h : j < i, (u j h).2)
      (T i)).choose

private theorem thin_done (i : OmegaOne) :
    ThinDone (join (Iio i) (thinStages T)) (T i) (thinStages T i) := by
  conv => arg 3; rw [thinStages, WellFounded.fix_eq]
  exact (thin_step _ _).choose_spec

private theorem thin_mono : Monotone (thinStages T) := by
  intro i j hij
  rcases hij.eq_or_lt with rfl | h
  · exact le_rfl
  exact (below (Iio j) (thinStages T) h).trans (thin_done T j).1

private theorem thin_result (i : OmegaOne) :
    Small (thinStages T i) ∧ Sound (thinStages T i) ∧
      HandlesGuess (join (Iio i) (thinStages T)) (T i) (thinStages T i) := by
  induction i using (wellFounded_lt (α := OmegaOne)).induction with
  | h i ih =>
    refine (thin_done T i).2 ⟨?_, ?_⟩
      (join_sound _ _ (thin_mono T) fun j hj ↦ (ih j hj).2.1)
    · exact (countable_range _).union
        ((OmegaOne.countable_Iio i).biUnion fun j hj ↦ (ih j hj).1.1)
    exact (OmegaOne.countable_Iio i).biUnion fun j hj ↦ (ih j hj).1.2

private abbrev finalState := join univ (thinStages T)

private theorem sound_final : Sound (finalState T) :=
  join_sound _ _ (thin_mono T) fun i _ ↦ (thin_result T i).2.1

private theorem predict_hits (δ : OmegaOne) (u : ℕ → Set ℕ) (q : ℕ → Ultrafilter ℕ)
    (hq : ∀ i, Carries (finalState T).1 (u i) (q i))
    (hk : ∀ h ∈ coords (join (Iio δ) (thinStages T)).2, (range fun i ↦ kind (q i) h).Finite)
    (hh : ∀ Y, (∀ i, (Y ∩ u i).Infinite) → Hits (T δ) Y) :
    ∃ Y, InIdeal (finalState T).1 Y ∧ Hits (T δ) Y := by
  let s := join (Iio δ) (thinStages T)
  have hs : s ≤ thinStages T δ := (thin_done T δ).1
  have sub := below univ (thinStages T) (mem_univ δ)
  have hc := (thin_result T δ).1
  obtain ⟨Y, hy, ht, hi⟩ := select_thin (hc.1.mono hs.1) (hc.2.mono hs.2) u q
    (fun i ↦ (hq i).restrict (hs.1.trans sub.1)) hk
  obtain ⟨Z, hz, hv⟩ := (thin_result T δ).2.2.1 ⟨Y, hy, ht, hh _ hi⟩
  exact ⟨Z, hz.mono_family sub.1, hv⟩

end Guessing

variable {d : Predictor} {e : Set ℕ → OmegaOne}

private lemma init_injective : Function.Injective initPart := by
  intro i j he
  by_contra hne
  have hd := initPart_disjoint hne
  rw [he, disjoint_self] at hd
  exact (initPart_infinite j).nonempty.ne_empty hd

private theorem mad_final (d : Predictor) (he : Function.Injective e) :
    IsMADFamily (finalState (prediction d e)).1 := by
  let T := prediction d e
  let A := (finalState T).1
  have h := (sound_final T).valid
  refine ⟨(infinite_range_of_injective init_injective).mono h.seed, h.ad, ?_⟩
  intro B hb hs
  refine Subset.antisymm (fun b hB ↦ ?_) hs
  by_contra hn
  have ha : ∀ a ∈ A, (b ∩ a).Finite :=
    fun a ha ↦ hb.2 b hB a (hs ha) (by rintro rfl; contradiction)
  obtain ⟨q, hq⟩ := assignment A
  obtain ⟨δ, _, hδ⟩ := individual d he b ⊥
  have hδ' : T δ = {b} := hδ
  obtain ⟨Y, hy, hh⟩ := predict_hits T δ (fun _ ↦ b) (fun _ ↦ q b)
    (fun _ ↦ hq b (not_inIdeal_of_ad (hb.1 b hB) ha))
    (fun _ _ ↦ finite_range_const) (fun Z hi ↦ Or.inl (by simpa [hδ'] using hi 0))
  rcases hh with ⟨_, hi⟩ | hi
  · rw [hδ', sUnion_singleton, inter_comm] at hi
    exact hi (orthogonal ha hy)
  rw [hδ'] at hi
  exact hi ((finite_singleton b).subset fun _ h ↦ h.1)

private theorem uniform_final (d : Predictor) (he : Function.Injective e) :
    IsKatetovUniformMAD (finalState (prediction d e)).1 := by
  let T := prediction d e
  have hm := mad_final d he
  refine ⟨hm, fun X hx ↦ ?_⟩
  let r := (mad_infinite_options hm hx).natEmbedding _
  have early (n) : ∃ i, (r n).val ∈ (thinStages T i).1 := by
    rcases (r n).property.1 with hr | hr
    · exact ⟨⊥, (thin_result T ⊥).2.1.valid.seed hr⟩
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hr
    exact ⟨i, hi⟩
  choose α hα using early
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
  obtain ⟨i, hbi, hi⟩ := individual d he X b
  have hi' : ⋃₀ T i = X := by rw [show T i = {X} from hi, sUnion_singleton]
  have hp : {a ∈ (thinStages T i).1 | (a ∩ ⋃₀ T i).Infinite}.Infinite := by
    apply (infinite_range_of_injective (Subtype.val_injective.comp r.injective)).mono
    rintro _ ⟨n, rfl⟩
    rw [hi']
    exact ⟨(thin_mono T ((hb (mem_range_self n)).trans hbi.le)).1 (hα n), (r n).property.2⟩
  obtain ⟨f, hf, hr⟩ := (thin_result T i).2.2.2 hp
  rw [hi'] at hr
  have hg := (sound_final T).valid.maps _ ((below univ (thinStages T) (mem_univ i)).2 hf)
  exact ⟨f, fun Y hy ↦ (hg.small hy).2.mono fun n hn ↦ ⟨hn, hr (mem_range_self n)⟩⟩

private theorem wide_final (d : Predictor) (he : Function.Injective e) :
    UncountableHits (finalState (prediction d e)).1 := by
  let T := prediction d e
  let F (i : OmegaOne) := (thinStages T i).2
  have hm : Monotone F := fun _ _ h ↦ (thin_mono T h).2
  intro C hc hx
  obtain ⟨q, hq⟩ := assignment (finalState T).1
  obtain ⟨δ, hd, hs, u, hu, hv, hp⟩ := ProfilePatterns.reflect d he hc (fun X ↦ kind (q X))
    (F := fun i ↦ coords (F i)) (fun _ _ h ↦ coords_mono (hm h))
    (fun i ↦ countable_coords (thin_result T i).1.2)
  have hi : (T δ).Infinite := infinite_of_injective_forall_mem hu hv
  have hh (Y) (h : ∀ i, (Y ∩ u i).Infinite) : Hits (T δ) Y :=
    Or.inr (infinite_of_injective_forall_mem hu (fun i ↦ ⟨hv i, h i⟩))
  obtain ⟨Y, hy, hit⟩ := predict_hits T δ u (q ∘ u)
    (fun i ↦ hq _ (hx _ (hs (hv i)))) (fun _ h ↦ hp _ (coords_prior hm hd h)) hh
  rcases hit with ⟨heq, _⟩ | hit
  · exact (hi (heq.symm ▸ finite_singleton _)).elim
  refine ⟨Y, hy, fun hfin ↦ hit ?_⟩
  exact hfin.subset (fun _ h ↦ ⟨hs h.1, h.2⟩)

private theorem not_weak {s : State} (h : Sound s) : ¬ IsWeaklyTightMAD s.1 := by
  let X (i : ℕ) := {x | col x = i}
  have hp (i : ℕ) : ¬ InIdeal s.1 (X i) := by
    have hi : Function.Injective (Nat.pair i) := by
      intro j k e
      simpa only [Nat.unpair_pair] using congrArg (fun x ↦ x.unpair.2) e
    apply not_inIdeal_of_seq h.valid.ad.2 (init_injective.comp hi)
      (fun j ↦ h.valid.seed (mem_range_self _))
    intro j
    apply (initPart_infinite (Nat.pair i j)).mono
    intro x hx
    refine ⟨?_, hx⟩
    change col x = i
    simpa only [mem_ofPred_eq, Nat.unpair_pair] using seed_col (Nat.pair i j) hx
  intro hw
  obtain ⟨Y, hy, hi⟩ := hw.2 X hp
  exact hi (thin_ideal h.thin hy)

/-- Diamond gives a Katětov-uniform, Katětov-maximal MAD family failing weak tightness. -/
public theorem uniform_not_weak (h : OrdinalCombinatorics.Diamond) :
    ∃ A, IsKatetovUniformMAD A ∧ IsKatetovMaximalMAD A ∧ ¬ IsWeaklyTightMAD A := by
  obtain ⟨d⟩ := exists_predictor h
  have hc : #(Set ℕ) ≤ #OmegaOne := by
    rw [mk_set_nat, OrdinalCardinalities.omegaOne, h.continuum_hypothesis]
  obtain ⟨e⟩ : Nonempty (Set ℕ ↪ OmegaOne) := hc
  have hu := uniform_final d e.injective
  exact ⟨_, hu, maximal_of_uncountableHits hu (wide_final d e.injective),
    not_weak (sound_final _)⟩

/-- A Katětov-maximal MAD family need not be weakly tight under diamond. -/
public theorem op2590 (h : OrdinalCombinatorics.Diamond) :
    ¬ HrusakKatetovMaximalMadIsWeaklyTight := by
  obtain ⟨A, _, hm, hn⟩ := uniform_not_weak h
  exact fun hw ↦ hn (hw A hm)

/-- A fortiori a Katětov-maximal MAD family need not be tight. -/
public theorem op2589 (h : OrdinalCombinatorics.Diamond) :
    ¬ HrusakKatetovMaximalMadIsTight := by
  intro ht
  apply op2590 h
  intro A hm
  refine ⟨hm.1, fun I hp ↦ ?_⟩
  obtain ⟨Y, hy, hi⟩ := (ht A hm).2 I hp
  exact ⟨Y, hy, infinite_univ.mono fun i _ ↦ hi i⟩

assert_standard_axioms op2589
assert_standard_axioms op2590

end

end TopologyByExample.OpenProblems.Resolved.ProfileKatetov
