/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs

/-!
# Countable products of quasi-metrizable spaces

Truncate each coordinate distance at a positive height tending to zero, and
take their supremum. Controlling any positive tolerance now requires only
finitely many coordinates, while sufficiently small tolerances test each
fixed coordinate at full precision. Thus coordinatewise symmetric limits
give symmetric limits in the product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

variable {ι : Type*} {X : ι → Type*} [∀ i, TopologicalSpace (X i)]

namespace QuasiPi

variable (r : ι → ℕ) (q : ∀ i, CompatibleQuasiMetric (X i))

private noncomputable def cap (i : ι) : ℝ := 1 / (r i + 1 : ℝ)

private theorem cap_pos (i : ι) : 0 < cap r i := by
  unfold cap
  positivity

private theorem finite_caps (hr : Injective r) {ε : ℝ} (hε : 0 < ε) :
    {i | ε < cap r i}.Finite := by
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  refine ((finite_Iio N).preimage hr.injOn).subset fun i hi ↦ ?_
  change r i < N
  by_contra! h
  have he : cap r i ≤ 1 / (N + 1 : ℝ) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ h)
  exact (he.trans hN.le).not_gt hi

private noncomputable def d (x y : ∀ i, X i) : ℝ :=
  ⨆ i, min ((q i).d (x i) (y i)) (cap r i)

private theorem nonneg (x y : ∀ i, X i) : 0 ≤ d r q x y :=
  Real.iSup_nonneg fun i ↦ le_min ((q i).nonneg _ _) (cap_pos r i).le

private theorem coord (x y : ∀ i, X i) (i) :
    min ((q i).d (x i) (y i)) (cap r i) ≤ d r q x y := by
  refine le_ciSup (f := fun j ↦ min ((q j).d (x j) (y j)) (cap r j)) ?_ i
  refine ⟨1, ?_⟩
  rintro _ ⟨j, rfl⟩
  refine (min_le_right _ _).trans ?_
  exact (div_le_self zero_le_one (le_add_of_nonneg_left (Nat.cast_nonneg _)))

