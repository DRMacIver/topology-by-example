/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.ModelTheory.ElementarySubstructures
public import TopologyByExample.Forcing.Logic.Realize

/-!
# The Mostowski collapse

The Mostowski collapse of a class of sets. On an extensional class it is an isomorphism for `∈` and
preserves the truth of all formulas. The file also translates the formulas of set theory into the
formulas of Mathlib's model theory and shows that elementary substructures preserve truth.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open FirstOrder FirstOrder.Language ZFFormula

/-! ### First-order language of set theory in `Mathlib.ModelTheory` -/

/-- The first-order language of set theory: no function symbols and a single binary relation `∈`. -/
def setLang : Language.{0, 0} where
  Functions _ := Empty
  Relations
    | 2 => Unit
    | _ => Empty

/-- The binary membership relation symbol in `setLang`. -/
def setLang.memRel : setLang.Relations 2 := ()

/-- Standard `setLang`-structure on `ZFSet.{u}`, interpreting `memRel` as `∈`. -/
instance instSetLangStructureZFSet : setLang.Structure ZFSet.{u} where
  funMap f := Empty.elim f
  RelMap {n} r xs :=
    match n, r with
    | 2, () => xs 0 ∈ xs 1

theorem setLang_card_le_aleph0 : setLang.card ≤ Cardinal.aleph0 := by
  rw [Language.card]
  have hF : (Σ n, setLang.Functions n) ≃ Empty :=
    ⟨fun ⟨_, f⟩ => Empty.elim f, Empty.elim, fun ⟨_, f⟩ => Empty.elim f, fun e => Empty.elim e⟩
  have hR : (Σ n, setLang.Relations n) ≃ Unit :=
    ⟨fun _ => (), fun _ => ⟨2, ()⟩, fun ⟨n, r⟩ => by
        rcases n with _ | _ | _ | n
        · exact Empty.elim r
        · exact Empty.elim r
        · cases r; rfl
        · exact Empty.elim r,
      fun () => rfl⟩
  have hSym : setLang.Symbols ≃ Unit :=
    (hF.sumCongr hR).trans (Equiv.emptySum Empty Unit)
  rw [Cardinal.mk_congr hSym, Cardinal.mk_punit]
  exact Cardinal.one_le_aleph0

/-! ### Translation from `ZFFormula` to `setLang.BoundedFormula` -/

