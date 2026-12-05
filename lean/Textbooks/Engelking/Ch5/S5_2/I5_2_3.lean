import Engelking.Glossary.Ch5
import Engelking.Ch1.S1_5.I1_5_18
import Engelking.Ch5.S5_2.I5_2_1
import Engelking.Ch5.S5_2.I5_2_2
open Set Topology
namespace Engelking

universe u

/-- A pointwise smaller family of a locally finite family is locally finite. -/
private lemma lf_of_subset {X : Type u} [TopologicalSpace X] {V W : ℕ → Set X}
    (hW : LocallyFiniteFamily W) (h : ∀ i, V i ⊆ W i) : LocallyFiniteFamily V := by
  intro x
  obtain ⟨U, hU, hfin⟩ := hW x
  exact ⟨U, hU, hfin.subset fun i ⟨y, hy1, hy2⟩ => ⟨y, hy1, h i hy2⟩⟩

/-- (ii) gives (iii): take the closures of the locally finite cover. -/
private lemma iii_of_ii {X : Type u} [TopologicalSpace X]
    (h : ∀ U : ℕ → Set X, IsOpenCover U →
      ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, closure (V i) ⊆ U i) :
    ∀ U : ℕ → Set X, IsOpenCover U → ∃ F : ℕ → Set X, IsClosedCover F ∧ ∀ i, F i ⊆ U i := by
  intro U hU
  obtain ⟨V, hV, -, hVU⟩ := h U hU
  refine ⟨fun i => closure (V i), ⟨?_, fun i => isClosed_closure⟩, hVU⟩
  refine isCover_iff_forall_exists.2 fun x => ?_
  obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hV.1 x
  exact ⟨i, subset_closure hi⟩

/-- (iii) implies normality: apply (iii) to the open cover `Aᶜ`, `Bᶜ`, `∅`, `∅`, ... and take
complements of the two closed sets obtained from the first two indices. -/
private lemma normal_of_iii {X : Type u} [TopologicalSpace X] [T1Space X]
    (h : ∀ U : ℕ → Set X, IsOpenCover U →
      ∃ F : ℕ → Set X, IsClosedCover F ∧ ∀ i, F i ⊆ U i) :
    IsNormalSpace X := by
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  have hcov : IsOpenCover (fun n : ℕ => if n = 0 then Aᶜ else if n = 1 then Bᶜ else ∅) := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, fun n => ?_⟩
    · by_cases hx : x ∈ A
      · have hxB : x ∉ B := fun hb => Set.eq_empty_iff_forall_notMem.1 hAB x ⟨hx, hb⟩
        exact ⟨1, by simp [hxB]⟩
      · exact ⟨0, by simp [hx]⟩
    · dsimp only
      split_ifs
      · exact hA.isOpen_compl
      · exact hB.isOpen_compl
      · exact isOpen_empty
  obtain ⟨F, ⟨hFcov, hFc⟩, hFU⟩ := h _ hcov
  have hFcov' : ∀ x, ∃ n, x ∈ F n := isCover_iff_forall_exists.1 hFcov
  have hF01 : ∀ x, x ∈ F 0 ∨ x ∈ F 1 := fun x => by
    obtain ⟨n, hn⟩ := hFcov' x
    rcases n with _ | _ | n
    · exact Or.inl hn
    · exact Or.inr hn
    · have := hFU (n + 1 + 1) hn
      simp at this
  refine ⟨(F 0)ᶜ, (F 1)ᶜ, (hFc 0).isOpen_compl, (hFc 1).isOpen_compl, ?_, ?_, ?_⟩
  · intro x hx hF
    have := hFU 0 hF
    simp [hx] at this
  · intro x hx hF
    have := hFU 1 hF
    simp [hx] at this
  · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    rcases hF01 x with h0 | h1
    · exact hx.1 h0
    · exact hx.2 h1

