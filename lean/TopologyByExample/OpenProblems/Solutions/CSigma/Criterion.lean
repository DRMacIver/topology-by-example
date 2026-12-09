/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CSigma.Restriction

/-!
# A sufficient condition for a dcpo to be `C_σ`-determined

Call a dcpo `D` *lower-closure stable* if the lower closure of every subset closed under directed
suprema is again closed under directed suprema, hence Scott-closed. This file proves that such a
dcpo is `C_σ`-determined (`isCSigmaDetermined_of_lowerClosure`): every dcpo whose lattice of
Scott-closed sets is isomorphic to that of `D` is order-isomorphic to `D`.

The argument combines three steps of Chen and He (*Cσ-unique dcpos: intrinsic characterizations
and counterexamples*, arXiv:2609.40191, preprint):

* the proof of their Proposition 5.3: by Zorn's lemma every element of a Scott-closed set lies
  below a maximal one, the maximal elements form an antichain, and lower-closure stability splits
  a Scott-closed set with two maximal elements into two proper Scott-closed pieces, so nonempty
  irreducible Scott-closed sets are principal (`exists_eq_Iic_of_coprime`);
* the proof of their Theorem 5.4: a sub-dcpo of `D` whose traces determine the Scott-closed sets
  is all of `D`;
* in place of their appeal to the two-element reflection (their Theorems 2.5 and 3.7), a direct
  argument: given an isomorphism `Φ` of Scott-closed-set lattices from `D` to a dcpo `Q`, the
  inverse image under `Φ` of the principal ideal of `y ∈ Q` is a nonempty irreducible Scott-closed
  set of `D`, hence a principal ideal `↓ g y`; then `Φ C = g⁻¹ C` for every Scott-closed `C`, `g`
  is an order embedding whose range is closed under directed suprema, and the previous step shows
  that `g` is onto.

Neither the criterion itself nor the direct argument in the last item is stated in the paper;
they are our own and replace the paper's use of results of He, Lyu, Chen and Kou on the
two-element reflection, which were not read.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CSigma

open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp0221

variable {D : Type} [PartialOrder D]

/-- The lower closure of every subset closed under directed suprema is closed under directed
suprema. -/
def LowerClosureStable (D : Type) [PartialOrder D] : Prop :=
  ∀ T : Set D, DirSupClosed T → DirSupClosed (lowerClosure T : Set D)

/-- Under lower-closure stability, the lower closure of a set closed under directed suprema is
Scott-closed. -/
theorem scottClosed_lowerClosure (h : LowerClosureStable D) {T : Set D} (hT : DirSupClosed T) :
    ScottClosed (lowerClosure T : Set D) :=
  ⟨(lowerClosure T).lower, h T hT⟩

/-- In a dcpo, every element of a Scott-closed set lies below a maximal element of it. -/
theorem exists_le_maximal (hD : IsDcpo D) {C : Set D} (hC : ScottClosed C) {x : D} (hx : x ∈ C) :
    ∃ m, x ≤ m ∧ Maximal (· ∈ C) m := by
  refine zorn_le_nonempty₀ C (fun c hcC hc y hy ↦ ?_) x hx
  have hne : c.Nonempty := ⟨y, hy⟩
  have hdir : DirectedOn (· ≤ ·) c := hc.directedOn
  obtain ⟨s, hs1, hs2⟩ := hD c hne fun a ha b hb ↦ hdir a ha b hb
  exact ⟨s, hC.2 hcC hne hdir ⟨hs1, fun u hu ↦ hs2 u hu⟩, hs1⟩

/-- A set of pairwise incomparable elements is closed under directed suprema. -/
theorem dirSupClosed_of_maximal {C M : Set D} (hM : ∀ m ∈ M, Maximal (· ∈ C) m) :
    DirSupClosed M := by
  intro d hd hne hdir a ha
  obtain ⟨x, hx⟩ := hne
  have hsing : ∀ y ∈ d, y = x := fun y hy ↦ by
    obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
    have h1 := (hM x (hd hx)).eq_of_le (hM z (hd hz)).1 hxz
    have h2 := (hM y (hd hy)).eq_of_le (hM z (hd hz)).1 hyz
    rw [h2, ← h1]
  have : a = x := le_antisymm (ha.2 fun y hy ↦ (hsing y hy).le) (ha.1 hx)
  rw [this]; exact hd hx

/-- Order-theoretic co-primeness of a set with respect to Scott-closed sets. -/
def IsCoprime (C : Set D) : Prop :=
  ∀ A B : Set D, ScottClosed A → ScottClosed B → C ⊆ A ∪ B → C ⊆ A ∨ C ⊆ B

