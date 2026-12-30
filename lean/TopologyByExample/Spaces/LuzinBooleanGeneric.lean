/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanMatrix
public import TopologyByExample.Spaces.LuzinBooleanSections

/-!
# Meeting dense open sets in finite powers

At each stage ask for all sections at all finite tuples of earlier sums, using
only directives already listed. This is still a countable family of requests.
For each given dense open set there is a uniform bound after which we meet each
request outside a meagre set of tuples.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

open Cardinal

/-- From some stage on, each new coset meets every required dense section in
its entirety. The exceptional set concerns only the earlier tuple. -/
def GoodSections (r : OmegaOne → Cube) : Prop :=
  ∀ (n : ℕ) (D : Set (Power n × Cube)), IsOpen D → Dense D →
    ∃ (b : OmegaOne) (E : Set (Power n)), IsMeagre E ∧
      ∀ a > b, ∀ y : Power n, (∀ j, y j ∈ sums r (Iio a)) → y ∉ E →
        ∀ s : Finset OmegaOne, (∀ j ∈ s, j < a) → (y, r a + total r s) ∈ D

private noncomputable def demands (p : OmegaOne → Directive) (a : OmegaOne) (z : Iio a → Cube) :
    Set Code :=
  ⋃ i ∈ Iic a, ⋃ n : ℕ, range (fun s : Fin n → Finset (Iio a) ↦
    sectionCode (p i) fun j ↦ ∑ k ∈ s j, z k)

private theorem countable_demands (p : OmegaOne → Directive) (a : OmegaOne) (z : Iio a → Cube) :
    (demands p a z).Countable := by
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact (OmegaOne.countable_Iic a).biUnion fun _ _ ↦ countable_iUnion fun _ ↦ countable_range _

private theorem mem_demands {r : OmegaOne → Cube} {p : OmegaOne → Directive}
    {n : ℕ} {i a : OmegaOne} (hi : i ≤ a) {y : Power n} (hy : ∀ j, y j ∈ sums r (Iio a)) :
    sectionCode (p i) y ∈ demands p a (fun j ↦ r j) := by
  choose s hs he using hy
  let t (j) := (s j).subtype (· < a)
  refine mem_iUnion₂.mpr ⟨i, hi, mem_iUnion.mpr ⟨n, t, congrArg (sectionCode (p i)) ?_⟩⟩
  funext j
  have hsub (k) (hk : k ∈ s j) : k < a := hs j hk
  change (∑ k ∈ (s j).subtype (· < a), r k) = y j
  rw [Finset.sum_subtype_of_mem r hsub]
  exact he j

/-- Under CH the triangular construction has room for all finite powers at once. -/
theorem exists_generators (h : continuum.{0} = ℵ₁) :
    ∃ (q : OmegaOne → Code) (r : OmegaOne → Cube), Repeats q ∧ Fits q r ∧ GoodSections r := by
  obtain ⟨q, hq⟩ := exists_schedule h
  obtain ⟨p, hp⟩ := exists_directives h
  obtain ⟨r, hr, hmeet⟩ := exists_matrix q (demands p) (countable_demands p)
  refine ⟨q, r, hq, hr, fun n D ho hd ↦ ?_⟩
  obtain ⟨d, hrel, hsub⟩ := dense_relation ho hd
  obtain ⟨i, rfl⟩ := hp d
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_lastSupport (p i))
  refine ⟨max i b, _, meagre_bad_sections hrel, fun a ha y hy hn s hs ↦ ?_⟩
  have hi : i ≤ a := (le_max_left _ _).trans ha.le
  have ht : support (sectionCode (p i) y) ⊆ Iic a := fun _ hj ↦
    (hb (support_sectionCode _ _ hj)).trans ((le_max_right _ _).trans ha.le)
  apply hsub
  apply mem_sectionCode_iff.mp
  exact hmeet a _ (mem_demands hi hy) (not_not.mp hn) ht s hs

end TopologyByExample.LuzinBoolean
