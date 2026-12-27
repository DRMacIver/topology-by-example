/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSelection
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.BorelSelectionDelta
import TopologyByExample.Theorems.CpFanIndexed
import TopologyByExample.Theorems.OmegaLindelofPowers
import all TopologyByExample.Theorems.CoverGames

/-!
# Rothberger selection in metacompact δ-spaces

Coverability by one choice from each of finitely many point-finite covers is
determined by testing finite subsets. The finite-test lemma gives Rothberger
selection in a metacompact δ-space. A regular δ-space has this property in
every finite power and hence has the ω-Rothberger property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

open CoverGames

variable {X : Type*}

private def BlockSelection (V : ℕ → Set (Set X)) (I : Finset ℕ) (S : Set X) : Prop :=
  ∃ f : ∀ i, V i, ∀ x ∈ S, ∃ i ∈ I, x ∈ (f i).val

/-- To cover a set with one member from each of finitely many point-finite
covers, it suffices to be able to do so on every finite subset. -/
private theorem blockSelection_of_finite (V : ℕ → Set (Set X))
    (hf : ∀ i x, {v : V i | x ∈ v.val}.Finite) (I : Finset ℕ) (S : Set X)
    (h : ∀ T : Set X, T.Finite → T ⊆ S → BlockSelection V I T) :
    BlockSelection V I S := by
  classical
  induction I using Finset.strongInductionOn generalizing S with
  | _ I ih =>
    rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact h _ finite_empty subset_rfl
    by_contra hn
    have bad (i : ℕ) (hi : i ∈ I) (v : V i) (_ : x ∈ v.val) :
        ∃ T : Set X, T.Finite ∧ T ⊆ S \ v.val ∧ ¬BlockSelection V (I.erase i) T := by
      by_contra! hh
      obtain ⟨g, hg⟩ := ih _ (Finset.erase_ssubset hi) (S \ v.val) hh
      refine hn ⟨Function.update g i v, fun y hy ↦ ?_⟩
      by_cases hv : y ∈ v.val
      · exact ⟨i, hi, by simpa using hv⟩
      obtain ⟨j, hj, hyj⟩ := hg y ⟨hy, hv⟩
      obtain ⟨hne, hI⟩ := Finset.mem_erase.mp hj
      exact ⟨j, hI, by simpa [hne] using hyj⟩
    choose! T hT hsub hbad using bad
    let A := ⋃ i ∈ (I : Set ℕ), ⋃ v ∈ {v : V i | x ∈ v.val}, T i v
    have hA : A.Finite := I.finite_toSet.biUnion fun i hi ↦
      (hf i x).biUnion fun v hv ↦ hT i hi v hv
    have hs : A ⊆ S := iUnion₂_subset fun i hi ↦
      iUnion₂_subset fun v hv ↦ (hsub i hi v hv).trans sdiff_subset
    obtain ⟨f, hcov⟩ := h _ (hA.insert x) (insert_subset hx hs)
    obtain ⟨i, hi, hv⟩ := hcov x (mem_insert _ _)
    refine hbad i hi (f i) hv ⟨f, fun y hy ↦ ?_⟩
    have hyA : y ∈ A := mem_iUnion₂.mpr ⟨i, hi, mem_iUnion₂.mpr ⟨_, hv, hy⟩⟩
    obtain ⟨j, hj, hyj⟩ := hcov y (mem_insert_of_mem _ hyA)
    exact ⟨j, Finset.mem_erase.mpr ⟨fun he ↦
      (hsub i hi (f i) hv hy).2 (he ▸ hyj), hj⟩, hyj⟩

variable [TopologicalSpace X]

