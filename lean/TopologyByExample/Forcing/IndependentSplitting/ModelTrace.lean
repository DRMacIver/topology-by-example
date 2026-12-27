/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.Covering
import TopologyByExample.Forcing.PPoint.Recursion

/-!
# Uncovered traces inside a transitive model

Let `M` be a transitive model. If no finite subset of `S` covers the countable ordinal `β` over
`F`, then `M` contains a trace which contains `β`, misses `F` and hits no member of `S`. It is
defined by recursion on the countable ordinals: a countable ordinal is put into the trace whenever
the part built so far allows this, which is expressed by finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set `A` looks on `K` like a trace which contains `β`, misses `F` and hits no member
of `S`. -/
private def Good (O e h F S β A K : ZFSet.{u}) : Prop :=
  A ⊆ K ∧ (β ∈ K → β ∈ A) ∧ (∀ γ ∈ K, HitsAt ZFSet.omega O e h K A γ → γ ∈ A) ∧
    (∀ η ∈ A, η ∉ F) ∧ ∀ γ ∈ K, γ ∈ S → ¬ HitsAt ZFSet.omega O e h K A γ

variable {O e h F S β A K L : ZFSet.{u}}

private theorem HitsAt.up (hh : HitsAt ZFSet.omega O e h L (ZFSet.sep (· ∈ L) A) β) (hL : L ⊆ K) :
    HitsAt ZFSet.omega O e h K A β := by
  obtain ⟨η, hη, h1, n, hn, h2, h3, h4⟩ := hh
  refine ⟨η, (ZFSet.mem_sep.mp hη).1, h1, n, hn, h2, h3, fun ζ hζ hζβ m hm hp ↦ ?_⟩
  obtain ⟨h5, h6⟩ := h4 ζ hζ hζβ m hm hp
  exact ⟨hL h5, fun h ↦ h6 (ZFSet.mem_sep.mpr ⟨h, h5⟩)⟩

private theorem Good.restrict (hg : Good O e h F S β A K) (hL : L ⊆ K) :
    Good O e h F S β (ZFSet.sep (· ∈ L) A) L := by
  obtain ⟨-, h2, h3, h4, h5⟩ := hg
  exact ⟨fun x hx ↦ (ZFSet.mem_sep.mp hx).2, fun h ↦ ZFSet.mem_sep.mpr ⟨h2 (hL h), h⟩,
    fun γ hγ hh ↦ ZFSet.mem_sep.mpr ⟨h3 γ (hL hγ) (hh.up hL), hγ⟩,
    fun η hη ↦ h4 η (ZFSet.mem_sep.mp hη).1, fun γ hγ hS hh ↦ h5 γ (hL hγ) hS (hh.up hL)⟩

