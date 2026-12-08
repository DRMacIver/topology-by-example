/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.ModelTheory.Skolem
public import TopologyByExample.Forcing.Absoluteness

/-!
# Mostowski Collapse and Existence of Countable Transitive Models of ZFC

This file constructs a concrete countable transitive model of ZFC (`CTM`) inside `ZFSet.{u}`:

1. Equip `ZFSet.{u}` with a `FirstOrder.Language` structure `setLang` having one binary
   relation `∈`.
2. Translate `ZFFormula` to `setLang.BoundedFormula`, so any `setLang.ElementarySubstructure` of
   `ZFSet.{u}` preserves `Realize` for every `ZFFormula`.
3. Apply Mathlib's Downward Löwenheim–Skolem theorem to get a countable `S ⪯ ZFSet.{u}`.
4. Apply the **Mostowski Collapse** `mostowskiCollapse S` to obtain a countable transitive subset
   `M = mostowskiCollapse S '' S` isomorphic to `(S, ∈)`, and transfer all ZFC axioms to `M`.

This yields `Nonempty CTM.{u}` with no additional axioms beyond Lean's standard foundations.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open FirstOrder FirstOrder.Language ZFFormula
open scoped Cardinal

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

/-! ### Characterizing `ω` by a `Δ₀` Formula -/

/-- `Δ₀` formula characterizing the von Neumann ordinal `ω`: an ordinal containing `∅`, closed
under successor, every element of which is either `∅` or a successor. -/
def ZFFormula.isOmega (w : ℕ) : ZFFormula :=
  .and (isOrdinal w)
    (.and (bex w (isEmpty 0))
      (.and (ball w (bex (w + 1) (isSucc 1 0)))
        (ball w ((isEmpty 0).or (bex (w + 1) (isSucc 0 1))))))

theorem ZFFormula.isDelta0_isOmega (w : ℕ) : IsDelta0Formula (isOmega w) :=
  .and (isDelta0_isOrdinal w)
    (.and (.bex w (isDelta0_isEmpty 0))
      (.and (.ball w (.bex _ (isDelta0_isSucc 1 0)))
        (.ball w (.or (isDelta0_isEmpty 0) (.bex _ (isDelta0_isSucc 0 1))))))

/-- The `n`-th finite von Neumann ordinal as a `ZFSet.{u}`. -/
def natToZF : ℕ → ZFSet.{u}
  | 0 => ∅
  | n + 1 => insert (natToZF n) (natToZF n)

