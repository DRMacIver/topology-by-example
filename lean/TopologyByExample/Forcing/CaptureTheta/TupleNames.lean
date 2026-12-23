/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.SacksReal
public import TopologyByExample.Forcing.CaptureTheta.TowerStep

/-!
# Reindexed Cantor-tuple names across `belowPoset` and `dropFirst`

For any `P : ForcingPoset M.carrier`, any condition `hB : B ∈ P.P`, any
`P`-name `τ` for an `(l + n)`-tuple of Cantor reals (`tuples M[G] (2^ω) (l+n)`),
we construct an explicit `(belowPoset P hB).P`-name `dropFirstBelowName` whose
evaluation at every `(belowPoset P hB)`-generic `G` equals
`dropFirst l n (val (upwardBelow P G) τ)`.

This avoids any need for a full maximal-principle name constructor and works
directly inside `TupleTower.shift_borel` (Case 2 `C_l ↾ B` shift).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureBorelStep
open CaptureWide CaptureIteration

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {B τ idx jb : ZFSet.{u}} {l n : ℕ}

/-- Uniform requirement expressing that `(idx, x) ∈ τ` and `jb ∈ x`
(i.e. bit `jb` holds of coordinate `idx` of a tuple of Cantor reals `τ`). -/
def coordBitReq : Requirement.{u} where
  test := fun V _ τ idx jb _ ↦
    ∃ x ∈ V, ZFSet.pair idx x ∈ τ ∧ jb ∈ x
  uniform := by uform

/-- Canonical check name using `P.one` as condition. -/
private theorem checkName_one' {a : ZFSet.{u}} (ha : a ∈ M.carrier) :
    Name P (check P.one a) :=
  ⟨check_mem P.one_mem ha, isName_check P.one_mem_P a⟩

/-- The internal set `{ check one z | z ∈ ω × 2 }` belongs to `M.carrier`. -/
theorem checkOmegaTwo_mem (P : ForcingPoset M.carrier) :
    (ZFSet.range fun z : ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2) ↦
      check P.one z.val) ∈ M.carrier := by
  have h1 := P.one_mem
  have h2m : zfNat.{u} 2 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 2)
  have hprod : ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2) ∈ M.carrier := prod_mem omega_mem h2m
  have hd : Definable2 M.carrier fun z y ↦ y = check P.one z := definable2_check h1
  obtain ⟨S, hSm, hS⟩ := replacement_of_definable hd hprod
    fun z hz ↦ ⟨check P.one z, ⟨check_mem h1 (trans hprod hz), rfl⟩, fun _ h ↦ h.2⟩
  have heq : (ZFSet.range fun z : ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2) ↦
      check P.one z.val) = S := by
    ext y; rw [ZFSet.mem_range]
    exact ⟨fun ⟨⟨z, hz⟩, hy⟩ ↦ (hS y).mpr ⟨by rw [← hy]; exact check_mem h1 (trans hprod hz),
        z, hz, hy.symm⟩,
      fun hy ↦ let ⟨_, z, hz, h⟩ := (hS y).mp hy; ⟨⟨z, hz⟩, h.symm⟩⟩
  rw [heq]; exact hSm

/-- A `(belowPoset P hB).P`-name for coordinate `idx` of `val (upwardBelow P G) τ`. -/
def coordBelowName (P : ForcingPoset M.carrier) (hB : B ∈ P.P)
    (τ idx : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep
    (fun σ p ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      σ = check (belowPoset P hB).one (ZFSet.pair j b) ∧
      coordBitReq.Forced M.carrier P.P P.le p τ
        (check P.one idx) (check P.one (ZFSet.pair j b)) (check P.one ∅))
    (ZFSet.range fun z : ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2) ↦
      check (belowPoset P hB).one z.val)
    (belowPoset P hB).P

