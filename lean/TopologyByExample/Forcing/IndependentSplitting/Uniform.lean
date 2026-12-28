/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Nonprincipal ultrafilters of a transitive model

Every transitive model contains a nonprincipal ultrafilter on its natural numbers. It is the image
of a uniform ultrafilter on the countable ordinals: list different sets of natural numbers in
length `ω₁`, take their limit along the uniform ultrafilter, and assign to each index a number at
which its set differs from the limit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Hechler

/-- A nonprincipal ultrafilter on `ω` in the model. -/
structure IsUltrafilterIn (N : Set ZFSet.{u}) [TransitiveModel N] (U : ZFSet.{u}) : Prop where
  mem : U ∈ N
  often : ∀ A ∈ U, Often (· ∈ A)
  inter : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U
  upward : ∀ A ∈ U, ∀ B ∈ N, B ⊆ ZFSet.omega → A ⊆ B → B ∈ U
  ultra : ∀ A ∈ N, A ⊆ ZFSet.omega → A ∈ U ∨ ZFSet.omega \ A ∈ U

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- Every transitive model contains a nonprincipal ultrafilter. -/
theorem exists_isUltrafilterIn : ∃ U, IsUltrafilterIn N U := by
  have hw := omega_mem (M := N)
  have hO := aleph1In_mem (M := N)
  have hP := powersetIn_mem hw
  obtain ⟨V, hV, -⟩ := exists_isUniformUltrafilterIn
    (M := N) isCofinalAleph1In_aleph1In hO fun _ h ↦ h
  have hVN := hV.mem
  obtain ⟨f, hf, hff, hfi⟩ : HasInjectionIn N (aleph1In N) (powersetIn N ZFSet.omega) :=
    hasInjectionIn_aleph1_of_not_isCountableIn hP not_isCountableIn_powersetIn_omega
  have hfn := isFunction_of_isFunc hff
  have hfp {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ (apply f ξ) ∈ f :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hξ)
  let row (n : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun ξ ↦ ∃ y ∈ powersetIn N ZFSet.omega,
    ZFSet.pair ξ y ∈ f ∧ n ∈ y) (aleph1In N)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hrowm {n ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : ξ ∈ row n ↔ n ∈ apply f ξ := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, y, _, h1, h2⟩ ↦ ?_, fun h ↦ ⟨hξ, _,
      apply_mem_codomain hff hξ, hfp hξ, h⟩⟩
    rwa [apply_eq_of_mem hfn h1]
  have hrow {n : ZFSet.{u}} (hn : n ∈ N) : row n ∈ N := by
    refine sep_mem_of_definable ?_ hO
    generalize powersetIn N ZFSet.omega = P at *
    tvdef
  -- the limit of the listed sets
  let a : ZFSet.{u} := ZFSet.sep (fun n ↦ ∃ A ∈ V, ∀ ξ ∈ aleph1In N, ξ ∈ A ↔
    ∃ y ∈ powersetIn N ZFSet.omega, ZFSet.pair ξ y ∈ f ∧ n ∈ y) ZFSet.omega
  have ham {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : n ∈ a ↔ row n ∈ V := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, A, hA, h⟩ ↦ ?_, fun h ↦ ⟨hn, _, h, fun ξ hξ ↦
      ZFSet.mem_sep.trans (and_iff_right hξ)⟩⟩
    refine (ZFSet.ext fun ξ ↦ ⟨fun h1 ↦ ?_, fun h1 ↦ ?_⟩ : A = row n) ▸ hA
    · exact ZFSet.mem_sep.mpr ⟨hV.subset A hA h1, (h ξ (hV.subset A hA h1)).mp h1⟩
    · exact (h ξ (ZFSet.mem_sep.mp h1).1).mpr (ZFSet.mem_sep.mp h1).2
  have ha : a ∈ N := by
    refine sep_mem_of_definable ?_ hw
    generalize powersetIn N ZFSet.omega = P, aleph1In N = O at *
    tvdef
  have haw : a ⊆ ZFSet.omega := ZFSet.sep_subset
  -- the number of an index
  obtain ⟨t, ht, htf, htp⟩ := exists_selector_of_definable (M := N) hO hw
    (P := fun ξ n ↦ ∃ y ∈ powersetIn N ZFSet.omega, ZFSet.pair ξ y ∈ f ∧
      (¬(n ∈ y ↔ n ∈ a) ∨ y = a)) (by
        generalize powersetIn N ZFSet.omega = P, a = a at *
        tvdef) fun ξ hξ ↦ by
      by_cases h : apply f ξ = a
      · exact ⟨∅, ZFSet.omega_zero, _, apply_mem_codomain hff hξ, hfp hξ, .inr h⟩
      · obtain ⟨n, hn⟩ : ∃ n, ¬(n ∈ apply f ξ ↔ n ∈ a) := by
          by_contra! h1
          exact h (ZFSet.ext h1)
        have hs := ((mem_powersetIn hw).mp (apply_mem_codomain hff hξ)).2
        refine ⟨n, ?_, _, apply_mem_codomain hff hξ, hfp hξ, .inl hn⟩
        by_contra hnw
        exact hn (iff_of_false (fun h ↦ hnw (hs h)) fun h ↦ hnw (haw h))
  have htn := isFunction_of_isFunc htf
  have htp' {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) :
      ¬(apply t ξ ∈ apply f ξ ↔ apply t ξ ∈ a) ∨ apply f ξ = a := by
    obtain ⟨y, -, h1, h2⟩ := htp ξ hξ
    rwa [apply_eq_of_mem hfn h1]
  let pre (A : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun ξ ↦ ∃ n ∈ A, ZFSet.pair ξ n ∈ t)
    (aleph1In N)
  have hprem {A ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : ξ ∈ pre A ↔ apply t ξ ∈ A := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, n, hn, h⟩ ↦ ?_, fun h ↦ ⟨hξ, _, h,
      pair_apply_mem htn ((dom_eq_of_isFunc htf).symm ▸ hξ)⟩⟩
    rwa [apply_eq_of_mem htn h]
  have hpre {A : ZFSet.{u}} (hA : A ∈ N) : pre A ∈ N := by
    refine sep_mem_of_definable ?_ hO
    tvdef
  have hpres {A : ZFSet.{u}} : pre A ⊆ aleph1In N := ZFSet.sep_subset
  have hcompl {A : ZFSet.{u}} (hA : A ∈ V) (h : aleph1In N \ A ∈ V) : False := by
    obtain ⟨ξ, hξ, -⟩ := hV.unbounded _ (hV.inter _ hA _ h) ∅ h0
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hξ
    exact (ZFSet.mem_sdiff.mp h2).2 h1
  -- no number is assigned to almost all indices
  have hfib {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : pre {n} ∉ V := fun h ↦ by
    have hnN := trans hw hn
    have h1 : ∃ A ∈ V, ∀ ξ ∈ A, n ∈ apply f ξ ↔ n ∈ a := by
      rcases hV.ultra _ (hrow hnN) ZFSet.sep_subset with h1 | h1
      · exact ⟨_, h1, fun ξ hξ ↦ iff_of_true ((hrowm (ZFSet.mem_sep.mp hξ).1).mp hξ)
          ((ham hn).mpr h1)⟩
      · refine ⟨_, h1, fun ξ hξ ↦ ?_⟩
        obtain ⟨h2, h3⟩ := ZFSet.mem_sdiff.mp hξ
        exact iff_of_false (fun h ↦ h3 ((hrowm h2).mpr h)) fun h ↦ hcompl ((ham hn).mp h) h1
    obtain ⟨A, hA, h1⟩ := h1
    have h2 := hV.inter _ h _ hA
    have h3 {ξ : ZFSet.{u}} (hξ : ξ ∈ pre {n} ∩ A) : ξ ∈ aleph1In N ∧ apply f ξ = a := by
      obtain ⟨h4, h5⟩ := ZFSet.mem_inter.mp hξ
      have h6 := hpres h4
      have h7 := ZFSet.mem_singleton.mp ((hprem h6).mp h4)
      exact ⟨h6, (htp' h6).resolve_left fun h ↦ h (h7 ▸ h1 ξ h5)⟩
    obtain ⟨ξ, hξ, -⟩ := hV.unbounded _ h2 ∅ h0
    obtain ⟨η, hη, hξη⟩ := hV.unbounded _ h2 ξ (h3 hξ).1
    have h4 := hfp (h3 hη).1
    rw [(h3 hη).2, ← (h3 hξ).2] at h4
    obtain rfl := hfi ξ (h3 hξ).1 η (h3 hη).1 _ (apply_mem_codomain hff (h3 hξ).1)
      (hfp (h3 hξ).1) h4
    exact ZFSet.mem_irrefl _ hξη
  have hsdiff {A : ZFSet.{u}} (h : pre A ∈ V ∨ aleph1In N \ pre A ∈ V) (hA : A ∈ N) :
      pre A ∈ V ∨ pre (ZFSet.omega \ A) ∈ V := by
    refine h.imp_right fun h ↦ hV.upward _ h _ (hpre (sdiff_mem hw hA)) hpres fun ξ hξ ↦ ?_
    obtain ⟨h1, h2⟩ := ZFSet.mem_sdiff.mp hξ
    exact (hprem h1).mpr (ZFSet.mem_sdiff.mpr ⟨apply_mem_codomain htf h1, fun h ↦
      h2 ((hprem h1).mpr h)⟩)
  have hinter {A B : ZFSet.{u}} (hA : A ∈ N) (hB : B ∈ N) (h1 : pre A ∈ V) (h2 : pre B ∈ V) :
      pre (A ∩ B) ∈ V := by
    refine hV.upward _ (hV.inter _ h1 _ h2) _ (hpre (inter_mem hA hB)) hpres fun ξ hξ ↦ ?_
    obtain ⟨h3, h4⟩ := ZFSet.mem_inter.mp hξ
    have h5 := hpres h3
    exact (hprem h5).mpr (ZFSet.mem_inter.mpr ⟨(hprem h5).mp h3, (hprem h5).mp h4⟩)
  have htail (m : ℕ) : pre (ZFSet.omega \ zfNat m) ∈ V := by
    induction m with
    | zero =>
      have h1 := trans hw (zfNat_mem_omega 0)
      refine (hsdiff (hV.ultra _ (hpre h1) hpres) h1).resolve_left fun h ↦ ?_
      obtain ⟨ξ, hξ, -⟩ := hV.unbounded _ h ∅ h0
      exact ZFSet.notMem_empty _ ((hprem (hpres hξ)).mp hξ)
    | succ m ih =>
      have hm := zfNat_mem_omega.{u} m
      have hmN := trans hw hm
      have h1 := (hsdiff (hV.ultra _ (hpre (singleton_mem hmN)) hpres)
        (singleton_mem hmN)).resolve_left (hfib hm)
      have h2 := hinter (sdiff_mem hw hmN) (sdiff_mem hw (singleton_mem hmN)) ih h1
      refine hV.upward _ h2 _ (hpre (sdiff_mem hw (trans hw (zfNat_mem_omega _)))) hpres
        fun ξ hξ ↦ ?_
      have h3 := hpres hξ
      obtain ⟨h4, h5⟩ := ZFSet.mem_inter.mp ((hprem h3).mp hξ)
      obtain ⟨h6, h7⟩ := ZFSet.mem_sdiff.mp h4
      refine (hprem h3).mpr (ZFSet.mem_sdiff.mpr ⟨h6, fun h ↦ ?_⟩)
      rcases ZFSet.mem_insert_iff.mp h with h | h
      · exact (ZFSet.mem_sdiff.mp h5).2 (ZFSet.mem_singleton.mpr h)
      · exact h7 h
  let U : ZFSet.{u} := ZFSet.sep (fun A ↦ ∃ X ∈ V, ∀ ξ ∈ X, ∃ n ∈ A, ZFSet.pair ξ n ∈ t)
    (powersetIn N ZFSet.omega)
  have hU {A : ZFSet.{u}} : A ∈ U ↔ (A ∈ N ∧ A ⊆ ZFSet.omega) ∧ pre A ∈ V := by
    refine ZFSet.mem_sep.trans (and_congr (mem_powersetIn hw) Iff.rfl |>.trans
      (and_congr_right fun ⟨hA, _⟩ ↦ ⟨fun ⟨X, hX, h⟩ ↦ hV.upward X hX _ (hpre hA) hpres
        fun ξ hξ ↦ ZFSet.mem_sep.mpr ⟨hV.subset X hX hξ, h ξ hξ⟩, fun h ↦ ⟨_, h, fun ξ hξ ↦
          (ZFSet.mem_sep.mp hξ).2⟩⟩))
  refine ⟨U, sep_mem_of_definable (by tvdef) hP, fun A hA m hm ↦ ?_, fun A hA B hB ↦ ?_,
    fun A hA B hB hBw hAB ↦ ?_, fun A hA hAw ↦ ?_⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨⟨hAN, hAw⟩, h⟩ := hU.mp hA
    have h1 := htail (m + 1)
    obtain ⟨ξ, hξ, -⟩ := hV.unbounded _ (hV.inter _ h _ h1) ∅ h0
    obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp hξ
    have h4 := (hprem (hpres h2)).mp h2
    obtain ⟨h5, h6⟩ := ZFSet.mem_sdiff.mp ((hprem (hpres h2)).mp h3)
    obtain ⟨k, hk⟩ := mem_omega_iff.mp h5
    refine ⟨_, h5, ?_, h4⟩
    rw [hk] at h6 ⊢
    rw [zfNat_mem_iff] at h6 ⊢
    omega
  · obtain ⟨⟨h1, h2⟩, h3⟩ := hU.mp hA
    obtain ⟨⟨h4, -⟩, h5⟩ := hU.mp hB
    exact hU.mpr ⟨⟨inter_mem h1 h4, fun x hx ↦ h2 (ZFSet.mem_inter.mp hx).1⟩, hinter h1 h4 h3 h5⟩
  · obtain ⟨-, h3⟩ := hU.mp hA
    exact hU.mpr ⟨⟨hB, hBw⟩, hV.upward _ h3 _ (hpre hB) hpres fun ξ hξ ↦
      (hprem (hpres hξ)).mpr (hAB ((hprem (hpres hξ)).mp hξ))⟩
  · refine (hsdiff (hV.ultra _ (hpre hA) hpres) hA).imp (fun h ↦ hU.mpr ⟨⟨hA, hAw⟩, h⟩) fun h ↦
      hU.mpr ⟨⟨sdiff_mem hw hA, fun x hx ↦ (ZFSet.mem_sdiff.mp hx).1⟩, h⟩

/-- Every transitive model contains a nonprincipal ultrafilter whose members are subsets of `ω`. -/
theorem exists_isUltrafilterIn_subset : ∃ U ∈ N, U ⊆ powersetIn N ZFSet.omega ∧ ZFSet.omega ∈ U ∧
    (∀ A ∈ U, ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ m ∈ A) ∧
    (∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U) ∧
    ∀ A ∈ powersetIn N ZFSet.omega, A ∈ U ∨ ZFSet.omega \ A ∈ U := by
  have hw := omega_mem (M := N)
  have hP := powersetIn_mem hw
  obtain ⟨U, h⟩ := exists_isUltrafilterIn (N := N)
  have hm {A : ZFSet.{u}} : A ∈ U ∩ powersetIn N ZFSet.omega ↔
      A ∈ U ∧ A ∈ N ∧ A ⊆ ZFSet.omega := by
    rw [ZFSet.mem_inter, mem_powersetIn hw]
  refine ⟨U ∩ powersetIn N ZFSet.omega, inter_mem h.mem hP, fun A hA ↦ (ZFSet.mem_inter.mp hA).2,
    hm.mpr ⟨?_, hw, fun _ h ↦ h⟩, fun A hA ↦ h.often A (hm.mp hA).1, fun A hA B hB ↦ ?_,
    fun A hA ↦ ?_⟩
  · refine (h.ultra _ hw fun _ h ↦ h).resolve_right fun h0 ↦ ?_
    obtain ⟨j, -, -, hj⟩ := h.often _ h0 ∅ ZFSet.omega_zero
    exact (ZFSet.mem_sdiff.mp hj).2 (ZFSet.mem_sdiff.mp hj).1
  · have hA := hm.mp hA
    have hB := hm.mp hB
    exact hm.mpr ⟨h.inter A hA.1 B hB.1, inter_mem hA.2.1 hB.2.1,
      fun _ h ↦ hA.2.2 (ZFSet.mem_inter.mp h).1⟩
  · obtain ⟨hA, hA'⟩ := (mem_powersetIn hw).mp hA
    exact (h.ultra A hA hA').imp (fun h ↦ hm.mpr ⟨h, hA, hA'⟩) fun h ↦
      hm.mpr ⟨h, sdiff_mem hw hA, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩

/-- The set `ω` belongs to each ultrafilter of the model. -/
theorem IsUltrafilterIn.omega_mem' {U : ZFSet.{u}} (hU : IsUltrafilterIn N U) :
    ZFSet.omega ∈ U := by
  rcases hU.ultra _ omega_mem fun _ h ↦ h with h | h
  · exact h
  · obtain ⟨j, -, -, hj⟩ := hU.often _ h ∅ ZFSet.omega_zero
    exact ((ZFSet.mem_sdiff.mp hj).2 (ZFSet.mem_sdiff.mp hj).1).elim

/-- Finitely many members of an ultrafilter have a common subset in the ultrafilter. -/
theorem IsUltrafilterIn.exists_subset {U : ZFSet.{u}} (hU : IsUltrafilterIn N U) {ι : Type*}
    {S : Set ι} (hS : S.Finite) {Y : ι → ZFSet.{u}} (h : ∀ s ∈ S, Y s ∈ U) :
    ∃ X ∈ U, ∀ s ∈ S, X ⊆ Y s := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨_, hU.omega_mem', fun _ h ↦ h.elim⟩
  | @insert a S _ _ ih =>
    obtain ⟨X, hX, h1⟩ := ih fun s hs ↦ h s (.inr hs)
    refine ⟨_, hU.inter X hX _ (h a (.inl rfl)), fun s hs x hx ↦ ?_⟩
    obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp hx
    rcases hs with rfl | hs
    exacts [h3, h1 s hs h2]

end TopologyByExample.IndependentSplitting
