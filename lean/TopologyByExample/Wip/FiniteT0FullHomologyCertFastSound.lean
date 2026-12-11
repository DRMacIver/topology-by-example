/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullHomologyCertFast
public import TopologyByExample.Wip.FiniteT0FullHomologyCertHodge

/-!
# Soundness of the fast homology checks

A fast certificate `F` for a poset code `c` that passes `FCert.ok` gives a sound certificate in the
sense of `TopologyByExample.Wip.FiniteT0FullHomologyCertHodge` (`FCert.sound`), so all the
consequences for homology drawn in `TopologyByExample.Wip.FiniteT0FullHomologyCertClass` and
`TopologyByExample.Wip.FiniteT0FullHomologyCertTorsion` apply to it.

The certificate of `F` (`FCert.toCert`) sends the mask of the chain with index `i` (its position in
`levelTuples c L`, `idxOf`) to the row `i` of the homotopy, and each cell to the cycle and cochain
it lists. The proof translates every check on indices into the corresponding statement on masks:

* `zeroSum_of_ev`, the digits argument: a formal sum of indices `Σ c_t e_{j_t}` with
  `Σ c_t 2 ^ (W j_t) = 0` and `Σ |c_t| < 2 ^ W` vanishes, wherever the indices are sent;
* `rowEv_eq`: the packed value computed by the kernel is that of the terms `rowIdx`;
* `fsum_rowTerms_toCert`: the terms of the identity of `FCert.toCert` at a chain are those of
  `rowIdx`, with indices sent to masks;
* `cls_toCert`: the cells of `FCert.toCert` at a level are those listed by `F`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code

/-! ### The list functions -/

section Lists

variable {α β γ : Type}

@[simp] theorem lzip_eq (l : List α) (m : List β) : lzip l m = l.zip m := by
  induction l generalizing m with
  | nil => rfl
  | cons a l ih => cases m <;> simp [lzip, ← ih]

theorem lget_eq (d : α) (l : List α) (i : ℕ) : lget d l i = l.getD i d := by
  induction l generalizing i with
  | nil => rfl
  | cons a l ih =>
    cases i with
    | zero => rfl
    | succ n => exact (ih n).trans (by simp)

theorem allBelow_iff {n : ℕ} {p : ℕ → Bool} : allBelow n p = true ↔ ∀ i < n, p i = true := by
  induction n with
  | zero => simp [allBelow]
  | succ n ih =>
    change (p n && allBelow n p) = true ↔ _
    rw [Bool.and_eq_true, ih]
    constructor
    · rintro ⟨h₁, h₂⟩ i hi
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      exacts [h₂ i hi, h₁]
    · exact fun h ↦ ⟨h n (by omega), fun i hi ↦ h i (by omega)⟩

theorem allBelow_zero {p : ℕ → Bool} : allBelow 0 p = true := rfl

