/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Constant
public import TopologyByExample.Theorems.AlphaMoving.Tails
public import TopologyByExample.Theorems.AlphaQuotients.FirstFibres

/-!
# Lifting uniform selections of rows

For an iterated limit over a proper map with first-countable fibres,
one preliminary cut in each row makes the final test for uniform
convergence depend only on the projection. This works for the
infinite-subrow and tail versions alike.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
  {f : X → Y} {x : X} {z : ℕ → X} {s : ℕ → ℕ → X}

/-- At each term of the convergent sequence we may be given an
arbitrary family of rows. One cut per row meets the relative
neighbourhood tests uniformly, even over this extra index. -/
theorem FirstFibres.trim_many {I : Type*} (h : FirstFibres f) {a : ℕ → I → ℕ → X}
    (hz : Tendsto z atTop (𝓝 x)) (hs : ∀ i n, Tendsto (a i n) atTop (𝓝 (z i))) :
    ∃ d : ℕ → I → ℕ, ∀ U ∈ 𝓝 x, ∃ W ∈ 𝓝 (f x), ∀ᶠ i in atTop,
      ∀ n, ∀ j ≥ d i n, f (a i n j) ∈ W → a i n j ∈ U := by
  obtain ⟨V, hv, hm, -, he⟩ := Fibres.control_basis h.proper.isClosedMap
    (h.proper.isCompact_preimage isCompact_singleton) (h.first (f x)) rfl
  let J (i : ℕ) := {k | k ≤ i ∧ z i ∈ V k}
  have hJ (i) : (J i).Finite := (finite_Iic i).subset fun _ hk ↦ hk.1
  have hV (i) : (⋂ k ∈ J i, V k) ∈ 𝓝 (z i) :=
    (biInter_mem (hJ i)).mpr fun k hk ↦ (hv k).mem_nhds hk.2
  choose d hd using fun i n ↦ eventually_atTop.mp ((hs i n).eventually (hV i))
  refine ⟨d, fun U hU ↦ ?_⟩
  obtain ⟨k, W, hW, hu⟩ := he _ hU
  refine ⟨W, hW, ?_⟩
  filter_upwards [eventually_ge_atTop k, hz.eventually ((hv k).mem_nhds (hm k))]
    with i hki hi n j hj h'
  exact hu ⟨mem_iInter₂.mp (hd i n j hj) k ⟨hki, hi⟩, h'⟩

/-- A single cut on each input row meets the countably many relative
neighbourhood tests uniformly in the row index. -/
theorem FirstFibres.trim (h : FirstFibres f)
    (hz : Tendsto z atTop (𝓝 x)) (hs : ∀ i, Tendsto (s i) atTop (𝓝 (z i))) :
    ∃ d : ℕ → ℕ, ∀ U ∈ 𝓝 x, ∃ W ∈ 𝓝 (f x), ∀ᶠ i in atTop,
      ∀ j ≥ d i, f (s i j) ∈ W → s i j ∈ U := by
  obtain ⟨d, hd⟩ := h.trim_many (a := fun i (_ : Unit) ↦ s i) hz (fun i _ ↦ hs i)
  refine ⟨fun i ↦ d i (), fun U hu ↦ ?_⟩
  obtain ⟨W, hw, he⟩ := hd U hu
  exact ⟨W, hw, he.mono fun _ hi ↦ hi ()⟩

/-- An infinite thinning in the projection lifts after further cuts. -/
theorem FirstFibres.thin (h : FirstFibres f)
    (hz : Tendsto z atTop (𝓝 x)) (hs : ∀ i, Tendsto (s i) atTop (𝓝 (z i)))
    (hp : ThinRows (f x) (fun i ↦ f ∘ s i)) : ThinRows x s := by
  obtain ⟨d, hd⟩ := h.trim hz hs
  obtain ⟨r, c, hr, hc, ht⟩ := hp
  refine ⟨r, fun i j ↦ c i (d (r i) + j), hr,
    fun i _ _ he ↦ hc i (Nat.add_lt_add_left he _), fun U hu ↦ ?_⟩
  obtain ⟨W, hw, he⟩ := hd U hu
  filter_upwards [hr.tendsto_atTop.eventually he, ht W hw] with i hi h' j
  exact hi _ ((Nat.le_add_right _ _).trans ((hc i).id_le _)) (h' _)

/-- Uniform tail selection in the projection lifts. -/
theorem FirstFibres.tails (h : FirstFibres f)
    (hz : Tendsto z atTop (𝓝 x)) (hs : ∀ i, Tendsto (s i) atTop (𝓝 (z i)))
    (hp : UniformTails (f x) (fun i ↦ f ∘ s i) univ) : UniformTails x s univ := by
  obtain ⟨d, hd⟩ := h.trim hz hs
  obtain ⟨c, hc⟩ := hp
  refine ⟨fun i ↦ max (d i) (c i), fun U hu ↦ ?_⟩
  obtain ⟨W, hw, he⟩ := hd U hu
  filter_upwards [he, hc W hw] with i hi h' _ j hj
  exact hi j ((le_max_left _ _).trans hj) (h' trivial j ((le_max_right _ _).trans hj))

/-- Lift a genuine subsequence from the image. -/
theorem FirstFibres.subsequence (h : FirstFibres f) {w : ℕ → X} {y : Y}
    (hw : Tendsto (f ∘ w) atTop (𝓝 y)) :
    ∃ x, f x = y ∧ ∃ r : ℕ → ℕ, StrictMono r ∧ Tendsto (w ∘ r) atTop (𝓝 x) := by
  obtain ⟨x, hx, r, hr, ht⟩ := Fibres.lift_sequence h.proper.isClosedMap
    (h.proper.isCompact_preimage isCompact_singleton) (h.first _) hw
  obtain ⟨a, ha, he⟩ := strictMono_subseq_of_tendsto_atTop
    (tendsto_atTop_mono (show id ≤ r from hr) tendsto_id)
  exact ⟨x, hx, r ∘ a, he, ht.comp ha.tendsto_atTop⟩

end TopologyByExample.Alpha
