/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Stages
public import TopologyByExample.Forcing.TrivialAutomorphisms.RealNames
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.SequentialModels.GroundBound

/-!
# Sets of stages which meet all closure tests

A set `T` of ordinals below `ω₂` is called reaching in a model if for each closure test in the model
some closed stage of uncountable cofinality belongs to `T`. The set `ω₂` is reaching. If the diamond
principle for stationary systems holds, then some reaching set has a reaching complement. Countable
support iterations of length `ω₂` over a model of CH, with iterands satisfying the isomorphism
condition, preserve the reaching sets of the ground model.

* `Reaching`: the definition.
* `Reaching.exists_above`: closed stages in `T` above a given stage.
* `exists_reaching_split`: a reaching set with reaching complement.
* `Reaching.extend`: preservation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.MillerReflect TrivialAutomorphisms
  Forcing.OCAZFC

/-- For each closure test some closed stage of uncountable cofinality belongs to `T`. -/
@[expose] def Reaching (N : Set ZFSet.{u}) [TransitiveModel N] (T : ZFSet.{u}) : Prop :=
  ∀ P, ClosureTest N P → ∃ α ∈ aleph2In N, α ∈ T ∧ CountablyBounded N α ∧ ClosedFor P α

section Model

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T β : ZFSet.{u}}
  {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- All stages together form a reaching set. -/
theorem reaching_aleph2 : Reaching N (aleph2In N) := fun _ hP ↦
  let ⟨α, h1, _, h2⟩ := hP.exists_closed (isLimitOrdinal_aleph2In.2.2 _ aleph1In_mem_aleph2In)
  ⟨α, h1, h1, h2⟩

/-- There are arbitrarily large closed stages in a reaching set. -/
theorem Reaching.exists_above (hT : Reaching N T) (hP : ClosureTest N P) (hβ : β ∈ aleph2In N) :
    ∃ α ∈ aleph2In N, α ∈ T ∧ β ∈ α ∧ CountablyBounded N α ∧ ClosedFor P α := by
  have hβM := trans aleph2In_mem hβ
  have h1 : ClosureTest N (fun _ y ↦ β ∈ y) := by
    refine ⟨by zfdef, fun x hx ↦ ?_, fun x _ y _ z hz hyz h ↦
      (isOrdinal_aleph2In.mem hz).isTransitive _ hyz h⟩
    obtain ⟨α, hα, h2, -⟩ := (hP.and hP).exists_closed hβ
    obtain ⟨γ, hγ, h3, -⟩ := (hP.and hP).exists_closed hx
    rcases (isOrdinal_aleph2In.mem hα).mem_trichotomous (isOrdinal_aleph2In.mem hγ) with h | h | h
    · exact ⟨γ, hγ, h3, (isOrdinal_aleph2In.mem hγ).isTransitive _ h h2⟩
    · exact ⟨γ, hγ, h3, h ▸ h2⟩
    · exact ⟨α, hα, (isOrdinal_aleph2In.mem hα).isTransitive _ h h3, h2⟩
  obtain ⟨α, hα, hαT, hb, hc⟩ := hT _ (hP.and h1)
  obtain ⟨γ, hγ⟩ := countablyBounded_nonempty hb
  obtain ⟨-, -, -, -, h⟩ := hc γ hγ
  exact ⟨α, hα, hαT, h, hb, hc.mono fun _ _ h ↦ h.1⟩

/-- **A reaching set with reaching complement.** -/
theorem exists_reaching_split (hD : DiamondStatIn N) :
    ∃ T ∈ N, Reaching N T ∧ Reaching N (aleph2In N \ T) := by
  have h2 := aleph2In_mem (M := N)
  have h0 := empty_mem N
  have h1 := singleton_mem h0
  have hW := powersetIn_mem (prod_mem h2 h2)
  obtain ⟨g, hg, hgf, hgs⟩ := exists_guessing_sequence hD
  let T := ZFSet.sep (fun α ↦ ∃ Γ ∈ powersetIn N (ZFSet.prod (aleph2In N) (aleph2In N)),
    ZFSet.pair α Γ ∈ g ∧ ZFSet.pair ∅ ∅ ∈ Γ) (aleph2In N)
  have hTm {α : ZFSet.{u}} (hα : α ∈ aleph2In N) : α ∈ T ↔ ZFSet.pair ∅ ∅ ∈ apply g α := by
    rw [ZFSet.mem_sep, and_iff_right hα]
    constructor
    · rintro ⟨Γ, -, h3, h4⟩
      rwa [← (pair_mem_iff_eq_apply hgf hα).mp h3]
    · exact fun h ↦ ⟨_, apply_mem_codomain hgf hα, (pair_mem_iff_eq_apply hgf hα).mpr rfl, h⟩
  have h0κ : (∅ : ZFSet.{u}) ∈ aleph2In N := isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
    (omega_subset_aleph1In (M := N) ZFSet.omega_zero)
  have h1κ : ({∅} : ZFSet.{u}) ∈ aleph2In N := by
    have := isLimitOrdinal_aleph2In.2.2 _ h0κ
    rwa [show insert (∅ : ZFSet.{u}) ∅ = {∅} from ZFSet.ext fun x ↦ by simp] at this
  -- the constant functions are guessed at closed stages
  have hc {i : ZFSet.{u}} (hi : i ∈ aleph2In N) {P : ZFSet.{u} → ZFSet.{u} → Prop}
      (hP : ClosureTest N P) : ∃ α ∈ aleph2In N, CountablyBounded N α ∧ ClosedFor P α ∧
        (ZFSet.pair ∅ ∅ ∈ apply g α ↔ ∅ = i) := by
    have hf : ZFSet.IsFunc (aleph2In N) (aleph2In N) (ZFSet.prod (aleph2In N) {i}) := by
      refine ⟨fun p hp ↦ ?_, fun x hx ↦ ⟨i, ZFSet.pair_mem_prod.mpr
        ⟨hx, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
          ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mp hy ▸ hi⟩
    obtain ⟨α, hα, hb, hcl, hgα⟩ := hgs _ (prod_mem h2 (singleton_mem (trans h2 hi))) hf P
      hP.definable hP.cofinal hP.mono
    refine ⟨α, hα, hb, hcl, ?_⟩
    have h0α : ∅ ∈ α := by
      obtain ⟨β, hβ⟩ := countablyBounded_nonempty hb
      rcases (isOrdinal_aleph2In.mem h0κ).mem_trichotomous (isOrdinal_aleph2In.mem hα)
        with h | h | h
      · exact h
      · exact (ZFSet.notMem_empty _ (h ▸ hβ)).elim
      · exact (ZFSet.notMem_empty _ h).elim
    rw [hgα, pair_mem_restrict, ZFSet.pair_mem_prod, ZFSet.mem_singleton]
    exact ⟨fun h ↦ h.1.2, fun h ↦ ⟨⟨h0κ, h⟩, h0α⟩⟩
  refine ⟨T, sep_mem_of_definable (by zfdef) h2, fun P hP ↦ ?_, fun P hP ↦ ?_⟩
  · obtain ⟨α, hα, hb, hcl, h⟩ := hc h0κ hP
    exact ⟨α, hα, (hTm hα).mpr (h.mpr rfl), hb, hcl⟩
  · obtain ⟨α, hα, hb, hcl, h⟩ := hc h1κ hP
    refine ⟨α, hα, ZFSet.mem_sdiff.mpr ⟨hα, fun hαT ↦ ?_⟩, hb, hcl⟩
    have h3 := h.mp ((hTm hα).mp hαT)
    exact ZFSet.notMem_empty ∅ (h3.symm.subset (ZFSet.mem_singleton.mpr rfl))

/-- A reaching set contains limit stages above each given stage. -/
theorem Reaching.exists_limit {U α : ZFSet.{u}} (hU : Reaching N U) (hα : α ∈ aleph2In N) :
    ∃ β ∈ aleph2In N, α ⊆ β ∧ β ∈ U ∧ IsLimitOrdinal β := by
  have hP : ClosureTest N (fun i y ↦ i ∈ y) :=
    ⟨by zfdef, fun x hx ↦ ⟨_, isLimitOrdinal_aleph2In.2.2 _ hx, ZFSet.mem_insert _ _,
      ZFSet.mem_insert _ _⟩, fun x _ y _ z hz hyz h ↦
        (isOrdinal_aleph2In.mem hz).isTransitive _ hyz h⟩
  obtain ⟨β, hβ, hβU, hαβ, hb, -⟩ := hU.exists_above hP hα
  exact ⟨β, hβ, (isOrdinal_aleph2In.mem hβ).isTransitive _ hαβ, hβU,
    isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hβ) (trans aleph2In_mem hβ) hb⟩

