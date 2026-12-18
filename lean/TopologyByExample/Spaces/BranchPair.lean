/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Sequences
public import Mathlib.Data.Set.Countable

/-!
# Two limits on the binary tree

Each branch converges to a designated limit. Branches eventually equal to
false go left and all other branches go right. Both classes are dense, so
the Baire category theorem precludes disjoint open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BranchPair

/-- The finite words and two limits. -/
inductive Space
  /-- An isolated finite word. -/
  | dot (s : List Bool)
  /-- Limit of branches eventually false. -/
  | left
  /-- Limit of branches infinitely often true. -/
  | right

open Space

private def code : Space → Bool ⊕ List Bool
  | dot s => .inr s
  | left => .inl false
  | right => .inl true

instance : Countable Space :=
  Function.Injective.countable (f := code) (by
    intro x y
    cases x <;> cases y <;> simp [code])

/-- An infinite binary word. -/
abbrev Branch := ℕ → Bool

/-- The first n bits of a branch. -/
def «prefix» (b : Branch) (n : ℕ) : List Bool := (List.range n).map b

@[simp] theorem length_prefix (b : Branch) (n : ℕ) : («prefix» b n).length = n := by
  simp [«prefix»]

/-- Branches assigned to the left limit. -/
def Left (b : Branch) : Prop := ∀ᶠ n in atTop, b n = false

instance : TopologicalSpace Space where
  IsOpen U := (left ∈ U → ∀ b, Left b → ∀ᶠ n in atTop, dot («prefix» b n) ∈ U) ∧
    (right ∈ U → ∀ b, ¬ Left b → ∀ᶠ n in atTop, dot («prefix» b n) ∈ U)
  isOpen_univ := ⟨fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
    fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv :=
    ⟨fun h b hb ↦ (hu.1 h.1 b hb).and (hv.1 h.2 b hb),
    fun h b hb ↦ (hu.2 h.1 b hb).and (hv.2 h.2 b hb)⟩
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨U, hu, hl⟩ b hb
      exact ((hs U hu).1 hl b hb).mono fun _ hn ↦ ⟨U, hu, hn⟩
    rintro ⟨U, hu, hr⟩ b hb
    exact ((hs U hu).2 hr b hb).mono fun _ hn ↦ ⟨U, hu, hn⟩

/-- Every finite word is isolated. -/
theorem open_dot (s : List Bool) : IsOpen ({dot s} : Set Space) := by
  constructor <;> simp

private theorem lift_seq {S : Set Space} {p : Space} {b : Branch}
    (h : ∀ k : ℕ, ∃ n ≥ k, dot («prefix» b n) ∈ S)
    (ht : ∀ U : Set Space, IsOpen U → p ∈ U → ∀ᶠ n in atTop, dot («prefix» b n) ∈ U) :
    p ∈ seqClosure S := by
  choose f hf hm using h
  have hh : Tendsto f atTop atTop := tendsto_atTop_mono hf tendsto_id
  exact ⟨fun n ↦ dot («prefix» b (f n)), hm,
    tendsto_nhds.mpr fun U hu hx ↦ hh.eventually (ht _ hu hx)⟩

instance : FrechetUrysohnSpace Space := by
  constructor
  intro S p hp
  by_cases h : p ∈ S
  · exact subset_seqClosure h
  cases p with
  | dot s =>
    obtain ⟨_, rfl, hs⟩ := mem_closure_iff.mp hp _ (open_dot s) rfl
    exact (h hs).elim
  | left =>
    have hb : ∃ b, Left b ∧ ∀ k : ℕ, ∃ n ≥ k, dot («prefix» b n) ∈ S := by
      by_contra! hn
      have ho : IsOpen (Sᶜ \ {right}) := by
        refine ⟨fun _ b hl ↦ ?_, fun hr ↦ (hr.2 rfl).elim⟩
        obtain ⟨k, hk⟩ := hn b hl
        exact (eventually_ge_atTop k).mono fun n hnk ↦ ⟨hk n hnk, by simp⟩
      obtain ⟨_, hu, hs⟩ := mem_closure_iff.mp hp _ ho ⟨h, by simp⟩
      exact hu.1 hs
    obtain ⟨b, hl, hm⟩ := hb
    exact lift_seq hm fun _ hu hx ↦ hu.1 hx b hl
  | right =>
    have hb : ∃ b, ¬ Left b ∧ ∀ k : ℕ, ∃ n ≥ k, dot («prefix» b n) ∈ S := by
      by_contra! hn
      have ho : IsOpen (Sᶜ \ {left}) := by
        refine ⟨fun hl ↦ (hl.2 rfl).elim, fun _ b hr ↦ ?_⟩
        obtain ⟨k, hk⟩ := hn b hr
        exact (eventually_ge_atTop k).mono fun n hnk ↦ ⟨hk n hnk, by simp⟩
      obtain ⟨_, hu, hs⟩ := mem_closure_iff.mp hp _ ho ⟨h, by simp⟩
      exact hu.1 hs
    obtain ⟨b, hr, hm⟩ := hb
    exact lift_seq hm fun _ hu hx ↦ hu.2 hx b hr

