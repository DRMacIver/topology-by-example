/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Topology.Instances.Int

/-!
# A σ-compact Hausdorff semitopological group with uncountable invariance number

This answers the semitopological case of Arhangel'skii and Tkachenko, *Topological Groups and
Related Structures* (2008), Open Problem 5.2.6 on p. 302.

Give the direct sum `V` of real-indexed copies of the integers the topology of pointwise
convergence. For any integer coefficient, the corresponding single-coordinate vectors
converge to zero along the cofinite filter. These vectors and zero form a compact set.
Countably many such compact sets and their finite sums cover `V`.

Use the product space `V × V × ℤ` as a Heisenberg group, with cross term given by the dot
product of the first vector of the left argument and the second vector of the right
argument. This dot product is continuous in each variable separately, because the fixed
vector has finite support. The resulting semitopological group is Hausdorff and σ-compact.

The identity neighborhood given by zero central coordinate witnesses failure of countable
invariance number. For any countable family of identity neighborhoods choose a coordinate
at which the single-coordinate unit vector in the second factor belongs to all members of
the family. Conjugating by the corresponding unit vector in the first factor changes its
central coordinate to one, so no member of the family has its conjugate in the chosen
identity neighborhood.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

noncomputable section
open Set Filter TopologicalSpace Topology Function
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.HeisenbergBalance
private abbrev V := ℝ →₀ ℤ

private def ev (v : V) : ℝ → ℤ := DFunLike.coe (F := ℝ →₀ ℤ) v
private instance : TopologicalSpace V := .induced ev inferInstance
private theorem emb : IsEmbedding ev := ⟨⟨rfl⟩, DFunLike.coe_injective⟩
private instance : T2Space V := emb.t2Space
private theorem contEv (i : ℝ) : Continuous (fun v : V => ev v i) :=
  (continuous_apply i).comp emb.continuous
private instance : ContinuousAdd V := ⟨by
  apply emb.continuous_iff.mpr
  exact continuous_pi fun i =>
    ((contEv i).comp continuous_fst).add ((contEv i).comp continuous_snd)⟩
private def spike (i : ℝ) (z : ℤ) : V := Finsupp.single i z
private theorem tends (z : ℤ) : Tendsto (fun i => spike i z) cofinite (𝓝 (0 : V)) := by
  rw [emb.tendsto_nhds_iff, tendsto_pi_nhds]
  intro j
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_cofinite_ne j] with i hi
  change (0 : ℤ) = (Finsupp.single i z) j
  simp [hi]
private theorem sigmaV : SigmaCompactSpace V := by
  classical
  let K : Set V := ⋃ z : ℤ, insert 0 (range fun i => spike i z)
  have hK : IsSigmaCompact K := isSigmaCompact_iUnion_of_isCompact _
    fun z => (tends z).isCompact_insert_range_of_cofinite
  let L : ℕ → Set V := Nat.rec {0} fun _ s => K + s
  have hL (n) : IsSigmaCompact (L n) := by
    induction n with
    | zero => exact (isCompact_singleton (x := (0 : V))).isSigmaCompact
    | succ n ih =>
      obtain ⟨C, hC, hKC⟩ := hK
      obtain ⟨D, hD, hLD⟩ := ih
      change IsSigmaCompact (K + L n)
      rw [← hKC, ← hLD, iUnion_add]
      apply isSigmaCompact_iUnion
      intro k
      rw [add_iUnion]
      exact isSigmaCompact_iUnion_of_isCompact _ fun j => (hC k).add (hD j)
  apply isSigmaCompact_univ_iff.mp
  have hu : (⋃ n, L n) = univ := by
    apply eq_univ_of_forall
    intro v
    induction (show ℝ →₀ ℤ from v) using Finsupp.induction with
    | zero => exact mem_iUnion.mpr ⟨0, mem_singleton _⟩
    | single_add i z v _ _ ih =>
      obtain ⟨n, hn⟩ := mem_iUnion.mp ih
      exact mem_iUnion.mpr ⟨n + 1, add_mem_add (mem_iUnion.mpr ⟨z, Or.inr ⟨i, rfl⟩⟩) hn⟩
  rw [← hu]
  exact isSigmaCompact_iUnion _ hL

private def dot (u v : V) : ℤ := u.sum (fun i z => z * v i)

private theorem dot_add_left (u v w : V) : dot (u + v) w = dot u w + dot v w :=
  Finsupp.sum_add_index' (fun _ => zero_mul _) (fun _ _ _ => add_mul ..)

private theorem dot_add_right (u v w : V) : dot u (v + w) = dot u v + dot u w := by
  simp only [dot, Finsupp.sum, Finsupp.add_apply, mul_add, Finset.sum_add_distrib]

private theorem dot_comm (u v : V) : dot u v = dot v u := by
  classical
  induction u using Finsupp.induction with
  | zero => simp [dot]
  | single_add i z u _ _ ih =>
    rw [dot_add_left, dot_add_right, ih]
    congr 1
    unfold dot
    rw [Finsupp.sum_single_index (by simp)]
    by_cases hi : i ∈ v.support
    · simp [Finsupp.sum, Finsupp.single_apply, hi, mul_comm]
    · simp [Finsupp.sum, Finsupp.single_apply, hi,
        Finsupp.notMem_support_iff.mp hi]

private theorem contDot (u : V) : Continuous (dot u) :=
  continuous_finsetSum _ fun i _ => continuous_const.mul (contEv i)

