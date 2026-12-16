/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CocountableCopies
import all TopologyByExample.Spaces.CocountableCopies
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.FiniteCovers
public import TopologyByExample.Theorems.HasClosedPoint

/-!
# Closed points and a fixed-point example with Euler characteristic zero

A missing common specialization along a chain gives a fixed-point-free self-map.
Adjoining isolated points over a single point of the pseudocircle forces fixed
points without altering singular homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function CategoryTheory

namespace TopologyByExample

namespace FixedPointProperty

variable {X : Type*} [TopologicalSpace X] [FixedPointProperty X]

/-- With the fixed-point property every chain of singleton closures has nonempty
intersection. -/
theorem chain (S : Set (Set X)) (hs : ∀ A ∈ S, ∃ x : X, closure {x} = A)
    (hc : IsChain (· ⊆ ·) S) : (⋂₀ S).Nonempty := by
  classical
  by_contra he
  choose p hp using fun A : S ↦ hs A.val A.property
  let bad (x : X) := {A : S | x ∉ A.val}
  have hn (x : X) : (bad x).Nonempty := by
    by_contra h
    exact he ⟨x, mem_sInter.mpr fun A ha ↦ by_contra fun h' ↦ h ⟨⟨A, ha⟩, h'⟩⟩
  have wf : WellFounded (WellOrderingRel : S → S → Prop) := WellOrderingRel.isWellOrder.wf
  let i (x : X) := wf.min (bad x) (hn x)
  have miss (x : X) : x ∉ (i x).val := wf.min_mem (bad x) (hn x)
  have hf : Continuous (fun x ↦ p (i x)) := by
    refine continuous_def.mpr fun V hv ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    have hcl : IsClosed (i x).val := (hp (i x)) ▸ isClosed_closure
    refine ⟨(i x).valᶜ, ?_, hcl.isOpen_compl, miss x⟩
    intro y hy
    change p (i y) ∈ V
    rcases trichotomous_of WellOrderingRel (i y) (i x) with h | h | h
    · have hx' : x ∈ (i y).val := by
        by_contra hn'
        exact wf.not_lt_min (bad x) (x := i y) hn' h
      have hi : (i x).val ⊆ (i y).val :=
        (hc.total (i x).property (i y).property).resolve_right fun h' ↦ miss x (h' hx')
      have hh : p (i y) ⤳ p (i x) := specializes_iff_mem_closure.mpr (by
        rw [hp]
        exact hi (by rw [← hp]; exact subset_closure rfl))
      exact hh.mem_open hv hx
    · rw [h]
      exact hx
    exact (wf.not_lt_min (bad y) (x := i x) hy h).elim
  obtain ⟨x, hx⟩ := out _ hf
  apply miss x
  rw [← hp, show p (i x) = x from hx]
  exact subset_closure rfl

