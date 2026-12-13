/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Deep1HomeoProjectiveCoLine

/-!
# Solution to TBE-OP-5116

Resolves `HomeomorphismGroupsRowMUA3x103BihomogeneousAndNotStrongly2HomogeneousAndHH5DE226` in the
affirmative using `RP2 × RP2`, the product of two copies of `RealProjectiveCoLine.RP2`.

* `RP2 × RP2` is `T1` (hence `T0`) and bihomogeneous (coordinatewise from `RP2`).
* The maximal proper irreducible closed subsets of `RP2 × RP2` are precisely the vertical and
  horizontal line cylinders `L ×ˢ univ` and `univ ×ˢ L`. Two distinct cylinders belong to the same
  factor iff their intersection is contained in a third maximal proper irreducible closed set.
* Consequently, every autohomeomorphism `h : (RP2 × RP2) ≃ₜ (RP2 × RP2)` either splits as
  `(p, q) ↦ (f p, g q)` or as `(p, q) ↦ (g q, f p)` for autohomeomorphisms `f, g : RP2 ≃ₜ RP2`.
* In both cases `h` has a fixed point (via `RealProjectiveCoLine.hfpp` applied to `f`, `g`, or
  `f.trans g`), while no autohomeomorphism can send `((a, a), (a, b))` to `((a, a), (b, b))`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5116

open Set Function
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.RealProjectiveCoLine

/-- The product of two copies of `RealProjectiveCoLine.RP2`. -/
abbrev ProdRP2 : Type := RP2 × RP2

/-- `ProdRP2` is bihomogeneous (coordinatewise from `RP2`). -/
theorem bihomogeneous : BihomogeneousSpace ProdRP2 := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨h₁, h₁xy, h₁yx⟩ := RealProjectiveCoLine.bihomogeneous.out x.1 y.1
  obtain ⟨h₂, h₂xy, h₂yx⟩ := RealProjectiveCoLine.bihomogeneous.out x.2 y.2
  exact ⟨h₁.prodCongr h₂, Prod.ext h₁xy h₂xy, Prod.ext h₁yx h₂yx⟩

