/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TelgarskyMenger
import all TopologyByExample.Theorems.TelgarskyMenger
public import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.Compactness
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.PiSelection

/-!
# Menger strategies and compact exhaustions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoverGames

open SatE CompactTests

variable {X : Type*} [TopologicalSpace X]

private theorem compact_blocks {x : X} {U D : ℕ → Set X} (hu : (𝓝 x).HasAntitoneBasis U)
    (hd : ∀ n, D n ⊆ U n) (hf : ∀ n, (D n).Finite) : IsCompact (insert x (⋃ n, D n)) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} W hw hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_insert _ _))
  obtain ⟨N, hN⟩ := hu.mem_iff.mp ((hw i).mem_nhds hi)
  have he : (⋃ n ∈ Iio N, D n).Finite := (finite_Iio N).biUnion fun n _ ↦ hf n
  obtain ⟨s, hs⟩ := he.isCompact.elim_finite_subcover W hw
    (fun y hy ↦ hc (.inr (iUnion₂_subset (fun n _ ↦ subset_iUnion D n) hy)))
  refine ⟨insert i s, fun y hy ↦ mem_iUnion₂.mpr ?_⟩
  rcases hy with rfl | hy
  · exact ⟨i, Finset.mem_insert_self _ _, hi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  rcases lt_or_ge n N with h | h
  · obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp (hs (mem_iUnion₂.mpr ⟨n, h, hn⟩))
    exact ⟨j, Finset.mem_insert_of_mem hj, hy⟩
  · exact ⟨i, Finset.mem_insert_self _ _, hN (hu.antitone h (hd n hn))⟩

/-- The omitted points in finite selections from co-singleton covers force compact
neighbourhoods at every point of a first-countable T₁ k-Menger space. -/
theorem hemi_of_first_kMenger [T1Space X] [FirstCountableTopology X]
    (h : Wins .compact .fin .sequence X) : Hemicompact X := by
  have : LindelofSpace X := menger_lindelof (point_of_finite_choices (k := .compact)
    (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton) (fun _ ↦ trivial) h)
  suffices WeaklyLocallyCompactSpace X by
    have := sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace (X := X)
    exact weak_sigma_hemi
  constructor
  intro x
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  by_contra! hn
  let V (n : ℕ) := (fun y ↦ ({y} : Set X)ᶜ) '' U n
  have hv (n : ℕ) : Legal .compact (V n) := by
    refine ⟨⟨_, mem_image_of_mem _ (mem_of_mem_nhds (hu.mem n))⟩, ?_, ?_, ?_⟩
    · rintro _ ⟨y, -, rfl⟩
      exact isClosed_singleton.isOpen_compl
    · rintro _ ⟨y, -, he⟩
      change ({y} : Set X)ᶜ = univ at he
      exact (show y ∈ ({y} : Set X)ᶜ by rw [he]; trivial) rfl
    · intro K hk
      obtain ⟨y, hy, hy'⟩ := not_subset.mp
        (show ¬ U n ⊆ K from fun hs ↦ hn K hk (mem_of_superset (hu.mem n) hs))
      exact ⟨_, mem_image_of_mem _ hy, fun z hz he ↦ hy' ((show z = y from he) ▸ hz)⟩
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hf, hc⟩ := hw V hv
  have : Nonempty X := ⟨x⟩
  choose! y hy he using fun n w (hw : w ∈ F V n) ↦
    show ∃ y ∈ U n, ({y} : Set X)ᶜ = w from (hf n).1 hw
  have hk := compact_blocks (D := fun n ↦ y n '' F V n) hu
    (fun n ↦ image_subset_iff.mpr fun w hw ↦ hy n w hw)
    (fun n ↦ (show (F V n).Finite from (hf n).2).image _)
  obtain ⟨w, hw, hsub⟩ := hc _ hk
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  have hyw := hsub (.inr (mem_iUnion.mpr ⟨n, mem_image_of_mem (y n) hn⟩))
  have hmiss : y n w ∈ ({y n w} : Set X)ᶜ := (he n w hn).symm ▸ hyw
  exact hmiss rfl

