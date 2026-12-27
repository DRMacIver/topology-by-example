/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.CCC
public import TopologyByExample.Forcing.Boolean.Cardinals

/-!
# Boolean-valued sets of names as covering families

A set of names can itself vary with the generic filter. A partial enumeration
of such a family can send one index to different names, provided simultaneous
outputs are equal where they overlap. In a ccc algebra countably many outputs
per index suffice. This proves that a covering number computed by fixed sets
of names is still exact when the set of names and its enumeration both vary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u v

open Cardinal

variable {B : Type u} [CompleteBooleanAlgebra B] {I X Y : Type v}

/-- A countable set of indices witnesses the join, even with repetitions. -/
theorem BooleanCCC.countable_iSup (h : BooleanCCC B) (f : Y → B) :
    ∃ t : Set Y, t.Countable ∧ ∀ y, f y ≤ ⨆ z ∈ t, f z := by
  obtain ⟨s, hs, hct, he⟩ := h.countable_sSup (Set.range f)
  have : Countable s := hct.to_subtype
  choose g hg using fun a : s => hs a.property
  refine ⟨Set.range g, Set.countable_range _, fun y => ?_⟩
  refine (le_sSup (Set.mem_range_self y)).trans (he.le.trans (sSup_le fun b hb => ?_))
  exact le_iSup₂_of_le (g ⟨b, hb⟩) (Set.mem_range_self _) (hg ⟨b, hb⟩).ge

namespace BooleanRelation

variable (E : Y → Y → B) (R : X → Y → B) (S : Y → B)

/-- Membership is constant on equality classes. -/
def extensional : B := ⨅ y, ⨅ z, E y z ⊓ S y ⇨ S z

/-- The Boolean-valued family covers every source. -/
def weightedCover : B := ⨅ x, ⨆ y, S y ⊓ R x y

/-- A partial function with range equal to the family. Its graph may have
several names at a single index but they must agree on the overlap. -/
def enumerates (H : I → Y → B) : B :=
  (⨅ y, S y ⇨ ⨆ i, H i y) ⊓ (⨅ i, ⨅ y, ⨅ z, H i y ⊓ H i z ⇨ E y z) ⊓
    ((⨅ i, ⨅ y, H i y ⇨ S y) ⊓ (⨅ i, extensional E (H i)))

/-- Boolean value of the existence of a cover of cardinality at most κ. -/
def smallCover (κ : Cardinal.{v}) : B :=
  ⨆ S : Y → B, ⨆ H : κ.ord.ToType → Y → B,
    extensional E S ⊓ (weightedCover R S ⊓ enumerates E S H)

/-- Boolean value of the exact covering number, quantifying over Boolean
subsets, partial enumerations, and all choices of smaller cardinal. -/
def minimumValue (κ : Cardinal.{v}) : B :=
  smallCover E R κ ⊓ (⨆ μ < κ, smallCover E R μ)ᶜ

variable {E R S} {κ : Cardinal.{v}}

private theorem enumerate_le (H : I → Y → B) (t : I → Set Y)
    (ht : ∀ i y, H i y ≤ ⨆ z ∈ t i, H i z)
    (hresp : ∀ x y z, E y z ⊓ R x y ≤ R x z) :
    weightedCover R S ⊓ enumerates E S H ≤ covers R (⋃ i, t i) := by
  refine le_iInf fun x => ?_
  refine (inf_le_inf_right _ (iInf_le _ x)).trans ?_
  rw [iSup_inf_eq]
  refine iSup_le fun y => ?_
  let a := S y ⊓ R x y ⊓ enumerates E S H
  have ha : a ≤ ⨆ i, H i y := by
    refine (le_inf (b := S y) ?_ ?_).trans himp_inf_le
    · exact inf_le_right.trans (inf_le_left.trans (inf_le_left.trans (iInf_le _ y)))
    · exact inf_le_left.trans inf_le_left
  refine (le_inf (le_refl a) ha).trans ?_
  rw [inf_iSup_eq]
  refine iSup_le fun i => ?_
  refine (le_inf (le_refl (a ⊓ H i y)) (inf_le_right.trans (ht i y))).trans ?_
  rw [inf_iSup_eq]
  refine iSup_le fun z => ?_
  rw [inf_iSup_eq]
  refine iSup_le fun hz => le_iSup₂_of_le z (Set.mem_iUnion.mpr ⟨i, hz⟩) ?_
  refine (le_inf ?_ (inf_le_left.trans (inf_le_left.trans
    (inf_le_left.trans inf_le_right)))).trans (hresp x y z)
  have he : enumerates E S H ≤ H i y ⊓ H i z ⇨ E y z :=
    inf_le_left.trans (inf_le_right.trans (iInf_le_of_le i (iInf_le_of_le y (iInf_le _ z))))
  exact (le_inf (inf_le_left.trans (inf_le_left.trans (inf_le_right.trans he)))
    (le_inf (inf_le_left.trans inf_le_right) inf_le_right)).trans himp_inf_le

