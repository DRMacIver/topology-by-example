/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SubOstaszewski.Internal
import all TopologyByExample.Forcing.SubOstaszewski.Construct
import all TopologyByExample.Forcing.SubOstaszewski.Internal
import all TopologyByExample.Forcing.HechlerIteration.Ground

/-!
# Rows for sets which are not covered by the earlier rows

Let `D` list subsets of countable ordinals. A listed set is active at `d` if its index is at most
`d` and if it is not covered by finitely many sets attached to the points below `d`. In the
construction of a system by recursion a row at `d` can be found for which all active sets
accumulate at `d` and stay uncovered.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel NeighbourhoodSystem

variable {M : Set ZFSet.{u}} [TransitiveModel M] {o d : Ordinal.{u}} {D H r y : ZFSet.{u}}

/-- A row exists at each stage `d`, for a list `H` of subsets of `d` which are not covered by
finitely many of the earlier sets. -/
theorem exists_row_of_uncovered (ho : o.toZFSet = aleph1In M) (hd : d < o) (hHM : H ∈ M)
    (hH : ∀ b z, ZFSet.pair b z ∈ H → b ∈ insert d.toZFSet d.toZFSet ∧ z ⊆ d.toZFSet)
    (hHf : ∀ b z z', ZFSet.pair b z ∈ H → ZFSet.pair b z' ∈ H → z = z') (hrM : r ∈ M)
    (hHu : ∀ b t, listed H b t → ∀ s : Finset (Ordinal.{u} × ℕ), (∀ p ∈ s, p.1 < d) →
      ∃ x ∈ t, ∀ p ∈ s, x ∉ sys r p.1 p.2)
    (hr : ∀ a n b, Nb r a n b → a ∈ d.toZFSet ∧ b ∈ o.toZFSet)
    (hrr : ∀ a < d, ∀ n : ℕ, Nb r a.toZFSet (zfNat n) a.toZFSet)
    (h : ∀ a < d, IsRow (sys r) a) :
    ∃ y ∈ rows M, IsStage (sys r) (listed H) d (rowOf y) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : o.toZFSet ∈ M := ho ▸ aleph1In_mem
  have hdo := Ordinal.toZFSet_mem_toZFSet_iff.mpr hd
  have hdM : d.toZFSet ∈ M := trans h1 hdo
  have hwκ := prod_mem hw h1
  have hrows {y : ZFSet.{u}} : y ∈ rows M ↔ y ∈ M ∧ y ⊆ ZFSet.prod ZFSet.omega o.toZFSet := by
    rw [rows, ← ho, mem_powersetIn hwκ]
  have hsys := isSystem_sys (fun a n b h ↦ (hr a n b h).1) h
  have hnb {a : Ordinal.{u}} (ha : a < d) {n : ℕ} {b : Ordinal.{u}} :
      b ∈ sys r a n ↔ Nb r a.toZFSet (zfNat n) b.toZFSet :=
    ⟨fun h ↦ h.elim (fun h ↦ h ▸ hrr a ha n) id, Or.inr⟩
  have hsub {b : Ordinal.{u}} {t : Set Ordinal.{u}} (hb : listed H b t) :
      b ≤ d ∧ ∀ x ∈ t, x < d := by
    obtain ⟨z, hz, rfl⟩ := hb
    exact ⟨(ZFSet.mem_insert_iff.mp (hH _ _ hz).1).elim
      (fun h ↦ (Ordinal.toZFSet_injective h).le)
      fun h ↦ (Ordinal.toZFSet_mem_toZFSet_iff.mp h).le,
      fun x hx ↦ Ordinal.toZFSet_mem_toZFSet_iff.mp ((hH _ _ hz).2 hx)⟩
  rcases eq_or_ne d 0 with rfl | hd0
  · -- the first point is isolated
    let y := ZFSet.prod ZFSet.omega.{u} {(0 : Ordinal.{u}).toZFSet}
    have hy (n : ℕ) : rowOf y n = {0} := by
      ext b
      refine ZFSet.pair_mem_prod.trans ((and_iff_right (zfNat_mem_omega n)).trans ?_)
      rw [ZFSet.mem_singleton, Ordinal.toZFSet_injective.eq_iff]
      rfl
    have hno {b : Ordinal.{u}} {t : Set Ordinal.{u}} (hb : listed H b t) : ¬ b ≤ 0 := fun _ ↦ by
      obtain ⟨x, hx, -⟩ := hHu b t hb ∅ (by simp)
      exact ((hsub hb).2 x hx).not_ge zero_le
    refine ⟨y, hrows.mpr ⟨prod_mem hw (singleton_mem hdM), fun p hp ↦ ?_⟩, fun n ↦ hy n ▸ rfl,
      fun {n b} hb ↦ ?_, fun {m n} _ ↦ by rw [hy, hy], fun {b} hb ↦ (hb.not_ge zero_le).elim,
      fun m n ↦ ⟨∅, by simp, by simp [hy]⟩, fun hb hb0 ↦ (hno hb hb0).elim,
      fun hb hb0 ↦ (hno hb hb0).elim⟩
    · obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hb ▸ hdo⟩
    · rw [hy] at hb
      exact (show b = 0 from hb).le
  -- an enumeration of the sets of the system
  let I := ZFSet.prod d.toZFSet ZFSet.omega
  have hI : I ∈ M := prod_mem hdM hw
  have hIc : IsCountableIn M I := by
    have hdc : IsCountableIn M d.toZFSet := isCountableIn_of_mem_aleph1In (ho ▸ hdo)
    exact hasInjectionIn_trans hI (prod_mem hw hw) hw
      (hasInjectionIn_prod_map hdM hw hw hw hdc (hasInjectionIn_refl hw))
      (hasInjectionIn_card_prod_self hw (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
  have h0d : (0 : Ordinal.{u}).toZFSet ∈ d.toZFSet :=
    Ordinal.toZFSet_mem_toZFSet_iff.mpr (pos_iff_ne_zero.mpr hd0)
  obtain ⟨e, he, hef, hes⟩ := ((isCountableIn_iff_empty_or_surj hI).mp hIc).resolve_left fun h ↦
    ZFSet.notMem_empty _
      ((ZFSet.ext_iff.mp h _).mp (ZFSet.pair_mem_prod.mpr ⟨h0d, zfNat_mem_omega 0⟩))
  have hec (j : ℕ) : ∃ p : Ordinal.{u} × ℕ, p.1 < d ∧
      ZFSet.pair (zfNat j) (ZFSet.pair p.1.toZFSet (zfNat p.2)) ∈ e := by
    obtain ⟨q, hq, -⟩ := hef.2 _ (zfNat_mem_omega j)
    obtain ⟨a, ha, k, hk, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hq)).2
    obtain ⟨a, had, rfl⟩ := exists_toZFSet_eq ha
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨(a, k), had, hq⟩
  choose c hcd hce using hec
  have hcs (p : Ordinal.{u} × ℕ) (hp : p.1 < d) : ∃ i, c i = p := by
    obtain ⟨n, hn, hq⟩ := hes (ZFSet.pair p.1.toZFSet (zfNat p.2)) (ZFSet.pair_mem_prod.mpr
      ⟨Ordinal.toZFSet_mem_toZFSet_iff.mpr hp, zfNat_mem_omega _⟩)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ (hce n) hq)
    exact ⟨n, Prod.ext (Ordinal.toZFSet_injective h₁) (zfNat_injective h₂)⟩
  have hcov (x : Ordinal.{u}) (hx : x < d) : ∃ i, x ∈ sys r (c i).1 (c i).2 := by
    obtain ⟨i, hi⟩ := hcs (x, 0) hx
    exact ⟨i, by rw [hi]; exact (hsys x).mem 0⟩
  have hterm (j : ℕ) (x : Ordinal.{u}) :
      Term e r d.toZFSet ZFSet.omega (zfNat j) x.toZFSet ↔ x ∈ sys r (c j).1 (c j).2 := by
    rw [hnb (hcd j)]
    constructor
    · rintro ⟨a, -, k, -, q, -, rfl, hq, hx⟩
      obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ (hce j) hq)
      rwa [h₁, h₂]
    · exact fun hx ↦ ⟨_, Ordinal.toZFSet_mem_toZFSet_iff.mpr (hcd j), _, zfNat_mem_omega _, _,
        mem_ran.mpr ⟨_, hce j⟩, rfl, hce j, hx⟩
  have hpiece (j : ℕ) (x : Ordinal.{u}) :
      Piece e r d.toZFSet ZFSet.omega (zfNat j) x.toZFSet ↔ x ∈ piece (sys r) c j := by
    refine and_congr (hterm j x) ⟨fun h i hi hx ↦ ?_, fun h i hi hx ↦ ?_⟩
    · exact h _ (zfNat_mem_iff.mpr hi) ((hterm i x).mpr hx)
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hi (zfNat_mem_omega j))
      exact h i (zfNat_mem_iff.mp hi) ((hterm i x).mp hx)
  -- a set which splits the listed sets
  let W := ZFSet.sep (fun p ↦ ∃ b ∈ o.toZFSet, ∃ j ∈ ZFSet.omega.{u}, p = ZFSet.pair b j ∧
    ∃ z ∈ ran H, ZFSet.pair b z ∈ H ∧ ∃ x ∈ z, Piece e r d.toZFSet ZFSet.omega j x)
    (ZFSet.prod o.toZFSet ZFSet.omega)
  have hW : W ∈ M := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and (PureDelta0.bex 0
        (delta0_piece 8 9 10 6 2 0))))))
    exact sep_mem_of_definable ((hraw.toDefinable1 (M := M)
      [o.toZFSet, ZFSet.omega, H, e, r, d.toZFSet] (by
        simp [h1, hw, hHM, he, hrM, hdM])).of_iff fun _ _ ↦ Iff.rfl) (prod_mem h1 hw)
  have hWm {b : Ordinal.{u}} {t : Set Ordinal.{u}} (hb : listed H b t) (j : ℕ) :
      ZFSet.pair b.toZFSet (zfNat j) ∈ W ↔ (piece (sys r) c j ∩ t).Nonempty := by
    have hbo := (hsub hb).1.trans_lt hd
    obtain ⟨z, hz, rfl⟩ := hb
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, b', -, j', -, hp, z', -, hz', x, hx, hxj⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain rfl := hHf _ _ _ hz hz'
      obtain ⟨x, -, rfl⟩ := exists_toZFSet_eq ((hH _ _ hz).2 hx)
      exact ⟨x, (hpiece j x).mp hxj, hx⟩
    · rintro ⟨x, hxj, hx⟩
      have hbo' := Ordinal.toZFSet_mem_toZFSet_iff.mpr hbo
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hbo', zfNat_mem_omega j⟩, _, hbo', _, zfNat_mem_omega j, rfl,
        z, mem_ran.mpr ⟨_, hz⟩, hz, _, hx, (hpiece j x).mpr hxj⟩
  have hsc : IsCountableIn M (insert d.toZFSet d.toZFSet) :=
    isCountableIn_of_mem_aleph1In (isLimitOrdinal_aleph1In.2.2 _ (ho ▸ hdo))
  obtain ⟨a, haP, ha⟩ := Hechler.exists_splits hW (insert_mem hdM hdM) hsc
  have haM := ((mem_powersetIn hw).mp haP).1
  -- the row
  let y := ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ b ∈ o.toZFSet, p = ZFSet.pair n b ∧
    (b = d.toZFSet ∨ ∃ j ∈ ZFSet.omega.{u}, j ∈ a ∧ n ⊆ j ∧ Piece e r d.toZFSet ZFSet.omega j b))
    (ZFSet.prod ZFSet.omega o.toZFSet)
  have hy : y ∈ M := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.eq 0 7).or (PureDelta0.bex 3 ((PureDelta0.mem 0 9).and
        ((PureDelta0.subset 2 0).and (delta0_piece 6 7 8 4 0 1)))))))
    exact sep_mem_of_definable ((hraw.toDefinable1 (M := M)
      [ZFSet.omega, o.toZFSet, e, r, d.toZFSet, a] (by
        simp [h1, hw, he, hrM, hdM, haM])).of_iff fun _ _ ↦ Iff.rfl) hwκ
  have hrow : rowOf y = splitRow (sys r) c {j | zfNat j ∈ a} d := by
    funext n
    ext x
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, n', -, b, -, hp, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      refine h.imp (fun h ↦ Ordinal.toZFSet_injective h) ?_
      rintro ⟨j, hj, hja, hnj, hx⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨j, hja, zfNat_subset_iff.mp hnj, (hpiece j x).mp hx⟩
    · intro hx
      have hxo : x.toZFSet ∈ o.toZFSet := by
        rcases hx with rfl | ⟨j, -, -, hj⟩
        · exact hdo
        · exact (hr _ _ _ ((hnb (hcd j)).mp hj.1)).2
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hxo⟩, _, zfNat_mem_omega n, _, hxo, rfl,
        hx.imp (fun h ↦ congrArg _ h) ?_⟩
      rintro ⟨j, hja, hnj, hj⟩
      exact ⟨_, zfNat_mem_omega j, hja, zfNat_subset_iff.mpr hnj, (hpiece j x).mpr hj⟩
  refine ⟨y, hrows.mpr ⟨hy, ZFSet.sep_subset⟩, hrow ▸ isStage_splitRow hsys hcov hcd ?_⟩
  intro b t hb hbd m
  have hbi : b.toZFSet ∈ insert d.toZFSet d.toZFSet := by
    rcases hbd.lt_or_eq with hlt | rfl
    · exact ZFSet.mem_insert_of_mem _ (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)
    · exact ZFSet.mem_insert _ _
  have hoft : Hechler.Often fun j ↦ ZFSet.pair b.toZFSet j ∈ W := fun m hm ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    classical
    obtain ⟨x, hx, hxs⟩ := hHu b t hb ((Finset.range (m + 1)).image c) (by
      simp only [Finset.mem_image]
      rintro p ⟨i, -, rfl⟩
      exact hcd i)
    obtain ⟨j, hj⟩ := exists_mem_piece hcov ((hsub hb).2 x hx)
    have hmj : m < j := not_le.mp fun hle ↦ hxs _ (Finset.mem_image_of_mem c
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hle))) hj.1
    exact ⟨_, zfNat_mem_omega j, zfNat_mem_iff.mpr hmj, (hWm hb j).mpr ⟨x, hj, hx⟩⟩
  obtain ⟨h₁, h₂⟩ := ha _ hbi hoft
  constructor
  · obtain ⟨j, hj, hmj, hja, hjW⟩ := h₁ _ (zfNat_mem_omega m)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact ⟨j, hja, (zfNat_mem_iff.mp hmj).le, (hWm hb j).mp hjW⟩
  · obtain ⟨j, hj, hmj, hja, hjW⟩ := h₂ _ (zfNat_mem_omega m)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact ⟨j, hja, (zfNat_mem_iff.mp hmj).le, (hWm hb j).mp hjW⟩

