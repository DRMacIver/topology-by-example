/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# A tail-invariant uncountable λ-set

We take all finite modifications of a strictly eventually increasing family of length ω₁.
Every countable subset of this space is relatively Gδ.

The Lean proof in this file was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean; it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace


namespace TopologyByExample.OpenProblems.Solutions.TbeOp1778

/-- An element of the Baire space of sequences of natural numbers. -/
abbrev Seq := ℕ → ℕ

/-- A countable set of sequences has a common strict eventual upper bound. -/
theorem exists_bound (s : Set Seq) (hs : s.Countable) :
    ∃ b : Seq, ∀ x ∈ s, ∀ᶠ n in atTop, x n < b n := by
  rcases s.eq_empty_or_nonempty with rfl | h
  · exact ⟨0, by simp⟩
  obtain ⟨f, rfl⟩ := hs.exists_eq_range h
  refine ⟨fun n ↦ (Finset.range (n + 1)).sup (fun i ↦ f i n) + 1, ?_⟩
  rintro _ ⟨i, rfl⟩
  filter_upwards [eventually_ge_atTop i] with n hn
  exact Nat.lt_succ_of_le (Finset.le_sup (f := fun i ↦ f i n) (by simpa using hn))

/-- The diagonal bound used at a single countable ordinal stage. -/
def step (a : OmegaOne) (prev : ∀ i, i < a → Seq) : Seq :=
  (exists_bound (range fun i : Iio a ↦ prev i i.property)
    (by have := (OmegaOne.countable_Iio a).to_subtype; exact countable_range _)).choose

/-- A strictly eventually increasing sequence of length ω₁. -/
def scale : OmegaOne → Seq := wellFounded_lt.fix step

private theorem scale_lt {a b : OmegaOne} (h : a < b) :
    ∀ᶠ n in atTop, scale a n < scale b n := by
  have hi : scale b = step b (fun i _ ↦ scale i) := WellFounded.fix_eq _ _ _
  rw [hi]
  have := (OmegaOne.countable_Iio b).to_subtype
  exact (exists_bound _ (countable_range _)).choose_spec _ ⟨⟨a, h⟩, rfl⟩

/-- The space of all finite modifications of members of the scale. -/
def Carrier : Set Seq := {x | ∃ i, x =ᶠ[atTop] scale i}

/-- The eventual-equality class of a sequence, in the ambient space. -/
def tailClass (a : Seq) : Set Seq := {x | x =ᶠ[atTop] a}

/-- Each eventual-equality class is countable. -/
theorem countable_tailClass (a : Seq) : (tailClass a).Countable := by
  let patch (n : ℕ) (p : Fin n → ℕ) (i : ℕ) := if h : i < n then p ⟨i, h⟩ else a i
  refine (countable_iUnion (fun n ↦ countable_range (patch n))).mono ?_
  intro x hx
  obtain ⟨n, hn⟩ := eventually_atTop.1 hx
  refine mem_iUnion.2 ⟨n, fun i ↦ x i, funext fun i ↦ ?_⟩
  by_cases hi : i < n
  · simp [patch, hi]
  · simp [patch, hi, hn i (le_of_not_gt hi)]

/-- Membership of the constructed space is preserved by eventual equality. -/
theorem mem_carrier_of_eventuallyEq {x y : Seq} (hy : y ∈ Carrier) (h : x =ᶠ[atTop] y) :
    x ∈ Carrier := by
  obtain ⟨i, hi⟩ := hy
  exact ⟨i, h.trans hi⟩

private def index (x : Carrier) : OmegaOne := x.property.choose

private theorem index_spec (x : Carrier) : x.val =ᶠ[atTop] scale (index x) :=
  x.property.choose_spec

private theorem scale_injective : Function.Injective scale := by
  intro a b h
  rcases lt_trichotomy a b with hab | he | hba
  · obtain ⟨n, hn⟩ := (scale_lt hab).exists
    simp [h] at hn
  · exact he
  · obtain ⟨n, hn⟩ := (scale_lt hba).exists
    simp [h] at hn

/-- The constructed space is uncountable. -/
theorem uncountable_carrier : Uncountable Carrier :=
  (show Function.Injective (fun i ↦ (⟨scale i, i, .rfl⟩ : Carrier)) from
    fun _ _ h ↦ scale_injective (congrArg Subtype.val h)).uncountable

private theorem low_gdelta (b : OmegaOne) : IsGδ {x : Carrier | index x < b} := by
  let U (k : ℕ) : Set Carrier := ⋃ n ≥ k, {x | x.val n < scale b n}
  have hopen (k : ℕ) : IsOpen (U k) := by
    refine isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ?_
    exact (isOpen_discrete (Iio (scale b n))).preimage
      ((continuous_apply (A := fun _ : ℕ ↦ ℕ) n).comp continuous_subtypeVal)
  suffices {x : Carrier | index x < b} = ⋂ k, U k by
    rw [this]
    exact .iInter_of_isOpen hopen
  ext x
  simp only [mem_ofPred_eq, mem_iInter, U, mem_iUnion, exists_prop]
  constructor
  · intro hx k
    obtain ⟨n, hkn, he, hlt⟩ := ((eventually_ge_atTop k).and
      ((index_spec x).and (scale_lt hx))).exists
    exact ⟨n, hkn, he ▸ hlt⟩
  · intro hx
    by_contra! h
    have hle : ∀ᶠ n in atTop, scale b n ≤ scale (index x) n := by
      rcases h.eq_or_lt with h | h
      · simp [h]
      · exact (scale_lt h).mono fun _ hn ↦ hn.le
    obtain ⟨k, hk⟩ := eventually_atTop.1 (hle.and (index_spec x))
    obtain ⟨n, hn, hl⟩ := hx k
    obtain ⟨h1, h2⟩ := hk n hn
    exact (h2 ▸ hl).not_ge h1

/-- Every countable subset of the constructed space is relatively Gδ. -/
theorem isGdelta_countable {A : Set Carrier} (hA : A.Countable) : IsGδ A := by
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (hA.image index)
  obtain ⟨b, hcb⟩ := exists_gt c
  let L : Set Carrier := {x | index x < b}
  have hAL : A ⊆ L := fun _ hx ↦ (hc (mem_image_of_mem _ hx)).trans_lt hcb
  have hL : L.Countable := by
    refine (((OmegaOne.countable_Iio b).biUnion (fun i _ ↦ countable_tailClass (scale i))).preimage
      Subtype.val_injective).mono ?_
    intro x hx
    exact mem_iUnion.2 ⟨index x, mem_iUnion.2 ⟨hx, index_spec x⟩⟩
  have hcut : IsGδ (⋂ x ∈ L \ A, ({x}ᶜ : Set Carrier)) :=
    .biInter_of_isOpen (hL.mono sdiff_subset) fun _ _ ↦ isClosed_singleton.isOpen_compl
  have he : A = L ∩ ⋂ x ∈ L \ A, ({x}ᶜ : Set Carrier) := by
    ext x
    simp only [mem_inter_iff, mem_iInter, Set.mem_sdiff, mem_compl_iff, mem_singleton_iff]
    grind [Subset]
  rw [he]
  exact (low_gdelta b).inter hcut

end TopologyByExample.OpenProblems.Solutions.TbeOp1778