/-- A Boolean-valued enumeration of a covering family by a smaller cardinal
has value zero. Uncountability of the minimum suffices, even for a singular minimum. -/
theorem Minimum.no_smallCover (h : Minimum R κ) (hc : BooleanCCC B) (hκ : ℵ₀ < κ)
    (hresp : ∀ x y z, E y z ⊓ R x y ≤ R x z) {μ : Cardinal.{v}} (hm : μ < κ) :
    smallCover E R μ = ⊥ := by
  refine bot_unique (iSup_le fun S => iSup_le fun H => inf_le_right.trans ?_)
  choose t hct ht using fun i => hc.countable_iSup (H i)
  have hu : #(⋃ i, t i) ≤ max ℵ₀ μ :=
    (mk_iUnion_le t).trans (mul_le_of_le (le_max_left _ _)
      ((mk_ord_toType μ).le.trans (le_max_right _ _))
      (ciSup_le' fun i => (hct i).le_aleph0.trans (le_max_left _ _)))
  exact (enumerate_le H t ht hresp).trans (h.lower _ (hu.trans_lt (max_lt hκ hm))).le

/-- A fixed family can be enumerated by an equality-respecting graph. -/
theorem Minimum.smallCover_eq_top [Nonempty Y] (h : Minimum R κ)
    (hr : ∀ y, E y y = ⊤) (hs : ∀ y z, E y z = E z y)
    (ht : ∀ x y z, E x y ⊓ E y z ≤ E x z) :
    smallCover E R κ = ⊤ := by
  obtain ⟨s, hsize, hcov⟩ := h.upper
  obtain ⟨f⟩ := (le_def _ _).mp (hsize.trans (mk_ord_toType κ).ge)
  let g : κ.ord.ToType → Y := Function.extend f Subtype.val (fun _ => Classical.arbitrary Y)
  have hg (y : s) : g (f y) = y.val := f.injective.extend_apply _ _ _
  let S : Y → B := fun y => ⨆ i, E (g i) y
  refine top_unique (le_iSup₂_of_le S (fun i y => E (g i) y) (le_inf ?_ (le_inf ?_ ?_)))
  · refine le_iInf fun y => le_iInf fun z => le_himp_iff.mpr ?_
    rw [top_inf_eq, inf_comm]
    unfold S
    rw [iSup_inf_eq]
    exact iSup_le fun i => le_iSup_of_le i (ht _ _ _)
  · refine hcov.ge.trans (le_iInf fun x => (iInf_le _ x).trans (iSup₂_le fun y hy => ?_))
    exact le_iSup_of_le y (le_inf
      (le_iSup_of_le (f ⟨y, hy⟩) (by rw [hg, hr]; exact le_top)) le_rfl)
  · refine le_inf (le_inf (le_iInf fun y => le_himp_iff.mpr inf_le_right)
      (le_iInf fun i => le_iInf fun y => le_iInf fun z => le_himp_iff.mpr ?_))
        (le_inf (le_iInf fun i => le_iInf fun y => le_himp_iff.mpr ?_)
          (le_iInf fun i => le_iInf fun y => le_iInf fun z => le_himp_iff.mpr ?_))
    · simp only [top_inf_eq, hs (g i) y]
      exact ht _ _ _
    · exact inf_le_right.trans (le_iSup (fun j => E (g j) y) i)
    · rw [top_inf_eq, inf_comm]
      exact ht _ _ _

/-- The minimum computed using fixed sets of names gives truth value one for
the exact cardinality statement with arbitrary Boolean-valued families. -/
theorem Minimum.minimumValue_eq_top [Nonempty Y] (h : Minimum R κ)
    (hc : BooleanCCC B) (hκ : ℵ₀ < κ)
    (hr : ∀ y, E y y = ⊤) (hs : ∀ y z, E y z = E z y)
    (ht : ∀ x y z, E x y ⊓ E y z ≤ E x z)
    (hresp : ∀ x y z, E y z ⊓ R x y ≤ R x z) :
    minimumValue E R κ = ⊤ := by
  have hz : (⨆ μ < κ, smallCover E R μ) = ⊥ :=
    bot_unique (iSup₂_le fun _ hm => (h.no_smallCover hc hκ hresp hm).le)
  rw [minimumValue, h.smallCover_eq_top hr hs ht, hz, compl_bot, inf_idem]

end BooleanRelation

end TopologyByExample.Forcing
