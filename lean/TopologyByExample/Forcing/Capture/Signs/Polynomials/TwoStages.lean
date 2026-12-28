/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Canonical

/-!
# Comparing direct and successive polynomial projections

At each intermediate point the first projection can use a different
list of representatives. A direct monomial of significant size must
agree there with a term on that list. Its coefficient is still large
enough for the second projection to provide a fixed finite list of
candidate representatives. This avoids any uniformity requirement on
the lists used by the first projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter Topology

variable {α β ι κ μ ν L : Type*}

/-- Coefficientwise limits through two stages and through their composite. -/
structure TwoStages (H : Filter α) (D : Filter β) (E : β → Filter α)
    (σ : α → Finset κ → Finset ι) (τ : β → α → Finset μ → Finset ι)
    (ξ : β → Finset ν → Finset μ)
    (F : α → Series ι) (G : Series κ) (J : β → Series μ) (K : Series ν) : Prop where
  /-- An assertion true eventually for the direct filter remains so successively. -/
  lift : ∀ p : α → Prop, (∀ᶠ y in H, p y) → ∀ᶠ x in D, ∀ᶠ y in E x, p y
  /-- The direct projection. -/
  direct : Projects H σ F G
  /-- The first projection at the relevant intermediate points. -/
  inner : ∀ᶠ x in D, Projects (E x) (τ x) F (J x)
  /-- The second projection. -/
  outer : Projects D ξ J K

namespace TwoStages

variable {H : Filter α} {D : Filter β} {E : β → Filter α}
  {σ : α → Finset κ → Finset ι} {τ : β → α → Finset μ → Finset ι}
  {ξ : β → Finset ν → Finset μ}
  {F : α → Series ι} {G : Series κ} {J : β → Series μ} {K : Series ν}
  {u : κ ↪ L} {v : ν ↪ L}
  [D.NeBot] [∀ x, (E x).NeBot]
  (h : TwoStages H D E σ τ ξ F G J K)
  (he : ∀ m n, ∀ᶠ x in D, ∀ᶠ y in E x, σ y m = τ x y (ξ x n) ↔ m.map u = n.map v)

include h he

/-- Equal output monomials have equal coefficients. -/
theorem coeff {m : Finset κ} {n : Finset ν} (hm : m.map u = n.map v) : G m = K n := by
  suffices ht : Tendsto (fun x ↦ J x (ξ x n)) D (𝓝 (G m)) from
    tendsto_nhds_unique ht (h.outer n)
  rw [(closed_nhds_basis _).tendsto_right_iff]
  intro s hs
  have hx := h.lift (fun y ↦ F y (σ y m) ∈ s) (h.direct m hs.1)
  filter_upwards [h.inner, hx, he m n] with x hp hf ht
  apply hs.2.mem_of_tendsto (hp (ξ x n))
  filter_upwards [hf, ht] with y hy hy'
  exact (hy'.mpr hm) ▸ hy

/-- A nonzero coefficient on the successive projection is represented
on the direct projection. -/
theorem right (ht : Tight H σ F) (n : Finset ν) (hn : K n ≠ 0) :
    ∃ m, Finset.map u m = n.map v := by
  obtain ⟨ε, hε, hs⟩ := h.outer.significant hn
  obtain ⟨s, ht⟩ := ht _ hε
  have hh := s.finite_toSet.eventually_all.mpr fun m _ ↦ he m n
  obtain ⟨x, ⟨⟨hp, hx⟩, hb⟩, hc⟩ := (((h.inner.and hs).and (h.lift _ ht)).and hh).exists
  have hm := s.finite_toSet.eventually_all.mpr fun m h ↦ hc m h
  have hv := (hp (ξ x n)).abs.eventually_const_lt hx
  obtain ⟨y, ⟨hy, ha⟩, he⟩ := ((hb.and hv).and hm).exists
  obtain ⟨m, hmem, heq⟩ := hy _ ha.le
  exact ⟨_, (he _ hmem).mp heq⟩

variable (hi : ∀ᶠ x in D, Tight (E x) (τ x) F) (ho : Tight D ξ J)
  (hd : ∀ m, ∀ᶠ x in D, ∀ l,
    (∀ᶠ y in E x, σ y m = τ x y l) ∨ ∀ᶠ y in E x, σ y m ≠ τ x y l)

include hi ho hd

/-- Every significant direct monomial is represented after the two steps.
Only the comparison with each intermediate representative must be decided. -/
theorem left (m : Finset κ) (hm : G m ≠ 0) : ∃ n, m.map u = Finset.map v n := by
  obtain ⟨ε, hε, hs⟩ := h.direct.significant hm
  obtain ⟨s, ht⟩ := ho _ hε
  have hh := s.finite_toSet.eventually_all.mpr fun n _ ↦ he m n
  obtain ⟨x, ⟨⟨⟨⟨hp, hu⟩, hv⟩, hx⟩, hb⟩, hc⟩ :=
    (((((h.inner.and hi).and (hd m)).and ht).and (h.lift _ hs)).and hh).exists
  obtain ⟨l, hl⟩ := hu.represents (a := fun y ↦ σ y m) hε (hb.mono fun _ h ↦ h.le) hv
  have hJ : ε ≤ |J x l| := by
    apply ge_of_tendsto (hp l).abs
    filter_upwards [hl, hb] with y hy he
    exact hy ▸ he.le
  obtain ⟨n, hn, he⟩ := hx l hJ
  obtain ⟨y, hy, he'⟩ := (hl.and (hc n hn)).exists
  exact ⟨_, he'.mp (by rw [he]; exact hy)⟩

/-- A change of representatives between steps leaves the polynomial on
its actual labels unchanged. -/
theorem canonical (ht : Tight H σ F) : carry u G = carry v K :=
  carry_ext (fun _ _ ↦ h.coeff he) (h.left he hi ho hd) (h.right he ht)

end TwoStages

end TopologyByExample.Forcing.CaptureSmall.Walsh
