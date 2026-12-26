/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Spaces.TightSigma.Sequences
public import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# Compact spaces which split over the Corson compacta

A space `X` splits over the Corson compacta if for every `A ⊆ X` there is a continuous map from `X`
to a `Σ`-product of lines which separates each point of `A` from each point of the complement of
`A`. Let `X` be compact Hausdorff with this property. Every point of the closure of a set `D` is the
limit of a sequence of points of `D`, and the points of this closure are separated by at most
`max #D ℵ₀` continuous functions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.CorsonSplitting

variable {X : Type} [TopologicalSpace X]

/-- Every subset of `X` is split by a continuous map into a `Σ`-product of lines, given by its
coordinates. -/
def Splits (X : Type) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, ∃ (Γ : Type) (f : Γ → X → ℝ), (∀ γ, Continuous (f γ)) ∧
    (∀ x, {γ | f γ x ≠ 0}.Countable) ∧ ∀ x ∈ A, ∀ y ∉ A, ∃ γ, f γ x ≠ f γ y

/-- A family of continuous functions which separates the points of `A` and is point-countable
on `A`. -/
def HasFamily (A : Set X) : Prop :=
  ∃ (Γ : Type) (f : Γ → X → ℝ), (∀ γ, Continuous (f γ)) ∧ (∀ x ∈ A, {γ | f γ x ≠ 0}.Countable) ∧
    ∀ x ∈ A, ∀ y ∈ A, (∀ γ, f γ x = f γ y) → x = y

/-- A compact Hausdorff space with a point-countable separating family is Corson compact. -/
theorem corsonCompactSpace_of_hasFamily [CompactSpace X] [T2Space X]
    (h : HasFamily (univ : Set X)) : CorsonCompactSpace X := by
  obtain ⟨Γ, f, hf, hc, hs⟩ := h
  refine ⟨inferInstance, inferInstance, Γ, fun x γ ↦ f γ x, ?_, fun x ↦ hc x (mem_univ x)⟩
  exact ((continuous_pi hf).isClosedEmbedding fun x y h ↦
    hs x (mem_univ x) y (mem_univ y) (congrFun h)).isEmbedding

/-- A Corson compact subspace has a point-countable separating family of functions on the whole
space. -/
theorem hasFamily_of_corsonCompactSpace [CompactSpace X] [T2Space X] {A : Set X} (hA : IsClosed A)
    (h : CorsonCompactSpace A) : HasFamily A := by
  obtain ⟨-, -, Γ, e, he, hc⟩ := h.out
  have hex (γ : Γ) : ∃ g : C(X, ℝ), ∀ a : A, g a = e a γ := by
    obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hA
      ⟨fun a ↦ e a γ, (continuous_apply γ).comp he.continuous⟩
    exact ⟨g, fun a ↦ DFunLike.congr_fun hg a⟩
  choose g hg using hex
  refine ⟨Γ, fun γ ↦ g γ, fun γ ↦ (g γ).continuous, fun x hx ↦ ?_, fun x hx y hy h ↦ ?_⟩
  · simpa only [hg _ ⟨x, hx⟩] using hc ⟨x, hx⟩
  · have h1 : e ⟨x, hx⟩ = e ⟨y, hy⟩ := funext fun γ ↦ by
      rw [← hg γ ⟨x, hx⟩, ← hg γ ⟨y, hy⟩]
      exact h γ
    exact congrArg Subtype.val (he.injective h1)

/-- Subspaces inherit the splitting property. -/
theorem Splits.subtype (h : Splits X) (Z : Set X) : Splits Z := by
  intro A
  obtain ⟨Γ, f, hf, hc, hs⟩ := h (Subtype.val '' A)
  refine ⟨Γ, fun γ z ↦ f γ z, fun γ ↦ (hf γ).comp continuous_subtypeVal, fun x ↦ hc x,
    fun x hx y hy ↦ hs x (mem_image_of_mem _ hx) y ?_⟩
  rintro ⟨z, hz, hzy⟩
  exact hy (Subtype.ext hzy ▸ hz)

variable [CompactSpace X] [T2Space X]

