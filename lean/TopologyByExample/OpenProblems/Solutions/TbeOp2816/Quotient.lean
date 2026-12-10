/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Metrizable.Uniformity

/-!
# Factorizations descend along open quotient homomorphisms

Let `q : G →* H` be a continuous open surjective homomorphism of topological groups, and let
`f : H → ℝ` be continuous. Suppose `f ∘ q = v ∘ π` for a continuous surjective homomorphism
`π : G →* K` onto a metrizable Hausdorff group `K` and a continuous `v : K → ℝ`. With
`C` the closure of `π (ker q)` (a closed normal subgroup of `K`), `v` is constant on the cosets
of `C`, so it descends to `K ⧸ C`; `π` descends to a continuous surjective homomorphism
`H →* K ⧸ C` through which `f` factors; and `K ⧸ C` is a first-countable Hausdorff group, hence
metrizable (Birkhoff–Kakutani).

## Main results

* `metrizableSpace_of_firstCountable`: Birkhoff–Kakutani (the same short argument through the
  right uniformity is used elsewhere in this library, e.g. `metrizableSpace_of_group_ops` in
  `TopologyByExample.OpenProblems.Solutions.TbeOp1491`, stated there for bare group operations).
* `closedImageKer`: the closed normal subgroup `C` above.
* `exists_factor_quotient`: the factorization of `f` through `K ⧸ C`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2816

open Function Topology TopologicalSpace

/-- Birkhoff–Kakutani: a first-countable Hausdorff topological group is metrizable. -/
theorem metrizableSpace_of_firstCountable (K : Type*) [Group K] [TopologicalSpace K]
    [IsTopologicalGroup K] [FirstCountableTopology K] [T2Space K] : MetrizableSpace K := by
  let := IsTopologicalGroup.rightUniformSpace K
  have : (uniformity K).IsCountablyGenerated := Filter.comap.isCountablyGenerated _ _
  exact UniformSpace.metrizableSpace

variable {G H K : Type*} [Group G] [Group H] [Group K] [TopologicalSpace K] [IsTopologicalGroup K]

/-- The closure of the image of `ker q` under `π`. -/
def closedImageKer (q : G →* H) (π : G →* K) : Subgroup K :=
  (q.ker.map π).topologicalClosure

/-- `closedImageKer q π` is closed. -/
theorem isClosed_closedImageKer (q : G →* H) (π : G →* K) :
    IsClosed (closedImageKer q π : Set K) :=
  Subgroup.isClosed_topologicalClosure _

/-- `closedImageKer q π` is normal when `π` is surjective. -/
theorem normal_closedImageKer (q : G →* H) {π : G →* K}
    (hπ : Surjective π) : (closedImageKer q π).Normal :=
  haveI := q.normal_ker.map π hπ
  Subgroup.is_normal_topologicalClosure _

/-- `π` maps the kernel of `q` into `closedImageKer q π`. -/
theorem map_mem_closedImageKer (q : G →* H) (π : G →* K) {n : G} (hn : q n = 1) :
    π n ∈ closedImageKer q π :=
  Subgroup.le_topologicalClosure _ (Subgroup.mem_map_of_mem π (q.mem_ker.2 hn))

/-- If `f ∘ q = v ∘ π`, then `v` is invariant under right translation by `closedImageKer q π`. -/
theorem apply_mul_closedImageKer (q : G →* H) {π : G →* K}
    (hπ : Surjective π) {v : K → ℝ} (hv : Continuous v) {f : H → ℝ}
    (hf : ∀ g, f (q g) = v (π g)) (k : K) {c : K} (hc : c ∈ closedImageKer q π) :
    v (k * c) = v k := by
  obtain ⟨g, rfl⟩ := hπ k
  have hS : IsClosed {c : K | v (π g * c) = v (π g)} :=
    isClosed_eq (hv.comp (continuous_const.mul continuous_id)) continuous_const
  have hsub : (q.ker.map π : Set K) ⊆ {c : K | v (π g * c) = v (π g)} := by
    rintro _ ⟨n, hn, rfl⟩
    change v (π g * π n) = v (π g)
    rw [← map_mul, ← hf, ← hf, map_mul, q.mem_ker.1 hn, mul_one]
  have hC : (closedImageKer q π : Set K) ⊆ {c : K | v (π g * c) = v (π g)} := by
    rw [closedImageKer, Subgroup.topologicalClosure_coe]
    exact closure_minimal hsub hS
  exact hC hc

