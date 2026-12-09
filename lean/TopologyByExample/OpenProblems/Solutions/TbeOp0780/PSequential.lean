/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0780.RudinKeisler
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Countably tight spaces of size at most `𝔠` are `p`-sequential for some `p ∈ ω*`

Let `X` be a countably tight space with at most `𝔠` points. Each pair `(s, x)` of a sequence
`s : ℕ → X` and a point `x` in the closure of its range is witnessed by an ultrafilter `q` on `ℕ`
along which `s` converges to `x`. There are at most `𝔠` such pairs, so all these ultrafilters,
together with one free ultrafilter, are Rudin–Keisler below a single ultrafilter `p`, which is then
free. A set closed under `p`-limits is closed under `q`-limits for every `q` below `p`, hence
contains the closure of each of its countable subsets, hence is closed by countable tightness.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0780

open TopologyByExample.SetTheory TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-- An ultrafilter on `ℕ` with a free image is free. -/
theorem isFreeUltrafilter_of_map {p : Ultrafilter ℕ} {f : ℕ → ℕ}
    (h : IsFreeUltrafilter (p.map f)) : IsFreeUltrafilter p := by
  rcases Ultrafilter.le_cofinite_or_eq_pure p with hp | ⟨n, rfl⟩
  · exact hp
  · exfalso
    have hmem : ({f n}ᶜ : Set ℕ) ∈ (Filter.cofinite : Filter ℕ) := by
      simp [Filter.mem_cofinite]
    have := h hmem
    rw [Ultrafilter.map_pure, Ultrafilter.mem_coe, Ultrafilter.mem_pure] at this
    exact this rfl

/-- A free ultrafilter on `ℕ`. -/
theorem exists_isFreeUltrafilter : ∃ q : Ultrafilter ℕ, IsFreeUltrafilter q :=
  ⟨Ultrafilter.of Filter.cofinite, Ultrafilter.of_le _⟩

/-- **`p`-sequentiality from a cardinality bound.** A countably tight space with at most `𝔠`
points is `p`-sequential for some free ultrafilter `p` on `ℕ`. -/
theorem exists_isPSequential_of_mk_le_continuum (X : Type) [TopologicalSpace X]
    [CountablyTightSpace X] (hX : #X ≤ 𝔠) : ∃ p : BetaNatRemainder, IsPSequential p X := by
  classical
  let J : Type := {sx : (ℕ → X) × X // sx.2 ∈ closure (range sx.1)}
  have hneBot : ∀ j : J, (comap j.val.1 (𝓝 j.val.2)).NeBot := fun j ↦
    comap_neBot_iff.2 fun t ht ↦ by
      obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff_nhds.1 j.property t ht
      exact ⟨n, hy⟩
  obtain ⟨q₀, hq₀⟩ := exists_isFreeUltrafilter
  let q : Option J → Ultrafilter ℕ := fun o ↦ match o with
    | none => q₀
    | some j => @Ultrafilter.of _ (comap j.val.1 (𝓝 j.val.2)) (hneBot j)
  have hJ : #(Option J) ≤ 𝔠 := by
    rw [mk_option]
    have h1 : #J ≤ #((ℕ → X) × X) := mk_subtype_le _
    have h2 : #((ℕ → X) × X) ≤ 𝔠 := by
      rw [mk_prod, lift_id, lift_id, mk_pi, prod_const, lift_id, mk_nat, lift_aleph0]
      calc #X ^ ℵ₀ * #X ≤ 𝔠 ^ ℵ₀ * 𝔠 := mul_le_mul' (power_le_power_right hX) hX
        _ = 𝔠 := by rw [continuum_power_aleph0, continuum_mul_self]
    calc #J + 1 ≤ 𝔠 + 𝔠 := add_le_add (h1.trans h2) (one_le_aleph0.trans aleph0_le_continuum)
      _ = 𝔠 := continuum_add_self
  obtain ⟨p, hp⟩ := exists_rudinKeisler_upper_bound hJ q
  obtain ⟨f₀, hf₀⟩ := hp none
  have hpfree : IsFreeUltrafilter p := isFreeUltrafilter_of_map (f := f₀) (by rw [hf₀]; exact hq₀)
  refine ⟨⟨p, hpfree⟩, fun F hF ↦ ?_⟩
  rw [← closure_subset_iff_isClosed]
  intro x hx
  obtain ⟨C, hCF, hCc, hxC⟩ := CountablyTightSpace.out F x hx
  have hCne : C.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    simp [h] at hxC
  obtain ⟨s, rfl⟩ := hCc.exists_eq_range hCne
  let j : J := ⟨(s, x), hxC⟩
  obtain ⟨f, hf⟩ := hp (some j)
  have hq : Tendsto s (q (some j) : Filter ℕ) (𝓝 x) :=
    tendsto_iff_comap.2 (@Ultrafilter.of_le _ _ (hneBot j))
  rw [← hf, Ultrafilter.coe_map] at hq
  exact hF (s ∘ f) x (fun n ↦ hCF ⟨f n, rfl⟩) (tendsto_map'_iff.1 hq)

end TopologyByExample.OpenProblems.Solutions.TbeOp0780
