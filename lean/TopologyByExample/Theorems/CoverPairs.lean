/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import all TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# Finite sets in compact neighbourhoods and relative compactness

Given an ω-cover, finitely many members catch all sets of at most n points in
some open neighbourhood of any given compactum. The finite choice can also be
made on a subset relatively compact for covers of the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

private def Pick (s : Set X) : Prop :=
  ∀ V : X → Set X, (∀ x, IsOpen (V x)) → (∀ x, x ∈ V x) →
    ∃ I : Finset X, s ⊆ ⋃ i ∈ I, V i

private def Catches (n : ℕ) (V W : Set X) (F : Set (Set X)) : Prop :=
  ∀ t : Finset X, t.card ≤ n → (t : Set X) ⊆ W → ∃ u ∈ F, V ∪ (t : Set X) ⊆ u

private theorem catches {s : Set X} (h : Pick s) {U : Set (Set X)} (hu : Legal .omega U)
    (n : ℕ) (a : Set X) (ha : a.Finite) :
    ∃ V W : Set X, IsOpen V ∧ IsOpen W ∧ a ⊆ V ∧ s ⊆ W ∧
      ∃ F ⊆ U, F.Finite ∧ Catches n V W F := by
  classical
  induction n generalizing a with
  | zero =>
    obtain ⟨u, hm, hs⟩ := hu.2.2.2 a ha
    refine ⟨u, univ, hu.2.1 u hm, isOpen_univ, hs, subset_univ _, {u},
      singleton_subset_iff.mpr hm, finite_singleton _, fun t ht _ ↦ ⟨u, rfl, ?_⟩⟩
    rw [Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero ht), Finset.coe_empty, union_empty]
  | succ n ih =>
    choose V W hv hw hav hsw F hf hfin hcatch using
      fun x ↦ ih (insert x a) (ha.insert x)
    obtain ⟨I, hi⟩ := h V hv (fun x ↦ hav x (mem_insert _ _))
    let P := ⋂ i ∈ I, V i
    let Q := (⋃ i ∈ I, V i) ∩ (⋂ i ∈ I, W i)
    obtain ⟨u, hu', hau⟩ := hu.2.2.2 a ha
    refine ⟨u ∩ P, Q, (hu.2.1 u hu').inter (isOpen_biInter_finset fun i _ ↦ hv i),
      (isOpen_biUnion fun i _ ↦ hv i).inter (isOpen_biInter_finset fun i _ ↦ hw i),
      subset_inter hau (subset_iInter₂ fun i _ ↦ (subset_insert _ _).trans (hav i)),
      subset_inter hi (subset_iInter₂ fun i _ ↦ hsw i), insert u (⋃ i ∈ I, F i),
      insert_subset hu' (iUnion₂_subset fun i _ ↦ hf i),
      (I.finite_toSet.biUnion fun i _ ↦ hfin i).insert u, ?_⟩
    intro t ht hQ
    rcases t.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact ⟨u, mem_insert _ _, by simpa only [Finset.coe_empty, union_empty] using
        (inter_subset_left : u ∩ P ⊆ u)⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hQ hx).1
    have he : (t.erase x : Set X) ⊆ W i := by
      intro z hz
      exact mem_iInter₂.mp (hQ (Finset.mem_of_mem_erase hz)).2 i hi
    obtain ⟨v, hv, htv⟩ := hcatch i (t.erase x)
      (by rw [Finset.card_erase_of_mem hx]; omega) he
    refine ⟨v, Or.inr (mem_iUnion₂.mpr ⟨i, hi, hv⟩), ?_⟩
    apply Subset.trans _ htv
    rintro z (hz | hz)
    · exact Or.inl (mem_iInter₂.mp hz.2 i hi)
    by_cases hzx : z = x
    · exact Or.inl (hzx.symm ▸ hxi)
    exact Or.inr (Finset.mem_erase.mpr ⟨hzx, hz⟩)

private def Good (n : ℕ) (U : Set (Set X)) (W : Set X) : Prop :=
  IsOpen W ∧ ∃ F ⊆ U, F.Finite ∧ Catches n ∅ W F

private theorem finite_piece {s : Set X} (h : Pick s) {U : Set (Set X)} (hu : Legal .omega U)
    (n : ℕ) : ∃ W, Good n U W ∧ s ⊆ W := by
  obtain ⟨V, W, _, hw, _, hs, F, hf, hfin, hc⟩ := catches h hu n ∅ finite_empty
  refine ⟨W, ⟨hw, F, hf, hfin, fun t ht he ↦ ?_⟩, hs⟩
  obtain ⟨u, hm, hsub⟩ := hc t ht he
  exact ⟨u, hm, (union_subset_union_left _ (empty_subset _)).trans hsub⟩

