/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageBorelCompat
public import TopologyByExample.Forcing.CaptureTheta.ReadCode

/-!
# Borel projections, fiber positivity, and `m = 0` Borel choices

Foundational lemmas for constructing Borel-measurable (`Φ`-equipped) maximal
guides on a Case 2 Borel cone `C_l ↾ B` (`notes/forcing/eight-models/guides.md`
lines 40–116 and `extensions.md` lines 175–183):

1. `snocTuple_eq_insert`: `snocTuple n x d = insert (pair (zfNat n) d) x`.
2. `borel_snoc_const`: substituting a fixed constant `d ∈ X` into the last
   coordinate of `A ∈ borel V X (zfNat (n + 1))` yields a Borel set in
   `borel V X (zfNat n)`.
3. `borel_diag_last`: identifying the last coordinate `zfNat n` with an
   earlier coordinate `i ∈ zfNat n` yields a Borel set in `borel V X (zfNat n)`.
4. `Sections.project_one_borel` and `Sections.project_borel`: under
   `CaptureTraces.Sections V X`, projecting out any finite block of trailing
   coordinates from a Borel set yields a Borel set.
5. `borel_distinct_avoids`: `Distinct l y ∧ Avoids l y D₀` and disjointness
   from `x` are Borel conditions on `concatTuple n l x y`.