/-- A set which contains exactly those ordinals that are allowed by its earlier part looks
everywhere like a suitable trace. -/
private theorem agree {W : Set ZFSet.{u}}
    (h0 : ∀ K ∈ finSubsetsIn M (aleph1In M), ∃ A ∈ finSubsetsIn M (aleph1In M),
      Good (aleph1In M) e h F S β A K)
    (hW : ∀ x ∈ aleph1In M, x ∈ W ↔ ∀ K ∈ finSubsetsIn M (aleph1In M),
      ∃ A ∈ finSubsetsIn M (aleph1In M), Good (aleph1In M) e h F S β A K ∧
        (∀ y ∈ K, y ∈ x → (y ∈ A ↔ y ∈ W)) ∧ (x ∈ K → x ∈ A)) (α : ZFSet.{u})
    (hα : α ⊆ aleph1In M) : ∀ K ∈ finSubsetsIn M (aleph1In M),
      ∃ A ∈ finSubsetsIn M (aleph1In M), Good (aleph1In M) e h F S β A K ∧
        ∀ y ∈ K, y ∈ α → (y ∈ A ↔ y ∈ W) := by
  have hO := aleph1In_mem (M := M)
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro K hK
    have hKf := finite_of_mem_finSubsetsIn hO hK
    by_cases hne : {y | y ∈ K ∧ y ∈ α}.Nonempty
    swap
    · obtain ⟨A, hA, hg⟩ := h0 K hK
      exact ⟨A, hA, hg, fun y h1 h2 ↦ (hne ⟨y, h1, h2⟩).elim⟩
    obtain ⟨x, ⟨hxK, hxα⟩, hmax⟩ := Set.exists_max_image {y | y ∈ K ∧ y ∈ α} ZFSet.rank
      (hKf.subset fun y hy ↦ hy.1) hne
    have hx1 := hα hxα
    have hle {y : ZFSet.{u}} (hy : y ∈ K) (hyα : y ∈ α) : y ∈ x ∨ y = x := by
      rcases lt_trichotomy_aleph1 (hα hyα) hx1 with h | h | h
      · exact .inl h
      · exact .inr h
      · exact ((hmax y ⟨hy, hyα⟩).not_gt (ZFSet.rank_lt_of_mem h)).elim
    by_cases hxW : x ∈ W
    · obtain ⟨A, hA, hg, h1, h2⟩ := (hW x hx1).mp hxW K hK
      refine ⟨A, hA, hg, fun y hy hyα ↦ ?_⟩
      rcases hle hy hyα with h | rfl
      exacts [h1 y hy h, iff_of_true (h2 hy) hxW]
    · have hn := mt (hW x hx1).mpr hxW
      push Not at hn
      obtain ⟨L, hL, hn⟩ := hn
      obtain ⟨A, hA, hg, h1⟩ := ih x hxα (fun y hy ↦ mem_aleph1_trans hy hx1) _
        (union_mem_finSubsetsIn hO hK hL)
      have hKs : K ⊆ K ∪ L := fun y hy ↦ ZFSet.mem_union.mpr (.inl hy)
      have hLs : L ⊆ K ∪ L := fun y hy ↦ ZFSet.mem_union.mpr (.inr hy)
      obtain ⟨hxL, hxA⟩ := hn _ (fin_sep hO hA (· ∈ L)) (hg.restrict hLs) fun y hy hyx ↦
        (ZFSet.mem_sep.trans (and_iff_left hy)).trans (h1 y (hLs hy) hyx)
      refine ⟨_, fin_sep hO hA (· ∈ K), hg.restrict hKs, fun y hy hyα ↦ ?_⟩
      refine (ZFSet.mem_sep.trans (and_iff_left hy)).trans ?_
      rcases hle hy hyα with h | rfl
      exacts [h1 y (hKs hy) h, iff_of_false (fun h ↦ hxA (ZFSet.mem_sep.mpr ⟨h, hxL⟩)) hxW]