/-- A regular Markov k-Menger space has a cofinal sequence of compact sets. -/
theorem hemi_of_regular_markovK [RegularSpace X] (h : Wins .compact .fin .current X) :
    Hemicompact X := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨fun _ ↦ univ, fun _ ↦ isCompact_univ, fun A _ ↦ ⟨0, subset_univ A⟩⟩
  obtain ⟨F, he, hw⟩ := h.out
  let R (n : ℕ) := {x : X | ∀ U, Legal .compact U → x ∈ ⋃₀ F (fun _ ↦ U) n}
  have hr (n : ℕ) (U : Set (Set X)) (hu : Legal .point U) :
      ∃ V ⊆ U, V.Finite ∧ R n ⊆ ⋃₀ V := by
    by_cases e : univ ∈ unions U
    · obtain ⟨V, hv, hf, hc⟩ := e
      exact ⟨V, hv, hf, hc.symm ▸ subset_univ _⟩
    have hl := unions_legal (k := .compact) (fun _ hs ↦ hs) hu e
    obtain ⟨hs, hf⟩ := (hw (fun _ ↦ unions U) (fun _ ↦ hl)).1 n
    obtain ⟨V, hv, hf, hc⟩ := flatten_finite hs hf
    exact ⟨V, hv, hf, fun _ hx ↦ hc (hx _ hl)⟩
  choose! V hv hf hc using hr
  let G (n : ℕ) (p : ℕ → Set (Set X)) (m : ℕ) := V n (p m)
  refine ⟨fun n ↦ kset (G n) (fun _ ↦ ∅) 0, fun n ↦ isCompact_kset hX
    (fun p hp m ↦ ⟨hv n _ (hp m), hf n _ (hp m)⟩) (by simp), ?_⟩
  intro K hk
  have hex : ∃ n, K ⊆ R n := by
    by_contra! hn
    have hmiss (n : ℕ) : ∃ U, Legal .compact U ∧ ¬ K ⊆ ⋃₀ F (fun _ ↦ U) n := by
      by_contra! h'
      exact hn n fun _ hx U hu ↦ h' U hu hx
    choose U hu hbad using hmiss
    obtain ⟨u, hu', hs⟩ := (hw U hu).2 K hk
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu'
    rw [he U (fun _ ↦ U n) n (by rintro i (rfl : i = n); rfl)] at hn
    exact hbad n fun _ hx ↦ ⟨u, hn, hs hx⟩
  obtain ⟨n, hn⟩ := hex
  refine ⟨n, fun x hx ↦ mem_iInter.mpr fun U ↦ subset_closure ?_⟩
  simpa only [resp, G, extend_of_le le_rfl] using hc n _ U.property (hn hx)

variable [SecondCountableTopology X] [Nonempty X]

