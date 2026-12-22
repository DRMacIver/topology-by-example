/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.Metacompactness

public import Mathlib.Tactic.DeriveCountable
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Semiregular spaces with a common maximal point over every arm

For each arm take a minimal point with two maximal successors, one private
and one shared by all arms. The upper-set topology is semiregular because
the maximal successors distinguish the order. A monotone self-map either
fixes the shared point or fixes a point on the arm containing its image.
With two arms the minima cannot be separated. With countably many arms,
any refinement of the cover by arms has infinite multiplicity at the
shared point.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
Extracted from `TopologyByExample.OpenProblems.Solutions.SharedPeak` by Gemini
(Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.SharedPeak

open Topology.IsUpperSet

/-- Semiregular poset space with arms indexed by `I` sharing a common maximal peak. -/
public inductive Crown (I : Type)
  | base (i : I)
  | leaf (i : I)
  | peak
  deriving Countable

open Crown

variable {I : Type}

/-- Order relation on `Crown I`. -/
@[expose] public def below : Crown I → Crown I → Prop
  | base i, base j => i = j
  | base i, leaf j => i = j
  | base _, peak => True
  | leaf i, leaf j => i = j
  | peak, peak => True
  | _, _ => False

public instance instPartialOrder : PartialOrder (Crown I) where
  le := below
  le_refl x := by cases x <;> simp [below]
  le_trans x y z h k := by
    cases x <;> cases y <;> cases z <;> simp only [below] at h k ⊢ <;> exact h.trans k
  le_antisymm x y h k := by
    cases x <;> cases y <;> simp only [below] at h k <;> simp [h]

public instance instTopologicalSpace : TopologicalSpace (Crown I) := Topology.upperSet _

/-- `Crown I` carries the upper-set topology. -/
public instance instIsUpperSet : Topology.IsUpperSet (Crown I) := ⟨rfl⟩

private theorem peak_max : IsMax (peak : Crown I) := by
  intro x h
  cases x <;> first | exact le_rfl | exact False.elim h

private theorem leaf_max (i : I) : IsMax (leaf i) := by
  intro x h
  cases x with
  | leaf j => exact (show i = j from h).symm
  | _ => exact False.elim h

private theorem cone_open (x : Crown I) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem cone_regular (x : Crown I) : interior (closure (Ici x)) = Ici x := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (cone_open x))
  intro y hy
  have h (z : Crown I) (hz : IsMax z) (hyz : y ≤ z) : x ≤ z := by
    have hcl := interior_subset (isOpen_iff_isUpperSet.mp isOpen_interior hyz hy)
    obtain ⟨w, hw, hx⟩ := mem_closure_iff.mp hcl _ (cone_open z) self_mem_Ici
    exact le_trans hx (hz hw)
  cases y with
  | peak => exact h _ peak_max le_rfl
  | leaf i => exact h _ (leaf_max i) le_rfl
  | base i =>
    have a := h _ (leaf_max i) rfl
    have b := h _ peak_max trivial
    cases x with
    | base j => exact a
    | leaf j => exact False.elim b
    | peak => exact False.elim a

public instance instSemiregularSpace : SemiregularSpace (Crown I) where
  isTopologicalBasis :=
    isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h ▸ isOpen_interior)
      fun x _ hx ho ↦ ⟨Ici x, cone_regular x, self_mem_Ici,
        fun _ hy ↦ isOpen_iff_isUpperSet.mp ho hy hx⟩

