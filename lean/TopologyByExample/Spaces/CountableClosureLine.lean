/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# The real line with sets of countable closure deleted

`RefinedLine` is the real line with the topology whose open sets `W` are those such that each
`x ∈ W` has a neighbourhood `U \ D ⊆ W` with `U` open in the usual topology, `x ∉ D`, and the
usual closure of `D` countable. It refines the usual topology.

* It is sequentially discrete: if `u n → x`, the set `R` of terms different from `x` has
  countable usual closure (it lies in the compact set `{x} ∪ range u`), so `Rᶜ` is a
  neighbourhood of `x`.
* It is hereditarily separable: in a subset `S`, the points having a usual neighbourhood that
  meets `S` in a countable set form a countable set `S₀`; let `E` be a countable usually-dense
  subset of `S \ S₀`. If a basic set `U \ D` around `x ∈ S \ S₀` missed `E`, then `(S \ S₀) ∩ U`
  would lie in the usual closure of `E ∩ U ⊆ D`, which is countable, and `S ∩ U` would be
  countable.
* It is connected: for a clopen set `W`, the unions of the usual open sets `U` with `U \ D ⊆ W`
  (respectively `⊆ Wᶜ`) are disjoint, since a nonempty open set of reals is not countable; they
  are usual open sets covering the line, so one of them is empty.

The declarations are in the namespace `TopologyByExample.CountableClosureLine`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableClosureLine

/-- The real line, to be given the refined topology `RefinedLine.instTopologicalSpace`. -/
def RefinedLine : Type := ℝ

namespace RefinedLine

/-- The identity map from the refined line to the real line. -/
def toReal : RefinedLine → ℝ := id

/-- A neighbourhood condition: `U \ D` is a refined basic neighbourhood of `x` inside `W`. -/
def Basic (x : ℝ) (W : Set ℝ) : Prop :=
  ∃ U D : Set ℝ, IsOpen U ∧ (closure D).Countable ∧ x ∈ U ∧ x ∉ D ∧ U \ D ⊆ W

/-- The refined topology. -/
instance instTopologicalSpace : TopologicalSpace RefinedLine where
  IsOpen W := ∀ x ∈ W, Basic x W
  isOpen_univ x _ := ⟨univ, ∅, isOpen_univ, by simp, mem_univ x, notMem_empty x,
    subset_univ _⟩
  isOpen_inter W₁ W₂ h₁ h₂ x hx := by
    obtain ⟨U₁, D₁, hU₁, hD₁, hxU₁, hxD₁, hs₁⟩ := h₁ x hx.1
    obtain ⟨U₂, D₂, hU₂, hD₂, hxU₂, hxD₂, hs₂⟩ := h₂ x hx.2
    refine ⟨U₁ ∩ U₂, D₁ ∪ D₂, hU₁.inter hU₂, by rw [closure_union]; exact hD₁.union hD₂,
      ⟨hxU₁, hxU₂⟩, fun h ↦ h.elim hxD₁ hxD₂, fun y hy ↦ ⟨hs₁ ⟨hy.1.1, fun h ↦ hy.2 (Or.inl h)⟩,
        hs₂ ⟨hy.1.2, fun h ↦ hy.2 (Or.inr h)⟩⟩⟩
  isOpen_sUnion S hS x := by
    rintro ⟨W, hWS, hxW⟩
    obtain ⟨U, D, hU, hD, hxU, hxD, hs⟩ := hS W hWS x hxW
    exact ⟨U, D, hU, hD, hxU, hxD, hs.trans (subset_sUnion_of_mem hWS)⟩

/-- The open sets of the refined line. -/
theorem isOpen_iff {W : Set RefinedLine} : IsOpen W ↔ ∀ x ∈ W, Basic x W := Iff.rfl

