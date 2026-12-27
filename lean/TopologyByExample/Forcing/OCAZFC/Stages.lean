/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.DiamondStat
public import TopologyByExample.Forcing.Internal.BoundedClosure
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.Layer030

/-!
# Guessing functions at closed stages of uncountable cofinality

The stages `α < ω₂` all of whose countable subsets are bounded form a stationary set. In a model
of `V = L` one sequence guesses every function `f : ω₂ → ω₂` at such stages, which can moreover
be taken closed under any definable monotone test.

* `isStationaryInAt_countablyBounded`: these stages form a stationary set.
* `exists_guessing_sequence`: the guessing principle used for the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OCAZFC

open TransitiveModel MillerReflect PartitionForcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Being countably bounded is definable. -/
theorem definable1_countablyBounded : Definable1 M (CountablyBounded M) := by
  unfold CountablyBounded
  zfdef [definable1_isCountableIn (M := M)]

/-- The second uncountable cardinal is regular and uncountable. -/
theorem isRegularUncountableIn_aleph2 : IsRegularUncountableIn M (aleph2In M) :=
  ⟨isCardinalIn_aleph2In, omega_mem_aleph2, aleph2_regular.2.2⟩

/-- A countably bounded ordinal is not empty. -/
theorem countablyBounded_nonempty {α : ZFSet.{u}} (h : CountablyBounded M α) : ∃ β, β ∈ α := by
  obtain ⟨β, hβ, -⟩ := h ∅ (empty_mem M) (ZFSet.empty_subset _)
    (hasInjectionIn_of_subset (empty_mem M) (ZFSet.empty_subset _))
  exact ⟨β, hβ⟩