private theorem horiz_line_inj {y₁ y₂ : ℝ}
    (h : lineSet ![0, 1, -y₁] = lineSet ![0, 1, -y₂]) : y₁ = y₂ := by
  have hm : aff 0 y₁ ∈ lineSet ![0, 1, -y₂] :=
    h ▸ (by change dot3 ![0, 1, -y₁] ![0, y₁, 1] = 0; simp [dot3])
  have : dot3 ![0, 1, -y₂] ![0, y₁, 1] = 0 := hm
  simp only [dot3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at this
  linarith

private theorem exists_not_mem_finite_lines_points {Ls : Set (Set RP2)} {S : Set RP2}
    (hLs : Ls.Finite) (hL : ∀ L ∈ Ls, IsLine L) (hS : S.Finite) :
    ∃ p : RP2, p ∉ (⋃ L ∈ Ls, L) ∪ S := by
  let hy : ℝ → Set RP2 := fun y ↦ lineSet ![0, 1, -y]
  have hhy_inj : Injective hy := fun _ _ h ↦ horiz_line_inj h
  have hpre : (hy ⁻¹' Ls).Finite := hLs.preimage hhy_inj.injOn
  obtain ⟨y, hyNot⟩ := (infinite_univ.sdiff hpre).nonempty
  have hyLs : hy y ∉ Ls := hyNot.2
  have ha : (![0, 1, -y] : Vec3) ≠ 0 := fun h ↦ by
    have := congrFun h 1; norm_num at this
  have hinter_fin : (hy y ∩ ((⋃ L ∈ Ls, L) ∪ S)).Finite := by
    rw [inter_union_distrib_left, inter_iUnion₂]
    refine (hLs.biUnion fun M hM ↦ ?_).union (hS.subset inter_subset_right)
    have hne : hy y ≠ M := fun h ↦ hyLs (h ▸ hM)
    obtain ⟨b, hb, rfl⟩ := hL M hM
    obtain ⟨p, hp⟩ := lineSet_inter_eq_singleton ha hb hne
    rw [hp]
    exact finite_singleton p
  obtain ⟨p, hpL, hpNot⟩ := ((lineSet_infinite ha).sdiff hinter_fin).nonempty
  exact ⟨p, fun hmem ↦ hpNot ⟨hpL, hmem⟩⟩

private theorem isIrreducible_univ_RP2 : IsIrreducible (univ : Set RP2) := by
  refine ⟨⟨aff 0 0, trivial⟩, ?_⟩
  rw [isPreirreducible_iff_isClosed_union_isClosed]
  intro F₁ F₂ hF₁ hF₂ hcov
  by_contra hnot
  push Not at hnot
  have h1ne : F₁ ≠ univ := fun h ↦ hnot.1 (by rw [h])
  have h2ne : F₂ ≠ univ := fun h ↦ hnot.2 (by rw [h])
  obtain ⟨Ls₁, S₁, hLs₁, hL₁, hS₁, hF₁eq⟩ :=
    (isClosed_iff_isCoLineClosed.1 hF₁).resolve_left h1ne
  obtain ⟨Ls₂, S₂, hLs₂, hL₂, hS₂, hF₂eq⟩ :=
    (isClosed_iff_isCoLineClosed.1 hF₂).resolve_left h2ne
  obtain ⟨p, hpNot⟩ := exists_not_mem_finite_lines_points (hLs₁.union hLs₂)
    (fun L hL ↦ hL.elim (hL₁ L) (hL₂ L)) (hS₁.union hS₂)
  rcases hcov (mem_univ p) with hp1 | hp2
  · rw [hF₁eq] at hp1
    rcases hp1 with hpL | hpS
    · obtain ⟨L, hL, hpL⟩ := mem_iUnion₂.1 hpL
      exact hpNot (Or.inl (mem_iUnion₂.2 ⟨L, Or.inl hL, hpL⟩))
    · exact hpNot (Or.inr (Or.inl hpS))
  · rw [hF₂eq] at hp2
    rcases hp2 with hpL | hpS
    · obtain ⟨L, hL, hpL⟩ := mem_iUnion₂.1 hpL
      exact hpNot (Or.inl (mem_iUnion₂.2 ⟨L, Or.inr hL, hpL⟩))
    · exact hpNot (Or.inr (Or.inr hpS))

/-- Maximal proper irreducible closed subsets of `ProdRP2`. -/
def IsMaxPropIrred (Z : Set ProdRP2) : Prop :=
  IsClosed Z ∧ Z ≠ univ ∧ IsIrreducible Z ∧
    ∀ W : Set ProdRP2, IsClosed W → W ≠ univ → IsIrreducible W → Z ⊆ W → W = Z

private theorem irred_subset_of_finite_union {Z : Set ProdRP2} (hZ : IsIrreducible Z)
    {T : Finset (Set ProdRP2)} (hTc : ∀ W ∈ T, IsClosed W) (hsub : Z ⊆ ⋃ W ∈ T, W) :
    ∃ W ∈ T, Z ⊆ W := by
  induction T using Finset.induction_on with
  | empty =>
    exfalso
    obtain ⟨x, hx⟩ := hZ.nonempty
    have := hsub hx
    simp at this
  | @insert A T' _ ih =>
    have hsub' : Z ⊆ A ∪ ⋃ W ∈ T', W := by
      intro x hx
      have := hsub hx
      simp only [Finset.mem_insert, mem_iUnion, exists_prop] at this
      rcases this with ⟨W, rfl | hWT, hxW⟩
      · exact Or.inl hxW
      · exact Or.inr (mem_iUnion₂.2 ⟨W, hWT, hxW⟩)
    have hT'c : IsClosed (⋃ W ∈ T', W) :=
      T'.finite_toSet.isClosed_biUnion fun W hW ↦ hTc W (Finset.mem_insert_of_mem hW)
    rcases isPreirreducible_iff_isClosed_union_isClosed.1 hZ.isPreirreducible A _
        (hTc A (Finset.mem_insert_self A T')) hT'c hsub' with hZA | hZT'
    · exact ⟨A, Finset.mem_insert_self A T', hZA⟩
    · obtain ⟨W, hWT', hZW⟩ := ih (fun W hW ↦ hTc W (Finset.mem_insert_of_mem hW)) hZT'
      exact ⟨W, Finset.mem_insert_of_mem hWT', hZW⟩

private theorem proper_irred_closed_subset_cylinder {W : Set ProdRP2}
    (hWc : IsClosed W) (hWne : W ≠ univ) (hWirr : IsIrreducible W) :
    (∃ L, IsLine L ∧ W ⊆ L ×ˢ univ) ∨ (∃ L, IsLine L ∧ W ⊆ univ ×ˢ L) := by
  have hcomp_ne : Wᶜ.Nonempty := nonempty_compl.2 hWne
  obtain ⟨⟨p₀, q₀⟩, hpq⟩ := hcomp_ne
  obtain ⟨U₁, U₂, hU₁o, hU₂o, hp₀U₁, hq₀U₂, hUsub⟩ :=
    isOpen_prod_iff.1 hWc.isOpen_compl p₀ q₀ hpq
  have hcov : W ⊆ (U₁ᶜ ×ˢ univ) ∪ (univ ×ˢ U₂ᶜ) := by
    rintro ⟨p, q⟩ hW
    by_contra hnot
    rw [mem_union] at hnot
    push Not at hnot
    have hp : p ∈ U₁ := by by_contra h; exact hnot.1 ⟨h, trivial⟩
    have hq : q ∈ U₂ := by by_contra h; exact hnot.2 ⟨trivial, h⟩
    exact hUsub ⟨hp, hq⟩ hW
  have h1c : IsClosed (U₁ᶜ ×ˢ (univ : Set RP2)) := hU₁o.isClosed_compl.prod isClosed_univ
  have h2c : IsClosed ((univ : Set RP2) ×ˢ U₂ᶜ) := isClosed_univ.prod hU₂o.isClosed_compl
  rcases isPreirreducible_iff_isClosed_union_isClosed.1 hWirr.isPreirreducible _ _ h1c h2c hcov
      with hW1 | hW2
  · left
    have hU₁ne : U₁ᶜ ≠ univ := fun h ↦ by
      have : p₀ ∈ U₁ᶜ := by rw [h]; trivial
      exact this hp₀U₁
    obtain ⟨Ls, S, hLs, hL, hS, hU₁eq⟩ :=
      (isClosed_iff_isCoLineClosed.1 hU₁o.isClosed_compl).resolve_left hU₁ne
    have hWcov : W ⊆ ((⋃ L ∈ Ls, L) ×ˢ univ) ∪ (S ×ˢ univ) := by
      rintro ⟨p, q⟩ hW
      have hp : p ∈ U₁ᶜ := (hW1 hW).1
      rw [hU₁eq] at hp
      rcases hp with hpL | hpS
      · exact Or.inl ⟨hpL, trivial⟩
      · exact Or.inr ⟨hpS, trivial⟩
    have hLc : IsClosed ((⋃ L ∈ Ls, L) ×ˢ (univ : Set RP2)) :=
      (hLs.isClosed_biUnion fun L hLLs ↦ isClosed_of_isLine (hL L hLLs)).prod isClosed_univ
    have hSc : IsClosed (S ×ˢ (univ : Set RP2)) := hS.isClosed.prod isClosed_univ
    rcases isPreirreducible_iff_isClosed_union_isClosed.1 hWirr.isPreirreducible _ _ hLc hSc hWcov
        with hWL | hWS
    · let T : Finset (Set ProdRP2) := hLs.toFinset.image (· ×ˢ (univ : Set RP2))
      have hTc : ∀ A ∈ T, IsClosed A := by
        intro A hA
        obtain ⟨L, hLLs, rfl⟩ := Finset.mem_image.1 hA
        exact (isClosed_of_isLine (hL L (hLs.mem_toFinset.1 hLLs))).prod isClosed_univ
      have hsubT : W ⊆ ⋃ A ∈ T, A := by
        rintro ⟨p, q⟩ hW
        obtain ⟨L, hLLs, hpL⟩ := mem_iUnion₂.1 (hWL hW).1
        exact mem_iUnion₂.2 ⟨L ×ˢ univ, Finset.mem_image.2 ⟨L, hLs.mem_toFinset.2 hLLs, rfl⟩,
          ⟨hpL, trivial⟩⟩
      obtain ⟨A, hAT, hWA⟩ := irred_subset_of_finite_union hWirr hTc hsubT
      obtain ⟨L, hLLs, rfl⟩ := Finset.mem_image.1 hAT
      exact ⟨L, hL L (hLs.mem_toFinset.1 hLLs), hWA⟩
    · let T : Finset (Set ProdRP2) := hS.toFinset.image fun p ↦ ({p} : Set RP2) ×ˢ (univ : Set RP2)
      have hTc : ∀ A ∈ T, IsClosed A := by
        intro A hA
        obtain ⟨p, _, rfl⟩ := Finset.mem_image.1 hA
        exact isClosed_singleton.prod isClosed_univ
      have hsubT : W ⊆ ⋃ A ∈ T, A := by
        rintro ⟨p, q⟩ hW
        have hpS : p ∈ S := (hWS hW).1
        exact mem_iUnion₂.2 ⟨{p} ×ˢ univ, Finset.mem_image.2 ⟨p, hS.mem_toFinset.2 hpS, rfl⟩,
          ⟨rfl, trivial⟩⟩
      obtain ⟨A, hAT, hWA⟩ := irred_subset_of_finite_union hWirr hTc hsubT
      obtain ⟨p, _, rfl⟩ := Finset.mem_image.1 hAT
      have hexq : ∃ q : RP2, p ≠ q := by
        by_cases hp : p = aff 0 0
        · refine ⟨aff 1 0, ?_⟩
          rw [hp]
          intro h
          obtain ⟨c, _, hc⟩ := mkPt_eq_iff.1 h
          have h2 : (1 : ℝ) = c * 1 := by simpa [Pi.smul_apply] using congrFun hc 2
          have hc1 : c = 1 := by linarith
          subst hc1
          have h0 : (0 : ℝ) = 1 * 1 := by simpa [Pi.smul_apply] using congrFun hc 0
          norm_num at h0
        · exact ⟨aff 0 0, hp⟩
      obtain ⟨q, hpq⟩ := hexq
      obtain ⟨L, ⟨hL', hpL, _⟩, _⟩ := exists_unique_line_of_ne hpq
      refine ⟨L, hL', hWA.trans ?_⟩
      rintro ⟨x, y⟩ ⟨hx, _⟩
      exact ⟨(mem_singleton_iff.1 hx).symm ▸ hpL, trivial⟩
  · right
    have hU₂ne : U₂ᶜ ≠ univ := fun h ↦ by
      have : q₀ ∈ U₂ᶜ := by rw [h]; trivial
      exact this hq₀U₂
    obtain ⟨Ls, S, hLs, hL, hS, hU₂eq⟩ :=
      (isClosed_iff_isCoLineClosed.1 hU₂o.isClosed_compl).resolve_left hU₂ne
    have hWcov : W ⊆ (univ ×ˢ (⋃ L ∈ Ls, L)) ∪ (univ ×ˢ S) := by
      rintro ⟨p, q⟩ hW
      have hq : q ∈ U₂ᶜ := (hW2 hW).2
      rw [hU₂eq] at hq
      rcases hq with hqL | hqS
      · exact Or.inl ⟨trivial, hqL⟩
      · exact Or.inr ⟨trivial, hqS⟩
    have hLc : IsClosed ((univ : Set RP2) ×ˢ (⋃ L ∈ Ls, L)) :=
      isClosed_univ.prod (hLs.isClosed_biUnion fun L hLLs ↦ isClosed_of_isLine (hL L hLLs))
    have hSc : IsClosed ((univ : Set RP2) ×ˢ S) := isClosed_univ.prod hS.isClosed
    rcases isPreirreducible_iff_isClosed_union_isClosed.1 hWirr.isPreirreducible _ _ hLc hSc hWcov
        with hWL | hWS
    · let T : Finset (Set ProdRP2) := hLs.toFinset.image ((univ : Set RP2) ×ˢ ·)
      have hTc : ∀ A ∈ T, IsClosed A := by
        intro A hA
        obtain ⟨L, hLLs, rfl⟩ := Finset.mem_image.1 hA
        exact isClosed_univ.prod (isClosed_of_isLine (hL L (hLs.mem_toFinset.1 hLLs)))
      have hsubT : W ⊆ ⋃ A ∈ T, A := by
        rintro ⟨p, q⟩ hW
        obtain ⟨L, hLLs, hqL⟩ := mem_iUnion₂.1 (hWL hW).2
        exact mem_iUnion₂.2 ⟨univ ×ˢ L, Finset.mem_image.2 ⟨L, hLs.mem_toFinset.2 hLLs, rfl⟩,
          ⟨trivial, hqL⟩⟩
      obtain ⟨A, hAT, hWA⟩ := irred_subset_of_finite_union hWirr hTc hsubT
      obtain ⟨L, hLLs, rfl⟩ := Finset.mem_image.1 hAT
      exact ⟨L, hL L (hLs.mem_toFinset.1 hLLs), hWA⟩
    · let T : Finset (Set ProdRP2) := hS.toFinset.image fun q ↦ (univ : Set RP2) ×ˢ ({q} : Set RP2)
      have hTc : ∀ A ∈ T, IsClosed A := by
        intro A hA
        obtain ⟨q, _, rfl⟩ := Finset.mem_image.1 hA
        exact isClosed_univ.prod isClosed_singleton
      have hsubT : W ⊆ ⋃ A ∈ T, A := by
        rintro ⟨p, q⟩ hW
        have hqS : q ∈ S := (hWS hW).2
        exact mem_iUnion₂.2 ⟨univ ×ˢ {q}, Finset.mem_image.2 ⟨q, hS.mem_toFinset.2 hqS, rfl⟩,
          ⟨trivial, rfl⟩⟩
      obtain ⟨A, hAT, hWA⟩ := irred_subset_of_finite_union hWirr hTc hsubT
      obtain ⟨q, _, rfl⟩ := Finset.mem_image.1 hAT
      have hexp : ∃ p : RP2, q ≠ p := by
        by_cases hq : q = aff 0 0
        · refine ⟨aff 1 0, ?_⟩
          rw [hq]
          intro h
          obtain ⟨c, _, hc⟩ := mkPt_eq_iff.1 h
          have h2 : (1 : ℝ) = c * 1 := by simpa [Pi.smul_apply] using congrFun hc 2
          have hc1 : c = 1 := by linarith
          subst hc1
          have h0 : (0 : ℝ) = 1 * 1 := by simpa [Pi.smul_apply] using congrFun hc 0
          norm_num at h0
        · exact ⟨aff 0 0, hq⟩
      obtain ⟨p, hqp⟩ := hexp
      obtain ⟨L, ⟨hL', hqL, _⟩, _⟩ := exists_unique_line_of_ne hqp
      refine ⟨L, hL', hWA.trans ?_⟩
      rintro ⟨x, y⟩ ⟨_, hy⟩
      exact ⟨trivial, (mem_singleton_iff.1 hy).symm ▸ hqL⟩

private theorem line_eq_of_subset {L M : Set RP2} (hL : IsLine L) (hM : IsLine M)
    (hsub : L ⊆ M) : L = M := by
  by_contra hne
  obtain ⟨a, ha, rfl⟩ := hL
  obtain ⟨b, hb, rfl⟩ := hM
  obtain ⟨p, hp⟩ := lineSet_inter_eq_singleton ha hb hne
  have hsubp : lineSet a ⊆ {p} := by
    intro x hx
    exact hp ▸ ⟨hx, hsub hx⟩
  exact (lineSet_infinite ha) ((finite_singleton p).subset hsubp)

private theorem isIrreducible_prod {A B : Set RP2} (hA : IsIrreducible A) (hB : IsIrreducible B) :
    IsIrreducible (A ×ˢ B) := by
  refine ⟨hA.nonempty.prod hB.nonempty, fun U V hUo hVo ⟨⟨a₁, b₁⟩, ⟨ha₁, hb₁⟩, hU⟩
      ⟨⟨a₂, b₂⟩, ⟨ha₂, hb₂⟩, hV⟩ ↦ ?_⟩
  obtain ⟨U₁, U₂, hU₁o, hU₂o, ha₁U, hb₁U, hUsub⟩ := isOpen_prod_iff.1 hUo a₁ b₁ hU
  obtain ⟨V₁, V₂, hV₁o, hV₂o, ha₂V, hb₂V, hVsub⟩ := isOpen_prod_iff.1 hVo a₂ b₂ hV
  obtain ⟨a, haA, haU, haV⟩ := hA.isPreirreducible U₁ V₁ hU₁o hV₁o ⟨a₁, ha₁, ha₁U⟩ ⟨a₂, ha₂, ha₂V⟩
  obtain ⟨b, hbB, hbU, hbV⟩ := hB.isPreirreducible U₂ V₂ hU₂o hV₂o ⟨b₁, hb₁, hb₁U⟩ ⟨b₂, hb₂, hb₂V⟩
  exact ⟨(a, b), ⟨haA, hbB⟩, hUsub ⟨haU, hbU⟩, hVsub ⟨haV, hbV⟩⟩

private theorem isMaxPropIrred_left {L : Set RP2} (hL : IsLine L) :
    IsMaxPropIrred (L ×ˢ (univ : Set RP2)) := by
  obtain ⟨hLc, hLne, _, hLirr⟩ := isLine_iff_topological.1 hL
  refine ⟨hLc.prod isClosed_univ, ?_, isIrreducible_prod hLirr isIrreducible_univ_RP2, ?_⟩
  · intro huniv
    apply hLne
    ext p
    simp only [mem_univ, iff_true]
    have : (p, aff 0 0) ∈ L ×ˢ (univ : Set RP2) := by rw [huniv]; trivial
    exact this.1
  · intro W hWc hWne hWirr hsub
    rcases proper_irred_closed_subset_cylinder hWc hWne hWirr with
        ⟨M, hM, hWM⟩ | ⟨M, hM, hWM⟩
    · have hLM : L ⊆ M := fun p hp ↦
        (hWM (hsub (show (p, aff 0 0) ∈ L ×ˢ univ from ⟨hp, trivial⟩))).1
      rw [← line_eq_of_subset hL hM hLM] at hWM
      exact Subset.antisymm hWM hsub
    · exfalso
      obtain ⟨p, hpL⟩ := hLirr.nonempty
      obtain ⟨b, hb, rfl⟩ := hM
      apply lineSet_ne_univ hb
      ext q
      simp only [mem_univ, iff_true]
      exact (hWM (hsub (show (p, q) ∈ L ×ˢ univ from ⟨hpL, trivial⟩))).2

private theorem isMaxPropIrred_right {L : Set RP2} (hL : IsLine L) :
    IsMaxPropIrred ((univ : Set RP2) ×ˢ L) := by
  obtain ⟨hLc, hLne, _, hLirr⟩ := isLine_iff_topological.1 hL
  refine ⟨isClosed_univ.prod hLc, ?_, isIrreducible_prod isIrreducible_univ_RP2 hLirr, ?_⟩
  · intro huniv
    apply hLne
    ext q
    simp only [mem_univ, iff_true]
    have : (aff 0 0, q) ∈ (univ : Set RP2) ×ˢ L := by rw [huniv]; trivial
    exact this.2
  · intro W hWc hWne hWirr hsub
    rcases proper_irred_closed_subset_cylinder hWc hWne hWirr with
        ⟨M, hM, hWM⟩ | ⟨M, hM, hWM⟩
    · exfalso
      obtain ⟨q, hqL⟩ := hLirr.nonempty
      obtain ⟨a, ha, rfl⟩ := hM
      apply lineSet_ne_univ ha
      ext p
      simp only [mem_univ, iff_true]
      exact (hWM (hsub (show (p, q) ∈ univ ×ˢ L from ⟨trivial, hqL⟩))).1
    · have hLM : L ⊆ M := fun q hq ↦
        (hWM (hsub (show (aff 0 0, q) ∈ univ ×ˢ L from ⟨trivial, hq⟩))).2
      rw [← line_eq_of_subset hL hM hLM] at hWM
      exact Subset.antisymm hWM hsub

private theorem isMaxPropIrred_iff {Z : Set ProdRP2} :
    IsMaxPropIrred Z ↔
      (∃ L, IsLine L ∧ Z = L ×ˢ (univ : Set RP2)) ∨
      (∃ L, IsLine L ∧ Z = (univ : Set RP2) ×ˢ L) := by
  constructor
  · intro ⟨hZc, hZne, hZirr, hZmax⟩
    rcases proper_irred_closed_subset_cylinder hZc hZne hZirr with
        ⟨L, hL, hZL⟩ | ⟨L, hL, hZL⟩
    · left
      have hM := isMaxPropIrred_left hL
      exact ⟨L, hL, (hZmax _ hM.1 hM.2.1 hM.2.2.1 hZL).symm⟩
    · right
      have hM := isMaxPropIrred_right hL
      exact ⟨L, hL, (hZmax _ hM.1 hM.2.1 hM.2.2.1 hZL).symm⟩
  · rintro (⟨L, hL, rfl⟩ | ⟨L, hL, rfl⟩)
    · exact isMaxPropIrred_left hL
    · exact isMaxPropIrred_right hL

private theorem isMaxPropIrred_image_homeo (h : ProdRP2 ≃ₜ ProdRP2) {Z : Set ProdRP2}
    (hZ : IsMaxPropIrred Z) : IsMaxPropIrred (h '' Z) := by
  refine ⟨h.isClosed_image.2 hZ.1, ?_, hZ.2.2.1.image h h.continuous.continuousOn, ?_⟩
  · intro huniv
    apply hZ.2.1
    ext x
    simp only [mem_univ, iff_true]
    have hx : h x ∈ h '' Z := by rw [huniv]; trivial
    obtain ⟨y, hy, hyx⟩ := hx
    rwa [h.injective hyx] at hy
  · intro W hWc hWne hWirr hsub
    have hW'c : IsClosed (h.symm '' W) := h.symm.isClosed_image.2 hWc
    have hW'ne : h.symm '' W ≠ univ := fun huniv ↦ by
      apply hWne
      ext x
      simp only [mem_univ, iff_true]
      have hx : h.symm x ∈ h.symm '' W := by rw [huniv]; trivial
      obtain ⟨y, hy, hyx⟩ := hx
      rwa [h.symm.injective hyx] at hy
    have hW'irr : IsIrreducible (h.symm '' W) := hWirr.image h.symm h.symm.continuous.continuousOn
    have hZW' : Z ⊆ h.symm '' W := fun z hz ↦ ⟨h z, hsub ⟨z, hz, rfl⟩, h.symm_apply_apply z⟩
    have heq := hZ.2.2.2 (h.symm '' W) hW'c hW'ne hW'irr hZW'
    ext x
    constructor
    · intro hxW
      have hx' : h.symm x ∈ Z := heq ▸ ⟨x, hxW, rfl⟩
      exact ⟨h.symm x, hx', h.apply_symm_apply x⟩
    · exact fun hx ↦ hsub hx

/-- Two maximal proper irreducible closed subsets belong to the same factor iff their intersection
lies in a third maximal proper irreducible closed subset. -/
def SameFactor (A B : Set ProdRP2) : Prop :=
  ∃ C : Set ProdRP2, IsMaxPropIrred C ∧ C ≠ A ∧ C ≠ B ∧ A ∩ B ⊆ C

private theorem sameFactor_image_homeo (h : ProdRP2 ≃ₜ ProdRP2) {A B : Set ProdRP2}
    (hAB : SameFactor A B) : SameFactor (h '' A) (h '' B) := by
  obtain ⟨C, hC, hCA, hCB, hsub⟩ := hAB
  refine ⟨h '' C, isMaxPropIrred_image_homeo h hC,
    fun heq ↦ hCA (h.injective.image_injective heq),
    fun heq ↦ hCB (h.injective.image_injective heq), ?_⟩
  rintro x ⟨⟨a, ha, rfl⟩, ⟨b, hb, hba⟩⟩
  have heq : b = a := h.injective hba
  exact ⟨a, hsub ⟨ha, heq ▸ hb⟩, rfl⟩

private theorem sameFactor_left {L₁ L₂ : Set RP2} (hL₁ : IsLine L₁) (hL₂ : IsLine L₂)
    (hne : L₁ ≠ L₂) : SameFactor (L₁ ×ˢ (univ : Set RP2)) (L₂ ×ˢ (univ : Set RP2)) := by
  obtain ⟨a, ha, rfl⟩ := hL₁
  obtain ⟨b, hb, rfl⟩ := hL₂
  obtain ⟨p, hp⟩ := lineSet_inter_eq_singleton ha hb hne
  obtain ⟨q, hq⟩ := exists_not_mem_finite_lines_points
    (Ls := {lineSet a, lineSet b}) (S := ∅)
    (by simp) (fun M hM ↦ hM.elim (fun h ↦ h ▸ ⟨a, ha, rfl⟩) (fun h ↦ h ▸ ⟨b, hb, rfl⟩))
    finite_empty
  have hpq : p ≠ q := fun heq ↦ by
    apply hq
    left
    have hpMem : p ∈ lineSet a ∩ lineSet b := by rw [hp]; rfl
    exact mem_iUnion₂.2 ⟨lineSet a, Or.inl rfl, heq ▸ hpMem.1⟩
  obtain ⟨L₃, ⟨hL₃, hpL₃, hqL₃⟩, _⟩ := exists_unique_line_of_ne hpq
  have hL₃1 : L₃ ≠ lineSet a := fun h ↦
    hq (Or.inl (mem_iUnion₂.2 ⟨lineSet a, Or.inl rfl, h ▸ hqL₃⟩))
  have hL₃2 : L₃ ≠ lineSet b := fun h ↦
    hq (Or.inl (mem_iUnion₂.2 ⟨lineSet b, Or.inr rfl, h ▸ hqL₃⟩))
  refine ⟨L₃ ×ˢ univ, isMaxPropIrred_left hL₃, ?_, ?_, ?_⟩
  · intro heq
    apply hL₃1
    ext x
    have : (x, aff 0 0) ∈ L₃ ×ˢ (univ : Set RP2) ↔
        (x, aff 0 0) ∈ lineSet a ×ˢ (univ : Set RP2) := by rw [heq]
    simpa using this
  · intro heq
    apply hL₃2
    ext x
    have : (x, aff 0 0) ∈ L₃ ×ˢ (univ : Set RP2) ↔
        (x, aff 0 0) ∈ lineSet b ×ˢ (univ : Set RP2) := by rw [heq]
    simpa using this
  · rintro ⟨x, y⟩ ⟨⟨hx1, _⟩, ⟨hx2, _⟩⟩
    have hxp : x = p := mem_singleton_iff.1 (hp ▸ ⟨hx1, hx2⟩)
    exact ⟨hxp ▸ hpL₃, trivial⟩

private theorem not_sameFactor_cross {L₁ L₂ : Set RP2} (hL₁ : IsLine L₁) (hL₂ : IsLine L₂) :
    ¬SameFactor (L₁ ×ˢ (univ : Set RP2)) ((univ : Set RP2) ×ˢ L₂) := by
  rintro ⟨C, hC, hC1, hC2, hsub⟩
  rcases isMaxPropIrred_iff.1 hC with ⟨M, hM, rfl⟩ | ⟨M, hM, rfl⟩
  · obtain ⟨q, hqL₂⟩ := (isLine_iff_topological.1 hL₂).2.2.2.nonempty
    have hLM : L₁ ⊆ M := fun p hp ↦
      (hsub (show (p, q) ∈ (L₁ ×ˢ univ) ∩ (univ ×ˢ L₂) from ⟨⟨hp, trivial⟩, ⟨trivial, hqL₂⟩⟩)).1
    exact hC1 (by rw [line_eq_of_subset hL₁ hM hLM])
  · obtain ⟨p, hpL₁⟩ := (isLine_iff_topological.1 hL₁).2.2.2.nonempty
    have hLM : L₂ ⊆ M := fun q hq ↦
      (hsub (show (p, q) ∈ (L₁ ×ˢ univ) ∩ (univ ×ˢ L₂) from ⟨⟨hpL₁, trivial⟩, ⟨trivial, hq⟩⟩)).2
    exact hC2 (by rw [line_eq_of_subset hL₂ hM hLM])

private theorem left_ne_right {L₁ L₂ : Set RP2} (hL₁ : IsLine L₁) (hL₂ : IsLine L₂) :
    L₁ ×ˢ (univ : Set RP2) ≠ (univ : Set RP2) ×ˢ L₂ := by
  intro heq
  obtain ⟨a, ha, rfl⟩ := hL₁
  obtain ⟨q, hqL₂⟩ := (isLine_iff_topological.1 hL₂).2.2.2.nonempty
  apply lineSet_ne_univ ha
  ext p
  simp only [mem_univ, iff_true]
  have : (p, q) ∈ lineSet a ×ˢ (univ : Set RP2) := heq ▸ ⟨trivial, hqL₂⟩
  exact this.1

private theorem exists_two_lines_inter_singleton (p : RP2) :
    ∃ L₁ L₂, IsLine L₁ ∧ IsLine L₂ ∧ L₁ ≠ L₂ ∧ L₁ ∩ L₂ = {p} := by
  obtain ⟨v, hv, rfl⟩ := exists_rep p
  have hex : ∃ a b : Vec3, a ≠ 0 ∧ b ≠ 0 ∧ dot3 a v = 0 ∧ dot3 b v = 0 ∧
      lineSet a ≠ lineSet b := by
    have hne : v 0 ≠ 0 ∨ v 1 ≠ 0 ∨ v 2 ≠ 0 := by
      by_contra h'
      push Not at h'
      apply hv; funext i; fin_cases i
      · exact h'.1
      · exact h'.2.1
      · exact h'.2.2
    rcases hne with h0 | h1 | h2
    · refine ⟨![-v 1, v 0, 0], ![-v 2, 0, v 0],
        fun h' ↦ h0 (by simpa using congrFun h' 1),
        fun h' ↦ h0 (by simpa using congrFun h' 2),
        by simp [dot3]; ring, by simp [dot3]; ring, fun heq ↦ ?_⟩
      obtain ⟨c, _, hc⟩ := (lineSet_eq_iff (fun h' ↦ h0 (by simpa using congrFun h' 1))
        (fun h' ↦ h0 (by simpa using congrFun h' 2))).1 heq
      have := congrFun hc 2
      exact h0 (by simpa [Pi.smul_apply] using this)
    · refine ⟨![v 1, -v 0, 0], ![0, -v 2, v 1],
        fun h' ↦ h1 (by simpa using congrFun h' 0),
        fun h' ↦ h1 (by simpa using congrFun h' 2),
        by simp [dot3]; ring, by simp [dot3]; ring, fun heq ↦ ?_⟩
      obtain ⟨c, _, hc⟩ := (lineSet_eq_iff (fun h' ↦ h1 (by simpa using congrFun h' 0))
        (fun h' ↦ h1 (by simpa using congrFun h' 2))).1 heq
      have := congrFun hc 2
      exact h1 (by simpa [Pi.smul_apply] using this)
    · refine ⟨![v 2, 0, -v 0], ![0, v 2, -v 1],
        fun h' ↦ h2 (by simpa using congrFun h' 0),
        fun h' ↦ h2 (by simpa using congrFun h' 1),
        by simp [dot3]; ring, by simp [dot3]; ring, fun heq ↦ ?_⟩
      obtain ⟨c, _, hc⟩ := (lineSet_eq_iff (fun h' ↦ h2 (by simpa using congrFun h' 0))
        (fun h' ↦ h2 (by simpa using congrFun h' 1))).1 heq
      have := congrFun hc 1
      exact h2 (by simpa [Pi.smul_apply] using this)
  obtain ⟨a, b, ha, hb, hav, hbv, hne⟩ := hex
  obtain ⟨r, hr⟩ := lineSet_inter_eq_singleton ha hb hne
  have hvr : mkPt v hv = r := mem_singleton_iff.1 (hr ▸ ⟨hav, hbv⟩)
  exact ⟨lineSet a, lineSet b, ⟨a, ha, rfl⟩, ⟨b, hb, rfl⟩, hne, hvr ▸ hr⟩

