/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RadialMore
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# A pseudoradial extension with countably many discrete layers

Approximate a neighbourhood family by well-ordered initial segments, using
a new depth at each step. A countable choice of copies lets a neighbourhood
of the original space omit any single copy. This keeps each layer discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RadialLayers

universe u

/-- Original points and countably many layers of families of subsets. -/
inductive Point (X : Type u)
  /-- The embedded point. -/
  | base (x : X)
  /-- A family of tests in the given copy and depth. -/
  | node (i d : ℕ) (F : Set (Set X))

open Point

variable {X : Type u} [TopologicalSpace X]

/-- All open neighbourhoods of a point. -/
def tests (x : X) : Set (Set X) := {U | IsOpen U ∧ x ∈ U}

/-- The inclusive initial segment of a well-ordered family. -/
def segment {F : Set (Set X)} {I : Type u} [LinearOrder I] (e : I ≃ F) (j : I) :
    Set (Set X) :=
  (fun k ↦ (e k).val) '' Iic j

/-- Openness expressed by the three prescribed convergences. -/
def Good (U : Set (Point X)) : Prop :=
  (∀ x, base x ∈ U → ∀ᶠ i in atTop, node i 0 (tests x) ∈ U) ∧
  (∀ i d (F : Set (Set X)), node i d F ∈ U → F.Finite →
    ∀ x ∈ ⋂₀ F, base x ∈ U) ∧
  ∀ i d (F : Set (Set X)) (I : Type u) [Nonempty I] [LinearOrder I] [WellFoundedLT I]
    (e : I ≃ F), node i d F ∈ U → ∀ᶠ j : I in atTop, node i (d + 1) (segment e j) ∈ U

instance : TopologicalSpace (Point X) where
  IsOpen := Good
  isOpen_univ := ⟨fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial, fun _ _ _ _ _ _ _ ↦ trivial,
    fun _ _ _ _ _ _ _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ ha hb := by
    refine ⟨fun x hx ↦ (ha.1 x hx.1).and (hb.1 x hx.2), ?_, ?_⟩
    · exact fun i d F h hf x hx ↦ ⟨ha.2.1 i d F h.1 hf x hx, hb.2.1 i d F h.2 hf x hx⟩
    · intro i d F I _ _ _ e h
      exact (ha.2.2 i d F I e h.1).and (hb.2.2 i d F I e h.2)
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_, ?_⟩
    · rintro x ⟨U, hu, hx⟩
      exact ((hs U hu).1 x hx).mono fun _ h ↦ mem_sUnion.mpr ⟨U, hu, h⟩
    · rintro i d F ⟨U, hu, h⟩ hf x hx
      exact mem_sUnion.mpr ⟨U, hu, (hs U hu).2.1 i d F h hf x hx⟩
    · rintro i d F I _ _ _ e ⟨U, hu, h⟩
      exact ((hs U hu).2.2 i d F I e h).mono fun _ hj ↦ mem_sUnion.mpr ⟨U, hu, hj⟩

/-- Each prescribed convergence is tested by radial closure. -/
theorem pseudo : RadialMore.Pseudo (Point X) := by
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp ?_⟩
  change Good Aᶜ
  refine ⟨?_, ?_, ?_⟩
  · intro x hx
    by_contra! hn
    choose f hle hmem using frequently_atTop.mp hn
    have hf := tendsto_atTop_mono hle tendsto_id
    apply hx
    apply ha.mem (f := fun n ↦ node (f n) 0 (tests x)) (fun n ↦ not_not.mp (hmem n))
    exact tendsto_nhds.mpr fun V hv hxv ↦ hf.eventually ((show Good V from hv).1 x hxv)
  · intro i d F h hf x hx hxa
    apply h
    apply ha.mem (f := fun _ : ℕ ↦ base x) (fun _ ↦ hxa)
    exact tendsto_nhds.mpr fun V hv hvn ↦
      Eventually.of_forall fun _ ↦ (show Good V from hv).2.1 i d F hvn hf x hx
  · intro i d F I _ _ _ e h
    by_contra! hn
    choose f hle hmem using frequently_atTop.mp hn
    have hf := tendsto_atTop_mono hle tendsto_id
    apply h
    apply ha.mem (f := fun j ↦ node i (d + 1) (segment e (f j))) (fun j ↦ not_not.mp (hmem j))
    exact tendsto_nhds.mpr fun V hv hvn ↦ hf.eventually ((show Good V from hv).2.2 i d F I e hvn)

private theorem finite_tests {U : Set (Point X)} (hu : Good U) (i d : ℕ)
    (F : Set (Set X)) (hn : node i d F ∈ U) :
    ∃ G ⊆ F, G.Finite ∧ ⋂₀ G ⊆ base ⁻¹' U := by
  suffices h : ∀ κ : Cardinal.{u}, ∀ d (F : Set (Set X)), #F = κ → node i d F ∈ U →
      ∃ G ⊆ F, G.Finite ∧ ⋂₀ G ⊆ base ⁻¹' U from h _ d F rfl hn
  intro κ
  induction κ using (wellFounded_lt (α := Cardinal.{u})).induction with
  | h κ ih =>
    intro d F he hF
    subst κ
    rcases F.finite_or_infinite with hf | hf
    · exact ⟨F, subset_rfl, hf, fun x hx ↦ hu.2.1 i d F hF hf x hx⟩
    have : Infinite F := hf.to_subtype
    obtain ⟨ord, wf, ho⟩ := exists_ord_eq_type_lt F
    obtain ⟨j, hj⟩ := (@hu.2.2 i d F F inferInstance ord wf (Equiv.refl F) hF).exists
    have lt : #(segment (Equiv.refl F) j) < #F :=
      mk_image_le.trans_lt (mk_Iic_lt j ho (aleph0_le_mk _))
    obtain ⟨G, hg, hgf, hgu⟩ := ih _ lt _ _ rfl hj
    refine ⟨G, hg.trans ?_, hgf, hgu⟩
    rintro _ ⟨k, _, rfl⟩
    exact k.property

