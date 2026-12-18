/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin011
import Mathlib.Tactic.TypeStar

/-!
# Pointed extension lemmas for the row space

This file formalizes Section 2 of the proof ("Matching pointed extensions"):
* `PartialIso κ p q`: a pointed homeomorphism `X_A ≃ₜ X_B` between closed row sets sending
  `p ↾ A` to `q ↾ B`.
* `realizeIsolatedPair`: the two-row (bit + row) realization of `E(Y, G)` with an isolated value
  at the indicated point.
* `extendIsolated` (Lemma 1): extending by one row on the left when `p_r = val j`, adding two rows
  on the right.
* `extendStep` (Lemma 2): extending by one row on the left in general, adding at most `κ` rows on
  each side via diagonalization and order reversal.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.HomogeneousCellularity

/-! ### 0. Topology helpers -/

/-- A continuous bijection from a compact space to a `T₂` space is a homeomorphism. -/
noncomputable def homeoOfContinuousBijective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CompactSpace X] [T2Space Y] (f : X → Y) (hf : Continuous f)
    (hbij : Function.Bijective f) : X ≃ₜ Y :=
  let e := Equiv.ofBijective f hbij
  { toEquiv := e
    continuous_toFun := hf
    continuous_invFun := by
      rw [continuous_iff_isClosed]
      intro s hs
      have heq : e.symm ⁻¹' s = f '' s := by
        ext y
        constructor
        · intro hy
          exact ⟨e.symm y, hy, e.apply_symm_apply y⟩
        · rintro ⟨x, hxs, rfl⟩
          change e.symm (e x) ∈ s
          rwa [e.symm_apply_apply]
      change IsClosed (e.symm ⁻¹' s)
      rw [heq]
      exact (hs.isCompact.image hf).isClosed }

/-- Piecewise definition on a clopen set is continuous. -/
theorem continuous_if_clopen {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {S : Set X} (hS : IsClopen S) {f g : X → Y} (hf : Continuous f) (hg : Continuous g)
    [∀ x, Decidable (x ∈ S)] :
    Continuous (fun x => if x ∈ S then f x else g x) := by
  rw [continuous_def]
  intro U hU
  have heq : (fun x => if x ∈ S then f x else g x) ⁻¹' U = (S ∩ f ⁻¹' U) ∪ (Sᶜ ∩ g ⁻¹' U) := by
    ext x; by_cases hx : x ∈ S <;> simp [hx]
  rw [heq]
  exact (hS.isOpen.inter (hU.preimage hf)).union (hS.compl.isOpen.inter (hU.preimage hg))

/-! ### 1. Partial pointed homeomorphisms `PartialIso` -/

/-- A pointed homeomorphism `X_A ≃ₜ X_B` between closed sets of rows `A, B`, carrying `p ↾ A`
to `q ↾ B`. -/
structure PartialIso (κ : Cardinal.{0}) (p q : RowSpace κ) where
  /-- Left closed set of rows. -/
  A : Set (Row κ)
  /-- Right closed set of rows. -/
  B : Set (Row κ)
  /-- Closure of `A` under dependencies. -/
  hA : IsClosedSet A
  /-- Closure of `B` under dependencies. -/
  hB : IsClosedSet B
  /-- Homeomorphism `X_A ≃ₜ X_B`. -/
  h : XSub κ A ≃ₜ XSub κ B
  /-- Preservation of the indicated points. -/
  hpq : h (restrictFromFull hA p) = restrictFromFull hB q

namespace PartialIso

variable {κ : Cardinal.{0}} {p q : RowSpace κ}

/-- `ψ` extends `φ` if `φ.A ⊆ ψ.A`, `φ.B ⊆ ψ.B`, and `ψ.h` commutes with the restriction maps. -/
def Extends (φ ψ : PartialIso κ p q) : Prop :=
  ∃ (hA : φ.A ⊆ ψ.A) (hB : φ.B ⊆ ψ.B),
    ∀ x : XSub κ ψ.A, restrictSub φ.hB hB (ψ.h x) = φ.h (restrictSub φ.hA hA x)

theorem extends_refl (φ : PartialIso κ p q) : φ.Extends φ :=
  ⟨Subset.rfl, Subset.rfl, fun x => by
    have h1 : restrictSub φ.hB Subset.rfl (φ.h x) = φ.h x := by ext r; rfl
    have h2 : restrictSub φ.hA Subset.rfl x = x := by ext r; rfl
    rw [h1, h2]⟩

theorem extends_trans {φ₁ φ₂ φ₃ : PartialIso κ p q}
    (h12 : φ₁.Extends φ₂) (h23 : φ₂.Extends φ₃) : φ₁.Extends φ₃ := by
  obtain ⟨hA12, hB12, hc12⟩ := h12
  obtain ⟨hA23, hB23, hc23⟩ := h23
  refine ⟨hA12.trans hA23, hB12.trans hB23, fun x => ?_⟩
  have hL : restrictSub φ₁.hB (hB12.trans hB23) (φ₃.h x) =
      restrictSub φ₁.hB hB12 (restrictSub φ₂.hB hB23 (φ₃.h x)) := by ext r; rfl
  have hR : restrictSub φ₁.hA (hA12.trans hA23) x =
      restrictSub φ₁.hA hA12 (restrictSub φ₂.hA hA23 x) := by ext r; rfl
  rw [hL, hc23, hc12, hR]

/-- Swapping the left and right sides of a `PartialIso`. -/
def symm (φ : PartialIso κ p q) : PartialIso κ q p where
  A := φ.B
  B := φ.A
  hA := φ.hB
  hB := φ.hA
  h := φ.h.symm
  hpq := by rw [← φ.hpq, Homeomorph.symm_apply_apply]

theorem extends_symm {φ ψ : PartialIso κ p q} (h : φ.Extends ψ) :
    φ.symm.Extends ψ.symm := by
  obtain ⟨hA, hB, hc⟩ := h
  refine ⟨hB, hA, fun (y : XSub κ ψ.B) => ?_⟩
  apply φ.h.injective
  have h1 := hc (ψ.h.symm y)
  rw [ψ.h.apply_symm_apply] at h1
  exact h1.symm.trans (φ.h.apply_symm_apply (restrictSub φ.hB hB y)).symm

/-- The empty partial isomorphism between `X_∅` and `X_∅`. -/
def empty (κ : Cardinal.{0}) (p q : RowSpace κ) : PartialIso κ p q where
  A := ∅
  B := ∅
  hA := isClosedSet_empty
  hB := isClosedSet_empty
  h :=
    { toFun := fun x => x
      invFun := fun x => x
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      continuous_toFun := continuous_id
      continuous_invFun := continuous_id }
  hpq := by ext ⟨r, hr⟩; exact hr.elim

theorem empty_extends (φ : PartialIso κ p q) : (empty κ p q).Extends φ :=
  ⟨empty_subset _, empty_subset _, fun _ => by ext ⟨r, hr⟩; exact hr.elim⟩

end PartialIso

/-! ### 2. Permission extensions `PermExt` -/

/-- The extension `E(Y, G) = {(y, t) ∈ Y × D | ∀ i, t = val i → y ∈ G i}`. -/
abbrev PermExt {κ : Cardinal.{0}} {Y : Type 0} (G : ValIdx κ → Set Y) : Type 0 :=
  {yt : Y × BlankOr (ValIdx κ) // ∀ i : ValIdx κ, yt.2 = BlankOr.val i → yt.1 ∈ G i}

theorem isClosed_permExt {κ : Cardinal.{0}} {Y : Type 0} [TopologicalSpace Y]
    {G : ValIdx κ → Set Y} (hG : ∀ i, IsClopen (G i)) :
    IsClosed {yt : Y × BlankOr (ValIdx κ) | ∀ i : ValIdx κ, yt.2 = BlankOr.val i → yt.1 ∈ G i} := by
  have heq : {yt : Y × BlankOr (ValIdx κ) | ∀ i : ValIdx κ, yt.2 = BlankOr.val i → yt.1 ∈ G i} =
      ⋂ i : ValIdx κ, ({yt : Y × BlankOr (ValIdx κ) | yt.2 = BlankOr.val i} ∩
        {yt : Y × BlankOr (ValIdx κ) | yt.1 ∈ G i}ᶜ)ᶜ := by
    ext yt
    simp only [mem_ofPred_eq, mem_iInter, mem_compl_iff, mem_inter_iff, not_and, not_not]
  rw [heq]
  refine isClosed_iInter fun i => ?_
  rw [isClosed_compl_iff]
  exact ((BlankOr.isClopen_singleton_val i).preimage continuous_snd).isOpen.inter
    ((hG i).compl.isOpen.preimage continuous_fst)

theorem compactSpace_permExt {κ : Cardinal.{0}} {Y : Type 0} [TopologicalSpace Y]
    [CompactSpace Y] {G : ValIdx κ → Set Y} (hG : ∀ i, IsClopen (G i)) :
    CompactSpace (PermExt G) :=
  isCompact_iff_compactSpace.mp (isClosed_permExt hG).isCompact

/-- The clopen permission sets on `XSub κ A` determined by a row `r` with `r.deps ⊆ A`. -/
def rowPerms {κ : Cardinal.{0}} {A : Set (Row κ)} (r : Row κ) (i : ValIdx κ) :
    Set (XSub κ A) :=
  {x : XSub κ A | (r.formula i).eval (extendBlank x.val)}

theorem isClopen_rowPerms {κ : Cardinal.{0}} {A : Set (Row κ)} (r : Row κ) (i : ValIdx κ) :
    IsClopen (rowPerms (A := A) r i) := by
  have hcont_ext : Continuous (fun x : XSub κ A => extendBlank x.val) := by
    rw [continuous_pi_iff]
    intro s
    by_cases hs : s ∈ A
    · have : (fun x : XSub κ A => extendBlank x.val s) = fun x => x.val ⟨s, hs⟩ := by
        ext x; exact extendBlank_of_mem x.val hs
      rw [this]
      exact (continuous_apply (⟨s, hs⟩ : A)).comp continuous_subtypeVal
    · have : (fun x : XSub κ A => extendBlank x.val s) = fun _ => BlankOr.blank := by
        ext x; exact extendBlank_of_not_mem x.val hs
      rw [this]
      exact continuous_const
  exact (Formula.isClopen_eval (r.formula i)).preimage hcont_ext

/-- Natural homeomorphism `XSub κ (insert r A) ≃ₜ PermExt G` when `r ∉ A`, `r.deps ⊆ A`, and
`r` implements `G` on `XSub κ A`. -/
noncomputable def xSubInsertHomeomorph {κ : Cardinal.{0}} {A : Set (Row κ)} (hA : IsClosedSet A)
    {r : Row κ} (hrA : r ∉ A) (hrDeps : r.deps ⊆ A)
    {G : ValIdx κ → Set (XSub κ A)} (hG : ∀ i, IsClopen (G i))
    (hrG : ∀ (i : ValIdx κ) (x : XSub κ A), (r.formula i).eval (extendBlank x.val) ↔ x ∈ G i) :
    XSub κ (insert r A) ≃ₜ PermExt G := by
  classical
  have : CompactSpace (PermExt G) := compactSpace_permExt hG
  let toF : XSub κ (insert r A) → PermExt G := fun x =>
    ⟨(restrictSub hA (subset_insert r A) x, x.val ⟨r, mem_insert r A⟩), fun i hi => by
      have hsat := x.property ⟨r, mem_insert r A⟩ i hi
      rw [← hrG i]
      refine (Formula.eval_congr (r.formula i) ?_).mp hsat
      intro s hs
      have hsA : s ∈ A := hrDeps (mem_iUnion.mpr ⟨i, hs⟩)
      simp [restrictSub, extendBlank_of_mem _ hsA, extendBlank_of_mem _ (subset_insert r A hsA)]⟩
  let invF : PermExt G → XSub κ (insert r A) := fun yt =>
    ⟨fun s => if hs : s.val = r then yt.val.2 else yt.val.1.val ⟨s.val, by
        rcases mem_insert_iff.mp s.property with h | h
        · exact (hs h).elim
        · exact h⟩,
      fun s i hsi => by
        rcases mem_insert_iff.mp s.property with hsr | hsA
        · simp only [hsr, ↓reduceDIte] at hsi
          have hyG : yt.val.1 ∈ G i := yt.property i hsi
          have hsat : (r.formula i).eval (extendBlank yt.val.1.val) := (hrG i _).mpr hyG
          have hcongr : (s.val.formula i).eval (extendBlank yt.val.1.val) := by
            simpa only [hsr] using hsat
          refine (Formula.eval_congr (s.val.formula i) ?_).mp hcongr
          intro u hu
          have huA : u ∈ A := by
            have : u ∈ r.deps := mem_iUnion.mpr ⟨i, by simpa [hsr] using hu⟩
            exact hrDeps this
          have hur : u ≠ r := fun h => hrA (h ▸ huA)
          simp only [extendBlank_of_mem _ huA, extendBlank_of_mem _ (subset_insert r A huA), hur,
              ↓reduceDIte]
        · have hsr : s.val ≠ r := fun h => hrA (h ▸ hsA)
          simp only [hsr, ↓reduceDIte] at hsi
          have hsat := yt.val.1.property ⟨s.val, hsA⟩ i hsi
          refine (Formula.eval_congr (s.val.formula i) ?_).mp hsat
          intro u hu
          have huA : u ∈ A := hA s.val hsA (mem_iUnion.mpr ⟨i, hu⟩)
          have hur : u ≠ r := fun h => hrA (h ▸ huA)
          simp [extendBlank_of_mem _ huA, extendBlank_of_mem _ (subset_insert r A huA), hur]⟩
  have hcont : Continuous toF := by
    refine Continuous.subtype_mk (Continuous.prodMk (continuous_restrictSub hA (subset_insert r A))
      ((continuous_apply (⟨r, mem_insert r A⟩ : (insert r A : Set (Row κ)))).comp
        continuous_subtypeVal)) _
  have hbij : Function.Bijective toF := by
    refine Function.bijective_iff_has_inverse.mpr ⟨invF, fun x => ?_, fun yt => ?_⟩
    · ext ⟨s, hs⟩
      dsimp only [restrictSub, invF, toF]
      by_cases hsr : s = r
      · subst hsr; simp only [↓reduceDIte]
      · simp only [hsr, ↓reduceDIte]
    · apply Subtype.ext
      apply Prod.ext
      · ext ⟨s, hs⟩
        have hsr : s ≠ r := fun h => hrA (h ▸ hs)
        simp only [restrictSub, Subtype.coe_eta, dite_eq_ite, hsr, ↓reduceIte, invF, toF]
      · simp only [↓reduceDIte, invF, toF]
  exact homeoOfContinuousBijective toF hcont hbij

@[simp]
theorem xSubInsertHomeomorph_apply_fst {κ : Cardinal.{0}} {A : Set (Row κ)} (hA : IsClosedSet A)
    {r : Row κ} (hrA : r ∉ A) (hrDeps : r.deps ⊆ A)
    {G : ValIdx κ → Set (XSub κ A)} (hG : ∀ i, IsClopen (G i))
    (hrG : ∀ (i : ValIdx κ) (x : XSub κ A), (r.formula i).eval (extendBlank x.val) ↔ x ∈ G i)
    (x : XSub κ (insert r A)) :
    (xSubInsertHomeomorph hA hrA hrDeps hG hrG x).val.1 =
      restrictSub hA (subset_insert r A) x := rfl

@[simp]
theorem xSubInsertHomeomorph_apply_snd {κ : Cardinal.{0}} {A : Set (Row κ)} (hA : IsClosedSet A)
    {r : Row κ} (hrA : r ∉ A) (hrDeps : r.deps ⊆ A)
    {G : ValIdx κ → Set (XSub κ A)} (hG : ∀ i, IsClopen (G i))
    (hrG : ∀ (i : ValIdx κ) (x : XSub κ A), (r.formula i).eval (extendBlank x.val) ↔ x ∈ G i)
    (x : XSub κ (insert r A)) :
    (xSubInsertHomeomorph hA hrA hrDeps hG hrG x).val.2 = x.val ⟨r, mem_insert r A⟩ := rfl

/-- Helper: transporting `PermExt` along a homeomorphism of bases. -/
def permExtMap {κ : Cardinal.{0}} {Y Z : Type 0} [TopologicalSpace Y] [TopologicalSpace Z]
    (h : Y ≃ₜ Z) {G : ValIdx κ → Set Y} :
    PermExt G ≃ₜ PermExt (fun i => h.symm ⁻¹' G i) where
  toFun yt := ⟨(h yt.val.1, yt.val.2), fun i hi => by
    change h.symm (h yt.val.1) ∈ G i
    rw [Homeomorph.symm_apply_apply]
    exact yt.property i hi⟩
  invFun zt := ⟨(h.symm zt.val.1, zt.val.2), fun i hi => zt.property i hi⟩
  left_inv yt := by apply Subtype.ext; apply Prod.ext <;> simp
  right_inv zt := by apply Subtype.ext; apply Prod.ext <;> simp
  continuous_toFun := Continuous.subtype_mk
    ((h.continuous.comp continuous_fst).prodMk continuous_snd |>.comp continuous_subtypeVal) _
  continuous_invFun := Continuous.subtype_mk
    ((h.symm.continuous.comp continuous_fst).prodMk continuous_snd |>.comp continuous_subtypeVal) _

@[simp]
theorem permExtMap_apply_fst {κ : Cardinal.{0}} {Y Z : Type 0} [TopologicalSpace Y]
    [TopologicalSpace Z] (h : Y ≃ₜ Z) {G : ValIdx κ → Set Y} (yt : PermExt G) :
    (permExtMap h yt).val.1 = h yt.val.1 := rfl

@[simp]
theorem permExtMap_apply_snd {κ : Cardinal.{0}} {Y Z : Type 0} [TopologicalSpace Y]
    [TopologicalSpace Z] (h : Y ≃ₜ Z) {G : ValIdx κ → Set Y} (yt : PermExt G) :
    (permExtMap h yt).val.2 = yt.val.2 := rfl

/-! ### 3. Two-row realization of an isolated value (`realizeIsolatedPair`) -/

set_option linter.longDeclaration false in
/-- Given a closed set `A`, a forbidden set `E` with `A ⊆ E` and `#E < 2^κ`, clopen permissions
`G` on `XSub κ A`, a point `p : RowSpace κ`, and an isolated value `j : ValIdx κ` such that
`p ↾ A ∈ G j`, there exist two distinct fresh rows `b, u ∉ E` (`b ≠ u`) with `b.deps ⊆ A` and
`u.deps ⊆ insert b A`, and a homeomorphism `Φ : XSub κ (insert u (insert b A)) ≃ₜ PermExt G`
commuting with projection to `XSub κ A` and sending `p ↾ (insert u (insert b A))` to
`(p ↾ A, BlankOr.val j)`. -/
theorem realizeIsolatedPair {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    {A E : Set (Row κ)} (hA : IsClosedSet A) (hAE : A ⊆ E) (hE : #E < lambdaCard κ)
    (G : ValIdx κ → Set (XSub κ A)) (hG : ∀ i, IsClopen (G i))
    (p : RowSpace κ) (j : ValIdx κ) (hpG : restrictFromFull hA p ∈ G j) :
    ∃ (b u : Row κ) (_ : b ∉ E) (_ : u ∉ E) (_ : u ≠ b)
      (hbDeps : b.deps ⊆ A) (huDeps : u.deps ⊆ insert b A)
      (Φ : XSub κ (insert u (insert b A)) ≃ₜ PermExt G),
      (∀ x, (Φ x).val.1 = restrictSub hA ((subset_insert b A).trans (subset_insert u _)) x) ∧
      (Φ (restrictFromFull (isClosedSet_insert (isClosedSet_insert hA hbDeps) huDeps) p)).val =
        (restrictFromFull hA p, BlankOr.val j) := by
  classical
  have : CompactSpace (PermExt G) := compactSpace_permExt hG
  -- Step 1: Choose a fresh bit `b ∉ E` with permission `G j` for `j` and `∅` for `i ≠ j`.
  -- (Using value `j` itself as the "on" value avoids needing a separate element `0 : ValIdx κ`!)
  let bitPerm : ValIdx κ → Set (XSub κ A) := fun i => if i = j then G j else ∅
  have hBitPerm : ∀ i, IsClopen (bitPerm i) := fun i => by
    by_cases hij : i = j
    · simp only [hij, ↓reduceIte, hG j, bitPerm]
    · simp only [hij, ↓reduceIte, isClopen_empty, bitPerm]
  obtain ⟨b, hbE, hbDeps, hbG⟩ := exists_fresh_row hκ hE bitPerm hBitPerm
  have hbA : b ∉ A := fun h => hbE (hAE h)
  have hAb : IsClosedSet (insert b A) := isClosedSet_insert hA hbDeps
  -- Note: on `XSub κ (insert b A)`, the `b`-coordinate is always `blank` or `val j`,
  -- and `val j` is allowed iff the `A`-restriction is in `G j`.
  have hb_only : ∀ x : XSub κ (insert b A),
      x.val ⟨b, mem_insert b A⟩ = BlankOr.blank ∨ x.val ⟨b, mem_insert b A⟩ = BlankOr.val j := by
    intro x
    cases hx : x.val ⟨b, mem_insert b A⟩ using BlankOr.cases with
    | hblank => exact Or.inl rfl
    | hval i =>
      right
      by_contra hij
      have hsat := x.property ⟨b, mem_insert b A⟩ i hx
      have hsat' : (b.formula i).eval (extendBlank (restrictSub hA (subset_insert b A) x).val) := by
        refine (Formula.eval_congr (b.formula i) ?_).mp hsat
        intro s hs
        have hsA : s ∈ A := hbDeps (mem_iUnion.mpr ⟨i, hs⟩)
        simp only [extendBlank_of_mem _ (subset_insert b A hsA), restrictSub,
            extendBlank_of_mem _ hsA]
      have hmem : restrictSub hA (subset_insert b A) x ∈ bitPerm i := (hbG i _).mp hsat'
      have hne : i ≠ j := fun h => hij (by rw [h])
      simp only [hne, ↓reduceIte, mem_empty_iff_false, bitPerm] at hmem
  have hb_mem_Gj : ∀ x : XSub κ (insert b A),
      x.val ⟨b, mem_insert b A⟩ = BlankOr.val j → restrictSub hA (subset_insert b A) x ∈ G j := by
    intro x hxj
    have hsat := x.property ⟨b, mem_insert b A⟩ j hxj
    have hsat' : (b.formula j).eval (extendBlank (restrictSub hA (subset_insert b A) x).val) := by
      refine (Formula.eval_congr (b.formula j) ?_).mp hsat
      intro s hs
      have hsA : s ∈ A := hbDeps (mem_iUnion.mpr ⟨j, hs⟩)
      simp [restrictSub, extendBlank_of_mem _ hsA, extendBlank_of_mem _ (subset_insert b A hsA)]
    have hmem := (hbG j _).mp hsat'
    simpa [bitPerm] using hmem
  -- Step 2: Orient the bit at `p`: define clopen `O ⊆ XSub κ (insert b A)` ("bit reads on").
  let O : Set (XSub κ (insert b A)) :=
    if p.val b = BlankOr.val j then
      {x | x.val ⟨b, mem_insert b A⟩ = BlankOr.val j}
    else
      {x | restrictSub hA (subset_insert b A) x ∈ G j ∧
        x.val ⟨b, mem_insert b A⟩ ≠ BlankOr.val j}
  have hO_clopen : IsClopen O := by
    have h1 : IsClopen {x : XSub κ (insert b A) | x.val ⟨b, mem_insert b A⟩ = BlankOr.val j} :=
      (BlankOr.isClopen_singleton_val j).preimage
        ((continuous_apply (⟨b, mem_insert b A⟩ : (insert b A : Set (Row κ)))).comp
          continuous_subtypeVal)
    have h2 : IsClopen {x : XSub κ (insert b A) | restrictSub hA (subset_insert b A) x ∈ G j} :=
      (hG j).preimage (continuous_restrictSub hA (subset_insert b A))
    by_cases hpb : p.val b = BlankOr.val j
    · simpa [O, hpb] using h1
    · simp only [O, hpb, ↓reduceIte]
      exact h2.inter h1.compl
  have hp_in_O : restrictFromFull hAb p ∈ O := by
    by_cases hpb : p.val b = BlankOr.val j
    · simp only [hpb, ↓reduceIte, restrictFromFull, mem_ofPred_eq, O]
    · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, restrictFromFull]
      exact ⟨hpG, hpb⟩
  have hO_sub_Gj : ∀ x ∈ O, restrictSub hA (subset_insert b A) x ∈ G j := by
    intro x hx
    by_cases hpb : p.val b = BlankOr.val j
    · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hx
      exact hb_mem_Gj x hx
    · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hx
      exact hx.1
  -- Step 3: Choose a fresh row `u ∉ insert b E` with deps in `insert b A`.
  have hEb : #(insert b E : Set (Row κ)) < lambdaCard κ := by
    calc #(insert b E : Set (Row κ))
        ≤ #E + 1 := Cardinal.mk_insert_le
      _ < lambdaCard κ := Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hE
          (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 1)) (aleph0_le_lambdaCard κ hκ))
  let uPerm : ValIdx κ → Set (XSub κ (insert b A)) := fun i =>
    if i = j then ∅
    else {x | restrictSub hA (subset_insert b A) x ∈ G i} ∩ Oᶜ
  have huPerm : ∀ i, IsClopen (uPerm i) := fun i => by
    by_cases hij : i = j
    · simp only [hij, ↓reduceIte, isClopen_empty, uPerm]
    · simp only [uPerm, hij, ↓reduceIte]
      exact ((hG i).preimage (continuous_restrictSub hA (subset_insert b A))).inter hO_clopen.compl
  obtain ⟨u, huEb, huDeps, huG⟩ := exists_fresh_row hκ hEb uPerm huPerm
  have huE : u ∉ E := fun h => huEb (mem_insert_of_mem b h)
  have hub : u ≠ b := fun h => huEb (h ▸ mem_insert b E)
  have huAb : u ∉ insert b A := fun h => by
    rcases mem_insert_iff.mp h with rfl | hA'
    · exact hub rfl
    · exact huE (hAE hA')
  have hAbu : IsClosedSet (insert u (insert b A)) := isClosedSet_insert hAb huDeps
  -- Helper: projection from `XSub κ (insert u (insert b A))` to `insert b A` and `A`.
  let projAb : XSub κ (insert u (insert b A)) → XSub κ (insert b A) :=
    restrictSub hAb (subset_insert u (insert b A))
  let projA : XSub κ (insert u (insert b A)) → XSub κ A :=
    restrictSub hA ((subset_insert b A).trans (subset_insert u (insert b A)))
  -- Helper: when `projAb x ∈ O`, `u` is forced blank!
  have hu_blank_of_O : ∀ x : XSub κ (insert u (insert b A)),
      projAb x ∈ O → x.val ⟨u, mem_insert u _⟩ = BlankOr.blank := by
    intro x hxO
    cases hxu : x.val ⟨u, mem_insert u _⟩ using BlankOr.cases with
    | hblank => rfl
    | hval i =>
      exfalso
      have hsat := x.property ⟨u, mem_insert u _⟩ i hxu
      have hsat' : (u.formula i).eval (extendBlank (projAb x).val) := by
        refine (Formula.eval_congr (u.formula i) ?_).mp hsat
        intro s hs
        have hsAb : s ∈ insert b A := huDeps (mem_iUnion.mpr ⟨i, hs⟩)
        simp [projAb, restrictSub, extendBlank_of_mem _ hsAb,
          extendBlank_of_mem _ (subset_insert u _ hsAb)]
      have hmem := (huG i _).mp hsat'
      by_cases hij : i = j
      · simp only [hij, ↓reduceIte, mem_empty_iff_false, uPerm] at hmem
      · simp only [uPerm, hij, ↓reduceIte, mem_inter_iff, mem_compl_iff] at hmem
        exact hmem.2 hxO
  -- Helper: `x_u` can never be `val j`.
  have hu_ne_j : ∀ x : XSub κ (insert u (insert b A)),
      x.val ⟨u, mem_insert u _⟩ ≠ BlankOr.val j := by
    intro x hxj
    have hsat := x.property ⟨u, mem_insert u _⟩ j hxj
    have hsat' : (u.formula j).eval (extendBlank (projAb x).val) := by
      refine (Formula.eval_congr (u.formula j) ?_).mp hsat
      intro s hs
      have hsAb : s ∈ insert b A := huDeps (mem_iUnion.mpr ⟨j, hs⟩)
      simp [projAb, restrictSub, extendBlank_of_mem _ hsAb,
        extendBlank_of_mem _ (subset_insert u _ hsAb)]
    have hmem := (huG j _).mp hsat'
    simp only [↓reduceIte, mem_empty_iff_false, uPerm] at hmem
  -- Step 4: Define the decoding map `Φ : XSub κ (insert u (insert b A)) → PermExt G`.
  let toF : XSub κ (insert u (insert b A)) → PermExt G := fun x =>
    ⟨(projA x, if projAb x ∈ O then BlankOr.val j else x.val ⟨u, mem_insert u _⟩),
      fun i hi => by
        by_cases hxO : projAb x ∈ O
        · simp only [hxO, ↓reduceIte] at hi
          have hij : j = i := BlankOr.val_injective hi
          subst hij
          exact hO_sub_Gj (projAb x) hxO
        · simp only [hxO, ↓reduceIte] at hi
          have hsat := x.property ⟨u, mem_insert u _⟩ i hi
          have hsat' : (u.formula i).eval (extendBlank (projAb x).val) := by
            refine (Formula.eval_congr (u.formula i) ?_).mp hsat
            intro s hs
            have hsAb : s ∈ insert b A := huDeps (mem_iUnion.mpr ⟨i, hs⟩)
            simp [projAb, restrictSub, extendBlank_of_mem _ hsAb,
              extendBlank_of_mem _ (subset_insert u _ hsAb)]
          have hmem := (huG i _).mp hsat'
          by_cases hij : i = j
          · simp only [hij, ↓reduceIte, mem_empty_iff_false, uPerm] at hmem
          · simp only [uPerm, hij, ↓reduceIte, mem_inter_iff] at hmem
            exact hmem.1⟩
  have hcont : Continuous toF := by
    refine Continuous.subtype_mk (Continuous.prodMk
      (continuous_restrictSub hA ((subset_insert b A).trans (subset_insert u _))) ?_) _
    have hO_pre : IsClopen {x : XSub κ (insert u (insert b A)) | projAb x ∈ O} :=
      hO_clopen.preimage (continuous_restrictSub hAb (subset_insert u _))
    exact continuous_if_clopen hO_pre continuous_const
      ((continuous_apply (⟨u, mem_insert u _⟩ : (insert u (insert b A) : Set (Row κ)))).comp
        continuous_subtypeVal)
  -- Step 5: Prove `toF` is bijective!
  have hbij : Function.Bijective toF := by
    constructor
    · -- Injective
      intro x₁ x₂ heq
      have hA_eq : projA x₁ = projA x₂ := congrArg (fun yt => yt.val.1) heq
      have hT_eq : (if projAb x₁ ∈ O then BlankOr.val j else x₁.val ⟨u, mem_insert u _⟩) =
          (if projAb x₂ ∈ O then BlankOr.val j else x₂.val ⟨u, mem_insert u _⟩) :=
        congrArg (fun yt => yt.val.2) heq
      have hO_iff : projAb x₁ ∈ O ↔ projAb x₂ ∈ O := by
        constructor <;> intro h
        · by_contra h2
          simp only [h, h2, ↓reduceIte] at hT_eq
          exact hu_ne_j x₂ hT_eq.symm
        · by_contra h1
          simp only [h1, h, ↓reduceIte] at hT_eq
          exact hu_ne_j x₁ hT_eq
      have hb_eq : x₁.val ⟨b, mem_insert_of_mem u (mem_insert b A)⟩ =
          x₂.val ⟨b, mem_insert_of_mem u (mem_insert b A)⟩ := by
        have h1 := hb_only (projAb x₁)
        have h2 := hb_only (projAb x₂)
        by_cases hpb : p.val b = BlankOr.val j
        · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hO_iff
          rcases h1 with h1b | h1j <;> rcases h2 with h2b | h2j
          · exact h1b.trans h2b.symm
          · exfalso
            have := hO_iff.mpr h2j
            exact BlankOr.blank_ne_val j (h1b.symm.trans this)
          · exfalso
            have := hO_iff.mp h1j
            exact BlankOr.blank_ne_val j (h2b.symm.trans this)
          · exact h1j.trans h2j.symm
        · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hO_iff
          have hGj_iff : restrictSub hA (subset_insert b A) (projAb x₁) ∈ G j ↔
              restrictSub hA (subset_insert b A) (projAb x₂) ∈ G j := by
            have : restrictSub hA (subset_insert b A) (projAb x₁) =
                restrictSub hA (subset_insert b A) (projAb x₂) := hA_eq
            rw [this]
          rcases h1 with h1b | h1j <;> rcases h2 with h2b | h2j
          · exact h1b.trans h2b.symm
          · exfalso
            have hx2G : restrictSub hA (subset_insert b A) (projAb x₂) ∈ G j :=
              hb_mem_Gj (projAb x₂) h2j
            have hx1G : restrictSub hA (subset_insert b A) (projAb x₁) ∈ G j := hGj_iff.mpr hx2G
            have hx1O : projAb x₁ ∈ O := by
              simp only [O, hpb, ↓reduceIte, mem_ofPred_eq]
              exact ⟨hx1G, fun h => BlankOr.blank_ne_val j (h1b.symm.trans h)⟩
            exact (hO_iff.mp ⟨hx1G, fun h => BlankOr.blank_ne_val j (h1b.symm.trans h)⟩).2 h2j
          · exfalso
            have hx1G : restrictSub hA (subset_insert b A) (projAb x₁) ∈ G j :=
              hb_mem_Gj (projAb x₁) h1j
            have hx2G : restrictSub hA (subset_insert b A) (projAb x₂) ∈ G j := hGj_iff.mp hx1G
            exact (hO_iff.mpr ⟨hx2G, fun h => BlankOr.blank_ne_val j (h2b.symm.trans h)⟩).2 h1j
          · exact h1j.trans h2j.symm
      have hu_eq : x₁.val ⟨u, mem_insert u _⟩ = x₂.val ⟨u, mem_insert u _⟩ := by
        by_cases h1 : projAb x₁ ∈ O
        · exact (hu_blank_of_O x₁ h1).trans (hu_blank_of_O x₂ (hO_iff.mp h1)).symm
        · have h2 : projAb x₂ ∉ O := fun h => h1 (hO_iff.mpr h)
          simpa only [h1, ↓reduceIte, h2] using hT_eq
      ext ⟨s, hs⟩
      rcases mem_insert_iff.mp hs with rfl | hs'
      · exact hu_eq
      · rcases mem_insert_iff.mp hs' with rfl | hsA
        · exact hb_eq
        · exact congrFun (congrArg Subtype.val hA_eq) ⟨s, hsA⟩
    · -- Surjective
      intro yt
      -- Pick the unique `b`-value and `u`-value for `yt = (y, t)`:
      -- First construct `xb : XSub κ (insert b A)` over `yt.val.1` that is in `O` iff `t = val j`.
      let bVal : BlankOr (ValIdx κ) :=
        if yt.val.2 = BlankOr.val j then
          if p.val b = BlankOr.val j then BlankOr.val j else BlankOr.blank
        else
          if yt.val.1 ∈ G j then
            if p.val b = BlankOr.val j then BlankOr.blank else BlankOr.val j
          else BlankOr.blank
      let uVal : BlankOr (ValIdx κ) :=
        if yt.val.2 = BlankOr.val j then BlankOr.blank else yt.val.2
      -- Build `xb : XSub κ (insert b A)` via `xSubInsertHomeomorph`
      have hxb_mem : ∀ i : ValIdx κ, bVal = BlankOr.val i → yt.val.1 ∈ bitPerm i := by
        intro i hi
        by_cases ht : yt.val.2 = BlankOr.val j
        · by_cases hpb : p.val b = BlankOr.val j
          · simp only [bVal, ht, hpb, ↓reduceIte] at hi
            have hij : j = i := BlankOr.val_injective hi
            subst hij
            simpa [bitPerm] using yt.property j ht
          · simp only [bVal, ht, hpb, ↓reduceIte] at hi
            exact (BlankOr.blank_ne_val i hi).elim
        · by_cases hyG : yt.val.1 ∈ G j
          · by_cases hpb : p.val b = BlankOr.val j
            · simp only [bVal, ht, hyG, hpb, ↓reduceIte] at hi
              exact (BlankOr.blank_ne_val i hi).elim
            · simp only [bVal, ht, hyG, hpb, ↓reduceIte] at hi
              have hij : j = i := BlankOr.val_injective hi
              subst hij
              simpa [bitPerm] using hyG
          · simp only [bVal, ht, hyG, ↓reduceIte] at hi
            exact (BlankOr.blank_ne_val i hi).elim
      let eB := xSubInsertHomeomorph hA hbA hbDeps hBitPerm hbG
      let xb : XSub κ (insert b A) := eB.symm ⟨(yt.val.1, bVal), hxb_mem⟩
      have hxb_A : restrictSub hA (subset_insert b A) xb = yt.val.1 := by
        have h := congrArg (fun z => z.val.1) (eB.apply_symm_apply ⟨(yt.val.1, bVal), hxb_mem⟩)
        exact h
      have hxb_b : xb.val ⟨b, mem_insert b A⟩ = bVal := by
        have h := congrArg (fun z => z.val.2) (eB.apply_symm_apply ⟨(yt.val.1, bVal), hxb_mem⟩)
        exact h
      have hxb_O_iff : xb ∈ O ↔ yt.val.2 = BlankOr.val j := by
        by_cases ht : yt.val.2 = BlankOr.val j
        · simp only [ht, iff_true]
          have hyG : yt.val.1 ∈ G j := yt.property j ht
          by_cases hpb : p.val b = BlankOr.val j
          · simp only [hpb, ↓reduceIte, mem_ofPred_eq, hxb_b, ht, O, bVal]
          · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxb_A, hxb_b, bVal, ht]
            exact ⟨hyG, BlankOr.blank_ne_val j⟩
        · simp only [ht, iff_false]
          by_cases hpb : p.val b = BlankOr.val j
          · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxb_b, bVal, ht]
            split_ifs <;> exact BlankOr.blank_ne_val j
          · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxb_A, hxb_b, bVal, ht, not_and,
              not_not]
            intro hyG
            simp only [hyG, ↓reduceIte]
      -- Now build `x : XSub κ (insert u (insert b A))` via `xSubInsertHomeomorph`
      have hxu_mem : ∀ i : ValIdx κ, uVal = BlankOr.val i → xb ∈ uPerm i := by
        intro i hi
        by_cases ht : yt.val.2 = BlankOr.val j
        · simp only [uVal, ht, ↓reduceIte] at hi
          exact (BlankOr.blank_ne_val i hi).elim
        · simp only [uVal, ht, ↓reduceIte] at hi
          have hij : i ≠ j := fun h => ht (hi.trans (by rw [h]))
          simp only [uPerm, hij, ↓reduceIte, mem_inter_iff, mem_compl_iff, mem_ofPred_eq,
            hxb_A, hxb_O_iff]
          exact ⟨yt.property i hi, ht⟩
      let eU := xSubInsertHomeomorph hAb huAb huDeps huPerm huG
      let x : XSub κ (insert u (insert b A)) := eU.symm ⟨(xb, uVal), hxu_mem⟩
      have hx_Ab : projAb x = xb := by
        have h := congrArg (fun z => z.val.1) (eU.apply_symm_apply ⟨(xb, uVal), hxu_mem⟩)
        exact h
      have hx_u : x.val ⟨u, mem_insert u _⟩ = uVal := by
        have h := congrArg (fun z => z.val.2) (eU.apply_symm_apply ⟨(xb, uVal), hxu_mem⟩)
        exact h
      refine ⟨x, ?_⟩
      apply Subtype.ext
      apply Prod.ext
      · change projA x = yt.val.1
        have : projA x = restrictSub hA (subset_insert b A) (projAb x) := by ext s; rfl
        rw [this, hx_Ab, hxb_A]
      · dsimp only [toF]
        rw [hx_Ab, hx_u]
        by_cases ht : yt.val.2 = BlankOr.val j
        · simp only [hxb_O_iff, ht, ↓reduceIte]
        · simp only [hxb_O_iff, ht, ↓reduceIte, uVal]
  let Φ : XSub κ (insert u (insert b A)) ≃ₜ PermExt G :=
    homeoOfContinuousBijective toF hcont hbij
  refine ⟨b, u, hbE, huE, hub, hbDeps, huDeps, Φ, fun x => rfl, ?_⟩
  change (projA (restrictFromFull hAbu p),
    if projAb (restrictFromFull hAbu p) ∈ O then BlankOr.val j
    else (restrictFromFull hAbu p).val ⟨u, mem_insert u _⟩) =
    (restrictFromFull hA p, BlankOr.val j)
  have h1 : projA (restrictFromFull hAbu p) = restrictFromFull hA p := by ext s; rfl
  have h2 : projAb (restrictFromFull hAbu p) = restrictFromFull hAb p := by ext s; rfl
  simp only [h1, h2, hp_in_O, ↓reduceIte]

/-! ### 4. Lemma 1 (`extendIsolated`) and Lemma 2 (`extendStep`) -/

/-- **Lemma 1**: If `r ∉ φ.A` has `r.deps ⊆ φ.A` and `p_r = val j`, we can extend `φ` by adding
`r` on the left and two fresh rows on the right. -/
theorem extendIsolated {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {p q : RowSpace κ}
    (φ : PartialIso κ p q) (hB_lt : #φ.B < lambdaCard κ)
    {r : Row κ} (hrA : r ∉ φ.A) (hrDeps : r.deps ⊆ φ.A)
    (j : ValIdx κ) (hpr : p.val r = BlankOr.val j) :
    ∃ ψ : PartialIso κ p q,
      φ.Extends ψ ∧ ψ.A = insert r φ.A ∧ #(ψ.B \ φ.B : Set (Row κ)) ≤ 2 := by
  -- Transport permissions of `r` across `φ.h` to `XSub κ φ.B`.
  let G_A : ValIdx κ → Set (XSub κ φ.A) := rowPerms r
  let G_B : ValIdx κ → Set (XSub κ φ.B) := fun i => φ.h.symm ⁻¹' G_A i
  have hG_A : ∀ i, IsClopen (G_A i) := isClopen_rowPerms r
  have hG_B : ∀ i, IsClopen (G_B i) := fun i => (hG_A i).preimage φ.h.symm.continuous
  have hqG : restrictFromFull φ.hB q ∈ G_B j := by
    change φ.h.symm (restrictFromFull φ.hB q) ∈ rowPerms r j
    rw [← φ.hpq, Homeomorph.symm_apply_apply]
    have hsat := p.property r j hpr
    refine (Formula.eval_congr (r.formula j) ?_).mp hsat
    intro s hs
    have hsA : s ∈ φ.A := hrDeps (mem_iUnion.mpr ⟨j, hs⟩)
    simp only [restrictFromFull, extendBlank_of_mem _ hsA]
  obtain ⟨b, u, hbB, huB, hub, hbDeps, huDeps, Φ, hΦ_proj, hΦ_q⟩ :=
    realizeIsolatedPair hκ φ.hB Subset.rfl hB_lt G_B hG_B q j hqG
  let eL : XSub κ (insert r φ.A) ≃ₜ PermExt G_A :=
    xSubInsertHomeomorph φ.hA hrA hrDeps hG_A (fun _ _ => Iff.rfl)
  let hNew : XSub κ (insert r φ.A) ≃ₜ XSub κ (insert u (insert b φ.B)) :=
    (eL.trans (permExtMap φ.h)).trans Φ.symm
  have hA' : IsClosedSet (insert r φ.A) := isClosedSet_insert φ.hA hrDeps
  have hB' : IsClosedSet (insert u (insert b φ.B)) :=
    isClosedSet_insert (isClosedSet_insert φ.hB hbDeps) huDeps
  have hpq' : hNew (restrictFromFull hA' p) = restrictFromFull hB' q := by
    apply Φ.injective
    simp only [hNew, Homeomorph.trans_apply, Homeomorph.apply_symm_apply]
    apply Subtype.ext
    rw [hΦ_q]
    apply Prod.ext
    · rw [permExtMap_apply_fst]
      change φ.h (restrictSub φ.hA (subset_insert r φ.A) (restrictFromFull hA' p)) =
        restrictFromFull φ.hB q
      have : restrictSub φ.hA (subset_insert r φ.A) (restrictFromFull hA' p) =
          restrictFromFull φ.hA p := by ext s; rfl
      rw [this, φ.hpq]
    · rw [permExtMap_apply_snd]
      exact hpr
  let ψ : PartialIso κ p q := ⟨insert r φ.A, insert u (insert b φ.B), hA', hB', hNew, hpq'⟩
  refine ⟨ψ, ?_, rfl, ?_⟩
  · refine ⟨subset_insert r φ.A, (subset_insert b φ.B).trans (subset_insert u _), fun x => ?_⟩
    have h1 := hΦ_proj (hNew x)
    simp only [hNew, Homeomorph.trans_apply, Homeomorph.apply_symm_apply] at h1
    exact h1.symm
  · have hsub : (ψ.B \ φ.B : Set (Row κ)) ⊆ {u, b} := by
      intro s ⟨hs, hsB⟩
      rcases mem_insert_iff.mp hs with rfl | hs'
      · exact Or.inl rfl
      · rcases mem_insert_iff.mp hs' with rfl | hs''
        · exact Or.inr rfl
        · exact (hsB hs'').elim
    calc #(ψ.B \ φ.B : Set (Row κ))
        ≤ #({u, b} : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ 2 := by
        calc #({u, b} : Set (Row κ))
            ≤ #({b} : Set (Row κ)) + 1 := Cardinal.mk_insert_le
          _ = 1 + 1 := by simp only [mk_fintype, Fintype.card_unique, Nat.cast_one]
          _ = 2 := one_add_one_eq_two

/-- Helper: picking a `ValIdx κ`-indexed family of disjoint fresh pairs `(b i, u i)` on the left
for Lemma 2, without transfinite recursion on the pairs (first pick `b`, then pick `u`). -/
private theorem pickInjectiveFromFamilies {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    {E : Set (Row κ)} (hE : #E < lambdaCard κ)
    (F : ValIdx κ → CopyIdx κ → Row κ) (hFinj : ∀ i, Function.Injective (F i)) :
    ∃ g : ValIdx κ → Row κ,
      Function.Injective g ∧ (∀ i, g i ∉ E) ∧ ∀ i, ∃ c : CopyIdx κ, g i = F i c := by
  classical
  -- Well-order `ValIdx κ` with order type `κ.ord` so every initial segment has size `< κ`.
  let W := κ.ord.ToType
  have hW : #W = κ := by
    rw [← Ordinal.card_type (· < · : W → W → Prop), Ordinal.type_toType, Cardinal.card_ord]
  obtain ⟨e⟩ := Cardinal.eq.mp (hW.trans (mk_valIdx κ).symm)
  -- Build `g' : W → Row κ` by `WellFounded.fix`.
  have hstep : ∀ (w : W) (prev : ∀ v : W, v < w → Row κ),
      ∃ r : Row κ, r ∉ E ∧ (∀ v (hv : v < w), r ≠ prev v hv) ∧ ∃ c, r = F (e w) c := by
    intro w prev
    let used : Set (Row κ) := E ∪ range (fun v : {v : W // v < w} => prev v.val v.property)
    have hlt_w : #{v : W // v < w} < κ := by
      have h1 : Ordinal.typein (· < · : W → W → Prop) w < κ.ord := by
        simpa [W, Ordinal.type_toType] using Ordinal.typein_lt_type (· < · : W → W → Prop) w
      have h2 := Cardinal.lt_ord.mp h1
      have h3 : (Ordinal.typein (· < · : W → W → Prop) w).card = #{v : W // v < w} := by
        rw [← Ordinal.card_type (· < · : {v : W // v < w} → _ → _)]
        congr 1
      exact h3 ▸ h2
    have hused : #used < lambdaCard κ := by
      have hrng : #(range (fun v : {v : W // v < w} => prev v.val v.property)) < lambdaCard κ :=
        (Cardinal.mk_range_le).trans_lt (hlt_w.trans (kappa_lt_lambdaCard κ))
      exact (Cardinal.mk_union_le _ _).trans_lt
        (Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hE hrng)
    have hnot : ¬ range (F (e w)) ⊆ used := by
      intro hsub
      have hle : #(range (F (e w))) ≤ #used := Cardinal.mk_le_mk_of_subset hsub
      rw [Cardinal.mk_range_eq _ (hFinj (e w)), mk_copyIdx] at hle
      exact not_lt_of_ge hle hused
    obtain ⟨r, ⟨c, rfl⟩, hrUsed⟩ := Set.not_subset.mp hnot
    refine ⟨F (e w) c, fun h => hrUsed (Or.inl h), fun v hv hEq =>
      hrUsed (Or.inr ⟨⟨v, hv⟩, hEq.symm⟩), c, rfl⟩
  let g' : W → Row κ :=
    WellFounded.fix wellFounded_lt fun w prev => (hstep w prev).choose
  have hg'_spec : ∀ w : W,
      g' w ∉ E ∧ (∀ v < w, g' w ≠ g' v) ∧ ∃ c, g' w = F (e w) c := by
    intro w
    have hfix : g' w = (hstep w (fun v _ => g' v)).choose :=
      WellFounded.fix_eq wellFounded_lt (fun w prev => (hstep w prev).choose) w
    rw [hfix]
    exact (hstep w (fun v _ => g' v)).choose_spec
  refine ⟨fun i => g' (e.symm i), ?_, fun i => (hg'_spec (e.symm i)).1, fun i => ?_⟩
  · intro i₁ i₂ h
    by_contra hne
    have hwne : e.symm i₁ ≠ e.symm i₂ := fun h' => hne (e.symm.injective h')
    rcases lt_or_gt_of_ne hwne with hlt | hgt
    · exact (hg'_spec (e.symm i₂)).2.1 (e.symm i₁) hlt h.symm
    · exact (hg'_spec (e.symm i₁)).2.1 (e.symm i₂) hgt h
  · simpa only [Equiv.apply_symm_apply] using (hg'_spec (e.symm i)).2.2

set_option linter.longDeclaration false in
/-- **Lemma 2**: If `r ∉ φ.A` has `r.deps ⊆ φ.A`, there is an extension `ψ` of `φ` with `r ∈ ψ.A`,
adding at most `κ` rows on each side. -/
theorem extendStep {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {p q : RowSpace κ}
    (φ : PartialIso κ p q) (hA_lt : #φ.A < lambdaCard κ) (hB_lt : #φ.B < lambdaCard κ)
    {r : Row κ} (hrA : r ∉ φ.A) (hrDeps : r.deps ⊆ φ.A) :
    ∃ ψ : PartialIso κ p q,
      φ.Extends ψ ∧ r ∈ ψ.A ∧
      #(ψ.A \ φ.A : Set (Row κ)) ≤ κ ∧ #(ψ.B \ φ.B : Set (Row κ)) ≤ κ := by
  classical
  -- Case 1: `p_r` is isolated (`val j`). Use Lemma 1!
  cases hpr : p.val r using BlankOr.cases with
  | hval j =>
    obtain ⟨ψ, hext, hAeq, hBcard⟩ := extendIsolated hκ φ hB_lt hrA hrDeps j hpr
    refine ⟨ψ, hext, hAeq ▸ mem_insert r φ.A, ?_, ?_⟩
    · rw [hAeq]
      have hsub : (insert r φ.A \ φ.A : Set (Row κ)) ⊆ {r} := fun s ⟨hs, hsA⟩ => by
        rcases mem_insert_iff.mp hs with rfl | h
        · exact mem_singleton _
        · exact (hsA h).elim
      exact (Cardinal.mk_le_mk_of_subset hsub).trans
        (by
          simp only [Cardinal.mk_fintype, Fintype.card_unique, Nat.cast_one]
          exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 1))) hκ)
    · exact hBcard.trans (le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 2))) hκ)
  | hblank =>
    -- Case 2: `p_r = blank`. Transport permissions of `r` across `φ.h` to `XSub κ φ.B`.
    let G_A : ValIdx κ → Set (XSub κ φ.A) := rowPerms r
    let G_B : ValIdx κ → Set (XSub κ φ.B) := fun i => φ.h.symm ⁻¹' G_A i
    have hG_A : ∀ i, IsClopen (G_A i) := isClopen_rowPerms r
    have hG_B : ∀ i, IsClopen (G_B i) := fun i => (hG_A i).preimage φ.h.symm.continuous
    -- Subcase 2a: Some fresh copy `s ∉ φ.B` implementing `G_B` has `q_s = blank`.
    by_cases hBlankCopy : ∃ s : Row κ, s ∉ φ.B ∧ s.deps ⊆ φ.B ∧
        (∀ i (y : XSub κ φ.B), (s.formula i).eval (extendBlank y.val) ↔ y ∈ G_B i) ∧
        q.val s = BlankOr.blank
    · obtain ⟨s, hsB, hsDeps, hsG, hqs⟩ := hBlankCopy
      let eL : XSub κ (insert r φ.A) ≃ₜ PermExt G_A :=
        xSubInsertHomeomorph φ.hA hrA hrDeps hG_A (fun _ _ => Iff.rfl)
      let eR : XSub κ (insert s φ.B) ≃ₜ PermExt G_B :=
        xSubInsertHomeomorph φ.hB hsB hsDeps hG_B hsG
      let hNew : XSub κ (insert r φ.A) ≃ₜ XSub κ (insert s φ.B) :=
        (eL.trans (permExtMap φ.h)).trans eR.symm
      have hA' : IsClosedSet (insert r φ.A) := isClosedSet_insert φ.hA hrDeps
      have hB' : IsClosedSet (insert s φ.B) := isClosedSet_insert φ.hB hsDeps
      have hpq' : hNew (restrictFromFull hA' p) = restrictFromFull hB' q := by
        apply eR.injective
        simp only [hNew, Homeomorph.trans_apply, Homeomorph.apply_symm_apply]
        apply Subtype.ext
        apply Prod.ext
        · rw [permExtMap_apply_fst]
          change φ.h (restrictSub φ.hA (subset_insert r φ.A) (restrictFromFull hA' p)) =
            restrictSub φ.hB (subset_insert s φ.B) (restrictFromFull hB' q)
          have h1 : restrictSub φ.hA (subset_insert r φ.A) (restrictFromFull hA' p) =
              restrictFromFull φ.hA p := by ext u; rfl
          have h2 : restrictSub φ.hB (subset_insert s φ.B) (restrictFromFull hB' q) =
              restrictFromFull φ.hB q := by ext u; rfl
          rw [h1, h2, φ.hpq]
        · rw [permExtMap_apply_snd]
          exact hpr.trans hqs.symm
      let ψ : PartialIso κ p q := ⟨insert r φ.A, insert s φ.B, hA', hB', hNew, hpq'⟩
      refine ⟨ψ, ⟨subset_insert r φ.A, subset_insert s φ.B, fun x => ?_⟩, mem_insert r φ.A, ?_, ?_⟩
      · have h1 := congrArg (fun z => z.val.1) (eR.apply_symm_apply (permExtMap φ.h (eL x)))
        exact h1
      · have hsub : (insert r φ.A \ φ.A : Set (Row κ)) ⊆ {r} := fun u ⟨hu, huA⟩ =>
          (mem_insert_iff.mp hu).elim (fun h => h ▸ mem_singleton _) (fun h => (huA h).elim)
        exact (Cardinal.mk_le_mk_of_subset hsub).trans
          (by
            simp only [Cardinal.mk_fintype, Fintype.card_unique, Nat.cast_one]
            exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 1))) hκ)
      · have hsub : (insert s φ.B \ φ.B : Set (Row κ)) ⊆ {s} := fun u ⟨hu, huB⟩ =>
          (mem_insert_iff.mp hu).elim (fun h => h ▸ mem_singleton _) (fun h => (huB h).elim)
        exact (Cardinal.mk_le_mk_of_subset hsub).trans
          (by
            simp only [Cardinal.mk_fintype, Fintype.card_unique, Nat.cast_one]
            exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 1))) hκ)
    · -- Subcase 2b: Every fresh copy implementing `G_B` takes an isolated value at `q`.
      push Not at hBlankCopy
      obtain ⟨a, ha_inj, haB, haDeps, haG⟩ := exists_fresh_row_family hκ hB_lt G_B hG_B
      -- Extract `j i` such that `q.val (a i) = BlankOr.val (j i)`.
      have hq_iso : ∀ i : ValIdx κ, ∃ j : ValIdx κ, q.val (a i) = BlankOr.val j := by
        intro i
        cases hqai : q.val (a i) using BlankOr.cases with
        | hblank => exact (hBlankCopy (a i) (haB i) (haDeps i) (haG i) hqai).elim
        | hval j => exact ⟨j, rfl⟩
      choose j hj using hq_iso
      -- Note `q ↾ B ∈ G_B (j i)` for all `i`.
      have hqG : ∀ i : ValIdx κ, restrictFromFull φ.hB q ∈ G_B (j i) := by
        intro i
        rw [← haG i (j i)]
        have hsat := q.property (a i) (j i) (hj i)
        refine (Formula.eval_congr ((a i).formula (j i)) ?_).mp hsat
        intro s hs
        have hsB : s ∈ φ.B := haDeps i (mem_iUnion.mpr ⟨j i, hs⟩)
        simp only [restrictFromFull, extendBlank_of_mem _ hsB]
      -- Enlarge right side by `range a`, then add diagonal row `d`.
      let B₁ : Set (Row κ) := φ.B ∪ range a
      have hB₁_closed : IsClosedSet B₁ := by
        intro s hs
        rcases hs with hsB | ⟨i, rfl⟩
        · exact (φ.hB s hsB).trans subset_union_left
        · exact (haDeps i).trans subset_union_left
      have hB₁_lt : #B₁ < lambdaCard κ := by
        have hrng : #(range a) < lambdaCard κ := by
          rw [Cardinal.mk_range_eq a ha_inj, mk_valIdx]
          exact kappa_lt_lambdaCard κ
        exact (Cardinal.mk_union_le _ _).trans_lt
          (Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hB_lt hrng)
      let dPerm : ValIdx κ → Set (XSub κ B₁) := fun i =>
        {y : XSub κ B₁ | restrictSub φ.hB subset_union_left y ∈ G_B i ∧
          y.val ⟨a i, Or.inr ⟨i, rfl⟩⟩ ≠ BlankOr.val (j i)}
      have hdPerm : ∀ i, IsClopen (dPerm i) := fun i =>
        ((hG_B i).preimage (continuous_restrictSub φ.hB subset_union_left)).inter
          ((BlankOr.isClopen_singleton_val (j i)).preimage
            ((continuous_apply (⟨a i, Or.inr ⟨i, rfl⟩⟩ : B₁)).comp continuous_subtypeVal)).compl
      obtain ⟨d, hdB₁, hdDeps, hdG⟩ := exists_fresh_row hκ hB₁_lt dPerm hdPerm
      let B' : Set (Row κ) := insert d B₁
      have hB'_closed : IsClosedSet B' := isClosedSet_insert hB₁_closed hdDeps
      -- Necessarily `q.val d = blank`!
      have hqd : q.val d = BlankOr.blank := by
        cases hq : q.val d using BlankOr.cases with
        | hblank => rfl
        | hval i =>
          exfalso
          have hsat := q.property d i hq
          have hsat' : (d.formula i).eval (extendBlank (restrictFromFull hB₁_closed q).val) := by
            refine (Formula.eval_congr (d.formula i) ?_).mp hsat
            intro s hs
            have hsB₁ : s ∈ B₁ := hdDeps (mem_iUnion.mpr ⟨i, hs⟩)
            simp only [restrictFromFull, extendBlank_of_mem _ hsB₁]
          have hmem := (hdG i _).mp hsat'
          exact hmem.2 (hj i)
      -- On the left: `A₁ = insert r φ.A` with `h₁ : XSub κ A₁ ≃ₜ PermExt G_B`.
      let A₁ : Set (Row κ) := insert r φ.A
      have hA₁_closed : IsClosedSet A₁ := isClosedSet_insert φ.hA hrDeps
      have hA₁_lt : #A₁ < lambdaCard κ :=
        Cardinal.mk_insert_le.trans_lt (Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hA_lt
          (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 1)) (aleph0_le_lambdaCard κ hκ)))
      let eL : XSub κ A₁ ≃ₜ PermExt G_A :=
        xSubInsertHomeomorph φ.hA hrA hrDeps hG_A (fun _ _ => Iff.rfl)
      let h₁ : XSub κ A₁ ≃ₜ PermExt G_B := eL.trans (permExtMap φ.h)
      -- Pulled-back permissions `H i k` on `XSub κ A₁` for each `i : ValIdx κ`.
      let H : ValIdx κ → ValIdx κ → Set (XSub κ A₁) := fun i k =>
        {x : XSub κ A₁ | φ.h (restrictSub φ.hA (subset_insert r φ.A) x) ∈ G_B k ∧
          (k = j i → x.val ⟨r, mem_insert r φ.A⟩ ≠ BlankOr.val i)}
      have hH_clopen : ∀ i k, IsClopen (H i k) := fun i k => by
        have h1 : IsClopen
            {x : XSub κ A₁ | φ.h (restrictSub φ.hA (subset_insert r φ.A) x) ∈ G_B k} :=
          (hG_B k).preimage
            (φ.h.continuous.comp (continuous_restrictSub φ.hA (subset_insert r φ.A)))
        by_cases hkj : k = j i
        · have h2 : IsClopen {x : XSub κ A₁ | x.val ⟨r, mem_insert r φ.A⟩ ≠ BlankOr.val i} :=
            ((BlankOr.isClopen_singleton_val i).preimage
              ((continuous_apply (⟨r, mem_insert r φ.A⟩ : A₁)).comp continuous_subtypeVal)).compl
          have heq : H i k =
              {x : XSub κ A₁ | φ.h (restrictSub φ.hA (subset_insert r φ.A) x) ∈ G_B k} ∩
              {x : XSub κ A₁ | x.val ⟨r, mem_insert r φ.A⟩ ≠ BlankOr.val i} := by
            ext x; simp only [ne_eq, hkj, forall_const, mem_ofPred_eq, mem_inter_iff, H]
          rw [heq]; exact h1.inter h2
        · have heq : H i k =
              {x : XSub κ A₁ | φ.h (restrictSub φ.hA (subset_insert r φ.A) x) ∈ G_B k} := by
            ext x; simp only [ne_eq, hkj, IsEmpty.forall_iff, and_true, mem_ofPred_eq, H]
          rw [heq]; exact h1
      have hp_H : ∀ i : ValIdx κ, restrictFromFull hA₁_closed p ∈ H i (j i) := by
        intro i
        refine ⟨?_, fun _ => by simp [restrictFromFull, hpr, BlankOr.blank_ne_val]⟩
        have : restrictSub φ.hA (subset_insert r φ.A) (restrictFromFull hA₁_closed p) =
            restrictFromFull φ.hA p := by ext s; rfl
        rw [this, φ.hpq]
        exact hqG i
      -- Pick disjoint pairs `(b i, u i)` outside `A₁`, each realizing `H i` at `j i`!
      -- Step A: pick `b : ValIdx κ → Row κ` injective outside `A₁`, bit for `H i (j i)`.
      let bitP : ValIdx κ → ValIdx κ → Set (XSub κ A₁) := fun i k =>
        if k = j i then H i (j i) else ∅
      have hBitP : ∀ i k, IsClopen (bitP i k) := fun i k => by
        by_cases h : k = j i
        · simp only [h, ↓reduceIte, hH_clopen, bitP]
        · simp only [h, ↓reduceIte, isClopen_empty, bitP]
      have hF_b : ∀ i, ∃ f : CopyIdx κ → Row κ, Function.Injective f ∧
          ∀ c, (f c).deps ⊆ A₁ ∧
            ∀ k (x : XSub κ A₁), ((f c).formula k).eval (extendBlank x.val) ↔ x ∈ bitP i k :=
        fun i => exists_fresh_rows hκ (bitP i) (hBitP i)
      choose Fb hFb_inj hFb_prop using hF_b
      obtain ⟨b, hb_inj, hbA₁, hb_mem⟩ := pickInjectiveFromFamilies hκ hA₁_lt Fb hFb_inj
      have hbDeps : ∀ i, (b i).deps ⊆ A₁ := fun i => by
        obtain ⟨c, hc⟩ := hb_mem i; rw [hc]; exact (hFb_prop i c).1
      have hbG : ∀ i k (x : XSub κ A₁),
          ((b i).formula k).eval (extendBlank x.val) ↔ x ∈ bitP i k := fun i k x => by
        obtain ⟨c, hc⟩ := hb_mem i; rw [hc]; exact (hFb_prop i c).2 k x
      -- Step B: For each `i`, orient `b i` at `p`, giving clopen `O i ⊆ XSub κ (insert (b i) A₁)`.
      have hAb : ∀ i, IsClosedSet (insert (b i) A₁) :=
        fun i => isClosedSet_insert hA₁_closed (hbDeps i)
      let O : ∀ i : ValIdx κ, Set (XSub κ (insert (b i) A₁)) := fun i =>
        if p.val (b i) = BlankOr.val (j i) then
          {x | x.val ⟨b i, mem_insert (b i) A₁⟩ = BlankOr.val (j i)}
        else
          {x | restrictSub hA₁_closed (subset_insert (b i) A₁) x ∈ H i (j i) ∧
            x.val ⟨b i, mem_insert (b i) A₁⟩ ≠ BlankOr.val (j i)}
      have hO_clopen : ∀ i, IsClopen (O i) := fun i => by
        have h1 : IsClopen {x : XSub κ (insert (b i) A₁) |
            x.val ⟨b i, mem_insert (b i) A₁⟩ = BlankOr.val (j i)} :=
          (BlankOr.isClopen_singleton_val (j i)).preimage
            ((continuous_apply (⟨b i, mem_insert (b i) A₁⟩ : (insert (b i) A₁ : Set (Row κ)))).comp
              continuous_subtypeVal)
        have h2 : IsClopen {x : XSub κ (insert (b i) A₁) |
            restrictSub hA₁_closed (subset_insert (b i) A₁) x ∈ H i (j i)} :=
          (hH_clopen i (j i)).preimage (continuous_restrictSub hA₁_closed (subset_insert (b i) A₁))
        by_cases hpb : p.val (b i) = BlankOr.val (j i)
        · simpa only [ne_eq, hpb, ↓reduceIte, O] using h1
        · simp only [O, hpb, ↓reduceIte]
          exact h2.inter h1.compl
      -- Step C: Pick `u : ValIdx κ → Row κ` injective outside `A₁ ∪ range b`.
      let E₁ : Set (Row κ) := A₁ ∪ range b
      have hE₁_lt : #E₁ < lambdaCard κ := by
        have hrng : #(range b) < lambdaCard κ := by
          rw [Cardinal.mk_range_eq b hb_inj, mk_valIdx]
          exact kappa_lt_lambdaCard κ
        exact (Cardinal.mk_union_le _ _).trans_lt
          (Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hA₁_lt hrng)
      let uP : ∀ i : ValIdx κ, ValIdx κ → Set (XSub κ (insert (b i) A₁)) := fun i k =>
        if k = j i then ∅
        else {x | restrictSub hA₁_closed (subset_insert (b i) A₁) x ∈ H i k} ∩ (O i)ᶜ
      have huP : ∀ i k, IsClopen (uP i k) := fun i k => by
        by_cases hkj : k = j i
        · simp only [hkj, ↓reduceIte, isClopen_empty, uP]
        · simp only [uP, hkj, ↓reduceIte]
          exact ((hH_clopen i k).preimage
            (continuous_restrictSub hA₁_closed (subset_insert (b i) A₁))).inter (hO_clopen i).compl
      have hF_u : ∀ i, ∃ f : CopyIdx κ → Row κ, Function.Injective f ∧
          ∀ c, (f c).deps ⊆ insert (b i) A₁ ∧
            ∀ k (x : XSub κ (insert (b i) A₁)),
              ((f c).formula k).eval (extendBlank x.val) ↔ x ∈ uP i k :=
        fun i => exists_fresh_rows hκ (uP i) (huP i)
      choose Fu hFu_inj hFu_prop using hF_u
      obtain ⟨u, hu_inj, huE₁, hu_mem⟩ := pickInjectiveFromFamilies hκ hE₁_lt Fu hFu_inj
      have huDeps : ∀ i, (u i).deps ⊆ insert (b i) A₁ := fun i => by
        obtain ⟨c, hc⟩ := hu_mem i; rw [hc]; exact (hFu_prop i c).1
      have huG : ∀ i k (x : XSub κ (insert (b i) A₁)),
          ((u i).formula k).eval (extendBlank x.val) ↔ x ∈ uP i k := fun i k x => by
        obtain ⟨c, hc⟩ := hu_mem i; rw [hc]; exact (hFu_prop i c).2 k x
      -- Assemble `A' = A₁ ∪ range b ∪ range u`.
      let A' : Set (Row κ) := E₁ ∪ range u
      have hA'_closed : IsClosedSet A' := by
        intro s hs
        rcases hs with (hsA₁ | ⟨i, rfl⟩) | ⟨i, rfl⟩
        · exact (hA₁_closed s hsA₁).trans (subset_union_left.trans subset_union_left)
        · exact (hbDeps i).trans (subset_union_left.trans subset_union_left)
        · exact (huDeps i).trans (insert_subset (Or.inl (Or.inr ⟨i, rfl⟩))
            (subset_union_left.trans subset_union_left))
      have hPairSub : ∀ i, insert (b i) A₁ ⊆ A' := fun i =>
        insert_subset (Or.inl (Or.inr ⟨i, rfl⟩)) (subset_union_left.trans subset_union_left)
      -- Auxiliary facts about each pair `(b i, u i)` inside `XSub κ A'`:
      have hb_only : ∀ (i : ValIdx κ) (x : XSub κ (insert (b i) A₁)),
          x.val ⟨b i, mem_insert _ _⟩ = BlankOr.blank ∨
          x.val ⟨b i, mem_insert _ _⟩ = BlankOr.val (j i) := by
        intro i x
        cases hx : x.val ⟨b i, mem_insert _ _⟩ using BlankOr.cases with
        | hblank => exact Or.inl rfl
        | hval k =>
          right
          by_contra hkj
          have hsat := x.property ⟨b i, mem_insert _ _⟩ k hx
          have hsat' : ((b i).formula k).eval
              (extendBlank (restrictSub hA₁_closed (subset_insert _ _) x).val) := by
            refine (Formula.eval_congr ((b i).formula k) ?_).mp hsat
            intro s hs
            have hsA₁ : s ∈ A₁ := hbDeps i (mem_iUnion.mpr ⟨k, hs⟩)
            simp [restrictSub, extendBlank_of_mem _ hsA₁,
              extendBlank_of_mem _ (subset_insert (b i) A₁ hsA₁)]
          have hmem := (hbG i k _).mp hsat'
          have hne : k ≠ j i := fun h => hkj (by rw [h])
          simp only [hne, ↓reduceIte, mem_empty_iff_false, bitP] at hmem
      have hb_mem_H : ∀ (i : ValIdx κ) (x : XSub κ (insert (b i) A₁)),
          x.val ⟨b i, mem_insert _ _⟩ = BlankOr.val (j i) →
          restrictSub hA₁_closed (subset_insert _ _) x ∈ H i (j i) := by
        intro i x hxj
        have hsat := x.property ⟨b i, mem_insert _ _⟩ (j i) hxj
        have hsat' : ((b i).formula (j i)).eval
            (extendBlank (restrictSub hA₁_closed (subset_insert _ _) x).val) := by
          refine (Formula.eval_congr ((b i).formula (j i)) ?_).mp hsat
          intro s hs
          have hsA₁ : s ∈ A₁ := hbDeps i (mem_iUnion.mpr ⟨j i, hs⟩)
          simp [restrictSub, extendBlank_of_mem _ hsA₁,
            extendBlank_of_mem _ (subset_insert (b i) A₁ hsA₁)]
        simpa [bitP] using (hbG i (j i) _).mp hsat'
      have hO_sub_H : ∀ (i : ValIdx κ) (x : XSub κ (insert (b i) A₁)),
          x ∈ O i → restrictSub hA₁_closed (subset_insert _ _) x ∈ H i (j i) := by
        intro i x hx
        by_cases hpb : p.val (b i) = BlankOr.val (j i)
        · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hx
          exact hb_mem_H i x hx
        · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hx
          exact hx.1
      have hu_eval : ∀ (i : ValIdx κ) (x : XSub κ A') (k : ValIdx κ),
          x.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ = BlankOr.val k →
          restrictSub (hAb i) (hPairSub i) x ∈ uP i k := by
        intro i x k hxk
        have hsat := x.property ⟨u i, Or.inr ⟨i, rfl⟩⟩ k hxk
        rw [← huG i k]
        refine (Formula.eval_congr ((u i).formula k) ?_).mp hsat
        intro s hs
        have hsAb : s ∈ insert (b i) A₁ := huDeps i (mem_iUnion.mpr ⟨k, hs⟩)
        simp only [extendBlank_of_mem _ (hPairSub i hsAb), restrictSub, extendBlank_of_mem _ hsAb]
      -- Decoding coordinate for each `i`:
      let dec : ValIdx κ → XSub κ A' → BlankOr (ValIdx κ) := fun i x =>
        if restrictSub (hAb i) (hPairSub i) x ∈ O i then BlankOr.val (j i)
        else x.val ⟨u i, Or.inr ⟨i, rfl⟩⟩
      have hdec_H : ∀ (i : ValIdx κ) (x : XSub κ A') (k : ValIdx κ),
          dec i x = BlankOr.val k →
          restrictSub hA₁_closed (subset_union_left.trans subset_union_left) x ∈ H i k := by
        intro i x k hk
        by_cases hxO : restrictSub (hAb i) (hPairSub i) x ∈ O i
        · simp only [dec, hxO, ↓reduceIte] at hk
          have hkj : j i = k := BlankOr.val_injective hk
          subst hkj
          exact hO_sub_H i _ hxO
        · simp only [dec, hxO, ↓reduceIte] at hk
          have hmem := hu_eval i x k hk
          by_cases hkj : k = j i
          · simp only [hkj, ↓reduceIte, mem_empty_iff_false, uP] at hmem
          · simp only [uP, hkj, ↓reduceIte, mem_inter_iff] at hmem
            exact hmem.1
      have hu_blank_of_O : ∀ (i : ValIdx κ) (x : XSub κ A'),
          restrictSub (hAb i) (hPairSub i) x ∈ O i →
          x.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ = BlankOr.blank := by
        intro i x hxO
        cases hxu : x.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ using BlankOr.cases with
        | hblank => rfl
        | hval k =>
          exfalso
          have hmem := hu_eval i x k hxu
          by_cases hkj : k = j i
          · simp only [hkj, ↓reduceIte, mem_empty_iff_false, uP] at hmem
          · simp only [uP, hkj, ↓reduceIte, mem_inter_iff, mem_compl_iff] at hmem
            exact hmem.2 hxO
      have hu_ne_j : ∀ (i : ValIdx κ) (x : XSub κ A'),
          x.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ ≠ BlankOr.val (j i) := by
        intro i x hxj
        have hmem := hu_eval i x (j i) hxj
        simp only [↓reduceIte, mem_empty_iff_false, uP] at hmem
      -- Define `toF : XSub κ A' → XSub κ B'`!
      let projA : XSub κ A' → XSub κ φ.A :=
        restrictSub φ.hA ((subset_insert r φ.A).trans (subset_union_left.trans subset_union_left))
      let projA₁ : XSub κ A' → XSub κ A₁ :=
        restrictSub hA₁_closed (subset_union_left.trans subset_union_left)
      let toF_raw : XSub κ A' → B' → BlankOr (ValIdx κ) := fun x s =>
        if hs : s.val = d then x.val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩
        else if hsB : s.val ∈ φ.B then (φ.h (projA x)).val ⟨s.val, hsB⟩
        else
          have hsA : s.val ∈ range a := by
            rcases mem_insert_iff.mp s.property with h | (h | h)
            · exact (hs h).elim
            · exact (hsB h).elim
            · exact h
          dec hsA.choose x
      have toF_raw_d : ∀ x, toF_raw x ⟨d, mem_insert d B₁⟩ =
          x.val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ := fun x => by
        simp only [↓reduceDIte, toF_raw]
      have toF_raw_B : ∀ x (s : φ.B),
          toF_raw x ⟨s.val, mem_insert_of_mem d (Or.inl s.property)⟩ = (φ.h (projA x)).val s := by
        intro x s
        have hsd : s.val ≠ d := fun h => hdB₁ (Or.inl (h ▸ s.property))
        simp only [hsd, ↓reduceDIte, s.property, Subtype.coe_eta, toF_raw]
      have toF_raw_a : ∀ x (i : ValIdx κ),
          toF_raw x ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩ = dec i x := by
        intro x i
        have had : a i ≠ d := fun h => hdB₁ (Or.inr ⟨i, h⟩)
        have haB' : a i ∉ φ.B := haB i
        simp only [toF_raw, had, ↓reduceDIte, haB']
        congr 1
        exact ha_inj (Exists.choose_spec (show a i ∈ range a from ⟨i, rfl⟩))
      let toF : XSub κ A' → XSub κ B' := fun x =>
        ⟨toF_raw x, fun s k hsk => by
          rcases mem_insert_iff.mp s.property with hsd | (hsB | ⟨i, hsi⟩)
          · -- `s = d`: `x_r = val k`.
            have hxr : x.val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ = BlankOr.val k := by
              have hEq : s = ⟨d, mem_insert d B₁⟩ := Subtype.ext hsd
              rw [hEq, toF_raw_d] at hsk
              exact hsk
            have hsat_r := x.property ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ k hxr
            have hGA : projA x ∈ G_A k := by
              change (r.formula k).eval (extendBlank (projA x).val)
              refine (Formula.eval_congr (r.formula k) ?_).mp hsat_r
              intro w hw
              have hwA : w ∈ φ.A := hrDeps (mem_iUnion.mpr ⟨k, hw⟩)
              simp [projA, restrictSub, extendBlank_of_mem _ hwA,
                extendBlank_of_mem _ ((subset_insert r φ.A).trans
                  (subset_union_left.trans subset_union_left) hwA)]
            have hGB : φ.h (projA x) ∈ G_B k := by
              change φ.h.symm (φ.h (projA x)) ∈ G_A k
              rwa [Homeomorph.symm_apply_apply]
            have hdec_ne : dec k x ≠ BlankOr.val (j k) := by
              intro hdec_eq
              have hHk := hdec_H k x (j k) hdec_eq
              exact hHk.2 rfl hxr
            -- Construct the `B₁`-restriction of `toF_raw x` and evaluate `d.formula k`.
            let y₁ : XSub κ B₁ :=
              ⟨fun t => toF_raw x ⟨t.val, mem_insert_of_mem d t.property⟩, fun t m htm => by
                rcases t.property with htB | ⟨i, hti⟩
                · have hEq : toF_raw x ⟨t.val, mem_insert_of_mem d (Or.inl htB)⟩ =
                      (φ.h (projA x)).val ⟨t.val, htB⟩ := toF_raw_B x ⟨t.val, htB⟩
                  dsimp only at htm
                  rw [hEq] at htm
                  have hsat := (φ.h (projA x)).property ⟨t.val, htB⟩ m htm
                  refine (Formula.eval_congr (t.val.formula m) ?_).mp hsat
                  intro w hw
                  have hwB : w ∈ φ.B := φ.hB t.val htB (mem_iUnion.mpr ⟨m, hw⟩)
                  have hwB₁ : w ∈ B₁ := Or.inl hwB
                  rw [extendBlank_of_mem _ hwB, extendBlank_of_mem _ hwB₁]
                  exact (toF_raw_B x ⟨w, hwB⟩).symm
                · have hEq : toF_raw x ⟨t.val, mem_insert_of_mem d t.property⟩ = dec i x := by
                    have : (⟨t.val, mem_insert_of_mem d t.property⟩ : B') =
                        ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩ := Subtype.ext hti.symm
                    rw [this, toF_raw_a]
                  dsimp only at htm
                  rw [hEq] at htm
                  have hHm := hdec_H i x m htm
                  have hsat : ((a i).formula m).eval (extendBlank (φ.h (projA x)).val) :=
                    (haG i m (φ.h (projA x))).mpr hHm.1
                  have hsat' : (t.val.formula m).eval (extendBlank (φ.h (projA x)).val) := by
                    simpa only [hti] using hsat
                  refine (Formula.eval_congr (t.val.formula m) ?_).mp hsat'
                  intro w hw
                  have hwB : w ∈ φ.B := haDeps i (mem_iUnion.mpr ⟨m, by simpa [hti] using hw⟩)
                  have hwB₁ : w ∈ B₁ := Or.inl hwB
                  rw [extendBlank_of_mem _ hwB, extendBlank_of_mem _ hwB₁]
                  exact (toF_raw_B x ⟨w, hwB⟩).symm⟩
            have hy₁_d : y₁ ∈ dPerm k := by
              refine ⟨?_, ?_⟩
              · have : restrictSub φ.hB subset_union_left y₁ = φ.h (projA x) := by
                  ext w; exact toF_raw_B x w
                rwa [this]
              · simpa [y₁, toF_raw_a] using hdec_ne
            have hsat_d : (d.formula k).eval (extendBlank y₁.val) := (hdG k y₁).mpr hy₁_d
            have hsat_s : (s.val.formula k).eval (extendBlank y₁.val) := by simpa only [
                hsd] using hsat_d
            refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat_s
            intro w hw
            have hwB₁ : w ∈ B₁ := hdDeps (mem_iUnion.mpr ⟨k, by simpa [hsd] using hw⟩)
            simp only [extendBlank_of_mem _ hwB₁, extendBlank_of_mem _ (mem_insert_of_mem d hwB₁),
                y₁]
          · -- `s ∈ φ.B`
            have hEq : toF_raw x s = (φ.h (projA x)).val ⟨s.val, hsB⟩ := toF_raw_B x ⟨s.val, hsB⟩
            rw [hEq] at hsk
            have hsat := (φ.h (projA x)).property ⟨s.val, hsB⟩ k hsk
            refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat
            intro w hw
            have hwB : w ∈ φ.B := φ.hB s.val hsB (mem_iUnion.mpr ⟨k, hw⟩)
            have hwB' : w ∈ B' := mem_insert_of_mem d (Or.inl hwB)
            rw [extendBlank_of_mem _ hwB, extendBlank_of_mem _ hwB']
            exact (toF_raw_B x ⟨w, hwB⟩).symm
          · -- `s = a i`
            have hEq : toF_raw x s = dec i x := by
              have : s = ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩ := Subtype.ext hsi.symm
              rw [this, toF_raw_a]
            rw [hEq] at hsk
            have hHk := hdec_H i x k hsk
            have hsat : ((a i).formula k).eval (extendBlank (φ.h (projA x)).val) :=
              (haG i k (φ.h (projA x))).mpr hHk.1
            have hsat' : (s.val.formula k).eval (extendBlank (φ.h (projA x)).val) := by
              simpa only [hsi] using hsat
            refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat'
            intro w hw
            have hwB : w ∈ φ.B := haDeps i (mem_iUnion.mpr ⟨k, by simpa [hsi] using hw⟩)
            have hwB' : w ∈ B' := mem_insert_of_mem d (Or.inl hwB)
            rw [extendBlank_of_mem _ hwB, extendBlank_of_mem _ hwB']
            exact (toF_raw_B x ⟨w, hwB⟩).symm⟩
      -- Continuity of `toF`:
      have hcont : Continuous toF := by
        refine Continuous.subtype_mk ?_ _
        rw [continuous_pi_iff]
        intro s
        rcases mem_insert_iff.mp s.property with hsd | (hsB | ⟨i, hsi⟩)
        · have hfun : (fun x => (toF x).val s) =
              fun x => x.val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ := by
            ext x
            have hEq : s = ⟨d, mem_insert d B₁⟩ := Subtype.ext hsd
            rw [hEq]; exact toF_raw_d x
          rw [hfun]
          exact (continuous_apply (⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ : A')).comp
            continuous_subtypeVal
        · have hfun : (fun x => (toF x).val s) = fun x => (φ.h (projA x)).val ⟨s.val, hsB⟩ := by
            ext x; exact toF_raw_B x ⟨s.val, hsB⟩
          rw [hfun]
          exact ((continuous_apply (⟨s.val, hsB⟩ : φ.B)).comp continuous_subtypeVal).comp
            (φ.h.continuous.comp (continuous_restrictSub φ.hA _))
        · have hfun : (fun x => (toF x).val s) = dec i := by
            ext x
            have hEq : s = ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩ := Subtype.ext hsi.symm
            rw [hEq]; exact toF_raw_a x i
          rw [hfun]
          have hOi : IsClopen {x : XSub κ A' | restrictSub (hAb i) (hPairSub i) x ∈ O i} :=
            (hO_clopen i).preimage (continuous_restrictSub (hAb i) (hPairSub i))
          exact continuous_if_clopen hOi continuous_const
            ((continuous_apply (⟨u i, Or.inr ⟨i, rfl⟩⟩ : A')).comp continuous_subtypeVal)
      -- Bijectivity of `toF`:
      have hbij : Function.Bijective toF := by
        constructor
        · -- Injective
          intro x₁ x₂ heq
          have hr_eq : x₁.val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ =
              x₂.val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ := by
            have := congrFun (congrArg Subtype.val heq) ⟨d, mem_insert d B₁⟩
            simpa [toF, toF_raw_d] using this
          have hA_eq : projA x₁ = projA x₂ := by
            apply φ.h.injective
            ext s
            have := congrFun (congrArg Subtype.val heq)
              ⟨s.val, mem_insert_of_mem d (Or.inl s.property)⟩
            simpa [toF, toF_raw_B] using this
          have hA₁_eq : projA₁ x₁ = projA₁ x₂ := by
            ext ⟨s, hs⟩
            rcases mem_insert_iff.mp hs with rfl | hsA
            · exact hr_eq
            · exact congrFun (congrArg Subtype.val hA_eq) ⟨s, hsA⟩
          have hPair_eq : ∀ i : ValIdx κ,
              x₁.val ⟨b i, Or.inl (Or.inr ⟨i, rfl⟩)⟩ = x₂.val ⟨b i, Or.inl (Or.inr ⟨i, rfl⟩)⟩ ∧
              x₁.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ = x₂.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ := by
            intro i
            have hdec_eq : dec i x₁ = dec i x₂ := by
              have := congrFun (congrArg Subtype.val heq)
                ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩
              simpa [toF, toF_raw_a] using this
            let xb₁ := restrictSub (hAb i) (hPairSub i) x₁
            let xb₂ := restrictSub (hAb i) (hPairSub i) x₂
            have hO_iff : xb₁ ∈ O i ↔ xb₂ ∈ O i := by
              constructor <;> intro h
              · by_contra h2
                simp only [dec, xb₁, xb₂, h, h2, ↓reduceIte] at hdec_eq
                exact hu_ne_j i x₂ hdec_eq.symm
              · by_contra h1
                simp only [dec, xb₁, xb₂, h1, h, ↓reduceIte] at hdec_eq
                exact hu_ne_j i x₁ hdec_eq
            have hb_eq : x₁.val ⟨b i, Or.inl (Or.inr ⟨i, rfl⟩)⟩ =
                x₂.val ⟨b i, Or.inl (Or.inr ⟨i, rfl⟩)⟩ := by
              have h1 := hb_only i xb₁
              have h2 := hb_only i xb₂
              by_cases hpb : p.val (b i) = BlankOr.val (j i)
              · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hO_iff
                rcases h1 with h1b | h1j <;> rcases h2 with h2b | h2j
                · exact h1b.trans h2b.symm
                · exact (BlankOr.blank_ne_val (j i) (h1b.symm.trans (hO_iff.mpr h2j))).elim
                · exact (BlankOr.blank_ne_val (j i) (h2b.symm.trans (hO_iff.mp h1j))).elim
                · exact h1j.trans h2j.symm
              · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hO_iff
                have hH_iff : restrictSub hA₁_closed (subset_insert (b i) A₁) xb₁ ∈ H i (j i) ↔
                    restrictSub hA₁_closed (subset_insert (b i) A₁) xb₂ ∈ H i (j i) := by
                  have : restrictSub hA₁_closed (subset_insert (b i) A₁) xb₁ =
                      restrictSub hA₁_closed (subset_insert (b i) A₁) xb₂ := hA₁_eq
                  rw [this]
                rcases h1 with h1b | h1j <;> rcases h2 with h2b | h2j
                · exact h1b.trans h2b.symm
                · exfalso
                  have h2H := hb_mem_H i xb₂ h2j
                  have h1H := hH_iff.mpr h2H
                  exact (hO_iff.mp
                    ⟨h1H, fun h => BlankOr.blank_ne_val (j i) (h1b.symm.trans h)⟩).2 h2j
                · exfalso
                  have h1H := hb_mem_H i xb₁ h1j
                  have h2H := hH_iff.mp h1H
                  exact (hO_iff.mpr
                    ⟨h2H, fun h => BlankOr.blank_ne_val (j i) (h2b.symm.trans h)⟩).2 h1j
                · exact h1j.trans h2j.symm
            have hu_eq : x₁.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ = x₂.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ := by
              by_cases h1 : xb₁ ∈ O i
              · exact (hu_blank_of_O i x₁ h1).trans (hu_blank_of_O i x₂ (hO_iff.mp h1)).symm
              · have h2 : xb₂ ∉ O i := fun h => h1 (hO_iff.mpr h)
                simpa [dec, xb₁, xb₂, h1, h2] using hdec_eq
            exact ⟨hb_eq, hu_eq⟩
          ext ⟨s, hs⟩
          rcases hs with (hsA₁ | ⟨i, rfl⟩) | ⟨i, rfl⟩
          · exact congrFun (congrArg Subtype.val hA₁_eq) ⟨s, hsA₁⟩
          · exact (hPair_eq i).1
          · exact (hPair_eq i).2
        · -- Surjective
          intro y
          let yB : XSub κ φ.B :=
            restrictSub φ.hB (subset_union_left.trans (subset_insert d B₁)) y
          let xA : XSub κ φ.A := φ.h.symm yB
          let t : BlankOr (ValIdx κ) := y.val ⟨d, mem_insert d B₁⟩
          have ht_G : ∀ k : ValIdx κ, t = BlankOr.val k → xA ∈ G_A k := by
            intro k hk
            have hsat := y.property ⟨d, mem_insert d B₁⟩ k hk
            have hsat' : (d.formula k).eval
                (extendBlank (restrictSub hB₁_closed (subset_insert d B₁) y).val) := by
              refine (Formula.eval_congr (d.formula k) ?_).mp hsat
              intro w hw
              have hwB₁ : w ∈ B₁ := hdDeps (mem_iUnion.mpr ⟨k, hw⟩)
              simp [restrictSub, extendBlank_of_mem _ hwB₁,
                extendBlank_of_mem _ (mem_insert_of_mem d hwB₁)]
            have hmem := (hdG k _).mp hsat'
            exact hmem.1
          let xA₁ : XSub κ A₁ := eL.symm ⟨(xA, t), ht_G⟩
          have hxA₁_A : restrictSub φ.hA (subset_insert r φ.A) xA₁ = xA := by
            have h := congrArg (fun z => z.val.1) (eL.apply_symm_apply ⟨(xA, t), ht_G⟩)
            exact h
          have hxA₁_r : xA₁.val ⟨r, mem_insert r φ.A⟩ = t := by
            have h := congrArg (fun z => z.val.2) (eL.apply_symm_apply ⟨(xA, t), ht_G⟩)
            exact h
          -- For each `i`, `z_i = y_{a_i}` satisfies the permissions `H i` at `xA₁`:
          let z : ValIdx κ → BlankOr (ValIdx κ) :=
            fun i => y.val ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩
          have hz_H : ∀ i k, z i = BlankOr.val k → xA₁ ∈ H i k := by
            intro i k hzk
            refine ⟨?_, fun hkj hxr => ?_⟩
            · rw [hxA₁_A, Homeomorph.apply_symm_apply]
              have hsat := y.property ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩ k hzk
              rw [← haG i k]
              refine (Formula.eval_congr ((a i).formula k) ?_).mp hsat
              intro w hw
              have hwB : w ∈ φ.B := haDeps i (mem_iUnion.mpr ⟨k, hw⟩)
              have hwB' : w ∈ B' := mem_insert_of_mem d (Or.inl hwB)
              simp only [extendBlank_of_mem _ hwB', restrictSub, extendBlank_of_mem _ hwB, yB]
            · rw [hxA₁_r] at hxr
              have hsat := y.property ⟨d, mem_insert d B₁⟩ i hxr
              have hsat' : (d.formula i).eval
                  (extendBlank (restrictSub hB₁_closed (subset_insert d B₁) y).val) := by
                refine (Formula.eval_congr (d.formula i) ?_).mp hsat
                intro w hw
                have hwB₁ : w ∈ B₁ := hdDeps (mem_iUnion.mpr ⟨i, hw⟩)
                simp [restrictSub, extendBlank_of_mem _ hwB₁,
                  extendBlank_of_mem _ (mem_insert_of_mem d hwB₁)]
              have hmem := (hdG i _).mp hsat'
              exact hmem.2 (hkj ▸ hzk)
          -- Choose `(bVal i, uVal i)` for each `i` just as in `realizeIsolatedPair`:
          let bVal : ValIdx κ → BlankOr (ValIdx κ) := fun i =>
            if z i = BlankOr.val (j i) then
              if p.val (b i) = BlankOr.val (j i) then BlankOr.val (j i) else BlankOr.blank
            else
              if xA₁ ∈ H i (j i) then
                if p.val (b i) = BlankOr.val (j i) then BlankOr.blank else BlankOr.val (j i)
              else BlankOr.blank
          let uVal : ValIdx κ → BlankOr (ValIdx κ) := fun i =>
            if z i = BlankOr.val (j i) then BlankOr.blank else z i
          let xRaw : A' → BlankOr (ValIdx κ) := fun s =>
            if hs : s.val ∈ A₁ then xA₁.val ⟨s.val, hs⟩
            else if hsB : s.val ∈ range b then bVal hsB.choose
            else
              have hsU : s.val ∈ range u := by
                rcases s.property with (h | h) | h
                · exact (hs h).elim
                · exact (hsB h).elim
                · exact h
              uVal hsU.choose
          have hxRaw_A₁ : ∀ s : A₁, xRaw ⟨s.val, Or.inl (Or.inl s.property)⟩ = xA₁.val s := by
            intro s; simp only [mem_range, s.property, ↓reduceDIte, Subtype.coe_eta, xRaw]
          have hxRaw_b : ∀ i, xRaw ⟨b i, Or.inl (Or.inr ⟨i, rfl⟩)⟩ = bVal i := by
            intro i
            simp only [xRaw, hbA₁ i, ↓reduceDIte, mem_range, exists_apply_eq_apply]
            congr 1
            exact hb_inj (Exists.choose_spec (show ∃ i', b i' = b i from ⟨i, rfl⟩))
          have hxRaw_u : ∀ i, xRaw ⟨u i, Or.inr ⟨i, rfl⟩⟩ = uVal i := by
            intro i
            have huA₁ : u i ∉ A₁ := fun h => huE₁ i (Or.inl h)
            have huB' : u i ∉ range b := fun h => huE₁ i (Or.inr h)
            simp only [xRaw, huA₁, huB', ↓reduceDIte]
            congr 1
            exact hu_inj (Exists.choose_spec (show ∃ i', u i' = u i from ⟨i, rfl⟩))
          -- Prove `xRaw` defines an element `x : XSub κ A'`:
          have hx_valid : ∀ (s : A') (k : ValIdx κ),
              xRaw s = BlankOr.val k → (s.val.formula k).eval (extendBlank xRaw) := by
            intro s k hsk
            rcases s.property with (hsA₁ | ⟨i, hsbi⟩) | ⟨i, hsui⟩
            · rw [hxRaw_A₁ ⟨s.val, hsA₁⟩] at hsk
              have hsat := xA₁.property ⟨s.val, hsA₁⟩ k hsk
              refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat
              intro w hw
              have hwA₁ : w ∈ A₁ := hA₁_closed s.val hsA₁ (mem_iUnion.mpr ⟨k, hw⟩)
              have hwA' : w ∈ A' := Or.inl (Or.inl hwA₁)
              rw [extendBlank_of_mem _ hwA₁, extendBlank_of_mem _ hwA']
              exact (hxRaw_A₁ ⟨w, hwA₁⟩).symm
            · have hEq : xRaw s = bVal i := by
                have : s = ⟨b i, Or.inl (Or.inr ⟨i, rfl⟩)⟩ := Subtype.ext hsbi.symm
                rw [this, hxRaw_b i]
              rw [hEq] at hsk
              have hbit : xA₁ ∈ bitP i k := by
                by_cases hzi : z i = BlankOr.val (j i)
                · by_cases hpb : p.val (b i) = BlankOr.val (j i)
                  · simp only [bVal, hzi, hpb, ↓reduceIte] at hsk
                    have hkj : j i = k := BlankOr.val_injective hsk
                    subst hkj
                    simpa [bitP] using hz_H i (j i) hzi
                  · simp only [bVal, hzi, hpb, ↓reduceIte] at hsk
                    exact (BlankOr.blank_ne_val k hsk).elim
                · by_cases hxH : xA₁ ∈ H i (j i)
                  · by_cases hpb : p.val (b i) = BlankOr.val (j i)
                    · simp only [bVal, hzi, hxH, hpb, ↓reduceIte] at hsk
                      exact (BlankOr.blank_ne_val k hsk).elim
                    · simp only [bVal, hzi, hxH, hpb, ↓reduceIte] at hsk
                      have hkj : j i = k := BlankOr.val_injective hsk
                      subst hkj
                      simpa [bitP] using hxH
                  · simp only [bVal, hzi, hxH, ↓reduceIte] at hsk
                    exact (BlankOr.blank_ne_val k hsk).elim
              have hsat : (s.val.formula k).eval (extendBlank xA₁.val) := by
                simpa only [hsbi] using (hbG i k xA₁).mpr hbit
              refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat
              intro w hw
              have hwA₁ : w ∈ A₁ := hbDeps i (mem_iUnion.mpr ⟨k, by simpa [hsbi] using hw⟩)
              have hwA' : w ∈ A' := Or.inl (Or.inl hwA₁)
              rw [extendBlank_of_mem _ hwA₁, extendBlank_of_mem _ hwA']
              exact (hxRaw_A₁ ⟨w, hwA₁⟩).symm
            · have hEq : xRaw s = uVal i := by
                have : s = ⟨u i, Or.inr ⟨i, rfl⟩⟩ := Subtype.ext hsui.symm
                rw [this, hxRaw_u i]
              rw [hEq] at hsk
              by_cases hzi : z i = BlankOr.val (j i)
              · simp only [uVal, hzi, ↓reduceIte] at hsk
                exact (BlankOr.blank_ne_val k hsk).elim
              · simp only [uVal, hzi, ↓reduceIte] at hsk
                have hkj : k ≠ j i := fun h => hzi (hsk.trans (by rw [h]))
                -- Build `xbi : XSub κ (insert (b i) A₁)` matching `xRaw` on `insert (b i) A₁`:
                let xbi : XSub κ (insert (b i) A₁) :=
                  ⟨fun w => xRaw ⟨w.val, hPairSub i w.property⟩, fun w m hwm => by
                    rcases mem_insert_iff.mp w.property with hwb | hwA₁
                    · have hEq : xRaw ⟨w.val, hPairSub i w.property⟩ = bVal i := by
                        have : (⟨w.val, hPairSub i w.property⟩ : A') =
                            ⟨b i, Or.inl (Or.inr ⟨i, rfl⟩)⟩ := Subtype.ext hwb
                        rw [this, hxRaw_b i]
                      dsimp only at hwm
                      rw [hEq] at hwm
                      have hbit : xA₁ ∈ bitP i m := by
                        by_cases hxH : xA₁ ∈ H i (j i)
                        · by_cases hpb : p.val (b i) = BlankOr.val (j i)
                          · simp only [bVal, hzi, hxH, hpb, ↓reduceIte] at hwm
                            exact (BlankOr.blank_ne_val m hwm).elim
                          · simp only [bVal, hzi, hxH, hpb, ↓reduceIte] at hwm
                            have hmj : j i = m := BlankOr.val_injective hwm
                            subst hmj
                            simpa only [↓reduceIte, bitP] using hxH
                        · simp only [bVal, hzi, hxH, ↓reduceIte] at hwm
                          exact (BlankOr.blank_ne_val m hwm).elim
                      have hsat : (w.val.formula m).eval (extendBlank xA₁.val) := by
                        simpa only [hwb] using (hbG i m xA₁).mpr hbit
                      refine (Formula.eval_congr (w.val.formula m) ?_).mp hsat
                      intro v hv
                      have hvA₁ : v ∈ A₁ := hbDeps i (mem_iUnion.mpr ⟨m, by simpa [hwb] using hv⟩)
                      simp [extendBlank_of_mem _ hvA₁,
                        extendBlank_of_mem _ (subset_insert (b i) A₁ hvA₁), hxRaw_A₁ ⟨v, hvA₁⟩]
                    · have hwm' : xA₁.val ⟨w.val, hwA₁⟩ = BlankOr.val m :=
                        (hxRaw_A₁ ⟨w.val, hwA₁⟩).symm.trans hwm
                      have hsat := xA₁.property ⟨w.val, hwA₁⟩ m hwm'
                      refine (Formula.eval_congr (w.val.formula m) ?_).mp hsat
                      intro v hv
                      have hvA₁ : v ∈ A₁ := hA₁_closed w.val hwA₁ (mem_iUnion.mpr ⟨m, hv⟩)
                      rw [extendBlank_of_mem _ hvA₁,
                        extendBlank_of_mem _ (subset_insert (b i) A₁ hvA₁)]
                      exact (hxRaw_A₁ ⟨v, hvA₁⟩).symm⟩
                have hxbi_A₁ : restrictSub hA₁_closed (subset_insert (b i) A₁) xbi = xA₁ := by
                  ext w; exact hxRaw_A₁ w
                have hxbi_not_O : xbi ∉ O i := by
                  have hxbi_b : xbi.val ⟨b i, mem_insert (b i) A₁⟩ = bVal i := hxRaw_b i
                  by_cases hpb : p.val (b i) = BlankOr.val (j i)
                  · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxbi_b, bVal, hzi]
                    split_ifs <;> exact BlankOr.blank_ne_val (j i)
                  · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxbi_A₁, hxbi_b, bVal, hzi,
                      not_and, not_not]
                    intro hxH
                    simp only [hxH, ↓reduceIte]
                have hmem : xbi ∈ uP i k := by
                  simp only [uP, hkj, ↓reduceIte, mem_inter_iff, mem_compl_iff, mem_ofPred_eq,
                    hxbi_A₁]
                  exact ⟨hz_H i k hsk, hxbi_not_O⟩
                have hsat : (s.val.formula k).eval (extendBlank xbi.val) := by
                  simpa only [hsui] using (huG i k xbi).mpr hmem
                refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat
                intro v hv
                have hvAb : v ∈ insert (b i) A₁ :=
                  huDeps i (mem_iUnion.mpr ⟨k, by simpa [hsui] using hv⟩)
                simp only [extendBlank_of_mem _ hvAb, extendBlank_of_mem _ (hPairSub i hvAb), xbi]
          let x : XSub κ A' := ⟨xRaw, hx_valid⟩
          refine ⟨x, ?_⟩
          have hx_A : projA x = xA := by
            have : projA x = restrictSub φ.hA (subset_insert r φ.A) xA₁ := by
              ext w; exact hxRaw_A₁ ⟨w.val, subset_insert r φ.A w.property⟩
            rw [this, hxA₁_A]
          ext ⟨s, hs⟩
          rcases mem_insert_iff.mp hs with hsd | (hsB | ⟨i, hsi⟩)
          · subst hsd
            rw [show (toF x).val ⟨s, hs⟩ =
                x.val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ from toF_raw_d x]
            exact (hxRaw_A₁ ⟨r, mem_insert r φ.A⟩).trans hxA₁_r
          · rw [show (toF x).val ⟨s, hs⟩ =
                (φ.h (projA x)).val ⟨s, hsB⟩ from toF_raw_B x ⟨s, hsB⟩, hx_A,
              Homeomorph.apply_symm_apply]
            rfl
          · subst hsi
            rw [show (toF x).val ⟨a i, hs⟩ = dec i x from toF_raw_a x i]
            have hxbi_A₁ : restrictSub hA₁_closed (subset_insert (b i) A₁)
                (restrictSub (hAb i) (hPairSub i) x) = xA₁ := by
              ext w; exact hxRaw_A₁ w
            have hxbi_b : (restrictSub (hAb i) (hPairSub i) x).val ⟨b i, mem_insert (b i) A₁⟩ =
                bVal i := hxRaw_b i
            have hxbi_O_iff : restrictSub (hAb i) (hPairSub i) x ∈ O i ↔
                z i = BlankOr.val (j i) := by
              by_cases hzi : z i = BlankOr.val (j i)
              · simp only [hzi, iff_true]
                by_cases hpb : p.val (b i) = BlankOr.val (j i)
                · simp only [ne_eq, hpb, ↓reduceIte, mem_ofPred_eq, hxbi_b, hzi, O, bVal]
                · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxbi_A₁, hxbi_b, bVal, hzi]
                  exact ⟨hz_H i (j i) hzi, BlankOr.blank_ne_val (j i)⟩
              · simp only [hzi, iff_false]
                by_cases hpb : p.val (b i) = BlankOr.val (j i)
                · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxbi_b, bVal, hzi]
                  split_ifs <;> exact BlankOr.blank_ne_val (j i)
                · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxbi_A₁, hxbi_b, bVal, hzi,
                    not_and, not_not]
                  intro hxH; simp only [hxH, ↓reduceIte]
            by_cases hzi : z i = BlankOr.val (j i)
            · simp only [hxbi_O_iff, hzi, ↓reduceIte, dec, z]
            · simp only [dec, hxbi_O_iff, hzi, ↓reduceIte]
              simp only [hxRaw_u i, hzi, ↓reduceIte, uVal, z, x]
      -- Build the homeomorphism `hNew : XSub κ A' ≃ₜ XSub κ B'` and verify all properties!
      let hNew : XSub κ A' ≃ₜ XSub κ B' :=
        homeoOfContinuousBijective toF hcont hbij
      have hpq' : hNew (restrictFromFull hA'_closed p) = restrictFromFull hB'_closed q := by
        ext ⟨s, hs⟩
        rcases mem_insert_iff.mp hs with hsd | (hsB | ⟨i, hsi⟩)
        · subst hsd
          change toF_raw (restrictFromFull hA'_closed p) ⟨s, hs⟩ = q.val s
          rw [show toF_raw (restrictFromFull hA'_closed p) ⟨s, hs⟩ =
              (restrictFromFull hA'_closed p).val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ from
              toF_raw_d (restrictFromFull hA'_closed p)]
          exact hpr.trans hqd.symm
        · change toF_raw (restrictFromFull hA'_closed p) ⟨s, hs⟩ = q.val s
          rw [show toF_raw (restrictFromFull hA'_closed p) ⟨s, hs⟩ =
              (φ.h (projA (restrictFromFull hA'_closed p))).val ⟨s, hsB⟩ from
              toF_raw_B (restrictFromFull hA'_closed p) ⟨s, hsB⟩]
          have h1 : projA (restrictFromFull hA'_closed p) = restrictFromFull φ.hA p := by
            ext w; rfl
          rw [h1, φ.hpq]
          rfl
        · subst hsi
          have hEq : (⟨a i, hs⟩ : B') = ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩ := rfl
          change toF_raw (restrictFromFull hA'_closed p) ⟨a i, hs⟩ = q.val (a i)
          rw [hEq, toF_raw_a, hj i]
          have hp_in_Oi :
              restrictSub (hAb i) (hPairSub i) (restrictFromFull hA'_closed p) ∈ O i := by
            by_cases hpb : p.val (b i) = BlankOr.val (j i)
            · simp only [restrictSub, ne_eq, hpb, ↓reduceIte, restrictFromFull, mem_ofPred_eq, O]
            · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, restrictSub, restrictFromFull]
              exact ⟨hp_H i, hpb⟩
          simp only [hp_in_Oi, ↓reduceIte, dec]
      let ψ : PartialIso κ p q := ⟨A', B', hA'_closed, hB'_closed, hNew, hpq'⟩
      refine ⟨ψ, ?_, Or.inl (Or.inl (mem_insert r φ.A)), ?_, ?_⟩
      · refine ⟨(subset_insert r φ.A).trans (subset_union_left.trans subset_union_left),
          subset_union_left.trans (subset_insert d B₁), fun x => ?_⟩
        ext s
        change toF_raw x ⟨s.val, mem_insert_of_mem d (Or.inl s.property)⟩ = (φ.h (projA x)).val s
        exact toF_raw_B x s
      · -- `#(A' \ φ.A) ≤ κ`
        have hsub : (A' \ φ.A : Set (Row κ)) ⊆ ({r} ∪ range b) ∪ range u := by
          intro s ⟨hs, hsA⟩
          rcases hs with ((hsA₁ | hsB') | hsU)
          · rcases mem_insert_iff.mp hsA₁ with rfl | h
            · exact Or.inl (Or.inl (mem_singleton _))
            · exact (hsA h).elim
          · exact Or.inl (Or.inr hsB')
          · exact Or.inr hsU
        calc #(A' \ φ.A : Set (Row κ))
            ≤ #((({r} ∪ range b) ∪ range u : Set (Row κ))) := Cardinal.mk_le_mk_of_subset hsub
          _ ≤ #({r} ∪ range b : Set (Row κ)) + #(range u) := Cardinal.mk_union_le _ _
          _ ≤ (#({r} : Set (Row κ)) + #(range b)) + #(range u) :=
              add_le_add_left (Cardinal.mk_union_le _ _) _
          _ ≤ (κ + κ) + κ := by
              have h1 : #({r} : Set (Row κ)) ≤ κ := by
                simp only [Cardinal.mk_fintype, Fintype.card_unique, Nat.cast_one]
                exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 1))) hκ
              have h2 : #(range b) ≤ κ := by
                rw [Cardinal.mk_range_eq b hb_inj, mk_valIdx]
              have h3 : #(range u) ≤ κ := by
                rw [Cardinal.mk_range_eq u hu_inj, mk_valIdx]
              gcongr
          _ = κ := by rw [Cardinal.add_eq_self hκ, Cardinal.add_eq_self hκ]
      · -- `#(B' \ φ.B) ≤ κ`
        have hsub : (B' \ φ.B : Set (Row κ)) ⊆ insert d (range a) := by
          intro s ⟨hs, hsB⟩
          rcases mem_insert_iff.mp hs with rfl | (h | h)
          · exact mem_insert _ _
          · exact (hsB h).elim
          · exact mem_insert_of_mem _ h
        calc #(B' \ φ.B : Set (Row κ))
            ≤ #(insert d (range a) : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hsub
          _ ≤ #(range a) + 1 := Cardinal.mk_insert_le
          _ = κ + 1 := by rw [Cardinal.mk_range_eq a ha_inj, mk_valIdx]
          _ = κ := Cardinal.add_one_eq hκ

end TopologyByExample.HomogeneousCellularity
