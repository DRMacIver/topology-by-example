/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Scott
public import TopologyByExample.OpenProblems.Solutions.TbeOp2253.Lattice

/-!
# Reconstructing a dcpo from its lattice of Scott-closed sets

`isCSigmaDetermined_of_gen` is a sufficient condition for a dcpo `D` to be `C_σ`-determined
(every dcpo with an isomorphic lattice of Scott-closed sets is order-isomorphic to `D`):

* every element of `D` is the supremum of a directed set of elements with finite principal
  lower sets, and
* every irreducible Scott-closed set of `D` that is bounded above has a supremum.

This is a variant of the local reconstruction theorem of Chen and He (*Cσ-unique dcpos:
intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint, Theorem 4.3, read
directly), which asks for local domination and for generators whose principal ideals are
`C_σ`-unique. We use instead generators with finite principal ideals, and the second condition
(boundedly irreducible sets have suprema) in place of local domination. The argument is our
own streamlining of theirs, phrased with the order-theoretic notions of
`TbeOp2253.Lattice` on the poset `Cl X` of Scott-closed sets:

* in every poset, principal ideals `↓y` are compact elements of `Cl X` (`isCompactEl_pr`);
* under the second condition, compact elements of `Cl D` are principal ideals
  (`exists_eq_pr_of_isCompactEl`): the family of irreducible closed sets below a principal ideal
  `↓z` with `z ∈ C` is closed under directed suprema, and contains a set above `C`;
* a join-prime closed set with finitely many closed subsets is a principal ideal
  (`exists_eq_pr_of_finite`).

Given an isomorphism `Φ : Cl D ≃o Cl Q`, the inverse image of each `↓y` is a compact element,
hence `↓ g y`; `g` is an order embedding, and the generators show that `g` is onto.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2253

open TopologyByExample.OpenProblems.QagtPartQ3 TopologyByExample.OpenProblems.Solutions.TbeOp0221

variable {X : Type} [PartialOrder X]

