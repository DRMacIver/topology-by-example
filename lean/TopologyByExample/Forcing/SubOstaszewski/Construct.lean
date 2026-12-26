/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SubOstaszewski.Internal
import TopologyByExample.Forcing.HechlerIteration.Ground
import all TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.PPoint.Recursion

/-!
# A dense system of neighbourhoods from diamond

Let `D` be a diamond sequence in a transitive model. The rows of the system are chosen by
recursion in the model. The sets kept dense are those `D β` which are cofinal in `β`. Every
uncountable subset of `ω₁` in the model contains one of them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel NeighbourhoodSystem

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The point `x` belongs to the set of the system with number `j` in the enumeration `e`. -/
private def Term (e r d w j x : ZFSet.{u}) : Prop :=
  ∃ a ∈ d, ∃ k ∈ w, ∃ q ∈ ran e, q = ZFSet.pair a k ∧ ZFSet.pair j q ∈ e ∧ Nb r a k x

/-- The point `x` belongs to the set with number `j` and to no earlier set. -/
private def Piece (e r d w j x : ZFSet.{u}) : Prop :=
  Term e r d w j x ∧ ∀ i ∈ j, ¬ Term e r d w i x

private theorem delta0_term (e r d w j x : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Term (ρ e) (ρ r) (ρ d) (ρ w) (ρ j) (ρ x)) :=
  PureDelta0.bex d (PureDelta0.bex (w + 1) (PureDelta0.bex_ran (e + 2)
    ((PureDelta0.isPair 2 1 0).and ((PureDelta0.pair_mem (j + 3) 0 (e + 3)).and
      (delta0_nb (r + 3) 2 1 (x + 3))))))

private theorem delta0_piece (e r d w j x : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Piece (ρ e) (ρ r) (ρ d) (ρ w) (ρ j) (ρ x)) :=
  (delta0_term e r d w j x).and (PureDelta0.ball j
    (delta0_term (e + 1) (r + 1) (d + 1) (w + 1) 0 (x + 1)).not)

variable {o d : Ordinal.{u}} {H r : ZFSet.{u}}