end Model

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}} {T : ZFSet.{u}}

/-- **Iterations preserve reaching sets.** -/
theorem Reaching.extend (hAll : ProperIteration.AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) (hT : Reaching M.carrier T) :
    letI := (M.extend _ hG).model
    Reaching (M.extend _ hG).carrier T := by
  have := M.model
  have := (M.extend _ hG).model
  intro P hP
  have e2 : aleph2In (M.extend _ hG).carrier = aleph2In M.carrier := hAll.alephNatIn_eq hCH hG 2
  obtain ⟨g, hg, hgf, hgP⟩ := exists_ground_bound _ (hAll.aleph2CC hCH) hG hP.definable
    fun x hx ↦ by
      obtain ⟨y, hy, -, h⟩ := hP.cofinal x (e2.symm ▸ hx)
      exact ⟨y, e2 ▸ hy, h⟩
  have hR := ClosureTest.of_bound (M := M.carrier) (R := fun i j ↦ ZFSet.pair i j ∈ g) (by zfdef)
    fun i hi ↦ ⟨_, apply_mem_codomain hgf hi, (pair_mem_iff_eq_apply hgf hi).mpr rfl⟩
  obtain ⟨α, hα, hαT, hb, hc⟩ := hT _ hR
  have hακ := isOrdinal_aleph2In.isTransitive _ hα
  refine ⟨α, e2.symm ▸ hα, hαT, CountablyBounded.extend _
    (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG (trans aleph2In_mem hα) hb, fun β hβ ↦ ?_⟩
  obtain ⟨γ, hγ, hβγ, -⟩ := hc β hβ
  obtain ⟨δ, -, hγδ, hδ⟩ := hc γ hγ
  obtain ⟨j, hj, hij⟩ := hδ γ hγδ
  obtain ⟨y, hy, hPy⟩ := hgP γ (hακ hγ)
  rw [← (pair_mem_iff_eq_apply hgf (hακ hγ)).mp hij] at hy
  have hyα := (isOrdinal_aleph2In.mem hα).isTransitive _ hj hy
  exact ⟨γ, hγ, hβγ, hP.mono γ (e2.symm ▸ hακ hγ) y (e2.symm ▸ hακ hyα) α (e2.symm ▸ hα) hyα hPy⟩

end TopologyByExample.TrivialGluing
