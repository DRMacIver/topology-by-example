import Engelking.Glossary.Ch8
import Engelking.Ch5.S5_1.I5_1_15
import Engelking.Ch8.S8_1.I8_1_16
import Engelking.Ch8.S8_4.I8_4_5
import Engelking.Ch8.S8_4.I8_4_7
import Engelking.Ch8.S8_4.I8_4_D_SI4prime
import Engelking.Ch8.S8_4.I8_4_D_SI5
open Set Topology
namespace Engelking

universe u

/-! Helpers. Throughout, `δ` is a proximity, `StronglyContained δ A B` is `A ≪ B`, and a family
`A : ι → Set X` is a *δ-uniform family* (`dcFam δ A`) when it covers `X` and has shrinkings `B i ≪ A i`
covering `X`. -/

/-- A family with the properties of a finite `δ`-uniform cover, indexed by an arbitrary type. -/
private abbrev dcFam {X : Type u} (δ : Set X → Set X → Prop) {ι : Type} (A : ι → Set X) : Prop :=
  (⋃ i, A i) = univ ∧ ∃ B : ι → Set X, (⋃ i, B i) = univ ∧ ∀ i, StronglyContained δ (B i) (A i)

/-- Set-level barycentric refinement: the star of every point with respect to `ℬ` lies in a member of `𝒜`. -/
private def dcBary {X : Type u} (ℬ 𝒜 : Set (Set X)) : Prop :=
  ∀ x : X, ∃ E ∈ 𝒜, starOfPointSet ℬ x ⊆ E