private theorem good_subcover [h : CountableSubcover .compact X]
    {U : Set (Set X)} (hu : Legal .omega U) (n : ℕ) :
    ∃ V ⊆ U, V.Countable ∧ Catches n ∅ univ V := by
  classical
  let A := {W | Good n U W}
  by_cases hall : univ ∈ A
  · obtain ⟨F, hf, hfin, hc⟩ := hall.2
    exact ⟨F, hf, hfin.countable, hc⟩
  have hK : Covers .compact A := by
    intro K hk
    apply finite_piece _ hu n
    exact fun V hv hx ↦ IsCompact.elim_finite_subcover hk V hv
      (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  obtain ⟨w, hw, _⟩ := hK ∅ isCompact_empty
  obtain ⟨B, hb, hbc, hcov⟩ := h.out A ⟨⟨w, hw⟩, fun _ e ↦ e.1, fun _ ↦ hall, hK⟩
  choose! F hf hfin hc using fun W (hm : W ∈ B) ↦ (hb hm).2
  refine ⟨⋃ W ∈ B, F W, iUnion₂_subset hf, hbc.biUnion fun W hm ↦ (hfin W hm).countable, ?_⟩
  intro t ht _
  obtain ⟨W, hW, hsub⟩ := hcov _ t.finite_toSet.isCompact
  obtain ⟨u, hm, hu⟩ := hc W hW t ht hsub
  exact ⟨u, mem_iUnion₂.mpr ⟨W, hW, hm⟩, hu⟩

/-- A k-Lindelöf space is ω-Lindelöf. -/
theorem omega_of_kLindelof [CountableSubcover .compact X] : CountableSubcover .omega X := by
  constructor
  intro U hu
  choose V hv hc hcov using good_subcover hu
  refine ⟨⋃ n, V n, iUnion_subset hv, countable_iUnion hc, ?_⟩
  intro s hs
  change s.Finite at hs
  obtain ⟨u, hm, hsub⟩ := hcov _ hs.toFinset le_rfl (subset_univ _)
  rw [empty_union, hs.coe_toFinset] at hsub
  exact ⟨u, mem_iUnion.mpr ⟨_, hm⟩, hsub⟩

private theorem pick_piece {s : ℕ → Set X} (hs : ∀ n, ∀ U : Set (Set X), Legal .point U →
    ∃ V ⊆ U, V.Finite ∧ s n ⊆ ⋃₀ V) (I : Finset ℕ) : Pick (⋃ i ∈ I, s i) := by
  classical
  intro V hv hx
  rcases isEmpty_or_nonempty X with hempty | hn
  · exact ⟨∅, fun y ↦ isEmptyElim y⟩
  let x := Classical.choice hn
  have hg : Legal .point (range V) := by
    refine ⟨⟨V x, mem_range_self x⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨y, rfl⟩
      exact hv y
    rintro _ ⟨y, rfl⟩
    exact ⟨V y, mem_range_self y, singleton_subset_iff.mpr (hx y)⟩
  choose W hw hf hc using fun i ↦ hs i _ hg
  let B := ⋃ i ∈ I, W i
  have hfin : B.Finite := I.finite_toSet.biUnion fun i _ ↦ hf i
  choose! f he using fun U (hu : U ∈ B) ↦ iUnion₂_subset (fun i _ ↦ hw i) hu
  refine ⟨(hfin.image f).toFinset, ?_⟩
  intro y hy
  obtain ⟨i, hi, hys⟩ := mem_iUnion₂.mp hy
  obtain ⟨U, hu, hyu⟩ := hc i hys
  have hm : U ∈ B := mem_iUnion₂.mpr ⟨i, hi, hu⟩
  exact mem_iUnion₂.mpr ⟨f U, (hfin.image f).mem_toFinset.mpr (mem_image_of_mem f hm),
    by rw [he U hm]; exact hyu⟩

private theorem capture {s : Set X} (h : Pick s) (m : ℕ)
    (U : Set (Set X)) (hu : Legal .omega U) :
    ∃ F ⊆ U, F.Finite ∧ Catches m ∅ s F := by
  obtain ⟨W, ⟨_, F, hf, hfin, hc⟩, hs⟩ := finite_piece h hu m
  exact ⟨F, hf, hfin, fun t ht hm ↦ hc t ht (hm.trans hs)⟩

/-- The finite selections only require the inning number and the current cover. -/
theorem markovOmega_of_sigmaRelative [h : SigmaRelative X] : Wins .omega .fin .current X := by
  classical
  obtain ⟨s, he, hs⟩ := h.out
  obtain ⟨g, hg⟩ := exists_surjective_nat (Finset ℕ × ℕ)
  choose! F hf hfin hc using fun n ↦ capture (pick_piece hs (g n).1) (g n).2
  refine ⟨fun U n ↦ F n (U n), fun U V n hn ↦ congrArg (F n) (hn n rfl), ?_⟩
  intro U hu
  refine ⟨fun n ↦ ⟨hf n _ (hu n), hfin n _ (hu n)⟩, ?_⟩
  intro A hA
  change A.Finite at hA
  choose i hi using fun x : X ↦ mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ n, s n)
  obtain ⟨n, hn⟩ := hg ((hA.image i).toFinset, hA.toFinset.card)
  have ht := hc n _ (hu n)
  rw [hn] at ht
  obtain ⟨u, hm, hsub⟩ := ht hA.toFinset le_rfl (by
    rw [hA.coe_toFinset]
    intro x hx
    exact mem_iUnion₂.mpr ⟨i x, (hA.image i).mem_toFinset.mpr (mem_image_of_mem i hx), hi x⟩)
  rw [empty_union, hA.coe_toFinset] at hsub
  exact ⟨u, mem_iUnion.mpr ⟨n, hm⟩, hsub⟩

