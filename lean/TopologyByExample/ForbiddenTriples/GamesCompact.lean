/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.Theorems.Compactness

/-!
# Compactness from winning strategies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ForbiddenTriples

open CoverGames

universe u

variable (X : Type u) [TopologicalSpace X]

/-- The closure of a relatively compact piece in a regular space is compact. -/
private theorem compact_piece [RegularSpace X] (s : Set X)
    (h : ∀ U : Set (Set X), Legal .point U → ∃ V ⊆ U, V.Finite ∧ s ⊆ closure (⋃₀ V)) :
    IsCompact (closure s) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U ho hc ↦ ?_
  cases isEmpty_or_nonempty ι with
  | inl _ => exact ⟨∅, by simpa using hc⟩
  | inr hι =>
    let A := {v : Set X | IsOpen v ∧ ∃ i, closure v ⊆ U i ∪ (closure s)ᶜ}
    have hl : Legal .point A := by
      obtain ⟨j⟩ := hι
      refine ⟨⟨∅, isOpen_empty, j, by simp⟩, fun _ h ↦ h.1, fun he ↦ (he rfl).elim, ?_⟩
      rintro _ ⟨x, rfl⟩
      have he : ∃ i, x ∈ U i ∪ (closure s)ᶜ := by
        by_cases hx : x ∈ closure s
        · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
          exact ⟨i, Or.inl hi⟩
        · exact ⟨j, Or.inr hx⟩
      obtain ⟨i, hi⟩ := he
      obtain ⟨v, ⟨hx, hv⟩, hsub⟩ := (hasBasis_opens_closure x).mem_iff.mp
        (((ho i).union isClosed_closure.isOpen_compl).mem_nhds hi)
      exact ⟨v, ⟨hv, i, hsub⟩, singleton_subset_iff.mpr hx⟩
    obtain ⟨V, hv, hf, hs⟩ := h _ hl
    choose! f hsub using fun v (h : v ∈ V) ↦ (hv h).2
    refine ⟨(hf.image f).toFinset, fun x hx ↦ ?_⟩
    have hy := closure_minimal hs isClosed_closure hx
    rw [hf.closure_sUnion] at hy
    obtain ⟨v, hv, hxv⟩ := mem_iUnion₂.mp hy
    exact mem_iUnion₂.mpr ⟨f v, (hf.image f).mem_toFinset.mpr (mem_image_of_mem _ hv),
      (hsub v hv hxv).resolve_right (not_not.mpr hx)⟩

/-- Regular Markov Menger spaces are σ-compact. -/
theorem k7_1 (hr : RegularSpace X) (h : Wins .point .fin .current X)
    (hn : ¬ SigmaCompactSpace X) : False := by
  obtain ⟨s, hs, hc⟩ := (sigmaRelative_of_markov h).out
  apply hn
  refine ⟨fun n ↦ closure (s n), fun n ↦ compact_piece X _ fun U hu ↦ by
    obtain ⟨V, hv, hf, hsub⟩ := hc n U hu
    exact ⟨V, hv, hf, hsub.trans subset_closure⟩, ?_⟩
  exact eq_univ_of_univ_subset (hs.ge.trans (iUnion_mono fun n ↦ subset_closure))

/-- At most one point is guaranteed to be covered at a fixed Markov Rothberger turn. -/
theorem k10_1 (ht : T1Space X) (h : Wins .point .one .current X)
    (hn : ¬ Countable X) : False := by
  obtain ⟨F, hg, hw⟩ := h.out
  let S (n : ℕ) := {x : X | ∀ U, Legal .point U → x ∈ ⋃₀ F (fun _ ↦ U) n}
  have small (n : ℕ) : (S n).Subsingleton := by
    intro x hx y hy
    by_contra he
    let V : Set (Set X) := {({x} : Set X)ᶜ, ({y} : Set X)ᶜ}
    have hv : Legal .point V := by
      refine ⟨⟨_, Or.inl rfl⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
      · rintro _ (rfl | rfl) <;> exact isClosed_singleton.isOpen_compl
      · rintro _ ⟨z, rfl⟩
        by_cases hz : z = x
        · exact ⟨_, Or.inr rfl, singleton_subset_iff.mpr (by simpa [hz] using he)⟩
        · exact ⟨_, Or.inl rfl, singleton_subset_iff.mpr hz⟩
    obtain ⟨hs, u, hu⟩ := (hw (fun _ ↦ V) (fun _ ↦ hv)).1 n
    have hxu : x ∈ u := by simpa only [hu, sUnion_singleton] using hx V hv
    have hyu : y ∈ u := by simpa only [hu, sUnion_singleton] using hy V hv
    rcases hs (hu.symm ▸ mem_singleton u) with rfl | rfl
    · exact hxu rfl
    · exact hyu rfl
  apply hn
  apply countable_univ_iff.mp
  apply (countable_iUnion fun n ↦ (small n).countable).mono
  intro x _
  by_contra hx
  simp only [mem_iUnion, S, mem_ofPred_eq] at hx
  push Not at hx
  choose U hu hmiss using hx
  obtain ⟨u, hv, hxu⟩ := (hw U hu).2 {x} ⟨x, rfl⟩
  obtain ⟨n, hm⟩ := mem_iUnion.mp hv
  rw [hg U (fun _ ↦ U n) n fun i hi ↦ congrArg U hi] at hm
  exact hmiss n (mem_sUnion.mpr ⟨u, hm, hxu (mem_singleton x)⟩)