/-- Convert a de Bruijn index `i` in `ZFFormula` (with `n` bound variables in scope and `m + 1`
free variable slots) into a `setLang.Term (Fin (m + 1) ⊕ Fin n)`. -/
def varTerm (m n i : ℕ) : setLang.Term (Fin (m + 1) ⊕ Fin n) :=
  if h : i < n then
    Term.var (Sum.inr ⟨n - 1 - i, by omega⟩)
  else if h' : i - n < m + 1 then
    Term.var (Sum.inl ⟨i - n, h'⟩)
  else
    Term.var (Sum.inl ⟨0, Nat.zero_lt_succ m⟩)

/-- Translate a `ZFFormula` into a `setLang.BoundedFormula (Fin (m + 1)) n`. -/
def toBoundedFormula (m : ℕ) : ∀ (n : ℕ), ZFFormula → setLang.BoundedFormula (Fin (m + 1)) n
  | n, .mem i j =>
      setLang.memRel.boundedFormula ![varTerm m n i, varTerm m n j]
  | n, .eq i j =>
      (varTerm m n i).bdEqual (varTerm m n j)
  | n, .not φ => (toBoundedFormula m n φ).not
  | n, .and φ ψ => (toBoundedFormula m n φ) ⊓ (toBoundedFormula m n ψ)
  | n, .ex φ => ∃' (toBoundedFormula m (n + 1) φ)

private theorem realize_varTerm_substructure {S : setLang.Substructure ZFSet.{u}}
    {m n i : ℕ} (hi : i < m + 1 + n)
    {v : Fin (m + 1) → S} {xs : Fin n → S} {ρ : ℕ → ZFSet.{u}}
    (hxs : ∀ j (hj : j < n), ρ j = (xs ⟨n - 1 - j, by omega⟩).val)
    (hv : ∀ j (hj₁ : n ≤ j) (hj₂ : j < m + 1 + n), ρ j = (v ⟨j - n, by omega⟩).val) :
    ((varTerm m n i).realize (Sum.elim v xs)).val = ρ i := by
  unfold varTerm
  split_ifs with h₁ h₂
  · simp only [Term.realize_var, Sum.elim_inr]
    exact (hxs i h₁).symm
  · simp only [Term.realize_var, Sum.elim_inl]
    exact (hv i (by omega) hi).symm
  · omega

private theorem realize_toBoundedFormula_substructure {S : setLang.Substructure ZFSet.{u}}
    {m : ℕ} :
    ∀ {n : ℕ} (φ : ZFFormula), φ.freeBound ≤ m + 1 + n →
      ∀ {v : Fin (m + 1) → S} {xs : Fin n → S} {ρ : ℕ → ZFSet.{u}},
      (∀ j (hj : j < n), ρ j = (xs ⟨n - 1 - j, by omega⟩).val) →
      (∀ j (hj₁ : n ≤ j) (hj₂ : j < m + 1 + n), ρ j = (v ⟨j - n, by omega⟩).val) →
      ((toBoundedFormula m n φ).Realize v xs ↔ Realize (S : Set ZFSet.{u}) φ ρ)
  | n, .mem i j, hbd, v, xs, ρ, hxs, hv => by
    have hi : i < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self i)
      ((le_max_left _ _).trans hbd)
    have hj : j < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self j)
      ((le_max_right _ _).trans hbd)
    simp only [toBoundedFormula, BoundedFormula.realize_rel, realize_mem]
    change (((varTerm m n i).realize (Sum.elim v xs)).val ∈
      ((varTerm m n j).realize (Sum.elim v xs)).val) ↔ ρ i ∈ ρ j
    rw [realize_varTerm_substructure hi hxs hv, realize_varTerm_substructure hj hxs hv]
  | n, .eq i j, hbd, v, xs, ρ, hxs, hv => by
    have hi : i < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self i)
      ((le_max_left _ _).trans hbd)
    have hj : j < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self j)
      ((le_max_right _ _).trans hbd)
    simp only [toBoundedFormula, BoundedFormula.realize_bdEqual, realize_eq]
    rw [Subtype.ext_iff, realize_varTerm_substructure hi hxs hv,
      realize_varTerm_substructure hj hxs hv]
  | n, .not φ, hbd, _, _, _, hxs, hv => by
    simp only [toBoundedFormula, BoundedFormula.realize_not, realize_not]
    exact not_congr (realize_toBoundedFormula_substructure φ hbd hxs hv)
  | n, .and φ ψ, hbd, _, _, _, hxs, hv => by
    simp only [toBoundedFormula, BoundedFormula.realize_inf, realize_and]
    exact and_congr
      (realize_toBoundedFormula_substructure φ ((le_max_left _ _).trans hbd) hxs hv)
      (realize_toBoundedFormula_substructure ψ ((le_max_right _ _).trans hbd) hxs hv)
  | n, .ex φ, hbd, v, xs, ρ, hxs, hv => by
    have hbd' : φ.freeBound ≤ m + 1 + (n + 1) := by
      simp only [freeBound] at hbd
      omega
    simp only [toBoundedFormula, BoundedFormula.realize_ex, realize_ex]
    constructor
    · rintro ⟨a, ha⟩
      refine ⟨a.val, a.property, ?_⟩
      refine (realize_toBoundedFormula_substructure φ hbd' (v := v) (xs := Fin.snoc xs a)
        (ρ := envCons a.val ρ) ?_ ?_).mp ha
      · intro j hj
        cases j with
        | zero =>
          have hidx : (⟨n + 1 - 1 - 0, by omega⟩ : Fin (n + 1)) = Fin.last n := by
            ext; simp
          rw [hidx, Fin.snoc_last]; rfl
        | succ j =>
          have hidx : (⟨n + 1 - 1 - (j + 1), by omega⟩ : Fin (n + 1)) =
              Fin.castSucc ⟨n - 1 - j, by omega⟩ := by
            ext; simp; omega
          rw [hidx, Fin.snoc_castSucc, envCons_succ]
          exact hxs j (by omega)
      · intro j hj₁ hj₂
        cases j with
        | zero => omega
        | succ j =>
          have hidx : (⟨j + 1 - (n + 1), by omega⟩ : Fin (m + 1)) = ⟨j - n, by omega⟩ := by
            ext; simp
          rw [hidx, envCons_succ]
          exact hv j (by omega) (by omega)
    · rintro ⟨x, hxS, hx⟩
      refine ⟨⟨x, hxS⟩, ?_⟩
      refine (realize_toBoundedFormula_substructure φ hbd' (v := v) (xs := Fin.snoc xs ⟨x, hxS⟩)
        (ρ := envCons x ρ) ?_ ?_).mpr hx
      · intro j hj
        cases j with
        | zero =>
          have hidx : (⟨n + 1 - 1 - 0, by omega⟩ : Fin (n + 1)) = Fin.last n := by
            ext; simp
          rw [hidx, Fin.snoc_last]; rfl
        | succ j =>
          have hidx : (⟨n + 1 - 1 - (j + 1), by omega⟩ : Fin (n + 1)) =
              Fin.castSucc ⟨n - 1 - j, by omega⟩ := by
            ext; simp; omega
          rw [hidx, Fin.snoc_castSucc, envCons_succ]
          exact hxs j (by omega)
      · intro j hj₁ hj₂
        cases j with
        | zero => omega
        | succ j =>
          have hidx : (⟨j + 1 - (n + 1), by omega⟩ : Fin (m + 1)) = ⟨j - n, by omega⟩ := by
            ext; simp
          rw [hidx, envCons_succ]
          exact hv j (by omega) (by omega)

