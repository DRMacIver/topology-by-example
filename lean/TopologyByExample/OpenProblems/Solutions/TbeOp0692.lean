/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Solutions.TbeOp0692.Cube
public import TopologyByExample.OpenProblems.Solutions.TbeOp0692.Hedgehog
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Two obstructions to embedding metric spaces in finite-dimensional groups

The covering-dimension version of Mishchenko's problem (TBE-OP-0692) fails for a
completely metrizable hedgehog with continuum many spines. For the closed embedding
question of Dikranjan and Shakhmatov (TBE-OP-2454) countably many spines suffice.
Both counterexamples use the dimension bound one. Both embeddings would provide
maps of arbitrarily high-dimensional cubes separating the images of opposite faces.

J. Kulesza, *Spaces which do not embed in topological groups of the same dimension*,
Topology Appl. 50 (1993), 139–145, proved the obstruction for the hedgehog with ℵ₁
spines. This attribution is based on the abstract and the discussion after Remark 1.6
in T. Banakh and L. Zdomskyy, *Closed locally path-connected subspaces of
finite-dimensional groups are locally compact*. We did not consult Kulesza's full
proof. The countable closed-embedding example is Corollary 1.4 of Banakh and Zdomskyy.
Here we specialize the product construction of their Key Lemma 1.1 (§3) and
Dimension Lemma 2.1 to maps of finite cubes.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0692

variable {G : Type} [TopologicalSpace G]

/-- In the uncountable case pull the parametrized subset back to the hedgehog.
A subspace of the parameter space is still separable, so it misses a punctured spine.
In the closed case the pullback is compact and must miss a point on each positive level. -/
private theorem misses_embedded_level {ι X : Type} [DecidableEq ι] [Zero ι] [Infinite ι]
    [TopologicalSpace X] [SecondCountableTopology X] [CompactSpace X]
    {f : Hedgehog ι → G} (hf : IsEmbedding f) (h : Uncountable ι ∨ IsClosedEmbedding f)
    (g : X → G) (hg : Continuous g) (u : I) (hu : u ≠ 0) :
    ∃ i, f (spine i u) ∉ range g := by
  rcases h with hi | hc
  · let D := g ⁻¹' range f
    have hpre (x : D) : ∃ y, f y = g x := x.property
    choose p hp using hpre
    have hpc : Continuous p := by
      rw [hf.continuous_iff, show f ∘ p = g ∘ Subtype.val from funext hp]
      exact hg.comp continuous_subtypeVal
    obtain ⟨i, hi⟩ := misses_spine p hpc
    refine ⟨i, ?_⟩
    rintro ⟨x, hx⟩
    let z : D := ⟨x, spine i u, hx.symm⟩
    exact hi u hu ⟨z, hf.injective ((hp z).trans hx)⟩
  · exact misses_level (hc.isCompact_preimage (isCompact_range hg)) u hu

variable [Group G] [IsTopologicalGroup G] [T2Space G]

private abbrev Box (d : ℕ) := Fin d → I

/-- Compactness of the faces makes separation uniform under small, independently
chosen changes of the right multiplier on each face. -/
private theorem separate_multipliers {d : ℕ} (F : Box d → G) (hF : Continuous F)
    (hs : ∀ (i : Fin d) (x y : Box d), x i = 0 → y i = 1 → F x ≠ F y) (c : G) :
    ∃ W ∈ 𝓝 c, ∀ (i : Fin d) (x y : Box d), x i = 0 → y i = 1 →
      ∀ a ∈ W, ∀ b ∈ W, F x * a ≠ F y * b := by
  let B (i : Fin d) : Set ((G × G) × Box d × Box d) :=
    {p | p.2.1 i = 0 ∧ p.2.2 i = 1 ∧ F p.2.1 * p.1.1 = F p.2.2 * p.1.2}
  have hc (i) : IsClosed (B i) :=
    (isClosed_eq ((continuous_apply i).comp continuous_snd.fst) continuous_const).inter
      ((isClosed_eq ((continuous_apply i).comp continuous_snd.snd) continuous_const).inter
        (isClosed_eq ((hF.comp continuous_snd.fst).mul continuous_fst.fst)
          ((hF.comp continuous_snd.snd).mul continuous_fst.snd)))
  have hgood : (⋂ i, (Prod.fst '' B i)ᶜ) ∈ 𝓝 (c, c) := by
    apply iInter_mem.mpr
    intro i
    apply (isClosedMap_fst_of_compactSpace (B i) (hc i)).isOpen_compl.mem_nhds
    rintro ⟨⟨⟨a, b⟩, x, y⟩, ⟨hx, hy, he⟩, hab⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj hab
    exact hs i x y hx hy (mul_right_cancel he)
  obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.mp hgood
  refine ⟨U ∩ V, inter_mem hU hV, fun i x y hx hy a ha b hb he ↦ ?_⟩
  exact mem_iInter.mp (hUV (show (a, b) ∈ U ×ˢ V from ⟨ha.1, hb.2⟩)) i
    ⟨((a, b), x, y), ⟨hx, hy, he⟩, rfl⟩

