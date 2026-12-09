/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# TBE-OP-4546: Jacobson spectral spaces are not reflective in `Top`

We disprove `Opit2Ch57To70.BstEveryTopSpaceJacspectralifiable`
(Echi, Open Problems in Topology II, Ch. 61, Problem BST 2, p. 671): the Sierpiński space
`X = (Bool, τ_𝕊)` admits no categorical reflection into the full subcategory of Jacobson spectral
(`jacspectral`) spaces and continuous maps.

## Counterexample

Let `Z₀ = Option ℕ` carry the `Spec ℤ` topology in which `U` is open iff `U = ∅` or
`none ∈ U ∧ Uᶜ.Finite`. Then `Z₀` is sober, compact, every open set is compact (so `Z₀` is
spectral), and every closed set is the closure of its closed points (so `Z₀` is Jacobson
spectral). Moreover, a map `h : W → Z₀` is continuous whenever `h ⁻¹' {some n}` is closed for
every `n : ℕ`.

Suppose `(Y, p : Bool → Y)` were a reflection of `(Bool, τ_𝕊)` into Jacobson spectral spaces.
Factoring the continuous map `f(false) = some 0, f(true) = none` through `p` forces
`y₀ := p false ≠ p true =: y₁`, while continuity of `p` gives `y₀ ∈ closure {y₁}` (so `{y₁}` is
not closed) and sobriety of `Y` gives `y₁ ∉ A := closure {y₀}`. Applying the Jacobson property to
`closure {y₁}` yields a closed point `c ∉ A` (hence `c ≠ y₁`). Defining `g₁, g₂ : Y → Z₀` that
both send `A` to `some 0` and all other points to `none`, except `g₂ c = some 1`, produces two
distinct continuous factorizations of `f` through `p`, contradicting uniqueness.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4546

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch57To70
open Set Topology

/-- The Sierpiński topology on `Bool`: open sets are `∅`, `{true}`, and `univ`. -/
@[instance_reducible]
def sierpTop : TopologicalSpace Bool where
  IsOpen U := U = ∅ ∨ true ∈ U
  isOpen_univ := Or.inr trivial
  isOpen_inter U V hU hV := by
    rcases hU with rfl | h1
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | h2
      · exact Or.inl (inter_empty U)
      · exact Or.inr ⟨h1, h2⟩
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, true ∈ U
    · obtain ⟨U, hUS, htU⟩ := h
      exact Or.inr (mem_sUnion.mpr ⟨U, hUS, htU⟩)
    · push Not at h
      refine Or.inl (eq_empty_iff_forall_notMem.mpr ?_)
      rintro b hb
      obtain ⟨U, hUS, hbU⟩ := mem_sUnion.mp hb
      rcases hS U hUS with rfl | htU
      · exact hbU
      · exact h U hUS htU

/-- The `Spec ℤ`-type topology on `Option ℕ`: `U` is open iff `U = ∅` or `none ∈ U ∧ Uᶜ.Finite`. -/
@[instance_reducible]
def specZTop : TopologicalSpace (Option ℕ) where
  IsOpen U := U = ∅ ∨ (none ∈ U ∧ Uᶜ.Finite)
  isOpen_univ := Or.inr ⟨trivial, by simp⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hn1, hf1⟩
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | ⟨hn2, hf2⟩
      · exact Or.inl (inter_empty U)
      · exact Or.inr ⟨⟨hn1, hn2⟩, by rw [compl_inter]; exact hf1.union hf2⟩
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, none ∈ U ∧ Uᶜ.Finite
    · obtain ⟨U, hUS, hnU, hfU⟩ := h
      refine Or.inr ⟨mem_sUnion.mpr ⟨U, hUS, hnU⟩, hfU.subset ?_⟩
      intro x hx hU
      exact hx (mem_sUnion.mpr ⟨U, hUS, hU⟩)
    · push Not at h
      refine Or.inl (eq_empty_iff_forall_notMem.mpr ?_)
      rintro x hx
      obtain ⟨U, hUS, hxU⟩ := mem_sUnion.mp hx
      rcases hS U hUS with rfl | ⟨hnU, hfU⟩
      · exact hxU
      · exact h U hUS hnU hfU