/-- Membership in `coordBelowName`. -/
theorem mem_coordBelowName (P : ForcingPoset M.carrier) (hB : B ∈ P.P)
    {τ idx z : ZFSet.{u}} :
    z ∈ coordBelowName P hB τ idx ↔
      ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ∃ p ∈ (belowPoset P hB).P,
        coordBitReq.Forced M.carrier P.P P.le p τ
          (check P.one idx) (check P.one (ZFSet.pair j b)) (check P.one ∅) ∧
        z = ZFSet.pair (check (belowPoset P hB).one (ZFSet.pair j b)) p := by
  rw [coordBelowName, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨σ, -, p, hp, rfl, j, hj, b, hb, rfl, hf⟩
    exact ⟨j, hj, b, hb, p, hp, hf, rfl⟩
  · rintro ⟨j, hj, b, hb, p, hp, hf, rfl⟩
    refine ⟨check (belowPoset P hB).one (ZFSet.pair j b), ?_, p, hp, rfl, j, hj, b, hb, rfl, hf⟩
    exact ZFSet.mem_range.mpr ⟨⟨ZFSet.pair j b, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩, rfl⟩

/-- `coordBelowName` belongs to `M.carrier`. -/
theorem coordBelowName_mem (P : ForcingPoset M.carrier) (hB : B ∈ P.P)
    (hτm : τ ∈ M.carrier) (hidx : idx ∈ M.carrier) :
    coordBelowName P hB τ idx ∈ M.carrier := by
  have h1 := (belowPoset P hB).one_mem
  have h1P := P.one_mem
  have hω := omega_mem (M := M.carrier)
  have h2m : zfNat.{u} 2 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 2)
  have hR := checkOmegaTwo_mem (belowPoset P hB)
  have hPm := P.P_mem
  have hlem := P.le_mem
  have hchkB := definable2_check (M := M.carrier) h1
  have hchkP := definable2_check (M := M.carrier) h1P
  have h0m : check P.one ∅ ∈ M.carrier := check_mem h1P (empty_mem M.carrier)
  have hidxm : check P.one idx ∈ M.carrier := check_mem h1P hidx
  have hft : Definable2 M.carrier fun p jb ↦
      coordBitReq.Forced M.carrier P.P P.le p τ
        (check P.one idx) (check P.one jb) (check P.one ∅) := by
    have ht : DefTerm M.carrier (fun ρ ↦ check P.one (ρ 1)) :=
      ⟨fun ρ hρ ↦ check_mem h1P (hρ 1),
        (hchkP.reindex (fun n ↦ Nat.casesOn n 2 (fun _ ↦ 0))).of_iff fun _ _ ↦ Iff.rfl⟩
    exact coordBitReq.forced_term (V := M.carrier)
      (.const hPm) (.const hlem) (.var 0) (.const hτm) (.const hidxm) ht (.const h0m)
  have hdef : Definable2 M.carrier fun σ p ↦
      ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        σ = check (belowPoset P hB).one (ZFSet.pair j b) ∧
        coordBitReq.Forced M.carrier P.P P.le p τ
          (check P.one idx) (check P.one (ZFSet.pair j b)) (check P.one ∅) := by
    zfdef [hchkB, hft]
  exact pairSep_mem hdef hR (belowPoset P hB).P_mem

/-- `coordBelowName` is a valid `(belowPoset P hB).P`-name. -/
theorem coordBelowName_isName (P : ForcingPoset M.carrier) (hB : B ∈ P.P)
    (τ idx : ZFSet.{u}) :
    IsName (belowPoset P hB).P (coordBelowName P hB τ idx) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨j, -, b, -, p, hp, -, rfl⟩ := (mem_coordBelowName P hB).mp hz
  exact ⟨_, p, rfl, hp, isName_check (belowPoset P hB).one_mem_P _⟩

