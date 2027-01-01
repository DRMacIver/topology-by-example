/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiForward
public import TopologyByExample.Theorems.QuasiScott
public import TopologyByExample.Theorems.SparseTwin047
public import Mathlib.Topology.NoetherianSpace

/-!
# Quasi-metrics on Alexandrov and Noetherian spaces

The zero-one distance from the specialisation order is compatible on a
Kolmogorov Alexandrov space. It is Smyth complete on a d-space, since
increasing tails stabilise. For a Noetherian sober space we obtain
completeness of every compatible quasi-metric by choosing a minimal closed
set visited arbitrarily late by a forward Cauchy sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

section Alexandrov

variable [AlexandrovDiscrete X]

private theorem principal_open (x : X) : IsOpen (saturation {x}) :=
  isOpen_sInter fun _ h ↦ h.1

/-- On an Alexandrov space a convergent strategy makes increasing chains
eventually constant up to topological indistinguishability. -/
theorem ConvergentlyStronglyChoquetSpace.dSpace_of_alexandrov [T0Space X]
    (h : ConvergentlyStronglyChoquetSpace X) : DSpace X := by
  apply alexandrov_dSpace_iff_noStrictAscChain.mpr
  rintro ⟨u, hu⟩
  obtain ⟨x, hx, hle⟩ := h.chains u fun n ↦ by
    rw [(principal_open _).interior_eq, saturation_singleton_eq]
    exact (hu n).1
  obtain ⟨_, hy, ⟨k, rfl⟩⟩ := mem_closure_iff.mp hx _ (principal_open x)
    (mem_saturation_singleton _)
  rw [saturation_singleton_eq] at hy
  exact (hu k).2 ((hu k).1.antisymm ((hle _).trans hy))

open Classical in
private noncomputable def zeroOne [T0Space X] : CompatibleQuasiMetric X where
  d x y := if SpecLE x y then 0 else 1
  nonneg _ _ := by split <;> simp
  self x := ite_eq_left (specLE_refl x)
  sep x y h k := by
    simp only [ite_eq_left_iff, one_ne_zero, imp_false, not_not] at h k
    exact h.antisymm k
  triangle x y z := by
    by_cases h : SpecLE x y
    · by_cases k : SpecLE y z
      · simp [h, k, h.trans k]
      · split <;> simp
    · split <;> split <;> simp
  basis x := by
    constructor
    intro U
    constructor
    · intro hU
      refine ⟨1, zero_lt_one, fun y hy ↦ ?_⟩
      have hxy : SpecLE x y := by
        by_contra h
        simp [h] at hy
      exact mem_of_mem_nhds ((specLE_iff_specializes.mp hxy) hU)
    · rintro ⟨ε, hε, he⟩
      refine mem_of_superset ((principal_open x).mem_nhds (mem_saturation_singleton _))
        fun y hy ↦ he ?_
      rw [saturation_singleton_eq] at hy
      exact lt_of_eq_of_lt (ite_eq_left (show SpecLE x y from hy)) hε

/-- The directed zero-one distance generates the Alexandrov topology. -/
theorem QuasiMetrizableSpace.of_alexandrov [T0Space X] : QuasiMetrizableSpace X :=
  ⟨zeroOne⟩

/-- An increasing tail has a supremum in its closure. Its least open
neighbourhood meets the tail, so the supremum is attained. -/
theorem CompletelyQuasiMetrizableSpace.of_alexandrov [DSpace X] :
    CompletelyQuasiMetrizableSpace X := by
  classical
  have : T0Space X := DSpace.t0
  refine ⟨zeroOne, fun u hu ↦ ?_⟩
  obtain ⟨N, hN⟩ := hu 1 zero_lt_one
  have mono (i : ℕ) (hi : N ≤ i) (j : ℕ) (hj : i ≤ j) : SpecLE (u i) (u j) := by
    by_contra h
    have h₁ := hN i hi j hj
    simp [zeroOne, h] at h₁
  let D := u '' Ici N
  have hd : DirectedOn SpecLE D := by
    rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩
    exact ⟨u (max i j), ⟨_, mem_Ici.mpr (le_max_of_le_left (mem_Ici.mp hi)), rfl⟩,
      mono i hi _ (le_max_left _ _),
      mono j hj _ (le_max_right _ _)⟩
  obtain ⟨x, hsup, hx⟩ := DSpace.exists_lub_and_mem_closure D ⟨u N, N, mem_Ici.mpr le_rfl, rfl⟩ hd
  obtain ⟨_, hy, ⟨k, hk, rfl⟩⟩ := mem_closure_iff.mp hx _ (principal_open x)
    (mem_saturation_singleton _)
  rw [saturation_singleton_eq] at hy
  refine ⟨x, fun ε hε ↦ ?_⟩
  filter_upwards [eventually_ge_atTop k] with i hi
  have he : x = u i := ((show SpecLE x (u k) from hy).trans (mono k hk i hi)).antisymm
    (hsup.1 _ ⟨i, mem_Ici.mpr (le_trans (mem_Ici.mp hk) hi), rfl⟩)
  rw [he, CompatibleQuasiMetric.self]
  exact ⟨hε, hε⟩

