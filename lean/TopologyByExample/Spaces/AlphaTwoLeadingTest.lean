/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoLeadingTransfer
public import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Theorems.AlphaFrechet

/-!
# Testing α implications on dense sets in countable homogeneous spaces

For any premise allowing repeated points, we may restrict testing to
countable crowded zero-dimensional Fréchet–Urysohn paratopological
abelian groups. Even obtaining the conclusion on just one dense subset
of each such group suffices. Use a focused topology on the labels and
recover that entire label space from the dense set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample.Alpha

namespace Leading

variable {X : Type*} [TopologicalSpace X] {r : X}

/-- If the root is nonisolated, so is every group element. -/
theorem no_isolated [T1Space X] (hn : ¬IsOpen ({r} : Set X))
    (e : ℕ ≃ {x : X // x ≠ r}) : ¬HasIsolatedPoint (Group e) := by
  intro h
  obtain ⟨x, ho⟩ := h.exists_isOpen_singleton
  obtain ⟨U, hu, hsub⟩ := basic_inside (ho.mem_nhds (mem_singleton x))
  apply hn
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ rfl
  refine mem_of_superset hu fun y hy ↦ ?_
  by_contra hy'
  obtain ⟨n, hn⟩ := e.surjective ⟨y, hy'⟩
  obtain ⟨z, -, hz⟩ := dense_step dense_univ x n
  exact hz.ne (mem_singleton_iff.mp (hsub (.inr ⟨n, by rw [hn]; exact hy, hz⟩))).symm

/-- The positive cone and its negative meet only at zero. -/
theorem discontinuous_neg {e : ℕ ≃ {x : X // x ≠ r}} (h : ¬HasIsolatedPoint (Group e)) :
    ¬Continuous (fun x : Group e ↦ -x) := by
  intro hc
  apply h
  refine ⟨0, isOpen_iff_mem_nhds.mpr ?_⟩
  rintro _ rfl
  have hb : basic (0 : Group e) univ ∈ 𝓝 0 := basic_mem _ univ_mem
  have ht : Tendsto (fun x : Group e ↦ -x) (𝓝 0) (𝓝 0) := by
    simpa only [neg_zero] using hc.tendsto 0
  filter_upwards [hb, ht.eventually (eventually_mem_set.mpr hb)] with y hy hn
  rcases hy with hy | ⟨i, -, hi⟩
  · exact hy
  rcases hn with hn | ⟨j, -, hj⟩
  · exact neg_eq_zero.mp hn
  have hy' : Step y (0 : Group e) j := by simpa using hj.shift y
  exact ((hi.trans hy').ne rfl).elim

end Leading

/-- Testing a premise with unrestricted rows only requires one dense
subspace with the conclusion for each countable crowded zero-dimensional
Fréchet–Urysohn paratopological abelian group, even with inversion
required to be discontinuous. -/
theorem leading_test_iff {k l : Kind} (hk : k ≠ .half) :
    (∀ (X : Type) [TopologicalSpace X], Space k X → Space l X) ↔
    (∀ (Y : Type) [Countable Y] [AddCommGroup Y] [TopologicalSpace Y] [ContinuousAdd Y]
      [T1Space Y] [ZeroDimensionalSpace Y] [HomogeneousSpace Y] [FrechetUrysohnSpace Y],
      ¬HasIsolatedPoint Y → ¬Continuous (fun y : Y ↦ -y) → Space k Y →
        ∃ D : Set Y, Dense D ∧ Space l D) := by
  refine ⟨fun h Y _ _ _ _ _ _ _ _ _ _ hy ↦ ?_, fun h ↦ frechet_test_iff.mpr ?_⟩
  · have := h Y hy
    exact ⟨univ, dense_univ, of_embedding IsEmbedding.subtypeVal⟩
  intro X _ t _ _ hX
  refine ⟨fun x s hs hd ↦ ?_⟩
  let := focus x
  have := @focus_t2 X t x
  have := @focus_frechet X t x
  have hi : Infinite {y : X // y ≠ x} := by
    exact ((hs 0).2.1.sdiff (finite_singleton x) |>.mono
      (show s 0 \ {x} ⊆ {y : X | y ≠ x} from fun _ h ↦ h.2)).to_subtype
  let e := (nonempty_equiv_of_countable (α := ℕ) (β := {y : X // y ≠ x})).some
  have ho (y : X) (hy : y ≠ x) : IsOpen {y} := fun h ↦ (hy (Eq.symm h)).elim
  have hne : ¬IsOpen ({x} : Set X) := fun he ↦
    (hs 0).2.1 ((he rfl (s 0) (hs 0).2.2).of_sdiff (finite_singleton x))
  have hg := Leading.no_isolated hne e
  have := Leading.homogeneous e
  have := Leading.frechet (@focus_frechet X t x) e
  obtain ⟨D, hdD, hD⟩ := h (Leading.Group e) hg (Leading.discontinuous_neg hg)
    (Leading.lift hk (@focus_space X t k x hX) e)
  obtain ⟨f, hf⟩ := Leading.dense_embedding ho hdD
  have hc : Space l X := of_embedding hf
  obtain ⟨A, ha, hc, hi, ht, hl⟩ := hc.out x s (fun n ↦
    ⟨(hs n).1, (hs n).2.1, (@focus_iff X t x _).mpr (hs n).2.2⟩) hd
  exact ⟨A, ha, hc, hi, (@focus_iff X t x _).mp ht, hl⟩

end TopologyByExample.Alpha
