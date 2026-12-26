/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Topology.Separation.GDelta
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# A coarse topology on the product of a discrete space and the Baire space

Let `κ` be the set of the ordinals below the continuum. To each `α : κ` a code is assigned, which
consists of a sequence `β` in `κ` and a sequence of sets of natural numbers. On `κ × (ℕ → ℕ)` real
functions `φ j` are defined, where the index `j` is a subset of `κ`, an element of `κ` or a natural
number. The value `φ j (α, p)` is given by one term `p n` of the sequence `p`, where the place `n`
is determined by the code of `α`, unless the term violates a condition. The functions for the
subsets `A` of `κ` have rational values exactly at the points with `α ∈ A`. The coarsest topology
for which all functions `φ j` are continuous is regular, and all open sets of the product topology
are `F_σ`-sets for it.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CoarseBaire

/-- The ordinals below the continuum. -/
abbrev K : Type := (𝔠 : Cardinal.{0}).ord.ToType

/-- A sequence in `K` and a sequence of sets of natural numbers. -/
abbrev Code : Type := (ℕ → K) × (ℕ → Set ℕ)

/-- The indices of the functions: subsets of `K`, elements of `K` and natural numbers. -/
abbrev J : Type := Set K ⊕ K ⊕ ℕ

/-- The set of points. -/
abbrev X : Type := K × (ℕ → ℕ)

/-- An enumeration of the rational numbers and of their translates by `√2`. -/
noncomputable def en (n : ℕ) : ℝ :=
  Sum.elim (fun q : ℚ ↦ (q : ℝ)) (fun q : ℚ ↦ (q : ℝ) + √2) ((Denumerable.eqv (ℚ ⊕ ℚ)).symm n)

/-- The rational or the irrational numbers. -/
def half (θ : Prop) : Set ℝ := {x | θ ↔ x ∈ range ((↑) : ℚ → ℝ)}

open Classical in
/-- An element of the half. -/
noncomputable def dflt (θ : Prop) : ℝ := if θ then 0 else √2

theorem dflt_mem (θ : Prop) : dflt θ ∈ half θ := by
  by_cases h : θ
  · simp only [dflt, half, h, ite_true, mem_ofPred_eq, true_iff]
    exact ⟨0, by simp⟩
  · simp only [dflt, half, h, ite_false, mem_ofPred_eq, false_iff]
    exact irrational_sqrt_two

theorem exists_en_rat (q : ℚ) : ∃ n, en n = q :=
  ⟨Denumerable.eqv (ℚ ⊕ ℚ) (Sum.inl q), by simp [en]⟩

