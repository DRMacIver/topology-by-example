/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Single.Basic
public import TopologyByExample.Theorems.BorelGaps.Colours
import Mathlib.Topology.Separation.Hausdorff

/-!
# Countable separation by accumulation points in the binary cube

Disjointness of the two sets of accumulation points already gives
separation. The inverse images of a countable base detect infinite
subsets. For mutual orthogonals the colours also give exact tests
for membership in both ideals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type*} {I J : Set (Set X)}

/-- The converse of the coordinate construction of disjoint colours.
A point accumulating an infinite subset of a member of J witnesses
a test meeting the given member of I only finitely. -/
theorem CountablySeparated.of_colours {p : X → ℕ → Bool}
    (hd : Disjoint (colour p J) (colour p I)) : CountablySeparated I J := by
  obtain ⟨L, hl, _, hb⟩ := exists_countable_basis (ℕ → Bool)
  refine CountablySeparated.of_infinite_hits (hl.image (Set.preimage p))
    fun A ha B hB C hc hi ↦ ?_
  obtain ⟨z, hz⟩ := exists_acc p hi
  have hn : ¬ Acc p A z := fun h ↦
    disjoint_left.mp hd ⟨B, hB, hz.mono hc⟩ ⟨A, ha, h⟩
  simp only [Acc, Set.Infinite, not_forall, not_not] at hn
  obtain ⟨V, hv, hf⟩ := hn
  obtain ⟨U, hu, hzU, hs⟩ := hb.mem_nhds_iff.mp hv
  exact ⟨_, mem_image_of_mem _ hu, hf.subset (inter_subset_inter_right _ (preimage_mono hs)),
    hz _ ((hb.isOpen hu).mem_nhds hzU)⟩

/-- For arbitrary families, countable separation is equivalent to the
existence of a map to the binary cube with disjoint colours. -/
theorem separated_iff_colours :
    CountablySeparated I J ↔ ∃ p : X → ℕ → Bool, Disjoint (colour p J) (colour p I) :=
  ⟨CountablySeparated.exists_colours, fun ⟨_, h⟩ ↦ CountablySeparated.of_colours h⟩

variable [Countable X]

/-- A Fréchet ideal is countably separated exactly when it and its
orthogonal can be given disjoint colours. -/
theorem Bipolar.single_iff_colours (hi : Bipolar I) :
    SingleSeparated I ↔
      ∃ p : X → ℕ → Bool, Disjoint (colour p (orth I)) (colour p I) :=
  hi.single_iff_separated.trans separated_iff_colours

/-- A full description of a countably separated Fréchet ideal by
accumulation points. The map may repeat values, and every accumulation
point of the ground set belongs to exactly one colour. -/
theorem Bipolar.single_iff_model (hi : Bipolar I) :
    SingleSeparated I ↔ ∃ p : X → ℕ → Bool,
      Disjoint (colour p (orth I)) (colour p I) ∧
      (∀ z, Acc p univ z → z ∈ colour p I ∨ z ∈ colour p (orth I)) ∧
      (∀ A, A ∈ I ↔ ∀ z, Acc p A z → z ∈ colour p I) ∧
      (∀ A, A ∈ orth I ↔ ∀ z, Acc p A z → z ∈ colour p (orth I)) := by
  rw [hi.single_iff_colours]
  refine ⟨fun ⟨p, hd⟩ ↦ ?_, fun ⟨p, hd, _⟩ ↦ ⟨p, hd⟩⟩
  let J : Bool → Set (Set X) := fun i ↦ if i then orth I else I
  have ho : ∀ i, orth (J i) = J (!i) := by
    rintro (_ | _)
    · rfl
    exact hi
  refine ⟨p, hd, fun z hz ↦ ?_, colour_exact ho hd false, colour_exact ho hd true⟩
  obtain ⟨i, h⟩ := colour_cover ho z hz
  cases i
  · exact Or.inl h
  exact Or.inr h

/-- Each accumulation point can be made the only one by passing to an
infinite subset. The map may repeat values even on that subset. -/
theorem Acc.exists_subset_with_unique_acc {p : X → ℕ → Bool} {B : Set X} {z : ℕ → Bool}
    (h : Acc p B z) : ∃ S ⊆ B, S.Infinite ∧ ∀ w, Acc p S w → w = z := by
  let f : B → X := Subtype.val
  have hb : Acc (p ∘ f) univ z := by
    intro U hu
    apply Infinite.of_image f
    apply (h U hu).mono
    rintro x ⟨hx, hy⟩
    exact ⟨⟨x, hx⟩, ⟨mem_univ _, hy⟩, rfl⟩
  obtain ⟨S, hs, hk⟩ := hb.exists_infinite
  refine ⟨f '' S, image_subset_iff.mpr (fun x _ ↦ x.property),
    hs.image Subtype.val_injective.injOn, fun w hw ↦ ?_⟩
  by_contra hn
  obtain ⟨U, V, hu, hv, hwu, hzv, hd⟩ := t2_separation hn
  have hi : (S ∩ f ⁻¹' (p ⁻¹' U)).Infinite := by
    apply Infinite.of_image f
    rw [image_inter_preimage]
    exact hw U (hu.mem_nhds hwu)
  obtain ⟨x, hx, hx'⟩ := (hk _ inter_subset_left hi V (hv.mem_nhds hzv)).nonempty
  exact disjoint_left.mp hd hx.2 hx'

/-- If one colour describes ideal membership, its complement describes
the orthogonal by the same test. -/
theorem orth_iff_acc_compl {p : X → ℕ → Bool} {C : Set (ℕ → Bool)}
    (he : ∀ A, A ∈ I ↔ ∀ z, Acc p A z → z ∈ C) (B : Set X) :
    B ∈ orth I ↔ ∀ z, Acc p B z → z ∈ Cᶜ := by
  constructor
  · intro hb z hz hc
    obtain ⟨S, hs, hi, hk⟩ := hz.exists_subset_with_unique_acc
    have hm : S ∈ I := (he S).mpr fun w hw ↦ (hk w hw).symm ▸ hc
    exact hi ((hb S hm).subset (subset_inter hs Subset.rfl))
  intro h A ha
  by_contra hi
  obtain ⟨z, hz⟩ := exists_acc p (show (B ∩ A).Infinite from hi)
  exact h z (hz.mono inter_subset_left) ((he A).mp ha z (hz.mono inter_subset_right))

/-- A family on a countable set is a countably separated Fréchet ideal
exactly when membership means that its accumulation points in a binary
cube all lie in one specified set. -/
theorem bipolar_single_iff_model :
    Bipolar I ∧ SingleSeparated I ↔
      ∃ (p : X → ℕ → Bool) (C : Set (ℕ → Bool)),
        ∀ A, A ∈ I ↔ ∀ z, Acc p A z → z ∈ C := by
  constructor
  · rintro ⟨hi, hs⟩
    obtain ⟨p, _, _, he, _⟩ := hi.single_iff_model.mp hs
    exact ⟨p, _, he⟩
  rintro ⟨p, C, he⟩
  have hj := orth_iff_acc_compl he
  have hi : Bipolar I := by
    unfold Bipolar
    ext A
    rw [orth_iff_acc_compl hj, compl_compl, he]
  refine ⟨hi, hi.single_iff_colours.mpr ⟨p, disjoint_left.mpr ?_⟩⟩
  rintro z ⟨B, hb, hz⟩ ⟨A, ha, hw⟩
  exact (hj B).mp hb z hz ((he A).mp ha z hw)

end TopologyByExample.Alpha.Transversal.Separation
