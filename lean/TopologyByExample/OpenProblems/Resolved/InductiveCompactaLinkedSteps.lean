/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InductiveCompactaLinkedIdeal

/-!
# Uniform steps for filters based on a small family of sets

Let `A` be an independent linked matrix with `𝔠` rows and columns on a set `α`, and let `D` be a
family of fewer than `𝔠` subsets of `α`. Two extension steps are proved. Each of them chooses new
sets which depend on `D` only and which work for all filters based on `D` at the same time.

* For a map `h` of `α` to itself there are sets `V false` and `V true` such that every filter
  based on `D` has, for each `i`, an extension which contains `V i` and either contains the
  complement of `h ⁻¹' V (!i)` or contains a fibre of `h`.
* For a decreasing sequence `U` there is a family of `ℵ₁` sets, the intersection of any `n` of
  which is almost contained in `U n`, which can be added to every filter based on `D` which
  contains the sequence.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.IncomparablePoints

open TopologyByExample.LinkedFilters

variable {ι α : Type} {A : ι → ι → ℕ → Set α}

/-- The intersections of finitely many members of a family. -/
@[expose] def meets (D : Set (Set α)) : Set (Set α) := sInter '' {T | T.Finite ∧ T ⊆ D}

theorem sInter_mem_meets {D T : Set (Set α)} (hT : T.Finite) (hTD : T ⊆ D) : ⋂₀ T ∈ meets D :=
  ⟨T, ⟨hT, hTD⟩, rfl⟩

