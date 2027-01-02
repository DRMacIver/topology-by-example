/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Alternative
public import TopologyByExample.Theorems.Transversal.Product.Product
import all TopologyByExample.Theorems.AlphaJoins.ProductBounds
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Removing factors with cofinite capture on all rows

Split off any part of the product where each factor admits cofinite
capture on all rows. Below the bounding number that whole part has
the unrestricted full dichotomy. For the ordinary test it matters
whether the part split off supplies an injective convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal

/-- With the unrestricted condition on the second side, the only
extra test is whether that side supplies converging labels. -/
theorem fullAt_prod_iff_of_unrestricted {X Z : Type*} [TopologicalSpace X]
    [TopologicalSpace Z] {x : X} {z : Z} (hz : UnrestrictedFullAt z) :
    FullAt (x, z) ↔ FullAt x ∧
      ((∃ b : ℕ → Z, Injective b ∧ Tendsto b atTop (𝓝 z)) → UnrestrictedFullAt x) := by
  constructor
  · intro h
    refine ⟨h.restrict (isEmbedding_prodMkLeft z).injective
      (converges_image_iff (isEmbedding_prodMkLeft z) rfl), ?_⟩
    rintro ⟨b, hb, ht⟩
    exact h.unrestricted_of_prod hb ht
  rintro ⟨hx, h⟩
  by_cases he : ∃ b : ℕ → Z, Injective b ∧ Tendsto b atTop (𝓝 z)
  · exact ((h he).prod hz).fullAt
  exact hx.prod_of_no_sequence_at he

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

