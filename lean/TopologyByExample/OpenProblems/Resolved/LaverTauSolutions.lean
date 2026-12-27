/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.HittingPrinciples
public import TopologyByExample.Theorems.MillerConsequencesTau
import TopologyByExample.Theorems.ProjectiveUnions
import TopologyByExample.OpenProblems.Resolved.BelowBounding
import TopologyByExample.OpenProblems.Resolved.SelGroupable
import TopologyByExample.OpenProblems.Resolved.LaverChoose
import TopologyByExample.OpenProblems.Resolved.LaverGroupable
import TopologyByExample.OpenProblems.Resolved.TauChoose

/-!
# Selection principles for τ-covers in the Laver model

The Laver principles say that every ω-hitting family contains an ω-hitting subfamily of size at
most `ℵ₁` and that `𝔟 > ℵ₁`; they hold in Laver's model. Under them the principle `U_fin(𝒪, Τ)`,
the principle `S_fin(Ω, 𝒪_{τ-gp})` and the property that open large covers have τ-groupable
subcovers all coincide with the Hurewicz property on sets of reals, and `U_fin(𝒪, Τ)` is additive.
There is also a chain of `ℵ₁` infinite sets of natural numbers without an infinite
pseudointersection; as a set of reals it satisfies `S₁(Γ, Γ)` and not `S₁(Τ, Τ)`.

That the last two implications between selection principles are not provable is known from
H. Mildenberger, S. Shelah and B. Tsaban, *The combinatorics of τ-covers*, Topology Appl. 154
(2007), 263–276.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LaverChains

open Alpha SelectionPrinciples

/-- Under the Laver principles, `U_fin(𝒪, Τ)` is preserved by unions of two sets of reals. -/
theorem op3432 (hp : LaverPrinciples) : Opit2Ch01To17.TsabanUfinOpenTauAdditive := by
  intro X Y hX hY
  have hX' : Hurewicz X := (ufinTau_iff_hurewicz hp).mp hX
  have hY' : Hurewicz Y := (ufinTau_iff_hurewicz hp).mp hY
  let A : ℕ → Set ↥(X ∪ Y) := fun i ↦ Nat.casesOn i {z | z.val ∈ X} fun _ ↦ {z | z.val ∈ Y}
  have hA (i : ℕ) : Hurewicz ↥(A i) := by
    cases i with
    | zero =>
      exact hX'.image (f := fun x ↦ (⟨⟨x.val, Or.inl x.property⟩, x.property⟩ :
        {z : ↥(X ∪ Y) | z.val ∈ X})) (by fun_prop) fun z ↦ ⟨⟨z.val.val, z.property⟩, rfl⟩
    | succ i =>
      exact hY'.image (f := fun x ↦ (⟨⟨x.val, Or.inr x.property⟩, x.property⟩ :
        {z : ↥(X ∪ Y) | z.val ∈ Y})) (by fun_prop) fun z ↦ ⟨⟨z.val.val, z.property⟩, rfl⟩
  exact ufinTau_of_hurewicz (Hurewicz.of_countable_cover A hA fun z ↦
    z.property.elim (fun hz ↦ ⟨0, hz⟩) fun hz ↦ ⟨1, hz⟩)

/-- Under the Laver principles, `U_fin(𝒪, Τ)` and `S_fin(Ω, 𝒪_{τ-gp})` coincide for sets of
reals. -/
theorem op3022 (hp : LaverPrinciples) :
    Opit2Ch01To17.TsabanUfinOpenTauEqualsSfinOmegaTauGroupable := fun X ↦
  ⟨fun h ↦ sfin_tauGroupable_of_hurewicz ((ufinTau_iff_hurewicz (X := X) hp).mp h), fun h ↦
    ufinTau_of_hurewicz (hurewicz_of_boundedCovers (boundedCovers_of_sfin_tauGroupable hp h))⟩

