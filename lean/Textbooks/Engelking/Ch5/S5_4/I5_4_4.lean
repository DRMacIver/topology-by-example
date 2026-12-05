import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_4.I5_4_3
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.4.4. (Base modification lemma, base part.) Let `𝓑` be a base for a `T₁`-space `X`, and let
`𝓑' ⊆ 𝓑` be a point-finite cover of `X`. Then `(𝓑 \ 𝓑') ∪ 𝓘(X)` is again a base for `X`, where `𝓘(X)` is the
family of open one-point sets. -/
theorem isBase_diff_union_openSingletons
    (X : Type u) [TopologicalSpace X] [T1Space X]
    {𝓑 𝓑' : Set (Set X)} (hB : IsBase 𝓑) (hsub : 𝓑' ⊆ 𝓑)
    (_hcov : IsCoverSet 𝓑') (hpf : PointFiniteSet 𝓑') :
    IsBase ((𝓑 \ 𝓑') ∪ openSingletons X) := by
  -- the covering property of `𝓑'` is not needed for this part
  rw [isBase_iff_forall_isNbhd] at hB ⊢
  obtain ⟨hBopen, hBnb⟩ := hB
  refine ⟨?_, ?_⟩
  · rintro U (⟨hU, -⟩ | hU)
    · exact hBopen U hU
    · exact (mem_openSingletons_iff.1 hU).1
  · intro x U hU
    by_cases hsing : IsOpen ({x} : Set X)
    · -- an open singleton is a member of the new family and lies in `U`
      exact ⟨{x}, Set.mem_union_right _ (mem_openSingletons_iff.2 ⟨hsing, x, rfl⟩),
        Set.mem_singleton x, Set.singleton_subset_iff.2 hU.2⟩
    · -- `G` is the intersection of the finitely many members of `𝓑'` containing `x`
      have hfin : ({A | A ∈ 𝓑' ∧ x ∈ A}).Finite := hpf x
      set G : Set X := ⋂₀ {A | A ∈ 𝓑' ∧ x ∈ A} with hGdef
      have hGopen : IsOpen G :=
        hfin.isOpen_sInter fun t ht => hBopen t (hsub ht.1)
      have hxG : x ∈ G := fun t ht => ht.2
      -- `G` contains a point `y ≠ x`, since otherwise `G = {x}` would be open
      obtain ⟨y, hyG, hyx⟩ : ∃ y ∈ G, y ≠ x := by
        by_contra hc
        have hc' : ∀ y ∈ G, y = x := fun y hy => by
          by_contra h
          exact hc ⟨y, hy, h⟩
        apply hsing
        have hGeq : G = {x} :=
          Set.Subset.antisymm (fun y hy => hc' y hy) (Set.singleton_subset_iff.2 hxG)
        rw [← hGeq]
        exact hGopen
      -- the neighbourhood `U \ {y}` of `x` (open since `X` is `T₁`)
      have hnb : IsNbhd x (U ∩ {y}ᶜ) :=
        ⟨hU.1.inter isOpen_compl_singleton, hU.2, Set.mem_compl_singleton_iff.2 (Ne.symm hyx)⟩
      obtain ⟨V, hVB, hxV, hVsub⟩ := hBnb x _ hnb
      -- `V` is not in `𝓑'`: every member of `𝓑'` containing `x` also contains `y`
      have hVnot : V ∉ 𝓑' := by
        intro hV'
        have hyV : y ∈ V := Set.mem_sInter.1 hyG V ⟨hV', hxV⟩
        exact (Set.mem_compl_singleton_iff.1 (hVsub hyV).2) rfl
      exact ⟨V, Set.mem_union_left _ ⟨hVB, hVnot⟩, hxV,
        hVsub.trans Set.inter_subset_left⟩

/-- Engelking 5.4.4. (Base modification lemma, point-regular part.) In the situation of the previous statement,
if `𝓑` is a point-regular base for a `T₁`-space `X`, then `(𝓑 \ 𝓑') ∪ 𝓘(X)` is also a point-regular base. -/
theorem isPointRegularBase_diff_union_openSingletons
    (X : Type u) [TopologicalSpace X] [T1Space X]
    {𝓑 𝓑' : Set (Set X)} (hB : IsPointRegularBase 𝓑) (hsub : 𝓑' ⊆ 𝓑)
    (hcov : IsCoverSet 𝓑') (hpf : PointFiniteSet 𝓑') :
    IsPointRegularBase ((𝓑 \ 𝓑') ∪ openSingletons X) := by
  obtain ⟨hB0, hfin⟩ := hB
  refine ⟨isBase_diff_union_openSingletons X hB0 hsub hcov hpf, fun x U hU => ?_⟩
  refine (hfin x U hU).subset ?_
  intro A hA
  obtain ⟨hAmem, hxA, hne⟩ := hA
  rcases hAmem with ⟨hAB, -⟩ | hAo
  · exact ⟨hAB, hxA, hne⟩
  · -- an open singleton `{z}` meeting `X \ U` and containing `x` cannot exist, as `x ∈ U`
    exfalso
    obtain ⟨z, rfl⟩ := (mem_openSingletons_iff.1 hAo).2
    obtain ⟨w, hwz, hwU⟩ := hne
    have hwx : w = x := (Set.mem_singleton_iff.1 hwz).trans (Set.mem_singleton_iff.1 hxA).symm
    rw [hwx] at hwU
    exact hwU hU.2

/-- Engelking 5.4.4. (Base modification lemma, regular part.) In the situation of the first statement,
if `𝓑` is a regular base for a `T₁`-space `X`, then `(𝓑 \ 𝓑') ∪ 𝓘(X)` is also a regular base. -/
theorem isRegularBase_diff_union_openSingletons
    (X : Type u) [TopologicalSpace X] [T1Space X]
    {𝓑 𝓑' : Set (Set X)} (hB : IsRegularBase 𝓑) (hsub : 𝓑' ⊆ 𝓑)
    (hcov : IsCoverSet 𝓑') (hpf : PointFiniteSet 𝓑') :
    IsRegularBase ((𝓑 \ 𝓑') ∪ openSingletons X) := by
  obtain ⟨hB0, hreg⟩ := hB
  refine ⟨isBase_diff_union_openSingletons X hB0 hsub hcov hpf, fun x U hU => ?_⟩
  obtain ⟨V, hV, hVU, hfin⟩ := hreg x U hU
  refine ⟨V, hV, hVU, hfin.subset ?_⟩
  intro A hA
  obtain ⟨hAmem, hne1, hne2⟩ := hA
  rcases hAmem with ⟨hAB, -⟩ | hAo
  · exact ⟨hAB, hne1, hne2⟩
  · -- an open singleton `{z}` meeting `V` and `X \ U` cannot exist, as `V ⊆ U`
    exfalso
    obtain ⟨z, rfl⟩ := (mem_openSingletons_iff.1 hAo).2
    obtain ⟨y, hyz, hyV⟩ := hne1
    obtain ⟨w, hwz, hwU⟩ := hne2
    have hwy : w = y := (Set.mem_singleton_iff.1 hwz).trans (Set.mem_singleton_iff.1 hyz).symm
    rw [hwy] at hwU
    exact hwU (hVU hyV)

end Engelking
