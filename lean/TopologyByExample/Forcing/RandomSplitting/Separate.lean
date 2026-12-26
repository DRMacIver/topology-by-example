/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.RandomSplitting.Coding
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# The generic set of the almost disjoint coding

Let `v` be a relation in a larger model, and consider the twist by `v` of the table of the almost
disjoint coding. The numbers in the conditions of a generic filter form a set which meets a member
of the almost disjoint family in a finite set if and only if the index of the member belongs to the
section of `v` at `∅`.

* `exists_separating`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber

variable {V N N' : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N] [TransitiveModel N']
  {x i B s v a E ξ η σ : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- A finite set of numbers has an upper bound. -/
theorem exists_bound_fin (ha : a ∈ b3FinSubsetsIn V ZFSet.omega) :
    ∃ m ∈ ZFSet.omega.{u}, ∀ k ∈ a, k ∈ m := by
  have hw := omega_mem (M := V)
  have hf : {n : ℕ | zfNat.{u} n ∈ a}.Finite :=
    (finite_of_mem_fin hw ha).preimage zfNat_injective.injOn
  obtain ⟨n, hn⟩ := hf.bddAbove
  refine ⟨_, zfNat_mem_omega (n + 1), fun k hk ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (fin_subset hw ha hk)
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hn hk))

/-- The parameters of the coding: `s` lists the conditions. -/
structure IsCodingList (V : Set ZFSet.{u}) [TransitiveModel V] (s : ZFSet.{u}) : Prop where
  mem : s ∈ V
  func : ZFSet.IsFunc (aleph1In V) (coding V) s
  surj : ∀ p ∈ coding V, ∃ ξ ∈ aleph1In V, ZFSet.pair ξ p ∈ s
  zero : ZFSet.pair ∅ (ZFSet.pair ∅ ∅) ∈ s

/-- The order of the table of the almost disjoint coding. -/
noncomputable abbrev codingRel (V : Set ZFSet.{u}) [TransitiveModel V] (B s : ZFSet.{u}) :
    ZFSet.{u} := codeRel (aleph1In V) s (CodingLe V B)

/-- The supports of the table of the almost disjoint coding. -/
noncomputable abbrev codingSup (V : Set ZFSet.{u}) [TransitiveModel V] (s : ZFSet.{u}) :
    ZFSet.{u} := codeSupp (aleph1In V) s (CodingSupp V)

/-- The numbers in the conditions of a filter. -/
private noncomputable def numbers (V : Set ZFSet.{u}) [TransitiveModel V] (s v X : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun k ↦ ∃ σ ∈ X, Ok (aleph1In V) (codingSup V s) v σ ∧
    ∃ a ∈ b3FinSubsetsIn V ZFSet.omega, ∃ E ∈ b3FinSubsetsIn V (aleph1In V),
      ZFSet.pair σ (ZFSet.pair a E) ∈ s ∧ k ∈ a) ZFSet.omega

namespace IsCodingList

variable (hs : IsCodingList V s)
include hs

/-- The condition with a given index. -/
theorem exists_cond (hξ : ξ ∈ aleph1In V) : ∃ a ∈ b3FinSubsetsIn V ZFSet.omega,
    ∃ E ∈ b3FinSubsetsIn V (aleph1In V), ZFSet.pair ξ (ZFSet.pair a E) ∈ s := by
  obtain ⟨p, hp, -⟩ := hs.func.2 ξ hξ
  obtain ⟨a, ha, E, hE, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hs.func.1 hp)).2
  exact ⟨a, ha, E, hE, hp⟩

theorem exists_index (ha : a ∈ b3FinSubsetsIn V ZFSet.omega)
    (hE : E ∈ b3FinSubsetsIn V (aleph1In V)) :
    ∃ ξ ∈ aleph1In V, ZFSet.pair ξ (ZFSet.pair a E) ∈ s :=
  hs.surj _ (ZFSet.pair_mem_prod.mpr ⟨ha, hE⟩)

theorem unique {b D : ZFSet.{u}} (h1 : ZFSet.pair ξ (ZFSet.pair a E) ∈ s)
    (h2 : ZFSet.pair ξ (ZFSet.pair b D) ∈ s) : a = b ∧ E = D :=
  ZFSet.pair_inj.mp ((isFunction_of_isFunc hs.func).2 _ _ _ h1 h2)