private def hits (U : Set Space) (k : ℕ) : Set Branch :=
  {b | ∃ n ≥ k, dot («prefix» b n) ∈ U}

private theorem hits_open (U : Set Space) (k : ℕ) : IsOpen (hits U k) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro b ⟨n, hn, hm⟩
  have he : ∀ᶠ a : Branch in 𝓝 b, ∀ i ∈ Iio n, a i = b i := by
    refine (eventually_all_finite (finite_Iio n)).mpr fun i _ ↦ ?_
    have ho : IsOpen ({b i} : Set Bool) := isOpen_discrete _
    exact (ho.preimage (show Continuous (fun a : Branch ↦ a i) from continuous_apply i)).mem_nhds
      (show b i = b i from rfl)
  refine he.mono fun a ha ↦ ⟨n, hn, ?_⟩
  have h : «prefix» a n = «prefix» b n :=
    List.map_congr_left fun i hi ↦ ha i (List.mem_range.mp hi)
  rwa [h]

private theorem hits_dense (U : Set Space) (k : ℕ) (v : Bool)
    (hu : ∀ b : Branch, (∀ᶠ n in atTop, b n = v) →
      ∀ᶠ n in atTop, dot («prefix» b n) ∈ U) : Dense (hits U k) := by
  intro b
  let f (m : ℕ) : Branch := fun i ↦ if i < m then b i else v
  have ht : Tendsto f atTop (𝓝 b) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    exact (eventually_gt_atTop i).mono fun m hm ↦ by simp [f, hm]
  refine mem_closure_of_tendsto ht (Eventually.of_forall fun m ↦ ?_)
  have hh : ∀ᶠ i in atTop, f m i = v :=
    (eventually_ge_atTop m).mono fun i hi ↦ by simp [f, not_lt.mpr hi]
  exact ((eventually_ge_atTop k).and (hu _ hh)).exists

/-- The Baire category theorem forces the limit neighbourhoods to intersect. -/
theorem not_t2 : ¬ T2Space Space := by
  intro _
  obtain ⟨U, V, hu, hv, hl, hr, hd⟩ := t2_separation (show left ≠ right by simp)
  have hU (k : ℕ) := hits_dense U k false (hu.1 hl)
  have hV (k : ℕ) : Dense (hits V k) := by
    apply hits_dense _ _ true
    intro b hb
    apply hv.2 hr b
    intro hh
    obtain ⟨n, ht, hf⟩ := (hb.and hh).exists
    exact Bool.false_ne_true (hf.symm.trans ht)
  have : BaireSpace (ℕ → Bool) := BaireSpace.of_t2Space_locallyCompactSpace
  obtain ⟨b, hb⟩ := (dense_iInter_of_isOpen
    (fun k ↦ (hits_open U k).inter (hits_open V k))
    (fun k ↦ (hU k).inter_of_isOpen_left (hV k) (hits_open U k))).nonempty
  by_cases h : Left b
  · obtain ⟨k, hk⟩ := eventually_atTop.mp (hu.1 hl b h)
    obtain ⟨n, hn, hm⟩ := (mem_iInter.mp hb k).2
    exact disjoint_left.mp hd (hk _ hn) hm
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hv.2 hr b h)
  obtain ⟨n, hn, hm⟩ := (mem_iInter.mp hb k).1
  exact disjoint_left.mp hd hm (hk _ hn)

end TopologyByExample.BranchPair