lemma isClosed_specZ_iff {F : Set (Option ℕ)} :
    @IsClosed (Option ℕ) specZTop F ↔ F = univ ∨ (none ∉ F ∧ F.Finite) := by
  let : TopologicalSpace (Option ℕ) := specZTop
  rw [← isOpen_compl_iff]
  change Fᶜ = ∅ ∨ (none ∈ Fᶜ ∧ (Fᶜ)ᶜ.Finite) ↔ _
  simp [compl_empty_iff]

lemma isClosed_specZ_singleton_some (n : ℕ) :
    @IsClosed (Option ℕ) specZTop {some n} := by
  rw [isClosed_specZ_iff]
  exact Or.inr ⟨by rintro ⟨⟩, finite_singleton (some n)⟩

lemma closure_specZ_none :
    @closure (Option ℕ) specZTop {none} = univ := by
  let : TopologicalSpace (Option ℕ) := specZTop
  apply eq_univ_of_forall
  intro x
  have hcl : IsClosed (closure ({none} : Set (Option ℕ))) := isClosed_closure
  rcases isClosed_specZ_iff.mp hcl with huniv | ⟨hnot, _⟩
  · rw [huniv]; trivial
  · exact False.elim (hnot (subset_closure (mem_singleton none)))

lemma isSoberSpace_specZ : @IsSoberSpace (Option ℕ) specZTop := by
  let : TopologicalSpace (Option ℕ) := specZTop
  intro F hFc hFir
  rcases isClosed_specZ_iff.mp hFc with rfl | ⟨hnot, hFfin⟩
  · refine ⟨none, closure_specZ_none, ?_⟩
    intro x hx
    cases x with
    | none => rfl
    | some n =>
      rw [(isClosed_specZ_singleton_some n).closure_eq] at hx
      have hmem : (none : Option ℕ) ∈ ({some n} : Set (Option ℕ)) := hx.symm ▸ trivial
      cases hmem
  · obtain ⟨x, hxF⟩ := hFir.nonempty
    have hFsub : F = {x} := by
      ext y
      constructor
      · intro hyF
        by_contra hne
        have h1o : IsOpen ({x}ᶜ : Set (Option ℕ)) := by
          rw [isOpen_compl_iff]
          rw [isClosed_specZ_iff]
          exact Or.inr ⟨fun h ↦ hnot (h ▸ hxF), finite_singleton x⟩
        have h2o : IsOpen ((F \ {x})ᶜ : Set (Option ℕ)) := by
          rw [isOpen_compl_iff]
          rw [isClosed_specZ_iff]
          exact Or.inr ⟨fun h ↦ hnot h.1, hFfin.subset sdiff_subset⟩
        have h1ne : (F ∩ ({x}ᶜ : Set (Option ℕ))).Nonempty := ⟨y, hyF, hne⟩
        have h2ne : (F ∩ (F \ {x})ᶜ).Nonempty := ⟨x, hxF, fun h ↦ h.2 rfl⟩
        obtain ⟨z, hzF, hzx, hznot⟩ := hFir.isPreirreducible _ _ h1o h2o h1ne h2ne
        exact hznot ⟨hzF, hzx⟩
      · intro hy; rw [mem_singleton_iff.mp hy]; exact hxF
    subst hFsub
    have hxcl : IsClosed ({x} : Set (Option ℕ)) := by
      rw [isClosed_specZ_iff]
      exact Or.inr ⟨fun h ↦ hnot (h ▸ mem_singleton x), finite_singleton x⟩
    refine ⟨x, hxcl.closure_eq, ?_⟩
    intro z hz
    have hzmem : z ∈ ({x} : Set (Option ℕ)) := hz ▸ subset_closure (mem_singleton z)
    exact mem_singleton_iff.mp hzmem