public instance instFixedPointProperty : FixedPointProperty (Crown I) where
  out f hf := by
    have hm : Monotone f := fun _ _ h ↦ specializes_iff_le.mp ((specializes_iff_le.mpr h).map hf)
    cases he : f peak with
    | peak => exact ⟨_, he⟩
    | base i =>
      have h := hm (show base i ≤ peak from trivial)
      rw [he] at h
      refine ⟨base i, ?_⟩
      cases hx : f (base i) <;> rw [hx] at h
      · exact congrArg base h
      · exact False.elim h
      · exact False.elim h
    | leaf i =>
      have h := hm (show base i ≤ peak from trivial)
      rw [he] at h
      cases hx : f (base i) <;> rw [hx] at h
      · exact ⟨_, hx.trans (congrArg base h)⟩
      · have he' := hx.trans (congrArg leaf h)
        have h' := hm (show base i ≤ leaf i from rfl)
        rw [he'] at h'
        exact ⟨_, le_antisymm (leaf_max i h') h'⟩
      · exact False.elim h

private theorem arm_finite (i : I) : (Ici (base i)).Finite := by
  refine ((finite_singleton (peak : Crown I)).insert (leaf i) |>.insert (base i)).subset ?_
  intro x hx
  cases x with
  | base j => exact Or.inl (congrArg base (show i = j from hx).symm)
  | leaf j => exact Or.inr (Or.inl (congrArg leaf (show i = j from hx).symm))
  | peak => exact Or.inr (Or.inr rfl)

private theorem in_arm [Nonempty I] (x : Crown I) : ∃ i, x ∈ Ici (base i) := by
  cases x with
  | base i => exact ⟨i, self_mem_Ici⟩
  | leaf i => exact ⟨i, rfl⟩
  | peak => exact ⟨Classical.arbitrary I, trivial⟩

public instance instWeaklyLocallyCompactSpace [Nonempty I] :
    WeaklyLocallyCompactSpace (Crown I) where
  exists_compact_mem_nhds x := by
    obtain ⟨i, hi⟩ := in_arm x
    exact ⟨_, (arm_finite i).isCompact, (cone_open _).mem_nhds hi⟩

/-- Two-arm crown space (finite, semiregular, not normal). -/
public abbrev Two := Crown Bool
/-- Countably-many-arm crown space (countable, semiregular, not countably metacompact). -/
public abbrev Many := Crown ℕ

public instance instFiniteTwo : Finite Two := by
  apply finite_univ_iff.mp
  exact (finite_iUnion (fun i : Bool ↦ arm_finite i)).subset fun x _ ↦ mem_iUnion.mpr (in_arm x)

public instance instHereditarilyParacompactSpaceTwo : HereditarilyParacompactSpace Two :=
  ⟨fun _ ↦ inferInstance⟩

private theorem not_normal : ¬NormalSpace Two := by
  intro h
  have hc (i : Bool) : IsClosed ({base i} : Set Two) := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_isUpperSet.mpr
    rintro x y hxy hx he
    rw [show y = base i from he] at hxy
    cases x with
    | base j => exact hx (congrArg base hxy)
    | _ => exact False.elim hxy
  obtain ⟨U, V, hu, hv, h₁, h₂, hd⟩ := normal_separation (hc false) (hc true) (by simp)
  exact hd.notMem_of_mem_left (isOpen_iff_isUpperSet.mp hu
    (show base false ≤ peak from trivial) (h₁ rfl))
    (isOpen_iff_isUpperSet.mp hv (show base true ≤ peak from trivial) (h₂ rfl))

private theorem not_complete : ¬CompletelyNormalSpace Two := fun _ ↦ not_normal inferInstance
private theorem not_full : ¬FullyT4Space Two := fun _ ↦ not_normal inferInstance

private theorem not_countablyMeta : ¬CountablyMetacompactSpace Many := by
  intro h
  let U := range fun i : ℕ ↦ Ici (base i)
  have ho : ∀ u ∈ U, IsOpen u := by rintro _ ⟨i, rfl⟩; exact cone_open _
  have hc : ⋃₀ U = Set.univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr (in_arm x)
  obtain ⟨V, hv, he, hf, hr⟩ := h.pointFinite_refinement U (countable_range _) ho hc
  have hchoose (i : ℕ) : ∃ v : V, base i ∈ v.val := by
    obtain ⟨v, h₁, h₂⟩ := mem_sUnion.mp (show base i ∈ ⋃₀ V by rw [he]; trivial)
    exact ⟨⟨v, h₁⟩, h₂⟩
  choose g hg using hchoose
  have hi : Function.Injective g := by
    intro i j e
    obtain ⟨_, ⟨k, rfl⟩, hsub⟩ := hr _ (g i).property
    have h₁ : k = i := hsub (hg i)
    have h₂ : k = j := hsub (by rw [e]; exact hg j : base j ∈ (g i).val)
    exact h₁.symm.trans h₂
  apply infinite_range_of_injective hi
  refine (hf peak).subset ?_
  rintro _ ⟨i, rfl⟩
  exact isOpen_iff_isUpperSet.mp (hv _ (g i).property) (show base i ≤ peak from trivial) (hg i)

private theorem not_meta : ¬MetacompactSpace Many := fun _ ↦ not_countablyMeta inferInstance
private theorem not_countablyPara : ¬CountablyParacompactSpace Many :=
  fun _ ↦ not_countablyMeta inferInstance

private theorem small : #Many < 𝔠 := mk_le_aleph0.trans_lt aleph0_lt_continuum

public section

/-- `Two` is not normal. -/
theorem not_normal_two : ¬NormalSpace Two := not_normal

/-- `Many` is not countably metacompact. -/
theorem not_countablyMetacompact_many : ¬CountablyMetacompactSpace Many := not_countablyMeta

/-- `Many` is countable. -/
instance instCountableMany : Countable Many := inferInstance

/-- `Two` is nonempty. -/
instance instNonemptyTwo : Nonempty Two := ⟨peak⟩

/-- `Many` is nonempty. -/
instance instNonemptyMany : Nonempty Many := ⟨peak⟩

end

end TopologyByExample.SharedPeak
