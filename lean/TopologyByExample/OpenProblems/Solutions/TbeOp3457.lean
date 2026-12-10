/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.OpenProblems.Solutions.LSigmaGroup.Group

/-!
# If `C_p(X)` is of class `LΣ(≤ n)`, then `X` has a countable network

Let `X` be a Tychonoff space such that `C_p(X)` is an `LΣ(≤ n)`-space for some `n : ℕ`. Under
pointwise addition `C_p(X)` is a Hausdorff topological group (a subgroup of `ℝ ^ X`), so it has a
countable network `𝒩`. For `N ∈ 𝒩` let `P(N)` be the set of points `y` of `X` at which every
function of `N` exceeds `1 / 2`. Given `x` in an open set `U`, take a continuous `φ : X → ℝ` with
`φ x = 1` and `φ = 0` off `U`; a member `N` of `𝒩` with `φ ∈ N` inside the open set of functions
exceeding `1 / 2` at `x` gives `x ∈ P(N) ⊆ U`. So the sets `P(N)` form a countable network of `X`.

Source of the question: O. Okunev, `LΣ(κ)`-spaces, in Open Problems in Topology II (E. Pearl,
ed.), Elsevier 2007, Chapter 6, Problem 5, p. 48. The positive answer is given by Corollary 7 of
O. Okunev and A. Hernández Rendón, On `LΣ(n)`-spaces: `G_δ`-points and tightness, Topology Appl.
157 (2010) 1491–1494, which is stated for topological groups; the paper notes that it answers
both Problems 4 and 5. The passage from `C_p(X)` to `X`, not written out in the paper, is the
standard one given above. Their proof of the group case finds a `G_δ` point through a decomposition
of an `LΣ(≤ n)`-space into `n` pieces of countable pseudocharacter (their Theorem 3, by induction on
`n` using the intersections of pairs of values). A topological group with a `G_δ` point is
submetrizable; being Lindelöf, it then admits a continuous bijection onto a second-countable space,
and a theorem of Arhangel'skii on Lindelöf `Σ`-spaces gives the countable network.

The proof of the group case used here is different: the `G_δ` point comes from an induction on
the sizes of the traces of the values on closed `G_δ` sets, using countably many separating
continuous functions, and the countable network comes directly from a countable family of
translates that separates points. This
argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.GeneralAndOrdered

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3457

/-- If `X` is Tychonoff and `C_p(X)` is of class `LΣ(≤ n)` for some `n : ℕ`, then `X` has a
countable network. -/
theorem proved : LSigmaCpSpaceCountableNetwork := by
  intro X _ _ ⟨n, hn⟩
  let S : AddSubgroup (X → ℝ) :=
    { carrier := {f | Continuous f}
      add_mem' := fun ha hb => ha.add hb
      zero_mem' := continuous_const
      neg_mem' := fun ha => ha.neg }
  have hn' : IsLSigmaLeFin (Multiplicative S) n := hn
  have : T2Space (Multiplicative S) := (inferInstance : T2Space S)
  obtain ⟨𝒩, h𝒩c, h𝒩⟩ :=
    TopologyByExample.OpenProblems.Solutions.LSigmaGroup.exists_countable_network_of_group hn'
  let P : Set (Multiplicative S) → Set X :=
    fun N => {y | ∀ g ∈ N, 1 / 2 < (Multiplicative.toAdd g).val y}
  refine ⟨P '' 𝒩, h𝒩c.image _, ?_⟩
  intro U hU x hxU
  obtain ⟨f, hfc, hfx, hf1⟩ := CompletelyRegularSpace.completely_regular x Uᶜ
    hU.isClosed_compl (not_not.2 hxU)
  let φ : X → ℝ := fun y => 1 - (f y : ℝ)
  have hφc : Continuous φ := continuous_const.sub (continuous_subtypeVal.comp hfc)
  let φS : Multiplicative S := Multiplicative.ofAdd ⟨φ, hφc⟩
  have hO : IsOpen {g : Multiplicative S | 1 / 2 < (Multiplicative.toAdd g).val x} :=
    isOpen_lt continuous_const ((continuous_apply x).comp continuous_subtypeVal)
  obtain ⟨N, hN, hφN, hNO⟩ := h𝒩 _ hO φS (by simp [φS, φ, hfx]; norm_num)
  refine ⟨P N, mem_image_of_mem _ hN, fun g hg => hNO hg, fun y hy => ?_⟩
  by_contra hyU
  have h1 := hy φS hφN
  have h2 : (f y : ℝ) = 1 := by simpa using congrArg Subtype.val (hf1 hyU)
  simp only [φS, φ, toAdd_ofAdd, h2] at h1
  norm_num at h1

end TopologyByExample.OpenProblems.Solutions.TbeOp3457