end Alexandrov

section Noetherian

variable [NoetherianSpace X] [QuasiSober X]

/-- A minimal closed set visited frequently by a net is irreducible.
The net therefore visits each neighbourhood of its generic point frequently
within the closure of that point. -/
theorem frequently_specializes {ι : Type*} {l : Filter ι} [l.NeBot] (u : ι → X) :
    ∃ x : X, ∀ U ∈ 𝓝 x, ∃ᶠ i in l, u i ∈ U ∧ x ⤳ u i := by
  let S : Set (Closeds X) := {C | ∃ᶠ i in l, u i ∈ C}
  have hS : S.Nonempty := ⟨⊤, (Eventually.of_forall fun _ ↦ mem_univ _).frequently⟩
  obtain ⟨F, hF, hm⟩ := (inferInstance : WellFoundedLT (Closeds X)).exists_minimal S hS
  have hf : ∃ᶠ i in l, u i ∈ F := hF
  have opens (U : Set X) (ho : IsOpen U) (hu : ((F : Set X) ∩ U).Nonempty) :
      ∀ᶠ i in l, u i ∈ F → u i ∈ U := by
    let G : Closeds X := ⟨(F : Set X) ∩ Uᶜ, F.isClosed.inter ho.isClosed_compl⟩
    have hg : G ∉ S := by
      obtain ⟨x, hx, hx'⟩ := hu
      exact fun h ↦ (show x ∈ (G : Set X) from hm h (show G ≤ F from inter_subset_left) hx).2 hx'
    have ha : ∀ᶠ i in l, u i ∉ G := not_frequently.mp hg
    exact ha.mono fun i hi hx ↦ Classical.byContradiction fun h ↦ hi ⟨hx, h⟩
  have hirr : IsIrreducible (F : Set X) := by
    obtain ⟨i, hi⟩ := hf.exists
    refine ⟨⟨u i, hi⟩, fun U V ho hp hu hv ↦ ?_⟩
    obtain ⟨j, hj, h₁, h₂⟩ :=
      (hf.and_eventually ((opens U ho hu).and (opens V hp hv))).exists
    exact ⟨u j, hj, h₁ hj, h₂ hj⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr F.isClosed
  refine ⟨x, fun U hu ↦ ?_⟩
  have hi := opens (interior U) isOpen_interior ⟨x, hx.mem, mem_interior_iff_mem_nhds.mpr hu⟩
  exact (hf.and_eventually hi).mono fun _ h ↦
    ⟨interior_subset (h.2 h.1), hx.specializes h.1⟩

/-- Every compatible quasi-metric on a Noetherian quasi-sober space is
Smyth complete. -/
theorem CompatibleQuasiMetric.smythComplete_of_noetherian (q : CompatibleQuasiMetric X) :
    q.SmythComplete := by
  intro u hu
  obtain ⟨x, hx⟩ := frequently_specializes (l := atTop) u
  refine ⟨x, fun ε hε ↦ ?_⟩
  obtain ⟨N, hN⟩ := hu _ (half_pos hε)
  have h := hx _ ((q.basis _).mem_of_mem (half_pos hε))
  obtain ⟨i, ⟨hi, _⟩, hiN⟩ := (h.and_eventually (eventually_ge_atTop N)).exists
  filter_upwards [eventually_ge_atTop i] with j hj
  obtain ⟨k, ⟨_, hk⟩, hkj⟩ := (h.and_eventually (eventually_ge_atTop j)).exists
  constructor
  · exact lt_of_le_of_lt (q.triangle _ _ _)
      (lt_of_lt_of_eq (add_lt_add (show q.d x (u i) < ε / 2 from hi)
        (hN i hiN j hj)) (add_halves _))
  · have hle := q.triangle (u j) (u k) x
    rw [(q.zero_iff _ _).mpr hk, add_zero] at hle
    exact hle.trans_lt ((hN j (hiN.trans hj) k hkj).trans (half_lt_self hε))

/-- The compatibility witness itself is complete under these two hypotheses. -/
theorem QuasiMetrizableSpace.complete_of_noetherian (h : QuasiMetrizableSpace X) :
    CompletelyQuasiMetrizableSpace X :=
  h.elim fun q ↦ ⟨q, q.smythComplete_of_noetherian⟩

end Noetherian

end TopologyByExample
