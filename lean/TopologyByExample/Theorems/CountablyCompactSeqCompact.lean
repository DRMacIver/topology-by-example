/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.PSpaces

/-!
# Sequential compactness of countably compact P-spaces and radial spaces

This module proves two separation-free sequential compactness theorems:

* `TopologyByExample.seqCompactSpace_of_countablyCompactSpace_of_pSpace`:
  every countably compact P-space is sequentially compact.
* `TopologyByExample.seqCompactSpace_of_countablyCompactSpace_of_radialSpace`:
  every countably compact radial space is sequentially compact.

No separation axioms are assumed.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a countably compact space, every sequence `x : ℕ → X` has a point `y` lying in the closure
of every tail `x '' Set.Ici n`. -/
private theorem exists_mem_closure_tail_of_countablyCompactSpace
    [CountablyCompactSpace X] (x : ℕ → X) :
    ∃ y : X, ∀ n : ℕ, y ∈ closure (x '' Set.Ici n) := by
  by_contra h
  push Not at h
  have hcov : (Set.univ : Set X) ⊆ ⋃ n : ℕ, (closure (x '' Set.Ici n))ᶜ := by
    intro y _
    obtain ⟨n, hn⟩ := h y
    exact mem_iUnion.mpr ⟨n, hn⟩
  obtain ⟨s, hsfin, hs⟩ := isCountablyCompact_iff_countable_open_cover'.mp
    (CountablyCompactSpace.isCountablyCompact_univ (E := X))
    (fun n ↦ (closure (x '' Set.Ici n))ᶜ)
    (fun _ ↦ isClosed_closure.isOpen_compl) hcov
  let M : ℕ := hsfin.toFinset.sup id
  have hmem := hs (mem_univ (x M))
  obtain ⟨n, hns, hxn⟩ := mem_iUnion₂.mp hmem
  have hnM : n ≤ M := Finset.le_sup (f := id) (hsfin.mem_toFinset.mpr hns)
  exact hxn (subset_closure ⟨M, hnM, rfl⟩)

/-- Every countably compact P-space is sequentially compact (with no separation assumptions). -/
theorem seqCompactSpace_of_countablyCompactSpace_of_pSpace
    [CountablyCompactSpace X] [PSpace X] : SeqCompactSpace X := by
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨y, hy⟩ := exists_mem_closure_tail_of_countablyCompactSpace x
  let S : Set ℕ := {n : ℕ | ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ x n ∉ U}
  have hpick : ∀ n : S, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ x n.val ∉ U := fun n ↦ n.property
  choose U hUo hyU hxU using hpick
  let W : Set X := ⋂ n : S, U n
  have hWGδ : IsGδ W := by
    refine ⟨Set.range U, ?_, countable_range U, ?_⟩
    · rintro _ ⟨n, rfl⟩; exact hUo n
    · ext z; simp [W]
  have hWo : IsOpen W := PSpace.isOpen_of_isGδ W hWGδ
  have hyW : y ∈ W := mem_iInter.mpr hyU
  have hstep : ∀ k : ℕ, ∃ m : ℕ, k ≤ m ∧ x m ∈ W := fun k ↦ by
    obtain ⟨_, hmW, m, hkm, rfl⟩ := mem_closure_iff.mp (hy k) W hWo hyW
    exact ⟨m, hkm, hmW⟩
  let φ : ℕ → ℕ := Nat.rec (hstep 0).choose fun _ prev ↦ (hstep (prev + 1)).choose
  have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦ by
    have hge : φ k + 1 ≤ (hstep (φ k + 1)).choose := (hstep (φ k + 1)).choose_spec.1
    exact Nat.lt_of_succ_le hge
  have hφ_mem : ∀ k : ℕ, x (φ k) ∈ W := fun k ↦ by
    cases k with
    | zero => exact (hstep 0).choose_spec.2
    | succ k => exact (hstep (φ k + 1)).choose_spec.2
  refine ⟨y, trivial, φ, hφ_mono, ?_⟩
  rw [tendsto_nhds]
  intro V hVo hyV
  refine Filter.Eventually.of_forall fun k ↦ ?_
  by_contra hnotV
  have hkS : φ k ∈ S := ⟨V, hVo, hyV, hnotV⟩
  have hmemU : x (φ k) ∈ U ⟨φ k, hkS⟩ := mem_iInter.mp (hφ_mem k) ⟨φ k, hkS⟩
  exact hxU ⟨φ k, hkS⟩ hmemU

