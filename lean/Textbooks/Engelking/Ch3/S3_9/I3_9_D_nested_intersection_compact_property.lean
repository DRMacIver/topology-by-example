import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_5
import Engelking.Ch3.S3_9.I3_9_5

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.9.D.nested-intersection-compact-property (claim (1)). Inside the Čech–Stone compactification `βX`
of a Tychonoff space `X`, let `U n` and `G n` be sets with `closure (U (n+1)) ⊆ U n ∩ G (n+1)`, as in the proof of
Theorem 3.9.5, and put `Z = ⋂ₙ closure (U (n+1))`. Then every open set `V` of `βX` containing `Z` contains some
`U (n+1)`. The proof uses only the compactness of `βX` and the nested-closure condition; no openness or
neighbourhood assumptions on the `U n` or `G n` are needed. -/
theorem betaCompactification_nested_closures_eventually_subset {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (U G : ℕ → Set (betaCompactification X hX).Y)
    (hcl : ∀ n : ℕ, closure (U (n + 1)) ⊆ U n ∩ G (n + 1))
    (V : Set (betaCompactification X hX).Y) (hV : IsOpen V)
    (hZ : (⋂ n : ℕ, closure (U (n + 1))) ⊆ V) :
    ∃ n : ℕ, U (n + 1) ⊆ V := by
  -- The closures `closure (U (n+1))` are closed and decreasing, and their intersection lies in the
  -- open set `V`; compactness of `βX` gives finitely many of them already inside `V`.
  set F : ℕ → Set (betaCompactification X hX).Y := fun n => closure (U (n + 1)) with hFdef
  have hanti : Antitone F := by
    refine antitone_nat_of_succ_le (fun n => ?_)
    exact (hcl (n + 1)).trans (inter_subset_left.trans subset_closure)
  obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_compactSpace hV
    (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩) F (fun n => isClosed_closure) hZ
  refine ⟨T.sup id, ?_⟩
  -- The closure at the largest index is contained in every member of the finite family, hence in `V`.
  have hsub : F (T.sup id) ⊆ V :=
    (Set.subset_iInter₂ fun (n : ℕ) (hn : n ∈ T) => hanti (Finset.le_sup (f := id) hn)).trans hT
  exact subset_closure.trans hsub

end Engelking
