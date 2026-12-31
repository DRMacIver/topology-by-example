/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Theorems.ClosedBlockTests
public import TopologyByExample.Theorems.Networks
import Mathlib.Order.Zorn

/-!
# Almost disjoint families on the countable ordinals and on a grid

The ordinal blocks are compact in the order topology and closed
in an auxiliary second-countable topology. On the grid use sets
meeting each row and each column in only finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Topology Filter Cardinal

namespace TopologyByExample.OrdinalGrid

/-- A family of eligible sets maximal with respect to almost disjointness. -/
structure Family {X : Type} (P : Set X → Prop) where
  /-- Underlying family. -/
  sets : Set (Set X)
  /-- Each member satisfies the prescribed conditions. -/
  good : ∀ A ∈ sets, P A
  /-- Pairwise intersections are finite. -/
  ad : ∀ A ∈ sets, ∀ B ∈ sets, A ≠ B → (A ∩ B).Finite
  /-- Each eligible infinite set meets a member infinitely often. -/
  hit : ∀ A, P A → A.Infinite → ∃ B ∈ sets, (A ∩ B).Infinite

/-- Maximal families for arbitrary eligibility conditions. -/
noncomputable def family {X : Type} (P : Set X → Prop) : Family P := by
  classical
  let Q (F : Set (Set X)) := (∀ A ∈ F, P A ∧ A.Infinite) ∧
    ∀ A ∈ F, ∀ B ∈ F, A ≠ B → (A ∩ B).Finite
  refine Classical.choice ?_
  obtain ⟨F, -, hF⟩ := zorn_subset_nonempty {F | Q F} (fun c hc hch _ ↦ by
    refine ⟨⋃₀ c, ⟨fun A ⟨G, hG, hA⟩ ↦ (hc hG).1 A hA, ?_⟩,
      fun s hs ↦ subset_sUnion_of_mem hs⟩
    rintro A ⟨G, hG, hA⟩ B ⟨H, hH, hB⟩ hAB
    rcases hch.total hG hH with h | h
    · exact (hc hH).2 A (h hA) B hB hAB
    · exact (hc hG).2 A hA B (h hB) hAB) ∅ (by simp [Q])
  refine ⟨F, fun A h ↦ (hF.prop.1 A h).1, hF.prop.2, ?_⟩
  intro B hB hi
  by_contra! h
  have hins : Q (insert B F) := by
    refine ⟨fun A ha ↦ ?_, fun A ha C hc hac ↦ ?_⟩
    · rcases ha with rfl | ha
      · exact ⟨hB, hi⟩
      · exact hF.prop.1 A ha
    · rcases ha with rfl | ha <;> rcases hc with rfl | hc
      · exact absurd rfl hac
      · exact h C hc
      · rw [inter_comm]
        exact h A ha
      · exact hF.prop.2 A ha C hc hac
  have hb : B ∈ F := hF.2 hins (subset_insert _ _) (mem_insert _ _)
  exact hi (by simpa using h B hb)

/-- The column indices form a Cantor space. -/
abbrev Label := ℕ → Bool

/-- A countable stack of Cantor spaces. -/
abbrev Grid := ℕ × Label

/-- A horizontal row. -/
def row (n : ℕ) : Set Grid := {z | z.1 = n}

/-- A vertical column. -/
def col (y : Label) : Set Grid := {z | z.2 = y}

theorem mk_ordinals : #OmegaOne ≤ 𝔠 := by
  change #(Ordinal.omega 1).ToType ≤ _
  rw [mk_toType, Ordinal.card_omega]
  exact aleph_one_le_continuum

/-- A labelling of the countable ordinals. -/
noncomputable def label : OmegaOne ↪ Label :=
  Classical.choice ((Cardinal.le_def _ _).mp (mk_ordinals.trans_eq (by simp [Label])))

/-- Conditions on an ordinal block. -/
def OrdinalBlock (A : Set OmegaOne) : Prop :=
  A.Countable ∧ IsCompact A ∧ ∃ C : Set Label, IsClosed C ∧ A = label ⁻¹' C

