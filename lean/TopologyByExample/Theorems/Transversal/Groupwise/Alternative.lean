/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Local
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaRigidity.Pieces

/-!
# Disjoint rows at a point of a product

Splitting off one coordinate gives the unrestricted condition there
whenever an injective sequence approaches the complementary point.
The ordinary condition at one coordinate suffices on its own if there
is no such sequence in the remaining product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal

variable {X Z : Type*} [σ : TopologicalSpace X] [τ : TopologicalSpace Z] {x : X} {z : Z}

/-- It suffices that no sequence of distinct points converges to the
chosen point of the second factor. -/
theorem FullAt.prod_of_no_sequence_at (hx : FullAt x)
    (hz : ¬∃ b : ℕ → Z, Injective b ∧ Tendsto b atTop (𝓝 z)) : FullAt (x, z) := by
  obtain ⟨u, he, ho⟩ := local_topology z
  have hs : ¬@HasNontrivialConvergentSequence Z u := by
    let := u
    rintro ⟨b, w, hb, ht⟩
    by_cases hw : w = z
    · subst w
      rw [he] at ht
      exact hz ⟨b, hb, ht⟩
    have hm : IsOpen ({w} : Set Z) := ho _ fun h ↦ hw (Eq.symm h)
    have ev : ∀ᶠ n in atTop, b n = w := ht (hm.mem_nhds rfl)
    obtain ⟨n, hn⟩ := eventually_atTop.mp ev
    exact (Nat.lt_succ_self n).ne (hb ((hn n le_rfl).trans (hn (n + 1) n.le_succ).symm))
  have h := @FullAt.prod_of_no_sequence X Z σ u x z hx hs
  refine @FullAt.restrict (X × Z) (X × Z) (@instTopologicalSpaceProd X Z σ u)
    (@instTopologicalSpaceProd X Z σ τ) (x, z) (x, z) id h injective_id ?_
  intro A
  rw [image_id]
  unfold Converges
  rw [@nhds_prod_eq X Z σ u x z, he, @nhds_prod_eq X Z σ τ x z]

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- The disjoint product criterion at an individual point, with the
sequence condition tested only at the complementary point. -/
theorem fullAt_pi_iff_of_groupwise (x : ∀ i, Y i)
    (hg : #{i | 𝓝 (x i) ≠ ⊤} < boundingNumber →
      #{i | ¬AllRowsAt (x i)} < groupwiseDensityNumber) :
    FullAt x ↔
      ((∀ i, UnrestrictedFullAt (x i)) ∧ #{i | 𝓝 (x i) ≠ ⊤} < boundingNumber) ∨
      ∃ i, FullAt (x i) ∧ ¬∃ b : ℕ → ∀ j : {j // j ≠ i}, Y j.val, Injective b ∧
        Tendsto b atTop (𝓝 (fun j : {j // j ≠ i} ↦ x j.val)) := by
  classical
  constructor
  · intro h
    by_cases hu : ∀ i, UnrestrictedFullAt (x i)
    · exact .inl ⟨hu, lt_of_not_ge fun hn ↦ (Grid.failure_pi_at x hn).1 h⟩
    push Not at hu
    obtain ⟨i, hi⟩ := hu
    let e := Homeomorph.piSplitAt i Y
    have hp : FullAt (e x) := h.restrict e.symm.injective
      (converges_image_iff e.symm.isEmbedding (e.symm_apply_apply x))
    refine .inr ⟨i, ?_, ?_⟩
    · exact hp.restrict (isEmbedding_prodMkLeft (e x).2).injective
        (converges_image_iff (isEmbedding_prodMkLeft (e x).2) rfl)
    rintro ⟨b, hb, ht⟩
    exact hi (hp.unrestricted_of_prod hb ht)
  rintro (hu | ⟨i, hi, hs⟩)
  · exact (unrestrictedFullAt_pi_of_groupwise x hu.2 (hg hu.2) hu.1).fullAt
  let e := Homeomorph.piSplitAt i Y
  have hp : FullAt (e x) := hi.prod_of_no_sequence_at hs
  exact hp.restrict e.injective (converges_image_iff e.isEmbedding rfl)

end TopologyByExample.Alpha