/-- A row exists at each stage. -/
private theorem exists_row (ho : o.toZFSet = aleph1In M) (hd : d < o) (hHM : H ∈ M)
    (hH : ∀ b z, ZFSet.pair b z ∈ H → b ∈ o.toZFSet ∧ z ⊆ b)
    (hHf : ∀ b z z', ZFSet.pair b z ∈ H → ZFSet.pair b z' ∈ H → z = z')
    (hHc : ∀ b h, listed H b h → h.Nonempty ∧ ∀ c < b, ∃ x ∈ h, c < x) (hrM : r ∈ M)
    (hr : ∀ a n b, Nb r a n b → a ∈ d.toZFSet ∧ b ∈ o.toZFSet)
    (hrr : ∀ a < d, ∀ n : ℕ, Nb r a.toZFSet (zfNat n) a.toZFSet)
    (h : ∀ a < d, IsStage (sys r) (listed H) a (sys r a)) :
    ∃ y ∈ rows M, IsStage (sys r) (listed H) d (rowOf y) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : o.toZFSet ∈ M := ho ▸ aleph1In_mem
  have hdo := Ordinal.toZFSet_mem_toZFSet_iff.mpr hd
  have hdM : d.toZFSet ∈ M := trans h1 hdo
  have hwκ := prod_mem hw h1
  have hrows {y : ZFSet.{u}} : y ∈ rows M ↔ y ∈ M ∧ y ⊆ ZFSet.prod ZFSet.omega o.toZFSet := by
    rw [rows, ← ho, mem_powersetIn hwκ]
  have hsys := isSystem_sys (fun a n b h ↦ (hr a n b h).1) fun a ha ↦ (h a ha).isRow
  have hnb {a : Ordinal.{u}} (ha : a < d) {n : ℕ} {b : Ordinal.{u}} :
      b ∈ sys r a n ↔ Nb r a.toZFSet (zfNat n) b.toZFSet :=
    ⟨fun h ↦ h.elim (fun h ↦ h ▸ hrr a ha n) id, Or.inr⟩
  have hsub {b : Ordinal.{u}} {t : Set Ordinal.{u}} (hb : listed H b t) :
      b < o ∧ ∀ x ∈ t, x < b := by
    obtain ⟨z, hz, rfl⟩ := hb
    exact ⟨Ordinal.toZFSet_mem_toZFSet_iff.mp (hH _ _ hz).1,
      fun x hx ↦ Ordinal.toZFSet_mem_toZFSet_iff.mp ((hH _ _ hz).2 hx)⟩
  rcases eq_or_ne d 0 with rfl | hd0
  · -- the first point is isolated
    let y := ZFSet.prod ZFSet.omega.{u} {(0 : Ordinal.{u}).toZFSet}
    have hy (n : ℕ) : rowOf y n = {0} := by
      ext b
      refine ZFSet.pair_mem_prod.trans ((and_iff_right (zfNat_mem_omega n)).trans ?_)
      rw [ZFSet.mem_singleton, Ordinal.toZFSet_injective.eq_iff]
      rfl
    have hno {b : Ordinal.{u}} {t : Set Ordinal.{u}} (hb : listed H b t) : ¬ b ≤ 0 := fun hb0 ↦ by
      obtain ⟨x, hx⟩ := (hHc b t hb).1
      exact (((hsub hb).2 x hx).trans_le hb0).not_ge zero_le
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
    have hbo := (hsub hb).1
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
    obtain ⟨j, hmj, hj⟩ := exists_piece_inter hcov hcd h hHc hb
      (fun x hx ↦ ((hsub hb).2 x hx).trans_le hbd) (m + 1)
    exact ⟨_, zfNat_mem_omega j, zfNat_mem_iff.mpr hmj, (hWm hb j).mpr hj⟩
  obtain ⟨h₁, h₂⟩ := ha _ hbi hoft
  constructor
  · obtain ⟨j, hj, hmj, hja, hjW⟩ := h₁ _ (zfNat_mem_omega m)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact ⟨j, hja, (zfNat_mem_iff.mp hmj).le, (hWm hb j).mp hjW⟩
  · obtain ⟨j, hj, hmj, hja, hjW⟩ := h₂ _ (zfNat_mem_omega m)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact ⟨j, hja, (zfNat_mem_iff.mp hmj).le, (hWm hb j).mp hjW⟩

/-- **Diamond gives a dense system of neighbourhoods on `ω₁`.** -/
theorem existsDenseSystemIn_of_diamondIn (hD : DiamondIn M) : ExistsDenseSystemIn M := by
  obtain ⟨D, hD, hDf, hDs, hDg⟩ := hD
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hord := isOrdinal_aleph1In (M := M)
  obtain ⟨o, ho⟩ : ∃ o : Ordinal.{u}, o.toZFSet = aleph1In M := ⟨_, hord.toZFSet_rank_eq⟩
  have hP := powersetIn_mem h1
  have hDa {b z : ZFSet.{u}} (h : ZFSet.pair b z ∈ D) : z = apply D b :=
    (apply_eq_of_mem (isFunction_of_isFunc hDf) h).symm
  -- the guessed sets which are cofinal
  let H := ZFSet.sep (fun p ↦ ∃ b ∈ aleph1In M, ∃ z ∈ powersetIn M (aleph1In M),
    p = ZFSet.pair b z ∧ ZFSet.pair b z ∈ D ∧ b ≠ ∅ ∧ ∀ c ∈ b, ∃ x ∈ z, c ∈ x)
    (ZFSet.prod (aleph1In M) (powersetIn M (aleph1In M)))
  have hHM : H ∈ M := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.pair_mem 1 0 5).and ((PureDelta0.isEmpty 1).not.and
        (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.mem 1 0)))))))
    exact sep_mem_of_definable ((hraw.toDefinable1 (M := M)
      [aleph1In M, powersetIn M (aleph1In M), D] (by simp [h1, hP, hD])).of_iff
        fun _ _ ↦ Iff.rfl) (prod_mem h1 hP)
  have hHm {b z : ZFSet.{u}} : ZFSet.pair b z ∈ H ↔
      ZFSet.pair b z ∈ D ∧ b ≠ ∅ ∧ ∀ c ∈ b, ∃ x ∈ z, c ∈ x := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨-, b', -, z', -, hp, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact h
    · have hp := hDf.1 h.1
      obtain ⟨hb, hz⟩ := ZFSet.pair_mem_prod.mp hp
      exact ⟨hp, b, hb, z, hz, rfl, h⟩
  have hHs (b z : ZFSet.{u}) (h : ZFSet.pair b z ∈ H) : b ∈ o.toZFSet ∧ z ⊆ b := by
    have hb := (ZFSet.pair_mem_prod.mp (hDf.1 (hHm.mp h).1)).1
    exact ⟨ho ▸ hb, hDa (hHm.mp h).1 ▸ hDs b hb⟩
  have hHs' (b z : ZFSet.{u}) (h : ZFSet.pair b z ∈ H) : b ∈ o.toZFSet ∧ z ⊆ o.toZFSet :=
    ⟨(hHs b z h).1, fun x hx ↦ (ZFSet.isOrdinal_toZFSet o).isTransitive.mem_trans
      ((hHs b z h).2 hx) (hHs b z h).1⟩
  have hHc (b : Ordinal.{u}) (t : Set Ordinal.{u}) (h : listed H b t) :
      t.Nonempty ∧ ∀ c < b, ∃ x ∈ t, c < x := by
    obtain ⟨z, hz, rfl⟩ := h
    obtain ⟨-, hb0, hc⟩ := hHm.mp hz
    have hcof (c : Ordinal.{u}) (hcb : c < b) : ∃ x ∈ {x : Ordinal.{u} | x.toZFSet ∈ z}, c < x := by
      obtain ⟨x, hx, hcx⟩ := hc _ (Ordinal.toZFSet_mem_toZFSet_iff.mpr hcb)
      obtain ⟨x, -, rfl⟩ := exists_toZFSet_eq ((hHs' _ _ hz).2 hx)
      exact ⟨x, hx, Ordinal.toZFSet_mem_toZFSet_iff.mp hcx⟩
    refine ⟨?_, hcof⟩
    obtain ⟨x, hx, -⟩ := hcof 0 (pos_iff_ne_zero.mpr fun h ↦ hb0 (by
      rw [h, Ordinal.toZFSet_zero]))
    exact ⟨x, hx⟩
  -- the recursion
  let F := nsvFinSubsetsIn M (ZFSet.prod (aleph1In M) ZFSet.omega)
  have hF : F ∈ M := nsvFinSubsetsIn_mem (prod_mem h1 hw)
  have hR : rows M ∈ M := powersetIn_mem (prod_mem hw h1)
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable h1 hord hR
    (show ∅ ∈ rows M from (mem_powersetIn (prod_mem hw h1)).mpr
      ⟨empty_mem M, ZFSet.empty_subset _⟩) (definable3_stageIn hw h1 hHM hF)
  have hTF := isFunction_of_isFunc hTf
  have hTa {a : ZFSet.{u}} (ha : a ∈ aleph1In M) : ZFSet.pair a (apply T a) ∈ T :=
    pair_apply_mem hTF ((dom_eq_of_isFunc hTf).symm ▸ ha)
  have hyr {y : ZFSet.{u}} (hy : y ∈ rows M) : y ⊆ ZFSet.prod ZFSet.omega o.toZFSet := by
    rw [ho]
    exact ((mem_powersetIn (prod_mem hw h1)).mp hy).2
  have hT_nb {a n b : ZFSet.{u}} : Nb T a n b ↔ a ∈ aleph1In M ∧ ZFSet.pair n b ∈ apply T a := by
    constructor
    · rintro ⟨r, -, har, h⟩
      exact ⟨(ZFSet.pair_mem_prod.mp (hTf.1 har)).1, (apply_eq_of_mem hTF har).symm ▸ h⟩
    · rintro ⟨ha, h⟩
      exact ⟨_, mem_ran.mpr ⟨_, hTa ha⟩, hTa ha, h⟩
  have hr_nb {d a n b : ZFSet.{u}} : Nb (restrict T d) a n b ↔ a ∈ d ∧ Nb T a n b := by
    constructor
    · rintro ⟨r, -, har, h⟩
      obtain ⟨har, had⟩ := pair_mem_restrict.mp har
      exact ⟨had, r, mem_ran.mpr ⟨_, har⟩, har, h⟩
    · rintro ⟨had, r, -, har, h⟩
      have := pair_mem_restrict.mpr ⟨har, had⟩
      exact ⟨r, mem_ran.mpr ⟨_, this⟩, this, h⟩
  have hrow {d : Ordinal.{u}} (hd : d < o) (h : ∀ n, d ∈ rowOf (apply T d.toZFSet) n) :
      sys T d = rowOf (apply T d.toZFSet) := by
    have hdo : d.toZFSet ∈ aleph1In M := ho ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr hd
    funext n
    ext x
    refine ⟨?_, fun hx ↦ Or.inr (hT_nb.mpr ⟨hdo, hx⟩)⟩
    rintro (rfl | hx)
    · exact h n
    · exact (hT_nb.mp hx).2
  have key (d : Ordinal.{u}) (hd : d < o) : IsStage (sys T) (listed H) d (sys T d) ∧
      ∀ n : ℕ, Nb T d.toZFSet (zfNat n) d.toZFSet := by
    induction d using WellFoundedLT.induction with
    | ind d ih =>
      have hdo : d.toZFSet ∈ aleph1In M := ho ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr hd
      have he (a : Ordinal.{u}) (ha : a < d) :
          sys T a = sys (restrict T d.toZFSet) a := by
        funext n
        ext x
        exact or_congr_right ((and_iff_right (Ordinal.toZFSet_mem_toZFSet_iff.mpr ha)).symm.trans
          hr_nb.symm)
      have hrr (a : Ordinal.{u}) (ha : a < d) (n : ℕ) :
          Nb (restrict T d.toZFSet) a.toZFSet (zfNat n) a.toZFSet :=
        hr_nb.mpr ⟨Ordinal.toZFSet_mem_toZFSet_iff.mpr ha, (ih a ha (ha.trans hd)).2 n⟩
      have hr (a n b : ZFSet.{u}) (h : Nb (restrict T d.toZFSet) a n b) :
          a ∈ d.toZFSet ∧ b ∈ o.toZFSet := by
        obtain ⟨had, h⟩ := hr_nb.mp h
        obtain ⟨ha, h⟩ := hT_nb.mp h
        exact ⟨had, (ZFSet.pair_mem_prod.mp (hyr (apply_mem_codomain hTf ha) h)).2⟩
      have hiff {y : ZFSet.{u}} (hy : y ∈ rows M) := stageIn_iff (M := M) (y := y) (ho ▸ h1) hd
        hHs' (hyr hy) (fun a n b h ↦ (hr a n b h).2) hrr
      rw [ho] at hiff
      obtain ⟨y, hy, hys⟩ := exists_row (M := M) ho hd hHM hHs
        (fun b z z' h h' ↦ (hDa (hHm.mp h).1).trans (hDa (hHm.mp h').1).symm) hHc
        (restrict_mem hT (trans h1 hdo)) hr hrr fun a ha ↦ by
          rw [← he a ha]
          exact (ih a ha (ha.trans hd)).1.congr fun b hb ↦ he b (hb.trans ha)
      have hst := (hiff (apply_mem_codomain hTf hdo)).mp
        (hTs _ hdo ⟨y, hy, (hiff hy).mpr hys⟩)
      refine ⟨?_, fun n ↦ hT_nb.mpr ⟨hdo, hst.mem n⟩⟩
      rw [hrow hd hst.mem]
      exact hst.congr fun a ha ↦ (he a ha).symm
  have hself (a : ZFSet.{u}) (ha : a ∈ aleph1In M) (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega.{u}) :
      Nb T a n a := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, hao, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ ha)
    exact (key a hao).2 n
  refine ⟨T, hT, hTf, hself, isSystem_sys (d := o)
    (fun a n b h ↦ ho ▸ (hT_nb.mp h).1) fun a ha ↦ (key a ha).1.isRow, fun Y hY hYs hYc ↦ ?_⟩
  obtain ⟨hL, hLc⟩ := isClubIn_limitPoints hY hYs hYc
  obtain ⟨b, hbS, hbL⟩ := (hDg Y ((mem_powersetIn h1).mpr ⟨hY, hYs⟩)).2 _ hL hLc
  obtain ⟨hb, hbY⟩ := ZFSet.mem_sep.mp hbS
  obtain ⟨-, hbl, hbc⟩ := ZFSet.mem_sep.mp hbL
  refine ⟨b, hb, fun a ha hba n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨b, -, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ hb)
  obtain ⟨a, hao, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ ha)
  have hbH : ZFSet.pair b.toZFSet (apply D b.toZFSet) ∈ H := by
    refine hHm.mpr ⟨pair_apply_mem (isFunction_of_isFunc hDf) ((dom_eq_of_isFunc hDf).symm ▸ hb),
      hbl.2.1, fun c hc ↦ ?_⟩
    obtain ⟨x, hx, hcx, hxb⟩ := hbc c hc
    exact ⟨x, hbY ▸ ZFSet.mem_inter.mpr ⟨hx, hxb⟩, hcx⟩
  obtain ⟨x, hxa, hx⟩ := (key a hao).1.meets ⟨_, hbH, rfl⟩
    (Ordinal.toZFSet_mem_toZFSet_iff.mp hba).le n
  refine ⟨x.toZFSet, (ZFSet.mem_inter.mp (hbY ▸ hx : x.toZFSet ∈ Y ∩ b.toZFSet)).1, ?_⟩
  exact hxa.elim (fun h ↦ h ▸ hself _ ha _ hn) id

end TopologyByExample.Forcing.SubOstaszewski
