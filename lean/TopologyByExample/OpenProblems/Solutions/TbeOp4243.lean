/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# TBE-OP-4243: Existence of `k`-weakly `n`-dimensional topological spaces

We prove `QagtPartQ2.MegaritisIliadisKWeaklyNDimSpace` (Megaritis, QAGT 35(2), Question 5.9, p. 86):
for all `1 < k ≤ n`, there exists a `k`-weakly `n`-dimensional topological space `X`, i.e. a space
whose iterated dimensional kernels `K_0 = X`, `K_{i+1} = K(K_i)` satisfy `ind(K_j) = n - j` for all
`0 ≤ j ≤ k`.

## Construction

We construct an inductive family of finite Alexandroff `T₀`-spaces `PosetTop (WeakNDimType k n)`
(equipped with the upper-set topology of a finite partial order with maximum `weakTop k n`) for all
`k ≤ n`:

- Base `k = 0`: the `(n + 1)`-element chain `Fin (n + 1)` with maximum `Fin.last n`, which has
  `ind = n` and whose punctured complement `Fin (n + 1) \ {⊤}` has `ind ≤ n - 1`.
- Step `k + 1` (with `k + 1 ≤ n`): the disjoint sum `Fin n ⊕ WeakNDimType k (n - 1)` where every
  element of `Fin n` is placed strictly below the maximum `⊤` of `WeakNDimType k (n - 1)` and
  incomparable with all other elements of `WeakNDimType k (n - 1)`.
  - Every `y ∈ WeakNDimType k (n - 1)` has `frontier (Ici (inr y)) = Fin n ⊔ frontier_Y (Ici y)`,
    whose two clopen pieces have `ind = n - 1` and `ind ≤ n - 2`, giving `ind_{inr y} = n`.
  - Every `i ∈ Fin n` has `frontier (Ici (inl i)) = {j < i} ⊔ (Y \ {⊤})`, whose two clopen pieces
    each have `ind ≤ n - 2`, giving `ind_{inl i} ≤ n - 1`.
  - Hence `ind(X) = n` and the dimensional kernel `K(X)` is precisely `range Sum.inr ≃ₜ Y`,
    completing the induction.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4243

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2
open Set Topology

/-! ### General `SmallInductiveDimLe` and `SmallIndAtLe` lemmas -/