/-- The inclusion induces precisely the starting topology. -/
theorem embedding : IsEmbedding (base : X → Point X) := by
  refine ⟨⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩, fun _ _ h ↦ Point.base.inj h⟩
  rw [isOpen_induced_iff]
  constructor
  · intro hs
    let U : Set (Point X) := {p | match p with
      | base x => x ∈ s
      | node _ _ F => s ∈ F}
    refine ⟨U, show Good U from ⟨?_, ?_, ?_⟩, rfl⟩
    · exact fun x hx ↦ Eventually.of_forall fun _ ↦ ⟨hs, hx⟩
    · exact fun _ _ _ h _ _ hx ↦ mem_sInter.mp hx s h
    · intro i d F I _ _ _ e h
      obtain ⟨k, hk⟩ := e.surjective ⟨s, h⟩
      filter_upwards [eventually_ge_atTop k] with j hj
      exact ⟨k, hj, congrArg Subtype.val hk⟩
  · rintro ⟨U, hu, rfl⟩
    change Good U at hu
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := (hu.1 x hx).exists
    obtain ⟨G, hg, hgf, hgu⟩ := finite_tests hu i _ _ hi
    exact mem_of_superset ((hgf.isOpen_sInter fun _ h ↦ (hg h).1).mem_nhds
      (mem_sInter.mpr fun _ h ↦ (hg h).2)) hgu

/-- The points in one copy at one depth form a discrete subspace. -/
theorem discrete (i d : ℕ) :
    IsDiscrete (range (node i d : Set (Set X) → Point X)) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨F, rfl⟩
  let U : Set (Point X) := {p | match p with
    | base _ => True
    | node j k G => j ≠ i ∨ d < k ∨ (k = d ∧ G = F)}
  refine ⟨U, show Good U from ⟨?_, ?_, ?_⟩, ?_⟩
  · intro x _
    filter_upwards [eventually_gt_atTop i] with j hj
    exact Or.inl (ne_of_gt hj)
  · exact fun _ _ _ _ _ _ _ ↦ trivial
  · intro j k G I _ _ _ e h
    refine Eventually.of_forall fun _ ↦ ?_
    rcases h with h | h | ⟨rfl, _⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl (Nat.lt_succ_of_lt h))
    · exact Or.inr (Or.inl (Nat.lt_succ_self _))
  · ext p
    constructor
    · rintro ⟨h, G, rfl⟩
      rcases h with h | h | ⟨_, rfl⟩
      · exact (h rfl).elim
      · exact (lt_irrefl d h).elim
      · rfl
    · rintro rfl
      exact ⟨Or.inr (Or.inr ⟨rfl, rfl⟩), mem_range_self _⟩

/-- A zero-dimensional starting space and the discrete layers form a countable cover. -/
theorem dimension [ZeroDimensionalSpace X] : CountableDimensionalSpace (Point X) := by
  let L : Option (ℕ × ℕ) → Set (Point X)
    | none => range base
    | some (i, d) => range (node i d)
  obtain ⟨f, hf⟩ := exists_surjective_nat (Option (ℕ × ℕ))
  refine ⟨fun n ↦ L (f n), eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · cases x with
    | base x =>
      obtain ⟨n, hn⟩ := hf none
      exact mem_iUnion.mpr ⟨n, by rw [hn]; exact mem_range_self x⟩
    | node i d F =>
      obtain ⟨n, hn⟩ := hf (some (i, d))
      exact mem_iUnion.mpr ⟨n, by rw [hn]; exact mem_range_self F⟩
  · change ZeroDimensionalSpace (L (f n))
    cases f n with
    | none =>
      exact (Homeomorph.zeroDimensionalSpace_iff
        (embedding (X := X)).toHomeomorph).mp inferInstance
    | some a =>
      obtain ⟨i, d⟩ := a
      have : DiscreteTopology (L (some (i, d))) :=
        isDiscrete_iff_discreteTopology.mp (discrete i d)
      infer_instance

/-- The extension of the ultrafilters on the naturals. -/
abbrev Space := Point (Ultrafilter ℕ)

instance : Nonempty Space := ⟨base (pure 0)⟩

/-- Well-ordered sequences detect closed subsets of this extension. -/
theorem pseudoradial : RadialMore.Pseudo Space := pseudo

/-- The original ultrafilters form a copy of the Stone–Čech compactification. -/
theorem contains : ContainsBetaNat Space := ⟨base, embedding⟩

/-- The extension is countable-dimensional since the ultrafilters are zero-dimensional. -/
theorem countableDimensional : CountableDimensionalSpace Space := dimension

end TopologyByExample.RadialLayers
