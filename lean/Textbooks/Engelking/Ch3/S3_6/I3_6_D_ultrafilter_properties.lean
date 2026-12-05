import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.D.ultrafilter-properties, property (1). An ultrafilter in `𝒟(X)` does not contain the empty set. -/
theorem empty_notMem_of_mem_ultrafilterFamily {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) : ∅ ∉ F := by
  obtain ⟨hFf, -⟩ := (hF : IsUltrafilterIn (closedFamily X) F)
  exact hFf.empty_notMem

/-- Engelking 3.6.D.ultrafilter-properties, property (2). An ultrafilter in `𝒟(X)` is closed under finite intersections. -/
theorem inter_mem_of_mem_ultrafilterFamily {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) {A₁ A₂ : Set X} (h₁ : A₁ ∈ F) (h₂ : A₂ ∈ F) :
    A₁ ∩ A₂ ∈ F := by
  obtain ⟨hFf, -⟩ := (hF : IsUltrafilterIn (closedFamily X) F)
  exact hFf.inter_mem A₁ h₁ A₂ h₂

/-- Engelking 3.6.D.ultrafilter-properties, property (3). A closed set that meets every member of an
ultrafilter `F` in `𝒟(X)` belongs to `F`. -/
theorem mem_of_inter_nonempty_of_mem_ultrafilterFamily {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) {A₀ : Set X} (hA₀ : A₀ ∈ closedFamily X)
    (h : ∀ A ∈ F, (A₀ ∩ A).Nonempty) : A₀ ∈ F := by
  obtain ⟨hFf, hmax⟩ := (hF : IsUltrafilterIn (closedFamily X) F)
  obtain ⟨B₀, hB₀⟩ := hFf.nonempty
  -- The closed supersets of `A₀ ∩ B` for members `B` of `F`: a filter in `𝒟(X)` containing `F`.
  let H : Set (Set X) := {A | A ∈ closedFamily X ∧ ∃ B ∈ F, A₀ ∩ B ⊆ A}
  have hH : IsFilterIn (closedFamily X) H :=
    { subset := fun _ hA => hA.1
      nonempty := ⟨A₀, hA₀, B₀, hB₀, inter_subset_left⟩
      empty_notMem := by
        rintro ⟨-, B, hB, hsub⟩
        obtain ⟨x, hx⟩ := h B hB
        simpa using hsub hx
      inter_mem := by
        rintro A₁ ⟨h₁, B₁, hB₁, hs₁⟩ A₂ ⟨h₂, B₂, hB₂, hs₂⟩
        refine ⟨h₁.inter h₂, B₁ ∩ B₂, hFf.inter_mem B₁ hB₁ B₂ hB₂, ?_⟩
        exact fun x hx => ⟨hs₁ ⟨hx.1, hx.2.1⟩, hs₂ ⟨hx.1, hx.2.2⟩⟩
      superset_mem := by
        rintro A ⟨hA, B, hB, hs⟩ A₁ hA₁ hsub
        exact ⟨hA₁, B, hB, hs.trans hsub⟩ }
  have hFH : F ⊆ H := fun A hA => ⟨hFf.subset hA, A, hA, fun _ hx => hx.2⟩
  have hHF : H = F := hmax H hH hFH
  have hA₀H : A₀ ∈ H := ⟨hA₀, B₀, hB₀, fun _ hx => hx.1⟩
  rw [← hHF]
  exact hA₀H

/-- Engelking 3.6.D.ultrafilter-properties, property (4). An ultrafilter in `𝒟(X)` is upward closed
within `𝒟(X)`: a closed superset of a member is a member. -/
theorem mem_of_subset_of_mem_ultrafilterFamily {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) {A A₁ : Set X} (hA : A ∈ F) (hA₁ : A₁ ∈ closedFamily X)
    (hsub : A ⊆ A₁) : A₁ ∈ F := by
  obtain ⟨hFf, -⟩ := (hF : IsUltrafilterIn (closedFamily X) F)
  exact hFf.superset_mem A hA A₁ hA₁ hsub

