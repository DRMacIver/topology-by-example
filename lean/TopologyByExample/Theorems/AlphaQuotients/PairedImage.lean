/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.LiftSequence

/-!
# Paired iterated limits and proper images

Choose a subsequence in each lifted row. Then choose a convergent
subsequence of the resulting row limits. Projecting back the paired
diagonal gives arbitrarily late pairs in the original matrix, enough
to repack a genuine paired diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {y : Y}

variable [T2Space X]

/-- Paired limits pass through a proper surjection with
first-countable fibres. No separation axiom is needed in the image. -/
theorem PairedLimits.proper_image (h : PairedLimits X) (hp : IsProperMap f)
    (hs : Surjective f) (hb : ∀ z, FirstCountableTopology (f ⁻¹' {z})) :
    PairedLimits Y := by
  intro z s w ht hw
  have load (v : ℕ → X) (y : Y) (hv : Tendsto (f ∘ v) atTop (𝓝 y)) :=
    Fibres.lift_sequence hp.isClosedMap (hp.isCompact_preimage isCompact_singleton) (hb y) hv
  choose u hu using fun i j ↦ hs (s i j)
  have hr (i) : Tendsto (f ∘ u i) atTop (𝓝 (w i)) := by
    rw [show f ∘ u i = s i from funext (hu i)]
    exact ht i
  choose a ha e he hu' using fun i ↦ load (u i) (w i) (hr i)
  obtain ⟨x, hx, k, hk, hx'⟩ := load a z (by rwa [show f ∘ a = w from funext ha])
  let b (i j : ℕ) := e (k i) (k i + 1 + j)
  let r (i j : ℕ) := u (k i) (b i j)
  have hr' (i) : Tendsto (r i) atTop (𝓝 ((a ∘ k) i)) :=
    (hu' (k i)).comp (tendsto_atTop_mono
      (show id ≤ (fun j : ℕ ↦ k i + 1 + j) from fun _ ↦ Nat.le_add_left _ _) tendsto_id)
  obtain ⟨t, hi, hc⟩ := h x r (a ∘ k) hr' hx'
  have ht' : Tendsto (f ∘ paired r t) atTop (𝓝 z) :=
    hx ▸ (hp.continuous.tendsto x).comp hc
  obtain ⟨v, hv, -, hv'⟩ := paired_of_selection (M := univ) (s := s) ht' fun n ↦ by
    let i := t (2 * n)
    let j := t (2 * n + 1)
    exact ⟨k i, trivial, b i j, trivial,
      (show n ≤ 2 * n by omega).trans ((hi.id_le _).trans (hk _)),
      (Nat.le_add_right _ _).trans (he _ _), (hu _ _).symm⟩
  exact ⟨v, hv, hv'⟩

private theorem paired_of_projection (hf : Continuous f) (hc : IsClosedMap f)
    (hk : IsCompact (f ⁻¹' {y})) (hb : FirstCountableTopology (f ⁻¹' {y}))
    {x : X} {s : ℕ → ℕ → X} {w : ℕ → X}
    (h : ∀ e : ℕ → ℕ, Tendsto e atTop atTop →
      ∀ r : ℕ → ℕ → Y, (∀ i, Tendsto (r i) atTop (𝓝 (f (w (e i))))) →
        ∃ t, StrictMono t ∧ Tendsto (paired r t) atTop (𝓝 y))
    (hx : f x = y)
    (hs : ∀ i, Tendsto (s i) atTop (𝓝 (w i))) (hw : Tendsto w atTop (𝓝 x)) :
    ∃ t, StrictMono t ∧ Tendsto (paired s t) atTop (𝓝 x) := by
  obtain ⟨V, hv, hm, hd, hV⟩ := Fibres.control hc hk hb hx
  choose e hle hmem using fun i ↦
    ((eventually_ge_atTop i).and (hw ((hv i).mem_nhds (hm i)))).exists
  choose g hg using fun i ↦ eventually_atTop.mp
    ((hs (e i)) ((hv i).mem_nhds (hmem i)))
  let b (i j : ℕ) := g i + e i + 1 + j
  let r (i j : ℕ) := s (e i) (b i j)
  have hr (i) : Tendsto (f ∘ r i) atTop (𝓝 (f (w (e i)))) := by
    have ht : Tendsto (b i) atTop atTop := tendsto_atTop_mono
      (show id ≤ b i from fun _ ↦ Nat.le_add_left _ _) tendsto_id
    exact (hf.tendsto _).comp ((hs _).comp ht)
  obtain ⟨t, hi, ht⟩ := h e (tendsto_atTop_mono hle tendsto_id) (fun i ↦ f ∘ r i) hr
  have hc' : Tendsto (paired r t) atTop (𝓝 x) := by
    refine hV _ ht fun n ↦ hd ((show n ≤ 2 * n by omega).trans (hi.id_le _)) ?_
    exact hg _ (b _ _) (by unfold b; omega)
  obtain ⟨v, hv', -, hl⟩ := paired_of_selection (M := univ) (s := s) hc' fun n ↦
    ⟨_, trivial, b (t (2 * n)) (t (2 * n + 1)), trivial,
      (show n ≤ 2 * n by omega).trans ((hi.id_le _).trans (hle _)),
      by unfold b; omega, rfl⟩
  exact ⟨v, hv', hl⟩

/-- A single point with a compact first-countable fibre tests any
iterated limit whose row limits are all in that fibre. -/
theorem paired_of_collapsed_limits (hf : Continuous f) (hc : IsClosedMap f)
    (hk : IsCompact (f ⁻¹' {y})) (hb : FirstCountableTopology (f ⁻¹' {y}))
    (h : Selects .four y) {x : X} {s : ℕ → ℕ → X} {w : ℕ → X}
    (hx : f x = y) (he : ∀ n, f (w n) = y)
    (hs : ∀ i, Tendsto (s i) atTop (𝓝 (w i))) (hw : Tendsto w atTop (𝓝 x)) :
    ∃ t, StrictMono t ∧ Tendsto (paired s t) atTop (𝓝 x) :=
  paired_of_projection hf hc hk hb (fun e _ r ht ↦
    four_iff_paired.mp h r fun i ↦ he (e i) ▸ ht i) hx hs hw

/-- For a proper map with first-countable fibres, paired selection
in the image lifts to the domain. -/
theorem PairedLimits.lift_proper (h : PairedLimits Y) (hp : IsProperMap f)
    (hb : ∀ z, FirstCountableTopology (f ⁻¹' {z})) : PairedLimits X := by
  intro x s w hs hw
  exact paired_of_projection hp.continuous hp.isClosedMap
    (hp.isCompact_preimage isCompact_singleton) (hb (f x))
    (fun e he r hr ↦ h (f x) r (f ∘ w ∘ e) hr ((hp.continuous.tendsto x).comp (hw.comp he)))
    rfl hs hw

/-- Paired limits are invariant under proper surjections
with first-countable fibres. -/
theorem pairedLimits_proper_iff (hp : IsProperMap f) (hs : Surjective f)
    (hb : ∀ z, FirstCountableTopology (f ⁻¹' {z})) :
    PairedLimits X ↔ PairedLimits Y :=
  ⟨fun h ↦ h.proper_image hp hs hb, fun h ↦ h.lift_proper hp hb⟩

end TopologyByExample.Alpha