/-- Finite choices from ω-covers suffice on a countable union of relatively compact sets. -/
theorem omega_of_sigmaRelative [SigmaRelative X] : Wins .omega .fin .sequence X :=
  markovOmega_of_sigmaRelative.strategic.selection

/-- On anticompact spaces the same Markov rule handles compact targets. -/
theorem markovK_of_anticompact_relative [ha : AnticompactSpace X] [SigmaRelative X] :
    Wins .compact .fin .current X :=
  (ForbiddenTriples.anticompact_games X ha _ _).mp markovOmega_of_sigmaRelative

end TopologyByExample.CoverGames

namespace TopologyByExample.CompactTests

variable {X : Type*} [TopologicalSpace X]

/-- The saturations of the testing stages form a cofinal sequence of compact sets. -/
theorem hemicompact_of_kOmega [h : KOmega false X] : Hemicompact X := by
  obtain ⟨K, hm, hk, _, hu, ht⟩ := h.out
  refine ⟨fun n ↦ saturation (K n), fun n ↦ IsCompact.saturation (hk n), ?_⟩
  intro A ha
  by_contra! hn
  choose x hx he using fun n ↦ not_subset.mp (hn n)
  let C (n : ℕ) := ⋃ i ≥ n, closure ({x i} : Set X)
  have escape {i n : ℕ} (hi : n ≤ i) (z : K n) : z.val ∉ closure ({x i} : Set X) :=
    fun hz ↦ he i (mem_saturation_iff.mpr ⟨z.val, hm hi z.property, hz⟩)
  have hclosed (n : ℕ) : IsClosed (C n) := by
    apply ht
    intro m
    have htr : (Subtype.val : K m → X) ⁻¹' C n =
        (Subtype.val : K m → X) ⁻¹' (⋃ i ∈ Ico n m, closure ({x i} : Set X)) := by
      ext z
      simp only [mem_preimage, C, mem_iUnion, exists_prop, mem_Ico]
      exact ⟨fun ⟨i, hi, hz⟩ ↦ ⟨i, ⟨hi, lt_of_not_ge fun le ↦ escape le z hz⟩, hz⟩,
        fun ⟨i, hi, hz⟩ ↦ ⟨i, hi.1, hz⟩⟩
    rw [htr]
    exact ((finite_Ico n m).isClosed_biUnion fun _ _ ↦ isClosed_closure).preimage
      continuous_subtypeVal
  have hcov : A ⊆ ⋃ n, (C n)ᶜ := by
    intro z _
    obtain ⟨n, hz⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ z : z ∈ ⋃ n, K n)
    refine mem_iUnion.mpr ⟨n, fun hc ↦ ?_⟩
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hc
    exact escape hi ⟨z, hz⟩ hi'
  obtain ⟨F, hf⟩ := ha.elim_finite_subcover _ (fun n ↦ (hclosed n).isOpen_compl) hcov
  let N := F.sup id
  obtain ⟨n, hn, hn'⟩ := mem_iUnion₂.mp (hf (hx N))
  exact hn' (mem_iUnion₂.mpr ⟨N, Finset.le_sup (f := id) hn, subset_closure rfl⟩)

end TopologyByExample.CompactTests

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] {k : Kind} {m : Memory}

private def expand (U : Set (Set X)) : Set (Set X) :=
  {v | ∃ A ⊆ U, A.Finite ∧ ⋃₀ A = v}