/-- The requirements on a row for the active sets in the list `D`. The first part uses the empty
list `e`. -/
@[expose] def StageAct (w κ D F e d r y : ZFSet.{u}) : Prop :=
  StageIn w κ e F d r y ∧ ∀ b ∈ κ, ∀ z ∈ ran D, ZFSet.pair b z ∈ D → (b ∈ d ∨ b = d) →
    (∀ s ∈ F, Below s d w → ∃ x ∈ z, ¬ Covered r s d w x) →
      (∀ n ∈ w, ∃ x ∈ z, ZFSet.pair n x ∈ y) ∧ ∀ s ∈ F, Below s d w →
        ∃ x ∈ z, (∀ n ∈ w, ZFSet.pair n x ∉ y) ∧ ¬ Covered r s d w x

/-- The requirements are definable. -/
theorem definable3_stageAct {w κ F e : ZFSet.{u}} (hw : w ∈ M) (hκ : κ ∈ M) (hD : D ∈ M)
    (hF : F ∈ M) (he : e ∈ M) : Definable3 M (StageAct w κ D F e) := by
  refine (definable3_stageIn hw hκ he hF).and ?_
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ b ∈ ρ 4, ∀ z ∈ ran (ρ 5),
      ZFSet.pair b z ∈ ρ 5 → (b ∈ ρ 0 ∨ b = ρ 0) →
      (∀ s ∈ ρ 6, Below s (ρ 0) (ρ 3) → ∃ x ∈ z, ¬ Covered (ρ 1) s (ρ 0) (ρ 3) x) →
      (∀ n ∈ ρ 3, ∃ x ∈ z, ZFSet.pair n x ∈ ρ 2) ∧ ∀ s ∈ ρ 6, Below s (ρ 0) (ρ 3) →
        ∃ x ∈ z, (∀ n ∈ ρ 3, ZFSet.pair n x ∉ ρ 2) ∧ ¬ Covered (ρ 1) s (ρ 0) (ρ 3) x) :=
    .ball 4 (.ball_ran 6 ((PureDelta0.pair_mem 1 0 7).imp
      (((PureDelta0.mem 1 2).or (PureDelta0.eq 1 2)).imp
        ((PureDelta0.ball 8 ((delta0_below 0 3 6).imp (.bex 1 (delta0_covered 5 1 4 7 0).not))).imp
          ((PureDelta0.ball 5 (.bex 1 (PureDelta0.pair_mem 1 0 6))).and (.ball 8
            ((delta0_below 0 3 6).imp (.bex 1 ((PureDelta0.ball 7
              (PureDelta0.pair_mem 0 1 7).not).and (delta0_covered 5 1 4 7 0).not)))))))))
  exact (h.toDefinable3 (M := M) [w, κ, D, F] (by simp [hw, hκ, hD, hF])).of_iff
    fun _ _ ↦ Iff.rfl

end TopologyByExample.Forcing.SubOstaszewski
