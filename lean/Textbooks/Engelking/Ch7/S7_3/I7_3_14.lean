import Engelking.Glossary.Ch7
import Engelking.Ch4.S4_2.I4_2_12
import Engelking.Ch7.S7_3.I7_3_6
open Set Topology
namespace Engelking

universe u

/-- The cylinder of length `n` through `s`: the points agreeing with `s` in the first `n` coordinates. -/
private def cylinder_14 {M : Type u} (n : ℕ) (s : ℕ → M) : Set (ℕ → M) :=
  {x | ∀ i < n, x i = s i}

/-- A cylinder is open and closed in the product of discrete spaces. -/
private lemma isClopen_cylinder_14 {M : Type u} [TopologicalSpace M] [DiscreteTopology M] (n : ℕ)
    (s : ℕ → M) : IsClopen (cylinder_14 n s) := by
  have heq : cylinder_14 n s = ⋂ i ∈ Finset.range n, (fun x : ℕ → M => x i) ⁻¹' {s i} := by
    ext x
    simp [cylinder_14]
  rw [heq]
  refine ⟨isClosed_biInter fun i _ => (isClosed_discrete _).preimage (continuous_apply i),
    isOpen_biInter_finset fun i _ => (isOpen_discrete _).preimage (continuous_apply i)⟩

/-- Two cylinders that share a point are equal, when they have the same length. -/
private lemma cylinder_eq_of_mem_inter_14 {M : Type u} {n : ℕ} {s t : ℕ → M} {y : ℕ → M}
    (hs : y ∈ cylinder_14 n s) (ht : y ∈ cylinder_14 n t) : cylinder_14 n s = cylinder_14 n t := by
  have hs' : ∀ j < n, y j = s j := hs
  have ht' : ∀ j < n, y j = t j := ht
  ext z
  constructor
  · intro h j hj
    exact (h j hj).trans ((hs' j hj).symm.trans (ht' j hj))
  · intro h j hj
    exact (h j hj).trans ((ht' j hj).symm.trans (hs' j hj))

/-- The cylinders of a fixed length form a locally finite family (in fact a partition). -/
private lemma locallyFiniteSet_cylinder_14 {M : Type u} [TopologicalSpace M] [DiscreteTopology M]
    (n : ℕ) : LocallyFiniteSet (Set.range (cylinder_14 (M := M) n)) := by
  intro x
  refine ⟨cylinder_14 n x, ⟨(isClopen_cylinder_14 n x).isOpen, fun i _ => rfl⟩, ?_⟩
  refine Set.Finite.subset (Set.finite_singleton (⟨cylinder_14 n x, x, rfl⟩ :
    ↥(Set.range (cylinder_14 (M := M) n)))) ?_
  rintro ⟨_, s, rfl⟩ ⟨y, hy1, hy2⟩
  have h1 : y ∈ cylinder_14 n x := hy1
  have h2 : y ∈ cylinder_14 n s := hy2
  exact Set.mem_singleton_iff.2 (Subtype.ext (cylinder_eq_of_mem_inter_14 h2 h1))

/-- The cylinders of all lengths form a base of the product topology on `M^ℕ`. -/
private lemma isBase_cylinder_14 {M : Type u} [TopologicalSpace M] [DiscreteTopology M] :
    IsBase (⋃ n : ℕ, Set.range (cylinder_14 (M := M) n)) := by
  refine ⟨fun U hU => ?_, fun V hV _ => ?_⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hU
    obtain ⟨s, rfl⟩ := hn
    exact (isClopen_cylinder_14 n s).isOpen
  · refine ⟨{U | U ∈ ⋃ n : ℕ, Set.range (cylinder_14 (M := M) n) ∧ U ⊆ V}, fun U hU => hU.1, ?_⟩
    ext x
    constructor
    · intro hx
      obtain ⟨I, u, hu, hsub⟩ := (isOpen_pi_iff).1 hV x hx
      have hcyl : cylinder_14 (I.sup id + 1) x ⊆ (I : Set ℕ).pi u := by
        intro y hy a ha
        have hlt : a < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) ha)
        have hy' : y a = x a := hy a hlt
        rw [hy']
        exact (hu a ha).2
      refine ⟨cylinder_14 (I.sup id + 1) x, ⟨mem_iUnion.2 ⟨I.sup id + 1, x, rfl⟩, hcyl.trans hsub⟩,
        fun i _ => rfl⟩
    · rintro ⟨U, hU, hxU⟩
      exact hU.2 hxU

/-- Engelking 7.3.14. For every infinite cardinal `𝔪` (`ℵ₀ ≤ 𝔪`), the Baire space `B(𝔪)` has
Brouwer-Čech dimension `Ind B(𝔪) = 0`. -/
theorem Ind_baireSpaceOfWeight_eq_zero (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    Ind (BaireSpaceOfWeight m) = ((0 : ℤ) : WithTop ℤ) := by
  have hX := isMetrizable_nat_pi_discreteSpace m hm
  have hle : Ind (BaireSpaceOfWeight m) ≤ ((0 : ℤ) : WithTop ℤ) := by
    refine Ind_le_zero_of_isMetrizable_isSigmaLocallyFinite_clopen_base hX isBase_cylinder_14
      ⟨fun n => Set.range (cylinder_14 (M := DiscreteSpace m) n), fun n =>
        locallyFiniteSet_cylinder_14 n, rfl⟩ ?_
    intro U hU
    obtain ⟨n, hn⟩ := mem_iUnion.1 hU
    obtain ⟨s, rfl⟩ := hn
    exact isClopen_cylinder_14 n s
  have hne : Nonempty (DiscreteSpace m) := by
    refine Cardinal.mk_ne_zero_iff.1 ?_
    rw [mk_discreteSpace]
    exact ne_of_gt (lt_of_lt_of_le Cardinal.aleph0_pos hm)
  have hge : ((0 : ℤ) : WithTop ℤ) ≤ Ind (BaireSpaceOfWeight m) := by
    classical
    unfold Ind levelValue
    split_ifs with h
    · rw [WithTop.coe_le_coe]
      have h0 : Nat.find h ≠ 0 := by
        intro h0
        have hs : IndLargeLEShift (Nat.find h) (BaireSpaceOfWeight m) := Nat.find_spec h
        rw [h0] at hs
        exact (not_isEmpty_iff.2 (inferInstance : Nonempty (ℕ → DiscreteSpace m))) hs
      omega
    · exact le_top
  exact le_antisymm hle hge

end Engelking
