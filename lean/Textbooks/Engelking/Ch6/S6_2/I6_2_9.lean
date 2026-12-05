import Engelking.Glossary.Ch6
import Engelking.Ch3.S3_1.I3_1_5
import Engelking.Ch6.S6_1.I6_1_23
open Set Topology
namespace Engelking

universe u

/-- Key step of 6.2.9: inside a neighbourhood `U` of `x` with compact closure, the clopen
subsets of `closure U` containing `x` (in the subspace) meet in `{x}` only, because the component of
`x` is a point (`X` is hereditarily disconnected) and 6.1.23 identifies it with the quasi-component.
Finite reduction (3.1.5) then gives a clopen set inside any open `V ∋ x`. -/
private theorem exists_clopen_between_of_compact_closure {X : Type u} [TopologicalSpace X]
    (hTD : TotallyDisconnectedSpace X) {U : Set X} (hUo : IsOpen U)
    (hUc : IsCompactSpace ↥(closure U)) (x : X) (hxU : x ∈ U) (V : Set X) (hV : IsOpen V)
    (hxV : x ∈ V) : ∃ C : Set X, IsClopen C ∧ x ∈ C ∧ C ⊆ V := by
  have hWo : IsOpen (U ∩ V) := hUo.inter hV
  have hWU : U ∩ V ⊆ closure U := fun y hy => subset_closure hy.1
  obtain ⟨x', hx'⟩ : ∃ x' : ↥(closure U), x'.1 = x :=
    ⟨⟨x, subset_closure hxU⟩, rfl⟩
  -- The open set `U ∩ V` pulled back to the compact space `closure U`.
  have hW'o : IsOpen (Subtype.val ⁻¹' (U ∩ V) : Set ↥(closure U)) :=
    hWo.preimage continuous_subtype_val
  have hx'W' : x' ∈ (Subtype.val ⁻¹' (U ∩ V) : Set ↥(closure U)) := by
    show x'.1 ∈ U ∩ V
    rw [hx']
    exact ⟨hxU, hxV⟩
  -- 6.1.23 with hereditary disconnectedness: the quasi-component of `x'` is `{x'}`.
  have hqc : quasiComponent x' = {x'} := by
    rw [← connectedComponent_eq_quasiComponent_of_isCompactSpace hUc x']
    exact (totallyDisconnectedSpace_iff_connectedComponent_singleton.1 inferInstance) x'
  -- Every clopen set containing `x'` meets the family in a set containing `x'` only.
  have hinter : (⋂ s : {F : Set ↥(closure U) // IsClopen F ∧ x' ∈ F}, s.1)
      ⊆ (Subtype.val ⁻¹' (U ∩ V) : Set ↥(closure U)) := by
    intro y hy
    have hyq : y ∈ quasiComponent x' := by
      rw [mem_quasiComponent]
      intro F hF hxF
      exact mem_iInter.1 hy ⟨F, hF, hxF⟩
    rw [hqc, mem_singleton_iff] at hyq
    rw [hyq]
    exact hx'W'
  -- Corollary 3.1.5 in the compact space `closure U`.
  obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_compactSpace hW'o hUc
    (fun s : {F : Set ↥(closure U) // IsClopen F ∧ x' ∈ F} => s.1)
    (fun s => s.2.1.isClosed) hinter
  have hFcl : IsClopen (⋂ s ∈ T, s.1) :=
    isClopen_biInter_finset (f := fun s : {F : Set ↥(closure U) // IsClopen F ∧ x' ∈ F} => s.1)
      (fun s _ => s.2.1)
  have hxF : x' ∈ ⋂ s ∈ T, s.1 := mem_iInter₂.2 fun s _ => s.2.2
  generalize hFdef : (⋂ s ∈ T, s.1) = F at hFcl hxF hT
  -- Transfer back to `X`: `F` is the trace of an open set `O`, and `val '' F = O ∩ (U ∩ V)`.
  obtain ⟨O, hO, hOF⟩ := isOpen_induced_iff.1 hFcl.isOpen
  have hC_eq : Subtype.val '' F = O ∩ (U ∩ V) := by
    ext y
    constructor
    · rintro ⟨f, hf, rfl⟩
      have hfO : (f : X) ∈ O := by
        rw [← hOF] at hf
        exact hf
      exact ⟨hfO, hT hf⟩
    · rintro ⟨hyO, hyW⟩
      refine ⟨⟨y, hWU hyW⟩, ?_, rfl⟩
      rw [← hOF]
      exact hyO
  have hclosed : IsClosed (Subtype.val '' F) :=
    (isClosed_closure.isClosedEmbedding_subtypeVal).isClosedMap F hFcl.isClosed
  have hxC : x ∈ O ∩ (U ∩ V) := by
    refine ⟨?_, hxU, hxV⟩
    rw [← hOF] at hxF
    rw [← hx']
    exact hxF
  refine ⟨O ∩ (U ∩ V), ⟨?_, hO.inter hWo⟩, hxC, fun y hy => hy.2.2⟩
  rw [← hC_eq]
  exact hclosed

/-- Engelking 6.2.9. A non-empty, hereditarily disconnected, locally compact space is zero-dimensional. -/
theorem isZeroDimensional_of_nonempty_totallyDisconnected_isLocallyCompact {X : Type u}
    [TopologicalSpace X] (hne : Nonempty X) (hX : TotallyDisconnectedSpace X)
    (hL : IsLocallyCompactSpace X) : IsZeroDimensional X := by
  -- T1: the closure of a point is connected, hence a single point.
  have ht1 : T1Space X := by
    refine ⟨fun x => isClosed_of_closure_subset fun z hz => ?_⟩
    have hsub : (closure ({x} : Set X)).Subsingleton :=
      (hereditarilyDisconnected_iff.1 hX) _ (isPreconnected_singleton (x := x)).closure
    have hxz := hsub (subset_closure (mem_singleton x)) hz
    rw [mem_singleton_iff]
    exact hxz.symm
  -- Clopen base.
  have hbase : ∀ x : X, ∀ V : Set X, IsOpen V → x ∈ V →
      ∃ C : Set X, IsClopen C ∧ x ∈ C ∧ C ⊆ V := by
    intro x V hV hxV
    obtain ⟨U, ⟨hUo, hxU⟩, hUc⟩ := hL x
    exact exists_clopen_between_of_compact_closure hX hUo hUc x hxU V hV hxV
  refine ⟨hne, ht1, {C : Set X | IsClopen C}, ⟨fun C hC => hC.isOpen, ?_⟩, fun C hC => hC⟩
  intro V hV _
  refine ⟨{C : Set X | IsClopen C ∧ C ⊆ V}, fun C hC => hC.1, ?_⟩
  ext y
  constructor
  · intro hy
    obtain ⟨C, hC, hyC, hCV⟩ := hbase y V hV hy
    exact ⟨C, ⟨hC, hCV⟩, hyC⟩
  · rintro ⟨C, ⟨_, hCV⟩, hyC⟩
    exact hCV hyC

end Engelking