theorem le_iff {b D : ZFSet.{u}} (ha : a ∈ b3FinSubsetsIn V ZFSet.omega)
    (hE : E ∈ b3FinSubsetsIn V (aleph1In V)) (hb : b ∈ b3FinSubsetsIn V ZFSet.omega)
    (hD : D ∈ b3FinSubsetsIn V (aleph1In V)) (h1 : ZFSet.pair ξ (ZFSet.pair b D) ∈ s)
    (h2 : ZFSet.pair η (ZFSet.pair a E) ∈ s) : ZFSet.pair ξ η ∈ codingRel V B s ↔
      a ⊆ b ∧ E ⊆ D ∧ ∀ k ∈ b, k ∉ a → ∀ θ ∈ E, ZFSet.pair θ k ∉ B := by
  have hF := isFunction_of_isFunc hs.func
  have h3 := ZFSet.pair_mem_prod.mp (hs.func.1 h1)
  have h4 := ZFSet.pair_mem_prod.mp (hs.func.1 h2)
  refine Filling.pair_mem_pairSep.trans ?_
  rw [apply_eq_of_mem hF h1, apply_eq_of_mem hF h2, and_iff_right h3.1, and_iff_right h4.1]
  exact codingLe_iff ha hE hb hD

theorem ok_iff (ha : a ∈ b3FinSubsetsIn V ZFSet.omega) (hE : E ∈ b3FinSubsetsIn V (aleph1In V))
    (h1 : ZFSet.pair ξ (ZFSet.pair a E) ∈ s) :
    Ok (aleph1In V) (codingSup V s) v ξ ↔ ∀ β ∈ E, ZFSet.pair ∅ β ∈ v := by
  have hO := aleph1In_mem (M := V)
  have hF := isFunction_of_isFunc hs.func
  have h2 := (ZFSet.pair_mem_prod.mp (hs.func.1 h1)).1
  have hm {β : ZFSet.{u}} : ZFSet.pair ξ β ∈ codingSup V s ↔ β ∈ aleph1In V ∧ β ∈ E := by
    refine Filling.pair_mem_pairSep.trans ?_
    rw [apply_eq_of_mem hF h1, and_iff_right h2, codingSupp_iff ha hE]
  exact ⟨fun h β hβ ↦ h β (fin_subset hO hE hβ) (hm.mpr ⟨fin_subset hO hE hβ, hβ⟩),
    fun h β _ hβ ↦ h β (hm.mp hβ).2⟩

/-- The member of the suborder with which `η` is identified. -/
theorem exists_base (hη : η ∈ aleph1In V) : ∃ a ∈ b3FinSubsetsIn V ZFSet.omega,
    ∃ E ∈ b3FinSubsetsIn V (aleph1In V),
      ZFSet.pair (base (aleph1In V) (codingSup V s) v η) (ZFSet.pair a E) ∈ s ∧
        ∀ β ∈ E, ZFSet.pair ∅ β ∈ v := by
  unfold base
  split_ifs with h
  · obtain ⟨a, ha, E, hE, h1⟩ := hs.exists_cond hη
    exact ⟨a, ha, E, hE, h1, (hs.ok_iff ha hE h1).mp h⟩
  · exact ⟨∅, empty_mem_finSubsetsIn omega_mem, ∅, empty_mem_finSubsetsIn aleph1In_mem, hs.zero,
      fun β hβ ↦ (ZFSet.notMem_empty _ hβ).elim⟩