/-- Evaluating `coordBelowName` at a `(belowPoset P hB)`-generic `G` recovers
`apply (val (upwardBelow P G) τ) idx` whenever `val (upwardBelow P G) τ` is a
tuple of Cantor reals containing `idx` in its domain. -/
theorem val_coordBelowName (P : ForcingPoset M.carrier) (hB : B ∈ P.P)
    (hG : IsGeneric (belowPoset P hB) G)
    (hτ : Name P τ) (hidx : idx ∈ zfNat (l + n))
    (hG' : IsGeneric P (upwardBelow P G))
    (hval_t : val (upwardBelow P G) τ ∈
      tuples (M.extend P hG').carrier (cantorRealsIn (M.extend P hG').carrier) (zfNat (l + n))) :
    val G (coordBelowName P hB τ idx) = apply (val (upwardBelow P G) τ) idx := by
  have hidxm : idx ∈ M.carrier := trans (trans omega_mem (zfNat_mem_omega (l + n))) hidx
  have htf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp hval_t
  have hxm : apply (val (upwardBelow P G) τ) idx ∈
      cantorRealsIn (M.extend P hG').carrier := apply_mem_codomain htf hidx
  have hxfunc := (mem_cantorRealsIn.mp hxm).2
  have hsubG : ∀ p ∈ G, p ∈ upwardBelow P G := fun p hp ↦
    let h := (ZFSet.mem_sep.mp (show p ∈ ZFSet.sep (fun x ↦ P.Le x B) P.P from hG.subset hp)).1
    ⟨h, p, hp, P.le_refl _ h⟩
  have hpair_mem : ZFSet.pair idx (apply (val (upwardBelow P G) τ) idx) ∈
      val (upwardBelow P G) τ := graph htf hidx
  ext z
  constructor
  · intro hz
    obtain ⟨σ, p, hσp, hpG, rfl⟩ := Forcing.mem_val.mp hz
    obtain ⟨j, hj, b, hb, p', -, hf, hpair⟩ := (mem_coordBelowName P hB).mp hσp
    obtain ⟨hσeq, hpeq⟩ := ZFSet.pair_inj.mp hpair
    rw [hσeq, val_check hG.one_mem]
    have hjb_m : ZFSet.pair j b ∈ M.carrier :=
      pair_mem (trans omega_mem hj) (trans (trans omega_mem (zfNat_mem_omega 2)) hb)
    have htest := (coordBitReq.truth hτ (checkName_one' hidxm)
      (checkName_one' hjb_m) (checkName_one' (empty_mem M.carrier)) hG').mpr
      ⟨p, hsubG p hpG, hpeq ▸ hf⟩
    rw [val_check hG'.one_mem, val_check hG'.one_mem] at htest
    obtain ⟨x, -, hxτ, hjbx⟩ := htest
    have heq : x = apply (val (upwardBelow P G) τ) idx :=
      (apply_eq_of_mem (isFunction_of_isFunc htf) hxτ).symm
    exact heq ▸ hjbx
  · intro hz
    obtain ⟨j, hj, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hxfunc.1 hz)
    have hjb_m : ZFSet.pair j b ∈ M.carrier :=
      pair_mem (trans omega_mem hj) (trans (trans omega_mem (zfNat_mem_omega 2)) hb)
    have htest : coordBitReq.test (M.extend P hG').carrier (val (upwardBelow P G) τ)
        (val (upwardBelow P G) (check P.one idx))
        (val (upwardBelow P G) (check P.one (ZFSet.pair j b)))
        (val (upwardBelow P G) (check P.one ∅)) := by
      rw [val_check hG'.one_mem, val_check hG'.one_mem]
      exact ⟨apply (val (upwardBelow P G) τ) idx, (mem_cantorRealsIn.mp hxm).1, hpair_mem, hz⟩
    obtain ⟨q, hqG', hfq⟩ := (coordBitReq.truth hτ (checkName_one' hidxm)
      (checkName_one' hjb_m) (checkName_one' (empty_mem M.carrier)) hG').mp htest
    obtain ⟨hqP, p, hpG, hpq⟩ := hqG'
    have hfp : coordBitReq.Forced M.carrier P.P P.le p τ
        (check P.one idx) (check P.one (ZFSet.pair j b)) (check P.one ∅) := by
      have hpP : p ∈ P.P := hpq.mem_left
      exact (coordBitReq.forced_iff hτ (checkName_one' hidxm)
        (checkName_one' hjb_m) (checkName_one' (empty_mem M.carrier)) hpP).mpr
        fun H hH hpH ↦ (coordBitReq.truth hτ (checkName_one' hidxm)
          (checkName_one' hjb_m) (checkName_one' (empty_mem M.carrier)) hH).mpr
          ⟨q, hH.upward hpH hqP hpq, hfq⟩
    exact Forcing.mem_val.mpr ⟨check (belowPoset P hB).one (ZFSet.pair j b), p,
      (mem_coordBelowName P hB).mpr ⟨j, hj, b, hb, p, hG.subset hpG, hfp, rfl⟩,
      hpG, val_check hG.one_mem _⟩

/-- A `(belowPoset P hB).P`-name evaluating to `dropFirst l n (val (upwardBelow P G) τ)`. -/
def dropFirstBelowName (P : ForcingPoset M.carrier) (hB : B ∈ P.P)
    (l n : ℕ) (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun i : Fin n ↦
    ZFSet.pair
      (opairName (belowPoset P hB).one
        (check (belowPoset P hB).one (zfNat i.val))
        (coordBelowName P hB τ (zfNat (l + i.val))))
      (belowPoset P hB).one

/-- `dropFirstBelowName` belongs to `M.carrier`. -/
theorem dropFirstBelowName_mem (P : ForcingPoset M.carrier) (hB : B ∈ P.P)
    (l n : ℕ) (hτm : τ ∈ M.carrier) :
    dropFirstBelowName P hB l n τ ∈ M.carrier := by
  have h1 := (belowPoset P hB).one_mem
  have hfin : ∀ k : ℕ, k ≤ n →
      (ZFSet.range fun i : Fin k ↦
        ZFSet.pair
          (opairName (belowPoset P hB).one
            (check (belowPoset P hB).one (zfNat i.val))
            (coordBelowName P hB τ (zfNat (l + i.val))))
          (belowPoset P hB).one) ∈ M.carrier := by
    intro k hk
    induction k with
    | zero =>
      have hemp : (ZFSet.range fun i : Fin 0 ↦
          ZFSet.pair
            (opairName (belowPoset P hB).one
              (check (belowPoset P hB).one (zfNat i.val))
              (coordBelowName P hB τ (zfNat (l + i.val))))
            (belowPoset P hB).one) = ∅ := by
        ext z; rw [ZFSet.mem_range]
        exact ⟨fun ⟨i, _⟩ ↦ i.elim0, fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      rw [hemp]; exact empty_mem M.carrier
    | succ r ihr =>
      have he_r : ZFSet.pair
          (opairName (belowPoset P hB).one
            (check (belowPoset P hB).one (zfNat r))
            (coordBelowName P hB τ (zfNat (l + r))))
          (belowPoset P hB).one ∈ M.carrier :=
        pair_mem (opairName_mem h1 (check_mem h1 (trans omega_mem (zfNat_mem_omega r)))
          (coordBelowName_mem P hB hτm (trans omega_mem (zfNat_mem_omega (l + r))))) h1
      have heq : (ZFSet.range fun i : Fin (r + 1) ↦
          ZFSet.pair
            (opairName (belowPoset P hB).one
              (check (belowPoset P hB).one (zfNat i.val))
              (coordBelowName P hB τ (zfNat (l + i.val))))
            (belowPoset P hB).one) =
        insert (ZFSet.pair
          (opairName (belowPoset P hB).one
            (check (belowPoset P hB).one (zfNat r))
            (coordBelowName P hB τ (zfNat (l + r))))
          (belowPoset P hB).one)
          (ZFSet.range fun i : Fin r ↦
            ZFSet.pair
              (opairName (belowPoset P hB).one
                (check (belowPoset P hB).one (zfNat i.val))
                (coordBelowName P hB τ (zfNat (l + i.val))))
              (belowPoset P hB).one) := by
        ext z; simp only [ZFSet.mem_range, ZFSet.mem_insert_iff]
        constructor
        · rintro ⟨i, rfl⟩
          by_cases h : i.val = r
          · left; simp [h]
          · right; exact ⟨⟨i.val, by omega⟩, rfl⟩
        · rintro (rfl | ⟨i, rfl⟩)
          · exact ⟨⟨r, Nat.lt_succ_self r⟩, rfl⟩
          · exact ⟨⟨i.val, by omega⟩, rfl⟩
      rw [heq]; exact insert_mem he_r (ihr (by omega))
  exact hfin n (le_refl n)

/-- `dropFirstBelowName` is a valid `(belowPoset P hB).P`-name. -/
theorem dropFirstBelowName_isName (P : ForcingPoset M.carrier) (hB : B ∈ P.P)
    (l n : ℕ) (τ : ZFSet.{u}) :
    IsName (belowPoset P hB).P (dropFirstBelowName P hB l n τ) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hz
  exact ⟨_, (belowPoset P hB).one, rfl, (belowPoset P hB).one_mem_P,
    opairName_isName (belowPoset P hB).one_mem_P
      (isName_check (belowPoset P hB).one_mem_P _)
      (coordBelowName_isName P hB τ _)⟩

/-- Evaluating `dropFirstBelowName` recovers `dropFirst l n (val (upwardBelow P G) τ)`. -/
theorem val_dropFirstBelowName (P : ForcingPoset M.carrier) (hB : B ∈ P.P)
    (hG : IsGeneric (belowPoset P hB) G)
    (hτ : Name P τ) (hG' : IsGeneric P (upwardBelow P G))
    (hval_t : val (upwardBelow P G) τ ∈
      tuples (M.extend P hG').carrier (cantorRealsIn (M.extend P hG').carrier) (zfNat (l + n))) :
    val G (dropFirstBelowName P hB l n τ) = dropFirst l n (val (upwardBelow P G) τ) := by
  have htf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp hval_t
  have hdrop_f : ZFSet.IsFunc (zfNat n) (cantorRealsIn (M.extend P hG').carrier)
      (dropFirst l n (val (upwardBelow P G) τ)) :=
    tuple_func fun i ↦ apply_mem_codomain htf (index_mem (Fin.natAdd l i))
  ext z
  constructor
  · intro hz
    obtain ⟨σ, p, hσp, -, rfl⟩ := Forcing.mem_val.mp hz
    obtain ⟨i, hpair⟩ := ZFSet.mem_range.mp hσp
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hpair
    have hidx_mem : zfNat.{u} (l + i.val) ∈ zfNat (l + n) := index_mem (Fin.natAdd l i)
    rw [val_opairName hG.one_mem, val_check hG.one_mem,
      val_coordBelowName P hB hG hτ hidx_mem hG' hval_t]
    rw [← apply_dropFirst (l := l) (n := n) (p := val (upwardBelow P G) τ) (i := i)]
    exact graph hdrop_f (index_mem i)
  · intro hz
    obtain ⟨a, ha, y, -, rfl⟩ := ZFSet.mem_prod.mp (hdrop_f.1 hz)
    obtain ⟨i, rfl⟩ := index_cases ha
    have hyeq : y = apply (val (upwardBelow P G) τ) (zfNat (l + i.val)) := by
      have h1 := (apply_eq_of_mem (isFunction_of_isFunc hdrop_f) hz).symm
      rwa [apply_dropFirst (l := l) (n := n) (p := val (upwardBelow P G) τ) (i := i)] at h1
    rw [hyeq]
    refine Forcing.mem_val.mpr
      ⟨opairName (belowPoset P hB).one (check (belowPoset P hB).one (zfNat i.val))
          (coordBelowName P hB τ (zfNat (l + i.val))),
        (belowPoset P hB).one, ZFSet.mem_range.mpr ⟨i, rfl⟩, hG.one_mem, ?_⟩
    have hidx_mem : zfNat.{u} (l + i.val) ∈ zfNat (l + n) := index_mem (Fin.natAdd l i)
    rw [val_opairName hG.one_mem, val_check hG.one_mem,
      val_coordBelowName P hB hG hτ hidx_mem hG' hval_t]

end TopologyByExample.Forcing.CaptureTheta
