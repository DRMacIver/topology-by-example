/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitSquare.Cones
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Tuples of fresh labels avoid nowhere dense sets

In the Cantor set choose a sequence indexed by ω₁ such that, for each dense
open set in any finite power, every tuple of distinct terms sufficiently far
along lies in it. Inserting a generic point into one coordinate preserves the
density of an open set in the remaining variables. The continuum hypothesis
allows the requirements on sections to be handled by countable steps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitSquare

/-- Fresh labels are generic in every finite power. -/
public structure Labels where
  /-- The exceptional labels, listed in order of construction. -/
  r : I → Z
  inj : Injective r
  dense : Dense (range r)ᶜ
  tail : ∀ (n : ℕ) (U : Set (Fin n → Z)), IsOpen U → Dense U →
    ∃ i : I, ∀ a : Fin n → I, Injective a → (∀ j, i ≤ a j) → r ∘ a ∈ U

private theorem generic_section {n : ℕ} (j : Fin n) {U : Set (Fin n → Z)}
    (hu : IsOpen U) (hd : Dense U) :
    ∀ᶠ z in residual Z, Dense {y : Fin n → Z | update y j z ∈ U} := by
  have hi (B : Set (Fin n → Z)) (hb : B ∈ countableBasis _) :
      ∀ᶠ z in residual Z, ∃ y ∈ B, update y j z ∈ U := by
    refine residual_of_dense_open (s := {z | ∃ y ∈ B, update y j z ∈ U}) ?_ ?_
    · refine isOpen_iff_mem_nhds.mpr ?_
      rintro z ⟨y, hy, hyu⟩
      have hc : Continuous fun u : Z ↦ update y j u := continuous_const.update j continuous_id
      exact mem_of_superset (hu.preimage hc |>.mem_nhds hyu) fun w hw ↦ ⟨y, hy, hw⟩
    refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
    obtain ⟨v, hv'⟩ := hn
    obtain ⟨b, hb'⟩ := nonempty_of_mem_countableBasis hb
    have ho : IsOpen {y : Fin n → Z | update y j (b j) ∈ B} :=
      (isOpen_of_mem_countableBasis hb).preimage (continuous_id.update j continuous_const)
    obtain ⟨y, ⟨hy, hy'⟩, hyu⟩ := hd.inter_open_nonempty _
      (ho.inter (hv.preimage (continuous_apply j)))
      ⟨update b j v, by simpa [mem_ofPred] using hb', by simpa using hv'⟩
    exact ⟨y j, hy', update y j (b j), hy, by simpa using hyu⟩
  filter_upwards [(eventually_countable_ball (countable_countableBasis _)).mpr hi] with z hz
  refine (isBasis_countableBasis _).dense_iff.mpr fun B hb _ ↦ ?_
  obtain ⟨y, hy, h⟩ := hz B hb
  exact ⟨y, hy, h⟩

private theorem avoid (x : Z) : ∀ᶠ z in residual Z, z ≠ x := by
  refine residual_of_dense_open isOpen_compl_singleton ?_
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨y, hy⟩ := hn
  obtain ⟨z, hz, he, _⟩ := direction_dense (hu.mem_nhds hy) isOpen_univ univ_nonempty
  by_cases hxy : y = x
  · exact ⟨z, hz, hxy ▸ he⟩
  exact ⟨y, hy, hxy⟩

