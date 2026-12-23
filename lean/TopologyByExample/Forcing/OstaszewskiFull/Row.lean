/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiPreservation.Escape
public import TopologyByExample.Forcing.OstaszewskiFull.Split
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Theorems.SubOstaszewski.Stage
import all TopologyByExample.Forcing.SubOstaszewski.Construct
import all TopologyByExample.Forcing.SubOstaszewski.Internal

/-!
# Rows of a system which treat families of finite sets

The rows of a system of neighbourhoods below a countable ordinal `d` cut `d` into countably many
pieces, and each finite subset of `d` meets finitely many of them. Let countably many families of
finite subsets of `d` be given, such that no finitely many earlier sets meet all members of one of
them. A set of numbers which splits the families of finite sets of pieces gives a row at `d` such
that each family has members in all sets of the row, and members outside any finitely many earlier
sets and the row.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel NeighbourhoodSystem

variable {M : Set ZFSet.{u}} [TransitiveModel M] {o d : Ordinal.{u}} {r L C : ZFSet.{u}}

/-- The finite set `F` is a member of the family with index `b` in the list `L` and a subset
of `d`. -/
@[expose] def InList (L b d F : ZFSet.{u}) : Prop := ZFSet.pair b F ∈ L ∧ F ⊆ d

/-- No finitely many sets of the system `r` below `d` meet all members of the family with index `b`
which are subsets of `d`. -/
@[expose] def ActIn (w L C b d r : ZFSet.{u}) : Prop :=
  ∀ s ∈ C, Below s d w → ∃ F ∈ ran L, InList L b d F ∧ ∀ x ∈ F, ¬ Covered r s d w x

/-- The requirements on the row `y` at `d` for the families listed by `L`. -/
@[expose] def StageFam (w κ L C d r y : ZFSet.{u}) : Prop :=
  StageIn w κ ∅ C d r y ∧ ∀ b ∈ κ, (b ∈ d ∨ b = d) → ActIn w L C b d r →
    (∀ n ∈ w, ∃ F ∈ ran L, InList L b d F ∧ ∀ x ∈ F, ZFSet.pair n x ∈ y) ∧
    ∀ s ∈ C, Below s d w → ∃ F ∈ ran L, InList L b d F ∧
      ∀ x ∈ F, (∀ n ∈ w, ZFSet.pair n x ∉ y) ∧ ¬ Covered r s d w x

private theorem delta0_inList (L b d F : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    InList (ρ L) (ρ b) (ρ d) (ρ F)) :=
  (PureDelta0.pair_mem b F L).and (PureDelta0.subset F d)

/-- The requirements are definable. -/
theorem definable3_stageFam {w κ : ZFSet.{u}} (hw : w ∈ M) (hκ : κ ∈ M) (hL : L ∈ M)
    (hC : C ∈ M) : Definable3 M (StageFam w κ L C) := by
  refine (definable3_stageIn hw hκ (empty_mem M) hC).and ?_
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ b ∈ ρ 4, (b ∈ ρ 0 ∨ b = ρ 0) →
      (∀ s ∈ ρ 6, Below s (ρ 0) (ρ 3) → ∃ F ∈ ran (ρ 5), InList (ρ 5) b (ρ 0) F ∧
        ∀ x ∈ F, ¬ Covered (ρ 1) s (ρ 0) (ρ 3) x) →
      (∀ n ∈ ρ 3, ∃ F ∈ ran (ρ 5), InList (ρ 5) b (ρ 0) F ∧ ∀ x ∈ F, ZFSet.pair n x ∈ ρ 2) ∧
      ∀ s ∈ ρ 6, Below s (ρ 0) (ρ 3) → ∃ F ∈ ran (ρ 5), InList (ρ 5) b (ρ 0) F ∧
        ∀ x ∈ F, (∀ n ∈ ρ 3, ZFSet.pair n x ∉ ρ 2) ∧ ¬ Covered (ρ 1) s (ρ 0) (ρ 3) x) :=
    .ball 4 (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).imp
      ((PureDelta0.ball 7 ((delta0_below 0 2 5).imp (.bex_ran 7 ((delta0_inList 8 2 3 0).and
        (.ball 0 (delta0_covered 5 2 4 7 0).not))))).imp
      ((PureDelta0.ball 4 (.bex_ran 7 ((delta0_inList 8 2 3 0).and
        (.ball 0 (PureDelta0.pair_mem 2 0 6))))).and
      (.ball 7 ((delta0_below 0 2 5).imp (.bex_ran 7 ((delta0_inList 8 2 3 0).and
        (.ball 0 ((PureDelta0.ball 7 (PureDelta0.pair_mem 0 1 7).not).and
          (delta0_covered 5 2 4 7 0).not)))))))))
  exact (h.toDefinable3 (M := M) [w, κ, L, C] (by simp [hw, hκ, hL, hC])).of_iff
    fun _ _ ↦ Iff.rfl