/-- Private helper (consequence of (3)): a closed set not in an ultrafilter `G` in `𝒟(X)` is disjoint
from some member of `G`. -/
private theorem exists_disjoint_of_notMem_ultrafilterFamily {X : Type u} [TopologicalSpace X]
    {G : Set (Set X)} (hG : G ∈ ultrafilterFamily X) {A : Set X} (hA : A ∈ closedFamily X)
    (hAG : A ∉ G) : ∃ A' ∈ G, A ∩ A' = ∅ := by
  by_contra hc
  apply hAG
  apply mem_of_inter_nonempty_of_mem_ultrafilterFamily hG hA
  intro B hB
  by_contra hne
  exact hc ⟨B, hB, Set.not_nonempty_iff_eq_empty.1 hne⟩

/-- Engelking 3.6.D.ultrafilter-properties, property (5). If the union of two closed sets belongs to an
ultrafilter `F` in `𝒟(X)`, then one of the two sets belongs to `F`. -/
theorem mem_or_mem_of_union_mem_ultrafilterFamily {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) {A₁ A₂ : Set X} (hA₁ : A₁ ∈ closedFamily X)
    (hA₂ : A₂ ∈ closedFamily X) (hU : A₁ ∪ A₂ ∈ F) : A₁ ∈ F ∨ A₂ ∈ F := by
  by_contra hne
  push Not at hne
  obtain ⟨A'₁, hA'₁, h₁⟩ := exists_disjoint_of_notMem_ultrafilterFamily hF hA₁ hne.1
  obtain ⟨A'₂, hA'₂, h₂⟩ := exists_disjoint_of_notMem_ultrafilterFamily hF hA₂ hne.2
  obtain ⟨hFf, -⟩ := (hF : IsUltrafilterIn (closedFamily X) F)
  have hmem : (A₁ ∪ A₂) ∩ (A'₁ ∩ A'₂) ∈ F :=
    hFf.inter_mem _ hU _ (hFf.inter_mem _ hA'₁ _ hA'₂)
  have hcl : (∅ : Set X) ∈ closedFamily X := isClosed_empty
  have key : (A₁ ∪ A₂) ∩ (A'₁ ∩ A'₂) ⊆ ∅ := by
    rintro x ⟨hx | hx, h1, h2⟩
    · have : x ∈ A₁ ∩ A'₁ := ⟨hx, h1⟩
      rw [h₁] at this
      exact this
    · have : x ∈ A₂ ∩ A'₂ := ⟨hx, h2⟩
      rw [h₂] at this
      exact this
  exact hFf.empty_notMem (hFf.superset_mem _ hmem ∅ hcl key)

/-- Engelking 3.6.D.ultrafilter-properties, property (6). Two distinct ultrafilters `F`, `F'` in `𝒟(X)`
contain disjoint members, one from each. -/
theorem exists_disjoint_of_ne_ultrafilterFamily {X : Type u} [TopologicalSpace X] {F F' : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) (hF' : F' ∈ ultrafilterFamily X) (hne : F ≠ F') :
    ∃ A ∈ F, ∃ A' ∈ F', A ∩ A' = ∅ := by
  have hFU : IsUltrafilterIn (closedFamily X) F := hF
  have hF'U : IsUltrafilterIn (closedFamily X) F' := hF'
  obtain ⟨hFf, hFmax⟩ := hFU
  obtain ⟨hF'f, -⟩ := hF'U
  have hex : ∃ A ∈ F, A ∉ F' := by
    by_contra hc
    push Not at hc
    exact hne (hFmax F' hF'f (fun A hA => hc A hA)).symm
  obtain ⟨A, hA, hAF'⟩ := hex
  obtain ⟨A', hA', hdisj⟩ :=
    exists_disjoint_of_notMem_ultrafilterFamily hF' (hFf.subset hA) hAF'
  exact ⟨A, hA, A', hA', hdisj⟩

end Engelking
