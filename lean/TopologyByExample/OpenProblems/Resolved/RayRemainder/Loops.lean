/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RayRemainder.Patterns
public import TopologyByExample.Theorems.TinyBundle047

/-!
# Approximating continua of weight at most ℵ₁ by loops

A sequence of loops approximates the continuum when the ranges in each finite
projection converge in both directions. On a countable set of coordinates this
is a diagonal argument. Given such a sequence on a reflecting set, one can
retain the old coordinates and copy suitable ones to approximate any finite
set of extra coordinates. Another diagonal argument handles countably many new
coordinates. Taking unions and extending in turn gives the sequence on ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.RayRemainder

variable {ι X : Type}

/-- The finite projections of the loops approximate those of the given space. -/
def Approximates (e : X → ι → I) (A : Set ι) (v : ℕ → ι → Loop) : Prop :=
  ∀ F : Finset ι, (F : Set ι) ⊆ A → ∀ ε : ℝ, 0 < ε →
    ∀ᶠ n in atTop, Approx F ε e (sample (v n))

/-- Agreement on all old coordinates. -/
def Preserves (A : Set ι) (u v : ℕ → ι → Loop) : Prop :=
  ∀ n, ∀ i ∈ A, v n i = u n i

private theorem diagonal {e : X → ι → I} {A B : Set ι} (hb : B.Countable)
    (u : ℕ → ι → Loop)
    (h : ∀ G : Finset ι, (G : Set ι) ⊆ B → ∀ ε : ℝ, 0 < ε →
      ∀ᶠ n in atTop, ∃ w : ι → Loop, (∀ i ∈ A, w i = u n i) ∧ Approx G ε e (sample w)) :
    ∃ v : ℕ → ι → Loop, Preserves A u v ∧ Approximates e B v := by
  classical
  let D := {F : Finset ι | (F : Set ι) ⊆ B}
  have hD : D.Countable := by
    refine Set.Countable.mono ?_ ((countable_ofPred_finite_subset hb).preimage Finset.coe_injective)
    exact fun F hF ↦ ⟨F.finite_toSet, hF⟩
  have : Countable D := hD.to_subtype
  have : Nonempty D := ⟨⟨∅, by simp [D]⟩⟩
  obtain ⟨r, hr⟩ := exists_surjective_nat D
  let G (k : ℕ) := (Finset.range k).biUnion fun i ↦ (r i).val
  have hg (k : ℕ) : (G k : Set ι) ⊆ B := by
    intro i hi
    obtain ⟨j, _, hj⟩ := Finset.mem_biUnion.mp hi
    exact (r j).property hj
  let P (n k : ℕ) := ∃ w : ι → Loop, (∀ i ∈ A, w i = u n i) ∧
    Approx (G k) (mesh k) e (sample w)
  let m (n : ℕ) := Nat.findGreatest (P n) n
  have hex (n : ℕ) : ∃ w : ι → Loop, (∀ i ∈ A, w i = u n i) ∧
      (P n (m n) → Approx (G (m n)) (mesh (m n)) e (sample w)) := by
    by_cases hp : P n (m n)
    · obtain ⟨w, hw, hA⟩ := hp
      exact ⟨w, hw, fun _ ↦ hA⟩
    · exact ⟨u n, fun _ _ ↦ rfl, fun h' ↦ (hp h').elim⟩
  choose v hv hv' using hex
  refine ⟨v, hv, fun F hf ε hε ↦ ?_⟩
  obtain ⟨i, hi⟩ := hr ⟨F, hf⟩
  obtain ⟨k, hk⟩ := eventually_atTop.1 (mesh_zero.eventually (gt_mem_nhds hε))
  let j := max k (i + 1)
  filter_upwards [eventually_ge_atTop j, h (G j) (hg j) (mesh j) (mesh_pos j)] with n hn hp
  have hp' : P n j := hp
  have hm : j ≤ m n := Nat.le_findGreatest hn hp'
  have hi' : i < m n := (le_max_right _ _).trans hm
  have hsub : F ⊆ G (m n) := by
    intro a ha
    exact Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr hi', by simpa only [hi]⟩
  exact (hv' n (Nat.findGreatest_spec hn hp')).mono hsub
    (le_of_lt (hk _ ((le_max_left _ _).trans hm)))