private theorem coord_lt {x y : ∀ i, X i} {i : ι} {ε : ℝ}
    (h : d r q x y < min ε (cap r i)) : (q i).d (x i) (y i) < ε := by
  rcases min_lt_iff.mp ((coord r q x y i).trans_lt h) with h' | h'
  · exact h'.trans_le (min_le_left _ _)
  · exact ((min_le_right _ _).not_gt h').elim

private theorem coord_zero {x y : ∀ i, X i} (i : ι) (h : d r q x y = 0) :
    (q i).d (x i) (y i) = 0 := by
  have hi := min_le_iff.mp ((coord r q x y i).trans h.le)
  exact (hi.resolve_right (cap_pos _ _).not_ge).antisymm ((q i).nonneg _ _)

private theorem triangle (x y z : ∀ i, X i) : d r q x z ≤ d r q x y + d r q y z := by
  refine Real.iSup_le (fun i ↦ ?_) (add_nonneg (nonneg _ _ _ _) (nonneg _ _ _ _))
  by_cases h : cap r i ≤ d r q x y + d r q y z
  · exact min_le_of_right_le h
  have h₁ := (le_add_of_nonneg_right (nonneg r q y z)).trans_lt (lt_of_not_ge h)
  have h₂ := (le_add_of_nonneg_left (nonneg r q x y)).trans_lt (lt_of_not_ge h)
  exact min_le_of_left_le (((q i).triangle _ _ _).trans (add_le_add
    ((min_le_iff.mp (coord r q x y i)).resolve_right h₁.not_ge)
    ((min_le_iff.mp (coord r q y z i)).resolve_right h₂.not_ge)))

private theorem eventually_lt (hr : Injective r) {α : Type*} {l : Filter α}
    {x y : α → ∀ i, X i}
    (h : ∀ i, ∀ ε : ℝ, 0 < ε → ∀ᶠ a in l, (q i).d (x a i) (y a i) < ε)
    {ε : ℝ} (hε : 0 < ε) : ∀ᶠ a in l, d r q (x a) (y a) < ε := by
  obtain ⟨δ, hδ, hs⟩ := exists_between hε
  have h' : ∀ᶠ a in l, ∀ i ∈ {i | δ < cap r i}, (q i).d (x a i) (y a i) < δ :=
    (eventually_all_finite (finite_caps r hr hδ)).2 fun i _ ↦ h i δ hδ
  filter_upwards [h'] with a ha
  refine lt_of_le_of_lt (Real.iSup_le (fun i ↦ ?_) hδ.le) hs
  by_cases hi : δ < cap r i
  · exact min_le_of_left_le (ha i hi).le
  · exact min_le_of_right_le (le_of_not_gt hi)

private theorem basis (hr : Injective r) (x : ∀ i, X i) :
    (𝓝 x).HasBasis (fun ε : ℝ ↦ 0 < ε) (fun ε ↦ {y | d r q x y < ε}) := by
  constructor
  intro s
  constructor
  · intro hs
    rw [nhds_pi, Filter.mem_pi'] at hs
    obtain ⟨I, t, ht, hsub⟩ := hs
    choose ε hε he using fun i ↦ ((q i).basis _).mem_iff.mp (ht i)
    have h : ∀ᶠ δ in 𝓝[>] (0 : ℝ), ∀ i ∈ I, δ < min (ε i) (cap r i) := by
      refine (eventually_all_finset I).2 fun i _ ↦ ?_
      exact mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds (lt_min (hε i) (cap_pos r i)))
    obtain ⟨δ, hδ, hd⟩ := (eventually_mem_nhdsWithin.and h).exists
    refine ⟨δ, hδ, fun y hy ↦ hsub (Set.mem_pi.2 fun i hi ↦ he i ?_)⟩
    exact coord_lt r q (lt_trans hy (hd i hi))
  · rintro ⟨ε, hε, hs⟩
    refine mem_of_superset (eventually_lt r q hr (x := fun _ ↦ x) (y := id) ?_ hε) hs
    intro i δ hδ
    exact (continuous_apply i).continuousAt.preimage_mem_nhds
      (((q i).basis _).mem_of_mem hδ)

private noncomputable def metric (hr : Injective r) :
    CompatibleQuasiMetric (∀ i, X i) where
  d := d r q
  nonneg := nonneg r q
  self x := by
    refine le_antisymm (Real.iSup_le (fun i ↦ ?_) le_rfl) (nonneg _ _ _ _)
    exact min_le_of_left_le ((q i).self _).le
  sep x y h k := funext fun i ↦
    (q i).sep _ _ (coord_zero r q i h) (coord_zero r q i k)
  triangle := triangle r q
  basis := basis r q hr

private theorem complete (hr : Injective r) (hq : ∀ i, (q i).SmythComplete) :
    (metric r q hr).SmythComplete := by
  intro u hu
  have hc (i) : (q i).ForwardCauchy (fun n ↦ u n i) := by
    intro ε hε
    obtain ⟨N, hN⟩ := hu _ (lt_min hε (cap_pos r i))
    exact ⟨N, fun n hn m hm ↦ coord_lt r q (hN n hn m hm)⟩
  choose x hx using fun i ↦ hq i _ (hc i)
  refine ⟨x, fun ε hε ↦ ?_⟩
  have hl := eventually_lt r q hr (l := atTop) (x := fun _ ↦ x) (y := u)
    (fun i δ hδ ↦ (hx i δ hδ).mono fun _ hn ↦ hn.1) hε
  have hr' := eventually_lt r q hr (l := atTop) (x := u) (y := fun _ ↦ x)
    (fun i δ hδ ↦ (hx i δ hδ).mono fun _ hn ↦ hn.2) hε
  exact hl.and hr'

end QuasiPi

variable [Countable ι]

/-- A countable product of quasi-metrizable spaces is quasi-metrizable. -/
theorem QuasiMetrizableSpace.pi (h : ∀ i, QuasiMetrizableSpace (X i)) :
    QuasiMetrizableSpace (∀ i, X i) := by
  obtain ⟨r, hr⟩ := exists_injective_nat ι
  exact ⟨QuasiPi.metric r (fun i ↦ Classical.choice (h i)) hr⟩

/-- A countable product of completely quasi-metrizable spaces is completely
quasi-metrizable. -/
theorem CompletelyQuasiMetrizableSpace.pi (h : ∀ i, CompletelyQuasiMetrizableSpace (X i)) :
    CompletelyQuasiMetrizableSpace (∀ i, X i) := by
  obtain ⟨r, hr⟩ := exists_injective_nat ι
  choose q hq using h
  exact ⟨_, QuasiPi.complete r q hr hq⟩

/-- A countable product of quasi-Polish spaces is quasi-Polish. -/
theorem QuasiPolishSpace.pi (h : ∀ i, QuasiPolishSpace (X i)) :
    QuasiPolishSpace (∀ i, X i) := by
  have : ∀ i, SecondCountableTopology (X i) := fun i ↦ (h i).1
  exact ⟨inferInstance, CompletelyQuasiMetrizableSpace.pi fun i ↦ (h i).2⟩

variable {Y : Type*} [TopologicalSpace Y]

/-- Quasi-metrizability passes to countable powers. -/
theorem QuasiMetrizableSpace.power (h : QuasiMetrizableSpace Y) :
    QuasiMetrizableSpace (ℕ → Y) :=
  QuasiMetrizableSpace.pi fun _ ↦ h

/-- Complete quasi-metrizability passes to countable powers. -/
theorem CompletelyQuasiMetrizableSpace.power (h : CompletelyQuasiMetrizableSpace Y) :
    CompletelyQuasiMetrizableSpace (ℕ → Y) :=
  CompletelyQuasiMetrizableSpace.pi fun _ ↦ h

/-- Quasi-Polishness passes to countable powers. -/
theorem QuasiPolishSpace.power (h : QuasiPolishSpace Y) :
    QuasiPolishSpace (ℕ → Y) :=
  QuasiPolishSpace.pi fun _ ↦ h

end TopologyByExample
