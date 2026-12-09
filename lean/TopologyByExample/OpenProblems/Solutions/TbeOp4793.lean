/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# TBE-OP-4793: Multifunction maximality characterization of `θ`-compactness

We prove `QagtPartQ3.GansterJafariThetaCompactViaUpperThetaContMultifunction` (Ganster–Jafari,
QAGT 39(2), Question 6.4, p. 7): a nonempty space `X` is `θ`-compact if and only if every upper
`θ`-continuous multifunction `F : X → Set Y` with nonempty values into a `T₁` space `Y` attains
a maximal value under inclusion.

## Proof

We first show that `IsThetaOpen` already forms a topology, so open sets of `thetaTop X` coincide
with `θ`-open sets.

* (`→`) Suppose `(X, thetaTop X)` is compact. Given a `T₁` space `Y` and an upper `θ`-continuous
  multifunction `F : X → Set Y` with nonempty values, for every `A ⊆ Y` the set `{x | A ⊆ F x}`
  is `θ`-closed because its complement is `⋃ y ∈ A, {x | F x ⊆ {y}ᶜ}` and each `{y}ᶜ` is open in
  `Y`. Any chain in `range F` therefore yields a family of `θ`-closed sets with the finite
  intersection property; by `θ`-compactness their intersection is nonempty, giving an upper bound
  in `range F`. Zorn's lemma yields a maximal value `F x₀`.
* (`←`) Suppose `(X, thetaTop X)` is not compact. Let `κ` be the minimal cardinality of a
  `θ`-open cover of `X` with no finite subcover. Indexing such a cover by `T = κ.ord.ToType`
  (an initial well-order of cardinality `κ` with no greatest element) and taking cumulative unions
  `W α = ⋃ β < α, U β` produces an increasing chain of proper `θ`-open subsets covering `X`.
  Equipping `Y = Option T` with the cofinite `T₁` topology and setting
  `F x = {none} ∪ {some α | x ∉ W α}` gives an upper `θ`-continuous multifunction with nonempty
  values and no maximal value, contradicting the hypothesis.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4793

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open Set

lemma isThetaOpen_iff {X : Type} [TopologicalSpace X] {U : Set X} :
    IsThetaOpen U ↔ ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ closure V ⊆ U := by
  constructor
  · intro hU x hxU
    have hnot : x ∉ thetaClosure Uᶜ := by
      rw [hU]
      exact fun hc ↦ hc hxU
    simp only [thetaClosure, mem_ofPred_eq, not_forall] at hnot
    obtain ⟨V, hVo, hxV, hemp⟩ := hnot
    refine ⟨V, hVo, hxV, fun z hz ↦ ?_⟩
    by_contra hzU
    exact hemp ⟨z, hzU, hz⟩
  · intro h
    ext x
    constructor
    · intro hx
      by_contra hxU
      have hxU' : x ∈ U := not_not.mp hxU
      obtain ⟨V, hVo, hxV, hclV⟩ := h x hxU'
      obtain ⟨z, hzUc, hzcl⟩ := hx V hVo hxV
      exact hzUc (hclV hzcl)
    · intro hxUc V _ hxV
      exact ⟨x, hxUc, subset_closure hxV⟩

lemma isThetaOpen_empty {X : Type} [TopologicalSpace X] : IsThetaOpen (∅ : Set X) :=
  isThetaOpen_iff.mpr fun _ h ↦ False.elim h

lemma isThetaOpen_univ {X : Type} [TopologicalSpace X] : IsThetaOpen (univ : Set X) :=
  isThetaOpen_iff.mpr fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩

lemma isThetaOpen_inter {X : Type} [TopologicalSpace X] {U₁ U₂ : Set X}
    (h₁ : IsThetaOpen U₁) (h₂ : IsThetaOpen U₂) : IsThetaOpen (U₁ ∩ U₂) := by
  rw [isThetaOpen_iff] at h₁ h₂ ⊢
  intro x ⟨hx₁, hx₂⟩
  obtain ⟨V₁, hV₁o, hxV₁, hcl₁⟩ := h₁ x hx₁
  obtain ⟨V₂, hV₂o, hxV₂, hcl₂⟩ := h₂ x hx₂
  refine ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hxV₁, hxV₂⟩, ?_⟩
  exact closure_inter_subset.trans (inter_subset_inter hcl₁ hcl₂)

