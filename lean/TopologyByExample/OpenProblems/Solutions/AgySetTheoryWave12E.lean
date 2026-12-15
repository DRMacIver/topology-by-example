/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Spaces.OmegaOne

/-!
# Wave 12E: Williams Coabsoluteness of `ℕ*`, `ℝ*`, `ℕ* × ℕ*`, and `ℝ* × ℝ*` under CH

This module proves Woods's / Williams's coabsoluteness theorem under the Continuum Hypothesis
(`𝔠 = ℵ₁`): every nonempty compact Hausdorff space having an `ω`-closed `π`-base of cardinality
at most `𝔠` with no isolated points has a dense tree `π`-base indexed by the canonical `ω₁`-tree
`UTree = Σ α : ω₁, (Iio α → ω₁)`, hence has the Stone space of `RO(UTree)` as its Iliadis
absolute. Consequently, any two such spaces are coabsolute under CH.

Applying this to `ℕ*`, `ℝ*`, and their products resolves three open problems (210 pts):

1. `TBE-OP-0196` (`PearlP01BetaNatAndBetaRealRemaindersCoabsolute`, A-tier, CH `consistent`):
   `ℕ*` and `ℝ*` are coabsolute under CH.
2. `TBE-OP-0197` (`PearlP02BetaNatRemainderCoabsoluteWithSquare`, A-tier, CH `consistent`):
   `ℕ*` and `ℕ* × ℕ*` are coabsolute under CH.
3. `TBE-OP-4273` (`PearlP03BetaRealRemainderCoabsoluteWithSquare`, B-tier, CH `consistent`):
   `ℝ*` and `ℝ* × ℝ*` are coabsolute under CH.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12E

/-! ### Section 1: Universal `ω₁`-tree `UTree`, regular open algebra `ROTree`, and Stone space -/

private abbrev Ω₁ : Type := TopologyByExample.OmegaOne

private theorem mk_omegaOne : #Ω₁ = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #Ω₁ = Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

/-- The canonical `ℵ₁`-branching tree of height `ω₁`. -/
private abbrev UTree : Type := Σ α : Ω₁, (Set.Iio α → Ω₁)

/-- Tree extension order: `TreeLe s t` means `t` extends `s` (so `W t ⊆ W s`). -/
private def TreeLe (s t : UTree) : Prop :=
  ∃ h : s.1 ≤ t.1, ∀ β : Set.Iio s.1, t.2 ⟨β.val, lt_of_lt_of_le β.property h⟩ = s.2 β

private theorem treeLe_refl (s : UTree) : TreeLe s s := ⟨le_rfl, fun _ => rfl⟩

private theorem treeLe_trans {s t r : UTree} (h1 : TreeLe s t) (h2 : TreeLe t r) :
    TreeLe s r := by
  rcases h1 with ⟨hst, h1⟩
  rcases h2 with ⟨htr, h2⟩
  refine ⟨hst.trans htr, fun β => ?_⟩
  rw [h2 ⟨β.val, lt_of_lt_of_le β.property hst⟩, h1 β]

/-- Regular open subsets of `UTree` (downward-closed under `TreeLe` and dense-closure closed). -/
private def IsRegTree (A : Set UTree) : Prop :=
  (∀ s ∈ A, ∀ t, TreeLe s t → t ∈ A) ∧
  (∀ s : UTree, (∀ t, TreeLe s t → ∃ r, TreeLe t r ∧ r ∈ A) → s ∈ A)

@[ext]
private structure ROTree : Type where
  val : Set UTree
  property : IsRegTree val

private def roTreeCompl (A : ROTree) : ROTree :=
  ⟨{s : UTree | ∀ t, TreeLe s t → t ∉ A.val},
    ⟨fun _ hs _ hst r htr => hs r (treeLe_trans hst htr),
     fun s h t hst htA => by
       obtain ⟨r, htr, hr⟩ := h t hst
       exact hr r (treeLe_refl r) (A.property.1 t htA r htr)⟩⟩

private def roTreeInf (A B : ROTree) : ROTree :=
  ⟨A.val ∩ B.val,
    ⟨fun s ⟨hA, hB⟩ t hst => ⟨A.property.1 s hA t hst, B.property.1 s hB t hst⟩,
     fun s h => ⟨A.property.2 s fun t hst => let ⟨r, htr, hr⟩ := h t hst; ⟨r, htr, hr.1⟩,
       B.property.2 s fun t hst => let ⟨r, htr, hr⟩ := h t hst; ⟨r, htr, hr.2⟩⟩⟩⟩

private def roTreeSup (A B : ROTree) : ROTree :=
  roTreeCompl (roTreeInf (roTreeCompl A) (roTreeCompl B))

private def roTreeBot : ROTree :=
  ⟨∅, ⟨fun _ h => h.elim, fun s h => let ⟨_, _, hr⟩ := h s (treeLe_refl s); hr⟩⟩

private def roTreeTop : ROTree :=
  ⟨univ, ⟨fun _ _ _ _ => mem_univ _, fun _ _ => mem_univ _⟩⟩

private theorem roTree_le_compl_iff {A B : ROTree} :
    A.val ⊆ (roTreeCompl B).val ↔ A.val ∩ B.val = ∅ := by
  constructor
  · intro h
    ext s; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
    intro hsA hsB
    exact h hsA s (treeLe_refl s) hsB
  · intro h s hsA t hst htB
    have htA : t ∈ A.val := A.property.1 s hsA t hst
    have : t ∈ A.val ∩ B.val := ⟨htA, htB⟩
    rw [h] at this
    exact this

private theorem roTree_compl_compl (A : ROTree) : roTreeCompl (roTreeCompl A) = A := by
  ext s
  constructor
  · intro hs
    refine A.property.2 s fun t hst => ?_
    have hnot : ¬ ∀ r, TreeLe t r → r ∉ A.val := hs t hst
    push Not at hnot
    exact hnot
  · intro hsA t hst htc
    exact htc t (treeLe_refl t) (A.property.1 s hsA t hst)

private instance : BooleanAlgebra ROTree where
  le A B := A.val ⊆ B.val
  le_refl _ := Subset.rfl
  le_trans _ _ _ := Subset.trans
  le_antisymm _ _ h1 h2 := ROTree.ext (Subset.antisymm h1 h2)
  inf := roTreeInf
  inf_le_left _ _ := inter_subset_left
  inf_le_right _ _ := inter_subset_right
  le_inf _ _ _ h1 h2 := subset_inter h1 h2
  sup := roTreeSup
  le_sup_left A B s hsA t hst hnot := hnot.1 t (treeLe_refl t) (A.property.1 s hsA t hst)
  le_sup_right A B s hsB t hst hnot := hnot.2 t (treeLe_refl t) (B.property.1 s hsB t hst)
  sup_le A B C hAC hBC s hs := by
    refine C.property.2 s fun t hst => ?_
    have hnot : ¬ (t ∈ (roTreeCompl A).val ∧ t ∈ (roTreeCompl B).val) := hs t hst
    by_cases h1 : t ∈ (roTreeCompl A).val
    · have h2 : ¬ ∀ r, TreeLe t r → r ∉ B.val := fun hb => hnot ⟨h1, hb⟩
      push Not at h2
      obtain ⟨r, htr, hrB⟩ := h2
      exact ⟨r, htr, hBC hrB⟩
    · have h1' : ¬ ∀ r, TreeLe t r → r ∉ A.val := h1
      push Not at h1'
      obtain ⟨r, htr, hrA⟩ := h1'
      exact ⟨r, htr, hAC hrA⟩
  le_sup_inf A B C s h := by
    rcases h with ⟨hAB, hAC⟩
    refine (roTreeSup A (roTreeInf B C)).property.2 s fun t hst => ?_
    by_cases hA : ∃ r, TreeLe t r ∧ r ∈ A.val
    · obtain ⟨r, htr, hrA⟩ := hA
      exact ⟨r, htr, fun u hru hu => hu.1 u (treeLe_refl u) (A.property.1 r hrA u hru)⟩
    · push Not at hA
      have htAc : t ∈ (roTreeCompl A).val := hA
      have hB' : ¬ ∀ r, TreeLe t r → r ∉ B.val := fun hBc => hAB t hst ⟨htAc, hBc⟩
      push Not at hB'
      obtain ⟨r₁, htr₁, hr₁B⟩ := hB'
      have hr₁Ac : r₁ ∈ (roTreeCompl A).val := (roTreeCompl A).property.1 t htAc r₁ htr₁
      have hC' : ¬ ∀ r, TreeLe r₁ r → r ∉ C.val := fun hCc =>
        hAC r₁ (treeLe_trans hst htr₁) ⟨hr₁Ac, hCc⟩
      push Not at hC'
      obtain ⟨r₂, hr₁r₂, hr₂C⟩ := hC'
      have hr₂B : r₂ ∈ B.val := B.property.1 r₁ hr₁B r₂ hr₁r₂
      refine ⟨r₂, treeLe_trans htr₁ hr₁r₂, fun u hr₂u hu =>
        hu.2 u (treeLe_refl u) ⟨B.property.1 r₂ hr₂B u hr₂u, C.property.1 r₂ hr₂C u hr₂u⟩⟩
  bot := roTreeBot
  bot_le _ := empty_subset _
  top := roTreeTop
  le_top _ := subset_univ _
  compl := roTreeCompl
  sdiff A B := roTreeInf A (roTreeCompl B)
  sdiff_eq _ _ := rfl
  himp A B := roTreeSup B (roTreeCompl A)
  himp_eq _ _ := rfl
  inf_compl_le_bot A s h := h.2 s (treeLe_refl s) h.1
  top_le_sup_compl A s _ t hst h := h.2 t (treeLe_refl t) h.1

private theorem roTree_exists_sSup (𝒮 : Set ROTree) :
    ∃ B : ROTree, (∀ A ∈ 𝒮, A ≤ B) ∧ (∀ C : ROTree, (∀ A ∈ 𝒮, A ≤ C) → B ≤ C) := by
  let S : Set UTree := {s | ∀ t, TreeLe s t → ∃ r, TreeLe t r ∧ ∃ A ∈ 𝒮, r ∈ A.val}
  have hSreg : IsRegTree S :=
    ⟨fun s hs t hst u htu => hs u (treeLe_trans hst htu),
     fun s h t hst => by
       obtain ⟨r, htr, hr⟩ := h t hst
       obtain ⟨u, hru, hu⟩ := hr r (treeLe_refl r)
       exact ⟨u, treeLe_trans htr hru, hu⟩⟩
  refine ⟨⟨S, hSreg⟩, ?_, ?_⟩
  · intro A hA s hsA t hst
    exact ⟨t, treeLe_refl t, A, hA, A.property.1 s hsA t hst⟩
  · intro C hC s hs
    refine C.property.2 s fun t hst => ?_
    obtain ⟨r, htr, A, hA, hrA⟩ := hs t hst
    exact ⟨r, htr, hC A hA hrA⟩

/-- The canonical universal Stone space `E := StoneSpace (ROTree)`. -/
private abbrev TreeStoneSpace : Type :=
  {u : ROTree → Bool //
    u ⊥ = false ∧ u ⊤ = true ∧
    (∀ A, u Aᶜ = !u A) ∧ (∀ A B, u (A ⊓ B) = (u A && u B))}

private theorem treeStone_mono (u : TreeStoneSpace) {A B : ROTree} (hle : A ≤ B)
    (hA : u.val A = true) : u.val B = true := by
  have hinf : A ⊓ B = A := inf_eq_left.mpr hle
  have h := u.property.2.2.2 A B
  rw [hinf, hA] at h
  simpa using h.symm

private theorem exists_treeStone_of_fip {ℱ : Set ROTree}
    (hfip : ∀ F : Finset ROTree, (↑F : Set ROTree) ⊆ ℱ → F.inf id ≠ ⊥) :
    ∃ u : TreeStoneSpace, ∀ A ∈ ℱ, u.val A = true := by
  classical
  let 𝒞 : Set (Set ROTree) := {𝒢 |
    ℱ ⊆ 𝒢 ∧ (⊥ : ROTree) ∉ 𝒢 ∧
    (∀ x y, x ∈ 𝒢 → y ∈ 𝒢 → x ⊓ y ∈ 𝒢) ∧
    (∀ x y, x ∈ 𝒢 → x ≤ y → y ∈ 𝒢)}
  let gen : Set ROTree := {B | ∃ F : Finset ROTree, (↑F : Set ROTree) ⊆ ℱ ∧ F.inf id ≤ B}
  have hgen_mem : gen ∈ 𝒞 := by
    refine ⟨fun A hA => ⟨{A}, by simpa using hA, by simp⟩,
      fun ⟨F, hF, hle⟩ => hfip F hF (le_bot_iff.mp hle),
      fun x y ⟨F₁, hF₁, h1⟩ ⟨F₂, hF₂, h2⟩ =>
        ⟨F₁ ∪ F₂, by rw [Finset.coe_union]; exact union_subset hF₁ hF₂,
          le_inf ((Finset.inf_mono Finset.subset_union_left).trans h1)
            ((Finset.inf_mono Finset.subset_union_right).trans h2)⟩,
      fun x y ⟨F, hF, h1⟩ hxy => ⟨F, hF, h1.trans hxy⟩⟩
  obtain ⟨M, hMmax⟩ := zorn_subset 𝒞 fun c hc hchain => by
    by_cases hce : c.Nonempty
    · refine ⟨⋃₀ c, ⟨?_, ?_, ?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
      · obtain ⟨s, hs⟩ := hce; exact (hc hs).1.trans (subset_sUnion_of_mem hs)
      · rintro ⟨s, hs, hbot⟩; exact (hc hs).2.1 hbot
      · rintro x y ⟨s₁, hs₁, hx⟩ ⟨s₂, hs₂, hy⟩
        rcases hchain.total hs₁ hs₂ with h12 | h21
        · exact mem_sUnion.mpr ⟨s₂, hs₂, (hc hs₂).2.2.1 x y (h12 hx) hy⟩
        · exact mem_sUnion.mpr ⟨s₁, hs₁, (hc hs₁).2.2.1 x y hx (h21 hy)⟩
      · rintro x y ⟨s, hs, hx⟩ hxy
        exact mem_sUnion.mpr ⟨s, hs, (hc hs).2.2.2 x y hx hxy⟩
    · refine ⟨gen, hgen_mem, fun s hs => (hce ⟨s, hs⟩).elim⟩
  have hM := hMmax.prop
  have hMtop : (⊤ : ROTree) ∈ M := by
    have hgen_top : (⊤ : ROTree) ∈ gen := ⟨∅, by simp, le_top⟩
    by_cases hne : M.Nonempty
    · obtain ⟨a, ha⟩ := hne; exact hM.2.2.2 a ⊤ ha le_top
    · have hMsub : M ⊆ gen := fun x hx => (hne ⟨x, hx⟩).elim
      exact (hMmax.eq_of_subset hgen_mem hMsub) ▸ hgen_top
  have hMcompl : ∀ x : ROTree, x ∈ M ∨ xᶜ ∈ M := by
    intro x
    by_cases hx : x ∈ M
    · exact Or.inl hx
    · right
      by_contra hxc
      have hbad : ∃ m ∈ M, m ⊓ x = ⊥ := by
        by_contra hno; push Not at hno
        let M' : Set ROTree := {y | ∃ m ∈ M, m ⊓ x ≤ y}
        have hsub : M ⊆ M' := fun m hm => ⟨m, hm, inf_le_left⟩
        have hM' : M' ∈ 𝒞 :=
          ⟨hM.1.trans hsub, fun ⟨m, hm, hle⟩ => hno m hm (le_bot_iff.mp hle),
            fun y₁ y₂ ⟨m₁, hm₁, h1⟩ ⟨m₂, hm₂, h2⟩ =>
              ⟨m₁ ⊓ m₂, hM.2.2.1 m₁ m₂ hm₁ hm₂,
                le_inf ((inf_le_inf_right x inf_le_left).trans h1)
                  ((inf_le_inf_right x inf_le_right).trans h2)⟩,
            fun y₁ y₂ ⟨m, hm, h1⟩ h12 => ⟨m, hm, h1.trans h12⟩⟩
        have heq := hMmax.eq_of_subset hM' hsub
        exact hx (heq ▸ ⟨⊤, hMtop, inf_le_right⟩)
      obtain ⟨m, hm, hmx⟩ := hbad
      have hle : m ≤ xᶜ := le_compl_iff_disjoint_right.mpr (disjoint_iff.mpr hmx)
      exact hxc (hM.2.2.2 m xᶜ hm hle)
  have hMnotboth : ∀ x : ROTree, ¬ (x ∈ M ∧ xᶜ ∈ M) := fun x ⟨h1, h2⟩ =>
    hM.2.1 (by simpa [inf_compl_eq_bot] using hM.2.2.1 x xᶜ h1 h2)
  refine ⟨⟨fun x => decide (x ∈ M), ?_, ?_, ?_, ?_⟩, fun A hA => by simp [hM.1 hA]⟩
  · simp [hM.2.1]
  · simp [hMtop]
  · intro x
    rcases hMcompl x with hx | hxc
    · have : xᶜ ∉ M := fun h => hMnotboth x ⟨hx, h⟩
      simp [hx, this]
    · have : x ∉ M := fun h => hMnotboth x ⟨h, hxc⟩
      simp [hxc, this]
  · intro x y
    by_cases hx : x ∈ M <;> by_cases hy : y ∈ M
    · simp [hx, hy, hM.2.2.1 x y hx hy]
    · have : x ⊓ y ∉ M := fun h => hy (hM.2.2.2 _ _ h inf_le_right)
      simp [hx, hy, this]
    · have : x ⊓ y ∉ M := fun h => hx (hM.2.2.2 _ _ h inf_le_left)
      simp [hx, hy, this]
    · have : x ⊓ y ∉ M := fun h => hx (hM.2.2.2 _ _ h inf_le_left)
      simp [hx, hy, this]

private theorem exists_treeStone_mem {A : ROTree} (hA : A ≠ ⊥) :
    ∃ u : TreeStoneSpace, u.val A = true := by
  obtain ⟨u, hu⟩ := exists_treeStone_of_fip (ℱ := {A}) fun F hF => by
    intro hbot
    by_cases hAF : A ∈ F
    · have hge : A ≤ F.inf id := Finset.le_inf fun B hB => by
        have hBA : B = A := hF hB; rw [hBA]; exact le_rfl
      exact hA (le_bot_iff.mp (hge.trans hbot.le))
    · have hFe : F = ∅ := by
        ext B; simp only [Finset.notMem_empty, iff_false]
        intro hB; have : B = A := hF hB; exact hAF (this ▸ hB)
      rw [hFe, Finset.inf_empty] at hbot
      have hroot :
          (⟨⊥, fun β => (not_lt_bot (mem_Iio.mp β.property)).elim⟩ : UTree) ∈ (⊤ : ROTree).val :=
        mem_univ _
      rw [hbot] at hroot
      exact hroot
  exact ⟨u, hu A rfl⟩

private theorem treeStone_compact : CompactSpace TreeStoneSpace := by
  let P : Set (ROTree → Bool) := {u |
    u ⊥ = false ∧ u ⊤ = true ∧
    (∀ A, u Aᶜ = !u A) ∧ (∀ A B, u (A ⊓ B) = (u A && u B))}
  have hPclosed : IsClosed P := by
    have h1 : IsClosed {u : ROTree → Bool | u ⊥ = false} :=
      isClosed_eq (continuous_apply ⊥) continuous_const
    have h2 : IsClosed {u : ROTree → Bool | u ⊤ = true} :=
      isClosed_eq (continuous_apply ⊤) continuous_const
    have h3 : IsClosed {u : ROTree → Bool | ∀ A : ROTree, u Aᶜ = !u A} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun A =>
        isClosed_eq (continuous_apply Aᶜ)
          ((continuous_of_discreteTopology (f := fun b : Bool => !b)).comp (continuous_apply A))
    have h4 : IsClosed {u : ROTree → Bool | ∀ A B : ROTree, u (A ⊓ B) = (u A && u B)} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun A => isClosed_iInter fun B =>
        isClosed_eq (continuous_apply (A ⊓ B))
          (show Continuous (fun u : ROTree → Bool =>
            (fun p : Bool × Bool => p.1 && p.2) (u A, u B))
            from (continuous_of_discreteTopology (f := fun p : Bool × Bool => p.1 && p.2)).comp
              ((continuous_apply A).prodMk (continuous_apply B)))
    exact h1.inter (h2.inter (h3.inter h4))
  exact isCompact_iff_compactSpace.mp hPclosed.isCompact

