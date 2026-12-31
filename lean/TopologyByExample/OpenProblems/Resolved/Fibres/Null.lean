/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Diagonal

/-!
# A compactness and convergence criterion via shifted sequences

If every sequence agrees with a shifted sequence up to a constant along
a free ultrafilter, enforcing the prescribed limits gives countable
compactness and excludes nontrivial convergent sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open Widths MixedGroups WideGroups PowerSpectrum TopologicalSpace

variable {G I : Type} [AddCommGroup G] [LinearOrder I]

local notation "π" => cls (G := G)

theorem compact_stops [TopologicalSpace G] [IsTopologicalAddGroup G] [T2Space G]
    (A : System I G) (P : Labels Unit) (h : (shifts A).map (π (P.p ())) = ⊤)
    (he : ∀ i, Tendsto (A.s i) (P.p ()) (𝓝 (A.e i))) :
    CountablyCompactSpace G ∧ Stops G := by
  let p := P.p ()
  let N : Submodule ℤ (ℕ → G) := {
    carrier := {x | Tendsto x p (𝓝 0)}
    zero_mem' := tendsto_const_nhds
    add_mem' := by
      intro x y hx hy
      change Tendsto x p (𝓝 0) at hx
      change Tendsto y p (𝓝 0) at hy
      change Tendsto (fun n ↦ x n + y n) p (𝓝 0)
      simpa using hx.add hy
    smul_mem' := by
      intro c x hx
      change Tendsto x p (𝓝 0) at hx
      change Tendsto (fun n ↦ c • x n) p (𝓝 0)
      simpa using hx.const_smul c }
  have hn : shifts A ≤ N := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    change Tendsto (fun n ↦ A.s i n - A.e i) (P.p ()) (𝓝 0)
    simpa using (he i).sub_const (A.e i)
  have hf (x : ℕ → G) : ∃ y : shifts A, ∃ a,
      (∀ᶠ n in (p : Filter ℕ), x n - y.val n = a) ∧ Tendsto x p (𝓝 a) := by
    have hm : π p x ∈ (shifts A).map (π p) := h.symm ▸ Submodule.mem_top
    obtain ⟨y, hy, hy'⟩ := hm
    have hz : π p (x - y) = 0 := by rw [map_sub, hy', sub_self]
    obtain ⟨a, ha⟩ := class_zero.mp hz
    have ht : Tendsto y p (𝓝 0) := hn hy
    refine ⟨⟨_, hy⟩, a, ha, ?_⟩
    simpa using (ht.const_add a).congr'
      (show (fun n ↦ a + y n) =ᶠ[p] x from ha.mono fun _ h ↦ (sub_eq_iff_eq_add.mp h).symm)
  constructor
  · exact compact_along P fun x ↦ by
      obtain ⟨_, a, -, ha⟩ := hf x
      exact ⟨a, ha⟩
  apply diagonal (fun z : shifts A ↦ z.val) (shift_injective A) (P.tails ())
  intro x hx
  obtain ⟨y, a, ha, ht⟩ := hf x
  have he' := tendsto_nhds_unique ht hx
  exact ⟨y, ha.mono fun _ hh ↦ sub_eq_zero.mp (hh.trans he')⟩

theorem realise [WellFoundedLT I] (A : System I G) (P : Labels Unit)
    (h : (shifts A).map (π (P.p ())) = ⊤)
    (ht : Escapes (P.p ()) (shifts A).toAddSubgroup) :
    ∃ t : TopologicalSpace G, @IsTopologicalAddGroup G t _ ∧ @T2Space G t ∧
      @CountablyCompactSpace G t ∧ Stops G := by
  let J := {x : G // x ≠ 0}
  have hm (j) : (fun n ↦ A.s j n - A.e j) ∈ (shifts A).toAddSubgroup :=
    Submodule.subset_span (Set.mem_range.mpr ⟨j, rfl⟩)
  choose φ hφ he using fun x : J ↦ separate A P (fun _ ↦ ()) (fun _ ↦
    (shifts A).toAddSubgroup) hm (fun _ ↦ ht) x.property
  let χ : G →+ (J → UnitAddCircle) := {
    toFun := fun y x ↦ φ x y
    map_zero' := funext fun x ↦ map_zero _
    map_add' := fun y z ↦ funext fun x ↦ map_add _ y z }
  have hi : Injective χ := by
    intro x y hxy
    by_contra hne
    let j : J := ⟨x - y, sub_ne_zero.mpr hne⟩
    exact hφ j (by rw [map_sub]; exact sub_eq_zero.mpr (congrFun hxy j))
  let t := induced χ inferInstance
  have hi' : IsEmbedding χ := ⟨⟨rfl⟩, hi⟩
  have : IsTopologicalAddGroup G := isTopologicalAddGroup_induced χ
  have := hi'.t2Space
  exact ⟨t, inferInstance, inferInstance, compact_stops A P h fun j ↦
    hi'.isInducing.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun z ↦ he z j)⟩

end TopologyByExample.OpenProblems.Resolved.Fibres
