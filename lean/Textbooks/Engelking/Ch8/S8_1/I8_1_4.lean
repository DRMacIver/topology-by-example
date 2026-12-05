import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.4. If the topology of `X` is induced by a uniformity `𝒰`, then a point `x` lies in the
closure of `A` exactly when every `𝒰`-ball `B(x, V)` about `x` meets `A`. -/
theorem mem_closure_iff_inter_ball_nonempty_of_isUniformityOnSpace {X : Type u} [TopologicalSpace X]
    (U : Set (Set (X × X))) (hU : IsUniformityOnSpace X U) (x : X) (A : Set X) :
    x ∈ closure A ↔ ∀ V ∈ U, (A ∩ ballOf x V).Nonempty := by
  obtain ⟨hUnif, hInd⟩ := hU
  constructor
  · intro hx V hV
    -- The set `O` of points `y` whose `U`-ball lies inside `B(x, V)` is open and contains `x`.
    let O : Set X := {y | ∃ W ∈ U, ballOf y W ⊆ ballOf x V}
    have hxO : x ∈ O := ⟨V, hV, subset_rfl⟩
    have hOopen : IsOpen[inferInstance] O := by
      refine (hInd O).2 ?_
      intro y hy
      obtain ⟨W₀, hW₀, hsub⟩ := hy
      obtain ⟨W', hW', hcomp⟩ := hUnif.comp W₀ hW₀
      refine ⟨W', hW', fun z hz => ⟨W', hW', fun w hw => ?_⟩⟩
      apply hsub
      exact hcomp ⟨z, hz, hw⟩
    have hOsub : ∀ y ∈ O, y ∈ ballOf x V := by
      intro y hy
      obtain ⟨W₀, hW₀, hsub⟩ := hy
      apply hsub
      exact (hUnif.diag W₀ hW₀).1 rfl
    obtain ⟨y, hyO, hyA⟩ := mem_closure_iff.1 hx O hOopen hxO
    exact ⟨y, hyA, hOsub y hyO⟩
  · intro h
    rw [mem_closure_iff]
    intro G hG hxG
    obtain ⟨V, hV, hsub⟩ := (hInd G).1 hG x hxG
    obtain ⟨y, hyA, hyB⟩ := h V hV
    exact ⟨y, hsub hyB, hyA⟩

end Engelking
