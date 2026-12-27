/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveMADCompact
import TopologyByExample.Theorems.TinyBundle015

/-!
# Relabelling a maximal almost disjoint family

Vary the injection assigning points to the countably infinite blocks of
`InjectiveMAD`. Compact sets are closed and meet only finitely many blocks
in infinite sets, independently of the choice of labels. We use the same
underlying family so that the diagonal argument for its supports applies
unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.RelabelledBlocks

open InjectiveMAD (Block)

/-- Assign a different point to each block. -/
abbrev Labels := Block ↪ InjectiveMAD.Space

/-- The point set with the topology specified by the new labels. -/
def Space (_ : Labels) := InjectiveMAD.Space

variable {f : Labels}

/-- The point assigned to a block. -/
def label (f : Labels) (A : Block) : Space f := f A

/-- A block as a subset of the relabelled space. -/
def block (f : Labels) (A : Block) : Set (Space f) := A.val

theorem label_injective (f : Labels) : Function.Injective (label f) := f.injective

instance : TopologicalSpace (Space f) where
  IsOpen U := ∀ A : Block, label f A ∈ U → (block f A \ U).Finite
  isOpen_univ _ _ := by rw [sdiff_univ]; exact finite_empty
  isOpen_inter U V hu hv A hx := by
    refine ((hu A hx.1).union (hv A hx.2)).subset ?_
    exact fun _ h ↦ (not_and_or.mp h.2).imp (And.intro h.1) (And.intro h.1)
  isOpen_sUnion S h A ha := by
    obtain ⟨U, hu, hx⟩ := ha
    exact (h U hu A hx).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

instance : T1Space (Space f) where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro A _
    exact (finite_singleton x).subset fun _ h ↦ not_not.mp h.2

/-- The supporting blocks are precisely the tests for closedness. -/
theorem closed_iff {s : Set (Space f)} :
    IsClosed s ↔ ∀ A ∈ InjectiveMAD.support s, label f A ∈ s := by
  rw [← isOpen_compl_iff]
  constructor
  · intro h A ha
    by_contra hn
    exact ha ((h A hn).subset fun _ hx ↦ ⟨hx.1, not_not.mpr hx.2⟩)
  intro h A hn
  rw [sdiff_compl]
  exact not_infinite.mp (fun hi ↦ hn (h A hi))

/-- The block with its label is compact, and remains closed if we omit
any of its points other than the label. -/
theorem closed_insert {A : Block} {s : Set (Space f)} (hs : s ⊆ block f A) :
    IsClosed (insert (label f A) s) := by
  apply isOpen_compl_iff.mp
  intro B hb
  have he : B ≠ A := fun h ↦ hb (Or.inl (congrArg (label f) h))
  refine ((show (block f B ∩ block f A).Finite from
    InjectiveMAD.finite_inter he).insert (label f A)).subset ?_
  exact fun _ hx ↦ (not_not.mp hx.2).imp id fun h ↦ ⟨hx.1, hs h⟩

instance : KCSpace (Space f) where
  isClosed_of_isCompact K hk := by
    apply closed_iff.mpr
    intro A ha
    have hi : (block f A ∩ K).Infinite := ha
    obtain ⟨y, hy, h⟩ := hi.exists_accPt_of_subset_isCompact hk inter_subset_right
    by_contra hn
    let T := (block f A ∩ K) \ {y}
    have hc := closed_insert (A := A) (show T ⊆ block f A from sdiff_subset.trans inter_subset_left)
    have hny : y ∈ (insert (label f A) T)ᶜ :=
      fun he ↦ he.elim (fun he ↦ hn (he ▸ hy)) fun hm ↦ hm.2 rfl
    obtain ⟨_, ⟨hz, hzu⟩, hne⟩ := accPt_iff_nhds.mp h _ (hc.isOpen_compl.mem_nhds hny)
    exact hz (Or.inr ⟨hzu, hne⟩)

/-- Convergence of a block along the cofinite filter. -/
theorem tendsto_block (f : Labels) (A : Block) :
    Tendsto (Subtype.val : block f A → Space f) cofinite (𝓝 (label f A)) := by
  intro U hu
  obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  refine ((hv A hx).preimage Subtype.val_injective.injOn).subset ?_
  exact fun x hn ↦ ⟨x.property, fun h ↦ hn (hvu h)⟩

instance : SequentialSpace (Space f) where
  isClosed_of_seq s hs := by
    apply closed_iff.mpr
    intro A ha
    have hi : (block f A ∩ s).Infinite := ha
    let e := hi.natEmbedding
    let g (n : ℕ) : block f A := ⟨(e n).val, (e n).property.1⟩
    have hg : Function.Injective g := fun _ _ h ↦
      e.injective (Subtype.ext (congrArg (fun y : block f A ↦ y.val) h))
    exact hs (fun n ↦ (e n).property.2)
      ((tendsto_block f A).comp (hg.tendsto_cofinite.mono_left atTop_le_cofinite))

/-- Repeatedly include the blocks of the labels already present. -/
theorem countable_open (x : Space f) : ∃ U : Set (Space f), IsOpen U ∧ x ∈ U ∧ U.Countable := by
  let T : ℕ → Set (Space f) :=
    Nat.rec {x} (fun _ s ↦ s ∪ ⋃ A ∈ label f ⁻¹' s, block f A)
  refine ⟨⋃ n, T n, ?_, mem_iUnion.mpr ⟨0, rfl⟩, countable_iUnion ?_⟩
  · intro A ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    refine finite_empty.subset fun y hy ↦ ?_
    exact hy.2 (mem_iUnion.mpr ⟨n + 1, Or.inr (mem_biUnion (x := A) hn hy.1)⟩)
  · intro n
    induction n with
    | zero => exact countable_singleton _
    | succ n ih =>
      exact ih.union ((ih.preimage (label_injective f)).biUnion fun A _ ↦
        InjectiveMAD.countable_block A)

theorem countable_of_compact {s : Set (Space f)} (hs : IsCompact s) : s.Countable := by
  choose U ho hm hc using fun x : Space f ↦ countable_open x
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover U ho (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  exact (t.finite_toSet.countable.biUnion (fun x _ ↦ hc x)).mono ht

/-- A compact set contains the labels of its supporting blocks, bounding their number. -/
theorem finite_support {s : Set (Space f)} (hs : IsCompact s) :
    (InjectiveMAD.support s).Finite := by
  apply InjectiveMAD.finite_support_of_countable
  exact ((countable_of_compact hs).preimage (label_injective f)).mono
    fun A ha ↦ closed_iff.mp (KCSpace.isClosed_of_isCompact _ hs) A ha

end TopologyByExample.RelabelledBlocks
