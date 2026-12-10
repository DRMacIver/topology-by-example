/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp1979.Limits

/-!
# An orbit-space compactification that cannot be lifted

Problem TBE-OP-1979 (a question of L. G. Zambakhidze, Question 2.9 of M. Megrelishvili's chapter
of *Open Problems in Topology II*, 2007) asks whether, for a compact group `G` and a Tychonoff
`G`-space `X`, every compactification `B` of the orbit space `X/G` is the orbit space of some
`G`-compactification of `X` (an equivariant compact Hausdorff space containing `X` as a dense
subspace) over `X/G`. The answer is no, already for the two-element group acting freely. With a
countable set of rows `R`, an uncountable discrete set of columns `C` and `L = ℕ × S` for the
two-element group `S`, take `B = R* × C* × L*` (one-point compactifications) and let the orbit
space be the dense subspace made of the finite grid together with the row ends `(r, ∞, ∞)` and
column ends `(∞, c, ∞)`. Above each grid point the two sheets carry a row label and a column
label, twisted by the `S`-component of the level. In any equivariant compactification lying over
`B`, choosing a column outside countably many exceptions and then a suitable row produces four
distinct limits over the point `(r, c, ∞)`, which cannot form an orbit of a group of order two.
No published source recording this answer was found; not claimed as new.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1979

open Set Filter Topology TopologicalSpace Function

noncomputable section

open scoped OnePoint
open Opit2Ch38To55

private theorem common_column {P : ℕ → Col → Prop} (h : ∀ r, ∀ᶠ c in cofinite, P r c) :
    ∃ c, ∀ r, P r c := by
  classical
  by_contra! bad
  have hc (r : ℕ) : {c | ¬ P r c}.Countable := (h r).countable
  apply not_countable_univ (α := Col)
  apply (countable_iUnion hc).mono
  intro c _
  obtain ⟨r, hr⟩ := bad c
  exact mem_iUnion.mpr ⟨r, hr⟩

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]

private theorem separate (f : Sheet → Y) (hi : Injective f) :
    ∃ F : Sheet → Set Y, (∀ s, F s ∈ 𝓝 (f s) ∧ IsClosed (F s)) ∧
      Pairwise (fun s t ↦ Disjoint (F s) (F t)) := by
  have h : Pairwise (fun s t ↦ Disjoint (𝓝 (f s)) (𝓝 (f t))) :=
    fun _ _ ne ↦ disjoint_nhds_nhds.mpr (hi.ne ne)
  exact h.exists_mem_filter_basis_of_disjoint fun s ↦ closed_nhds_basis (f s)

private theorem limits_in_one_fiber (i : Total → Y) (hi : IsEmbedding i)
    (p : Y → Box) (hp : Continuous p) (he : ∀ x, p (i x) = base x.place) :
    ∃ f : Sheet × Sheet → Y, Injective f ∧ ∀ a b, p (f a) = p (f b) := by
  classical
  have inject_end (v : Place) : Injective (fun s ↦ i (⟨v, s⟩ : Total)) :=
    fun _ _ e ↦ congrArg Total.sheet (hi.injective e)
  choose R hR dR using fun r ↦ separate (fun s ↦ i ⟨.row r, s⟩) (inject_end (.row r))
  choose C hC dC using fun c ↦ separate (fun s ↦ i ⟨.col c, s⟩) (inject_end (.col c))
  have rows (r : ℕ) : ∀ᶠ c in cofinite, ∀ s t : Sheet,
      ∀ᶠ n in atTop, i (grid r c s t n) ∈ R r s := by
    apply eventually_all.mpr
    intro s
    apply eventually_all.mpr
    intro t
    exact Filter.Eventually.curry (((hi.continuous.tendsto _).comp (row_limit r s t)) (hR r s).1)
  have cols (c : Col) : ∀ᶠ r in (cofinite : Filter ℕ), ∀ s t : Sheet,
      ∀ᶠ n in atTop, i (grid r c s t n) ∈ C c t := by
    apply eventually_all.mpr
    intro s
    apply eventually_all.mpr
    intro t
    exact Filter.Eventually.curry (((hi.continuous.tendsto _).comp (col_limit c s t)) (hC c t).1)
  obtain ⟨c, hc⟩ := common_column rows
  obtain ⟨r, hr⟩ := (cols c).exists
  obtain ⟨u, hu⟩ := exists_ultrafilter_le (atTop : Filter ℕ)
  let seq (a : Sheet × Sheet) (n : ℕ) := i (grid r c a.1 a.2 n)
  let f (a : Sheet × Sheet) := (u.map (seq a)).lim
  have lims (a : Sheet × Sheet) : Tendsto (seq a) u (𝓝 (f a)) := (u.map (seq a)).le_nhds_lim
  have rowmem (a : Sheet × Sheet) : f a ∈ R r a.1 :=
    (hR r a.1).2.mem_of_tendsto (lims a) (hu (hc r a.1 a.2))
  have colmem (a : Sheet × Sheet) : f a ∈ C c a.2 :=
    (hC c a.2).2.mem_of_tendsto (lims a) (hu (hr a.1 a.2))
  refine ⟨f, ?_, ?_⟩
  · intro a b e
    apply Prod.ext
    · by_contra ne
      exact Set.disjoint_left.mp (dR r ne) (rowmem a) (e ▸ rowmem b)
    · by_contra ne
      exact Set.disjoint_left.mp (dC c ne) (colmem a) (e ▸ colmem b)
  · have down (a : Sheet × Sheet) : p (f a) = ((r : OnePoint ℕ), (c : OnePoint Col), ∞) := by
      apply tendsto_nhds_unique ((hp.tendsto _).comp (lims a))
      simpa only [Function.comp_def, seq, he] using (grid_limit r c a.1 a.2).mono_left hu
    exact fun a b ↦ (down a).trans (down b).symm

/-- A free action of a two-element compact group on a Tychonoff space has an orbit
compactification over which any compact Hausdorff extension has a fiber of size at least four. -/
theorem disproved : ¬ ZambakhidzeCompactGroupLiftOrbitCompactification := by
  intro h
  obtain ⟨Y, t, a, i, p, hK, hT, _, hi, _, _, hp, hOrbit, he⟩ := h Sheet Total Place Box
    act Total.place base inferInstance inferInstance inferInstance inferInstance action_spec.1
    place_quotient action_spec.2 inferInstance inferInstance base_embedding base_dense
  obtain ⟨f, hf, hsame⟩ := limits_in_one_fiber i hi p hp.continuous he
  choose g hg using fun x ↦ (hOrbit _ _).mp (hsame (1, 1) x)
  have hinj : Injective g := fun x y e ↦ hf ((hg x).symm.trans (e ▸ hg y))
  exact (by decide : ¬ Fintype.card (Sheet × Sheet) ≤ Fintype.card Sheet)
    (Fintype.card_le_of_injective _ hinj)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1979