/-- An elementary `setLang`-substructure `S ⪯ ZFSet.{u}` preserves `Realize` for every
`ZFFormula` on assignments taking values in `S`. -/
theorem realize_elementarySubstructure_iff
    (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ (S : Set ZFSet.{u})) :
    Realize (S : Set ZFSet.{u}) φ ρ ↔ Realize Set.univ φ ρ := by
  let m := φ.freeBound
  let vS : Fin (m + 1) → S := fun i => ⟨ρ i.val, hρ i.val⟩
  let vTop : Fin (m + 1) → (⊤ : setLang.Substructure ZFSet.{u}) :=
    fun i => ⟨ρ i.val, Set.mem_univ _⟩
  have hS : (toBoundedFormula m 0 φ).Realize vS Fin.elim0 ↔ Realize (S : Set ZFSet.{u}) φ ρ :=
    realize_toBoundedFormula_substructure (S := (S : setLang.Substructure ZFSet.{u}))
      φ (by omega) (fun _ hj => (Nat.not_lt_zero _ hj).elim) (fun j _ _ => rfl)
  have hTop : (toBoundedFormula m 0 φ).Realize vTop Fin.elim0 ↔ Realize Set.univ φ ρ :=
    realize_toBoundedFormula_substructure (S := (⊤ : setLang.Substructure ZFSet.{u}))
      φ (by omega) (fun _ hj => (Nat.not_lt_zero _ hj).elim) (fun j _ _ => rfl)
  have hTop_eq : (toBoundedFormula m 0 φ).Realize (Subtype.val ∘ vS) Fin.elim0 ↔
      (toBoundedFormula m 0 φ).Realize vTop Fin.elim0 := by
    change Formula.Realize (toBoundedFormula m 0 φ) (Subtype.val ∘ vS) ↔
      Formula.Realize (toBoundedFormula m 0 φ) vTop
    have h := Substructure.realize_formula_top (L := setLang) (M := ZFSet.{u})
      (φ := toBoundedFormula m 0 φ) (v := vTop)
    exact h.symm
  have hElem : (toBoundedFormula m 0 φ).Realize (Subtype.val ∘ vS) Fin.elim0 ↔
      (toBoundedFormula m 0 φ).Realize vS Fin.elim0 :=
    S.isElementary (toBoundedFormula m 0 φ) vS
  rw [← hS, ← hElem, hTop_eq, hTop]

/-! ### Mostowski Collapse -/

/-- A subset `S ⊆ ZFSet.{u}` is extensional if distinct elements of `S` differ on some
element of `S`. -/
def IsExtensionalIn (S : Set ZFSet.{u}) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, (∀ z ∈ S, z ∈ x ↔ z ∈ y) → x = y