/-- Every countably compact radial space is sequentially compact (no separation assumptions). -/
theorem seqCompactSpace_of_countablyCompactSpace_of_radialSpace
    [CountablyCompactSpace X] [hRad : RadialSpace X] : SeqCompactSpace X := by
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨y, hy⟩ := exists_mem_closure_tail_of_countablyCompactSpace x
  by_cases hall : ∀ k : ℕ, ∃ m ≥ k, ∀ U : Set X, IsOpen U → y ∈ U → x m ∈ U
  · let φ : ℕ → ℕ := Nat.rec (hall 0).choose fun _ prev ↦ (hall (prev + 1)).choose
    have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦ by
      exact Nat.lt_of_succ_le (hall (φ k + 1)).choose_spec.1
    have hφ_all : ∀ k : ℕ, ∀ U : Set X, IsOpen U → y ∈ U → x (φ k) ∈ U := fun k ↦ by
      cases k with
      | zero => exact (hall 0).choose_spec.2
      | succ k => exact (hall (φ k + 1)).choose_spec.2
    refine ⟨y, trivial, φ, hφ_mono, ?_⟩
    rw [tendsto_nhds]
    intro V hVo hyV
    exact Filter.Eventually.of_forall fun k ↦ hφ_all k V hVo hyV
  · push Not at hall
    obtain ⟨k₀, hk₀⟩ := hall
    obtain ⟨S, hSne, hLin, hWF, hSsub, hStend⟩ := hRad.out (x '' Set.Ici k₀) y (hy k₀)
    let : Nonempty S := hSne
    let : LinearOrder S := hLin
    let : WellFoundedLT S := hWF
    -- `S` cannot have a top element, because a top element would belong to every open
    -- neighborhood of `y`, contradicting `hk₀`.
    have hno_top : ∀ s : S, ∃ t : S, s < t := by
      intro s
      by_contra hmax
      push Not at hmax
      obtain ⟨m, hmk, hxm⟩ := hSsub s.property
      obtain ⟨U, hUo, hyU, hxmU⟩ := hk₀ m hmk
      have hev : ∀ᶠ t : S in atTop, (t : X) ∈ U := hStend (hUo.mem_nhds hyU)
      obtain ⟨s₀, hs₀⟩ := Filter.eventually_atTop.mp hev
      have hsU : (s : X) ∈ U := hs₀ s (hmax s₀)
      exact hxmU (hxm ▸ hsU)
    -- `S` is countable since `S ⊆ x '' Set.Ici k₀`.
    have hScount : Countable S := ((Set.countable_range x).mono
      (hSsub.trans (image_subset_range x (Set.Ici k₀)))).to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat S
    -- Build a strictly increasing cofinal sequence `s : ℕ → S`.
    have hstep : ∀ (a b : S), ∃ t : S, max a b < t := fun a b ↦ hno_top (max a b)
    let s : ℕ → S := Nat.rec (e 0) fun n prev ↦ (hstep prev (e (n + 1))).choose
    have hs_mono : StrictMono s := strictMono_nat_of_lt_succ fun n ↦
      lt_of_le_of_lt (le_max_left _ _) (hstep (s n) (e (n + 1))).choose_spec
    have hs_cof : ∀ a : S, ∃ n : ℕ, a ≤ s n := fun a ↦ by
      obtain ⟨n, rfl⟩ := he a
      cases n with
      | zero => exact ⟨0, le_rfl⟩
      | succ n =>
        exact ⟨n + 1, (le_max_right (s n) (e (n + 1))).trans
          (hstep (s n) (e (n + 1))).choose_spec.le⟩
    have hs_tend : Tendsto (fun n ↦ (s n).val) atTop (𝓝 y) := by
      refine hStend.comp ?_
      rw [tendsto_atTop_atTop]
      intro a
      obtain ⟨n, hn⟩ := hs_cof a
      exact ⟨n, fun m hm ↦ hn.trans (hs_mono.monotone hm)⟩
    -- Pick indices `idx n ≥ k₀` with `x (idx n) = (s n).val`.
    have hidx_ex : ∀ n : ℕ, ∃ m : ℕ, k₀ ≤ m ∧ x m = (s n).val :=
      fun n ↦ hSsub (s n).property
    choose idx _ hidx_eq using hidx_ex
    have hidx_inj : Function.Injective idx := fun n₁ n₂ heq ↦ by
      have : (s n₁).val = (s n₂).val := by rw [← hidx_eq n₁, ← hidx_eq n₂, heq]
      exact hs_mono.injective (Subtype.ext this)
    -- Extract a strictly increasing `ψ : ℕ → ℕ` such that `idx ∘ ψ` is strictly increasing.
    have hnext : ∀ n : ℕ, ∃ m : ℕ, n < m ∧ idx n < idx m := fun n ↦ by
      have hfin : ({m : ℕ | m ≤ n ∨ idx m ≤ idx n}).Finite :=
        (Set.finite_le_nat n).union ((Set.finite_le_nat (idx n)).preimage hidx_inj.injOn)
      obtain ⟨m, hm⟩ := (Set.infinite_univ.sdiff hfin).nonempty
      have hm' : ¬(m ≤ n ∨ idx m ≤ idx n) := hm.2
      push Not at hm'
      exact ⟨m, hm'.1, hm'.2⟩
    let ψ : ℕ → ℕ := Nat.rec 0 fun _ prev ↦ (hnext prev).choose
    have hψ_mono : StrictMono ψ := strictMono_nat_of_lt_succ fun n ↦ (hnext (ψ n)).choose_spec.1
    have hidxψ_mono : StrictMono (idx ∘ ψ) :=
      strictMono_nat_of_lt_succ fun n ↦ (hnext (ψ n)).choose_spec.2
    refine ⟨y, trivial, idx ∘ ψ, hidxψ_mono, ?_⟩
    have hcomp : x ∘ (idx ∘ ψ) = fun n ↦ (s (ψ n)).val := funext fun n ↦ hidx_eq (ψ n)
    rw [hcomp]
    exact hs_tend.comp hψ_mono.tendsto_atTop

end TopologyByExample
