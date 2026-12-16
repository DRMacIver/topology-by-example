/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.PiBases

/-!
# Two open long rays joined at their long ends

Every point separates this space. At the common endpoint no countable
family of nonempty open sets can refine all neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

/-- The junction and the points on the two branches. -/
inductive JoinedLongRays
  | junction
  | arm (b : Bool) (x : OpenLongRay)

namespace JoinedLongRays

instance : Nonempty JoinedLongRays := ⟨junction⟩

/-- Each arm is open. A neighbourhood of the junction contains a tail of each arm. -/
instance : TopologicalSpace JoinedLongRays where
  IsOpen U := (∀ b, IsOpen (arm b ⁻¹' U)) ∧
    (junction ∈ U → ∃ x, ∀ b y, x < y → arm b y ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨OpenLongRay.r 0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun b ↦ (hu.1 b).inter (hv.1 b), fun h ↦ ?_⟩
    obtain ⟨x, hx⟩ := hu.2 h.1
    obtain ⟨y, hy⟩ := hv.2 h.2
    exact ⟨max x y, fun b z hz ↦ ⟨hx b z ((le_max_left _ _).trans_lt hz),
      hy b z ((le_max_right _ _).trans_lt hz)⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · intro b
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 b
    · rintro ⟨U, hu, he⟩
      obtain ⟨x, hx⟩ := (hs _ hu).2 he
      exact ⟨x, fun b y hy ↦ mem_sUnion.mpr ⟨U, hu, hx b y hy⟩⟩

private theorem branch_open (b : Bool) : IsOpen (range (arm b)) := by
  refine ⟨fun c ↦ ?_, by rintro ⟨_, h⟩; cases h⟩
  by_cases he : c = b
  · simp [he]
  · have hn : arm c ⁻¹' range (arm b) = ∅ := by
      apply eq_empty_of_forall_notMem
      rintro _ ⟨_, h⟩
      exact he (arm.inj h).1.symm
    rw [hn]
    exact isOpen_empty

private theorem branch_preconnected (b : Bool) :
    IsPreconnected (insert junction (range (arm b))) := by
  have hc : Continuous (arm b) := continuous_def.mpr fun _ h ↦ h.1 b
  refine (isPreconnected_range hc).subset_closure (subset_insert _ _)
    (insert_subset ?_ subset_closure)
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨x, h⟩ := hu.2 hx
  obtain ⟨y, hy⟩ := exists_gt x
  exact ⟨_, h b y hy, mem_range_self _⟩

private theorem connected : ConnectedSpace JoinedLongRays := by
  refine {isPreconnected_univ := ?_, toNonempty := inferInstance}
  have he : insert junction (range (arm false)) ∪ insert junction (range (arm true)) =
      univ := by
    apply eq_univ_of_forall
    rintro (_ | ⟨b, x⟩)
    · exact Or.inl (mem_insert _ _)
    cases b
    · exact Or.inl (Or.inr (mem_range_self _))
    · exact Or.inr (Or.inr (mem_range_self _))
  rw [← he]
  exact (branch_preconnected false).union junction (mem_insert _ _) (mem_insert _ _)
    (branch_preconnected true)

private theorem cut_junction : ¬ IsPreconnected ({junction}ᶜ : Set JoinedLongRays) := by
  intro h
  have hsub : ({junction}ᶜ : Set JoinedLongRays) ⊆ range (arm false) ∪ range (arm true) := by
    rintro (_ | ⟨b, x⟩) hx
    · exact (hx rfl).elim
    cases b
    · exact Or.inl (mem_range_self _)
    · exact Or.inr (mem_range_self _)
  obtain ⟨_, _, ⟨x, rfl⟩, ⟨_, he⟩⟩ :=
    h _ _ (branch_open false) (branch_open true) hsub
      ⟨arm false (OpenLongRay.r 0), by simp, mem_range_self _⟩
      ⟨arm true (OpenLongRay.r 0), by simp, mem_range_self _⟩
  cases he

private def below (b : Bool) (x : OpenLongRay) : Set JoinedLongRays :=
  {z | match z with
    | junction => False
    | arm c y => c = b ∧ y < x}

private def above (b : Bool) (x : OpenLongRay) : Set JoinedLongRays :=
  {z | match z with
    | junction => True
    | arm c y => c ≠ b ∨ x < y}

private theorem below_open (b : Bool) (x : OpenLongRay) : IsOpen (below b x) := by
  refine ⟨fun c ↦ ?_, fun h ↦ False.elim h⟩
  change IsOpen {y : OpenLongRay | c = b ∧ y < x}
  by_cases he : c = b
  · simp only [he, true_and]
    exact isOpen_Iio (a := x)
  · simp [he]

private theorem above_open (b : Bool) (x : OpenLongRay) : IsOpen (above b x) := by
  refine ⟨fun c ↦ ?_, fun _ ↦ ⟨x, fun _ _ hy ↦ Or.inr hy⟩⟩
  change IsOpen {y : OpenLongRay | c ≠ b ∨ x < y}
  by_cases he : c = b
  · simp only [he, ne_eq, not_true_eq_false, false_or]
    exact isOpen_Ioi (a := x)
  · simp [he]

private theorem sides_disjoint (b : Bool) (x : OpenLongRay) :
    Disjoint (below b x) (above b x) := by
  rw [Set.disjoint_left]
  intro z hz hz'
  cases z with
  | junction => exact hz
  | arm c y => exact hz'.elim (fun h ↦ h hz.1) (not_lt_of_ge hz.2.le)

/-- Any two points can be separated by cutting strictly between them. -/
theorem hausdorff : T2Space JoinedLongRays := by
  constructor
  intro p q hpq
  cases p with
  | junction =>
    cases q with
    | junction => exact (hpq rfl).elim
    | arm b x =>
      obtain ⟨y, hy⟩ := exists_gt x
      exact ⟨_, _, above_open b y, below_open b y, trivial, ⟨rfl, hy⟩,
        (sides_disjoint b y).symm⟩
  | arm b x =>
    cases q with
    | junction =>
      obtain ⟨y, hy⟩ := exists_gt x
      exact ⟨_, _, below_open b y, above_open b y, ⟨rfl, hy⟩, trivial, sides_disjoint b y⟩
    | arm c y =>
      by_cases he : c = b
      · subst c
        have hne : x ≠ y := fun h ↦ hpq (congrArg (arm b) h)
        rcases hne.lt_or_gt with h | h
        · obtain ⟨z, hx, hy⟩ := exists_between h
          exact ⟨_, _, below_open b z, above_open b z, ⟨rfl, hx⟩, Or.inr hy, sides_disjoint b z⟩
        · obtain ⟨z, hy, hx⟩ := exists_between h
          exact ⟨_, _, above_open b z, below_open b z, Or.inr hx, ⟨rfl, hy⟩,
            (sides_disjoint b z).symm⟩
      · obtain ⟨z, hz⟩ := exists_gt x
        exact ⟨_, _, below_open b z, above_open b z, ⟨rfl, hz⟩, Or.inl he, sides_disjoint b z⟩

private theorem cut_arm (b : Bool) (x : OpenLongRay) :
    ¬ IsPreconnected ({arm b x}ᶜ : Set JoinedLongRays) := by
  intro h
  have hsub : ({arm b x}ᶜ : Set JoinedLongRays) ⊆ below b x ∪ above b x := by
    rintro (_ | ⟨c, y⟩) hy
    · exact Or.inr trivial
    by_cases he : c = b
    · subst c
      have hn : y ≠ x := fun h ↦ hy (congrArg (arm b) h)
      exact hn.lt_or_gt.imp (fun h ↦ ⟨rfl, h⟩) Or.inr
    · exact Or.inr (Or.inl he)
  obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt x
  obtain ⟨z, _, hz, hz'⟩ :=
    h _ _ (below_open b x) (above_open b x) hsub
      ⟨arm b (OpenLongRay.r n), by simpa using hn.ne, rfl, hn⟩
      ⟨junction, by simp, trivial⟩
  exact Set.disjoint_left.mp (sides_disjoint b x) hz hz'

/-- Deleting any point separates the joined rays. -/
theorem cutPointSpace : CutPointSpace JoinedLongRays where
  toConnectedSpace := connected
  cut
    | junction => cut_junction
    | arm b x => cut_arm b x

private def tails (x : OpenLongRay) : Set JoinedLongRays :=
  {z | match z with
    | junction => True
    | arm _ y => x < y}

private theorem tails_open (x : OpenLongRay) : IsOpen (tails x) :=
  ⟨fun _ ↦ isOpen_Ioi, fun _ ↦ ⟨x, fun _ _ h ↦ h⟩⟩

/-- Countably many nonempty open sets cannot refine all neighbourhoods of the junction. -/
theorem not_piCharacter : ¬ CountablePiCharacter JoinedLongRays := by
  intro h
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out junction
  have : Countable B := hn.to_subtype
  have hex (U : B) : ∃ x b, arm b x ∈ U.val := by
    obtain ⟨hu, z, hz⟩ := hb _ U.property
    cases z with
    | arm b x => exact ⟨x, b, hz⟩
    | junction =>
      obtain ⟨x, hx⟩ := hu.2 hz
      obtain ⟨y, hy⟩ := exists_gt x
      exact ⟨y, false, hx false y hy⟩
  choose x b hx using hex
  obtain ⟨a, ha⟩ := OpenLongRay.bddAbove_of_countable (countable_range x)
  obtain ⟨U, hu, hsub⟩ := hr _ (tails_open a) trivial
  have he : x ⟨U, hu⟩ ≤ a := ha (mem_range_self _)
  exact not_lt_of_ge he (hsub (hx ⟨U, hu⟩))

end JoinedLongRays

end TopologyByExample