6. `positive_fiber_borel_of_ext`: given the countable-model witness
   equivalence from Statement 3 (`extensions.md` lines 175–183), positivity
   of `jointFiber B R x` is Borel in `x ∈ tuples V X (zfNat n)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta CaptureBorelStep

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-! ### 1. Basic `snocTuple` and `borel` preimage lemmas -/

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Append a single vertex `d` to an `n`-tuple `x` as `insert (pair (zfNat n) d) x`. -/
def snocTuple (n : ℕ) (x d : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (zfNat n) d) x

/-- `snocTuple n x d` agrees with `concatTuple n 1 x (zfFinSeq 1 fun _ ↦ d)`. -/
theorem snocTuple_eq_concatTuple (hx : X ∈ V) {n : ℕ} {x d : ZFSet.{u}}
    (hxt : x ∈ tuples V X (zfNat n)) (hd : d ∈ X) :
    snocTuple n x d = concatTuple n 1 x (zfFinSeq 1 fun _ ↦ d) := by
  have hxf := (mem_tuples hx (zfNat_mem_omega n)).mp hxt
  have hcf := (mem_tuples hx (zfNat_mem_omega (n + 1))).mp
    (concatTuple_mem_tuples hx hxt
      ((mem_tuples hx (zfNat_mem_omega 1)).mpr (tuple_func fun _ ↦ hd)))
  have hsf : ZFSet.IsFunc (zfNat (n + 1)) X (snocTuple n x d) := by
    refine ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzx
      · exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (Nat.lt_succ_self n), hd⟩
      · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hzx)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi, hy⟩
    · rcases ZFSet.mem_insert_iff.mp ha with rfl | han
      · refine ⟨d, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with h | h
        · exact (ZFSet.pair_inj.mp h).2
        · have hi := (ZFSet.pair_mem_prod.mp (hxf.1 h)).1
          exact (ZFSet.mem_irrefl _ hi).elim
      · obtain ⟨y, hya, huniq⟩ := hxf.2 a han
        refine ⟨y, ZFSet.mem_insert_of_mem _ hya, fun y' hy' ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with h | h
        · have hae : a = zfNat n := (ZFSet.pair_inj.mp h).1
          exact (ZFSet.mem_irrefl _ (hae ▸ han)).elim
        · exact huniq y' h
  refine func_ext hsf hcf fun i hi ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hi
  have happ_c : apply (concatTuple n 1 x (zfFinSeq 1 fun _ ↦ d)) (zfNat s.val) =
      if s.val < n then apply x (zfNat s.val) else d := by
    change apply (zfFinSeq (n + 1) fun t : Fin (n + 1) ↦
      if t.val < n then apply x (zfNat t.val)
      else apply (zfFinSeq 1 fun _ ↦ d) (zfNat (t.val - n))) (zfNat s.val) = _
    rw [tuple_apply (i := s)]
    split_ifs with hlt
    · rfl
    · have : s.val - n = 0 := by omega
      rw [this]; exact tuple_apply (fun _ ↦ d) ⟨0, Nat.zero_lt_one⟩
  rw [happ_c]
  split_ifs with hlt
  · exact apply_eq_of_mem (isFunction_of_isFunc hsf)
      (ZFSet.mem_insert_of_mem _ (pair_apply_mem (isFunction_of_isFunc hxf)
        ((dom_eq_of_isFunc hxf).symm ▸ index_mem ⟨s.val, hlt⟩)))
  · have : s.val = n := by omega
    rw [this]
    exact apply_eq_of_mem (isFunction_of_isFunc hsf) (ZFSet.mem_insert _ _)

/-- `snocTuple n x d ∈ tuples V X (zfNat (n + 1))`. -/
theorem snocTuple_mem_tuples (hx : X ∈ V) {n : ℕ} {x d : ZFSet.{u}}
    (hxt : x ∈ tuples V X (zfNat n)) (hd : d ∈ X) :
    snocTuple n x d ∈ tuples V X (zfNat (n + 1)) := by
  rw [snocTuple_eq_concatTuple hx hxt hd]
  exact concatTuple_mem_tuples hx hxt
    ((mem_tuples hx (zfNat_mem_omega 1)).mpr (tuple_func fun _ ↦ hd))

/-- Applying `snocTuple n x d` at `i ∈ zfNat n` gives `apply x i`. -/
theorem apply_snocTuple_lt (hx : X ∈ V) {n : ℕ} {x d i : ZFSet.{u}}
    (hxt : x ∈ tuples V X (zfNat n)) (hd : d ∈ X) (hi : i ∈ zfNat n) :
    apply (snocTuple n x d) i = apply x i := by
  rw [snocTuple_eq_concatTuple hx hxt hd]
  obtain ⟨j, rfl⟩ := index_cases hi
  change apply (zfFinSeq (n + 1) fun s : Fin (n + 1) ↦
    if s.val < n then apply x (zfNat s.val)
    else apply (zfFinSeq 1 fun _ ↦ d) (zfNat (s.val - n))) (zfNat j.val) = _
  rw [tuple_apply (i := ⟨j.val, by omega⟩)]
  simp [j.isLt]

/-- Applying `snocTuple n x d` at `zfNat n` gives `d`. -/
theorem apply_snocTuple_last (hx : X ∈ V) {n : ℕ} {x d : ZFSet.{u}}
    (hxt : x ∈ tuples V X (zfNat n)) (hd : d ∈ X) :
    apply (snocTuple n x d) (zfNat n) = d := by
  rw [snocTuple_eq_concatTuple hx hxt hd]
  change apply (zfFinSeq (n + 1) fun s : Fin (n + 1) ↦
    if s.val < n then apply x (zfNat s.val)
    else apply (zfFinSeq 1 fun _ ↦ d) (zfNat (s.val - n))) (zfNat n) = d
  rw [tuple_apply (i := ⟨n, Nat.lt_succ_self n⟩)]
  simp only [lt_self_iff_false, ↓reduceIte, Nat.sub_self]
  exact tuple_apply (fun _ ↦ d) ⟨0, Nat.zero_lt_one⟩

/-- `dropLast n (snocTuple n x d) = x`. -/
theorem dropLast_snocTuple (hx : X ∈ V) {n : ℕ} {x d : ZFSet.{u}}
    (hxt : x ∈ tuples V X (zfNat n)) (hd : d ∈ X) :
    dropLast n (snocTuple n x d) = x := by
  rw [snocTuple_eq_concatTuple hx hxt hd]
  exact dropLast_concatTuple hx hxt
    ((mem_tuples hx (zfNat_mem_omega 1)).mpr (tuple_func fun _ ↦ hd))

/-- Preimage of a Borel set under any definable map `tuples V X n → tuples V X m`
whose cylinder preimages are Borel is Borel. -/
theorem borel_preimage_of_cyl (hx : X ∈ V) {n m : ℕ}
    (f : ZFSet.{u} → ZFSet.{u})
    (hfm : ∀ x ∈ tuples V X (zfNat n), f x ∈ tuples V X (zfNat m))
    (hdef : Definable2 V fun y x ↦ x ∈ tuples V X (zfNat n) ∧ y = f x)
    (hcyl : ∀ C ∈ cylinders V X (zfNat m),
      ZFSet.sep (fun x ↦ f x ∈ C) (tuples V X (zfNat n)) ∈ borel V X (zfNat n))
    {A : ZFSet.{u}} (hA : A ∈ borel V X (zfNat m)) :
    ZFSet.sep (fun x ↦ f x ∈ A) (tuples V X (zfNat n)) ∈ borel V X (zfNat n) := by
  have hT_n := tuples_mem _ hx _ (zfNat_mem_V n)
  have hT_m := tuples_mem _ hx _ (zfNat_mem_V m)
  have hBn := borel_mem _ hx _ (zfNat_mem_V n)
  have hcn := borel_closed hx (zfNat_mem_V n)
  have hpre_m : ∀ S ∈ V, ZFSet.sep (fun x ↦ f x ∈ S) (tuples V X (zfNat n)) ∈ V :=
    fun S _ ↦ by
      have hd : Definable1 V fun x ↦ x ∈ tuples V X (zfNat n) ∧
          ∃ y ∈ V, (x ∈ tuples V X (zfNat n) ∧ y = f x) ∧ y ∈ S := by zfdef [hdef]
      have hEq : ZFSet.sep (fun x ↦ f x ∈ S) (tuples V X (zfNat n)) =
          ZFSet.sep (fun x ↦ x ∈ tuples V X (zfNat n) ∧
            ∃ y ∈ V, (x ∈ tuples V X (zfNat n) ∧ y = f x) ∧ y ∈ S) (tuples V X (zfNat n)) :=
        ZFSet.ext fun x ↦ by
          simp only [ZFSet.mem_sep]
          refine and_congr_right fun hx' ↦
            ⟨fun hm ↦ ⟨hx', f x, TransitiveModel.trans hT_m (hfm _ hx'), ⟨hx', rfl⟩, hm⟩,
             fun ⟨_, _, _, ⟨_, hy⟩, hm⟩ ↦ hy ▸ hm⟩
      rw [hEq]; exact sep_mem_of_definable hd hT_n
  have hpre_d : Definable2 V fun P S ↦
      P = ZFSet.sep (fun x ↦ f x ∈ S) (tuples V X (zfNat n)) :=
    CaptureTraces.definable_op₁
      (fun S ↦ ZFSet.sep (fun x ↦ f x ∈ S) (tuples V X (zfNat n))) hpre_m
      (by
        have h : Definable2 V fun x S ↦
            x ∈ tuples V X (zfNat n) ∧ ∃ y ∈ V, (x ∈ tuples V X (zfNat n) ∧ y = f x) ∧ y ∈ S := by
          zfdef [hdef]
        exact h.of_iff fun ρ hρ ↦ by
          dsimp only; rw [ZFSet.mem_sep]
          refine and_congr_right fun hx' ↦
            ⟨fun ⟨_, _, ⟨_, hy⟩, hm⟩ ↦ hy ▸ hm,
             fun hm ↦ ⟨f (ρ 0), TransitiveModel.trans hT_m (hfm _ hx'), ⟨hx', rfl⟩, hm⟩⟩)
  let ℬ := ZFSet.sep (fun S ↦
    ZFSet.sep (fun x ↦ f x ∈ S) (tuples V X (zfNat n)) ∈ borel V X (zfNat n))
    (powersetIn V (tuples V X (zfNat m)))
  have hℬm : ℬ ∈ V := by
    have h : Definable1 V fun S ↦
        ∃ P ∈ V, P = ZFSet.sep (fun x ↦ f x ∈ S) (tuples V X (zfNat n)) ∧
          P ∈ borel V X (zfNat n) := by
      have _ := hBn; zfdef [hpre_d]
    exact sep_mem_of_definable
      (h.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, he, hb⟩ ↦ he ▸ hb, fun hb ↦ ⟨_, hpre_m _ (hρ 0), rfl, hb⟩⟩)
      (powersetIn_mem hT_m)
  have hℬ_sc : SigmaClosed V (tuples V X (zfNat m)) ℬ := by
    refine ⟨fun S hS ↦ ((mem_powersetIn hT_m).mp (ZFSet.mem_sep.mp hS).1).2, ?_, ?_⟩
    · intro S hS
      obtain ⟨hSp, hSb⟩ := ZFSet.mem_sep.mp hS
      obtain ⟨hSm, _⟩ := (mem_powersetIn hT_m).mp hSp
      refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hT_m).mpr
        ⟨sdiff_mem hT_m hSm, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩, ?_⟩
      have hEq : ZFSet.sep (fun x ↦ f x ∈ neg (tuples V X (zfNat m)) S) (tuples V X (zfNat n)) =
          neg (tuples V X (zfNat n)) (ZFSet.sep (fun x ↦ f x ∈ S) (tuples V X (zfNat n))) := by
        ext x; simp only [ZFSet.mem_sep, mem_neg]
        exact ⟨fun ⟨hx', _, hn⟩ ↦ ⟨hx', fun ⟨_, hs⟩ ↦ hn hs⟩,
          fun ⟨hx', hn⟩ ↦ ⟨hx', hfm x hx', fun hs ↦ hn ⟨hx', hs⟩⟩⟩
      rw [hEq]; exact hcn.compl _ hSb
    · intro 𝒞 h𝒞m h𝒞sub h𝒞cnt
      have hsm := sUnion_mem h𝒞m
      have hss : ZFSet.sUnion 𝒞 ⊆ tuples V X (zfNat m) := fun y hy ↦ by
        obtain ⟨S, hS, hyS⟩ := ZFSet.mem_sUnion.mp hy
        exact ((mem_powersetIn hT_m).mp (ZFSet.mem_sep.mp (h𝒞sub hS)).1).2 hyS
      refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hT_m).mpr ⟨hsm, hss⟩, ?_⟩
      let 𝒟 := ZFSet.sep (fun P ↦ ∃ S ∈ 𝒞,
        P = ZFSet.sep (fun x ↦ f x ∈ S) (tuples V X (zfNat n))) (borel V X (zfNat n))
      have h𝒟m : 𝒟 ∈ V := sep_mem_of_definable (by zfdef [hpre_d]) hBn
      let g := ZFSet.pairSep (fun S P ↦
        P = ZFSet.sep (fun x ↦ f x ∈ S) (tuples V X (zfNat n))) 𝒞 𝒟
      have hgm : g ∈ V := pairSep_mem (by zfdef [hpre_d]) h𝒞m h𝒟m
      have hgf : ZFSet.IsFunc 𝒞 𝒟 g := by
        refine ⟨Filling.pairSep_subset, fun S hS ↦ ?_⟩
        have hSb := (ZFSet.mem_sep.mp (h𝒞sub hS)).2
        refine ⟨ZFSet.sep (fun x ↦ f x ∈ S) (tuples V X (zfNat n)),
          Filling.pair_mem_pairSep.mpr ⟨hS, ZFSet.mem_sep.mpr ⟨hSb, S, hS, rfl⟩, rfl⟩,
          fun P hP ↦ (Filling.pair_mem_pairSep.mp hP).2.2⟩
      have h𝒟_cnt : IsCountableIn V 𝒟 := by
        have hran : ran g = 𝒟 := ZFSet.ext fun P ↦ by
          rw [mem_ran]
          constructor
          · rintro ⟨S, hSP⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 hSP)).2
          · intro hP
            obtain ⟨-, S, hS, rfl⟩ := ZFSet.mem_sep.mp hP
            exact ⟨S, Filling.pair_mem_pairSep.mpr ⟨hS, hP, rfl⟩⟩
        rw [← hran]; exact countable_range h𝒞m h𝒞cnt hgm hgf
      have hEq : ZFSet.sep (fun x ↦ f x ∈ ZFSet.sUnion 𝒞) (tuples V X (zfNat n)) =
          ZFSet.sUnion 𝒟 := by
        ext x; simp only [ZFSet.mem_sep, ZFSet.mem_sUnion]
        constructor
        · rintro ⟨hx', S, hS, hfx⟩
          exact ⟨_, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp (h𝒞sub hS)).2, S, hS, rfl⟩,
            ZFSet.mem_sep.mpr ⟨hx', hfx⟩⟩
        · rintro ⟨P, hP, hxP⟩
          obtain ⟨-, S, hS, rfl⟩ := ZFSet.mem_sep.mp hP
          obtain ⟨hx', hfx⟩ := ZFSet.mem_sep.mp hxP
          exact ⟨hx', S, hS, hfx⟩
      rw [hEq]; exact hcn.join 𝒟 h𝒟m ZFSet.sep_subset h𝒟_cnt
  have hsub := borel_le hx (zfNat_mem_V m) hℬm hℬ_sc fun C hC ↦ by
    obtain ⟨hCm, hCs, -⟩ := (mem_cylinders hx (zfNat_mem_V m)).mp hC
    exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hT_m).mpr ⟨hCm, hCs⟩, hcyl C hC⟩
  exact (ZFSet.mem_sep.mp (hsub hA)).2

/-- Helper: `tuples V X (zfNat n) ∈ borel V X (zfNat n)`. -/
theorem tuples_mem_borel' (hx : X ∈ V) (n : ℕ) :
    tuples V X (zfNat n) ∈ borel V X (zfNat n) := by
  have hc := borel_closed hx (zfNat_mem_V n)
  have h0 : (∅ : ZFSet.{u}) ∈ borel V X (zfNat n) := by
    have hEq : ZFSet.sUnion (∅ : ZFSet.{u}) = ∅ := ZFSet.ext fun z ↦ by
      simp
    rw [← hEq]
    exact hc.join ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
  have hEq : neg (tuples V X (zfNat n)) ∅ = tuples V X (zfNat n) := ZFSet.ext fun z ↦ by
    simp [mem_neg]
  rw [← hEq]; exact hc.compl ∅ h0

/-- Helper: `∅ ∈ borel V X (zfNat n)`. -/
theorem empty_mem_borel' (hx : X ∈ V) (n : ℕ) :
    (∅ : ZFSet.{u}) ∈ borel V X (zfNat n) := by
  have hEq : ZFSet.sUnion (∅ : ZFSet.{u}) = ∅ := ZFSet.ext fun z ↦ by
    simp
  rw [← hEq]
  exact (borel_closed hx (zfNat_mem_V n)).join ∅ (empty_mem V) (ZFSet.empty_subset _)
    isCountableIn_empty

/-- Helper: `y = snocTuple n x d` is definable for fixed `d ∈ V`. -/
theorem def_snocTuple_const {d : ZFSet.{u}} (hdm : d ∈ V) (n : ℕ) :
    Definable2 V fun y x ↦ y = snocTuple n x d := by
  have _ : zfNat.{u} n ∈ V := zfNat_mem_V n
  have _ := hdm
  have h : Definable2 V fun y x ↦
      ∀ z ∈ V, z ∈ y ↔ z = ZFSet.pair (zfNat n) d ∨ z ∈ x := by zfdef
  exact h.of_iff fun ρ hρ ↦ by
    have hm := insert_mem (pair_mem (zfNat_mem_V n) hdm) (hρ 1)
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ V
      · rw [hall z hz, snocTuple, ZFSet.mem_insert_iff]
      · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (hz (TransitiveModel.trans hm h1)).elim⟩
    · intro he z _; rw [he, snocTuple, ZFSet.mem_insert_iff]

/-- Substituting a constant `d ∈ X` into the last coordinate preserves Borelness. -/
theorem borel_snoc_const (hx : X ∈ V) {n : ℕ} {d : ZFSet.{u}} (hd : d ∈ X)
    {A : ZFSet.{u}} (hA : A ∈ borel V X (zfNat (n + 1))) :
    ZFSet.sep (fun x ↦ snocTuple n x d ∈ A) (tuples V X (zfNat n)) ∈ borel V X (zfNat n) := by
  have hdm : d ∈ V := TransitiveModel.trans hx hd
  have hT_n := tuples_mem _ hx _ (zfNat_mem_V n)
  have hdef : Definable2 V fun y x ↦ x ∈ tuples V X (zfNat n) ∧ y = snocTuple n x d := by
    have _ := hT_n; zfdef [def_snocTuple_const hdm n]
  refine borel_preimage_of_cyl hx (fun x ↦ snocTuple n x d)
    (fun _ hx' ↦ snocTuple_mem_tuples hx hx' hd) hdef (fun C hC ↦ ?_) hA
  obtain ⟨-, -, i, hi, j, hj, k, hk, hCiff⟩ := (mem_cylinders hx (zfNat_mem_V (n + 1))).mp hC
  have hEq : ZFSet.sep (fun x ↦ snocTuple n x d ∈ C) (tuples V X (zfNat n)) =
      ZFSet.sep (fun x ↦ apply (apply (snocTuple n x d) i) j = k) (tuples V X (zfNat n)) :=
    ZFSet.ext fun x ↦ by
      simp only [ZFSet.mem_sep]
      exact and_congr_right fun hxt ↦ hCiff _ (snocTuple_mem_tuples hx hxt hd)
  rw [hEq]
  by_cases hin : i ∈ zfNat n
  · have hEq' : ZFSet.sep (fun x ↦ apply (apply (snocTuple n x d) i) j = k)
        (tuples V X (zfNat n)) =
        ZFSet.sep (fun x ↦ apply (apply x i) j = k) (tuples V X (zfNat n)) :=
      ZFSet.ext fun x ↦ by
        simp only [ZFSet.mem_sep]
        exact and_congr_right fun hxt ↦ by rw [apply_snocTuple_lt hx hxt hd hin]
    rw [hEq']; exact coordinate hx (zfNat_mem_V n) hin hj hk
  · have hieq : i = zfNat n := by
      obtain ⟨s, rfl⟩ := index_cases hi
      by_cases hlt : s.val < n
      · exact (hin (index_mem ⟨s.val, hlt⟩)).elim
      · exact congrArg zfNat (by omega)
    subst hieq
    by_cases hdk : apply d j = k
    · have hEq' : ZFSet.sep (fun x ↦ apply (apply (snocTuple n x d) (zfNat n)) j = k)
          (tuples V X (zfNat n)) = tuples V X (zfNat n) :=
        ZFSet.ext fun x ↦ by
          simp only [ZFSet.mem_sep, and_iff_left_iff_imp]
          intro hxt; rw [apply_snocTuple_last hx hxt hd]; exact hdk
      rw [hEq']; exact tuples_mem_borel' hx n
    · have hEq' : ZFSet.sep (fun x ↦ apply (apply (snocTuple n x d) (zfNat n)) j = k)
          (tuples V X (zfNat n)) = ∅ :=
        ZFSet.ext fun x ↦ by
          simp only [ZFSet.mem_sep, ZFSet.notMem_empty, iff_false, not_and]
          intro hxt; rw [apply_snocTuple_last hx hxt hd]; exact hdk
      rw [hEq']; exact empty_mem_borel' hx n

/-- Identifying the last coordinate `zfNat n` with `i ∈ zfNat n` preserves Borelness. -/
theorem borel_diag_last (hx : X ∈ V) {n : ℕ} {i : ZFSet.{u}} (hi : i ∈ zfNat n)
    {A : ZFSet.{u}} (hA : A ∈ borel V X (zfNat (n + 1))) :
    ZFSet.sep (fun x ↦ snocTuple n x (apply x i) ∈ A) (tuples V X (zfNat n)) ∈
      borel V X (zfNat n) := by
  have hT_n := tuples_mem _ hx _ (zfNat_mem_V n)
  have him : i ∈ V := TransitiveModel.trans (zfNat_mem_V n) hi
  have hdef : Definable2 V fun y x ↦
      x ∈ tuples V X (zfNat n) ∧ y = snocTuple n x (apply x i) := by
    have _ := hT_n; have _ : zfNat.{u} n ∈ V := zfNat_mem_V n; have _ := him
    have h : Definable2 V fun y x ↦ x ∈ tuples V X (zfNat n) ∧
        ∃ d ∈ V, d = apply x i ∧ ∀ z ∈ V, z ∈ y ↔ z = ZFSet.pair (zfNat n) d ∨ z ∈ x := by
      zfdef [def_app, app_mem]
    exact h.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦ by
      have hdm := app_mem _ (hρ 1) _ him
      have hm := insert_mem (pair_mem (zfNat_mem_V n) hdm) (hρ 1)
      constructor
      · rintro ⟨d, _, rfl, hall⟩
        refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ V
        · rw [hall z hz, snocTuple, ZFSet.mem_insert_iff]
        · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (hz (TransitiveModel.trans hm h1)).elim⟩
      · intro he
        exact ⟨apply (ρ 1) i, hdm, rfl, fun z _ ↦ by rw [he, snocTuple, ZFSet.mem_insert_iff]⟩
  have hfm : ∀ x ∈ tuples V X (zfNat n), snocTuple n x (apply x i) ∈ tuples V X (zfNat (n + 1)) :=
    fun x hxt ↦ snocTuple_mem_tuples hx hxt
      (apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega n)).mp hxt) hi)
  refine borel_preimage_of_cyl hx (fun x ↦ snocTuple n x (apply x i)) hfm hdef (fun C hC ↦ ?_) hA
  obtain ⟨-, -, r, hr, j, hj, k, hk, hCiff⟩ := (mem_cylinders hx (zfNat_mem_V (n + 1))).mp hC
  have hEq : ZFSet.sep (fun x ↦ snocTuple n x (apply x i) ∈ C) (tuples V X (zfNat n)) =
      ZFSet.sep (fun x ↦ apply (apply (snocTuple n x (apply x i)) r) j = k)
        (tuples V X (zfNat n)) :=
    ZFSet.ext fun x ↦ by
      simp only [ZFSet.mem_sep]
      exact and_congr_right fun hxt ↦ hCiff _ (hfm x hxt)
  rw [hEq]
  by_cases hrn : r ∈ zfNat n
  · have hEq' : ZFSet.sep (fun x ↦ apply (apply (snocTuple n x (apply x i)) r) j = k)
        (tuples V X (zfNat n)) =
        ZFSet.sep (fun x ↦ apply (apply x r) j = k) (tuples V X (zfNat n)) :=
      ZFSet.ext fun x ↦ by
        simp only [ZFSet.mem_sep]
        exact and_congr_right fun hxt ↦ by
          rw [apply_snocTuple_lt hx hxt
            (apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega n)).mp hxt) hi) hrn]
    rw [hEq']; exact coordinate hx (zfNat_mem_V n) hrn hj hk
  · have hreq : r = zfNat n := by
      obtain ⟨s, rfl⟩ := index_cases hr
      by_cases hlt : s.val < n
      · exact (hrn (index_mem ⟨s.val, hlt⟩)).elim
      · exact congrArg zfNat (by omega)
    subst hreq
    have hEq' : ZFSet.sep (fun x ↦ apply (apply (snocTuple n x (apply x i)) (zfNat n)) j = k)
        (tuples V X (zfNat n)) =
        ZFSet.sep (fun x ↦ apply (apply x i) j = k) (tuples V X (zfNat n)) :=
      ZFSet.ext fun x ↦ by
        simp only [ZFSet.mem_sep]
        exact and_congr_right fun hxt ↦ by
          rw [apply_snocTuple_last hx hxt
            (apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega n)).mp hxt) hi)]
    rw [hEq']; exact coordinate hx (zfNat_mem_V n) hi hj hk

/-! ### 2. Countable unions and finite projections from `Sections` -/

/-- Helper: binary union of Borel sets is Borel. -/
theorem borel_union' (hx : X ∈ V) {m : ZFSet.{u}} (hm : m ∈ V) {A B : ZFSet.{u}}
    (hA : A ∈ borel V X m) (hB : B ∈ borel V X m) : A ∪ B ∈ borel V X m := by
  have hc := borel_closed hx hm
  have hAm := TransitiveModel.trans (borel_mem _ hx _ hm) hA
  have hBm := TransitiveModel.trans (borel_mem _ hx _ hm) hB
  have h0m : zfNat.{u} 0 ∈ V := zfNat_mem_V 0
  have h1m : zfNat.{u} 1 ∈ V := zfNat_mem_V 1
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ zero_ne_one (zfNat_injective h)
  have hcnt : IsCountableIn V ({A, B} : ZFSet.{u}) := by
    by_cases he : A = B
    · subst he
      refine ⟨{ZFSet.pair A (zfNat 0)}, singleton_mem (pair_mem hAm h0m),
        ⟨fun z hz ↦ by
            rw [ZFSet.mem_singleton.mp hz]
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (.inl rfl), zfNat_mem_omega 0⟩,
          fun a ha ↦ by
            have : a = A := by simpa [ZFSet.mem_pair] using ha
            subst this
            exact ⟨zfNat 0, ZFSet.mem_singleton.mpr rfl, fun y hy ↦
              (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩,
        fun _ _ _ _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).1.trans
          (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).1.symm⟩
    · refine ⟨{ZFSet.pair A (zfNat 0), ZFSet.pair B (zfNat 1)},
        upair_mem (pair_mem hAm h0m) (pair_mem hBm h1m),
        ⟨fun z hz ↦ by
            rcases ZFSet.mem_pair.mp hz with rfl | rfl
            · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (.inl rfl), zfNat_mem_omega 0⟩
            · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (.inr rfl), zfNat_mem_omega 1⟩,
          fun a ha ↦ by
            rcases ZFSet.mem_pair.mp ha with rfl | rfl
            · exact ⟨zfNat 0, ZFSet.mem_pair.mpr (.inl rfl), fun y hy ↦ by
                rcases ZFSet.mem_pair.mp hy with h | h
                · exact (ZFSet.pair_inj.mp h).2
                · exact (he (ZFSet.pair_inj.mp h).1).elim⟩
            · exact ⟨zfNat 1, ZFSet.mem_pair.mpr (.inr rfl), fun y hy ↦ by
                rcases ZFSet.mem_pair.mp hy with h | h
                · exact (he (ZFSet.pair_inj.mp h).1.symm).elim
                · exact (ZFSet.pair_inj.mp h).2⟩⟩,
        fun _ _ _ _ _ _ h1 h2 ↦ by
          rcases ZFSet.mem_pair.mp h1 with h1' | h1' <;> rcases ZFSet.mem_pair.mp h2 with h2' | h2'
          · exact (ZFSet.pair_inj.mp h1').1.trans (ZFSet.pair_inj.mp h2').1.symm
          · exact (h01 ((ZFSet.pair_inj.mp h1').2.symm.trans (ZFSet.pair_inj.mp h2').2)).elim
          · exact (h01 ((ZFSet.pair_inj.mp h2').2.symm.trans (ZFSet.pair_inj.mp h1').2)).elim
          · exact (ZFSet.pair_inj.mp h1').1.trans (ZFSet.pair_inj.mp h2').1.symm⟩
  have hEq : A ∪ B = ZFSet.sUnion ({A, B} : ZFSet.{u}) := ZFSet.ext fun z ↦ by
    simp [ZFSet.mem_union]
  rw [hEq]
  exact hc.join {A, B} (upair_mem hAm hBm)
    (fun S hS ↦ (ZFSet.mem_pair.mp hS).elim (· ▸ hA) (· ▸ hB)) hcnt

/-- Under `Sections V X`, projecting out the last coordinate preserves Borelness. -/
theorem project_one_borel (hx : X ∈ V) (hsec : Sections V X) {n : ℕ}
    {A : ZFSet.{u}} (hA : A ∈ borel V X (zfNat (n + 1))) :
    ZFSet.sep (fun x ↦ ∃ d ∈ X, snocTuple n x d ∈ A) (tuples V X (zfNat n)) ∈
      borel V X (zfNat n) := by
  obtain ⟨D, hDm, hDX, hDc, hHits⟩ := hsec (zfNat n) (zfNat_mem_omega n) A hA
  have hBn := borel_mem _ hx _ (zfNat_mem_V n)
  have hcn := borel_closed hx (zfNat_mem_V n)
  have hT_n := tuples_mem _ hx _ (zfNat_mem_V n)
  have hAm := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V (n + 1))) hA
  have hsnoc_m : ∀ x ∈ V, ∀ d ∈ V, snocTuple n x d ∈ V :=
    fun _ hx' _ hd' ↦ insert_mem (pair_mem (zfNat_mem_V n) hd') hx'
  have hsnoc_d : Definable3 V fun y x d ↦ y = snocTuple n x d := by
    have _ : zfNat.{u} n ∈ V := zfNat_mem_V n
    have h : Definable3 V fun y x d ↦
        ∀ z ∈ V, z ∈ y ↔ z = ZFSet.pair (zfNat n) d ∨ z ∈ x := by zfdef
    exact h.of_iff fun ρ hρ ↦ by
      have hm := insert_mem (pair_mem (zfNat_mem_V n) (hρ 2)) (hρ 1)
      constructor
      · intro hall; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ V
        · rw [hall z hz, snocTuple, ZFSet.mem_insert_iff]
        · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (hz (TransitiveModel.trans hm h1)).elim⟩
      · intro he z _; rw [he, snocTuple, ZFSet.mem_insert_iff]
  have hF_m : ∀ d ∈ V, ZFSet.sep (fun x ↦ snocTuple n x d ∈ A) (tuples V X (zfNat n)) ∈ V :=
    fun _ hd' ↦ sep_mem_of_definable (by zfdef [hsnoc_d, hsnoc_m]) hT_n
  have hF_d : Definable2 V fun S d ↦
      S = ZFSet.sep (fun x ↦ snocTuple n x d ∈ A) (tuples V X (zfNat n)) :=
    CaptureTraces.definable_op₁
      (fun d ↦ ZFSet.sep (fun x ↦ snocTuple n x d ∈ A) (tuples V X (zfNat n))) hF_m
      (by
        have h : Definable2 V fun x d ↦ x ∈ tuples V X (zfNat n) ∧ snocTuple n x d ∈ A := by
          zfdef [hsnoc_d, hsnoc_m]
        exact h.of_iff fun ρ _ ↦ by
          dsimp only; rw [ZFSet.mem_sep])
  let 𝒞₁ := ZFSet.sep (fun S ↦ ∃ d ∈ D,
    S = ZFSet.sep (fun x ↦ snocTuple n x d ∈ A) (tuples V X (zfNat n))) (borel V X (zfNat n))
  have h𝒞₁m : 𝒞₁ ∈ V := sep_mem_of_definable (by zfdef [hF_d]) hBn
  have h𝒞₁_cnt : IsCountableIn V 𝒞₁ := by
    let g := ZFSet.pairSep (fun d S ↦
      S = ZFSet.sep (fun x ↦ snocTuple n x d ∈ A) (tuples V X (zfNat n))) D 𝒞₁
    have hgm : g ∈ V := pairSep_mem (by zfdef [hF_d]) hDm h𝒞₁m
    have hgf : ZFSet.IsFunc D 𝒞₁ g := by
      refine ⟨Filling.pairSep_subset, fun d hd ↦ ?_⟩
      refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hd,
        ZFSet.mem_sep.mpr ⟨borel_snoc_const hx (hDX hd) hA, d, hd, rfl⟩, rfl⟩,
        fun S hS ↦ (Filling.pair_mem_pairSep.mp hS).2.2⟩
    have hran : ran g = 𝒞₁ := ZFSet.ext fun S ↦ by
      rw [mem_ran]
      constructor
      · rintro ⟨d, hdS⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 hdS)).2
      · intro hS
        obtain ⟨-, d, hd, rfl⟩ := ZFSet.mem_sep.mp hS
        exact ⟨d, Filling.pair_mem_pairSep.mpr ⟨hd, hS, rfl⟩⟩
    rw [← hran]; exact countable_range hDm hDc hgm hgf
  have hG_m : ∀ i ∈ V,
      ZFSet.sep (fun x ↦ snocTuple n x (apply x i) ∈ A) (tuples V X (zfNat n)) ∈ V :=
    fun _ _ ↦ sep_mem_of_definable (by zfdef [hsnoc_d, hsnoc_m, def_app, app_mem]) hT_n
  have hG_d : Definable2 V fun S i ↦
      S = ZFSet.sep (fun x ↦ snocTuple n x (apply x i) ∈ A) (tuples V X (zfNat n)) :=
    CaptureTraces.definable_op₁
      (fun i ↦ ZFSet.sep (fun x ↦ snocTuple n x (apply x i) ∈ A) (tuples V X (zfNat n))) hG_m
      (by
        have h : Definable2 V fun x i ↦
            x ∈ tuples V X (zfNat n) ∧ snocTuple n x (apply x i) ∈ A := by
          zfdef [hsnoc_d, hsnoc_m, def_app, app_mem]
        exact h.of_iff fun ρ _ ↦ by
          dsimp only; rw [ZFSet.mem_sep])
  let 𝒞₂ := ZFSet.sep (fun S ↦ ∃ i ∈ zfNat n,
    S = ZFSet.sep (fun x ↦ snocTuple n x (apply x i) ∈ A) (tuples V X (zfNat n)))
    (borel V X (zfNat n))
  have h𝒞₂m : 𝒞₂ ∈ V := by
    have _ : zfNat.{u} n ∈ V := zfNat_mem_V n
    exact sep_mem_of_definable (by zfdef [hG_d]) hBn
  have h𝒞₂_cnt : IsCountableIn V 𝒞₂ := by
    let g := ZFSet.pairSep (fun i S ↦
      S = ZFSet.sep (fun x ↦ snocTuple n x (apply x i) ∈ A) (tuples V X (zfNat n))) (zfNat n) 𝒞₂
    have hgm : g ∈ V := pairSep_mem (by zfdef [hG_d]) (zfNat_mem_V n) h𝒞₂m
    have hgf : ZFSet.IsFunc (zfNat n) 𝒞₂ g := by
      refine ⟨Filling.pairSep_subset, fun i hi ↦ ?_⟩
      refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hi,
        ZFSet.mem_sep.mpr ⟨borel_diag_last hx hi hA, i, hi, rfl⟩, rfl⟩,
        fun S hS ↦ (Filling.pair_mem_pairSep.mp hS).2.2⟩
    have hran : ran g = 𝒞₂ := ZFSet.ext fun S ↦ by
      rw [mem_ran]
      constructor
      · rintro ⟨i, hiS⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 hiS)).2
      · intro hS
        obtain ⟨-, i, hi, rfl⟩ := ZFSet.mem_sep.mp hS
        exact ⟨i, Filling.pair_mem_pairSep.mpr ⟨hi, hS, rfl⟩⟩
    rw [← hran]
    exact countable_range (zfNat_mem_V n)
      (hasInjectionIn_of_subset (zfNat_mem_V n) fun _ hz ↦
        isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hz) hgm hgf
  have hU₁ : ZFSet.sUnion 𝒞₁ ∈ borel V X (zfNat n) :=
    hcn.join 𝒞₁ h𝒞₁m ZFSet.sep_subset h𝒞₁_cnt
  have hU₂ : ZFSet.sUnion 𝒞₂ ∈ borel V X (zfNat n) :=
    hcn.join 𝒞₂ h𝒞₂m ZFSet.sep_subset h𝒞₂_cnt
  have hEq : ZFSet.sep (fun x ↦ ∃ d ∈ X, snocTuple n x d ∈ A) (tuples V X (zfNat n)) =
      ZFSet.sUnion 𝒞₁ ∪ ZFSet.sUnion 𝒞₂ := by
    ext x; simp only [ZFSet.mem_sep, ZFSet.mem_union, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨hxt, d, hdX, hmem⟩
      obtain ⟨u, huA, hsame, hd_or⟩ := hHits (snocTuple n x d) hmem
      have huf := (mem_tuples hx (zfNat_mem_omega (n + 1))).mp
        (borel_sub hx (zfNat_mem_V (n + 1)) hA huA)
      have hueq : u = snocTuple n x (apply u (zfNat n)) := by
        have hsf := (mem_tuples hx (zfNat_mem_omega (n + 1))).mp
          (snocTuple_mem_tuples hx hxt
            (apply_mem_codomain huf (zfNat_mem_iff.mpr (Nat.lt_succ_self n))))
        refine func_ext huf hsf fun j hj ↦ ?_
        by_cases hjn : j ∈ zfNat n
        · rw [apply_snocTuple_lt hx hxt
            (apply_mem_codomain huf (zfNat_mem_iff.mpr (Nat.lt_succ_self n))) hjn,
            ← hsame j hjn, apply_snocTuple_lt hx hxt hdX hjn]
        · obtain ⟨s, rfl⟩ := index_cases hj
          have hsn : s.val = n := by
            by_contra hne
            exact hjn (index_mem ⟨s.val, by omega⟩)
          rw [hsn, apply_snocTuple_last hx hxt
            (apply_mem_codomain huf (zfNat_mem_iff.mpr (Nat.lt_succ_self n)))]
      rw [hueq] at huA
      rcases hd_or with hD | ⟨i, hi, he⟩
      · exact .inl ⟨_, ZFSet.mem_sep.mpr ⟨borel_snoc_const hx (hDX hD) hA, _, hD, rfl⟩,
          ZFSet.mem_sep.mpr ⟨hxt, huA⟩⟩
      · rw [he, apply_snocTuple_lt hx hxt hdX hi] at huA
        exact .inr ⟨_, ZFSet.mem_sep.mpr ⟨borel_diag_last hx hi hA, i, hi, rfl⟩,
          ZFSet.mem_sep.mpr ⟨hxt, huA⟩⟩
    · rintro (⟨S, hS, hxS⟩ | ⟨S, hS, hxS⟩)
      · obtain ⟨-, d, hd, rfl⟩ := ZFSet.mem_sep.mp hS
        obtain ⟨hxt, hmem⟩ := ZFSet.mem_sep.mp hxS
        exact ⟨hxt, d, hDX hd, hmem⟩
      · obtain ⟨-, i, hi, rfl⟩ := ZFSet.mem_sep.mp hS
        obtain ⟨hxt, hmem⟩ := ZFSet.mem_sep.mp hxS
        exact ⟨hxt, apply x i,
          apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega n)).mp hxt) hi, hmem⟩
  rw [hEq]; exact borel_union' hx (zfNat_mem_V n) hU₁ hU₂

/-- Helper: `concatTuple n (k + 1) x (snocTuple k y d) =
snocTuple (n + k) (concatTuple n k x y) d`. -/
private theorem concatTuple_snoc (hx : X ∈ V) {n k : ℕ} {x y d : ZFSet.{u}}
    (hxt : x ∈ tuples V X (zfNat n)) (hyt : y ∈ tuples V X (zfNat k)) (hd : d ∈ X) :
    concatTuple n (k + 1) x (snocTuple k y d) = snocTuple (n + k) (concatTuple n k x y) d := by
  have hcf1 := (mem_tuples hx (zfNat_mem_omega (n + (k + 1)))).mp
    (concatTuple_mem_tuples hx hxt (snocTuple_mem_tuples hx hyt hd))
  have hcf2 := (mem_tuples hx (zfNat_mem_omega (n + k + 1))).mp
    (snocTuple_mem_tuples hx (concatTuple_mem_tuples hx hxt hyt) hd)
  refine func_ext hcf1 hcf2 fun i hi ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hi
  change apply (zfFinSeq (n + (k + 1)) fun t : Fin (n + (k + 1)) ↦
    if t.val < n then apply x (zfNat t.val) else apply (snocTuple k y d) (zfNat (t.val - n)))
    (zfNat s.val) = _
  rw [tuple_apply (i := s)]
  by_cases hlt : s.val < n + k
  · rw [apply_snocTuple_lt hx (concatTuple_mem_tuples hx hxt hyt) hd (index_mem ⟨s.val, hlt⟩)]
    change _ = apply (zfFinSeq (n + k) fun t : Fin (n + k) ↦
      if t.val < n then apply x (zfNat t.val) else apply y (zfNat (t.val - n))) (zfNat s.val)
    rw [tuple_apply (i := ⟨s.val, hlt⟩)]
    split_ifs with h1
    · rfl
    · exact apply_snocTuple_lt hx hyt hd (index_mem ⟨s.val - n, by omega⟩)
  · have hseq : s.val = n + k := by omega
    rw [hseq, apply_snocTuple_last hx (concatTuple_mem_tuples hx hxt hyt) hd]
    have hnot : ¬ (n + k < n) := by omega
    rw [ite_eq_right hnot, Nat.add_sub_cancel_left]
    exact apply_snocTuple_last hx hyt hd

/-- Under `Sections V X`, projecting out any finite block `k` of trailing
coordinates preserves Borelness. -/
theorem project_borel (hx : X ∈ V) (hsec : Sections V X) :
    ∀ (n k : ℕ) {A : ZFSet.{u}}, A ∈ borel V X (zfNat (n + k)) →
      ZFSet.sep (fun x ↦ ∃ y ∈ tuples V X (zfNat k), concatTuple n k x y ∈ A)
        (tuples V X (zfNat n)) ∈ borel V X (zfNat n)
  | n, 0, A, hA => by
    have hEq : ZFSet.sep (fun x ↦ ∃ y ∈ tuples V X (zfNat 0), concatTuple n 0 x y ∈ A)
        (tuples V X (zfNat n)) = A := by
      ext x; simp only [ZFSet.mem_sep]
      constructor
      · rintro ⟨hxt, y, hyt, hmem⟩
        have hcf := (mem_tuples hx (zfNat_mem_omega (n + 0))).mp (concatTuple_mem_tuples hx hxt hyt)
        have hxf := (mem_tuples hx (zfNat_mem_omega n)).mp hxt
        have heq : concatTuple n 0 x y = x := func_ext hcf hxf fun i hi ↦ by
          obtain ⟨s, rfl⟩ := index_cases hi
          change apply (zfFinSeq (n + 0) fun t : Fin (n + 0) ↦
            if t.val < n then apply x (zfNat t.val) else apply y (zfNat (t.val - n)))
            (zfNat s.val) = _
          rw [tuple_apply (i := ⟨s.val, by omega⟩)]; simp
        exact heq ▸ hmem
      · intro hxA
        have hxt : x ∈ tuples V X (zfNat n) := borel_sub hx (zfNat_mem_V (n + 0)) hA hxA
        have h0f : ZFSet.IsFunc (zfNat 0) X ∅ :=
          ⟨ZFSet.empty_subset _, fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
        have h0t : (∅ : ZFSet.{u}) ∈ tuples V X (zfNat 0) :=
          (mem_tuples hx (zfNat_mem_omega 0)).mpr h0f
        have hcf := (mem_tuples hx (zfNat_mem_omega (n + 0))).mp (concatTuple_mem_tuples hx hxt h0t)
        have hxf := (mem_tuples hx (zfNat_mem_omega n)).mp hxt
        have heq : concatTuple n 0 x ∅ = x := func_ext hcf hxf fun i hi ↦ by
          obtain ⟨s, rfl⟩ := index_cases hi
          change apply (zfFinSeq (n + 0) fun t : Fin (n + 0) ↦
            if t.val < n then apply x (zfNat t.val) else apply ∅ (zfNat (t.val - n)))
            (zfNat s.val) = _
          rw [tuple_apply (i := ⟨s.val, by omega⟩)]; simp
        exact ⟨hxt, ∅, h0t, heq.symm ▸ hxA⟩
    rw [hEq]; exact hA
  | n, k + 1, A, hA => by
    have hA' : A ∈ borel V X (zfNat (n + k + 1)) := by simpa [Nat.add_assoc] using hA
    have hp := project_one_borel hx hsec hA'
    have ih := project_borel hx hsec n k hp
    have hEq : ZFSet.sep (fun x ↦ ∃ y ∈ tuples V X (zfNat (k + 1)), concatTuple n (k + 1) x y ∈ A)
        (tuples V X (zfNat n)) =
        ZFSet.sep (fun x ↦ ∃ y ∈ tuples V X (zfNat k), concatTuple n k x y ∈
          ZFSet.sep (fun w ↦ ∃ d ∈ X, snocTuple (n + k) w d ∈ A) (tuples V X (zfNat (n + k))))
          (tuples V X (zfNat n)) := by
      ext x; simp only [ZFSet.mem_sep]
      refine and_congr_right fun hxt ↦ ?_
      constructor
      · rintro ⟨y, hyt, hmem⟩
        have hyf := (mem_tuples hx (zfNat_mem_omega (k + 1))).mp hyt
        let y' := dropLast k y
        let d := apply y (zfNat k)
        have hyt' : y' ∈ tuples V X (zfNat k) :=
          (mem_tuples hx (zfNat_mem_omega k)).mpr (dropLast_func hyf)
        have hdX : d ∈ X := apply_mem_codomain hyf (zfNat_mem_iff.mpr (Nat.lt_succ_self k))
        have hyeq : y = snocTuple k y' d := by
          have hsf := (mem_tuples hx (zfNat_mem_omega (k + 1))).mp
            (snocTuple_mem_tuples hx hyt' hdX)
          refine func_ext hyf hsf fun i hi ↦ ?_
          obtain ⟨s, rfl⟩ := index_cases hi
          by_cases hlt : s.val < k
          · rw [apply_snocTuple_lt hx hyt' hdX (index_mem ⟨s.val, hlt⟩)]
            exact (apply_dropLast hyf (index_mem ⟨s.val, hlt⟩)).symm
          · have hsk : s.val = k := by omega
            rw [hsk, apply_snocTuple_last hx hyt' hdX]
        rw [hyeq, concatTuple_snoc hx hxt hyt' hdX] at hmem
        exact ⟨y', hyt', concatTuple_mem_tuples hx hxt hyt', d, hdX, hmem⟩
      · rintro ⟨y', hyt', -, d, hdX, hmem⟩
        exact ⟨snocTuple k y' d, snocTuple_mem_tuples hx hyt' hdX,
          by rw [concatTuple_snoc hx hxt hyt' hdX]; exact hmem⟩
    rw [hEq]; exact ih

/-! ### 3. Borelness of `positive` fibers from Statement 3 -/

/-- Helper: `t ∈ tuples V X m` with `apply t i ≠ apply t j` is Borel. -/
theorem borel_ne_coords (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {m : ℕ} {i j : ZFSet.{u}} (hi : i ∈ zfNat m) (hj : j ∈ zfNat m) :
    ZFSet.sep (fun t ↦ apply t i ≠ apply t j) (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
  have hc := borel_closed hx (zfNat_mem_V m)
  have hBm := borel_mem _ hx _ (zfNat_mem_V m)
  have hTm := tuples_mem _ hx _ (zfNat_mem_V m)
  have hdef_piece : Definable3 V fun S r k ↦
      S = ZFSet.sep (fun t ↦ apply (apply t i) r = k) (tuples V X (zfNat m)) ∩
        ZFSet.sep (fun t ↦ apply (apply t j) r ≠ k) (tuples V X (zfNat m)) := by
    have _ := hTm; have _ : i ∈ V := TransitiveModel.trans (zfNat_mem_V m) hi
    have _ : j ∈ V := TransitiveModel.trans (zfNat_mem_V m) hj
    have hPm : ∀ r ∈ V, ∀ k ∈ V,
        ZFSet.sep (fun t ↦ apply (apply t i) r = k) (tuples V X (zfNat m)) ∩
          ZFSet.sep (fun t ↦ apply (apply t j) r ≠ k) (tuples V X (zfNat m)) ∈ V :=
      fun _ _ _ _ ↦ inter_mem (sep_mem_of_definable (by zfdef [def_app, app_mem]) hTm)
        (sep_mem_of_definable (by zfdef [def_app, app_mem]) hTm)
    have h : Definable3 V fun S r k ↦ ∀ t ∈ V, t ∈ S ↔
        t ∈ tuples V X (zfNat m) ∧ apply (apply t i) r = k ∧ apply (apply t j) r ≠ k := by
      zfdef [def_app, app_mem]
    exact h.of_iff fun ρ hρ ↦ by
      have hsm := hPm _ (hρ 1) _ (hρ 2)
      constructor
      · intro hall; refine ZFSet.ext fun t ↦ ?_
        by_cases ht : t ∈ V
        · rw [hall t ht]; simp only [ZFSet.mem_inter, ZFSet.mem_sep]; tauto
        · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩
      · intro he t _; rw [he]; simp only [ZFSet.mem_inter, ZFSet.mem_sep]; tauto
  let 𝒞 := ZFSet.sep (fun S ↦ ∃ r ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    S = ZFSet.sep (fun t ↦ apply (apply t i) r = k) (tuples V X (zfNat m)) ∩
      ZFSet.sep (fun t ↦ apply (apply t j) r ≠ k) (tuples V X (zfNat m))) (borel V X (zfNat m))
  have h𝒞m : 𝒞 ∈ V := sep_mem_of_definable (by zfdef [hdef_piece]) hBm
  have hpiece_b : ∀ r ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      ZFSet.sep (fun t ↦ apply (apply t i) r = k) (tuples V X (zfNat m)) ∩
        ZFSet.sep (fun t ↦ apply (apply t j) r ≠ k) (tuples V X (zfNat m)) ∈
        borel V X (zfNat m) := fun r hr k hk ↦ by
    have h1 := coordinate hx (zfNat_mem_V m) hi hr hk
    have h2 := coordinate hx (zfNat_mem_V m) hj hr hk
    have h2c : ZFSet.sep (fun t ↦ apply (apply t j) r ≠ k) (tuples V X (zfNat m)) ∈
        borel V X (zfNat m) := by
      have hEq : ZFSet.sep (fun t ↦ apply (apply t j) r ≠ k) (tuples V X (zfNat m)) =
          neg (tuples V X (zfNat m))
            (ZFSet.sep (fun t ↦ apply (apply t j) r = k) (tuples V X (zfNat m))) := by
        ext t; simp only [ZFSet.mem_sep, mem_neg]; tauto
      rw [hEq]; exact hc.compl _ h2
    exact borel_inter hx (zfNat_mem_V m) h1 h2c
  have h𝒞_cnt : IsCountableIn V 𝒞 := by
    let P := ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}
    have hPm := prod_mem (omega_mem (M := V)) (omega_mem (M := V))
    have hPcnt : IsCountableIn V P := hasInjectionIn_omega_prod_omega
    have hdef_p : Definable2 V fun S p ↦ ∃ r ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
        p = ZFSet.pair r k ∧
        S = ZFSet.sep (fun t ↦ apply (apply t i) r = k) (tuples V X (zfNat m)) ∩
          ZFSet.sep (fun t ↦ apply (apply t j) r ≠ k) (tuples V X (zfNat m)) := by
      zfdef [hdef_piece]
    let g := ZFSet.pairSep (fun p S ↦ ∃ r ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
        p = ZFSet.pair r k ∧
        S = ZFSet.sep (fun t ↦ apply (apply t i) r = k) (tuples V X (zfNat m)) ∩
          ZFSet.sep (fun t ↦ apply (apply t j) r ≠ k) (tuples V X (zfNat m))) P 𝒞
    have hgm : g ∈ V := pairSep_mem (by zfdef [hdef_piece]) hPm h𝒞m
    have hgf : ZFSet.IsFunc P 𝒞 g := by
      refine ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩
      obtain ⟨r, hr, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp
      refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hp,
        ZFSet.mem_sep.mpr ⟨hpiece_b r hr k hk, r, hr, k, hk, rfl⟩, r, hr, k, hk, rfl, rfl⟩,
        fun S hS ↦ ?_⟩
      obtain ⟨r', _, k', _, hpair, hSe⟩ := (Filling.pair_mem_pairSep.mp hS).2.2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      exact hSe
    have hran : ran g = 𝒞 := ZFSet.ext fun S ↦ by
      rw [mem_ran]
      constructor
      · rintro ⟨p, hpS⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 hpS)).2
      · intro hS
        obtain ⟨-, r, hr, k, hk, rfl⟩ := ZFSet.mem_sep.mp hS
        exact ⟨ZFSet.pair r k, Filling.pair_mem_pairSep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hk⟩, hS, r, hr, k, hk, rfl, rfl⟩⟩
    rw [← hran]; exact countable_range hPm hPcnt hgm hgf
  have hEq : ZFSet.sep (fun t ↦ apply t i ≠ apply t j) (tuples V X (zfNat m)) = ZFSet.sUnion 𝒞 := by
    ext t; simp only [ZFSet.mem_sep, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨ht, hne⟩
      have htf := (mem_tuples hx (zfNat_mem_omega m)).mp ht
      have h1f := (mem_omegaFunsIn.mp (hreals (apply_mem_codomain htf hi))).2
      have h2f := (mem_omegaFunsIn.mp (hreals (apply_mem_codomain htf hj))).2
      have hex : ∃ r ∈ ZFSet.omega.{u}, apply (apply t i) r ≠ apply (apply t j) r := by
        by_contra hall; push Not at hall
        exact hne (func_ext h1f h2f hall)
      obtain ⟨r, hr, hner⟩ := hex
      have hk : apply (apply t i) r ∈ ZFSet.omega.{u} := apply_mem_codomain h1f hr
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hpiece_b r hr _ hk, r, hr, _, hk, rfl⟩,
        ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨ht, rfl⟩,
          ZFSet.mem_sep.mpr ⟨ht, fun he ↦ hner he.symm⟩⟩⟩
    · rintro ⟨S, hS, htS⟩
      obtain ⟨-, r, _, k, _, rfl⟩ := ZFSet.mem_sep.mp hS
      obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp htS
      exact ⟨(ZFSet.mem_sep.mp h1).1, fun he ↦ (ZFSet.mem_sep.mp h2).2
        (by rw [← he]; exact (ZFSet.mem_sep.mp h1).2)⟩
  rw [hEq]; exact hc.join 𝒞 h𝒞m ZFSet.sep_subset h𝒞_cnt

/-- Helper: `{ t ∈ tuples V X m | apply t i ≠ d }` is Borel for any `d ∈ X`. -/
theorem borel_ne_const (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {m : ℕ} {i d : ZFSet.{u}} (hi : i ∈ zfNat m) (hd : d ∈ X) :
    ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
  have hc := borel_closed hx (zfNat_mem_V m)
  have hBm := borel_mem _ hx _ (zfNat_mem_V m)
  have hTm := tuples_mem _ hx _ (zfNat_mem_V m)
  have hdm : d ∈ V := TransitiveModel.trans hx hd
  have hdef_piece : Definable2 V fun S r ↦
      S = ZFSet.sep (fun t ↦ apply (apply t i) r ≠ apply d r) (tuples V X (zfNat m)) := by
    have _ := hTm; have _ := hdm; have _ : i ∈ V := TransitiveModel.trans (zfNat_mem_V m) hi
    have hPm : ∀ r ∈ V,
        ZFSet.sep (fun t ↦ apply (apply t i) r ≠ apply d r) (tuples V X (zfNat m)) ∈ V :=
      fun _ _ ↦ sep_mem_of_definable (by zfdef [def_app, app_mem]) hTm
    refine CaptureTraces.definable_op₁ _ hPm ?_
    have h : Definable2 V fun t r ↦
        t ∈ tuples V X (zfNat m) ∧ apply (apply t i) r ≠ apply d r := by
      zfdef [def_app, app_mem]
    exact h.of_iff fun ρ _ ↦ by
      dsimp only; rw [ZFSet.mem_sep]
  have hpiece_b : ∀ r ∈ ZFSet.omega.{u},
      ZFSet.sep (fun t ↦ apply (apply t i) r ≠ apply d r) (tuples V X (zfNat m)) ∈
        borel V X (zfNat m) := fun r hr ↦ by
    have hk : apply d r ∈ ZFSet.omega.{u} :=
      apply_mem_codomain (mem_omegaFunsIn.mp (hreals hd)).2 hr
    have hEq : ZFSet.sep (fun t ↦ apply (apply t i) r ≠ apply d r) (tuples V X (zfNat m)) =
        neg (tuples V X (zfNat m))
          (ZFSet.sep (fun t ↦ apply (apply t i) r = apply d r) (tuples V X (zfNat m))) := by
      ext t; simp only [ZFSet.mem_sep, mem_neg]; tauto
    rw [hEq]; exact hc.compl _ (coordinate hx (zfNat_mem_V m) hi hr hk)
  let 𝒞 := ZFSet.sep (fun S ↦ ∃ r ∈ ZFSet.omega.{u},
    S = ZFSet.sep (fun t ↦ apply (apply t i) r ≠ apply d r) (tuples V X (zfNat m)))
    (borel V X (zfNat m))
  have h𝒞m : 𝒞 ∈ V := sep_mem_of_definable (by zfdef [hdef_piece]) hBm
  have h𝒞_cnt : IsCountableIn V 𝒞 := by
    let g := ZFSet.pairSep (fun r S ↦
      S = ZFSet.sep (fun t ↦ apply (apply t i) r ≠ apply d r) (tuples V X (zfNat m)))
      ZFSet.omega.{u} 𝒞
    have hgm : g ∈ V := pairSep_mem (by zfdef [hdef_piece]) omega_mem h𝒞m
    have hgf : ZFSet.IsFunc ZFSet.omega.{u} 𝒞 g := by
      refine ⟨Filling.pairSep_subset, fun r hr ↦ ?_⟩
      refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hr,
        ZFSet.mem_sep.mpr ⟨hpiece_b r hr, r, hr, rfl⟩, rfl⟩,
        fun S hS ↦ (Filling.pair_mem_pairSep.mp hS).2.2⟩
    have hran : ran g = 𝒞 := ZFSet.ext fun S ↦ by
      rw [mem_ran]
      constructor
      · rintro ⟨r, hrS⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 hrS)).2
      · intro hS
        obtain ⟨-, r, hr, rfl⟩ := ZFSet.mem_sep.mp hS
        exact ⟨r, Filling.pair_mem_pairSep.mpr ⟨hr, hS, rfl⟩⟩
    rw [← hran]
    exact countable_range omega_mem (hasInjectionIn_of_subset omega_mem fun _ hz ↦ hz) hgm hgf
  have hEq : ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m)) = ZFSet.sUnion 𝒞 := by
    ext t; simp only [ZFSet.mem_sep, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨ht, hne⟩
      have htf := (mem_tuples hx (zfNat_mem_omega m)).mp ht
      have h1f := (mem_omegaFunsIn.mp (hreals (apply_mem_codomain htf hi))).2
      have h2f := (mem_omegaFunsIn.mp (hreals hd)).2
      have hex : ∃ r ∈ ZFSet.omega.{u}, apply (apply t i) r ≠ apply d r := by
        by_contra hall; push Not at hall
        exact hne (func_ext h1f h2f hall)
      obtain ⟨r, hr, hner⟩ := hex
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hpiece_b r hr, r, hr, rfl⟩, ZFSet.mem_sep.mpr ⟨ht, hner⟩⟩
    · rintro ⟨S, hS, htS⟩
      obtain ⟨-, r, _, rfl⟩ := ZFSet.mem_sep.mp hS
      obtain ⟨ht, hner⟩ := ZFSet.mem_sep.mp htS
      exact ⟨ht, fun he ↦ hner (by rw [he])⟩
  rw [hEq]; exact hc.join 𝒞 h𝒞m ZFSet.sep_subset h𝒞_cnt

/-- Helper: countable intersection of Borel sets is Borel. -/
theorem borel_sInter' (hx : X ∈ V) {m : ZFSet.{u}} (hm : m ∈ V) {𝒞 : ZFSet.{u}}
    (h𝒞m : 𝒞 ∈ V) (h𝒞sub : 𝒞 ⊆ borel V X m) (h𝒞cnt : IsCountableIn V 𝒞) :
    ZFSet.sep (fun t ↦ ∀ A ∈ 𝒞, t ∈ A) (tuples V X m) ∈ borel V X m := by
  have hc := borel_closed hx hm
  have hBm := borel_mem _ hx _ hm
  have hTm := tuples_mem _ hx _ hm
  have hneg_m : ∀ A ∈ V, neg (tuples V X m) A ∈ V := fun A hA ↦ sdiff_mem hTm hA
  let 𝒟 := ZFSet.sep (fun S ↦ ∃ A ∈ 𝒞, S = neg (tuples V X m) A) (borel V X m)
  have h𝒟m : 𝒟 ∈ V := sep_mem_of_definable (by zfdef [def_neg, hneg_m]) hBm
  have h𝒟cnt : IsCountableIn V 𝒟 := by
    let g := ZFSet.pairSep (fun A S ↦ S = neg (tuples V X m) A) 𝒞 𝒟
    have hgm : g ∈ V := pairSep_mem (by zfdef [def_neg, hneg_m]) h𝒞m h𝒟m
    have hgf : ZFSet.IsFunc 𝒞 𝒟 g := by
      refine ⟨Filling.pairSep_subset, fun A hA ↦ ?_⟩
      refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hA,
        ZFSet.mem_sep.mpr ⟨hc.compl A (h𝒞sub hA), A, hA, rfl⟩, rfl⟩,
        fun S hS ↦ (Filling.pair_mem_pairSep.mp hS).2.2⟩
    have hran : ran g = 𝒟 := ZFSet.ext fun S ↦ by
      rw [mem_ran]
      constructor
      · rintro ⟨A, hAS⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 hAS)).2
      · intro hS
        obtain ⟨-, A, hA, rfl⟩ := ZFSet.mem_sep.mp hS
        exact ⟨A, Filling.pair_mem_pairSep.mpr ⟨hA, hS, rfl⟩⟩
    rw [← hran]; exact countable_range h𝒞m h𝒞cnt hgm hgf
  have hEq : ZFSet.sep (fun t ↦ ∀ A ∈ 𝒞, t ∈ A) (tuples V X m) =
      neg (tuples V X m) (ZFSet.sUnion 𝒟) := by
    ext t; simp only [ZFSet.mem_sep, mem_neg, ZFSet.mem_sUnion]
    refine and_congr_right fun ht ↦ ?_
    constructor
    · intro hall ⟨S, hS, htS⟩
      obtain ⟨-, A, hA, rfl⟩ := ZFSet.mem_sep.mp hS
      exact (mem_neg.mp htS).2 (hall A hA)
    · intro hno A hA
      by_contra hnt
      exact hno ⟨neg (tuples V X m) A, ZFSet.mem_sep.mpr ⟨hc.compl A (h𝒞sub hA), A, hA, rfl⟩,
        mem_neg.mpr ⟨ht, hnt⟩⟩
  rw [hEq]; exact hc.compl _ (hc.join 𝒟 h𝒟m ZFSet.sep_subset h𝒟cnt)

set_option linter.longDeclaration false in
/-- Given Statement 3's countable-model witness equivalence (`extensions.md`
lines 175–183), positivity of `jointFiber B R x` is Borel in `x`. -/
theorem positive_fiber_borel_of_ext (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    (hsec : Sections V X) {n l : ℕ} {B R D₀ : ZFSet.{u}}
    (hD₀m : D₀ ∈ V) (hD₀X : D₀ ⊆ X) (hD₀c : IsCountableIn V D₀)
    (hRm : R ∈ borel V X (zfNat (n + l)))
    (hext : ∀ x ∈ tuples V X (zfNat n),
      Positive V X (zfNat l) (ZFSet.sep (fun z ↦ concatTuple n l x z ∈ R) B) ↔
        ∃ y ∈ tuples V X (zfNat l), Distinct (zfNat l) y ∧
          CaptureVertices.Avoids (zfNat l) y D₀ ∧
          (∀ i ∈ zfNat n, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
          concatTuple n l x y ∈ R) :
    ZFSet.sep (fun x ↦ Positive V X (zfNat l) (ZFSet.sep (fun z ↦ concatTuple n l x z ∈ R) B))
      (tuples V X (zfNat n)) ∈ borel V X (zfNat n) := by
  let m := n + l
  have hBm := borel_mem _ hx _ (zfNat_mem_V m)
  have hTm := tuples_mem _ hx _ (zfNat_mem_V m)
  have hdef_nec : Definable3 V fun S i d ↦
      S = ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m)) := by
    have _ := hTm
    have hPm : ∀ i ∈ V, ∀ d ∈ V,
        ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m)) ∈ V :=
      fun _ _ _ _ ↦ sep_mem_of_definable (by zfdef [def_app, app_mem]) hTm
    have h : Definable3 V fun S i d ↦ ∀ t ∈ V, t ∈ S ↔
        t ∈ tuples V X (zfNat m) ∧ apply t i ≠ d := by zfdef [def_app, app_mem]
    exact h.of_iff fun ρ hρ ↦ by
      have hsm := hPm _ (hρ 1) _ (hρ 2)
      constructor
      · intro hall; refine ZFSet.ext fun t ↦ ?_
        by_cases ht : t ∈ V
        · rw [hall t ht, ZFSet.mem_sep]
        · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩
      · intro he t _; rw [he, ZFSet.mem_sep]
  have hdef_nep : Definable3 V fun S i j ↦
      S = ZFSet.sep (fun t ↦ apply t i ≠ apply t j) (tuples V X (zfNat m)) := by
    have _ := hTm
    have hPm : ∀ i ∈ V, ∀ j ∈ V,
        ZFSet.sep (fun t ↦ apply t i ≠ apply t j) (tuples V X (zfNat m)) ∈ V :=
      fun _ _ _ _ ↦ sep_mem_of_definable (by zfdef [def_app, app_mem]) hTm
    have h : Definable3 V fun S i j ↦ ∀ t ∈ V, t ∈ S ↔
        t ∈ tuples V X (zfNat m) ∧ apply t i ≠ apply t j := by zfdef [def_app, app_mem]
    exact h.of_iff fun ρ hρ ↦ by
      have hsm := hPm _ (hρ 1) _ (hρ 2)
      constructor
      · intro hall; refine ZFSet.ext fun t ↦ ?_
        by_cases ht : t ∈ V
        · rw [hall t ht, ZFSet.mem_sep]
        · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩
      · intro he t _; rw [he, ZFSet.mem_sep]
  -- 1. `Distinct (zfNat l) (dropFirst n l t)`
  let hDistB : ZFSet.{u} := ZFSet.sep (fun t ↦
    ∀ j₁ ∈ Finset.range l, ∀ j₂ ∈ Finset.range l, j₁ ≠ j₂ →
      apply t (zfNat (n + j₁)) ≠ apply t (zfNat (n + j₂))) (tuples V X (zfNat m))
  have hDistB_b : hDistB ∈ borel V X (zfNat m) := by
    have hfin_inter : ∀ (s : Finset (ℕ × ℕ)),
        (∀ p ∈ s, p.1 < l ∧ p.2 < l ∧ p.1 ≠ p.2) →
        ZFSet.sep (fun t ↦ ∀ p ∈ s, apply t (zfNat (n + p.1)) ≠ apply t (zfNat (n + p.2)))
          (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
      intro s
      induction s using Finset.cons_induction with
      | empty =>
        intro _
        have hEq : ZFSet.sep (fun t ↦ ∀ p ∈ (∅ : Finset (ℕ × ℕ)),
            apply t (zfNat (n + p.1)) ≠ apply t (zfNat (n + p.2))) (tuples V X (zfNat m)) =
            tuples V X (zfNat m) := ZFSet.ext fun t ↦ by simp
        rw [hEq]; exact tuples_mem_borel' hx m
      | cons a s ha ih =>
        intro hs
        have h1 := borel_ne_coords hx hreals (m := m)
          (index_mem ⟨n + a.1, by have := (hs a (Finset.mem_cons_self _ _)).1; omega⟩)
          (index_mem ⟨n + a.2, by have := (hs a (Finset.mem_cons_self _ _)).2.1; omega⟩)
        have h2 := ih fun p hp ↦ hs p (Finset.mem_cons_of_mem hp)
        have hEq : ZFSet.sep (fun t ↦ ∀ p ∈ Finset.cons a s ha,
            apply t (zfNat (n + p.1)) ≠ apply t (zfNat (n + p.2))) (tuples V X (zfNat m)) =
            ZFSet.sep (fun t ↦ apply t (zfNat (n + a.1)) ≠ apply t (zfNat (n + a.2)))
              (tuples V X (zfNat m)) ∩
            ZFSet.sep (fun t ↦ ∀ p ∈ s, apply t (zfNat (n + p.1)) ≠ apply t (zfNat (n + p.2)))
              (tuples V X (zfNat m)) := by
          ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter, Finset.mem_cons, forall_eq_or_imp]
          tauto
        rw [hEq]; exact borel_inter hx (zfNat_mem_V m) h1 h2
    let pairs := ((Finset.range l) ×ˢ (Finset.range l)).filter fun p ↦ p.1 ≠ p.2
    have hEq : hDistB = ZFSet.sep (fun t ↦ ∀ p ∈ pairs,
        apply t (zfNat (n + p.1)) ≠ apply t (zfNat (n + p.2))) (tuples V X (zfNat m)) := by
      ext t; simp only [hDistB, pairs, ZFSet.mem_sep, Finset.mem_filter, Finset.mem_product,
        Finset.mem_range, Prod.forall]
      refine and_congr_right fun _ ↦ ⟨fun h a b ⟨⟨ha, hb⟩, hne⟩ ↦ h a ha b hb hne,
        fun h a ha b hb hne ↦ h a b ⟨⟨ha, hb⟩, hne⟩⟩
    rw [hEq]
    exact hfin_inter pairs fun p hp ↦ by
      simp only [pairs, Finset.mem_filter, Finset.mem_product, Finset.mem_range] at hp
      exact ⟨hp.1.1, hp.1.2, hp.2⟩
  -- 2. `∀ i < n, ∀ j < l, apply t i ≠ apply t (n + j)`
  let hCrossB : ZFSet.{u} := ZFSet.sep (fun t ↦
    ∀ i ∈ Finset.range n, ∀ j ∈ Finset.range l,
      apply t (zfNat i) ≠ apply t (zfNat (n + j))) (tuples V X (zfNat m))
  have hCrossB_b : hCrossB ∈ borel V X (zfNat m) := by
    have hfin_inter : ∀ (s : Finset (ℕ × ℕ)),
        (∀ p ∈ s, p.1 < n ∧ p.2 < l) →
        ZFSet.sep (fun t ↦ ∀ p ∈ s, apply t (zfNat p.1) ≠ apply t (zfNat (n + p.2)))
          (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
      intro s
      induction s using Finset.cons_induction with
      | empty =>
        intro _
        have hEq : ZFSet.sep (fun t ↦ ∀ p ∈ (∅ : Finset (ℕ × ℕ)),
            apply t (zfNat p.1) ≠ apply t (zfNat (n + p.2))) (tuples V X (zfNat m)) =
            tuples V X (zfNat m) := ZFSet.ext fun t ↦ by simp
        rw [hEq]; exact tuples_mem_borel' hx m
      | cons a s ha ih =>
        intro hs
        have h1 := borel_ne_coords hx hreals (m := m)
          (index_mem ⟨a.1, by have := (hs a (Finset.mem_cons_self _ _)).1; omega⟩)
          (index_mem ⟨n + a.2, by have := (hs a (Finset.mem_cons_self _ _)).2; omega⟩)
        have h2 := ih fun p hp ↦ hs p (Finset.mem_cons_of_mem hp)
        have hEq : ZFSet.sep (fun t ↦ ∀ p ∈ Finset.cons a s ha,
            apply t (zfNat p.1) ≠ apply t (zfNat (n + p.2))) (tuples V X (zfNat m)) =
            ZFSet.sep (fun t ↦ apply t (zfNat a.1) ≠ apply t (zfNat (n + a.2)))
              (tuples V X (zfNat m)) ∩
            ZFSet.sep (fun t ↦ ∀ p ∈ s, apply t (zfNat p.1) ≠ apply t (zfNat (n + p.2)))
              (tuples V X (zfNat m)) := by
          ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter, Finset.mem_cons, forall_eq_or_imp]
          tauto
        rw [hEq]; exact borel_inter hx (zfNat_mem_V m) h1 h2
    let pairs := (Finset.range n) ×ˢ (Finset.range l)
    have hEq : hCrossB = ZFSet.sep (fun t ↦ ∀ p ∈ pairs,
        apply t (zfNat p.1) ≠ apply t (zfNat (n + p.2))) (tuples V X (zfNat m)) := by
      ext t; simp only [hCrossB, pairs, ZFSet.mem_sep, Finset.mem_product, Finset.mem_range,
        Prod.forall]
      refine and_congr_right fun _ ↦ ⟨fun h a b ⟨ha, hb⟩ ↦ h a ha b hb,
        fun h a ha b hb ↦ h a b ⟨ha, hb⟩⟩
    rw [hEq]
    exact hfin_inter pairs fun p hp ↦ by
      simp only [pairs, Finset.mem_product, Finset.mem_range] at hp; exact hp
  -- 3. `Avoids (zfNat l) (dropFirst n l t) D₀`
  have hAvB_b : ZFSet.sep (fun t ↦ ∀ j ∈ Finset.range l, ∀ d ∈ D₀,
      apply t (zfNat (n + j)) ≠ d) (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
    have hsingle : ∀ j < l, ZFSet.sep (fun t ↦ ∀ d ∈ D₀, apply t (zfNat (n + j)) ≠ d)
        (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := fun j hj ↦ by
      have hjv : zfNat.{u} (n + j) ∈ zfNat m := index_mem ⟨n + j, by omega⟩
      let 𝒞 := ZFSet.sep (fun S ↦ ∃ d ∈ D₀,
        S = ZFSet.sep (fun t ↦ apply t (zfNat (n + j)) ≠ d) (tuples V X (zfNat m)))
        (borel V X (zfNat m))
      have h𝒞m : 𝒞 ∈ V := sep_mem_of_definable (by
        have _ : zfNat.{u} (n + j) ∈ V := zfNat_mem_V (n + j)
        zfdef [hdef_nec]) hBm
      have h𝒞cnt : IsCountableIn V 𝒞 := by
        let g := ZFSet.pairSep (fun d S ↦
          S = ZFSet.sep (fun t ↦ apply t (zfNat (n + j)) ≠ d) (tuples V X (zfNat m))) D₀ 𝒞
        have hgm : g ∈ V := pairSep_mem (by
          have _ : zfNat.{u} (n + j) ∈ V := zfNat_mem_V (n + j)
          zfdef [hdef_nec]) hD₀m h𝒞m
        have hgf : ZFSet.IsFunc D₀ 𝒞 g := by
          refine ⟨Filling.pairSep_subset, fun d hd ↦ ?_⟩
          refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hd,
            ZFSet.mem_sep.mpr ⟨borel_ne_const hx hreals hjv (hD₀X hd), d, hd, rfl⟩, rfl⟩,
            fun S hS ↦ (Filling.pair_mem_pairSep.mp hS).2.2⟩
        have hran : ran g = 𝒞 := ZFSet.ext fun S ↦ by
          rw [mem_ran]
          constructor
          · rintro ⟨d, hdS⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 hdS)).2
          · intro hS
            obtain ⟨-, d, hd, rfl⟩ := ZFSet.mem_sep.mp hS
            exact ⟨d, Filling.pair_mem_pairSep.mpr ⟨hd, hS, rfl⟩⟩
        rw [← hran]; exact countable_range hD₀m hD₀c hgm hgf
      have hEq : ZFSet.sep (fun t ↦ ∀ d ∈ D₀, apply t (zfNat (n + j)) ≠ d)
          (tuples V X (zfNat m)) = ZFSet.sep (fun t ↦ ∀ A ∈ 𝒞, t ∈ A) (tuples V X (zfNat m)) := by
        ext t; simp only [ZFSet.mem_sep]
        refine and_congr_right fun ht ↦ ⟨fun h A hA ↦ ?_, fun h d hd ↦ ?_⟩
        · obtain ⟨-, d, hd, rfl⟩ := ZFSet.mem_sep.mp hA
          exact ZFSet.mem_sep.mpr ⟨ht, h d hd⟩
        · exact (ZFSet.mem_sep.mp (h _ (ZFSet.mem_sep.mpr
            ⟨borel_ne_const hx hreals hjv (hD₀X hd), d, hd, rfl⟩))).2
      rw [hEq]; exact borel_sInter' hx (zfNat_mem_V m) h𝒞m ZFSet.sep_subset h𝒞cnt
    have hfin : ∀ s : Finset ℕ, (∀ j ∈ s, j < l) →
        ZFSet.sep (fun t ↦ ∀ j ∈ s, ∀ d ∈ D₀, apply t (zfNat (n + j)) ≠ d)
          (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
      intro s
      induction s using Finset.cons_induction with
      | empty =>
        intro _
        have hEq : ZFSet.sep (fun t ↦ ∀ j ∈ (∅ : Finset ℕ), ∀ d ∈ D₀,
            apply t (zfNat (n + j)) ≠ d) (tuples V X (zfNat m)) = tuples V X (zfNat m) :=
          ZFSet.ext fun t ↦ by simp
        rw [hEq]; exact tuples_mem_borel' hx m
      | cons a s ha ih =>
        intro hs
        have h1 := hsingle a (hs a (Finset.mem_cons_self _ _))
        have h2 := ih fun j hj ↦ hs j (Finset.mem_cons_of_mem hj)
        have hEq : ZFSet.sep (fun t ↦ ∀ j ∈ Finset.cons a s ha, ∀ d ∈ D₀,
            apply t (zfNat (n + j)) ≠ d) (tuples V X (zfNat m)) =
            ZFSet.sep (fun t ↦ ∀ d ∈ D₀, apply t (zfNat (n + a)) ≠ d) (tuples V X (zfNat m)) ∩
            ZFSet.sep (fun t ↦ ∀ j ∈ s, ∀ d ∈ D₀, apply t (zfNat (n + j)) ≠ d)
              (tuples V X (zfNat m)) := by
          ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter, Finset.mem_cons, forall_eq_or_imp]
          tauto
        rw [hEq]; exact borel_inter hx (zfNat_mem_V m) h1 h2
    exact hfin (Finset.range l) fun j hj ↦ Finset.mem_range.mp hj
  have hAllB : R ∩ (hDistB ∩ (hCrossB ∩
      ZFSet.sep (fun t ↦ ∀ j ∈ Finset.range l, ∀ d ∈ D₀, apply t (zfNat (n + j)) ≠ d)
        (tuples V X (zfNat m)))) ∈ borel V X (zfNat m) :=
    borel_inter hx (zfNat_mem_V m) hRm
      (borel_inter hx (zfNat_mem_V m) hDistB_b
        (borel_inter hx (zfNat_mem_V m) hCrossB_b hAvB_b))
  have hproj := project_borel hx hsec n l hAllB
  have hEq : ZFSet.sep (fun x ↦
        Positive V X (zfNat l) (ZFSet.sep (fun z ↦ concatTuple n l x z ∈ R) B))
      (tuples V X (zfNat n)) =
      ZFSet.sep (fun x ↦ ∃ y ∈ tuples V X (zfNat l), concatTuple n l x y ∈
        R ∩ (hDistB ∩ (hCrossB ∩
          ZFSet.sep (fun t ↦ ∀ j ∈ Finset.range l, ∀ d ∈ D₀, apply t (zfNat (n + j)) ≠ d)
            (tuples V X (zfNat m))))) (tuples V X (zfNat n)) := by
    ext x; simp only [ZFSet.mem_sep]
    refine and_congr_right fun hxt ↦ ?_
    rw [hext x hxt]
    refine exists_congr fun y ↦ and_congr_right fun hyt ↦ ?_
    have hct := concatTuple_mem_tuples hx hxt hyt
    have happ_l : ∀ j < l, apply (concatTuple n l x y) (zfNat (n + j)) = apply y (zfNat j) := by
      intro j hj
      change apply (zfFinSeq (n + l) fun t : Fin (n + l) ↦
        if t.val < n then apply x (zfNat t.val) else apply y (zfNat (t.val - n)))
        (zfNat (n + j)) = _
      rw [tuple_apply (i := ⟨n + j, by omega⟩)]
      simp [show ¬ (n + j < n) by omega]
    have happ_n : ∀ i < n, apply (concatTuple n l x y) (zfNat i) = apply x (zfNat i) := by
      intro i hi
      change apply (zfFinSeq (n + l) fun t : Fin (n + l) ↦
        if t.val < n then apply x (zfNat t.val) else apply y (zfNat (t.val - n))) (zfNat i) = _
      rw [tuple_apply (i := ⟨i, by omega⟩)]
      simp [hi]
    simp only [ZFSet.mem_inter, hDistB, hCrossB, ZFSet.mem_sep, Finset.mem_range]
    constructor
    · rintro ⟨hd, hav, hcr, hmem⟩
      refine ⟨hmem, ⟨hct, fun j₁ hj₁ j₂ hj₂ hne he ↦ ?_⟩,
        ⟨hct, fun i hi j hj he ↦ ?_⟩, ⟨hct, fun j hj d hd' he ↦ ?_⟩⟩
      · rw [happ_l j₁ hj₁, happ_l j₂ hj₂] at he
        exact hne (zfNat_injective (hd _ (index_mem ⟨j₁, hj₁⟩) _ (index_mem ⟨j₂, hj₂⟩) he))
      · rw [happ_n i hi, happ_l j hj] at he
        exact hcr _ (index_mem ⟨i, hi⟩) _ (index_mem ⟨j, hj⟩) he
      · rw [happ_l j hj] at he
        exact hav _ (index_mem ⟨j, hj⟩) (he ▸ hd')
    · rintro ⟨hmem, ⟨-, hd⟩, ⟨-, hcr⟩, ⟨-, hav⟩⟩
      refine ⟨fun i hi j hj he ↦ ?_, fun j hj hd' ↦ ?_, fun i hi j hj he ↦ ?_, hmem⟩
      · obtain ⟨j₁, rfl⟩ := index_cases hi
        obtain ⟨j₂, rfl⟩ := index_cases hj
        by_contra hne
        exact hd j₁.val j₁.isLt j₂.val j₂.isLt (fun h ↦ hne (congrArg zfNat h))
          (by rw [happ_l j₁.val j₁.isLt, happ_l j₂.val j₂.isLt, he])
      · obtain ⟨j₁, rfl⟩ := index_cases hj
        exact hav j₁.val j₁.isLt _ hd' (by rw [happ_l j₁.val j₁.isLt])
      · obtain ⟨i₁, rfl⟩ := index_cases hi
        obtain ⟨j₁, rfl⟩ := index_cases hj
        exact hcr i₁.val i₁.isLt j₁.val j₁.isLt
          (by rw [happ_n i₁.val i₁.isLt, happ_l j₁.val j₁.isLt, he])
  rw [hEq]; exact hproj

end TopologyByExample.Forcing.CaptureWideModels
