/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathReparametrization
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.Subpath
import Mathlib.Topology.UniformSpace.Ascoli
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff

/-!
# Compact families of paths covering a space

After reparametrisation a family with uniformly bounded subdivision counts
has compact closure in the path space of a compact metric target. This
gives a parametrisation by the Cantor set. Conversely a compact family
of paths to a common point covering the space yields uniform path families
between any two endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.UniformPaths

variable {X : Type*} [MetricSpace X]

/-- Each pair of points is joined by a family with bounded subdivision
counts whose images together cover the space. -/
def UniformlyPathwiseConnected (X : Type*) [MetricSpace X] : Prop :=
  ∀ x y : X, ∃ P : Set C(I, X), BoundedSubdivisions P ∧
    (∀ p ∈ P, p 0 = x ∧ p 1 = y) ∧ ∀ z : X, ∃ p ∈ P, z ∈ range p

/-- The reparametrised paths of a uniform family lie in a compact set
of continuous maps with the same prescribed endpoints. -/
theorem BoundedSubdivisions.compact_family [CompactSpace X] {P : Set C(I, X)}
    (h : BoundedSubdivisions P) {x y : X} (he : ∀ p ∈ P, p 0 = x ∧ p 1 = y) :
    ∃ K : Set C(I, X), IsCompact K ∧ (∀ p ∈ K, p 0 = x ∧ p 1 = y) ∧
      ∀ p ∈ P, ∃ q ∈ K, range p = range q := by
  obtain ⟨w, hw⟩ := h.reparametrize
  let f (p : P) (s : I) := p.val (w p s)
  let S := closure (range f)
  have hs : S.Equicontinuous :=
    Set.Equicontinuous.closure (equicontinuous_iff_range.mp hw.equicontinuous)
  let K : Set C(I, X) := {p | ⇑p ∈ S}
  have heq : ContinuousMap.toFun '' K = S := by
    refine Subset.antisymm (image_preimage_subset _ _) ?_
    exact fun g hg ↦ ⟨⟨g, hs.continuous_of_mem hg⟩, hg, rfl⟩
  have hc : IsCompact K := by
    apply ArzelaAscoli.isCompact_of_equicontinuous
    · rw [heq]
      exact isClosed_closure.isCompact
    exact hs.comp (fun p : K ↦ ⟨p.val, p.property⟩)
  refine ⟨K, hc, fun p hp ↦ ?_, fun p hp ↦ ?_⟩
  · have hclosed : IsClosed {g : I → X | g 0 = x ∧ g 1 = y} :=
      (isClosed_eq (continuous_apply _) continuous_const).inter
        (isClosed_eq (continuous_apply _) continuous_const)
    refine closure_minimal ?_ hclosed hp
    rintro _ ⟨q, rfl⟩
    have hw₀ : w q 0 = 0 := (w q).map_bot
    have hw₁ : w q 1 = 1 := (w q).map_top
    simpa only [mem_ofPred_eq, f, hw₀, hw₁] using he q.val q.property
  · let q : P := ⟨p, hp⟩
    have hm : f q ∈ S := subset_closure (mem_range_self q)
    refine ⟨⟨f q, hs.continuous_of_mem hm⟩, hm, ?_⟩
    exact ((w q).surjective.range_comp p).symm

/-- A uniform covering family of paths with fixed endpoints can be replaced
by a continuous covering family indexed by the Cantor set. -/
theorem UniformlyPathwiseConnected.cantor_family [CompactSpace X]
    (h : UniformlyPathwiseConnected X) (x y : X) :
    ∃ F : (ℕ → Bool) × I → X, Continuous F ∧ Surjective F ∧
      ∀ c, F (c, 0) = x ∧ F (c, 1) = y := by
  obtain ⟨P, hp, he, hs⟩ := h x y
  obtain ⟨K, hk, he', hs'⟩ := hp.compact_family he
  have hc (z : X) : ∃ q : K, ∃ t, q.val t = z := by
    obtain ⟨p, hp', hz⟩ := hs z
    obtain ⟨q, hq, h⟩ := hs' p hp'
    rw [h] at hz
    exact ⟨⟨q, hq⟩, hz⟩
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let _ : Nonempty K := ⟨(hc x).choose⟩
  obtain ⟨g, hg, hgs⟩ := exists_nat_bool_continuous_surjective_of_compact K
  refine ⟨fun p ↦ (g p.1).val p.2, ?_, fun z ↦ ?_, fun c ↦ he' _ (g c).property⟩
  · exact continuous_eval.comp
      ((continuous_subtypeVal.comp (hg.comp continuous_fst)).prodMk continuous_snd)
  · obtain ⟨q, t, ht⟩ := hc z
    obtain ⟨c, rfl⟩ := hgs q
    exact ⟨(c, t), ht⟩

