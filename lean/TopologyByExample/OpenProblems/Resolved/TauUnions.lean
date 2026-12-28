/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TauTrace

/-!
# Unions of finite subfamilies that form τ-covers

A Lindelöf space in which finite selections from sequences of open ω-covers can form a τ-cover also
satisfies the selection principle for unions of finite subfamilies of open covers: the unions can
form a τ-cover.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.TauSelections

open SelectionPrinciples

variable {X : Type} {ι : Type}

/-- If only the empty set occurs infinitely often, the range of an open τ-family is a τ-cover. -/
theorem range_mem_tauCovers_of_nonempty [TopologicalSpace X] [Nonempty X] {V : ι → Set X}
    (hV : ∀ E : Set X, E.Nonempty → {i | V i = E}.Finite) (ho : ∀ i, IsOpen (V i))
    (hne : ∀ i, V i ≠ univ) (h : IsTauFamily V) : range V ∈ tauCovers X := by
  have key (p : Set X → Prop) (hp : ∀ u, p u → u.Nonempty) :
      {u ∈ range V | p u}.Finite ↔ {i | p (V i)}.Finite := by
    constructor
    · intro h
      refine (h.preimage' (f := V) fun b hb ↦ hV b (hp b hb.2)).subset fun i hi ↦ ?_
      exact ⟨mem_range_self i, hi⟩
    · intro h
      refine (h.image V).subset ?_
      rintro _ ⟨⟨i, rfl⟩, hi⟩
      exact mem_image_of_mem V hi
  have hi (x : X) : {u ∈ range V | x ∈ u}.Infinite := fun hf ↦
    h.1 x ((key _ fun u hu ↦ ⟨x, hu⟩).mp hf)
  obtain ⟨x₀⟩ := ‹Nonempty X›
  refine ⟨⟨⟨(hi x₀).nonempty.imp fun _ hu ↦ hu.1, fun x ↦ (hi x).nonempty, ?_⟩, ?_⟩, hi,
    fun x y ↦ ?_⟩
  · rintro ⟨i, hi⟩
    exact hne i hi
  · rintro _ ⟨i, rfl⟩
    exact ho i
  · exact (h.2 x y).imp (key (fun u ↦ x ∈ u ∧ y ∉ u) fun u hu ↦ ⟨x, hu.1⟩).mpr
      (key (fun u ↦ y ∈ u ∧ x ∉ u) fun u hu ↦ ⟨y, hu.1⟩).mpr

/-- `S_fin(Ω, Τ)` implies `U_fin(𝒪, Τ)`. -/
theorem ufin_of_sfin [TopologicalSpace X] [LindelofSpace X]
    (h : SelectionSfin (omegaCovers X) (tauCovers X)) :
    SelectionUfin (openCovers X) (tauCovers X) := by
  classical
  intro 𝒰 h𝒰
  have hseq (n) : ∃ U : ℕ → Set X, (∀ i, U i ∈ 𝒰 n) ∧ ⋃ i, U i = univ := by
    obtain ⟨hc, -⟩ := h𝒰 n
    obtain ⟨T, hT, hTU⟩ := isLindelof_univ.elim_countable_subcover (fun u : 𝒰 n ↦ (u : Set X))
      (fun u ↦ hc.isOpen _ u.property) fun x _ ↦ by
        obtain ⟨u, hu, hx⟩ := hc.toIsCover.covers x
        exact mem_iUnion.mpr ⟨⟨u, hu⟩, hx⟩
    obtain ⟨u₀, hu₀⟩ := hc.toIsCover.nonempty
    obtain ⟨g, hg⟩ := (hT.insert ⟨u₀, hu₀⟩).exists_eq_range (insert_nonempty _ _)
    refine ⟨fun i ↦ g i, fun i ↦ (g i).property, eq_univ_of_forall fun x ↦ ?_⟩
    obtain ⟨u, hu, hx⟩ := mem_iUnion₂.mp (hTU (mem_univ x))
    obtain ⟨i, hi⟩ : u ∈ range g := hg ▸ mem_insert_of_mem _ hu
    exact mem_iUnion.mpr ⟨i, by rwa [hi]⟩
  choose U hU hUc using hseq
  let V (n k : ℕ) : Set X := ⋃₀ (U n '' Iic k)
  have hVm (n) : Monotone (V n) := fun k l hkl ↦ sUnion_subset_sUnion
    (image_mono (Iic_subset_Iic.mpr hkl))
  have hVo (n k) : IsOpen (V n k) := isOpen_sUnion <| by
    rintro _ ⟨i, -, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hU n i)
  have hVne (n k) : V n k ≠ univ := by
    have := (h𝒰 n).2 ((finite_Iic k).image (U n)).toFinset (by
      rw [Finite.coe_toFinset]
      rintro _ ⟨i, -, rfl⟩
      exact hU n i)
    rwa [Finite.coe_toFinset] at this
  have hVg (n) : range (V n) ∈ gammaCovers X := by
    refine range_mem_gammaCovers_of_eventually _ (hVo n) (hVne n) fun x ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hUc n ▸ mem_univ x)
    filter_upwards [eventually_ge_atTop i] with k hk
    exact ⟨_, mem_image_of_mem _ hk, hi⟩
  obtain ⟨𝒱, h𝒱, h𝒱g, h𝒱f⟩ := thin_gamma hVg
  obtain ⟨𝒢, h𝒢, hτ⟩ := h 𝒱 fun n ↦ gammaCovers_subset_omegaCovers (h𝒱g n)
  have hX : Nonempty X := hτ.1.toIsCover.nonempty_type
  have hmax (n) (hn : (𝒢 n).Nonempty) : ∃ k, V n k ∈ 𝒢 n ∧ ∀ u ∈ 𝒢 n, u ⊆ V n k := by
    obtain ⟨u, hu, hmax⟩ := (h𝒢 n).1.exists_maximal hn
    obtain ⟨k, rfl⟩ := h𝒱 n ((h𝒢 n).2 hu)
    refine ⟨k, hu, fun v hv ↦ ?_⟩
    obtain ⟨l, rfl⟩ := h𝒱 n ((h𝒢 n).2 hv)
    rcases le_total l k with hlk | hlk
    · exact hVm n hlk
    · exact hmax hv (hVm n hlk)
  choose! k hk hkm using hmax
  let ℱ (n : ℕ) : Set (Set X) := if (𝒢 n).Nonempty then U n '' Iic (k n) else ∅
  have hℱ (n) (hn : (𝒢 n).Nonempty) : ⋃₀ ℱ n = V n (k n) := by simp only [ℱ, ite_eq_left hn, V]
  have hℱ' (n) (hn : ¬(𝒢 n).Nonempty) : ⋃₀ ℱ n = ∅ := by
    simp only [ℱ, ite_eq_right hn, sUnion_empty]
  have hmem (n x) : x ∈ ⋃₀ ℱ n ↔ ∃ u ∈ 𝒢 n, x ∈ u := by
    by_cases hn : (𝒢 n).Nonempty
    · rw [hℱ n hn]
      exact ⟨fun hx ↦ ⟨_, hk n hn, hx⟩, fun ⟨u, hu, hx⟩ ↦ hkm n hn u hu hx⟩
    · rw [hℱ' n hn]
      exact ⟨False.elim, fun ⟨u, hu, _⟩ ↦ hn ⟨u, hu⟩⟩
  have hfin (u : Set X) : {n | u ∈ 𝒢 n}.Finite := by
    have h1 := h𝒱f u
    rw [← Nat.cofinite_eq_atTop] at h1
    exact h1.subset fun n hn hn' ↦ hn' ((h𝒢 n).2 hn)
  refine ⟨ℱ, fun n ↦ ?_, range_mem_tauCovers_of_nonempty (fun E hE ↦ ?_) (fun n ↦ ?_)
    (fun n ↦ ?_) ⟨fun x hx ↦ ?_, fun x y ↦ ?_⟩⟩
  · by_cases hn : (𝒢 n).Nonempty
    · simp only [ℱ, ite_eq_left hn]
      refine ⟨(finite_Iic _).image _, ?_⟩
      rintro _ ⟨i, -, rfl⟩
      exact hU n i
    · simp [ℱ, ite_eq_right hn]
  · refine (hfin E).subset fun n hn ↦ ?_
    by_cases hn' : (𝒢 n).Nonempty
    · rw [mem_ofPred_eq, hℱ n hn'] at hn
      exact hn ▸ hk n hn'
    · rw [mem_ofPred_eq, hℱ' n hn'] at hn
      exact (hE.ne_empty hn.symm).elim
  · by_cases hn : (𝒢 n).Nonempty
    · exact hℱ n hn ▸ hVo _ _
    · exact hℱ' n hn ▸ isOpen_empty
  · by_cases hn : (𝒢 n).Nonempty
    · exact hℱ n hn ▸ hVne _ _
    · exact hℱ' n hn ▸ empty_ne_univ
  · refine hτ.2.1 x ((hx.biUnion fun n _ ↦ (h𝒢 n).1).subset fun u hu ↦ ?_)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu.1
    exact mem_iUnion₂.mpr ⟨n, (hmem n x).mpr ⟨u, hn, hu.2⟩, hn⟩
  · have key (x y : X) (hD : {u ∈ ⋃ n, 𝒢 n | x ∈ u ∧ y ∉ u}.Finite) :
        {n | x ∈ ⋃₀ ℱ n ∧ y ∉ ⋃₀ ℱ n}.Finite := by
      refine (hD.biUnion fun u _ ↦ hfin u).subset fun n hn ↦ ?_
      obtain ⟨u, hu, hx⟩ := (hmem n x).mp hn.1
      exact mem_iUnion₂.mpr ⟨u, ⟨mem_iUnion.mpr ⟨n, hu⟩, hx, fun hy ↦
        hn.2 ((hmem n y).mpr ⟨u, hu, hy⟩)⟩, hu⟩
    exact (hτ.2.2 x y).imp (key x y) (key y x)

end TopologyByExample.OpenProblems.Resolved.TauSelections
