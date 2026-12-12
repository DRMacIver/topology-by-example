/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Coarsening
public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Orbit

/-!
# Compact cyclic closures forced by minimality

For each character we use the whole orbit function on the acting group, with its compact-open
topology. This gives an equivariant map even when individual characters do not have open
stabilizers. For a fixed element each orbit function is locally constant, so its powers lie
in a compact set of functions obtained by arbitrary substitutions of its values.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

variable {M A : Type*} [Group M] [TopologicalSpace M] [IsTopologicalGroup M]
    [Group A] [TopologicalSpace A]

/-- A locally compact subgroup of a Hausdorff group is closed. -/
theorem isClosedEmbedding_of_locallyCompact [T2Space M] [LocallyCompactSpace A]
    (f : A →* M) (h : IsEmbedding f) : IsClosedEmbedding f := by
  obtain ⟨K, hc, hn⟩ := exists_compact_mem_nhds (1 : A)
  have hK : f '' K ∈ 𝓝[range f] f 1 := h.isInducing.map_nhds_eq 1 ▸ image_mem_map hn
  obtain ⟨U, hu, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hK
  refine ⟨h, f.range.isClosed_of_isLocallyClosedAt (x := f 1) ⟨1, rfl⟩
    ⟨U, hu, f '' K, (hc.image h.continuous).isClosed, ?_⟩⟩
  exact Subset.antisymm (subset_inter inter_subset_left hs)
    (inter_subset_inter_right _ (image_subset_range _ _))

omit [Group M] [IsTopologicalGroup M] in
private theorem compact_values (g : C(M, Circle)) (hg : IsLocallyConstant g) :
    ∃ K : Set C(M, Circle), IsCompact K ∧ ∀ n : ℤ, g ^ n ∈ K := by
  let F : (Circle → Circle) → C(M, Circle) := fun u => ⟨u ∘ g, (hg.comp u).continuous⟩
  have hf : Continuous F := by
    apply ContinuousMap.continuous_of_continuous_uncurry
    apply continuous_iff_continuousAt.mpr
    intro p
    apply ((continuous_apply (g p.2)).comp
      (continuous_fst (Y := M) (X := Circle → Circle))).continuousAt.congr_of_eventuallyEq
    filter_upwards [continuous_snd.continuousAt
      ((IsLocallyConstant.iff_eventually_eq _).mp hg p.2)] with q hq
    exact congrArg q.1 hq
  exact ⟨range F, isCompact_range hf, fun n => ⟨fun z => z ^ n, by ext; rfl⟩⟩

private noncomputable def shift (m : M) (f : C(M, Circle)) : C(M, Circle) :=
  f.comp ⟨fun u => u * m, continuous_mul_const m⟩

private theorem continuous_shift [LocallyCompactSpace M] :
    Continuous (fun p : M × C(M, Circle) => shift p.1 p.2) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  exact continuous_fst.snd.eval (continuous_snd.mul continuous_fst.fst)

variable (B : Subgroup M) [B.Normal]

private theorem continuous_conjugation :
    Continuous (fun p : M × B => MulAut.conjNormal p.1 p.2) := by
  apply continuous_induced_rng.mpr
  exact (continuous_fst.mul (continuous_subtypeVal.comp continuous_snd)).mul continuous_fst.inv

private noncomputable def orbitMap : B →* (ContinuousMonoidHom B Circle → C(M, Circle)) where
  toFun x χ := ⟨fun m => χ (MulAut.conjNormal m x), χ.continuous.comp
    ((continuous_conjugation B).comp (continuous_id.prodMk continuous_const))⟩
  map_one' := by
    ext χ m : 2
    change χ (MulAut.conjNormal m 1) = 1
    rw [map_one, map_one]
  map_mul' x y := by
    ext χ m : 2
    change χ (MulAut.conjNormal m (x * y)) = χ (MulAut.conjNormal m x) *
      χ (MulAut.conjNormal m y)
    rw [map_mul, map_mul]

variable [LocallyCompactSpace M]

private theorem embedding_orbitMap (hM : IsMinimalGroup M) (hc : IsClosed (B : Set M))
    (hs : ∀ x : B, x ≠ 1 → ∃ χ : ContinuousMonoidHom B Circle, χ x ≠ 1) :
    IsEmbedding (orbitMap B) := by
  refine isEmbedding_of_equivariant B (orbitMap B) hM hc ?_ ?_
    (fun m f χ => shift m (f χ)) ?_ ?_
  · refine continuous_pi fun χ => ContinuousMap.continuous_of_continuous_uncurry _ ?_
    exact χ.continuous.comp ((continuous_conjugation B).comp continuous_swap)
  · rw [injective_iff_map_eq_one]
    intro x hx
    by_contra h
    obtain ⟨χ, hχ⟩ := hs x h
    have he : χ (MulAut.conjNormal (1 : M) x) = 1 :=
      congrArg (fun f : ContinuousMonoidHom B Circle → C(M, Circle) => f χ 1) hx
    exact hχ (by simpa using he)
  · refine continuous_pi fun χ => ?_
    exact continuous_shift.comp (continuous_fst.prodMk ((continuous_apply χ).comp continuous_snd))
  · intro m x
    ext χ u : 2
    change χ (MulAut.conjNormal u (MulAut.conjNormal m x)) = χ (MulAut.conjNormal (u * m) x)
    rw [map_mul, MulAut.mul_apply]

/-- In a locally compact minimal group, let `B` be a closed normal subgroup centralized
by the identity component. If characters separate points of `B`, then each of its cyclic
subgroups is relatively compact. -/
theorem compact_zpowers_of_characters (hM : IsMinimalGroup M) (hc : IsClosed (B : Set M))
    (h₀ : ∀ m ∈ connectedComponent (1 : M), ∀ a : B, MulAut.conjNormal m a = a)
    (hs : ∀ x : B, x ≠ 1 → ∃ χ : ContinuousMonoidHom B Circle, χ x ≠ 1)
    (x : M) (hx : x ∈ B) : IsCompact (closure (Subgroup.zpowers x : Set M)) := by
  have : LocallyCompactSpace B := hc.locallyCompactSpace
  let a : B := ⟨x, hx⟩
  have he := isClosedEmbedding_of_locallyCompact (orbitMap B) (embedding_orbitMap B hM hc hs)
  have hl (χ : ContinuousMonoidHom B Circle) : IsLocallyConstant (orbitMap B a χ) :=
    locallyConstant_orbit MulAut.conjNormal (continuous_conjugation B) h₀ χ a
  choose K hK hp using fun χ => compact_values _ (hl χ)
  have hcl := (he.isCompact_preimage (isCompact_pi_infinite hK)).image
    (continuous_subtypeVal (p := fun y => y ∈ B))
  refine hcl.closure_of_subset ?_
  intro y hy
  obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
  refine ⟨a ^ n, ?_, Subgroup.coe_zpow B a n⟩
  rw [mem_preimage, map_zpow]
  exact fun χ => hp χ n

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