variable {D : Type*} [MetricSpace D] [CompactSpace D]

/-- A continuous family parametrised by a compact metric space has uniformly
bounded subdivision counts. -/
theorem boundedSubdivisions_of_continuous (p : D → C(I, X))
    (h : Continuous (fun z : D × I ↦ p z.1 z.2)) :
    BoundedSubdivisions (range p) := by
  intro ε hε
  obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous h) ε hε
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hδ
  let n := m + 1
  have hn : 0 < n := Nat.zero_lt_succ m
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
  have hmesh : 1 / (n : ℝ) < δ := by simpa [n] using hm
  let t (i : Fin (n + 1)) : I := ⟨(i.val : ℝ) / n, div_nonneg (by positivity) hn'.le,
    (div_le_one hn').mpr (by exact_mod_cast Nat.le_of_lt_succ i.isLt)⟩
  refine ⟨n, hn, ?_⟩
  rintro _ ⟨d, rfl⟩
  refine ⟨t, Subtype.ext (by simp [t]), Subtype.ext (div_self hn'.ne'), ?_,
    fun i s r h₁ h₂ h₃ h₄ ↦ hd (a := (d, s)) (b := (d, r)) ?_⟩
  · intro i j hij
    exact div_lt_div_of_pos_right (Nat.cast_lt.mpr hij) hn'
  · rw [Prod.dist_eq, dist_self, max_lt_iff]
    refine ⟨hδ, lt_of_le_of_lt ?_ hmesh⟩
    have hstep : (t i.succ : ℝ) - t i.castSucc = 1 / (n : ℝ) := by
      simp [t, add_div]
    rw [Subtype.dist_eq, Real.dist_eq, ← hstep, abs_sub_le_iff]
    exact ⟨sub_le_sub h₂ h₃, sub_le_sub h₄ h₁⟩

/-- A compact family of paths covering the space and ending at a common point
produces a uniform covering family between each pair of endpoints. -/
theorem uniformlyPathwiseConnected_of_family {a : X} {F : D × I → X}
    (hf : Continuous F) (hs : Surjective F) (ht : ∀ c, F (c, 1) = a) :
    UniformlyPathwiseConnected X := by
  let p (c : D) : Path (F (c, 0)) a :=
    ⟨⟨fun t ↦ F (c, t), hf.comp (continuous_const.prodMk continuous_id)⟩, rfl, ht c⟩
  have joined (x : X) : Nonempty (Path x a) := by
    obtain ⟨⟨c, t⟩, rfl⟩ := hs x
    exact ⟨((p c).subpath t 1).cast rfl (ht c).symm⟩
  intro x y
  obtain ⟨γ⟩ := joined x
  obtain ⟨η⟩ := joined y
  let q (c : D) := (γ.trans ((p c).symm.trans (p c))).trans η.symm
  have hq : Continuous (fun z : D × I ↦ q z.1 z.2) := by
    have hp : Continuous ↿p := hf
    have hloop := Path.trans_continuous_family _ (Path.symm_continuous_family p hp) p hp
    have hstart := Path.trans_continuous_family (fun _ : D ↦ γ)
      (γ.continuous.comp continuous_snd) _ hloop
    exact Path.trans_continuous_family _ hstart (fun _ : D ↦ η.symm)
      (η.symm.continuous.comp continuous_snd)
  let g (c : D) := (q c).toContinuousMap
  refine ⟨range g, boundedSubdivisions_of_continuous g hq, ?_, fun z ↦ ?_⟩
  · rintro _ ⟨c, rfl⟩
    exact ⟨(q c).source, (q c).target⟩
  · obtain ⟨⟨c, t⟩, rfl⟩ := hs z
    refine ⟨g c, mem_range_self c, ?_⟩
    change F (c, t) ∈ range (q c)
    simp only [q, Path.trans_range]
    exact Or.inl (Or.inr (Or.inr ⟨t, rfl⟩))

end TopologyByExample.UniformPaths
