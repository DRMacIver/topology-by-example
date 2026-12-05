import Engelking.Glossary.Ch5
import Engelking.Ch1.S1_1.I1_1_11
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.4. In a paracompact space, if each point of a closed set `B` can be separated from a
closed set `A` by a pair of disjoint open sets (one containing `A`, one containing the point), then the
whole of `B` and the whole of `A` can be separated by a pair of disjoint open sets. -/
theorem exists_open_separation_of_isParacompact {X : Type u} [TopologicalSpace X] (hX : IsParacompact X)
    (A B : Set X) (hA : IsClosed A) (hB : IsClosed B)
    (hsep : ∀ x ∈ B, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ x ∈ V ∧ U ∩ V = ∅) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  classical
  -- Closedness of `A` is not needed for this argument.
  have _hAclosed : IsClosed A := hA
  obtain ⟨-, hpara⟩ := hX
  -- Choose, for each point of `B`, its pair of open sets `U x`, `V x`.
  have hsep' : ∀ x : B, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ (x : X) ∈ V ∧ U ∩ V = ∅ :=
    fun x => hsep x x.2
  choose U V hUo hVo hAU hxV hUV using hsep'
  -- The open cover `{V_x}_{x ∈ B} ∪ {X \ B}`, indexed by `Option B`.
  let C : Option B → Set X := fun o => Option.elim o Bᶜ V
  have hCo : IsOpenCover C := by
    refine ⟨Set.eq_univ_of_forall fun y => ?_, fun o => ?_⟩
    · simp only [mem_iUnion]
      by_cases hy : y ∈ B
      · exact ⟨some ⟨y, hy⟩, hxV ⟨y, hy⟩⟩
      · exact ⟨none, hy⟩
    · rcases o with _ | x
      · exact hB.isOpen_compl
      · exact hVo x
  -- Take a locally finite open refinement `{W_t}_{t ∈ T}`.
  obtain ⟨T, W, hWc, hR, hlf⟩ := hpara (Option B) C hCo
  have hlf' : LocallyFinite W := locallyFiniteFamily_iff.1 hlf
  -- Every `W t` meeting `B` lies inside some `V x`, since it cannot lie inside `X \ B`.
  have hkey : ∀ t, (B ∩ W t).Nonempty → ∃ x : B, W t ⊆ V x := by
    intro t ht
    obtain ⟨o, ho⟩ := hR t
    rcases o with _ | x
    · obtain ⟨y, hyB, hyW⟩ := ht
      have hyn : y ∉ B := ho hyW
      exact absurd hyB hyn
    · exact ⟨x, ho⟩
  -- Discard the sets `W t` not meeting `B`.
  obtain ⟨W', hW'1, hW'2⟩ : ∃ W' : T → Set X, (∀ t, (B ∩ W t).Nonempty → W' t = W t) ∧
      (∀ t, ¬ (B ∩ W t).Nonempty → W' t = ∅) :=
    ⟨fun t => if (B ∩ W t).Nonempty then W t else ∅, fun t h => by simp [h], fun t h => by simp [h]⟩
  have hW'sub : ∀ t, W' t ⊆ W t := by
    intro t
    by_cases h : (B ∩ W t).Nonempty
    · rw [hW'1 t h]
    · rw [hW'2 t h]
      exact Set.empty_subset _
  have hW'open : ∀ t, IsOpen (W' t) := by
    intro t
    by_cases h : (B ∩ W t).Nonempty
    · rw [hW'1 t h]
      exact hWc.2 t
    · rw [hW'2 t h]
      exact isOpen_empty
  -- The sets `W' t` still cover `B`.
  have hW'cov : ∀ y ∈ B, ∃ t, y ∈ W' t := by
    intro y hy
    have hyU : y ∈ ⋃ s, W s := by
      rw [hWc.1]
      trivial
    obtain ⟨t, ht⟩ := mem_iUnion.1 hyU
    exact ⟨t, by rw [hW'1 t ⟨y, hy, ht⟩]; exact ht⟩
  -- No `W' t` meets `A` in its closure.
  have hAcl : ∀ t, ∀ y ∈ A, y ∉ closure (W' t) := by
    intro t y hyA hycl
    by_cases h : (B ∩ W t).Nonempty
    · rw [hW'1 t h] at hycl
      obtain ⟨x, hx⟩ := hkey t h
      have hyV : y ∈ closure (V x) := closure_mono hx hycl
      have hne : (closure (V x) ∩ U x).Nonempty := ⟨y, hyV, hAU x hyA⟩
      rw [closure_inter_open_nonempty_iff (hUo x)] at hne
      obtain ⟨z, hzV, hzU⟩ := hne
      have hz : z ∈ U x ∩ V x := ⟨hzU, hzV⟩
      simp [hUV x] at hz
    · rw [hW'2 t h] at hycl
      simp at hycl
  have hlfW' : LocallyFinite W' := hlf'.subset hW'sub
  have hclosed : IsClosed (⋃ t, closure (W' t)) :=
    hlfW'.closure.isClosed_iUnion fun t => isClosed_closure
  refine ⟨(⋃ t, closure (W' t))ᶜ, ⋃ t, W' t, hclosed.isOpen_compl, isOpen_iUnion hW'open, ?_, ?_, ?_⟩
  · intro y hyA hyF
    obtain ⟨t, ht⟩ := mem_iUnion.1 hyF
    exact hAcl t y hyA ht
  · intro y hy
    obtain ⟨t, ht⟩ := hW'cov y hy
    exact mem_iUnion.2 ⟨t, ht⟩
  · ext y
    constructor
    · rintro ⟨hyU, hyV⟩
      obtain ⟨t, ht⟩ := mem_iUnion.1 hyV
      exact hyU (mem_iUnion.2 ⟨t, subset_closure ht⟩)
    · intro h
      simp at h

end Engelking