/-- The pieces given by an enumeration of the sets below `d`. -/
private theorem exists_pieces (ho : o.toZFSet = aleph1In M) (hd : d < o) (hd0 : d ≠ 0)
    (hrM : r ∈ M) (hr : ∀ a n b, Nb r a n b → a ∈ d.toZFSet ∧ b ∈ o.toZFSet)
    (hrr : ∀ a < d, ∀ n : ℕ, Nb r a.toZFSet (zfNat n) a.toZFSet) (hsys : IsSystem (sys r)) :
    ∃ Q ∈ M, ∃ c : ℕ → Ordinal.{u} × ℕ, (∀ i, (c i).1 < d) ∧
      (∀ x < d, ∃ i, x ∈ sys r (c i).1 (c i).2) ∧
      ∀ (j : ℕ) (x : Ordinal.{u}), ZFSet.pair (zfNat j) x.toZFSet ∈ Q ↔
        x ∈ piece (sys r) c j := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : o.toZFSet ∈ M := ho ▸ aleph1In_mem
  have hdo := Ordinal.toZFSet_mem_toZFSet_iff.mpr hd
  have hdM : d.toZFSet ∈ M := trans h1 hdo
  have hnb {a : Ordinal.{u}} (ha : a < d) {n : ℕ} {b : Ordinal.{u}} :
      b ∈ sys r a n ↔ Nb r a.toZFSet (zfNat n) b.toZFSet :=
    ⟨fun h ↦ h.elim (fun h ↦ h ▸ hrr a ha n) id, Or.inr⟩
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
  refine ⟨ZFSet.sep (fun p ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ x ∈ o.toZFSet, p = ZFSet.pair j x ∧
    Piece e r d.toZFSet ZFSet.omega j x) (ZFSet.prod ZFSet.omega o.toZFSet),
    sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (delta0_piece 5 6 7 3 1 0)))).toDefinable1 (M := M) [ZFSet.omega, o.toZFSet, e, r, d.toZFSet]
        (by simp [h1, hw, he, hrM, hdM])).of_iff fun _ _ ↦ Iff.rfl) (prod_mem hw h1),
    c, hcd, hcov, fun j x ↦ ZFSet.mem_sep.trans ⟨?_, fun hx ↦ ?_⟩⟩
  · rintro ⟨-, j', -, x', -, hp, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact (hpiece j x).mp h
  · have hxo := (hr _ _ _ ((hnb (hcd j)).mp hx.1)).2
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, hxo⟩, _, zfNat_mem_omega j, _, hxo, rfl,
      (hpiece j x).mpr hx⟩

