import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_1.I2_1_11
import Engelking.Ch2.S2_1.I2_1_13
import Engelking.Ch2.S2_1.I2_1_15
open Set Topology
namespace Engelking

/-- Engelking 3.7.7. Let `X` be a Hausdorff space covered by finitely many sets `A_1, …, A_k`, and
let `f_i : A_i → Y` be compatible mappings whose combination `f` is continuous. If every `f_i` is
perfect, then the combination `f` is perfect. -/
theorem isPerfectMapping_combination_of_finite_cover {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    (k : ℕ) (A : Fin k → Set X) (hA : IsCover A)
    (f : ∀ i, A i → Y) (hf : AreCompatible A f)
    (g : X → Y) (hg : IsCombination A f g) (hgc : Continuous g)
    (hfp : ∀ i, IsPerfectMapping (f i)) :
    IsPerfectMapping g := by
  -- Closedness of `g` comes from the gluing lemma for closed maps; the finite cover makes the
  -- family of ranges locally finite.
  have hclosed : IsClosedMapping g :=
    isClosedMapping_of_isCombination_of_forall_isClosedMapping_locallyFinite_range hA f hf
      (fun i => (hfp i).isAlmostPerfectMapping.1) (locallyFiniteFamily_of_finite _) hg hgc
  -- Each fibre of `g` is the finite union of the (compact) fibres of the `f i`.
  have hfib : ∀ y : Y, IsCompact (g ⁻¹' {y}) := by
    intro y
    have hset : g ⁻¹' {y} = ⋃ i, Subtype.val '' (f i ⁻¹' {y}) := by
      ext x
      constructor
      · intro hx
        obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hA x
        refine mem_iUnion.2 ⟨i, ⟨⟨x, hi⟩, ?_, rfl⟩⟩
        exact (hg i ⟨x, hi⟩).symm.trans hx
      · intro hx
        obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.1 hx
        show g p.1 = y
        rw [hg i p]
        exact hp
    rw [hset]
    exact isCompact_iUnion fun i =>
      ((hfp i).isAlmostPerfectMapping.2 y).image continuous_subtype_val
  exact ⟨inferInstance, hclosed, hfib⟩

end Engelking