lemma isCompact_of_isOpen_specZ {S : Set (Option ℕ)} (hSo : @IsOpen (Option ℕ) specZTop S) :
    @IsCompact (Option ℕ) specZTop S := by
  let : TopologicalSpace (Option ℕ) := specZTop
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hScov
  rcases hSo with rfl | ⟨hnS, _⟩
  · exact ⟨∅, by simp⟩
  · obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hScov hnS)
    have hU₀fin : (U i₀)ᶜ.Finite := by
      rcases hUo i₀ with h | ⟨_, hfin⟩
      · rw [h] at hi₀; exact False.elim hi₀
      · exact hfin
    have hrem_fin : (S \ U i₀).Finite := hU₀fin.subset fun x hx ↦ hx.2
    have hchoose : ∀ x : Option ℕ, x ∈ S \ U i₀ → ∃ i : ι, x ∈ U i :=
      fun x hx ↦ mem_iUnion.mp (hScov hx.1)
    choose f hf using hchoose
    classical
    refine ⟨insert i₀ (hrem_fin.toFinset.attach.image fun x ↦
      f x.val (hrem_fin.mem_toFinset.mp x.property)), ?_⟩
    intro x hxS
    by_cases hx0 : x ∈ U i₀
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self i₀ _, hx0⟩
    · have hxrem : x ∈ S \ U i₀ := ⟨hxS, hx0⟩
      refine mem_iUnion₂.mpr ⟨f x hxrem, Finset.mem_insert_of_mem ?_, hf x hxrem⟩
      refine Finset.mem_image.mpr ⟨⟨x, hrem_fin.mem_toFinset.mpr hxrem⟩,
        Finset.mem_attach _ _, rfl⟩

lemma isJacSpectralSpace_specZ : @IsJacSpectralSpace (Option ℕ) specZTop := by
  let : TopologicalSpace (Option ℕ) := specZTop
  refine ⟨⟨isSoberSpace_specZ, isCompact_univ_iff.mp (isCompact_of_isOpen_specZ isOpen_univ),
    ⟨{U : Set (Option ℕ) | IsOpen U}, TopologicalSpace.isTopologicalBasis_opens,
      fun U hUo ↦ ⟨isCompact_of_isOpen_specZ hUo, hUo⟩⟩,
    fun U V _ hUo _ hVo ↦ isCompact_of_isOpen_specZ (hUo.inter hVo)⟩, ?_⟩
  intro F hFc
  rcases isClosed_specZ_iff.mp hFc with rfl | ⟨hnot, hFfin⟩
  · apply Eq.symm
    have hcl : IsClosed (closure {x : Option ℕ | x ∈ univ ∧ IsClosed ({x} : Set (Option ℕ))}) :=
      isClosed_closure
    rcases isClosed_specZ_iff.mp hcl with huniv | ⟨_, hfin⟩
    · exact huniv
    · exfalso
      have hsub : range (some : ℕ → Option ℕ) ⊆
          closure {x : Option ℕ | x ∈ univ ∧ IsClosed ({x} : Set (Option ℕ))} := by
        rintro _ ⟨n, rfl⟩
        exact subset_closure ⟨trivial, isClosed_specZ_singleton_some n⟩
      exact Set.infinite_range_of_injective (Option.some_injective ℕ) (hfin.subset hsub)
  · have heq : {x ∈ F | IsClosed ({x} : Set (Option ℕ))} = F := by
      ext x
      simp only [mem_ofPred_eq, and_iff_left_iff_imp]
      intro hxF
      cases x with
      | none => exact False.elim (hnot hxF)
      | some n => exact isClosed_specZ_singleton_some n
    rw [heq, hFc.closure_eq]