omit [T2Space X] in
/-- Closures are described by convergent sequences. -/
theorem Splits.exists_seq (h : Splits X) {A : Set X} {x : X} (hx : x ∈ closure A) :
    ∃ a : ℕ → X, (∀ n, a n ∈ A) ∧ Tendsto a atTop (𝓝 x) := by
  obtain ⟨Γ, f, hf, hc, hs⟩ := h {x}
  let e : X → {y : Γ → ℝ // (support y).Countable} := fun y ↦ ⟨fun γ ↦ f γ y, hc y⟩
  have he : Continuous e := (continuous_pi hf).subtype_mk _
  have : FrechetUrysohnSpace {y : Γ → ℝ // (support y).Countable} :=
    TightSigma.frechet_of_support fun _ h ↦ h
  obtain ⟨b, hb, hbx⟩ := mem_closure_iff_seq_limit.1
    (image_closure_subset_closure_image he (mem_image_of_mem e hx))
  choose a ha hab using hb
  refine ⟨a, ha, isCompact_univ.tendsto_nhds_of_unique_mapClusterPt (by simp) fun z _ hz ↦ ?_⟩
  by_contra hzx
  obtain ⟨γ, hγ⟩ := hs x rfl z hzx
  have h1 : MapClusterPt (e z) atTop fun n ↦ e (a n) :=
    hz.continuousAt_comp he.continuousAt
  simp only [hab] at h1
  have h2 : e z = e x := eq_of_nhds_neBot (h1.neBot.mono (inf_le_inf_left _ hbx))
  exact hγ (congrFun (congrArg Subtype.val h2) γ).symm

/-- The closure of `D` is not larger than the set of sequences in `D`. -/
theorem Splits.mk_closure_le (h : Splits X) (A : Set X) : #(closure A) ≤ #A ^ ℵ₀ := by
  choose a ha hax using fun x : closure A ↦ h.exists_seq x.property
  have hinj : Injective fun (x : closure A) (n : ℕ) ↦ (⟨a x n, ha x n⟩ : A) := by
    intro x y hxy
    have h1 : a x = a y := funext fun n ↦ congrArg Subtype.val (congrFun hxy n)
    have h2 := hax y
    rw [← h1] at h2
    exact Subtype.ext (tendsto_nhds_unique (hax x) h2)
  simpa using mk_le_of_injective hinj

/-- The points of the closure of `A` are separated by at most `max #A ℵ₀` continuous functions. -/
theorem Splits.exists_separating (h : Splits X) (A : Set X) : ∃ G : Set C(X, ℝ),
    #G ≤ max #A ℵ₀ ∧ ∀ x ∈ closure A, ∀ y ∈ closure A, (∀ g ∈ G, g x = g y) → x = y := by
  set κ := max #A ℵ₀ with hκ
  have hω : ℵ₀ ≤ κ := le_max_right _ _
  obtain ⟨I, hI⟩ : ∃ I : Type, #I = κ := ⟨κ.out, mk_out κ⟩
  have hle : #(closure A) ≤ #(Set I) := by
    rw [mk_set, hI]
    refine (h.mk_closure_le A).trans ?_
    calc #A ^ ℵ₀ ≤ κ ^ κ := (power_le_power_right (le_max_left _ _)).trans
          (power_le_power_left (aleph0_pos.trans_le hω).ne' hω)
      _ = 2 ^ κ := power_self_eq hω
  obtain ⟨φ, hφ⟩ := hle
  choose Γ f hf hc hs using fun ξ : I ↦ h {x | ∃ hx : x ∈ closure A, ξ ∈ φ ⟨x, hx⟩}
  let G : Set C(X, ℝ) := ⋃ p : I × A, (fun γ ↦ ⟨f p.1 γ, hf p.1 γ⟩) '' {γ | f p.1 γ p.2 ≠ 0}
  refine ⟨G, ?_, ?_⟩
  · refine (mk_iUnion_le _).trans (mul_le_of_le hω ?_ (ciSup_le' fun p ↦ ?_))
    · rw [mk_prod, lift_id, lift_id, hI]
      exact mul_le_of_le hω le_rfl (le_max_left _ _)
    · exact (le_aleph0_iff_set_countable.2 ((hc p.1 p.2).image _)).trans hω
  · have key (x y : X) (hx : x ∈ closure A) (hy : y ∈ closure A) (hG : ∀ g ∈ G, g x = g y) (ξ : I)
        (h1 : ξ ∈ φ ⟨x, hx⟩) : ξ ∈ φ ⟨y, hy⟩ := by
      by_contra h2
      obtain ⟨γ, hγ⟩ := hs ξ x ⟨hx, h1⟩ y (by
        rintro ⟨h4, h3⟩
        exact h2 h3)
      by_cases h0 : ∀ a ∈ A, f ξ γ a = 0
      · have h4 : closure A ⊆ {z | f ξ γ z = 0} :=
          closure_minimal h0 (isClosed_eq (hf ξ γ) continuous_const)
        exact hγ ((h4 hx).trans (h4 hy).symm)
      · push Not at h0
        obtain ⟨a, ha, h0⟩ := h0
        exact hγ (hG ⟨f ξ γ, hf ξ γ⟩ (mem_iUnion.2 ⟨(ξ, ⟨a, ha⟩), γ, h0, rfl⟩))
    intro x hx y hy hG
    exact congrArg Subtype.val (hφ (Set.ext fun ξ ↦
      ⟨key x y hx hy hG ξ, key y x hy hx (fun g hg ↦ (hG g hg).symm) ξ⟩))

end TopologyByExample.OpenProblems.Resolved.CorsonSplitting

end