/-- Both halves of the enumerated set are dense. -/
theorem exists_en (θ : Prop) (x : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ n, en n ∈ half θ ∧ |en n - x| < ε := by
  by_cases h : θ
  · obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (show x - ε < x + ε by linarith)
    obtain ⟨n, hn⟩ := exists_en_rat q
    refine ⟨n, by simp [half, h, hn], ?_⟩
    rw [hn, abs_lt]
    constructor <;> linarith
  · obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (show x - √2 - ε < x - √2 + ε by linarith)
    have hn : en (Denumerable.eqv (ℚ ⊕ ℚ) (Sum.inr q)) = q + √2 := by simp [en]
    refine ⟨Denumerable.eqv (ℚ ⊕ ℚ) (Sum.inr q), ?_, ?_⟩
    · simp only [half, h, hn, mem_ofPred_eq, false_iff]
      exact irrational_sqrt_two.ratCast_add q
    · rw [hn, abs_lt]
      constructor <;> linarith

variable (cd : K → Code)

/-- The place of the sequence at which the value of a function is found. -/
noncomputable def place (α : K) : J → Option ℕ
  | Sum.inl A => by
    classical exact if h : ∃ i, {j | (cd α).1 j ∈ A} = (cd α).2 i then some (3 * Nat.find h)
      else none
  | Sum.inr (Sum.inl β) => by
    classical exact if h : β < α ∧ ∃ i, (cd α).1 i = β then some (3 * Nat.find h.2 + 1)
      else none
  | Sum.inr (Sum.inr i) => some (3 * i + 2)

/-- The set of the values that are allowed for a function. -/
def allowed (α : K) (p : ℕ → ℕ) : J → Set ℝ
  | Sum.inl A => half (α ∈ A)
  | Sum.inr (Sum.inl _) => {0, 1}
  | Sum.inr (Sum.inr i) => half (p i.unpair.1 = i.unpair.2)

open Classical in
/-- The value of a function if there is no place or the value at the place is not allowed. -/
noncomputable def default (α : K) (p : ℕ → ℕ) : J → ℝ
  | Sum.inl A => dflt (α ∈ A)
  | Sum.inr (Sum.inl β) => if α = β then 1 else 0
  | Sum.inr (Sum.inr i) => dflt (p i.unpair.1 = i.unpair.2)

open Classical in
/-- The functions. -/
noncomputable def φ (j : J) (x : X) : ℝ :=
  match place cd x.1 j with
  | some n => if en (x.2 n) ∈ allowed x.1 x.2 j then en (x.2 n) else default x.1 x.2 j
  | none => default x.1 x.2 j

variable {cd}

theorem default_mem (α : K) (p : ℕ → ℕ) (j : J) : default α p j ∈ allowed α p j := by
  rcases j with A | β | i
  · exact dflt_mem _
  · by_cases h : α = β <;> simp [default, allowed, h]
  · exact dflt_mem _

theorem φ_mem (j : J) (x : X) : φ cd j x ∈ allowed x.1 x.2 j := by
  unfold φ
  split
  · split_ifs with h
    · exact h
    · exact default_mem _ _ _
  · exact default_mem _ _ _

theorem φ_of_place {j : J} {α : K} {p : ℕ → ℕ} {n : ℕ} (hn : place cd α j = some n)
    (h : en (p n) ∈ allowed α p j) : φ cd j (α, p) = en (p n) := by
  simp only [φ, hn, h, ite_true]

theorem place_elem {α β : K} (h : α ≤ β) : place cd α (Sum.inr (Sum.inl β)) = none := by
  have : ¬ (β < α ∧ ∃ i, (cd α).1 i = β) := fun h' ↦ absurd h'.1 (not_lt.mpr h)
  simp only [place, this, dite_false]

theorem φ_elem_self (α : K) (p : ℕ → ℕ) : φ cd (Sum.inr (Sum.inl α)) (α, p) = 1 := by
  simp only [φ, place_elem le_rfl, default, ite_true]

theorem φ_elem_lt {α β : K} (h : α < β) (p : ℕ → ℕ) : φ cd (Sum.inr (Sum.inl β)) (α, p) = 0 := by
  simp only [φ, place_elem h.le, default, h.ne, ite_false]

variable (cd) in
/-- The coarse topology. -/
@[instance_reducible]
noncomputable def coarse : TopologicalSpace X :=
  .induced (fun x j ↦ φ cd j x) (inferInstance : TopologicalSpace (J → ℝ))

/-- The product topology, where `K` is discrete. -/
@[instance_reducible]
def fine : TopologicalSpace X := @instTopologicalSpaceProd K (ℕ → ℕ) ⊥ _

theorem continuous_φ (j : J) : Continuous[coarse cd, _] (φ cd j) := by
  let _ := coarse cd
  have h : Continuous fun (x : X) j ↦ φ cd j x := continuous_induced_dom
  exact (continuous_apply j).comp h

theorem injective_φ : Function.Injective fun (x : X) j ↦ φ cd j x := by
  rintro ⟨α, p⟩ ⟨γ, q⟩ h
  have h (j) : φ cd j (α, p) = φ cd j (γ, q) := congrFun h j
  have hα : α = γ := by
    have h1 := φ_mem (cd := cd) (Sum.inl {α}) (α, p)
    have h2 := φ_mem (cd := cd) (Sum.inl {α}) (γ, q)
    rw [← h (Sum.inl {α})] at h2
    exact (mem_singleton_iff.mp (h2.mpr (h1.mp rfl))).symm
  subst hα
  refine Prod.ext rfl (funext fun m ↦ ?_)
  have h1 := φ_mem (cd := cd) (Sum.inr (Sum.inr (Nat.pair m (p m)))) (α, p)
  have h2 := φ_mem (cd := cd) (Sum.inr (Sum.inr (Nat.pair m (p m)))) (α, q)
  rw [← h (Sum.inr (Sum.inr (Nat.pair m (p m))))] at h2
  simp only [allowed, half, Nat.unpair_pair, mem_ofPred_eq, true_iff] at h1 h2
  exact (h2.mpr h1).symm

theorem regularSpace : @RegularSpace X (coarse cd) := regularSpace_induced _

theorem t1Space : @T1Space X (coarse cd) := by
  let _ := coarse cd
  have : T2Space X := .of_injective_continuous (f := fun (x : X) j ↦ φ cd j x) injective_φ
    continuous_induced_dom
  infer_instance

theorem metrizableSpace : @TopologicalSpace.MetrizableSpace X fine := by
  let _ : TopologicalSpace K := ⊥
  have : DiscreteTopology K := ⟨rfl⟩
  exact inferInstanceAs (TopologicalSpace.MetrizableSpace (K × (ℕ → ℕ)))

open Classical in
theorem fine_le : fine ≤ coarse cd := by
  let _ : TopologicalSpace K := ⊥
  have : DiscreteTopology K := ⟨rfl⟩
  refine continuous_iff_le_induced.mp (continuous_pi fun j ↦ ?_)
  refine continuous_prod_of_discrete_left.mpr fun α ↦ ?_
  have hc (n : ℕ) : Continuous fun p : ℕ → ℕ ↦ p n := continuous_apply n
  cases hj : place cd α j with
  | none =>
    have h1 : (fun p : ℕ → ℕ ↦ φ cd j (α, p)) = fun p ↦ default α p j := by
      funext p
      simp only [φ, hj]
    rw [h1]
    rcases j with A | β | i
    · exact continuous_const
    · exact continuous_const
    · exact (continuous_of_discreteTopology (f := fun m : ℕ ↦ dflt (m = i.unpair.2))).comp
        (continuous_apply i.unpair.1)
  | some n =>
    have h1 : (fun p : ℕ → ℕ ↦ φ cd j (α, p)) = fun p ↦
        if en (p n) ∈ allowed α p j then en (p n) else default α p j := by
      funext p
      simp only [φ, hj]
    rw [h1]
    rcases j with A | β | i
    · have hg : Continuous fun m : ℕ ↦ if en m ∈ half (α ∈ A) then en m else dflt (α ∈ A) :=
        continuous_of_discreteTopology
      exact hg.comp (hc n)
    · have hg : Continuous fun m : ℕ ↦ if en m ∈ allowed α (fun _ ↦ 0) (Sum.inr (Sum.inl β))
          then en m else default α (fun _ ↦ 0) (Sum.inr (Sum.inl β)) :=
        continuous_of_discreteTopology
      exact hg.comp (hc n)
    · have hg : Continuous fun m : ℕ × ℕ ↦ if en m.1 ∈ half (m.2 = i.unpair.2) then en m.1 else
          dflt (m.2 = i.unpair.2) := continuous_of_discreteTopology
      exact hg.comp ((hc n).prodMk (hc i.unpair.1))

/-- All open sets of the product topology are `F_σ`-sets for the coarse topology. -/
theorem exists_closed {U : Set X} (hU : IsOpen[fine] U) :
    ∃ F : ℕ → Set X, (∀ n, @IsClosed X (coarse cd) (F n)) ∧ ⋃ n, F n = U := by
  let B (s : Finset ℕ) : Set K :=
    {α | ∀ p : ℕ → ℕ, (∀ i ∈ s, p i.unpair.1 = i.unpair.2) → (α, p) ∈ U}
  have hG (j : J) : @IsGδ X (coarse cd) (φ cd j ⁻¹' (range ((↑) : ℚ → ℝ))ᶜ) := by
    let _ := coarse cd
    exact (Set.countable_range ((↑) : ℚ → ℝ)).isGδ_compl.preimage (continuous_φ j)
  have hUc : Uᶜ = ⋂ s : Finset ℕ, (φ cd (Sum.inl (B s)) ⁻¹' (range ((↑) : ℚ → ℝ))ᶜ) ∪
      ⋃ i ∈ s, φ cd (Sum.inr (Sum.inr i)) ⁻¹' (range ((↑) : ℚ → ℝ))ᶜ := by
    ext ⟨α, p⟩
    have h1 (s) : φ cd (Sum.inl (B s)) (α, p) ∈ range ((↑) : ℚ → ℝ) ↔ α ∈ B s :=
      (φ_mem (cd := cd) (Sum.inl (B s)) (α, p)).symm
    have h2 (i) : φ cd (Sum.inr (Sum.inr i)) (α, p) ∈ range ((↑) : ℚ → ℝ) ↔
        p i.unpair.1 = i.unpair.2 := (φ_mem (cd := cd) (Sum.inr (Sum.inr i)) (α, p)).symm
    simp only [mem_iInter, mem_union, mem_preimage, mem_compl_iff, h1, mem_iUnion, h2, exists_prop]
    constructor
    · intro hp s
      by_contra! hcon
      exact hp (hcon.1 p hcon.2)
    · intro h hp
      let _ : TopologicalSpace K := ⊥
      have hU' : IsOpen {q : ℕ → ℕ | (α, q) ∈ U} :=
        (show IsOpen U from hU).preimage (Continuous.prodMk_right α)
      obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.mp hU' p hp
      rcases h (I.image fun m ↦ Nat.pair m (p m)) with h | ⟨i, hi, h⟩
      · refine h fun q hq ↦ hIU fun m hm ↦ ?_
        have := hq _ (Finset.mem_image_of_mem _ hm)
        rw [Nat.unpair_pair] at this
        exact (show q m = p m from this) ▸ (hu m hm).2
      · obtain ⟨m, -, rfl⟩ := Finset.mem_image.mp hi
        rw [Nat.unpair_pair] at h
        exact h rfl
  have hGδ : @IsGδ X (coarse cd) Uᶜ := by
    let _ := coarse cd
    rw [hUc]
    exact .iInter fun s ↦ (hG _).union (.biUnion s.finite_toSet fun i _ ↦ hG _)
  obtain ⟨f, hf, hf'⟩ := (@isGδ_iff_eq_iInter_nat X (coarse cd) _).mp hGδ
  refine ⟨fun n ↦ (f n)ᶜ, fun n ↦ @IsOpen.isClosed_compl X (coarse cd) _ (hf n), ?_⟩
  rw [← compl_iInter, ← hf', compl_compl]

end TopologyByExample.OpenProblems.Resolved.CoarseBaire