/-- **Chen–He, proof of Proposition 5.3.** In a lower-closure stable dcpo every nonempty
co-prime Scott-closed set is a principal ideal. -/
theorem exists_eq_Iic_of_coprime (hD : IsDcpo D) (h : LowerClosureStable D) {C : Set D}
    (hC : ScottClosed C) (hne : C.Nonempty) (hco : IsCoprime C) : ∃ x, C = Iic x := by
  obtain ⟨c, hc⟩ := hne
  obtain ⟨m, -, hm⟩ := exists_le_maximal hD hC hc
  let M : Set D := {z | Maximal (· ∈ C) z ∧ z ≠ m}
  have hMd : DirSupClosed M := dirSupClosed_of_maximal fun z hz ↦ hz.1
  have hcover : C ⊆ Iic m ∪ (lowerClosure M : Set D) := by
    intro y hy
    obtain ⟨z, hyz, hz⟩ := exists_le_maximal hD hC hy
    by_cases hzm : z = m
    · exact Or.inl (hzm ▸ hyz)
    · exact Or.inr ⟨z, ⟨hz, hzm⟩, hyz⟩
  rcases hco _ _ (scottClosed_Iic m) (scottClosed_lowerClosure h hMd) hcover with h1 | h2
  · exact ⟨m, Subset.antisymm h1 fun y hy ↦ hC.1 hy hm.1⟩
  · obtain ⟨z, ⟨hz, hzm⟩, hmz⟩ := h2 hm.1
    exact absurd (hm.eq_of_le hz.1 hmz).symm hzm