/-- Auxiliary `Small` instance for the subset of elements of `x` belonging to `S`. -/
instance small_mem_and (S : Set ZFSet.{u}) (x : ZFSet.{u}) :
    Small.{u} { y : ZFSet.{u} // y ∈ x ∧ y ∈ S } :=
  small_of_injective (f := fun y : { y : ZFSet.{u} // y ∈ x ∧ y ∈ S } =>
    (⟨y.val, y.property.1⟩ : x)) (fun _ _ h => Subtype.ext (Subtype.mk.inj h))

/-- The Mostowski collapse of `x` relative to a class `S ⊆ ZFSet.{u}`:
`π(x) = { π(y) | y ∈ x ∧ y ∈ S }`. -/
def mostowskiCollapse (S : Set ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun y : { y : ZFSet.{u} // y ∈ x ∧ y ∈ S } => mostowskiCollapse S y.val)
termination_by x
decreasing_by exact y.property.1

theorem mem_mostowskiCollapse {S : Set ZFSet.{u}} {x z : ZFSet.{u}} :
    z ∈ mostowskiCollapse S x ↔ ∃ y ∈ S, y ∈ x ∧ mostowskiCollapse S y = z := by
  rw [mostowskiCollapse, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨y, hyx, hyS⟩, rfl⟩
    exact ⟨y, hyS, hyx, rfl⟩
  · rintro ⟨y, hyS, hyx, rfl⟩
    exact ⟨⟨y, hyx, hyS⟩, rfl⟩

/-- On an extensional class `S`, the Mostowski collapse is injective. -/
theorem mostowskiCollapse_injOn {S : Set ZFSet.{u}} (hS : IsExtensionalIn S) :
    Set.InjOn (mostowskiCollapse S) S := by
  intro x hxS
  induction x using ZFSet.inductionOn with
  | h x ih =>
    intro y hyS heq
    apply hS x hxS y hyS
    intro z hzS
    constructor
    · intro hzx
      have hmem : mostowskiCollapse S z ∈ mostowskiCollapse S y := by
        rw [← heq, mem_mostowskiCollapse]
        exact ⟨z, hzS, hzx, rfl⟩
      rw [mem_mostowskiCollapse] at hmem
      obtain ⟨w, hwS, hwy, hwz⟩ := hmem
      have hzw : z = w := ih z hzx hzS hwS hwz.symm
      exact hzw ▸ hwy
    · intro hzy
      have hmem : mostowskiCollapse S z ∈ mostowskiCollapse S x := by
        rw [heq, mem_mostowskiCollapse]
        exact ⟨z, hzS, hzy, rfl⟩
      rw [mem_mostowskiCollapse] at hmem
      obtain ⟨w, hwS, hwx, hwz⟩ := hmem
      have hwz' : w = z := ih w hwx hwS hzS hwz
      exact hwz' ▸ hwx

/-- On an extensional class `S`, the Mostowski collapse is an `∈`-isomorphism. -/
theorem mostowskiCollapse_mem_iff {S : Set ZFSet.{u}} (hS : IsExtensionalIn S)
    {x y : ZFSet.{u}} (hx : x ∈ S) :
    mostowskiCollapse S x ∈ mostowskiCollapse S y ↔ x ∈ y := by
  rw [mem_mostowskiCollapse]
  constructor
  · rintro ⟨w, hwS, hwy, hwx⟩
    have heq : w = x := mostowskiCollapse_injOn hS hwS hx hwx
    exact heq ▸ hwy
  · intro hxy
    exact ⟨x, hx, hxy, rfl⟩

/-- The image of any class under its Mostowski collapse is transitive. -/
theorem isTransitiveClass_mostowskiCollapse_image (S : Set ZFSet.{u}) :
    IsTransitiveClass (mostowskiCollapse S '' S) := by
  rintro u v ⟨x, _, rfl⟩ hvu
  rw [mem_mostowskiCollapse] at hvu
  obtain ⟨y, hyS, _, rfl⟩ := hvu
  exact ⟨y, hyS, rfl⟩

/-- The Mostowski collapse of an extensional class preserves satisfaction of every `ZFFormula`. -/
theorem realize_mostowskiCollapse_image {S : Set ZFSet.{u}} (hS : IsExtensionalIn S)
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ S) :
    Realize (mostowskiCollapse S '' S) φ (mostowskiCollapse S ∘ ρ) ↔ Realize S φ ρ := by
  induction φ generalizing ρ with
  | mem i j =>
    exact mostowskiCollapse_mem_iff hS (hρ i)
  | eq i j =>
    exact (mostowskiCollapse_injOn hS).eq_iff (hρ i) (hρ j)
  | not φ ih =>
    exact not_congr (ih ρ hρ)
  | and φ ψ ih₁ ih₂ =>
    exact and_congr (ih₁ ρ hρ) (ih₂ ρ hρ)
  | ex φ ih =>
    simp only [realize_ex]
    constructor
    · rintro ⟨u, ⟨x, hxS, rfl⟩, hu⟩
      refine ⟨x, hxS, ?_⟩
      have hcomp : envCons (mostowskiCollapse S x) (mostowskiCollapse S ∘ ρ) =
          mostowskiCollapse S ∘ envCons x ρ := by
        funext i; cases i <;> rfl
      rw [hcomp] at hu
      exact (ih (envCons x ρ) (fun i => by
        cases i with | zero => exact hxS | succ i => exact hρ i)).mp hu
    · rintro ⟨x, hxS, hx⟩
      refine ⟨mostowskiCollapse S x, ⟨x, hxS, rfl⟩, ?_⟩
      have hcomp : envCons (mostowskiCollapse S x) (mostowskiCollapse S ∘ ρ) =
          mostowskiCollapse S ∘ envCons x ρ := by
        funext i; cases i <;> rfl
      rw [hcomp]
      exact (ih (envCons x ρ) (fun i => by
        cases i with | zero => exact hxS | succ i => exact hρ i)).mpr hx

end TopologyByExample.Forcing