theorem allBelow_succ {n : ℕ} {p : ℕ → Bool} (h : p n = true) (h' : allBelow n p = true) :
    allBelow (n + 1) p = true := by
  change (p n && allBelow n p) = true
  rw [h, h']
  rfl

theorem lallIdx_iff {p : ℕ → α → Bool} {l : List α} {s : ℕ} :
    lallIdx p l s = true ↔ ∀ (i : ℕ) (h : i < l.length), p (s + i) l[i] = true := by
  induction l generalizing s with
  | nil => simp [lallIdx]
  | cons a l ih =>
    change (p s a && lallIdx p l (s + 1)) = true ↔ _
    rw [Bool.and_eq_true, ih]
    constructor
    · rintro ⟨h₁, h₂⟩ i hi
      cases i with
      | zero => exact h₁
      | succ i =>
        have := h₂ i (by simpa using hi)
        rw [show s + (i + 1) = s + 1 + i by omega]
        exact this
    · intro h
      refine ⟨h 0 (by simp), fun i hi ↦ ?_⟩
      have := h (i + 1) (by simpa using hi)
      rw [show s + (i + 1) = s + 1 + i by omega] at this
      exact this

@[simp] theorem isum_eq (l : List ℤ) : isum l = l.sum := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [isum, ← ih]

theorem sfold_eq (f : ℕ → ℤ) (s : List (ℕ × ℤ)) :
    sfold f s = (s.map fun p ↦ p.2 * f p.1).sum := by
  induction s with
  | nil => rfl
  | cons p s ih => simp [sfold, ← ih]

theorem l1_eq (s : List (ℕ × ℤ)) : l1 s = (s.map fun p ↦ p.2.natAbs).sum := by
  induction s with
  | nil => rfl
  | cons p s ih => simp [l1, ← ih]

theorem eqTerms_eq {s t : List (ℕ × ℤ)} (h : eqTerms s t = true) : s = t := by
  induction s generalizing t with
  | nil => cases t <;> simp_all [eqTerms]
  | cons p s ih =>
    cases t with
    | nil => simp [eqTerms] at h
    | cons q t =>
      change (Nat.beq p.1 q.1 && isz (Int.sub p.2 q.2) && eqTerms s t) = true at h
      simp only [Bool.and_eq_true, Nat.beq_eq, isz_iff] at h
      obtain ⟨⟨h₁, h₂⟩, h₃⟩ := h
      rw [ih h₃, Prod.ext h₁ (by change p.2 - q.2 = 0 at h₂; omega)]

theorem length_fldList (w n x : ℕ) : (fldList w n x).length = n := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => exact congrArg (· + 1) (ih _)

theorem length_alt (l : List ℕ) (s : ℤ) : (alt l s).length = l.length := by
  induction l generalizing s with
  | nil => rfl
  | cons a l ih => exact congrArg (· + 1) (ih _)

theorem natAbs_alt (l : List ℕ) {s : ℤ} (hs : s.natAbs = 1) : ∀ q ∈ alt l s, q.2.natAbs = 1 := by
  induction l generalizing s with
  | nil => simp [alt]
  | cons a l ih =>
    intro q hq
    rcases List.mem_cons.mp hq with rfl | hq
    · exact hs
    · exact ih (s := Int.neg s) (by rw [show Int.neg s = -s from rfl, Int.natAbs_neg]; exact hs)
        q hq

end Lists

/-! ### The digits argument -/

section Digits

theorem digits_eq_zero {B : ℤ} (hB : 0 < B) :
    ∀ (J : ℕ) (a : ℕ → ℤ), (∀ j, |a j| < B) → ∑ j ∈ Finset.range J, a j * B ^ j = 0 →
      ∀ j < J, a j = 0 := by
  intro J
  induction J with
  | zero => simp
  | succ J ih =>
    intro a ha hsum j hj
    set S := ∑ i ∈ Finset.range J, a (i + 1) * B ^ i
    have key : a 0 + B * S = 0 := by
      rw [← hsum, Finset.sum_range_succ', Finset.mul_sum, pow_zero, mul_one, add_comm]
      congr 1
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      ring
    have h0 : a 0 = 0 :=
      Int.eq_zero_of_abs_lt_dvd ⟨-S, by rw [mul_neg]; linarith⟩ (ha 0)
    have hrest : S = 0 := by
      rw [h0, zero_add] at key
      exact (mul_eq_zero.mp key).resolve_left hB.ne'
    cases j with
    | zero => exact h0
    | succ j => exact ih (fun i ↦ a (i + 1)) (fun i ↦ ha _) hrest j (by omega)

/-- The coefficient of the index `j` in a formal sum of indices. -/
def coefOf (s : List (ℕ × ℤ)) (j : ℕ) : ℤ := ((s.filter fun p ↦ p.1 = j).map (·.2)).sum

theorem abs_coefOf_le (s : List (ℕ × ℤ)) (j : ℕ) : |coefOf s j| ≤ (l1 s : ℤ) := by
  rw [l1_eq, coefOf]
  induction s with
  | nil => simp
  | cons p s ih =>
    simp only [List.filter_cons, List.map_cons, List.sum_cons, Nat.cast_add]
    split_ifs
    · simp only [List.map_cons, List.sum_cons]
      exact (abs_add_le _ _).trans (by rw [Int.abs_eq_natAbs]; exact add_le_add le_rfl ih)
    · exact ih.trans (by simp)

theorem coefOf_cons (p : ℕ × ℤ) (s : List (ℕ × ℤ)) (j : ℕ) :
    coefOf (p :: s) j = (if p.1 = j then p.2 else 0) + coefOf s j := by
  unfold coefOf
  rw [List.filter_cons]
  split_ifs with h₁ h₂ h₂ <;> simp_all

theorem sum_coefOf {M : Type*} [AddCommGroup M] (G : ℕ → M) (s : List (ℕ × ℤ)) (J : ℕ)
    (hJ : ∀ p ∈ s, p.1 < J) :
    (s.map fun p ↦ p.2 • G p.1).sum = ∑ j ∈ Finset.range J, coefOf s j • G j := by
  induction s with
  | nil => simp [coefOf]
  | cons p s ih =>
    rw [List.map_cons, List.sum_cons, ih fun q hq ↦ hJ q (List.mem_cons_of_mem _ hq)]
    simp only [coefOf_cons, add_smul, Finset.sum_add_distrib, ite_smul, zero_smul]
    rw [Finset.sum_ite_eq (Finset.range J) p.1 (fun j ↦ p.2 • G j)]
    simp only [Finset.mem_range, hJ p List.mem_cons_self, ↓reduceIte]

/-- **The digits argument.** A formal sum of indices whose packed value with width `W` vanishes
and whose `ℓ¹` norm is below `2 ^ W` vanishes, wherever its indices are sent. -/
theorem fsum_eq_zero_of_ev {W : ℕ} {s : List (ℕ × ℤ)} (hev : ev W s = 0) (hl1 : l1 s < 2 ^ W)
    {M : Type*} [AddCommGroup M] (G : ℕ → M) : fsum G s = 0 := by
  set J := (s.map Prod.fst).sum + 1
  have hJ : ∀ p ∈ s, p.1 < J := fun p hp ↦
    Nat.lt_succ_of_le (List.le_sum_of_mem (List.mem_map_of_mem hp))
  have hB : (0 : ℤ) < 2 ^ W := by positivity
  have hcoef : ∀ j, |coefOf s j| < 2 ^ W := fun j ↦
    (abs_coefOf_le s j).trans_lt (by exact_mod_cast hl1)
  have hzero := digits_eq_zero hB J (coefOf s) hcoef (by
    have := sum_coefOf (fun j ↦ ((2 : ℤ) ^ W) ^ j) s J hJ
    simp only [smul_eq_mul] at this
    rw [← this, ← hev, ev, sfold_eq]
    congr 1
    refine List.map_congr_left fun p _ ↦ ?_
    change p.2 * ((2 : ℤ) ^ W) ^ p.1 = p.2 * (((1 <<< (W * p.1)) : ℕ) : ℤ)
    rw [Nat.shiftLeft_eq, one_mul, ← pow_mul]
    norm_cast)
  rw [fsum, sum_coefOf G s J hJ]
  exact Finset.sum_eq_zero fun j hj ↦ by rw [hzero j (Finset.mem_range.mp hj), zero_smul]

theorem zeroSum_of_evZero {W : ℕ} {s : List (ℕ × ℤ)} (h : evZero W s = true) : ZeroSum s := by
  simp only [evZero, Bool.and_eq_true, isz_iff, Nat.blt_eq] at h
  exact fun _ _ G ↦ fsum_eq_zero_of_ev h.1 (by simpa [pw] using h.2) G

end Digits

/-! ### Fields, signs and supports -/

theorem tb_eq (m j : ℕ) : tb m j = m.testBit j := by
  simp [tb, Nat.testBit, Nat.and_one_is_mod]
  rfl

theorem natAbs_sgnF (n : ℕ) : (sgnF n).natAbs = 1 := by
  unfold sgnF
  generalize Nat.beq (Nat.mod n 2) 0 = b
  cases b <;> rfl

theorem length_bdIdx (lv : FLevel) (L j : ℕ) : (bdIdx lv L j).length = L := by
  rw [bdIdx, length_alt, fldRange, length_fldList]

theorem natAbs_bdIdx {lv : FLevel} {L j : ℕ} : ∀ q ∈ bdIdx lv L j, q.2.natAbs = 1 :=
  natAbs_alt _ (natAbs_sgnF _)

theorem l1_of_natAbs_one {s : List (ℕ × ℤ)} (h : ∀ q ∈ s, q.2.natAbs = 1) : l1 s = s.length := by
  induction s with
  | nil => rfl
  | cons q s ih =>
    change q.2.natAbs + l1 s = s.length + 1
    rw [h q List.mem_cons_self, ih fun r hr ↦ h r (List.mem_cons_of_mem _ hr), Nat.add_comm]

theorem l1_bdIdx (lv : FLevel) (L j : ℕ) : l1 (bdIdx lv L j) = L := by
  rw [l1_of_natAbs_one natAbs_bdIdx, length_bdIdx]

theorem FCell.φ_of_not_tb {C : FCell} {f : ℕ} (h : tb C.supp f = false) : C.φ f = 0 := by
  simp [FCell.φ, h]

theorem tb_suppUnion {l : List FCell} {C : FCell} (hC : C ∈ l) {j : ℕ} (h : tb C.supp j = true) :
    tb (suppUnion l) j = true := by
  induction l with
  | nil => simp at hC
  | cons D l ih =>
    change tb (Nat.lor D.supp (suppUnion l)) j = true
    rw [tb_eq] at h ⊢
    rw [show Nat.lor D.supp (suppUnion l) = D.supp ||| suppUnion l from rfl, Nat.testBit_or]
    rcases List.mem_cons.mp hC with rfl | hC
    · simp [h]
    · simp [← tb_eq, ih hC]

/-! ### Sums of indices -/

section Sums

variable {M : Type*} [AddCommGroup M] (G : ℕ → M)

theorem sfold_eq_fsum (f : ℕ → ℤ) (s : List (ℕ × ℤ)) : sfold f s = fsum f s := by
  rw [sfold_eq, fsum]
  simp

theorem ev_eq_fsum (W : ℕ) (s : List (ℕ × ℤ)) : ev W s = fsum (unitv W) s :=
  sfold_eq_fsum _ _

theorem fsum_map_mul (a : ℤ) (s : List (ℕ × ℤ)) :
    fsum G (s.map fun q ↦ (q.1, a * q.2)) = a • fsum G s := by
  have := fsum_scale G a s
  simpa [scale] using this

theorem fsum_map_fst (f : ℕ → ℕ) (s : List (ℕ × ℤ)) :
    fsum G (s.map fun p ↦ (f p.1, p.2)) = fsum (fun j ↦ G (f j)) s := by
  simp [fsum, Function.comp_def]

theorem fsum_bdIdxTerms (lv : FLevel) (L : ℕ) (s : List (ℕ × ℤ)) :
    fsum G (bdIdxTerms lv L s) = fsum (fun j ↦ fsum G (bdIdx lv (L + 1) j)) s := by
  simp only [bdIdxTerms, lbind_eq, lmap_eq, fsum_flatMap, fsum_map_mul]
  rfl

theorem fsum_bdTerms (z : List (List ℕ × ℤ)) :
    fsum G (bdTerms z) = (z.map fun p ↦ p.2 • fsum G (faces p.1)).sum := by
  simp only [bdTerms, lbind_eq, lmap_eq, fsum_flatMap, fsum_map_mul]

theorem fsum_rowIdx (lvP lv lvN : FLevel) (L i : ℕ) :
    fsum G (rowIdx lvP lv lvN L i) = G i + (-fsum (fun j ↦ fsum G (bdIdx lvN (L + 1) j))
      (hrow lv i) + (-fsum (fun f ↦ fsum G (hrow lvP f)) (bdIdx lv L i) +
        -(lv.cells.map fun C ↦ C.φ i • fsum G C.z).sum)) := by
  simp only [rowIdx, lapp_eq, lbind_eq, fsum_cons, fsum_append, fsum_scale, fsum_flatMap,
    fsum_bdIdxTerms, one_smul, neg_smul]
  rw [sum_map_neg', sum_map_neg']
  rfl

theorem rowEv_eq (W : ℕ) (lvP lv lvN : FLevel) (L i : ℕ) :
    rowEv W lvP lv lvN L i = ev W (rowIdx lvP lv lvN L i) := by
  rw [ev_eq_fsum, fsum_rowIdx]
  simp only [rowEv, sfold_eq_fsum, isum_eq, lmap_eq]
  have : (lv.cells.map fun C ↦ bif tb C.supp i then Int.mul (C.φ i) (fsum (unitv W) C.z)
      else 0) = lv.cells.map fun C ↦ C.φ i • fsum (unitv W) C.z := by
    refine List.map_congr_left fun C _ ↦ ?_
    cases h : tb C.supp i
    · simp [FCell.φ_of_not_tb h]
    · rfl
  rw [this]
  change unitv W i - fsum _ _ - fsum _ _ - _ = _
  abel

end Sums

theorem l1_append (s s' : List (ℕ × ℤ)) : l1 (s ++ s') = l1 s + l1 s' := by
  simp [l1_eq]

theorem l1_map_mul (a : ℤ) (s : List (ℕ × ℤ)) :
    l1 (s.map fun q ↦ (q.1, a * q.2)) = a.natAbs * l1 s := by
  simp [l1_eq, Int.natAbs_mul, List.sum_map_mul_left, Function.comp_def]

theorem l1_scale (a : ℤ) (s : List (ℕ × ℤ)) : l1 (scale a s) = a.natAbs * l1 s := by
  simpa [scale] using l1_map_mul a s

theorem l1_flatMap {α : Type} (f : α → List (ℕ × ℤ)) (l : List α) :
    l1 (l.flatMap f) = (l.map fun a ↦ l1 (f a)).sum := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [l1_append, ih]

theorem l1_sfold_le (f : ℕ → ℕ) (k : ℕ) (s : List (ℕ × ℤ)) (h : ∀ q ∈ s, f q.1 ≤ k) :
    (s.map fun q ↦ q.2.natAbs * f q.1).sum ≤ k * l1 s := by
  rw [l1_eq, ← List.sum_map_mul_left]
  exact List.sum_le_sum fun q hq ↦ by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ (h q hq)

/-- The `ℓ¹` norm of the terms of the identity. -/
theorem l1_rowIdx (lvP lv lvN : FLevel) (L i : ℕ)
    (hP : ∀ q ∈ bdIdx lv L i, l1 (hrow lvP q.1) ≤ lvP.kh)
    (hφ : ∀ C ∈ lv.cells, (C.φ i).natAbs ≤ lv.kφ) :
    l1 (rowIdx lvP lv lvN L i) ≤ 1 + (L + 1) * l1 (hrow lv i) + L * lvP.kh +
      lv.kφ * l1 (lv.cells.flatMap FCell.z) := by
  have h₁ : l1 ((hrow lv i).flatMap fun p ↦ (bdIdx lvN (L + 1) p.1).map fun q ↦
      (q.1, p.2 * q.2)) = (L + 1) * l1 (hrow lv i) := by
    simp only [l1_flatMap, l1_map_mul, l1_bdIdx]
    rw [l1_eq, ← List.sum_map_mul_left]
    congr 1
    exact List.map_congr_left fun p _ ↦ Nat.mul_comm _ _
  have h₂ : l1 ((bdIdx lv L i).flatMap fun q ↦ scale (-q.2) (hrow lvP q.1)) ≤ L * lvP.kh := by
    rw [l1_flatMap]
    simp only [l1_scale, Int.natAbs_neg]
    calc _ ≤ lvP.kh * l1 (bdIdx lv L i) := l1_sfold_le (fun f ↦ l1 (hrow lvP f)) _ _ hP
      _ = L * lvP.kh := by rw [l1_bdIdx, Nat.mul_comm]
  have h₃ : l1 (lv.cells.flatMap fun C ↦ scale (-C.φ i) C.z) ≤
      lv.kφ * l1 (lv.cells.flatMap FCell.z) := by
    rw [l1_flatMap, l1_flatMap, ← List.sum_map_mul_left]
    refine List.sum_le_sum fun C hC ↦ ?_
    rw [l1_scale, Int.natAbs_neg]
    exact Nat.mul_le_mul_right _ (hφ C hC)
  change 1 + l1 _ ≤ _
  simp only [lapp_eq, lbind_eq, l1_append, l1_scale, bdIdxTerms, lmap_eq, Int.reduceNeg,
    Int.natAbs_neg, Int.natAbs_one, one_mul]
  omega

/-! ### The certificate of a fast certificate -/

/-- The tuple with index `j` among the chains with `L` points. -/
def tupAt (c : Code) (L j : ℕ) : List ℕ := (levelTuples c L).getD j []

/-- The index of the chain with mask `m` among the chains with `L` points. -/
def idxOf (c : Code) (L m : ℕ) : ℕ := (levelTuples c L).findIdx fun t ↦ tmask t == m

/-- The mask listed by a fast certificate for the chain with index `j` and `L` points. -/
def FCert.maskAt (F : FCert) (n L j : ℕ) : ℕ := fld n (F.lvl L).mt j

/-- The cell of `FCell` with `L` points: tuples for indices, a cochain of masks. -/
def FCell.toCell (C : FCell) (c : Code) (L : ℕ) : Cell :=
  ⟨C.z.map fun p ↦ (tupAt c L p.1, p.2), fun m ↦ C.φ (idxOf c L m)⟩

/-- The blocks of the cells of a fast certificate at level `L`: the free cells and the pairs with
first cell at level `L`. -/
def FCert.blocksAt (F : FCert) (c : Code) (L : ℕ) : List Block :=
  (F.lvl L).frees.map (fun C ↦ .free L (C.toCell c L)) ++
    ((F.lvl L).pairs.zip (F.lvl (L + 1)).bcells).map fun x ↦
      .pair L x.1.1 (x.1.2.toCell c L) (x.2.toCell c (L + 1))

/-- **The certificate of a fast certificate.** -/
def FCert.toCert (F : FCert) (c : Code) : Cert where
  H L m := (hrow (F.lvl L) (idxOf c L m)).map fun p ↦ (tupAt c (L + 1) p.1, p.2)
  blocks := (List.range F.levels.length).flatMap (F.blocksAt c)

/-! ### What the checks give -/

theorem FCert.lvl_of_le (F : FCert) {L : ℕ} (h : F.levels.length ≤ L) : F.lvl L = .empty := by
  rw [FCert.lvl, lget_eq, List.getD_eq_default _ _ h]

theorem FCert.lt_of_nl (F : FCert) {L : ℕ} (h : 0 < (F.lvl L).nl) : L < F.levels.length := by
  by_contra h'
  rw [F.lvl_of_le (by omega)] at h
  exact absurd h (by decide)

theorem FCert.rowsOK_iff {F : FCert} {L s n : ℕ} :
    F.rowsOK L s n = true ↔ ∀ k < n,
      fRowOK F.W (F.lvl (L - 1)) (F.lvl L) (F.lvl (L + 1)) L (s + k) = true :=
  allBelow_iff

theorem FCert.rowsOK_append {F : FCert} {L s m n : ℕ} (h₁ : F.rowsOK L s m = true)
    (h₂ : F.rowsOK L (s + m) n = true) : F.rowsOK L s (m + n) = true := by
  rw [FCert.rowsOK_iff] at *
  intro k hk
  by_cases hkm : k < m
  · exact h₁ k hkm
  · have := h₂ (k - m) (by omega)
    rwa [show s + m + (k - m) = s + k by omega] at this

/-- `rowsOK_append` with the arithmetic left to the caller, to join chunks of rows checked
separately without unfolding `rowsOK` on numerals. -/
theorem FCert.rowsOK_join {F : FCert} {L s m s' n k : ℕ} (h₁ : F.rowsOK L s m = true)
    (h₂ : F.rowsOK L s' n = true) (hs : s + m = s') (hk : m + n = k) : F.rowsOK L s k = true := by
  subst hs hk
  exact FCert.rowsOK_append h₁ h₂

/-- The facts that the checks of the tuples give at one level. -/
structure Tables (c : Code) (F : FCert) (L : ℕ) : Prop where
  length : (levelTuples c L).length = (F.lvl L).nl
  mask : ∀ i < (F.lvl L).nl, tmask (tupAt c L i) = F.maskAt c.n L i
  lt : ∀ j i, j < i → i < (F.lvl L).nl → F.maskAt c.n L j < F.maskAt c.n L i
  faces : ∀ i < (F.lvl L).nl,
    faces (tupAt c L i) = (bdIdx (F.lvl L) L i).map fun q ↦ (F.maskAt c.n (L - 1) q.1, q.2)
  facesLt : ∀ i < (F.lvl L).nl, ∀ q ∈ bdIdx (F.lvl L) L i, q.1 < (F.lvl (L - 1)).nl

theorem tupAt_eq {c : Code} {L j : ℕ} (h : j < (levelTuples c L).length) :
    tupAt c L j = (levelTuples c L)[j] :=
  List.getD_eq_getElem _ _ h

theorem tables_of_tuplesOK {c : Code} {F : FCert} {L : ℕ}
    (h : tuplesOK c (F.lvl (L - 1)) (F.lvl L) L = true) : Tables c F L := by
  simp only [tuplesOK, Bool.and_eq_true, Nat.beq_eq, llen_eq, lallIdx_iff, Nat.zero_add] at h
  obtain ⟨hlen, h⟩ := h
  have key : ∀ i < (F.lvl L).nl, tupleOK c.n (F.lvl (L - 1)) (F.lvl L) L i (tupAt c L i) = true :=
    fun i hi ↦ by rw [tupAt_eq (by omega)]; exact h i (by omega)
  have hlt : ∀ i, i + 1 < (F.lvl L).nl → F.maskAt c.n L i < F.maskAt c.n L (i + 1) := by
    intro i hi
    have := key (i + 1) hi
    simp only [tupleOK, Bool.and_eq_true, Nat.blt_eq] at this
    exact this.1.1.2
  refine ⟨hlen, fun i hi ↦ ?_, fun j i hji hi ↦ ?_, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · have := key i hi
    simp only [tupleOK, Bool.and_eq_true, Nat.beq_eq] at this
    exact this.1.1.1
  · induction i with
    | zero => omega
    | succ i ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hji with hji | rfl
      · exact (ih hji (by omega)).trans (hlt i hi)
      · exact hlt j hi
  · have := key i hi
    simp only [tupleOK, Bool.and_eq_true] at this
    have e := eqTerms_eq this.1.2
    rw [lmap_eq] at e
    exact e
  · have := key i hi
    simp only [tupleOK, Bool.and_eq_true, lall_eq, List.all_eq_true, Nat.blt_eq] at this
    exact this.2

theorem tables_of_le {c : Code} {F : FCert} {L : ℕ} (hL : F.levels.length ≤ L)
    (htop : ∀ t ∈ allTuples c, t.length < F.levels.length) : Tables c F L := by
  have hnl : (F.lvl L).nl = 0 := by rw [F.lvl_of_le hL]; rfl
  have hnil : levelTuples c L = [] := by
    refine List.eq_nil_iff_forall_not_mem.mpr fun t ht ↦ ?_
    have := mem_levelTuples.mp ht
    have := htop t this.1
    omega
  refine ⟨by rw [hnil, hnl]; rfl, ?_, ?_, ?_, ?_⟩ <;> intros <;> omega

section Sound

variable {c : Code} {F : FCert} (hF : F.ok c = true)
include hF

theorem FCert.top_of_ok : ∀ t ∈ allTuples c, t.length < F.levels.length := by
  simp only [FCert.ok, FCert.globalOK, topOK, Bool.and_eq_true, lall_eq, List.all_eq_true,
    Nat.blt_eq, llen_eq] at hF
  exact hF.1.1.1.1

theorem FCert.validT_of_ok : ∀ t ∈ allTuples c, validT c t = true := by
  simp only [FCert.ok, FCert.globalOK, Bool.and_eq_true, lall_eq, List.all_eq_true] at hF
  exact hF.1.1.1.2

theorem FCert.bcells_zero_of_ok : (F.lvl 0).bcells = [] := by
  simp only [FCert.ok, FCert.globalOK, Bool.and_eq_true, Nat.beq_eq, llen_eq,
    List.length_eq_zero_iff] at hF
  exact hF.1.1.2

theorem FCert.tables_of_ok (L : ℕ) : Tables c F L := by
  by_cases hL : L < F.levels.length
  · simp only [FCert.ok, FCert.globalOK, Bool.and_eq_true, allBelow_iff, llen_eq] at hF
    exact tables_of_tuplesOK (hF.1.2 L hL)
  · exact tables_of_le (by omega) (F.top_of_ok hF)

theorem FCert.levelOK_of_ok {L : ℕ} (hL : L < F.levels.length) : F.levelOK L = true := by
  simp only [FCert.ok, Bool.and_eq_true, allBelow_iff, llen_eq] at hF
  exact (hF.2 L hL).1

theorem FCert.rowOK_of_ok {L i : ℕ} (hi : i < (F.lvl L).nl) :
    fRowOK F.W (F.lvl (L - 1)) (F.lvl L) (F.lvl (L + 1)) L i = true := by
  have hL := F.lt_of_nl (by omega : 0 < (F.lvl L).nl)
  simp only [FCert.ok, Bool.and_eq_true, allBelow_iff, llen_eq] at hF
  have := FCert.rowsOK_iff.mp (hF.2 L hL).2 i hi
  rwa [Nat.zero_add] at this

theorem FCert.row_facts_of_ok {L i : ℕ} (hi : i < (F.lvl L).nl) :
    rowEv F.W (F.lvl (L - 1)) (F.lvl L) (F.lvl (L + 1)) L i = 0 ∧
      l1 (hrow (F.lvl L) i) ≤ (F.lvl L).kh ∧ (∀ p ∈ hrow (F.lvl L) i, p.1 < (F.lvl (L + 1)).nl) ∧
      ∀ C ∈ (F.lvl L).cells, (C.φ i).natAbs ≤ (F.lvl L).kφ := by
  have := F.rowOK_of_ok hF hi
  simp only [fRowOK, Bool.and_eq_true, isz_iff, Nat.ble_eq, lall_eq, List.all_eq_true,
    Nat.blt_eq] at this
  exact ⟨this.1.1.1, this.1.1.2, this.1.2, this.2⟩

theorem FCert.cells_facts_of_ok {L : ℕ} (hL : L < F.levels.length) :
    (∀ C ∈ (F.lvl L).cells, ∀ p ∈ C.z, p.1 < (F.lvl L).nl) ∧
    (∀ C ∈ (F.lvl L).frees, chainEq F.W (F.lvl L) L C.z 0 [] = true ∧ sfold C.φ C.z = 1) ∧
    (∀ x ∈ (F.lvl L).pairs, x.1 ≠ 0 ∧ chainEq F.W (F.lvl L) L x.2.z 0 [] = true ∧
      sfold x.2.φ x.2.z = 1) ∧
    (F.lvl L).pairs.length = (F.lvl (L + 1)).bcells.length ∧
    ∀ x ∈ (F.lvl L).pairs.zip (F.lvl (L + 1)).bcells,
      chainEq F.W (F.lvl (L + 1)) (L + 1) x.2.z x.1.1 x.1.2.z = true := by
  have := F.levelOK_of_ok hF hL
  simp only [FCert.levelOK, cellsOK, zIdxOK, unitPairing, Bool.and_eq_true, lall_eq,
    List.all_eq_true, Nat.blt_eq, isz_iff, Nat.beq_eq, llen_eq, lzip_eq, Bool.not_eq_true'] at this
  obtain ⟨-, ⟨⟨⟨⟨h₁, h₂⟩, h₃⟩, h₄⟩, h₅⟩⟩ := this
  refine ⟨h₁, fun C hC ↦ ⟨(h₂ C hC).1, ?_⟩, fun x hx ↦ ⟨?_, (h₃ x hx).1.2, ?_⟩, h₄, h₅⟩
  · have := (h₂ C hC).2
    change sfold C.φ C.z - 1 = 0 at this
    omega
  · intro h0
    have := (h₃ x hx).1.1
    rw [h0] at this
    exact absurd this (by decide)
  · have := (h₃ x hx).2
    change sfold x.2.φ x.2.z - 1 = 0 at this
    omega

end Sound

/-! ### Translating indices to masks -/

section Translate

variable {c : Code} {F : FCert} {L : ℕ} (hT : Tables c F L)
include hT

theorem Tables.lt_length {i : ℕ} (hi : i < (F.lvl L).nl) : i < (levelTuples c L).length := by
  rw [hT.length]
  exact hi

theorem Tables.tupAt_mem {i : ℕ} (hi : i < (F.lvl L).nl) : tupAt c L i ∈ levelTuples c L := by
  rw [tupAt_eq (hT.lt_length hi)]
  exact List.getElem_mem _

theorem Tables.idxOf_maskAt {i : ℕ} (hi : i < (F.lvl L).nl) :
    idxOf c L (F.maskAt c.n L i) = i := by
  rw [idxOf, List.findIdx_eq (hT.lt_length hi)]
  refine ⟨?_, fun j hj ↦ ?_⟩
  · rw [← tupAt_eq (hT.lt_length hi), hT.mask i hi]
    simp
  · rw [← tupAt_eq (hT.lt_length (by omega)), hT.mask j (by omega)]
    simpa using (hT.lt j i hj hi).ne

variable {M : Type*} [AddCommGroup M] (G : ℕ → M)

theorem Tables.fsum_masks {s : List (ℕ × ℤ)} (hs : ∀ p ∈ s, p.1 < (F.lvl L).nl) :
    fsum G (masks (s.map fun p ↦ (tupAt c L p.1, p.2))) =
      fsum (fun j ↦ G (F.maskAt c.n L j)) s := by
  have : masks (s.map fun p ↦ (tupAt c L p.1, p.2)) =
      s.map fun p ↦ (tmask (tupAt c L p.1), p.2) := by
    simp [masks, Function.comp_def]
  rw [this, fsum_map_fst G fun j ↦ tmask (tupAt c L j)]
  exact fsum_congr _ fun p hp ↦ by rw [hT.mask _ (hs p hp)]

theorem Tables.fsum_bdTerms {s : List (ℕ × ℤ)} (hs : ∀ p ∈ s, p.1 < (F.lvl L).nl) :
    fsum G (bdTerms (s.map fun p ↦ (tupAt c L p.1, p.2))) =
      fsum (fun j ↦ fsum (fun f ↦ G (F.maskAt c.n (L - 1) f)) (bdIdx (F.lvl L) L j)) s := by
  rw [HomologyCert.fsum_bdTerms, List.map_map, fsum]
  congr 1
  refine List.map_congr_left fun p hp ↦ ?_
  simp only [Function.comp_apply]
  rw [hT.faces _ (hs p hp), fsum_map_fst G (F.maskAt c.n (L - 1))]

theorem Tables.H_toCert {i : ℕ} (hi : i < (F.lvl L).nl) :
    (F.toCert c).H L (F.maskAt c.n L i) =
      (hrow (F.lvl L) i).map fun p ↦ (tupAt c (L + 1) p.1, p.2) := by
  change (hrow (F.lvl L) (idxOf c L _)).map _ = _
  rw [hT.idxOf_maskAt hi]

end Translate

theorem pairing_eq_fsum (φ : ℕ → ℤ) (s : List (ℕ × ℤ)) : pairing φ s = fsum φ s := by
  induction s with
  | nil => rfl
  | cons p s ih =>
    change p.2 * φ p.1 + pairing φ s = _
    rw [ih, fsum_cons, smul_eq_mul]

theorem sfold_eq_zero {f : ℕ → ℤ} {s : List (ℕ × ℤ)} (h : ∀ q ∈ s, f q.1 = 0) : sfold f s = 0 := by
  rw [sfold_eq]
  exact List.sum_eq_zero fun x hx ↦ by
    obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hx
    rw [h q hq, mul_zero]

theorem hits_eq (u : ℕ) (fs : List (ℕ × ℤ)) : hits u fs = fs.any fun q ↦ tb u q.1 := by
  induction fs with
  | nil => rfl
  | cons q fs ih => simp [hits, ← ih]

theorem mem_cells {lv : FLevel} {C : FCell} :
    C ∈ lv.cells ↔ C ∈ lv.bcells ∨ C ∈ lv.frees ∨ ∃ v, (v, C) ∈ lv.pairs := by
  simp [FLevel.cells]

theorem beq_false_of_ne {M L : ℕ} (h : M ≠ L) : Nat.beq M L = false :=
  Bool.eq_false_iff.mpr fun e ↦ h (Nat.eq_of_beq_eq_true e)

theorem Block.cellsAt_free (M L : ℕ) (a : Cell) :
    (Block.free M a).cellsAt L = if M = L then [a] else [] := by
  by_cases h : M = L
  · subst h
    simp [Block.cellsAt, Nat.beq_refl]
  · simp [Block.cellsAt, beq_false_of_ne h, h]

theorem Block.cellsAt_pair (M L : ℕ) (v : ℤ) (a b : Cell) :
    (Block.pair M v a b).cellsAt L = if M = L then [a] else if M + 1 = L then [b] else [] := by
  by_cases h : M = L
  · subst h
    simp [Block.cellsAt, Nat.beq_refl]
  · by_cases h' : M + 1 = L
    · subst h'
      simp [Block.cellsAt, beq_false_of_ne h, Nat.beq_refl]
    · simp [Block.cellsAt, beq_false_of_ne h, beq_false_of_ne h', h, h']

theorem flatMap_range {α : Type} (g : ℕ → List α) (L : ℕ) (hg : ∀ M, M ≠ L → M + 1 ≠ L → g M = [])
    (T : ℕ) : (List.range T).flatMap g =
      (if 0 < L ∧ L - 1 < T then g (L - 1) else []) ++ (if L < T then g L else []) := by
  induction T with
  | zero => simp
  | succ T ih =>
    rw [List.range_succ, List.flatMap_append, ih, List.flatMap_singleton]
    by_cases h₁ : T = L
    · subst h₁
      by_cases h₀ : 0 < T
      · simp [h₀, show T - 1 < T by omega, show T - 1 < T + 1 by omega]
      · simp [h₀]
    · by_cases h₂ : T + 1 = L
      · subst h₂
        simp
      · rw [hg T h₁ h₂, List.append_nil]
        congr 1
        · congr 1
          exact propext (and_congr_right fun _ ↦ by omega)
        · congr 1
          exact propext (by omega)

/-! ### Soundness -/

section Sound

variable {c : Code} {F : FCert} (hF : F.ok c = true)
include hF

omit hF in
theorem FCert.lt_of_mem_bcells {L : ℕ} {C : FCell} (hC : C ∈ (F.lvl L).bcells) :
    L < F.levels.length := by
  by_contra h
  rw [F.lvl_of_le (by omega)] at hC
  simp [FLevel.empty] at hC

omit hF in
theorem flatMap_single {α β : Type} (f : α → β) (l : List α) :
    l.flatMap (fun a ↦ [f a]) = l.map f := by
  induction l <;> simp_all

omit hF in
theorem flatMap_nil {α β : Type} (l : List α) : l.flatMap (fun _ ↦ ([] : List β)) = [] := by
  simp

omit hF in
theorem ite_of_pos {α : Type} {p : Prop} [Decidable p] {a b : α} (h : p) :
    (if p then a else b) = a := by
  simp [h]

omit hF in
theorem ite_of_neg {α : Type} {p : Prop} [Decidable p] {a b : α} (h : ¬p) :
    (if p then a else b) = b := by
  simp [h]

omit hF in
theorem FCert.flatMap_cellsAt (M L : ℕ) :
    (F.blocksAt c M).flatMap (Block.cellsAt L) =
      if M = L then (F.lvl M).frees.map (·.toCell c M) ++
        ((F.lvl M).pairs.zip (F.lvl (M + 1)).bcells).map (fun x ↦ x.1.2.toCell c M)
      else if M + 1 = L then
        ((F.lvl M).pairs.zip (F.lvl (M + 1)).bcells).map (fun x ↦ x.2.toCell c (M + 1))
      else [] := by
  simp only [FCert.blocksAt, List.flatMap_append, List.flatMap_map, Block.cellsAt_free,
    Block.cellsAt_pair]
  by_cases h : M = L
  · simp [h, flatMap_single]
  · by_cases h' : M + 1 = L
    · simp [h, h', flatMap_single, flatMap_nil]
    · simp [h, h', flatMap_nil]

/-- The cells of the certificate of `F` at a level are those listed by `F`. -/
theorem FCert.cls_toCert {L : ℕ} (hL : L < F.levels.length) :
    cls (F.toCert c) L = (F.lvl L).cells.map (·.toCell c L) := by
  have hlen := (F.cells_facts_of_ok hF hL).2.2.2.1
  rw [cls, lbind_eq, FCert.toCert, List.flatMap_assoc,
    flatMap_range _ L (fun M h₁ h₂ ↦ by rw [F.flatMap_cellsAt]; simp [h₁, h₂]), ite_of_pos hL,
    F.flatMap_cellsAt L L, ite_of_pos rfl]
  simp only [FLevel.cells, lapp_eq, lmap_eq, List.map_append, List.map_map]
  have hA : ((F.lvl L).pairs.zip (F.lvl (L + 1)).bcells).map (fun x ↦ x.1.2.toCell c L) =
      (F.lvl L).pairs.map ((·.toCell c L) ∘ Prod.snd) := by
    rw [show (fun x : (ℤ × FCell) × FCell ↦ x.1.2.toCell c L) =
      ((·.toCell c L) ∘ Prod.snd) ∘ Prod.fst from rfl, ← List.map_map, List.map_fst_zip hlen.le]
  rw [hA]
  by_cases h0 : L = 0
  · subst h0
    simp [F.bcells_zero_of_ok hF]
  · obtain ⟨K, rfl⟩ : ∃ K, L = K + 1 := ⟨L - 1, by omega⟩
    have hK := (F.cells_facts_of_ok hF (by omega : K < F.levels.length)).2.2.2.1
    have hB : ((F.lvl K).pairs.zip (F.lvl (K + 1)).bcells).map (fun x ↦ x.2.toCell c (K + 1)) =
        (F.lvl (K + 1)).bcells.map (·.toCell c (K + 1)) := by
      rw [show (fun x : (ℤ × FCell) × FCell ↦ x.2.toCell c (K + 1)) =
        (·.toCell c (K + 1)) ∘ Prod.snd from rfl, ← List.map_map, List.map_snd_zip hK.ge]
    rw [ite_of_pos ⟨by omega, by omega⟩, Nat.add_sub_cancel, F.flatMap_cellsAt K (K + 1),
      ite_of_neg (by omega), ite_of_pos rfl, hB]

theorem FCert.validSum_map {L : ℕ} {s : List (ℕ × ℤ)} (hs : ∀ p ∈ s, p.1 < (F.lvl L).nl) :
    validSum c L (s.map fun p ↦ (tupAt c L p.1, p.2)) = true := by
  simp only [validSum, lall_eq, List.all_eq_true, List.mem_map, Bool.and_eq_true, Nat.beq_eq,
    llen_eq]
  rintro _ ⟨p, hp, rfl⟩
  have := mem_levelTuples.mp ((F.tables_of_ok hF L).tupAt_mem (hs p hp))
  exact ⟨F.validT_of_ok hF _ this.1, this.2⟩

/-- The terms of the identity of the certificate of `F` at a chain are those of `rowIdx`, sent
to masks. -/
theorem FCert.fsum_rowTerms_toCert {L i : ℕ} (hL : L < F.levels.length)
    (hi : i < (F.lvl L).nl) {M : Type*} [AddCommGroup M] (G : ℕ → M) :
    fsum G (rowTerms (F.toCert c).H (cls (F.toCert c) L) L (tupAt c L i)) =
      fsum (fun j ↦ G (F.maskAt c.n L j))
        (rowIdx (F.lvl (L - 1)) (F.lvl L) (F.lvl (L + 1)) L i) := by
  have hT := F.tables_of_ok hF L
  obtain ⟨-, -, hidx, -⟩ := F.row_facts_of_ok hF hi
  have hz := (F.cells_facts_of_ok hF hL).1
  rw [fsum_rowTerms, fsum_rowIdx, hT.mask i hi, hT.H_toCert hi, F.cls_toCert hF hL]
  refine congrArg₂ (· + ·) rfl (congrArg₂ (· + ·) (congrArg Neg.neg ?_)
    (congrArg₂ (· + ·) (congrArg Neg.neg ?_) (congrArg Neg.neg ?_)))
  · rw [(F.tables_of_ok hF (L + 1)).fsum_bdTerms G hidx, Nat.add_sub_cancel]
  · rw [hT.faces i hi, fsum_map_fst _ (F.maskAt c.n (L - 1))]
    refine fsum_congr _ fun q hq ↦ ?_
    have hL0 : L ≠ 0 := by
      rintro rfl
      have h := length_bdIdx (F.lvl 0) 0 i
      rw [List.length_eq_zero_iff] at h
      rw [h] at hq
      simp at hq
    obtain ⟨K, rfl⟩ : ∃ K, L = K + 1 := ⟨L - 1, by omega⟩
    simp only [Nat.add_sub_cancel]
    have hq' : q.1 < (F.lvl K).nl := by
      have := hT.facesLt i hi q hq
      rwa [Nat.add_sub_cancel] at this
    rw [(F.tables_of_ok hF K).H_toCert hq']
    obtain ⟨-, -, hidx', -⟩ := F.row_facts_of_ok hF hq'
    exact hT.fsum_masks G hidx'
  · rw [List.map_map]
    congr 1
    refine List.map_congr_left fun C hC ↦ ?_
    simp only [Function.comp_apply, FCell.toCell]
    rw [hT.idxOf_maskAt hi]
    congr 1
    exact hT.fsum_masks G (hz C hC)

theorem FCert.rowSound {L : ℕ} (hL : L < F.levels.length) {t : List ℕ}
    (ht : t ∈ levelTuples c L) : RowSound c (F.toCert c).H (cls (F.toCert c) L) L t := by
  have hT := F.tables_of_ok hF L
  obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp ht
  have hi' : i < (F.lvl L).nl := hT.length ▸ hi
  rw [← tupAt_eq hi]
  obtain ⟨hev, -, hidx, hφ⟩ := F.row_facts_of_ok hF hi'
  refine ⟨?_, fun M _ G ↦ ?_⟩
  · rw [hT.mask i hi', hT.H_toCert hi']
    exact F.validSum_map hF hidx
  rw [F.fsum_rowTerms_toCert hF hL hi']
  refine fsum_eq_zero_of_ev (by rw [← rowEv_eq]; exact hev) ?_ _
  have hb := F.levelOK_of_ok hF hL
  simp only [FCert.levelOK, boundOK, Bool.and_eq_true, Nat.blt_eq, pw, lbind_eq] at hb
  have hP : ∀ q ∈ bdIdx (F.lvl L) L i, l1 (hrow (F.lvl (L - 1)) q.1) ≤ (F.lvl (L - 1)).kh :=
    fun q hq ↦ (F.row_facts_of_ok hF (hT.facesLt i hi' q hq)).2.1
  have := l1_rowIdx (F.lvl (L - 1)) (F.lvl L) (F.lvl (L + 1)) L i hP hφ
  have hkh := (F.row_facts_of_ok hF hi').2.1
  have := Nat.mul_le_mul_left (L + 1) hkh
  have hb' := hb.1.1
  change 1 + (L + 1) * (F.lvl L).kh + L * (F.lvl (L - 1)).kh +
    (F.lvl L).kφ * l1 ((F.lvl L).cells.flatMap FCell.z) < 2 ^ F.W at hb'
  omega

theorem FCert.chainSound_toCell {L : ℕ} {C : FCell} {v : ℤ} {w : List (ℕ × ℤ)}
    (hz : ∀ p ∈ C.z, p.1 < (F.lvl L).nl) (hw : ∀ p ∈ w, p.1 < (F.lvl (L - 1)).nl)
    (h : chainEq F.W (F.lvl L) L C.z v w = true) :
    ChainSound c (C.toCell c L).z v (w.map fun p ↦ (tupAt c (L - 1) p.1, p.2)) L := by
  refine ⟨F.validSum_map hF hz, fun M _ G ↦ ?_⟩
  have h0 := zeroSum_of_evZero h M (fun j ↦ G (F.maskAt c.n (L - 1) j))
  simp only [lapp_eq, lbind_eq, lmap_eq, fsum_append, fsum_flatMap, fsum_map_mul,
    fsum_scale] at h0 ⊢
  change fsum G (bdTerms (C.z.map fun p ↦ (tupAt c L p.1, p.2))) + _ = 0
  rw [(F.tables_of_ok hF L).fsum_bdTerms G hz, (F.tables_of_ok hF (L - 1)).fsum_masks G hw]
  exact h0

theorem FCert.cochainSound_toCell {L : ℕ} {C : FCell} {v : ℤ} {ψ : ℕ → ℤ}
    (h : ∀ r < (F.lvl (L + 1)).nl,
      sfold C.φ (bdIdx (F.lvl (L + 1)) (L + 1) r) = v * ψ (F.maskAt c.n (L + 1) r)) :
    CochainSound c (C.toCell c L).φ v ψ L := by
  intro ρ hρ
  have hT := F.tables_of_ok hF (L + 1)
  obtain ⟨r, hr, rfl⟩ := List.mem_iff_getElem.mp hρ
  have hr' : r < (F.lvl (L + 1)).nl := hT.length ▸ hr
  rw [← tupAt_eq hr, hT.faces r hr', hT.mask r hr', ← h r hr', pairing_eq_fsum,
    fsum_map_fst _ (F.maskAt c.n (L + 1 - 1)), sfold_eq_fsum]
  refine fsum_congr _ fun q hq ↦ ?_
  have := hT.facesLt r hr' q hq
  simp only [Nat.add_sub_cancel] at this ⊢
  exact congrArg C.φ ((F.tables_of_ok hF L).idxOf_maskAt this)

theorem FCert.cochain_facts {L : ℕ} (hL : L < F.levels.length) {r : ℕ}
    (hr : r < (F.lvl (L + 1)).nl) :
    (∀ C ∈ (F.lvl L).frees, sfold C.φ (bdIdx (F.lvl (L + 1)) (L + 1) r) = 0) ∧
    (∀ C ∈ (F.lvl L).bcells, sfold C.φ (bdIdx (F.lvl (L + 1)) (L + 1) r) = 0) ∧
    ∀ x ∈ (F.lvl L).pairs.zip (F.lvl (L + 1)).bcells,
      sfold x.1.2.φ (bdIdx (F.lvl (L + 1)) (L + 1) r) = x.1.1 * x.2.φ r := by
  have := F.levelOK_of_ok hF hL
  simp only [FCert.levelOK, fCochainOK, Bool.and_eq_true, allBelow_iff] at this
  have h := this.1.2 r hr
  cases hc : (hits (suppUnion (F.lvl L).cells) (bdIdx (F.lvl (L + 1)) (L + 1) r) ||
      tb (suppUnion (F.lvl (L + 1)).bcells) r)
  · simp only [Bool.or_eq_false_iff, hits_eq, List.any_eq_false] at hc
    have hzero : ∀ C ∈ (F.lvl L).cells, sfold C.φ (bdIdx (F.lvl (L + 1)) (L + 1) r) = 0 :=
      fun C hC ↦ sfold_eq_zero fun q hq ↦ FCell.φ_of_not_tb (by
        by_contra h'
        exact hc.1 q hq (tb_suppUnion hC (by simpa using h')))
    refine ⟨fun C hC ↦ hzero C (mem_cells.mpr (Or.inr (Or.inl hC))),
      fun C hC ↦ hzero C (mem_cells.mpr (Or.inl hC)), fun x hx ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := List.of_mem_zip hx
    rw [hzero _ (mem_cells.mpr (Or.inr (Or.inr ⟨x.1.1, h₁⟩))), FCell.φ_of_not_tb (by
      by_contra h'
      exact absurd (tb_suppUnion h₂ (by simpa using h')) (by simp [hc.2])), mul_zero]
  · rw [hc] at h
    simp only [Bool.cond_true, cochainAt, cocycleAt, Bool.and_eq_true, lall_eq, List.all_eq_true,
      isz_iff, lzip_eq] at h
    refine ⟨h.1.1, h.1.2, fun x hx ↦ ?_⟩
    have := h.2 x hx
    change sfold x.1.2.φ _ - x.1.1 * x.2.φ r = 0 at this
    omega

theorem FCert.pairing_toCell {L : ℕ} {C : FCell} (hz : ∀ p ∈ C.z, p.1 < (F.lvl L).nl) :
    pairing (C.toCell c L).φ (masks (C.toCell c L).z) = sfold C.φ C.z := by
  have hT := F.tables_of_ok hF L
  rw [pairing_eq_fsum]
  change fsum _ (masks (C.z.map fun p ↦ (tupAt c L p.1, p.2))) = _
  rw [hT.fsum_masks _ hz, sfold_eq_fsum]
  exact fsum_congr _ fun p hp ↦ congrArg C.φ (hT.idxOf_maskAt (hz p hp))

theorem FCert.block_sound {B : Block} (hB : B ∈ (F.toCert c).blocks) : B.Sound c := by
  obtain ⟨L, hL, hB⟩ := List.mem_flatMap.mp hB
  rw [List.mem_range] at hL
  obtain ⟨hz, hfree, hpair, -, hzip⟩ := F.cells_facts_of_ok hF hL
  rcases List.mem_append.mp hB with hB | hB
  · obtain ⟨C, hC, rfl⟩ := List.mem_map.mp hB
    have hzC := hz C (mem_cells.mpr (Or.inr (Or.inl hC)))
    refine ⟨F.chainSound_toCell hF (w := []) hzC (by simp) (hfree C hC).1,
      F.cochainSound_toCell hF fun r hr ↦ ?_, ?_⟩
    · rw [zero_mul]
      exact (F.cochain_facts hF hL hr).1 C hC
    · rw [F.pairing_toCell hF hzC, (hfree C hC).2]
  · obtain ⟨⟨⟨v, a⟩, b⟩, hx, rfl⟩ := List.mem_map.mp hB
    obtain ⟨h₁, h₂⟩ := List.of_mem_zip hx
    obtain ⟨hv, ha, hpa⟩ := hpair _ h₁
    have hza := hz a (mem_cells.mpr (Or.inr (Or.inr ⟨v, h₁⟩)))
    have hL' := F.lt_of_mem_bcells h₂
    have hzb := (F.cells_facts_of_ok hF hL').1 b (mem_cells.mpr (Or.inl h₂))
    refine ⟨hv, F.chainSound_toCell hF (w := []) hza (by simp) ha, ?_,
      F.cochainSound_toCell hF fun r hr ↦ ?_, F.cochainSound_toCell hF fun r hr ↦ ?_, ?_⟩
    · have := F.chainSound_toCell hF (L := L + 1) (w := a.z) hzb
        (by simpa using hza) (hzip _ hx)
      simp only [Nat.add_sub_cancel] at this
      exact this
    · rw [(F.cochain_facts hF hL hr).2.2 _ hx]
      exact congrArg (v * ·) (congrArg b.φ ((F.tables_of_ok hF (L + 1)).idxOf_maskAt hr)).symm
    · rw [zero_mul]
      have := F.lt_of_nl (L := L + 1 + 1) (by omega)
      exact (F.cochain_facts hF (L := L + 1) (by omega) hr).2.1 b h₂
    · rw [F.pairing_toCell hF hza, hpa]

/-- **Soundness of the fast checks.** A fast certificate that passes `FCert.ok` gives a sound
certificate, with as many levels as it lists. -/
theorem FCert.sound : (F.toCert c).Sound c F.levels.length :=
  ⟨F.top_of_ok hF, fun _ hL _ ht ↦ F.rowSound hF hL ht, fun _ hB ↦ F.block_sound hF hB⟩

end Sound

end TopologyByExample.FinitePoset.HomologyCert