/-- (iii) implies countable paracompactness, given normality, via the decreasing-sequence
criterion of 5.2.2. -/
private lemma cp_of_iii {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (h : ∀ U : ℕ → Set X, IsOpenCover U →
      ∃ F : ℕ → Set X, IsClosedCover F ∧ ∀ i, F i ⊆ U i) :
    IsCountablyParacompact X := by
  refine (isCountablyParacompact_iff_of_closed_decreasing_sequence hX).2 fun F hFc _ hF => ?_
  have hcov : IsOpenCover (fun n => (F n)ᶜ) := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, fun n => (hFc n).isOpen_compl⟩
    have hx : x ∉ ⋂ n, F n := by
      rw [hF]
      exact notMem_empty x
    simp only [mem_iInter, not_forall] at hx
    obtain ⟨n, hn⟩ := hx
    exact ⟨n, hn⟩
  obtain ⟨G, ⟨hGcov, hGc⟩, hGU⟩ := h _ hcov
  have hGcov' : ⋃ n, G n = univ := hGcov
  refine ⟨fun n => (G n)ᶜ, fun n => (hGc n).isOpen_compl, fun n x hx hg => hGU n hg hx, ?_⟩
  refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
  have hxG : x ∈ ⋃ n, G n := by
    rw [hGcov']
    exact mem_univ x
  obtain ⟨n, hn⟩ := mem_iUnion.1 hxG
  exact (mem_iInter.1 hx n) hn

/-- (i) gives (ii), following the book: a locally finite open refinement from 5.2.1, then the
closure shrinking of 1.5.18. -/
private lemma ii_of_i {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (hcp : IsCountablyParacompact X) :
    ∀ U : ℕ → Set X, IsOpenCover U →
      ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, closure (V i) ⊆ U i := by
  intro U hU
  have : T2Space X := hcp.1
  have hT : IsCountablyParacompact X ↔
      ∀ U : ℕ → Set X, IsOpenCover U →
        ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, V i ⊆ U i :=
    (countablyParacompact_tfae (X := X)).out 1 2
  obtain ⟨W, hW, hWlf, hWU⟩ := hT.1 hcp U hU
  obtain ⟨V, hV, hVW⟩ := exists_isOpenCover_closure_subset_of_pointFinite hX W hW
    (pointFinite_of_locallyFiniteFamily hWlf)
  exact ⟨V, hV, lf_of_subset hWlf fun i => subset_closure.trans (hVW i),
    fun i => (hVW i).trans (hWU i)⟩

/-- Engelking 5.2.3, condition (i) against (ii). For a `T₁`-space `X`, `X` is normal and countably
paracompact if and only if every countable open cover (indexed by `ℕ`) has a locally finite open cover
whose members have closures inside the corresponding members of the given cover. -/
theorem isNormalSpace_and_isCountablyParacompact_iff_locallyFinite_closure_subset
    (X : Type u) [TopologicalSpace X] [T1Space X] :
    (IsNormalSpace X ∧ IsCountablyParacompact X) ↔
      ∀ U : ℕ → Set X, IsOpenCover U →
        ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, closure (V i) ⊆ U i := by
  constructor
  · rintro ⟨hX, hcp⟩
    exact ii_of_i hX hcp
  · intro h
    have hF := iii_of_ii h
    have hN := normal_of_iii hF
    exact ⟨hN, cp_of_iii hN hF⟩

/-- Engelking 5.2.3, condition (ii) against (iii). For a `T₁`-space `X`, the existence of a locally
finite open cover (indexed by `ℕ`) with closures inside a given countable open cover is equivalent to
the existence of a closed cover (indexed by `ℕ`) with members inside the corresponding members of the
given cover. -/
theorem locallyFinite_closure_subset_iff_closedCover_subset
    (X : Type u) [TopologicalSpace X] [T1Space X] :
    (∀ U : ℕ → Set X, IsOpenCover U →
        ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, closure (V i) ⊆ U i) ↔
      ∀ U : ℕ → Set X, IsOpenCover U →
        ∃ F : ℕ → Set X, IsClosedCover F ∧ ∀ i, F i ⊆ U i := by
  constructor
  · exact iii_of_ii
  · intro h
    have hN := normal_of_iii h
    exact ii_of_i hN (cp_of_iii hN h)

end Engelking