/-- Packaging a Scott-closed set as a closed set of the catalogue's Scott topology. -/
def toClosed (F : Set D) (hF : ScottClosed F) : {F : Set D // IsClosed[scottTop D] F} :=
  ⟨F, isClosed_scottTop_iff.2 hF⟩

/-- **A sufficient condition for `C_σ`-determinacy.** A lower-closure stable dcpo is
`C_σ`-determined. -/
theorem isCSigmaDetermined_of_lowerClosure (hD : IsDcpo D) (h : LowerClosureStable D) :
    IsCSigmaDetermined D := by
  refine ⟨hD, fun Q _ hQ ⟨e, he⟩ ↦ ?_⟩
  -- the inverse of `e` is also an order isomorphism
  have he' : ∀ G₁ G₂, G₁.val ⊆ G₂.val ↔ (e.symm G₁).val ⊆ (e.symm G₂).val := fun G₁ G₂ ↦ by
    have := he (e.symm G₁) (e.symm G₂)
    rwa [Equiv.apply_symm_apply, Equiv.apply_symm_apply, Iff.comm] at this
  let cQ (y : Q) : {F : Set Q // IsClosed[scottTop Q] F} := toClosed (Iic y) (scottClosed_Iic y)
  -- the inverse image of a principal ideal is a principal ideal
  have hprin : ∀ y : Q, ∃ x : D, (e.symm (cQ y)).val = Iic x := by
    intro y
    have hCc : ScottClosed (e.symm (cQ y)).val := isClosed_scottTop_iff.1 (e.symm (cQ y)).property
    refine exists_eq_Iic_of_coprime hD h hCc ?_ ?_
    · by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      have h1 : (e.symm (cQ y)).val ⊆ (e.symm (toClosed (D := Q) ∅ scottClosed_empty)).val := by
        rw [hemp]; exact empty_subset _
      exact ((he' _ _).2 h1 (show y ∈ Iic y from le_rfl) : y ∈ (∅ : Set Q))
    · intro A B hA hB hsub
      let U := toClosed (A ∪ B) (ScottClosed.union hA hB)
      have hW : ScottClosed ((e (toClosed A hA)).val ∪ (e (toClosed B hB)).val) :=
        ScottClosed.union (isClosed_scottTop_iff.1 (e (toClosed A hA)).property)
          (isClosed_scottTop_iff.1 (e (toClosed B hB)).property)
      let W := toClosed _ hW
      have hAZ : (toClosed A hA).val ⊆ (e.symm W).val := by
        rw [he, Equiv.apply_symm_apply]; exact subset_union_left
      have hBZ : (toClosed B hB).val ⊆ (e.symm W).val := by
        rw [he, Equiv.apply_symm_apply]; exact subset_union_right
      have hUZ : U.val ⊆ (e.symm W).val := union_subset hAZ hBZ
      have h1 : (e.symm (cQ y)).val ⊆ U.val := hsub
      have h2 : (cQ y).val ⊆ (e U).val := by
        rw [he', Equiv.symm_apply_apply]; exact h1
      have h3 : (e U).val ⊆ W.val := by
        have := (he U (e.symm W)).1 hUZ
        rwa [Equiv.apply_symm_apply] at this
      rcases h3 (h2 (show y ∈ Iic y from le_rfl)) with hy | hy
      · left
        have hle : (cQ y).val ⊆ (e (toClosed A hA)).val := fun z hz ↦
          (isClosed_scottTop_iff.1 (e (toClosed A hA)).property).1 hz hy
        have := (he' _ _).1 hle
        rwa [Equiv.symm_apply_apply] at this
      · right
        have hle : (cQ y).val ⊆ (e (toClosed B hB)).val := fun z hz ↦
          (isClosed_scottTop_iff.1 (e (toClosed B hB)).property).1 hz hy
        have := (he' _ _).1 hle
        rwa [Equiv.symm_apply_apply] at this
  choose g hg using hprin
  -- `e` is inverse image under `g`
  have hpre : ∀ (F : Set D) (hF : ScottClosed F) (y : Q),
      y ∈ (e (toClosed F hF)).val ↔ g y ∈ F := by
    intro F hF y
    have hcl : ScottClosed (e (toClosed F hF)).val :=
      isClosed_scottTop_iff.1 (e (toClosed F hF)).property
    constructor
    · intro hy
      have hle : (cQ y).val ⊆ (e (toClosed F hF)).val := fun z hz ↦ hcl.1 hz hy
      have := (he' _ _).1 hle
      rw [Equiv.symm_apply_apply, hg] at this
      exact this (show g y ∈ Iic (g y) from le_rfl)
    · intro hy
      have hle : (e.symm (cQ y)).val ⊆ (toClosed F hF).val := by
        rw [hg]; exact fun z hz ↦ hF.1 hz hy
      have := (he' (cQ y) (e (toClosed F hF))).2 (by rwa [Equiv.symm_apply_apply])
      exact this (show y ∈ Iic y from le_rfl)
  -- `g` is an order embedding
  have hemb : ∀ y y' : Q, g y ≤ g y' ↔ y ≤ y' := by
    intro y y'
    rw [← Iic_subset_Iic, ← hg, ← hg, ← he']
    exact Iic_subset_Iic
  have hinj : Function.Injective g := fun y y' hyy ↦
    le_antisymm ((hemb y y').1 hyy.le) ((hemb y' y).1 hyy.ge)
  -- the range of `g` is closed under directed suprema
  have hrange : DirSupClosed (range g) := by
    intro d hd hne hdir a ha
    have hneA : (g ⁻¹' d).Nonempty := by
      obtain ⟨_, hx⟩ := hne
      obtain ⟨y, rfl⟩ := hd hx
      exact ⟨y, hx⟩
    have hdirA : DirectedOn (· ≤ ·) (g ⁻¹' d) := by
      intro y hy y' hy'
      obtain ⟨z, hz, hyz, hyz'⟩ := hdir _ hy _ hy'
      obtain ⟨w, rfl⟩ := hd hz
      exact ⟨w, hz, (hemb _ _).1 hyz, (hemb _ _).1 hyz'⟩
    obtain ⟨s, hs1, hs2⟩ := hQ (g ⁻¹' d) hneA fun x hx y hy ↦ hdirA x hx y hy
    have h1 : a ≤ g s := ha.2 fun x hx ↦ by
      obtain ⟨y, rfl⟩ := hd hx
      exact (hemb _ _).2 (hs1 y hx)
    have hcl : ScottClosed (e (toClosed (Iic a) (scottClosed_Iic a))).val :=
      isClosed_scottTop_iff.1 (e (toClosed (Iic a) (scottClosed_Iic a))).property
    have hsub : g ⁻¹' d ⊆ (e (toClosed (Iic a) (scottClosed_Iic a))).val := fun y hy ↦
      (hpre _ _ y).2 (ha.1 hy)
    have hsin := hcl.2 hsub hneA hdirA ⟨hs1, fun u hu ↦ hs2 u hu⟩
    have h2 : g s ≤ a := (hpre _ _ s).1 hsin
    exact ⟨s, le_antisymm h2 h1⟩
  -- `g` is onto
  have hsurj : Function.Surjective g := by
    intro x
    let T : Set D := range g ∩ Iic x
    have hT : DirSupClosed T := fun d hd hne hdir a ha ↦
      ⟨hrange (fun z hz ↦ (hd hz).1) hne hdir ha, ha.2 fun z hz ↦ (hd hz).2⟩
    have hF := scottClosed_lowerClosure h hT
    have heq : e (toClosed _ hF) = e (toClosed (Iic x) (scottClosed_Iic x)) := by
      apply Subtype.ext
      ext y
      rw [hpre, hpre]
      constructor
      · rintro ⟨t, ⟨-, htx⟩, hyt⟩; exact hyt.trans htx
      · intro hyx; exact ⟨g y, ⟨⟨y, rfl⟩, hyx⟩, le_rfl⟩
    have := congrArg Subtype.val (e.injective heq)
    have hx : x ∈ (lowerClosure T : Set D) := by
      change x ∈ (toClosed _ hF).val
      rw [this]; exact (le_rfl : x ≤ x)
    obtain ⟨t, ⟨⟨y, rfl⟩, hyx⟩, hxy⟩ := hx
    exact ⟨y, le_antisymm hyx hxy⟩
  let φ : Q ≃ D := Equiv.ofBijective g ⟨hinj, hsurj⟩
  refine ⟨φ.symm, fun x x' ↦ ?_⟩
  rw [← hemb, show g (φ.symm x) = x from φ.apply_symm_apply x,
    show g (φ.symm x') = x' from φ.apply_symm_apply x']

/-- **Chen–He, Lemma 5.2 (general form).** A dcpo in which no principal filter contains an
infinite antichain is lower-closure stable. -/
theorem lowerClosureStable_of_antichain (hD : IsDcpo D)
    (hA : ∀ b : D, ∀ M ⊆ Ici b, IsAntichain (· ≤ ·) M → M.Finite) : LowerClosureStable D := by
  classical
  intro T hT d hd hne hdir a ha
  obtain ⟨b0, hb0⟩ := hne
  let d0 := d ∩ Ici b0
  have hd0 : d0 ⊆ d := inter_subset_left
  have hcof : ∀ x ∈ d, ∃ c ∈ d0, x ≤ c := fun x hx ↦ by
    obtain ⟨c, hc, hb0c, hxc⟩ := hdir b0 hb0 x hx
    exact ⟨c, ⟨hc, hb0c⟩, hxc⟩
  have hdir0 : DirectedOn (· ≤ ·) d0 := DirectedOn.of_cofinal hdir hd0 hcof
  have ha0 : IsLUB d0 a := (isLUB_iff_of_cofinal hd0 hcof).2 ha
  let T0 := T ∩ Ici b0
  -- every element of `T0` lies below a maximal element of `T0`
  have hmax : ∀ t ∈ T0, ∃ m, t ≤ m ∧ Maximal (· ∈ T0) m := fun t ht ↦ by
    refine zorn_le_nonempty₀ T0 (fun c hcT hc y hy ↦ ?_) t ht
    have hne : c.Nonempty := ⟨y, hy⟩
    have hcdir : DirectedOn (· ≤ ·) c := hc.directedOn
    obtain ⟨s, hs1, hs2⟩ := hD c hne fun a ha b hb ↦ hcdir a ha b hb
    have hs : IsLUB c s := ⟨hs1, fun u hu ↦ hs2 u hu⟩
    exact ⟨s, ⟨hT (fun z hz ↦ (hcT hz).1) hne hcdir hs, ((hcT hy).2).trans (hs1 y hy)⟩, hs1⟩
  let M := {m | Maximal (· ∈ T0) m}
  have hMfin : M.Finite := hA b0 M (fun m hm ↦ hm.1.2) fun x hx y hy hxy hle ↦
    hxy (hx.eq_of_le hy.1 hle)
  have hcover : ∀ x ∈ d0, ∃ m ∈ M, x ≤ m := fun x hx ↦ by
    obtain ⟨t, htT, hxt⟩ := hd hx.1
    obtain ⟨m, htm, hm⟩ := hmax t ⟨htT, hx.2.trans hxt⟩
    exact ⟨m, hm, hxt.trans htm⟩
  let f : D → D := fun x ↦ if h : ∃ m ∈ M, x ≤ m then h.choose else b0
  obtain ⟨m, hm⟩ := exists_cofinal_fiber hdir0 ⟨b0, hb0, le_rfl⟩ f hMfin.toFinset fun x hx ↦ by
    rw [Set.Finite.mem_toFinset]
    simp only [f, dite_eq_left (hcover x hx)]
    exact (hcover x hx).choose_spec.1
  have hmub : m ∈ upperBounds d0 := fun x hx ↦ by
    obtain ⟨y, hy, hfy, hxy⟩ := hm x hx
    have := (hcover y hy).choose_spec.2
    simp only [f, dite_eq_left (hcover y hy)] at hfy
    rw [hfy] at this
    exact hxy.trans this
  obtain ⟨y, hy, hfy, -⟩ := hm b0 ⟨hb0, le_rfl⟩
  have hmM : m ∈ M := by
    have := (hcover y hy).choose_spec.1
    simp only [f, dite_eq_left (hcover y hy)] at hfy
    rwa [hfy] at this
  exact ⟨m, hmM.1.1, ha0.2 hmub⟩

end TopologyByExample.OpenProblems.Solutions.CSigma
