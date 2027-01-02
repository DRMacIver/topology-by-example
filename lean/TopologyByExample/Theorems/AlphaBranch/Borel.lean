/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Bounds
public import TopologyByExample.Theorems.SeparationMore
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Order
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Lower semicontinuous and Borel bounds

In a Gδ space, eventual bounds for maps to Baire space with lower
semicontinuous coordinates suffice for all Borel maps. The first
step makes every Gδ set a countable union of closed sets. The Borel
hierarchy then collapses and one can majorize any Borel map by a
map with lower semicontinuous coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open PsiPartitions CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X]

private theorem closed_cover {A : Set X} (h : IsGδ Aᶜ) :
    ∃ K : ℕ → Set X, (∀ n, IsClosed (K n)) ∧ ⋃ n, K n = A := by
  obtain ⟨U, ho, he⟩ := h.eq_iInter_nat
  exact ⟨fun n ↦ (U n)ᶜ, fun n ↦ (ho n).isClosed_compl,
    by rw [← compl_iInter, ← he, compl_compl]⟩

private theorem first_hit {K : ℕ → Set X} (hk : ∀ i, IsClosed (K i))
    (ho : IsOpen (⋃ i, K i)) :
    ∃ f : X → ℕ, LowerSemicontinuous f ∧ ∀ x ∈ ⋃ i, K i, x ∈ K (f x) := by
  classical
  let f (x : X) := if hx : ∃ i, x ∈ K i then Nat.find hx else 0
  have hh (x : X) (hx : ∃ i, x ∈ K i) : x ∈ K (f x) := by
    simp only [f, dite_eq_left hx]
    exact Nat.find_spec hx
  refine ⟨f, lowerSemicontinuous_iff_isOpen_preimage.mpr fun m ↦ ?_,
    fun x hx ↦ hh x (mem_iUnion.mp hx)⟩
  have he : f ⁻¹' Ioi m = (⋃ i, K i) \ ⋃ i ∈ Iic m, K i := by
    ext x
    constructor
    · intro hx
      have h : ∃ i, x ∈ K i := by
        by_contra hn
        exact (Nat.not_lt_zero m) (by simpa [f, hn] using (show m < f x from hx))
      refine ⟨mem_iUnion.mpr h, fun h' ↦ ?_⟩
      obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp h'
      exact (show m < f x from hx).not_ge (by
        simpa only [f, dite_eq_left h] using (Nat.find_min' h hi').trans hi)
    rintro ⟨hx, hn⟩
    change m < f x
    exact lt_of_not_ge fun h ↦ hn (mem_iUnion₂.mpr ⟨f x, h, hh x (mem_iUnion.mp hx)⟩)
  rw [he]
  exact ho.sdiff ((finite_Iic m).isClosed_biUnion fun i _ ↦ hk i)

variable [GDeltaSpace X]

private theorem gdelta_compl
    (h : ∀ g : X → ℕ → ℕ, (∀ i, LowerSemicontinuous fun x ↦ g x i) →
      IsEventuallyBounded (range g))
    {D : Set X} (hd : IsGδ D) : IsGδ Dᶜ := by
  obtain ⟨V, hv, rfl⟩ := hd.eq_iInter_nat
  let U (n) := ⋂ i ∈ Iic n, V i
  have ho (n) : IsOpen (U n) := (finite_Iic n).isOpen_biInter fun i _ ↦ hv i
  choose K hk he using fun n ↦ closed_cover (GDeltaSpace.out (ho n).isClosed_compl)
  choose f hf hh using fun n ↦ first_hit (hk n) (by rw [he]; exact ho n)
  obtain ⟨b, hb⟩ := h (fun x n ↦ f n x) hf
  let L (n) := ⋃ i ∈ Iic (b n), K n i
  have hc (n) : IsClosed (L n) := (finite_Iic _).isClosed_biUnion fun i _ ↦ hk n i
  have eq : (⋂ i, V i)ᶜ = ⋂ j, ⋃ n ≥ j, (L n)ᶜ := by
    ext x
    constructor
    · intro hx
      obtain ⟨i, hi⟩ := not_forall.mp (mt mem_iInter.mpr hx)
      refine mem_iInter.mpr fun j ↦ mem_iUnion₂.mpr ⟨max i j, le_max_right _ _, ?_⟩
      rintro h'
      obtain ⟨k, -, hk'⟩ := mem_iUnion₂.mp h'
      have hu : x ∈ U (max i j) := (he _).subset (mem_iUnion.mpr ⟨k, hk'⟩)
      exact hi (mem_iInter₂.mp hu i (show i ≤ max i j from le_max_left _ _))
    intro hx hd
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hb _ (mem_range_self x))
    obtain ⟨n, hn, hn'⟩ := mem_iUnion₂.mp (mem_iInter.mp hx N)
    have hu : x ∈ U n := mem_iInter₂.mpr fun i _ ↦ mem_iInter.mp hd i
    exact hn' (mem_iUnion₂.mpr ⟨f n x, hN n hn, hh n x ((he n).symm.subset hu)⟩)
  rw [eq]
  exact IsGδ.iInter_of_isOpen fun _ ↦ isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦
    (hc n).isOpen_compl

