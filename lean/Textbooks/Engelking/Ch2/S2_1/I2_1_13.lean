import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_1.I1_1_12
open Set Topology
namespace Engelking

/-- Engelking 2.1.13. If a locally finite closed cover `{F_s}` of `X` carries a family of
compatible continuous maps `f_s : F_s → Y`, then every combination `g` of the `f_s` is continuous
on `X`. -/
theorem continuous_of_isCombination_of_locallyFinite_closedCover
    {S : Type*} {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {F : S → Set X} (hcover : IsClosedCover F) (hlf : LocallyFiniteFamily F)
    (f : ∀ s, F s → Y) (hf : ∀ s, Continuous (f s)) (hcompat : AreCompatible F f)
    {g : X → Y} (hg : IsCombination F f g) :
    Continuous g := by
  -- For closed `K ⊆ Y`, `g⁻¹ K` is the union of the sets `B s = (f_s⁻¹ K)` viewed in X, each closed.
  -- Compatibility is already built into the combination `hg`, so the argument is not needed here.
  have _hcompat_unused := hcompat
  rw [continuous_iff_isClosed]
  intro K hK
  obtain ⟨B, hB⟩ : ∃ B : S → Set X, ∀ s, B s = Subtype.val '' (f s ⁻¹' K) := ⟨_, fun s => rfl⟩
  have hBsub : ∀ s, B s ⊆ F s := by
    intro s
    rw [hB s]
    rintro _ ⟨p, _, rfl⟩
    exact p.2
  -- `f_s⁻¹ K` is closed in `F_s`, and a closed subset of the closed set `F_s` is closed in `X`.
  have hBcl : ∀ s, IsClosed (B s) := by
    intro s
    rw [hB s]
    exact (hcover.2 s).isClosedMap_subtype_val _ (hK.preimage (hf s))
  -- Shrinking the sets keeps the family locally finite.
  have hBlf : LocallyFiniteFamily B := by
    intro x
    obtain ⟨U, hU, hfin⟩ := hlf x
    refine ⟨U, hU, hfin.subset ?_⟩
    intro s hs
    obtain ⟨y, hy1, hy2⟩ := hs
    exact ⟨y, hy1, hBsub s hy2⟩
  have hset : g ⁻¹' K = ⋃ s, B s := by
    ext x
    constructor
    · intro hx
      have hx' : x ∈ ⋃ s, F s := by
        rw [hcover.1]
        exact mem_univ x
      obtain ⟨s, hs⟩ := mem_iUnion.1 hx'
      have e : g x = f s ⟨x, hs⟩ := hg s ⟨x, hs⟩
      have hfs : f s ⟨x, hs⟩ ∈ K := by
        rw [← e]
        exact hx
      exact mem_iUnion.2 ⟨s, by rw [hB s]; exact ⟨⟨x, hs⟩, hfs, rfl⟩⟩
    · intro hx
      obtain ⟨s, hs⟩ := mem_iUnion.1 hx
      rw [hB s] at hs
      obtain ⟨p, hp, rfl⟩ := hs
      show g p.1 ∈ K
      have e : g p.1 = f s p := hg s p
      rw [e]
      exact hp
  rw [hset]
  exact isClosed_iUnion_of_locallyFiniteFamily hBlf hBcl

/-- Engelking 2.1.13. Under the same hypotheses, the combination of the compatible continuous
maps `f_s` exists and is a continuous map on `X`. -/
theorem exists_continuous_isCombination_of_locallyFinite_closedCover
    {S : Type*} {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {F : S → Set X} (hcover : IsClosedCover F) (hlf : LocallyFiniteFamily F)
    (f : ∀ s, F s → Y) (hf : ∀ s, Continuous (f s)) (hcompat : AreCompatible F f) :
    ∃ g : X → Y, IsCombination F f g ∧ Continuous g := by
  -- The combination exists by the glossary bridge, and it is continuous by the previous item.
  obtain ⟨g, hg⟩ := exists_isCombination hcover.1 f hcompat
  exact ⟨g, hg, continuous_of_isCombination_of_locallyFinite_closedCover hcover hlf f hf hcompat hg⟩

end Engelking