private theorem basic_refinement {U : Set (Set X)} (hu : Legal .point U) :
    ∃ V ⊆ countableBasis X, Legal .point V ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  let V := {v ∈ countableBasis X | ∃ u ∈ U, v ⊆ u}
  have h (x : X) : ∃ v ∈ V, x ∈ v := by
    obtain ⟨u, hu', hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
    obtain ⟨v, hv, hxv, hs⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
      (hx rfl) (hu.2.1 _ hu')
    exact ⟨v, ⟨hv, u, hu', hs⟩, hxv⟩
  obtain ⟨v, hv, -⟩ := h (Classical.arbitrary X)
  refine ⟨V, fun _ hw ↦ hw.1, ⟨⟨v, hv⟩, fun _ hw ↦ (isBasis_countableBasis X).isOpen hw.1,
    fun he ↦ (he rfl).elim, ?_⟩, fun _ hw ↦ hw.2⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨u, hu, hx⟩ := h x
  exact ⟨u, hu, singleton_subset_iff.mpr hx⟩

omit [Nonempty X] in
/-- A tree of basic covers with one branch for each possible sequence of responses
reduces a winning strategy to a Markov strategy in a second-countable space. -/
theorem markov_of_second_strategic (h : Wins .point .fin .history X) :
    Wins .point .fin .current X := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · exact markov_of_countable.finite
  obtain ⟨F, hF, hw⟩ := h.out
  have hF' : ∀ U V n, (∀ i, i ≤ n → U i = V i) → F U n = F V n := fun U V n he ↦ hF U V n he
  let D := {U : Set (Set X) // Legal .point U ∧ U ⊆ countableBasis X}
  have : Nonempty D := by
    obtain ⟨V, hv, hl, -⟩ := basic_refinement
      (legal_range hX (fun _ ↦ isOpen_univ) (fun x ↦ mem_univ x))
    exact ⟨⟨V, hl, hv⟩⟩
  let w (p : ℕ → Set (Set X)) (n : ℕ) (u : D) := F (extend p n u.val) n
  have hsel (p : ℕ → Set (Set X)) (n : ℕ) (hp : ∀ i < n, Legal .point (p i)) (u : D) :
      w p n u ⊆ u.val ∧ (w p n u).Finite := by
    obtain ⟨hs, hf⟩ := (hw _ (extend_legal hp u.property.1)).1 n
    exact ⟨by simpa only [w, extend_of_le le_rfl] using hs, hf⟩
  have hrep (p : ℕ → Set (Set X)) (n : ℕ) (hp : ∀ i < n, Legal .point (p i)) :
      ∃ e : ℕ → D, ∀ u : D, ∃ k, w p n (e k) = w p n u := by
    have hc : (range (w p n)).Countable := by
      apply (countable_ofPred_finite_subset (countable_countableBasis X)).mono
      rintro _ ⟨u, rfl⟩
      exact ⟨(hsel p n hp u).2, (hsel p n hp u).1.trans u.property.2⟩
    obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hc
    choose! a ha using fun k (hk : f k ∈ range (w p n)) ↦ show ∃ u, w p n u = f k from hk
    refine ⟨a, fun u ↦ ?_⟩
    obtain ⟨k, hk⟩ := hf (mem_range_self u)
    exact ⟨k, (ha k ⟨u, hk.symm⟩).trans hk⟩
  choose! e he using hrep
  let c (p : ℕ → Set (Set X)) (n k : ℕ) := (e p n k).val
  have hl : ∀ p n k, (∀ i < n, Legal .point (p i)) → Legal .point (c p n k) :=
    fun p n k _ ↦ (e p n k).property.1
  let R (s : List ℕ) := {x | ∀ u : D, x ∈ ⋃₀ w (node c s) s.length u}
  have hc (x : X) : ∃ s, x ∈ R s := by
    by_contra! hx
    have hk (s : List ℕ) : ∃ k,
        x ∉ resp F (node c s) s.length (c (node c s) s.length k) := by
      obtain ⟨u, hu⟩ := not_forall.mp (hx s)
      obtain ⟨k, hku⟩ := he _ _ (node_legal hl s) u
      refine ⟨k, ?_⟩
      change x ∉ ⋃₀ w (node c s) s.length (e (node c s) s.length k)
      rwa [hku]
    choose g hg using hk
    obtain ⟨u, hu, hxu⟩ := (hw (play c g) (play_legal g hl)).2 {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    rw [response_play hF', play_def (c := c) (g := g) (n := n)] at hn
    have := hg (path g n)
    rw [length_path] at this
    exact this ⟨u, hn, hxu rfl⟩
  obtain ⟨a, ha⟩ := exists_surjective_nat (List ℕ)
  suffices SigmaRelative X from markov_of_sigmaRelative
  refine ⟨fun n ↦ R (a n), eq_univ_of_forall fun x ↦ ?_, fun n U hu ↦ ?_⟩
  · obtain ⟨s, hs⟩ := hc x
    obtain ⟨n, rfl⟩ := ha s
    exact mem_iUnion.mpr ⟨n, hs⟩
  · obtain ⟨V, hv, hlv, hr⟩ := basic_refinement hu
    let d : D := ⟨V, hlv, hv⟩
    choose! b hb hsub using hr
    obtain ⟨hs, hf⟩ := hsel _ _ (node_legal hl (a n)) d
    refine ⟨_, image_subset_iff.mpr (fun v h ↦ hb v (hs h)), hf.image b, fun x hx ↦ ?_⟩
    obtain ⟨v, hv, hxv⟩ := hx d
    exact ⟨_, mem_image_of_mem b hv, hsub v (hs hv) hxv⟩

end TopologyByExample.CoverGames