/-- Homeomorphism between `frontier V` and `frontier (e '' V)` induced by `e : X ≃ₜ Y`. -/
def homeomorphFrontier {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (V : Set X) : ↥(frontier V) ≃ₜ ↥(frontier (e '' V)) where
  toFun z := ⟨e z.val, by rw [← e.image_frontier]; exact mem_image_of_mem e z.property⟩
  invFun w := ⟨e.symm w.val, by
    have hw : w.val ∈ e '' frontier V := by rw [e.image_frontier]; exact w.property
    obtain ⟨z, hz, hzeq⟩ := hw
    simpa [← hzeq] using hz⟩
  left_inv z := Subtype.ext (e.symm_apply_apply z.val)
  right_inv w := Subtype.ext (e.apply_symm_apply w.val)
  continuous_toFun := (e.continuous.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (e.symm.continuous.comp continuous_subtypeVal).subtype_mk _

/-- `SmallInductiveDimLe` is invariant under homeomorphisms. -/
lemma smallInductiveDimLe_of_homeomorph :
    ∀ (d : ℕ) {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X ≃ₜ Y) → SmallInductiveDimLe d X → SmallInductiveDimLe d Y
  | 0, _, _, _, _, e, hX => by
    intro y U hUo hyU
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := hX (e.symm y) (e ⁻¹' U) (hUo.preimage e.continuous)
      (by simpa using hyU)
    refine ⟨e '' V, e.isOpenMap V hVo, ⟨e.symm y, hxV, e.apply_symm_apply y⟩, ?_, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩; exact hVsub hx
    · rw [← e.image_frontier, hVfr, image_empty]
  | d + 1, _, _, _, _, e, hX => by
    intro y U hUo hyU
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := hX (e.symm y) (e ⁻¹' U) (hUo.preimage e.continuous)
      (by simpa using hyU)
    refine ⟨e '' V, e.isOpenMap V hVo, ⟨e.symm y, hxV, e.apply_symm_apply y⟩, ?_,
      smallInductiveDimLe_of_homeomorph d (homeomorphFrontier e V) hVfr⟩
    rintro _ ⟨x, hx, rfl⟩; exact hVsub hx

/-- `SmallIndAtLe` is transported forward by a homeomorphism. -/
lemma smallIndAtLe_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (x : X) : ∀ (d : ℕ), SmallIndAtLe d X x → SmallIndAtLe d Y (e x)
  | 0, hx => by
    intro U hUo hyU
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := hx (e ⁻¹' U) (hUo.preimage e.continuous) hyU
    refine ⟨e '' V, e.isOpenMap V hVo, ⟨x, hxV, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨z, hz, rfl⟩; exact hVsub hz
    · rw [← e.image_frontier, hVfr, image_empty]
  | d + 1, hx => by
    intro U hUo hyU
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := hx (e ⁻¹' U) (hUo.preimage e.continuous) hyU
    refine ⟨e '' V, e.isOpenMap V hVo, ⟨x, hxV, rfl⟩, ?_,
      smallInductiveDimLe_of_homeomorph d (homeomorphFrontier e V) hVfr⟩
    rintro _ ⟨z, hz, rfl⟩; exact hVsub hz

/-- `SmallIndAtLe` is invariant under homeomorphisms. -/
lemma smallIndAtLe_iff_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (x : X) (d : ℕ) : SmallIndAtLe d X x ↔ SmallIndAtLe d Y (e x) :=
  ⟨smallIndAtLe_of_homeomorph e x d, fun h ↦ by
    simpa using smallIndAtLe_of_homeomorph e.symm (e x) d h⟩

/-- `SmallIndEq` is invariant under homeomorphisms. -/
lemma smallIndEq_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (d : ℕ) (h : SmallIndEq d X) : SmallIndEq d Y := by
  refine ⟨smallInductiveDimLe_of_homeomorph d e h.1, fun hd ↦ ?_, fun m hm hmY ↦ ?_⟩
  · obtain ⟨x⟩ := h.2.1 hd
    exact ⟨e x⟩
  · exact h.2.2 m hm (smallInductiveDimLe_of_homeomorph m e.symm hmY)

/-- `SmallInductiveDimLe d` holds for any empty space. -/
lemma smallInductiveDimLe_empty {X : Type} [TopologicalSpace X] [IsEmpty X] :
    ∀ d : ℕ, SmallInductiveDimLe d X
  | 0 => fun x ↦ isEmptyElim x
  | _ + 1 => fun x ↦ isEmptyElim x

/-- `SmallInductiveDimLe` is monotone in `d`. -/
lemma smallInductiveDimLe_mono :
    ∀ (d : ℕ) {X : Type} [TopologicalSpace X],
      SmallInductiveDimLe d X → SmallInductiveDimLe (d + 1) X
  | 0, _, _, hX => by
    intro x U hUo hxU
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := hX x U hUo hxU
    refine ⟨V, hVo, hxV, hVsub, ?_⟩
    intro z
    have hz : z.val ∈ (∅ : Set _) := hVfr ▸ z.property
    exact False.elim hz
  | d + 1, _, _, hX => by
    intro x U hUo hxU
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := hX x U hUo hxU
    exact ⟨V, hVo, hxV, hVsub, smallInductiveDimLe_mono d hVfr⟩

/-- `SmallInductiveDimLe` is monotone under `d₁ ≤ d₂`. -/
lemma smallInductiveDimLe_of_le {X : Type} [TopologicalSpace X] {d₁ d₂ : ℕ}
    (hle : d₁ ≤ d₂) (h : SmallInductiveDimLe d₁ X) : SmallInductiveDimLe d₂ X := by
  induction hle with
  | refl => exact h
  | step _ ih => exact smallInductiveDimLe_mono _ ih

/-- If `A` is clopen in `X`, then `frontier (Subtype.val '' V) = Subtype.val '' frontier V`. -/
lemma frontier_image_subtype_of_clopen {X : Type} [TopologicalSpace X] {A : Set X}
    (hA : IsClopen A) (V : Set ↥A) :
    frontier ((Subtype.val : ↥A → X) '' V) = (Subtype.val : ↥A → X) '' frontier V := by
  have hcl : closure ((Subtype.val : ↥A → X) '' V) = (Subtype.val : ↥A → X) '' closure V := by
    rw [hA.isClosed.isClosedEmbedding_subtypeVal.closure_image_eq]
  have hint : interior ((Subtype.val : ↥A → X) '' V) = (Subtype.val : ↥A → X) '' interior V := by
    apply subset_antisymm
    · intro x hx
      have hxA : x ∈ A := by
        obtain ⟨a, _, rfl⟩ := interior_subset hx
        exact a.property
      refine ⟨⟨x, hxA⟩, ?_, rfl⟩
      rw [mem_interior_iff_mem_nhds] at hx ⊢
      have hpre : (Subtype.val : ↥A → X) ⁻¹' ((Subtype.val : ↥A → X) '' V) = V :=
        preimage_image_eq V Subtype.val_injective
      rw [← hpre]
      exact continuous_subtypeVal.continuousAt.preimage_mem_nhds hx
    · rintro _ ⟨a, ha, rfl⟩
      have hopen : IsOpen ((Subtype.val : ↥A → X) '' interior V) :=
        hA.isOpen.isOpenEmbedding_subtypeVal.isOpenMap _ isOpen_interior
      exact interior_maximal (image_mono interior_subset) hopen ⟨a, ha, rfl⟩
  rw [frontier, frontier, hcl, hint, image_sdiff Subtype.val_injective]

/-- Homeomorphism between `↥S` and `↥(Subtype.val '' S)` for any subset `S` of a subtype `↥A`. -/
def subtypeImageHomeomorph {X : Type} [TopologicalSpace X] {A : Set X} (S : Set ↥A) :
    ↥S ≃ₜ ↥((Subtype.val : ↥A → X) '' S) where
  toFun w := ⟨w.val.val, mem_image_of_mem Subtype.val w.property⟩
  invFun z :=
    ⟨⟨z.val, by obtain ⟨b, _, hbz⟩ := z.property; exact hbz ▸ b.property⟩, by
      obtain ⟨b, hb, hbz⟩ := z.property
      have heq : (⟨z.val, hbz ▸ b.property⟩ : ↥A) = b := Subtype.ext hbz.symm
      exact heq ▸ hb⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

/-- `SmallInductiveDimLe d` passes to any clopen subspace. -/
lemma smallInductiveDimLe_of_clopen {X : Type} [TopologicalSpace X] {A : Set X}
    (hA : IsClopen A) (d : ℕ) (hX : SmallInductiveDimLe d X) : SmallInductiveDimLe d ↥A := by
  cases d with
  | zero =>
    intro a U hUo haU
    let U' : Set X := (Subtype.val : ↥A → X) '' U
    have hU'o : IsOpen U' := hA.isOpen.isOpenEmbedding_subtypeVal.isOpenMap U hUo
    obtain ⟨V, hVo, haV, hVsub, hVfr⟩ := hX a.val U' hU'o ⟨a, haU, rfl⟩
    let V' : Set ↥A := Subtype.val ⁻¹' V
    have hV'o : IsOpen V' := hVo.preimage continuous_subtypeVal
    have hV'img : (Subtype.val : ↥A → X) '' V' = V := by
      ext x
      constructor
      · rintro ⟨b, hb, rfl⟩; exact hb
      · intro hxV; obtain ⟨b, _, rfl⟩ := hVsub hxV; exact ⟨b, hxV, rfl⟩
    refine ⟨V', hV'o, haV, ?_, ?_⟩
    · intro b hbV; obtain ⟨c, hcU, hcb⟩ := hVsub hbV; exact Subtype.ext hcb ▸ hcU
    · have himg := frontier_image_subtype_of_clopen hA V'
      rw [hV'img, hVfr] at himg
      exact image_eq_empty.mp himg.symm
  | succ d =>
    intro a U hUo haU
    let U' : Set X := (Subtype.val : ↥A → X) '' U
    have hU'o : IsOpen U' := hA.isOpen.isOpenEmbedding_subtypeVal.isOpenMap U hUo
    obtain ⟨V, hVo, haV, hVsub, hVfr⟩ := hX a.val U' hU'o ⟨a, haU, rfl⟩
    let V' : Set ↥A := Subtype.val ⁻¹' V
    have hV'o : IsOpen V' := hVo.preimage continuous_subtypeVal
    have hV'img : (Subtype.val : ↥A → X) '' V' = V := by
      ext x
      constructor
      · rintro ⟨b, hb, rfl⟩; exact hb
      · intro hxV; obtain ⟨b, _, rfl⟩ := hVsub hxV; exact ⟨b, hxV, rfl⟩
    have hfreq : frontier V = (Subtype.val : ↥A → X) '' frontier V' := by
      rw [← hV'img, frontier_image_subtype_of_clopen hA V']
    have hfr_img : SmallInductiveDimLe d ↥((Subtype.val : ↥A → X) '' frontier V') :=
      hfreq ▸ hVfr
    refine ⟨V', hV'o, haV, ?_,
      smallInductiveDimLe_of_homeomorph d (subtypeImageHomeomorph (frontier V')).symm hfr_img⟩
    intro b hbV; obtain ⟨c, hcU, hcb⟩ := hVsub hbV; exact Subtype.ext hcb ▸ hcU

/-- If `X` is covered by two clopen sets `A` and `B` of `ind ≤ d`, then `ind(X) ≤ d`. -/
lemma smallInductiveDimLe_of_clopen_union {X : Type} [TopologicalSpace X] {A B : Set X}
    (hA : IsClopen A) (hB : IsClopen B) (hAB : A ∪ B = univ) (d : ℕ)
    (hdA : SmallInductiveDimLe d ↥A) (hdB : SmallInductiveDimLe d ↥B) :
    SmallInductiveDimLe d X := by
  have step : ∀ {C : Set X} (hC : IsClopen C) (hdC : SmallInductiveDimLe d ↥C)
      (x : X) (hxC : x ∈ C) (U : Set X) (hUo : IsOpen U) (hxU : x ∈ U),
      match d with
      | 0 => ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ frontier V = ∅
      | d' + 1 => ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
          SmallInductiveDimLe d' ↥(frontier V) := by
    intro C hC hdC x hxC U hUo hxU
    cases d with
    | zero =>
      obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ :=
        hdC ⟨x, hxC⟩ (Subtype.val ⁻¹' U) (hUo.preimage continuous_subtypeVal) hxU
      refine ⟨Subtype.val '' V, hC.isOpen.isOpenEmbedding_subtypeVal.isOpenMap V hVo,
        ⟨⟨x, hxC⟩, hxV, rfl⟩, ?_, ?_⟩
      · rintro _ ⟨a, haV, rfl⟩; exact hVsub haV
      · rw [frontier_image_subtype_of_clopen hC V, hVfr, image_empty]
    | succ d' =>
      obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ :=
        hdC ⟨x, hxC⟩ (Subtype.val ⁻¹' U) (hUo.preimage continuous_subtypeVal) hxU
      have hfreq := frontier_image_subtype_of_clopen hC V
      have hfr_img : SmallInductiveDimLe d' ↥((Subtype.val : ↥C → X) '' frontier V) :=
        smallInductiveDimLe_of_homeomorph d' (subtypeImageHomeomorph (frontier V)) hVfr
      refine ⟨Subtype.val '' V, hC.isOpen.isOpenEmbedding_subtypeVal.isOpenMap V hVo,
        ⟨⟨x, hxC⟩, hxV, rfl⟩, ?_, hfreq ▸ hfr_img⟩
      rintro _ ⟨a, haV, rfl⟩; exact hVsub haV
  cases d with
  | zero =>
    intro x U hUo hxU
    rcases eq_univ_iff_forall.mp hAB x with hxA | hxB
    · exact step hA hdA x hxA U hUo hxU
    · exact step hB hdB x hxB U hUo hxU
  | succ d' =>
    intro x U hUo hxU
    rcases eq_univ_iff_forall.mp hAB x with hxA | hxB
    · exact step hA hdA x hxA U hUo hxU
    · exact step hB hdB x hxB U hUo hxU

/-! ### Wrapper `PosetTop` giving any partial order the Alexandroff upper-set topology -/

/-- Wrapper equipping a partial order `P` with its Alexandroff upper-set topology. -/
structure PosetTop (P : Type) where
  /-- The underlying element of the partial order. -/
  val : P

instance {P : Type} [PartialOrder P] : PartialOrder (PosetTop P) where
  le a b := a.val ≤ b.val
  le_refl _ := le_rfl
  le_trans _ _ _ h1 h2 := le_trans h1 h2
  le_antisymm a b h1 h2 := by cases a; cases b; congr; exact le_antisymm h1 h2

instance {P : Type} [PartialOrder P] : TopologicalSpace (PosetTop P) where
  IsOpen U := IsUpperSet U
  isOpen_univ := isUpperSet_univ
  isOpen_inter _ _ hU hV := hU.inter hV
  isOpen_sUnion _ hS := isUpperSet_sUnion hS

/-- Homeomorphism between a subspace `↥S` of `PosetTop P` and `PosetTop ↥S`. -/
def subtypePosetTopHomeomorph {P : Type} [PartialOrder P] (S : Set (PosetTop P)) :
    ↥S ≃ₜ PosetTop ↥S where
  toFun a := ⟨a⟩
  invFun a := a.val
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by
    rw [continuous_def]
    intro V hVo
    refine isOpen_induced_iff.mpr
      ⟨{x : PosetTop P | ∃ a : ↥S, (⟨a⟩ : PosetTop ↥S) ∈ V ∧ a.val ≤ x}, ?_, ?_⟩
    · rintro x y hxy ⟨a, haV, hax⟩; exact ⟨a, haV, hax.trans hxy⟩
    · ext a
      constructor
      · rintro ⟨b, hbV, hba⟩; exact hVo hba hbV
      · intro haV; exact ⟨a, haV, le_rfl⟩
  continuous_invFun := by
    rw [continuous_def]
    intro V hVo
    obtain ⟨U, hUo, rfl⟩ := isOpen_induced_iff.mp hVo
    intro a b hab ha
    exact hUo hab ha

/-- An order isomorphism induces a homeomorphism between `PosetTop` spaces. -/
def posetTopHomeomorph {P Q : Type} [PartialOrder P] [PartialOrder Q] (e : P ≃o Q) :
    PosetTop P ≃ₜ PosetTop Q where
  toFun a := ⟨e a.val⟩
  invFun b := ⟨e.symm b.val⟩
  left_inv a := by cases a; simp
  right_inv b := by cases b; simp
  continuous_toFun := by
    rw [continuous_def]
    intro U hUo a b hab ha
    exact hUo (e.monotone hab) ha
  continuous_invFun := by
    rw [continuous_def]
    intro U hUo a b hab ha
    exact hUo (e.symm.monotone hab) ha

/-- In `PosetTop P`, `frontier (Ici x)` consists of points below some element of `Ici x` that
are not in `Ici x`. -/
lemma frontier_Ici_posetTop {P : Type} [PartialOrder P] (x : PosetTop P) :
    frontier (Ici x) = {z : PosetTop P | (∃ y : PosetTop P, x ≤ y ∧ z ≤ y) ∧ ¬ x ≤ z} := by
  have hopen : IsOpen (Ici x) := IsUpperSet.Ici x
  rw [frontier, hopen.interior_eq]
  ext z
  simp only [mem_sdiff, mem_closure_iff, mem_Ici, mem_ofPred_eq]
  constructor
  · rintro ⟨hcl, hnot⟩
    refine ⟨?_, hnot⟩
    obtain ⟨y, hyz, hyx⟩ := hcl (Ici z) (IsUpperSet.Ici z) le_rfl
    exact ⟨y, hyx, hyz⟩
  · rintro ⟨⟨y, hxy, hzy⟩, hnot⟩
    refine ⟨?_, hnot⟩
    intro U hUo hzU
    exact ⟨y, hUo hzy hzU, hxy⟩

/-- Characterization of `SmallIndAtLe 0` in `PosetTop P`. -/
lemma smallIndAtLe_zero_posetTop_iff {P : Type} [PartialOrder P] (x : PosetTop P) :
    SmallIndAtLe 0 (PosetTop P) x ↔ frontier (Ici x) = ∅ := by
  constructor
  · intro h
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := h (Ici x) (IsUpperSet.Ici x) le_rfl
    have hVeq : V = Ici x := subset_antisymm hVsub fun y hxy ↦ hVo hxy hxV
    rwa [← hVeq]
  · intro hfr U hUo hxU
    exact ⟨Ici x, IsUpperSet.Ici x, le_rfl, fun y hxy ↦ hUo hxy hxU, hfr⟩

/-- Characterization of `SmallIndAtLe (d + 1)` in `PosetTop P`. -/
lemma smallIndAtLe_succ_posetTop_iff {P : Type} [PartialOrder P] (d : ℕ) (x : PosetTop P) :
    SmallIndAtLe (d + 1) (PosetTop P) x ↔ SmallInductiveDimLe d ↥(frontier (Ici x)) := by
  constructor
  · intro h
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := h (Ici x) (IsUpperSet.Ici x) le_rfl
    have hVeq : V = Ici x := subset_antisymm hVsub fun y hxy ↦ hVo hxy hxV
    subst hVeq
    exact hVfr
  · intro hfr U hUo hxU
    exact ⟨Ici x, IsUpperSet.Ici x, le_rfl, fun y hxy ↦ hUo hxy hxU, hfr⟩

/-- `SmallInductiveDimLe d X ↔ ∀ x, SmallIndAtLe d X x`. -/
lemma smallInductiveDimLe_iff_forall_at {X : Type} [TopologicalSpace X] :
    ∀ d : ℕ, SmallInductiveDimLe d X ↔ ∀ x : X, SmallIndAtLe d X x
  | 0 => Iff.rfl
  | _ + 1 => Iff.rfl

/-- Lifting `SmallIndAtLe d` to `SmallIndAtLe (d + 1)` in `PosetTop P`. -/
lemma smallIndAtLe_mono_posetTop {P : Type} [PartialOrder P] (x : PosetTop P) :
    ∀ d : ℕ, SmallIndAtLe d (PosetTop P) x → SmallIndAtLe (d + 1) (PosetTop P) x
  | 0, h => by
    rw [smallIndAtLe_zero_posetTop_iff] at h
    rw [smallIndAtLe_succ_posetTop_iff]
    have _ : IsEmpty ↥(frontier (Ici x)) :=
      ⟨fun z ↦ by have hz : z.val ∈ (∅ : Set _) := h ▸ z.property; exact hz⟩
    exact smallInductiveDimLe_empty 0
  | d + 1, h => by
    rw [smallIndAtLe_succ_posetTop_iff] at h ⊢
    exact smallInductiveDimLe_mono d h

lemma smallIndAtLe_of_le_posetTop {P : Type} [PartialOrder P] (x : PosetTop P) {d₁ d₂ : ℕ}
    (hle : d₁ ≤ d₂) (h : SmallIndAtLe d₁ (PosetTop P) x) : SmallIndAtLe d₂ (PosetTop P) x := by
  induction hle with
  | refl => exact h
  | step _ ih => exact smallIndAtLe_mono_posetTop x _ ih

/-- Homeomorphism between `↥S` (subspace of `PosetTop P`) and `PosetTop Q` given `e : ↥S ≃o Q`
where `S : Set P` is viewed as `PosetTop.mk '' S`. -/
def subtypePosetTopIsoHomeomorph {P Q : Type} [PartialOrder P] [PartialOrder Q]
    (S : Set (PosetTop P)) (e : ↥S ≃o Q) : ↥S ≃ₜ PosetTop Q :=
  (subtypePosetTopHomeomorph S).trans (posetTopHomeomorph e)

/-! ### Exact `ind` of finite chains `PosetTop (Fin (m + 1))` -/

/-- Exact small inductive dimension of the chain `PosetTop (Fin (m + 1))` is `m`. -/
lemma smallIndEq_fin_succ : ∀ m : ℕ, SmallIndEq m (PosetTop (Fin (m + 1)))
  | 0 => by
    refine ⟨?_, fun _ ↦ ⟨⟨0⟩⟩, fun m hm ↦ (Nat.not_lt_zero m hm).elim⟩
    rw [smallInductiveDimLe_iff_forall_at]
    intro x
    rw [smallIndAtLe_zero_posetTop_iff, frontier_Ici_posetTop]
    ext z
    simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and, not_not]
    intro _
    change x.val ≤ z.val
    rw [Fin.eq_zero x.val, Fin.eq_zero z.val]
  | m + 1 => by
    have ih := smallIndEq_fin_succ m
    refine ⟨?_, by simp, ?_⟩
    · rw [smallInductiveDimLe_iff_forall_at]
      intro i
      rw [smallIndAtLe_succ_posetTop_iff]
      have hfr : ∀ z : PosetTop (Fin (m + 2)), z ∈ frontier (Ici i) ↔ z.val < i.val := by
        intro z
        rw [frontier_Ici_posetTop]
        simp only [mem_ofPred_eq]
        constructor
        · intro h; exact lt_of_not_ge (show ¬ i.val ≤ z.val from h.2)
        · intro hzi
          exact ⟨⟨i, le_rfl, show z.val ≤ i.val from le_of_lt hzi⟩,
            show ¬ i.val ≤ z.val from not_le_of_gt hzi⟩
      cases hi : i.val.val with
      | zero =>
        have _ : IsEmpty ↥(frontier (Ici i)) := ⟨fun z ↦ by
          have hz : z.val.val.val < i.val.val := (hfr z.val).mp z.property
          rw [hi] at hz
          exact Nat.not_lt_zero _ hz⟩
        exact smallInductiveDimLe_empty m
      | succ r =>
        have hr_le : r ≤ m := by
          have : r + 1 < m + 2 := hi ▸ i.val.isLt
          omega
        let e : ↥(frontier (Ici i)) ≃o Fin (r + 1) :=
          { toFun := fun z ↦ ⟨z.val.val.val, by
              have hz : z.val.val < i.val := (hfr z.val).mp z.property
              exact hi ▸ hz⟩
            invFun := fun k ↦ ⟨⟨⟨k.val, by omega⟩⟩, (hfr _).mpr (by
              change k.val < i.val.val; omega)⟩
            left_inv := fun z ↦ by
              cases z with
              | mk a ha =>
                cases a with
                | mk x =>
                  exact Subtype.ext (congrArg PosetTop.mk (Fin.ext rfl))
            right_inv := fun _ ↦ Fin.ext rfl
            map_rel_iff' := fun {_ _} ↦ Iff.rfl }
        exact smallInductiveDimLe_of_le hr_le
          (smallInductiveDimLe_of_homeomorph r (subtypePosetTopIsoHomeomorph _ e).symm
            (smallIndEq_fin_succ r).1)
    · intro k hk hdim
      have hle : k ≤ m := Nat.lt_succ_iff.mp hk
      have hdim_m := smallInductiveDimLe_of_le hle hdim
      have hlast := (smallInductiveDimLe_iff_forall_at m).mp hdim_m ⟨Fin.last (m + 1)⟩
      have hfr : ∀ z : PosetTop (Fin (m + 2)),
          z ∈ frontier (Ici (⟨Fin.last (m + 1)⟩ : PosetTop (Fin (m + 2)))) ↔
            z.val < Fin.last (m + 1) := by
        intro z
        rw [frontier_Ici_posetTop]
        simp only [mem_ofPred_eq]
        exact ⟨fun h ↦ lt_of_not_ge (show ¬ Fin.last (m + 1) ≤ z.val from h.2),
          fun h ↦ ⟨⟨⟨Fin.last (m + 1)⟩, le_rfl, show z.val ≤ Fin.last (m + 1) from le_of_lt h⟩,
            show ¬ Fin.last (m + 1) ≤ z.val from not_le_of_gt h⟩⟩
      cases m with
      | zero =>
        rw [smallIndAtLe_zero_posetTop_iff] at hlast
        have h0 : (⟨0⟩ : PosetTop (Fin 2)) ∈
            frontier (Ici (⟨Fin.last 1⟩ : PosetTop (Fin 2))) := (hfr _).mpr (by decide)
        rw [hlast] at h0
        exact h0
      | succ m' =>
        rw [smallIndAtLe_succ_posetTop_iff] at hlast
        let e : ↥(frontier (Ici (⟨Fin.last (m' + 2)⟩ : PosetTop (Fin (m' + 3))))) ≃o
            Fin (m' + 2) :=
          { toFun := fun z ↦ ⟨z.val.val.val, (hfr z.val).mp z.property⟩
            invFun := fun k ↦ ⟨⟨⟨k.val, by omega⟩⟩, (hfr _).mpr k.isLt⟩
            left_inv := fun z ↦ by
              cases z with
              | mk a ha =>
                cases a with
                | mk x =>
                  exact Subtype.ext (congrArg PosetTop.mk (Fin.ext rfl))
            right_inv := fun _ ↦ Fin.ext rfl
            map_rel_iff' := fun {_ _} ↦ Iff.rfl }
        have hbad := smallInductiveDimLe_of_homeomorph m' (subtypePosetTopIsoHomeomorph _ e) hlast
        exact ih.2.2 m' (Nat.lt_succ_self m') hbad

/-! ### Inductive poset family `WeakNDimType k n` -/

/-- Inductive carrier for the `k`-weakly `n`-dimensional finite poset (used for `k ≤ n`). -/
def WeakNDimType : ℕ → ℕ → Type
  | 0, n => Fin (n + 1)
  | k + 1, n => Fin n ⊕ WeakNDimType k (n - 1)

/-- Maximum element of `WeakNDimType k n`. -/
def weakTop : ∀ (k n : ℕ), WeakNDimType k n
  | 0, n => Fin.last n
  | k + 1, n => Sum.inr (weakTop k (n - 1))

/-- Order relation on `WeakNDimType k n`. -/
def weakLe : ∀ {k n : ℕ}, WeakNDimType k n → WeakNDimType k n → Prop
  | 0, _, a, b => Fin.val a ≤ Fin.val b
  | _ + 1, _, Sum.inl i, Sum.inl j => i ≤ j
  | k + 1, n, Sum.inl _, Sum.inr y => y = weakTop k (n - 1)
  | _ + 1, _, Sum.inr _, Sum.inl _ => False
  | _ + 1, _, Sum.inr y₁, Sum.inr y₂ => weakLe y₁ y₂

lemma weakLe_top : ∀ {k n : ℕ} (x : WeakNDimType k n), weakLe x (weakTop k n)
  | 0, _, a => Fin.le_last a
  | _ + 1, _, Sum.inl _ => rfl
  | _ + 1, _, Sum.inr y => weakLe_top y

lemma weakLe_refl : ∀ {k n : ℕ} (x : WeakNDimType k n), weakLe x x
  | 0, _, _ => Nat.le_refl _
  | _ + 1, _, Sum.inl _ => le_rfl
  | _ + 1, _, Sum.inr y => weakLe_refl y

lemma weakLe_antisymm :
    ∀ {k n : ℕ} {x y : WeakNDimType k n}, weakLe x y → weakLe y x → x = y
  | 0, _, _, _, h1, h2 => Fin.ext (Nat.le_antisymm h1 h2)
  | _ + 1, _, Sum.inl _, Sum.inl _, h1, h2 => congrArg Sum.inl (le_antisymm h1 h2)
  | _ + 1, _, Sum.inl _, Sum.inr _, _, h2 => False.elim h2
  | _ + 1, _, Sum.inr _, Sum.inl _, h1, _ => False.elim h1
  | _ + 1, _, Sum.inr _, Sum.inr _, h1, h2 => congrArg Sum.inr (weakLe_antisymm h1 h2)

lemma weakLe_trans (k : ℕ) :
    ∀ {n : ℕ} {x y z : WeakNDimType k n}, weakLe x y → weakLe y z → weakLe x z := by
  induction k with
  | zero => exact fun h1 h2 ↦ Nat.le_trans h1 h2
  | succ k ih =>
    intro n x y z h1 h2
    cases x with
    | inl i =>
      cases y with
      | inl j =>
        cases z with
        | inl l => exact le_trans h1 h2
        | inr w => exact h2
      | inr u =>
        cases z with
        | inl l => exact False.elim h2
        | inr w =>
          change u = weakTop k (n - 1) at h1
          change weakLe u w at h2
          subst h1
          exact weakLe_antisymm (weakLe_top w) h2
    | inr u =>
      cases y with
      | inl j => exact False.elim h1
      | inr v =>
        cases z with
        | inl l => exact False.elim h2
        | inr w => exact ih h1 h2

instance instPartialOrderWeakNDim (k n : ℕ) : PartialOrder (WeakNDimType k n) where
  le := weakLe
  le_refl := weakLe_refl
  le_trans := fun _ _ _ ↦ weakLe_trans k
  le_antisymm := fun _ _ ↦ weakLe_antisymm

/-- For any subset `S` of `PosetTop (WeakNDimType (k + 1) (m + 1))` not containing `weakTop`,
`S` decomposes into two clopen pieces corresponding to `Sum.inl` and `Sum.inr`, homeomorphic
to the corresponding subspaces of `PosetTop (Fin (m + 1))` and `PosetTop (WeakNDimType k m)`. -/
lemma split_weak_clopen {k m : ℕ}
    (S : Set (PosetTop (WeakNDimType (k + 1) (m + 1))))
    (hnot : (⟨weakTop (k + 1) (m + 1)⟩ : PosetTop (WeakNDimType (k + 1) (m + 1))) ∉ S) :
    let SA : Set (PosetTop (Fin (m + 1))) := {i | (⟨Sum.inl i.val⟩ : PosetTop _) ∈ S}
    let SB : Set (PosetTop (WeakNDimType k m)) := {y | (⟨Sum.inr y.val⟩ : PosetTop _) ∈ S}
    (∀ d : ℕ, SmallInductiveDimLe d ↥SA → SmallInductiveDimLe d ↥SB →
      SmallInductiveDimLe d ↥S) ∧
    (∀ d : ℕ, SmallInductiveDimLe d ↥S → SmallInductiveDimLe d ↥SA) := by
  intro SA SB
  let X := WeakNDimType (k + 1) (m + 1)
  let Y := WeakNDimType k m
  let A : Set ↥S := {z : ↥S | ∃ i : Fin (m + 1), z.val.val = Sum.inl i}
  let B : Set ↥S := {z : ↥S | ∃ y : Y, z.val.val = Sum.inr y}
  have hAopen : IsOpen A := by
    refine isOpen_induced_iff.mpr
      ⟨{x : PosetTop X | (∃ i : Fin (m + 1), x.val = Sum.inl i) ∨ x.val = weakTop (k + 1) (m + 1)},
        ?_, ?_⟩
    · rintro ⟨x₁⟩ ⟨x₂⟩ hle hx₁
      rcases hx₁ with ⟨i, hi⟩ | htop
      · subst hi
        cases x₂ with
        | inl j => exact Or.inl ⟨j, rfl⟩
        | inr y => exact Or.inr (congrArg Sum.inr hle)
      · subst htop
        cases x₂ with
        | inl j => exact False.elim hle
        | inr y =>
          have hle' : weakLe (weakTop k m) y := hle
          exact Or.inr (congrArg Sum.inr (weakLe_antisymm (weakLe_top y) hle'))
    · ext ⟨⟨x⟩, hxS⟩
      simp only [mem_preimage, mem_ofPred_eq, A]
      constructor
      · rintro (h | htop)
        · exact h
        · exact False.elim (hnot (by cases htop; exact hxS))
      · exact Or.inl
  have hBopen : IsOpen B := by
    refine isOpen_induced_iff.mpr ⟨{x : PosetTop X | ∃ y : Y, x.val = Sum.inr y}, ?_, rfl⟩
    rintro ⟨x₁⟩ ⟨x₂⟩ hle ⟨y₁, hy₁⟩
    subst hy₁
    cases x₂ with
    | inl j => exact False.elim hle
    | inr y₂ => exact ⟨y₂, rfl⟩
  have hBcompl : B = Aᶜ := by
    ext ⟨⟨x⟩, _⟩
    cases x with
    | inl i => simp only [mem_compl_iff, mem_ofPred_eq, A, B, reduceCtorEq, exists_false,
        false_iff, not_not]; exact ⟨i, rfl⟩
    | inr y => simp only [mem_compl_iff, mem_ofPred_eq, A, B, reduceCtorEq, exists_false,
        not_false_eq_true, iff_true]; exact ⟨y, rfl⟩
  have hAcompl : A = Bᶜ := by
    rw [hBcompl, compl_compl]
  have hAclopen : IsClopen A := ⟨by rw [hAcompl]; exact hBopen.isClosed_compl, hAopen⟩
  have hBclopen : IsClopen B := ⟨by rw [hBcompl]; exact hAopen.isClosed_compl, hBopen⟩
  have hAB : A ∪ B = univ := by
    rw [hBcompl, union_compl_self]
  let eA : ↥A ≃ₜ ↥SA :=
    { toFun := fun z ↦ ⟨⟨Classical.choose z.property⟩, by
        rcases z with ⟨⟨⟨x⟩, hxS⟩, hAz⟩
        have hspec : x = Sum.inl (Classical.choose hAz) := Classical.choose_spec hAz
        change (⟨Sum.inl (Classical.choose hAz)⟩ : PosetTop X) ∈ S
        exact hspec ▸ hxS⟩
      invFun := fun a ↦ ⟨⟨⟨Sum.inl a.val.val⟩, a.property⟩, ⟨a.val.val, rfl⟩⟩
      left_inv := fun z ↦ by
        apply Subtype.ext; apply Subtype.ext
        cases z with
        | mk b hb =>
          cases b with
          | mk c hc =>
            cases c with
            | mk x =>
              exact congrArg PosetTop.mk (Classical.choose_spec hb).symm
      right_inv := fun a ↦ by
        apply Subtype.ext
        cases a with
        | mk b hb =>
          cases b with
          | mk i =>
            exact congrArg PosetTop.mk (Sum.inl.inj (Classical.choose_spec
              (⟨i, rfl⟩ : ∃ j, (Sum.inl i : X) = Sum.inl j)).symm)
      continuous_toFun := by
        rw [continuous_induced_rng, continuous_def]
        intro U hUo
        refine isOpen_induced_iff.mpr ⟨Subtype.val ⁻¹'
          {x : PosetTop X | (∃ i : Fin (m + 1), x.val = Sum.inl i ∧ (⟨i⟩ : PosetTop _) ∈ U) ∨
            x.val = weakTop (k + 1) (m + 1)}, ?_, ?_⟩
        · refine isOpen_induced_iff.mpr ⟨_, ?_, rfl⟩
          rintro ⟨x₁⟩ ⟨x₂⟩ hle hx₁
          rcases hx₁ with ⟨i, hi, hiU⟩ | htop
          · subst hi
            cases x₂ with
            | inl j => exact Or.inl ⟨j, rfl, hUo hle hiU⟩
            | inr y => exact Or.inr (congrArg Sum.inr hle)
          · subst htop
            cases x₂ with
            | inl j => exact False.elim hle
            | inr y =>
              have hle' : weakLe (weakTop k m) y := hle
              exact Or.inr (congrArg Sum.inr (weakLe_antisymm (weakLe_top y) hle'))
        · ext ⟨⟨⟨x⟩, hxS⟩, hAz⟩
          simp only [mem_preimage]
          have hspec : x = Sum.inl (Classical.choose hAz) := Classical.choose_spec hAz
          constructor
          · rintro (⟨j, hj, hjU⟩ | htop)
            · have heq : Classical.choose hAz = j := Sum.inl.inj (hspec.symm.trans hj)
              change (⟨Classical.choose hAz⟩ : PosetTop _) ∈ U
              exact heq ▸ hjU
            · exact False.elim (Sum.inl_ne_inr (hspec.symm.trans htop))
          · intro hmem
            exact Or.inl ⟨Classical.choose hAz, hspec, hmem⟩
      continuous_invFun := by
        rw [continuous_induced_rng, continuous_induced_rng, continuous_def]
        intro U hUo
        refine isOpen_induced_iff.mpr
          ⟨{i : PosetTop (Fin (m + 1)) | (⟨Sum.inl i.val⟩ : PosetTop X) ∈ U}, ?_, rfl⟩
        rintro ⟨i₁⟩ ⟨i₂⟩ hle hi₁
        exact hUo hle hi₁ }
  let eB : ↥B ≃ₜ ↥SB :=
    { toFun := fun z ↦ ⟨⟨Classical.choose z.property⟩, by
        rcases z with ⟨⟨⟨x⟩, hxS⟩, hBz⟩
        have hspec : x = Sum.inr (Classical.choose hBz) := Classical.choose_spec hBz
        change (⟨Sum.inr (Classical.choose hBz)⟩ : PosetTop X) ∈ S
        exact hspec ▸ hxS⟩
      invFun := fun b ↦ ⟨⟨⟨Sum.inr b.val.val⟩, b.property⟩, ⟨b.val.val, rfl⟩⟩
      left_inv := fun z ↦ by
        apply Subtype.ext; apply Subtype.ext
        cases z with
        | mk b hb =>
          cases b with
          | mk c hc =>
            cases c with
            | mk x =>
              exact congrArg PosetTop.mk (Classical.choose_spec hb).symm
      right_inv := fun b ↦ by
        apply Subtype.ext
        cases b with
        | mk c hc =>
          cases c with
          | mk y =>
            exact congrArg PosetTop.mk (Sum.inr.inj (Classical.choose_spec
              (⟨y, rfl⟩ : ∃ v, (Sum.inr y : X) = Sum.inr v)).symm)
      continuous_toFun := by
        rw [continuous_induced_rng, continuous_def]
        intro U hUo
        refine isOpen_induced_iff.mpr ⟨Subtype.val ⁻¹'
          {x : PosetTop X | ∃ y : Y, x.val = Sum.inr y ∧ (⟨y⟩ : PosetTop Y) ∈ U}, ?_, ?_⟩
        · refine isOpen_induced_iff.mpr ⟨_, ?_, rfl⟩
          rintro ⟨x₁⟩ ⟨x₂⟩ hle ⟨y₁, hy₁, hy₁U⟩
          subst hy₁
          cases x₂ with
          | inl j => exact False.elim hle
          | inr y₂ => exact ⟨y₂, rfl, hUo hle hy₁U⟩
        · ext ⟨⟨⟨x⟩, hxS⟩, hBz⟩
          simp only [mem_preimage]
          have hspec : x = Sum.inr (Classical.choose hBz) := Classical.choose_spec hBz
          constructor
          · rintro ⟨y, hy, hyU⟩
            have heq : Classical.choose hBz = y := Sum.inr.inj (hspec.symm.trans hy)
            change (⟨Classical.choose hBz⟩ : PosetTop Y) ∈ U
            exact heq ▸ hyU
          · intro hmem
            exact ⟨Classical.choose hBz, hspec, hmem⟩
      continuous_invFun := by
        rw [continuous_induced_rng, continuous_induced_rng, continuous_def]
        intro U hUo
        refine isOpen_induced_iff.mpr ⟨{y : PosetTop Y | (⟨Sum.inr y.val⟩ : PosetTop X) ∈ U},
          ?_, rfl⟩
        rintro ⟨y₁⟩ ⟨y₂⟩ hle hy₁
        exact hUo hle hy₁ }
  refine ⟨fun d hdA hdB ↦ ?_, fun d hdS ↦ ?_⟩
  · exact smallInductiveDimLe_of_clopen_union hAclopen hBclopen hAB d
      (smallInductiveDimLe_of_homeomorph d eA.symm hdA)
      (smallInductiveDimLe_of_homeomorph d eB.symm hdB)
  · exact smallInductiveDimLe_of_homeomorph d eA
      (smallInductiveDimLe_of_clopen hAclopen d hdS)

/-- Lift an `IsKWeaklyNDim k (n - 1)` witness on `Y` across a homeomorphism
`Y ≃ₜ ↥(dimKernelNat n X)`. -/
lemma isKWeaklyNDim_step {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {k n : ℕ} (e : Y ≃ₜ ↥(dimKernelNat n X))
    (hXeq : SmallIndEq n X) (hY : IsKWeaklyNDim k (n - 1) Y) :
    IsKWeaklyNDim (k + 1) n X := by
  obtain ⟨KY, hKY0, hKYstep, hKYdim⟩ := hY
  let emb : Y → X := fun y ↦ (e y).val
  have hemb_inj : Function.Injective emb := Subtype.val_injective.comp e.injective
  let KX : Fin (k + 2) → Set X := Fin.cases univ (fun j ↦ emb '' KY j)
  have hKX_succ : ∀ j : Fin (k + 1), KX j.succ = emb '' KY j := fun _ ↦ rfl
  let hsub_homeo : ∀ j : Fin (k + 1), ↥(KY j) ≃ₜ ↥(KX j.succ) := fun j ↦
    { toFun := fun y ↦ ⟨emb y.val, ⟨y.val, y.property, rfl⟩⟩
      invFun := fun x ↦
        let hx : x.val ∈ emb '' KY j := x.property
        ⟨Classical.choose hx, (Classical.choose_spec hx).1⟩
      left_inv := fun y ↦ Subtype.ext (hemb_inj (Classical.choose_spec
        (⟨y.val, y.property, rfl⟩ : emb y.val ∈ emb '' KY j)).2)
      right_inv := fun x ↦ Subtype.ext (Classical.choose_spec
        (x.property : x.val ∈ emb '' KY j)).2
      continuous_toFun :=
        ((continuous_subtypeVal.comp e.continuous).comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := by
        have hcomp : (fun x : ↥(KX j.succ) ↦
            (Classical.choose (x.property : x.val ∈ emb '' KY j) : Y)) =
            fun x : ↥(KX j.succ) ↦ e.symm ⟨x.val, by
              obtain ⟨y, _, hy⟩ := (x.property : x.val ∈ emb '' KY j)
              exact hy ▸ (e y).property⟩ := by
          funext x
          have hspec := (Classical.choose_spec (x.property : x.val ∈ emb '' KY j)).2
          apply e.injective
          apply Subtype.ext
          rw [e.apply_symm_apply]
          exact hspec
        refine Continuous.subtype_mk ?_ _
        rw [hcomp]
        exact e.symm.continuous.comp (continuous_subtypeVal.subtype_mk _) }
  refine ⟨KX, rfl, ?_, ?_⟩
  · intro i
    refine Fin.cases ?_ ?_ i
    · change emb '' KY 0 =
        (Subtype.val : ↥(univ : Set X) → X) '' dimKernelNat (n - 0) ↥(univ : Set X)
      rw [hKY0, Nat.sub_zero]
      have hrange : emb '' univ = dimKernelNat n X := by
        ext x
        simp only [mem_image, mem_univ, true_and, emb]
        constructor
        · rintro ⟨y, rfl⟩; exact (e y).property
        · intro hx; exact ⟨e.symm ⟨x, hx⟩, congrArg Subtype.val (e.apply_symm_apply ⟨x, hx⟩)⟩
      rw [hrange]
      ext x
      simp only [mem_image, Subtype.exists, mem_univ, exists_true_left]
      let euniv : X ≃ₜ ↥(univ : Set X) := (Homeomorph.Set.univ X).symm
      constructor
      · intro hx
        refine ⟨x, ?_, rfl⟩
        exact ⟨(smallIndAtLe_iff_of_homeomorph euniv x n).mp hx.1,
          fun m hm ↦ mt (smallIndAtLe_iff_of_homeomorph euniv x m).mpr (hx.2 m hm)⟩
      · rintro ⟨x', hx', rfl⟩
        exact ⟨(smallIndAtLe_iff_of_homeomorph euniv x' n).mpr hx'.1,
          fun m hm ↦ mt (smallIndAtLe_iff_of_homeomorph euniv x' m).mp (hx'.2 m hm)⟩
    · intro j
      have hdim_eq : n - j.succ.val = n - 1 - j.val := by
        simp [Fin.val_succ, Nat.sub_sub, Nat.add_comm]
      have hcast : j.succ.castSucc = j.castSucc.succ := rfl
      change emb '' KY j.succ =
        (Subtype.val : ↥(KX j.succ.castSucc) → X) ''
          dimKernelNat (n - j.succ.val) ↥(KX j.succ.castSucc)
      rw [hcast, hKYstep j]
      let eh := hsub_homeo j.castSucc
      have heh_val : ∀ y : ↥(KY j.castSucc), (eh y).val = emb y.val := fun _ ↦ rfl
      ext x
      simp only [mem_image]
      constructor
      · rintro ⟨_, ⟨y, hyK, rfl⟩, rfl⟩
        refine ⟨eh y, ?_, heh_val y⟩
        rw [hdim_eq]
        exact ⟨(smallIndAtLe_iff_of_homeomorph eh y _).mp hyK.1,
          fun m hm ↦ mt (smallIndAtLe_iff_of_homeomorph eh y m).mpr (hyK.2 m hm)⟩
      · rintro ⟨z, hzK, rfl⟩
        let y := eh.symm z
        have hyz : eh y = z := eh.apply_symm_apply z
        have hval : emb y.val = z.val := (heh_val y).symm.trans (congrArg Subtype.val hyz)
        refine ⟨y.val, ⟨y, ?_, rfl⟩, hval⟩
        rw [← hdim_eq]
        rw [← hyz] at hzK
        exact ⟨(smallIndAtLe_iff_of_homeomorph eh y _).mpr hzK.1,
          fun m hm ↦ mt (smallIndAtLe_iff_of_homeomorph eh y m).mp (hzK.2 m hm)⟩
  · intro j
    refine Fin.cases ?_ ?_ j
    · change SmallIndEq (n - 0) ↥(univ : Set X)
      rw [Nat.sub_zero]
      exact smallIndEq_of_homeomorph (Homeomorph.Set.univ X).symm n hXeq
    · intro j'
      have hdim_eq : n - j'.succ.val = n - 1 - j'.val := by
        simp [Fin.val_succ, Nat.sub_sub, Nat.add_comm]
      rw [hdim_eq]
      exact smallIndEq_of_homeomorph (hsub_homeo j') (n - 1 - j'.val) (hKYdim j')

lemma weakNDim_fr_inr_inl {k m : ℕ} (y : WeakNDimType k m) (i : Fin (m + 1)) :
    (⟨Sum.inl i⟩ : PosetTop (WeakNDimType (k + 1) (m + 1))) ∈
      frontier (Ici (⟨Sum.inr y⟩ : PosetTop (WeakNDimType (k + 1) (m + 1)))) := by
  rw [frontier_Ici_posetTop]
  exact ⟨⟨⟨Sum.inr (weakTop k m)⟩, weakLe_top y, rfl⟩, id⟩

lemma weakNDim_fr_inr_inr {k m : ℕ} (y z : WeakNDimType k m) :
    (⟨Sum.inr z⟩ : PosetTop (WeakNDimType (k + 1) (m + 1))) ∈
      frontier (Ici (⟨Sum.inr y⟩ : PosetTop (WeakNDimType (k + 1) (m + 1)))) ↔
      (⟨z⟩ : PosetTop (WeakNDimType k m)) ∈ frontier (Ici (⟨y⟩ : PosetTop (WeakNDimType k m))) := by
  rw [frontier_Ici_posetTop, frontier_Ici_posetTop]
  simp only [mem_ofPred_eq]
  constructor
  · rintro ⟨⟨⟨w⟩, hyw, hzw⟩, hnot⟩
    cases w with
    | inl _ => exact False.elim hyw
    | inr u => exact ⟨⟨⟨u⟩, hyw, hzw⟩, hnot⟩
  · rintro ⟨⟨⟨u⟩, hyu, hzu⟩, hnot⟩
    exact ⟨⟨⟨Sum.inr u⟩, hyu, hzu⟩, hnot⟩

lemma weakNDim_fr_inl_inl {k m : ℕ} (i j : Fin (m + 1)) :
    (⟨Sum.inl j⟩ : PosetTop (WeakNDimType (k + 1) (m + 1))) ∈
      frontier (Ici (⟨Sum.inl i⟩ : PosetTop (WeakNDimType (k + 1) (m + 1)))) ↔ j < i := by
  rw [frontier_Ici_posetTop]
  simp only [mem_ofPred_eq]
  constructor
  · rintro ⟨_, hnot⟩; exact lt_of_not_ge (show ¬ i ≤ j from hnot)
  · intro hji
    exact ⟨⟨⟨Sum.inl i⟩, le_rfl, show j ≤ i from le_of_lt hji⟩,
      show ¬ i ≤ j from not_le_of_gt hji⟩

lemma weakNDim_fr_inl_inr {k m : ℕ} (i : Fin (m + 1)) (y : WeakNDimType k m) :
    (⟨Sum.inr y⟩ : PosetTop (WeakNDimType (k + 1) (m + 1))) ∈
      frontier (Ici (⟨Sum.inl i⟩ : PosetTop (WeakNDimType (k + 1) (m + 1)))) ↔
      y ≠ weakTop k m := by
  rw [frontier_Ici_posetTop]
  simp only [mem_ofPred_eq]
  constructor
  · rintro ⟨_, hnot⟩; exact hnot
  · intro hne; exact ⟨⟨⟨Sum.inr (weakTop k m)⟩, rfl, weakLe_top y⟩, hne⟩

/-- Local small inductive dimension at every point `Sum.inr y` is exactly `m + 1`. -/
lemma weakNDim_inr_at {k m : ℕ} (ihEq : SmallIndEq m (PosetTop (WeakNDimType k m)))
    (y : WeakNDimType k m) :
    SmallIndAtLe (m + 1) (PosetTop (WeakNDimType (k + 1) (m + 1))) ⟨Sum.inr y⟩ ∧
    ¬ SmallIndAtLe m (PosetTop (WeakNDimType (k + 1) (m + 1))) ⟨Sum.inr y⟩ := by
  let X := WeakNDimType (k + 1) (m + 1)
  let Y := WeakNDimType k m
  let F := frontier (Ici (⟨Sum.inr y⟩ : PosetTop X))
  have hnot : (⟨weakTop (k + 1) (m + 1)⟩ : PosetTop X) ∉ F := by
    intro hmem
    change (⟨weakTop (k + 1) (m + 1)⟩ : PosetTop X) ∈
      frontier (Ici (⟨Sum.inr y⟩ : PosetTop X)) at hmem
    rw [frontier_Ici_posetTop] at hmem
    exact hmem.2 (weakLe_top y)
  obtain ⟨hsplit_up, hsplit_down⟩ := split_weak_clopen F hnot
  have hSAeq : {i : PosetTop (Fin (m + 1)) | (⟨Sum.inl i.val⟩ : PosetTop X) ∈ F} = univ :=
    eq_univ_iff_forall.mpr fun i ↦ weakNDim_fr_inr_inl y i.val
  have hSBeq : {z : PosetTop Y | (⟨Sum.inr z.val⟩ : PosetTop X) ∈ F} =
      frontier (Ici (⟨y⟩ : PosetTop Y)) := by
    ext ⟨z⟩; exact weakNDim_fr_inr_inr y z
  have hdimSA : SmallInductiveDimLe m
      ↥({i : PosetTop (Fin (m + 1)) | (⟨Sum.inl i.val⟩ : PosetTop X) ∈ F}) := by
    rw [hSAeq]
    exact smallInductiveDimLe_of_homeomorph m (Homeomorph.Set.univ _).symm
      (smallIndEq_fin_succ m).1
  have hdimSB : SmallInductiveDimLe m
      ↥({z : PosetTop Y | (⟨Sum.inr z.val⟩ : PosetTop X) ∈ F}) := by
    rw [hSBeq]
    have hy_at := (smallInductiveDimLe_iff_forall_at m).mp ihEq.1 ⟨y⟩
    cases m with
    | zero =>
      rw [smallIndAtLe_zero_posetTop_iff] at hy_at
      have _ : IsEmpty ↥(frontier (Ici (⟨y⟩ : PosetTop Y))) :=
        ⟨fun z ↦ by have hz : z.val ∈ (∅ : Set _) := hy_at ▸ z.property; exact hz⟩
      exact smallInductiveDimLe_empty 0
    | succ m' =>
      rw [smallIndAtLe_succ_posetTop_iff] at hy_at
      exact smallInductiveDimLe_mono m' hy_at
  constructor
  · rw [smallIndAtLe_succ_posetTop_iff]
    exact hsplit_up m hdimSA hdimSB
  · cases m with
    | zero =>
      rw [smallIndAtLe_zero_posetTop_iff]
      intro hfeq
      have h0 : (⟨Sum.inl 0⟩ : PosetTop X) ∈ frontier (Ici (⟨Sum.inr y⟩ : PosetTop X)) :=
        weakNDim_fr_inr_inl y 0
      rw [hfeq] at h0
      exact h0
    | succ m' =>
      rw [smallIndAtLe_succ_posetTop_iff]
      intro hFdim
      have hAdim : SmallInductiveDimLe m'
          ↥({i : PosetTop (Fin (m' + 2)) | (⟨Sum.inl i.val⟩ : PosetTop X) ∈ F}) :=
        hsplit_down m' hFdim
      rw [hSAeq] at hAdim
      exact (smallIndEq_fin_succ (m' + 1)).2.2 m' (Nat.lt_succ_self m')
        (smallInductiveDimLe_of_homeomorph m' (Homeomorph.Set.univ _) hAdim)

/-- Local small inductive dimension at every point `Sum.inl i` is at most `m`. -/
lemma weakNDim_inl_at {k m : ℕ}
    (ihPunct : ∀ m' : ℕ, m = m' + 1 →
      SmallInductiveDimLe m' ↥({x : PosetTop (WeakNDimType k m) | x.val ≠ weakTop k m}))
    (ihZero : m = 0 → {x : PosetTop (WeakNDimType k m) | x.val ≠ weakTop k m} = ∅)
    (i : Fin (m + 1)) :
    SmallIndAtLe m (PosetTop (WeakNDimType (k + 1) (m + 1))) ⟨Sum.inl i⟩ := by
  let X := WeakNDimType (k + 1) (m + 1)
  let Y := WeakNDimType k m
  cases m with
  | zero =>
    rw [smallIndAtLe_zero_posetTop_iff]
    ext ⟨x⟩
    simp only [mem_empty_iff_false, iff_false]
    cases x with
    | inl j =>
      rw [weakNDim_fr_inl_inl i j]
      have : j.val < i.val → False := by omega
      exact this
    | inr y =>
      rw [weakNDim_fr_inl_inr i y]
      intro hne
      have hmem : (⟨y⟩ : PosetTop Y) ∈ {u : PosetTop Y | u.val ≠ weakTop k 0} := hne
      rw [ihZero rfl] at hmem
      exact hmem
  | succ m' =>
    rw [smallIndAtLe_succ_posetTop_iff]
    let F := frontier (Ici (⟨Sum.inl i⟩ : PosetTop X))
    have hnot : (⟨weakTop (k + 1) (m' + 2)⟩ : PosetTop X) ∉ F := by
      rw [show (⟨weakTop (k + 1) (m' + 2)⟩ : PosetTop X) = ⟨Sum.inr (weakTop k (m' + 1))⟩
        from rfl, weakNDim_fr_inl_inr]
      exact fun h ↦ h rfl
    obtain ⟨hsplit_up, _⟩ := split_weak_clopen F hnot
    have hSAeq : {j : PosetTop (Fin (m' + 2)) | (⟨Sum.inl j.val⟩ : PosetTop X) ∈ F} =
        {j : PosetTop (Fin (m' + 2)) | j.val < i} := by
      ext ⟨j⟩; exact weakNDim_fr_inl_inl i j
    have hSBeq : {y : PosetTop Y | (⟨Sum.inr y.val⟩ : PosetTop X) ∈ F} =
        {y : PosetTop Y | y.val ≠ weakTop k (m' + 1)} := by
      ext ⟨y⟩; exact weakNDim_fr_inl_inr i y
    have hdimSA : SmallInductiveDimLe m'
        ↥({j : PosetTop (Fin (m' + 2)) | (⟨Sum.inl j.val⟩ : PosetTop X) ∈ F}) := by
      rw [hSAeq]
      cases hi : i.val with
      | zero =>
        have _ : IsEmpty ↥({j : PosetTop (Fin (m' + 2)) | j.val < i}) := ⟨fun z ↦ by
          have hz : z.val.val.val < i.val := z.property
          rw [hi] at hz; exact Nat.not_lt_zero _ hz⟩
        exact smallInductiveDimLe_empty m'
      | succ r =>
        have hr_le : r ≤ m' := by have : r + 1 < m' + 2 := hi ▸ i.isLt; omega
        let eA : ↥({j : PosetTop (Fin (m' + 2)) | j.val < i}) ≃o Fin (r + 1) :=
          { toFun := fun z ↦ ⟨z.val.val.val, by
              have hz : z.val.val < i := z.property
              exact hi ▸ hz⟩
            invFun := fun j ↦ ⟨⟨⟨j.val, by omega⟩⟩, by change j.val < i.val; omega⟩
            left_inv := fun z ↦ by
              cases z with
              | mk a ha =>
                cases a with
                | mk x =>
                  exact Subtype.ext (congrArg PosetTop.mk (Fin.ext rfl))
            right_inv := fun _ ↦ Fin.ext rfl
            map_rel_iff' := fun {_ _} ↦ Iff.rfl }
        exact smallInductiveDimLe_of_le hr_le
          (smallInductiveDimLe_of_homeomorph r (subtypePosetTopIsoHomeomorph _ eA).symm
            (smallIndEq_fin_succ r).1)
    have hdimSB : SmallInductiveDimLe m'
        ↥({y : PosetTop Y | (⟨Sum.inr y.val⟩ : PosetTop X) ∈ F}) := by
      rw [hSBeq]
      exact ihPunct m' rfl
    exact hsplit_up m' hdimSA hdimSB

/-- Main inductive specification for `PosetTop (WeakNDimType k n)` (`k ≤ n`). -/
theorem weakNDim_spec : ∀ (k n : ℕ), k ≤ n →
    SmallIndEq n (PosetTop (WeakNDimType k n)) ∧
    (∀ m : ℕ, n = m + 1 →
      SmallInductiveDimLe m
        ↥({x : PosetTop (WeakNDimType k n) | x.val ≠ weakTop k n})) ∧
    (n = 0 → {x : PosetTop (WeakNDimType k n) | x.val ≠ weakTop k n} = ∅) ∧
    IsKWeaklyNDim k n (PosetTop (WeakNDimType k n))
  | 0, n, _ => by
    let e0 : WeakNDimType 0 n ≃o Fin (n + 1) :=
      { toFun := id, invFun := id, left_inv := fun _ ↦ rfl, right_inv := fun _ ↦ rfl,
        map_rel_iff' := fun {_ _} ↦ Iff.rfl }
    have hEq : SmallIndEq n (PosetTop (WeakNDimType 0 n)) :=
      smallIndEq_of_homeomorph (posetTopHomeomorph e0.symm) n (smallIndEq_fin_succ n)
    refine ⟨hEq, ?_, ?_, ?_⟩
    · intro m hnm
      subst hnm
      let e : ↥({x : PosetTop (WeakNDimType 0 (m + 1)) | x.val ≠ weakTop 0 (m + 1)}) ≃o
          Fin (m + 1) :=
        { toFun := fun z ↦ ⟨(e0 z.val.val).val, by
            have hne : z.val.val ≠ weakTop 0 (m + 1) := z.property
            have hlt : (e0 z.val.val).val < m + 2 := (e0 z.val.val).isLt
            have hne' : (e0 z.val.val).val ≠ m + 1 := fun h ↦ hne (Fin.ext h)
            omega⟩
          invFun := fun k ↦ ⟨⟨⟨k.val, by omega⟩⟩, fun h ↦ by
            have : k.val = m + 1 := congrArg Fin.val h; omega⟩
          left_inv := fun z ↦ by
            cases z with
            | mk a ha =>
              cases a with
              | mk x =>
                exact Subtype.ext (congrArg PosetTop.mk (Fin.ext rfl))
          right_inv := fun _ ↦ Fin.ext rfl
          map_rel_iff' := fun {_ _} ↦ Iff.rfl }
      exact smallInductiveDimLe_of_homeomorph m (subtypePosetTopIsoHomeomorph _ e).symm
        (smallIndEq_fin_succ m).1
    · intro hn0
      subst hn0
      ext ⟨x⟩
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_not]
      exact Fin.eq_zero (e0 x)
    · refine ⟨fun _ ↦ univ, rfl, fun i ↦ Fin.elim0 i, fun j ↦ ?_⟩
      have hj : j = 0 := Fin.eq_zero j
      subst hj
      rw [Fin.val_zero, Nat.sub_zero]
      exact smallIndEq_of_homeomorph (Homeomorph.Set.univ _).symm n hEq
  | k + 1, n, hkn => by
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    have hkm : k ≤ m := by omega
    obtain ⟨ihEq, ihPunct, ihZero, ihWeak⟩ := weakNDim_spec k m hkm
    let X := WeakNDimType (k + 1) (m + 1)
    let Y := WeakNDimType k m
    have h_inr_at := weakNDim_inr_at ihEq
    have h_inl_at := weakNDim_inl_at ihPunct ihZero
    have hXeq : SmallIndEq (m + 1) (PosetTop X) := by
      refine ⟨?_, by simp, ?_⟩
      · rw [smallInductiveDimLe_iff_forall_at]
        rintro ⟨x⟩
        cases x with
        | inl i => exact smallIndAtLe_mono_posetTop _ m (h_inl_at i)
        | inr y => exact (h_inr_at y).1
      · intro d hd hdim
        have hle : d ≤ m := Nat.lt_succ_iff.mp hd
        have hdim_m := smallInductiveDimLe_of_le hle hdim
        exact (h_inr_at (weakTop k m)).2
          ((smallInductiveDimLe_iff_forall_at m).mp hdim_m ⟨Sum.inr (weakTop k m)⟩)
    have hPunct : ∀ m' : ℕ, m + 1 = m' + 1 →
        SmallInductiveDimLe m'
          ↥({x : PosetTop X | x.val ≠ weakTop (k + 1) (m + 1)}) := by
      intro m' hm'
      rcases Nat.succ.inj hm' with rfl
      let P : Set (PosetTop X) := {x | x.val ≠ weakTop (k + 1) (m + 1)}
      have hnot : (⟨weakTop (k + 1) (m + 1)⟩ : PosetTop X) ∉ P := fun h ↦ h rfl
      obtain ⟨hsplit_up, _⟩ := split_weak_clopen P hnot
      have hSAeq : {i : PosetTop (Fin (m + 1)) | (⟨Sum.inl i.val⟩ : PosetTop X) ∈ P} = univ :=
        eq_univ_iff_forall.mpr fun _ ↦ Sum.inl_ne_inr
      have hSBeq : {y : PosetTop Y | (⟨Sum.inr y.val⟩ : PosetTop X) ∈ P} =
          {y : PosetTop Y | y.val ≠ weakTop k m} := by
        ext ⟨y⟩
        change (Sum.inr y : X) ≠ Sum.inr (weakTop k m) ↔ y ≠ weakTop k m
        simp
      have hdimSA : SmallInductiveDimLe m
          ↥({i : PosetTop (Fin (m + 1)) | (⟨Sum.inl i.val⟩ : PosetTop X) ∈ P}) := by
        rw [hSAeq]
        exact smallInductiveDimLe_of_homeomorph m (Homeomorph.Set.univ _).symm
          (smallIndEq_fin_succ m).1
      have hdimSB : SmallInductiveDimLe m
          ↥({y : PosetTop Y | (⟨Sum.inr y.val⟩ : PosetTop X) ∈ P}) := by
        rw [hSBeq]
        cases m with
        | zero =>
          have _ : IsEmpty ↥({y : PosetTop Y | y.val ≠ weakTop k 0}) :=
            ⟨fun z ↦ by have hz : z.val ∈ (∅ : Set _) := ihZero rfl ▸ z.property; exact hz⟩
          exact smallInductiveDimLe_empty 0
        | succ m' =>
          exact smallInductiveDimLe_mono m' (ihPunct m' rfl)
      exact hsplit_up m hdimSA hdimSB
    have hker : ∀ x : PosetTop X,
        x ∈ dimKernelNat (m + 1) (PosetTop X) ↔ ∃ y : Y, x.val = Sum.inr y := by
      rintro ⟨x⟩
      cases x with
      | inl i =>
        constructor
        · intro hx; exact False.elim (hx.2 m (Nat.lt_succ_self m) (h_inl_at i))
        · rintro ⟨_, hcon⟩; exact False.elim (Sum.inl_ne_inr hcon)
      | inr y =>
        constructor
        · intro _; exact ⟨y, rfl⟩
        · intro _
          exact ⟨(h_inr_at y).1, fun d hd hAtd ↦
            (h_inr_at y).2 (smallIndAtLe_of_le_posetTop _ (Nat.lt_succ_iff.mp hd) hAtd)⟩
    let eKerOrd : ↥(dimKernelNat (m + 1) (PosetTop X)) ≃o Y :=
      { toFun := fun z ↦ Classical.choose ((hker z.val).mp z.property)
        invFun := fun y ↦ ⟨⟨Sum.inr y⟩, (hker _).mpr ⟨y, rfl⟩⟩
        left_inv := fun z ↦ by
          apply Subtype.ext
          cases z with
          | mk a ha =>
            cases a with
            | mk x =>
              exact congrArg PosetTop.mk (Classical.choose_spec ((hker ⟨x⟩).mp ha)).symm
        right_inv := fun y ↦ Sum.inr.inj (Classical.choose_spec
          (⟨y, rfl⟩ : ∃ u, (Sum.inr y : X) = Sum.inr u)).symm
        map_rel_iff' := by
          rintro ⟨⟨x₁⟩, hz₁⟩ ⟨⟨x₂⟩, hz₂⟩
          have h1 : x₁ = Sum.inr (Classical.choose ((hker ⟨x₁⟩).mp hz₁)) :=
            Classical.choose_spec ((hker ⟨x₁⟩).mp hz₁)
          have h2 : x₂ = Sum.inr (Classical.choose ((hker ⟨x₂⟩).mp hz₂)) :=
            Classical.choose_spec ((hker ⟨x₂⟩).mp hz₂)
          change weakLe (Classical.choose ((hker ⟨x₁⟩).mp hz₁))
              (Classical.choose ((hker ⟨x₂⟩).mp hz₂)) ↔
            weakLe x₁ x₂
          conv_rhs => rw [h1, h2]
          rfl }
    let eKer : PosetTop Y ≃ₜ ↥(dimKernelNat (m + 1) (PosetTop X)) :=
      (subtypePosetTopIsoHomeomorph _ eKerOrd).symm
    exact ⟨hXeq, hPunct, by simp, isKWeaklyNDim_step eKer hXeq ihWeak⟩

/-- **TBE-OP-4243** holds: for all `1 < k ≤ n`, there exists a `k`-weakly `n`-dimensional
topological space. -/
theorem proved : QagtPartQ2.MegaritisIliadisKWeaklyNDimSpace := by
  intro k n _ hkn
  exact ⟨PosetTop (WeakNDimType k n), inferInstance, (weakNDim_spec k n hkn).2.2.2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4243
