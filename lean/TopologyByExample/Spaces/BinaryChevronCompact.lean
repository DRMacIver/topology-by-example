/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BinaryChevron
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.Sequences
import Mathlib.Data.Set.Countable
import Mathlib.Data.Fintype.Option

/-!
# Compactness and sequential compactness of the binary trees

For an ultrafilter, assemble a node from the observations that stabilise.
For a sequence we need only stabilise countably many bits, those at first
differences of pairs of terms, and then assemble the stable whole prefixes.
This second argument also works in the coarsening by finite coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BinaryChevron

universe u
variable {I : Type u} [LinearOrder I] {whole : Bool} {α : Type*}
  {l : Filter α} {v : α → Tree I whole} {wide : Bool}

private def Settled (l : Filter α) (v : α → Tree I whole) (wide : Bool) (i : I) : Prop :=
  ∃ z : Tree I whole, z.val i ≠ none ∧
    ∀ᶠ a in l, ∀ j, observes wide i j → (v a).val j = z.val j

private def First (x y : Tree I whole) (i : I) : Prop :=
  x.val i ≠ y.val i ∧ ∀ j < i, x.val j = y.val j

private def Stable (l : Filter α) (v : α → Tree I whole) (wide : Bool) : Prop :=
  ∀ i, (wide = false ∨ ∃ a b, First (v a) (v b) i) → ∃ d, ∀ᶠ a in l, (v a).val i = d

private theorem observes_le {i j : I} (h : observes wide i j) : j ≤ i :=
  h.elim le_of_eq And.right

variable [NeBot l]

private theorem Settled.initial (h : Stable l v wide) {i j : I}
    (hi : Settled l v wide i) (hji : j ≤ i) : Settled l v wide j := by
  obtain ⟨z, hz, he⟩ := hi
  cases wide with
  | true =>
    exact ⟨z, z.initial hji hz, he.mono fun a ha k hk ↦
      ha k (Or.inr ⟨rfl, (observes_le hk).trans hji⟩)⟩
  | false =>
    obtain ⟨d, hd⟩ := h j (Or.inl rfl)
    obtain ⟨a, ha, had⟩ := (he.and hd).exists
    refine ⟨v a, (v a).initial hji ?_, hd.mono fun b hb k hk ↦ ?_⟩
    · rw [ha i (Or.inl rfl)]
      exact hz
    · have hkj := hk.resolve_right fun h' ↦ Bool.false_ne_true h'.1
      subst k
      exact hb.trans had.symm

private theorem assemble (h : Stable l v wide) :
    ∃ x : Tree I whole, (∀ i, x.val i ≠ none ↔ Settled l v wide i) ∧
      ∀ i, x.val i ≠ none → ∀ᶠ a in l, ∀ j, observes wide i j → (v a).val j = x.val j := by
  classical
  have entry (i : I) : ∃ d, (d ≠ none ↔ Settled l v wide i) ∧
      (d ≠ none → ∀ᶠ a in l, (v a).val i = d) := by
    by_cases hi : Settled l v wide i
    · obtain ⟨z, hz, he⟩ := hi
      exact ⟨z.val i, iff_of_true hz ⟨z, hz, he⟩,
        fun _ ↦ he.mono fun _ ha ↦ ha i (Or.inl rfl)⟩
    · exact ⟨none, iff_of_false (fun hn ↦ hn rfl) hi, fun hn ↦ (hn rfl).elim⟩
  choose d hd hfix using entry
  let x : Tree I whole := ⟨d,
    fun j i hji hi ↦ (hd j).mpr (((hd i).mp hi).initial h hji)⟩
  refine ⟨x, hd, fun i hi ↦ ?_⟩
  obtain ⟨z, _, he⟩ := (hd i).mp hi
  refine he.mono fun a ha j hj ↦ (ha j hj).trans ?_
  obtain ⟨b, hb, hb'⟩ := (he.and (hfix j (x.initial (observes_le hj) hi))).exists
  exact (hb j hj).symm.trans hb'

variable [WellFoundedLT I]

