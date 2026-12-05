import Engelking.Glossary.Ch5
import Engelking.Ch1.S1_5.I1_5_18
open Set Topology
namespace Engelking

universe u

/-- Helper: if `c` is a nonempty chain of subfamilies (index sets) such that each member of `c` still
covers `X`, then the intersection of `c` still covers `X`. This is where point-finiteness is used: for a
fixed point `x`, only the finitely many indices `s` with `x ∈ A s` matter, and a finite chain of nonempty
subsets has a least member. -/
private theorem pointFinite_chain_inter_covers {X : Type u} [TopologicalSpace X] {S : Type*}
    {A : S → Set X} (hpf : PointFinite A) (c : Set (Set S)) (hc : IsChain (· ⊆ ·) c)
    (hne : c.Nonempty) (hcov : ∀ T ∈ c, ∀ x : X, ∃ s ∈ T, x ∈ A s) (x : X) :
    ∃ s ∈ ⋂₀ c, x ∈ A s := by
  set F : Set S := {s | x ∈ A s} with hFdef
  have hF : F.Finite := hpf x
  set 𝒢 : Set (Set S) := (fun T => F ∩ T) '' c with h𝒢
  have hG : 𝒢.Finite := hF.powerset.subset (by
    rintro _ ⟨T, -, rfl⟩
    exact mem_powerset inter_subset_left)
  have hGne : 𝒢.Nonempty := hne.image _
  obtain ⟨M, hM⟩ := hG.isPWO.exists_minimal hGne
  obtain ⟨T₀, hT₀, rfl⟩ := hM.1
  have hmin : ∀ T ∈ c, F ∩ T₀ ⊆ F ∩ T := by
    intro T hT
    rcases hc.total hT₀ hT with h | h
    · exact inter_subset_inter_right _ h
    · exact hM.2 ⟨T, hT, rfl⟩ (inter_subset_inter_right _ h)
  obtain ⟨s, hsT₀, hxs⟩ := hcov T₀ hT₀ x
  have hs : s ∈ F ∩ T₀ := ⟨hxs, hsT₀⟩
  exact ⟨s, mem_sInter.2 fun T hT => (hmin T hT hs).2, hxs⟩

/-- Engelking 5.3.1. Every point-finite cover `{A_s}_{s ∈ S}` of a space `X` has an irreducible subcover:
there is a subset `S₁ ⊆ S` such that the subfamily `{A_s}_{s ∈ S₁}` is an irreducible cover of `X`.
Irreducibility (`IsIrreducibleCover`) includes the requirement that the subfamily covers `X`. -/
theorem exists_isIrreducibleCover_subfamily_of_pointFinite {X : Type u} [TopologicalSpace X]
    {S : Type*} (A : S → Set X) (hcov : IsCover A) (hpf : PointFinite A) :
    ∃ S₁ : Set S, IsIrreducibleCover (fun s : S₁ => A s) := by
  -- The family of index sets that still cover `X`; a minimal member gives an irreducible subcover.
  set 𝒞 : Set (Set S) := {T | ∀ x : X, ∃ s ∈ T, x ∈ A s} with h𝒞
  have huniv : (univ : Set S) ∈ 𝒞 := by
    intro x
    have hx : x ∈ ⋃ s, A s := by rw [hcov]; exact mem_univ x
    obtain ⟨s, hxs⟩ := mem_iUnion.1 hx
    exact ⟨s, mem_univ s, hxs⟩
  obtain ⟨T, -, hT⟩ := zorn_superset_nonempty 𝒞
    (fun c hcS hc hne => ⟨⋂₀ c, fun x => pointFinite_chain_inter_covers hpf c hc hne
      (fun T hT => hcS hT) x, fun T hT => sInter_subset_of_mem hT⟩) univ huniv
  have hTmem : ∀ x : X, ∃ s ∈ T, x ∈ A s := hT.1
  refine ⟨T, ?_, ?_⟩
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨s, hs, hxs⟩ := hTmem x
    exact mem_iUnion.2 ⟨⟨s, hs⟩, hxs⟩
  · intro S₀ hS₀ hcontra
    have hT₀mem : ∀ x : X, ∃ s ∈ Subtype.val '' S₀, x ∈ A s := by
      intro x
      have hx : x ∈ ⋃ s ∈ S₀, A s := by rw [hcontra]; exact mem_univ x
      obtain ⟨s, hsS₀, hxs⟩ := mem_iUnion₂.1 hx
      exact ⟨s, mem_image_of_mem _ hsS₀, hxs⟩
    have hT₀sub : Subtype.val '' S₀ ⊆ T := by
      rintro _ ⟨s, -, rfl⟩
      exact s.2
    have hTle : T ⊆ Subtype.val '' S₀ := hT.2 hT₀mem hT₀sub
    apply hS₀
    refine eq_univ_of_forall fun s => ?_
    obtain ⟨t, ht, heq⟩ := hTle s.2
    have : t = s := Subtype.ext heq
    rw [← this]
    exact ht

end Engelking
