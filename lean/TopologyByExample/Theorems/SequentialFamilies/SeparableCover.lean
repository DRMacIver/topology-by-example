/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.WeissCountablyCompact

/-!
# Increasing open covers in countably compact perfectly normal spaces

Failure of the Lindelöf property gives an increasing family of `ω₁` open sets covering the
closure of a sequence, no single member covering that closure. The construction is common
to the sequential and pointed family arguments.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample.SequentialFamily

variable {X : Type*} [TopologicalSpace X]

/-- Suppose the increasing open sets `U a` cover `E` but no single `U a` contains `E`.
There is a countable subset of `E` whose closure lies in no single `U a`. -/
theorem exists_countable [CountablyCompactSpace X]
    (hperf : ∀ s : Set X, IsClosed s → IsGδ s) {U : OmegaOne → Set X} (hU : ∀ a, IsOpen (U a))
    (hm : Monotone U) {E : Set X} (hE : E ⊆ ⋃ a, U a) (hn : ∀ a, ¬ E ⊆ U a) :
    ∃ S ⊆ E, S.Countable ∧ ∀ a, ¬ closure S ⊆ U a := by
  classical
  by_contra! H
  have hb (x : X) : ∃ b, x ∈ E → x ∈ U b := by
    by_cases hx : x ∈ E
    · exact (mem_iUnion.mp (hE hx)).imp fun _ h _ ↦ h
    · exact ⟨⊥, fun h ↦ (hx h).elim⟩
  choose b hb using hb
  have key (S : Set X) : ∃ x, S ⊆ E → S.Countable →
      x ∈ E ∧ x ∉ closure S ∧ ∀ s ∈ S, x ∉ U (b s) := by
    by_cases hS : S ⊆ E ∧ S.Countable
    · obtain ⟨a, ha⟩ := H S hS.1 hS.2
      obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (hS.2.image b)
      obtain ⟨x, hx, hxU⟩ := not_subset.mp (hn (max a c))
      exact ⟨x, fun _ _ ↦ ⟨hx, fun h ↦ hxU (hm (le_max_left a c) (ha h)), fun s hs h ↦
        hxU (hm ((hc ⟨s, hs, rfl⟩).trans (le_max_right a c)) h)⟩⟩
    · obtain ⟨x, -⟩ := not_subset.mp (hn ⊥)
      exact ⟨x, fun h h' ↦ (hS ⟨h, h'⟩).elim⟩
  choose g hg using key
  let z : OmegaOne → X := wellFounded_lt.fix fun ξ f ↦ g (range fun η : Iio ξ ↦ f η.val η.property)
  have hz ξ : z ξ = g (range fun η : Iio ξ ↦ z η.val) := wellFounded_lt.fix_eq _ ξ
  have hc ξ : (range fun η : Iio ξ ↦ z η.val).Countable :=
    have : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
    countable_range _
  have hzE ξ : z ξ ∈ E := by
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      rw [hz ξ]
      refine (hg _ ?_ (hc ξ)).1
      rintro _ ⟨η, rfl⟩
      exact ih η.val η.property
  have hs ξ : z ξ ∉ closure (range fun η : Iio ξ ↦ z η.val) ∧
      ∀ s ∈ range (fun η : Iio ξ ↦ z η.val), z ξ ∉ U (b s) := by
    have h := (hg _ (by rintro _ ⟨η, rfl⟩; exact hzE η.val) (hc ξ)).2
    rwa [← hz ξ] at h
  refine false_of_separated hperf z
    (fun ξ ↦ U (b (z ξ)) \ closure (range fun η : Iio ξ ↦ z η.val))
    (fun ξ ↦ (hU _).sdiff isClosed_closure) (fun ξ ↦ ⟨hb _ (hzE ξ), (hs ξ).1⟩) fun ξ ζ h ↦ ?_
  rcases lt_trichotomy ζ ξ with h' | h' | h'
  · exact (h.2 (subset_closure ⟨⟨ζ, h'⟩, rfl⟩)).elim
  · exact h'
  · exact ((hs ζ).2 _ ⟨⟨ξ, h'⟩, rfl⟩ h.1).elim

/-- An increasing cover witnessing failure of Lindelöfness on the closure of a countable set.
Repeating each value infinitely often gives a sequence with no isolated occurrences. -/
theorem exists_separable_obstruction [CountablyCompactSpace X] [PerfectlyNormalSpace X]
    (hL : ¬ LindelofSpace X) :
    ∃ (d : ℕ → X) (U : OmegaOne → Set X), (∀ k, {l | d l = d k}.Infinite) ∧
      (∀ a, IsOpen (U a)) ∧ Monotone U ∧ (closure (range d) ⊆ ⋃ a, U a) ∧
        ∀ a, ¬ closure (range d) ⊆ U a := by
  have hperf (s : Set X) (hs : IsClosed s) : IsGδ s := hs.isGδ
  obtain ⟨y, V, hV, hyV, hsep⟩ := exists_closure_rightSeparated hL
  obtain ⟨G, hGo, hG⟩ :=
    isGδ_iff_eq_iInter_nat.1 (hperf _ (isOpen_iUnion hV).isClosed_compl)
  have hW : (⋃ α, V α) = ⋃ n, (G n)ᶜ := by rw [← compl_iInter, ← hG, compl_compl]
  obtain ⟨m, hm⟩ : ∃ m, ¬{α | y α ∈ (G m)ᶜ}.Countable := by
    by_contra! h
    refine not_countable_univ ((countable_iUnion h).mono fun α _ ↦ ?_)
    have : y α ∈ ⋃ n, (G n)ᶜ := hW ▸ mem_iUnion.2 ⟨α, hyV α⟩
    simpa using this
  obtain ⟨C, hCS, hCc, hT⟩ := exists_countable_closure_uncountable hperf y V hV hyV hsep hm
  have hCne : C.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    rintro rfl
    exact hT (by simp)
  obtain ⟨c, rfl⟩ := hCc.exists_eq_range hCne
  let d (k : ℕ) : X := y (c k.unpair.1)
  have hoften (k : ℕ) : {l | d l = d k}.Infinite := by
    refine (infinite_range_of_injective (f := fun l ↦ Nat.pair k.unpair.1 l) fun l l' h ↦
      (Nat.pair_eq_pair.mp h).2).mono ?_
    rintro _ ⟨l, rfl⟩
    simp [d]
  have hdr : range d = y '' range c := by
    ext x
    constructor
    · rintro ⟨k, rfl⟩
      exact ⟨_, ⟨_, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨k, rfl⟩, rfl⟩
      exact ⟨Nat.pair k 0, by simp [d]⟩
  let U (a : OmegaOne) : Set X := ⋃ b ≤ a, V b
  have hU a : IsOpen (U a) := isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ hV b
  have hmU : Monotone U := fun a b h ↦
    iUnion₂_subset fun c hc ↦ subset_biUnion_of_mem (u := V) (show c ∈ Iic b from hc.trans h)
  have hd : closure (range d) ⊆ ⋃ a, U a := by
    have h1 : closure (range d) ⊆ (G m)ᶜ := closure_minimal (by
      rw [hdr]
      rintro _ ⟨_, ⟨k, rfl⟩, rfl⟩
      exact hCS ⟨k, rfl⟩) (hGo m).isClosed_compl
    intro x hx
    obtain ⟨a, ha⟩ := mem_iUnion.mp (hW ▸ mem_iUnion.mpr ⟨m, h1 hx⟩ : x ∈ ⋃ α, V α)
    exact mem_iUnion.mpr ⟨a, mem_iUnion₂.mpr ⟨a, le_rfl, ha⟩⟩
  refine ⟨d, U, hoften, hU, hmU, hd, fun a h ↦ ?_⟩
  refine hT ((OmegaOne.countable_Iic a).mono fun γ hγ ↦ ?_)
  by_contra hγa
  obtain ⟨b, hb, hγb⟩ := mem_iUnion₂.mp (h (hdr ▸ hγ.2))
  exact hsep b γ (hb.trans_lt (not_le.mp hγa)) (subset_closure hγb)

/-- In a perfectly normal space every closed set is an intersection of decreasing open
neighbourhoods, and even the closures of those neighbourhoods have the same intersection. -/
theorem exists_decreasing_neighbourhoods [PerfectlyNormalSpace X] {K : Set X} (hK : IsClosed K) :
    ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧ Antitone W ∧ (∀ n, K ⊆ W n) ∧
      ∀ x, (∀ n, x ∈ closure (W n)) → x ∈ K := by
  obtain ⟨O, hO, hKO⟩ := isGδ_iff_eq_iInter_nat.mp hK.isGδ
  choose Q hQo hKQ hQO using fun n ↦ normal_exists_closure_subset hK (hO n)
    (hKO ▸ iInter_subset O n)
  refine ⟨fun n ↦ ⋂ i ≤ n, Q i, fun n ↦ (finite_Iic n).isOpen_biInter fun i _ ↦ hQo i,
    fun n k h x hx ↦ mem_iInter₂.mpr fun i hi ↦ mem_iInter₂.mp hx i (le_trans hi h),
    fun n ↦ subset_iInter₂ fun i _ ↦ hKQ i, fun x hx ↦ ?_⟩
  rw [hKO]
  exact mem_iInter.mpr fun n ↦ hQO n (closure_mono
    (fun y (hy : y ∈ ⋂ i ≤ n, Q i) ↦ mem_iInter₂.mp hy n le_rfl) (hx n))

end TopologyByExample.SequentialFamily
