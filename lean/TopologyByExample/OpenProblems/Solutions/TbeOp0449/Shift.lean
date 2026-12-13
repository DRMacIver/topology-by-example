/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Space

/-!
# Shifts of the sheets give linear extension operators

If both offsets change by the same amount after shifting the sheets,
we can shift the free ultrafilters by this amount. Truncated subtraction
is continuous as well, since only eventual agreement of indices matters.
Precomposition with the retraction gives the required extension.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

open Filter TkachukCpVol4

namespace Sky

variable {d : Bool → R → R} {δ ε : Bool → ℕ}

private def push (τ : ℕ → ℕ) (h : Tendsto τ atTop atTop) (u : Free) : Free :=
  ⟨Ultrafilter.map τ u.val, by
    rw [Ultrafilter.coe_map]
    exact h.mono_left u.property⟩

private def remap (σ : Bool → ℕ → ℕ) (τ : ℕ → ℕ) (h : Tendsto τ atTop atTop) :
    Sky d δ → Sky d ε
  | node b n r => node b (σ b n) r
  | roof u r => roof (push τ h u) r

private theorem continuous_remap (σ : Bool → ℕ → ℕ) (τ : ℕ → ℕ)
    (h : Tendsto τ atTop atTop)
    (he : ∀ b, ∀ᶠ n in atTop, σ b (n + δ b) = τ n + ε b) :
    Continuous (remap (d := d) (δ := δ) (ε := ε) σ τ h) := by
  apply test_continuous
  intro f hf
  obtain ⟨hs, hr⟩ := good_iff.mpr hf
  refine Good.cont ⟨fun b n ↦ hs b (σ b n), ?_⟩
  intro b r u
  have hu := hr b r (push τ h u)
  change Tendsto _ ((Ultrafilter.map τ u.val : Ultrafilter ℕ) : Filter ℕ) _ at hu
  rw [Ultrafilter.coe_map, tendsto_map'_iff] at hu
  apply hu.congr'
  filter_upwards [(he b).filter_mono u.property] with n hn
  simp only [comp_apply, seq, remap, hn]

/-- An embedding with a continuous left inverse gives a pointwise continuous
linear extension by composition. -/
private theorem embedding_of_retraction {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] [T2Space Y] {i : X → Y} {p : Y → X}
    (hi : Continuous i) (hp : Continuous p) (hpi : LeftInverse p i) : HasLEmbedding X Y := by
  let φ (f : CpSpace X) : CpSpace Y := ⟨f.val ∘ p, f.property.comp hp⟩
  refine ⟨i, φ, hpi.isClosedEmbedding hp hi, ?_, ⟨fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩, ?_⟩
  · have hc : Continuous fun f : CpSpace X ↦ f.val := continuous_subtypeVal
    exact (continuous_pi fun y ↦ (continuous_apply (p y)).comp hc).subtype_mk
      (fun f ↦ f.property.comp hp)
  exact fun f x ↦ congrArg f.val (hpi x)

/-- An offset-compatible shift gives an l-embedding between the spaces. -/
theorem embedding (δ ε η : Bool → ℕ) (k : ℕ) (he : ∀ b, δ b + η b = k + ε b) :
    HasLEmbedding (Sky d δ) (Sky d ε) := by
  have hi := continuous_remap (d := d) (δ := δ) (ε := ε)
    (fun b n ↦ n + η b) (fun n ↦ n + k) (tendsto_add_atTop_nat k)
    (fun b ↦ Eventually.of_forall fun n ↦ by have := he b; omega)
  have hp := continuous_remap (d := d) (δ := ε) (ε := δ)
    (fun b n ↦ n - η b) (fun n ↦ n - k) (tendsto_sub_atTop_nat k)
    (fun b ↦ (eventually_ge_atTop k).mono fun n hn ↦ by have := he b; omega)
  apply embedding_of_retraction hi hp
  intro x
  cases x with
  | node b n r => simp [remap]
  | roof u r =>
    simp only [remap]
    apply congrArg (fun v ↦ roof v r)
    apply Subtype.ext
    apply Ultrafilter.coe_injective
    simp [push, comp_def]

end Sky

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
