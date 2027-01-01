/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Records
public import TopologyByExample.Wip.LiphamComplexity.Bound
public import TopologyByExample.Theorems.PolishBiconnectedSeparators
public import TopologyByExample.Theorems.ConnectedCuts.Conj5ClosedCoreObstruction
import Mathlib.Tactic.Choose

/-!
# Reduction of the countable separator problem to binary records

Under a large covering number, a counterexample would supply a continuous
map from Baire space to Cantor space with nonmeagre range, supporting
a diagram of partial binary answers. This reduction uses no localization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open Cardinal CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X]

/-- Two complementary deletions of D, each preserving connectedness. -/
def CanSplit (D : Set X) : Prop :=
  ∃ A B : Set X, Disjoint A B ∧ A ∪ B = D ∧ IsPreconnected Aᶜ ∧ IsPreconnected Bᶜ

/-- A purely combinatorial obstruction, with no ambient space among its data. -/
def LargeDiagram : Prop :=
  ∃ (p : (ℕ → ℕ) → Colouring) (b : Bool), Continuous p ∧
    ¬ IsMeagre (range p) ∧ Nonempty (Paths.Diagram p b)

variable [PolishSpace X] {d : ℕ → X}

private theorem countable_frames (hd : Function.Injective d) (h : ¬ CanSplit (range d)) :
    ∃ A : Set (Frame d), A.Countable ∧ ∀ c, ∃ a ∈ A, ∃ b, c ∈ a.colours b := by
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis X
  let pick : Frame d → Set X × Set X := fun a ↦ (a.left, a.right)
  have hi : Function.Injective pick := by
    rintro ⟨l, r, _⟩ ⟨l', r', _⟩ he
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    rfl
  refine ⟨pick ⁻¹' (B ×ˢ B), (hc.prod hc).preimage hi, fun c ↦ ?_⟩
  let S (b : Bool) := d '' {i | c i = b}
  have he : S true ∪ S false = range d := by
    apply Subset.antisymm (union_subset (image_subset_range _ _) (image_subset_range _ _))
    rintro _ ⟨i, rfl⟩
    cases h' : c i
    · exact .inr ⟨i, h', rfl⟩
    · exact .inl ⟨i, h', rfl⟩
  have hn : ∃ b, ¬ IsPreconnected (S b)ᶜ := by
    by_contra! hf
    refine h ⟨S true, S false, disjoint_left.mpr ?_, he, hf true, hf false⟩
    rintro _ ⟨i, hi', rfl⟩ ⟨j, hj, he'⟩
    obtain rfl := hd he'
    exact Bool.false_ne_true ((show c _ = false from hj).symm.trans hi')
  obtain ⟨b, hn'⟩ := hn
  have hm := mt (isPreconnected_of_forall_closedSeparator_inter_nonempty
    (A := (S b)ᶜ)) hn'
  push Not at hm
  obtain ⟨T, ⟨-, U, V, hu, hv, hd, ⟨x, hx⟩, ⟨y, hy⟩, he'⟩, ht⟩ := hm
  obtain ⟨L, hl, hx', hL⟩ := hb.exists_subset_of_mem_open hx hu
  obtain ⟨R, hr, hy', hR⟩ := hb.exists_subset_of_mem_open hy hv
  let a : Frame d :=
    ⟨L, R, hb.isOpen hl, hb.isOpen hr, ⟨_, hx'⟩, ⟨_, hy'⟩, hd.mono hL hR⟩
  refine ⟨a, ⟨hl, hr⟩, b, U, V, hu, hv, hL, hR, hd, fun z hz ↦ ?_⟩
  rw [he', notMem_compl_iff] at hz
  have hs : z ∈ S b := by
    by_contra h'
    exact (not_nonempty_iff_eq_empty.mpr ht) ⟨z, h', hz⟩
  obtain ⟨i, hi', hzi⟩ := hs
  exact ⟨i, hzi.symm, hi'⟩

/-- A covering by ℵ₁ groups of countably many continuous families, each
supporting the finite path condition on every compact set of parameters. -/
def DiagramCover : Prop :=
  ∃ M : OmegaOne → ℕ → Bool → Set Colouring,
    (∀ α i b, M α i b = ∅ ∨ ∃ p : (ℕ → ℕ) → Colouring,
      Continuous p ∧ M α i b = range p ∧ Nonempty (Paths.Diagram p b)) ∧
    ∀ c, ∃ α i b, c ∈ M α i b

private theorem cover_of_no_split_range (hx : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    (hd : Function.Injective d) (h : ¬ CanSplit (range d)) : DiagramCover := by
  have : Nontrivial X := Function.Injective.nontrivial hd
  have : PreconnectedSpace X := ⟨by simpa using hx ∅ finite_empty⟩
  have hd' := Conj5ClosedCoreObstruction.dense_compl_of_countable (countable_range d)
  obtain ⟨A, ha, hh⟩ := countable_frames hd h
  obtain ⟨a, ha', -⟩ := hh (fun _ ↦ false)
  obtain ⟨g, rfl⟩ := ha.exists_eq_range ⟨a, ha'⟩
  choose M he hm using fun i b ↦ (g i).decompose b isClosed_univ.analyticSet
  refine ⟨fun α i b ↦ M i b α, fun α i b ↦ ?_, fun c ↦ ?_⟩
  · rcases hm i b α with h' | ⟨p, U, V, h', hp, hu, hv, hv'⟩
    · exact .inl h'
    · exact .inr ⟨p, hp, h', Paths.of_family (g i) hp hd hd' hx hu hv hv'⟩
  · obtain ⟨_, ⟨i, rfl⟩, b, hb⟩ := hh c
    obtain ⟨α, hα⟩ := mem_iUnion.mp ((he i b).symm.subset hb)
    exact ⟨α, i, b, hα⟩

/-- Failure of the countable separator assertion implies a cover of the
entire Cantor space by the indicated families. -/
theorem cover_of_no_split (hx : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {D : Set X} (hd : D.Countable) (hn : ¬CanSplit D) : DiagramCover := by
  have hi : D.Infinite := fun h ↦
    hn ⟨D, ∅, disjoint_empty _, union_empty _, hx D h, hx ∅ finite_empty⟩
  have : Infinite D := hi.to_subtype
  have : Countable D := hd.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ D) := nonempty_equiv_of_countable
  have he : range (Subtype.val ∘ e) = D := (e.surjective.range_comp _).trans Subtype.range_val
  exact cover_of_no_split_range hx (Subtype.val_injective.comp e.injective) (by rwa [he])

/-- Under a large covering number, some member of such a cover has
nonmeagre range. The column example tests the strength of this consequence. -/
theorem DiagramCover.large (h : DiagramCover) (hc : meagreCoveringNumber ≠ ℵ₁) :
    LargeDiagram := by
  obtain ⟨M, hm, hh⟩ := h
  by_contra hn
  refine hc (cov_eq_of_meagre_cover (M := fun α ↦ ⋃ i, ⋃ b, M α i b)
    (fun α ↦ isMeagre_iUnion fun i ↦ isMeagre_iUnion fun b ↦ ?_) (fun c ↦ ?_))
  · rcases hm α i b with he | ⟨p, hp, he, hv⟩
    · rw [he]
      exact IsMeagre.empty
    rw [he]
    exact Classical.byContradiction fun hnon ↦ hn ⟨p, b, hp, hnon, hv⟩
  · obtain ⟨α, i, b, hb⟩ := hh c
    exact ⟨α, mem_iUnion₂.mpr ⟨i, b, hb⟩⟩

end TopologyByExample.LiphamComplexity