private theorem expand_legal {U : Set (Set X)} (h : Legal .point U)
    (he : univ ∉ expand U) : Legal k (expand U) := by
  refine ⟨⟨_, ∅, empty_subset _, finite_empty, rfl⟩, ?_, fun _ ↦ he, ?_⟩
  · rintro _ ⟨A, ha, _, rfl⟩
    exact isOpen_sUnion fun u hu ↦ h.2.1 u (ha hu)
  intro s hs
  have hc : IsCompact s := by
    cases k with
    | point => obtain ⟨_, rfl⟩ := hs; exact isCompact_singleton
    | omega => exact Set.Finite.isCompact hs
    | compact => exact hs
  have hsub : s ⊆ ⋃ u ∈ U, id u := by
    intro x _
    obtain ⟨u, hu, hx⟩ := h.2.2.2 _ ⟨x, rfl⟩
    exact mem_iUnion₂.mpr ⟨u, hu, hx (mem_singleton _)⟩
  obtain ⟨A, ha, hf, ht⟩ := hc.elim_finite_subcover_image (c := id) h.2.1 hsub
  exact ⟨_, ⟨A, ha, hf, rfl⟩, by simpa only [sUnion_eq_biUnion, id_eq] using ht⟩

/-- Passing to finite unions turns a finite-selection win for compact or finite
targets into one for points, with the same information about earlier moves. -/
theorem Wins.point_finite (h : Wins k .fin m X) : Wins .point .fin m X := by
  classical
  obtain ⟨F, hg, hw⟩ := h.out
  let D := if he : ∃ A : Set (Set X), Legal k A then he.choose else ∅
  let W (U : Set (Set X)) := if univ ∈ expand U then D else expand U
  let G (U : ℕ → Set (Set X)) (n : ℕ) :=
    if univ ∈ expand (U n) then {univ} else F (W ∘ U) n
  have sees (n : ℕ) : m.sees n n := by cases m <;> simp [Memory.sees]
  have aux (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .point (U n)) (n : ℕ) :
      G U n ⊆ expand (U n) ∧ (G U n).Finite := by
    by_cases he : univ ∈ expand (U n)
    · simp only [G, ite_eq_left he]
      exact ⟨singleton_subset_iff.mpr he, finite_singleton _⟩
    have hd : Legal k D := by
      have hex : ∃ A : Set (Set X), Legal k A := ⟨_, expand_legal (hu n) he⟩
      unfold D
      rw [dite_eq_left hex]
      exact hex.choose_spec
    have hh (i : ℕ) : Legal k (W (U i)) := by
      unfold W
      split
      · exact hd
      · exact expand_legal (hu i) (by assumption)
    have hf := (hw (W ∘ U) hh).1 n
    simp only [Function.comp_apply, W, ite_eq_right he] at hf
    simp only [G, ite_eq_right he]
    exact hf
  choose! P hp hfin heq using fun U v (hv : v ∈ expand (X := X) U) ↦
    (show ∃ A ⊆ U, A.Finite ∧ ⋃₀ A = v from hv)
  refine ⟨fun U n ↦ ⋃ v ∈ G U n, P (U n) v, ?_, ?_⟩
  · intro U V n huv
    have hfg := hg (W ∘ U) (W ∘ V) n fun i hi ↦ congrArg W (huv i hi)
    simp only [G, huv n (sees n), hfg]
  intro U hu
  refine ⟨fun n ↦ ⟨iUnion₂_subset fun v hv ↦ hp _ v ((aux U hu n).1 hv),
    (aux U hu n).2.biUnion fun v hv ↦ hfin _ v ((aux U hu n).1 hv)⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  have hx : ∃ n, ∃ v ∈ G U n, x ∈ v := by
    by_cases hes : ∃ n, univ ∈ expand (U n)
    · obtain ⟨n, hn⟩ := hes
      exact ⟨n, univ, by simp [G, hn], trivial⟩
    push Not at hes
    have hh (i : ℕ) : Legal k (W (U i)) := by
      rw [show W (U i) = expand (U i) from ite_eq_right (hes i)]
      exact expand_legal (hu i) (hes i)
    have ht : k.target {x} := by
      cases k
      · exact ⟨x, rfl⟩
      · exact finite_singleton x
      · exact isCompact_singleton
    obtain ⟨v, hv, hsub⟩ := (hw (W ∘ U) hh).2 _ ht
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact ⟨n, v, by simpa only [G, ite_eq_right (hes n)] using hn, hsub (mem_singleton _)⟩
  obtain ⟨n, v, hv, hx⟩ := hx
  rw [← heq _ _ ((aux U hu n).1 hv)] at hx
  obtain ⟨u, hm, hxu⟩ := hx
  exact ⟨u, mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨v, hv, hm⟩⟩, singleton_subset_iff.mpr hxu⟩

end TopologyByExample.CoverGames