private theorem treeStone_extremallyDisconnected : ExtremallyDisconnected TreeStoneSpace := by
  classical
  constructor
  intro U hUo
  let basic : ROTree → Set TreeStoneSpace := fun A => {u | u.val A = true}
  have hbasic_clop : ∀ A : ROTree, IsClopen (basic A) := fun A =>
    (isClopen_discrete {true}).preimage ((continuous_apply A).comp continuous_subtypeVal)
  have hbasic_nhds : ∀ (u : TreeStoneSpace) {V : Set TreeStoneSpace},
      IsOpen V → u ∈ V → ∃ A : ROTree, u ∈ basic A ∧ basic A ⊆ V := by
    intro u V hVo huV
    rw [isOpen_induced_iff] at hVo
    obtain ⟨W, hWo, rfl⟩ := hVo
    rw [isOpen_pi_iff] at hWo
    obtain ⟨J, T, hT, hJT⟩ := hWo u.val huV
    let A : ROTree := J.inf fun i => if u.val i then i else iᶜ
    have huA : u.val A = true := by
      change u.val (J.inf fun i => if u.val i then i else iᶜ) = true
      clear hJT hT
      induction J using Finset.cons_induction with
      | empty => exact u.property.2.1
      | cons i s his ih =>
        rw [Finset.inf_cons, u.property.2.2.2, ih, Bool.and_true]
        cases h : u.val i <;> simp [u.property.2.2.1, h]
    refine ⟨A, huA, fun v hv => hJT fun i hi => ?_⟩
    have hle : A ≤ (if u.val i then i else iᶜ) := Finset.inf_le hi
    have hvi := treeStone_mono v hle hv
    have heq : v.val i = u.val i := by
      cases h : u.val i
      · simp only [h, Bool.false_eq_true, ↓reduceIte] at hvi
        rw [v.property.2.2.1, Bool.not_eq_true'] at hvi
        exact hvi
      · simpa [h] using hvi
    rw [heq]; exact (hT i hi).2
  let 𝒮 : Set ROTree := {A | basic A ⊆ U}
  obtain ⟨B, hB_ub, hB_lub⟩ := roTree_exists_sSup 𝒮
  have hcl_eq : closure U = basic B := by
    refine Subset.antisymm ?_ ?_
    · refine (hbasic_clop B).isClosed.closure_subset_iff.mpr fun u hu => ?_
      obtain ⟨A, huA, hAU⟩ := hbasic_nhds u hUo hu
      exact treeStone_mono u (hB_ub A hAU) huA
    · intro u huB
      rw [mem_closure_iff]
      intro V hVo huV
      obtain ⟨C, huC, hCV⟩ := hbasic_nhds u hVo huV
      have hBC_ne : B ⊓ C ≠ ⊥ := by
        intro hbot
        have h1 : u.val (B ⊓ C) = true := by rw [u.property.2.2.2, huB, huC]; rfl
        rw [hbot, u.property.1] at h1
        exact Bool.false_ne_true h1
      have hex_A : ∃ A ∈ 𝒮, A ⊓ C ≠ ⊥ := by
        by_contra hall; push Not at hall
        have hle_Cc : B ≤ Cᶜ := hB_lub Cᶜ fun A hA =>
          le_compl_iff_disjoint_right.mpr (disjoint_iff.mpr (hall A hA))
        exact hBC_ne (disjoint_iff.mp (le_compl_iff_disjoint_right.mp hle_Cc))
      obtain ⟨A, hA𝒮, hAC⟩ := hex_A
      obtain ⟨v, hvAC⟩ := exists_treeStone_mem hAC
      exact ⟨v, hCV (treeStone_mono v inf_le_right hvAC), hA𝒮 (treeStone_mono v inf_le_left hvAC)⟩
  rw [hcl_eq]
  exact (hbasic_clop B).isOpen

/-! ### Section 2: Compact `T₂` space with a `UTree` `π`-base has `TreeStoneSpace` as absolute -/

private structure HasTreePiBase (X : Type) [TopologicalSpace X] (W : UTree → Set X) : Prop where
  isOpen : ∀ s, IsOpen (W s)
  nonempty : ∀ s, (W s).Nonempty
  anti : ∀ {s t}, TreeLe s t → W t ⊆ W s
  disj : ∀ {s t}, ¬ TreeLe s t → ¬ TreeLe t s → Disjoint (W s) (W t)
  piBase : ∀ {U : Set X}, IsOpen U → U.Nonempty → ∃ s : UTree, W s ⊆ U

private def treePiBasePhi {X : Type} [TopologicalSpace X] {W : UTree → Set X}
    (hW : HasTreePiBase X W) (U : Set X) : ROTree :=
  ⟨{s : UTree | W s ⊆ interior (closure U)},
    ⟨fun _ hs _ hst => (hW.anti hst).trans hs,
     fun s h => by
       classical
       have hsub : W s ⊆ closure U := by
         intro x hx
         rw [mem_closure_iff]
         intro V hVo hxV
         obtain ⟨t, ht⟩ := hW.piBase (hVo.inter (hW.isOpen s)) ⟨x, hxV, hx⟩
         have hcomp : TreeLe s t ∨ TreeLe t s := by
           by_contra hnc; push Not at hnc
           obtain ⟨y, hy⟩ := hW.nonempty t
           exact Set.disjoint_left.mp (hW.disj hnc.1 hnc.2) (ht hy).2 hy
         let t' : UTree := if TreeLe s t then t else s
         have hst' : TreeLe s t' := by
           dsimp only [t']; split_ifs with h1
           · exact h1
           · exact treeLe_refl s
         have ht'V : W t' ⊆ V := by
           dsimp only [t']; split_ifs with h1
           · exact ht.trans inter_subset_left
           · have hts : TreeLe t s := hcomp.resolve_left h1
             exact (hW.anti hts).trans (ht.trans inter_subset_left)
         obtain ⟨r, ht'r, hr⟩ := h t' hst'
         obtain ⟨z, hz⟩ := hW.nonempty r
         have hzcl : z ∈ closure U := interior_subset (hr hz)
         obtain ⟨w, hw1, hw2⟩ := (mem_closure_iff.mp hzcl) (W r) (hW.isOpen r) hz
         exact ⟨w, ht'V (hW.anti ht'r hw1), hw2⟩
       exact interior_maximal hsub (hW.isOpen s)⟩⟩

private theorem treePiBasePhi_inter {X : Type} [TopologicalSpace X] {W : UTree → Set X}
    (hW : HasTreePiBase X W) {U V : Set X} (hUo : IsOpen U) :
    treePiBasePhi hW (U ∩ V) = treePiBasePhi hW U ⊓ treePiBasePhi hW V := by
  apply le_antisymm
  · exact le_inf (fun _ hs => hs.trans (interior_mono (closure_mono inter_subset_left)))
      (fun _ hs => hs.trans (interior_mono (closure_mono inter_subset_right)))
  · intro s ⟨hsU, hsV⟩
    have hsub : W s ⊆ closure (U ∩ V) := by
      intro x hx
      rw [mem_closure_iff]
      intro O hOo hxO
      have hxclU : x ∈ closure U := interior_subset (hsU hx)
      obtain ⟨y, ⟨hyO, hys⟩, hyU⟩ :=
        (mem_closure_iff.mp hxclU) (O ∩ W s) (hOo.inter (hW.isOpen s)) ⟨hxO, hx⟩
      have hyclV : y ∈ closure V := interior_subset (hsV hys)
      obtain ⟨z, ⟨hzO, hzU⟩, hzV⟩ :=
        (mem_closure_iff.mp hyclV) (O ∩ U) (hOo.inter hUo) ⟨hyO, hyU⟩
      exact ⟨z, hzO, hzU, hzV⟩
    exact interior_maximal hsub (hW.isOpen s)

private theorem treePiBasePhi_compl {X : Type} [TopologicalSpace X] {W : UTree → Set X}
    (hW : HasTreePiBase X W) {U : Set X} (hUo : IsOpen U) :
    treePiBasePhi hW (closure U)ᶜ = (treePiBasePhi hW U)ᶜ := by
  classical
  ext s
  constructor
  · intro hs t hst htU
    obtain ⟨x, hx⟩ := hW.nonempty t
    have hxcl : x ∈ closure (closure U)ᶜ := interior_subset (hs (hW.anti hst hx))
    have hxint : x ∈ interior (closure U) := htU hx
    obtain ⟨y, hyint, hyc⟩ := (mem_closure_iff.mp hxcl) (interior (closure U)) isOpen_interior hxint
    exact hyc (interior_subset hyint)
  · intro hs
    have hsub : W s ⊆ (closure U)ᶜ := by
      intro x hx hxcl
      obtain ⟨y, hys, hyU⟩ := (mem_closure_iff.mp hxcl) (W s) (hW.isOpen s) hx
      obtain ⟨t, ht⟩ := hW.piBase ((hW.isOpen s).inter hUo) ⟨y, hys, hyU⟩
      have hcomp : TreeLe s t ∨ TreeLe t s := by
        by_contra hnc; push Not at hnc
        obtain ⟨z, hz⟩ := hW.nonempty t
        exact Set.disjoint_left.mp (hW.disj hnc.1 hnc.2) (ht hz).1 hz
      let t' : UTree := if TreeLe s t then t else s
      have hst' : TreeLe s t' := by
        dsimp only [t']; split_ifs with h1
        · exact h1
        · exact treeLe_refl s
      have ht'U : W t' ⊆ U := by
        dsimp only [t']; split_ifs with h1
        · exact ht.trans inter_subset_right
        · exact (hW.anti (hcomp.resolve_left h1)).trans (ht.trans inter_subset_right)
      exact hs t' hst' (interior_maximal (ht'U.trans subset_closure) (hW.isOpen t'))
    exact interior_maximal (hsub.trans subset_closure) (hW.isOpen s)

private theorem treePiBasePhi_ne {X : Type} [TopologicalSpace X] {W : UTree → Set X}
    (hW : HasTreePiBase X W) {U : Set X} (hUo : IsOpen U) (hUne : U.Nonempty) :
    treePiBasePhi hW U ≠ ⊥ := by
  intro hbot
  obtain ⟨s, hs⟩ := hW.piBase hUo hUne
  have hsPhi : s ∈ (treePiBasePhi hW U).val :=
    interior_maximal (hs.trans subset_closure) (hW.isOpen s)
  rw [hbot] at hsPhi
  exact hsPhi

private theorem treePiBasePhi_empty {X : Type} [TopologicalSpace X] {W : UTree → Set X}
    (hW : HasTreePiBase X W) : treePiBasePhi hW ∅ = ⊥ := by
  ext s
  constructor
  · intro hs
    have hsub : W s ⊆ ∅ := by simpa [treePiBasePhi] using hs
    exact ((hW.nonempty s).ne_empty (subset_empty_iff.mp hsub)).elim
  · intro hs; exact hs.elim

private theorem isAbsolute_of_hasTreePiBase {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] {W : UTree → Set X} (hW : HasTreePiBase X W) :
    IsAbsoluteOf TreeStoneSpace X := by
  classical
  have : CompactSpace TreeStoneSpace := treeStone_compact
  have : ExtremallyDisconnected TreeStoneSpace := treeStone_extremallyDisconnected
  let Phi : Set X → ROTree := treePiBasePhi hW
  have hPhi_inter : ∀ {U V : Set X}, IsOpen U → Phi (U ∩ V) = Phi U ⊓ Phi V :=
    fun hUo => treePiBasePhi_inter hW hUo
  have hPhi_compl : ∀ {U : Set X}, IsOpen U → Phi (closure U)ᶜ = (Phi U)ᶜ :=
    fun hUo => treePiBasePhi_compl hW hUo
  have hPhi_ne : ∀ {U : Set X}, IsOpen U → U.Nonempty → Phi U ≠ ⊥ :=
    fun hUo hUne => treePiBasePhi_ne hW hUo hUne
  have hPhi_empty : Phi ∅ = ⊥ := treePiBasePhi_empty hW
  have hex_pt : ∀ u : TreeStoneSpace,
      ∃ x : X, ∀ U : Set X, IsOpen U → u.val (Phi U) = true → x ∈ closure U := by
    intro u
    let Idx := {U : Set X // IsOpen U ∧ u.val (Phi U) = true}
    have hclosed : ∀ i : Idx, IsClosed (closure i.val) := fun _ => isClosed_closure
    have hfip : ∀ t : Finset Idx, (univ ∩ ⋂ i ∈ t, closure i.val).Nonempty := by
      intro t
      have hphi_true : u.val (Phi (⋂ i ∈ t, i.val)) = true := by
        induction t using Finset.cons_induction with
        | empty =>
          have htop : Phi (⋂ i ∈ (∅ : Finset Idx), i.val) = ⊤ := by
            ext s; simp only [Phi, treePiBasePhi, Finset.notMem_empty, iInter_of_empty,
              iInter_univ, closure_univ, interior_univ, mem_ofPred_eq]
            exact ⟨fun _ => mem_univ s, fun _ => subset_univ _⟩
          rw [htop]; exact u.property.2.1
        | cons a s has ih =>
          have heq : (⋂ i ∈ Finset.cons a s has, i.val) = a.val ∩ ⋂ i ∈ s, i.val := by
            ext x; simp
          rw [heq, hPhi_inter a.property.1, u.property.2.2.2, a.property.2, ih]; rfl
      have hne : (⋂ i ∈ t, i.val).Nonempty := by
        by_contra hempty
        rw [Set.not_nonempty_iff_eq_empty] at hempty
        rw [hempty, hPhi_empty, u.property.1] at hphi_true
        exact Bool.false_ne_true hphi_true
      obtain ⟨x, hx⟩ := hne
      exact ⟨x, mem_univ x, mem_iInter₂.mpr fun i hit => subset_closure (mem_iInter₂.mp hx i hit)⟩
    have hne : (univ ∩ ⋂ i : Idx, closure i.val).Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty] at hempty
      obtain ⟨t, ht⟩ := (isCompact_iff_finite_subfamily_closed.mp isCompact_univ)
        (fun i : Idx => closure i.val) hclosed (Set.disjoint_iff_inter_eq_empty.mpr hempty)
      exact (hfip t).ne_empty (Set.disjoint_iff_inter_eq_empty.mp ht)
    obtain ⟨x, _, hx⟩ := hne
    exact ⟨x, fun U hUo huU => (mem_iInter.mp hx) ⟨U, hUo, huU⟩⟩
  let f : TreeStoneSpace → X := fun u => Classical.choose (hex_pt u)
  have hf_cl : ∀ (u : TreeStoneSpace) {U : Set X}, IsOpen U → u.val (Phi U) = true →
      f u ∈ closure U := fun u {U} hUo huU => Classical.choose_spec (hex_pt u) U hUo huU
  have hf_open : ∀ (u : TreeStoneSpace) {U : Set X}, IsOpen U → f u ∈ U →
      u.val (Phi U) = true := by
    intro u U hUo hfuU
    by_contra hnot
    have hfalse : u.val (Phi U) = false := Bool.eq_false_iff.mpr hnot
    have hcompl : u.val (Phi (closure U)ᶜ) = true := by
      rw [hPhi_compl hUo, u.property.2.2.1, hfalse]; rfl
    have hmem : f u ∈ closure (closure U)ᶜ := hf_cl u isClosed_closure.isOpen_compl hcompl
    obtain ⟨y, hyU, hyc⟩ := (mem_closure_iff.mp hmem) U hUo hfuU
    exact hyc (subset_closure hyU)
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro u
    rw [ContinuousAt, Filter.tendsto_def]
    intro V hV
    obtain ⟨W₀, hW₀nhds, hW₀V⟩ := (nhds_basis_opens (f u)).mem_iff.mp hV
    obtain ⟨U, ⟨hUnhds, hUcl⟩, hUW₀⟩ := (closed_nhds_basis (f u)).mem_iff.mp
      (hW₀nhds.2.mem_nhds hW₀nhds.1)
    let U₀ := interior U
    have hfuU₀ : f u ∈ U₀ := mem_interior_iff_mem_nhds.mpr hUnhds
    have hclU₀ : closure U₀ ⊆ V :=
      (hUcl.closure_subset_iff.mpr interior_subset).trans (hUW₀.trans hW₀V)
    refine Filter.mem_of_superset
      ((ultrafilter_isOpen_basic_aux (A := Phi U₀)).mem_nhds
        (hf_open u isOpen_interior hfuU₀))
      fun v hv => hclU₀ (hf_cl v isOpen_interior hv)
  have hf_surj : Surjective f := by
    intro x
    let ℱ : Set ROTree := {A | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ A = Phi U}
    have hfip : ∀ F : Finset ROTree, (↑F : Set ROTree) ⊆ ℱ → F.inf id ≠ ⊥ := by
      intro F hF
      have hch : ∀ A : F, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ A.val = Phi U := fun A => hF A.property
      choose g hg using hch
      let U : Set X := ⋂ A ∈ F.attach, g A
      have hUo : IsOpen U := isOpen_biInter_finset fun A _ => (hg A).1
      have hxU : x ∈ U := mem_iInter₂.mpr fun A _ => (hg A).2.1
      have hle : Phi U ≤ F.inf id := Finset.le_inf fun A hA => by
        dsimp only [id]
        have hAeq : A = Phi (g ⟨A, hA⟩) := (hg ⟨A, hA⟩).2.2
        rw [hAeq]
        exact fun s hs => hs.trans (interior_mono (closure_mono
          (biInter_subset_of_mem (Finset.mem_attach F ⟨A, hA⟩))))
      intro hbot
      exact hPhi_ne hUo ⟨x, hxU⟩ (le_bot_iff.mp (hle.trans hbot.le))
    obtain ⟨u, hu⟩ := exists_treeStone_of_fip hfip
    refine ⟨u, ?_⟩
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hfxU, hxV, hdisj⟩ := t2_separation hne
    have hfxcl : f u ∈ closure V := hf_cl u hVo (hu (Phi V) ⟨V, hVo, hxV, rfl⟩)
    obtain ⟨y, hyU, hyV⟩ := (mem_closure_iff.mp hfxcl) U hUo hfxU
    exact Set.disjoint_left.mp hdisj hyU hyV
  have hf_perf : IsPerfectMap f :=
    ⟨hf_cont, hf_cont.isClosedMap, hf_surj, fun x =>
      (isClosed_singleton.preimage hf_cont).isCompact⟩
  have hf_irred : IsIrreducibleMap f := by
    refine ⟨hf_cont, hf_surj, fun F hFclosed hFsurj => ?_⟩
    by_contra hne
    have hFc_open : IsOpen Fᶜ := hFclosed.isOpen_compl
    have hFc_ne : Fᶜ.Nonempty := Set.nonempty_compl.mpr hne
    obtain ⟨u₀, hu₀⟩ := hFc_ne
    rw [isOpen_induced_iff] at hFc_open
    obtain ⟨G, hGo, hGpre⟩ := hFc_open
    have hu₀G : u₀.val ∈ G := by rw [← hGpre] at hu₀; exact hu₀
    rw [isOpen_pi_iff] at hGo
    obtain ⟨J, T, hT, hJT⟩ := hGo u₀.val hu₀G
    let A : ROTree := J.inf fun i => if u₀.val i then i else iᶜ
    have hu₀A : u₀.val A = true := by
      change u₀.val (J.inf fun i => if u₀.val i then i else iᶜ) = true
      clear hJT hT hGpre hu₀G
      induction J using Finset.cons_induction with
      | empty => exact u₀.property.2.1
      | cons i s his ih =>
        rw [Finset.inf_cons, u₀.property.2.2.2, ih, Bool.and_true]
        cases h : u₀.val i <;> simp [u₀.property.2.2.1, h]
    have hA_sub : {v : TreeStoneSpace | v.val A = true} ⊆ Fᶜ := fun v hv => by
      rw [← hGpre]; refine hJT fun i hi => ?_
      have hvi := treeStone_mono v (Finset.inf_le hi) hv
      have heq : v.val i = u₀.val i := by
        cases h : u₀.val i
        · simp only [h, Bool.false_eq_true, ↓reduceIte] at hvi
          rw [v.property.2.2.1, Bool.not_eq_true'] at hvi
          exact hvi
        · simpa [h] using hvi
      rw [heq]; exact (hT i hi).2
    have hA_ne : A ≠ ⊥ := fun hbot => by
      rw [hbot, u₀.property.1] at hu₀A; exact Bool.false_ne_true hu₀A
    have hA_nonempty : A.val.Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty] at hempty
      exact hA_ne (ROTree.ext hempty)
    obtain ⟨s, hsA⟩ := hA_nonempty
    obtain ⟨x, hxWs⟩ := hW.nonempty s
    have hximg : x ∈ f '' F := by rw [hFsurj]; exact mem_univ x
    obtain ⟨u, huF, hfu⟩ := hximg
    have huPhi : u.val (Phi (W s)) = true := hf_open u (hW.isOpen s) (hfu ▸ hxWs)
    have hPhi_le : Phi (W s) ≤ A := by
      intro t ht
      refine A.property.2 t fun r htr => ?_
      have hrsub : W r ⊆ closure (W s) := (hW.anti htr).trans (ht.trans interior_subset)
      have hcomp : TreeLe s r ∨ TreeLe r s := by
        by_contra hnc; push Not at hnc
        obtain ⟨y, hy⟩ := hW.nonempty r
        obtain ⟨z, hz1, hz2⟩ := (mem_closure_iff.mp (hrsub hy)) (W r) (hW.isOpen r) hy
        exact Set.disjoint_left.mp (hW.disj hnc.1 hnc.2) hz2 hz1
      rcases hcomp with hsr | hrs
      · exact ⟨r, treeLe_refl r, A.property.1 s hsA r hsr⟩
      · exact ⟨s, hrs, hsA⟩
    exact hA_sub (treeStone_mono u hPhi_le huPhi) huF
  exact ⟨inferInstance, inferInstance, inferInstance, f, hf_perf, hf_irred⟩
where
  ultrafilter_isOpen_basic_aux {A : ROTree} :
      IsOpen {v : TreeStoneSpace | v.val A = true} := by
    have h : {v : TreeStoneSpace | v.val A = true} =
        ((fun p : ROTree → Bool => p A) ∘ Subtype.val) ⁻¹' {true} := rfl
    rw [h]
    exact (isOpen_discrete {true}).preimage ((continuous_apply A).comp continuous_subtypeVal)

/-! ### Section 3: Constructing a `UTree` `π`-base under CH from a good `π`-base -/

private structure HasGoodPiBase (X : Type) [TopologicalSpace X] : Prop where
  exists_piBase : ∃ PB : Set (Set X), #PB ≤ (𝔠 : Cardinal.{0}) ∧
    (∀ U ∈ PB, IsOpen U ∧ U.Nonempty) ∧
    (∀ V : Set X, IsOpen V → V.Nonempty → ∃ U ∈ PB, U ⊆ V)
  no_isolated : ∀ U : Set X, IsOpen U → U.Nonempty →
    ∃ V₁ V₂ : Set X, IsOpen V₁ ∧ IsOpen V₂ ∧ V₁.Nonempty ∧ V₂.Nonempty ∧
      Disjoint V₁ V₂ ∧ closure V₁ ⊆ U ∧ closure V₂ ⊆ U
  omega_closed : ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) →
    (∀ n, closure (U (n + 1)) ⊆ U n) →
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ ∀ n, V ⊆ U n

/-- Every nonempty open set in a space with a good `π`-base contains `𝔠` pairwise disjoint
nonempty open subsets. -/
private theorem exists_continuum_disjoint_open {X : Type} [TopologicalSpace X]
    (hg : HasGoodPiBase X) {U : Set X} (hUo : IsOpen U) (hUne : U.Nonempty) :
    ∃ F : (ℕ → Bool) → Set X,
      (∀ b, IsOpen (F b) ∧ (F b).Nonempty ∧ F b ⊆ U) ∧
      Pairwise (fun b₁ b₂ => Disjoint (F b₁) (F b₂)) := by
  classical
  let Step : Set X → Set X × Set X := fun V =>
    if h : IsOpen V ∧ V.Nonempty then
      let V₁ := Classical.choose (hg.no_isolated V h.1 h.2)
      let V₂ := Classical.choose (Classical.choose_spec (hg.no_isolated V h.1 h.2))
      (V₁, V₂)
    else (∅, ∅)
  have hStep : ∀ {V : Set X}, IsOpen V → V.Nonempty →
      IsOpen (Step V).1 ∧ IsOpen (Step V).2 ∧ (Step V).1.Nonempty ∧ (Step V).2.Nonempty ∧
      Disjoint (Step V).1 (Step V).2 ∧ closure (Step V).1 ⊆ V ∧ closure (Step V).2 ⊆ V := by
    intro V hVo hVne
    dsimp only [Step]
    have h : IsOpen V ∧ V.Nonempty := ⟨hVo, hVne⟩
    simp only [h]
    exact Classical.choose_spec (Classical.choose_spec (hg.no_isolated V hVo hVne))
  let T : List Bool → Set X := fun l =>
    List.rec U (fun b _ prev => if b then (Step prev).1 else (Step prev).2) l
  have hT_ok : ∀ l : List Bool, IsOpen (T l) ∧ (T l).Nonempty ∧ T l ⊆ U := by
    intro l
    induction l with
    | nil => exact ⟨hUo, hUne, Subset.rfl⟩
    | cons b l ih =>
      have hs := hStep ih.1 ih.2.1
      dsimp only [T]
      split_ifs
      · exact ⟨hs.1, hs.2.2.1, (subset_closure.trans hs.2.2.2.2.2.1).trans ih.2.2⟩
      · exact ⟨hs.2.1, hs.2.2.2.1, (subset_closure.trans hs.2.2.2.2.2.2).trans ih.2.2⟩
  have hT_cl : ∀ (b : Bool) (l : List Bool), closure (T (b :: l)) ⊆ T l := fun b l => by
    have hs := hStep (hT_ok l).1 (hT_ok l).2.1
    dsimp only [T]; split_ifs
    · exact hs.2.2.2.2.2.1
    · exact hs.2.2.2.2.2.2
  have hT_disj : ∀ (l : List Bool), Disjoint (T (true :: l)) (T (false :: l)) := fun l => by
    have hs := hStep (hT_ok l).1 (hT_ok l).2.1
    dsimp only [T]; simpa using hs.2.2.2.2.1
  let pref : (ℕ → Bool) → ℕ → List Bool := fun b n =>
    Nat.rec [] (fun k acc => b k :: acc) n
  have hex : ∀ b : ℕ → Bool, ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ ∀ n, V ⊆ T (pref b n) := fun b =>
    hg.omega_closed (fun n => T (pref b n))
      (fun n => ⟨(hT_ok _).1, (hT_ok _).2.1⟩) (fun n => hT_cl (b n) (pref b n))
  choose F hF using hex
  refine ⟨F, fun b => ⟨(hF b).1, (hF b).2.1, (hF b).2.2 0⟩, fun b₁ b₂ hne => ?_⟩
  have hex_diff : ∃ n : ℕ, b₁ n ≠ b₂ n := by
    by_contra hall; push Not at hall; exact hne (funext hall)
  let n := Nat.find hex_diff
  have hn : b₁ n ≠ b₂ n := Nat.find_spec hex_diff
  have hpref_eq : pref b₁ n = pref b₂ n := by
    have hlt : ∀ k < n, b₁ k = b₂ k := fun k hk => by
      by_contra hne'; exact Nat.find_min hex_diff hk hne'
    have hgen : ∀ m, (∀ k < m, b₁ k = b₂ k) → pref b₁ m = pref b₂ m := fun m => by
      induction m with
      | zero => intro _; rfl
      | succ k ih =>
        intro hk
        change b₁ k :: pref b₁ k = b₂ k :: pref b₂ k
        rw [hk k (Nat.lt_succ_self k), ih fun j hj => hk j (hj.trans (Nat.lt_succ_self k))]
    exact hgen n hlt
  have hsub1 : F b₁ ⊆ T (b₁ n :: pref b₁ n) := (hF b₁).2.2 (n + 1)
  have hsub2 : F b₂ ⊆ T (b₂ n :: pref b₁ n) := by rw [hpref_eq]; exact (hF b₂).2.2 (n + 1)
  cases hb1 : b₁ n <;> cases hb2 : b₂ n
  · exact (hn (hb1.trans hb2.symm)).elim
  · rw [hb1] at hsub1; rw [hb2] at hsub2
    exact (hT_disj (pref b₁ n)).symm.mono hsub1 hsub2
  · rw [hb1] at hsub1; rw [hb2] at hsub2
    exact (hT_disj (pref b₁ n)).mono hsub1 hsub2
  · exact (hn (hb1.trans hb2.symm)).elim

/-- Partition any nonempty open set `U` into an `Ω₁`-indexed pairwise disjoint family of nonempty
open subsets with closures inside `U`, whose union is dense in `U` and each deciding `P`. -/
private theorem exists_omegaOne_partition_deciding (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    {X : Type} [TopologicalSpace X] [RegularSpace X] (hg : HasGoodPiBase X)
    {PB : Set (Set X)} (hPBcard : #PB ≤ (𝔠 : Cardinal.{0}))
    (hPBopen : ∀ V ∈ PB, IsOpen V ∧ V.Nonempty)
    (hPBbase : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ W ∈ PB, W ⊆ V)
    {U P : Set X} (hUo : IsOpen U) (hUne : U.Nonempty) (hPo : IsOpen P) :
    ∃ ch : Ω₁ → Set X,
      (∀ γ, IsOpen (ch γ) ∧ (ch γ).Nonempty ∧ closure (ch γ) ⊆ U) ∧
      (∀ γ, ch γ ⊆ P ∨ Disjoint (ch γ) P) ∧
      Pairwise (fun γ₁ γ₂ => Disjoint (ch γ₁) (ch γ₂)) ∧
      (∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ U → ∃ γ, (V ∩ ch γ).Nonempty) := by
  classical
  have hex_seed : ∃ W₀ : Set X, IsOpen W₀ ∧ W₀.Nonempty ∧ closure W₀ ⊆ U ∧
      (W₀ ⊆ P ∨ Disjoint W₀ P) := by
    by_cases hmeet : (U ∩ P).Nonempty
    · obtain ⟨x, hxU, hxP⟩ := hmeet
      obtain ⟨C, ⟨hCnhds, hCcl⟩, hCU⟩ := (closed_nhds_basis x).mem_iff.mp
        ((hUo.inter hPo).mem_nhds ⟨hxU, hxP⟩)
      exact ⟨interior C, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hCnhds⟩,
        (hCcl.closure_subset_iff.mpr interior_subset).trans (hCU.trans inter_subset_left),
        Or.inl (interior_subset.trans (hCU.trans inter_subset_right))⟩
    · obtain ⟨x, hxU⟩ := hUne
      obtain ⟨C, ⟨hCnhds, hCcl⟩, hCU⟩ := (closed_nhds_basis x).mem_iff.mp (hUo.mem_nhds hxU)
      exact ⟨interior C, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hCnhds⟩,
        (hCcl.closure_subset_iff.mpr interior_subset).trans hCU,
        Or.inr ((Set.disjoint_iff_inter_eq_empty.mpr
          (Set.not_nonempty_iff_eq_empty.mp hmeet)).mono_left (interior_subset.trans hCU))⟩
  obtain ⟨W₀, hW₀o, hW₀ne, hW₀U, hW₀P⟩ := hex_seed
  obtain ⟨F, hFok, hFdisj⟩ := exists_continuum_disjoint_open hg hW₀o hW₀ne
  have hFshrink : ∀ b : ℕ → Bool, ∃ V ∈ PB, V ⊆ F b := fun b =>
    hPBbase (F b) (hFok b).1 (hFok b).2.1
  choose G hGPB hGF using hFshrink
  have hGinj : Injective G := fun b₁ b₂ heq => by
    by_contra hne
    obtain ⟨x, hx⟩ := (hPBopen (G b₁) (hGPB b₁)).2
    exact Set.disjoint_left.mp (hFdisj hne) (hGF b₁ hx) (hGF b₂ (heq ▸ hx))
  let 𝒢₀ : Set (Set X) := Set.range G
  let 𝒜_ok : Set (Set X) := {V ∈ PB | closure V ⊆ U ∧ (V ⊆ P ∨ Disjoint V P)}
  have h𝒢₀_sub : 𝒢₀ ⊆ 𝒜_ok := by
    rintro _ ⟨b, rfl⟩
    refine ⟨hGPB b, (closure_mono ((hGF b).trans (hFok b).2.2)).trans hW₀U, ?_⟩
    rcases hW₀P with h1 | h2
    · exact Or.inl ((hGF b).trans ((hFok b).2.2.trans h1))
    · exact Or.inr (h2.mono_left ((hGF b).trans (hFok b).2.2))
  have h𝒢₀_disj : 𝒢₀.PairwiseDisjoint id := by
    rintro _ ⟨b₁, rfl⟩ _ ⟨b₂, rfl⟩ hne
    exact (hFdisj fun h => hne (congrArg G h)).mono (hGF b₁) (hGF b₂)
  let 𝒞 : Set (Set (Set X)) := {ℳ | 𝒢₀ ⊆ ℳ ∧ ℳ ⊆ 𝒜_ok ∧ ℳ.PairwiseDisjoint id}
  obtain ⟨ℳ, hℳmax⟩ := zorn_subset 𝒞 fun c hc hchain => by
    by_cases hce : c.Nonempty
    · refine ⟨⋃₀ c, ⟨?_, ?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
      · obtain ⟨s, hs⟩ := hce; exact (hc hs).1.trans (subset_sUnion_of_mem hs)
      · rintro V ⟨s, hs, hVs⟩; exact (hc hs).2.1 hVs
      · rintro V₁ ⟨s₁, hs₁, h1⟩ V₂ ⟨s₂, hs₂, h2⟩ hne
        rcases hchain.total hs₁ hs₂ with h12 | h21
        · exact (hc hs₂).2.2 (h12 h1) h2 hne
        · exact (hc hs₁).2.2 h1 (h21 h2) hne
    · refine ⟨𝒢₀, ⟨Subset.rfl, h𝒢₀_sub, h𝒢₀_disj⟩, fun s hs => (hce ⟨s, hs⟩).elim⟩
  have hℳ := hℳmax.prop
  have hℳcard : #ℳ = #Ω₁ := by
    rw [mk_omegaOne, ← hch]
    refine le_antisymm
      ((Cardinal.mk_le_mk_of_subset (hℳ.2.1.trans fun _ h => h.1)).trans hPBcard) ?_
    calc (𝔠 : Cardinal.{0}) = #(ℕ → Bool) := by
          simp [Cardinal.prod_const, Cardinal.two_power_aleph0]
      _ = #𝒢₀ := Cardinal.eq.mpr ⟨Equiv.ofInjective G hGinj⟩
      _ ≤ #ℳ := Cardinal.mk_le_mk_of_subset hℳ.1
  obtain ⟨eqM⟩ := Cardinal.eq.mp hℳcard.symm
  refine ⟨fun γ => (eqM γ).val, ?_, ?_, ?_, ?_⟩
  · intro γ
    have hmem := hℳ.2.1 (eqM γ).property
    exact ⟨(hPBopen _ hmem.1).1, (hPBopen _ hmem.1).2, hmem.2.1⟩
  · intro γ; exact (hℳ.2.1 (eqM γ).property).2.2
  · intro γ₁ γ₂ hne
    exact hℳ.2.2 (eqM γ₁).property (eqM γ₂).property fun h => hne (eqM.injective (Subtype.ext h))
  · intro V hVo hVne hVU
    by_contra hall; push Not at hall
    have hdisj_all : ∀ W ∈ ℳ, Disjoint V W := fun W hW => by
      rw [Set.disjoint_iff_inter_eq_empty]
      obtain ⟨γ, hγ⟩ := eqM.surjective ⟨W, hW⟩
      have hWeq : W = (eqM γ).val := (congrArg Subtype.val hγ).symm
      rw [hWeq]
      exact hall γ
    have hex_V' : ∃ V' ∈ 𝒜_ok, V' ⊆ V := by
      by_cases hVP : (V ∩ P).Nonempty
      · obtain ⟨x, hxV, hxP⟩ := hVP
        obtain ⟨C, ⟨hCnhds, hCcl⟩, hCVP⟩ := (closed_nhds_basis x).mem_iff.mp
          ((hVo.inter hPo).mem_nhds ⟨hxV, hxP⟩)
        obtain ⟨W, hWPB, hWsub⟩ := hPBbase (interior C) isOpen_interior
          ⟨x, mem_interior_iff_mem_nhds.mpr hCnhds⟩
        have hWcl : closure W ⊆ V ∩ P :=
          (hCcl.closure_subset_iff.mpr (hWsub.trans interior_subset)).trans hCVP
        exact ⟨W, ⟨hWPB, hWcl.trans (inter_subset_left.trans hVU),
          Or.inl ((subset_closure.trans hWcl).trans inter_subset_right)⟩,
          (subset_closure.trans hWcl).trans inter_subset_left⟩
      · obtain ⟨x, hxV⟩ := hVne
        obtain ⟨C, ⟨hCnhds, hCcl⟩, hCV⟩ := (closed_nhds_basis x).mem_iff.mp (hVo.mem_nhds hxV)
        obtain ⟨W, hWPB, hWsub⟩ := hPBbase (interior C) isOpen_interior
          ⟨x, mem_interior_iff_mem_nhds.mpr hCnhds⟩
        have hWcl : closure W ⊆ V :=
          (hCcl.closure_subset_iff.mpr (hWsub.trans interior_subset)).trans hCV
        exact ⟨W, ⟨hWPB, hWcl.trans hVU, Or.inr ((Set.disjoint_iff_inter_eq_empty.mpr
          (Set.not_nonempty_iff_eq_empty.mp hVP)).mono_left (subset_closure.trans hWcl))⟩,
          subset_closure.trans hWcl⟩
    obtain ⟨V', hV'ok, hV'V⟩ := hex_V'
    have hV'not : V' ∉ ℳ := fun hmem => by
      obtain ⟨x, hx⟩ := (hPBopen V' hV'ok.1).2
      exact Set.disjoint_left.mp (hdisj_all V' hmem) (hV'V hx) hx
    have hins : insert V' ℳ ∈ 𝒞 := by
      refine ⟨hℳ.1.trans (subset_insert _ _), Set.insert_subset hV'ok hℳ.2.1, ?_⟩
      rintro A hA B hB hne
      rcases hA with rfl | hA <;> rcases hB with rfl | hB
      · exact (hne rfl).elim
      · exact (hdisj_all B hB).mono_left hV'V
      · exact (hdisj_all A hA).symm.mono_right hV'V
      · exact hℳ.2.2 hA hB hne
    have heq := hℳmax.eq_of_subset hins (subset_insert _ _)
    exact hV'not (heq ▸ Set.mem_insert V' ℳ)

private theorem exists_cofinal_nat_of_isLimit (α : Ω₁) (h0 : α ≠ ⊥)
    (hlim : ∀ β < α, Order.succ β < α) :
    ∃ seq : ℕ → Ω₁, StrictMono seq ∧ (∀ n, seq n < α) ∧ (∀ β < α, ∃ n, β ≤ seq n) := by
  classical
  have : Countable (Set.Iio α) := (TopologyByExample.OmegaOne.countable_Iio α).to_subtype
  have hne : (Set.Iio α).Nonempty := ⟨⊥, lt_of_le_of_ne bot_le h0.symm⟩
  have : Nonempty (Set.Iio α) := hne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (Set.Iio α)
  let seq : ℕ → Ω₁ := Nat.rec (e 0).val fun k prev => Order.succ (max prev (e (k + 1)).val)
  have hlt : ∀ n : ℕ, seq n < α := by
    intro n
    induction n with
    | zero => exact (e 0).property
    | succ k ih => exact hlim _ (max_lt ih (e (k + 1)).property)
  have hmono : StrictMono seq := strictMono_nat_of_lt_succ fun k =>
    (le_max_left _ _).trans_lt (Order.lt_succ _)
  have hcof : ∀ β < α, ∃ n, β ≤ seq n := fun β hβ => by
    obtain ⟨n, hn⟩ := he ⟨β, hβ⟩
    cases n with
    | zero =>
      refine ⟨0, ?_⟩
      change β ≤ (e 0).val
      rw [hn]
    | succ k =>
      refine ⟨k + 1, ?_⟩
      have h1 : β = (e (k + 1)).val := (congrArg Subtype.val hn).symm
      rw [h1]
      exact (le_max_right _ _).trans (Order.le_succ _)
  exact ⟨seq, hmono, hlt, hcof⟩

private abbrev LevelData (X : Type) (α : Ω₁) : Type := (Set.Iio α → Ω₁) → Set X

private structure LevelOk {X : Type} [TopologicalSpace X] (α : Ω₁)
    (L : LevelData X α) : Prop where
  isOpen : ∀ s, IsOpen (L s)
  nonempty : ∀ s, (L s).Nonempty
  disj : Pairwise fun s₁ s₂ => Disjoint (L s₁) (L s₂)
  dense : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ s, (V ∩ L s).Nonempty

private def restrictBranch {β α : Ω₁} (h : β ≤ α) (s : Set.Iio α → Ω₁) : Set.Iio β → Ω₁ :=
  fun γ => s ⟨γ.val, lt_of_lt_of_le γ.property h⟩

private theorem build_tree_level_limit
    {X : Type} [TopologicalSpace X] [RegularSpace X] (hg : HasGoodPiBase X)
    (α : Ω₁) (h0 : α ≠ ⊥) (hlim : ∀ β < α, Order.succ β < α)
    (prev : ∀ β < α, {L : LevelData X β // LevelOk β L})
    (hanti : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α) (hlt : β₁ < β₂) (s : Set.Iio β₂ → Ω₁),
      closure ((prev β₂ h₂).val s) ⊆ (prev β₁ h₁).val (restrictBranch hlt.le s)) :
    ∃ L : {L : LevelData X α // LevelOk α L},
      ∀ β (hβ : β < α) (s : Set.Iio α → Ω₁),
        closure (L.val s) ⊆ (prev β hβ).val (restrictBranch hβ.le s) := by
  classical
  have hanti_le : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α) (hle : β₁ ≤ β₂) (s : Set.Iio β₂ → Ω₁),
      (prev β₂ h₂).val s ⊆ (prev β₁ h₁).val (restrictBranch hle s) := by
    intro β₁ h₁ β₂ h₂ hle s
    rcases eq_or_lt_of_le hle with rfl | hlt
    · exact Subset.rfl
    · exact subset_closure.trans (hanti β₁ h₁ β₂ h₂ hlt s)
  obtain ⟨seq, hseq_mono, hseq_lt, hseq_cof⟩ := exists_cofinal_nat_of_isLimit α h0 hlim
  let L : LevelData X α := fun s =>
    interior (⋂ β : Set.Iio α, (prev β.val β.property).val (restrictBranch β.property.le s))
  have hinter_eq : ∀ s : Set.Iio α → Ω₁,
      (⋂ β : Set.Iio α, (prev β.val β.property).val (restrictBranch β.property.le s)) =
      ⋂ n : ℕ, (prev (seq n) (hseq_lt n)).val (restrictBranch (hseq_lt n).le s) := fun s => by
    refine Subset.antisymm (subset_iInter fun n =>
      iInter_subset (fun β : Set.Iio α =>
        (prev β.val β.property).val (restrictBranch β.property.le s)) ⟨seq n, hseq_lt n⟩)
      (subset_iInter fun ⟨β, hβ⟩ => ?_)
    obtain ⟨n, hn⟩ := hseq_cof β hβ
    exact (iInter_subset _ n).trans (hanti_le β hβ (seq n) (hseq_lt n) hn _)
  have hok : LevelOk α L :=
    { isOpen := fun _ => isOpen_interior
      nonempty := fun s => by
        let Fseq : ℕ → Set X := fun n =>
          (prev (seq n) (hseq_lt n)).val (restrictBranch (hseq_lt n).le s)
        have hcl : ∀ n : ℕ, closure (Fseq (n + 1)) ⊆ Fseq n := fun n =>
          hanti (seq n) (hseq_lt n) (seq (n + 1)) (hseq_lt (n + 1))
            (hseq_mono (Nat.lt_succ_self n)) _
        obtain ⟨V, hVo, hVne, hVsub⟩ := hg.omega_closed Fseq
          (fun n => ⟨(prev _ _).property.isOpen _, (prev _ _).property.nonempty _⟩) hcl
        refine hVne.mono (interior_maximal ?_ hVo)
        rw [hinter_eq s]; exact subset_iInter hVsub
      disj := fun s₁ s₂ hne => by
        have hex : ∃ β : Set.Iio α, s₁ β ≠ s₂ β := by
          by_contra hall; push Not at hall; exact hne (funext hall)
        obtain ⟨⟨β, hβ⟩, hβne⟩ := hex
        have hβs : Order.succ β < α := hlim β hβ
        have hres_ne : restrictBranch hβs.le s₁ ≠ restrictBranch hβs.le s₂ := fun h =>
          hβne (congrFun h ⟨β, Order.lt_succ β⟩)
        exact ((prev (Order.succ β) hβs).property.disj hres_ne).mono
          (interior_subset.trans (iInter_subset _ ⟨Order.succ β, hβs⟩))
          (interior_subset.trans (iInter_subset _ ⟨Order.succ β, hβs⟩))
      dense := fun V hVo hVne => by
        have hshrink : ∀ (W : Set X), IsOpen W → W.Nonempty →
            ∃ W' : Set X, IsOpen W' ∧ W'.Nonempty ∧ closure W' ⊆ W := by
          intro W hWo ⟨x, hx⟩
          obtain ⟨C, ⟨hCnhds, hCcl⟩, hCW⟩ := (closed_nhds_basis x).mem_iff.mp (hWo.mem_nhds hx)
          exact ⟨interior C, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hCnhds⟩,
            (hCcl.closure_subset_iff.mpr interior_subset).trans hCW⟩
        let step (n : ℕ) (Ucur : Set X) : Set X × (Set.Iio (seq n) → Ω₁) :=
          if h : IsOpen Ucur ∧ Ucur.Nonempty then
            let s := Classical.choose ((prev (seq n) (hseq_lt n)).property.dense Ucur h.1 h.2)
            let hmeet :=
              Classical.choose_spec ((prev (seq n) (hseq_lt n)).property.dense Ucur h.1 h.2)
            let W' := Classical.choose (hshrink (Ucur ∩ (prev (seq n) (hseq_lt n)).val s)
              (h.1.inter ((prev _ _).property.isOpen s)) hmeet)
            (W', s)
          else (∅, fun _ => ⊥)
        let recS : ℕ → Σ n : ℕ, Set X × (Set.Iio (seq n) → Ω₁) :=
          Nat.rec ⟨0, step 0 V⟩ fun k acc => ⟨k + 1, step (k + 1) acc.2.1⟩
        have hrec_fst : ∀ n : ℕ, (recS n).1 = n := by
          intro n; induction n with | zero => rfl | succ k _ => rfl
        let Un : ℕ → Set X := fun n => (recS n).2.1
        let sn : ∀ n : ℕ, Set.Iio (seq n) → Ω₁ := fun n => (hrec_fst n) ▸ (recS n).2.2
        have hUn_ok : ∀ n : ℕ, IsOpen (Un n) ∧ (Un n).Nonempty ∧ Un n ⊆ V ∧
            Un n ⊆ (prev (seq n) (hseq_lt n)).val (sn n) := by
          intro n
          induction n with
          | zero =>
            have h : IsOpen V ∧ V.Nonempty := ⟨hVo, hVne⟩
            have hstep0 : step 0 V =
                (Classical.choose (hshrink _
                  (hVo.inter ((prev (seq 0) (hseq_lt 0)).property.isOpen _))
                  (Classical.choose_spec ((prev (seq 0) (hseq_lt 0)).property.dense V hVo hVne))),
                 Classical.choose ((prev (seq 0) (hseq_lt 0)).property.dense V hVo hVne)) :=
              dite_eq_left h
            have hsp := Classical.choose_spec (hshrink _
              (hVo.inter ((prev (seq 0) (hseq_lt 0)).property.isOpen _))
              (Classical.choose_spec ((prev (seq 0) (hseq_lt 0)).property.dense V hVo hVne)))
            change IsOpen (step 0 V).1 ∧ (step 0 V).1.Nonempty ∧ (step 0 V).1 ⊆ V ∧
              (step 0 V).1 ⊆ (prev (seq 0) (hseq_lt 0)).val (step 0 V).2
            rw [hstep0]
            exact ⟨hsp.1, hsp.2.1, (subset_closure.trans hsp.2.2).trans inter_subset_left,
              (subset_closure.trans hsp.2.2).trans inter_subset_right⟩
          | succ k ih =>
            have h : IsOpen (Un k) ∧ (Un k).Nonempty := ⟨ih.1, ih.2.1⟩
            have hstepk : step (k + 1) (Un k) =
                (Classical.choose (hshrink _
                  (ih.1.inter ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.isOpen _))
                  (Classical.choose_spec
                    ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.dense (Un k) ih.1 ih.2.1))),
                 Classical.choose
                   ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.dense (Un k) ih.1 ih.2.1)) :=
              dite_eq_left h
            have hsp := Classical.choose_spec (hshrink _
              (ih.1.inter ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.isOpen _))
              (Classical.choose_spec
                ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.dense (Un k) ih.1 ih.2.1)))
            change IsOpen (step (k + 1) (Un k)).1 ∧ (step (k + 1) (Un k)).1.Nonempty ∧
              (step (k + 1) (Un k)).1 ⊆ V ∧
              (step (k + 1) (Un k)).1 ⊆
                (prev (seq (k + 1)) (hseq_lt (k + 1))).val (step (k + 1) (Un k)).2
            rw [hstepk]
            exact ⟨hsp.1, hsp.2.1,
              ((subset_closure.trans hsp.2.2).trans inter_subset_left).trans ih.2.2.1,
              (subset_closure.trans hsp.2.2).trans inter_subset_right⟩
        have hUn_cl : ∀ k : ℕ, closure (Un (k + 1)) ⊆ Un k := fun k => by
          have h : IsOpen (Un k) ∧ (Un k).Nonempty := ⟨(hUn_ok k).1, (hUn_ok k).2.1⟩
          have hstepk : (step (k + 1) (Un k)).1 =
              Classical.choose (hshrink _
                (h.1.inter ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.isOpen _))
                (Classical.choose_spec
                  ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.dense (Un k) h.1 h.2))) := by
            dsimp only [step]; rw [dite_eq_left h]
          have hsp := Classical.choose_spec (hshrink _
            (h.1.inter ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.isOpen _))
            (Classical.choose_spec
              ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.dense (Un k) h.1 h.2)))
          change closure (step (k + 1) (Un k)).1 ⊆ Un k
          rw [hstepk]
          exact hsp.2.2.trans inter_subset_left
        have hUn_anti : Antitone Un := antitone_nat_of_succ_le fun k =>
          subset_closure.trans (hUn_cl k)
        have hsn_coh : ∀ m n : ℕ, (hmn : m ≤ n) →
            restrictBranch (hseq_mono.monotone hmn) (sn n) = sn m := by
          intro m n hmn
          by_contra hne
          have hdisj := (prev (seq m) (hseq_lt m)).property.disj hne
          obtain ⟨x, hx⟩ := (hUn_ok n).2.1
          have hx1 : x ∈ (prev (seq m) (hseq_lt m)).val
              (restrictBranch (hseq_mono.monotone hmn) (sn n)) :=
            hanti_le (seq m) (hseq_lt m) (seq n) (hseq_lt n) (hseq_mono.monotone hmn) (sn n)
              ((hUn_ok n).2.2.2 hx)
          have hx2 : x ∈ (prev (seq m) (hseq_lt m)).val (sn m) :=
            (hUn_ok m).2.2.2 (hUn_anti hmn hx)
          exact Set.disjoint_left.mp hdisj hx1 hx2
        let s : Set.Iio α → Ω₁ := fun β =>
          let n := Classical.choose (hseq_cof β.val β.property)
          let hβn := Classical.choose_spec (hseq_cof β.val β.property)
          sn (n + 1) ⟨β.val, hβn.trans_lt (hseq_mono (Nat.lt_succ_self n))⟩
        have hs_res : ∀ n : ℕ, restrictBranch (hseq_lt n).le s = sn n := fun n => by
          funext ⟨β, hβ⟩
          dsimp only [restrictBranch, s]
          set m := Classical.choose (hseq_cof β (lt_trans hβ (hseq_lt n)))
          have hβm := Classical.choose_spec (hseq_cof β (lt_trans hβ (hseq_lt n)))
          rcases le_total (m + 1) n with hle | hle
          · exact (congrFun (hsn_coh (m + 1) n hle)
              ⟨β, hβm.trans_lt (hseq_mono (Nat.lt_succ_self m))⟩).symm
          · exact congrFun (hsn_coh n (m + 1) hle) ⟨β, hβ⟩
        obtain ⟨W, hWo, hWne, hWsub⟩ := hg.omega_closed Un
          (fun n => ⟨(hUn_ok n).1, (hUn_ok n).2.1⟩) hUn_cl
        refine ⟨s, hWne.mono fun x hx => ⟨(hUn_ok 0).2.2.1 (hWsub 0 hx), ?_⟩⟩
        refine interior_maximal ?_ hWo hx
        rw [hinter_eq s]
        refine subset_iInter fun n => (hWsub n).trans ?_
        rw [hs_res n]; exact (hUn_ok n).2.2.2 }
  refine ⟨⟨L, hok⟩, fun β hβ s => ?_⟩
  have hβs : Order.succ β < α := hlim β hβ
  have hsub : L s ⊆ (prev (Order.succ β) hβs).val (restrictBranch hβs.le s) :=
    interior_subset.trans (iInter_subset (fun γ : Set.Iio α =>
      (prev γ.val γ.property).val (restrictBranch γ.property.le s)) ⟨Order.succ β, hβs⟩)
  exact (closure_mono hsub).trans (hanti β hβ (Order.succ β) hβs (Order.lt_succ β) _)

