import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_6.I2_6_8
open Set Topology
namespace Engelking

/-- Auxiliary: on any product-type function space, the topology of pointwise convergence is coarser
than the compact-open topology (every basic pointwise box is a finite intersection of
`M({x}, U)`, and singletons are compact). -/
private theorem compactOpen_le_pointwise_aux (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :
    (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) ≤ pointwiseTopology X Y := by
  intro W hW
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hW
  rw [isOpen_iff_forall_mem_open]
  intro f hf
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hV (f : X → Y) hf
  refine ⟨⋂ a ∈ I, Mset {a} (u a), ?_, ?_, ?_⟩
  · intro g hg
    show (g : X → Y) ∈ V
    apply hsub
    intro a ha
    exact (mem_Mset_iff.1 (mem_iInter₂.1 hg a ha)) a (mem_singleton a)
  · apply isOpen_biInter_finset
    intro a ha
    exact isOpen_Mset_of_compact isCompact_singleton (hu a ha).1
  · refine mem_iInter₂.2 fun a ha => mem_Mset_iff.2 fun x hx => ?_
    rw [mem_singleton_iff.1 hx]
    exact (hu a ha).2

/-- Engelking 3.4.D.R-X-differs. On `ℝ^ℕ = C(ℕ, ℝ)` the compact-open topology coincides with the
topology of pointwise convergence, because the only compact subsets of the discrete space `ℕ` are
finite. -/
theorem compactOpen_eq_pointwiseTopology_nat_real :
    (ContinuousMap.compactOpen : TopologicalSpace C(ℕ, ℝ)) = pointwiseTopology ℕ ℝ := by
  apply le_antisymm
  · exact compactOpen_le_pointwise_aux ℕ ℝ
  · -- every compact-open set `M(C, U)` with `C` finite is pointwise open, since it is a finite
    -- intersection of the pointwise-open sets `M({x}, U)`
    rw [compactOpen_eq_generateFrom_Mset, TopologicalSpace.le_generateFrom_iff_subset_isOpen]
    rintro S ⟨C, U, hC, hU, rfl⟩
    show IsOpen[pointwiseTopology ℕ ℝ] (Mset C U)
    have hfin : C.Finite := hC.finite_of_discrete
    have hEq : Mset C U = ⋂ x ∈ C, (fun f : C(ℕ, ℝ) => f x) ⁻¹' U := by
      ext f
      simp [mem_Mset_iff]
    rw [hEq]
    let _inst : TopologicalSpace C(ℕ, ℝ) := pointwiseTopology ℕ ℝ
    have hc : ∀ x : ℕ, Continuous (fun f : C(ℕ, ℝ) => f x) := fun x =>
      (continuous_apply x).comp continuous_induced_dom
    exact hfin.isOpen_biInter fun x _ => (hc x).isOpen_preimage U hU

/-- Engelking 3.4.D.R-X-differs. On `ℝ^ℕ = C(ℕ, ℝ)` the compact-open topology differs from the
topology of uniform convergence (the book deduces this from Example 2.6.8, together with the
coincidence of the compact-open topology with pointwise convergence). -/
theorem compactOpen_ne_uniformTopology_nat_real :
    (ContinuousMap.compactOpen : TopologicalSpace C(ℕ, ℝ)) ≠ uniformTopology ℕ := by
  intro h
  exact uniformTopology_ne_pointwiseTopology_nat (h.symm.trans compactOpen_eq_pointwiseTopology_nat_real)

/-- Engelking 3.4.D.R-X-differs. On the function space `I^I = C(I, I)`, where `I = [0, 1]`, the
compact-open topology differs from the topology of pointwise convergence. -/
theorem compactOpen_ne_pointwiseTopology_unitInterval :
    (ContinuousMap.compactOpen : TopologicalSpace C(unitInterval, unitInterval)) ≠
      pointwiseTopology unitInterval unitInterval := by
  intro h
  -- The set `{f | ∀ x, f x ≠ 1}` is compact-open open, but not pointwise open at the constant `0`.
  have hSopen : IsOpen[ContinuousMap.compactOpen]
      (Mset (univ : Set unitInterval) {y : unitInterval | y ≠ 1}) :=
    isOpen_Mset_of_compact isCompact_univ isOpen_ne
  rw [h] at hSopen
  obtain ⟨V, hV, hpre⟩ := isOpen_induced_iff.1 hSopen
  let f0 : C(unitInterval, unitInterval) := ContinuousMap.const unitInterval (0 : unitInterval)
  have hf0S : f0 ∈ Mset (univ : Set unitInterval) {y : unitInterval | y ≠ 1} :=
    mem_Mset_iff.2 fun x _ => by simp [f0]
  have hf0V : (f0 : unitInterval → unitInterval) ∈ V := by
    rw [← hpre] at hf0S
    exact hf0S
  have hVnhds : V ∈ nhds (f0 : unitInterval → unitInterval) := hV.mem_nhds hf0V
  rw [nhds_pi, Filter.mem_pi] at hVnhds
  obtain ⟨F, hFfin, t, ht, hsub⟩ := hVnhds
  have hinf : Infinite unitInterval := Set.infinite_coe_iff.2 (Set.Icc_infinite zero_lt_one)
  obtain ⟨t0, ht0⟩ := ((Set.infinite_univ (α := unitInterval)).sdiff hFfin).nonempty
  have ht0F : t0 ∉ F := ht0.2
  obtain ⟨f, hf0F, hf1, hfI⟩ :=
    exists_continuous_zero_one_of_isClosed hFfin.isClosed isClosed_singleton
      (Set.disjoint_singleton_right.2 ht0F)
  let g : C(unitInterval, unitInterval) :=
    ⟨fun x => ⟨f x, hfI x⟩, Continuous.subtype_mk f.continuous fun x => hfI x⟩
  have hgt : ∀ x ∈ F, (g : unitInterval → unitInterval) x ∈ t x := by
    intro x hx
    have h0 : (g : unitInterval → unitInterval) x = 0 :=
      Subtype.ext (by simp [g, hf0F hx])
    have hx0 := ht x
    simp only [f0, ContinuousMap.const_apply] at hx0
    rw [h0]
    exact mem_of_mem_nhds hx0
  have hgV : (g : unitInterval → unitInterval) ∈ V := hsub fun x hx => hgt x hx
  have hgS : g ∈ Mset (univ : Set unitInterval) {y : unitInterval | y ≠ 1} := by
    rw [← hpre]
    exact hgV
  have hg1 : (g : unitInterval → unitInterval) t0 = 1 :=
    Subtype.ext (by simp [g, hf1 (mem_singleton t0)])
  exact mem_Mset_iff.1 hgS t0 (mem_univ t0) hg1

end Engelking
