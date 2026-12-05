import Engelking.Glossary.Ch4
open Set Topology TopologicalSpace
namespace Engelking

universe u

/-- The basic cylinder determined by finitely many coordinate conditions `f i = d`. -/
private def baireCylinder {D : Type u} (F : Finset (ℕ × D)) : Set (ℕ → D) :=
  {f | ∀ p ∈ F, f p.1 = p.2}

/-- Each cylinder is open when `D` is discrete. -/
private theorem isOpen_baireCylinder {D : Type u} [TopologicalSpace D] [DiscreteTopology D]
    (F : Finset (ℕ × D)) : IsOpen (baireCylinder F) := by
  have h : baireCylinder F = ⋂ p ∈ F, (fun f : ℕ → D => f p.1) ⁻¹' {p.2} := by
    ext f
    simp [baireCylinder]
  rw [h]
  exact isOpen_biInter_finset fun p _ => (isOpen_discrete ({p.2} : Set D)).preimage (continuous_apply p.1)

/-- The cylinders form a base of the product topology on `ℕ → D`, `D` discrete. -/
private theorem isTopologicalBasis_baireCylinder {D : Type u} [TopologicalSpace D]
    [DiscreteTopology D] :
    IsTopologicalBasis (Set.range (fun F : Finset (ℕ × D) => baireCylinder F)) := by
  classical
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨F, rfl⟩
    exact isOpen_baireCylinder F
  · intro f u hfu hu
    obtain ⟨I, v, hv, hsub⟩ := isOpen_pi_iff.1 hu f hfu
    refine ⟨baireCylinder (I.image fun i => (i, f i)), ⟨_, rfl⟩, ?_, ?_⟩
    · intro p hp
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hp
      rfl
    · intro g hg
      have hg' : ∀ p ∈ I.image (fun i => (i, f i)), g p.1 = p.2 := hg
      apply hsub
      rw [Set.mem_pi]
      intro i hi
      have hi' : i ∈ I := Finset.mem_coe.1 hi
      have hgi : g i = f i := hg' (i, f i) (Finset.mem_image.2 ⟨i, hi', rfl⟩)
      rw [hgi]
      exact (hv i hi').2

/-- The family of cylinders has cardinality at most `m` when `m ≥ ℵ₀` and `#D = m`. -/
private theorem mk_baireCylinder_le {D : Type u} [TopologicalSpace D] {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m) (hD : Cardinal.mk D = m) :
    Cardinal.mk (Set.range (fun F : Finset (ℕ × D) => baireCylinder F)) ≤ m := by
  have hne : Nonempty D := by
    apply Cardinal.mk_ne_zero_iff.1
    rw [hD]
    exact (Cardinal.aleph0_pos.trans_le hm).ne'
  have : Infinite (ℕ × D) := inferInstance
  refine Cardinal.mk_range_le.trans ?_
  rw [Cardinal.mk_finset_of_infinite]
  simp only [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_aleph0, Cardinal.lift_id']
  rw [hD]
  calc Cardinal.aleph0 * m ≤ m * m := by gcongr
    _ = m := Cardinal.mul_eq_self hm

/-- Engelking 4.2.D.baire-space. The Baire space of weight `m` is `B(m) = [D(m)]^{ℵ₀}`, the countable
product of discrete spaces `D` of cardinality `m ≥ ℵ₀`, modelled here as `ℕ → D` with the product topology.
The weight of this space is `m`. -/
theorem weight_baireSpace_eq {D : Type u} [TopologicalSpace D] [DiscreteTopology D]
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) (hD : Cardinal.mk D = m) :
    weight (ℕ → D) = m := by
  apply le_antisymm
  · -- upper bound: the cylinders form a base of cardinality at most `m`
    exact weight_le_iff.2
      ⟨_, isBase_iff_isTopologicalBasis.2 isTopologicalBasis_baireCylinder,
        mk_baireCylinder_le hm hD⟩
  · -- lower bound: the disjoint open sets `{f | f 0 = d}` each need their own base element
    obtain ⟨B, hB, hBw⟩ := exists_isBase_mk_eq_weight (X := ℕ → D)
    have hT := isBase_iff_isTopologicalBasis.1 hB
    have hV : ∀ d : D, IsOpen {f : ℕ → D | f 0 = d} := fun d =>
      show IsOpen ((fun f : ℕ → D => f 0) ⁻¹' ({d} : Set D)) from
        (isOpen_discrete ({d} : Set D)).preimage (continuous_apply 0)
    have hchoice : ∀ d : D, ∃ U ∈ B, (fun _ : ℕ => d) ∈ U ∧ U ⊆ {f : ℕ → D | f 0 = d} :=
      fun d => hT.exists_subset_of_mem_open (show (fun _ : ℕ => d) ∈ {f : ℕ → D | f 0 = d} from rfl)
        (hV d)
    choose U hUB hxU hUV using hchoice
    have hinj : Function.Injective (fun d : D => (⟨U d, hUB d⟩ : B)) := by
      intro d e h
      have h' : U d = U e := congrArg Subtype.val h
      have h1 : (fun _ : ℕ => d) ∈ U e := by
        rw [← h']
        exact hxU d
      have h2 : (fun _ : ℕ => d) ∈ {f : ℕ → D | f 0 = e} := hUV e h1
      exact h2
    have := Cardinal.mk_le_of_injective hinj
    rw [hD, hBw] at this
    exact this

end Engelking
