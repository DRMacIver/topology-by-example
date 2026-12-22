/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColouredFan
public import TopologyByExample.Theorems.Metacompactness

/-!
# Splitting the limit points of a coloured fan

Replace each coloured tip with a finite level of the binary tree. A
neighbourhood of the additional point omits a set of tips meeting all
but finitely many of the assigned branches finitely. This allows a
point-finite refinement of any open cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped Cardinal

namespace TopologyByExample.PrefixTips

open Coloured (I Supports)

/-- A separate binary sequence for each countable ordinal. -/
def branch : I ↪ Set ℕ := Classical.choice (show Cardinal.mk I ≤ Cardinal.mk (Set ℕ) from by
  rw [Cardinal.mk_set_nat]
  simpa only [I, OrdinalCombinatorics.OmegaOne, RudinDowker.cardinal_index, Nat.cast_zero,
    zero_add] using Cardinal.aleph_one_le_continuum)

/-- A finite binary string together with its length. -/
abbrev Node := Σ n : ℕ, Fin n → Prop

/-- The prefix of length `n`. -/
def initial (a : I) (n : ℕ) : Node := ⟨n, fun j ↦ j.val ∈ branch a⟩

/-- Each level of the binary tree is finite. -/
theorem finite_level (n : ℕ) : {s : Node | s.1 = n}.Finite := by
  refine (finite_range (fun f : Fin n → Prop ↦ (⟨n, f⟩ : Node))).subset ?_
  rintro ⟨m, f⟩ (h : m = n)
  subst m
  exact mem_range_self _

private theorem common_finite {a b : I} (h : a ≠ b) :
    (range (initial a) ∩ range (initial b)).Finite := by
  have hd : ∃ n, (n ∈ branch a) ≠ (n ∈ branch b) := by
    by_contra! he
    exact h (branch.injective (Set.ext fun n ↦ Iff.of_eq (he n)))
  obtain ⟨n, hn⟩ := hd
  refine ((finite_Iic n).image (initial a)).subset ?_
  rintro _ ⟨⟨m, rfl⟩, k, he⟩
  have hkm : k = m := congrArg Sigma.fst he
  subst k
  refine ⟨m, mem_Iic.mpr (le_of_not_gt fun hlt ↦ hn ?_), rfl⟩
  have hfun : (initial b m).2 = (initial a m).2 := eq_of_heq (Sigma.mk.inj he).2
  exact (congrFun hfun ⟨n, hlt⟩).symm

/-- The exceptional branches of a set of omitted tips. -/
def exceptional (T : Set Node) : Set I :=
  {a | (range (initial a) ∩ T).Infinite}

/-- Enlarging a set of tips preserves every exceptional branch. -/
theorem exceptional_mono {T W : Set Node} (h : T ⊆ W) :
    exceptional T ⊆ exceptional W := fun _ he ↦ he.mono (inter_subset_inter Subset.rfl h)

/-- Every finite set of tips is admissible. -/
theorem admissible_finite {T : Set Node} (h : T.Finite) : (exceptional T).Finite :=
  finite_empty.subset fun _ he ↦ (he (h.subset inter_subset_right)).elim

/-- Every infinite set of tips contains an infinite admissible subset. -/
theorem admissible_subset {T : Set Node} (h : T.Infinite) :
    ∃ W ⊆ T, W.Infinite ∧ (exceptional W).Finite := by
  rcases (exceptional T).eq_empty_or_nonempty with he | ⟨a, ha⟩
  · exact ⟨T, Subset.rfl, h, by rw [he]; exact finite_empty⟩
  refine ⟨_, inter_subset_right, ha, (finite_singleton a).subset ?_⟩
  intro b hb
  by_contra hn
  exact hb ((common_finite (show b ≠ a from hn)).subset
    (inter_subset_inter Subset.rfl inter_subset_left))

/-- Isolated ordinals, one tip for each binary string, and an additional point. -/
inductive Fan (d : Supports)
  /-- The added point. -/
  | apex
  /-- A tip. -/
  | tip (s : Node)
  /-- An isolated ordinal. -/
  | pt (a : I)

open Fan

variable {d : Supports}

instance : Nontrivial (Fan d) :=
  ⟨apex, pt (Classical.arbitrary I), by simp⟩

instance : TopologicalSpace (Fan d) where
  IsOpen U := (apex ∈ U → (exceptional {s | tip s ∉ U}).Finite) ∧
    ∀ i, {a ∈ d.A i | tip (initial a (d.t i)) ∈ U ∧ pt a ∉ U}.Finite
  isOpen_univ := ⟨fun _ ↦ admissible_finite (by simp), by simp⟩
  isOpen_inter U V hu hv := by
    constructor
    · intro ha
      refine ((hu.1 ha.1).union (hv.1 ha.2)).subset ?_
      intro a h
      by_contra hn
      have h1 : (range (initial a) ∩ {s | tip s ∉ U}).Finite :=
        not_infinite.mp (fun h ↦ hn (Or.inl h))
      have h2 : (range (initial a) ∩ {s | tip s ∉ V}).Finite :=
        not_infinite.mp (fun h ↦ hn (Or.inr h))
      refine h ((h1.union h2).subset fun s hs ↦ ?_)
      by_cases hx : tip s ∈ U
      · exact Or.inr ⟨hs.1, fun hy ↦ hs.2 ⟨hx, hy⟩⟩
      exact Or.inl ⟨hs.1, hx⟩
    · intro i
      refine ((hu.2 i).union (hv.2 i)).subset fun a ha ↦ ?_
      by_cases h : pt a ∈ U
      · exact Or.inr ⟨ha.1, ha.2.1.2, fun h' ↦ ha.2.2 ⟨h, h'⟩⟩
      exact Or.inl ⟨ha.1, ha.2.1.1, h⟩
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨U, hu, hx⟩
      exact ((hs U hu).1 hx).subset (exceptional_mono fun _ hn h ↦ hn (mem_sUnion_of_mem h hu))
    intro i
    let T := {s : Node | s.1 = d.t i ∧ tip s ∈ ⋃₀ S}
    have ht : T.Finite := (finite_level (d.t i)).subset fun _ h ↦ h.1
    choose! U hu hm using fun s (h : s ∈ T) ↦ mem_sUnion.mp h.2
    refine (ht.biUnion fun s h ↦ (hs _ (hu s h)).2 i).subset ?_
    rintro a ⟨ha, hy, hn⟩
    have h : initial a (d.t i) ∈ T := ⟨rfl, hy⟩
    exact mem_iUnion₂.mpr ⟨_, h, ha, hm _ h, fun hx ↦ hn (mem_sUnion_of_mem hx (hu _ h))⟩