open Cardinal in
private theorem enumerate (h : (𝔠 : Cardinal.{0}) = ℵ₁) (n : ℕ) :
    ∃ U : I → Set (Fin n → Z), (∀ i, IsOpen (U i)) ∧ ∀ V, IsOpen V → ∃ i, U i = V := by
  classical
  let B := countableBasis (Fin n → Z)
  have : Countable B := (countable_countableBasis _).to_subtype
  have hc : #(Set B) ≤ #I := by
    rw [mk_set, show #I = ℵ₁ by simp [I], ← h, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hc
  let U (i : I) := ⋃ s ∈ invFun e i, s.val
  refine ⟨U, fun i ↦ isOpen_biUnion fun s _ ↦ isOpen_of_mem_countableBasis s.property,
    fun V hv ↦ ⟨e {s | s.val ⊆ V}, ?_⟩⟩
  unfold U
  rw [leftInverse_invFun e.injective _]
  refine Subset.antisymm (iUnion₂_subset fun s hs ↦ hs) fun x hx ↦ ?_
  obtain ⟨s, hs, hxs, hsV⟩ := (isBasis_countableBasis _).exists_subset_of_mem_open hx hv
  exact mem_iUnion₂.mpr ⟨⟨s, hs⟩, hsV, hxs⟩

private def plug {i : I} {n : ℕ} (r : Iio i → Z) (a : Fin n → Option (Iio i))
    (y : Fin n → Z) (j : Fin n) := (a j).elim (y j) r

private theorem cont_plug {i : I} {n : ℕ} (r : Iio i → Z) (a : Fin n → Option (Iio i)) :
    Continuous (plug r a) := by
  refine continuous_pi fun j ↦ ?_
  cases h : a j with
  | none => simpa only [plug, h, Option.elim_none] using continuous_apply (A := fun _ ↦ Z) j
  | some k => simpa only [plug, h, Option.elim_some] using
      (continuous_const (X := Fin n → Z) (y := r k))

private abbrev Enumeration := (n : ℕ) → I → Set (Fin n → Z)

private def Requirement (U : Enumeration) (i : I) (r : Iio i → Z) (z : Z) :=
  z ∉ range (denseSeq Z) ∧ (∀ k, z ≠ r k) ∧
    ∀ (n : ℕ) (b : Iio i) (a : Fin n → Option (Iio i)) (j : Fin n),
    Dense (plug r a ⁻¹' U n b) → Dense {y : Fin n → Z | plug r a (update y j z) ∈ U n b}

private theorem stage (U : Enumeration) (hu : ∀ n i, IsOpen (U n i))
    (i : I) (r : Iio i → Z) : ∃ z, Requirement U i r z := by
  have h₁ : ∀ᶠ z in residual Z, ∀ n, z ≠ denseSeq Z n :=
    eventually_countable_forall.mpr fun _ ↦ avoid _
  have h₂ : ∀ᶠ z in residual Z, ∀ k, z ≠ r k :=
    eventually_countable_forall.mpr fun _ ↦ avoid _
  have h₃ : ∀ᶠ z in residual Z, ∀ (n : ℕ) (b : Iio i) (a : Fin n → Option (Iio i))
      (j : Fin n), Dense (plug r a ⁻¹' U n b) →
        Dense {y : Fin n → Z | plug r a (update y j z) ∈ U n b} := by
    refine eventually_countable_forall.mpr fun n ↦ eventually_countable_forall.mpr fun b ↦
      eventually_countable_forall.mpr fun a ↦ eventually_countable_forall.mpr fun j ↦ ?_
    by_cases h : Dense (plug r a ⁻¹' U n b)
    · exact (generic_section j ((hu n b).preimage (cont_plug r a)) h).mono fun _ h _ ↦ h
    exact Eventually.of_forall fun _ h' ↦ (h h').elim
  obtain ⟨z, h₁, h₂, h₃⟩ := (dense_of_mem_residual (h₁.and (h₂.and h₃))).nonempty
  exact ⟨z, fun ⟨n, hn⟩ ↦ h₁ n hn.symm, h₂, h₃⟩


private theorem tail_aux {U : Enumeration} {r : I → Z}
    (hr : ∀ i, Requirement U i (fun k ↦ r k) (r i))
    {n : ℕ} {b : I} {a : Fin n → I} (hi : Injective a) (ha : ∀ k, b < a k)
    (hd : Dense (U n b)) : r ∘ a ∈ U n b := by
  let fill (s : Finset (Fin n)) (y : Fin n → Z) (k : Fin n) :=
    if k ∈ s then r (a k) else y k
  have hs (s : Finset (Fin n)) : Dense (fill s ⁻¹' U n b) := by
    induction s using Finset.strongInductionOn with
    | _ s ih =>
    rcases s.eq_empty_or_nonempty with h | h
    · rw [h, show fill ∅ = id by ext; simp [fill]]
      exact hd
    obtain ⟨j, hj, hl⟩ := s.exists_max_image a h
    have hlt (k : Fin n) (hk : k ∈ s.erase j) : a k < a j := by
      obtain ⟨hk', hk⟩ := Finset.mem_erase.mp hk
      exact (hl _ hk).lt_of_ne (hi.ne hk')
    let p (k : Fin n) : Option (Iio (a j)) :=
      if h : k ∈ s.erase j then some ⟨a k, hlt k h⟩ else none
    let r' (k : Iio (a j)) := r k
    have he : plug r' p = fill (s.erase j) := by
      funext y k
      by_cases hk : k ∈ s.erase j <;> simp [plug, fill, p, hk, r', -Finset.mem_erase]
    have hu (y : Fin n → Z) : plug r' p (update y j (r (a j))) = fill s y := by
      rw [he]
      funext k
      by_cases hk : k = j
      · subst k
        simp [fill, hj]
      simp [fill, hk]
    have hp : Dense (plug r' p ⁻¹' U n b) := by
      rw [he]
      exact ih _ (Finset.erase_ssubset hj)
    have hsec : Dense {y | plug r' p (update y j (r (a j))) ∈ U n b} :=
      (hr (a j)).2.2 n ⟨b, ha j⟩ p j hp
    simp_rw [hu] at hsec
    exact hsec
  obtain ⟨y, hy⟩ := (hs Finset.univ).nonempty
  change fill Finset.univ y ∈ U n b at hy
  rwa [show fill Finset.univ y = r ∘ a by ext; simp [fill]] at hy

/-- Under CH the labels can be chosen simultaneously for all finite powers. -/
public theorem labels_exist (h : (Cardinal.continuum.{0}) = Cardinal.aleph 1) :
    Nonempty Labels := by
  classical
  choose U hu he using enumerate h
  choose next hn using stage U hu
  let r : I → Z := wellFounded_lt.fix fun i f ↦ next i fun k ↦ f k k.property
  have hr (i : I) : Requirement U i (fun k ↦ r k) (r i) := by
    have heq : r i = next i (fun k ↦ r k) := WellFounded.fix_eq _ _ _
    exact heq.symm ▸ hn i (fun k ↦ r k)
  refine ⟨⟨r, ?_, ?_, ?_⟩⟩
  · intro i j hij
    exact le_antisymm (not_lt.mp fun h ↦ (hr i).2.1 ⟨j, h⟩ hij)
      (not_lt.mp fun h ↦ (hr j).2.1 ⟨i, h⟩ hij.symm)
  · refine (denseRange_denseSeq Z).mono ?_
    rintro _ hd ⟨i, rfl⟩
    exact (hr i).1 hd
  intro n V hv hd
  obtain ⟨b, rfl⟩ := he n _ hv
  obtain ⟨c, hc⟩ := exists_gt b
  exact ⟨c, fun a hi ha ↦ tail_aux hr hi (fun k ↦ hc.trans_le (ha k)) hd⟩

end TopologyByExample.OpenProblems.Resolved.SplitSquare
