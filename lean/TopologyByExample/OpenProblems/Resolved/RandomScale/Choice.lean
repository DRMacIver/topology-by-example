/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RandomScale.Tests
public import TopologyByExample.OpenProblems.Resolved.RandomSelection.Bounds
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import all TopologyByExample.OpenProblems.Resolved.DiagonalScale
import TopologyByExample.Theorems.GammaPairPatterns
import TopologyByExample.Theorems.UniverseProperties.NotApproximation

/-!
# Single γ-selections for scale spaces in the random model

For a countable increasing sequence of initial segments of the scale, arrange tests
which cover successively more points from those segments. The first index outside
them has arbitrarily large values compared with each list of trial bounds. This
gives a test at every row that handles each later index by avoiding a single
function. The null covering number supplies one sequence of choices that does so
simultaneously for the entire scale.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.RandomScale

noncomputable section

open CardinalCharacteristics CardinalCharacteristics.DiagonalScale SelectionPrinciples

private theorem count_le (hb : CardinalCharacteristics.boundingNumber = ℵ₁)
    (a : BoundingIndex) : (Iic a).Countable := by
  rw [← insert_Iio]
  exact (le_aleph0_iff_set_countable.mp
    (lt_aleph_one_iff.mp ((cardinal_initial_boundingIndex a).trans_eq hb))).insert _

variable {f : BoundingIndex → ℕ → ℕ}

private def segment (f : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) : Set (space f) :=
  {x | ∀ᶠ n in atTop, x.val n = ⊤} ∪ pt f '' Iic a

private theorem count_segment (hb : CardinalCharacteristics.boundingNumber = ℵ₁)
    (f : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) : (segment f a).Countable :=
  (core_countable f).union ((count_le hb a).image _)