private theorem build_tree_level_step (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    {X : Type} [TopologicalSpace X] [RegularSpace X] (hg : HasGoodPiBase X)
    {PB : Set (Set X)} (hPBcard : #PB ≤ (𝔠 : Cardinal.{0}))
    (hPBopen : ∀ V ∈ PB, IsOpen V ∧ V.Nonempty)
    (hPBbase : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ W ∈ PB, W ⊆ V)
    (ePB : Ω₁ → PB) (α : Ω₁)
    (prev : ∀ β < α, {L : LevelData X β // LevelOk β L})
    (hanti : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α) (hlt : β₁ < β₂) (s : Set.Iio β₂ → Ω₁),
      closure ((prev β₂ h₂).val s) ⊆ (prev β₁ h₁).val (restrictBranch hlt.le s)) :
    ∃ L : {L : LevelData X α // LevelOk α L},
      (∀ β (hβ : β < α) (s : Set.Iio α → Ω₁),
        closure (L.val s) ⊆ (prev β hβ).val (restrictBranch hβ.le s)) ∧
      (∀ β, α = Order.succ β → ∀ (s : Set.Iio α → Ω₁),
        L.val s ⊆ (ePB β).val ∨ Disjoint (L.val s) (ePB β).val) := by
  classical
  have hanti_le : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α) (hle : β₁ ≤ β₂) (s : Set.Iio β₂ → Ω₁),
      (prev β₂ h₂).val s ⊆ (prev β₁ h₁).val (restrictBranch hle s) := by
    intro β₁ h₁ β₂ h₂ hle s
    rcases eq_or_lt_of_le hle with rfl | hlt
    · exact Subset.rfl
    · exact subset_closure.trans (hanti β₁ h₁ β₂ h₂ hlt s)
  by_cases h0 : α = ⊥
  · subst h0
    let L : LevelData X ⊥ := fun _ => univ
    have hok : LevelOk ⊥ L :=
      { isOpen := fun _ => isOpen_univ
        nonempty := fun _ => (hPBopen (ePB ⊥).val (ePB ⊥).property).2.mono (subset_univ _)
        disj := fun s₁ s₂ hne =>
          (hne (funext fun β => (not_lt_bot (mem_Iio.mp β.property)).elim)).elim
        dense := fun V _ hVne =>
          ⟨fun β => (not_lt_bot (mem_Iio.mp β.property)).elim, by simpa [L] using hVne⟩ }
    refine ⟨⟨L, hok⟩, fun β hβ => (not_lt_bot hβ).elim, fun β hβ => ?_⟩
    exact (not_lt_bot (hβ ▸ Order.lt_succ β)).elim
  · by_cases hsucc : ∃ β : Ω₁, α = Order.succ β
    · obtain ⟨β, rfl⟩ := hsucc
      have hβα : β < Order.succ β := Order.lt_succ β
      have hpart : ∀ s : Set.Iio β → Ω₁,
          ∃ ch : Ω₁ → Set X,
            (∀ γ, IsOpen (ch γ) ∧ (ch γ).Nonempty ∧ closure (ch γ) ⊆ (prev β hβα).val s) ∧
            (∀ γ, ch γ ⊆ (ePB β).val ∨ Disjoint (ch γ) (ePB β).val) ∧
            Pairwise (fun γ₁ γ₂ => Disjoint (ch γ₁) (ch γ₂)) ∧
            (∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ (prev β hβα).val s →
              ∃ γ, (V ∩ ch γ).Nonempty) := fun s =>
        exists_omegaOne_partition_deciding hch hg hPBcard hPBopen hPBbase
          ((prev β hβα).property.isOpen s) ((prev β hβα).property.nonempty s)
          (hPBopen (ePB β).val (ePB β).property).1
      choose ch hch_ok hch_dec hch_disj hch_dense using hpart
      let L : LevelData X (Order.succ β) := fun s =>
        ch (restrictBranch hβα.le s) (s ⟨β, hβα⟩)
      have hok : LevelOk (Order.succ β) L :=
        { isOpen := fun s => (hch_ok _ _).1
          nonempty := fun s => (hch_ok _ _).2.1
          disj := fun s₁ s₂ hne => by
            by_cases hpre : restrictBranch hβα.le s₁ = restrictBranch hβα.le s₂
            · have hlast : s₁ ⟨β, hβα⟩ ≠ s₂ ⟨β, hβα⟩ := by
                intro heq; apply hne; funext ⟨γ, hγ⟩
                rcases lt_or_eq_of_le (Order.lt_succ_iff.mp (mem_Iio.mp hγ)) with hlt | rfl
                · exact congrFun hpre ⟨γ, hlt⟩
                · exact heq
              dsimp only [L]; rw [hpre]; exact hch_disj _ hlast
            · exact ((prev β hβα).property.disj hpre).mono
                (subset_closure.trans (hch_ok _ _).2.2) (subset_closure.trans (hch_ok _ _).2.2)
          dense := fun V hVo hVne => by
            obtain ⟨s₀, hVs₀⟩ := (prev β hβα).property.dense V hVo hVne
            obtain ⟨γ, hγ⟩ := hch_dense s₀ (V ∩ (prev β hβα).val s₀)
              (hVo.inter ((prev β hβα).property.isOpen s₀)) hVs₀ inter_subset_right
            let s : Set.Iio (Order.succ β) → Ω₁ := fun δ =>
              if h : δ.val < β then s₀ ⟨δ.val, h⟩ else γ
            have hs_res : restrictBranch hβα.le s = s₀ := by
              funext ⟨δ, hδ⟩; simp [restrictBranch, s, mem_Iio.mp hδ]
            have hs_last : s ⟨β, hβα⟩ = γ := by simp [s]
            obtain ⟨x, ⟨hxV, _⟩, hxch⟩ := hγ
            refine ⟨s, ⟨x, hxV, ?_⟩⟩
            dsimp only [L]; rw [hs_res, hs_last]; exact hxch }
      refine ⟨⟨L, hok⟩, ?_, ?_⟩
      · intro δ hδ s
        have hδβ : δ ≤ β := Order.lt_succ_iff.mp hδ
        exact (hch_ok _ _).2.2.trans (hanti_le δ (lt_of_le_of_lt hδβ hβα) β hβα hδβ _)
      · intro δ hδ s
        have hδeq : δ = β := Order.succ_injective hδ.symm
        subst hδeq
        exact hch_dec _ _
    · push Not at hsucc
      have hlim : ∀ β < α, Order.succ β < α := fun β hβ =>
        lt_of_le_of_ne (Order.succ_le_of_lt hβ) (fun h => hsucc β h.symm)
      obtain ⟨L, hL⟩ := build_tree_level_limit hg α h0 hlim prev hanti
      exact ⟨L, hL, fun β hβ => (hsucc β hβ).elim⟩

/-- Under CH (`𝔠 = ℵ₁`), any nonempty regular space with a good `π`-base admits a `UTree`
`π`-base. -/
private theorem exists_treePiBase_of_goodPiBase (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    {X : Type} [TopologicalSpace X] [RegularSpace X] [Nonempty X] (hg : HasGoodPiBase X) :
    ∃ W : UTree → Set X, HasTreePiBase X W := by
  classical
  obtain ⟨PB, hPBcard, hPBopen, hPBbase⟩ := hg.exists_piBase
  have : Nonempty PB :=
    let ⟨U, hU, _⟩ := hPBbase univ isOpen_univ Set.univ_nonempty; ⟨⟨U, hU⟩⟩
  have hle : #PB ≤ #Ω₁ := by rw [mk_omegaOne, ← hch]; exact hPBcard
  obtain ⟨emb⟩ := (Cardinal.le_def PB Ω₁).mp hle
  let ePB : Ω₁ → PB := Function.invFun emb
  have hePB : Surjective ePB := Function.invFun_surjective emb.injective
  let OptLevel (α : Ω₁) := Option {L : LevelData X α // LevelOk α L}
  let recStep (α : Ω₁) (prev : ∀ β < α, OptLevel β) : OptLevel α :=
    if h : ∃ (p : ∀ β < α, {L : LevelData X β // LevelOk β L}),
        (∀ β (hβ : β < α), prev β hβ = some (p β hβ)) ∧
        (∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α) (hlt : β₁ < β₂) (s : Set.Iio β₂ → Ω₁),
          closure ((p β₂ h₂).val s) ⊆ (p β₁ h₁).val (restrictBranch hlt.le s)) then
      some (Classical.choose (build_tree_level_step hch hg hPBcard hPBopen hPBbase ePB α
        (Classical.choose h) (Classical.choose_spec h).2))
    else none
  let raw : ∀ α : Ω₁, OptLevel α := WellFoundedLT.fix recStep
  have hraw : ∀ α : Ω₁, ∃ L : {L : LevelData X α // LevelOk α L},
      raw α = some L ∧
      (∀ β (hβ : β < α), ∀ Lβ : {L : LevelData X β // LevelOk β L}, raw β = some Lβ →
        ∀ s : Set.Iio α → Ω₁, closure (L.val s) ⊆ Lβ.val (restrictBranch hβ.le s)) ∧
      (∀ β, α = Order.succ β → ∀ (s : Set.Iio α → Ω₁),
        L.val s ⊆ (ePB β).val ∨ Disjoint (L.val s) (ePB β).val) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      let p : ∀ β < α, {L : LevelData X β // LevelOk β L} :=
        fun β hβ => Classical.choose (ih β hβ)
      have hp_eq : ∀ β (hβ : β < α), raw β = some (p β hβ) :=
        fun β hβ => (Classical.choose_spec (ih β hβ)).1
      have hp_anti : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α) (hlt : β₁ < β₂) (s : Set.Iio β₂ → Ω₁),
          closure ((p β₂ h₂).val s) ⊆ (p β₁ h₁).val (restrictBranch hlt.le s) :=
        fun β₁ h₁ β₂ h₂ hlt s =>
          (Classical.choose_spec (ih β₂ h₂)).2.1 β₁ hlt (p β₁ h₁) (hp_eq β₁ h₁) s
      have hex : ∃ (q : ∀ β < α, {L : LevelData X β // LevelOk β L}),
          (∀ β (hβ : β < α), raw β = some (q β hβ)) ∧
          (∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α) (hlt : β₁ < β₂) (s : Set.Iio β₂ → Ω₁),
            closure ((q β₂ h₂).val s) ⊆ (q β₁ h₁).val (restrictBranch hlt.le s)) :=
        ⟨p, hp_eq, hp_anti⟩
      let q := Classical.choose hex
      have hq := Classical.choose_spec hex
      let L := Classical.choose (build_tree_level_step hch hg hPBcard hPBopen hPBbase ePB α q hq.2)
      have hLspec :=
        Classical.choose_spec (build_tree_level_step hch hg hPBcard hPBopen hPBbase ePB α q hq.2)
      have hraw_eq : raw α = some L := by
        change WellFoundedLT.fix recStep α = some L
        rw [WellFoundedLT.fix_eq]
        dsimp only [recStep]
        split_ifs with h
        · rfl
        · exact (h hex).elim
      refine ⟨L, hraw_eq, ?_, hLspec.2⟩
      intro β hβ Lβ hLβ s
      have hLβq : Lβ = q β hβ := Option.some.inj (hLβ.symm.trans (hq.1 β hβ))
      subst hLβq
      exact hLspec.1 β hβ s
  let levels : ∀ α : Ω₁, {L : LevelData X α // LevelOk α L} := fun α => Classical.choose (hraw α)
  have hlevels_eq : ∀ α, raw α = some (levels α) := fun α => (Classical.choose_spec (hraw α)).1
  have hlevels_anti : ∀ {β α : Ω₁} (h : β ≤ α) (s : Set.Iio α → Ω₁),
      (levels α).val s ⊆ (levels β).val (restrictBranch h s) := by
    intro β α h s
    rcases eq_or_lt_of_le h with rfl | hlt
    · exact Subset.rfl
    · exact subset_closure.trans
        ((Classical.choose_spec (hraw α)).2.1 β hlt (levels β) (hlevels_eq β) s)
  have hlevels_dec : ∀ (β : Ω₁) (s : Set.Iio (Order.succ β) → Ω₁),
      (levels (Order.succ β)).val s ⊆ (ePB β).val ∨
      Disjoint ((levels (Order.succ β)).val s) (ePB β).val :=
    fun β s => (Classical.choose_spec (hraw (Order.succ β))).2.2 β rfl s
  let W : UTree → Set X := fun s => (levels s.1).val s.2
  refine ⟨W,
    { isOpen := fun s => (levels s.1).property.isOpen s.2
      nonempty := fun s => (levels s.1).property.nonempty s.2
      anti := fun {s t} ⟨hst, hfun⟩ => by
        have hres : restrictBranch hst t.2 = s.2 := funext hfun
        simpa [W, hres] using hlevels_anti hst t.2
      disj := fun {s t} h1 h2 => by
        rcases le_total s.1 t.1 with hst | hts
        · have hne : restrictBranch hst t.2 ≠ s.2 := fun h => h1 ⟨hst, fun β => congrFun h β⟩
          exact ((levels s.1).property.disj hne).symm.mono Subset.rfl (hlevels_anti hst t.2)
        · have hne : restrictBranch hts s.2 ≠ t.2 := fun h => h2 ⟨hts, fun β => congrFun h β⟩
          exact ((levels t.1).property.disj hne).mono (hlevels_anti hts s.2) Subset.rfl
      piBase := fun {U} hUo hUne => by
        obtain ⟨P, hPPB, hPU⟩ := hPBbase U hUo hUne
        obtain ⟨β, hβ⟩ := hePB ⟨P, hPPB⟩
        have hPe : (ePB β).val = P := congrArg Subtype.val hβ
        obtain ⟨s, hs⟩ := (levels (Order.succ β)).property.dense P
          (hPBopen P hPPB).1 (hPBopen P hPPB).2
        rcases hlevels_dec β s with hsub | hdisj
        · rw [hPe] at hsub
          exact ⟨⟨Order.succ β, s⟩, hsub.trans hPU⟩
        · rw [hPe] at hdisj
          obtain ⟨x, hxP, hxL⟩ := hs
          exact (Set.disjoint_left.mp hdisj hxL hxP).elim }⟩

private theorem areCoabsolute_of_goodPiBase_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [Nonempty X] [CompactSpace Y] [T2Space Y] [Nonempty Y]
    (hX : HasGoodPiBase X) (hY : HasGoodPiBase Y) :
    PearlTopologyProceedings1.AreCoabsolute X Y := by
  obtain ⟨WX, hWX⟩ := exists_treePiBase_of_goodPiBase hch hX
  obtain ⟨WY, hWY⟩ := exists_treePiBase_of_goodPiBase hch hY
  exact ⟨TreeStoneSpace, inferInstance, isAbsolute_of_hasTreePiBase hWX,
    isAbsolute_of_hasTreePiBase hWY⟩

/-! ### Section 4: `HasGoodPiBase` for products, `ℕ*`, and `ℝ*` -/

private theorem compact_inter_nonempty_of_closure_chain {X : Type} [TopologicalSpace X]
    [CompactSpace X] (U : ℕ → Set X) (hne : ∀ n, (U n).Nonempty)
    (hcl : ∀ n, closure (U (n + 1)) ⊆ U n) :
    (⋂ n : ℕ, U n).Nonempty := by
  have hanti : Antitone (fun n => closure (U n)) :=
    antitone_nat_of_succ_le fun n => (hcl n).trans subset_closure
  have hfip : ∀ t : Finset ℕ, (univ ∩ ⋂ n ∈ t, closure (U n)).Nonempty := fun t => by
    let m : ℕ := t.sup id
    obtain ⟨x, hx⟩ := hne m
    refine ⟨x, mem_univ x, mem_iInter₂.mpr fun n hnt => ?_⟩
    exact hanti (Finset.le_sup (f := id) hnt) (subset_closure hx)
  have hne_cl : (univ ∩ ⋂ n : ℕ, closure (U n)).Nonempty := by
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty] at hempty
    obtain ⟨t, ht⟩ := (isCompact_iff_finite_subfamily_closed.mp isCompact_univ)
      (fun n : ℕ => closure (U n)) (fun _ => isClosed_closure)
      (Set.disjoint_iff_inter_eq_empty.mpr hempty)
    exact (hfip t).ne_empty (Set.disjoint_iff_inter_eq_empty.mp ht)
  obtain ⟨x, _, hx⟩ := hne_cl
  exact ⟨x, mem_iInter.mpr fun n => hcl n (mem_iInter.mp hx (n + 1))⟩

private theorem hasGoodPiBase_prod {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]
    (hX : HasGoodPiBase X) (hY : HasGoodPiBase Y) : HasGoodPiBase (X × Y) := by
  classical
  obtain ⟨PBX, hPXcard, hPXopen, hPXbase⟩ := hX.exists_piBase
  obtain ⟨PBY, hPYcard, hPYopen, hPYbase⟩ := hY.exists_piBase
  refine ⟨⟨Set.range fun p : PBX × PBY => p.1.val ×ˢ p.2.val, ?_, ?_, ?_⟩, ?_, ?_⟩
  · calc #(Set.range fun p : PBX × PBY => p.1.val ×ˢ p.2.val)
        ≤ #(PBX × PBY) := Cardinal.mk_range_le
      _ = #PBX * #PBY := by simp [Cardinal.mk_prod]
      _ ≤ 𝔠 * 𝔠 := mul_le_mul' hPXcard hPYcard
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  · rintro _ ⟨⟨A, B⟩, rfl⟩
    exact ⟨(hPXopen A.val A.property).1.prod (hPYopen B.val B.property).1,
      (hPXopen A.val A.property).2.prod (hPYopen B.val B.property).2⟩
  · intro V hVo ⟨⟨x, y⟩, hxy⟩
    rw [isOpen_prod_iff] at hVo
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, hyU₂, hprod⟩ := hVo x y hxy
    obtain ⟨A, hAPB, hAU₁⟩ := hPXbase U₁ hU₁o ⟨x, hxU₁⟩
    obtain ⟨B, hBPB, hBU₂⟩ := hPYbase U₂ hU₂o ⟨y, hyU₂⟩
    exact ⟨A ×ˢ B, ⟨(⟨A, hAPB⟩, ⟨B, hBPB⟩), rfl⟩, (Set.prod_mono hAU₁ hBU₂).trans hprod⟩
  · intro U hUo ⟨⟨x, y⟩, hxy⟩
    rw [isOpen_prod_iff] at hUo
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, hyU₂, hprod⟩ := hUo x y hxy
    obtain ⟨C₂, ⟨hC₂nhds, hC₂cl⟩, hC₂U₂⟩ := (closed_nhds_basis y).mem_iff.mp (hU₂o.mem_nhds hyU₂)
    obtain ⟨A₁, A₂, hA₁o, hA₂o, hA₁ne, hA₂ne, hAdisj, hA₁U, hA₂U⟩ :=
      hX.no_isolated U₁ hU₁o ⟨x, hxU₁⟩
    refine ⟨A₁ ×ˢ interior C₂, A₂ ×ˢ interior C₂, hA₁o.prod isOpen_interior,
      hA₂o.prod isOpen_interior, hA₁ne.prod ⟨y, mem_interior_iff_mem_nhds.mpr hC₂nhds⟩,
      hA₂ne.prod ⟨y, mem_interior_iff_mem_nhds.mpr hC₂nhds⟩, ?_, ?_, ?_⟩
    · exact Set.disjoint_left.mpr fun p hp1 hp2 => Set.disjoint_left.mp hAdisj hp1.1 hp2.1
    · rw [closure_prod_eq]
      exact (Set.prod_mono hA₁U ((hC₂cl.closure_subset_iff.mpr interior_subset).trans hC₂U₂)).trans
        hprod
    · rw [closure_prod_eq]
      exact (Set.prod_mono hA₂U ((hC₂cl.closure_subset_iff.mpr interior_subset).trans hC₂U₂)).trans
        hprod
  · intro U hU hUcl
    obtain ⟨⟨x, y⟩, hxy⟩ := compact_inter_nonempty_of_closure_chain U (fun n => (hU n).2) hUcl
    have hrect : ∀ n : ℕ, ∃ A : Set X, ∃ B : Set Y,
        IsOpen A ∧ IsOpen B ∧ x ∈ A ∧ y ∈ B ∧ A ×ˢ B ⊆ U n := fun n =>
      isOpen_prod_iff.mp (hU n).1 x y (mem_iInter.mp hxy n)
    choose A₀ B₀ hA₀o hB₀o hxA₀ hyB₀ hAB₀ using hrect
    have hshX : ∀ (W : Set X), IsOpen W → x ∈ W →
        ∃ W' : Set X, IsOpen W' ∧ x ∈ W' ∧ closure W' ⊆ W := fun W hWo hxW => by
      obtain ⟨C, ⟨hCnhds, hCcl⟩, hCW⟩ := (closed_nhds_basis x).mem_iff.mp (hWo.mem_nhds hxW)
      exact ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hCnhds,
        (hCcl.closure_subset_iff.mpr interior_subset).trans hCW⟩
    have hshY : ∀ (W : Set Y), IsOpen W → y ∈ W →
        ∃ W' : Set Y, IsOpen W' ∧ y ∈ W' ∧ closure W' ⊆ W := fun W hWo hyW => by
      obtain ⟨C, ⟨hCnhds, hCcl⟩, hCW⟩ := (closed_nhds_basis y).mem_iff.mp (hWo.mem_nhds hyW)
      exact ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hCnhds,
        (hCcl.closure_subset_iff.mpr interior_subset).trans hCW⟩
    let recA : ℕ → Set X := Nat.rec (A₀ 0) fun k prev =>
      if h : IsOpen prev ∧ x ∈ prev then
        Classical.choose (hshX (prev ∩ A₀ (k + 1)) (h.1.inter (hA₀o (k + 1))) ⟨h.2, hxA₀ (k + 1)⟩)
      else ∅
    let recB : ℕ → Set Y := Nat.rec (B₀ 0) fun k prev =>
      if h : IsOpen prev ∧ y ∈ prev then
        Classical.choose (hshY (prev ∩ B₀ (k + 1)) (h.1.inter (hB₀o (k + 1))) ⟨h.2, hyB₀ (k + 1)⟩)
      else ∅
    have hrecA_ok : ∀ n, IsOpen (recA n) ∧ x ∈ recA n ∧ recA n ⊆ A₀ n := by
      intro n; induction n with
      | zero => exact ⟨hA₀o 0, hxA₀ 0, Subset.rfl⟩
      | succ k ih =>
        have h : IsOpen (recA k) ∧ x ∈ recA k := ⟨ih.1, ih.2.1⟩
        have heq : recA (k + 1) =
            Classical.choose (hshX (recA k ∩ A₀ (k + 1)) (h.1.inter (hA₀o (k + 1)))
              ⟨h.2, hxA₀ (k + 1)⟩) := dite_eq_left h
        have hsp := Classical.choose_spec
          (hshX (recA k ∩ A₀ (k + 1)) (h.1.inter (hA₀o (k + 1))) ⟨h.2, hxA₀ (k + 1)⟩)
        rw [heq]
        exact ⟨hsp.1, hsp.2.1, (subset_closure.trans hsp.2.2).trans inter_subset_right⟩
    have hrecA_cl : ∀ k, closure (recA (k + 1)) ⊆ recA k := fun k => by
      have h : IsOpen (recA k) ∧ x ∈ recA k := ⟨(hrecA_ok k).1, (hrecA_ok k).2.1⟩
      have heq : recA (k + 1) =
          Classical.choose (hshX (recA k ∩ A₀ (k + 1)) (h.1.inter (hA₀o (k + 1)))
            ⟨h.2, hxA₀ (k + 1)⟩) := dite_eq_left h
      rw [heq]
      exact (Classical.choose_spec
        (hshX (recA k ∩ A₀ (k + 1)) (h.1.inter (hA₀o (k + 1))) ⟨h.2, hxA₀ (k + 1)⟩)).2.2.trans
        inter_subset_left
    have hrecB_ok : ∀ n, IsOpen (recB n) ∧ y ∈ recB n ∧ recB n ⊆ B₀ n := by
      intro n; induction n with
      | zero => exact ⟨hB₀o 0, hyB₀ 0, Subset.rfl⟩
      | succ k ih =>
        have h : IsOpen (recB k) ∧ y ∈ recB k := ⟨ih.1, ih.2.1⟩
        have heq : recB (k + 1) =
            Classical.choose (hshY (recB k ∩ B₀ (k + 1)) (h.1.inter (hB₀o (k + 1)))
              ⟨h.2, hyB₀ (k + 1)⟩) := dite_eq_left h
        have hsp := Classical.choose_spec
          (hshY (recB k ∩ B₀ (k + 1)) (h.1.inter (hB₀o (k + 1))) ⟨h.2, hyB₀ (k + 1)⟩)
        rw [heq]
        exact ⟨hsp.1, hsp.2.1, (subset_closure.trans hsp.2.2).trans inter_subset_right⟩
    have hrecB_cl : ∀ k, closure (recB (k + 1)) ⊆ recB k := fun k => by
      have h : IsOpen (recB k) ∧ y ∈ recB k := ⟨(hrecB_ok k).1, (hrecB_ok k).2.1⟩
      have heq : recB (k + 1) =
          Classical.choose (hshY (recB k ∩ B₀ (k + 1)) (h.1.inter (hB₀o (k + 1)))
            ⟨h.2, hyB₀ (k + 1)⟩) := dite_eq_left h
      rw [heq]
      exact (Classical.choose_spec
        (hshY (recB k ∩ B₀ (k + 1)) (h.1.inter (hB₀o (k + 1))) ⟨h.2, hyB₀ (k + 1)⟩)).2.2.trans
        inter_subset_left
    obtain ⟨VX, hVXo, hVXne, hVXsub⟩ := hX.omega_closed recA
      (fun n => ⟨(hrecA_ok n).1, ⟨x, (hrecA_ok n).2.1⟩⟩) hrecA_cl
    obtain ⟨VY, hVYo, hVYne, hVYsub⟩ := hY.omega_closed recB
      (fun n => ⟨(hrecB_ok n).1, ⟨y, (hrecB_ok n).2.1⟩⟩) hrecB_cl
    exact ⟨VX ×ˢ VY, hVXo.prod hVYo, hVXne.prod hVYne, fun n =>
      (Set.prod_mono ((hVXsub n).trans (hrecA_ok n).2.2) ((hVYsub n).trans (hrecB_ok n).2.2)).trans
        (hAB₀ n)⟩

/-! ### `ℕ*` (`BetaNatRemainder`) properties -/

private theorem betaNatRemainder_compact : CompactSpace BetaNatRemainder := by
  have hcl : IsClosed {u : Ultrafilter ℕ | (u : Filter ℕ) ≤ cofinite} := by
    rw [← isOpen_compl_iff]
    have hcompl : ({u : Ultrafilter ℕ | (u : Filter ℕ) ≤ cofinite})ᶜ =
        ⋃ n : ℕ, {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} := by
      ext u
      simp only [mem_compl_iff, mem_ofPred_eq, mem_iUnion]
      constructor
      · intro hnot
        rw [Filter.le_def] at hnot
        push Not at hnot
        obtain ⟨s, hs, hsu⟩ := hnot
        have hfin : sᶜ.Finite := Filter.mem_cofinite.mp hs
        have hcmem : sᶜ ∈ u := Ultrafilter.compl_mem_iff_notMem.mpr hsu
        have hbi : (⋃ n ∈ sᶜ, ({n} : Set ℕ)) ∈ u := by
          convert hcmem using 1; ext x; simp
        obtain ⟨n, _, hsn⟩ := (Ultrafilter.finite_biUnion_mem_iff hfin).mp hbi
        exact ⟨n, hsn⟩
      · rintro ⟨n, hsn⟩ hle
        have hcof : ({n}ᶜ : Set ℕ) ∈ cofinite := by simp
        exact Ultrafilter.compl_mem_iff_notMem.mp (hle hcof) hsn
    rw [hcompl]
    exact isOpen_iUnion fun n => ultrafilter_isOpen_basic {n}
  exact isCompact_iff_compactSpace.mp hcl.isCompact

private theorem exists_free_ultrafilter_mem {A : Set ℕ} (hA : A.Infinite) :
    ∃ q : BetaNatRemainder, A ∈ q.val := by
  let F : Filter ℕ := Filter.cofinite ⊓ Filter.principal A
  have hne : F.NeBot := by
    rw [Filter.inf_principal_neBot_iff]
    intro s hs
    obtain ⟨n, hnA, hns⟩ := (hA.sdiff (Filter.mem_cofinite.mp hs)).nonempty
    exact ⟨n, by by_contra h; exact hns h, hnA⟩
  exact ⟨⟨Ultrafilter.of F, (Ultrafilter.of_le F).trans inf_le_left⟩,
    Ultrafilter.of_le F (Filter.mem_inf_of_right (Filter.mem_principal_self A))⟩

private theorem infinite_of_mem_free {u : BetaNatRemainder} {A : Set ℕ} (hA : A ∈ u.val) :
    A.Infinite := fun hfin => by
  have hcf : Aᶜ ∈ Filter.cofinite := by rw [Filter.mem_cofinite, compl_compl]; exact hfin
  exact Ultrafilter.compl_mem_iff_notMem.mp (u.property hcf) hA

private theorem hasGoodPiBase_betaNatRemainder : HasGoodPiBase BetaNatRemainder := by
  classical
  have : CompactSpace BetaNatRemainder := betaNatRemainder_compact
  let clop : Set ℕ → Set BetaNatRemainder := fun A => {u | A ∈ u.val}
  have hclop_open : ∀ A : Set ℕ, IsOpen (clop A) := fun A =>
    (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal
  have hclop_closed : ∀ A : Set ℕ, IsClosed (clop A) := fun A =>
    (ultrafilter_isClosed_basic A).preimage continuous_subtypeVal
  have hclop_ne : ∀ {A : Set ℕ}, A.Infinite → (clop A).Nonempty := fun hA =>
    exists_free_ultrafilter_mem hA
  have hclop_nhds : ∀ {u : BetaNatRemainder} {U : Set BetaNatRemainder},
      IsOpen U → u ∈ U → ∃ A : Set ℕ, A ∈ u.val ∧ clop A ⊆ U := by
    intro u U hUo huU
    rw [isOpen_induced_iff] at hUo
    obtain ⟨W, hWo, hWpre⟩ := hUo
    have huW : u.val ∈ W := by rw [← hWpre] at huU; exact huU
    obtain ⟨B, ⟨A, rfl⟩, huB, hBW⟩ :=
      (ultrafilterBasis_is_basis (α := ℕ)).exists_subset_of_mem_open huW hWo
    exact ⟨A, huB, fun v hv => by rw [← hWpre]; exact hBW hv⟩
  refine ⟨⟨Set.range (fun A : {A : Set ℕ // A.Infinite} => clop A.val), ?_, ?_, ?_⟩, ?_, ?_⟩
  · calc #(Set.range (fun A : {A : Set ℕ // A.Infinite} => clop A.val))
        ≤ #{A : Set ℕ // A.Infinite} := Cardinal.mk_range_le
      _ ≤ #(Set ℕ) := Cardinal.mk_subtype_le _
      _ = 𝔠 := by simp [Cardinal.mk_set, Cardinal.two_power_aleph0]
  · rintro _ ⟨A, rfl⟩; exact ⟨hclop_open A.val, hclop_ne A.property⟩
  · intro V hVo ⟨u, huV⟩
    obtain ⟨A, hAu, hAV⟩ := hclop_nhds hVo huV
    exact ⟨clop A, ⟨⟨A, infinite_of_mem_free hAu⟩, rfl⟩, hAV⟩
  · intro U hUo ⟨u, huU⟩
    obtain ⟨A, hAu, hAU⟩ := hclop_nhds hUo huU
    have hAinf : A.Infinite := infinite_of_mem_free hAu
    let e : ℕ → ℕ := Nat.nth (· ∈ A)
    have he_mono : StrictMono e := Nat.nth_strictMono hAinf
    have he_mem : ∀ k, e k ∈ A := fun k => Nat.nth_mem_of_infinite hAinf k
    let A₁ : Set ℕ := Set.range fun k : ℕ => e (2 * k)
    let A₂ : Set ℕ := Set.range fun k : ℕ => e (2 * k + 1)
    have hA₁inf : A₁.Infinite := Set.infinite_range_of_injective
      (he_mono.injective.comp fun a b h => by omega)
    have hA₂inf : A₂.Infinite := Set.infinite_range_of_injective
      (he_mono.injective.comp fun a b h => by omega)
    refine ⟨clop A₁, clop A₂, hclop_open A₁, hclop_open A₂, hclop_ne hA₁inf, hclop_ne hA₂inf,
      ?_, ?_, ?_⟩
    · refine Set.disjoint_left.mpr fun v hv1 hv2 => ?_
      have hempty : (A₁ ∩ A₂) = ∅ := by
        ext n; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        rintro ⟨k₁, rfl⟩ ⟨k₂, hk⟩
        have := he_mono.injective hk; omega
      exact Ultrafilter.empty_notMem (hempty ▸ Filter.inter_mem hv1 hv2)
    · rw [(hclop_closed A₁).closure_eq]
      exact fun v hv => hAU (Filter.mem_of_superset hv (by rintro _ ⟨k, rfl⟩; exact he_mem _))
    · rw [(hclop_closed A₂).closure_eq]
      exact fun v hv => hAU (Filter.mem_of_superset hv (by rintro _ ⟨k, rfl⟩; exact he_mem _))
  · intro U hU hUcl
    obtain ⟨p, hp⟩ := compact_inter_nonempty_of_closure_chain U (fun n => (hU n).2) hUcl
    have hpick : ∀ n : ℕ, ∃ A : Set ℕ, A ∈ p.val ∧ clop A ⊆ U n := fun n =>
      hclop_nhds (hU n).1 (mem_iInter.mp hp n)
    choose A hAp hAU using hpick
    have hfin_inf : ∀ k : ℕ, (⋂ j ∈ Finset.range (k + 1), A j).Infinite := fun k => by
      have hmem : (⋂ j ∈ Finset.range (k + 1), A j) ∈ p.val :=
        (Filter.biInter_finset_mem (Finset.range (k + 1))).mpr fun j _ => hAp j
      exact infinite_of_mem_free hmem
    have hstep : ∀ k m : ℕ, ∃ d : ℕ, m ≤ d ∧ d ∈ ⋂ j ∈ Finset.range (k + 1), A j := fun k m => by
      obtain ⟨d, hd, hdm⟩ := (hfin_inf k).exists_gt m
      exact ⟨d, hdm.le, hd⟩
    let d : ℕ → ℕ := Nat.rec (Classical.choose (hstep 0 0)) fun k prev =>
      Classical.choose (hstep (k + 1) (prev + 1))
    have hd_mono : StrictMono d := strictMono_nat_of_lt_succ fun k =>
      Nat.succ_le_iff.mp (Classical.choose_spec (hstep (k + 1) (d k + 1))).1
    have hd_mem : ∀ k : ℕ, d k ∈ ⋂ j ∈ Finset.range (k + 1), A j := fun k => by
      cases k with
      | zero => exact (Classical.choose_spec (hstep 0 0)).2
      | succ k => exact (Classical.choose_spec (hstep (k + 1) (d k + 1))).2
    let D : Set ℕ := Set.range d
    have hDinf : D.Infinite := Set.infinite_range_of_injective hd_mono.injective
    refine ⟨clop D, hclop_open D, hclop_ne hDinf, fun n q hqD => hAU n ?_⟩
    have hdiff : (D \ A n).Finite := by
      have hsub : D \ A n ⊆ (Finset.range n).image d := by
        rintro _ ⟨⟨k, rfl⟩, hnot⟩
        by_cases hkn : k < n
        · exact Finset.mem_coe.mpr (Finset.mem_image_of_mem d (Finset.mem_range.mpr hkn))
        · exact (hnot (mem_iInter₂.mp (hd_mem k) n (Finset.mem_range.mpr (by omega)))).elim
      exact ((Finset.range n).image d).finite_toSet.subset hsub
    have hcof : (D \ A n)ᶜ ∈ q.val :=
      q.property (by rw [Filter.mem_cofinite, compl_compl]; exact hdiff)
    exact Filter.mem_of_superset (Filter.inter_mem hqD hcof) fun k ⟨hkD, hkc⟩ => by
      by_contra hkA; exact hkc ⟨hkD, hkA⟩

/-! ### `ℝ*` (`StoneCech ℝ \ range stoneCechUnit`) properties -/

private abbrev RStar : Type :=
  {p : StoneCech ℝ // p ∉ range (stoneCechUnit : ℝ → StoneCech ℝ)}

private noncomputable def tentFun (a r t : ℝ) : ℝ := max 0 (1 - |t - a| / r)

private theorem tentFun_continuous (a r : ℝ) : Continuous (tentFun a r) :=
  continuous_const.max
    (continuous_const.sub (((continuous_id.sub continuous_const).abs).div_const r))

private theorem tentFun_nonneg (a r t : ℝ) : 0 ≤ tentFun a r t := le_max_left _ _

private theorem tentFun_le_one {a r : ℝ} (hr : 0 < r) (t : ℝ) : tentFun a r t ≤ 1 := by
  refine max_le zero_le_one ?_
  have : 0 ≤ |t - a| / r := div_nonneg (abs_nonneg _) hr.le
  linarith

private theorem tentFun_self (a r : ℝ) : tentFun a r a = 1 := by
  simp [tentFun]

private theorem tentFun_eq_zero_of_ge {a r t : ℝ} (hr : 0 < r) (h : r ≤ |t - a|) :
    tentFun a r t = 0 := by
  refine max_eq_left ?_
  have h1 : 1 ≤ |t - a| / r := (one_le_div hr).mpr h
  linarith

/-- Build a continuous `h : ℝ → unitInterval` with `h (x n) = 1` and `h t = 0` outside
`⋃ n, (x n - ε n, x n + ε n)`, whenever `|x n| ≥ n + 1`, `|x m - x n| ≥ 1` (`m ≠ n`), and
`0 < ε n ≤ 1 / 4`. -/
private theorem exists_disjoint_tent_map (x ε : ℕ → ℝ)
    (hx_grow : ∀ n : ℕ, (n : ℝ) + 1 ≤ |x n|)
    (hx_sep : ∀ m n : ℕ, m ≠ n → 1 ≤ |x m - x n|)
    (hε : ∀ n : ℕ, 0 < ε n ∧ ε n ≤ 1 / 4) :
    ∃ h : C(ℝ, unitInterval),
      (∀ n : ℕ, (h (x n) : ℝ) = 1) ∧
      (∀ t : ℝ, 0 < (h t : ℝ) → ∃ n : ℕ, |t - x n| < ε n) := by
  let hVal : ℝ → ℝ := fun t => ∑ n ∈ Finset.range (Nat.ceil |t| + 2), tentFun (x n) (ε n) t
  have hzero_large : ∀ (t : ℝ) (n : ℕ), |t| + 1 ≤ (n : ℝ) → tentFun (x n) (ε n) t = 0 := by
    intro t n hn
    apply tentFun_eq_zero_of_ge (hε n).1
    have htri : |x n| - |t| ≤ |t - x n| := by
      have := abs_sub_abs_le_abs_sub (x n) t
      rw [abs_sub_comm] at this
      exact this
    have h1 := hx_grow n
    have h2 := (hε n).2
    linarith
  have hVal_eq_sum : ∀ (t : ℝ) (N : ℕ), |t| + 1 ≤ (N : ℝ) →
      hVal t = ∑ n ∈ Finset.range N, tentFun (x n) (ε n) t := by
    intro t N hN
    let M := Nat.ceil |t| + 2
    have hM : |t| + 1 ≤ (M : ℝ) := by
      have : |t| ≤ (Nat.ceil |t| : ℝ) := Nat.le_ceil |t|
      push_cast [M]; linarith
    have hsum_eq : ∀ K L : ℕ, K ≤ L → |t| + 1 ≤ (K : ℝ) →
        ∑ n ∈ Finset.range K, tentFun (x n) (ε n) t =
        ∑ n ∈ Finset.range L, tentFun (x n) (ε n) t := fun K L hKL hK => by
      refine Finset.sum_subset (Finset.range_mono hKL) fun n _ hnK => ?_
      rw [Finset.mem_range, not_lt] at hnK
      exact hzero_large t n (hK.trans (Nat.cast_le.mpr hnK))
    have h1 := hsum_eq M (max M N) (le_max_left M N) hM
    have h2 := hsum_eq N (max M N) (le_max_right M N) hN
    exact h1.trans h2.symm
  have hVal_cont : Continuous hVal := by
    rw [continuous_iff_continuousAt]
    intro t₀
    let N := Nat.ceil |t₀| + 3
    have hev : hVal =ᶠ[𝓝 t₀] fun t => ∑ n ∈ Finset.range N, tentFun (x n) (ε n) t := by
      filter_upwards [Metric.ball_mem_nhds t₀ zero_lt_one] with t ht
      rw [Metric.mem_ball, Real.dist_eq] at ht
      apply hVal_eq_sum t N
      have hceil : |t₀| ≤ (Nat.ceil |t₀| : ℝ) := Nat.le_ceil |t₀|
      have htri : |t| - |t₀| ≤ |t - t₀| := abs_sub_abs_le_abs_sub t t₀
      push_cast [N]; linarith
    have hsum_cont : Continuous (fun t => ∑ n ∈ Finset.range N, tentFun (x n) (ε n) t) := by
      induction N with
      | zero => simpa using (continuous_const : Continuous fun _ : ℝ => (0 : ℝ))
      | succ k ih =>
        have hfun : (fun t => ∑ n ∈ Finset.range (k + 1), tentFun (x n) (ε n) t) =
            fun t => (∑ n ∈ Finset.range k, tentFun (x n) (ε n) t) + tentFun (x k) (ε k) t :=
          funext fun t => Finset.sum_range_succ _ k
        rw [hfun]
        exact ih.add (tentFun_continuous (x k) (ε k))
    exact hsum_cont.continuousAt.congr hev.symm
  have hat_most_one : ∀ (t : ℝ) (m n : ℕ),
      tentFun (x m) (ε m) t ≠ 0 → tentFun (x n) (ε n) t ≠ 0 → m = n := by
    intro t m n hm hn
    by_contra hne
    have hltm : |t - x m| < ε m := by
      by_contra hge; push Not at hge; exact hm (tentFun_eq_zero_of_ge (hε m).1 hge)
    have hltn : |t - x n| < ε n := by
      by_contra hge; push Not at hge; exact hn (tentFun_eq_zero_of_ge (hε n).1 hge)
    have hsep := hx_sep m n hne
    have htri : |x m - x n| ≤ |t - x m| + |t - x n| := by
      have : x m - x n = (t - x n) - (t - x m) := by ring
      rw [this]
      calc |(t - x n) - (t - x m)| ≤ |t - x n| + |t - x m| := abs_sub _ _
        _ = |t - x m| + |t - x n| := add_comm _ _
    have h1 := (hε m).2; have h2 := (hε n).2
    linarith
  have hVal_bounds : ∀ t : ℝ, hVal t ∈ unitInterval := fun t => by
    constructor
    · exact Finset.sum_nonneg fun n _ => tentFun_nonneg (x n) (ε n) t
    · by_cases hex : ∃ n ∈ Finset.range (Nat.ceil |t| + 2), tentFun (x n) (ε n) t ≠ 0
      · obtain ⟨n₀, hn₀, hne⟩ := hex
        have hsum : hVal t = tentFun (x n₀) (ε n₀) t := by
          dsimp only [hVal]
          rw [Finset.sum_eq_single n₀]
          · intro m _ hm; by_contra h'; exact hm (hat_most_one t m n₀ h' hne)
          · intro hnot; exact (hnot hn₀).elim
        rw [hsum]; exact tentFun_le_one (hε n₀).1 t
      · push Not at hex
        have hsum : hVal t = 0 := Finset.sum_eq_zero hex
        rw [hsum]; exact zero_le_one
  refine ⟨⟨fun t => ⟨hVal t, hVal_bounds t⟩, hVal_cont.subtype_mk hVal_bounds⟩, ?_, ?_⟩
  · intro n
    have hN : |x n| + 1 ≤ ((Nat.ceil |x n| + n + 2 : ℕ) : ℝ) := by
      have : |x n| ≤ (Nat.ceil |x n| : ℝ) := Nat.le_ceil |x n|
      push_cast; linarith
    change hVal (x n) = 1
    rw [hVal_eq_sum (x n) (Nat.ceil |x n| + n + 2) hN]
    rw [Finset.sum_eq_single n]
    · exact tentFun_self (x n) (ε n)
    · intro m _ hm
      by_contra h'
      exact hm (hat_most_one (x n) m n h' (by rw [tentFun_self (x n) (ε n)]; norm_num))
    · intro hnot; exact (hnot (Finset.mem_range.mpr (by omega))).elim
  · intro t ht
    by_contra hall; push Not at hall
    have hzero : hVal t = 0 := Finset.sum_eq_zero fun n _ => tentFun_eq_zero_of_ge (hε n).1 (hall n)
    change 0 < hVal t at ht
    linarith

private theorem rStar_compact : CompactSpace RStar := by
  have hopen : IsOpen (range (stoneCechUnit : ℝ → StoneCech ℝ)) := by
    rw [isOpen_iff_forall_mem_open]
    rintro _ ⟨x, rfl⟩
    let g : ℝ → unitInterval := fun t =>
      ⟨tentFun x 1 t, tentFun_nonneg x 1 t, tentFun_le_one zero_lt_one t⟩
    have hg_cont : Continuous g := (tentFun_continuous x 1).subtype_mk _
    let G : StoneCech ℝ → unitInterval := stoneCechExtend hg_cont
    have hGc : Continuous G := continuous_stoneCechExtend hg_cont
    let O : Set (StoneCech ℝ) := {p | (1 / 2 : ℝ) < (G p : ℝ)}
    have hOo : IsOpen O := isOpen_lt continuous_const (continuous_subtypeVal.comp hGc)
    have hxO : stoneCechUnit x ∈ O := by
      change (1 / 2 : ℝ) < (G (stoneCechUnit x) : ℝ)
      have hGx : G (stoneCechUnit x) = g x := stoneCechExtend_stoneCechUnit hg_cont x
      rw [hGx]; change (1 / 2 : ℝ) < tentFun x 1 x
      rw [tentFun_self x 1]; norm_num
    refine ⟨O, fun p hpO => ?_, hOo, hxO⟩
    have hKcl : IsClosed (stoneCechUnit '' Icc (x - 1) (x + 1)) :=
      (isCompact_Icc.image continuous_stoneCechUnit).isClosed
    have hpK : p ∈ stoneCechUnit '' Icc (x - 1) (x + 1) := by
      by_contra hnot
      have hVopen : IsOpen (O ∩ (stoneCechUnit '' Icc (x - 1) (x + 1))ᶜ) :=
        hOo.inter hKcl.isOpen_compl
      obtain ⟨t, ht⟩ := denseRange_stoneCechUnit.exists_mem_open hVopen ⟨p, hpO, hnot⟩
      have hgt : (1 / 2 : ℝ) < tentFun x 1 t := by
        have h1 : (1 / 2 : ℝ) < (G (stoneCechUnit t) : ℝ) := ht.1
        simpa [G, g] using h1
      have hlt1 : |t - x| < 1 := by
        by_contra hge; push Not at hge
        have h0 := tentFun_eq_zero_of_ge zero_lt_one hge
        linarith
      have htI : t ∈ Icc (x - 1) (x + 1) := by
        rw [abs_lt] at hlt1; exact ⟨by linarith, by linarith⟩
      exact ht.2 ⟨t, htI, rfl⟩
    obtain ⟨t, _, rfl⟩ := hpK
    exact ⟨t, rfl⟩
  exact isCompact_iff_compactSpace.mp hopen.isClosed_compl.isCompact

private theorem rStar_open_unbounded {W : Set (StoneCech ℝ)} (hWo : IsOpen W)
    (hWne : (W ∩ (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ).Nonempty) (M : ℝ) :
    ∃ x : ℝ, M ≤ |x| ∧ stoneCechUnit x ∈ W := by
  by_contra hall; push Not at hall
  obtain ⟨p, hpW, hpR⟩ := hWne
  let R := max M 0
  have hKcl : IsClosed (stoneCechUnit '' Icc (-R) R) :=
    (isCompact_Icc.image continuous_stoneCechUnit).isClosed
  have hpnot : p ∉ stoneCechUnit '' Icc (-R) R := by
    rintro ⟨t, _, rfl⟩; exact hpR ⟨t, rfl⟩
  obtain ⟨t, htW, htnot⟩ := denseRange_stoneCechUnit.exists_mem_open
    (hWo.inter hKcl.isOpen_compl) ⟨p, hpW, hpnot⟩
  have hlt : |t| < M := by
    by_contra hge
    exact hall t (not_lt.mp hge) htW
  have htI : t ∈ Icc (-R) R := by
    have hltR : |t| ≤ R := hlt.le.trans (le_max_left M 0)
    rw [abs_le] at hltR; exact hltR
  exact htnot ⟨t, htI, rfl⟩

private theorem rStar_piBase :
    ∃ PB : Set (Set RStar), #PB ≤ (𝔠 : Cardinal.{0}) ∧
      (∀ U ∈ PB, IsOpen U ∧ U.Nonempty) ∧
      (∀ V : Set RStar, IsOpen V → V.Nonempty → ∃ U ∈ PB, U ⊆ V) := by
  classical
  let bas (g : C(ℝ, unitInterval)) : Set RStar :=
    {p : RStar | (1 / 2 : ℝ) < ((stoneCechExtend g.continuous p.val : unitInterval) : ℝ)}
  have hbas_open : ∀ g, IsOpen (bas g) := fun g =>
    (isOpen_lt continuous_const
      (continuous_subtypeVal.comp (continuous_stoneCechExtend g.continuous))).preimage
      continuous_subtypeVal
  have hbas_card : #(C(ℝ, unitInterval)) ≤ (𝔠 : Cardinal.{0}) := by
    let restr : C(ℝ, unitInterval) → (ℚ → unitInterval) := fun g q => g (q : ℝ)
    have hinj : Injective restr := fun g₁ g₂ h => by
      ext t
      have heq : (g₁ : ℝ → unitInterval) = g₂ :=
        Rat.denseRange_cast.equalizer g₁.continuous g₂.continuous (funext fun q => congrFun h q)
      exact congrArg Subtype.val (congrFun heq t)
    have hunit : #(unitInterval) ≤ (𝔠 : Cardinal.{0}) :=
      (Cardinal.mk_subtype_le _).trans Cardinal.mk_real.le
    have hrat : #ℚ ≤ ℵ₀ := Cardinal.mk_le_aleph0
    calc #(C(ℝ, unitInterval)) ≤ #(ℚ → unitInterval) := Cardinal.mk_le_of_injective hinj
      _ = #(unitInterval) ^ #ℚ := by simp [Cardinal.prod_const]
      _ ≤ (𝔠 : Cardinal.{0}) ^ #ℚ := Cardinal.power_le_power_right hunit
      _ ≤ (𝔠 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) :=
          Cardinal.power_le_power_left
            (Cardinal.aleph0_pos.trans_le Cardinal.aleph0_le_continuum).ne' hrat
      _ = 𝔠 := by
          rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]
  let PB : Set (Set RStar) := {U | U.Nonempty ∧ ∃ g : C(ℝ, unitInterval), U = bas g}
  refine ⟨PB, ?_, ?_, ?_⟩
  · have hsub : PB ⊆ Set.range bas := fun _ ⟨_, g, hg⟩ => ⟨g, hg.symm⟩
    exact (Cardinal.mk_le_mk_of_subset hsub).trans (Cardinal.mk_range_le.trans hbas_card)
  · rintro _ ⟨hne, g, rfl⟩; exact ⟨hbas_open g, hne⟩
  · intro V hVo ⟨p, hpV⟩
    rw [isOpen_induced_iff] at hVo
    obtain ⟨W, hWo, hWpre⟩ := hVo
    have hpW : p.val ∈ W := by rw [← hWpre] at hpV; exact hpV
    obtain ⟨F, hF0, hF1, hFrng⟩ := exists_continuous_zero_one_of_isClosed
      hWo.isClosed_compl isClosed_singleton (Set.disjoint_singleton_right.mpr (not_not.mpr hpW))
    let g : C(ℝ, unitInterval) :=
      ⟨fun t => ⟨F (stoneCechUnit t), hFrng _⟩,
        (F.continuous.comp continuous_stoneCechUnit).subtype_mk _⟩
    have hFext : ∀ q : StoneCech ℝ,
        ((stoneCechExtend g.continuous q : unitInterval) : ℝ) = F q := fun q => by
      have heq : (fun q => ((stoneCechExtend g.continuous q : unitInterval) : ℝ)) = F :=
        stoneCech_hom_ext (continuous_subtypeVal.comp (continuous_stoneCechExtend g.continuous))
          F.continuous (funext fun t => by simp [g])
      exact congrFun heq q
    have hpbas : p ∈ bas g := by
      change (1 / 2 : ℝ) < ((stoneCechExtend g.continuous p.val : unitInterval) : ℝ)
      rw [hFext p.val, hF1 (mem_singleton p.val)]; norm_num
    refine ⟨bas g, ⟨⟨p, hpbas⟩, g, rfl⟩, fun q hq => ?_⟩
    rw [← hWpre]
    by_contra hnot
    have h0 : F q.val = 0 := hF0 hnot
    change (1 / 2 : ℝ) < ((stoneCechExtend g.continuous q.val : unitInterval) : ℝ) at hq
    rw [hFext q.val, h0] at hq
    linarith

private theorem rStar_tent_set (x ε : ℕ → ℝ)
    (hx_grow : ∀ n : ℕ, (n : ℝ) + 1 ≤ |x n|)
    (hε : ∀ n : ℕ, 0 < ε n ∧ ε n ≤ 1 / 4)
    (h : C(ℝ, unitInterval))
    (hh1 : ∀ n : ℕ, (h (x n) : ℝ) = 1)
    (hh0 : ∀ t : ℝ, 0 < (h t : ℝ) → ∃ n : ℕ, |t - x n| < ε n) :
    let G : Set RStar :=
      {p | (1 / 2 : ℝ) < ((stoneCechExtend h.continuous p.val : unitInterval) : ℝ)}
    IsOpen G ∧ G.Nonempty ∧
      ∀ W : Set (StoneCech ℝ),
        (∃ N : ℕ, ∀ n ≥ N, ∀ t : ℝ, |t - x n| < ε n → stoneCechUnit t ∈ W) →
        closure G ⊆ ((↑) : RStar → StoneCech ℝ) ⁻¹' (closure W) := by
  let H : StoneCech ℝ → unitInterval := stoneCechExtend h.continuous
  have hHc : Continuous H := continuous_stoneCechExtend h.continuous
  let G : Set RStar := {p | (1 / 2 : ℝ) < (H p.val : ℝ)}
  have hGo : IsOpen G :=
    (isOpen_lt continuous_const (continuous_subtypeVal.comp hHc)).preimage continuous_subtypeVal
  have hGne : G.Nonempty := by
    have : (Filter.map (stoneCechUnit ∘ x) atTop).NeBot := Filter.map_neBot
    obtain ⟨p, _, hp⟩ := isCompact_univ.exists_clusterPt
      (f := Filter.map (stoneCechUnit ∘ x) atTop)
      (Filter.le_principal_iff.mpr Filter.univ_mem)
    have hpR : p ∉ range (stoneCechUnit : ℝ → StoneCech ℝ) := by
      rintro ⟨t₀, rfl⟩
      let g : ℝ → unitInterval := fun t =>
        ⟨tentFun t₀ 1 t, tentFun_nonneg t₀ 1 t, tentFun_le_one zero_lt_one t⟩
      have hg_cont : Continuous g := (tentFun_continuous t₀ 1).subtype_mk _
      let Gt : StoneCech ℝ → unitInterval := stoneCechExtend hg_cont
      have hgt : Continuous Gt := continuous_stoneCechExtend hg_cont
      let O : Set (StoneCech ℝ) := {q | (1 / 2 : ℝ) < (Gt q : ℝ)}
      have hOo : IsOpen O := isOpen_lt continuous_const (continuous_subtypeVal.comp hgt)
      have ht₀O : stoneCechUnit t₀ ∈ O := by
        change (1 / 2 : ℝ) < (Gt (stoneCechUnit t₀) : ℝ)
        have h1 : Gt (stoneCechUnit t₀) = g t₀ := stoneCechExtend_stoneCechUnit hg_cont t₀
        rw [h1]; change (1 / 2 : ℝ) < tentFun t₀ 1 t₀
        rw [tentFun_self t₀ 1]; norm_num
      rw [clusterPt_iff_nonempty] at hp
      have hev : {n : ℕ | |t₀| + 2 ≤ (n : ℝ)} ∈ (atTop : Filter ℕ) :=
        Filter.eventually_atTop.mpr ⟨Nat.ceil (|t₀| + 2), fun n hn =>
          (Nat.le_ceil _).trans (Nat.cast_le.mpr hn)⟩
      obtain ⟨q, hqO, n, hn, rfl⟩ := hp (hOo.mem_nhds ht₀O) (Filter.image_mem_map hev)
      have h1 : Gt (stoneCechUnit (x n)) = g (x n) := stoneCechExtend_stoneCechUnit hg_cont (x n)
      change (1 / 2 : ℝ) < (Gt (stoneCechUnit (x n)) : ℝ) at hqO
      rw [h1] at hqO
      have hge : 1 ≤ |x n - t₀| := by
        have htri : |x n| - |t₀| ≤ |x n - t₀| := abs_sub_abs_le_abs_sub (x n) t₀
        have h1 := hx_grow n
        have h2 : |t₀| + 2 ≤ (n : ℝ) := hn
        linarith
      have h0 := tentFun_eq_zero_of_ge zero_lt_one hge
      change (1 / 2 : ℝ) < tentFun t₀ 1 (x n) at hqO
      linarith
    have hHp : (H p : ℝ) = 1 := by
      have hcont : Continuous (fun q : StoneCech ℝ => (H q : ℝ)) :=
        continuous_subtypeVal.comp hHc
      have hcl :
          ClusterPt (H p : ℝ) (Filter.map (fun n => (H (stoneCechUnit (x n)) : ℝ)) atTop) := by
        have := hp.map hcont.continuousAt tendsto_map
        simpa [Filter.map_map, Function.comp_def] using this
      have hconst : (fun n => (H (stoneCechUnit (x n)) : ℝ)) = fun _ => 1 := funext fun n => by
        have h1 : H (stoneCechUnit (x n)) = h (x n) := stoneCechExtend_stoneCechUnit h.continuous _
        rw [h1]; exact hh1 n
      rw [hconst, Filter.map_const] at hcl
      exact eq_of_nhds_neBot (hcl.mono (pure_le_nhds 1))
    exact ⟨⟨p, hpR⟩, by change (1 / 2 : ℝ) < (H p : ℝ); rw [hHp]; norm_num⟩
  refine ⟨hGo, hGne, fun W ⟨N, hN⟩ p hpcl => ?_⟩
  have hHp_ge : (1 / 2 : ℝ) ≤ (H p.val : ℝ) := by
    have hcl_le : IsClosed {q : RStar | (1 / 2 : ℝ) ≤ (H q.val : ℝ)} :=
      isClosed_le continuous_const (continuous_subtypeVal.comp (hHc.comp continuous_subtypeVal))
    exact hcl_le.closure_subset_iff.mpr
      (fun q hq => le_of_lt (show (1 / 2 : ℝ) < (H q.val : ℝ) from hq)) hpcl
  change p.val ∈ closure W
  rw [mem_closure_iff]
  intro O hOo hpO
  let B : ℝ := ∑ n ∈ Finset.range N, (|x n| + 1)
  have hKcl : IsClosed (stoneCechUnit '' Icc (-B) B) :=
    (isCompact_Icc.image continuous_stoneCechUnit).isClosed
  have hpK : p.val ∉ stoneCechUnit '' Icc (-B) B := by
    rintro ⟨t, _, ht⟩; exact p.property ⟨t, ht⟩
  let O' : Set (StoneCech ℝ) :=
    O ∩ {q | (1 / 4 : ℝ) < (H q : ℝ)} ∩ (stoneCechUnit '' Icc (-B) B)ᶜ
  have hO'o : IsOpen O' :=
    (hOo.inter (isOpen_lt continuous_const (continuous_subtypeVal.comp hHc))).inter
      hKcl.isOpen_compl
  have hpO' : p.val ∈ O' := ⟨⟨hpO, show (1 / 4 : ℝ) < (H p.val : ℝ) by linarith⟩, hpK⟩
  obtain ⟨t, ⟨htO, htH⟩, htK⟩ := denseRange_stoneCechUnit.exists_mem_open hO'o ⟨p.val, hpO'⟩
  have hpos : 0 < (h t : ℝ) := by
    have h1 : H (stoneCechUnit t) = h t := stoneCechExtend_stoneCechUnit h.continuous t
    change (1 / 4 : ℝ) < (H (stoneCechUnit t) : ℝ) at htH
    rw [h1] at htH; linarith
  obtain ⟨n, htn⟩ := hh0 t hpos
  have hnN : N ≤ n := by
    by_contra hlt; push Not at hlt
    have htB : |t| ≤ B := by
      have hle_sum : |x n| + 1 ≤ B := Finset.single_le_sum (f := fun k => |x k| + 1)
        (fun k _ => by positivity) (Finset.mem_range.mpr hlt)
      have htri : |t| - |x n| ≤ |t - x n| := abs_sub_abs_le_abs_sub t (x n)
      have hεn := (hε n).2
      linarith
    exact htK ⟨t, abs_le.mp htB, rfl⟩
  exact ⟨stoneCechUnit t, htO, hN n hnN t htn⟩

private theorem rStar_no_isolated (U : Set RStar) (hUo : IsOpen U) (hUne : U.Nonempty) :
    ∃ V₁ V₂ : Set RStar, IsOpen V₁ ∧ IsOpen V₂ ∧ V₁.Nonempty ∧ V₂.Nonempty ∧
      Disjoint V₁ V₂ ∧ closure V₁ ⊆ U ∧ closure V₂ ⊆ U := by
  classical
  obtain ⟨p, hpU⟩ := hUne
  rw [isOpen_induced_iff] at hUo
  obtain ⟨W, hWo, hWpre⟩ := hUo
  have hpW : p.val ∈ W := by rw [← hWpre] at hpU; exact hpU
  obtain ⟨C, ⟨hCnhds, hCcl⟩, hCW⟩ := (closed_nhds_basis p.val).mem_iff.mp (hWo.mem_nhds hpW)
  let W₀ := interior C
  have hW₀o : IsOpen W₀ := isOpen_interior
  have hpW₀ : p.val ∈ W₀ := mem_interior_iff_mem_nhds.mpr hCnhds
  have hW₀cl : closure W₀ ⊆ W := (hCcl.closure_subset_iff.mpr interior_subset).trans hCW
  have hpick : ∀ m : ℝ, ∃ x : ℝ, ∃ ε : ℝ, m ≤ |x| ∧ 0 < ε ∧ ε ≤ 1 / 4 ∧
      ∀ t : ℝ, |t - x| < ε → stoneCechUnit t ∈ W₀ := fun m => by
    obtain ⟨x, hxm, hxW₀⟩ := rStar_open_unbounded hW₀o ⟨p.val, hpW₀, p.property⟩ m
    have hpre_o : IsOpen (stoneCechUnit ⁻¹' W₀) := hW₀o.preimage continuous_stoneCechUnit
    obtain ⟨r, hrpos, hrsub⟩ := Metric.isOpen_iff.mp hpre_o x hxW₀
    refine ⟨x, min (r / 2) (1 / 4), hxm, lt_min (half_pos hrpos) (by norm_num), min_le_right _ _,
      fun t ht => hrsub ?_⟩
    rw [Metric.mem_ball, Real.dist_eq]
    exact lt_of_lt_of_le ht ((min_le_left _ _).trans (by linarith))
  let seq : ℕ → ℝ × ℝ := Nat.rec
    (let x0 := Classical.choose (hpick 1)
     let ε0 := Classical.choose (Classical.choose_spec (hpick 1))
     (x0, ε0))
    (fun k prev =>
     let m := max ((k : ℝ) + 2) (|prev.1| + 2)
     let xk := Classical.choose (hpick m)
     let εk := Classical.choose (Classical.choose_spec (hpick m))
     (xk, εk))
  have hseq_ok : ∀ n : ℕ, (n : ℝ) + 1 ≤ |(seq n).1| ∧ 0 < (seq n).2 ∧ (seq n).2 ≤ 1 / 4 ∧
      (∀ t : ℝ, |t - (seq n).1| < (seq n).2 → stoneCechUnit t ∈ W₀) := by
    intro n; cases n with
    | zero =>
      have hsp := Classical.choose_spec (Classical.choose_spec (hpick 1))
      simpa [seq] using hsp
    | succ k =>
      have hsp := Classical.choose_spec (Classical.choose_spec
        (hpick (max ((k : ℝ) + 2) (|(seq k).1| + 2))))
      refine ⟨by have := (le_max_left ((k : ℝ) + 2) (|(seq k).1| + 2)).trans hsp.1
                 push_cast; linarith,
        hsp.2.1, hsp.2.2.1, hsp.2.2.2⟩
  have hseq_step : ∀ k : ℕ, |(seq k).1| + 2 ≤ |(seq (k + 1)).1| := fun k =>
    (le_max_right _ _).trans
      (Classical.choose_spec (Classical.choose_spec
        (hpick (max ((k : ℝ) + 2) (|(seq k).1| + 2))))).1
  have hseq_abs : ∀ m n : ℕ, m < n → |(seq m).1| + 2 ≤ |(seq n).1| := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ k ih =>
      rcases eq_or_lt_of_le (Nat.lt_succ_iff.mp hmn) with rfl | hlt
      · exact hseq_step m
      · linarith [ih hlt, hseq_step k]
  have hseq_sep : ∀ m n : ℕ, m ≠ n → 2 ≤ |(seq m).1 - (seq n).1| := fun m n hne => by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have := hseq_abs m n hlt
      have htri : |(seq n).1| - |(seq m).1| ≤ |(seq m).1 - (seq n).1| := by
        rw [abs_sub_comm]; exact abs_sub_abs_le_abs_sub _ _
      linarith
    · have := hseq_abs n m hgt
      have htri : |(seq m).1| - |(seq n).1| ≤ |(seq m).1 - (seq n).1| :=
        abs_sub_abs_le_abs_sub _ _
      linarith
  have hgrow₁ : ∀ k : ℕ, (k : ℝ) + 1 ≤ |(seq (2 * k)).1| := fun k => by
    have := (hseq_ok (2 * k)).1; push_cast at this ⊢; linarith
  have hgrow₂ : ∀ k : ℕ, (k : ℝ) + 1 ≤ |(seq (2 * k + 1)).1| := fun k => by
    have := (hseq_ok (2 * k + 1)).1; push_cast at this ⊢; linarith
  have hε₁ : ∀ k, 0 < (seq (2 * k)).2 ∧ (seq (2 * k)).2 ≤ 1 / 4 :=
    fun k => ⟨(hseq_ok (2 * k)).2.1, (hseq_ok (2 * k)).2.2.1⟩
  have hε₂ : ∀ k, 0 < (seq (2 * k + 1)).2 ∧ (seq (2 * k + 1)).2 ≤ 1 / 4 :=
    fun k => ⟨(hseq_ok (2 * k + 1)).2.1, (hseq_ok (2 * k + 1)).2.2.1⟩
  obtain ⟨h₁, hh₁1, hh₁0⟩ := exists_disjoint_tent_map (fun k => (seq (2 * k)).1)
    (fun k => (seq (2 * k)).2) hgrow₁
    (fun m n hne => by have := hseq_sep (2 * m) (2 * n) (by omega); linarith) hε₁
  obtain ⟨h₂, hh₂1, hh₂0⟩ := exists_disjoint_tent_map (fun k => (seq (2 * k + 1)).1)
    (fun k => (seq (2 * k + 1)).2) hgrow₂
    (fun m n hne => by have := hseq_sep (2 * m + 1) (2 * n + 1) (by omega); linarith) hε₂
  let H₁ : StoneCech ℝ → unitInterval := stoneCechExtend h₁.continuous
  let H₂ : StoneCech ℝ → unitInterval := stoneCechExtend h₂.continuous
  have hsum_le : ∀ q : StoneCech ℝ, (H₁ q : ℝ) + (H₂ q : ℝ) ≤ 1 := by
    have hcl : IsClosed {q : StoneCech ℝ | (H₁ q : ℝ) + (H₂ q : ℝ) ≤ 1} :=
      isClosed_le ((continuous_subtypeVal.comp (continuous_stoneCechExtend h₁.continuous)).add
        (continuous_subtypeVal.comp (continuous_stoneCechExtend h₂.continuous))) continuous_const
    have hsub : range (stoneCechUnit : ℝ → StoneCech ℝ) ⊆
        {q : StoneCech ℝ | (H₁ q : ℝ) + (H₂ q : ℝ) ≤ 1} := by
      rintro _ ⟨t, rfl⟩
      change (H₁ (stoneCechUnit t) : ℝ) + (H₂ (stoneCechUnit t) : ℝ) ≤ 1
      have h1e : H₁ (stoneCechUnit t) = h₁ t := stoneCechExtend_stoneCechUnit h₁.continuous t
      have h2e : H₂ (stoneCechUnit t) = h₂ t := stoneCechExtend_stoneCechUnit h₂.continuous t
      rw [h1e, h2e]
      by_cases h1 : 0 < (h₁ t : ℝ)
      · obtain ⟨k₁, hk₁⟩ := hh₁0 t h1
        have h2zero : (h₂ t : ℝ) = 0 := by
          by_contra h2ne
          have h2pos : 0 < (h₂ t : ℝ) := lt_of_le_of_ne (h₂ t).property.1 (Ne.symm h2ne)
          obtain ⟨k₂, hk₂⟩ := hh₂0 t h2pos
          have hsep := hseq_sep (2 * k₁) (2 * k₂ + 1) (by omega)
          have htri : |(seq (2 * k₁)).1 - (seq (2 * k₂ + 1)).1| ≤
              |t - (seq (2 * k₁)).1| + |t - (seq (2 * k₂ + 1)).1| := by
            have : (seq (2 * k₁)).1 - (seq (2 * k₂ + 1)).1 =
                (t - (seq (2 * k₂ + 1)).1) - (t - (seq (2 * k₁)).1) := by ring
            rw [this]
            calc |(t - (seq (2 * k₂ + 1)).1) - (t - (seq (2 * k₁)).1)|
                ≤ |t - (seq (2 * k₂ + 1)).1| + |t - (seq (2 * k₁)).1| := abs_sub _ _
              _ = |t - (seq (2 * k₁)).1| + |t - (seq (2 * k₂ + 1)).1| := add_comm _ _
          have ha := (hseq_ok (2 * k₁)).2.2.1; have hb := (hseq_ok (2 * k₂ + 1)).2.2.1
          linarith
        rw [h2zero, add_zero]; exact (h₁ t).property.2
      · have h1zero : (h₁ t : ℝ) = 0 := le_antisymm (not_lt.mp h1) (h₁ t).property.1
        rw [h1zero, zero_add]; exact (h₂ t).property.2
    exact fun q => hcl.closure_subset_iff.mpr hsub (denseRange_stoneCechUnit q)
  have hG₁ := rStar_tent_set _ _ hgrow₁ hε₁ h₁ hh₁1 hh₁0
  have hG₂ := rStar_tent_set _ _ hgrow₂ hε₂ h₂ hh₂1 hh₂0
  refine ⟨{p : RStar | (1 / 2 : ℝ) < (H₁ p.val : ℝ)},
    {p : RStar | (1 / 2 : ℝ) < (H₂ p.val : ℝ)}, hG₁.1, hG₂.1, hG₁.2.1, hG₂.2.1, ?_, ?_, ?_⟩
  · refine Set.disjoint_left.mpr fun q hq1 hq2 => ?_
    have h1 : (1 / 2 : ℝ) < (H₁ q.val : ℝ) := hq1
    have h2 : (1 / 2 : ℝ) < (H₂ q.val : ℝ) := hq2
    linarith [hsum_le q.val]
  · refine (hG₁.2.2 W₀ ⟨0, fun k _ t ht => (hseq_ok (2 * k)).2.2.2 t ht⟩).trans ?_
    rw [← hWpre]; exact preimage_mono hW₀cl
  · refine (hG₂.2.2 W₀ ⟨0, fun k _ t ht => (hseq_ok (2 * k + 1)).2.2.2 t ht⟩).trans ?_
    rw [← hWpre]; exact preimage_mono hW₀cl

private theorem rStar_omega_closed (U : ℕ → Set RStar)
    (hU : ∀ n, IsOpen (U n) ∧ (U n).Nonempty)
    (hUcl : ∀ n, closure (U (n + 1)) ⊆ U n) :
    ∃ V : Set RStar, IsOpen V ∧ V.Nonempty ∧ ∀ n, V ⊆ U n := by
  classical
  have : CompactSpace RStar := rStar_compact
  obtain ⟨p, hp⟩ := compact_inter_nonempty_of_closure_chain U (fun n => (hU n).2) hUcl
  have hopenW : ∀ n : ℕ, ∃ W : Set (StoneCech ℝ), IsOpen W ∧
      ((↑) : RStar → StoneCech ℝ) ⁻¹' W = U n := fun n => isOpen_induced_iff.mp (hU n).1
  choose W₀ hW₀o hW₀pre using hopenW
  have hpW₀ : ∀ n : ℕ, p.val ∈ W₀ n := fun n => by
    have := mem_iInter.mp hp n
    rw [← hW₀pre n] at this; exact this
  have hsh : ∀ O : Set (StoneCech ℝ), IsOpen O → p.val ∈ O →
      ∃ O' : Set (StoneCech ℝ), IsOpen O' ∧ p.val ∈ O' ∧ closure O' ⊆ O := fun O hOo hpO => by
    obtain ⟨C, ⟨hCnhds, hCcl⟩, hCO⟩ := (closed_nhds_basis p.val).mem_iff.mp (hOo.mem_nhds hpO)
    exact ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hCnhds,
      (hCcl.closure_subset_iff.mpr interior_subset).trans hCO⟩
  let W : ℕ → Set (StoneCech ℝ) := Nat.rec
    (Classical.choose (hsh (W₀ 0) (hW₀o 0) (hpW₀ 0)))
    (fun k prev =>
      if h : IsOpen prev ∧ p.val ∈ prev then
        Classical.choose (hsh (prev ∩ W₀ (k + 1)) (h.1.inter (hW₀o (k + 1))) ⟨h.2, hpW₀ (k + 1)⟩)
      else ∅)
  have hW_ok : ∀ n : ℕ, IsOpen (W n) ∧ p.val ∈ W n ∧ closure (W n) ⊆ W₀ n := by
    intro n; induction n with
    | zero => exact Classical.choose_spec (hsh (W₀ 0) (hW₀o 0) (hpW₀ 0))
    | succ k ih =>
      have h : IsOpen (W k) ∧ p.val ∈ W k := ⟨ih.1, ih.2.1⟩
      have heq : W (k + 1) =
          Classical.choose (hsh (W k ∩ W₀ (k + 1)) (h.1.inter (hW₀o (k + 1)))
            ⟨h.2, hpW₀ (k + 1)⟩) := dite_eq_left h
      have hsp := Classical.choose_spec
        (hsh (W k ∩ W₀ (k + 1)) (h.1.inter (hW₀o (k + 1))) ⟨h.2, hpW₀ (k + 1)⟩)
      rw [heq]
      exact ⟨hsp.1, hsp.2.1, hsp.2.2.trans inter_subset_right⟩
  have hW_anti : Antitone W := antitone_nat_of_succ_le fun k => by
    have h : IsOpen (W k) ∧ p.val ∈ W k := ⟨(hW_ok k).1, (hW_ok k).2.1⟩
    have heq : W (k + 1) =
        Classical.choose (hsh (W k ∩ W₀ (k + 1)) (h.1.inter (hW₀o (k + 1)))
          ⟨h.2, hpW₀ (k + 1)⟩) := dite_eq_left h
    have hsp := Classical.choose_spec
      (hsh (W k ∩ W₀ (k + 1)) (h.1.inter (hW₀o (k + 1))) ⟨h.2, hpW₀ (k + 1)⟩)
    rw [heq]
    exact subset_closure.trans (hsp.2.2.trans inter_subset_left)
  have hpick : ∀ (n : ℕ) (m : ℝ), ∃ x : ℝ, ∃ ε : ℝ, m ≤ |x| ∧ 0 < ε ∧ ε ≤ 1 / 4 ∧
      ∀ t : ℝ, |t - x| < ε → stoneCechUnit t ∈ W n := fun n m => by
    obtain ⟨x, hxm, hxW⟩ := rStar_open_unbounded (hW_ok n).1 ⟨p.val, (hW_ok n).2.1, p.property⟩ m
    have hpre_o : IsOpen (stoneCechUnit ⁻¹' W n) := (hW_ok n).1.preimage continuous_stoneCechUnit
    obtain ⟨r, hrpos, hrsub⟩ := Metric.isOpen_iff.mp hpre_o x hxW
    refine ⟨x, min (r / 2) (1 / 4), hxm, lt_min (half_pos hrpos) (by norm_num), min_le_right _ _,
      fun t ht => hrsub ?_⟩
    rw [Metric.mem_ball, Real.dist_eq]
    exact lt_of_lt_of_le ht ((min_le_left _ _).trans (by linarith))
  let seq : ℕ → ℝ × ℝ := Nat.rec
    (let x0 := Classical.choose (hpick 0 1)
     let ε0 := Classical.choose (Classical.choose_spec (hpick 0 1))
     (x0, ε0))
    (fun k prev =>
     let m := max ((k : ℝ) + 2) (|prev.1| + 2)
     let xk := Classical.choose (hpick (k + 1) m)
     let εk := Classical.choose (Classical.choose_spec (hpick (k + 1) m))
     (xk, εk))
  have hseq_ok : ∀ n : ℕ, (n : ℝ) + 1 ≤ |(seq n).1| ∧ 0 < (seq n).2 ∧ (seq n).2 ≤ 1 / 4 ∧
      (∀ t : ℝ, |t - (seq n).1| < (seq n).2 → stoneCechUnit t ∈ W n) := by
    intro n; cases n with
    | zero =>
      have hsp := Classical.choose_spec (Classical.choose_spec (hpick 0 1))
      simpa [seq] using hsp
    | succ k =>
      have hsp := Classical.choose_spec (Classical.choose_spec
        (hpick (k + 1) (max ((k : ℝ) + 2) (|(seq k).1| + 2))))
      refine ⟨by have := (le_max_left ((k : ℝ) + 2) (|(seq k).1| + 2)).trans hsp.1
                 push_cast; linarith,
        hsp.2.1, hsp.2.2.1, hsp.2.2.2⟩
  have hseq_step : ∀ k : ℕ, |(seq k).1| + 2 ≤ |(seq (k + 1)).1| := fun k =>
    (le_max_right _ _).trans
      (Classical.choose_spec (Classical.choose_spec
        (hpick (k + 1) (max ((k : ℝ) + 2) (|(seq k).1| + 2))))).1
  have hseq_abs : ∀ m n : ℕ, m < n → |(seq m).1| + 2 ≤ |(seq n).1| := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ k ih =>
      rcases eq_or_lt_of_le (Nat.lt_succ_iff.mp hmn) with rfl | hlt
      · exact hseq_step m
      · linarith [ih hlt, hseq_step k]
  have hseq_sep : ∀ m n : ℕ, m ≠ n → 1 ≤ |(seq m).1 - (seq n).1| := fun m n hne => by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have := hseq_abs m n hlt
      have htri : |(seq n).1| - |(seq m).1| ≤ |(seq m).1 - (seq n).1| := by
        rw [abs_sub_comm]; exact abs_sub_abs_le_abs_sub _ _
      linarith
    · have := hseq_abs n m hgt
      have htri : |(seq m).1| - |(seq n).1| ≤ |(seq m).1 - (seq n).1| :=
        abs_sub_abs_le_abs_sub _ _
      linarith
  obtain ⟨h, hh1, hh0⟩ := exists_disjoint_tent_map (fun k => (seq k).1) (fun k => (seq k).2)
    (fun k => (hseq_ok k).1) hseq_sep (fun k => ⟨(hseq_ok k).2.1, (hseq_ok k).2.2.1⟩)
  have hG := rStar_tent_set (fun k => (seq k).1) (fun k => (seq k).2)
    (fun k => (hseq_ok k).1) (fun k => ⟨(hseq_ok k).2.1, (hseq_ok k).2.2.1⟩) h hh1 hh0
  refine ⟨_, hG.1, hG.2.1, fun n => ?_⟩
  have hclG : closure _ ⊆ ((↑) : RStar → StoneCech ℝ) ⁻¹' (closure (W n)) :=
    hG.2.2 (W n) ⟨n, fun m hmn t ht => hW_anti hmn ((hseq_ok m).2.2.2 t ht)⟩
  refine subset_closure.trans (hclG.trans ?_)
  rw [← hW₀pre n]
  exact preimage_mono (hW_ok n).2.2

private theorem hasGoodPiBase_betaRealRemainder : HasGoodPiBase RStar :=
  ⟨rStar_piBase, rStar_no_isolated, rStar_omega_closed⟩

private theorem betaNatRemainder_nonempty : Nonempty BetaNatRemainder :=
  let ⟨u, _⟩ := exists_free_ultrafilter_mem (A := univ) Set.infinite_univ
  ⟨u⟩

private theorem rStar_nonempty : Nonempty RStar := by
  obtain ⟨h, hh1, hh0⟩ := exists_disjoint_tent_map (fun n : ℕ => (n : ℝ) + 1) (fun _ => 1 / 4)
    (fun n => by rw [abs_of_nonneg (by positivity)])
    (fun m n hne => by
      have : (m : ℝ) + 1 - ((n : ℝ) + 1) = (m : ℝ) - n := by ring
      rw [this]
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have h1 : (m : ℝ) + 1 ≤ n := by exact_mod_cast hlt
        rw [abs_of_neg (by linarith)]; linarith
      · have h1 : (n : ℝ) + 1 ≤ m := by exact_mod_cast hgt
        rw [abs_of_pos (by linarith)]; linarith)
    (fun _ => ⟨by norm_num, le_rfl⟩)
  have hG := rStar_tent_set (fun n : ℕ => (n : ℝ) + 1) (fun _ => 1 / 4)
    (fun n => by rw [abs_of_nonneg (by positivity)]) (fun _ => ⟨by norm_num, le_rfl⟩) h hh1 hh0
  exact ⟨hG.2.1.some⟩

/-! ### Section 5: Public Theorems (Williams 1984 / Woods 1971 under CH) -/

/-- Under CH (`𝔠 = ℵ₁`), `ℕ* = βℕ \ ℕ` and `ℝ* = βℝ \ ℝ` are coabsolute (`TBE-OP-0196`,
Williams 1984). -/
public theorem pearlP01BetaNatAndBetaRealRemaindersCoabsolute_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings1.PearlP01BetaNatAndBetaRealRemaindersCoabsolute := by
  have : CompactSpace BetaNatRemainder := betaNatRemainder_compact
  have : CompactSpace RStar := rStar_compact
  have : Nonempty BetaNatRemainder := betaNatRemainder_nonempty
  have : Nonempty RStar := rStar_nonempty
  exact areCoabsolute_of_goodPiBase_of_ch hch hasGoodPiBase_betaNatRemainder
    hasGoodPiBase_betaRealRemainder

/-- Under CH (`𝔠 = ℵ₁`), `ℕ*` and `ℕ* × ℕ*` are coabsolute (`TBE-OP-0197`, Williams 1984). -/
public theorem pearlP02BetaNatRemainderCoabsoluteWithSquare_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings1.PearlP02BetaNatRemainderCoabsoluteWithSquare := by
  have : CompactSpace BetaNatRemainder := betaNatRemainder_compact
  have : Nonempty BetaNatRemainder := betaNatRemainder_nonempty
  exact areCoabsolute_of_goodPiBase_of_ch hch hasGoodPiBase_betaNatRemainder
    (hasGoodPiBase_prod hasGoodPiBase_betaNatRemainder hasGoodPiBase_betaNatRemainder)

/-- Under CH (`𝔠 = ℵ₁`), `ℝ*` and `ℝ* × ℝ*` are coabsolute (`TBE-OP-4273`, Williams 1984). -/
public theorem pearlP03BetaRealRemainderCoabsoluteWithSquare_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings1.PearlP03BetaRealRemainderCoabsoluteWithSquare := by
  have : CompactSpace RStar := rStar_compact
  have : Nonempty RStar := rStar_nonempty
  exact areCoabsolute_of_goodPiBase_of_ch hch hasGoodPiBase_betaRealRemainder
    (hasGoodPiBase_prod hasGoodPiBase_betaRealRemainder hasGoodPiBase_betaRealRemainder)

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12E

