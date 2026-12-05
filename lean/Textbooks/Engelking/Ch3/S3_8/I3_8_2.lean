import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_5.I1_5_15
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.2. A Lindelöf space is a normal space. -/
theorem isNormalSpace_of_isLindelofSpace (X : Type u) [TopologicalSpace X]
    (hX : IsLindelofSpace X) : IsNormalSpace X := by
  classical
  obtain ⟨hreg, hcount⟩ := hX
  -- Regularity in the form: a point of an open set has an open neighbourhood whose closure lies inside.
  have hloc : ∀ x : X, ∀ W : Set X, IsOpen W → x ∈ W →
      ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ closure U ⊆ W := by
    intro x W hW hxW
    obtain ⟨U₁, U₂, hU₁, hU₂, hxU₁, hWU₂, hdisj⟩ := hreg.2 x Wᶜ hW.isClosed_compl (fun h => h hxW)
    refine ⟨U₁, hU₁, hxU₁, ?_⟩
    have hsub : U₁ ⊆ U₂ᶜ := fun y hy hy2 =>
      Set.disjoint_left.1 (Set.disjoint_iff_inter_eq_empty.2 hdisj) hy hy2
    have h2 : U₂ᶜ ⊆ W := fun y hy => by_contra fun hyW => hy (hWU₂ hyW)
    exact (closure_minimal hsub hU₂.isClosed_compl).trans h2
  -- The sequence property of Lemma 1.5.15.
  refine isNormalSpace_of_forall_exists_seq_closure_subset hreg.1 ?_
  intro F W hF hW hFW
  choose! U hUo hxU hUW using fun x (hx : x ∈ W) => hloc x W hW hx
  -- The open cover `(X \ F) ∪ {U_x}_{x ∈ F}`, indexed by `X`.
  obtain ⟨V, hV⟩ : ∃ V : X → Set X, ∀ y, V y = if y ∈ F then U y else Fᶜ :=
    ⟨_, fun _ => rfl⟩
  have hVo : ∀ y, IsOpen (V y) := by
    intro y
    by_cases hy : y ∈ F
    · simp only [hV, hy, ↓reduceIte]; exact hUo y (hFW hy)
    · simp only [hV, hy, ↓reduceIte]; exact hF.isOpen_compl
  have hcov : ⋃ y, V y = univ := by
    refine eq_univ_of_forall fun z => Set.mem_iUnion.2 ?_
    by_cases hz : z ∈ F
    · exact ⟨z, by simp only [hV, hz, ↓reduceIte]; exact hxU z (hFW hz)⟩
    · exact ⟨z, by simp only [hV, hz, ↓reduceIte]; exact hz⟩
  obtain ⟨T, hTc, hTcov⟩ := hcount V ⟨hcov, hVo⟩
  -- Every point of `F` lies in some `U_s` with `s ∈ T ∩ F`.
  have hkey : ∀ z ∈ F, ∃ s, s ∈ T ∩ F ∧ z ∈ U s := by
    intro z hz
    have hz' : z ∈ ⋃ s ∈ T, V s := by rw [hTcov]; trivial
    obtain ⟨s, hsT, hzs⟩ := Set.mem_iUnion₂.1 hz'
    by_cases hsF : s ∈ F
    · refine ⟨s, ⟨hsT, hsF⟩, ?_⟩
      simp only [hV, hsF, ↓reduceIte] at hzs
      exact hzs
    · exfalso
      simp only [hV, hsF, ↓reduceIte] at hzs
      exact hzs hz
  have hC : (T ∩ F).Countable := hTc.mono Set.inter_subset_left
  by_cases hne : (T ∩ F).Nonempty
  · obtain ⟨f, hf⟩ := hC.exists_eq_range hne
    have hfF : ∀ n, f n ∈ F := by
      intro n
      have hmem : f n ∈ T ∩ F := by rw [hf]; exact ⟨n, rfl⟩
      exact hmem.2
    refine ⟨fun n => U (f n), fun n => hUo (f n) (hFW (hfF n)), ?_,
      fun n => hUW (f n) (hFW (hfF n))⟩
    intro z hz
    obtain ⟨s, hs, hzs⟩ := hkey z hz
    rw [hf] at hs
    obtain ⟨n, rfl⟩ := hs
    exact Set.mem_iUnion.2 ⟨n, hzs⟩
  · refine ⟨fun _ => ∅, fun _ => isOpen_empty, ?_, fun _ => by simp⟩
    intro z hz
    obtain ⟨s, hs, _⟩ := hkey z hz
    exact absurd ⟨s, hs⟩ hne

end Engelking
