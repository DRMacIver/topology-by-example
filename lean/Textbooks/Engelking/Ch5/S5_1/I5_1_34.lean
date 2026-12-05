import Engelking.Glossary.Ch5
import Engelking.Ch3.S3_7.I3_7_22
import Engelking.Ch5.S5_1.I5_1_30
import Engelking.Ch5.S5_1.I5_1_33
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.34. If a space is covered by a locally finite family of closed paracompact subspaces,
then the space is paracompact. No separation axiom is assumed on `X`: the Hausdorff property of `X`
follows from the hypotheses, since the map from the disjoint sum of the pieces onto `X` is perfect and the
disjoint sum is Hausdorff. -/
theorem isParacompact_of_locallyFinite_closedCover {X : Type u} [TopologicalSpace X]
    {S : Type u} (A : S → Set X) (hA : IsClosedCover A) (hlf : LocallyFiniteFamily A)
    (hpar : ∀ s, IsParacompact ↥(A s)) : IsParacompact X := by
  -- The disjoint sum of the pieces is paracompact (5.1.30).
  have hsig : IsParacompact (Σ s, ↥(A s)) :=
    isParacompact_sigma_iff (X := fun s => ↥(A s)) |>.2 hpar
  obtain ⟨hcov, hAcl⟩ := hA
  have hLF : LocallyFinite A := locallyFiniteFamily_iff.1 hlf
  -- The folding map from the sum onto `X` is continuous.
  have hcont : Continuous (fun p : (Σ s, ↥(A s)) => p.2.val) :=
    continuous_sigma fun s => continuous_subtype_val
  -- It is a closed map: the image of a closed set is a locally finite union of closed sets.
  have hcl : ∀ C : Set (Σ s, ↥(A s)), IsClosed C →
      IsClosed ((fun p : (Σ s, ↥(A s)) => p.2.val) '' C) := by
    intro C hC
    have hEq : (fun p : (Σ s, ↥(A s)) => p.2.val) '' C
        = ⋃ s, Subtype.val '' ((fun y : ↥(A s) => (⟨s, y⟩ : Σ s, ↥(A s))) ⁻¹' C) := by
      ext x
      constructor
      · rintro ⟨⟨s, y⟩, hp, rfl⟩
        exact Set.mem_iUnion.2 ⟨s, y, hp, rfl⟩
      · intro hx
        obtain ⟨s, y, hp, rfl⟩ := Set.mem_iUnion.1 hx
        exact ⟨⟨s, y⟩, hp, rfl⟩
    rw [hEq]
    refine LocallyFinite.isClosed_iUnion (hLF.subset fun s => ?_) fun s => ?_
    · rintro _ ⟨y, _, rfl⟩
      exact y.2
    · exact (hAcl s).isClosedEmbedding_subtypeVal.isClosedMap _
        (hC.preimage continuous_sigmaMk)
  -- The folding map is surjective, since the pieces cover `X`.
  have hsurj : Function.Surjective (fun p : (Σ s, ↥(A s)) => p.2.val) := by
    intro x
    have hx : x ∈ ⋃ s, A s := hcov ▸ Set.mem_univ x
    obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
    exact ⟨⟨s, ⟨x, hs⟩⟩, rfl⟩
  -- A closed mapping onto `X` from a paracompact space gives paracompactness (5.1.33).
  exact isParacompact_of_isClosedMapping_surjective hsig (fun p : (Σ s, ↥(A s)) => p.2.val)
    (isClosedMapping_iff.2 ⟨hcont, fun C hC => hcl C hC⟩) hsurj

end Engelking