variable {ι : Type} [DecidableEq ι] [Zero ι] [Infinite ι] {f : Hedgehog ι → G}

/-- Each step multiplies the previous map by the image of one short spine.
The new endpoint avoids every possible collision of the two new faces. -/
private theorem separated_cubes (hf : IsEmbedding f) (h : Uncountable ι ∨ IsClosedEmbedding f)
    (d : ℕ) : ∃ F : Box d → G, Continuous F ∧
      ∀ (i : Fin d) (x y : Box d), x i = 0 → y i = 1 → F x ≠ F y := by
  induction d with
  | zero => exact ⟨fun _ ↦ 1, continuous_const, fun i ↦ Fin.elim0 i⟩
  | succ d ih =>
    obtain ⟨F, hF, hs⟩ := ih
    obtain ⟨W, hW, hsep⟩ := separate_multipliers F hF hs (f vertex)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (hf.continuous.continuousAt hW)
    obtain ⟨r, hpos, hr⟩ := exists_between (lt_min hε zero_lt_one)
    let u : I := ⟨r, hpos.le, (lt_min_iff.mp hr).2.le⟩
    let g (x : Box d × Box d) := (F x.1)⁻¹ * (F x.2 * f vertex)
    have hg : Continuous g :=
      (hF.comp continuous_fst).inv.mul ((hF.comp continuous_snd).mul continuous_const)
    obtain ⟨j, hj⟩ := misses_embedded_level hf h g hg u (unitInterval.coe_ne_zero.mp hpos.ne')
    let β (t : I) := f (spine j (u * t))
    have hb : Continuous β :=
      hf.continuous.comp ((continuous_spine j).comp (continuous_const.mul continuous_id))
    have hw (t : I) : β t ∈ W := by
      apply hball
      rw [mem_ball, height]
      exact lt_of_le_of_lt (show ((u * t : I) : ℝ) ≤ r from unitInterval.mul_le_left)
        (lt_min_iff.mp hr).1
    let tail (x : Box (d + 1)) : Box d := fun i ↦ x i.succ
    have ht : Continuous tail := continuous_pi fun i ↦ continuous_apply i.succ
    refine ⟨fun x ↦ F (tail x) * β (x 0), (hF.comp ht).mul (hb.comp (continuous_apply 0)), ?_⟩
    intro i x y hx hy
    cases i using Fin.cases with
    | zero =>
      intro he
      refine hj ⟨(tail y, tail x), ?_⟩
      simp only [hx, hy, β, mul_zero, spine_zero, mul_one] at he
      change (F (tail y))⁻¹ * (F (tail x) * f vertex) = f (spine j u)
      rw [he, inv_mul_cancel_left]
    | succ i => exact hsep i (tail x) (tail y) hx hy _ (hw _) _ (hw _)

/-- In finite covering dimension an embedded infinite metric hedgehog must have
countably many spines and a nonclosed image. -/
theorem no_embedding {n : ℕ} (hG : CoveringDimLe n G) (hf : IsEmbedding f)
    (h : Uncountable ι ∨ IsClosedEmbedding f) : False := by
  obtain ⟨F, hF, hs⟩ := separated_cubes hf h (n + 1)
  exact no_cube hG F hF hs

/-- TBE-OP-0692, the covering-dimension version of Mishchenko's problem, fails at `n = 1`. -/
theorem not_moscowMishchenkoCompleteMetricEmbedPreservingDim :
    ¬ TopologicalGroups.MoscowMishchenkoCompleteMetricEmbedPreservingDim := by
  intro h
  have := complete_hedgehog (ι := ℝ)
  obtain ⟨G, _, _, _, _, _, hG, f, hf⟩ := h 1 (Hedgehog ℝ) inferInstance dim_hedgehog
  exact no_embedding hG hf (.inl inferInstance)

/-- TBE-OP-2454, the closed embedding question of Dikranjan and Shakhmatov,
fails already for a metric hedgehog with countably many spines. -/
theorem not_dikranjanShakhmatovSeparableMetricClosedEmbedDim2nPlus1 :
    ¬ TopologicalGroups.DikranjanShakhmatovSeparableMetricClosedEmbedDim2nPlus1 := by
  intro h
  obtain ⟨G, _, _, _, _, _, _, hG, f, hf⟩ :=
    h 1 (Hedgehog ℕ) separable_hedgehog inferInstance dim_hedgehog
  exact no_embedding hG hf.isEmbedding (.inr hf)

end TopologyByExample.OpenProblems.Solutions.TbeOp0692