private structure H where
  x : V
  y : V
  z : ℤ

private def coord : H ≃ V × V × ℤ where
  toFun p := (p.x, p.y, p.z)
  invFun p := ⟨p.1, p.2.1, p.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

private instance : TopologicalSpace H := .induced coord inferInstance
private theorem embH : IsEmbedding coord := ⟨⟨rfl⟩, coord.injective⟩
private instance : T2Space H := embH.t2Space
private instance : SigmaCompactSpace H := by
  let : SigmaCompactSpace V := sigmaV
  exact isSigmaCompact_univ_iff.mp (embH.isSigmaCompact_iff.mpr (by
    rw [image_univ, coord.surjective.range_eq]
    exact isSigmaCompact_univ))

private instance : Mul H := ⟨fun p q =>
  ⟨p.x + q.x, p.y + q.y, p.z + q.z + dot p.x q.y⟩⟩
private instance : One H := ⟨⟨0, 0, 0⟩⟩
private instance : Inv H := ⟨fun p => ⟨-p.x, -p.y, -p.z + dot p.x p.y⟩⟩
private theorem mul_eq (a b : H) : a * b = ⟨a.x + b.x, a.y + b.y, a.z + b.z + dot a.x b.y⟩ := rfl

private instance : Group H where
  mul_assoc a b c := by
    simp only [mul_eq, dot_add_left, dot_add_right, H.mk.injEq]
    exact ⟨add_assoc .., add_assoc .., by omega⟩
  one_mul p := by cases p; simp [mul_eq, show (1 : H) = ⟨0, 0, 0⟩ from rfl, dot]
  mul_one p := by cases p; simp [mul_eq, show (1 : H) = ⟨0, 0, 0⟩ from rfl, dot]
  inv_mul_cancel p := by
    have hc : dot (-p.x) p.y + dot p.x p.y = 0 := by
      rw [← dot_add_left, neg_add_cancel]; simp [dot]
    change H.mk (-p.x + p.x) (-p.y + p.y) ((-p.z + dot p.x p.y) + p.z + dot (-p.x) p.y)
      = H.mk 0 0 0
    simp only [neg_add_cancel, H.mk.injEq, true_and]
    omega

private theorem contX : Continuous H.x := continuous_fst.comp embH.continuous
private theorem contY : Continuous H.y := continuous_fst.comp (continuous_snd.comp embH.continuous)
private theorem contZ : Continuous H.z := continuous_snd.comp (continuous_snd.comp embH.continuous)

private theorem semi : IsSemitopologicalGroup H := by
  constructor
  · intro a
    apply embH.continuous_iff.mpr
    exact (continuous_const.add contX).prodMk ((continuous_const.add contY).prodMk
      ((continuous_const.add contZ).add ((contDot a.x).comp contY)))
  · intro a
    apply embH.continuous_iff.mpr
    have hc : Continuous (fun x : H => dot x.x a.y) := by
      simpa only [Function.comp_def, dot_comm a.y] using ((contDot a.y).comp contX)
    exact (contX.add continuous_const).prodMk ((contY.add continuous_const).prodMk
      ((contZ.add continuous_const).add hc))

private def hor (i : ℝ) : H := ⟨spike i 1, 0, 0⟩
private def vert (i : ℝ) : H := ⟨0, spike i 1, 0⟩
private theorem vert_tends : Tendsto vert cofinite (𝓝 1) := by
  apply embH.tendsto_nhds_iff.mpr
  exact tendsto_const_nhds.prodMk_nhds ((tends 1).prodMk_nhds tendsto_const_nhds)

private theorem central_conj (i : ℝ) : (hor i * vert i * (hor i)⁻¹).z = 1 := by
  change (0 + 0 + dot (spike i 1) (spike i 1)) + (-0 + dot (spike i 1) 0) +
    dot (spike i 1 + 0) (-0) = 1
  simp [dot, spike, Finsupp.sum_single_index]

private theorem not_balanced : ¬ ArhangelskiiTkachenkoGroups1.IsOmegaBalancedGroup H := by
  intro bal
  let U : Set H := H.z ⁻¹' {0}
  obtain ⟨𝒱, hc, hv, hconj⟩ := bal U ((isOpen_discrete _).preimage contZ) rfl
  have hbad (s : Set H) (hs : s ∈ 𝒱) : {i | vert i ∉ s}.Finite :=
    mem_cofinite.mp (vert_tends ((hv s hs).1.mem_nhds (hv s hs).2))
  have he := hc.biUnion fun s hs => (hbad s hs).countable
  obtain ⟨i, hi⟩ := nonempty_compl.mpr (fun h => not_countable_univ (α := ℝ) (h ▸ he))
  obtain ⟨s, hs, sub⟩ := hconj (hor i)
  have hmem : vert i ∈ s := by
    by_contra hh
    exact hi (mem_iUnion₂.mpr ⟨s, hs, hh⟩)
  have hz : (hor i * vert i * (hor i)⁻¹).z = 0 := sub (mem_image_of_mem _ hmem)
  rw [central_conj] at hz
  exact one_ne_zero hz

/-- The semitopological case of Open Problem 5.2.6 has a negative answer. -/
theorem disproved : ¬ ArhangelskiiTkachenkoGroups1.At526LindelofSemiOmegaBalanced :=
  fun h => not_balanced (h H semi inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.HeisenbergBalance