/-- Under the Laver principles, a set of reals satisfies `U_fin(𝒪, Τ)` if and only if each of its
open large covers contains a τ-groupable open cover. -/
theorem op3760 (hp : LaverPrinciples) :
    SpmAndArxivSurveys.TsabanUfinOpenTauEqualsLambdaChooseTauGroupable := fun X ↦
  ⟨fun h _ h𝒰 ↦ choose_tauGroupable_of_hurewicz ((ufinTau_iff_hurewicz (X := X) hp).mp h) h𝒰,
    fun h ↦ ufinTau_of_hurewicz
      (hurewicz_of_boundedCovers (boundedCovers_of_choose_tauGroupable hp h))⟩

/-- Under the Laver principles there is a set of reals that satisfies `S₁(Γ, Γ)` and has an open
τ-cover without a γ-subcover. -/
theorem exists_gammaGamma_not_tauGamma (hp : LaverPrinciples) :
    ∃ X : Set ℝ, SelectionS1 (gammaCovers X) (gammaCovers X) ∧
      ¬ SelectionS1 (tauCovers X) (gammaCovers X) := by
  classical
  obtain ⟨T, hTc, hT, hn, ⟨t₀, ht₀⟩, hTd⟩ := exists_small_chain hp.1
  obtain ⟨e, he⟩ := AnalyticSplitting.exists_embedding_baire
  let ι (t : Set ℕ) : ℝ := e fun n ↦ if n ∈ t then 1 else 0
  have hι : Function.Injective ι := fun s t hst ↦ by
    have h1 := he.injective hst
    ext n
    have h2 := congrFun h1 n
    by_cases hs : n ∈ s <;> by_cases ht : n ∈ t <;> simp_all
  let X : Set ℝ := ι '' T
  have hcode (n : ℕ) : ∃ O : Set ℝ, IsOpen O ∧ ∀ t, ι t ∈ O ↔ n ∈ t := by
    have h1 : IsOpen {f : ℕ → ℕ | f n = 1} :=
      (isOpen_discrete {1}).preimage (continuous_apply n)
    obtain ⟨O, hO, hO'⟩ := he.isInducing.isOpen_iff.mp h1
    refine ⟨O, hO, fun t ↦ ?_⟩
    change (fun m ↦ if m ∈ t then 1 else 0) ∈ e ⁻¹' O ↔ _
    rw [hO']
    by_cases ht : n ∈ t <;> simp [ht]
  choose O hO hOt using hcode
  have hXc : #X < CardinalCharacteristics.boundingNumber := (mk_image_le.trans hTc).trans_lt
    (lt_of_le_of_ne CardinalCharacteristics.aleph_one_le_boundingNumber (Ne.symm hp.2))
  refine ⟨X, LaverSelections.s1_gamma_of_card_lt hXc, fun hS ↦ ?_⟩
  let V (n : ℕ) : Set X := Subtype.val ⁻¹' O n
  have hV (t : Set ℕ) (ht : t ∈ T) (n) : (⟨ι t, mem_image_of_mem ι ht⟩ : X) ∈ V n ↔ n ∈ t :=
    hOt n t
  have hVinj : InjOn V t₀ := fun m hm n hn hmn ↦ by
    by_contra hne
    have ht : t₀ \ ({n} : Finset ℕ) ∈ T := hTd t₀ ht₀ {n}
    have h1 : m ∈ t₀ \ ({n} : Finset ℕ) := ⟨hm, by simpa using hne⟩
    rw [← hV _ ht, hmn, hV _ ht] at h1
    exact h1.2 (by simp)
  have hinf (t : Set ℕ) (ht : t ∈ T) : (t₀ ∩ t).Infinite := by
    rcases hT.comparable ⟨t₀, ht₀⟩ ⟨t, ht⟩ with hf | hf
    · exact ((hT.infinite ⟨t₀, ht₀⟩).sdiff hf).mono fun n (hn : n ∈ t₀ \ (t₀ \ t)) ↦
        ⟨hn.1, by_contra fun hc ↦ hn.2 ⟨hn.1, hc⟩⟩
    · exact ((hT.infinite ⟨t, ht⟩).sdiff hf).mono fun n (hn : n ∈ t \ (t \ t₀)) ↦
        ⟨by_contra fun hc ↦ hn.2 ⟨hn.1, hc⟩, hn.1⟩
  have hτ : V '' t₀ ∈ tauCovers X := by
    refine ⟨⟨⟨(hT.infinite ⟨t₀, ht₀⟩).nonempty.image V, ?_, ?_⟩, ?_⟩, ?_, ?_⟩
    · rintro ⟨_, t, ht, rfl⟩
      obtain ⟨n, hn, hn'⟩ := (hinf t ht).nonempty
      exact ⟨V n, mem_image_of_mem V hn, (hV t ht n).mpr hn'⟩
    · rintro ⟨n, -, hn⟩
      have ht : t₀ \ ({n} : Finset ℕ) ∈ T := hTd t₀ ht₀ {n}
      have h1 := (hV _ ht n).mp (hn ▸ mem_univ _)
      exact h1.2 (by simp)
    · rintro _ ⟨n, -, rfl⟩
      exact (hO n).preimage continuous_subtypeVal
    · rintro ⟨_, t, ht, rfl⟩
      refine ((hinf t ht).image (hVinj.mono inter_subset_left)).mono ?_
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨mem_image_of_mem V hn.1, (hV t ht n).mpr hn.2⟩
    · rintro ⟨_, s, hs, rfl⟩ ⟨_, t, ht, rfl⟩
      refine (hT.comparable ⟨s, hs⟩ ⟨t, ht⟩).imp (fun hf ↦ (hf.image V).subset ?_)
        fun hf ↦ (hf.image V).subset ?_
      · rintro _ ⟨⟨n, -, rfl⟩, h1, h2⟩
        exact ⟨n, ⟨(hV s hs n).mp h1, fun hc ↦ h2 ((hV t ht n).mpr hc)⟩, rfl⟩
      · rintro _ ⟨⟨n, -, rfl⟩, h1, h2⟩
        exact ⟨n, ⟨(hV t ht n).mp h1, fun hc ↦ h2 ((hV s hs n).mpr hc)⟩, rfl⟩
  obtain ⟨U, hU, hγ⟩ := hS (fun _ ↦ V '' t₀) fun _ ↦ hτ
  refine hn ⟨{n ∈ t₀ | V n ∈ range U}, ?_, ?_⟩
  · refine Infinite.of_image V (hγ.2.infinite.mono ?_)
    rintro _ ⟨i, rfl⟩
    obtain ⟨n, hn, hn'⟩ := hU i
    exact ⟨n, ⟨hn, i, hn'.symm⟩, hn'⟩
  · rintro ⟨t, ht⟩
    refine Finite.of_finite_image (f := V)
      ((hγ.2.finite_missing ⟨ι t, mem_image_of_mem ι ht⟩).subset ?_)
      (hVinj.mono fun n hn ↦ hn.1.1)
    rintro _ ⟨n, hn, rfl⟩
    exact ⟨hn.1.2, fun hc ↦ hn.2 ((hV t ht n).mp hc)⟩

/-- Under the Laver principles, `S₁(Γ, Τ)` does not imply `S₁(Τ, Τ)` for sets of reals. -/
theorem op2631 (hp : LaverPrinciples) : ¬ SpmAndArxivSurveys.SpmS1GammaTauImpliesS1TauTau := by
  intro h
  obtain ⟨X, hX, hX'⟩ := exists_gammaGamma_not_tauGamma hp
  exact hX' (TauSelections.tauTau_iff_tauGamma.mp
    (h X (TauSelections.selectionS1_mono hX Subset.rfl gammaCovers_subset_tauCovers)))

/-- Under the Laver principles, `S_fin(Γ, Τ)` does not imply `S₁(Τ, Τ)` for sets of reals. -/
theorem op2180 (hp : LaverPrinciples) :
    ¬ SpmAndArxivSurveys.SpmSfinGammaTauImpliesS1TauTau := by
  intro h
  obtain ⟨X, hX, hX'⟩ := exists_gammaGamma_not_tauGamma hp
  refine hX' (TauSelections.tauTau_iff_tauGamma.mp (h X fun U hU ↦ ?_))
  obtain ⟨V, hV, hr⟩ := hX U hU
  refine ⟨fun n ↦ {V n}, fun n ↦ ⟨finite_singleton _, singleton_subset_iff.mpr (hV n)⟩, ?_⟩
  rw [iUnion_singleton_eq_range]
  exact gammaCovers_subset_tauCovers hr

end TopologyByExample.OpenProblems.Resolved.LaverChains
