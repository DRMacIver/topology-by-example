import Engelking.Glossary.Ch5
import Engelking.Ch1.S1_1.I1_1_11
import Engelking.Ch5.S5_1.I5_1_7
import Engelking.Ch5.S5_1.I5_1_24
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.25. A paracompact space which contains a dense subspace with the Lindelöf property
is itself a Lindelöf space. -/
theorem isLindelofSpace_of_isParacompact_dense_lindelof_subspace {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (A : Set X) (hA : Dense A) (hAL : IsLindelofSpace ↥A) :
    IsLindelofSpace X := by
  -- A paracompact space is Hausdorff and normal, hence regular.
  obtain ⟨hT2, hPC⟩ := isParacompact_iff.1 hX
  have : T2Space X := hT2
  have : ParacompactSpace X := hPC
  have : NormalSpace X := NormalSpace.of_paracompactSpace_r1Space
  refine ⟨isRegularSpace_iff_t3Space.2 (by infer_instance), ?_⟩
  intro S U hU
  -- Step 1: a locally finite open shrinking `{V s}` with `closure (V s) ⊆ U s` (5.1.7).
  obtain ⟨V, _, hVcov, hVlf, hVcl⟩ :=
    exists_locallyFinite_open_cover_closure_subset hX U hU.2 hU.1
  -- Step 2: the indices `s` whose members meet `A` form a countable set (5.1.24 in the
  -- Lindelöf subspace `A`, where the traces `A ∩ V s` are locally finite and nonempty).
  have hLFA : LocallyFinite
      (fun s : {s : S // (A ∩ V s).Nonempty} => (Subtype.val ⁻¹' V s.1 : Set ↥A)) := by
    intro x
    obtain ⟨t, ht, hfin⟩ := locallyFiniteFamily_iff.1 hVlf (x : X)
    refine ⟨Subtype.val ⁻¹' t, continuous_subtype_val.continuousAt.preimage_mem_nhds ht, ?_⟩
    refine (Set.Finite.preimage Subtype.val_injective.injOn hfin).subset ?_
    intro p hp
    obtain ⟨y, hyV, hyt⟩ := hp
    show (V p.1 ∩ t).Nonempty
    exact ⟨y.1, hyV, hyt⟩
  have hne : ∀ s : {s : S // (A ∩ V s).Nonempty},
      (Subtype.val ⁻¹' V s.1 : Set ↥A).Nonempty := by
    rintro ⟨s, a, ha⟩
    exact ⟨⟨a, ha.1⟩, ha.2⟩
  have hcount : Countable {s : S // (A ∩ V s).Nonempty} :=
    countable_index_of_locallyFiniteFamily_of_isLindelofSpace hAL (locallyFiniteFamily_iff.2 hLFA) hne
  have := hcount
  -- Step 3: the union of the members meeting `A` contains `A`.
  have hAsub : A ⊆ ⋃ s : {s : S // (A ∩ V s).Nonempty}, V s.1 := by
    intro a ha
    have hav : a ∈ ⋃ s, V s := by
      rw [hVcov]
      exact mem_univ a
    obtain ⟨s, has⟩ := mem_iUnion.1 hav
    exact mem_iUnion.2 ⟨⟨s, a, ha, has⟩, has⟩
  -- Step 4: closure commutes with this (locally finite) union, by Engelking 1.1.11.
  have hLF' : LocallyFiniteFamily (fun s : {s : S // (A ∩ V s).Nonempty} => V s.1) := by
    intro x
    obtain ⟨U', hU', hfin⟩ := hVlf x
    exact ⟨U', hU', (Set.Finite.preimage Subtype.val_injective.injOn hfin).subset fun s hs => hs⟩
  have hcl : closure (⋃ s : {s : S // (A ∩ V s).Nonempty}, V s.1)
      = ⋃ s : {s : S // (A ∩ V s).Nonempty}, closure (V s.1) :=
    closure_iUnion_eq_iUnion_closure_of_locallyFiniteFamily _ hLF'
  -- Step 5: `X = closure A` lies in the union of closures, which lies in the union of the `U s`.
  refine ⟨Set.range (Subtype.val : {s : S // (A ∩ V s).Nonempty} → S), Set.countable_range _, ?_⟩
  rw [Set.biUnion_range]
  refine eq_univ_of_forall fun x => ?_
  have hxU : x ∈ closure (⋃ s : {s : S // (A ∩ V s).Nonempty}, V s.1) :=
    closure_mono hAsub (hA x)
  rw [hcl] at hxU
  obtain ⟨s, hs⟩ := mem_iUnion.1 hxU
  exact mem_iUnion.2 ⟨s, hVcl s.1 hs⟩

end Engelking