private theorem natToZF_eq_ofNat (n : ℕ) : natToZF.{u} n = ZFSet.mk (PSet.ofNat n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [natToZF, ih, PSet.ofNat]
    rfl

private theorem mem_omega_iff_exists_natToZF {x : ZFSet.{u}} :
    x ∈ ZFSet.omega ↔ ∃ n : ℕ, x = natToZF n := by
  induction x using Quotient.inductionOn with
  | _ x =>
    constructor
    · rintro ⟨⟨n⟩, h⟩
      exact ⟨n, (ZFSet.sound h).trans (natToZF_eq_ofNat n).symm⟩
    · rintro ⟨n, h⟩
      rw [h, natToZF_eq_ofNat]
      exact ⟨⟨n⟩, PSet.Equiv.rfl⟩

private theorem isOrdinal_natToZF (n : ℕ) : ZFSet.IsOrdinal (natToZF.{u} n) := by
  induction n with
  | zero => exact ZFSet.isOrdinal_empty
  | succ n ih => exact ZFSet.isOrdinal_succ ih

private theorem isOrdinal_omega : ZFSet.IsOrdinal (ZFSet.omega.{u}) := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨fun y hy => ?_, fun y hy => ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff_exists_natToZF.mp hy
    clear hy
    induction n with
    | zero => exact ZFSet.empty_subset _
    | succ n ih =>
      intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzn
      · exact mem_omega_iff_exists_natToZF.mpr ⟨n, rfl⟩
      · exact ih hzn
  · obtain ⟨n, rfl⟩ := mem_omega_iff_exists_natToZF.mp hy
    exact isOrdinal_natToZF n

theorem realize_isOmega_iff {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {w : ℕ} {ρ : ℕ → ZFSet.{u}} (hw : ρ w ∈ M) :
    Realize M (isOmega w) ρ ↔ ρ w = ZFSet.omega := by
  rw [isOmega, realize_and, realize_and, realize_and,
    realize_isOrdinal hM hw,
    realize_bex_of_transitive hM hw,
    realize_ball_of_transitive hM hw,
    realize_ball_of_transitive hM hw]
  constructor
  · rintro ⟨_, ⟨z, hzw, hz0⟩, hsucc, hcases⟩
    rw [realize_isEmpty hM (hM hw hzw)] at hz0
    simp only [envCons_zero] at hz0
    have h0 : (∅ : ZFSet.{u}) ∈ ρ w := hz0 ▸ hzw
    have hsub : ZFSet.omega ⊆ ρ w := by
      intro x hx
      obtain ⟨n, rfl⟩ := mem_omega_iff_exists_natToZF.mp hx
      clear hx
      induction n with
      | zero => exact h0
      | succ n ih =>
        have hstep := hsucc (natToZF n) ih
        rw [realize_bex_of_transitive hM (by simpa using hw)] at hstep
        obtain ⟨s, hsw, hs⟩ := hstep
        rw [realize_isSucc hM (x := 1) (y := 0) (by simpa using hM hw ih) (hM hw hsw)] at hs
        simp only [envCons_zero, envCons_succ] at hs
        change insert (natToZF n) (natToZF n) ∈ ρ w
        exact hs ▸ hsw
    have hsup : ρ w ⊆ ZFSet.omega := by
      intro x hx
      induction x using ZFSet.inductionOn with
      | h x ih =>
        have hc := hcases x hx
        rw [realize_or, realize_isEmpty hM (hM hw hx),
          realize_bex_of_transitive hM (by simpa using hw)] at hc
        simp only [envCons_zero] at hc
        rcases hc with rfl | ⟨k, hkw, hk⟩
        · exact ZFSet.omega_zero
        · rw [realize_isSucc hM (x := 0) (y := 1) (hM hw hkw) (by simpa using hM hw hx)] at hk
          simp only [envCons_zero, envCons_succ] at hk
          have hkx : k ∈ x := by rw [hk]; exact ZFSet.mem_insert k k
          rw [hk]
          exact ZFSet.omega_succ (ih k hkx hkw)
    exact le_antisymm hsup hsub
  · intro heq
    refine ⟨heq ▸ isOrdinal_omega, ⟨∅, heq ▸ ZFSet.omega_zero, ?_⟩, ?_, ?_⟩
    · rw [realize_isEmpty hM (hM hw (heq ▸ ZFSet.omega_zero))]
      rfl
    · intro n hn
      rw [realize_bex_of_transitive hM (by simpa using hw)]
      have hns : insert n n ∈ ρ w := heq ▸ ZFSet.omega_succ (heq ▸ hn)
      refine ⟨insert n n, hns, ?_⟩
      rw [realize_isSucc hM (x := 1) (y := 0) (by simpa using hM hw hn) (hM hw hns)]
      rfl
    · intro n hn
      rw [realize_or, realize_isEmpty hM (hM hw hn),
        realize_bex_of_transitive hM (by simpa using hw)]
      obtain ⟨k, rfl⟩ := mem_omega_iff_exists_natToZF.mp (heq ▸ hn)
      cases k with
      | zero => exact Or.inl rfl
      | succ k =>
        right
        have hkw : natToZF k ∈ ρ w := heq ▸ mem_omega_iff_exists_natToZF.mpr ⟨k, rfl⟩
        refine ⟨natToZF k, hkw, ?_⟩
        rw [realize_isSucc hM (x := 0) (y := 1) (hM hw hkw) (by simpa using hM hw hn)]
        rfl

/-! ### Transfer of ZFC Axioms to the Mostowski Collapse of an Elementary Substructure -/

/-- An elementary substructure `S ⪯ ZFSet.{u}` is extensional. -/
theorem isExtensionalIn_elementarySubstructure
    (S : setLang.ElementarySubstructure ZFSet.{u}) :
    IsExtensionalIn (S : Set ZFSet.{u}) := by
  intro x hx y hy hxy
  let extF : ZFFormula :=
    (ZFFormula.all ((ZFFormula.mem 0 1).iff (ZFFormula.mem 0 2))).imp (.eq 0 1)
  have hρ : ∀ i, envOfList [x, y] i ∈ (S : Set ZFSet.{u}) := by
    intro i
    rcases i with _ | _ | i
    · exact hx
    · exact hy
    · have h0 : Realize Set.univ (.ex (isEmpty 0)) (fun _ => x) :=
        ⟨∅, trivial, (realize_isEmpty (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
      rw [← realize_elementarySubstructure_iff S _ _ (fun _ => hx)] at h0
      obtain ⟨e, heS, he0⟩ := h0
      have he_eq : e = ∅ := by
        have h' := (realize_elementarySubstructure_iff S (isEmpty 0) (envCons e (fun _ => x))
          (fun i => by cases i <;> assumption)).mp he0
        exact (realize_isEmpty (fun _ _ _ _ => trivial) trivial).mp h'
      change ∅ ∈ (S : Set ZFSet.{u})
      rw [← he_eq]
      exact heS
  have huniv : Realize Set.univ extF (envOfList [x, y]) := by
    simp only [extF, realize_imp, realize_all, realize_iff, realize_mem, realize_eq,
      envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    intro h
    exact ZFSet.ext fun z => h z trivial
  rw [← realize_elementarySubstructure_iff S extF (envOfList [x, y]) hρ] at huniv
  simp only [extF, realize_imp, realize_all, realize_iff, realize_mem, realize_eq,
    envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ] at huniv
  exact huniv hxy

private theorem mostowski_transfer
    (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :
    ∃ ρ' : ℕ → ZFSet.{u},
      (∀ i, ρ' i ∈ (S : Set ZFSet.{u})) ∧
      (∀ i, mostowskiCollapse (S : Set ZFSet.{u}) (ρ' i) = ρ i) ∧
      (Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ ρ ↔
        Realize Set.univ φ ρ') := by
  let Sc : Set ZFSet.{u} := (S : Set ZFSet.{u})
  let π := mostowskiCollapse Sc
  have hExt : IsExtensionalIn Sc := isExtensionalIn_elementarySubstructure S
  let ρ' : ℕ → ZFSet.{u} := fun i => Classical.choose (hρ i)
  have hρ'S : ∀ i, ρ' i ∈ Sc := fun i => (Classical.choose_spec (hρ i)).1
  have hρ'eq : ∀ i, π (ρ' i) = ρ i := fun i => (Classical.choose_spec (hρ i)).2
  have hcomp : π ∘ ρ' = ρ := funext hρ'eq
  refine ⟨ρ', hρ'S, hρ'eq, ?_⟩
  rw [← hcomp, realize_mostowskiCollapse_image hExt φ ρ' hρ'S,
    realize_elementarySubstructure_iff S φ ρ' hρ'S]

private theorem mostowski_separation (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    (a : ZFSet.{u}) (ha : a ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :
    ∃ b ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      ∀ x : ZFSet.{u}, x ∈ b ↔
        x ∈ a ∧ Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ
          (envCons x ρ) := by
  set M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image _
  let sepF : ZFFormula :=
    .ex (.all ((ZFFormula.mem 0 1).iff
      (.and (.mem 0 2) (φ.reindex (fun | 0 => 0 | n + 1 => n + 3)))))
  have hρa : ∀ i, envCons a ρ i ∈ M := fun i => by
    cases i with | zero => exact ha | succ i => exact hρ i
  obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S sepF (envCons a ρ) hρa
  have huniv : Realize Set.univ sepF ρ' := by
    refine ⟨ZFSet.sep (fun x => Realize Set.univ φ (envCons x (fun i => ρ' (i + 1))))
      (ρ' 0), trivial, ?_⟩
    rw [realize_all]
    intro x _
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex]
    simp only [envCons_zero, envCons_succ, ZFSet.mem_sep]
    refine and_congr_right fun _ => ?_
    refine realize_congr fun i _ => ?_
    cases i <;> rfl
  obtain ⟨b, hbM, hb⟩ := hiff.mpr huniv
  rw [realize_all] at hb
  refine ⟨b, hbM, fun x => ?_⟩
  constructor
  · intro hxb
    have hxM : x ∈ M := hTrans hbM hxb
    have hx := hb x hxM
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
    have hcongr : Realize M φ (envCons x (envCons b (envCons a ρ)) ∘
        fun | 0 => 0 | n + 1 => n + 3) ↔ Realize M φ (envCons x ρ) :=
      realize_congr fun i _ => by cases i <;> rfl
    rw [hcongr] at hx
    exact hx.mp hxb
  · rintro ⟨hxa, hφx⟩
    have hxM : x ∈ M := hTrans ha hxa
    have hx := hb x hxM
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
    have hcongr : Realize M φ (envCons x (envCons b (envCons a ρ)) ∘
        fun | 0 => 0 | n + 1 => n + 3) ↔ Realize M φ (envCons x ρ) :=
      realize_congr fun i _ => by cases i <;> rfl
    rw [hcongr] at hx
    exact hx.mpr ⟨hxa, hφx⟩

private theorem mostowski_collection (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    (a : ZFSet.{u}) (ha : a ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    (hex : ∀ x ∈ a, ∃ y ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ
        (envCons x (envCons y ρ))) :
    ∃ b ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      ∀ x ∈ a, ∃ y ∈ b,
        Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ
          (envCons x (envCons y ρ)) := by
  set M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image _
  let antF : ZFFormula :=
    ball 0 (.ex (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 3)))
  let consF : ZFFormula :=
    .ex (ball 1 (bex 1 (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4))))
  have hρa : ∀ i, envCons a ρ i ∈ M := fun i => by
    cases i with | zero => exact ha | succ i => exact hρ i
  obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S (antF.imp consF) (envCons a ρ) hρa
  have huniv : Realize Set.univ (antF.imp consF) ρ' := by
    rw [realize_imp]
    intro hant
    rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial] at hant
    have hex' : ∀ x ∈ ρ' 0, ∃ y ∈ (Set.univ : Set ZFSet.{u}),
        Realize Set.univ φ (envCons x (envCons y (fun i => ρ' (i + 1)))) := by
      intro x hx
      obtain ⟨y, _, hy⟩ := hant x hx
      rw [realize_reindex] at hy
      refine ⟨y, trivial, (realize_congr fun i _ => ?_).mp hy⟩
      rcases i with _ | _ | i <;> rfl
    obtain ⟨b, _, hb⟩ := TransitiveModel.collection (M := Set.univ) φ
      (fun i => ρ' (i + 1)) (fun _ => trivial) (ρ' 0) trivial hex'
    refine ⟨b, trivial, ?_⟩
    rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
    intro x hx
    rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
    obtain ⟨y, hyb, hxy⟩ := hb x hx
    refine ⟨y, hyb, ?_⟩
    rw [realize_reindex]
    exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hxy
  have hMimp := hiff.mpr huniv
  rw [realize_imp] at hMimp
  have hMant : Realize M antF (envCons a ρ) := by
    rw [realize_ball_of_transitive hTrans ha]
    intro x hx
    obtain ⟨y, hyM, hxy⟩ := hex x hx
    refine ⟨y, hyM, ?_⟩
    rw [realize_reindex]
    exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hxy
  obtain ⟨b, hbM, hb⟩ := hMimp hMant
  rw [realize_ball_of_transitive hTrans ha] at hb
  refine ⟨b, hbM, fun x hx => ?_⟩
  have hbx := hb x hx
  rw [realize_bex_of_transitive hTrans hbM] at hbx
  obtain ⟨y, hyb, hxy⟩ := hbx
  rw [realize_reindex] at hxy
  exact ⟨y, hyb, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hxy⟩

private theorem mostowski_choice (S : setLang.ElementarySubstructure ZFSet.{u})
    (hEmpty_M : (∅ : ZFSet.{u}) ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    {a : ZFSet.{u}} (ha : a ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :
    ∃ α ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      ZFSet.IsOrdinal α ∧
      ∃ f ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
        ZFSet.IsFunc α a f ∧ ∀ y ∈ a, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f := by
  set M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image _
  let choiceF : ZFFormula :=
    .ex (.and (isOrdinal 0)
      (.ex (.and (isFunc 1 2 0)
        (ball 2 (bex 2 (bex 2 (isPair 1 2 0)))))))
  let ρ : ℕ → ZFSet.{u} := envCons a (fun _ => ∅)
  have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> assumption
  obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S choiceF ρ hρ
  have huniv : Realize Set.univ choiceF ρ' := by
    obtain ⟨α, _, hord, f, _, hfunc, hsurj⟩ :=
      TransitiveModel.choice (M := Set.univ) (a := ρ' 0) trivial
    refine ⟨α, trivial, (realize_isOrdinal (fun _ _ _ _ => trivial) trivial).mpr hord,
      f, trivial, (realize_isFunc (fun _ _ _ _ => trivial) trivial trivial trivial).mpr hfunc, ?_⟩
    rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
    intro y hy
    rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
    obtain ⟨ξ, hξα, hξy⟩ := hsurj y hy
    refine ⟨ξ, hξα, ?_⟩
    rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
    exact ⟨ZFSet.pair ξ y, hξy, (realize_isPair (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
  obtain ⟨α, hαM, hord, f, hfM, hfunc, hsurj⟩ := hiff.mpr huniv
  rw [realize_isOrdinal hTrans hαM] at hord
  rw [realize_isFunc hTrans hαM ha hfM] at hfunc
  rw [realize_ball_of_transitive hTrans ha] at hsurj
  refine ⟨α, hαM, hord, f, hfM, hfunc, fun y hy => ?_⟩
  have hy' := hsurj y hy
  rw [realize_bex_of_transitive hTrans hαM] at hy'
  obtain ⟨ξ, hξα, hξ'⟩ := hy'
  rw [realize_bex_of_transitive hTrans hfM] at hξ'
  obtain ⟨p, hpf, hp⟩ := hξ'
  rw [realize_isPair hTrans (hTrans hfM hpf)] at hp
  simp only [envCons_zero, envCons_succ] at hp
  rw [hp] at hpf
  exact ⟨ξ, hξα, hpf⟩

/-- The Mostowski collapse of any elementary substructure `S ⪯ ZFSet.{u}` is a transitive
model of all of ZFC. -/
theorem transitiveModel_mostowskiCollapse_elementarySubstructure
    (S : setLang.ElementarySubstructure ZFSet.{u}) :
    TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) := by
  set Sc : Set ZFSet.{u} := (S : Set ZFSet.{u})
  set π := mostowskiCollapse Sc
  set M := π '' Sc
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image Sc
  have hS_ne : Sc.Nonempty := by
    have : Nonempty S := inferInstance
    exact ⟨(Classical.arbitrary S).val, (Classical.arbitrary S).property⟩
  have hEmpty_M : (∅ : ZFSet.{u}) ∈ M := by
    obtain ⟨c, hcS⟩ := hS_ne
    have hρ : ∀ _ : ℕ, π c ∈ M := fun _ => ⟨c, hcS, rfl⟩
    obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S (.ex (isEmpty 0)) (fun _ => π c) hρ
    have huniv : Realize Set.univ (.ex (isEmpty 0)) ρ' :=
      ⟨∅, trivial, (realize_isEmpty (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
    obtain ⟨e, heM, he0⟩ := hiff.mpr huniv
    rw [realize_isEmpty hTrans heM] at he0
    exact he0 ▸ heM
  refine
    { trans := hTrans
      nonempty := ⟨∅, hEmpty_M⟩
      upair_mem := fun x y hx hy => by
        let ρ : ℕ → ZFSet.{u} := envCons x (envCons y (fun _ => ∅))
        have hρ : ∀ i, ρ i ∈ M := fun i => by
          rcases i with _ | _ | i <;> assumption
        obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S (.ex (isUPair 1 2 0)) ρ hρ
        have huniv : Realize Set.univ (.ex (isUPair 1 2 0)) ρ' :=
          ⟨{ρ' 0, ρ' 1}, trivial, (realize_isUPair (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
        obtain ⟨u, huM, hu⟩ := hiff.mpr huniv
        rw [realize_isUPair hTrans huM] at hu
        simpa [ρ] using hu ▸ huM
      sUnion_mem := fun x hx => by
        let sUnionF : ZFFormula :=
          .ex (.and (ball 1 (ball 0 (.mem 0 2))) (ball 0 (bex 2 (.mem 1 0))))
        let ρ : ℕ → ZFSet.{u} := envCons x (fun _ => ∅)
        have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> assumption
        obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S sUnionF ρ hρ
        have huniv : Realize Set.univ sUnionF ρ' := by
          refine ⟨ZFSet.sUnion (ρ' 0), trivial, ?_⟩
          rw [realize_and,
            realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial,
            realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
          refine ⟨fun w hw => ?_, fun z hz => ?_⟩
          · rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
            intro z hz
            exact ZFSet.mem_sUnion.mpr ⟨w, hw, hz⟩
          · rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
            obtain ⟨w, hw, hzw⟩ := ZFSet.mem_sUnion.mp hz
            exact ⟨w, hw, hzw⟩
        obtain ⟨u, huM, hu⟩ := hiff.mpr huniv
        rw [realize_and, realize_ball_of_transitive hTrans hx,
          realize_ball_of_transitive hTrans huM] at hu
        have heq : u = ZFSet.sUnion x := by
          ext z
          rw [ZFSet.mem_sUnion]
          constructor
          · intro hzu
            have h2 := hu.2 z hzu
            rw [realize_bex_of_transitive hTrans hx] at h2
            exact h2
          · rintro ⟨w, hwx, hzw⟩
            have h1 := hu.1 w hwx
            rw [realize_ball_of_transitive hTrans (hTrans hx hwx)] at h1
            exact h1 z hzw
        exact heq ▸ huM
      omega_mem := by
        obtain ⟨ρ', _, _, hiff⟩ :=
          mostowski_transfer S (.ex (isOmega 0)) (fun _ => ∅) (fun _ => hEmpty_M)
        have huniv : Realize Set.univ (.ex (isOmega 0)) ρ' :=
          ⟨ZFSet.omega, trivial, (realize_isOmega_iff (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
        obtain ⟨w, hwM, hw⟩ := hiff.mpr huniv
        rw [realize_isOmega_iff hTrans hwM] at hw
        exact hw ▸ hwM
      powerset := fun x hx => by
        let powF : ZFFormula := .ex (.all ((ZFFormula.mem 0 1).iff (subset 0 2)))
        let ρ : ℕ → ZFSet.{u} := envCons x (fun _ => ∅)
        have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> assumption
        obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S powF ρ hρ
        have huniv : Realize Set.univ powF ρ' := by
          refine ⟨(ρ' 0).powerset, trivial, ?_⟩
          rw [realize_all]
          intro y _
          rw [realize_iff, realize_mem,
            realize_subset (fun _ _ _ _ => trivial) trivial]
          exact ZFSet.mem_powerset
        obtain ⟨p, hpM, hp⟩ := hiff.mpr huniv
        rw [realize_all] at hp
        refine ⟨p, hpM, fun y => ?_⟩
        constructor
        · intro hyp
          have hyM : y ∈ M := hTrans hpM hyp
          have hy := hp y hyM
          rw [realize_iff, realize_mem, realize_subset hTrans hyM] at hy
          exact ⟨hyM, hy.mp hyp⟩
        · rintro ⟨hyM, hsub⟩
          have hy := hp y hyM
          rw [realize_iff, realize_mem, realize_subset hTrans hyM] at hy
          exact hy.mpr hsub
      separation := mostowski_separation S
      collection := mostowski_collection S
      choice := fun _ ha => mostowski_choice S hEmpty_M ha }

/-! ### Existence of a Countable Transitive Model of ZFC -/

private theorem natToZF_injective : Function.Injective natToZF.{u} := by
  intro m n h
  have hr : (natToZF.{u} m).rank = (natToZF.{u} n).rank := congrArg ZFSet.rank h
  have hrank : ∀ k : ℕ, (natToZF.{u} k).rank = (k : Ordinal.{u}) := by
    intro k
    induction k with
    | zero => simp [natToZF]
    | succ k ih =>
      simp only [natToZF, ZFSet.rank_insert, ih, Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
      exact max_eq_left le_self_add
  rw [hrank m, hrank n] at hr
  exact Nat.cast_injective hr

/-- There exists a countable transitive model of ZFC inside `ZFSet.{u}`. -/
theorem exists_ctm : Nonempty CTM.{u} := by
  have hinf : Infinite ZFSet.{u} := Infinite.of_injective natToZF.{u} natToZF_injective
  have h1 : Cardinal.aleph0 ≤ (Cardinal.aleph0 : Cardinal.{0}) := le_rfl
  have h2 : Cardinal.lift.{0} #(∅ : Set ZFSet.{u}) ≤
      Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) := by
    simp
  have h3 : Cardinal.lift.{0} setLang.card ≤
      Cardinal.lift.{0} (Cardinal.aleph0 : Cardinal.{0}) := by
    simpa using setLang_card_le_aleph0
  have h4 : Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) ≤
      Cardinal.lift.{0} #ZFSet.{u} := by
    simp
  obtain ⟨S, -, hcard⟩ :=
    FirstOrder.Language.exists_elementarySubstructure_card_eq
      (L := setLang) (M := ZFSet.{u}) ∅ Cardinal.aleph0 h1 h2 h3 h4
  have hS_cnt : (S : Set ZFSet.{u}).Countable := by
    rw [Set.countable_iff_exists_injective]
    have hmk : #S = Cardinal.aleph0 := by
      simpa using hcard
    exact Cardinal.le_aleph0_iff_set_countable.mp hmk.le |> fun h =>
      Set.countable_iff_exists_injective.mp (by simpa using h)
  have : TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :=
    transitiveModel_mostowskiCollapse_elementarySubstructure S
  exact ⟨⟨mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}), hS_cnt.image _⟩⟩

end TopologyByExample.Forcing
