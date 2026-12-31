/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaInjection
public import TopologyByExample.Theorems.PairAlternativeAlpha
public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Theorems.BanachCK.Psi
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Convergence at infinity in a compactified Ψ-space

At infinity the tips may be kept without restriction. On the isolated
points convergence means finite intersection with every branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function OnePoint

namespace TopologyByExample.Alpha.Psi

open Orthogonal PsiSpace

variable {A : Set (Set ℕ)} {k : Kind}

/-- The isolated points of the compactification. -/
def ground (A : Set (Set ℕ)) (n : ℕ) : OnePoint (PsiSpace A) := ↑(nat n : PsiSpace A)

theorem injective (A : Set (Set ℕ)) : Injective (ground A) :=
  fun _ _ h ↦ nat.inj (coe_injective h)

/-- Meeting each basic branch only finitely often is the entire restriction
on a convergent set at infinity. -/
theorem converges (hA : IsAlmostDisjointFamily A) (S : Set (OnePoint (PsiSpace A))) :
    Converges ∞ S ↔ Avoids A (ground A ⁻¹' S) := by
  have : T2Space (PsiSpace A) := t2Space hA.finite_inter
  constructor
  · intro h a ha
    let b : A := ⟨a, ha⟩
    have hc := isCompact_basic b ∅
    have hf := h _ ((isOpen_compl_image_coe.mpr
      ⟨hc.isClosed, hc⟩).mem_nhds infty_notMem_image_coe)
    exact (hf.preimage (injective A).injOn).subset fun n hn ↦
      ⟨hn.1, fun e ↦ e (mem_image_of_mem _ (inl_mem_basic_iff.mpr ⟨hn.2, by simp⟩))⟩
  intro hs W hw
  obtain ⟨K, hk, hkw⟩ := hasBasis_nhds_infty.mem_iff.mp hw
  rw [← compl_image_coe] at hkw
  obtain ⟨F, hF, ht⟩ := compact_cover hk.2
  obtain ⟨N, hn⟩ := eventually_atTop.1 ht
  have hf := F.finite_toSet.biUnion (t := fun a ↦ (ground A ⁻¹' S) ∩ a.val)
    fun a _ ↦ hs _ a.property
  let tips (a : A) : OnePoint (PsiSpace A) := ↑(point a)
  refine ((F.finite_toSet.image tips).union
    (((finite_Iio N).union hf).image (ground A))).subset ?_
  rintro z ⟨hz, hwz⟩
  obtain ⟨p, hp, rfl⟩ := not_not.mp (mt (@hkw z) hwz)
  cases p with
  | point a => exact Or.inl ⟨a, hF a hp, rfl⟩
  | nat n =>
    refine Or.inr ⟨n, ?_, rfl⟩
    by_cases hl : n < N
    · exact Or.inl hl
    obtain ⟨a, ha, hna⟩ := hn n (le_of_not_gt hl) hp
    exact Or.inr (mem_iUnion₂.mpr ⟨a, ha, hz, hna⟩)

/-- Any topology on the integers encoding the same convergence test
at one point computes all five α-properties of this compactification. -/
theorem space_iff_selects (hA : IsAlmostDisjointFamily A) {t : TopologicalSpace ℕ} {x : ℕ}
    (h : ∀ T : Set ℕ, @Converges ℕ t x T ↔ Avoids A T) :
    Space k (OnePoint (PsiSpace A)) ↔ @Selects ℕ t k x := by
  have he : Selects k (∞ : OnePoint (PsiSpace A)) ↔ @Selects ℕ t k x :=
    @selects_iff _ _ _ t k _ _ _ (injective A) fun S ↦ (converges hA S).trans (h _).symm
  refine ⟨fun hp ↦ he.mp (hp.out ∞), fun hp ↦ ⟨?_⟩⟩
  intro z
  cases z with
  | infty => exact he.mpr hp
  | coe z =>
    apply selects_of_countable
    rw [nhds_coe_eq]
    infer_instance

/-- Equivalently, test the countable orthogonal-family topology at zero. -/
theorem space_iff (hA : IsAlmostDisjointFamily A) :
    Space k (OnePoint (PsiSpace A)) ↔ @Space k ℕ (topology A) := by
  let := topology A
  rw [space_iff_selects hA (converges_iff A)]
  refine ⟨fun h ↦ ⟨?_⟩, fun h ↦ h.out 0⟩
  intro z s hs hd
  by_cases hz : z = 0
  · subst z
    exact h s hs hd
  have ho : IsOpen {z} := fun hm ↦ (hz (Eq.symm hm)).elim
  exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton z))).elim

end TopologyByExample.Alpha.Psi