/-- The ordinal points are isolated. -/
theorem isolated (a : I) : IsOpen ({pt a} : Set (Fan d)) :=
  ⟨fun h ↦ by simp at h, by simp⟩

instance : T1Space (Fan d) where
  t1 x := by
    rw [← isOpen_compl_iff]
    cases x with
    | apex => exact ⟨fun h ↦ (h rfl).elim, by simp⟩
    | tip s => exact ⟨fun _ ↦ admissible_finite (by simp), by simp⟩
    | pt a =>
      refine ⟨fun _ ↦ admissible_finite (by simp), fun i ↦ (finite_singleton a).subset ?_⟩
      exact fun _ h ↦ pt.inj (not_not.mp h.2.2)

/-- Keep only the ordinals with the indicated prefix, avoiding the given exceptions. -/
def cone (s : Node) (E : Set I) : Set (Fan d) :=
  insert (tip s) (pt '' {a | a ∉ E ∧ s ∈ range (initial a)})

/-- Removing finitely many ordinals from a cone gives an open neighbourhood of the tip. -/
theorem open_cone (s : Node) {E : Set I} (he : E.Finite) :
    IsOpen (cone s E : Set (Fan d)) := by
  refine ⟨fun h ↦ by simp [cone] at h, fun i ↦ he.subset ?_⟩
  rintro a ⟨_, hy, hn⟩
  have h : initial a (d.t i) = s := by simpa [cone] using hy
  exact by_contra fun ha ↦ hn (mem_insert_of_mem _ ⟨a, ⟨ha, _, h⟩, rfl⟩)

/-- Restrict the cover members for the omitted tips to their respective cones. -/
theorem metacompact : MetacompactSpace (Fan d) := by
  classical
  constructor
  intro U ho hc
  choose W hw hx using fun x : Fan d ↦ mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hc]; trivial)
  let T := {s | tip s ∉ W apex}
  let E := exceptional T
  have he : E.Finite := (ho _ (hw apex)).1 (hx apex)
  let V (s : Node) := W (tip s) ∩ cone s E
  let D := fun a ↦ ({pt a} : Set (Fan d))
  let R := insert (W apex) (V '' T ∪ range D)
  refine ⟨R, ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro _ (rfl | ⟨s, _, rfl⟩ | ⟨a, rfl⟩)
    · exact ho _ (hw _)
    · exact (ho _ (hw _)).inter (open_cone s he)
    exact isolated a
  · rintro (_ | s | a)
    · exact mem_sUnion.mpr ⟨_, mem_insert _ _, hx apex⟩
    · by_cases h : tip s ∈ W apex
      · exact mem_sUnion.mpr ⟨_, mem_insert _ _, h⟩
      exact mem_sUnion.mpr ⟨_, mem_insert_of_mem _ (Or.inl (mem_image_of_mem V h)),
        hx _, mem_insert _ _⟩
    exact mem_sUnion.mpr ⟨_, mem_insert_of_mem _ (Or.inr (mem_range_self a)), rfl⟩
  · intro x
    have hv : {s ∈ T | x ∈ V s}.Finite := by
      cases x with
      | apex => simp [V, cone]
      | tip t =>
        refine (finite_singleton t).subset fun s hs ↦ ?_
        simpa [cone, eq_comm] using hs.2.2
      | pt a =>
        by_cases h : a ∈ E
        · simp [V, cone, h]
        refine (not_infinite.mp (show ¬(range (initial a) ∩ T).Infinite from h)).subset
          fun s hs ↦ ⟨?_, hs.1⟩
        simpa [cone, h] using hs.2.2
    refine ((((hv.image V).insert (W apex)).insert {x}).preimage
      (Subtype.val_injective (p := fun v ↦ v ∈ R)).injOn).subset ?_
    rintro ⟨v, rfl | ⟨s, hs, rfl⟩ | ⟨a, rfl⟩⟩ h
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr (mem_image_of_mem _ (show s ∈ {s ∈ T | x ∈ V s} from ⟨hs, h⟩)))
    exact Or.inl (congrArg singleton (show x = pt a from h).symm)
  · rintro _ (rfl | ⟨s, _, rfl⟩ | ⟨a, rfl⟩)
    · exact ⟨_, hw apex, Subset.rfl⟩
    · exact ⟨_, hw _, inter_subset_left⟩
    exact ⟨_, hw _, singleton_subset_iff.mpr (hx _)⟩

end TopologyByExample.PrefixTips