/-- A factorization `f ∘ q = v ∘ π` through a metrizable group `K` yields a factorization of `f`
through the metrizable Hausdorff group `K ⧸ closedImageKer q π`. -/
theorem exists_factor_quotient {G H K : Type} [Group G] [Group H] [Group K]
    [TopologicalSpace G] [TopologicalSpace H] [TopologicalSpace K] [IsTopologicalGroup K]
    [MetrizableSpace K] (q : G →* H) (hq : Continuous q) (hqo : IsOpenMap q)
    (hqs : Surjective q) (π : G →* K) (hπ : Continuous π) (hπs : Surjective π) (v : K → ℝ)
    (hv : Continuous v) (f : H → ℝ) (hf : ∀ g, f (q g) = v (π g)) :
    ∃ (L : Type) (_ : Group L) (_ : TopologicalSpace L) (φ : H →* L) (w : L → ℝ),
      IsTopologicalGroup L ∧ T2Space L ∧ MetrizableSpace L ∧
      Continuous φ ∧ Surjective φ ∧ Continuous w ∧ ∀ x : H, f x = w (φ x) := by
  set C := closedImageKer q π
  have : C.Normal := normal_closedImageKer q hπs
  have : IsClosed (C : Set K) := isClosed_closedImageKer q π
  have : MetrizableSpace (K ⧸ C) := metrizableSpace_of_firstCountable _
  -- `v` descends to `K ⧸ C`
  let w : K ⧸ C → ℝ := Quotient.lift v fun a b hab => by
    have h : a⁻¹ * b ∈ C := QuotientGroup.leftRel_apply.1 hab
    calc v a = v (a * (a⁻¹ * b)) := (apply_mul_closedImageKer q hπs hv hf a h).symm
      _ = v b := by rw [mul_inv_cancel_left]
  have hw : Continuous w := continuous_quot_lift _ hv
  -- `π` descends to `H`
  let φ₀ : G →* K ⧸ C := (QuotientGroup.mk' C).comp π
  have hker : q.ker ≤ φ₀.ker := fun n hn => by
    rw [MonoidHom.mem_ker]
    exact (QuotientGroup.eq_one_iff _).2 (map_mem_closedImageKer q π (q.mem_ker.1 hn))
  let φ : H →* K ⧸ C := q.liftOfRightInverse (surjInv hqs) (rightInverse_surjInv hqs) ⟨φ₀, hker⟩
  have hφq : ∀ g, φ (q g) = (π g : K ⧸ C) := fun g =>
    q.liftOfRightInverse_comp_apply (surjInv hqs) (rightInverse_surjInv hqs) ⟨φ₀, hker⟩ g
  have hφ : Continuous φ := by
    refine (hqo.isQuotientMap hq hqs).continuous_iff.2 ?_
    have : (φ ∘ q) = (QuotientGroup.mk : K → K ⧸ C) ∘ π := funext hφq
    rw [this]
    exact QuotientGroup.continuous_mk.comp hπ
  refine ⟨K ⧸ C, inferInstance, inferInstance, φ, w, inferInstance, inferInstance,
    inferInstance, hφ, ?_, hw, ?_⟩
  · intro y
    obtain ⟨k, rfl⟩ := QuotientGroup.mk_surjective y
    obtain ⟨g, rfl⟩ := hπs k
    exact ⟨q g, hφq g⟩
  · intro x
    obtain ⟨g, rfl⟩ := hqs x
    rw [hφq, hf]
    rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp2816