private theorem homeo_splits_of_preserves_first (h : ProdRP2 ≃ₜ ProdRP2)
    (hL0 : ∃ M₀, IsLine M₀ ∧
      h '' (lineSet ![1, 0, 0] ×ˢ (univ : Set RP2)) = M₀ ×ˢ (univ : Set RP2)) :
    ∃ (f g : RP2 ≃ₜ RP2), ∀ p q : RP2, h (p, q) = (f p, g q) := by
  let L₀ : Set RP2 := lineSet ![1, 0, 0]
  have hL₀ : IsLine L₀ := ⟨![1, 0, 0], fun h' ↦ by
    have := congrFun h' 0; norm_num at this, rfl⟩
  obtain ⟨M₀, hM₀, hL₀img⟩ := hL0
  have hleft_pres : ∀ L, IsLine L → ∃ M, IsLine M ∧ h '' (L ×ˢ (univ : Set RP2)) = M ×ˢ univ := by
    intro L hL
    by_cases hEq : L = L₀
    · exact ⟨M₀, hM₀, hEq ▸ hL₀img⟩
    · rcases isMaxPropIrred_iff.1 (isMaxPropIrred_image_homeo h (isMaxPropIrred_left hL)) with
          ⟨M, hM, himg⟩ | ⟨M, hM, himg⟩
      · exact ⟨M, hM, himg⟩
      · exfalso
        have hsf := sameFactor_image_homeo h (sameFactor_left hL₀ hL (Ne.symm hEq))
        rw [hL₀img, himg] at hsf
        exact not_sameFactor_cross hM₀ hM hsf
  have hright_pres : ∀ L, IsLine L →
      ∃ M, IsLine M ∧ h '' ((univ : Set RP2) ×ˢ L) = (univ : Set RP2) ×ˢ M := by
    intro L hL
    rcases isMaxPropIrred_iff.1 (isMaxPropIrred_image_homeo h (isMaxPropIrred_right hL)) with
        ⟨M, hM, himg⟩ | ⟨M, hM, himg⟩
    · exfalso
      by_cases hMM₀ : M = M₀
      · have heq : h '' ((univ : Set RP2) ×ˢ L) = h '' (L₀ ×ˢ (univ : Set RP2)) := by
          rw [himg, hL₀img, hMM₀]
        exact left_ne_right hL₀ hL (h.injective.image_injective heq).symm
      · have hsf : SameFactor (M₀ ×ˢ (univ : Set RP2)) (M ×ˢ (univ : Set RP2)) :=
          sameFactor_left hM₀ hM (Ne.symm hMM₀)
        have hsf' := sameFactor_image_homeo h.symm hsf
        rw [← hL₀img, ← himg] at hsf'
        have himg1 : h.symm '' (h '' (L₀ ×ˢ (univ : Set RP2))) = L₀ ×ˢ univ := by
          ext x; simp [Set.image_image]
        have himg2 : h.symm '' (h '' ((univ : Set RP2) ×ˢ L)) = univ ×ˢ L := by
          ext x; simp [Set.image_image]
        rw [himg1, himg2] at hsf'
        exact not_sameFactor_cross hL₀ hL hsf'
    · exact ⟨M, hM, himg⟩
  have hfst_indep : ∀ p q₁ q₂ : RP2, (h (p, q₁)).1 = (h (p, q₂)).1 := by
    intro p q₁ q₂
    obtain ⟨L₁, L₂, hL₁, hL₂, hne12, hinter⟩ := exists_two_lines_inter_singleton p
    obtain ⟨M₁, hM₁, himg1⟩ := hleft_pres L₁ hL₁
    obtain ⟨M₂, hM₂, himg2⟩ := hleft_pres L₂ hL₂
    have hMne : M₁ ≠ M₂ := fun hEq ↦ by
      have : h '' (L₁ ×ˢ (univ : Set RP2)) = h '' (L₂ ×ˢ (univ : Set RP2)) := by
        rw [himg1, himg2, hEq]
      have h12 := h.injective.image_injective this
      apply hne12
      ext x
      have : (x, aff 0 0) ∈ L₁ ×ˢ (univ : Set RP2) ↔
          (x, aff 0 0) ∈ L₂ ×ˢ (univ : Set RP2) := by rw [h12]
      simpa using this
    obtain ⟨a, ha, rfl⟩ := hM₁
    obtain ⟨b, hb, rfl⟩ := hM₂
    obtain ⟨r, hr⟩ := lineSet_inter_eq_singleton ha hb hMne
    have hm1 : p ∈ L₁ ∧ p ∈ L₂ := by
      have : p ∈ L₁ ∩ L₂ := by rw [hinter]; rfl
      exact this
    have h1a : (h (p, q₁)).1 ∈ lineSet a :=
      (himg1 ▸ ⟨(p, q₁), ⟨hm1.1, trivial⟩, rfl⟩ : h (p, q₁) ∈ lineSet a ×ˢ univ).1
    have h1b : (h (p, q₁)).1 ∈ lineSet b :=
      (himg2 ▸ ⟨(p, q₁), ⟨hm1.2, trivial⟩, rfl⟩ : h (p, q₁) ∈ lineSet b ×ˢ univ).1
    have h2a : (h (p, q₂)).1 ∈ lineSet a :=
      (himg1 ▸ ⟨(p, q₂), ⟨hm1.1, trivial⟩, rfl⟩ : h (p, q₂) ∈ lineSet a ×ˢ univ).1
    have h2b : (h (p, q₂)).1 ∈ lineSet b :=
      (himg2 ▸ ⟨(p, q₂), ⟨hm1.2, trivial⟩, rfl⟩ : h (p, q₂) ∈ lineSet b ×ˢ univ).1
    have hr1 : (h (p, q₁)).1 = r := mem_singleton_iff.1 (hr ▸ ⟨h1a, h1b⟩)
    have hr2 : (h (p, q₂)).1 = r := mem_singleton_iff.1 (hr ▸ ⟨h2a, h2b⟩)
    rw [hr1, hr2]
  have hsnd_indep : ∀ p₁ p₂ q : RP2, (h (p₁, q)).2 = (h (p₂, q)).2 := by
    intro p₁ p₂ q
    obtain ⟨L₁, L₂, hL₁, hL₂, hne12, hinter⟩ := exists_two_lines_inter_singleton q
    obtain ⟨M₁, hM₁, himg1⟩ := hright_pres L₁ hL₁
    obtain ⟨M₂, hM₂, himg2⟩ := hright_pres L₂ hL₂
    have hMne : M₁ ≠ M₂ := fun hEq ↦ by
      have : h '' ((univ : Set RP2) ×ˢ L₁) = h '' ((univ : Set RP2) ×ˢ L₂) := by
        rw [himg1, himg2, hEq]
      have h12 := h.injective.image_injective this
      apply hne12
      ext x
      have : (aff 0 0, x) ∈ (univ : Set RP2) ×ˢ L₁ ↔
          (aff 0 0, x) ∈ (univ : Set RP2) ×ˢ L₂ := by rw [h12]
      simpa using this
    obtain ⟨a, ha, rfl⟩ := hM₁
    obtain ⟨b, hb, rfl⟩ := hM₂
    obtain ⟨r, hr⟩ := lineSet_inter_eq_singleton ha hb hMne
    have hm1 : q ∈ L₁ ∧ q ∈ L₂ := by
      have : q ∈ L₁ ∩ L₂ := by rw [hinter]; rfl
      exact this
    have h1a : (h (p₁, q)).2 ∈ lineSet a :=
      (himg1 ▸ ⟨(p₁, q), ⟨trivial, hm1.1⟩, rfl⟩ : h (p₁, q) ∈ univ ×ˢ lineSet a).2
    have h1b : (h (p₁, q)).2 ∈ lineSet b :=
      (himg2 ▸ ⟨(p₁, q), ⟨trivial, hm1.2⟩, rfl⟩ : h (p₁, q) ∈ univ ×ˢ lineSet b).2
    have h2a : (h (p₂, q)).2 ∈ lineSet a :=
      (himg1 ▸ ⟨(p₂, q), ⟨trivial, hm1.1⟩, rfl⟩ : h (p₂, q) ∈ univ ×ˢ lineSet a).2
    have h2b : (h (p₂, q)).2 ∈ lineSet b :=
      (himg2 ▸ ⟨(p₂, q), ⟨trivial, hm1.2⟩, rfl⟩ : h (p₂, q) ∈ univ ×ˢ lineSet b).2
    have hr1 : (h (p₁, q)).2 = r := mem_singleton_iff.1 (hr ▸ ⟨h1a, h1b⟩)
    have hr2 : (h (p₂, q)).2 = r := mem_singleton_iff.1 (hr ▸ ⟨h2a, h2b⟩)
    rw [hr1, hr2]
  let o : RP2 := aff 0 0
  let fFun : RP2 → RP2 := fun p ↦ (h (p, o)).1
  let gFun : RP2 → RP2 := fun q ↦ (h (o, q)).2
  have hfg : ∀ p q : RP2, h (p, q) = (fFun p, gFun q) := fun p q ↦
    Prod.ext (hfst_indep p q o) (hsnd_indep p o q)
  have hf_bij : Bijective fFun := by
    constructor
    · intro p₁ p₂ hp
      have : h (p₁, o) = h (p₂, o) := Prod.ext hp (hsnd_indep p₁ p₂ o)
      exact congrArg Prod.fst (h.injective this)
    · intro p'
      refine ⟨(h.symm (p', o)).1, ?_⟩
      have h1 := hfg (h.symm (p', o)).1 (h.symm (p', o)).2
      rw [Prod.mk.eta, h.apply_symm_apply] at h1
      exact (congrArg Prod.fst h1).symm
  have hg_bij : Bijective gFun := by
    constructor
    · intro q₁ q₂ hq
      have : h (o, q₁) = h (o, q₂) := Prod.ext (hfst_indep o q₁ q₂) hq
      exact congrArg Prod.snd (h.injective this)
    · intro q'
      refine ⟨(h.symm (o, q')).2, ?_⟩
      have h1 := hfg (h.symm (o, q')).1 (h.symm (o, q')).2
      rw [Prod.mk.eta, h.apply_symm_apply] at h1
      exact (congrArg Prod.snd h1).symm
  let fEquiv : RP2 ≃ RP2 := Equiv.ofBijective fFun hf_bij
  let gEquiv : RP2 ≃ RP2 := Equiv.ofBijective gFun hg_bij
  have hsymm_eq : ∀ p' q' : RP2, h.symm (p', q') = (fEquiv.symm p', gEquiv.symm q') :=
    fun p' q' ↦ h.injective (by
      rw [h.apply_symm_apply, hfg]
      exact Prod.ext (fEquiv.apply_symm_apply p').symm (gEquiv.apply_symm_apply q').symm)
  let f : RP2 ≃ₜ RP2 :=
    { toEquiv := fEquiv
      continuous_toFun :=
        continuous_fst.comp (h.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_invFun := by
        have heq : fEquiv.invFun = fun p' ↦ (h.symm (p', o)).1 :=
          funext fun p' ↦ by change fEquiv.symm p' = _; rw [hsymm_eq]
        rw [heq]
        exact continuous_fst.comp (h.symm.continuous.comp (continuous_id.prodMk continuous_const)) }
  let g : RP2 ≃ₜ RP2 :=
    { toEquiv := gEquiv
      continuous_toFun :=
        continuous_snd.comp (h.continuous.comp (continuous_const.prodMk continuous_id))
      continuous_invFun := by
        have heq : gEquiv.invFun = fun q' ↦ (h.symm (o, q')).2 :=
          funext fun q' ↦ by change gEquiv.symm q' = _; rw [hsymm_eq]
        rw [heq]
        exact continuous_snd.comp (h.symm.continuous.comp (continuous_const.prodMk continuous_id)) }
  exact ⟨f, g, hfg⟩

/-- Every autohomeomorphism of `RP2 × RP2` either preserves or swaps the two factors. -/
theorem homeo_splits (h : ProdRP2 ≃ₜ ProdRP2) :
    (∃ f g : RP2 ≃ₜ RP2, ∀ p q : RP2, h (p, q) = (f p, g q)) ∨
    (∃ f g : RP2 ≃ₜ RP2, ∀ p q : RP2, h (p, q) = (g q, f p)) := by
  let L₀ : Set RP2 := lineSet ![1, 0, 0]
  have hL₀ : IsLine L₀ := ⟨![1, 0, 0], fun h' ↦ by
    have := congrFun h' 0; norm_num at this, rfl⟩
  rcases isMaxPropIrred_iff.1 (isMaxPropIrred_image_homeo h (isMaxPropIrred_left hL₀)) with
      ⟨M₀, hM₀, himg⟩ | ⟨M₀, hM₀, himg⟩
  · exact Or.inl (homeo_splits_of_preserves_first h ⟨M₀, hM₀, himg⟩)
  · right
    let h' : ProdRP2 ≃ₜ ProdRP2 := h.trans (Homeomorph.prodComm RP2 RP2)
    have hL₀' : h' '' (L₀ ×ˢ (univ : Set RP2)) = M₀ ×ˢ (univ : Set RP2) := by
      ext ⟨p, q⟩
      constructor
      · rintro ⟨x, hx, hxq⟩
        have hmem : h x ∈ (univ : Set RP2) ×ˢ M₀ := himg ▸ ⟨x, hx, rfl⟩
        have hp : (h x).2 = p := congrArg Prod.fst hxq
        exact ⟨hp ▸ hmem.2, trivial⟩
      · rintro ⟨hpM, _⟩
        have hmem : (q, p) ∈ h '' (L₀ ×ˢ (univ : Set RP2)) := himg ▸ ⟨trivial, hpM⟩
        obtain ⟨x, hx, hxq⟩ := hmem
        refine ⟨x, hx, ?_⟩
        change (h x).swap = (p, q)
        rw [hxq]; rfl
    obtain ⟨f, g, hfg⟩ := homeo_splits_of_preserves_first h' ⟨M₀, hM₀, hL₀'⟩
    refine ⟨f, g, fun p q ↦ ?_⟩
    have h1 := hfg p q
    change ((h (p, q)).2, (h (p, q)).1) = (f p, g q) at h1
    exact Prod.ext (congrArg Prod.snd h1) (congrArg Prod.fst h1)

/-- `ProdRP2` has the homeomorphism fixed-point property. -/
theorem hfpp : HomeomorphismFixedPointProperty ProdRP2 := by
  refine ⟨fun h ↦ ?_⟩
  rcases homeo_splits h with ⟨f, g, hfg⟩ | ⟨f, g, hfg⟩
  · obtain ⟨p, hp⟩ := RealProjectiveCoLine.hfpp.out f
    obtain ⟨q, hq⟩ := RealProjectiveCoLine.hfpp.out g
    exact ⟨(p, q), by rw [hfg, hp, hq]⟩
  · obtain ⟨p, hp⟩ := RealProjectiveCoLine.hfpp.out (f.trans g)
    refine ⟨(p, f p), ?_⟩
    rw [hfg]
    exact Prod.ext hp rfl

/-- `ProdRP2` is not strongly 2-homogeneous. -/
theorem not_stronglyTwoHomogeneous : ¬StronglyTwoHomogeneousSpace ProdRP2 := by
  intro h2
  let a : RP2 := aff 0 0
  let b : RP2 := aff 1 0
  have hab : a ≠ b := fun h ↦ by
    obtain ⟨c, _, hc⟩ := mkPt_eq_iff.1 h
    have h2' : (1 : ℝ) = c * 1 := by simpa [Pi.smul_apply] using congrFun hc 2
    have hc1 : c = 1 := by linarith
    subst hc1
    have h0 : (0 : ℝ) = 1 * 1 := by simpa [Pi.smul_apply] using congrFun hc 0
    norm_num at h0
  have hxne : ((a, a) : ProdRP2) ≠ (a, b) := fun h ↦ hab (congrArg Prod.snd h)
  have hyne : ((a, a) : ProdRP2) ≠ (b, b) := fun h ↦ hab (congrArg Prod.fst h)
  obtain ⟨h, h1, h2'⟩ := h2.out (a, a) (a, b) (a, a) (b, b) hxne hyne
  rcases homeo_splits h with ⟨f, g, hfg⟩ | ⟨f, g, hfg⟩
  · rw [hfg] at h1 h2'
    have hf1 : f a = a := congrArg Prod.fst h1
    have hf2 : f a = b := congrArg Prod.fst h2'
    exact hab (hf1.symm.trans hf2)
  · rw [hfg] at h1 h2'
    have hf1 : f a = a := congrArg Prod.snd h1
    have hf2 : f a = b := congrArg Prod.snd h2'
    exact hab (hf1.symm.trans hf2)

/-- TBE-OP-5116 holds: `RP2 × RP2` is a `T0`, bihomogeneous space with the homeomorphism
fixed-point property that is not strongly 2-homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x103BihomogeneousAndNotStrongly2HomogeneousAndHH5DE226 :=
  ⟨ProdRP2, inferInstance, bihomogeneous, hfpp, not_stronglyTwoHomogeneous, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5116