private theorem unrestricted_good (x : ∀ i, Y i) {P : I → Prop}
    (hp : ∀ i, P i → AllRowsAt (x i)) (hb : #{i | 𝓝 (x i) ≠ ⊤} < boundingNumber) :
    UnrestrictedFullAt (fun i : {i // P i} ↦ x i.val) := by
  apply AllRowsAt.unrestricted
  exact (allRowsAt_pi_iff _).mpr ⟨fun i ↦ hp i i.property,
    (card_restrict (P := P) (Q := fun i ↦ 𝓝 (x i) ≠ ⊤)).trans_lt hb⟩

/-- At a product point below the necessary local bound, it suffices
to test the subproduct on the exceptional coordinates. -/
theorem unrestrictedFullAt_pi_iff_of_allRowsOn (x : ∀ i, Y i) (P : I → Prop)
    (hp : ∀ i, P i → AllRowsAt (x i)) :
    UnrestrictedFullAt x ↔ #{i | 𝓝 (x i) ≠ ⊤} < boundingNumber ∧
      UnrestrictedFullAt (fun i : {i // ¬P i} ↦ x i.val) := by
  classical
  let e := Homeomorph.piEquivPiSubtypeProd P Y
  constructor
  · intro h
    have he : UnrestrictedFullAt (e x) :=
      (show UnrestrictedFullAt (e.symm (e x)) by rwa [e.symm_apply_apply]).of_inducing
        e.symm.isInducing
    exact ⟨lt_of_not_ge fun hn ↦ (Grid.failure_pi_at x hn).1 h.fullAt,
      he.of_inducing (x := (e x).2) (f := Prod.mk (e x).1)
        (isEmbedding_prodMkRight (e x).1).isInducing⟩
  rintro ⟨hb, h⟩
  exact ((unrestricted_good x hp hb).prod h).of_inducing (x := x) (f := e) e.isInducing

/-- For disjoint rows the complementary coordinates may force the
unrestricted condition on the remaining subproduct. -/
theorem fullAt_pi_iff_of_allRowsOn (x : ∀ i, Y i) (P : I → Prop)
    (hp : ∀ i, P i → AllRowsAt (x i)) :
    FullAt x ↔ #{i | 𝓝 (x i) ≠ ⊤} < boundingNumber ∧
      FullAt (fun i : {i // ¬P i} ↦ x i.val) ∧
      ((∃ b : ℕ → ∀ j : {i // P i}, Y j.val, Injective b ∧
        Tendsto b atTop (𝓝 (fun j : {i // P i} ↦ x j.val))) →
        UnrestrictedFullAt (fun i : {i // ¬P i} ↦ x i.val)) := by
  classical
  let e := (Homeomorph.piEquivPiSubtypeProd P Y).trans (Homeomorph.prodComm _ _)
  have he : FullAt x ↔ FullAt (e x) :=
    ⟨fun h ↦ h.restrict e.symm.injective
      (converges_image_iff e.symm.isEmbedding (e.symm_apply_apply x)),
      fun h ↦ h.restrict e.injective (converges_image_iff e.isEmbedding rfl)⟩
  have hb : FullAt x → #{i | 𝓝 (x i) ≠ ⊤} < boundingNumber :=
    fun h ↦ lt_of_not_ge fun hn ↦ (Grid.failure_pi_at x hn).1 h
  refine (and_iff_right_of_imp hb).symm.trans (and_congr_right fun h ↦ ?_)
  exact he.trans (fullAt_prod_iff_of_unrestricted (x := (e x).1) (unrestricted_good x hp h))

private theorem unrestricted_good_pi {P : I → Prop}
    (hp : ∀ i, P i → ∀ y : Y i, AllRowsAt y)
    (hb : #{i : I | NontrivialTopology (Y i)} < boundingNumber) :
    UnrestrictedFullTransversalDichotomy (∀ i : {i // P i}, Y i.val) :=
  ⟨fun x ↦ (allRowsAt_pi x (card_restrict.trans_lt hb) (fun i ↦ hp i i.property _)).unrestricted⟩

variable [Nonempty (∀ i, Y i)]

/-- The unrestricted product condition after removing any family of
factors with cofinite capture on every row. -/
theorem unrestrictedFull_pi_iff_of_allRowsOn (P : I → Prop)
    (hp : ∀ i, P i → ∀ y : Y i, AllRowsAt y) :
    UnrestrictedFullTransversalDichotomy (∀ i, Y i) ↔
      #{i : I | NontrivialTopology (Y i)} < boundingNumber ∧
      UnrestrictedFullTransversalDichotomy (∀ i : {i // ¬P i}, Y i.val) := by
  classical
  let e := Homeomorph.piEquivPiSubtypeProd P Y
  obtain ⟨x⟩ := ‹Nonempty (∀ i, Y i)›
  refine ⟨fun h ↦ ⟨lt_of_not_ge fun hn ↦ (Grid.failure_pi hn).1 h.full,
    h.of_inducing (e.symm.isEmbedding.comp (isEmbedding_prodMkRight (e x).1)).isInducing⟩,
    fun h ↦ ((unrestricted_good_pi hp h.1).prod h.2).of_inducing e.isInducing⟩

/-- The ordinary criterion also records whether the omitted product
has a nontrivial convergent sequence. -/
theorem full_pi_iff_of_allRowsOn (P : I → Prop)
    (hp : ∀ i, P i → ∀ y : Y i, AllRowsAt y) :
    FullTransversalDichotomy (∀ i, Y i) ↔
      #{i : I | NontrivialTopology (Y i)} < boundingNumber ∧
      FullTransversalDichotomy (∀ i : {i // ¬P i}, Y i.val) ∧
      (HasNontrivialConvergentSequence (∀ i : {i // P i}, Y i.val) →
        UnrestrictedFullTransversalDichotomy (∀ i : {i // ¬P i}, Y i.val)) := by
  classical
  let e := (Homeomorph.piEquivPiSubtypeProd P Y).trans (Homeomorph.prodComm _ _)
  obtain ⟨x⟩ := ‹Nonempty (∀ i, Y i)›
  have : Nonempty (∀ i : {i // P i}, Y i.val) := ⟨(e x).2⟩
  have : Nonempty (∀ i : {i // ¬P i}, Y i.val) := ⟨(e x).1⟩
  have hb : FullTransversalDichotomy (∀ i, Y i) →
      #{i : I | NontrivialTopology (Y i)} < boundingNumber :=
    fun h ↦ lt_of_not_ge fun hn ↦ (Grid.failure_pi hn).1 h
  refine (and_iff_right_of_imp hb).symm.trans (and_congr_right fun h ↦ ?_)
  have hu := unrestricted_good_pi hp h
  refine (fullTransversalDichotomy_iff e).trans (full_prod_iff.trans ?_)
  exact ⟨fun h ↦ ⟨h.1, h.2.2.1⟩, fun h ↦ ⟨h.1, hu.full, h.2, fun _ ↦ hu⟩⟩

end TopologyByExample.Alpha