lemma isThetaOpen_sUnion {X : Type} [TopologicalSpace X] {𝒮 : Set (Set X)}
    (h𝒮 : ∀ U ∈ 𝒮, IsThetaOpen U) : IsThetaOpen (⋃₀ 𝒮) := by
  rw [isThetaOpen_iff]
  rintro x ⟨U, hU𝒮, hxU⟩
  obtain ⟨V, hVo, hxV, hclV⟩ := isThetaOpen_iff.mp (h𝒮 U hU𝒮) x hxU
  exact ⟨V, hVo, hxV, hclV.trans (subset_sUnion_of_mem hU𝒮)⟩

lemma isThetaOpen_iUnion {X : Type} [TopologicalSpace X] {ι : Type*} {U : ι → Set X}
    (hU : ∀ i, IsThetaOpen (U i)) : IsThetaOpen (⋃ i, U i) := by
  rw [← sUnion_range]
  exact isThetaOpen_sUnion (by rintro _ ⟨i, rfl⟩; exact hU i)

lemma isOpen_thetaTop_iff {X : Type} [TopologicalSpace X] {U : Set X} :
    @IsOpen X (thetaTop X) U ↔ IsThetaOpen U := by
  constructor
  · intro h
    induction h with
    | basic U hU => exact hU
    | univ => exact isThetaOpen_univ
    | inter _ _ _ _ ih1 ih2 => exact isThetaOpen_inter ih1 ih2
    | sUnion _ _ ih => exact isThetaOpen_sUnion ih
  · intro hU
    exact TopologicalSpace.GenerateOpen.basic U hU

lemma isThetaOpen_biInter_finset {X : Type} [TopologicalSpace X] {α : Type*}
    (s : Finset α) {U : α → Set X} (hU : ∀ a ∈ s, IsThetaOpen (U a)) :
    IsThetaOpen (⋂ a ∈ s, U a) := by
  classical
  refine Finset.induction_on s ?_ ?_ hU
  · intro _
    simpa using isThetaOpen_univ
  · intro a s _ ih hUa
    rw [Finset.set_biInter_insert]
    exact isThetaOpen_inter (hUa a (Finset.mem_insert_self a s))
      (ih fun b hb ↦ hUa b (Finset.mem_insert_of_mem hb))