/-- A map into `(Option ℕ, specZTop)` is continuous if every `{some n}` has closed preimage. -/
lemma continuous_to_specZ {W : Type} [TopologicalSpace W] (h : W → Option ℕ)
    (hclosed : ∀ n : ℕ, IsClosed (h ⁻¹' {some n})) :
    @Continuous W (Option ℕ) _ specZTop h := by
  let : TopologicalSpace (Option ℕ) := specZTop
  rw [continuous_def]
  intro U hUo
  rcases hUo with rfl | ⟨hnU, hUfin⟩
  · exact isOpen_empty
  · rw [← isClosed_compl_iff, ← preimage_compl]
    have hsub : Uᶜ = ⋃ n ∈ (some ⁻¹' Uᶜ : Set ℕ), ({some n} : Set (Option ℕ)) := by
      ext x
      cases x with
      | none => simp [hnU]
      | some n => simp
    have hfinN : (some ⁻¹' Uᶜ : Set ℕ).Finite :=
      hUfin.preimage (Option.some_injective ℕ).injOn
    rw [hsub, preimage_iUnion₂]
    exact hfinN.isClosed_biUnion fun n _ ↦ hclosed n

/-- **TBE-OP-4546** is false: the Sierpiński space admits no reflection into Jacobson spectral
spaces and continuous maps. -/
theorem disproved : ¬ Opit2Ch57To70.BstEveryTopSpaceJacspectralifiable := by
  intro hRefl
  obtain ⟨Y, tY, p, hYjac, hpcont, huniv⟩ := @hRefl Bool sierpTop
  let : TopologicalSpace Y := tY
  let f : Bool → Option ℕ := fun b ↦ if b then none else some 0
  have hfcont : @Continuous Bool (Option ℕ) sierpTop specZTop f := by
    let : TopologicalSpace Bool := sierpTop
    refine continuous_to_specZ f fun n ↦ ?_
    cases n with
    | zero =>
      have heq : f ⁻¹' {some 0} = {false} := by
        ext b; cases b <;> simp [f]
      rw [heq, ← isOpen_compl_iff]
      exact Or.inr (by simp)
    | succ k =>
      have heq : f ⁻¹' {some (k + 1)} = ∅ := by
        ext b; cases b <;> simp [f]
      rw [heq]
      exact isClosed_empty
  obtain ⟨g₀, ⟨_, hg₀fac⟩, huniq⟩ :=
    @huniv (Option ℕ) specZTop isJacSpectralSpace_specZ f hfcont
  let y₀ : Y := p false
  let y₁ : Y := p true
  have hyne : y₀ ≠ y₁ := by
    intro heq
    have h0 : g₀ y₀ = some 0 := hg₀fac false
    have h1 : g₀ y₁ = none := hg₀fac true
    rw [heq, h1] at h0
    cases h0
  have hy₀_mem : y₀ ∈ closure ({y₁} : Set Y) := by
    let : TopologicalSpace Bool := sierpTop
    have hft : false ∈ closure ({true} : Set Bool) := by
      rw [mem_closure_iff]
      rintro U (rfl | htU) hfalse
      · exact False.elim hfalse
      · exact ⟨true, htU, rfl⟩
    have hmem : p false ∈ closure (p '' ({true} : Set Bool)) :=
      image_closure_subset_closure_image hpcont ⟨false, hft, rfl⟩
    simpa [y₀, y₁] using hmem
  have hy₁_not_closed : ¬ IsClosed ({y₁} : Set Y) := by
    intro hcl
    rw [hcl.closure_eq] at hy₀_mem
    exact hyne (mem_singleton_iff.mp hy₀_mem)
  let A : Set Y := closure ({y₀} : Set Y)
  have hAc : IsClosed A := isClosed_closure
  have hy₁_not_A : y₁ ∉ A := by
    intro hy₁A
    have heqcl : closure ({y₀} : Set Y) = closure ({y₁} : Set Y) :=
      le_antisymm
        (closure_minimal (singleton_subset_iff.mpr hy₀_mem) isClosed_closure)
        (closure_minimal (singleton_subset_iff.mpr hy₁A) isClosed_closure)
    have hirr : IsIrreducible (closure ({y₀} : Set Y)) := isIrreducible_singleton.closure
    obtain ⟨z, _, hzuniq⟩ := hYjac.1.1 (closure ({y₀} : Set Y)) isClosed_closure hirr
    exact hyne ((hzuniq y₀ rfl).trans (hzuniq y₁ heqcl.symm).symm)
  let F : Set Y := closure ({y₁} : Set Y)
  let C : Set Y := {y ∈ F | IsClosed ({y} : Set Y)}
  have hFeq : F = closure C := hYjac.2 F isClosed_closure
  have hex_c : ∃ c ∈ C, c ∉ A := by
    by_contra hno
    push Not at hno
    have hsub : closure C ⊆ A := closure_minimal hno hAc
    exact hy₁_not_A (hsub (hFeq ▸ subset_closure (mem_singleton y₁)))
  obtain ⟨c, ⟨_, hc_closed⟩, hc_not_A⟩ := hex_c
  have hc_ne_y₁ : c ≠ y₁ := fun heq ↦ hy₁_not_closed (heq ▸ hc_closed)
  classical
  let g₁ : Y → Option ℕ := fun y ↦ if y ∈ A then some 0 else none
  let g₂ : Y → Option ℕ := fun y ↦ if y ∈ A then some 0 else if y = c then some 1 else none
  have hg₁_cont : @Continuous Y (Option ℕ) tY specZTop g₁ := by
    refine continuous_to_specZ g₁ fun n ↦ ?_
    cases n with
    | zero =>
      have heq : g₁ ⁻¹' {some 0} = A := by
        ext y; by_cases hy : y ∈ A <;> simp [g₁, hy]
      rw [heq]; exact hAc
    | succ k =>
      have heq : g₁ ⁻¹' {some (k + 1)} = ∅ := by
        ext y; by_cases hy : y ∈ A <;> simp [g₁, hy]
      rw [heq]; exact isClosed_empty
  have hg₂_cont : @Continuous Y (Option ℕ) tY specZTop g₂ := by
    refine continuous_to_specZ g₂ fun n ↦ ?_
    cases n with
    | zero =>
      have heq : g₂ ⁻¹' {some 0} = A := by
        ext y; by_cases hy : y ∈ A <;> by_cases hyc : y = c <;> simp [g₂, hy, hyc]
      rw [heq]; exact hAc
    | succ k =>
      cases k with
      | zero =>
        have heq : g₂ ⁻¹' {some 1} = {c} := by
          ext y
          by_cases hy : y ∈ A
          · exact iff_of_false (by simp [g₂, hy]) fun h ↦ hc_not_A (h ▸ hy)
          · by_cases hyc : y = c
            · subst hyc; simp [g₂, hc_not_A]
            · simp [g₂, hy, hyc]
        rw [heq]; exact hc_closed
      | succ m =>
        have heq : g₂ ⁻¹' {some (m + 2)} = ∅ := by
          ext y
          by_cases hy : y ∈ A
          · simp [g₂, hy]
          · by_cases hyc : y = c
            · subst hyc; simp [g₂, hc_not_A]
            · simp [g₂, hy, hyc]
        rw [heq]; exact isClosed_empty
  have hg₁_fac : ∀ b : Bool, g₁ (p b) = f b := by
    intro b; cases b
    · simp [g₁, f, A, y₀, subset_closure (mem_singleton y₀)]
    · simp [g₁, f, y₁, hy₁_not_A]
  have hg₂_fac : ∀ b : Bool, g₂ (p b) = f b := by
    intro b; cases b
    · simp [g₂, f, A, y₀, subset_closure (mem_singleton y₀)]
    · simp [g₂, f, y₁, hy₁_not_A, hc_ne_y₁.symm]
  have hg₁₂ : g₁ = g₂ := (huniq g₁ ⟨hg₁_cont, hg₁_fac⟩).trans (huniq g₂ ⟨hg₂_cont, hg₂_fac⟩).symm
  have hval := congrFun hg₁₂ c
  simp [g₁, g₂, hc_not_A] at hval

end TopologyByExample.OpenProblems.Solutions.TbeOp4546