/-- A set that is not relatively compact admits a k-cover with no finite part covering it. -/
private theorem bad_compact_cover [RegularSpace X] (s : Set X) (h : ¬ IsCompact (closure s)) :
    ∃ A : Set (Set X), Legal .compact A ∧ ∀ V ⊆ A, V.Finite → ¬ s ⊆ ⋃₀ V := by
  classical
  have hn : ¬ ∀ U : Set (Set X), Legal .point U → ∃ V ⊆ U, V.Finite ∧ s ⊆ ⋃₀ V := by
    intro hh
    apply h
    apply compact_piece X s
    intro U hu
    obtain ⟨V, hv, hf, hsub⟩ := hh U hu
    exact ⟨V, hv, hf, hsub.trans subset_closure⟩
  push Not at hn
  obtain ⟨U, hu, hfail⟩ := hn
  let A := {v : Set X | ∃ W ⊆ U, W.Finite ∧ ⋃₀ W = v}
  have miss (V : Set (Set X)) (hv : V ⊆ A) (hf : V.Finite) : ¬ s ⊆ ⋃₀ V := by
    choose! W hw hfin he using fun v (h : v ∈ V) ↦ hv h
    intro hs
    apply hfail (⋃ v ∈ V, W v) (iUnion₂_subset hw) (hf.biUnion hfin)
    intro x hx
    obtain ⟨v, hvm, hxv⟩ := hs hx
    rw [← he _ hvm] at hxv
    obtain ⟨w, hwm, hxw⟩ := hxv
    exact ⟨w, mem_iUnion₂.mpr ⟨v, hvm, hwm⟩, hxw⟩
  refine ⟨A, ⟨⟨_, ∅, empty_subset _, finite_empty, rfl⟩, ?_, ?_, ?_⟩, miss⟩
  · rintro _ ⟨W, hw, _, rfl⟩
    exact isOpen_sUnion fun u h ↦ hu.2.1 _ (hw h)
  · rintro _ ⟨W, hw, hf, he⟩
    exact hfail W hw hf (he.symm ▸ subset_univ s)
  · intro K hk
    change IsCompact K at hk
    have hcov : K ⊆ ⋃ u ∈ U, u := by
      intro x _
      obtain ⟨u, hm, hx⟩ := CoverGames.pick x U hu
      exact mem_iUnion₂.mpr ⟨u, hm, hx⟩
    obtain ⟨W, hw, hf, hs⟩ := hk.elim_finite_subcover_image (c := id) hu.2.1 hcov
    exact ⟨_, ⟨W, hw, hf, rfl⟩, by simpa only [id_eq, sUnion_eq_biUnion] using hs⟩

/-- A convergent sequence of missed points would defeat k-Menger selection. -/
theorem weaklyLocallyCompact_of_kMenger [FirstCountableTopology X] [RegularSpace X]
    (h : Wins .compact .fin .sequence X) : WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  by_contra! hn
  have hbad (n : ℕ) : ¬ IsCompact (closure (U n)) := fun hc ↦
    hn _ hc (mem_of_superset (hu.mem n) subset_closure)
  choose A ha hmiss using fun n ↦ bad_compact_cover X _ (hbad n)
  obtain ⟨F, _, hw⟩ := h.out
  obtain ⟨hs, hc⟩ := hw _ ha
  choose y hy hy' using fun n ↦ not_subset.mp (hmiss n _ (hs n).1 (hs n).2)
  have ht : Tendsto y atTop (𝓝 x) := by
    intro V hv
    obtain ⟨N, hN⟩ := hu.mem_iff.mp hv
    exact mem_map.mpr (mem_of_superset (Ici_mem_atTop N) fun n hn ↦ hN (hu.antitone hn (hy n)))
  obtain ⟨v, hv, hsub⟩ := hc _ ht.isCompact_insert_range
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact hy' n (mem_sUnion.mpr ⟨v, hn, hsub (Or.inr (mem_range_self n))⟩)