/-- The cofinite topology on a type `Y`. -/
@[instance_reducible]
def cofiniteTop (Y : Type) : TopologicalSpace Y where
  IsOpen V := V = ∅ ∨ Vᶜ.Finite
  isOpen_univ := Or.inr (by simp)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hUf
    · exact Or.inl (empty_inter _)
    · rcases hV with rfl | hVf
      · exact Or.inl (inter_empty _)
      · right
        rw [compl_inter]
        exact hUf.union hVf
  isOpen_sUnion 𝒮 h𝒮 := by
    by_cases hne : ∃ U ∈ 𝒮, U ≠ ∅
    · obtain ⟨U, hU𝒮, hUne⟩ := hne
      rcases h𝒮 U hU𝒮 with h | hUf
      · exact False.elim (hUne h)
      · right
        exact hUf.subset (compl_subset_compl.mpr (subset_sUnion_of_mem hU𝒮))
    · left
      push Not at hne
      ext y
      simp only [mem_sUnion, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro U hU𝒮
      rw [hne U hU𝒮]
      exact id

lemma t1Space_cofiniteTop (Y : Type) : @T1Space Y (cofiniteTop Y) := by
  let _ : TopologicalSpace Y := cofiniteTop Y
  refine ⟨fun y ↦ ?_⟩
  rw [← isOpen_compl_iff]
  right
  rw [compl_compl]
  exact finite_singleton y

/-- Forward direction: `θ`-compactness implies every upper `θ`-continuous multifunction into a
`T₁` space attains a maximal value. -/
lemma forward {X : Type} [tX : TopologicalSpace X] (hne : Nonempty X) (hcomp : IsThetaCompact X) :
    ∀ (Y : Type) [TopologicalSpace Y] (F : X → Set Y),
      T1Space Y → (∀ x, (F x).Nonempty) → IsUpperThetaContMulti F →
      ∃ x₀ : X, ∀ x : X, F x₀ ⊆ F x → F x = F x₀ := by
  intro Y _ F hT1 _ hFuc
  have hchain : ∀ c ⊆ range F, IsChain (· ⊆ ·) c → ∃ ub ∈ range F, ∀ A ∈ c, A ⊆ ub := by
    intro c hc hch
    by_cases hce : c = ∅
    · obtain ⟨x₀⟩ := hne
      refine ⟨F x₀, ⟨x₀, rfl⟩, fun A hA ↦ ?_⟩
      rw [hce] at hA
      exact False.elim hA
    · let K : c → Set X := fun A ↦ {x : X | A.val ⊆ F x}
      have hKopenCompl : ∀ A : c, @IsOpen X (thetaTop X) (K A)ᶜ := by
        intro A
        have hEq : (K A)ᶜ = ⋃ y ∈ A.val, {x : X | F x ⊆ ({y} : Set Y)ᶜ} := by
          ext x
          simp only [K, mem_compl_iff, mem_ofPred_eq, subset_def, not_forall, mem_iUnion,
            exists_prop]
          constructor
          · rintro ⟨y, hyA, hyFx⟩
            exact ⟨y, hyA, fun z hz hzy ↦ hyFx (hzy ▸ hz)⟩
          · rintro ⟨y, hyA, hsub⟩
            exact ⟨y, hyA, fun hyFx ↦ hsub y hyFx rfl⟩
        rw [hEq]
        refine @isOpen_biUnion X Y (thetaTop X) _ _ fun y _ ↦
          (@isOpen_thetaTop_iff X tX _).mpr ?_
        exact hFuc ({y} : Set Y)ᶜ isClosed_singleton.isOpen_compl
      have hneInter : (⋂ A : c, K A).Nonempty := by
        by_contra hemp
        have hcov : (univ : Set X) ⊆ ⋃ A : c, (K A)ᶜ := by
          intro x _
          by_contra hx
          rw [mem_iUnion] at hx
          push Not at hx
          exact hemp ⟨x, mem_iInter.mpr fun A ↦ not_not.mp (hx A)⟩
        have hcompU : @IsCompact X (thetaTop X) univ := @isCompact_univ X (thetaTop X) hcomp
        obtain ⟨t, ht⟩ := by
          let _ : TopologicalSpace X := thetaTop X
          exact hcompU.elim_finite_subcover (fun A : c ↦ (K A)ᶜ) hKopenCompl hcov
        have hfin : ∃ x : X, ∀ A ∈ t, x ∈ K A := by
          classical
          refine Finset.induction_on t ?_ ?_
          · obtain ⟨x₀⟩ := hne
            exact ⟨x₀, fun _ h ↦ False.elim (Finset.notMem_empty _ h)⟩
          · intro A s _ _
            have hmax : ∃ M ∈ insert A s, ∀ B ∈ insert A s, B.val ⊆ M.val := by
              suffices h : ∀ u : Finset c, u.Nonempty → ∃ M ∈ u, ∀ B ∈ u, B.val ⊆ M.val from
                h (insert A s) (Finset.insert_nonempty A s)
              intro u
              refine Finset.induction_on u ?_ ?_
              · rintro ⟨_, h⟩
                exact False.elim (Finset.notMem_empty _ h)
              · intro B v _ ih _
                by_cases hve : v.Nonempty
                · obtain ⟨M, hMv, hMmax⟩ := ih hve
                  rcases hch.total B.property M.property with hBM | hMB
                  · refine ⟨M, Finset.mem_insert_of_mem hMv, fun C hC ↦ ?_⟩
                    rcases Finset.mem_insert.mp hC with rfl | hCv
                    · exact hBM
                    · exact hMmax C hCv
                  · refine ⟨B, Finset.mem_insert_self B v, fun C hC ↦ ?_⟩
                    rcases Finset.mem_insert.mp hC with rfl | hCv
                    · exact Subset.rfl
                    · exact (hMmax C hCv).trans hMB
                · rw [Finset.not_nonempty_iff_eq_empty] at hve
                  subst hve
                  exact ⟨B, Finset.mem_singleton_self B, fun C hC ↦
                    (Finset.mem_singleton.mp hC) ▸ Subset.rfl⟩
            obtain ⟨M, _, hMmax⟩ := hmax
            obtain ⟨x, hx⟩ := hc M.property
            refine ⟨x, fun B hB ↦ ?_⟩
            change B.val ⊆ F x
            rw [hx]
            exact hMmax B hB
        obtain ⟨x, hx⟩ := hfin
        have hmem := ht (mem_univ x)
        simp only [mem_iUnion, exists_prop] at hmem
        obtain ⟨A, hAt, hxA⟩ := hmem
        exact hxA (hx A hAt)
      obtain ⟨z, hz⟩ := hneInter
      exact ⟨F z, ⟨z, rfl⟩, fun A hA ↦ mem_iInter.mp hz ⟨A, hA⟩⟩
  obtain ⟨M, ⟨x₀, rfl⟩, hmax⟩ := zorn_subset (range F) hchain
  exact ⟨x₀, fun x hsub ↦ (hmax ⟨x, rfl⟩ hsub).antisymm hsub⟩

/-- Initial segment cardinality in `κ.ord.ToType` is strictly less than `κ`. -/
lemma mk_Iio_toType_lt {κ : Cardinal.{0}} (α : κ.ord.ToType) :
    Cardinal.mk {β : κ.ord.ToType | β < α} < κ := by
  have hlt : Ordinal.typein (· < · : κ.ord.ToType → κ.ord.ToType → Prop) α < κ.ord := by
    have h1 := Ordinal.typein_lt_type (· < · : κ.ord.ToType → κ.ord.ToType → Prop) α
    rwa [Ordinal.type_toType κ.ord] at h1
  have hcard : Cardinal.mk {β : κ.ord.ToType | β < α} =
      (Ordinal.typein (· < · : κ.ord.ToType → κ.ord.ToType → Prop) α).card := by
    rw [Ordinal.card_typein]
    rfl
  rw [hcard]
  exact Cardinal.lt_ord.mp hlt

/-- Backward direction: if `X` is not `θ`-compact, there is an upper `θ`-continuous multifunction
with nonempty values into a `T₁` space attaining no maximal value. -/
lemma backward {X : Type} [tX : TopologicalSpace X]
    (hnotcomp : ¬ IsThetaCompact X) :
    ¬ (∀ (Y : Type) [TopologicalSpace Y] (F : X → Set Y),
      T1Space Y → (∀ x, (F x).Nonempty) → IsUpperThetaContMulti F →
      ∃ x₀ : X, ∀ x : X, F x₀ ⊆ F x → F x = F x₀) := by
  intro hall
  let S : Set Cardinal.{0} :=
    {κ : Cardinal.{0} | ∃ (I : Type) (U : I → Set X),
      Cardinal.mk I = κ ∧ (∀ i, IsThetaOpen (U i)) ∧ (⋃ i, U i) = univ ∧
      ∀ t : Finset I, (⋃ i ∈ t, U i) ≠ univ}
  have hSne : S.Nonempty := by
    have hnotf : ¬ ∀ {ι : Type} (U : ι → Set X),
        (∀ i, @IsOpen X (thetaTop X) (U i)) → (univ : Set X) ⊆ ⋃ i, U i →
        ∃ t : Finset ι, (univ : Set X) ⊆ ⋃ i ∈ t, U i := by
      let _ : TopologicalSpace X := thetaTop X
      have hnotc : ¬ IsCompact (univ : Set X) := fun hc ↦ hnotcomp ⟨hc⟩
      exact isCompact_iff_finite_subcover.not.mp hnotc
    push Not at hnotf
    obtain ⟨I, U, hUo, hcov, hnofin⟩ := hnotf
    refine ⟨Cardinal.mk I, I, U, rfl, fun i ↦ (@isOpen_thetaTop_iff X tX _).mp (hUo i),
      univ_subset_iff.mp hcov, fun t ht ↦ hnofin t (by rw [ht])⟩
  let κ₀ : Cardinal.{0} := WellFounded.min wellFounded_lt S hSne
  have hκ₀_mem : κ₀ ∈ S := WellFounded.min_mem wellFounded_lt S hSne
  obtain ⟨I, U, hIcard, hUo, hUcov, hUnofin⟩ := hκ₀_mem
  have hκ₀_inf : Cardinal.aleph0 ≤ κ₀ := by
    by_contra hlt
    rw [not_le] at hlt
    have hfinI : Finite I := Cardinal.lt_aleph0_iff_finite.mp (hIcard.symm ▸ hlt)
    have : Fintype I := Fintype.ofFinite I
    apply hUnofin Finset.univ
    simpa using hUcov
  let T : Type := κ₀.ord.ToType
  have hTcard : Cardinal.mk T = κ₀ := by
    change Cardinal.mk κ₀.ord.ToType = κ₀
    rw [Cardinal.mk_toType, Cardinal.card_ord]
  have heq : Nonempty (T ≃ I) := Cardinal.eq.mp (hTcard.trans hIcard.symm)
  obtain ⟨e⟩ := heq
  let W : T → Set X := fun α ↦ ⋃ β : {β : T // β < α}, U (e β.val)
  have hWo : ∀ α, IsThetaOpen (W α) := fun α ↦ isThetaOpen_iUnion fun β ↦ hUo (e β.val)
  have hWmono : ∀ α β : T, α ≤ β → W α ⊆ W β := fun α β hab x hx ↦ by
    simp only [W, mem_iUnion] at hx ⊢
    obtain ⟨⟨γ, hγα⟩, hxγ⟩ := hx
    exact ⟨⟨γ, lt_of_lt_of_le hγα hab⟩, hxγ⟩
  have hWproper : ∀ α : T, W α ≠ univ := by
    intro α hWuniv
    let J : Type := {β : T // β < α}
    have hJlt : Cardinal.mk J < κ₀ := mk_Iio_toType_lt α
    have hnotS : Cardinal.mk J ∉ S := fun hJmem ↦ WellFounded.not_lt_min wellFounded_lt S hJmem hJlt
    have hfin : ∃ t : Finset J, (⋃ j ∈ t, U (e j.val)) = univ := by
      by_contra hno
      push Not at hno
      exact hnotS ⟨J, fun j ↦ U (e j.val), rfl, fun j ↦ hUo (e j.val), hWuniv, hno⟩
    obtain ⟨t, ht⟩ := hfin
    classical
    apply hUnofin (t.image fun j ↦ e j.val)
    rw [← ht]
    ext x
    simp
  have hTnomax : ∀ β : T, ∃ α : T, β < α := by
    intro β
    by_contra hno
    push Not at hno
    have hsub : (univ : Set T) ⊆ insert β {γ : T | γ < β} := by
      intro γ _
      rcases lt_or_eq_of_le (hno γ) with hlt | rfl
      · exact Or.inr hlt
      · exact Or.inl rfl
    have hlt1 : Cardinal.mk {γ : T | γ < β} < κ₀ := mk_Iio_toType_lt β
    have hle : κ₀ ≤ Cardinal.mk {γ : T | γ < β} + 1 := by
      calc κ₀ = Cardinal.mk T := hTcard.symm
        _ = Cardinal.mk (univ : Set T) := (Cardinal.mk_univ).symm
        _ ≤ Cardinal.mk (insert β {γ : T | γ < β} : Set T) := Cardinal.mk_le_mk_of_subset hsub
        _ ≤ Cardinal.mk {γ : T | γ < β} + 1 := by
          rw [← union_singleton]
          exact (Cardinal.mk_union_le _ _).trans (by simp)
    have hlt2 : Cardinal.mk {γ : T | γ < β} + 1 < κ₀ :=
      Cardinal.add_lt_of_lt hκ₀_inf hlt1 (lt_of_lt_of_le Cardinal.one_lt_aleph0 hκ₀_inf)
    exact not_lt_of_ge hle hlt2
  have hWcov : (⋃ α : T, W α) = univ := by
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    have hx : x ∈ ⋃ i, U i := by rw [hUcov]; trivial
    obtain ⟨i, hxi⟩ := mem_iUnion.mp hx
    obtain ⟨α, hlt⟩ := hTnomax (e.symm i)
    refine ⟨α, ?_⟩
    simp only [W, mem_iUnion]
    exact ⟨⟨e.symm i, hlt⟩, by simpa using hxi⟩
  let Y : Type := Option T
  let tY : TopologicalSpace Y := cofiniteTop Y
  let F : X → Set Y := fun x ↦ {none} ∪ {y : Y | ∃ α : T, y = some α ∧ x ∉ W α}
  have hFne : ∀ x, (F x).Nonempty := fun x ↦ ⟨none, Or.inl rfl⟩
  have hFuc : @IsUpperThetaContMulti X Y tX tY F := by
    intro V hVo
    by_cases hnone : none ∈ V
    · rcases hVo with rfl | hVfin
      · exact False.elim hnone
      · let A : Set T := {α : T | some α ∈ Vᶜ}
        have hAfin : A.Finite := hVfin.preimage (Option.some_injective T).injOn
        have hEq : {x : X | F x ⊆ V} = ⋂ α ∈ hAfin.toFinset, W α := by
          ext x
          simp only [mem_ofPred_eq, mem_iInter, Set.Finite.mem_toFinset]
          constructor
          · intro hsub α hαA
            by_contra hxW
            exact hαA (hsub (Or.inr ⟨α, rfl, hxW⟩))
          · intro hallW y hyF
            rcases hyF with rfl | ⟨α, rfl, hxW⟩
            · exact hnone
            · by_contra hnotV
              exact hxW (hallW α hnotV)
        rw [hEq]
        exact isThetaOpen_biInter_finset hAfin.toFinset fun α _ ↦ hWo α
    · have hEq : {x : X | F x ⊆ V} = ∅ := by
        ext x
        simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
        intro hsub
        exact hnone (hsub (Or.inl rfl))
      rw [hEq]
      exact isThetaOpen_empty
  obtain ⟨x₀, hx₀max⟩ := @hall Y tY F (t1Space_cofiniteTop Y) hFne hFuc
  have hx₀cov : x₀ ∈ ⋃ α : T, W α := by rw [hWcov]; trivial
  obtain ⟨α₀, hx₀W⟩ := mem_iUnion.mp hx₀cov
  have hneU : (W α₀)ᶜ.Nonempty := by
    rw [Set.nonempty_compl]
    exact hWproper α₀
  obtain ⟨x₁, hx₁W⟩ := hneU
  have hsub : F x₀ ⊆ F x₁ := by
    intro y hy
    rcases hy with rfl | ⟨β, rfl, hx₀β⟩
    · exact Or.inl rfl
    · refine Or.inr ⟨β, rfl, fun hx₁β ↦ ?_⟩
      rcases le_total α₀ β with hle | hle
      · exact hx₀β (hWmono α₀ β hle hx₀W)
      · exact hx₁W (hWmono β α₀ hle hx₁β)
  have heqF : F x₁ = F x₀ := hx₀max x₁ hsub
  have hmem1 : (some α₀ : Y) ∈ F x₁ := Or.inr ⟨α₀, rfl, hx₁W⟩
  rw [heqF] at hmem1
  rcases hmem1 with h | ⟨β, hβ, hx₀β⟩
  · exact Option.some_ne_none α₀ h
  · cases Option.some.inj hβ
    exact hx₀β hx₀W

/-- **TBE-OP-4793** holds: a nonempty space is `θ`-compact iff every upper `θ`-continuous
multifunction with nonempty values into a `T₁` space attains a maximal value. -/
theorem proved : QagtPartQ3.GansterJafariThetaCompactViaUpperThetaContMultifunction := by
  intro X _ hne
  exact ⟨forward hne, fun h ↦ by by_contra hnc; exact backward hnc h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4793