/-- The set of stages below `ω₂` whose countable subsets are bounded. -/
def boundedStages (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (CountablyBounded M) (aleph2In M)

theorem boundedStages_mem : boundedStages M ∈ M :=
  sep_mem_of_definable definable1_countablyBounded aleph2In_mem

/-- The stages whose countable subsets are bounded form a stationary subset of `ω₂`. -/
theorem isStationaryInAt_countablyBounded :
    IsStationaryInAt M (aleph2In M) (boundedStages M) := by
  refine ⟨ZFSet.sep_subset, fun C hC hclub ↦ ?_⟩
  have hd : Definable2 M (fun x y ↦ ∃ c ∈ C, x ∈ c ∧ c ∈ y) := by zfdef
  obtain ⟨α, hα, hb, hcl⟩ := exists_closure aleph2In_mem aleph2_regular aleph1In_mem_aleph2In hd
    (fun x hx ↦ by
      obtain ⟨c, hc, hxc⟩ := hclub.2.1 x hx
      have hs := isLimitOrdinal_aleph2In.2.2 c (hclub.1 hc)
      exact ⟨_, hs, ZFSet.mem_insert_of_mem _ hxc, c, hc, hxc, ZFSet.mem_insert _ _⟩)
    (fun x _ y _ z hz hyz ⟨c, hc, hxc, hcy⟩ ↦
      ⟨c, hc, hxc, (isOrdinal_aleph2In.mem hz).isTransitive _ hyz hcy⟩)
  refine ⟨α, ZFSet.mem_sep.mpr ⟨hα, hb⟩, hclub.2.2 α hα ?_ fun β hβ ↦ ?_⟩
  · rintro rfl
    obtain ⟨β, hβ⟩ := countablyBounded_nonempty hb
    exact ZFSet.notMem_empty _ hβ
  · obtain ⟨γ, -, hβγ, c, hc, hγc, hcα⟩ := hcl β hβ
    exact ⟨c, hc, (isOrdinal_aleph2In.mem (hclub.1 hc)).isTransitive _ hγc hβγ, hcα⟩

/-- **Guessing at closed stages.** One sequence guesses each function `f : ω₂ → ω₂` of the model
at a countably bounded stage closed under any given definable monotone test. -/
theorem exists_guessing_sequence (hD : DiamondStatIn M) :
    ∃ g ∈ M, ZFSet.IsFunc (aleph2In M) (powersetIn M (ZFSet.prod (aleph2In M) (aleph2In M))) g ∧
      ∀ f ∈ M, ZFSet.IsFunc (aleph2In M) (aleph2In M) f →
        ∀ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 M P →
          (∀ x ∈ aleph2In M, ∃ y ∈ aleph2In M, x ∈ y ∧ P x y) →
          (∀ x ∈ aleph2In M, ∀ y ∈ aleph2In M, ∀ z ∈ aleph2In M, y ∈ z → P x y → P x z) →
          ∃ α ∈ aleph2In M, CountablyBounded M α ∧ (∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ P γ α) ∧
            apply g α = restrict f α := by
  have h2 := aleph2In_mem (M := M)
  have hF := Forcing.funsIn_mem h2 h2
  have hSM := boundedStages_mem (M := M)
  have hSP : boundedStages M ∈ powersetIn M (aleph2In M) :=
    (mem_powersetIn h2).mpr ⟨hSM, ZFSet.sep_subset⟩
  let S := ZFSet.prod (Forcing.funsIn M (aleph2In M) (aleph2In M)) {boundedStages M}
  have hSf : ZFSet.IsFunc (Forcing.funsIn M (aleph2In M) (aleph2In M))
      (powersetIn M (aleph2In M)) S := by
    refine ⟨fun p hp ↦ ?_, fun f hf ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hf, ZFSet.mem_singleton.mpr rfl⟩,
      fun y hy ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨f, hf, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hf, ZFSet.mem_singleton.mp hy ▸ hSP⟩
  have hSa (f) (hf : f ∈ Forcing.funsIn M (aleph2In M) (aleph2In M)) :
      apply S f = boundedStages M := apply_eq_of_mem (isFunction_of_isFunc hSf)
    (ZFSet.pair_mem_prod.mpr ⟨hf, ZFSet.mem_singleton.mpr rfl⟩)
  obtain ⟨g, hg, hgf, -, hguess⟩ := hD _ h2 isRegularUncountableIn_aleph2 S
    (prod_mem hF (singleton_mem hSM)) ⟨hSf, fun f hf ↦ by
      rw [hSa f hf]; exact isStationaryInAt_countablyBounded,
      fun f hf f' hf' _ _ _ ↦ by rw [hSa f hf, hSa f' hf']⟩
  refine ⟨g, hg, hgf, fun f hf hff P hP hcof hmono ↦ ?_⟩
  have hfF := (Forcing.mem_funsIn h2 h2).mpr ⟨hf, hff⟩
  have hCd : Definable1 M (fun α ↦ ∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ P γ α) := by zfdef [hP]
  let C := ZFSet.sep (fun α ↦ ∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ P γ α) (aleph2In M)
  have hC : IsClubInAt (aleph2In M) C := by
    refine ⟨ZFSet.sep_subset, fun α₀ hα₀ ↦ ?_, fun α hα _ hlim ↦ ZFSet.mem_sep.mpr
      ⟨hα, fun β hβ ↦ ?_⟩⟩
    · have hα₀M := trans h2 hα₀
      have hd : Definable2 M (fun x y ↦ α₀ ∈ y ∧ P x y) := by zfdef [hP]
      obtain ⟨α, hα, hb, hcl⟩ := exists_closure h2 aleph2_regular aleph1In_mem_aleph2In hd
        (fun x hx ↦ by
          obtain ⟨y, hy, hxy, hPy⟩ := hcof x hx
          have hu := union_mem_of_isOrdinal isOrdinal_aleph2In hy hα₀
          have hs := isLimitOrdinal_aleph2In.2.2 _ hu
          have hs' := isOrdinal_aleph2In.mem hs
          have hyu : y ∈ insert (y ∪ α₀) (y ∪ α₀) := ord_mem_zfSucc_of_subset
            (isOrdinal_aleph2In.mem hy) (isOrdinal_aleph2In.mem hu)
            fun _ h ↦ ZFSet.mem_union.mpr (Or.inl h)
          exact ⟨_, hs, hs'.isTransitive _ hyu hxy, ord_mem_zfSucc_of_subset
            (isOrdinal_aleph2In.mem hα₀) (isOrdinal_aleph2In.mem hu)
            fun _ h ↦ ZFSet.mem_union.mpr (Or.inr h), hmono x hx y hy _ hs hyu hPy⟩)
        (fun x hx y hy z hz hyz ⟨h₁, h₂⟩ ↦
          ⟨(isOrdinal_aleph2In.mem hz).isTransitive _ hyz h₁, hmono x hx y hy z hz hyz h₂⟩)
      obtain ⟨β, hβ⟩ := countablyBounded_nonempty hb
      obtain ⟨_, -, -, h, -⟩ := hcl β hβ
      refine ⟨α, ZFSet.mem_sep.mpr ⟨hα, fun β hβ ↦ ?_⟩, h⟩
      obtain ⟨γ, hγ, hβγ, -, h⟩ := hcl β hβ
      exact ⟨γ, hγ, hβγ, h⟩
    · obtain ⟨δ, hδ, hβδ, hδα⟩ := hlim β hβ
      obtain ⟨hδ2, hδc⟩ := ZFSet.mem_sep.mp hδ
      obtain ⟨γ, hγ, hβγ, h⟩ := hδc β hβδ
      exact ⟨γ, (isOrdinal_aleph2In.mem hα).isTransitive _ hδα hγ, hβγ,
        hmono γ (isOrdinal_aleph2In.isTransitive _ hδ2 hγ) δ hδ2 α hα hδα h⟩
  obtain ⟨α, hα, hαC⟩ := (hguess f hfF).2 C (sep_mem_of_definable hCd h2) hC
  obtain ⟨hα2, hαS, hαg⟩ := ZFSet.mem_sep.mp hα
  rw [hSa f hfF] at hαS
  exact ⟨α, hα2, (ZFSet.mem_sep.mp hαS).2, (ZFSet.mem_sep.mp hαC).2, hαg.symm⟩

end TopologyByExample.Forcing.OCAZFC
