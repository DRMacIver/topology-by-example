/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.FieldCompact
public import TopologyByExample.Theorems.HurewiczGroupable

/-!
# Hurewicz finite powers of generated real subfields

Tuples of elements of a generated subfield are evaluated on a common finite list of
generators. Each power of the field is thus a countable union of continuous images of
finite powers of the generating set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set Filter TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

/-- A Lindelöf space covered by countably many continuous images of Hurewicz spaces
is Hurewicz. -/
theorem hurewicz_of_countable_images {I : Type} [Countable I] {X : I → Type}
    [∀ i, TopologicalSpace (X i)] {Y : Type} [TopologicalSpace Y] [LindelofSpace Y]
    (f : ∀ i, X i → Y) (hf : ∀ i, Continuous (f i))
    (hc : ∀ y, ∃ i x, f i x = y) (hh : ∀ i, Hurewicz (X i)) : Hurewicz Y := by
  intro U hu hn
  choose V hv hcov using fun n ↦ (hu n).exists_enumeration
  choose b hb using fun i ↦ (hh i).exists_bound (fun n k ↦ f i ⁻¹' V n k)
    (fun n k ↦ ((hu n).isOpen _ (hv n k)).preimage (hf i)) (fun n x ↦ hcov n (f i x))
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (mk_range_le.trans_lt (mk_le_aleph0.trans_lt aleph0_lt_boundingNumber) :
      #(range b) < boundingNumber)
  let F (n) := initialSelection (V n) (g n)
  have hF (n) : (F n : Set (Set Y)) ⊆ U n := initialSelection_subset (hv n) _
  refine ⟨F, hF, gammaCovers_of_eventual_finite_selections hu hn F hF ?_⟩
  intro y
  obtain ⟨i, x, rfl⟩ := hc y
  filter_upwards [hb i x, hg _ (mem_range_self i)] with n hn' h
  obtain ⟨k, hk, hx⟩ := hn'
  exact mem_sUnion_initialSelection (hk.trans h) hx

end TopologyByExample.SelectionPrinciples

namespace TopologyByExample.RealFieldTerms

open SelectionPrinciples

private abbrev Words (m : ℕ) := Σ n : ℕ, Fin m → Term (Fin n)

variable (H : Set ℝ) {m : ℕ}

private noncomputable def evaluate (p : Words m) (x : Fin p.1 → H) :
    Fin m → (Subfield.closure H : Set ℝ) :=
  fun i ↦ ⟨(p.2 i).eval fun j ↦ (x j).val,
    (p.2 i).eval_mem fun j ↦ Subfield.subset_closure (x j).property⟩

private theorem continuous_evaluate (p : Words m) : Continuous (evaluate H p) := by
  apply continuous_pi
  intro i
  exact ((p.2 i).continuous_eval.comp (continuous_pi fun j ↦
    continuous_subtypeVal.comp (continuous_apply j))).subtype_mk _

private theorem evaluate_surjective (z : Fin m → (Subfield.closure H : Set ℝ)) :
    ∃ (p : Words m) (x : Fin p.1 → H), evaluate H p x = z := by
  classical
  choose F hf hz using fun i ↦ exists_finite_generators (S := H) (z i).property
  let D := Finset.univ.biUnion F
  have hD : (D : Set ℝ) ⊆ H := by
    intro y hy
    obtain ⟨i, _, hi⟩ := Finset.mem_biUnion.mp hy
    exact hf i hi
  obtain ⟨x, hx⟩ := exists_tuple D
  have hs (i) : (F i : Set ℝ) ⊆ range x := by
    rw [hx]
    exact fun _ hy ↦ Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i, hy⟩
  choose u hu using fun i ↦ Term.exists_eval (Subfield.closure_mono (hs i) (hz i))
  refine ⟨⟨D.card, u⟩, fun j ↦ ⟨x j, hD (hx ▸ mem_range_self j)⟩, ?_⟩
  exact funext fun i ↦ Subtype.ext (hu i)

/-- If all finite powers of a real set are Hurewicz, so are those of its generated field. -/
theorem hurewicz_powers_closure (h : ∀ n : ℕ, Hurewicz (Fin n → H)) (k : ℕ) :
    Hurewicz (Fin k → (Subfield.closure H : Set ℝ)) :=
  hurewicz_of_countable_images (X := fun p : Words k ↦ Fin p.1 → H)
    (evaluate H) (continuous_evaluate H) (evaluate_surjective H) (fun p ↦ h p.1)

end TopologyByExample.RealFieldTerms