/-- Usual open sets are open in the refined line. -/
theorem isOpen_of_isOpen {U : Set ℝ} (hU : IsOpen U) : IsOpen (toReal ⁻¹' U) :=
  fun x hx ↦ ⟨U, ∅, hU, by simp, hx, notMem_empty x, sdiff_subset⟩

/-- The complement of a set of countable usual closure is open in the refined line. -/
theorem isOpen_compl {D : Set ℝ} (hD : (closure D).Countable) :
    IsOpen (toReal ⁻¹' Dᶜ) :=
  fun x hx ↦ ⟨univ, D, isOpen_univ, hD, mem_univ x, hx, fun _ hy ↦ hy.2⟩

/-- The identity from the refined line to the real line is continuous. -/
theorem continuous_toReal : Continuous toReal :=
  continuous_def.2 fun _ hU ↦ isOpen_of_isOpen hU

/-- The refined line has the cardinality of the continuum. -/
theorem mk_eq : Cardinal.mk RefinedLine = Cardinal.continuum := Cardinal.mk_real

/-- The refined line is sequentially discrete. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace RefinedLine := by
  refine ⟨fun u x hux ↦ ?_⟩
  have hux' : Tendsto (fun n ↦ toReal (u n)) atTop (𝓝 (toReal x)) :=
    (continuous_toReal.tendsto x).comp hux
  let R : Set ℝ := range (fun n ↦ toReal (u n)) \ {toReal x}
  have hR : (closure R).Countable := by
    have hK : IsClosed (insert (toReal x) (range fun n ↦ toReal (u n))) :=
      hux'.isCompact_insert_range.isClosed
    refine ((countable_range fun n ↦ toReal (u n)).insert (toReal x)).mono ?_
    exact closure_minimal (sdiff_subset.trans (subset_insert _ _)) hK
  have hxR : toReal x ∉ R := fun h ↦ h.2 rfl
  filter_upwards [hux ((isOpen_compl hR).mem_nhds hxR)] with n hn
  by_contra hne
  exact hn ⟨⟨n, rfl⟩, hne⟩

/-- A nonempty usual open set of reals is not contained in a countable set. -/
theorem not_subset_of_countable {U D : Set ℝ} (hU : IsOpen U) (hne : U.Nonempty)
    (hD : D.Countable) : ¬ U ⊆ D := fun h ↦ by
  obtain ⟨y, hyU, hyD⟩ := (hD.dense_compl ℝ).inter_open_nonempty U hU hne
  exact hyD (h hyU)

/-- Every subset of the refined line contains a countable subset whose refined closure contains
it. -/
theorem exists_countable_subset_closure (S : Set RefinedLine) :
    ∃ C ⊆ S, C.Countable ∧ S ⊆ closure C := by
  classical
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis ℝ
  let S₀ : Set ℝ := {x | x ∈ S ∧ ∃ U : Set ℝ, IsOpen U ∧ x ∈ U ∧ (U ∩ S).Countable}
  have hS₀ : S₀.Countable := by
    refine ((hbc.mono (sep_subset b fun V ↦ (V ∩ S).Countable)).biUnion
      fun V hV ↦ hV.2).mono ?_
    rintro x ⟨hxS, U, hU, hxU, hUS⟩
    obtain ⟨V, hVb, hxV, hVU⟩ := hb.exists_subset_of_mem_open hxU hU
    have hVS : (V ∩ S).Countable := hUS.mono (inter_subset_inter_left _ hVU)
    exact mem_biUnion (x := V) ⟨hVb, hVS⟩ ⟨hxV, hxS⟩
  let K : Set ℝ := (S : Set ℝ) \ S₀
  obtain ⟨E, hEK, hEc, hKE⟩ :=
    (IsSeparable.of_separableSpace K).exists_countable_dense_subset
  refine ⟨S₀ ∪ E, union_subset (fun x hx ↦ hx.1) fun x hx ↦ (hEK hx).1, hS₀.union hEc,
    fun x hxS ↦ ?_⟩
  rw [mem_closure_iff]
  intro W hW hxW
  by_cases hx₀ : (x : ℝ) ∈ S₀
  · exact ⟨x, hxW, Or.inl hx₀⟩
  obtain ⟨U, D, hU, hD, hxU, hxD, hUW⟩ := hW x hxW
  by_contra hempty
  have hEUD : E ∩ U ⊆ closure D := by
    intro e he
    by_contra heD
    exact hempty ⟨e, hUW ⟨he.2, fun h ↦ heD (subset_closure h)⟩, Or.inr he.1⟩
  have hKU : K ∩ U ⊆ closure D := by
    intro k hk
    have : k ∈ closure (E ∩ U) := by
      rw [inter_comm]
      exact hU.inter_closure ⟨hk.2, hKE hk.1⟩
    exact closure_minimal hEUD isClosed_closure this
  exact hx₀ ⟨hxS, U, hU, hxU, (hS₀.union hD).mono fun y hy ↦ by
    by_cases hy₀ : y ∈ S₀
    · exact Or.inl hy₀
    · exact Or.inr (hKU ⟨⟨hy.2, hy₀⟩, hy.1⟩)⟩

/-- The refined line is hereditarily separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace RefinedLine := by
  refine ⟨fun S ↦ ?_⟩
  obtain ⟨C, hCS, hCc, hSC⟩ := exists_countable_subset_closure S
  refine ⟨⟨Subtype.val ⁻¹' C, hCc.preimage Subtype.val_injective, ?_⟩⟩
  rw [Subtype.dense_iff]
  refine hSC.trans (closure_mono fun y hy ↦ ⟨⟨y, hCS hy⟩, hy, rfl⟩)

/-- The refined line is countably tight. -/
theorem countablyTightSpace : CountablyTightSpace RefinedLine := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨C, hCA, hCc, hAC⟩ := exists_countable_subset_closure A
  exact ⟨C, hCA, hCc, closure_minimal hAC isClosed_closure hx⟩

/-- The refined line is connected. -/
theorem preconnectedSpace : PreconnectedSpace RefinedLine := by
  refine preconnectedSpace_iff_clopen.2 fun W hW ↦ ?_
  let E₁ : Set ℝ := ⋃₀ {U | IsOpen U ∧ ∃ D : Set ℝ, (closure D).Countable ∧ U \ D ⊆ W}
  let E₂ : Set ℝ := ⋃₀ {U | IsOpen U ∧ ∃ D : Set ℝ, (closure D).Countable ∧ U \ D ⊆ Wᶜ}
  have hE₁ : IsOpen E₁ := isOpen_sUnion fun U hU ↦ hU.1
  have hE₂ : IsOpen E₂ := isOpen_sUnion fun U hU ↦ hU.1
  have hW₁ : (W : Set ℝ) ⊆ E₁ := fun x hx ↦ by
    obtain ⟨U, D, hU, hD, hxU, -, hs⟩ := hW.2 x hx
    exact ⟨U, ⟨hU, D, hD, hs⟩, hxU⟩
  have hW₂ : (Wᶜ : Set ℝ) ⊆ E₂ := fun x hx ↦ by
    obtain ⟨U, D, hU, hD, hxU, -, hs⟩ := hW.1.isOpen_compl x hx
    exact ⟨U, ⟨hU, D, hD, hs⟩, hxU⟩
  have hdisj : E₁ ∩ E₂ = ∅ := by
    refine eq_empty_of_forall_notMem fun y ⟨⟨U₁, ⟨hU₁, D₁, hD₁, hs₁⟩, hy₁⟩,
      ⟨U₂, ⟨hU₂, D₂, hD₂, hs₂⟩, hy₂⟩⟩ ↦ ?_
    refine not_subset_of_countable (hU₁.inter hU₂) ⟨y, hy₁, hy₂⟩
      ((hD₁.union hD₂).mono (union_subset_union subset_closure subset_closure)) ?_
    intro z hz
    by_contra hzD
    have hz₁ : z ∈ W := hs₁ ⟨hz.1, fun h ↦ hzD (Or.inl h)⟩
    exact hs₂ ⟨hz.2, fun h ↦ hzD (Or.inr h)⟩ hz₁
  have hcov : E₁ ∪ E₂ = univ := eq_univ_of_forall fun x ↦ by
    by_cases hx : x ∈ (W : Set ℝ)
    · exact Or.inl (hW₁ hx)
    · exact Or.inr (hW₂ hx)
  have hclopen : IsClopen E₁ := by
    refine ⟨?_, hE₁⟩
    have : E₁ᶜ = E₂ := by
      ext x
      constructor
      · intro hx
        have : x ∈ E₁ ∪ E₂ := hcov ▸ mem_univ x
        exact this.resolve_left hx
      · intro hx h₁
        have : x ∈ E₁ ∩ E₂ := ⟨h₁, hx⟩
        rw [hdisj] at this
        exact this
    rw [← isOpen_compl_iff, this]
    exact hE₂
  rcases isClopen_iff.1 hclopen with h | h
  · left
    exact eq_empty_of_subset hW₁ h
  · right
    have hE₂e : E₂ = ∅ := by rw [h, univ_inter] at hdisj; exact hdisj
    exact compl_empty_iff.1 (eq_empty_of_subset hW₂ hE₂e)

end RefinedLine

end TopologyByExample.CountableClosureLine
