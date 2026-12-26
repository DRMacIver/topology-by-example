/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle006
public import TopologyByExample.Theorems.TsabanSelection.IntervalEscape

/-!
# A filter comparison scale from a dominating family

When the comparison sets for every finite pattern have infinite intersection, one can add
a new function meeting all the earlier comparisons on infinitely many of these coordinates.
This yields a filter along which the new functions form an increasing cofinal sequence.
The complementary enumerations can be arranged to escape specified bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Cardinal

namespace TopologyByExample.CardinalCharacteristics

namespace FilterScale

open ScaleSets

/-- Fewer than 𝔡 functions can all be beaten infinitely often on prescribed infinite sets.
The same conclusion holds if a constraint on a finite set is simply disregarded. -/
theorem exists_escape {I : Type} (hI : #I < dominatingNumber) (P : I → ℕ → Prop)
    (g : I → ℕ → ℕ) :
    ∃ f : ℕ → ℕ, StrictMono f ∧ ∀ i, (∃ᶠ n in atTop, P i n) →
      ∃ᶠ n in atTop, P i n ∧ g i n < f n := by
  let A := {i | ∃ᶠ n in atTop, P i n}
  choose u hu hp using fun (i : A) k ↦ frequently_atTop.mp i.property k
  obtain ⟨v, hv⟩ := exists_not_dominated_of_cardinal_lt
    (F := range fun i : A ↦ g i.val ∘ u i)
    (mk_range_le.trans_lt ((mk_set_le A).trans_lt hI))
  obtain ⟨f, hf, hle⟩ := exists_strictMono_majorant v
  refine ⟨f, hf, fun i hi ↦ frequently_atTop.mpr fun k ↦ ?_⟩
  let a : A := ⟨i, hi⟩
  have he : ∃ n ≥ k, g i (u a n) < v n := by
    by_contra! hn
    exact hv _ (mem_range_self a) (eventually_atTop.mpr ⟨k, hn⟩)
  obtain ⟨n, hn, hnv⟩ := he
  exact ⟨u a n, hn.trans (hu a n), hp a n,
    hnv.trans_le ((hle n).trans (hf.monotone (hu a n)))⟩

private def comparisons {I : Type} [LinearOrder I] (d f : I → ℕ → ℕ) (S : Finset I)
    (n : ℕ) : Prop :=
  ∀ i ∈ S, ∀ j ∈ S, i < j → max (f i n) (d i n) < f j n

private theorem common_phase {I : Type} (P : Finset I → ℕ → Fin 3 → Prop)
    (hm : ∀ S T, S ⊆ T → ∀ n r, P T n r → P S n r)
    (hp : ∀ S, ∃ᶠ n in atTop, ∃ r, P S n r) :
    ∃ r, ∀ S, ∃ᶠ n in atTop, P S n r := by
  classical
  by_contra hc
  choose S hs using fun r ↦ not_forall.mp (not_exists.mp hc r)
  have he (r) : ∀ᶠ n in atTop, ¬P (S r) n r := not_frequently.mp (hs r)
  obtain ⟨n, ⟨r, h⟩, hn⟩ := ((hp (Finset.univ.biUnion S)).and_eventually
    (eventually_all.mpr he)).exists
  exact hn r (hm _ _ (fun _ h ↦ Finset.mem_biUnion.mpr ⟨r, Finset.mem_univ r, h⟩) n r h)

private theorem extend (d : DominatingIndex → ℕ → ℕ) (a : DominatingIndex)
    (u : Iio a → ℕ → ℕ) :
    ∃ f : ℕ → ℕ, StrictMono f ∧
      ((∀ S, ∃ᶠ n in atTop, comparisons (d ∘ Subtype.val) u S n) →
        ComplementEscapes f (d a)) ∧
      ∀ S : Finset (Iio a),
      (∃ᶠ n in atTop, comparisons (d ∘ Subtype.val) u S n) →
      ∃ᶠ n in atTop, comparisons (d ∘ Subtype.val) u S n ∧
        ∀ i ∈ S, max (u i n) (d i.val n) < f n := by
  have hS := SelectionPrinciples.mk_finset_lt_of_aleph0_lt aleph0_lt_dominatingNumber
    (cardinal_initial_dominatingIndex a)
  obtain ⟨f, hf, h⟩ := exists_escape hS (comparisons (d ∘ Subtype.val) u)
    (fun S n ↦ S.sup fun i ↦ max (u i n) (d i.val n))
  have hh (S : Finset (Iio a))
      (hs : ∃ᶠ n in atTop, comparisons (d ∘ Subtype.val) u S n) :
      ∃ᶠ n in atTop, comparisons (d ∘ Subtype.val) u S n ∧
        ∀ i ∈ S, max (u i n) (d i.val n) < f n := by
    refine (h S hs).mono fun n hn ↦ ⟨hn.1, fun i hi ↦ ?_⟩
    exact lt_of_le_of_lt (Finset.le_sup (f := fun i ↦ max (u i n) (d i.val n)) hi) hn.2
  by_cases hc : ∀ S, ∃ᶠ n in atTop, comparisons (d ∘ Subtype.val) u S n
  · obtain ⟨s, hsm, hsl⟩ := exists_strictMono_majorant (fun n ↦ max (d a n) (f n))
    obtain ⟨v, hv, he, hp⟩ := ComplementEscape.three_phases (d := d a)
      hsm (fun n ↦ (le_max_left _ _).trans (hsl n))
    let P (S : Finset (Iio a)) (n : ℕ) (r : Fin 3) :=
      comparisons (d ∘ Subtype.val) u S n ∧ ∀ i ∈ S, max (u i n) (d i.val n) < v r n
    have hm (S T) (hst : S ⊆ T) (n r) (h : P T n r) : P S n r :=
      ⟨fun i hi j hj ↦ h.1 i (hst hi) j (hst hj), fun i hi ↦ h.2 i (hst hi)⟩
    have ha (S) : ∃ᶠ n in atTop, ∃ r, P S n r := by
      refine (hh S (hc S)).mono fun n hn ↦ ?_
      obtain ⟨r, hr⟩ := hp n
      exact ⟨r, hn.1, fun i hi ↦ (hn.2 i hi).trans_le
        ((le_max_right _ _).trans ((hsl n).trans hr.le))⟩
    obtain ⟨r, hr⟩ := common_phase P hm ha
    exact ⟨v r, hv r, fun _ ↦ he r, fun S _ ↦ hr S⟩
  · exact ⟨f, hf, fun h ↦ (hc h).elim, hh⟩

private noncomputable def family (d : DominatingIndex → ℕ → ℕ) :
    DominatingIndex → ℕ → ℕ :=
  wellFounded_lt.fix fun a old ↦ (extend d a (fun i ↦ old i.val i.property)).choose

private theorem family_eq (d : DominatingIndex → ℕ → ℕ) (a : DominatingIndex) :
    family d a = (extend d a (family d ∘ Subtype.val)).choose := by
  rw [family, WellFounded.fix_eq]

private theorem frequent (d : DominatingIndex → ℕ → ℕ) (S : Finset DominatingIndex) :
    ∃ᶠ n in atTop, comparisons d (family d) S n := by
  classical
  induction S using Finset.induction_on_max with
  | empty => exact (Eventually.of_forall fun n i hi ↦ (Finset.notMem_empty i hi).elim).frequently
  | insert a S ha ih =>
    let T : Finset (Iio a) := S.subtype (· ∈ Iio a)
    have ht (n) : comparisons (d ∘ Subtype.val) (family d ∘ Subtype.val) T n ↔
        comparisons d (family d) S n := by
      constructor
      · intro h i hi j hj hij
        exact h ⟨i, ha i hi⟩ (Finset.mem_subtype.mpr hi)
          ⟨j, ha j hj⟩ (Finset.mem_subtype.mpr hj) hij
      · intro h i hi j hj hij
        exact h _ (Finset.mem_subtype.mp hi) _ (Finset.mem_subtype.mp hj) hij
    have he := (extend d a (family d ∘ Subtype.val)).choose_spec.2.2 T
      (ih.mono fun n hn ↦ (ht n).mpr hn)
    rw [← family_eq] at he
    refine he.mono fun n hn i hi j hj hij ↦ ?_
    have hi' : i ∈ S := (Finset.mem_insert.mp hi).resolve_left fun hia ↦ by
      subst i
      rcases Finset.mem_insert.mp hj with rfl | hj'
      · exact lt_irrefl _ hij
      · exact hij.not_ge (ha j hj').le
    rcases Finset.mem_insert.mp hj with rfl | hj'
    · exact hn.2 ⟨i, ha i hi'⟩ (Finset.mem_subtype.mpr hi')
    · exact (ht n).mp hn.1 i hi' j hj' hij

/-- For any sequence of targets indexed by 𝔡, a free filter supports a strictly
increasing sequence of functions, each beating every earlier target along the filter.
At each stage the complementary enumeration also escapes the corresponding target. -/
theorem exists_comparison_filter (d : DominatingIndex → ℕ → ℕ) :
    ∃ (L : Filter ℕ) (f : DominatingIndex → ℕ → ℕ), NeBot L ∧ L ≤ atTop ∧
      (∀ a, StrictMono (f a)) ∧
      (∀ a b, a < b → ∀ᶠ n in L, max (f a n) (d a n) < f b n) ∧
      ∀ a, ComplementEscapes (f a) (d a) := by
  classical
  let C := comparisons d (family d)
  let L : Filter ℕ := {
    sets := {A | ∃ S, ∀ᶠ n in atTop, C S n → n ∈ A}
    univ_sets := ⟨∅, Eventually.of_forall fun _ _ ↦ trivial⟩
    sets_of_superset := by
      rintro A B ⟨S, hs⟩ h
      exact ⟨S, hs.mono fun _ hn hc ↦ h (hn hc)⟩
    inter_sets := by
      rintro A B ⟨S, hs⟩ ⟨T, ht⟩
      refine ⟨S ∪ T, ?_⟩
      filter_upwards [hs, ht] with n ha hb hc
      exact ⟨ha fun i hi j hj ↦ hc i (Finset.mem_union_left _ hi) j (Finset.mem_union_left _ hj),
        hb fun i hi j hj ↦ hc i (Finset.mem_union_right _ hi) j (Finset.mem_union_right _ hj)⟩ }
  refine ⟨L, family d, ?_, ?_, ?_, ?_, ?_⟩
  · apply forall_mem_nonempty_iff_neBot.mp
    rintro A ⟨S, hs⟩
    obtain ⟨n, hn, he⟩ := ((frequent d S).and_eventually hs).exists
    exact ⟨n, he hn⟩
  · intro A ha
    exact ⟨∅, (eventually_mem_set.mpr ha).mono fun _ hn _ ↦ hn⟩
  · intro a
    rw [family_eq]
    exact (extend _ _ _).choose_spec.1
  · intro a b hab
    exact ⟨{a, b}, Eventually.of_forall fun n hn ↦ hn a (by simp) b (by simp) hab⟩
  · intro a
    rw [family_eq]
    apply (extend _ _ _).choose_spec.2.1
    intro S
    refine (frequent d (S.image Subtype.val)).mono fun n hn i hi j hj hij ↦ ?_
    exact hn _ (Finset.mem_image_of_mem _ hi) _ (Finset.mem_image_of_mem _ hj) hij

end FilterScale

end TopologyByExample.CardinalCharacteristics