private theorem select_point_finite [Nonempty X] (h : GerlitsNagyDelta X)
    (V : ℕ → Set (Set X)) (ho : ∀ n U, U ∈ V n → IsOpen U)
    (hc : ∀ n, ⋃₀ V n = univ) (hf : ∀ n x, {v : V n | x ∈ v.val}.Finite) :
    ∃ f : ∀ i, V i, ∀ x, ∃ i, x ∈ (f i).val := by
  classical
  let W (n i : ℕ) := V (Nat.pair n i)
  let P (n : ℕ) := BlockSelection (W n) (Finset.range n)
  have covers (n i : ℕ) (x : X) : ∃ v : W n i, x ∈ v.val := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp ((hc (Nat.pair n i)).symm ▸ mem_univ x :
      x ∈ ⋃₀ V (Nat.pair n i))
    exact ⟨⟨U, hu⟩, hx⟩
  choose g hg using covers
  let a := Classical.arbitrary X
  have he (n) : P n ∅ := ⟨fun i ↦ g n i a, by simp⟩
  have ht (n S) : P n S ↔ ∀ F : Finset X, (F : Set X) ⊆ S → P n F := by
    refine ⟨?_, fun hS ↦ blockSelection_of_finite _ (fun i ↦ hf _) _ _ ?_⟩
    · rintro ⟨f, hF⟩ F hs
      exact ⟨f, fun x hx ↦ hF x (hs hx)⟩
    intro T hT hs
    simpa only [Finite.coe_toFinset] using hS hT.toFinset (by
      simpa only [Finite.coe_toFinset] using hs)
  have hp (F : Finset X) : ∃ U : Set X, IsOpen U ∧ (F : Set X) ⊆ U ∧ ∃ n, P n U := by
    let t (i : ℕ) := if hi : i < F.card then (F.equivFin.symm ⟨i, hi⟩).val else a
    let f (i : ℕ) := g F.card i (t i)
    refine ⟨⋃ i ∈ Finset.range F.card, (f i).val,
      isOpen_biUnion fun i _ ↦ ho _ _ (f i).property, ?_,
      F.card, f, fun _ hx ↦ by
      obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp hx
      exact ⟨i, hi, hy⟩⟩
    intro x hx
    let j := F.equivFin ⟨x, hx⟩
    refine mem_iUnion₂.mpr ⟨j.val, Finset.mem_range.mpr j.isLt, ?_⟩
    have ht : t j.val = x := by simp [t, j.isLt, j]
    exact ht ▸ (show t j.val ∈ (f j.val).val from hg _ _ _)
  obtain ⟨A, hA, hall⟩ := h.cover_of_finite_tests P he ht hp
  choose f hm using hA
  let q (i : ℕ) := (f i.unpair.1 i.unpair.2).val
  have hq (i) : q i ∈ V i := by
    simpa only [W, Nat.pair_unpair] using (f i.unpair.1 i.unpair.2).property
  refine ⟨fun i ↦ ⟨q i, hq i⟩, fun x ↦ ?_⟩
  obtain ⟨n, hx⟩ := iUnion_eq_univ_iff.mp hall x
  obtain ⟨i, _, hi⟩ := hm n x hx
  refine ⟨Nat.pair n i, ?_⟩
  change x ∈ q _
  unfold q
  rw [Nat.unpair_pair]
  exact hi

/-- Point-finite refinements suffice for Rothberger selection in a δ-space. -/
theorem GerlitsNagyDelta.rothberger (h : GerlitsNagyDelta X) (hm : MetacompactSpace X) :
    Wins .point .one .sequence X := by
  classical
  apply Wins.of_selections
  intro U hu
  rcases isEmpty_or_nonempty X with he | he
  · choose f hf using fun n ↦ (hu n).1
    exact ⟨fun n ↦ {f n}, fun n ↦ ⟨singleton_subset_iff.mpr (hf n), _, rfl⟩, by
      rintro _ ⟨x, rfl⟩
      exact (he.false x).elim⟩
  have hc (n) : ⋃₀ U n = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨A, ha, hx⟩ := (hu n).2.2.2 {x} ⟨x, rfl⟩
    exact mem_sUnion.mpr ⟨A, ha, hx rfl⟩
  choose V ho hv hf hs using fun n ↦ hm.pointFinite_refinement _ (hu n).2.1 (hc n)
  obtain ⟨f, hF⟩ := select_point_finite h V ho hv hf
  choose g hg hsub using fun n ↦ hs n _ (f n).property
  refine ⟨fun n ↦ {g n}, fun n ↦ ⟨singleton_subset_iff.mpr (hg n), _, rfl⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨i, hi⟩ := hF x
  exact ⟨_, mem_iUnion.mpr ⟨i, rfl⟩, singleton_subset_iff.mpr (hsub i hi)⟩