/-- If no finite subset of `S` covers `β` over `F`, then some trace in the model contains `β`,
misses `F` and hits no member of `S`. -/
theorem exists_trace (hi : IsIndexing (aleph1In M) e) (he : e ∈ M) (hh : h ∈ M) (hF : F ∈ M)
    (hS : S ∈ M) (hS1 : S ⊆ aleph1In M) (hβ : β ∈ aleph1In M)
    (hn : ¬ ∃ T ∈ finSubsetsIn M (aleph1In M), T ⊆ S ∧ CovIn M (aleph1In M) e h F T β) :
    ∃ W ∈ M, W ⊆ aleph1In M ∧ Trace (aleph1In M) e h {x | x ∈ W} ∧ β ∈ W ∧ (∀ η ∈ F, η ∉ W) ∧
      ∀ γ ∈ S, ¬ Strikes e h {x | x ∈ W} γ := by
  have hO := aleph1In_mem (M := M)
  have hFM := finSubsetsIn_mem hO
  have hβM := trans hO hβ
  have hon {K A γ : ZFSet.{u}} (hγ : γ ∈ aleph1In M) := hitsAt_iff (h := h) (K := K) (A := A) hi hγ
  have hno : ¬ CoversBy (aleph1In M) e h F S β := fun hc ↦ by
    obtain ⟨T, h1, h2, h3⟩ := exists_finite_of_covers hi hO hS1 hβ hc
    exact hn ⟨T, h1, h2, (covIn_iff hi hO (subset_of_mem_finSubsetsIn hO h1) hβ).mpr h3⟩
  simp only [CoversBy, Covers, not_forall, not_or, not_exists, not_and] at hno
  obtain ⟨W₀, hW₀, hβ₀, hF₀, hS₀⟩ := hno
  have h0 (K : ZFSet.{u}) (hK : K ∈ finSubsetsIn M (aleph1In M)) :
      ∃ A ∈ finSubsetsIn M (aleph1In M), Good (aleph1In M) e h F S β A K := by
    have hKs := subset_of_mem_finSubsetsIn hO hK
    have hst {γ : ZFSet.{u}} (hγ : γ ∈ K) (hh : HitsAt ZFSet.omega (aleph1In M) e h K
        (ZFSet.sep (· ∈ W₀) K) γ) : Strikes e h W₀ γ := by
      have h1 := (hon (hKs hγ)).mp hh
      have h2 : {x | x ∈ ZFSet.sep (· ∈ W₀) K} = W₀ ∩ {x | x ∈ K} :=
        Set.ext fun x ↦ ZFSet.mem_sep.trans and_comm
      rw [h2] at h1
      exact h1.hits hW₀.subset
    exact ⟨_, fin_sep hO hK (· ∈ W₀), ZFSet.sep_subset, fun h ↦ ZFSet.mem_sep.mpr ⟨h, hβ₀⟩,
      fun γ hγ hh ↦ ZFSet.mem_sep.mpr ⟨hγ, hW₀.mem_of_hits γ (hKs hγ) (hst hγ hh)⟩,
      fun η hη hηF ↦ hF₀ η hηF (ZFSet.mem_sep.mp hη).2, fun γ hγ hγS hh ↦ hS₀ γ hγS (hst hγ hh)⟩
  -- the recursion
  let o : ZFSet.{u} := {∅}
  have h0M := empty_mem M
  have hoM : o ∈ M := singleton_mem h0M
  have ho0 : o ≠ ∅ := fun he ↦ by
    have h1 : (∅ : ZFSet.{u}) ∈ o := ZFSet.mem_singleton.mpr rfl
    exact ZFSet.notMem_empty _ (he ▸ h1)
  let C (α t : ZFSet.{u}) : Prop := ∀ K ∈ finSubsetsIn M (aleph1In M),
    ∃ A ∈ finSubsetsIn M (aleph1In M), Good (aleph1In M) e h F S β A K ∧
      (∀ y ∈ K, y ∈ α → (y ∈ A ↔ ZFSet.pair y o ∈ t)) ∧ (α ∈ K → α ∈ A)
  have hC : Definable2 M C := by
    unfold C Good HitsAt
    tvdef
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable (M := M) (A := aleph1In M)
    (B := {∅, o}) (b := ∅) (R := fun α t y ↦ (y = o ∧ C α t) ∨ (y = ∅ ∧ ¬ C α t)) hO
    isOrdinal_aleph1In (insert_mem h0M (singleton_mem hoM)) (ZFSet.mem_pair.mpr (.inl rfl))
    (by tvdef [hC])
  have hTi {x : ZFSet.{u}} (hx : x ∈ aleph1In M) : ZFSet.pair x o ∈ T ↔ apply T x = o :=
    ⟨apply_eq_of_mem (isFunction_of_isFunc hTf), fun h ↦ h ▸
      pair_apply_mem (isFunction_of_isFunc hTf) ((dom_eq_of_isFunc hTf).symm ▸ hx)⟩
  let W := ZFSet.sep (fun x ↦ ZFSet.pair x o ∈ T) (aleph1In M)
  have hWM : W ∈ M := sep_mem_of_definable (by tvdef) hO
  have hWm {x : ZFSet.{u}} (hx : x ∈ aleph1In M) : x ∈ W ↔ ZFSet.pair x o ∈ T :=
    ZFSet.mem_sep.trans (and_iff_right hx)
  have hW (x : ZFSet.{u}) (hx : x ∈ aleph1In M) :
      x ∈ {x | x ∈ W} ↔ ∀ K ∈ finSubsetsIn M (aleph1In M),
        ∃ A ∈ finSubsetsIn M (aleph1In M), Good (aleph1In M) e h F S β A K ∧
          (∀ y ∈ K, y ∈ x → (y ∈ A ↔ y ∈ {x | x ∈ W})) ∧ (x ∈ K → x ∈ A) := by
    have h1 : C x (restrict T x) ↔ ∀ K ∈ finSubsetsIn M (aleph1In M),
        ∃ A ∈ finSubsetsIn M (aleph1In M), Good (aleph1In M) e h F S β A K ∧
          (∀ y ∈ K, y ∈ x → (y ∈ A ↔ y ∈ {x | x ∈ W})) ∧ (x ∈ K → x ∈ A) := by
      refine forall₂_congr fun K hK ↦ exists_congr fun A ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_left' (forall₂_congr fun y hy ↦
          imp_congr_right fun hyx ↦ iff_congr Iff.rfl ?_)
      exact (pair_mem_restrict.trans (and_iff_left hyx)).trans
        (hWm (subset_of_mem_finSubsetsIn hO hK hy)).symm
    rw [← h1]
    refine (hWm hx).trans ((hTi hx).trans ?_)
    have h2 := hTs x hx (by
      by_cases hc : C x (restrict T x)
      · exact ⟨o, ZFSet.mem_pair.mpr (.inr rfl), .inl ⟨rfl, hc⟩⟩
      · exact ⟨∅, ZFSet.mem_pair.mpr (.inl rfl), .inr ⟨rfl, hc⟩⟩)
    rcases h2 with ⟨h2, h3⟩ | ⟨h2, h3⟩
    · exact iff_of_true h2 h3
    · exact iff_of_false (fun h ↦ ho0 (h.symm.trans h2)) h3
  have hag := agree h0 hW (aleph1In M) fun _ h ↦ h
  have hstr {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In M) (hs : Strikes e h {x | x ∈ W} γ) :
      ∃ K A, Good (aleph1In M) e h F S β A K ∧ γ ∈ K ∧ (γ ∈ A ↔ γ ∈ W) ∧
        HitsAt ZFSet.omega (aleph1In M) e h K A γ := by
    obtain ⟨η, hη, hηγ, h1, h2⟩ := hs
    obtain ⟨K, hK, hKm⟩ :=
      exists_mem_finSubsetsIn hO (((hi.finite_lt hγ (idx e γ η)).insert η).insert γ)
      fun x hx ↦ by
        rcases hx with rfl | rfl | hx
        exacts [hγ, mem_aleph1_trans hηγ hγ, mem_aleph1_trans hx.1 hγ]
    obtain ⟨A, hA, hg, hAW⟩ := hag K hK
    have hγK := (hKm γ).mpr (.inl rfl)
    have hηK := (hKm η).mpr (.inr (.inl rfl))
    refine ⟨K, A, hg, hγK, hAW γ hγK hγ, (hon hγ).mpr ⟨η, ?_, hηγ, h1, fun ζ hζ hζγ hlt ↦ ?_⟩⟩
    · exact (hAW η hηK (mem_aleph1_trans hηγ hγ)).mpr hη
    · have hζK := (hKm ζ).mpr (.inr (.inr ⟨hζγ, hlt⟩))
      exact ⟨hζK, fun h ↦ (h2 ζ ((hAW ζ hζK hζ).mp h) hζγ).not_gt hlt⟩
  refine ⟨W, hWM, ZFSet.sep_subset, ⟨fun x hx ↦ (ZFSet.mem_sep.mp hx).1, fun γ hγ hs ↦ ?_⟩, ?_,
    fun η hηF hηW ↦ ?_, fun γ hγ hs ↦ ?_⟩
  · obtain ⟨K, A, hg, hγK, hA, hh⟩ := hstr hγ hs
    exact hA.mp (hg.2.2.1 γ hγK hh)
  · obtain ⟨A, -, hg, hA⟩ := hag _ (singleton_mem_finSubsetsIn hO hβ)
    have h1 := ZFSet.mem_singleton.mpr (rfl : β = β)
    exact (hA β h1 hβ).mp (hg.2.1 h1)
  · have hη := (ZFSet.mem_sep.mp hηW).1
    obtain ⟨A, -, hg, hA⟩ := hag _ (singleton_mem_finSubsetsIn hO hη)
    exact hg.2.2.2.1 η ((hA η (ZFSet.mem_singleton.mpr rfl) hη).mpr hηW) hηF
  · obtain ⟨K, A, hg, hγK, -, hh⟩ := hstr (hS1 hγ) hs
    exact hg.2.2.2.2 γ hγK hγ hh

end TopologyByExample.IndependentSplitting