/-- The Scott-closed subsets of `X`, ordered by inclusion. -/
abbrev Cl (X : Type) [PartialOrder X] : Type := {F : Set X // IsClosed[scottTop X] F}

/-- The underlying set of an element of `Cl X` is Scott-closed. -/
theorem Cl.scottClosed (F : Cl X) : ScottClosed F.val := isClosed_scottTop_iff.1 F.property

/-- Packaging a Scott-closed set as an element of `Cl X`. -/
def Cl.mk (F : Set X) (hF : ScottClosed F) : Cl X := ⟨F, isClosed_scottTop_iff.2 hF⟩

/-- The union of two Scott-closed sets is Scott-closed. -/
theorem scottClosed_union {A B : Set X} (hA : ScottClosed A) (hB : ScottClosed B) :
    ScottClosed (A ∪ B) :=
  isClosed_scottTop_iff.1 (@IsClosed.union X A B (scottTop X) (isClosed_scottTop_iff.2 hA)
    (isClosed_scottTop_iff.2 hB))

/-- The empty set is Scott-closed. -/
theorem scottClosed_empty' : ScottClosed (∅ : Set X) :=
  isClosed_scottTop_iff.1 (@isClosed_empty X (scottTop X))

/-- The principal ideal of `x` as an element of `Cl X`. -/
def pr (x : X) : Cl X := Cl.mk (Iic x) (scottClosed_Iic x)

/-- `↓x ⊆ F` exactly when `x ∈ F`. -/
theorem pr_le_iff_mem {x : X} {F : Cl X} : pr x ≤ F ↔ x ∈ F.val :=
  ⟨fun h ↦ h (le_refl x), fun h _ hy ↦ F.scottClosed.1 hy h⟩

/-- Principal ideals are ordered as their generators. -/
theorem pr_le_pr {x y : X} : pr x ≤ pr y ↔ x ≤ y :=
  Iic_subset_Iic

/-- `pr` is injective. -/
theorem pr_injective : Injective (pr : X → Cl X) := fun _ _ h ↦
  Iic_inj.1 (congrArg Subtype.val h)

/-- The union is a least upper bound of two Scott-closed sets. -/
theorem isLUB_pair_cl (A B : Cl X) :
    IsLUB ({A, B} : Set (Cl X)) (Cl.mk (A.val ∪ B.val) (scottClosed_union A.scottClosed
      B.scottClosed)) := by
  refine ⟨?_, fun G hG ↦ ?_⟩
  · rintro F (rfl | rfl)
    · exact subset_union_left (s := F.val)
    · exact subset_union_right (t := F.val)
  · exact union_subset (hG (mem_insert A _)) (hG (mem_insert_of_mem A rfl))

/-- Every family of Scott-closed sets has a least upper bound. -/
theorem exists_isLUB_cl (𝓕 : Set (Cl X)) : ∃ S : Cl X, IsLUB 𝓕 S := by
  let S : Cl X := ⟨⋂₀ {G | IsClosed[scottTop X] G ∧ ∀ A ∈ 𝓕, A.val ⊆ G},
    @isClosed_sInter X (scottTop X) _ fun _ hG ↦ hG.1⟩
  refine ⟨S, fun A hA ↦ subset_sInter fun G hG ↦ hG.2 A hA, fun G hG ↦ ?_⟩
  exact sInter_subset_of_mem ⟨G.property, fun A hA ↦ hG hA⟩

/-- **Chen–He, Lemma 2.2.** The principal ideal of the supremum of a nonempty directed set is
the least upper bound of the principal ideals of its elements. -/
theorem isLUB_pr_image {B : Set X} (hne : B.Nonempty) (hdir : DirectedOn (· ≤ ·) B) {s : X}
    (hs : IsLUB B s) : IsLUB (pr '' B) (pr s) := by
  refine ⟨?_, fun G hG ↦ ?_⟩
  · rintro _ ⟨b, hb, rfl⟩
    exact pr_le_pr.2 (hs.1 hb)
  · have hB : B ⊆ G.val := fun b hb ↦ pr_le_iff_mem.1 (hG (mem_image_of_mem pr hb))
    exact pr_le_iff_mem.2 (G.scottClosed.2 hB hne hdir hs)

/-- The image of a directed set under a monotone map is directed. -/
theorem directedOn_image_of_monotone {Y Z : Type*} [Preorder Y] [Preorder Z] {f : Y → Z}
    (hf : Monotone f) {B : Set Y} (hdir : DirectedOn (· ≤ ·) B) :
    DirectedOn (· ≤ ·) (f '' B) := by
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
  exact ⟨f z, mem_image_of_mem f hz, hf hxz, hf hyz⟩

/-- A least upper bound of two Scott-closed sets is their union. -/
theorem eq_union_of_isLUB {A B S : Cl X} (h : IsLUB ({A, B} : Set (Cl X)) S) :
    S.val = A.val ∪ B.val :=
  congrArg Subtype.val (h.unique (isLUB_pair_cl A B))

/-- Principal ideals are join-prime in `Cl X`. -/
theorem isJP_pr (x : X) : IsJP (pr x) := by
  refine ⟨⟨Cl.mk ∅ scottClosed_empty', fun h ↦ h (le_refl x)⟩, fun b c s hs hle ↦ ?_⟩
  have hx : x ∈ s.val := pr_le_iff_mem.1 hle
  rw [eq_union_of_isLUB hs] at hx
  rcases hx with hx | hx
  · exact Or.inl (pr_le_iff_mem.2 hx)
  · exact Or.inr (pr_le_iff_mem.2 hx)

/-- A join-prime element of `Cl X` is an irreducible Scott-closed set. -/
theorem IsJP.ordIrred {C : Cl X} (h : IsJP C) : OrdIrred C.val := by
  refine ⟨?_, fun F₁ F₂ h₁ h₂ hsub ↦ ?_⟩
  · by_contra hne
    rw [not_nonempty_iff_eq_empty] at hne
    obtain ⟨b, hb⟩ := h.1
    exact hb fun x hx ↦ by rw [hne] at hx; exact absurd hx (notMem_empty x)
  · exact h.2 (Cl.mk F₁ h₁) (Cl.mk F₂ h₂) _ (isLUB_pair_cl _ _) hsub

/-- In every poset, principal ideals are compact elements of `Cl X`. -/
theorem isCompactEl_pr (y : X) : IsCompactEl (pr y) := by
  intro 𝓕 h𝓕 s hs hys
  let Z : Set X := {z | pr z ∈ 𝓕}
  have hZ : ScottClosed Z := by
    refine ⟨fun a b hba ha ↦ h𝓕.lower _ ha _ (isJP_pr b) (pr_le_pr.2 hba), ?_⟩
    intro d hd hne hdir a ha
    refine h𝓕.dir (pr '' d) (image_subset_iff.2 hd) (hne.image pr) ?_ (pr a)
      (isLUB_pr_image hne hdir ha)
    exact directedOn_image_of_monotone (fun _ _ h ↦ pr_le_pr.2 h) hdir
  have hsZ : s ≤ Cl.mk Z hZ := hs.2 fun A hA z hz ↦
    h𝓕.lower A hA (pr z) (isJP_pr z) (pr_le_iff_mem.2 hz)
  exact hsZ (pr_le_iff_mem.1 hys)

/-- **Compact closed sets are principal** when boundedly irreducible Scott-closed sets have
suprema (our form of Chen–He, Proposition 4.1(iii)–(iv) and Step 3 of Theorem 4.3). -/
theorem exists_eq_pr_of_isCompactEl (hD : IsDcpo X)
    (hsc : ∀ A : Set X, ScottClosed A → OrdIrred A → ∀ z, A ⊆ Iic z → ∃ a, IsLUB A a)
    {C : Cl X} (hC : IsCompactEl C) : ∃ z, C = pr z := by
  let 𝓐 : Set (Cl X) := {A | IsJP A ∧ ∃ z ∈ C.val, A ≤ pr z}
  have h𝓐 : IsSClosedFam 𝓐 := by
    refine ⟨fun a ha ↦ ha.1, fun a ha b hb hba ↦ ?_, fun 𝒟 h𝒟 hne hdir S hS ↦ ?_⟩
    · obtain ⟨z, hz, haz⟩ := ha.2
      exact ⟨hb, z, hz, hba.trans haz⟩
    refine ⟨isJP_of_directed hne hdir (fun d hd ↦ (h𝒟 hd).1) hS, ?_⟩
    have hsup : ∀ A ∈ 𝒟, ∃ a ∈ C.val, IsLUB A.val a := by
      intro A hA
      obtain ⟨z, hz, hAz⟩ := (h𝒟 hA).2
      obtain ⟨a, ha⟩ := hsc A.val A.scottClosed (h𝒟 hA).1.ordIrred z hAz
      exact ⟨a, C.scottClosed.1 (ha.2 fun x hx ↦ hAz hx) hz, ha⟩
    have : Nonempty X := ⟨(hsup _ hne.some_mem).choose⟩
    choose! σ hσC hσ using hsup
    have hmono : ∀ A ∈ 𝒟, ∀ A' ∈ 𝒟, A ≤ A' → σ A ≤ σ A' := fun A hA A' hA' hle ↦
      (hσ A hA).2 fun x hx ↦ (hσ A' hA').1 (hle hx)
    have hEdir : DirectedOn (· ≤ ·) (σ '' 𝒟) := by
      rintro _ ⟨A, hA, rfl⟩ _ ⟨A', hA', rfl⟩
      obtain ⟨B, hB, h1, h2⟩ := hdir A hA A' hA'
      exact ⟨σ B, mem_image_of_mem σ hB, hmono A hA B hB h1, hmono A' hA' B hB h2⟩
    obtain ⟨a, ha1, ha2⟩ := hD (σ '' 𝒟) (hne.image σ) fun x hx y hy ↦ hEdir x hx y hy
    have haC : a ∈ C.val := C.scottClosed.2 (image_subset_iff.2 fun A hA ↦ hσC A hA)
      (hne.image σ) hEdir ⟨ha1, fun u hu ↦ ha2 u hu⟩
    refine ⟨a, haC, hS.2 fun A hA x hx ↦ ?_⟩
    exact ((hσ A hA).1 hx).trans (ha1 _ (mem_image_of_mem σ hA))
  obtain ⟨S, hS⟩ := exists_isLUB_cl 𝓐
  have hCS : C ≤ S := fun z hz ↦
    pr_le_iff_mem.1 (hS.1 (⟨isJP_pr z, z, hz, le_refl _⟩ : pr z ∈ 𝓐))
  obtain ⟨-, z, hz, hCz⟩ := hC 𝓐 h𝓐 S hS hCS
  exact ⟨z, le_antisymm hCz (pr_le_iff_mem.2 hz)⟩

/-- A finite nonempty directed set contains its least upper bound. -/
theorem mem_of_finite_directed {d : Set X} (hfin : d.Finite) (hne : d.Nonempty)
    (hdir : DirectedOn (· ≤ ·) d) {a : X} (ha : IsLUB d a) : a ∈ d := by
  obtain ⟨g, hg⟩ := hfin.exists_maximal hne
  have hgr : IsGreatest d g := ⟨hg.1, fun x hx ↦ by
    obtain ⟨c, hc, hgc, hxc⟩ := hdir g hg.1 x hx
    exact hxc.trans (hg.2 hc hgc)⟩
  rw [ha.unique hgr.isLUB]; exact hg.1

/-- A join-prime Scott-closed set with finitely many Scott-closed subsets is a principal
ideal. -/
theorem exists_eq_pr_of_finite {C : Cl X} (hC : IsJP C) (hfin : (Iic C).Finite) :
    ∃ q, C = pr q := by
  have hCfin : C.val.Finite := by
    refine Set.Finite.of_finite_image (f := pr) (hfin.subset ?_) pr_injective.injOn
    rintro _ ⟨x, hx, rfl⟩
    exact pr_le_iff_mem.2 hx
  have hne : C.val.Nonempty := hC.ordIrred.1
  obtain ⟨q, hq⟩ := hCfin.exists_maximal hne
  let T : Set X := C.val \ {q}
  have hT : ScottClosed T := by
    refine ⟨fun a b hba ha ↦ ⟨C.scottClosed.1 hba ha.1, fun hbq ↦ ?_⟩, ?_⟩
    · have hbq' : b = q := hbq
      rw [hbq'] at hba
      exact ha.2 (mem_singleton_iff.2 (le_antisymm (hq.2 ha.1 hba) hba))
    · intro d hd hne' hdir a ha
      exact hd (mem_of_finite_directed ((hCfin.subset sdiff_subset).subset hd) hne' hdir ha)
  have hcov : C ≤ Cl.mk (Iic q ∪ T) (scottClosed_union (scottClosed_Iic q) hT) := by
    intro x hx
    by_cases hxq : x = q
    · exact Or.inl (le_of_eq hxq)
    · exact Or.inr ⟨hx, hxq⟩
  rcases hC.2 (pr q) (Cl.mk T hT) _ (isLUB_pair_cl _ _) hcov with h | h
  · exact ⟨q, le_antisymm h (pr_le_iff_mem.2 hq.1)⟩
  · exact absurd rfl (h hq.1).2

/-- If `↓b` is finite, `pr b` has finitely many elements below it in `Cl X`. -/
theorem finite_Iic_pr {b : X} (h : (Iic b).Finite) : (Iic (pr b)).Finite := by
  refine Set.Finite.of_finite_image (f := Subtype.val) (h.powerset.subset ?_)
    Subtype.val_injective.injOn
  rintro _ ⟨F, hF, rfl⟩
  exact hF

/-- **Reconstruction theorem** (variant of Chen–He, Theorem 4.3). A dcpo in which every element
is a directed supremum of elements with finite principal ideals, and every bounded irreducible
Scott-closed set has a supremum, is `C_σ`-determined. -/
theorem isCSigmaDetermined_of_gen {D : Type} [PartialOrder D] (hD : IsDcpo D)
    (hgen : ∀ x : D, ∃ B : Set D, B.Nonempty ∧ DirectedOn (· ≤ ·) B ∧ IsLUB B x ∧
      ∀ b ∈ B, (Iic b).Finite)
    (hsc : ∀ A : Set D, ScottClosed A → OrdIrred A → ∀ z, A ⊆ Iic z → ∃ a, IsLUB A a) :
    IsCSigmaDetermined D := by
  refine ⟨hD, fun Q _ hQ ⟨e, he⟩ ↦ ?_⟩
  let Φ : Cl D ≃o Cl Q := ⟨e, fun {a b} ↦ (he a b).symm⟩
  have hg : ∀ y : Q, ∃ x : D, Φ.symm (pr y) = pr x := fun y ↦
    exists_eq_pr_of_isCompactEl hD hsc ((isCompactEl_pr y).map Φ.symm)
  choose g hg using hg
  have hemb : ∀ y y' : Q, g y ≤ g y' ↔ y ≤ y' := by
    intro y y'
    rw [← pr_le_pr, ← hg, ← hg, Φ.symm.le_iff_le, pr_le_pr]
  have hsurj : Surjective g := by
    intro x
    obtain ⟨B, hne, hdir, hB, hfin⟩ := hgen x
    have hb : ∀ b ∈ B, ∃ q : Q, Φ (pr b) = pr q := fun b hb ↦
      exists_eq_pr_of_finite ((isJP_pr b).map Φ) (finite_Iic_map Φ (finite_Iic_pr (hfin b hb)))
    let B' : Set Q := {q | ∃ b ∈ B, Φ (pr b) = pr q}
    have himg : Φ '' (pr '' B) = pr '' B' := by
      ext F
      constructor
      · rintro ⟨_, ⟨b, hb', rfl⟩, rfl⟩
        obtain ⟨q, hq⟩ := hb b hb'
        exact ⟨q, ⟨b, hb', hq⟩, hq.symm⟩
      · rintro ⟨q, ⟨b, hb', hq⟩, rfl⟩
        exact ⟨pr b, mem_image_of_mem pr hb', hq⟩
    have hne' : B'.Nonempty := by
      obtain ⟨b, hb'⟩ := hne
      obtain ⟨q, hq⟩ := hb b hb'
      exact ⟨q, b, hb', hq⟩
    have hdir' : DirectedOn (· ≤ ·) B' := by
      rintro q ⟨b, hb₁, hq⟩ q' ⟨b', hb₁', hq'⟩
      obtain ⟨c, hc, hbc, hbc'⟩ := hdir b hb₁ b' hb₁'
      obtain ⟨r, hr⟩ := hb c hc
      refine ⟨r, ⟨c, hc, hr⟩, ?_, ?_⟩
      · change q ≤ r
        rw [← pr_le_pr, ← hq, ← hr, Φ.le_iff_le, pr_le_pr]; exact hbc
      · change q' ≤ r
        rw [← pr_le_pr, ← hq', ← hr, Φ.le_iff_le, pr_le_pr]; exact hbc'
    obtain ⟨w, hw1, hw2⟩ := hQ B' hne' fun x hx y hy ↦ hdir' x hx y hy
    have h1 : IsLUB (pr '' B') (pr w) := isLUB_pr_image hne' hdir' ⟨hw1, fun u hu ↦ hw2 u hu⟩
    have h2 : IsLUB (pr '' B') (Φ (pr x)) := by
      rw [← himg, Φ.isLUB_image']; exact isLUB_pr_image hne hdir hB
    have h3 : Φ (pr x) = pr w := h2.unique h1
    refine ⟨w, pr_injective ?_⟩
    rw [← hg w, ← h3, Φ.symm_apply_apply]
  have hinj : Injective g := fun y y' h ↦
    le_antisymm ((hemb y y').1 h.le) ((hemb y' y).1 h.ge)
  let φ : Q ≃ D := Equiv.ofBijective g ⟨hinj, hsurj⟩
  refine ⟨φ.symm, fun x x' ↦ ?_⟩
  rw [← hemb, show g (φ.symm x) = x from φ.apply_symm_apply x,
    show g (φ.symm x') = x' from φ.apply_symm_apply x']

end TopologyByExample.OpenProblems.Solutions.TbeOp2253
