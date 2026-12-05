import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_22
import Engelking.Ch3.S3_7.I3_7_3
import Engelking.Ch3.S3_7.I3_7_9
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.11. Let `f_s : X → Y_s` (`s ∈ S`) be continuous. If for some index `s₀` the
mapping `f_{s₀}` is perfect and every `Y_s` with `s ≠ s₀` is Hausdorff, then the diagonal
`△_{s∈S} f_s` is a perfect mapping. -/
theorem isPerfectMapping_diagonalMap_of_exists_perfect {X : Type u} [TopologicalSpace X]
    {S : Type u} {Y : S → Type u} [∀ s, TopologicalSpace (Y s)] {f : ∀ s, X → Y s}
    (hf : ∀ s, Continuous (f s))
    (hex : ∃ s₀ : S, IsPerfectMapping (f s₀) ∧ ∀ s : S, s ≠ s₀ → T2Space (Y s)) :
    IsPerfectMapping (diagonalMap f) := by
  classical
  obtain ⟨s₀, hperf, hT2⟩ := hex
  -- The domain `X` is Hausdorff, since `f s₀` is perfect.
  have hX : T2Space X := hperf.t2Space
  have hPP : IsProperMap (f s₀) := (isPerfectMapping_iff_isProperMap.1 hperf).2
  -- The remaining coordinates form one Hausdorff factor `Z`. The diagonal then factors as
  -- `X → X × Z → Y_{s₀} × Z ≅ ∏ Y_s`, where the first map is a closed embedding.
  have hYT2 : ∀ s : {s // s ≠ s₀}, T2Space (Y s.1) := fun s => hT2 s.1 s.2
  have : T2Space (∀ s : {s // s ≠ s₀}, Y s.1) := inferInstance
  let g : X → (∀ s : {s // s ≠ s₀}, Y s.1) := fun x s => f s.1 x
  have hg : Continuous g := continuous_pi fun s => hf s.1
  -- `x ↦ (x, g x)` is a closed embedding, since its target is Hausdorff.
  have hP : IsClosedEmbedding (fun x : X => (x, g x)) := by
    refine ⟨isEmbedding_graph hg, ?_⟩
    convert hg.isClosed_graph using 1
    ext ⟨a, b⟩
    simp [Function.graph, eq_comm]
  have hQ : IsProperMap (Prod.map (f s₀) (id : (∀ s : {s // s ≠ s₀}, Y s.1) → _)) :=
    hPP.prodMap isProperMap_id
  let e := Homeomorph.piSplitAt s₀ Y
  have hF : diagonalMap f = e.symm ∘ (Prod.map (f s₀) id ∘ fun x : X => (x, g x)) := by
    funext x
    ext s
    by_cases hs : s = s₀
    · subst hs
      simp [diagonalMap, e, g]
    · simp [diagonalMap, e, g, hs]
  have hproper : IsProperMap (diagonalMap f) := by
    rw [hF]
    exact e.symm.isProperMap.comp (hQ.comp hP.isProperMap)
  exact isPerfectMapping_iff_isProperMap.2 ⟨hX, hproper⟩

end Engelking
