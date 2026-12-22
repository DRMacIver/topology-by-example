/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.MeagreCovering
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.PseudoIntersectionCompactness
public import TopologyByExample.Theorems.TinyBundle053
import all TopologyByExample.Theorems.CohenAndRandomTopology
import all TopologyByExample.Theorems.CoverGames

/-!
# Two cardinal bounds for Rothberger spaces

Every Lindelöf space of size below 𝔭 is Rothberger. In the opposite direction, if 𝔟 is
the first uncountable cardinal, a scale concentrated on the finite subsets of ℕ gives
an uncountable Rothberger subspace of Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Filter Set TopologicalSpace

namespace TopologyByExample

open CardinalCharacteristics CohenAndRandomTopology CoverGames

/-- With fewer than 𝔭 requirements and countably many options per round, finite
satisfiability in each round gives a choice eventually satisfying each requirement. -/
theorem exists_diagonal_of_lt_pseudoIntersectionNumber {ι D : Type} [Countable D]
    (hc : #ι < pseudoIntersectionNumber) (P : ι → ℕ → D → Prop)
    (h : ∀ n (J : Finset ι), ∃ d, ∀ i ∈ J, P i n d) :
    ∃ g : ℕ → D, ∀ i, ∀ᶠ n in atTop, P i n (g n) := by
  choose u hu using fun n ↦ exists_eventually_of_lt_pseudoIntersectionNumber hc
    (fun i d ↦ P i n d) (h n)
  choose f hf using fun i n ↦ eventually_atTop.mp (hu n i)
  obtain ⟨b, hb⟩ := isEventuallyBounded_of_cardinal_lt
    (mk_range_le.trans_lt (hc.trans_le pseudoIntersectionNumber_le_boundingNumber) :
      #(range f) < boundingNumber)
  exact ⟨fun n ↦ u n (b n), fun i ↦
    (hb _ (mem_range_self i)).mono fun n hn ↦ hf i n (b n) hn⟩

/-- For fewer than 𝔭 functions, a single function agrees with each somewhere. -/
theorem exists_agreement_of_lt_pseudoIntersectionNumber {X : Type}
    (hc : #X < pseudoIntersectionNumber) (f : X → ℕ → ℕ) :
    ∃ g : ℕ → ℕ, ∀ x, ∃ n, g n = f x n := by
  classical
  let Word := Σ k : ℕ, Fin k → ℕ
  let P (x : X) (n : ℕ) (w : Word) := ∃ j : Fin w.1, w.2 j = f x (Nat.pair n j.val)
  have h (n) (J : Finset X) : ∃ w, ∀ x ∈ J, P x n w := by
    let e := Fintype.equivFin J
    refine ⟨⟨Fintype.card J, fun j ↦ f (e.symm j).val (Nat.pair n j.val)⟩, fun x hx ↦ ?_⟩
    exact ⟨e ⟨x, hx⟩, by simp⟩
  obtain ⟨w, hw⟩ := exists_diagonal_of_lt_pseudoIntersectionNumber hc P h
  let read (v : Word) (j : ℕ) := if hj : j < v.1 then v.2 ⟨j, hj⟩ else 0
  let g (m : ℕ) := read (w (Nat.unpair m).1) (Nat.unpair m).2
  refine ⟨g, fun x ↦ ?_⟩
  obtain ⟨n, j, hj⟩ := (hw x).exists
  refine ⟨Nat.pair n j.val, ?_⟩
  simp only [g, Nat.unpair_pair]
  simpa only [read, dite_eq_left j.isLt] using hj

/-- The pseudo-intersection number is bounded by the covering number of the meagre ideal. -/
theorem CardinalCharacteristics.pseudoIntersectionNumber_le_meagreCoveringNumber :
    pseudoIntersectionNumber ≤ meagreCoveringNumber := by
  by_contra! hlt
  have h : HasCommonMatch meagreCoveringNumber :=
    fun _ hi ↦ exists_agreement_of_lt_pseudoIntersectionNumber (hi.trans_lt hlt)
  exact lt_irrefl _ h.lt_meagreCoveringNumber

/-- Lindelöf spaces of size less than the pseudo-intersection number are Rothberger. -/
theorem rothberger_of_lt_pseudoIntersectionNumber {X : Type} [TopologicalSpace X]
    [LindelofSpace X] (hc : #X < pseudoIntersectionNumber) : Wins .point .one .sequence X :=
  lindelof_rothberger_of_mk_lt_meagreCoveringNumber (by
    rw [lift_id]
    exact hc.trans_le pseudoIntersectionNumber_le_meagreCoveringNumber)

/-- The coordinate covers of a Rothberger subspace of Baire space give a single
function meeting each of its members somewhere. -/
theorem exists_agreement_of_rothberger {A : Set (ℕ → ℕ)}
    (h : Wins .point .one .sequence A) : ∃ g : ℕ → ℕ, ∀ f ∈ A, ∃ n, g n = f n := by
  let U (n k : ℕ) := {f : A | f.val n = k}
  have hleg (n : ℕ) : Legal .point (range (U n)) := by
    refine ⟨range_nonempty _, ?_, fun hn ↦ (hn rfl).elim, ?_⟩
    · rintro _ ⟨k, rfl⟩
      have hu : Continuous (fun x : A ↦ x.val n) := (continuous_apply n).comp continuous_subtypeVal
      exact (isOpen_discrete ({k} : Set ℕ)).preimage hu
    rintro _ ⟨f, rfl⟩
    exact ⟨_, mem_range_self (f := U n) (f.val n), singleton_subset_iff.mpr rfl⟩
  obtain ⟨F, -, hF⟩ := h.out
  obtain ⟨hs, hc⟩ := hF _ hleg
  have pick (n : ℕ) : ∃ k, F (fun n ↦ range (U n)) n = {U n k} := by
    obtain ⟨W, hw⟩ := (hs n).2
    have hmem := (hs n).1 (hw.symm ▸ mem_singleton W)
    obtain ⟨k, rfl⟩ := hmem
    exact ⟨k, hw⟩
  choose g hg using pick
  refine ⟨g, fun f hf ↦ ?_⟩
  let x : A := ⟨f, hf⟩
  obtain ⟨V, hV, hx⟩ := hc {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hV
  rw [hg n, mem_singleton_iff] at hn
  subst V
  exact ⟨n, (show f n = g n from hx (mem_singleton _)).symm⟩

/-- The covering number of the meagre ideal is attained by a non-Rothberger
subspace of Baire space. -/
theorem exists_not_rothberger_at_meagreCoveringNumber :
    ∃ A : Set (ℕ → ℕ), #A = meagreCoveringNumber ∧ ¬Wins .point .one .sequence A := by
  by_contra! h
  have hm : HasCommonMatch meagreCoveringNumber := by
    intro I hi f
    have hr : Wins .point .one .sequence (range f) := by
      rcases (mk_range_le.trans hi : #(range f) ≤ _).lt_or_eq with hl | he
      · exact lindelof_rothberger_of_mk_lt_meagreCoveringNumber (by rwa [lift_id])
      exact h _ he
    obtain ⟨g, hg⟩ := exists_agreement_of_rothberger hr
    exact ⟨g, fun i ↦ hg _ (mem_range_self i)⟩
  exact lt_irrefl _ hm.lt_meagreCoveringNumber

namespace ScaleSets

/-- If every open neighbourhood of a nonempty countable core has countable complement,
one can cover the core and the remainder on separate sets of turns. -/
theorem ConcentratedOn.rothberger {A Q : Set (ℕ → Bool)} (h : ConcentratedOn A Q (aleph 1))
    (hc : Q.Countable) (hne : Q.Nonempty) (hsub : Q ⊆ A) :
    Wins .point .one .sequence A := by
  classical
  obtain ⟨q, hq⟩ := hc.exists_eq_range hne
  let a (n : ℕ) : A := ⟨q n, hsub (hq ▸ mem_range_self _)⟩
  have : Nonempty A := ⟨a 0⟩
  apply wins_rothberger_of_choices
  intro U hU
  choose f hf hm using fun n (x : A) ↦ CoverGames.pick x (U n) (hU n)
  let V := ⋃ n, f (2 * n) (a n)
  have ho : IsOpen V := isOpen_iUnion fun n ↦ (hU _).2.1 _ (hf _ _)
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp ho
  have hqw : Q ⊆ W := by
    intro x hx
    obtain ⟨n, rfl⟩ := hq ▸ hx
    have hm' : a n ∈ V := mem_iUnion.mpr ⟨n, hm _ _⟩
    rw [← he] at hm'
    exact hm'
  have hr : (A \ W).Countable := le_aleph0_iff_set_countable.mp (le_of_not_gt fun hlt ↦
    (h W hw hqw).not_ge (aleph_one_le_iff.mpr hlt))
  have hrem : (Vᶜ : Set A).Countable := by
    apply (hr.preimage Subtype.val_injective).mono
    intro x hx
    exact ⟨x.property, fun hxw ↦ hx (he ▸ hxw)⟩
  obtain ⟨b, hb⟩ := countable_iff_exists_subset_range.mp hrem
  refine ⟨fun n ↦ f n (if n % 2 = 0 then a (n / 2) else b (n / 2)), fun n ↦ hf n _, fun x ↦ ?_⟩
  by_cases hx : x ∈ V
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact ⟨2 * n, by simpa using hn⟩
  obtain ⟨n, rfl⟩ := hb hx
  refine ⟨2 * n + 1, ?_⟩
  simp only [show (2 * n + 1) % 2 ≠ 0 by omega, ite_false, show (2 * n + 1) / 2 = n by omega]
  exact hm _ _

/-- A bounding scale together with all finite supports gives an uncountable
Rothberger subspace of Cantor space when 𝔟 = ℵ₁. -/
theorem exists_rothberger_of_boundingNumber_eq (hb : boundingNumber = aleph 1) :
    ∃ A : Set (ℕ → Bool), #A = aleph 1 ∧ Wins .point .one .sequence A := by
  obtain ⟨f, hf, hi, hu⟩ := exists_bounding_scale
  have h := concentrated_withFiniteSupport f hf hi hu
  rw [hb] at h
  have he : finiteSupport.Nonempty := by
    refine ⟨fun _ ↦ false, ?_⟩
    change (support (fun _ ↦ false)).Finite
    simp [support]
  exact ⟨_, (cardinal_withFiniteSupport f hf hi).trans hb,
    h.rothberger countable_finiteSupport he (finiteSupport_subset_withFiniteSupport f)⟩

end ScaleSets

end TopologyByExample
