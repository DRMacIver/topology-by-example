/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HomogeneousED.Frolik
public import Mathlib.Topology.NatEmbedding
public import Mathlib.Topology.Compactness.Compact

/-!
# Homogeneous extremally disconnected spaces have no infinite compact subsets

This file reduces Reznichenko's theorem (E. Reznichenko, *Homogeneous subspaces of products of
extremally disconnected spaces*, Topology Appl. 284 (2020), arXiv:1807.01549, Theorem 2 and
Corollary 4, read directly) to the existence of two Rudin–Keisler incomparable ultrafilters on `ℕ`.

Let `X` be a homogeneous regular Hausdorff extremally disconnected space with an infinite compact
subset `K`. Then `K` contains a discrete sequence `d`, which has a limit `x r ∈ K` along every
ultrafilter `r`. Given two ultrafilters `p` and `q`, homogeneity gives a homeomorphism `h` with
`h (x q) = x p`; then `d` converges to `x p` along `p` and the discrete sequence `h ∘ d` converges
to `x p` along `q`, so by Frolík's lemma (`frolik_comparable`) `p` and `q` are Rudin–Keisler
comparable. This follows the outline of Reznichenko's Proposition 1 and Theorem 2, specialised
to extremally disconnected spaces, with two departures: we apply Frolík's lemma directly in `X`
instead of passing, as in his Proposition 3, to the closure of a discrete sequence (a copy of
`βℕ`), and we work with regular rather than Tychonoff spaces (a regular extremally disconnected
space has a base of clopen sets, so nothing is lost).

## Main results

* `IsDiscreteSeq.exists_of_infinite`: an infinite subset of a Hausdorff space contains a discrete
  sequence.
* `rudinKeisler_comparable_of_infinite_compact`: in a homogeneous regular Hausdorff extremally
  disconnected space with an infinite compact subset, any two ultrafilters on `ℕ` are
  Rudin–Keisler comparable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.HomogeneousED

variable {X : Type*} [TopologicalSpace X]

/-- An infinite subset of a Hausdorff space contains (the range of) a discrete sequence. -/
theorem IsDiscreteSeq.exists_of_infinite [T2Space X] {K : Set X} (hK : K.Infinite) :
    ∃ d : ℕ → X, IsDiscreteSeq d ∧ ∀ n, d n ∈ K := by
  have : Infinite K := hK.to_subtype
  obtain ⟨U, hUi, hUo, hUd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint K
  choose y hy using fun n ↦ (hUi n).nonempty
  refine ⟨fun n ↦ (y n : X), fun n ↦ ?_, fun n ↦ (y n).property⟩
  obtain ⟨V, hVo, hVU⟩ := isOpen_induced_iff.1 (hUo n)
  have hyV : (y n : X) ∈ V := by
    have : y n ∈ Subtype.val ⁻¹' V := hVU ▸ hy n
    exact this
  refine ⟨V, hVo.mem_nhds hyV, fun m hm ↦ ?_⟩
  by_contra hmn
  have hmU : y m ∈ U n := hVU ▸ (show y m ∈ Subtype.val ⁻¹' V from hm)
  exact Set.disjoint_left.1 (hUd hmn) (hy m) hmU

/-- **Reznichenko's reduction.** In a homogeneous regular Hausdorff extremally disconnected space
with an infinite compact subset, any two ultrafilters on `ℕ` are comparable in the Rudin–Keisler
order. -/
theorem rudinKeisler_comparable_of_infinite_compact [T2Space X] [RegularSpace X]
    [ExtremallyDisconnected X] (hhom : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) {K : Set X}
    (hK : IsCompact K) (hKi : K.Infinite) (p q : Ultrafilter ℕ) :
    (∃ f : ℕ → ℕ, q.map f = p) ∨ ∃ g : ℕ → ℕ, p.map g = q := by
  obtain ⟨d, hd, hdK⟩ := IsDiscreteSeq.exists_of_infinite hKi
  have hlim : ∀ r : Ultrafilter ℕ, ∃ x, Tendsto d r (𝓝 x) := by
    intro r
    obtain ⟨x, -, hx⟩ := hK.ultrafilter_le_nhds (r.map d)
      (by rw [Ultrafilter.coe_map, le_principal_iff]; exact Filter.mem_map.2 (univ_mem' hdK))
    exact ⟨x, hx⟩
  obtain ⟨xp, hxp⟩ := hlim p
  obtain ⟨xq, hxq⟩ := hlim q
  obtain ⟨h, hh⟩ := hhom xq xp
  have hb : Tendsto (h ∘ d) q (𝓝 xp) := hh ▸ (h.continuous.tendsto xq).comp hxq
  exact frolik_comparable hd (hd.homeomorph h) hxp hb

/-- In a homogeneous regular Hausdorff extremally disconnected space, if there are two
Rudin–Keisler incomparable ultrafilters on `ℕ`, then every compact subset is finite. -/
theorem finite_of_isCompact_of_incomparable [T2Space X] [RegularSpace X]
    [ExtremallyDisconnected X] (hhom : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y)
    {p q : Ultrafilter ℕ} (hpq : ∀ f : ℕ → ℕ, p.map f ≠ q) (hqp : ∀ g : ℕ → ℕ, q.map g ≠ p)
    {K : Set X} (hK : IsCompact K) : K.Finite := by
  by_contra hKi
  rcases rudinKeisler_comparable_of_infinite_compact hhom hK hKi p q with ⟨f, hf⟩ | ⟨g, hg⟩
  · exact hqp f hf
  · exact hpq g hg

end TopologyByExample.OpenProblems.Solutions.HomogeneousED
