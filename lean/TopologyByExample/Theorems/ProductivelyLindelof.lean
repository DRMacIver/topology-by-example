/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof

/-!
# Productively Lindelöf spaces

Every open cover of a product with a Lindelöf partner has a refinement
by rectangles indexed by points of the first factor and natural numbers.
Recording membership in the vertical open sets gives a smaller Lindelöf
partner. In particular, quantification over partners in the universe of
the first factor suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

universe u v

/-- Every product with a Lindelöf space is Lindelöf. -/
@[expose] def ProductivelyLindelof (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type u) [TopologicalSpace Y], LindelofSpace Y → LindelofSpace (X × Y)

namespace ProductivelyLindelof

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- It suffices to test partners of cardinality at most the size of the power set
of the product of the first space with the natural numbers. -/
theorem of_small (h : ∀ (Z : Type u) [TopologicalSpace Z], LindelofSpace Z →
    (∃ e : Z → Set (X × ℕ), Injective e) → LindelofSpace (X × Z)) [LindelofSpace Y] :
    LindelofSpace (X × Y) := by
  classical
  rcases isEmpty_or_nonempty Y with he | hn
  · infer_instance
  refine ⟨isLindelof_of_countable_subcover fun {ι} U ho hc ↦ ?_⟩
  choose j hj using fun x y ↦ mem_iUnion.mp (hc (mem_univ (x, y)))
  choose A B ha hb hx hy hs using fun x y ↦
    isOpen_prod_iff.mp (ho (j x y)) x y (hj x y)
  choose a ha' using fun x ↦ isLindelof_univ.indexed_countable_subcover (B x) (hb x)
    (fun y _ ↦ mem_iUnion.mpr ⟨y, hy x y⟩)
  let V (i : X × ℕ) := B i.1 (a i.1 i.2)
  let q (y : Y) : Set (X × ℕ) := {i | y ∈ V i}
  let : TopologicalSpace (range q) := coinduced (rangeFactorization q) inferInstance
  have hl : LindelofSpace (range q) :=
    LindelofSpace.of_continuous_surjective (continuous_coinduced_rng (f := rangeFactorization q))
      rangeFactorization_surjective
  have := h (range q) hl ⟨Subtype.val, Subtype.val_injective⟩
  let W (i : X × ℕ) : Set (X × range q) :=
    A i.1 (a i.1 i.2) ×ˢ {z | i ∈ z.val}
  have hw (i) : IsOpen (W i) := (ha _ _).prod (isOpen_coinduced.mpr (hb _ _))
  have he : (univ : Set (X × range q)) ⊆ ⋃ i, W i := by
    rintro ⟨x, _, y, rfl⟩ _
    obtain ⟨n, hn⟩ := mem_iUnion.mp (ha' x (mem_univ y))
    exact mem_iUnion.mpr ⟨(x, n), hx _ _, hn⟩
  obtain ⟨D, hd, hd'⟩ := isLindelof_univ.elim_countable_subcover W hw he
  let k (i : X × ℕ) := j i.1 (a i.1 i.2)
  refine ⟨k '' D, hd.image k, ?_⟩
  rintro ⟨x, y⟩ _
  obtain ⟨i, hi, hxy⟩ := mem_iUnion₂.mp (hd' (mem_univ (x, rangeFactorization q y)))
  exact mem_iUnion₂.mpr ⟨k i, mem_image_of_mem k hi, hs _ _ ⟨hxy.1, hxy.2⟩⟩

/-- The universe of the second factor is unrestricted. -/
theorem prod_lindelof (h : ProductivelyLindelof X) [LindelofSpace Y] :
    LindelofSpace (X × Y) :=
  of_small fun Z _ hz _ ↦ h Z hz

/-- The one-point partner recovers Lindelöfness. -/
theorem lindelof (h : ProductivelyLindelof X) : LindelofSpace X := by
  have : LindelofSpace (X × Unit) := h.prod_lindelof
  exact .of_continuous_surjective (f := (Prod.fst : X × Unit → X))
    continuous_fst Prod.fst_surjective

/-- Productively Lindelöf spaces are closed under continuous images. -/
theorem image (h : ProductivelyLindelof X) {f : X → Y} (hf : Continuous f) (hs : Surjective f) :
    ProductivelyLindelof Y := by
  intro Z _ hl
  have : LindelofSpace (X × Z) := h.prod_lindelof
  exact .of_continuous_surjective (hf.prodMap continuous_id) (hs.prodMap surjective_id)

/-- Productive Lindelöfness is invariant under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : ProductivelyLindelof X ↔ ProductivelyLindelof Y :=
  ⟨fun h ↦ h.image e.continuous e.surjective,
    fun h ↦ h.image e.symm.continuous e.symm.surjective⟩

/-- A product of two productively Lindelöf spaces is productively Lindelöf. -/
theorem prod (h : ProductivelyLindelof X) (k : ProductivelyLindelof Y) :
    ProductivelyLindelof (X × Y) := by
  intro Z _ hl
  have : LindelofSpace (Y × Z) := k.prod_lindelof
  have : LindelofSpace (X × Y × Z) := h.prod_lindelof
  let e := (Homeomorph.prodAssoc X Y Z).symm
  exact .of_continuous_surjective e.continuous e.surjective

end ProductivelyLindelof

end TopologyByExample
