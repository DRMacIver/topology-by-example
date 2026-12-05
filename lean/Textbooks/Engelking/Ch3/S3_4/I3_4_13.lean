import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_5.I1_5_5
import Engelking.Ch3.S3_1.I3_1_6
import Engelking.Ch3.S3_1.I3_1_10
import Engelking.Ch3.S3_4.I3_4_12
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.4.13. If `Y` is a regular space, then the function space `Y^X = C(X, Y)`, with the
compact-open topology, is also regular. -/
theorem isRegularSpace_compactOpen_of_isRegularSpace (X : Type u) (Y : Type u)
    [TopologicalSpace X] [TopologicalSpace Y] (hY : IsRegularSpace Y) :
    @IsRegularSpace C(X, Y) ContinuousMap.compactOpen := by
  -- `T₁` part: the compact-open topology inherits `T₁` from `Y`.
  have hY1 : T1Space Y := hY.1
  have hT1 : T1Space C(X, Y) := inferInstance
  -- The sets `M(C, U)` with `C` compact and `U` open form a subbase of the compact-open topology.
  have hP : IsSubbase {S : Set C(X, Y) | ∃ (C : Set X) (U : Set Y),
      IsCompact C ∧ IsOpen U ∧ S = Mset C U} := by
    rw [isSubbase_iff]
    refine ⟨?_, compactOpen_eq_generateFrom_Mset, ?_⟩
    · rintro _ ⟨C, U, hC, hU, rfl⟩
      exact isOpen_Mset_of_compact hC hU
    · refine eq_univ_of_forall fun f => ?_
      exact ⟨Mset ∅ univ, ⟨∅, univ, isCompact_empty, isOpen_univ, rfl⟩,
        mem_Mset_iff.2 fun x hx => by simp at hx⟩
  -- By 1.5.5 it suffices to check the closure condition on subbasic neighbourhoods.
  refine (isRegularSpace_iff_closure_subset_of_mem_isSubbase hT1 _ hP).2 ?_
  rintro f _ ⟨C, W, hC, hW, rfl⟩ hfV
  have hfW : ∀ x ∈ C, f x ∈ W := mem_Mset_iff.1 hfV.2
  -- `f(C)` is compact and misses the closed set `Y \ W`.
  have hA : IsCompact (f '' C) := hC.image f.continuous
  have hB : IsClosed Wᶜ := hW.isClosed_compl
  have hAB : f '' C ∩ Wᶜ = ∅ :=
    Set.eq_empty_iff_forall_notMem.2 fun y ⟨⟨x, hx, hxy⟩, hy⟩ => hy (hxy ▸ hfW x hx)
  -- Regularity of `Y` gives open `U ⊇ f(C)` and `V ⊇ Y \ W` with `U ∩ V = ∅`.
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    isCompact_isClosed_separated_of_isRegularSpace hY hA hB hAB
  -- Then `closure U ⊆ W`.
  have hclU : closure U ⊆ W := by
    have h1 : closure U ⊆ Vᶜ :=
      closure_minimal (fun y hy hyV => Set.eq_empty_iff_forall_notMem.1 hUV y ⟨hy, hyV⟩)
        hV.isClosed_compl
    intro y hy
    by_contra hyW
    exact h1 hy (hBV hyW)
  refine ⟨Mset C U, ⟨isOpen_Mset_of_compact hC hU, mem_Mset_iff.2 fun x hx => hAU ⟨x, hx, rfl⟩⟩, ?_⟩
  have hmono : Mset C U ⊆ Mset C (closure U) :=
    fun g hg => mem_Mset_iff.2 fun x hx => subset_closure (mem_Mset_iff.1 hg x hx)
  have hclosedM : IsClosed (Mset C (closure U)) :=
    isClosed_Mset_compactOpen C isClosed_closure
  have hsub : Mset C (closure U) ⊆ Mset C W :=
    fun g hg => mem_Mset_iff.2 fun x hx => hclU (mem_Mset_iff.1 hg x hx)
  exact (closure_minimal hmono hclosedM).trans hsub

end Engelking