/-- Pseudometrizable k-Menger spaces are hemicompact. -/
theorem k11_1 (hp : PseudoMetrizableSpace X) (h : Wins .compact .fin .sequence X)
    (hn : ¬ CompactTests.Hemicompact X) : False := by
  have := weaklyLocallyCompact_of_kMenger X h
  have : LindelofSpace X := by
    by_contra hh
    exact k2_1 X h.countable hh
  have := sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace (X := X)
  exact hn CompactTests.weak_sigma_hemi


/-- Restricting the next move to countably many choices only leaves a prescribed
exceptional set. These sets at the nodes of the resulting tree cover the space. -/
private theorem countable_tree {r : CoverGames.Size} (h : Wins .point r .history X)
    (P : Set X → Prop)
    (step : ∀ R : {U : Set (Set X) // Legal .point U} → Set X,
      (∀ U, ∃ V ⊆ U.val, r.allows V ∧ R U = ⋃₀ V) →
        ∃ K, P K ∧ ∃ f : ℕ → {U : Set (Set X) // Legal .point U},
          ∀ x ∉ K, ∃ i, x ∉ R (f i)) :
    ∃ C : List ℕ → Set X, (∀ l, P (C l)) ∧ ⋃ l, C l = univ := by
  classical
  let M := {U : Set (Set X) // Legal .point U}
  let e : M := ⟨{univ}, ⟨_, rfl⟩, forall_mem_singleton.mpr isOpen_univ,
    fun he ↦ (he rfl).elim, fun s _ ↦ ⟨univ, rfl, subset_univ s⟩⟩
  obtain ⟨F, hg, hw⟩ := h.out
  let play (t : ℕ → M) : ℕ → Set (Set X) := fun i ↦ (t i).val
  let R (t : ℕ → M) (n : ℕ) (U : M) := ⋃₀ F (play (Function.update t n U)) n
  have hr (t : ℕ → M) (n : ℕ) (U : M) : ∃ V ⊆ U.val, r.allows V ∧ R t n U = ⋃₀ V := by
    let g := Function.update t n U
    obtain ⟨hs, ha⟩ := (hw (play g) fun i ↦ (g i).property).1 n
    exact ⟨_, by simpa only [play, g, Function.update_self] using hs, ha, rfl⟩
  choose K hK f hf using fun t n ↦ step (R t n) (hr t n)
  let T : List ℕ → ℕ → M :=
    List.rec (motive := fun _ ↦ ℕ → M) (fun _ ↦ e)
      (fun i l t ↦ Function.update t l.length (f t l.length i))
  have hT (i : ℕ) (l : List ℕ) :
      T (i :: l) = Function.update (T l) l.length (f (T l) l.length i) := rfl
  refine ⟨fun l ↦ K (T l) l.length, fun l ↦ hK _ _, eq_univ_of_forall fun x ↦ ?_⟩
  by_contra hm
  choose a ha using fun l ↦ hf (T l) l.length x (fun hx ↦ hm (mem_iUnion.mpr ⟨l, hx⟩))
  let L : ℕ → List ℕ := Nat.rec [] (fun _ l ↦ a l :: l)
  have hL (n : ℕ) : L (n + 1) = a (L n) :: L n := rfl
  have hlen (n : ℕ) : (L n).length = n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [hL, List.length_cons, ih]
  let t (n : ℕ) := T (L (n + 1)) n
  have hprefix (n i : ℕ) (hi : i < n) : T (L n) i = t i := by
    induction n with
    | zero => omega
    | succ n ih =>
      rcases eq_or_lt_of_le (Nat.le_of_lt_succ hi) with rfl | hi'
      · rfl
      rw [hL, hT, hlen, Function.update_of_ne hi'.ne, ih hi']
  obtain ⟨v, hv, hx⟩ := (hw (play t) fun i ↦ (t i).property).2 {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  have hh : x ∈ ⋃₀ F (play (T (L (n + 1)))) n := by
    rw [hg _ (play t) n fun i hi ↦ congrArg Subtype.val (hprefix _ i (Nat.lt_succ_of_le hi))]
    exact ⟨v, hn, hx rfl⟩
  rw [hL, hT, hlen] at hh
  apply ha (L n)
  simpa only [R, hlen] using hh

/-- Regular hereditarily Lindelöf spaces with a Menger strategy are σ-compact. -/
theorem k8_1 (hr : RegularSpace X) (hl : HereditarilyLindelofSpace X)
    (h : Wins .point .fin .history X) (hn : ¬ SigmaCompactSpace X) : False := by
  apply hn
  suffices hs : ∃ C : List ℕ → Set X, (∀ l, IsCompact (C l)) ∧ ⋃ l, C l = univ by
    obtain ⟨C, hc, he⟩ := hs
    rw [← isSigmaCompact_univ_iff, ← he]
    exact isSigmaCompact_iUnion_of_isCompact C hc
  apply countable_tree X h
  intro R hr'
  have : Nonempty {U : Set (Set X) // Legal .point U} :=
    ⟨⟨{univ}, ⟨_, rfl⟩, forall_mem_singleton.mpr isOpen_univ,
      fun he ↦ (he rfl).elim, fun s _ ↦ ⟨univ, rfl, subset_univ s⟩⟩⟩
  let K := ⋂ U, closure (R U)
  refine ⟨K, ?_, ?_⟩
  · have hc := compact_piece X K fun U hu ↦ by
      obtain ⟨V, hv, hf, he⟩ := hr' ⟨U, hu⟩
      exact ⟨V, hv, hf, he ▸ (iInter_subset (fun U ↦ closure (R U)) ⟨U, hu⟩ : K ⊆ _)⟩
    rwa [(show IsClosed K from isClosed_iInter fun _ ↦ isClosed_closure).closure_eq] at hc
  · obtain ⟨f, hf⟩ := eq_closed_inter_nat (fun U ↦ closure (R U)) (fun _ ↦ isClosed_closure)
    refine ⟨f, fun x hx ↦ ?_⟩
    by_contra! hall
    exact hx (hf.le (mem_iInter.mpr fun i ↦ subset_closure (hall i)))

/-- In a space with Gδ points a Rothberger strategy requires countably many points. -/
theorem k9_1 (hg : ∀ x : X, IsGδ ({x} : Set X)) (h : Wins .point .one .history X)
    (hn : ¬ Countable X) : False := by
  classical
  apply hn
  apply countable_univ_iff.mp
  suffices hs : ∃ C : List ℕ → Set X, (∀ l, (C l).Countable) ∧ ⋃ l, C l = univ by
    obtain ⟨C, hc, he⟩ := hs
    rw [← he]
    exact countable_iUnion hc
  apply countable_tree X h
  intro R hr
  let M := {U : Set (Set X) // Legal .point U}
  have pivot : ∃ p : X, ∀ V : Set X, IsOpen V → p ∈ V → ∃ U : M, R U ⊆ V := by
    by_contra! he
    by_cases hne : Nonempty X
    · choose V ho hm hmiss using he
      have hl : Legal .point (range V) := by
        refine ⟨range_nonempty _, forall_mem_range.mpr ho, fun h ↦ (h rfl).elim, ?_⟩
        rintro _ ⟨x, rfl⟩
        exact ⟨V x, mem_range_self x, singleton_subset_iff.mpr (hm x)⟩
      obtain ⟨W, hw, ⟨w, rfl⟩, he⟩ := hr ⟨_, hl⟩
      obtain ⟨x, rfl⟩ := hw (mem_singleton w)
      rw [sUnion_singleton] at he
      exact hmiss x _ he.le
    · exact hne (not_isEmpty_iff.mp fun h ↦ hn (by infer_instance))
  obtain ⟨p, hp⟩ := pivot
  obtain ⟨V, ho, he⟩ := (hg p).eq_iInter_nat
  choose f hf using fun i ↦ hp (V i) (ho i)
    (mem_iInter.mp (he.le (mem_singleton p)) i)
  refine ⟨{p}, countable_singleton _, f, fun x hx ↦ ?_⟩
  by_contra! hall
  exact hx (he.ge (mem_iInter.mpr fun i ↦ hf i (hall i)))

end TopologyByExample.ForbiddenTriples