/-- Each point of a space with the fixed-point property specializes to a closed point. -/
theorem closed_specialization (x : X) : ∃ y : X, x ⤳ y ∧ IsClosed ({y} : Set X) := by
  have := fixedPointProperty_t0Space (X := X)
  let S := range (fun x : X ↦ closure {x})
  have lower (c : Set (Set X)) (hc : c ⊆ S) (ht : IsChain (· ⊆ ·) c) (_ : c.Nonempty) :
      ∃ F ∈ S, ∀ A ∈ c, F ⊆ A := by
    obtain ⟨y, hy⟩ := chain c (fun _ h ↦ hc h) ht
    refine ⟨_, mem_range_self y, fun A ha ↦ ?_⟩
    obtain ⟨z, rfl⟩ := hc ha
    exact closure_minimal (singleton_subset_iff.mpr (mem_sInter.mp hy _ ha)) isClosed_closure
  obtain ⟨M, hM, ⟨y, rfl⟩, hmin⟩ := zorn_superset_nonempty S lower _ (mem_range_self x)
  refine ⟨y, specializes_iff_mem_closure.mpr (hM (subset_closure rfl)), ?_⟩
  apply isClosed_of_closure_subset
  intro z hz
  have hz' : closure {z} ⊆ closure {y} :=
    closure_minimal (singleton_subset_iff.mpr hz) isClosed_closure
  have hy : z ⤳ y := specializes_iff_mem_closure.mpr
    (hmin (mem_range_self z) hz' (subset_closure rfl))
  exact (hy.antisymm (specializes_iff_mem_closure.mpr hz)).eq

/-- Spaces with the fixed-point property have a closed point. -/
theorem hasClosedPoint : HasClosedPoint X := by
  obtain ⟨x, _⟩ := out (id : X → X) continuous_id
  obtain ⟨y, _, hy⟩ := closed_specialization x
  exact ⟨y, hy⟩

end FixedPointProperty

namespace FixedPointPseudocircle

open Pseudocircle CocountableCopies

/-- The pseudocircle and just the point above its first closed point in each side copy. -/
def carrier : Set (CocountableCopies Pseudocircle) :=
  range centre ∪ range fun i : ℝ ↦ side i a₀

/-- The subspace with a cocountable family of isolated points over one vertex. -/
abbrev Space := ↥carrier

/-- The central inclusion. -/
def base : C(Pseudocircle, Space) :=
  ⟨fun x ↦ ⟨centre x, Or.inl (mem_range_self x)⟩, includeX.continuous.subtype_mk _⟩

/-- An isolated point. -/
def tip (i : ℝ) : Space := ⟨side i a₀, Or.inr (mem_range_self i)⟩

instance : Nontrivial Space := ⟨base a₀, tip 0, by
  intro he
  cases (show centre a₀ = side 0 a₀ from congrArg Subtype.val he)⟩

private theorem cases_space (x : Space) : (∃ a, x = base a) ∨ ∃ i, x = tip i := by
  rcases x.property with ⟨a, ha⟩ | ⟨i, hi⟩
  · exact Or.inl ⟨a, Subtype.ext ha.symm⟩
  exact Or.inr ⟨i, Subtype.ext hi.symm⟩


private theorem read_mono {x y : Space} (h : x ⤳ y) : read y.val ≤ read x.val := by
  let S : Set (CocountableCopies Pseudocircle) := {x.val, y.val}
  have : Finite S := Set.toFinite S
  have hr : ContinuousOn read S :=
    continuousOn_iff_continuous_domRestrict.mpr (read_cont continuous_subtypeVal)
  have hs : read x.val ⤳ read y.val := (h.map continuous_subtypeVal).map_of_continuousOn
    hr (by simp [S]) (by simp [S])
  exact hs.mem_open (Pseudocircle.isOpen_iff.mpr (IsUpperSet.Ici _)) self_mem_Ici

private theorem tip_to_base (i : ℝ) : tip i ⤳ base a₀ :=
  IsInducing.subtypeVal.specializes_iff.mp (jump (side i a₀))

private theorem tip_unique {x : Space} {i : ℝ} (h : x ⤳ tip i) : x = tip i := by
  obtain ⟨z, hz⟩ := (h.map continuous_subtypeVal).mem_open (side_open i) (mem_range_self a₀)
  rcases cases_space x with ⟨a, rfl⟩ | ⟨j, rfl⟩
  · cases (show side i z = centre a from hz)
  have h' := (side.inj (show side i z = side j a₀ from hz)).1
  rw [h']

private theorem descending {f : Space → Space} (hf : Continuous f) {a : Pseudocircle}
    (h : base a ⤳ f (base a)) : ∃ x, f x = x := by
  rcases cases_space (f (base a)) with ⟨b, hb⟩ | ⟨i, hi⟩
  · rw [hb] at h
    rcases le_def.mp (show b ≤ a from read_mono h) with rfl | ⟨hlo, _⟩
    · exact ⟨base b, hb⟩
    have hh := h.map hf
    rw [hb] at hh
    rcases cases_space (f (base b)) with ⟨c, hc⟩ | ⟨j, hj⟩
    · rw [hc] at hh
      have he := (le_def.mp (show c ≤ b from read_mono hh)).resolve_right fun h' ↦ h'.2 hlo
      exact ⟨base b, hc.trans (congrArg base he)⟩
    rw [hj] at hh
    exact ⟨base b, hj.trans (tip_unique hh).symm⟩
  rw [hi] at h
  exact ⟨base a, hi.trans (tip_unique h).symm⟩

private theorem cocountable {U : Set Space} (h : IsOpen U) (a : Pseudocircle)
    (ha : base a ∈ U) : {i | tip i ∉ U}.Countable := by
  obtain ⟨V, hv, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp h
  apply (hv.2.2.2 a ha).mono
  intro i hi
  exact ⟨a₀, hi⟩

/-- Every continuous self-map of the enlarged pseudocircle has a fixed point. -/
theorem fixedPoint : FixedPointProperty Space := by
  refine ⟨fun f hf ↦ ?_⟩
  by_contra hn
  rcases cases_space (f (base a₀)) with ⟨b, he⟩ | ⟨j, he⟩
  · have central (i : ℝ) : ∃ a, f (tip i) = base a := by
      rcases cases_space (f (tip i)) with h | ⟨j, hj⟩
      · exact h
      have hs := (tip_to_base i).map hf
      rw [he, hj] at hs
      have h0 := (le_def.mp (show b ≤ a₀ from read_mono hs)).resolve_right fun h ↦ h.2 trivial
      exact (hn ⟨base a₀, he.trans (congrArg base h0)⟩).elim
    have few (a : Pseudocircle) : {i | f (tip i) = base a}.Countable := by
      have h : ¬base a ⤳ f (base a) := fun h ↦ hn (descending hf h)
      rw [specializes_iff_forall_open] at h
      push Not at h
      obtain ⟨V, hv, hx, hy⟩ := h
      apply (cocountable (hv.preimage hf) a hx).mono
      intro i hi h'
      exact hy ((show f (tip i) = base a from hi) ▸ (show f (tip i) ∈ V from h'))
    exact not_countable_univ ((countable_iUnion few).mono fun i _ ↦ mem_iUnion.mpr (central i))
  have h := (tip_to_base j).map hf
  rw [he] at h
  exact hn ⟨tip j, tip_unique h⟩



/-- The central inclusion preserves singular homology in every degree. -/
theorem homology (R : Type) [CommRing R] (n : ℕ) :
    Bijective (singularHomologyMap R base n) := by
  let j : C(Space, CocountableCopies Pseudocircle) := ⟨Subtype.val, continuous_subtypeVal⟩
  constructor
  · intro x y h
    have he := congrArg (singularHomologyMap R j n) h
    rw [← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
      ← singularHomologyMap_comp] at he
    exact (CocountableCopies.homology R n).injective he
  intro x
  obtain ⟨S, hs, y, hy⟩ := separable_support R n x
  let i : C(S, Space) := ⟨Subtype.val, continuous_subtypeVal⟩
  let r : C(S, Pseudocircle) := ⟨read ∘ j ∘ i, read_cont (j.continuous.comp i.continuous)⟩
  have hh : i.Homotopic (base.comp r) :=
    SpecializationContractions.homotopic_of_specializes fun z ↦
      IsInducing.subtypeVal.specializes_iff.mp (jump (j (i z)))
  refine ⟨singularHomologyMap R r n y, ?_⟩
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp,
    ← singularHomologyMap_congr_homotopic R hh]
  exact hy

/-- The enlarged space has Euler characteristic zero. -/
theorem eulerZero : EulerCharacteristicZeroSpace Space := by
  let e (n : ℕ) : SingularHomology ℚ Pseudocircle n ≃ₗ[ℚ] SingularHomology ℚ Space n :=
    LinearEquiv.ofBijective (singularHomologyMap ℚ base n).hom (homology ℚ n)
  obtain ⟨N, hvan, hfin, hsum⟩ := Pseudocircle.eulerZero
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hvan n hn
    exact (e n).symm.toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (e n)
  convert hsum using 2 with n _
  rw [(e n).finrank_eq]

end FixedPointPseudocircle

end TopologyByExample
