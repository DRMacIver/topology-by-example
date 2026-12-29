/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofBranches.Tracks

/-!
# A space of words, paired endpoints and ordinary branches

At each special endpoint take a sequence of words as a neighbourhood with its limit. At
ordinary labels use the Cantor label topology, allowing deletion of all short words.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LindelofBranches

open TopologicalSpace

open Solutions.TbeOp0906

/-- Use one paired track on each special branch. -/
def Palette.track (P : Palette) (r : Orders) : Track (P.address r) r :=
  Classical.choice (exists_track _ _)

/-- Finite words, the two endpoints of each special branch, and ordinary labels. -/
inductive Canopy (P : Palette)
  | word (w : List Bool)
  | tip (r : Orders) (b : Bool)
  | plain (q : P.base)

namespace Canopy

variable {P : Palette}

/-- Word number n in the track leading to an endpoint. -/
def path (P : Palette) (r : Orders) (b : Bool) (n : ℕ) : List Bool :=
  pre (P.address r) ((P.track r).pos b n)

/-- The label recorded at a point. The two tips of a branch record the same label. -/
def tag : Canopy P → Label
  | word w => ink w
  | tip r _ => (P.address r, (P.track r).prof)
  | plain q => q.val

/-- Discard the words of length at most N. -/
def tall (N : ℕ) : Canopy P → Prop
  | word w => N < w.length
  | _ => True

/-- Discarding more words shrinks the set. -/
theorem tall_mono {n m : ℕ} (h : n ≤ m) (z : Canopy P) : tall m z → tall n z := by
  cases z with
  | word w => exact fun hz => h.trans_lt hz
  | _ => exact id

/-- The topology of the branch space. -/
instance : TopologicalSpace (Canopy P) where
  IsOpen U :=
    (∀ r b, tip r b ∈ U → ∀ᶠ n in atTop, word (path P r b n) ∈ U) ∧
    (∀ q, plain q ∈ U → ∃ V ∈ 𝓝 q.val, ∃ N, ∀ z, tag z ∈ V → tall N z → z ∈ U)
  isOpen_univ := ⟨fun _ _ _ => Eventually.of_forall fun _ => trivial,
    fun _ _ => ⟨univ, univ_mem, 0, fun _ _ _ => trivial⟩⟩
  isOpen_inter U W hU hW := by
    refine ⟨fun r b h => (hU.1 r b h.1).and (hW.1 r b h.2), ?_⟩
    intro q h
    obtain ⟨V, hV, n, hn⟩ := hU.2 q h.1
    obtain ⟨Y, hY, m, hm⟩ := hW.2 q h.2
    exact ⟨V ∩ Y, inter_mem hV hY, max n m, fun z hz ht =>
      ⟨hn z hz.1 (tall_mono (le_max_left _ _) z ht),
        hm z hz.2 (tall_mono (le_max_right _ _) z ht)⟩⟩
  isOpen_sUnion A hA := by
    constructor
    · rintro r b ⟨U, hU, hr⟩
      exact ((hA U hU).1 r b hr).mono fun n hn => ⟨U, hU, hn⟩
    · rintro q ⟨U, hU, hq⟩
      obtain ⟨V, hV, n, hn⟩ := (hA U hU).2 q hq
      exact ⟨V, hV, n, fun z hz ht => ⟨U, hU, hn z hz ht⟩⟩

/-- Ordinary labels have pullback neighbourhoods in the label space. -/
theorem plain_open {U : Set (Canopy P)} (ho : IsOpen U) {q : P.base} (hq : plain q ∈ U) :
    ∃ V ∈ 𝓝 q.val, ∃ N, ∀ z, tag z ∈ V → tall N z → z ∈ U :=
  ho.2 q hq

/-- Every finite word is isolated. -/
theorem word_open (w : List Bool) : IsOpen ({word w} : Set (Canopy P)) :=
  ⟨fun _ _ h => (by cases h), fun _ h => by cases h⟩

/-- A tip with any tail of its sequence is open. -/
theorem tip_open (r : Orders) (b : Bool) (n : ℕ) :
    IsOpen (insert (tip r b) ((fun k => word (path P r b k)) '' Ici n) : Set (Canopy P)) := by
  constructor
  · rintro s c (he | ⟨k, _, he⟩)
    · obtain ⟨rfl, rfl⟩ := tip.inj he
      filter_upwards [eventually_ge_atTop n] with k hk using Or.inr ⟨k, hk, rfl⟩
    · cases he
  · rintro q (he | ⟨k, _, he⟩) <;> cases he

/-- Each of the paired sequences converges to its own endpoint. -/
theorem tip_limit (r : Orders) (b : Bool) :
    Tendsto (fun n => word (path P r b n)) atTop (𝓝 (tip r b : Canopy P)) :=
  tendsto_nhds.mpr fun _ hU hr => hU.1 r b hr

/-- Sets from the label topology with short words removed are open. -/
theorem window_open {V : Set Label} (ho : IsOpen V) (N : ℕ) :
    IsOpen {z : Canopy P | tag z ∈ V ∧ tall N z} := by
  constructor
  · intro r b h
    have hl := ((P.track r).long b).eventually (eventually_gt_atTop N)
    have ht := ((P.track r).converge b).eventually (ho.mem_nhds h.1)
    filter_upwards [hl, ht] with k hk htk using ⟨htk, by simpa [tall, path] using hk⟩
  · exact fun q h => ⟨V, ho.mem_nhds h.1, N, fun _ hz ht => ⟨hz, ht⟩⟩

/-- Any label neighbourhood can be imposed at a non-word point with a finite length cutoff. -/
theorem window {z : Canopy P} (h : ∀ w, z ≠ word w) {V : Set Label} (hv : V ∈ 𝓝 (tag z))
    (N : ℕ) : {p | tag p ∈ V ∧ tall N p} ∈ 𝓝 z := by
  obtain ⟨W, hw, ho, hz⟩ := mem_nhds_iff.mp hv
  have ht : tall N z := by
    cases z with
    | word w => exact (h w rfl).elim
    | _ => trivial
  exact mem_of_superset ((window_open (P := P) ho N).mem_nhds ⟨hz, ht⟩)
    fun _ hp => ⟨hw hp.1, hp.2⟩

/-- The finite words are dense. -/
theorem dense_words : DenseRange (word (P := P)) := by
  intro z
  refine mem_closure_iff.mpr fun U hU hz => ?_
  cases z with
  | word w => exact ⟨_, hz, w, rfl⟩
  | tip r b =>
    obtain ⟨n, hn⟩ := ((tip_limit (P := P) r b).eventually (hU.mem_nhds hz)).exists
    exact ⟨_, hn, _, rfl⟩
  | plain q =>
    obtain ⟨V, hV, N, hv⟩ := plain_open hU hz
    obtain ⟨w, hw, hk⟩ := ink_dense q.val
    obtain ⟨n, hn, hl⟩ := ((hk.eventually hV).and
      (hw.eventually (eventually_gt_atTop N))).exists
    exact ⟨_, hv (word (w n)) hn hl, w n, rfl⟩

/-- The branch space is separable. -/
instance : SeparableSpace (Canopy P) :=
  ⟨⟨_, countable_range word, dense_words⟩⟩

end Canopy

end TopologyByExample.OpenProblems.Resolved.LindelofBranches
