/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.ProjectiveProperties

/-!
# Lower tubes over the space of real sequences

Each level is discrete, but neighbourhoods contain full product neighbourhoods
below their centres. Projection onto the real sequences is continuous and
the space is connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.LowerTubes

/-- Real sequences in countably many levels. -/
structure Space where
  /-- The real sequence. -/
  base : ℕ → ℝ
  /-- The level number. -/
  level : ℕ

instance : Nontrivial Space :=
  ⟨⟨0, 0⟩, ⟨0, 1⟩, fun h ↦ Nat.zero_ne_one (congrArg Space.level h)⟩

/-- At a point require a product neighbourhood on all lower levels. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (ℕ → ℝ), IsOpen V ∧ x.base ∈ V ∧
    ∀ y : Space, y.level < x.level → y.base ∈ V → y ∈ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter U W hu hw x hx := by
    obtain ⟨A, ha, hx', hs⟩ := hu x hx.1
    obtain ⟨B, hb, hx'', ht⟩ := hw x hx.2
    exact ⟨A ∩ B, ha.inter hb, ⟨hx', hx''⟩,
      fun _ h hy ↦ ⟨hs _ h hy.1, ht _ h hy.2⟩⟩
  isOpen_sUnion F hf x hx := by
    obtain ⟨U, hu, hxu⟩ := hx
    obtain ⟨V, hv, hx', hs⟩ := hf U hu x hxu
    exact ⟨V, hv, hx', fun _ h hy ↦ mem_sUnion_of_mem (hs _ h hy) hu⟩

/-- An open set can isolate a point in its own level. -/
theorem sigmaDiscrete : SigmaDiscreteSpace Space := by
  refine ⟨fun n ↦ {x | x.level = n}, eq_univ_of_forall fun x ↦
    mem_iUnion.mpr ⟨x.level, rfl⟩, fun n ↦ isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
  intro x hx
  refine ⟨{y : Space | y = x ∨ y.level < n}, ?_, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨.inl rfl, hx⟩)⟩
  · rintro y hy
    have h : y.level ≤ n := hy.elim (fun e ↦ e.symm ▸ le_of_eq hx) le_of_lt
    exact ⟨univ, isOpen_univ, trivial, fun _ hy' _ ↦ .inr (lt_of_lt_of_le hy' h)⟩
  rintro y ⟨hy, hy'⟩
  exact hy.resolve_right (fun h ↦ h.ne hy')

/-- Projection to the real sequences is continuous. -/
theorem continuous_base : Continuous Space.base :=
  continuous_def.mpr fun U hu _ hx ↦ ⟨U, hu, hx, fun _ _ hy ↦ hy⟩

/-- The image consisting of all real sequences is not Menger. -/
theorem not_projectivelyMenger : ¬ProjectivelyMenger Space := by
  intro h
  have hc : CompactSpace ℝ := CoverGames.compact_of_power
    (h _ Space.base continuous_base fun f ↦ ⟨⟨f, 0⟩, rfl⟩)
  exact not_bddAbove_univ (isCompact_univ (X := ℝ)).bddAbove

private theorem bottom {U : Set Space} (ho : IsOpen U) (x : Space) (hx : x ∈ U) :
    (⟨x.base, 0⟩ : Space) ∈ U := by
  rcases x with ⟨a, n⟩
  rcases n with _ | n
  · exact hx
  obtain ⟨_, _, ha, hs⟩ := ho _ hx
  exact hs _ (Nat.zero_lt_succ n) ha

private theorem open_bottom {U : Set Space} (hu : IsClopen U) :
    IsOpen ((fun x ↦ (⟨x, 0⟩ : Space)) ⁻¹' U) := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  have h : (⟨x, 1⟩ : Space) ∈ U :=
    by_contra fun hn ↦ bottom hu.isClosed.isOpen_compl ⟨x, 1⟩ hn hx
  obtain ⟨V, hv, hx', hs⟩ := hu.isOpen _ h
  exact Filter.mem_of_superset (hv.mem_nhds hx') fun _ hy ↦ hs _ Nat.zero_lt_one hy

/-- A clopen subset is determined by its clopen trace on the ordinary real sequences. -/
theorem connected : PreconnectedSpace Space := by
  refine preconnectedSpace_iff_clopen.mpr fun U hu ↦ ?_
  have hc : IsClopen ((fun x ↦ (⟨x, 0⟩ : Space)) ⁻¹' U) :=
    ⟨isOpen_compl_iff.mp (open_bottom hu.compl), open_bottom hu⟩
  rcases isClopen_iff.mp hc with he | he
  · left
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    exact notMem_empty x.base (he ▸ (show x.base ∈ (fun a ↦ (⟨a, 0⟩ : Space)) ⁻¹' U from
      bottom hu.isOpen x hx))
  right
  exact eq_univ_of_forall fun x ↦ by_contra fun hn ↦
    bottom hu.isClosed.isOpen_compl x hn (show x.base ∈ (fun a ↦ (⟨a, 0⟩ : Space)) ⁻¹' U from
      he.symm ▸ mem_univ x.base)

/-- Two values of the zeroth coordinate give disjoint zero sets. -/
theorem not_stronglyZeroDimensional : ¬StronglyZeroDimensionalSpace Space := by
  intro h
  have := connected
  let f (x : Space) := x.base 0
  have hf : Continuous f := (continuous_apply _).comp continuous_base
  have hz (a : ℝ) : ZeroSets.IsZeroSet {x | f x = a} :=
    ⟨fun x ↦ f x - a, hf.sub continuous_const, by ext; simp [sub_eq_zero]⟩
  obtain ⟨U, hu, hs, ht⟩ := h.out _ _ (hz 0) (hz 1)
    (disjoint_left.mpr fun _ h₁ h₂ ↦ zero_ne_one (α := ℝ) (h₁.symm.trans h₂))
  have he := hu.eq_univ ⟨⟨0, 0⟩, hs rfl⟩
  exact ht (show (⟨1, 0⟩ : Space) ∈ {x | f x = 1} from rfl) (he.symm ▸ mem_univ _)

end TopologyByExample.LowerTubes