private theorem extend {e : X → ι → I} {A B : Set ι} (ha : Reflects e A)
    (hb : B.Countable) {u : ℕ → ι → Loop} (hu : Approximates e A u) :
    ∃ v : ℕ → ι → Loop, Preserves A u v ∧ Approximates e B v := by
  classical
  refine diagonal hb u fun G _ ε he ↦ ?_
  obtain ⟨ρ, hs, hsg, hp⟩ := ha.copy G (half_pos he)
  have hsub : (G.image ρ : Set ι) ⊆ A := by
    intro j hj
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hj
    exact hsg i hi
  filter_upwards [hu _ hsub (ε / 2) (half_pos he)] with n hn
  refine ⟨fun i ↦ u n (ρ i), fun i hi ↦ congrArg _ (hs i hi), ?_⟩
  have hq : Approx G (ε / 2) (fun x i ↦ e x (ρ i)) (sample fun i ↦ u n (ρ i)) := by
    constructor
    · intro x
      obtain ⟨t, ht⟩ := hn.1 x
      exact ⟨t, fun i hi ↦ ht _ (Finset.mem_image_of_mem _ hi)⟩
    · intro t
      obtain ⟨x, hx⟩ := hn.2 t
      exact ⟨x, fun i hi ↦ hx _ (Finset.mem_image_of_mem _ hi)⟩
  simpa only [add_halves] using hp.trans hq

private abbrev Stage (ι : Type) := Set ι × (ℕ → ι → Loop)

private def Good (e : X → ι → I) (p : Stage ι) : Prop :=
  p.1.Countable ∧ Reflects e p.1 ∧ Approximates e p.1 p.2

private def Below (p q : Stage ι) : Prop :=
  p.1 ⊆ q.1 ∧ Preserves p.1 p.2 q.2

private theorem amalgamate {β : Type} [LinearOrder β] [Nonempty β]
    {e : X → ι → I} (p : β → Stage ι) (hg : ∀ i, Good e (p i))
    (hm : ∀ i j, i ≤ j → Below (p i) (p j)) :
    Reflects e (⋃ i, (p i).1) ∧ ∃ v, Approximates e (⋃ i, (p i).1) v ∧
      ∀ i, Preserves (p i).1 (p i).2 v := by
  have hmono : Monotone fun i ↦ (p i).1 := fun i j h ↦ (hm i j h).1
  have hex (i : ι) : ∃ w : ℕ → Loop, ∀ j, i ∈ (p j).1 → ∀ n, w n = (p j).2 n i := by
    by_cases hi : ∃ j, i ∈ (p j).1
    · obtain ⟨j, hj⟩ := hi
      refine ⟨fun n ↦ (p j).2 n i, fun k hk n ↦ ?_⟩
      rcases le_total j k with hjk | hkj
      · exact ((hm j k hjk).2 n i hj).symm
      · exact (hm k j hkj).2 n i hk
    · exact ⟨fun _ ↦ Path.refl centre, fun j hj ↦ (hi ⟨j, hj⟩).elim⟩
  choose w hw using hex
  constructor
  · intro F hf
    obtain ⟨j, hj⟩ := hmono.directed_le.exists_mem_subset_of_finset_subset_biUnion hf
    exact ((hg j).2.1 F hj).trans (subset_iUnion (fun i ↦ (p i).1) j)
  · refine ⟨fun n i ↦ w i n, ?_, fun j n i hi ↦ hw i j hi n⟩
    intro F hf ε he
    obtain ⟨j, hj⟩ := hmono.directed_le.exists_mem_subset_of_finset_subset_biUnion hf
    filter_upwards [(hg j).2.2 F hj ε he] with n hn
    have hk (x : X) (t : I) (h : Near F ε (e x) (sample ((p j).2 n) t)) :
        Near F ε (e x) (sample (fun i ↦ w i n) t) := by
      intro i hi
      dsimp only [sample]
      rw [hw i j (hj hi) n]
      exact h i hi
    exact ⟨fun x ↦ (hn.1 x).imp fun t ↦ hk x t, fun t ↦ (hn.2 t).imp fun x ↦ hk x t⟩

variable [TopologicalSpace X] [CompactSpace X] [ConnectedSpace X]