private theorem indexed_rothberger (h : Wins .point .one .sequence X)
    {ι : ℕ → Type*} (V : ∀ n, ι n → Set X) (hi : ∀ n, Nonempty (ι n))
    (ho : ∀ n i, IsOpen (V n i)) (hc : ∀ n x, ∃ i, x ∈ V n i) :
    ∃ f : ∀ n, ι n, ∀ x, ∃ n, x ∈ V n (f n) := by
  have hl (n) : Legal .point (range (V n)) := by
    have := hi n
    refine ⟨range_nonempty _, forall_mem_range.mpr (ho n), fun e ↦ (e rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨i, hx⟩ := hc n x
    exact ⟨_, mem_range_self i, singleton_subset_iff.mpr hx⟩
  obtain ⟨G, _, hg⟩ := h.out
  obtain ⟨hs, hw⟩ := hg _ hl
  choose A ha using fun n ↦ (show ∃ U, G (fun m ↦ range (V m)) n = {U} from (hs n).2)
  choose f hf using fun n ↦ (hs n).1 ((ha n).symm ▸ mem_singleton _)
  refine ⟨f, fun x ↦ ?_⟩
  obtain ⟨U, hu, hx⟩ := hw {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  rw [ha, mem_singleton_iff] at hn
  exact ⟨n, by rw [hf, ← hn]; exact hx rfl⟩

/-- Applying Rothberger selection in each finite power, on separate infinite
subsequences, gives ω-Rothberger selection. -/
private theorem omegaRothberger_of_finite_powers
    (h : ∀ n : ℕ, Wins .point .one .sequence (Fin n → X)) : Wins .omega .one .sequence X := by
  classical
  apply Wins.of_selections
  intro U hu
  let V (k n : ℕ) (i : U (Nat.pair k n)) := univ.pi fun _ : Fin k ↦ i.val
  have hi (k n) : Nonempty (U (Nat.pair k n)) := (hu _).1.to_subtype
  have ho (k n) (i : U (Nat.pair k n)) : IsOpen (V k n i) :=
    isOpen_set_pi finite_univ fun _ _ ↦ (hu _).2.1 _ i.property
  have hc (k n) (t : Fin k → X) : ∃ i, t ∈ V k n i := by
    obtain ⟨A, ha, ht⟩ := (hu (Nat.pair k n)).2.2.2 _ (finite_range t)
    exact ⟨⟨A, ha⟩, fun i _ ↦ ht (mem_range_self i)⟩
  choose f hf using fun k ↦ indexed_rothberger (h k) (V k) (hi k) (ho k) (hc k)
  let q (i : ℕ) := (f i.unpair.1 i.unpair.2).val
  have hq (i) : q i ∈ U i := by
    simpa only [Nat.pair_unpair] using (f i.unpair.1 i.unpair.2).property
  refine ⟨fun n ↦ {q n}, fun n ↦ ⟨singleton_subset_iff.mpr (hq n), _, rfl⟩, ?_⟩
  intro S hs
  change S.Finite at hs
  let F := hs.toFinset
  let t : Fin F.card → X := fun i ↦ F.equivFin.symm i
  obtain ⟨n, hn⟩ := hf F.card t
  refine ⟨q (Nat.pair F.card n), mem_iUnion.mpr ⟨_, rfl⟩, ?_⟩
  unfold q
  rw [Nat.unpair_pair]
  intro x hx
  simpa only [t, Equiv.symm_apply_apply] using
    hn (F.equivFin ⟨x, hs.mem_toFinset.mpr hx⟩) trivial

/-- A regular δ-space has the ω-Rothberger property. -/
theorem GerlitsNagyDelta.omegaRothberger (h : GerlitsNagyDelta X) (hr : RegularSpace X) :
    Wins .omega .one .sequence X := by
  apply omegaRothberger_of_finite_powers
  intro n
  have := h.omegaLindelof.lindelof_pi (Fin n)
  have := paracompactSpace_of_regularSpace_of_lindelofSpace (X := Fin n → X)
  exact (h.pi (Fin n)).rothberger inferInstance

end TopologyByExample.SelectionPrinciples