/-- **The generic set of the almost disjoint coding.** -/
theorem exists_separating (h : Avoid.Codes V x i B) (hN : V ⊆ N) (hv : v ∈ N)
    (hX : IsGenExt N N' (aleph1In V) (twist (aleph1In V) (codingRel V B s) (codingSup V s) v) H)
    (hH : ∃ X ∈ N', ∀ p, p ∈ X ↔ p ∈ H) : ∃ Y ∈ N', ∀ ξ ∈ aleph1In V, ZFSet.pair ∅ ξ ∈ v ↔
      ¬ Hechler.Often fun k ↦ k ∈ Y ∧ ZFSet.pair ξ k ∈ B := by
  obtain ⟨c, z, hT, -⟩ := exists_codingTable h.B_mem hs.mem hs.func hs.surj hs.zero
  obtain ⟨X, hXm, hXH⟩ := hH
  have hw := omega_mem (M := V)
  have hOV := aleph1In_mem (M := V)
  have hNN := hX.subset_model
  have hF1 := hN (b3FinSubsetsIn_mem hw)
  have hF2 := hN (b3FinSubsetsIn_mem hOV)
  have hO := hN hOV
  have hD := hN hT.D_mem
  have hsN := hN hs.mem
  have hBN := hN h.B_mem
  have h0 := empty_mem N
  -- representatives are extended inside the suborder
  have hext {η b D : ZFSet.{u}} (hη : η ∈ aleph1In V) (hb : b ∈ b3FinSubsetsIn V ZFSet.omega)
      (hD : D ∈ b3FinSubsetsIn V (aleph1In V)) (h1 : ∀ β ∈ D, ZFSet.pair ∅ β ∈ v)
      (h2 : ∀ a ∈ b3FinSubsetsIn V ZFSet.omega, ∀ E ∈ b3FinSubsetsIn V (aleph1In V),
        ZFSet.pair (base (aleph1In V) (codingSup V s) v η) (ZFSet.pair a E) ∈ s →
          a ⊆ b ∧ E ⊆ D ∧ ∀ k ∈ b, k ∉ a → ∀ θ ∈ E, ZFSet.pair θ k ∉ B) :
      ∃ σ ∈ aleph1In V, ZFSet.pair σ (ZFSet.pair b D) ∈ s ∧
        Ok (aleph1In V) (codingSup V s) v σ ∧
          ZFSet.pair σ η ∈ twist (aleph1In V) (codingRel V B s) (codingSup V s) v := by
    obtain ⟨σ, hσ, h3⟩ := hs.exists_index hb hD
    have hok := (hs.ok_iff hb hD h3).mpr h1
    obtain ⟨a, ha, E, hE, h4, -⟩ := hs.exists_base (v := v) hη
    refine ⟨σ, hσ, h3, hok, (hT.twist_iff hσ hη).mpr ?_⟩
    rw [show base (aleph1In V) (codingSup V s) v σ = σ from ite_eq_left hok]
    exact (hs.le_iff ha hE hb hD h3 h4).mpr (h2 a ha E hE h4)
  have hOk : Definable1 N (Ok (aleph1In V) (codingSup V s) v) := by
    unfold Ok
    tvdef
  refine ⟨numbers V s v X, ?_, fun ξ hξ ↦ ⟨fun hξv ho ↦ ?_, fun hno ↦ ?_⟩⟩
  · have hOk : Definable1 N' (Ok (aleph1In V) (codingSup V s) v) := by
      have := hNN h0
      have := hNN hD
      have := hNN hv
      have := hNN hO
      unfold Ok
      tvdef
    have := hNN hF1
    have := hNN hF2
    have := hNN hsN
    unfold numbers
    refine sep_mem_of_definable ?_ omega_mem
    generalize b3FinSubsetsIn V ZFSet.omega = P, b3FinSubsetsIn V (aleph1In V) = Q at *
    tvdef [hOk]
  · obtain ⟨σ, hσ, hσo, a, ha, E, hE, h1, hξE⟩ := hX.meets_dense (Φ := fun σ ↦
      Ok (aleph1In V) (codingSup V s) v σ ∧ ∃ a ∈ b3FinSubsetsIn V ZFSet.omega,
        ∃ E ∈ b3FinSubsetsIn V (aleph1In V), ZFSet.pair σ (ZFSet.pair a E) ∈ s ∧ ξ ∈ E) (by
          have := trans hO hξ
          generalize b3FinSubsetsIn V ZFSet.omega = P, b3FinSubsetsIn V (aleph1In V) = Q at *
          tvdef [hOk]) fun η hη ↦ by
        obtain ⟨a, ha, E, hE, h1, h2⟩ := hs.exists_base (v := v) hη
        have hfin : (insert ξ {y | y ∈ E}).Finite := (finite_of_mem_fin hOV hE).insert ξ
        obtain ⟨D, hD, hDm⟩ := exists_fin (M := V) hOV hfin (by
          rintro y (rfl | hy)
          exacts [hξ, fin_subset hOV hE hy])
        obtain ⟨σ, hσ, h3, h4, h5⟩ := hext hη ha hD (fun β hβ ↦ by
          rcases (hDm β).mp hβ with rfl | hβ
          exacts [hξv, h2 β hβ]) fun a' ha' E' hE' h3 ↦ by
            obtain ⟨rfl, rfl⟩ := hs.unique h1 h3
            exact ⟨fun _ h ↦ h, fun y hy ↦ (hDm y).mpr (.inr hy), fun _ h h' ↦ (h' h).elim⟩
        exact ⟨σ, hσ, h5, h4, a, ha, D, hD, h3, (hDm ξ).mpr (.inl rfl)⟩
    obtain ⟨m, hm, hb⟩ := exists_bound_fin ha
    obtain ⟨k, -, hmk, hkY, hkB⟩ := ho m hm
    obtain ⟨-, τ, hτ, hτo, b, hb', D, hD', h2, hkb⟩ := ZFSet.mem_sep.mp hkY
    obtain ⟨θ, hθ, h3, h4⟩ := hX.directed σ hσ τ ((hXH τ).mp hτ)
    have hθO := hX.subset θ hθ
    obtain ⟨b₁, hb₁, D₁, hD₁, h5, -⟩ := hs.exists_base (v := v) hθO
    have h3 := (hT.twist_iff hθO (hX.subset σ hσ)).mp h3
    have h4 := (hT.twist_iff hθO (hX.subset τ ((hXH τ).mp hτ))).mp h4
    rw [show base (aleph1In V) (codingSup V s) v σ = σ from ite_eq_left hσo] at h3
    rw [show base (aleph1In V) (codingSup V s) v τ = τ from ite_eq_left hτo] at h4
    have h3 := (hs.le_iff ha hE hb₁ hD₁ h5 h1).mp h3
    have h4 := (hs.le_iff hb' hD' hb₁ hD₁ h5 h2).mp h4
    by_cases hka : k ∈ a
    · exact ZFSet.mem_asymm hmk (hb k hka)
    · exact h3.2.2 k (h4.1 hkb) hka ξ hξE hkB
  · by_contra hξv
    refine hno fun m hm ↦ ?_
    obtain ⟨σ, hσ, hσo, a, ha, E, hE, h1, k, hka, hmk, hkB⟩ := hX.meets_dense (Φ := fun σ ↦
      Ok (aleph1In V) (codingSup V s) v σ ∧ ∃ a ∈ b3FinSubsetsIn V ZFSet.omega,
        ∃ E ∈ b3FinSubsetsIn V (aleph1In V), ZFSet.pair σ (ZFSet.pair a E) ∈ s ∧
          ∃ k ∈ a, m ∈ k ∧ ZFSet.pair ξ k ∈ B) (by
          have := trans hO hξ
          have := trans (omega_mem (M := N)) hm
          generalize b3FinSubsetsIn V ZFSet.omega = P, b3FinSubsetsIn V (aleph1In V) = Q at *
          tvdef [hOk]) fun η hη ↦ by
        obtain ⟨a, ha, E, hE, h1, h2⟩ := hs.exists_base (v := v) hη
        obtain ⟨k, hk, hmk, hkB, hkE⟩ := exists_new_number h hξ (Z := {y | y ∈ E})
          (finite_of_mem_fin hOV hE) (fun β hβ ↦ ⟨fin_subset hOV hE hβ, by
            rintro rfl
            exact hξv (h2 _ hβ)⟩) hm
        have hfin : (insert k {y | y ∈ a}).Finite := (finite_of_mem_fin hw ha).insert k
        obtain ⟨b, hb, hbm⟩ := exists_fin (M := V) hw hfin (by
          rintro y (rfl | hy)
          exacts [hk, fin_subset hw ha hy])
        obtain ⟨σ, hσ, h3, h4, h5⟩ := hext hη hb hE h2 fun a' ha' E' hE' h3 ↦ by
          obtain ⟨rfl, rfl⟩ := hs.unique h1 h3
          refine ⟨fun y hy ↦ (hbm y).mpr (.inr hy), fun _ h ↦ h, fun l hl hl' θ hθ ↦ ?_⟩
          rcases (hbm l).mp hl with rfl | hl
          exacts [hkE θ hθ, (hl' hl).elim]
        exact ⟨σ, hσ, h5, h4, b, hb, E, hE, h3, k, (hbm k).mpr (.inl rfl), hmk, hkB⟩
    have hk := fin_subset hw ha hka
    exact ⟨k, hk, hmk, ZFSet.mem_sep.mpr ⟨hk, σ, (hXH σ).mpr hσ, hσo, a, ha, E, hE, h1, hka⟩, hkB⟩

end IsCodingList

end TopologyByExample.IndependentSplitting