private theorem frequent_avoid (h : Stable l v wide) {x : Tree I whole}
    (hx : ∀ i, x.val i ≠ none ↔ Settled l v wide i) : ∃ᶠ a in l, v a ∈ avoid x := by
  intro he
  have ext : ∀ᶠ a in l, Prefix x (v a) ∧ v a ≠ x :=
    he.mono fun a ha ↦ ⟨by_contra fun hn ↦ ha (fun hp ↦ (hn hp).elim),
      fun e ↦ ha (fun _ ↦ e)⟩
  let D := {i | x.val i = none}
  have hD : D.Nonempty := by
    obtain ⟨a, hp, hn⟩ := ext.exists
    obtain ⟨i, hi, _⟩ := first_difference hn
    exact ⟨i, by_contra fun h' ↦ hi (hp i h')⟩
  let i := wellFounded_lt.min D hD
  have hi : x.val i = none := wellFounded_lt.min_mem D hD
  have step : ∀ᶠ a in l, (v a).val i ≠ none ∧ ∀ j < i, (v a).val j = x.val j := by
    refine ext.mono fun a ha ↦ ⟨fun hblank ↦ ha.2 (Tree.ext (funext fun j ↦ ?_)),
      fun j hj ↦ ha.1 j (fun he' ↦ wellFounded_lt.not_lt_min D (show j ∈ D from he') hj)⟩
    by_cases hj : x.val j ≠ none
    · exact ha.1 j hj
    have hij : i ≤ j := le_of_not_gt (wellFounded_lt.not_lt_min D
      (show j ∈ D from not_not.mp hj))
    exact (show (v a).val j = none from
      by_contra fun hj' ↦ (v a).initial hij hj' hblank).trans (not_not.mp hj).symm
  have fixed : ∃ d, ∀ᶠ a in l, (v a).val i = d := by
    obtain ⟨a, _, ha⟩ := step.exists
    by_cases hf : ∃ a b, First (v a) (v b) i
    · exact h i (Or.inr hf)
    exact ⟨(v a).val i, step.mono fun b hb ↦ by_contra fun hn ↦
      hf ⟨b, a, hn, fun j hj ↦ (hb.2 j hj).trans (ha j hj).symm⟩⟩
  obtain ⟨d, hd⟩ := fixed
  obtain ⟨a, ⟨hai, ha⟩, had⟩ := (step.and hd).exists
  refine (hx i).mpr ⟨v a, hai, (step.and hd).mono fun b hb j hj ↦ ?_⟩ hi
  rcases (observes_le hj).eq_or_lt with rfl | hji
  · exact hb.2.trans had.symm
  · exact (hb.1.2 j hji).trans (ha j hji).symm

omit [WellFoundedLT I] in
private theorem ultrafilter_stable (l : Ultrafilter (Tree I whole)) :
    Stable (l : Filter (Tree I whole)) id whole := by
  intro i _
  obtain ⟨d, hd⟩ := (l.map fun x ↦ x.val i).eq_pure_of_finite
  refine ⟨d, ?_⟩
  change {d} ∈ l.map fun x ↦ x.val i
  rw [hd]
  exact mem_pure.mpr rfl

/-- Each ultrafilter converges to the node assembled from the observations it fixes. -/
instance : CompactSpace (Tree I whole) where
  isCompact_univ := isCompact_iff_ultrafilter_le_nhds'.mpr fun l _ ↦ by
    have hs := ultrafilter_stable l
    obtain ⟨x, hx, hv⟩ := assemble hs
    exact ⟨x, mem_univ _, tendsto_id'.mp (tendsto hv (frequent_avoid hs hx).eventually)⟩