theorem mk_meets_lt {D : Set (Set α)} (hD : #D < 𝔠) : #(meets D) < 𝔠 := by
  classical
  have h1 : meets D ⊆ range fun T : Finset D ↦ ⋂₀ (Subtype.val '' (T : Set D)) := by
    rintro _ ⟨T, ⟨hT, hTD⟩, rfl⟩
    refine ⟨(hT.preimage Subtype.val_injective.injOn : (Subtype.val ⁻¹' T : Set D).Finite).toFinset,
      ?_⟩
    simp only [Finite.coe_toFinset, Subtype.image_preimage_coe, inter_eq_self_of_subset_right hTD]
  refine ((mk_le_mk_of_subset h1).trans mk_range_le).trans_lt ?_
  rcases finite_or_infinite D with hf | hi
  · exact (mk_lt_aleph0 (α := Finset D)).trans aleph0_lt_continuum
  · rwa [mk_finset_of_infinite]

/-- Fewer than `𝔠` countable sets do not cover a set with `𝔠` elements. -/
theorem exists_avoid (hι : #ι = 𝔠) {Γ : Type} (hΓ : #Γ < 𝔠) (f : Γ → Set ι)
    (hf : ∀ g, (f g).Countable) : ∃ e, ∀ g, e ∉ f g := by
  by_contra! h
  have h1 : (⋃ g, f g) = Set.univ := eq_univ_of_forall fun e ↦ mem_iUnion.2 (h e)
  have h2 : #(⋃ g, f g) < 𝔠 := by
    refine (mk_iUnion_le f).trans_lt (mul_lt_of_lt aleph0_le_continuum hΓ ?_)
    exact (ciSup_le' fun g ↦ (hf g).le_aleph0).trans_lt aleph0_lt_continuum
  rw [h1, mk_univ, hι] at h2
  exact h2.false

/-- Off some columns every pattern meets each positive member of a small family in a positive
set. -/
theorem exists_column (hι : #ι = 𝔠) {Γ : Type} (hΓ : #Γ < 𝔠) (f : Γ → Set α) :
    ∃ e, ∀ g, Pos A (f g) → ∀ p : Pattern ι, p.columns ⊆ {e} →
      Pos A (f g ∩ p.realization A) := by
  classical
  let E (g : Γ) : Finset ι := if h : Pos A (f g) then h.choose else ∅
  obtain ⟨e, he⟩ := exists_avoid hι hΓ (fun g ↦ (E g : Set ι)) fun g ↦ (E g).countable_toSet
  refine ⟨e, fun g hg p hp ↦ pos_inter_pattern hg.choose_spec p ?_⟩
  have h1 : E g = hg.choose := dite_eq_left hg
  rw [← h1]
  refine Finset.disjoint_left.2 fun x hx hxE ↦ he g ?_
  rwa [← Finset.mem_singleton.1 (hp hx)]

/-- The image of a set under `h` is concentrated on a finite set, modulo the ideal. -/
@[expose] def Bdd (A : ι → ι → ℕ → Set α) (h : α → α) (Y : Set α) : Prop :=
  ∃ s : Set α, s.Finite ∧ ¬ Pos A (Y \ h ⁻¹' s)

theorem Bdd.mono {h : α → α} {Y Z : Set α} (hY : Bdd A h Y) (hZ : Z ⊆ Y) : Bdd A h Z := by
  obtain ⟨s, hs, hp⟩ := hY
  exact ⟨s, hs, fun h1 ↦ hp (h1.mono (sdiff_subset_sdiff_left hZ))⟩

/-- At most one row of a column contains the image of an unbounded set. -/
theorem subsingleton_rows
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    {h : α → α} {Y : Set α} (hY : ¬ Bdd A h Y) (e : ι) :
    {z | ¬ Pos A (Y \ h ⁻¹' A z e 1)}.Subsingleton := by
  classical
  intro z hz z' hz'
  by_contra hne
  refine hY ⟨A z e 1 ∩ A z' e 1, ?_, fun h1 ↦ ?_⟩
  · refine (hfinite e 1 {z, z'} (by simp [hne])).subset fun a ha ↦ ?_
    simpa using ha
  · rw [preimage_inter, sdiff_inter] at h1
    exact h1.of_union.elim hz hz'

/-- The two sets for a map `h`: they work for all positive intersections of members of a small
family. -/
theorem exists_pair_sets (hι : #ι = 𝔠)
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    {R : Set (Set α)} (hR : #R < 𝔠) (h : α → α) :
    ∃ V : Bool → Set α, ∀ G ∈ R, Pos A G → ∀ i, Pos A (G ∩ V i) ∧
      (Pos A ((G ∩ V i) \ h ⁻¹' V (!i)) ∨ Bdd A h (G ∩ V i)) := by
  have hcell (z e : ι) : (Pattern.single e {z} 1 (by simp)).realization A = A z e 1 := by
    ext a
    simp [Pattern.realization, Pattern.single]
  obtain ⟨e₀, he₀⟩ := exists_column (A := A) hι hR (fun G : R ↦ G.val)
  replace he₀ (G : Set α) (hG : G ∈ R) (hp : Pos A G) (z : ι) : Pos A (G ∩ A z e₀ 1) := by
    have h1 := he₀ ⟨G, hG⟩ hp (Pattern.single e₀ {z} 1 (by simp)) subset_rfl
    rwa [hcell] at h1
  obtain ⟨z₀, hz₀⟩ := exists_avoid hι hR
    (fun G : R ↦ {z | ¬ Bdd A h G.val ∧ ¬ Pos A (G.val \ h ⁻¹' A z e₀ 1)}) fun G ↦ by
      by_cases hb : Bdd A h G.val
      · simp [hb]
      · exact Subsingleton.countable fun z hz z' hz' ↦
          subsingleton_rows hfinite hb e₀ hz.2 hz'.2
  replace hz₀ (G : Set α) (hG : G ∈ R) (hb : ¬ Bdd A h G) : Pos A (G \ h ⁻¹' A z₀ e₀ 1) := by
    by_contra hp
    exact hz₀ ⟨G, hG⟩ ⟨hb, hp⟩
  have hR2 : #(R × Bool) < 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt aleph0_le_continuum hR (mk_lt_aleph0.trans aleph0_lt_continuum)
  obtain ⟨e₁, he₁⟩ := exists_column (A := A) hι hR2
    (fun G : R × Bool ↦ if G.2 then G.1.val else G.1.val \ h ⁻¹' A z₀ e₀ 1)
  have he₁' (G : Set α) (hG : G ∈ R) (hp : Pos A G) (z : ι) : Pos A (G ∩ A z e₁ 1) := by
    have h1 := he₁ (⟨G, hG⟩, true) (by simpa using hp) (Pattern.single e₁ {z} 1 (by simp))
      subset_rfl
    rw [hcell] at h1
    simpa using h1
  have he₁'' (G : Set α) (hG : G ∈ R) (hb : ¬ Bdd A h G) (z : ι) :
      Pos A (G \ h ⁻¹' A z₀ e₀ 1 ∩ A z e₁ 1) := by
    have h1 := he₁ (⟨G, hG⟩, false) (by simpa using hz₀ G hG hb)
      (Pattern.single e₁ {z} 1 (by simp)) subset_rfl
    rw [hcell] at h1
    simpa using h1
  obtain ⟨z₁, hz₁⟩ := exists_avoid hι hR
    (fun G : R ↦ {z | ¬ Bdd A h (G.val ∩ A z₀ e₀ 1) ∧
      ¬ Pos A ((G.val ∩ A z₀ e₀ 1) \ h ⁻¹' A z e₁ 1)}) fun G ↦ by
      by_cases hb : Bdd A h (G.val ∩ A z₀ e₀ 1)
      · simp [hb]
      · exact Subsingleton.countable fun z hz z' hz' ↦
          subsingleton_rows hfinite hb e₁ hz.2 hz'.2
  refine ⟨fun i ↦ if i then A z₁ e₁ 1 else A z₀ e₀ 1, fun G hG hp i ↦ ?_⟩
  cases i
  · refine ⟨by simpa using he₀ G hG hp z₀, ?_⟩
    by_cases hb : Bdd A h (G ∩ A z₀ e₀ 1)
    · exact Or.inr (by simpa using hb)
    · refine Or.inl (by_contra fun hn ↦ hz₁ ⟨G, hG⟩ ⟨hb, by simpa using hn⟩)
  · refine ⟨by simpa using he₁' G hG hp z₁, ?_⟩
    by_cases hb : Bdd A h G
    · exact Or.inr (hb.mono inter_subset_left)
    · refine Or.inl ((he₁'' G hG hb z₁).mono ?_)
      rintro a ⟨⟨ha, ha'⟩, ha''⟩
      exact ⟨⟨ha, by simpa using ha''⟩, by simpa using ha'⟩

/-- A map has been dealt with for the side `i`. -/
@[expose] def MapHandled (h : α → α) (V : Bool → Set α) (i : Bool) (F : Filter α) : Prop :=
  V i ∈ F ∧ ((h ⁻¹' V (!i))ᶜ ∈ F ∨ ∃ a, h ⁻¹' {a} ∈ F)

/-- The step for a map. -/
theorem exists_map_step (hι : #ι = 𝔠)
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite) [Countable α]
    {D : Set (Set α)} (hD : #D < 𝔠) (h : α → α) :
    ∃ (D' : Set (Set α)) (V : Bool → Set α), D'.Countable ∧ ∀ F, Based A D F → ∀ i,
      ∃ F' ≤ F, Based A (D ∪ D') F' ∧ MapHandled h V i F' := by
  obtain ⟨V, hV⟩ := exists_pair_sets (A := A) hι hfinite (mk_meets_lt hD) h
  let W (i : Bool) (o : Option α) : Set α :=
    V i ∩ o.elim (h ⁻¹' V (!i))ᶜ fun a ↦ h ⁻¹' {a}
  refine ⟨range fun q : Bool × Option α ↦ W q.1 q.2, V, countable_range _, fun F hF i ↦ ?_⟩
  have hn := hF.neBot
  -- it is enough to find a set which can be added
  suffices h1 : ∃ o, (F ⊓ 𝓟 (W i o)).NeBot by
    obtain ⟨o, ho⟩ := h1
    refine ⟨F ⊓ 𝓟 (W i o), inf_le_left, (hF.inf ho).mono ?_, ?_⟩
    · exact insert_subset (Or.inr ⟨(i, o), rfl⟩) subset_union_left
    · have h2 : W i o ∈ F ⊓ 𝓟 (W i o) := mem_inf_of_right (mem_principal_self _)
      refine ⟨mem_of_superset h2 inter_subset_left, ?_⟩
      cases o with
      | none => exact Or.inl (mem_of_superset h2 inter_subset_right)
      | some a => exact Or.inr ⟨a, mem_of_superset h2 inter_subset_right⟩
  by_cases h1 : (F ⊓ 𝓟 (W i none)).NeBot
  · exact ⟨none, h1⟩
  have h2 : ∃ T : Set (Set α), T.Finite ∧ T ⊆ D ∧ (∀ G ∈ T, G ∈ F) ∧
      ¬ Pos A (⋂₀ T ∩ W i none) := by
    by_contra! h3
    exact h1 (hF.neBot_inf h3)
  obtain ⟨T, hT, hTD, hTF, hTW⟩ := h2
  have hpos {T' : Set (Set α)} (hT' : T'.Finite) (hTF' : ∀ G ∈ T', G ∈ F) : Pos A (⋂₀ T') :=
    pos_of_mem hF.le ((sInter_mem hT').2 hTF')
  have hVi : (F ⊓ 𝓟 (V i)).NeBot := hF.neBot_inf fun T' hT' hTD' hTF' ↦
    (hV _ (sInter_mem_meets hT' hTD') (hpos hT' hTF') i).1
  obtain ⟨s, hs, hsp⟩ : Bdd A h (⋂₀ T ∩ V i) := by
    refine (hV _ (sInter_mem_meets hT hTD) (hpos hT hTF) i).2.resolve_left fun h3 ↦ hTW ?_
    refine h3.mono ?_
    rintro a ⟨⟨ha, ha'⟩, ha''⟩
    exact ⟨ha, ha', ha''⟩
  have hsF : h ⁻¹' s ∈ F ⊓ 𝓟 (V i) := by
    have h3 : ((⋂₀ T ∩ V i) \ h ⁻¹' s)ᶜ ∈ F := hF.le (by rwa [mem_posFilter, compl_compl])
    refine mem_of_superset (inter_mem (mem_inf_of_left (inter_mem h3 ((sInter_mem hT).2 hTF)))
      (mem_inf_of_right (mem_principal_self _))) ?_
    rintro a ⟨⟨ha, ha'⟩, ha''⟩
    by_contra h4
    exact ha ⟨⟨ha', ha''⟩, h4⟩
  let u := Ultrafilter.of (F ⊓ 𝓟 (V i))
  have hu : (u : Filter α) ≤ F ⊓ 𝓟 (V i) := Ultrafilter.of_le _
  have h3 : ⋃ a ∈ s, h ⁻¹' {a} ∈ u := by
    rw [← preimage_iUnion₂, biUnion_of_singleton]
    exact hu hsF
  obtain ⟨a, -, ha⟩ := (Ultrafilter.finite_biUnion_mem_iff hs).1 h3
  refine ⟨some a, u.neBot.mono (le_inf (hu.trans inf_le_left) (le_principal_iff.2 ?_))⟩
  exact inter_mem (hu (mem_inf_of_right (mem_principal_self _))) ha

/-- The step for a decreasing sequence. -/
theorem exists_sequence_step (hι : #ι = 𝔠) (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    {κ : Type} (j : κ ↪ ι) {D : Set (Set α)} (hD : #D < 𝔠) {U : ℕ → Set α} (hU : Antitone U) :
    ∃ V : κ → Set α, ∀ F, Based A D F → ∃ F' ≤ F,
      Based A (D ∪ (range V ∪ range fun n ↦ (U n)ᶜ)) F' ∧ SequenceHandled κ F' U := by
  classical
  have hD2 : #(meets D × ℕ) < 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt aleph0_le_continuum (mk_meets_lt hD)
      (mk_nat.trans_lt aleph0_lt_continuum)
  obtain ⟨e, he⟩ := exists_column (A := A) hι hD2 fun q ↦ q.1.val ∩ U q.2
  let V (x : κ) : Set α := okaySets A e U (j x)
  have hfi (E : Finset κ) :
      finiteIntersection V E = finiteIntersection (okaySets A e U) (E.map j) := by
    ext a
    simp [finiteIntersection, V]
  refine ⟨V, fun F hF ↦ ?_⟩
  have hn := hF.neBot
  by_cases hall : ∀ n, U n ∈ F
  · have key (E : Finset κ) : (F ⊓ 𝓟 (finiteIntersection V E)).NeBot := by
      refine hF.neBot_inf fun T hT hTD hTF ↦ ?_
      have h1 : Pos A (⋂₀ T ∩ U (E.card + 1)) :=
        pos_of_mem hF.le (inter_mem ((sInter_mem hT).2 hTF) (hall _))
      have h2 := he (⟨_, sInter_mem_meets hT hTD⟩, E.card + 1) h1
        (Pattern.single e (E.map j) (E.card + 1) (by simp)) subset_rfl
      refine h2.mono ?_
      rintro a ⟨⟨ha, haU⟩, hap⟩
      refine ⟨ha, mem_iInter₂.2 fun x hx ↦ mem_okaySets (k := E.card) ?_ haU⟩
      exact hap e (Finset.mem_singleton_self e) (j x) (Finset.mem_map_of_mem j hx)
    have hb := hF.adjoinFamily V key
    refine ⟨adjoinFamily F V, adjoinFamily_le F V,
      hb.mono (union_subset_union_right _ subset_union_left), Or.inr ⟨V, ?_, ?_⟩⟩
    · exact mem_adjoinFamily F V
    · intro E hE
      rw [hfi, ← E.card_map j]
      exact okaySets_finite_error A hmono hfinite e U hU _ (hE.map)
  · push Not at hall
    obtain ⟨n, hnF⟩ := hall
    have h1 : (F ⊓ 𝓟 (U n)ᶜ).NeBot := by
      rwa [neBot_iff, Ne, inf_principal_eq_bot, compl_compl]
    refine ⟨F ⊓ 𝓟 (U n)ᶜ, inf_le_left, (hF.inf h1).mono ?_,
      Or.inl ⟨n, mem_inf_of_right (mem_principal_self _)⟩⟩
    exact insert_subset (Or.inr (Or.inr ⟨n, rfl⟩)) subset_union_left

end TopologyByExample.OpenProblems.Resolved.IncomparablePoints

end