/-- Intersections of strong inclusions are strong inclusions (SI4'). -/
private lemma dc_sr_inter {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {a b c d : Set X}
    (h1 : StronglyContained δ a b) (h2 : StronglyContained δ c d) :
    StronglyContained δ (a ∩ c) (b ∩ d) :=
  (stronglyContained_union_iff_inter hδ).1
    (fun _ _ _ _ h1 h2 => StronglyContained.union hδ h1 h2) a c b d h1 h2

/-- Interpolation (SI5): if `A ≪ B` then there is `C` with `A ≪ C ≪ B`. -/
private lemma dc_interp {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {A B : Set X}
    (h : StronglyContained δ A B) : ∃ C : Set X, StronglyContained δ A C ∧ StronglyContained δ C B := by
  obtain ⟨C, -, hAC, hsub, hCB⟩ := exists_isOpen_stronglyContained_closure_stronglyContained hδ h
  exact ⟨C, hAC, StronglyContained.mono hδ hCB hsub subset_rfl⟩

/-- A δ-uniform family indexed by a finite type gives a δ-uniform set cover of its range. -/
private lemma dc_set_of_fam {X : Type u} {δ : Set X → Set X → Prop} {ι : Type} [Fintype ι] {A : ι → Set X}
    (h : dcFam δ A) : IsDeltaUniformSetCover δ (Set.range A) := by
  obtain ⟨hcov, B, hB, hBA⟩ := h
  let e : ι ≃ Fin (Fintype.card ι) := Fintype.equivFin ι
  refine ⟨Fintype.card ι, fun j => A (e.symm j), ?_, ?_, fun j => B (e.symm j), ?_, fun j => hBA (e.symm j)⟩
  · exact e.symm.surjective.range_comp A
  · rw [e.symm.surjective.iUnion_comp A]
    exact hcov
  · rw [e.symm.surjective.iUnion_comp B]
    exact hB

/-- Products of δ-uniform families are δ-uniform. -/
private lemma dc_fam_prod {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {ι κ : Type}
    {A : ι → Set X} {A' : κ → Set X} (hA : dcFam δ A) (hA' : dcFam δ A') :
    dcFam δ (fun p : ι × κ => A p.1 ∩ A' p.2) := by
  obtain ⟨hcov, B, hB, hBA⟩ := hA
  obtain ⟨hcov', B', hB', hBA'⟩ := hA'
  refine ⟨?_, fun p => B p.1 ∩ B' p.2, ?_, fun p => dc_sr_inter hδ (hBA p.1) (hBA' p.2)⟩
  · apply Set.eq_univ_of_forall
    intro x
    have h1 : x ∈ ⋃ i, A i := by rw [hcov]; exact mem_univ x
    have h2 : x ∈ ⋃ j, A' j := by rw [hcov']; exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 h1
    obtain ⟨j, hj⟩ := mem_iUnion.1 h2
    exact mem_iUnion.2 ⟨(i, j), ⟨hi, hj⟩⟩
  · apply Set.eq_univ_of_forall
    intro x
    have h1 : x ∈ ⋃ i, B i := by rw [hB]; exact mem_univ x
    have h2 : x ∈ ⋃ j, B' j := by rw [hB']; exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 h1
    obtain ⟨j, hj⟩ := mem_iUnion.1 h2
    exact mem_iUnion.2 ⟨(i, j), ⟨hi, hj⟩⟩

/-- The set-level collection `{univ}` is a δ-uniform cover. -/
private lemma dc_univ {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) :
    IsDeltaUniformSetCover δ ({univ} : Set (Set X)) := by
  refine ⟨1, fun _ => univ, Set.range_const, ?_, fun _ => univ, ?_, fun _ => ?_⟩
  · exact Set.iUnion_const _
  · exact Set.iUnion_const _
  · unfold StronglyContained
    rw [compl_univ]
    intro h
    exact hδ.empty_remote (hδ.symm _ _ h)

/-- A δ-uniform set cover is a cover. -/
private lemma dc_cover {X : Type u} {δ : Set X → Set X → Prop} {𝒜 : Set (Set X)}
    (h : IsDeltaUniformSetCover δ 𝒜) : IsCoverSet 𝒜 := by
  obtain ⟨k, A, rfl, hA⟩ := h
  unfold IsCoverSet
  rw [Set.sUnion_range]
  exact hA.1

/-- Membership in the collection `deltaRefinableCovers δ` from a δ-uniform refinement. -/
private lemma dc_mem_of {X : Type u} {δ : Set X → Set X → Prop} {𝒜 : Set (Set X)} (hc : IsCoverSet 𝒜)
    (h : ∃ ℬ : Set (Set X), IsDeltaUniformSetCover δ ℬ ∧ IsRefinementSet ℬ 𝒜) :
    𝒜 ∈ deltaRefinableCovers δ := by
  simp only [deltaRefinableCovers, Set.mem_ofPred_eq]
  exact ⟨hc, h⟩

/-- A δ-uniform set cover belongs to `deltaRefinableCovers δ`. -/
private lemma dc_mem_of_C0 {X : Type u} {δ : Set X → Set X → Prop} {𝒜 : Set (Set X)}
    (h : IsDeltaUniformSetCover δ 𝒜) : 𝒜 ∈ deltaRefinableCovers δ :=
  dc_mem_of (dc_cover h) ⟨𝒜, h, fun A hA => ⟨A, hA, subset_rfl⟩⟩

/-- Members of `deltaRefinableCovers δ` have a δ-uniform refinement. -/
private lemma dc_refines_of_mem {X : Type u} {δ : Set X → Set X → Prop} {𝒜 : Set (Set X)}
    (h : 𝒜 ∈ deltaRefinableCovers δ) : ∃ ℬ : Set (Set X), IsDeltaUniformSetCover δ ℬ ∧ IsRefinementSet ℬ 𝒜 := by
  simp only [deltaRefinableCovers, Set.mem_ofPred_eq] at h
  exact h.2

/-- Members of `deltaRefinableCovers δ` are covers. -/
private lemma dc_cover_of_mem {X : Type u} {δ : Set X → Set X → Prop} {𝒜 : Set (Set X)}
    (h : 𝒜 ∈ deltaRefinableCovers δ) : IsCoverSet 𝒜 := by
  simp only [deltaRefinableCovers, Set.mem_ofPred_eq] at h
  exact h.1

/-- Refinement is transitive. -/
private lemma dc_ref_trans {X : Type u} {a b c : Set (Set X)} (h1 : IsRefinementSet a b)
    (h2 : IsRefinementSet b c) : IsRefinementSet a c := by
  intro A hA
  obtain ⟨B, hB, hAB⟩ := h1 A hA
  obtain ⟨C, hC, hBC⟩ := h2 B hB
  exact ⟨C, hC, hAB.trans hBC⟩

/-- The common refinement of two δ-uniform set covers. -/
private lemma dc_C0_inter {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {𝒜₁ 𝒜₂ : Set (Set X)}
    (h₁ : IsDeltaUniformSetCover δ 𝒜₁) (h₂ : IsDeltaUniformSetCover δ 𝒜₂) :
    ∃ 𝒜 : Set (Set X), IsDeltaUniformSetCover δ 𝒜 ∧ IsRefinementSet 𝒜 𝒜₁ ∧ IsRefinementSet 𝒜 𝒜₂ := by
  obtain ⟨k, A₁, rfl, hA₁⟩ := h₁
  obtain ⟨m, A₂, rfl, hA₂⟩ := h₂
  refine ⟨Set.range (fun p : Fin k × Fin m => A₁ p.1 ∩ A₂ p.2),
    dc_set_of_fam (dc_fam_prod hδ hA₁ hA₂), ?_, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨A₁ p.1, ⟨p.1, rfl⟩, inter_subset_left⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨A₂ p.2, ⟨p.2, rfl⟩, inter_subset_right⟩

/-- Finitely many δ-uniform set covers have a common δ-uniform refinement. -/
private lemma dc_common {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {ι : Type}
    [DecidableEq ι] (𝒞 : ι → Set (Set X)) (h𝒞 : ∀ i, IsDeltaUniformSetCover δ (𝒞 i)) (s : Finset ι) :
    ∃ 𝒟 : Set (Set X), IsDeltaUniformSetCover δ 𝒟 ∧ ∀ i ∈ s, IsRefinementSet 𝒟 (𝒞 i) := by
  induction s using Finset.induction_on with
  | empty => exact ⟨{univ}, dc_univ hδ, fun i hi => absurd hi (Finset.notMem_empty i)⟩
  | insert a s ha ih =>
    obtain ⟨𝒟, h𝒟, hr⟩ := ih
    obtain ⟨𝒟', h𝒟', hr1, hr2⟩ := dc_C0_inter hδ h𝒟 (h𝒞 a)
    refine ⟨𝒟', h𝒟', fun i hi => ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact hr2
    · exact dc_ref_trans hr1 (hr i hi)

/-- The two-element case: two δ-uniform covers with shrinkings give a δ-uniform barycentric refinement. -/
private lemma dc_two {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {A₁ A₂ B₁ B₂ : Set X}
    (h₁ : StronglyContained δ B₁ A₁) (h₂ : StronglyContained δ B₂ A₂) (hcov : B₁ ∪ B₂ = univ) :
    ∃ ℬ : Set (Set X), IsDeltaUniformSetCover δ ℬ ∧ dcBary ℬ {A₁, A₂} := by
  obtain ⟨C₁, hBC₁, hC₁A⟩ := dc_interp hδ h₁
  obtain ⟨C₂, hBC₂, hC₂A⟩ := dc_interp hδ h₂
  have hB₁C₁ : B₁ ⊆ C₁ := hBC₁.subset hδ
  have hB₂C₂ : B₂ ⊆ C₂ := hBC₂.subset hδ
  have hB₁A₁ : B₁ ⊆ A₁ := h₁.subset hδ
  have hB₂A₂ : B₂ ⊆ A₂ := h₂.subset hδ
  have e1 : StronglyContained δ (C₁ ∩ C₂ᶜ) (A₁ ∩ B₂ᶜ) :=
    dc_sr_inter hδ hC₁A (StronglyContained.compl hδ hBC₂)
  have e2 : StronglyContained δ (C₂ ∩ C₁ᶜ) (A₂ ∩ B₁ᶜ) :=
    dc_sr_inter hδ hC₂A (StronglyContained.compl hδ hBC₁)
  have e3 : StronglyContained δ (C₁ ∩ C₂) (A₁ ∩ A₂) := dc_sr_inter hδ hC₁A hC₂A
  have hfam : dcFam δ ![A₁ ∩ B₂ᶜ, A₂ ∩ B₁ᶜ, A₁ ∩ A₂] := by
    refine ⟨?_, ![C₁ ∩ C₂ᶜ, C₂ ∩ C₁ᶜ, C₁ ∩ C₂], ?_, ?_⟩
    · apply Set.eq_univ_of_forall
      intro x
      have hx : x ∈ B₁ ∪ B₂ := by rw [hcov]; exact mem_univ x
      rcases hx with hx | hx
      · have hxA : x ∈ A₁ := hB₁A₁ hx
        by_cases h2 : x ∈ A₂
        · exact mem_iUnion.2 ⟨2, ⟨hxA, h2⟩⟩
        · exact mem_iUnion.2 ⟨0, ⟨hxA, fun hb => h2 (hB₂A₂ hb)⟩⟩
      · have hxA : x ∈ A₂ := hB₂A₂ hx
        by_cases h1 : x ∈ A₁
        · exact mem_iUnion.2 ⟨2, ⟨h1, hxA⟩⟩
        · exact mem_iUnion.2 ⟨1, ⟨hxA, fun hb => h1 (hB₁A₁ hb)⟩⟩
    · apply Set.eq_univ_of_forall
      intro x
      have hx : x ∈ B₁ ∪ B₂ := by rw [hcov]; exact mem_univ x
      have hxC : x ∈ C₁ ∪ C₂ := by
        rcases hx with hx | hx
        · exact Or.inl (hB₁C₁ hx)
        · exact Or.inr (hB₂C₂ hx)
      rcases hxC with hxC | hxC
      · by_cases h2 : x ∈ C₂
        · exact mem_iUnion.2 ⟨2, ⟨hxC, h2⟩⟩
        · exact mem_iUnion.2 ⟨0, ⟨hxC, h2⟩⟩
      · by_cases h1 : x ∈ C₁
        · exact mem_iUnion.2 ⟨2, ⟨h1, hxC⟩⟩
        · exact mem_iUnion.2 ⟨1, ⟨hxC, h1⟩⟩
    · intro i
      fin_cases i
      · exact e1
      · exact e2
      · exact e3
  refine ⟨Set.range ![A₁ ∩ B₂ᶜ, A₂ ∩ B₁ᶜ, A₁ ∩ A₂], dc_set_of_fam hfam, ?_⟩
  intro x
  by_cases hx : x ∈ A₂ ∩ B₁ᶜ
  · refine ⟨A₂, by simp, fun y hy => ?_⟩
    obtain ⟨D, hD, hxD, hyD⟩ := mem_starOfPointSet_iff.1 hy
    obtain ⟨i, rfl⟩ := hD
    fin_cases i
    · exfalso
      have hxB₂ : x ∈ B₂ := by
        have hxB : x ∈ B₁ ∪ B₂ := by rw [hcov]; exact mem_univ x
        rcases hxB with hb | hb
        · exact absurd hb hx.2
        · exact hb
      exact hxD.2 hxB₂
    · exact hyD.1
    · exact hyD.2
  · refine ⟨A₁, by simp, fun y hy => ?_⟩
    obtain ⟨D, hD, hxD, hyD⟩ := mem_starOfPointSet_iff.1 hy
    obtain ⟨i, rfl⟩ := hD
    fin_cases i
    · exact hyD.1
    · exact (hx hxD).elim
    · exact hyD.1

/-- Barycentric refinements can be found inside any δ-uniform set cover. -/
private lemma dc_bary_exist {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {𝒜 : Set (Set X)}
    (h𝒜 : IsDeltaUniformSetCover δ 𝒜) :
    ∃ ℬ : Set (Set X), IsDeltaUniformSetCover δ ℬ ∧ dcBary ℬ 𝒜 := by
  obtain ⟨k, A, rfl, hA⟩ := h𝒜
  obtain ⟨hcov, B, hB, hBA⟩ := hA
  have key : ∀ i : Fin k, ∃ ℬ : Set (Set X), IsDeltaUniformSetCover δ ℬ ∧ dcBary ℬ {A i, (B i)ᶜ} := by
    intro i
    obtain ⟨C, hBC, hCA⟩ := dc_interp hδ (hBA i)
    exact dc_two hδ hCA (StronglyContained.compl hδ hBC) (Set.union_compl_self C)
  choose ℬ hℬ hbary using key
  obtain ⟨𝒟, h𝒟, hr⟩ := dc_common hδ ℬ hℬ Finset.univ
  refine ⟨𝒟, h𝒟, ?_⟩
  intro x
  obtain ⟨i, hi⟩ := mem_iUnion.1 (show x ∈ ⋃ i, B i by rw [hB]; exact mem_univ x)
  have hstar : starOfPointSet 𝒟 x ⊆ starOfPointSet (ℬ i) x := by
    intro y hy
    obtain ⟨D, hD, hxD, hyD⟩ := mem_starOfPointSet_iff.1 hy
    obtain ⟨E, hE, hDE⟩ := hr i (Finset.mem_univ i) D hD
    exact mem_starOfPointSet_iff.2 ⟨E, hE, hDE hxD, hDE hyD⟩
  have hxstar : x ∈ starOfPointSet 𝒟 x := by
    have hc : ⋃₀ 𝒟 = univ := dc_cover h𝒟
    have hx : x ∈ ⋃₀ 𝒟 := by rw [hc]; exact mem_univ x
    obtain ⟨D, hD, hxD⟩ := mem_sUnion.1 hx
    exact mem_starOfPointSet_iff.2 ⟨D, hD, hxD, hxD⟩
  obtain ⟨E, hE, hsub⟩ := hbary i x
  have hsub' : starOfPointSet 𝒟 x ⊆ E := (hstar.trans hsub)
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hE
  rcases hE with rfl | rfl
  · exact ⟨A i, ⟨i, rfl⟩, hsub'⟩
  · exact (hsub' hxstar hi).elim

/-- Star refinements of unindexed families, unfolded. -/
private lemma dc_star_iff {X : Type u} {𝓑 𝓐 : Set (Set X)} :
    IsStarRefinementSet 𝓑 𝓐 ↔ ∀ B ∈ 𝓑, ∃ A ∈ 𝓐, starOfSetSet 𝓑 B ⊆ A := by
  unfold IsStarRefinementSet IsStarRefinement
  constructor
  · intro h B hB
    obtain ⟨s, hs⟩ := h ⟨B, hB⟩
    exact ⟨s.1, s.2, hs⟩
  · intro h t
    obtain ⟨A, hA, hs⟩ := h t.1 t.2
    exact ⟨⟨A, hA⟩, hs⟩

/-- From barycentric refinements `𝓑' ≺ 𝓑 ≺ 𝒜` one gets a star refinement `𝓑' ≺ 𝒜`. -/
private lemma dc_star_of_bary {X : Type u} {𝓑' 𝓑 𝒜 : Set (Set X)} (hne : 𝒜.Nonempty)
    (h1 : dcBary 𝓑' 𝓑) (h2 : dcBary 𝓑 𝒜) : IsStarRefinementSet 𝓑' 𝒜 := by
  rw [dc_star_iff]
  intro B' hB'
  rcases B'.eq_empty_or_nonempty with hB0 | ⟨x0, hx0⟩
  · obtain ⟨A, hA⟩ := hne
    refine ⟨A, hA, fun y hy => ?_⟩
    obtain ⟨D, hD, ⟨z, hz1, _⟩, _⟩ := mem_starOfSetSet_iff.1 hy
    simp [hB0] at hz1
  · obtain ⟨A, hA, hsubA⟩ := h2 x0
    refine ⟨A, hA, fun y hy => ?_⟩
    obtain ⟨D, hD, ⟨x, hxB', hxD⟩, hyD⟩ := mem_starOfSetSet_iff.1 hy
    obtain ⟨E, hE, hsubE⟩ := h1 x
    have hx0E : x0 ∈ E := hsubE (mem_starOfPointSet_iff.2 ⟨B', hB', hxB', hx0⟩)
    have hyE : y ∈ E := hsubE (mem_starOfPointSet_iff.2 ⟨D, hD, hxD, hyD⟩)
    have hEA : E ⊆ starOfPointSet 𝓑 x0 := fun z hz => mem_starOfPointSet_iff.2 ⟨E, hE, hx0E, hz⟩
    exact hsubA (hEA hyE)

/-- Star refinement is preserved by passing to a coarser cover. -/
private lemma dc_star_trans {X : Type u} {𝓑' 𝓑 𝒜 : Set (Set X)} (h1 : IsStarRefinementSet 𝓑' 𝓑)
    (h2 : IsRefinementSet 𝓑 𝒜) : IsStarRefinementSet 𝓑' 𝒜 := by
  rw [dc_star_iff] at h1 ⊢
  intro B' hB'
  obtain ⟨A, hA, hsub⟩ := h1 B' hB'
  obtain ⟨D, hD, hAD⟩ := h2 A hA
  exact ⟨D, hD, hsub.trans hAD⟩

/-- (UC3) for `deltaRefinableCovers`. -/
private lemma dc_uc3 {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {𝒜 : Set (Set X)}
    (h𝒜 : 𝒜 ∈ deltaRefinableCovers δ) : ∃ ℬ ∈ deltaRefinableCovers δ, IsStarRefinementSet ℬ 𝒜 := by
  obtain ⟨ℬ0, hℬ0, href⟩ := dc_refines_of_mem h𝒜
  by_cases hX : Nonempty X
  · obtain ⟨x⟩ := hX
    have hne : ℬ0.Nonempty := by
      have hc : ⋃₀ ℬ0 = univ := dc_cover hℬ0
      have hx : x ∈ ⋃₀ ℬ0 := by rw [hc]; exact mem_univ x
      obtain ⟨A, hA, -⟩ := mem_sUnion.1 hx
      exact ⟨A, hA⟩
    obtain ⟨𝓑, h𝓑, hb1⟩ := dc_bary_exist hδ hℬ0
    obtain ⟨𝓑', h𝓑', hb2⟩ := dc_bary_exist hδ h𝓑
    exact ⟨𝓑', dc_mem_of_C0 h𝓑', dc_star_trans (dc_star_of_bary hne hb2 hb1) href⟩
  · refine ⟨ℬ0, dc_mem_of_C0 hℬ0, ?_⟩
    rw [dc_star_iff]
    intro B' hB'
    obtain ⟨A, hA, -⟩ := href B' hB'
    exact ⟨A, hA, fun y _ => (hX ⟨y⟩).elim⟩

/-- The star-of-point relation for unions of point-stars: `starOfPointSet` monotone in refinement. -/
private lemma dc_cov_mono {X : Type u} {ℬ 𝒜 : Set (Set X)} (hr : IsRefinementSet ℬ 𝒜) :
    coverEntourage ℬ ⊆ coverEntourage 𝒜 := by
  rintro ⟨x, y⟩ hp
  obtain ⟨H, hH, hx, hy⟩ := mem_iUnion₂.1 hp
  obtain ⟨B, hB, hHB⟩ := hr H hH
  exact mem_iUnion₂.2 ⟨B, hB, hHB hx, hHB hy⟩

/-- Membership of a pair in `⋃{H × H : H ∈ 𝒜}`. -/
private lemma dc_mem_cov {X : Type u} {𝒜 : Set (Set X)} {x y : X} :
    (x, y) ∈ coverEntourage 𝒜 ↔ ∃ H ∈ 𝒜, x ∈ H ∧ y ∈ H := by
  constructor
  · intro h
    obtain ⟨H, hH, hxy⟩ := mem_iUnion₂.1 h
    exact ⟨H, hH, hxy.1, hxy.2⟩
  · rintro ⟨H, hH, hx, hy⟩
    exact mem_iUnion₂.2 ⟨H, hH, hx, hy⟩

/-- For a cover, `⋃{H × H : H ∈ 𝒜}` is an entourage of the diagonal. -/
private lemma dc_diag {X : Type u} {𝒜 : Set (Set X)} (h : IsCoverSet 𝒜) :
    IsDiagEntourage (coverEntourage 𝒜) := by
  have hc : ⋃₀ 𝒜 = univ := h
  have hself : ∀ x : X, (x, x) ∈ coverEntourage 𝒜 := by
    intro x
    have hx : x ∈ ⋃₀ 𝒜 := by rw [hc]; exact mem_univ x
    obtain ⟨H, hH, hxH⟩ := mem_sUnion.1 hx
    exact dc_mem_cov.2 ⟨H, hH, hxH, hxH⟩
  refine ⟨?_, ?_⟩
  · rintro ⟨x, y⟩ hxy
    have hxy' : x = y := hxy
    subst hxy'
    exact hself x
  · ext ⟨x, y⟩
    show (y, x) ∈ coverEntourage 𝒜 ↔ (x, y) ∈ coverEntourage 𝒜
    rw [dc_mem_cov, dc_mem_cov]
    constructor
    · rintro ⟨H, hH, h1, h2⟩
      exact ⟨H, hH, h2, h1⟩
    · rintro ⟨H, hH, h1, h2⟩
      exact ⟨H, hH, h2, h1⟩

/-- A δ-uniform family gives an entourage in the proximity uniformity. -/
private lemma dc_mem_prox_U {X : Type u} {δ : Set X → Set X → Prop} {k : ℕ} {D : Fin k → Set X}
    (hD : IsDeltaUniformCover δ D) : coverEntourage (Set.range D) ∈ proximityUniformity δ := by
  have hc : IsCoverSet (Set.range D) := dc_cover (dc_set_of_fam hD)
  rw [proximityUniformity, uniformityOfCovers, Set.mem_ofPred_eq]
  exact ⟨dc_diag hc, Set.range D, dc_mem_of_C0 (dc_set_of_fam hD), dc_diag hc, subset_rfl⟩

/-- The congruence of `proxTopology` in the proximity. -/
private lemma dc_proxTopology_congr {X : Type u} {δ δ' : Set X → Set X → Prop} (h : δ = δ')
    (p : IsProximity δ) (q : IsProximity δ') : proxTopology p = proxTopology q := by
  subst h
  rfl

/-- Engelking 8.4.8. For a proximity `δ` on `X`, the collection of covers that have a `δ`-uniform refinement
satisfies the cover conditions (UC1)–(UC4). -/
theorem deltaRefinableCovers_isUniformCoverCollection {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) :
    IsUniformCoverCollection (deltaRefinableCovers δ) := by
  refine ⟨?_, ?_, fun 𝒜 h𝒜 => dc_uc3 hδ h𝒜, ?_⟩
  · intro 𝒜 h𝒜 ℬ hℬ hr
    obtain ⟨ℬ0, hℬ0, href⟩ := dc_refines_of_mem h𝒜
    exact dc_mem_of hℬ ⟨ℬ0, hℬ0, dc_ref_trans href hr⟩
  · intro 𝒜₁ h₁ 𝒜₂ h₂
    obtain ⟨ℬ1, hℬ1, r1⟩ := dc_refines_of_mem h₁
    obtain ⟨ℬ2, hℬ2, r2⟩ := dc_refines_of_mem h₂
    obtain ⟨𝒜, h𝒜, s1, s2⟩ := dc_C0_inter hδ hℬ1 hℬ2
    exact ⟨𝒜, dc_mem_of_C0 h𝒜, dc_ref_trans s1 r1, dc_ref_trans s2 r2⟩
  · intro x y hxy
    have hn : ¬ δ {x} {y} := by
      rw [hδ.singleton x y]
      exact hxy
    have key : ∃ (k : ℕ) (Ai : Fin k → Set X), IsDeltaUniformCover δ Ai ∧ ∀ j, ¬ (x ∈ Ai j ∧ y ∈ Ai j) := by
      by_contra hcon
      apply hn
      rw [proximity_iff_forall_deltaUniformCover hδ]
      intro k Ai hAi
      by_contra hj
      exact hcon ⟨k, Ai, hAi, fun j hj' => hj ⟨j, ⟨x, rfl, hj'.1⟩, ⟨y, rfl, hj'.2⟩⟩⟩
    obtain ⟨k, Ai, hAi, hno⟩ := key
    refine ⟨Set.range Ai, dc_mem_of_C0 (dc_set_of_fam hAi), ?_⟩
    rintro _ ⟨j, rfl⟩ ⟨hxj, hyj⟩
    exact hno j ⟨hxj, hyj⟩

/-- Engelking 8.4.8. For a proximity `δ` on `X`, the uniformity generated by the covers that have a `δ`-uniform
refinement is a uniformity on `X`. -/
theorem proximityUniformity_isUniformity {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) :
    IsUniformity (proximityUniformity δ) := by
  unfold proximityUniformity
  exact isUniformity_uniformityOfCovers (deltaRefinableCovers_isUniformCoverCollection hδ)
    (fun 𝒜 h𝒜 => dc_cover_of_mem h𝒜) ⟨{univ}, dc_mem_of_C0 (dc_univ hδ)⟩

/-- Engelking 8.4.8. For a proximity `δ` on `X`, the uniformity generated by the covers that have a `δ`-uniform
refinement is totally bounded. -/
theorem proximityUniformity_isTotallyBounded {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) :
    IsTotallyBoundedUniform (proximityUniformity δ) := by
  classical
  have _h := hδ
  unfold IsTotallyBoundedUniform
  intro V hV
  simp only [proximityUniformity, uniformityOfCovers, Set.mem_ofPred_eq] at hV
  obtain ⟨-, 𝒜, h𝒜, -, hsub⟩ := hV
  obtain ⟨ℬ, hℬ, href⟩ := dc_refines_of_mem h𝒜
  obtain ⟨k, D, rfl, hD⟩ := hℬ
  have hDc : (⋃ i, D i) = univ := by
    have := dc_cover (dc_set_of_fam (A := D) hD)
    unfold IsCoverSet at this
    rw [Set.sUnion_range] at this
    exact this
  have hcovV : coverEntourage (Set.range D) ⊆ V := (dc_cov_mono href).trans hsub
  refine ⟨⋃ i, (if h : (D i).Nonempty then ({h.some} : Set X) else ∅), ?_, ?_⟩
  · apply Set.finite_iUnion
    intro i
    split_ifs
    · exact Set.finite_singleton _
    · exact Set.finite_empty
  · unfold IsVDense
    intro x
    have hx : x ∈ ⋃ i, D i := by rw [hDc]; exact mem_univ x
    obtain ⟨i, hxi⟩ := mem_iUnion.1 hx
    have hne : (D i).Nonempty := ⟨x, hxi⟩
    refine ⟨hne.some, mem_iUnion.2 ⟨i, ?_⟩, ?_⟩
    · simp [hne]
    · exact hcovV (dc_mem_cov.2 ⟨D i, ⟨i, rfl⟩, hxi, hne.some_mem⟩)

/-- Engelking 8.4.8. For a proximity `δ` on `X`, the proximity induced by the uniformity generated by the covers
that have a `δ`-uniform refinement is `δ` itself. -/
theorem proxOfUniformity_proximityUniformity {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) :
    proxOfUniformity (proximityUniformity δ) = δ := by
  funext A B
  apply propext
  rw [proximity_iff_forall_deltaUniformCover hδ A B]
  constructor
  · intro hprox k Ai hAi
    obtain ⟨⟨a, b⟩, hpV, hpAB⟩ := hprox _ (dc_mem_prox_U hAi)
    obtain ⟨H, ⟨j, rfl⟩, haH, hbH⟩ := dc_mem_cov.1 hpV
    exact ⟨j, ⟨a, hpAB.1, haH⟩, ⟨b, hpAB.2, hbH⟩⟩
  · intro h V hV
    simp only [proximityUniformity, uniformityOfCovers, Set.mem_ofPred_eq] at hV
    obtain ⟨-, 𝒜, h𝒜, -, hsub⟩ := hV
    obtain ⟨ℬ, hℬ, href⟩ := dc_refines_of_mem h𝒜
    obtain ⟨k, D, rfl, hD⟩ := hℬ
    obtain ⟨j, ⟨a, haA, haD⟩, ⟨b, hbB, hbD⟩⟩ := h k D hD
    have hab : (a, b) ∈ coverEntourage (Set.range D) := dc_mem_cov.2 ⟨D j, ⟨j, rfl⟩, haD, hbD⟩
    exact ⟨(a, b), hsub (dc_cov_mono href hab), Set.mk_mem_prod haA hbB⟩

/-- Engelking 8.4.8. For a proximity `δ` on `X`, the topology induced by the uniformity generated by the covers
that have a `δ`-uniform refinement is the topology induced by `δ`. -/
theorem proximityUniformity_inducedBy_proxTopology {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) :
    InducedBy (proximityUniformity δ) (proxTopology hδ) := by
  have hU := proximityUniformity_isUniformity hδ
  have hE : proxOfUniformity (proximityUniformity δ) = δ := proxOfUniformity_proximityUniformity hδ
  have hT : proxTopology hδ = proxTopology (isProximity_proxOfUniformity hU) :=
    dc_proxTopology_congr hE.symm hδ (isProximity_proxOfUniformity hU)
  rw [hT, proxTopology_proxOfUniformity_eq_topOfUniformity hU]
  exact inducedBy_topOfUniformity hU

end Engelking