/-- If every sequence of lower semicontinuous natural-valued functions
has an eventual bound, every Borel set in a Gδ space is Gδ. -/
theorem gdelta_of_borel
    (h : ∀ g : X → ℕ → ℕ, (∀ i, LowerSemicontinuous fun x ↦ g x i) →
      IsEventuallyBounded (range g))
    (D : Set X) (hd : MeasurableSet[borel X] D) : IsGδ D := by
  refine MeasurableSpace.generateFrom_induction {U : Set X | IsOpen U} (fun U _ ↦ IsGδ U)
    (fun _ hu _ ↦ IsOpen.isGδ hu) isOpen_empty.isGδ
    (fun _ _ ih ↦ gdelta_compl h ih) ?_ D hd
  intro U _ ih
  have h' := gdelta_compl h (IsGδ.iInter fun n ↦ gdelta_compl h (ih n))
  simpa only [compl_iInter, compl_compl] using h'

omit [GDeltaSpace X] in
private theorem majorant (h : ∀ D : Set X, MeasurableSet[borel X] D → IsGδ D)
    (f : X → ℕ → ℕ) (hf : Measurable[borel X, borel _] f) :
    ∃ g : X → ℕ → ℕ, (∀ i, LowerSemicontinuous fun x ↦ g x i) ∧
      ∀ x i, f x i ≤ g x i := by
  let : MeasurableSpace X := borel X
  rw [← BorelSpace.measurable_eq (α := ℕ → ℕ)] at hf
  have hm (n m : ℕ) : MeasurableSet[borel X] {x | f x n = m} :=
    (measurable_pi_iff.mp hf n) (measurableSet_singleton m)
  choose K hk he using fun n m ↦ closed_cover (A := {x | f x n = m}) (h _ (hm n m).compl)
  let L (n k : ℕ) := K n k.unpair.1 k.unpair.2
  have hl (n) : ⋃ k, L n k = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp
      ((he n (f x n)).symm.subset (show x ∈ {u | f u n = f x n} from rfl))
    exact mem_iUnion.mpr ⟨Nat.pair (f x n) j, by simpa only [L, Nat.unpair_pair] using hj⟩
  choose g hg h' using fun n ↦ first_hit (K := L n) (fun _ ↦ hk _ _ _)
    (by rw [hl]; exact isOpen_univ)
  refine ⟨fun x n ↦ g n x, hg, fun x n ↦ ?_⟩
  have hx : f x n = (g n x).unpair.1 := (he n _).subset
    (mem_iUnion.mpr ⟨(g n x).unpair.2, h' n x (by rw [hl]; trivial)⟩)
  exact hx.trans_le (Nat.unpair_left_le _)

/-- In a Gδ space it suffices to test lower semicontinuous coordinates
for the eventual boundedness of all Borel images in Baire space. -/
theorem bounded_borel_iff :
    (∀ f : X → ℕ → ℕ, Measurable[borel X, borel _] f → IsEventuallyBounded (range f)) ↔
      ∀ g : X → ℕ → ℕ, (∀ i, LowerSemicontinuous fun x ↦ g x i) →
        IsEventuallyBounded (range g) := by
  constructor
  · intro h g hg
    apply h
    let : MeasurableSpace X := borel X
    have : BorelSpace X := ⟨rfl⟩
    rw [← BorelSpace.measurable_eq (α := ℕ → ℕ)]
    exact Measurable.of_eval fun n ↦ (hg n).measurable
  intro h f hf
  obtain ⟨g, hg, h'⟩ := majorant (gdelta_of_borel h) f hf
  obtain ⟨b, hb⟩ := h g hg
  refine ⟨b, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact (hb _ (mem_range_self x)).mono fun n hn ↦ (h' x n).trans hn

/-- The α₁ test on the compactified branch family is exactly eventual
boundedness of every Borel image of the label set in Baire space. -/
theorem one_iff_borel {T : Set Bits} :
    Space .one (branches T).compactum ↔
      ∀ f : T → ℕ → ℕ, Measurable[borel T, borel _] f → IsEventuallyBounded (range f) := by
  have : GDeltaSpace T := ⟨fun _ h ↦ h.isGδ⟩
  rw [bounded_borel_iff]
  exact ⟨fun h ↦ bounded_of_half (one_half h), one_of_bounded⟩

end TopologyByExample.Alpha.Branch
