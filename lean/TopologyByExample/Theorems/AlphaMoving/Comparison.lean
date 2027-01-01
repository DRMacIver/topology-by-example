/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Quotients
public import TopologyByExample.Theorems.AlphaReplacement.Simulation
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Comparing image points with the same fibre

The convergence test for projected sequences depends only on the
fibre of the target point. Thus all levels except the half level
are identical for two closed surjections with that fibre. Collapsing
just that fibre gives the strongest test at the half level too.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

universe u

variable {X : Type u} {Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] {x : X} {y : Y} {z : Z} {f : X → Y} {g : X → Z} {k : Kind}

/-- Local simulation without injectivity preserves four of the five tests. -/
theorem Selects.of_sequences (h : Selects k (f x)) (hk : k ≠ .half)
    (he : ∀ a : ℕ → X, Tendsto a atTop (𝓝 x) ↔ Tendsto (f ∘ a) atTop (𝓝 (f x))) :
    Selects k x := by
  obtain ⟨t, ht, hp, -⟩ := h.realise
  refine Simulates.selects (fun _ _ ↦ ⟨f, fun a _ ↦ ?_⟩) hk hp
  rw [ht]
  exact he a

namespace Motion

/-- Projected convergence depends only on which open sets contain the fibre. -/
theorem tendsto_iff (hf : Continuous f) (hc : IsClosedMap f) {a : ℕ → X} :
    Tendsto (f ∘ a) atTop (𝓝 y) ↔
      ∀ U, IsOpen U → f ⁻¹' {y} ⊆ U → ∀ᶠ i in atTop, a i ∈ U := by
  constructor
  · intro h U hu hs
    have he : y ∉ f '' Uᶜ := by
      rintro ⟨p, hp, e⟩
      exact hp (hs e)
    filter_upwards [h.eventually ((hc _ hu.isClosed_compl).isOpen_compl.mem_nhds he)]
      with i hi
    exact by_contra fun hn ↦ hi ⟨a i, hn, rfl⟩
  intro h
  exact tendsto_nhds.mpr fun W hw hm ↦ h _ (hw.preimage hf)
    (preimage_mono (singleton_subset_iff.mpr hm))

/-- Choosing a section produces a map preserving and reflecting sequence
limits at the two image points. -/
theorem section_map (hf : Continuous f) (hc : IsClosedMap f)
    (hg : Continuous g) (hd : IsClosedMap g) (he : f ⁻¹' {y} = g ⁻¹' {z})
    {r : Y → X} (hr : RightInverse r f) (a : ℕ → Y) :
    Tendsto a atTop (𝓝 y) ↔ Tendsto ((g ∘ r) ∘ a) atTop (𝓝 z) := by
  have ht : f ∘ (r ∘ a) = a := funext fun _ ↦ hr _
  have h := tendsto_iff (a := r ∘ a) (y := y) hf hc
  rw [ht, he] at h
  exact h.trans (tendsto_iff hg hd).symm

/-- Identical fibres force the same local answer at every stable level. -/
theorem same_fibre (hk : k ≠ .half) (hf : Continuous f) (hc : IsClosedMap f)
    (hs : Surjective f) (hg : Continuous g) (hd : IsClosedMap g) (ht : Surjective g)
    (he : f ⁻¹' {y} = g ⁻¹' {z}) : Selects k y ↔ Selects k z := by
  obtain ⟨r, hr⟩ := hs.hasRightInverse
  obtain ⟨s, hs⟩ := ht.hasRightInverse
  have hy : (g ∘ r) y = z := he.subset (hr y)
  have hz : (f ∘ s) z = y := he.symm.subset (hs z)
  constructor
  · intro h
    apply Selects.of_sequences (f := f ∘ s) (hz ▸ h) hk
    rw [hz]
    exact section_map hg hd hf hc he.symm hs
  intro h
  apply Selects.of_sequences (f := g ∘ r) (hy ▸ h) hk
  rw [hy]
  exact section_map hf hc hg hd he hr

/-- The map from the image to the quotient by the fibre can be taken
injective. In this direction every level transfers. -/
theorem of_collapse (hf : Continuous f) (hc : IsClosedMap f) (hs : Surjective f)
    (hK : IsClosed (f ⁻¹' {y})) (hx : f x = y)
    (h : Selects k (Collapse.mk (f ⁻¹' {y}) x)) : Selects k y := by
  let K := f ⁻¹' {y}
  obtain ⟨r, hr⟩ := hs.hasRightInverse
  let j := Collapse.mk K ∘ r
  have hj : j y = Collapse.mk K x := Collapse.mk_eq_mk_of_mem (hr y) hx
  have hm : Matches y j := by
    refine ⟨fun a b e ↦ ?_, fun t ↦ ?_⟩
    · rcases Collapse.mk_eq_mk_iff.mp e with h | ⟨ha, hb⟩
      · exact hr.injective h
      exact ((hr a).symm.trans ha).trans ((hr b).symm.trans hb).symm
    rw [hj]
    exact (section_map hf hc Collapse.continuous_mk (Collapse.isClosedMap_mk hK)
      (collapse_fibre (K := K) hx).symm hr t).symm
  exact hm.selects (hj ▸ h)

end Motion

/-- The full proper image test reduces to one collapsed compact
first-countable subspace at a time, tested just at its image. -/
theorem properImages_iff [T2Space X] : ProperImages k X ↔
    ∀ (K : Set X), IsCompact K → FirstCountableTopology K →
      ∀ x ∈ K, Selects k (Collapse.mk K x) := by
  constructor
  · intro h K hk hb x _
    obtain ⟨hp, hf⟩ := proper_collapse hk hb
    exact (h _ _ ⟨hp, Collapse.surjective_mk, hf⟩).out _
  intro h Y _ f hp
  constructor
  intro y
  obtain ⟨x, hx⟩ := hp.onto y
  have hk := hp.proper.isCompact_preimage (isCompact_singleton (x := y))
  exact Motion.of_collapse hp.proper.continuous hp.proper.isClosedMap hp.onto
    hk.isClosed hx (h _ hk (hp.first _) x hx)

end TopologyByExample.Alpha