private theorem exists_trials (hb : CardinalCharacteristics.boundingNumber = ℵ₁)
    (hm : ∀ i, StrictMono (f i))
    (hmono : ∀ i k, i < k → ∀ᶠ n in atTop, f i n ≤ f k n)
    (hu : ∀ g : ℕ → ℕ, ∃ i, ∃ᶠ n in atTop, g n < f i n)
    (U : ℕ → Set (Set (space f))) (hU : ∀ j, U j ∈ omegaCovers (space f)) :
    ∃ (n : ℕ → ℕ) (V : ∀ j, Choice j (n j) → Set (space f))
      (w : BoundingIndex → ℕ → ℕ → ℕ), (∀ j u, V j u ∈ U j) ∧
      ∀ x : space f, ∃ i, ∀ᶠ j in atTop,
        ∀ u : Choice j (n j), (∀ r : Fin (n j), (u r).val ≠ w i j r) → x ∈ V j u := by
  classical
  choose E he _ he' using fun a => GammaPair.exhaustion (count_segment hb f a)
  choose H V hT using fun (j : ℕ) (a : BoundingIndex) (n : ℕ) =>
    exists_test hm (hU j) (he a n) j n
  choose b hb' using fun j a => hu (H j a)
  obtain ⟨i₀, -⟩ := hu 0
  let a : ℕ → BoundingIndex := Nat.rec i₀ (fun j i => max i (b j i))
  have ha : Monotone a := monotone_nat_of_le_succ fun j => le_max_left _ _
  let S := ⋃ j, Iic (a j)
  have hs : S.Countable := countable_iUnion fun j => count_le hb (a j)
  have hne : Sᶜ.Nonempty := by
    apply nonempty_compl.mpr
    intro h
    have h' : #BoundingIndex ≤ ℵ₀ := mk_le_aleph0_iff.mpr (countable_univ_iff.mp (h ▸ hs))
    rw [cardinal_boundingIndex, hb] at h'
    exact aleph0_lt_aleph_one.not_ge h'
  let c := wellFounded_lt.min Sᶜ hne
  have hc (j : ℕ) : a j < c :=
    lt_of_not_ge fun h => wellFounded_lt.min_mem Sᶜ hne (mem_iUnion.mpr ⟨j, h⟩)
  let D := ⋃ j, segment f (a j)
  obtain ⟨F, hF, -, hF'⟩ := GammaPair.exhaustion
    (show D.Countable from countable_iUnion fun _ => count_segment hb _ _)
  have chooseN (j : ℕ) : ∃ n ≥ j, H j (a j) n < f c n ∧
      F j ∩ segment f (a j) ⊆ E (a j) n := by
    have hsub : ∀ᶠ n in atTop, F j ∩ segment f (a j) ⊆ E (a j) n :=
      (eventually_all_finite ((hF j).inter_of_left _)).mpr fun x hx => he' _ _ hx.2
    have hlt : b j (a j) < c := (le_max_right _ _).trans_lt (hc (j + 1))
    obtain ⟨n, hn, hn', hle, h⟩ := ((hb' j (a j)).and_eventually
      ((eventually_ge_atTop j).and ((hmono _ _ hlt).and hsub))).exists
    exact ⟨n, hn', hn.trans_le hle, h⟩
  choose n hn hlt hE using chooseN
  choose w hw using fun i j => (hT j (a j) (n j)).2.2 i
  refine ⟨n, fun j => V j (a j) (n j), w, fun j => (hT j (a j) (n j)).1, fun x => ?_⟩
  by_cases hx : x ∈ D
  · obtain ⟨k, hk⟩ := mem_iUnion.mp hx
    refine ⟨i₀, ?_⟩
    filter_upwards [hF' x hx, eventually_ge_atTop k] with j hj hkj u _
    apply (hT j (a j) (n j)).2.1 u
    exact hE j ⟨hj, (union_subset_union_right _
      (image_mono (Iic_subset_Iic.mpr (ha hkj)))) hk⟩
  have hx' : x ∈ range (pt f) := by
    rcases x.property with ⟨i, hi⟩ | h
    · exact ⟨i, Subtype.ext hi⟩
    · exact (hx (mem_iUnion.mpr ⟨0, Or.inl h.1⟩)).elim
  obtain ⟨i, rfl⟩ := hx'
  have hi : i ∈ Sᶜ := by
    intro h
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact hx (mem_iUnion.mpr ⟨j, Or.inr (mem_image_of_mem _ hj)⟩)
  have hci : c ≤ i := not_lt.mp (wellFounded_lt.not_lt_min _ hi)
  have hle : ∀ᶠ k in atTop, f c k ≤ f i k := by
    rcases hci.eq_or_lt with e | e
    · simp [e]
    exact hmono _ _ e
  refine ⟨i, ?_⟩
  filter_upwards [(tendsto_atTop_mono hn tendsto_id).eventually hle] with j hj
  exact hw i j ((hlt j).trans_le hj)

/-- If 𝔟 = ℵ₁ < cov(𝒩), every bounding scale with the eventually infinite sequences
adjoined is a γ-set. -/
public theorem gamma_of_small_scale (hb : CardinalCharacteristics.boundingNumber = ℵ₁)
    (hn : ℵ₁ < nullCoveringNumber)
    (hm : ∀ i, StrictMono (f i))
    (hmono : ∀ i k, i < k → ∀ᶠ n in atTop, f i n ≤ f k n)
    (hu : ∀ g : ℕ → ℕ, ∃ i, ∃ᶠ n in atTop, g n < f i n) :
    GerlitsNagy (space f) := by
  intro U hU
  obtain ⟨n, V, w, hV, hw⟩ := exists_trials hb hm hmono hu U hU
  let W (i : BoundingIndex) (m : ℕ) := w i (Nat.unpair m).1 (Nat.unpair m).2
  have hc : #(range W) < nullCoveringNumber :=
    (mk_range_le.trans_eq (cardinal_boundingIndex.trans hb)).trans_lt hn
  obtain ⟨z, hz, hd⟩ := exists_eventuallyDifferent_of_lt_nullCoveringNumber hc
  let u (j : ℕ) : Choice j (n j) := fun r => ⟨_, hz (Nat.pair j r)⟩
  refine ⟨fun j => V j (u j), fun j => hV j _, range_mem_gammaCovers_of_eventually _
    (fun j => (hU j).1.isOpen _ (hV j _))
    (fun j he => (hU j).1.not_univ (he ▸ hV j _)) ?_⟩
  intro x
  obtain ⟨i, hi⟩ := hw x
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hd _ (mem_range_self i))
  filter_upwards [hi, eventually_ge_atTop N] with j hj hj'
  refine hj (u j) fun r => ?_
  simpa only [u, W, Nat.unpair_pair] using hN (Nat.pair j r) (hj'.trans (Nat.left_le_pair _ _))

/-- **TBE-OP-2634**. The random model satisfies S₁(Γ,Γ) on all the indicated scale spaces. -/
public theorem op2634 (h : RandomSelection.RandomBounds) :
    SpmAndArxivSurveys.TsabanBScaleSpaceSatisfiesS1GammaGamma := by
  change selectionAt OpenProblems.boundingNumber
  rw [eq_bounding]
  intro f _ hm hmono hu U hU
  have hn : ℵ₁ < nullCoveringNumber := by
    rw [h.2.2, h.2.1]
    exact aleph_lt_aleph.mpr one_lt_two
  refine gamma_of_small_scale h.1 hn hm
    (fun i k hik => eventually_atTop.mpr (hmono i k hik)) ?_ U
    (fun j => ⟨(hU j).1, (hU j).2.isOmegaCover⟩)
  intro g
  obtain ⟨i, hi⟩ := hu g
  refine ⟨i, ?_⟩
  exact fun h => hi (eventually_atTop.mp (h.mono fun _ hn => not_lt.mp hn))

end

end TopologyByExample.OpenProblems.Resolved.RandomScale
