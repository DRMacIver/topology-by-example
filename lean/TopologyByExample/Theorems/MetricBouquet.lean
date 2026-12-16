/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetricBridge

/-!
# Fréchet–Urysohn bouquets

When the labels are discrete, a point in the closure is already in the closure
on one copy. At a shared port, infinitely many copies prevent first countability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample
namespace PortBouquet

variable {Y : Type} {P : Set Y} (B : Type*) (p : P)

private theorem sameCopy {b d : B} {x y : Y} (h : copy B p b x = copy B p d y)
    (hx : x ∉ P) : b = d ∧ x = y := by
  have he := congrArg (project B p) h
  simp only [project_copy] at he
  subst y
  simp only [copy, PortAdjunction.copy, hx, ↓reduceDIte, PortAdjunction.bulk.injEq, and_true] at h
  exact ⟨h,rfl⟩

variable [TopologicalSpace Y] [TopologicalSpace B] [DiscreteTopology B]

theorem frechet [Nonempty B] [FrechetUrysohnSpace Y] (hP : ∀ s ⊆ P, IsClosed s) :
    FrechetUrysohnSpace (Space B p) := by
  refine ⟨fun S x hx ↦ ?_⟩
  let T := ⋃ b, copy B p b '' closure (copy B p b ⁻¹' S)
  have hs : S ⊆ T := by
    intro w hw
    obtain ⟨b,y,rfl⟩ := exists_copy B p w
    exact mem_iUnion.mpr ⟨b,y,subset_closure hw,rfl⟩
  have hc : IsClosed T := by
    refine PortAdjunction.isClosed_iff.mpr ⟨isClosed_discrete _,fun b ↦ ?_⟩
    have e : copy B p b ⁻¹' T = closure (copy B p b ⁻¹' S) ∪ (P ∩ (copy B p b ⁻¹' T)) := by
      ext y
      constructor
      · intro hy
        by_cases hp : y ∈ P
        · exact .inr ⟨hp,hy⟩
        obtain ⟨d,z,hz,he⟩ := mem_iUnion.mp hy
        obtain ⟨rfl,rfl⟩ := sameCopy B p he.symm hp
        exact .inl hz
      · rintro (hy|⟨_,hy⟩)
        · exact mem_iUnion.mpr ⟨b,y,hy,rfl⟩
        · exact hy
    rw [e]
    exact isClosed_closure.union (hP _ inter_subset_left)
  obtain ⟨b,y,hy,rfl⟩ := mem_iUnion.mp (closure_minimal hs hc hx)
  obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp hy
  exact ⟨copy B p b ∘ u,hu,(embedding B p b).continuous.continuousAt.tendsto.comp ht⟩

theorem notFirst [Infinite B] [T1Space Y] (q : Other p)
    (meet : ∀ V : Set Y, IsOpen V → q.point.val ∈ V → ∃ y ∈ V, y ∉ P) :
    ¬FirstCountableTopology (Space B p) := by
  intro h
  obtain ⟨V,hV⟩ := Filter.exists_antitone_basis (𝓝 (shared B p q))
  let d := Infinite.natEmbedding B
  have step (n : ℕ) : ∃ y ∈ copy B p (d n) ⁻¹' interior (V n), y ∉ P := by
    apply meet _ (isOpen_interior.preimage (embedding B p (d n)).continuous)
    rw [mem_preimage, copy_shared]
    exact mem_interior_iff_mem_nhds.mpr (hV.mem n)
  choose y hy hp using step
  let f (n : ℕ) := copy B p (d n) (y n)
  have hc : IsClosed (range f) := by
    refine PortAdjunction.isClosed_iff.mpr ⟨isClosed_discrete _,fun b ↦ ?_⟩
    apply Set.Subsingleton.isClosed
    rintro u ⟨i,hi⟩ v ⟨j,hj⟩
    obtain ⟨ei,rfl⟩ := sameCopy B p hi (hp i)
    obtain ⟨ej,rfl⟩ := sameCopy B p hj (hp j)
    rw [d.injective (ei.trans ej.symm)]
  have hn : shared B p q ∉ range f := by
    rintro ⟨n,he⟩
    rw [← copy_shared B p (d n) q] at he
    exact hp n ((injective_copy B p (d n) he).symm ▸ q.point.property)
  obtain ⟨n,hs⟩ := hV.mem_iff.mp (hc.isOpen_compl.mem_nhds hn)
  exact hs (interior_subset (hy n)) (mem_range_self n)

end PortBouquet

end TopologyByExample