/-- Conditions on an additional grid block. -/
def GridBlock (S : Set Grid) : Prop :=
  S.Countable ∧ (∀ n, (S ∩ row n).Finite) ∧ ∀ y, (S ∩ col y).Finite

/-- Thin any infinite set to one which becomes an ordinal block by
adding just the limits of an ordinal sequence and its code sequence. -/
theorem ordinal_limits (S : Set OmegaOne) (hs : S.Infinite) :
    ∃ A, OrdinalBlock A ∧ (A ∩ S).Infinite ∧
      A ⊆ closure S ∪ label ⁻¹' closure (label '' S) ∧ (A \ S).Finite := by
  let e := hs.natEmbedding _
  let u : ℕ → OmegaOne := Subtype.val ∘ e
  have hu : Function.Injective u := Subtype.val_injective.comp e.injective
  obtain ⟨a, -, g, hg, hga⟩ := (OmegaOne.omegaBounded _ (countable_range u)).isSeqCompact
    (x := u) fun n ↦ subset_closure (mem_range_self n)
  obtain ⟨b, f, hf, hfb⟩ := SeqCompactSpace.tendsto_subseq (label ∘ (u ∘ g))
  let v := (u ∘ g) ∘ f
  let D := insert a (label ⁻¹' {b})
  have hd : D.Finite := ((finite_singleton _).preimage label.injective.injOn).insert _
  let A := range v ∪ D
  have ha : OrdinalBlock A := by
    refine ⟨(countable_range v).union hd.countable, ?_, ?_⟩
    · have ht : Tendsto v atTop (𝓝 a) := hga.comp hf.tendsto_atTop
      have hsub : insert a (range v) ∪ D = A := by
        ext x
        simp [A, D, or_assoc]
      exact hsub ▸ ht.isCompact_insert_range.union hd.isCompact
    · refine ⟨insert b (range (label ∘ v)) ∪ label '' D,
        hfb.isCompact_insert_range.isClosed.union (hd.image _).isClosed, ?_⟩
      have he : label ⁻¹' insert b (range (label ∘ v)) = label ⁻¹' {b} ∪ range v := by
        rw [insert_eq, preimage_union, range_comp, preimage_image_eq _ label.injective]
      rw [preimage_union, he, preimage_image_eq _ label.injective]
      ext x
      simp [A, D, or_comm]
  have hv : (range v).Infinite :=
    infinite_range_of_injective ((hu.comp hg.injective).comp hf.injective)
  have hsub : range v ⊆ S := by
    rintro _ ⟨n, rfl⟩
    exact (e _).property
  have ha' : a ∈ closure S := by
    have ht : Tendsto v atTop (𝓝 a) := hga.comp hf.tendsto_atTop
    exact mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ hsub (mem_range_self n))
  have hb : b ∈ closure (label '' S) := mem_closure_of_tendsto hfb
    (Eventually.of_forall fun n ↦ mem_image_of_mem _ (hsub (mem_range_self n)))
  refine ⟨A, ha, hv.mono (subset_inter subset_union_left hsub), ?_, hd.subset ?_⟩
  · rintro x (hx | rfl | hx)
    · exact .inl (subset_closure (hsub hx))
    · exact .inl ha'
    · exact .inr (show label x ∈ _ from (show label x = b from hx).symm ▸ hb)
  · exact fun _ hx ↦ hx.1.resolve_left (fun hx' ↦ hx.2 (hsub hx'))

/-- Any infinite set of ordinals meets an ordinal block infinitely often. -/
theorem ordinal_hit (S : Set OmegaOne) (hs : S.Infinite) :
    ∃ B ∈ (family OrdinalBlock).sets, (S ∩ B).Infinite := by
  obtain ⟨A, ha, hi, -, hd⟩ := ordinal_limits S hs
  obtain ⟨B, hb, h⟩ := (family OrdinalBlock).hit A ha (hi.mono inter_subset_left)
  refine ⟨B, hb, fun hn ↦ h ((hn.union hd).subset ?_)⟩
  intro x hx
  by_cases hxs : x ∈ S
  · exact .inl ⟨hxs, hx.2⟩
  · exact .inr ⟨hx.1, hxs⟩

end TopologyByExample.OrdinalGrid