private theorem initial {e : X → ι → I} (he : Continuous e) (x : X)
    (hx : ∀ i, e x i = centre) (i : ι) : ∃ p : Stage ι, Good e p ∧ i ∈ p.1 := by
  obtain ⟨A, ha, hi, hr⟩ := reflecting_hull e (countable_singleton i)
  obtain ⟨v, _, hv⟩ := diagonal (A := ∅) ha (fun _ _ ↦ Path.refl centre)
    (e := e) (fun F _ _ hε ↦ by
      obtain ⟨w, hw⟩ := finite_loop he x hx F hε
      exact Eventually.of_forall fun _ ↦ ⟨w, by simp, hw⟩)
  exact ⟨⟨A, v⟩, ⟨ha, hr, hv⟩, hi (mem_singleton i)⟩

private theorem step {e : X → OmegaOne → I} (he : Continuous e) (x : X)
    (hx : ∀ i, e x i = centre) (a : OmegaOne) (old : Iio a → Stage OmegaOne) :
    ∃ q : Stage OmegaOne, (∀ i, Good e (old i)) →
      (∀ i j, i ≤ j → Below (old i) (old j)) →
      Good e q ∧ a ∈ q.1 ∧ ∀ i, Below (old i) q := by
  by_cases h : (∀ i, Good e (old i)) ∧ ∀ i j, i ≤ j → Below (old i) (old j)
  · cases isEmpty_or_nonempty (Iio a) with
    | inl h' =>
      obtain ⟨q, hq, ha⟩ := initial he x hx a
      exact ⟨q, fun _ _ ↦ ⟨hq, ha, fun i ↦ isEmptyElim i⟩⟩
    | inr h' =>
      have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
      obtain ⟨hr, u, hu, hpres⟩ := amalgamate old h.1 h.2
      obtain ⟨A, ha, has, hA⟩ := reflecting_hull e
        ((countable_iUnion fun i ↦ (h.1 i).1).insert a)
      obtain ⟨v, hv, hgood⟩ := extend hr ha hu
      refine ⟨⟨A, v⟩, fun _ _ ↦ ⟨⟨ha, hA, hgood⟩, has (mem_insert _ _), ?_⟩⟩
      intro i
      refine ⟨fun j hj ↦ has (.inr (mem_iUnion.mpr ⟨i, hj⟩)), fun n j hj ↦ ?_⟩
      exact (hv n j (mem_iUnion.mpr ⟨i, hj⟩)).trans (hpres i n j hj)
  · exact ⟨⟨∅, fun _ _ ↦ Path.refl centre⟩, fun hg hm ↦ (h ⟨hg, hm⟩).elim⟩

/-- Every continuum in the cube on ℵ₁ coordinates that contains the centre
is approximated on finite projections by loops at the centre. -/
theorem exists_loops {e : X → OmegaOne → I} (he : Continuous e) (x : X)
    (hx : ∀ i, e x i = centre) : ∃ v, Approximates e univ v := by
  classical
  choose g hg using step he x hx
  let p : OmegaOne → Stage OmegaOne :=
    wellFounded_lt.fix fun a old ↦ g a (fun i ↦ old i.val i.property)
  have hp (a : OmegaOne) : Good e (p a) ∧ a ∈ (p a).1 ∧ ∀ b < a, Below (p b) (p a) := by
    induction a using
        (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction with
    | h a ih =>
      have hm (i j : Iio a) (hij : i ≤ j) : Below (p i.val) (p j.val) := by
        rcases eq_or_lt_of_le hij with rfl | hlt
        · exact ⟨Subset.rfl, fun _ _ _ ↦ rfl⟩
        · exact (ih j.val j.property).2.2 i.val hlt
      have heq : p a = g a (fun i ↦ p i.val) := by
        unfold p
        rw [WellFounded.fix_eq]
      have hq := hg a (fun i ↦ p i.val) (fun i ↦ (ih i.val i.property).1) hm
      rw [heq]
      exact ⟨hq.1, hq.2.1, fun b hb ↦ hq.2.2 ⟨b, hb⟩⟩
  have hm (i j : OmegaOne) (hij : i ≤ j) : Below (p i) (p j) := by
    rcases eq_or_lt_of_le hij with rfl | hlt
    · exact ⟨Subset.rfl, fun _ _ _ ↦ rfl⟩
    · exact (hp j).2.2 i hlt
  obtain ⟨_, v, hv, _⟩ := amalgamate p (fun i ↦ (hp i).1) hm
  have hu : (⋃ i, (p i).1) = univ :=
    eq_univ_of_forall fun i ↦ mem_iUnion.mpr ⟨i, (hp i).2.1⟩
  exact ⟨v, hu ▸ hv⟩

end TopologyByExample.OpenProblems.Resolved.RayRemainder
