import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.2. For a Hausdorff space `X`, the following are equivalent: (i) `X` is countably
compact; (ii) every countable family of closed subsets of `X` with the finite intersection property has
non-empty intersection; (iii) every decreasing sequence of non-empty closed subsets of `X` has non-empty
intersection. Stated as a list of three propositions in `List.TFAE` form. -/
theorem tfae_countablyCompact_closed_fip_decreasing {X : Type u} [TopologicalSpace X] [T2Space X] :
    List.TFAE
      [ IsCountablyCompactSpace X,
        ∀ 𝓕 : Set (Set X), 𝓕.Countable → (∀ F ∈ 𝓕, IsClosed F) →
          FiniteIntersectionPropertySet 𝓕 → (⋂₀ 𝓕).Nonempty,
        ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → (∀ n, (F n).Nonempty) →
          (∀ n, F (n + 1) ⊆ F n) → (⋂ n, F n).Nonempty ] := by
  tfae_have 1 → 2 := by
    intro h1 𝓕 hcount hcl hfip
    unfold FiniteIntersectionPropertySet FiniteIntersectionProperty at hfip
    obtain ⟨⟨s0⟩, hfip'⟩ := hfip
    obtain ⟨_, hc⟩ := isCountablyCompactSpace_iff.1 h1
    have : Countable 𝓕 := hcount.to_subtype
    by_contra hne
    rw [Set.not_nonempty_iff_eq_empty] at hne
    have hcov : (univ : Set X) ⊆ ⋃ s : 𝓕, (s : Set X)ᶜ := by
      intro x _
      have hx : x ∉ ⋂₀ 𝓕 := by rw [hne]; simp
      rw [Set.mem_sInter] at hx
      push Not at hx
      obtain ⟨F, hF, hxF⟩ := hx
      exact Set.mem_iUnion.2 ⟨⟨F, hF⟩, hxF⟩
    obtain ⟨t, ht⟩ :=
      (isCountablyCompact_univ_iff.2 hc).elim_finite_subcover
        (fun s : 𝓕 => (hcl _ s.2).isOpen_compl) hcov
    obtain ⟨x, hx⟩ := hfip' (insert s0 t) (Finset.insert_nonempty _ _)
    obtain ⟨i, hit, hxi⟩ := Set.mem_iUnion₂.1 (ht (Set.mem_univ x))
    exact hxi (Set.mem_iInter₂.1 hx i (Finset.mem_insert_of_mem hit))
  tfae_have 2 → 3 := by
    intro h2 F hcl hne hdec
    have hclR : ∀ G ∈ Set.range F, IsClosed G := by
      rintro _ ⟨n, rfl⟩
      exact hcl n
    have hanti : Antitone F := antitone_nat_of_succ_le hdec
    have hg0 : ∀ s : Set.range F, ∃ n, F n = (s : Set X) := fun s => Set.mem_range.1 s.2
    choose g hg using hg0
    have hfip : FiniteIntersectionPropertySet (Set.range F) := by
      unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
      refine ⟨⟨⟨F 0, Set.mem_range_self 0⟩⟩, fun T _ => ?_⟩
      obtain ⟨x, hx⟩ := hne (T.sup g)
      refine ⟨x, Set.mem_iInter₂.2 fun s hs => ?_⟩
      have h1 := hanti (Finset.le_sup (f := g) hs) hx
      rw [hg s] at h1
      exact h1
    obtain ⟨x, hx⟩ := h2 (Set.range F) (Set.countable_range F) hclR hfip
    exact ⟨x, Set.mem_iInter.2 fun n => Set.mem_sInter.1 hx _ ⟨n, rfl⟩⟩
  tfae_have 3 → 1 := by
    intro h3
    unfold IsCountablyCompactSpace
    refine ⟨inferInstance, ?_⟩
    intro 𝒰 hcount hopen hcov
    rcases 𝒰.eq_empty_or_nonempty with hem | hne
    · refine ⟨∅, Set.empty_subset _, Set.finite_empty, ?_⟩
      rw [Set.sUnion_empty]
      rw [hem, Set.sUnion_empty] at hcov
      exact hcov
    obtain ⟨f, hf⟩ := hcount.exists_eq_range hne
    have hfo : ∀ k, IsOpen (f k) := fun k =>
      hopen (f k) (by rw [hf]; exact Set.mem_range_self k)
    by_contra hno
    have hclosed : ∀ n, IsClosed ((⋃ k ∈ Set.Iic n, f k)ᶜ) := fun n =>
      (isOpen_biUnion fun k _ => hfo k).isClosed_compl
    have hne' : ∀ n, ((⋃ k ∈ Set.Iic n, f k)ᶜ).Nonempty := by
      intro n
      rw [Set.nonempty_compl]
      intro huniv
      apply hno
      refine ⟨f '' Set.Iic n, ?_, (Set.finite_Iic n).image f, ?_⟩
      · rintro _ ⟨k, -, rfl⟩
        rw [hf]
        exact Set.mem_range_self k
      · rw [Set.sUnion_image]
        exact huniv
    have hdec : ∀ n, (⋃ k ∈ Set.Iic (n + 1), f k)ᶜ ⊆ (⋃ k ∈ Set.Iic n, f k)ᶜ := fun n =>
      compl_subset_compl.2
        (Set.biUnion_subset_biUnion_left (Set.Iic_subset_Iic.2 (Nat.le_succ n)))
    obtain ⟨x, hx⟩ := h3 (fun n => (⋃ k ∈ Set.Iic n, f k)ᶜ) hclosed hne' hdec
    have hxU : x ∈ ⋃₀ 𝒰 := by
      rw [hcov]
      exact Set.mem_univ x
    obtain ⟨U, hU, hxU⟩ := hxU
    rw [hf] at hU
    obtain ⟨k, rfl⟩ := hU
    have hk := Set.mem_iInter.1 hx k
    exact hk (Set.mem_biUnion (Set.mem_Iic.2 le_rfl) hxU)
  tfae_finish

end Engelking