/-- A limit extending the centre strictly can be replaced by the centre itself. -/
theorem isCompact_basic (x : Tree I whole) {F : Finset I} (hF : ∀ i ∈ F, x.val i ≠ none) :
    IsCompact (basic x F) := by
  refine isCompact_iff_ultrafilter_le_nhds'.mpr fun l hl ↦ ?_
  have hs := ultrafilter_stable l
  obtain ⟨y, hy, hv⟩ := assemble hs
  have hc : y ∈ cylinder x F := by
    intro i hi j hj
    have hz : y.val i ≠ none := (hy i).mpr ⟨x, hF i hi, mem_of_superset hl
      (fun _ h ↦ h.1 i hi)⟩
    have he : ∀ᶠ z in l, z ∈ basic x F := hl
    obtain ⟨z, hzx, hzy⟩ := (he.and (hv i hz)).exists
    exact (hzy j hj).symm.trans (hzx.1 i hi j hj)
  by_cases ha : y ∈ avoid x
  · exact ⟨y, ⟨hc, ha⟩, tendsto_id'.mp (tendsto hv (frequent_avoid hs hy).eventually)⟩
  have hp : Prefix x y := by_contra fun h ↦ ha fun h' ↦ (h h').elim
  refine ⟨x, mem_basic x F, tendsto_id'.mp (tendsto (v := id) (fun i hi ↦ ?_)
    (mem_of_superset hl inter_subset_right))⟩
  have hi' : y.val i ≠ none := (hp i hi).symm ▸ hi
  exact (hv i hi').mono fun _ he j hj ↦
    (he j hj).trans (hp j (x.initial (observes_le hj) hi))

/-- Both topologies have a basis of compact open neighbourhoods. -/
instance : PrespectralSpace (Tree I whole) where
  isTopologicalBasis := isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx hu ↦ by
    obtain ⟨F, hF, hf⟩ := hu x hx
    exact ⟨_, ⟨isOpen_basic x hF, isCompact_basic x hF⟩, mem_basic x F, hf⟩

omit [WellFoundedLT I] in
private theorem subsequence_stable (u : ℕ → Tree I whole) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Stable atTop (u ∘ φ) true := by
  let D := ⋃ n : ℕ, ⋃ m : ℕ, {i | First (u n) (u m) i}
  have count : D.Countable := by
    refine countable_iUnion fun n ↦ countable_iUnion fun m ↦
      Set.Subsingleton.countable fun i hi j hj ↦ ?_
    exact le_antisymm (le_of_not_gt fun h ↦ hj.1 (hi.2 j h)) (le_of_not_gt fun h ↦
      hi.1 (hj.2 i h))
  have := count.to_subtype
  let : TopologicalSpace (Option Bool) := ⊥
  let : DiscreteTopology (Option Bool) := ⟨rfl⟩
  let code (n : ℕ) (i : D) := (u n).val i.val
  obtain ⟨d, φ, hφ, hd⟩ := CompactSpace.tendsto_subseq code
  refine ⟨φ, hφ, fun i hi ↦ ?_⟩
  obtain ⟨a, b, he⟩ := hi.resolve_left (Ne.symm Bool.false_ne_true)
  let j : D := ⟨i, mem_iUnion.mpr ⟨φ a, mem_iUnion.mpr ⟨φ b, he⟩⟩⟩
  have h := tendsto_pi_nhds.mp hd j
  rw [nhds_discrete, tendsto_pure] at h
  exact ⟨d j, h⟩

/-- Only countably many first differences need be stabilised to obtain a convergent
subsequence, regardless of the height of the tree. -/
instance : SeqCompactSpace (Tree I whole) where
  isSeqCompact_univ := by
    intro u _
    obtain ⟨φ, hφ, hs⟩ := subsequence_stable u
    obtain ⟨x, hx, hv⟩ := assemble hs
    obtain ⟨ψ, hψ, he⟩ := extraction_of_frequently_atTop (frequent_avoid hs hx)
    refine ⟨x, mem_univ _, φ ∘ ψ, hφ.comp hψ, tendsto (fun i hi ↦ ?_)
      (Eventually.of_forall he)⟩
    exact (hψ.tendsto_atTop.eventually (hv i hi)).mono fun _ ha j hj ↦
      ha j (Or.inr ⟨rfl, observes_le hj⟩)

end TopologyByExample.BinaryChevron