/-- **Rows.** A row exists at each stage. -/
theorem exists_row_fam (ho : o.toZFSet = aleph1In M) (hd : d < o) (hL : L ∈ M)
    (hLf : ∀ b F, ZFSet.pair b F ∈ L → {x | x ∈ F}.Finite) (hrM : r ∈ M)
    (hr : ∀ a n b, Nb r a n b → a ∈ d.toZFSet ∧ b ∈ o.toZFSet)
    (hrr : ∀ a < d, ∀ n : ℕ, Nb r a.toZFSet (zfNat n) a.toZFSet)
    (h : ∀ a < d, IsRow (sys r) a) :
    ∃ y ∈ rows M, StageFam ZFSet.omega o.toZFSet L
      (nsvFinSubsetsIn M (ZFSet.prod o.toZFSet ZFSet.omega)) d.toZFSet r y := by
  classical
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
  have hno {b : Ordinal.{u}} {t : Set Ordinal.{u}} : ¬ listed ∅ b t :=
    fun ⟨_, h, _⟩ ↦ ZFSet.notMem_empty _ h
  have hin {y : ZFSet.{u}} (hy : y ∈ rows M) := stageIn_iff (M := M) (H := ∅) (y := y) h1 hd
    (fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim) (hrows.mp hy).2 (fun a n b h ↦ (hr a n b h).2) hrr
  rcases eq_or_ne d 0 with rfl | hd0
  · -- the first point is isolated
    let y := ZFSet.prod ZFSet.omega.{u} {(0 : Ordinal.{u}).toZFSet}
    have hy (n : ℕ) : rowOf y n = {0} := by
      ext b
      refine ZFSet.pair_mem_prod.trans ((and_iff_right (zfNat_mem_omega n)).trans ?_)
      rw [ZFSet.mem_singleton, Ordinal.toZFSet_injective.eq_iff]
      rfl
    have hyr : y ∈ rows M := hrows.mpr ⟨prod_mem hw (singleton_mem hdM), fun p hp ↦ by
      obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hb ▸ hdo⟩⟩
    refine ⟨y, hyr, (hin hyr).mpr ⟨fun n ↦ hy n ▸ rfl,
      fun {n b} hb ↦ ?_, fun {m n} _ ↦ by rw [hy, hy], fun {b} hb ↦ (hb.not_ge zero_le).elim,
      fun m n ↦ ⟨∅, by simp, by simp [hy]⟩, fun hb ↦ (hno hb).elim, fun hb ↦ (hno hb).elim⟩,
      fun b _ _ hact ↦ ?_⟩
    · rw [hy] at hb
      exact (show b = 0 from hb).le
    · have hF {F x : ZFSet.{u}} (hF : F ⊆ (0 : Ordinal.{u}).toZFSet) (hx : x ∈ F) : False := by
        have := hF hx
        rw [Ordinal.toZFSet_zero] at this
        exact ZFSet.notMem_empty _ this
      refine ⟨fun n _ ↦ ?_, fun s hs hsd ↦ ?_⟩
      · obtain ⟨F, hFL, h, -⟩ := hact ∅ ((mem_nsvFinSubsetsIn (prod_mem h1 hw)).mpr
          ⟨empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩)
          fun _ h ↦ (ZFSet.notMem_empty _ h).elim
        exact ⟨F, hFL, h, fun x hx ↦ (hF h.2 hx).elim⟩
      · obtain ⟨F, hFL, h, -⟩ := hact s hs hsd
        exact ⟨F, hFL, h, fun x hx ↦ (hF h.2 hx).elim⟩
  obtain ⟨Q, hQ, c, hcd, hcov, hpiece⟩ := exists_pieces ho hd hd0 hrM hr hrr hsys
  -- the finite sets of pieces which are met by the members of the families
  let I := insert d.toZFSet d.toZFSet
  have hI : I ∈ M := insert_mem hdM hdM
  have hIc : IsCountableIn M I :=
    isCountableIn_of_mem_aleph1In (isLimitOrdinal_aleph1In.2.2 _ (ho ▸ hdo))
  let Φ := b3FinSubsetsIn M ZFSet.omega.{u}
  have hΦ : Φ ∈ M := b3FinSubsetsIn_mem hw
  have hΦm {t : ZFSet.{u}} : t ∈ Φ ↔ t ⊆ ZFSet.omega ∧ {x | x ∈ t}.Finite :=
    mem_finSubsetsIn_iff hw
  have hrL := ran_mem hL
  have hdef : Definable3 M (InList L) :=
    ((delta0_inList 3 0 1 2).toDefinable3 (M := M) [L] (by simp [hL])).of_iff fun _ _ ↦ Iff.rfl
  let W := ZFSet.sep (fun p ↦ ∃ b ∈ I, ∃ t ∈ Φ, p = ZFSet.pair b t ∧ ∃ F ∈ ran L,
    InList L b d.toZFSet F ∧ (∀ j ∈ t, ∃ x ∈ F, ZFSet.pair j x ∈ Q) ∧
      ∀ j ∈ ZFSet.omega.{u}, ∀ x ∈ F, ZFSet.pair j x ∈ Q → j ∈ t) (ZFSet.prod I Φ)
  have hW : W ∈ M := sep_mem_of_definable (by zfdef [hdef]) (prod_mem hI hΦ)
  have hWm {b t : ZFSet.{u}} (h : ZFSet.pair b t ∈ W) : ∃ F ∈ ran L, InList L b d.toZFSet F ∧
      ∀ x ∈ F, ∃ (x' : Ordinal.{u}) (j : ℕ), x'.toZFSet = x ∧ x' ∈ piece (sys r) c j ∧
        zfNat j ∈ t := by
    obtain ⟨-, b', -, t', -, hp, F, hF, hbF, -, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    refine ⟨F, hF, hbF, fun x hx ↦ ?_⟩
    obtain ⟨x, hxd, rfl⟩ := exists_toZFSet_eq (hbF.2 hx)
    obtain ⟨j, hj⟩ := exists_mem_piece hcov hxd
    exact ⟨x, j, rfl, hj, h _ (zfNat_mem_omega j) _ hx ((hpiece j x).mpr hj)⟩
  have hWe {b F : ZFSet.{u}} (hb : b ∈ I) (hF : InList L b d.toZFSet F) : ∃ t ∈ Φ,
      ZFSet.pair b t ∈ W ∧ ∀ j ∈ t, ∃ x ∈ F, ZFSet.pair j x ∈ Q := by
    let S : Set ZFSet.{u} := {j | j ∈ ZFSet.omega.{u} ∧ ∃ x ∈ F, ZFSet.pair j x ∈ Q}
    have hS : S.Finite := by
      refine ((hLf _ _ hF.1).biUnion (t := fun x ↦ {j | j ∈ ZFSet.omega.{u} ∧
        ZFSet.pair j x ∈ Q}) fun x hx ↦ Set.Subsingleton.finite fun i hi j hj ↦ ?_).subset ?_
      · obtain ⟨x, -, rfl⟩ := exists_toZFSet_eq (hF.2 hx)
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi.1
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj.1
        rw [piece_unique ((hpiece i x).mp hi.2) ((hpiece j x).mp hj.2)]
      · rintro j ⟨hj, x, hx, h⟩
        exact Set.mem_biUnion (show x ∈ {x | x ∈ F} from hx) ⟨hj, h⟩
    obtain ⟨t, ht, htS⟩ := Runs.IsFins.exists_eq (W := ZFSet.omega) (Φ := Φ) (fun _ ↦ hΦm) hS
      fun x hx ↦ hx.1
    exact ⟨t, ht, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, ht⟩, b, hb, t, ht, rfl, F,
      mem_ran.mpr ⟨_, hF.1⟩, hF, fun j hj ↦ ((htS j).mp hj).2,
      fun j hj x hx h ↦ (htS j).mpr ⟨hj, x, hx, h⟩⟩, fun j hj ↦ ((htS j).mp hj).2⟩
  obtain ⟨a, haM, haw, ha⟩ := exists_splits_fins hW hI hIc (ZFSet.mem_insert _ _)
  -- the row
  let y := ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ b ∈ o.toZFSet, p = ZFSet.pair n b ∧
    (b = d.toZFSet ∨ ∃ j ∈ a, n ⊆ j ∧ ZFSet.pair j b ∈ Q)) (ZFSet.prod ZFSet.omega o.toZFSet)
  have hy : y ∈ rows M := hrows.mpr ⟨sep_mem_of_definable (by zfdef) hwκ, ZFSet.sep_subset⟩
  have hrow : rowOf y = splitRow (sys r) c {j | zfNat j ∈ a} d := by
    funext n
    ext x
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, n', -, b, -, hp, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      refine h.imp (fun h ↦ Ordinal.toZFSet_injective h) ?_
      rintro ⟨j, hja, hnj, hx⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (haw hja)
      exact ⟨j, hja, zfNat_subset_iff.mp hnj, (hpiece j x).mp hx⟩
    · intro hx
      have hxo : x.toZFSet ∈ o.toZFSet := by
        rcases hx with rfl | ⟨j, -, -, hj⟩
        · exact hdo
        · exact (hr _ _ _ ((hnb (hcd j)).mp hj.1)).2
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hxo⟩, _, zfNat_mem_omega n, _, hxo, rfl,
        hx.imp (fun h ↦ congrArg _ h) ?_⟩
      rintro ⟨j, hja, hnj, hj⟩
      exact ⟨_, hja, zfNat_subset_iff.mpr hnj, (hpiece j x).mpr hj⟩
  have hyn (n : ℕ) (x : Ordinal.{u}) : ZFSet.pair (zfNat n) x.toZFSet ∈ y ↔
      x ∈ splitRow (sys r) c {j | zfNat j ∈ a} d n := by rw [← hrow]; rfl
  refine ⟨y, hy, (hin hy).mpr (hrow ▸ isStage_splitRow hsys hcov hcd
    fun _ _ h ↦ (hno h).elim), fun b _ hbd hact ↦ ?_⟩
  have hbI : b ∈ I := ZFSet.mem_insert_iff.mpr hbd.symm
  have hSp : Sparse M W b := fun k hk ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨s, hs, hsd, hsm⟩ := exists_code h1 hd.le ((Finset.range k).image c) (by
      simp only [Finset.mem_image]
      rintro p ⟨i, -, rfl⟩
      exact hcd i)
    obtain ⟨F, -, hF, hFs⟩ := hact s hs hsd
    obtain ⟨t, ht, hbt, htF⟩ := hWe hbI hF
    refine ⟨t, ht, hbt, fun j hj hjk ↦ ?_⟩
    obtain ⟨x, hx, hjx⟩ := htF j hj
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp ((hΦm.mp ht).1 hj)
    obtain ⟨x, -, rfl⟩ := exists_toZFSet_eq (hF.2 hx)
    exact hFs _ hx ((covered_iff hsm).mpr ⟨c j, Finset.mem_image_of_mem c
      (Finset.mem_range.mpr (zfNat_mem_iff.mp hjk)), hcd j,
      (hnb (hcd j)).mp ((hpiece j x).mp hjx).1⟩)
  refine ⟨fun n hn ↦ ?_, fun s hs hsd ↦ ?_⟩
  · obtain ⟨t, -, hbt, hta, htn⟩ := (ha b hbI hSp n hn).1
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨F, hFL, hF, h⟩ := hWm hbt
    refine ⟨F, hFL, hF, fun x hx ↦ ?_⟩
    obtain ⟨x, j, rfl, hxj, hj⟩ := h x hx
    exact (hyn n x).mpr (.inr ⟨j, hta hj, not_lt.mp fun h ↦ htn _ hj (zfNat_mem_iff.mpr h), hxj⟩)
  · obtain ⟨s₀, hs₀⟩ := exists_decode (prod_mem h1 hw) hs
    have hs₀d : ∀ p ∈ s₀, p.1 < d := fun p hp ↦ by
      obtain ⟨a, ha, k, -, he⟩ := hsd _ ((hs₀ p.1 p.2).mpr hp)
      exact Ordinal.toZFSet_mem_toZFSet_iff.mp ((ZFSet.pair_inj.mp he).1 ▸ ha)
    -- a bound for the numbers of pieces which meet a given finite union
    obtain ⟨m, hm⟩ : ∃ m : ℕ, ∀ p ∈ s₀, ∀ j, ∀ x ∈ piece (sys r) c j, x ∈ sys r p.1 p.2 →
        j < m := by
      choose! i hi using fun (p : Ordinal.{u} × ℕ) (hp : p.1 < d) ↦ exists_cover hsys hcov hp p.2
      refine ⟨s₀.sup i, fun p hp j x hxj hxp ↦ ?_⟩
      obtain ⟨k, hk, hxk⟩ := hi p (hs₀d p hp) x hxp
      exact (not_lt.mp fun hkj ↦ hxj.2 k hkj hxk).trans_lt (hk.trans_le (Finset.le_sup hp))
    obtain ⟨t, -, hbt, hta⟩ := (ha b hbI hSp _ (zfNat_mem_omega m)).2
    obtain ⟨F, hFL, hF, h⟩ := hWm hbt
    refine ⟨F, hFL, hF, fun x hx ↦ ?_⟩
    obtain ⟨x, j, rfl, hxj, hj⟩ := h x hx
    have hjm : m ≤ j := not_lt.mp fun h ↦ (hta _ hj).1 (zfNat_mem_iff.mpr h)
    refine ⟨fun n hn hxy ↦ ?_, fun hc ↦ ?_⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rcases (hyn n x).mp hxy with rfl | ⟨i, hi, -, hxi⟩
      · exact lt_irrefl _ (((hsys _).le hxj.1).trans_lt (hcd j))
      · exact (hta _ hj).2 (piece_unique hxi hxj ▸ hi)
    · obtain ⟨p, hp, hpd, hxp⟩ := (covered_iff hs₀).mp hc
      exact (hm p hp j x hxj ((hnb hpd).mpr hxp)).not_ge hjm

end TopologyByExample.Forcing.SubOstaszewski
