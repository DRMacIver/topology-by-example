/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FullTower
public import TopologyByExample.Forcing.CaptureTheta.ReadCode
public import TopologyByExample.Forcing.CaptureBorelStep.UniformEval
public import TopologyByExample.Forcing.CaptureTheta.StartTower

/-!
# Unconditional base full tower `FullThetaTower.zero' c`

We construct the unconditional `FullThetaTower M c.X` for any construction
`c : Construction M.carrier` (at cut `0`, where `order n = extraZero c n = J^n`):

1. `rectProd c n k p`: the Borel product `rectSet c n p × c.X^k`, proved Borel
   via `dropLast_preimage_borel` and `rectSet_borel`.
2. `cylProd c n k p idx j b`: intersection of `rectProd` with a `y`-coordinate
   cylinder on `c.X^{n+k}`, with explicit `fiberSlice`.
3. `ForcesAt`, `ForcesCode`, `ForcesRank`: first-order forcing predicates for
   a `J^n`-name of a deterministic Borel code evaluation.
4. `Matches c n k E_name p s B`: pure first-order semantic Borel reading of
   node `s` below `p ∈ J^n` (`B ⊆ rectProd c n k p`, two-way equivalence between
   `ForcesAt` and densely ensuring `fiberSlice c n k B y`).
5. `exists_matches_of_eval`: transfinite induction on the ordinal rank bound `β`
   (using `exists_max_antichain_in_subset`, `extraZero_ccc`, `incompat_rectSet_empty`,
   `fiberSlice_borel`, `resolved`, and `omit_union`).
6. `FullThetaTower.zero' c`: the full tower over `M` for `c.X`, handling `k = 0`
   directly and `k ≥ 1` via `exists_code_of_borel` + `exists_matches_of_eval`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureBorelStep

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {c : Construction M.carrier}
  {n k : ℕ} {p q r s t y A B C E C_name E_name r_name α β γ lbl : ZFSet.{u}}

/-- Helper: distinct Borel-code tag numbers. -/
private theorem tag_ne_01' : zfNat.{u} 0 ≠ zfNat 1 := by
  intro h; have := zfNat_injective h; omega

/-- Helper: distinct Borel-code tag numbers (`0 ≠ (2, _)`). -/
private theorem tag_ne_02' {z : ZFSet.{u}} : zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) z := by
  intro h
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ ZFSet.pair (zfNat 2) z := by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  rw [← h] at hm; simp [zfNat] at hm

/-- Helper: distinct Borel-code tag numbers (`1 ≠ (2, _)`). -/
private theorem tag_ne_12' {z : ZFSet.{u}} : zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) z := by
  intro h
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ ZFSet.pair (zfNat 2) z := by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  rw [← h] at hm
  have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
  exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)

/-! ### Helper: `tuples` over finite arity is absolute across extensions -/

/-- Finite tuples of elements of a ground set `X ∈ M.carrier` are unchanged in
any generic extension `N` containing `M.carrier`. -/
private theorem tuples_eq_of_subset {N : Set ZFSet.{u}} [TransitiveModel N]
    {X : ZFSet.{u}} (hMN : M.carrier ⊆ N) (hX : X ∈ M.carrier) (m : ℕ) :
    tuples N X (zfNat m) = tuples M.carrier X (zfNat m) := by
  have hm := zfNat_mem_omega.{u} m
  ext f
  rw [mem_tuples (hMN hX) hm, mem_tuples hX hm]

/-- Helper: finite sequences built by `zfFinSeq` are always functions. -/
private theorem isFunction_zfFinSeq {m : ℕ} (f : Fin m → ZFSet.{u}) :
    IsFunction (zfFinSeq m f) :=
  ⟨fun z hz ↦ by obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hz; exact ⟨_, _, rfl⟩,
   fun a b₁ b₂ h1 h2 ↦ by
     obtain ⟨i₁, e1⟩ := mem_zfFinSeq_iff.mp h1
     obtain ⟨i₂, e2⟩ := mem_zfFinSeq_iff.mp h2
     obtain ⟨ha1, hb1⟩ := ZFSet.pair_inj.mp e1
     obtain ⟨ha2, hb2⟩ := ZFSet.pair_inj.mp e2
     have hi : i₁ = i₂ := Fin.ext (zfNat_injective (ha1.symm.trans ha2))
     rw [hb1, hb2, hi]⟩

/-- Helper: domain of `zfFinSeq m f` is `zfNat m`. -/
private theorem dom_zfFinSeq {m : ℕ} (f : Fin m → ZFSet.{u}) :
    dom (zfFinSeq m f) = zfNat m := by
  ext a; rw [mem_dom]; constructor
  · rintro ⟨_, h⟩; obtain ⟨i, e⟩ := mem_zfFinSeq_iff.mp h
    rw [(ZFSet.pair_inj.mp e).1]; exact index_mem i
  · intro ha; obtain ⟨i, rfl⟩ := index_cases ha
    exact ⟨f i, mem_zfFinSeq_iff.mpr ⟨i, rfl⟩⟩

/-- Helper: `dropLast n` is definable as a binary relation `u = dropLast n t`. -/
private theorem def_dropLast_eq (n : ℕ) :
    Definable2 M.carrier fun u t ↦ u = dropLast n t := by
  have hn : zfNat.{u} n ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
  have h1 : Definable2 M.carrier fun u t ↦
      ∀ z ∈ M.carrier, z ∈ u ↔
        z ∈ t ∧ ∃ i ∈ zfNat n, ∃ y ∈ M.carrier, (∃ a ∈ M.carrier, ZFSet.pair a y ∈ t) ∧
          z = ZFSet.pair i y := by
    zfdef
  refine h1.of_iff fun ρ hρ ↦ ?_
  have hpair_r {a b : ZFSet.{u}} (hp : ZFSet.pair a b ∈ M.carrier) : b ∈ M.carrier :=
    TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair
      exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  have hpair_l {a b : ZFSet.{u}} (hp : ZFSet.pair a b ∈ M.carrier) : a ∈ M.carrier :=
    TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl)
  have hdm : dropLast n (ρ 1) ∈ M.carrier := by
    have hdef : Definable1 M.carrier fun z ↦
        ∃ i ∈ zfNat n, ∃ y ∈ ran (ρ 1), z = ZFSet.pair i y := by
      have hr := ran_mem (hρ 1); zfdef
    exact sep_mem_of_definable hdef (hρ 1)
  have hmem_res {z : ZFSet.{u}} :
      z ∈ dropLast n (ρ 1) ↔
        z ∈ ρ 1 ∧ ∃ i ∈ zfNat n, ∃ y ∈ M.carrier, (∃ a ∈ M.carrier, ZFSet.pair a y ∈ ρ 1) ∧
          z = ZFSet.pair i y := by
    unfold dropLast restrict
    rw [ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ by
      constructor
      · rintro ⟨i, hi, y, hyr, rfl⟩
        obtain ⟨a, ha⟩ := mem_ran.mp hyr
        have hpm := TransitiveModel.trans (hρ 1) ha
        exact ⟨i, hi, y, hpair_r hpm, ⟨a, hpair_l hpm, ha⟩, rfl⟩
      · rintro ⟨i, hi, y, _, ⟨a, _, ha⟩, rfl⟩
        exact ⟨i, hi, y, mem_ran.mpr ⟨a, ha⟩, rfl⟩
  constructor
  · intro h
    exact ZFSet.ext fun z ↦
      ⟨fun hz ↦ hmem_res.mpr ((h z (TransitiveModel.trans (hρ 0) hz)).mp hz),
       fun hz ↦ (h z (TransitiveModel.trans hdm hz)).mpr (hmem_res.mp hz)⟩
  · intro heq z _; rw [heq]; exact hmem_res

/-- `dropLast n t` belongs to `M.carrier` whenever `t ∈ M.carrier`. -/
private theorem dropLast_mem (n : ℕ) {t : ZFSet.{u}} (ht : t ∈ M.carrier) :
    dropLast n t ∈ M.carrier := by
  have hn : zfNat.{u} n ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
  have hr : ran t ∈ M.carrier := ran_mem ht
  have hdef : Definable1 M.carrier fun z ↦
      ∃ i ∈ zfNat n, ∃ y ∈ ran t, z = ZFSet.pair i y := by zfdef
  unfold dropLast restrict
  exact sep_mem_of_definable hdef ht

/-- Preimage of a ground Borel set on `c.X^n` under `dropLast n` is Borel on `c.X^{n+k}`. -/
private theorem dropLast_preimage_borel (c : Construction M.carrier)
    (hB : B ∈ borel M.carrier c.X (zfNat n)) :
    ZFSet.sep (fun t ↦ dropLast n t ∈ B) (tuples M.carrier c.X (zfNat (n + k))) ∈
      borel M.carrier c.X (zfNat (n + k)) := by
  have hX := c.mem_X
  have hn := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
  have hnk := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (n + k))
  have hTn := tuples_mem _ hX _ hn
  have hTnk := tuples_mem _ hX _ hnk
  have hcl := borel_closed hX hnk
  let pre (A : ZFSet.{u}) :=
    ZFSet.sep (fun t ↦ dropLast n t ∈ A) (tuples M.carrier c.X (zfNat (n + k)))
  have hdl_def : Definable2 M.carrier fun t A ↦ dropLast n t ∈ A := by
    have h1 : Definable2 M.carrier fun t A ↦ ∃ u ∈ M.carrier, u = dropLast n t ∧ u ∈ A := by
      zfdef [def_dropLast_eq n]
    exact h1.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨dropLast n (ρ 0), dropLast_mem n (hρ 0), rfl, h⟩⟩
  have hpre_mem : ∀ A ∈ M.carrier, pre A ∈ M.carrier :=
    fun A hA ↦ sep_mem_of_definable (by zfdef [hdl_def]) hTnk
  have hcyl : ∀ A ∈ cylinders M.carrier c.X (zfNat n),
      pre A ∈ borel M.carrier c.X (zfNat (n + k)) := by
    intro A hA
    obtain ⟨_, -, i, hi, j, hj, b, hb, heq⟩ := (mem_cylinders hX hn).mp hA
    obtain ⟨idx, rfl⟩ := index_cases hi
    have hi' : zfNat.{u} idx.val ∈ zfNat (n + k) := index_mem (Fin.castAdd k idx)
    have hpeq : pre A = ZFSet.sep (fun t ↦ apply (apply t (zfNat idx.val)) j = b)
        (tuples M.carrier c.X (zfNat (n + k))) := by
      ext t
      rw [ZFSet.mem_sep, ZFSet.mem_sep]
      refine and_congr_right fun ht ↦ ?_
      have hdl := dropLast_mem_tuples hX ht
      have htf := (mem_tuples hX (zfNat_mem_omega (n + k))).mp ht
      rw [heq _ hdl, apply_dropLast htf hi]
    rw [hpeq]
    have him : zfNat.{u} idx.val ∈ M.carrier := TransitiveModel.trans hnk hi'
    have hjm : j ∈ M.carrier := TransitiveModel.trans (M := M.carrier) omega_mem hj
    have hbm : b ∈ M.carrier := TransitiveModel.trans (M := M.carrier) omega_mem hb
    have hdef_sep : Definable1 M.carrier fun t ↦
        ∃ z ∈ M.carrier, z = apply t (zfNat idx.val) ∧ apply z j = b := by
      zfdef [def_app (V := M.carrier), app_mem (V := M.carrier)]
    have hAm : ZFSet.sep (fun t ↦ apply (apply t (zfNat idx.val)) j = b)
        (tuples M.carrier c.X (zfNat (n + k))) ∈ M.carrier :=
      sep_mem_of_definable (hdef_sep.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
         fun h ↦ ⟨apply (ρ 0) _, app_mem (ρ 0) (hρ 0) _ him, rfl, h⟩⟩) hTnk
    exact cylinder_borel hX hnk ((mem_cylinders hX hnk).mpr
      ⟨hAm, ZFSet.sep_subset, zfNat idx.val, hi', j, hj, b, hb,
        fun _ ht ↦ ZFSet.mem_sep.trans (and_iff_right ht)⟩)
  let S := ZFSet.sep (fun A ↦ pre A ∈ borel M.carrier c.X (zfNat (n + k)))
    (powersetIn M.carrier (tuples M.carrier c.X (zfNat n)))
  have hBm := borel_mem _ hX _ hnk
  have hSdef : Definable1 M.carrier fun A ↦ pre A ∈ borel M.carrier c.X (zfNat (n + k)) := by
    have h1 : Definable1 M.carrier fun A ↦
        ∃ y₀ ∈ borel M.carrier c.X (zfNat (n + k)),
          ∀ t ∈ M.carrier, t ∈ y₀ ↔ t ∈ tuples M.carrier c.X (zfNat (n + k)) ∧
            dropLast n t ∈ A := by
      zfdef [hdl_def]
    exact h1.of_iff fun ρ hρ ↦ by
      constructor
      · rintro ⟨y₀, hy₀B, hall⟩
        have hy₀M := TransitiveModel.trans hBm hy₀B
        have heq : pre (ρ 0) = y₀ := ZFSet.ext fun t ↦
          ⟨fun ht ↦ (hall t (TransitiveModel.trans hTnk (ZFSet.sep_subset ht))).mpr
              (ZFSet.mem_sep.mp ht),
           fun ht ↦ ZFSet.mem_sep.mpr ((hall t (TransitiveModel.trans hy₀M ht)).mp ht)⟩
        rwa [heq]
      · intro hb; exact ⟨pre (ρ 0), hb, fun _ _ ↦ ZFSet.mem_sep⟩
  have hSm : S ∈ M.carrier := sep_mem_of_definable hSdef (powersetIn_mem hTn)
  have hSclosed : SigmaClosed M.carrier (tuples M.carrier c.X (zfNat n)) S := by
    refine ⟨fun _ hA ↦ ((mem_powersetIn hTn).mp (ZFSet.sep_subset hA)).2, ?_, ?_⟩
    · intro A hA
      have hAB := (ZFSet.mem_sep.mp hA).2
      have hAm := ((mem_powersetIn hTn).mp (ZFSet.sep_subset hA)).1
      refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hTn).mpr
        ⟨neg_mem _ hTn _ hAm, fun _ hz ↦ (mem_neg.mp hz).1⟩, ?_⟩
      have heq : pre (neg (tuples M.carrier c.X (zfNat n)) A) =
          neg (tuples M.carrier c.X (zfNat (n + k))) (pre A) := by
        ext t
        rw [ZFSet.mem_sep, mem_neg, mem_neg, ZFSet.mem_sep]
        exact ⟨fun ⟨ht, _, hnA⟩ ↦ ⟨ht, fun ⟨_, h⟩ ↦ hnA h⟩,
          fun ⟨ht, hno⟩ ↦ ⟨ht, dropLast_mem_tuples hX ht, fun h ↦ hno ⟨ht, h⟩⟩⟩
      rw [heq]; exact hcl.compl _ hAB
    · intro C hCm hCS hCc
      refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hTn).mpr
        ⟨sUnion_mem hCm, fun _ hz ↦ by
          obtain ⟨A, hAC, hzA⟩ := ZFSet.mem_sUnion.mp hz
          exact ((mem_powersetIn hTn).mp (ZFSet.sep_subset (hCS hAC))).2 hzA⟩, ?_⟩
      let F := ZFSet.pairSep (fun A z ↦ z = pre A) C (borel M.carrier c.X (zfNat (n + k)))
      have hFm : F ∈ M.carrier := by
        have hd : Definable2 M.carrier fun A z ↦
            ∀ t ∈ M.carrier, t ∈ z ↔ t ∈ tuples M.carrier c.X (zfNat (n + k)) ∧
              dropLast n t ∈ A := by
          zfdef [hdl_def]
        exact pairSep_mem (hd.of_iff fun ρ hρ ↦ by
          dsimp only
          constructor
          · intro h
            have hpm : pre (ρ 0) ∈ M.carrier := hpre_mem (ρ 0) (hρ 0)
            exact ZFSet.ext fun t ↦
              ⟨fun ht ↦ ZFSet.mem_sep.mpr ((h t (TransitiveModel.trans (hρ 1) ht)).mp ht),
               fun ht ↦ (h t (TransitiveModel.trans hpm ht)).mpr (ZFSet.mem_sep.mp ht)⟩
          · intro heq t _; rw [heq]; exact ZFSet.mem_sep) hCm hBm
      have hFf : ZFSet.IsFunc C (borel M.carrier c.X (zfNat (n + k))) F :=
        ⟨Filling.pairSep_subset, fun A hA ↦
          ⟨pre A, Filling.pair_mem_pairSep.mpr ⟨hA, (ZFSet.mem_sep.mp (hCS hA)).2, rfl⟩,
            fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
      have heq : pre (ZFSet.sUnion C) = ZFSet.sUnion (ran F) := by
        ext t
        rw [ZFSet.mem_sep, ZFSet.mem_sUnion, ZFSet.mem_sUnion]
        constructor
        · rintro ⟨ht, A, hAC, hmem⟩
          exact ⟨pre A, mem_ran.mpr ⟨A, Filling.pair_mem_pairSep.mpr
            ⟨hAC, (ZFSet.mem_sep.mp (hCS hAC)).2, rfl⟩⟩, ZFSet.mem_sep.mpr ⟨ht, hmem⟩⟩
        · rintro ⟨z, hz, htz⟩
          obtain ⟨A, hA⟩ := mem_ran.mp hz
          obtain ⟨hAC, -, rfl⟩ := Filling.pair_mem_pairSep.mp hA
          obtain ⟨ht, hmem⟩ := ZFSet.mem_sep.mp htz
          exact ⟨ht, A, hAC, hmem⟩
      rw [heq]
      exact hcl.join (ran F) (ran_mem hFm)
        (fun z hz ↦ by
          obtain ⟨A, hA⟩ := mem_ran.mp hz
          exact (ZFSet.pair_mem_prod.mp (hFf.1 hA)).2)
        (countable_range hCm hCc hFm hFf)
  have hcyl_S : cylinders M.carrier c.X (zfNat n) ⊆ S := fun A hA ↦
    ZFSet.mem_sep.mpr ⟨(mem_powersetIn hTn).mpr
      ⟨((mem_cylinders hX hn).mp hA).1, ((mem_cylinders hX hn).mp hA).2.1⟩, hcyl A hA⟩
  exact (ZFSet.mem_sep.mp (((mem_generated (V := M.carrier) hTn).mp hB).2.2
    S hSm hSclosed hcyl_S)).2

/-! ### Borel rectangles and cylinders in product coordinates `c.X^{n+k}` -/

/-- The ground product rectangle `rectSet c n p × c.X^k ⊆ c.X^{n+k}`. -/
def rectProd (c : Construction M.carrier) (n k : ℕ) (p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ dropLast n t ∈ rectSet c n p) (tuples M.carrier c.X (zfNat (n + k)))

/-- `rectProd` is Borel on `c.X^{n+k}`. -/
theorem rectProd_borel (c : Construction M.carrier) (hp : p ∈ (extraZero c n).P) :
    rectProd c n k p ∈ borel M.carrier c.X (zfNat (n + k)) :=
  dropLast_preimage_borel c (rectSet_borel c hp)

/-- Membership in `rectProd`. -/
theorem mem_rectProd :
    t ∈ rectProd c n k p ↔
      t ∈ tuples M.carrier c.X (zfNat (n + k)) ∧ On (zfNat n) (dropLast n t) p := by
  rw [rectProd, ZFSet.mem_sep, mem_rectSet]
  exact ⟨fun ⟨ht, _, ho⟩ ↦ ⟨ht, ho⟩,
    fun ⟨ht, ho⟩ ↦ ⟨ht, dropLast_mem_tuples c.mem_X ht, ho⟩⟩

/-- `fiberSlice` of `rectProd` at any `y ∈ c.X^k` is `rectSet c n p`. -/
theorem fiberSlice_rectProd (hym : y ∈ tuples M.carrier c.X (zfNat k)) :
    fiberSlice c n k (rectProd c n k p) y = rectSet c n p := by
  ext x
  rw [mem_fiberSlice, mem_rectProd, mem_rectSet]
  refine and_congr_right fun hx ↦ ?_
  rw [dropLast_concatTuple c.mem_X hx hym]
  exact ⟨And.right, fun h ↦ ⟨concatTuple_mem_tuples c.mem_X hx hym, h⟩⟩

/-- Monotonicity of `rectProd`. -/
theorem rectProd_mono (hle : (extraZero c n).Le q p) :
    rectProd c n k q ⊆ rectProd c n k p := fun _ ht ↦
  let ⟨htT, hon⟩ := mem_rectProd.mp ht
  mem_rectProd.mpr ⟨htT, hon.mono (c.forest.le_iff.mp hle).2.2⟩

/-- Product of `rectSet c n p` with a cylinder `(idx, j, b)` in the `y`-coordinates. -/
def cylProd (c : Construction M.carrier) (n k : ℕ) (p : ZFSet.{u})
    (idx : Fin k) (j b : ZFSet.{u}) : ZFSet.{u} :=
  rectProd c n k p ∩
    ZFSet.sep (fun t ↦ apply (apply t (zfNat (n + idx.val))) j = b)
      (tuples M.carrier c.X (zfNat (n + k)))

/-- `cylProd` is Borel on `c.X^{n+k}`. -/
theorem cylProd_borel (c : Construction M.carrier) (hp : p ∈ (extraZero c n).P)
    (idx : Fin k) {j b : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u}) :
    cylProd c n k p idx j b ∈ borel M.carrier c.X (zfNat (n + k)) := by
  have hX := c.mem_X
  have hnk := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (n + k))
  have hTnk := tuples_mem _ hX _ hnk
  have hi : zfNat.{u} (n + idx.val) ∈ zfNat (n + k) := index_mem (Fin.natAdd n idx)
  have him : zfNat.{u} (n + idx.val) ∈ M.carrier := TransitiveModel.trans hnk hi
  have hjm : j ∈ M.carrier := TransitiveModel.trans (M := M.carrier) omega_mem hj
  have hbm : b ∈ M.carrier := TransitiveModel.trans (M := M.carrier) omega_mem hb
  have hBnk := borel_mem _ hX _ hnk
  have hcm := c.mem_X
  have hdef_sep : Definable1 M.carrier fun t ↦
      ∃ z ∈ M.carrier, z = apply t (zfNat (n + idx.val)) ∧ apply z j = b := by
    zfdef [def_app (V := M.carrier), app_mem (V := M.carrier)]
  have hCm : ZFSet.sep (fun t ↦ apply (apply t (zfNat (n + idx.val))) j = b)
      (tuples M.carrier c.X (zfNat (n + k))) ∈ M.carrier :=
    sep_mem_of_definable (hdef_sep.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
       fun h ↦ ⟨apply (ρ 0) _, app_mem (ρ 0) (hρ 0) _ him, rfl, h⟩⟩) hTnk
  exact borel_inter hX hnk (rectProd_borel c hp)
    (cylinder_borel hX hnk ((mem_cylinders hX hnk).mpr
      ⟨hCm, ZFSet.sep_subset, zfNat (n + idx.val), hi, j, hj, b, hb,
        fun _ ht ↦ ZFSet.mem_sep.trans (and_iff_right ht)⟩))

/-- `fiberSlice` of `cylProd` at `y ∈ c.X^k` is `rectSet c n p` if `y(idx)(j) = b`. -/
theorem fiberSlice_cylProd_pos (hym : y ∈ tuples M.carrier c.X (zfNat k))
    (idx : Fin k) {j b : ZFSet.{u}} (hval : apply (apply y (zfNat idx.val)) j = b) :
    fiberSlice c n k (cylProd c n k p idx j b) y = rectSet c n p := by
  ext x
  rw [mem_fiberSlice, cylProd, ZFSet.mem_inter, mem_rectProd, ZFSet.mem_sep, mem_rectSet]
  refine and_congr_right fun hx ↦ ?_
  have hct := concatTuple_mem_tuples c.mem_X hx hym
  have hval_ct : apply (concatTuple n k x y) (zfNat (n + idx.val)) =
      apply y (zfNat idx.val) := by
    have h := apply_dropFirst (l := n) (n := k) (p := concatTuple n k x y) (i := idx)
    rw [dropFirst_concatTuple c.mem_X hx hym] at h
    exact h.symm
  rw [dropLast_concatTuple c.mem_X hx hym, hval_ct]
  exact ⟨fun h ↦ h.1.2, fun h ↦ ⟨⟨hct, h⟩, hct, hval⟩⟩

/-- `fiberSlice` of `cylProd` at `y ∈ c.X^k` is `∅` if `y(idx)(j) ≠ b`. -/
theorem fiberSlice_cylProd_neg (hym : y ∈ tuples M.carrier c.X (zfNat k))
    (idx : Fin k) {j b : ZFSet.{u}} (hval : apply (apply y (zfNat idx.val)) j ≠ b) :
    fiberSlice c n k (cylProd c n k p idx j b) y = ∅ := by
  ext x
  rw [mem_fiberSlice, cylProd]
  simp only [ZFSet.notMem_empty, iff_false, not_and]
  intro hx h
  have hval_ct : apply (concatTuple n k x y) (zfNat (n + idx.val)) =
      apply y (zfNat idx.val) := by
    have h' := apply_dropFirst (l := n) (n := k) (p := concatTuple n k x y) (i := idx)
    rw [dropFirst_concatTuple c.mem_X hx hym] at h'
    exact h'.symm
  obtain ⟨_, hsep⟩ := ZFSet.mem_inter.mp h
  exact hval (hval_ct ▸ (ZFSet.mem_sep.mp hsep).2)

/-! ### First-order forcing predicates for code evaluation names -/

/-- `p` densely forces `∃ A, (s, A) ∈ val G E_name ∧ y ∈ A`. -/
def ForcesAt (P : ForcingPoset M.carrier) (E_name p s y : ZFSet.{u}) : Prop :=
  ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧
    ∃ A ∈ M.carrier, IsName P.P A ∧
      ForcesMem P r (opairName P.one (check P.one s) A) E_name ∧
      ForcesMem P r (check P.one y) A

/-- `p` forces `(s, lbl) ∈ val G C_name`. -/
def ForcesCode (P : ForcingPoset M.carrier) (C_name p s lbl : ZFSet.{u}) : Prop :=
  ForcesMem P p (opairName P.one (check P.one s) (check P.one lbl)) C_name

/-- `p` forces `(s, γ) ∈ val G r_name`. -/
def ForcesRank (P : ForcingPoset M.carrier) (r_name p s γ : ZFSet.{u}) : Prop :=
  ForcesMem P p (opairName P.one (check P.one s) (check P.one γ)) r_name

/-- Semantic equivalence of `ForcesAt` with truth in all generics containing `p`. -/
private theorem forcesAt_iff_generics {P : ForcingPoset M.carrier}
    (hp : p ∈ P.P) (hEm : E_name ∈ M.carrier) (hEN : IsName P.P E_name)
    (hsm : s ∈ M.carrier) (hym : y ∈ M.carrier) :
    ForcesAt P E_name p s y ↔
      ∀ G, ∀ _ : IsGeneric P G, p ∈ G →
        ∃ A, ZFSet.pair s A ∈ val G E_name ∧ y ∈ A := by
  have hmem_op {A : ZFSet.{u}} (hAm : A ∈ M.carrier) :
      opairName P.one (check P.one s) A ∈ M.carrier :=
    opairName_mem P.one_mem (check_mem P.one_mem hsm) hAm
  have hname_op {A : ZFSet.{u}} (hAN : IsName P.P A) :
      IsName P.P (opairName P.one (check P.one s) A) :=
    isName_opairName P.one_mem_P (isName_check P.one_mem_P s) hAN
  constructor
  · intro hf G hG hpG
    let D := ZFSet.sep (fun r ↦ ∃ A ∈ M.carrier, IsName P.P A ∧
      ForcesMem P r (opairName P.one (check P.one s) A) E_name ∧
      ForcesMem P r (check P.one y) A) P.P
    have hD_def : Definable1 M.carrier fun r ↦
        ∃ A ∈ M.carrier, IsName P.P A ∧
          ForcesMem P r (opairName P.one (check P.one s) A) E_name ∧
          ForcesMem P r (check P.one y) A := by
      have hfm := definable3_forcesMem P
      have hnm := definable1_isName (M := M.carrier) P.P_mem
      have hck := definable2_check (M := M.carrier) P.one_mem
      have hop := definable3_opairName (M := M.carrier) P.one_mem
      have h1 : Definable1 M.carrier fun r ↦
          ∃ A ∈ M.carrier, IsName P.P A ∧
            ∃ cs ∈ M.carrier, cs = check P.one s ∧
            ∃ cy ∈ M.carrier, cy = check P.one y ∧
            ∃ op ∈ M.carrier, op = opairName P.one cs A ∧
            ForcesMem P r op E_name ∧ ForcesMem P r cy A := by
        zfdef [hfm, hnm, hck, hop]
      exact h1.of_iff fun ρ hρ ↦ by
        constructor
        · rintro ⟨A, hAm, hAN, _, _, rfl, _, _, rfl, _, _, rfl, h1, h2⟩
          exact ⟨A, hAm, hAN, h1, h2⟩
        · rintro ⟨A, hAm, hAN, h1, h2⟩
          exact ⟨A, hAm, hAN, check P.one s, check_mem P.one_mem hsm, rfl,
            check P.one y, check_mem P.one_mem hym, rfl,
            opairName P.one (check P.one s) A, hmem_op hAm, rfl, h1, h2⟩
    obtain ⟨r, hrG, hrD, -⟩ := hG.meets_definable_denseBelow hpG hD_def hf
    obtain ⟨A, hAm, hAN, h1, h2⟩ := hrD
    refine ⟨val G A, ?_, ?_⟩
    · have ht := (truth_mem hG (hmem_op hAm) hEm (hname_op hAN) hEN).mpr ⟨r, hrG, h1⟩
      rwa [val_opairName hG.one_mem, val_check hG.one_mem] at ht
    · have ht := (truth_mem hG (check_mem P.one_mem hym) hAm (isName_check P.one_mem_P y) hAN).mpr
        ⟨r, hrG, h2⟩
      rwa [val_check hG.one_mem] at ht
  · intro hall q hq hqp
    obtain ⟨G, hG, hqG⟩ := exists_generic M P hq
    obtain ⟨A₀, hpA, hyA⟩ := hall G hG (hG.upward hqG hp hqp)
    have hEGm : val G E_name ∈ (M.extend P hG).carrier := ⟨E_name, hEm, hEN, rfl⟩
    have hpM : ZFSet.pair s A₀ ∈ (M.extend P hG).carrier :=
      TransitiveModel.trans (M := (M.extend P hG).carrier) hEGm hpA
    have hA₀m : A₀ ∈ (M.extend P hG).carrier := by
      have h1 : ({s, A₀} : ZFSet.{u}) ∈ (M.extend P hG).carrier :=
        TransitiveModel.trans (M := (M.extend P hG).carrier) hpM (by
          unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      exact TransitiveModel.trans (M := (M.extend P hG).carrier) h1
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    obtain ⟨A, hAm, hAN, hval⟩ := hA₀m
    subst hval
    have h1 : val G (opairName P.one (check P.one s) A) ∈ val G E_name := by
      rwa [val_opairName hG.one_mem, val_check hG.one_mem]
    have h2 : val G (check P.one y) ∈ val G A := by
      rwa [val_check hG.one_mem]
    obtain ⟨r₁, hr₁G, hr₁⟩ := (truth_mem hG (hmem_op hAm) hEm (hname_op hAN) hEN).mp h1
    obtain ⟨r₂, hr₂G, hr₂⟩ :=
      (truth_mem hG (check_mem P.one_mem hym) hAm (isName_check P.one_mem_P y) hAN).mp h2
    obtain ⟨r', hr'G, hr'q, hr'1⟩ := hG.directed hqG hr₁G
    obtain ⟨r, hrG, hr', hr2⟩ := hG.directed hr'G hr₂G
    exact ⟨r, hG.subset hrG, hr'.trans hr'q, A, hAm, hAN,
      ForcesMem.mono hr₁ (hr'.trans hr'1), ForcesMem.mono hr₂ hr2⟩

/-- `ForcesAt` is downward monotone. -/
private theorem ForcesAt.mono {P : ForcingPoset M.carrier}
    (h : ForcesAt P E_name p s y) (hle : P.Le q p) : ForcesAt P E_name q s y :=
  fun r hr hrq ↦ h r hr (hrq.trans hle)

/-- `ForcesAt` is dense-below closed. -/
private theorem ForcesAt.of_dense {P : ForcingPoset M.carrier}
    (h : ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧ ForcesAt P E_name r s y) :
    ForcesAt P E_name p s y := by
  intro q hq hqp
  obtain ⟨r, hr, hrq, hf⟩ := h q hq hqp
  obtain ⟨w, hw, hwr, rest⟩ := hf r hr (P.le_refl r hr)
  exact ⟨w, hw, hwr.trans hrq, rest⟩

/-- `ForcesAt` is definable in `(p, s, y)`. -/
private theorem def_forcesAt (P : ForcingPoset M.carrier) (hEm : E_name ∈ M.carrier) :
    Definable3 M.carrier fun p s y ↦ ForcesAt P E_name p s y := by
  have hfm := definable3_forcesMem P
  have hnm := definable1_isName (M := M.carrier) P.P_mem
  have hck := definable2_check (M := M.carrier) P.one_mem
  have hop := definable3_opairName (M := M.carrier) P.one_mem
  have hPm := P.P_mem
  have h1 : Definable3 M.carrier fun p s y ↦
      ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧
        ∃ A ∈ M.carrier, IsName P.P A ∧
          ∃ cs ∈ M.carrier, cs = check P.one s ∧
          ∃ cy ∈ M.carrier, cy = check P.one y ∧
          ∃ op ∈ M.carrier, op = opairName P.one cs A ∧
          ForcesMem P r op E_name ∧ ForcesMem P r cy A := by
    zfdef [CapturePatterns.le_def P, hfm, hnm, hck, hop]
  exact h1.of_iff fun ρ hρ ↦ by
    refine forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦
      exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun A ↦ and_congr_right fun hAm ↦ and_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨_, _, rfl, _, _, rfl, _, _, rfl, h1, h2⟩; exact ⟨h1, h2⟩
    · rintro ⟨h1, h2⟩
      exact ⟨check P.one (ρ 1), check_mem P.one_mem (hρ 1), rfl,
        check P.one (ρ 2), check_mem P.one_mem (hρ 2), rfl,
        opairName P.one (check P.one (ρ 1)) A,
        opairName_mem P.one_mem (check_mem P.one_mem (hρ 1)) hAm, rfl, h1, h2⟩

/-- `ForcesCode` is definable in `(p, s, lbl)`. -/
private theorem def_forcesCode (P : ForcingPoset M.carrier) (hCm : C_name ∈ M.carrier) :
    Definable3 M.carrier fun p s lbl ↦ ForcesCode P C_name p s lbl := by
  have hfm := definable3_forcesMem P
  have hck := definable2_check (M := M.carrier) P.one_mem
  have hop := definable3_opairName (M := M.carrier) P.one_mem
  have h1 : Definable3 M.carrier fun p s lbl ↦
      ∃ cs ∈ M.carrier, cs = check P.one s ∧
      ∃ cl ∈ M.carrier, cl = check P.one lbl ∧
      ∃ op ∈ M.carrier, op = opairName P.one cs cl ∧
      ForcesMem P p op C_name := by
    zfdef [hfm, hck, hop]
  exact h1.of_iff fun ρ hρ ↦ by
    constructor
    · rintro ⟨_, _, rfl, _, _, rfl, _, _, rfl, h⟩; exact h
    · intro h
      exact ⟨check P.one (ρ 1), check_mem P.one_mem (hρ 1), rfl,
        check P.one (ρ 2), check_mem P.one_mem (hρ 2), rfl,
        opairName P.one (check P.one (ρ 1)) (check P.one (ρ 2)),
        opairName_mem P.one_mem (check_mem P.one_mem (hρ 1)) (check_mem P.one_mem (hρ 2)), rfl, h⟩

/-- `ForcesRank` is definable in `(p, s, γ)`. -/
private theorem def_forcesRank (P : ForcingPoset M.carrier) (hrm : r_name ∈ M.carrier) :
    Definable3 M.carrier fun p s γ ↦ ForcesRank P r_name p s γ :=
  def_forcesCode P hrm

/-! ### Semantic Borel reading `Matches` -/

/-- Pure first-order semantic Borel reading of node `s` below `p ∈ extraZero c n`:
`B ∈ borel M c.X (n + k)` lies inside `rectProd c n k p` and matches `ForcesAt`
on every `y ∈ tuples M c.X k` and `r ≤ p`. -/
def Matches (c : Construction M.carrier) (n k : ℕ) (E_name p s B : ZFSet.{u}) : Prop :=
  B ∈ borel M.carrier c.X (zfNat (n + k)) ∧
  B ⊆ rectProd c n k p ∧
  ∀ y ∈ tuples M.carrier c.X (zfNat k), ∀ r ∈ (extraZero c n).P,
    (extraZero c n).Le r p →
    ((ForcesAt (extraZero c n) E_name r s y →
      ∃ r' ∈ (extraZero c n).P, (extraZero c n).Le r' r ∧
        Ensures c (zfNat n) r' (fiberSlice c n k B y)) ∧
     (Ensures c (zfNat n) r (fiberSlice c n k B y) →
      ForcesAt (extraZero c n) E_name r s y))

/-- `Matches` is first-order definable in `(p, s, B)`. -/
theorem def_matches (c : Construction M.carrier) (n k : ℕ) (hEm : E_name ∈ M.carrier) :
    Definable3 M.carrier fun p s B ↦ Matches c n k E_name p s B := by
  have hX := c.mem_X
  have hn : zfNat.{u} n ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
  have hk : zfNat.{u} k ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega k)
  have hnk : zfNat.{u} (n + k) ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (n + k))
  have hTn := tuples_mem _ hX _ hn
  have hTk := tuples_mem _ hX _ hk
  have hBm := borel_mem _ hX _ hnk
  have hPm := (extraZero c n).P_mem
  have hfa := def_forcesAt (extraZero c n) hEm
  have hle := CapturePatterns.le_def (extraZero c n)
  have hens := def_ensures c hn
  have hct_def : Definable3 M.carrier fun t x y ↦ t = concatTuple n k x y := by
    have hfn : Definable1 M.carrier IsFunction :=
      (Delta0Pred.isFunction (TransitiveModel.trans (M := M.carrier))
        (TransitiveModel.nonempty (M := M.carrier)) 0).toDefinable
    have hbuild : ∀ m : ℕ, m ≤ n + k →
        Definable3 M.carrier fun t x y ↦
          ∀ i ∈ zfNat m, ZFSet.pair i (apply (concatTuple n k x y) i) ∈ t := by
      intro m hm
      induction m with
      | zero =>
        exact (Delta0Pred.eq TransitiveModel.nonempty 0 0).toDefinable.of_iff fun _ _ ↦ by
          simp [zfNat]
      | succ m ih =>
        have hmm : zfNat.{u} m ∈ M.carrier :=
          TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega m)
        have hstep : Definable3 M.carrier fun t x y ↦
            if m < n then ZFSet.pair (zfNat m) (apply x (zfNat m)) ∈ t
            else ZFSet.pair (zfNat m) (apply y (zfNat (m - n))) ∈ t := by
          split_ifs with hlt
          · have h1 : Definable3 M.carrier fun t x _ ↦
                ∃ v ∈ M.carrier, v = apply x (zfNat m) ∧ ZFSet.pair (zfNat m) v ∈ t := by
              zfdef [def_app (V := M.carrier), app_mem (V := M.carrier)]
            exact h1.of_iff fun ρ hρ ↦
              ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
               fun h ↦ ⟨apply (ρ 1) (zfNat m), app_mem (ρ 1) (hρ 1) _ hmm, rfl, h⟩⟩
          · have hmn : zfNat.{u} (m - n) ∈ M.carrier :=
              TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (m - n))
            have h1 : Definable3 M.carrier fun t _ y ↦
                ∃ v ∈ M.carrier, v = apply y (zfNat (m - n)) ∧ ZFSet.pair (zfNat m) v ∈ t := by
              zfdef [def_app (V := M.carrier), app_mem (V := M.carrier)]
            exact h1.of_iff fun ρ hρ ↦
              ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
               fun h ↦ ⟨apply (ρ 2) (zfNat (m - n)), app_mem (ρ 2) (hρ 2) _ hmn, rfl, h⟩⟩
        have heq_m : ∀ x y, apply (concatTuple n k x y) (zfNat m) =
            if m < n then apply x (zfNat m) else apply y (zfNat (m - n)) := fun x y ↦ by
          change apply (zfFinSeq (n + k) fun i : Fin (n + k) ↦
            if i.val < n then apply x (zfNat i.val) else apply y (zfNat (i.val - n)))
            (zfNat m) = _
          exact tuple_apply (f := fun i : Fin (n + k) ↦
            if i.val < n then apply x (zfNat i.val) else apply y (zfNat (i.val - n))) ⟨m, hm⟩
        exact ((ih (Nat.le_of_succ_le hm)).and hstep).of_iff fun ρ _ ↦ by
          simp only [zfNat, ZFSet.mem_insert_iff]
          constructor
          · rintro ⟨h1, h2⟩ i (rfl | hi)
            · rw [heq_m]; split_ifs with hlt <;> simpa [hlt] using h2
            · exact h1 i hi
          · intro h
            refine ⟨fun i hi ↦ h i (.inr hi), ?_⟩
            have hm' := h (zfNat m) (.inl rfl)
            rw [heq_m] at hm'
            split_ifs with hlt <;> simpa [hlt] using hm'
    have hd : Definable3 M.carrier fun t x y ↦
        IsFunction t ∧ dom t = zfNat (n + k) ∧
          ∀ i ∈ zfNat (n + k), ZFSet.pair i (apply (concatTuple n k x y) i) ∈ t := by
      zfdef [hfn, hbuild (n + k) le_rfl]
    refine hd.of_iff fun ρ _ ↦ ?_
    let f : Fin (n + k) → ZFSet.{u} := fun i ↦
      if i.val < n then apply (ρ 1) (zfNat i.val) else apply (ρ 2) (zfNat (i.val - n))
    have hcf : IsFunction (concatTuple n k (ρ 1) (ρ 2)) := isFunction_zfFinSeq f
    have hdomf : dom (concatTuple n k (ρ 1) (ρ 2)) = zfNat (n + k) := dom_zfFinSeq f
    constructor
    · rintro ⟨htf, hdom, hall⟩
      refine ZFSet.ext fun z ↦ ?_
      constructor
      · intro hz
        obtain ⟨i, v, rfl⟩ := htf.1 z hz
        have hi : i ∈ zfNat (n + k) := hdom ▸ mem_dom.mpr ⟨v, hz⟩
        obtain ⟨j, rfl⟩ := index_cases hi
        have hveq := htf.2 (zfNat j.val) v _ hz (hall (zfNat j.val) hi)
        rw [hveq]
        have happ : apply (concatTuple n k (ρ 1) (ρ 2)) (zfNat j.val) = f j :=
          tuple_apply (f := f) j
        rw [happ]; exact mem_zfFinSeq_iff.mpr ⟨j, rfl⟩
      · intro hz
        obtain ⟨j, rfl⟩ := mem_zfFinSeq_iff.mp hz
        have happ : apply (concatTuple n k (ρ 1) (ρ 2)) (zfNat j.val) = f j :=
          tuple_apply (f := f) j
        have hmem := hall (zfNat j.val) (index_mem j)
        rw [happ] at hmem; exact hmem
    · intro heq
      change ρ 0 = concatTuple n k (ρ 1) (ρ 2) at heq
      rw [heq]
      refine ⟨hcf, hdomf, fun i hi ↦ ?_⟩
      obtain ⟨j, rfl⟩ := index_cases hi
      have happ : apply (concatTuple n k (ρ 1) (ρ 2)) (zfNat j.val) = f j :=
        tuple_apply (f := f) j
      rw [happ]; exact mem_zfFinSeq_iff.mpr ⟨j, rfl⟩
  have hrect_def : Definable2 M.carrier fun t p ↦ t ∈ rectProd c n k p := by
    have hTnk : tuples M.carrier c.X (zfNat (n + k)) ∈ M.carrier := tuples_mem _ hX _ hnk
    have hon2 : Definable2 M.carrier fun u p ↦ On (zfNat n) u p :=
      ((definable_on (V := M.carrier)).spec hn).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ]
    have h1 : Definable2 M.carrier fun t p ↦
        t ∈ tuples M.carrier c.X (zfNat (n + k)) ∧
          ∃ u ∈ M.carrier, u = dropLast n t ∧ On (zfNat n) u p := by
      zfdef [def_dropLast_eq n, hon2]
    exact h1.of_iff fun ρ hρ ↦ by
      dsimp only
      rw [mem_rectProd]
      exact and_congr_right fun _ ↦
        ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨dropLast n (ρ 0), dropLast_mem n (hρ 0), rfl, h⟩⟩
  have hfib_def : Definable3 M.carrier fun B y F ↦ F = fiberSlice c n k B y := by
    have h1 : Definable3 M.carrier fun B y F ↦
        ∀ x ∈ M.carrier, x ∈ F ↔ x ∈ tuples M.carrier c.X (zfNat n) ∧
          ∃ t ∈ M.carrier, t = concatTuple n k x y ∧ t ∈ B := by
      zfdef [hct_def]
    exact h1.of_iff fun ρ hρ ↦ by
      have hfm : fiberSlice c n k (ρ 0) (ρ 1) ∈ M.carrier := by
        have hsd : Definable1 M.carrier fun x ↦
            ∃ t ∈ M.carrier, t = concatTuple n k x (ρ 1) ∧ t ∈ ρ 0 :=
          (DefinablePred.ex (((hct_def.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec (hρ 1)).and
            (Delta0Pred.mem_const (hρ 0) 0).toDefinable)).of_iff fun _ _ ↦ by
              simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact sep_mem_of_definable (hsd.of_iff fun ρ' hρ' ↦
          ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
           fun h ↦ ⟨concatTuple n k (ρ' 0) (ρ 1), concatTuple_mem n k (hρ' 0) (hρ 1), rfl, h⟩⟩)
          hTn
      constructor
      · intro hall
        refine ZFSet.ext fun x ↦ ?_
        constructor
        · intro hx
          obtain ⟨hxt, _, _, rfl, hB⟩ := (hall x (TransitiveModel.trans (hρ 2) hx)).mp hx
          exact mem_fiberSlice.mpr ⟨hxt, hB⟩
        · intro hx
          obtain ⟨hxt, hB⟩ := mem_fiberSlice.mp hx
          exact (hall x (TransitiveModel.trans hfm hx)).mpr
            ⟨hxt, concatTuple n k x (ρ 1),
              concatTuple_mem n k (TransitiveModel.trans hTn hxt) (hρ 1), rfl, hB⟩
      · intro heq x hx
        rw [heq, mem_fiberSlice]
        exact and_congr_right fun _ ↦
          ⟨fun h ↦ ⟨concatTuple n k x (ρ 1), concatTuple_mem n k hx (hρ 1), rfl, h⟩,
           fun ⟨_, _, rfl, h⟩ ↦ h⟩
  have h1 : Definable3 M.carrier fun p s B ↦
      B ∈ borel M.carrier c.X (zfNat (n + k)) ∧
      (∀ t ∈ B, t ∈ rectProd c n k p) ∧
      ∀ y ∈ tuples M.carrier c.X (zfNat k), ∀ r ∈ (extraZero c n).P,
        (extraZero c n).Le r p →
        ∃ F ∈ M.carrier, F = fiberSlice c n k B y ∧
          ((ForcesAt (extraZero c n) E_name r s y →
            ∃ r' ∈ (extraZero c n).P, (extraZero c n).Le r' r ∧ Ensures c (zfNat n) r' F) ∧
           (Ensures c (zfNat n) r F → ForcesAt (extraZero c n) E_name r s y)) := by
    zfdef [hrect_def, hfa, hle, hens, hfib_def]
  exact h1.of_iff fun ρ hρ ↦ by
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦
      forall₂_congr fun y hy ↦ forall₂_congr fun r _ ↦ imp_congr_right fun _ ↦ ?_
    have hfm : fiberSlice c n k (ρ 2) y ∈ M.carrier := by
      have hym : y ∈ M.carrier := TransitiveModel.trans hTk hy
      have hsd : Definable1 M.carrier fun x ↦
          ∃ t ∈ M.carrier, t = concatTuple n k x y ∧ t ∈ ρ 2 :=
        (DefinablePred.ex (((hct_def.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hym).and
          (Delta0Pred.mem_const (hρ 2) 0).toDefinable)).of_iff fun _ _ ↦ by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact sep_mem_of_definable (hsd.of_iff fun ρ' hρ' ↦
        ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
         fun h ↦ ⟨concatTuple n k (ρ' 0) y, concatTuple_mem n k (hρ' 0) hym, rfl, h⟩⟩) hTn
    exact ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨fiberSlice c n k (ρ 2) y, hfm, rfl, h⟩⟩

/-! ### Closure rules for `Matches` and transfinite induction `exists_matches_of_eval` -/

/-- Monotonicity of `Matches` when shrinking the rectangle condition `p`. -/
private theorem Matches.restrict
    (hm : Matches c n k E_name p s B)
    (hq : q ∈ (extraZero c n).P) (hqp : (extraZero c n).Le q p) :
    Matches c n k E_name q s (B ∩ rectProd c n k q) := by
  have hX := c.mem_X
  have hnk := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (n + k))
  refine ⟨borel_inter hX hnk hm.1 (rectProd_borel c hq),
    fun _ hz ↦ (ZFSet.mem_inter.mp hz).2, fun y hy r hr hrq ↦ ?_⟩
  have hfib_eq : fiberSlice c n k (B ∩ rectProd c n k q) y =
      fiberSlice c n k B y ∩ rectSet c n q := by
    ext x
    rw [mem_fiberSlice, ZFSet.mem_inter, mem_rectProd, ZFSet.mem_inter, mem_fiberSlice, mem_rectSet]
    refine ⟨fun ⟨hx, hB, _, ho⟩ ↦ ⟨⟨hx, hB⟩, hx, by
        rwa [dropLast_concatTuple c.mem_X hx hy] at ho⟩,
      fun ⟨⟨hx, hB⟩, _, ho⟩ ↦ ⟨hx, hB, concatTuple_mem_tuples c.mem_X hx hy, by
        rwa [dropLast_concatTuple c.mem_X hx hy]⟩⟩
  rw [hfib_eq]
  have hres := hm.2.2 y hy r hr (hrq.trans hqp)
  constructor
  · intro hf
    obtain ⟨r', hr', hr'r, hens⟩ := hres.1 hf
    exact ⟨r', hr', hr'r, hens.inter ((ensures_rectSet c).below
      (c.forest.le_iff.mp (hr'r.trans hrq)).2.2)⟩
  · intro hens
    exact hres.2 (hens.mono fun _ hz ↦ (ZFSet.mem_inter.mp hz).1)

/-- Helper: definability of `t = concatTuple n k x y` for fixed `y ∈ M.carrier`. -/
private theorem def_concatTuple_eq2 (n k : ℕ) {y : ZFSet.{u}} (hym : y ∈ M.carrier) :
    Definable2 M.carrier fun t x ↦ t = concatTuple n k x y := by
  have hfn : Definable1 M.carrier IsFunction :=
    (Delta0Pred.isFunction (TransitiveModel.trans (M := M.carrier))
      (TransitiveModel.nonempty (M := M.carrier)) 0).toDefinable
  have hbuild : ∀ m : ℕ, m ≤ n + k →
      Definable2 M.carrier fun t x ↦
        ∀ i ∈ zfNat m, ZFSet.pair i (apply (concatTuple n k x y) i) ∈ t := by
    intro m hm
    induction m with
    | zero =>
      exact (Delta0Pred.eq TransitiveModel.nonempty 0 0).toDefinable.of_iff fun _ _ ↦ by
        simp [zfNat]
    | succ m ih =>
      have hmm : zfNat.{u} m ∈ M.carrier :=
        TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega m)
      have hstep : Definable2 M.carrier fun t x ↦
          if m < n then ZFSet.pair (zfNat m) (apply x (zfNat m)) ∈ t
          else ZFSet.pair (zfNat m) (apply y (zfNat (m - n))) ∈ t := by
        split_ifs with hlt
        · have h1 : Definable2 M.carrier fun t x ↦
              ∃ v ∈ M.carrier, v = apply x (zfNat m) ∧ ZFSet.pair (zfNat m) v ∈ t := by
            zfdef [def_app (V := M.carrier), app_mem (V := M.carrier)]
          exact h1.of_iff fun ρ hρ ↦
            ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
             fun h ↦ ⟨apply (ρ 1) (zfNat m), app_mem (ρ 1) (hρ 1) _ hmm, rfl, h⟩⟩
        · have hvm : apply y (zfNat (m - n)) ∈ M.carrier := app_mem y hym _
            (TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (m - n)))
          exact (by zfdef : Definable2 M.carrier fun t _ ↦
            ZFSet.pair (zfNat m) (apply y (zfNat (m - n))) ∈ t).of_iff fun _ _ ↦ Iff.rfl
      have heq_m : ∀ x, apply (concatTuple n k x y) (zfNat m) =
          if m < n then apply x (zfNat m) else apply y (zfNat (m - n)) := fun x ↦
        tuple_apply (f := fun i : Fin (n + k) ↦
          if i.val < n then apply x (zfNat i.val) else apply y (zfNat (i.val - n))) ⟨m, hm⟩
      exact ((ih (Nat.le_of_succ_le hm)).and hstep).of_iff fun ρ _ ↦ by
        simp only [zfNat, ZFSet.mem_insert_iff]
        constructor
        · rintro ⟨h1, h2⟩ i (rfl | hi)
          · rw [heq_m]; split_ifs with hlt <;> simpa [hlt] using h2
          · exact h1 i hi
        · intro h
          refine ⟨fun i hi ↦ h i (.inr hi), ?_⟩
          have hm' := h (zfNat m) (.inl rfl)
          rw [heq_m] at hm'; split_ifs with hlt <;> simpa [hlt] using hm'
  have hfn : Definable1 M.carrier IsFunction :=
    (Delta0Pred.isFunction (TransitiveModel.trans (M := M.carrier))
      (TransitiveModel.nonempty (M := M.carrier)) 0).toDefinable
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  have hdom : Definable1 M.carrier fun t ↦ dom t = zfNat (n + k) :=
    ((Delta0Pred.isDom hT hN 1 0).toDefinable.spec
      (TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (n + k)))).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ]; exact eq_comm
  have hd : Definable2 M.carrier fun t x ↦
      IsFunction t ∧ dom t = zfNat (n + k) ∧
        ∀ i ∈ zfNat (n + k), ZFSet.pair i (apply (concatTuple n k x y) i) ∈ t :=
    ((hfn.reindex (fun _ ↦ 0)).and ((hdom.reindex (fun _ ↦ 0)).and (hbuild (n + k) le_rfl))).of_iff
      fun _ _ ↦ Iff.rfl
  exact hd.of_iff
    fun ρ _ ↦ by
      let g : Fin (n + k) → ZFSet.{u} := fun i ↦
        if i.val < n then apply (ρ 1) (zfNat i.val) else apply y (zfNat (i.val - n))
      have hcf : IsFunction (concatTuple n k (ρ 1) y) := isFunction_zfFinSeq g
      have hdomf : dom (concatTuple n k (ρ 1) y) = zfNat (n + k) := dom_zfFinSeq g
      constructor
      · rintro ⟨htf, hdom, hall⟩
        refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
        · obtain ⟨i, v, rfl⟩ := htf.1 z hz
          have hi : i ∈ zfNat (n + k) := hdom ▸ mem_dom.mpr ⟨v, hz⟩
          obtain ⟨j, rfl⟩ := index_cases hi
          rw [htf.2 (zfNat j.val) v _ hz (hall (zfNat j.val) hi)]
          have happ : apply (concatTuple n k (ρ 1) y) (zfNat j.val) = g j :=
            tuple_apply (f := g) j
          rw [happ]; exact mem_zfFinSeq_iff.mpr ⟨j, rfl⟩
        · obtain ⟨j, rfl⟩ := mem_zfFinSeq_iff.mp hz
          have happ : apply (concatTuple n k (ρ 1) y) (zfNat j.val) = g j :=
            tuple_apply (f := g) j
          have hmem := hall (zfNat j.val) (index_mem j)
          rw [happ] at hmem; exact hmem
      · intro heq; change ρ 0 = concatTuple n k (ρ 1) y at heq; rw [heq]
        refine ⟨hcf, hdomf, fun i hi ↦ ?_⟩
        obtain ⟨j, rfl⟩ := index_cases hi
        have happ : apply (concatTuple n k (ρ 1) y) (zfNat j.val) = g j :=
          tuple_apply (f := g) j
        rw [happ]; exact mem_zfFinSeq_iff.mpr ⟨j, rfl⟩

/-- Helper: definability of `A = fiberSlice c n k (apply f v) y` for fixed `f, y ∈ M.carrier`. -/
private theorem def_fiberSlice_app (c : Construction M.carrier) (n k : ℕ)
    {f y : ZFSet.{u}} (hfm : f ∈ M.carrier) (hym : y ∈ M.carrier) :
    Definable2 M.carrier fun A v ↦ A = fiberSlice c n k (apply f v) y := by
  have hX := c.mem_X
  have hn : zfNat.{u} n ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
  have hTn := tuples_mem _ hX _ hn
  have hd_ct := def_concatTuple_eq2 (M := M) n k hym
  have hd : Definable2 M.carrier fun A v ↦
      ∀ x ∈ M.carrier, x ∈ A ↔ x ∈ tuples M.carrier c.X (zfNat n) ∧
        ∃ t ∈ M.carrier, t = concatTuple n k x y ∧ t ∈ apply f v := by
    zfdef [hd_ct, def_app (V := M.carrier), app_mem (V := M.carrier)]
  exact hd.of_iff fun ρ hρ ↦ by
    have hfs_m : fiberSlice c n k (apply f (ρ 1)) y ∈ M.carrier := by
      have hsd : Definable1 M.carrier fun x ↦
          ∃ t ∈ M.carrier, t = concatTuple n k x y ∧ t ∈ apply f (ρ 1) := by
        have hfv_m : apply f (ρ 1) ∈ M.carrier := app_mem f hfm (ρ 1) (hρ 1)
        zfdef [hd_ct]
      exact sep_mem_of_definable (hsd.of_iff fun ρ' hρ' ↦
        ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
         fun h ↦ ⟨concatTuple n k (ρ' 0) y, concatTuple_mem n k (hρ' 0) hym, rfl, h⟩⟩) hTn
    constructor
    · intro h
      refine ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
      · obtain ⟨hxT, _, _, rfl, hm'⟩ := (h x (TransitiveModel.trans (hρ 0) hx)).mp hx
        exact mem_fiberSlice.mpr ⟨hxT, hm'⟩
      · obtain ⟨hxT, hm'⟩ := mem_fiberSlice.mp hx
        exact (h x (TransitiveModel.trans hfs_m hx)).mpr
          ⟨hxT, concatTuple n k x y, concatTuple_mem n k (TransitiveModel.trans hTn hxT) hym,
            rfl, hm'⟩
    · intro heq x hx; rw [heq, mem_fiberSlice]
      exact and_congr_right fun _ ↦
        ⟨fun hm' ↦ ⟨concatTuple n k x y, concatTuple_mem n k hx hym, rfl, hm'⟩,
         fun ⟨_, _, rfl, hm'⟩ ↦ hm'⟩

/-- Splitting rule: combine `Matches` over a countable maximal antichain `U` below `p`. -/
private theorem matches_split (hEm : E_name ∈ M.carrier)
    (_hEN : IsName (extraZero c n).P E_name)
    (_hp : p ∈ (extraZero c n).P) (hsm : s ∈ M.carrier)
    {U : ZFSet.{u}} (hUm : U ∈ M.carrier) (hUc : IsCountableIn M.carrier U)
    (hUsub : U ⊆ (extraZero c n).P) (hUle : ∀ u ∈ U, (extraZero c n).Le u p)
    (hUanti : (extraZero c n).IsAntichain U)
    (hUmax : ∀ r ∈ (extraZero c n).P, (extraZero c n).Le r p →
      ∃ u ∈ U, (extraZero c n).Compat r u)
    (hUmatch : ∀ u ∈ U, ∃ B, Matches c n k E_name u s B) :
    ∃ B, Matches c n k E_name p s B := by
  have hX := c.mem_X
  have hn := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
  have hnk := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (n + k))
  have hBm := borel_mem _ hX _ hnk
  let P := extraZero c n
  have hrel : Definable2 M.carrier fun u B ↦ Matches c n k E_name u s B := by
    have hsm' : s ∈ M.carrier := hsm
    have hm3 := def_matches c n k hEm
    exact ((hm3.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hsm').of_iff fun ρ _ ↦ by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨f, hfm, hff, hfmatch⟩ := exists_selector_of_definable hUm hBm hrel
    fun u hu ↦ let ⟨B, hB⟩ := hUmatch u hu; ⟨B, hB.1, hB⟩
  let B := ZFSet.sUnion (ran f)
  have hB_borel : B ∈ borel M.carrier c.X (zfNat (n + k)) :=
    (borel_closed hX hnk).join (ran f) (ran_mem hfm)
      (fun z hz ↦ by obtain ⟨u, hu⟩ := mem_ran.mp hz; exact (ZFSet.pair_mem_prod.mp (hff.1 hu)).2)
      (countable_range hUm hUc hfm hff)
  have hB_sub : B ⊆ rectProd c n k p := fun t ht ↦ by
    obtain ⟨A, hA, htA⟩ := ZFSet.mem_sUnion.mp ht
    obtain ⟨u, hu⟩ := mem_ran.mp hA
    have huU := (ZFSet.pair_mem_prod.mp (hff.1 hu)).1
    have hAeq : A = apply f u := (apply_eq_of_mem (isFunction_of_isFunc hff) hu).symm
    exact rectProd_mono (hUle u huU) ((hfmatch u huU).2.1 (hAeq ▸ htA))
  refine ⟨B, hB_borel, hB_sub, fun y hy r hr hrp ↦ ?_⟩
  have hfib_sub {u : ZFSet.{u}} (hu : u ∈ U) :
      fiberSlice c n k (apply f u) y ⊆ fiberSlice c n k B y := fun x hx ↦
    let ⟨hxt, hct⟩ := mem_fiberSlice.mp hx
    mem_fiberSlice.mpr ⟨hxt, ZFSet.mem_sUnion.mpr ⟨apply f u, mem_ran.mpr ⟨u, graph hff hu⟩, hct⟩⟩
  constructor
  · intro hf
    obtain ⟨u, huU, r₁, hr₁, hr₁r, hr₁u⟩ := hUmax r hr hrp
    obtain ⟨r', hr', hr'r₁, hens⟩ :=
      ((hfmatch u huU).2.2 y hy r₁ hr₁ hr₁u).1 (hf.mono hr₁r)
    exact ⟨r', hr', hr'r₁.trans hr₁r, hens.mono (hfib_sub huU)⟩
  · intro hens
    refine ForcesAt.of_dense fun r₁ hr₁ hr₁r ↦ ?_
    obtain ⟨u, huU, r₂, hr₂, hr₂r₁, hr₂u⟩ := hUmax r₁ hr₁ (hr₁r.trans hrp)
    have hrest_om : Ensures c (zfNat n) r₂
        (neg (tuples M.carrier c.X (zfNat n))
          (ZFSet.sUnion (ZFSet.sep (fun A ↦ ∃ v ∈ U, v ≠ u ∧
            A = fiberSlice c n k (apply f v) y) (borel M.carrier c.X (zfNat n))))) := by
      let S := ZFSet.sep (fun A ↦ ∃ v ∈ U, v ≠ u ∧
        A = fiberSlice c n k (apply f v) y) (borel M.carrier c.X (zfNat n))
      have hBn := borel_mem _ hX _ hn
      have hfib_mem {v : ZFSet.{u}} (hv : v ∈ U) :
          fiberSlice c n k (apply f v) y ∈ borel M.carrier c.X (zfNat n) :=
        fiberSlice_borel c hy (hfmatch v hv).1
      have hrel_S : Definable2 M.carrier fun A v ↦
          A = fiberSlice c n k (apply f v) y :=
        def_fiberSlice_app c n k hfm
          (TransitiveModel.trans (tuples_mem _ hX _ (TransitiveModel.trans (M := M.carrier)
            omega_mem (zfNat_mem_omega k))) hy)
      have hSm : S ∈ M.carrier := by
        have hT := TransitiveModel.trans (M := M.carrier)
        have hdef : Definable1 M.carrier fun A ↦
            ∃ v ∈ U, v ≠ u ∧ A = fiberSlice c n k (apply f v) y := by
          have huM : u ∈ M.carrier := TransitiveModel.trans hUm huU
          have hne : Definable1 M.carrier fun v ↦ v ≠ u :=
            ((Delta0Pred.eq_const huM 0).toDefinable.not).of_iff fun _ _ ↦ Iff.rfl
          have h1 : DefinablePred M.carrier fun ρ ↦
              ∃ v ∈ U, v ≠ u ∧ ρ 0 = fiberSlice c n k (apply f v) y :=
            DefinablePred.bex_const hT hUm
              ((hne.reindex (fun _ ↦ 0)).and
                (hrel_S.reindex (fun | 0 => 1 | _ => 0)))
          exact h1.of_iff fun _ _ ↦ Iff.rfl
        exact sep_mem_of_definable hdef hBn
      have hSc : IsCountableIn M.carrier S := by
        let U' := ZFSet.sep (fun v ↦ v ≠ u) U
        have huM : u ∈ M.carrier := TransitiveModel.trans hUm huU
        have hU'm : U' ∈ M.carrier := sep_mem_of_definable (by zfdef) hUm
        have hU'c : IsCountableIn M.carrier U' :=
          isCountableIn_of_subset hU'm hUm ZFSet.sep_subset hUc
        exact SouslinPair.countable_of_relation hSm hU'm hU'c
          (R := fun A v ↦ A = fiberSlice c n k (apply f v) y) hrel_S
          (fun _ hA ↦ let ⟨v, hv, hne, he⟩ := (ZFSet.mem_sep.mp hA).2;
            ⟨v, ZFSet.mem_sep.mpr ⟨hv, hne⟩, he⟩)
          (fun _ _ _ _ _ _ h1 h2 ↦ h1.trans h2.symm)
      refine omit_union c hn (TransitiveModel.trans P.P_mem hr₂) hSm hSc fun A hA ↦ ?_
      obtain ⟨v, hvU, hne, rfl⟩ := (ZFSet.mem_sep.mp hA).2
      have hinc : ¬ P.Compat u v := hUanti.2 u huU v hvU (Ne.symm hne)
      obtain ⟨α, hα, hdisj⟩ := incompat_rectSet_empty c (hUsub huU) (hUsub hvU) hinc
      refine ⟨α, hα, fun x hlate hon ↦ mem_neg.mpr ⟨hlate.1, fun hxf ↦ ?_⟩⟩
      have hon_v : On (zfNat n) x v := by
        have hct := (mem_rectProd.mp ((hfmatch v hvU).2.1 (mem_fiberSlice.mp hxf).2)).2
        rwa [dropLast_concatTuple c.mem_X hlate.1 hy] at hct
      exact hdisj x hlate ⟨hon.mono (c.forest.le_iff.mp hr₂u).2.2, hon_v⟩
    have hens_u : Ensures c (zfNat n) r₂ (fiberSlice c n k (apply f u) y) := by
      have h1 := hens.below (c.forest.le_iff.mp (hr₂r₁.trans hr₁r)).2.2
      have h2 := h1.inter hrest_om
      refine h2.mono fun x hx ↦ ?_
      obtain ⟨hB_x, hno⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨hxt, hct_B⟩ := mem_fiberSlice.mp hB_x
      obtain ⟨A, hA, hct_A⟩ := ZFSet.mem_sUnion.mp hct_B
      obtain ⟨v, hv⟩ := mem_ran.mp hA
      have hvU := (ZFSet.pair_mem_prod.mp (hff.1 hv)).1
      have hAeq : A = apply f v := (apply_eq_of_mem (isFunction_of_isFunc hff) hv).symm
      by_cases hvu : v = u
      · rw [hvu] at hAeq; exact mem_fiberSlice.mpr ⟨hxt, hAeq ▸ hct_A⟩
      · exfalso
        have hfv_B : fiberSlice c n k (apply f v) y ∈ borel M.carrier c.X (zfNat n) :=
          fiberSlice_borel c hy (hfmatch v hvU).1
        exact (mem_neg.mp hno).2 (ZFSet.mem_sUnion.mpr
          ⟨fiberSlice c n k (apply f v) y,
            ZFSet.mem_sep.mpr ⟨hfv_B, v, hvU, hvu, rfl⟩,
            mem_fiberSlice.mpr ⟨hxt, hAeq ▸ hct_A⟩⟩)
    exact ⟨r₂, hr₂, hr₂r₁, ((hfmatch u huU).2.2 y hy r₂ hr₂ hr₂u).2 hens_u⟩

set_option linter.longDeclaration false in
/-- Existence of a semantic Borel reading `Matches` for every node `s` of rank
`< β` below `p`, given a semantic code evaluation valid in all generics containing `p₀`. -/
private theorem exists_matches_of_eval
    (hCm : C_name ∈ M.carrier) (hCN : IsName (extraZero c n).P C_name)
    (hEm : E_name ∈ M.carrier) (hEN : IsName (extraZero c n).P E_name)
    (hrm : r_name ∈ M.carrier) (hrN : IsName (extraZero c n).P r_name)
    {p₀ : ZFSet.{u}} (hp₀ : p₀ ∈ (extraZero c n).P)
    (hEval : ∀ H, ∀ hH : IsGeneric (extraZero c n) H, p₀ ∈ H →
      IsDetCode (val H C_name) ∧
      IsCodeEval (M.extend (extraZero c n) hH).carrier c.X (zfNat k)
        (val H C_name) (val H E_name) α (val H r_name))
    (hα_ord : α.IsOrdinal) (hα_m : α ∈ M.carrier) :
    ∀ β, β.IsOrdinal → β ⊆ α →
      ∀ p ∈ (extraZero c n).P, (extraZero c n).Le p p₀ →
      ∀ s ∈ finSeqs ZFSet.omega.{u},
        (∀ H, IsGeneric (extraZero c n) H → p ∈ H →
          s ∈ dom (val H E_name) ∧ apply (val H r_name) s ⊆ β) →
        ∃ B, Matches c n k E_name p s B := by
  let P := extraZero c n
  have hX := c.mem_X
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hω
  have hPm := P.P_mem
  have hle_def := CapturePatterns.le_def P
  have hcode_def := def_forcesCode P hCm
  have hrank_def := def_forcesRank P hrm
  have hmain : ∀ β, β.IsOrdinal → β ⊆ α →
      ∀ p ∈ P.P, P.Le p p₀ →
      ∀ s ∈ finSeqs ZFSet.omega.{u},
        (∀ H, ∀ hH : IsGeneric P H, p ∈ H →
          s ∈ dom (val H E_name) ∧ apply (val H r_name) s ⊆ β) →
        ∃ B, Matches c n k E_name p s B := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβ_ord hβα p hp hpp₀ s hs hdom_rk
      have hsm : s ∈ M.carrier := TransitiveModel.trans hFS hs
      -- Helper: lift a `ForcesCode`/`ForcesRank` witness to generic truth.
      have hfc_truth {u lbl : ZFSet.{u}} (hu : u ∈ P.P) (hlm : lbl ∈ M.carrier)
          (hf : ForcesCode P C_name u s lbl) :
          ∀ H, ∀ hH : IsGeneric P H, u ∈ H → ZFSet.pair s lbl ∈ val H C_name := fun H hH huH ↦ by
        have ht := (forcesMem_iff_forall_generic M P hu
          (opairName_mem P.one_mem (check_mem P.one_mem hsm) (check_mem P.one_mem hlm))
          hCm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s)
            (isName_check P.one_mem_P lbl)) hCN).mp hf H hH huH
        rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at ht
      -- Helper: combine `Matches` for a child node `s'` below `u` using a maximal antichain
      -- deciding `r_name(s') = γ` with `γ ∈ β`.
      have hchild_matches {u s' : ZFSet.{u}} (hu : u ∈ P.P) (hup : P.Le u p)
          (hs' : s' ∈ finSeqs ZFSet.omega.{u})
          (hchild_dom : ∀ H, ∀ hH : IsGeneric P H, u ∈ H →
            s' ∈ dom (val H E_name) ∧ apply (val H r_name) s' ∈ β) :
          ∃ B', Matches c n k E_name u s' B' := by
        have hs'm : s' ∈ M.carrier := TransitiveModel.trans hFS hs'
        have hβm : β ∈ M.carrier := by
          rcases hβ_ord.eq_or_mem_of_subset hα_ord hβα with rfl | hlt
          · exact hα_m
          · exact TransitiveModel.trans hα_m hlt
        let Sc := ZFSet.sep (fun w ↦ P.Le w u ∧
          ∃ γ ∈ β, ForcesRank P r_name w s' γ) P.P
        have hScm : Sc ∈ M.carrier := by
          have hT := TransitiveModel.trans (M := M.carrier)
          have hβm : β ∈ M.carrier := by
            rcases hβ_ord.eq_or_mem_of_subset hα_ord hβα with rfl | hlt
            · exact hα_m
            · exact TransitiveModel.trans hα_m hlt
          have hle_u : Definable1 M.carrier fun w ↦ P.Le w u :=
            ((hle_def.reindex (fun | 0 => 1 | _ => 0)).spec (TransitiveModel.trans hPm hu)).of_iff
              fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]
          have hrank_s' : Definable2 M.carrier fun w γ ↦ ForcesRank P r_name w s' γ :=
            ((hrank_def.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hs'm).of_iff
              fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]
          have h2 : Definable1 M.carrier fun w ↦ ∃ γ ∈ β, ForcesRank P r_name w s' γ :=
            (DefinablePred.bex_const hT hβm
              (hrank_s'.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl
          exact sep_mem_of_definable ((hle_u.and h2).of_iff fun _ _ ↦ Iff.rfl) hPm
        obtain ⟨Uc, hUcaM, hUcS, hUcmaxS⟩ := exists_max_antichain_in_subset P hScm ZFSet.sep_subset
        have hUcm : Uc ∈ M.carrier := ((mem_powersetIn hPm).mp (ZFSet.mem_sep.mp hUcaM).1).1
        have hUca : P.IsAntichain Uc := (ZFSet.mem_sep.mp hUcaM).2
        have hUcc := extraZero_ccc c n Uc hUcm hUca
        have hUcmax : ∀ r ∈ P.P, P.Le r u → ∃ w ∈ Uc, P.Compat r w := by
          intro r hr hru
          obtain ⟨H, hH, hrH⟩ := exists_generic M P hr
          have huH := hH.upward hrH hu hru
          obtain ⟨hch, hrb⟩ := hchild_dom H hH huH
          obtain ⟨-, hev⟩ := hEval H hH (hH.upward (hH.upward huH hp hup) hp₀ hpp₀)
          let γ := apply (val H r_name) s'
          have hγm : γ ∈ M.carrier := TransitiveModel.trans hβm hrb
          have hpair : ZFSet.pair s' γ ∈ val H r_name :=
            pair_apply_mem hev.rFun (hev.dom_eq.symm ▸ hch)
          obtain ⟨w₁, hw₁H, hfw₁⟩ := (truth_mem hH
            (opairName_mem P.one_mem (check_mem P.one_mem hs'm) (check_mem P.one_mem hγm))
            hrm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s')
              (isName_check P.one_mem_P γ)) hrN).mp (by
                rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem])
          obtain ⟨w', hw'H, hw'r, hw'1⟩ := hH.directed hrH hw₁H
          have hw'S : w' ∈ Sc := ZFSet.mem_sep.mpr ⟨hH.subset hw'H, hw'r.trans hru,
            γ, hrb, ForcesMem.mono hfw₁ hw'1⟩
          obtain ⟨w, hwU, t, ht, htw', htw⟩ := hUcmaxS w' hw'S
          exact ⟨w, hwU, t, ht, htw'.trans hw'r, htw⟩
        refine matches_split hEm hEN hu hs'm hUcm hUcc
          (fun _ hw ↦ (ZFSet.mem_sep.mp (hUcS hw)).1)
          (fun _ hw ↦ (ZFSet.mem_sep.mp (hUcS hw)).2.1)
          hUca hUcmax fun w hwU ↦ ?_
        obtain ⟨hw, hwu, γ, hγβ, hfr⟩ := ZFSet.mem_sep.mp (hUcS hwU)
        have hγ_ord : γ.IsOrdinal := hβ_ord.mem hγβ
        have hγ_sβ : γ ⊆ β := fun x hx ↦ hβ_ord.isTransitive γ hγβ hx
        refine ih γ hγβ hγ_ord (fun x hx ↦ hβα (hγ_sβ hx)) w hw (hwu.trans (hup.trans hpp₀))
          s' hs' fun H hH hwH ↦ ?_
        have huH := hH.upward hwH hu hwu
        obtain ⟨hch, -⟩ := hchild_dom H hH huH
        have hpair := (forcesMem_iff_forall_generic M P hw
          (opairName_mem P.one_mem (check_mem P.one_mem hs'm)
            (check_mem P.one_mem (TransitiveModel.trans hβm hγβ)))
          hrm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s')
            (isName_check P.one_mem_P γ)) hrN).mp hfr H hH hwH
        rw [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hpair
        obtain ⟨-, hev⟩ := hEval H hH (hH.upward (hH.upward huH hp hup) hp₀ hpp₀)
        exact ⟨hch, (apply_eq_of_mem hev.rFun hpair).symm ▸ fun _ h ↦ h⟩
      -- Build the dense subset `S` below `p` deciding `C_name(s)`.
      let S := ZFSet.sep (fun u ↦ P.Le u p ∧
        ((∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            ForcesCode P C_name u s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))) ∨
         ForcesCode P C_name u s (zfNat 0) ∨
         ForcesCode P C_name u s (zfNat 1))) P.P
      have hkm : zfNat.{u} k ∈ M.carrier := TransitiveModel.trans hω (zfNat_mem_omega k)
      have h0m : zfNat.{u} 0 ∈ M.carrier := TransitiveModel.trans hω (zfNat_mem_omega 0)
      have h1m : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans hω (zfNat_mem_omega 1)
      have h2m : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hω (zfNat_mem_omega 2)
      have hSm : S ∈ M.carrier := by
        have hT := TransitiveModel.trans (M := M.carrier)
        have hle_p : Definable1 M.carrier fun u ↦ P.Le u p :=
          ((hle_def.reindex (fun | 0 => 1 | _ => 0)).spec (TransitiveModel.trans hPm hp)).of_iff
            fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]
        have hcode_s : Definable2 M.carrier fun u lbl ↦ ForcesCode P C_name u s lbl :=
          ((hcode_def.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hsm).of_iff
            fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]
        have hc0 : Definable1 M.carrier fun u ↦ ForcesCode P C_name u s (zfNat 0) :=
          ((hcode_s.reindex (fun | 0 => 1 | _ => 0)).spec h0m).of_iff
            fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]
        have hc1 : Definable1 M.carrier fun u ↦ ForcesCode P C_name u s (zfNat 1) :=
          ((hcode_s.reindex (fun | 0 => 1 | _ => 0)).spec h1m).of_iff
            fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]
        have hlbl_def : DefinablePred M.carrier fun ρ ↦
            ρ 0 = ZFSet.pair (zfNat 2) (ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) := by
          have hpair3 : DefinablePred M.carrier fun ρ ↦
              ∃ q₁ ∈ M.carrier, q₁ = ZFSet.pair (ρ 2) (ρ 3) ∧
              ∃ q₂ ∈ M.carrier, q₂ = ZFSet.pair (ρ 1) q₁ ∧
              ρ 0 = ZFSet.pair (zfNat 2) q₂ := by
            refine DefinablePred.ex
              (((Delta0Pred.isPair hT (TransitiveModel.nonempty (M := M.carrier))
                3 4 0).toDefinable).and
              (DefinablePred.ex
                (((Delta0Pred.isPair hT (TransitiveModel.nonempty (M := M.carrier))
                  3 1 0).toDefinable).and
                (((Delta0Pred.isPair hT (TransitiveModel.nonempty (M := M.carrier))
                  0 2 1).toDefinable.spec h2m).reindex (fun | 0 => 2 | _ => 0)))))
          exact hpair3.of_iff fun ρ hρ ↦ by
            constructor
            · rintro ⟨_, _, rfl, _, _, rfl, he⟩; exact he
            · intro he
              exact ⟨_, pair_mem (hρ 2) (hρ 3), rfl, _, pair_mem (hρ 1) (pair_mem (hρ 2) (hρ 3)),
                rfl, he⟩
        have hcyl : Definable1 M.carrier fun u ↦
            ∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ForcesCode P C_name u s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) := by
          have h1 : DefinablePred M.carrier fun ρ ↦
              ∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                ∃ lbl ∈ M.carrier, lbl = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
                ForcesCode P C_name (ρ 0) s lbl :=
            DefinablePred.bex_const hT hkm (DefinablePred.bex_const hT hω
              (DefinablePred.bex_const hT hω (DefinablePred.ex
                ((hlbl_def.reindex (fun | 0 => 0 | 1 => 3 | 2 => 2 | _ => 1)).and
                  (hcode_s.reindex (fun | 0 => 4 | _ => 0))))))
          exact h1.of_iff fun ρ _ ↦
            exists_congr fun i ↦ and_congr_right fun hi ↦
            exists_congr fun j ↦ and_congr_right fun hj ↦
            exists_congr fun b ↦ and_congr_right fun hb ↦
            ⟨fun ⟨_, _, rfl, hf⟩ ↦ hf,
             fun hf ↦ ⟨_, pair_mem h2m (pair_mem (TransitiveModel.trans hkm hi)
               (pair_mem (TransitiveModel.trans hω hj) (TransitiveModel.trans hω hb))), rfl, hf⟩⟩
        exact sep_mem_of_definable
          ((hle_p.and (hcyl.or (hc0.or hc1))).of_iff fun _ _ ↦ Iff.rfl) hPm
      have hSdense : ∀ q ∈ P.P, P.Le q p → ∃ u ∈ S, P.Le u q := by
        intro q hq hqp
        obtain ⟨H, hH, hqH⟩ := exists_generic M P hq
        have hpH : p ∈ H := hH.upward hqH hp hqp
        obtain ⟨-, hev⟩ := hEval H hH (hH.upward hpH hp₀ hpp₀)
        obtain ⟨hsd, -⟩ := hdom_rk H hH hpH
        rcases hev.node s hsd with ⟨i, hi, j, hj, b, hb, hc, -⟩ | ⟨hc, -⟩ | ⟨hc, -⟩
        · let lbl := ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))
          have hlm : lbl ∈ M.carrier := pair_mem h2m
            (pair_mem (TransitiveModel.trans hkm hi)
              (pair_mem (TransitiveModel.trans hω hj) (TransitiveModel.trans hω hb)))
          obtain ⟨u₁, hu₁H, hfu₁⟩ := (truth_mem hH
            (opairName_mem P.one_mem (check_mem P.one_mem hsm) (check_mem P.one_mem hlm))
            hCm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s)
              (isName_check P.one_mem_P lbl)) hCN).mp (by
                rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem])
          obtain ⟨u, huH, huq, hu1⟩ := hH.directed hqH hu₁H
          exact ⟨u, ZFSet.mem_sep.mpr ⟨hH.subset huH, huq.trans hqp,
            .inl ⟨i, hi, j, hj, b, hb, ForcesMem.mono hfu₁ hu1⟩⟩, huq⟩
        · obtain ⟨u₁, hu₁H, hfu₁⟩ := (truth_mem hH
            (opairName_mem P.one_mem (check_mem P.one_mem hsm) (check_mem P.one_mem h0m))
            hCm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s)
              (isName_check P.one_mem_P (zfNat 0))) hCN).mp (by
                rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem])
          obtain ⟨u, huH, huq, hu1⟩ := hH.directed hqH hu₁H
          exact ⟨u, ZFSet.mem_sep.mpr ⟨hH.subset huH, huq.trans hqp,
            .inr (.inl (ForcesMem.mono hfu₁ hu1))⟩, huq⟩
        · obtain ⟨u₁, hu₁H, hfu₁⟩ := (truth_mem hH
            (opairName_mem P.one_mem (check_mem P.one_mem hsm) (check_mem P.one_mem h1m))
            hCm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s)
              (isName_check P.one_mem_P (zfNat 1))) hCN).mp (by
                rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem])
          obtain ⟨u, huH, huq, hu1⟩ := hH.directed hqH hu₁H
          exact ⟨u, ZFSet.mem_sep.mpr ⟨hH.subset huH, huq.trans hqp,
            .inr (.inr (ForcesMem.mono hfu₁ hu1))⟩, huq⟩
      obtain ⟨U, hUantiM, hUS, hUmaxS⟩ := exists_max_antichain_in_subset P hSm ZFSet.sep_subset
      have hUm : U ∈ M.carrier := ((mem_powersetIn hPm).mp (ZFSet.mem_sep.mp hUantiM).1).1
      have hUanti : P.IsAntichain U := (ZFSet.mem_sep.mp hUantiM).2
      have hUc : IsCountableIn M.carrier U := extraZero_ccc c n U hUm hUanti
      have hUsub : U ⊆ P.P := fun _ hu ↦ (ZFSet.mem_sep.mp (hUS hu)).1
      have hUle : ∀ u ∈ U, P.Le u p := fun _ hu ↦ (ZFSet.mem_sep.mp (hUS hu)).2.1
      have hUmax : ∀ r ∈ P.P, P.Le r p → ∃ u ∈ U, P.Compat r u := by
        intro r hr hrp
        obtain ⟨u', hu'S, hu'r⟩ := hSdense r hr hrp
        obtain ⟨u, huU, t, ht, htu', htu⟩ := hUmaxS u' hu'S
        exact ⟨u, huU, t, ht, htu'.trans hu'r, htu⟩
      refine matches_split hEm hEN hp hsm hUm hUc hUsub hUle hUanti hUmax fun u huU ↦ ?_
      have hu := hUsub huU
      have hup := hUle u huU
      rcases (ZFSet.mem_sep.mp (hUS huU)).2.2 with
        ⟨i, hi, j, hj, b, hb, hfc⟩ | hfc | hfc
      · -- Case `cyl`
        obtain ⟨idx, rfl⟩ := index_cases hi
        refine ⟨cylProd c n k u idx j b, cylProd_borel c hu idx hj hb,
          fun _ hz ↦ (ZFSet.mem_inter.mp hz).1, fun y hy r hr hru ↦ ?_⟩
        have hct_eq : ∀ H, ∀ hH : IsGeneric P H, r ∈ H →
            (y ∈ apply (val H E_name) s ↔ apply (apply y (zfNat idx.val)) j = b) := by
          intro H hH hrH
          have huH := hH.upward hrH hu hru
          have hpH := hH.upward huH hp hup
          obtain ⟨hdet, hev⟩ := hEval H hH (hH.upward hpH hp₀ hpp₀)
          obtain ⟨hsd, -⟩ := hdom_rk H hH hpH
          have hpair := hfc_truth hu (pair_mem h2m
            (pair_mem (TransitiveModel.trans hkm hi)
              (pair_mem (TransitiveModel.trans hω hj) (TransitiveModel.trans hω hb)))) hfc H hH huH
          rcases hev.node s hsd with ⟨i', hi', j', hj', b', hb', hc', heq⟩ |
            ⟨hc', -⟩ | ⟨hc', -⟩
          · have hlbl := hdet s _ _ hpair hc'
            obtain ⟨-, h1⟩ := ZFSet.pair_inj.mp hlbl
            obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp h1
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
            rw [heq, cylSet, ZFSet.mem_sep,
              tuples_eq_of_subset (N := (M.extend P hH).carrier)
                (subset_genericExtension P hH.one_mem) hX k]
            exact and_iff_right hy
          · exact (tag_ne_02' (hdet s _ _ hc' hpair)).elim
          · exact (tag_ne_12' (hdet s _ _ hc' hpair)).elim
        by_cases hval : apply (apply y (zfNat idx.val)) j = b
        · rw [fiberSlice_cylProd_pos hy idx hval]
          refine ⟨fun _ ↦ ⟨r, hr, P.le_refl r hr,
              (ensures_rectSet c).below (c.forest.le_iff.mp hru).2.2⟩, fun _ ↦ ?_⟩
          refine (forcesAt_iff_generics hr hEm hEN hsm
            (TransitiveModel.trans (tuples_mem _ hX _ hkm) hy)).mpr fun H hH hrH ↦ ?_
          obtain ⟨hdet, hev⟩ := hEval H hH
            (hH.upward (hH.upward (hH.upward hrH hu hru) hp hup) hp₀ hpp₀)
          obtain ⟨hsd, -⟩ := hdom_rk H hH (hH.upward (hH.upward hrH hu hru) hp hup)
          exact ⟨apply (val H E_name) s, pair_apply_mem hev.eFun hsd, (hct_eq H hH hrH).mpr hval⟩
        · rw [fiberSlice_cylProd_neg hy idx hval]
          refine ⟨fun hf ↦ ?_, fun hens ↦ ?_⟩
          · obtain ⟨H, hH, hrH⟩ := exists_generic M P hr
            obtain ⟨A₀, hpA, hyA⟩ := (forcesAt_iff_generics hr hEm hEN hsm
              (TransitiveModel.trans (tuples_mem _ hX _ hkm) hy)).mp hf H hH hrH
            obtain ⟨-, hev⟩ := hEval H hH
              (hH.upward (hH.upward (hH.upward hrH hu hru) hp hup) hp₀ hpp₀)
            have hAeq : A₀ = apply (val H E_name) s := (apply_eq_of_mem hev.eFun hpA).symm
            exact (hval ((hct_eq H hH hrH).mp (hAeq ▸ hyA))).elim
          · obtain ⟨α', hα', hins⟩ := hens
            obtain ⟨t, ht, hon⟩ := late_rectangle c (zfNat_mem_omega n)
              (c.forest.mem_power.mp hr) hα'
            exact (ZFSet.notMem_empty t (hins t ht hon)).elim
      · -- Case `neg`
        have hch_m : snocSeq s (zfNat 0) ∈ finSeqs ZFSet.omega.{u} :=
          snocSeq_mem_finSeqs hs (zfNat_mem_omega 0)
        have hchild_spec : ∀ H, ∀ hH : IsGeneric P H, u ∈ H →
            snocSeq s (zfNat 0) ∈ dom (val H E_name) ∧
            apply (val H r_name) (snocSeq s (zfNat 0)) ∈ apply (val H r_name) s ∧
            apply (val H E_name) s =
              neg (tuples M.carrier c.X (zfNat k))
                (apply (val H E_name) (snocSeq s (zfNat 0))) := by
          intro H hH huH
          have hpH := hH.upward huH hp hup
          obtain ⟨hdet, hev⟩ := hEval H hH (hH.upward hpH hp₀ hpp₀)
          obtain ⟨hsd, -⟩ := hdom_rk H hH hpH
          have hpair := hfc_truth hu h0m hfc H hH huH
          rcases hev.node s hsd with ⟨_, _, _, _, _, _, hc', -⟩ |
            ⟨-, hch, hrk, heq⟩ | ⟨hc', -⟩
          · exact (tag_ne_02' (hdet s _ _ hpair hc')).elim
          · rw [tuples_eq_of_subset (N := (M.extend P hH).carrier)
                (subset_genericExtension P hH.one_mem) hX k] at heq
            exact ⟨hch, hrk, heq⟩
          · exact (tag_ne_01' (hdet s _ _ hpair hc')).elim
        -- Pick a maximal antichain below `u` deciding `r_name(s ⌢ 0) = γ ∈ β`.
        have hU0_exists : ∃ B₀, Matches c n k E_name u (snocSeq s (zfNat 0)) B₀ :=
          hchild_matches hu hup hch_m fun H hH huH ↦ by
            obtain ⟨hch, hrk, _⟩ := hchild_spec H hH huH
            exact ⟨hch, (hdom_rk H hH (hH.upward huH hp hup)).2 hrk⟩
        obtain ⟨B₀, hB₀⟩ := hU0_exists
        have hnk := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (n + k))
        let B := rectProd c n k u \ B₀
        have hB_borel : B ∈ borel M.carrier c.X (zfNat (n + k)) := by
          have hBeq : B = rectProd c n k u ∩ neg (tuples M.carrier c.X (zfNat (n + k))) B₀ := by
            ext t
            rw [ZFSet.mem_sdiff, ZFSet.mem_inter, mem_neg]
            exact ⟨fun ⟨hr, hn⟩ ↦ ⟨hr, (mem_rectProd.mp hr).1, hn⟩, fun ⟨hr, _, hn⟩ ↦ ⟨hr, hn⟩⟩
          rw [hBeq]
          exact borel_inter hX hnk (rectProd_borel c hu) ((borel_closed hX hnk).compl B₀ hB₀.1)
        refine ⟨B, hB_borel, fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1, fun y hy r hr hru ↦ ?_⟩
        have hfib_eq : fiberSlice c n k B y =
            rectSet c n u ∩ neg (tuples M.carrier c.X (zfNat n)) (fiberSlice c n k B₀ y) := by
          ext x
          rw [mem_fiberSlice, ZFSet.mem_sdiff, ZFSet.mem_inter, mem_rectSet,
            mem_neg, mem_fiberSlice]
          refine ⟨fun ⟨hx, hr, hn⟩ ↦ ⟨⟨hx, by
              have h := (mem_rectProd.mp hr).2
              rwa [dropLast_concatTuple c.mem_X hx hy] at h⟩, hx, fun ⟨_, h⟩ ↦ hn h⟩,
            fun ⟨⟨hx, ho⟩, _, hn⟩ ↦ ⟨hx, mem_rectProd.mpr
              ⟨concatTuple_mem_tuples c.mem_X hx hy, by
                rwa [dropLast_concatTuple c.mem_X hx hy]⟩, fun h ↦ hn ⟨hx, h⟩⟩⟩
        have hfib_borel : fiberSlice c n k B₀ y ∈ borel M.carrier c.X (zfNat n) :=
          fiberSlice_borel c hy hB₀.1
        have hiff_neg : ∀ H, ∀ hH : IsGeneric P H, r ∈ H →
            (y ∈ apply (val H E_name) s ↔ y ∉ apply (val H E_name) (snocSeq s (zfNat 0))) := by
          intro H hH hrH
          obtain ⟨-, -, heq⟩ := hchild_spec H hH (hH.upward hrH hu hru)
          rw [heq, mem_neg]
          exact and_iff_right hy
        rw [hfib_eq]
        constructor
        · intro hf
          obtain ⟨r', hr'f, hr'r, hdec⟩ := resolved c (zfNat_mem_omega n) hfib_borel r
            (c.forest.mem_power.mp hr)
          have hr' : r' ∈ P.P := c.forest.mem_power.mpr hr'f
          have hr'le : P.Le r' r := c.forest.le_iff.mpr ⟨hr'f, c.forest.mem_power.mp hr, hr'r⟩
          rcases hdec with hens0 | hens_neg
          · exfalso
            have hf0 := ((hB₀.2.2 y hy r' hr' (hr'le.trans hru)).2 hens0)
            obtain ⟨H, hH, hr'H⟩ := exists_generic M P hr'
            have hrH := hH.upward hr'H hr hr'le
            obtain ⟨A₁, hpA₁, hyA₁⟩ := (forcesAt_iff_generics hr hEm hEN hsm
              (TransitiveModel.trans (tuples_mem _ hX _ hkm) hy)).mp hf H hH hrH
            obtain ⟨A₀, hpA₀, hyA₀⟩ := (forcesAt_iff_generics hr' hEm hEN
              (TransitiveModel.trans hFS hch_m)
              (TransitiveModel.trans (tuples_mem _ hX _ hkm) hy)).mp hf0 H hH hr'H
            obtain ⟨-, hev⟩ := hEval H hH
              (hH.upward (hH.upward (hH.upward hrH hu hru) hp hup) hp₀ hpp₀)
            rw [← apply_eq_of_mem hev.eFun hpA₁] at hyA₁
            rw [← apply_eq_of_mem hev.eFun hpA₀] at hyA₀
            exact (hiff_neg H hH hrH).mp hyA₁ hyA₀
          · exact ⟨r', hr', hr'le,
              ((ensures_rectSet c).below (c.forest.le_iff.mp (hr'le.trans hru)).2.2).inter
                hens_neg⟩
        · intro hens
          refine (forcesAt_iff_generics hr hEm hEN hsm
            (TransitiveModel.trans (tuples_mem _ hX _ hkm) hy)).mpr fun H hH hrH ↦ ?_
          have huH := hH.upward hrH hu hru
          have hpH := hH.upward huH hp hup
          obtain ⟨-, hev⟩ := hEval H hH (hH.upward hpH hp₀ hpp₀)
          obtain ⟨hsd, -⟩ := hdom_rk H hH hpH
          refine ⟨apply (val H E_name) s, pair_apply_mem hev.eFun hsd,
            (hiff_neg H hH hrH).mpr fun hy0 ↦ ?_⟩
          have hch_d : snocSeq s (zfNat 0) ∈ dom (val H E_name) := (hchild_spec H hH huH).1
          have hsm0 : snocSeq s (zfNat 0) ∈ M.carrier := TransitiveModel.trans hFS hch_m
          have hym : y ∈ M.carrier := TransitiveModel.trans (tuples_mem _ hX _ hkm) hy
          have hA₀m : apply (val H E_name) (snocSeq s (zfNat 0)) ∈ (M.extend P hH).carrier :=
            apply_mem (M := (M.extend P hH).carrier)
              (show val H E_name ∈ (M.extend P hH).carrier from ⟨E_name, hEm, hEN, rfl⟩)
              (subset_genericExtension P hH.one_mem hsm0)
          obtain ⟨A₀, hA₀mM, hA₀N, hA₀v⟩ := hA₀m
          have h1 : val H (opairName P.one (check P.one (snocSeq s (zfNat 0))) A₀) ∈
              val H E_name := by
            rw [val_opairName hH.one_mem, val_check hH.one_mem, hA₀v]
            exact pair_apply_mem hev.eFun hch_d
          have h2 : val H (check P.one y) ∈ val H A₀ := by
            rw [val_check hH.one_mem, hA₀v]; exact hy0
          obtain ⟨r₁, hr₁H, hfr₁⟩ := (truth_mem hH
            (opairName_mem P.one_mem (check_mem P.one_mem hsm0) hA₀mM)
            hEm (isName_opairName P.one_mem_P (isName_check P.one_mem_P _) hA₀N) hEN).mp h1
          obtain ⟨r₂, hr₂H, hfr₂⟩ := (truth_mem hH
            (check_mem P.one_mem hym) hA₀mM (isName_check P.one_mem_P y) hA₀N).mp h2
          obtain ⟨r', hr'H, hr'r, hr'1⟩ := hH.directed hrH hr₁H
          obtain ⟨r₃, hr₃H, hr₃', hr₃2⟩ := hH.directed hr'H hr₂H
          have hr₃ := hH.subset hr₃H
          have hr₃r := hr₃'.trans hr'r
          have hf0 : ForcesAt P E_name r₃ (snocSeq s (zfNat 0)) y :=
            fun q hq hqr ↦ ⟨q, hq, P.le_refl q hq, A₀, hA₀mM, hA₀N,
              ForcesMem.mono hfr₁ (hqr.trans (hr₃'.trans hr'1)),
              ForcesMem.mono hfr₂ (hqr.trans hr₃2)⟩
          obtain ⟨r₄, hr₄, hr₄3, hens0⟩ :=
            ((hB₀.2.2 y hy r₃ hr₃ (hr₃r.trans hru)).1 hf0)
          have hpos := positive_inter (zfNat_mem_omega n) hens0
            (hens.below (c.forest.le_iff.mp (hr₄3.trans hr₃r)).2.2)
            (compatible_self (c.forest.mem_power.mp hr₄))
          obtain ⟨t, -, -, -, ht⟩ := hpos ∅ (empty_mem M.carrier) (ZFSet.empty_subset _)
            ⟨∅, empty_mem M.carrier,
              ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
              fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
          exact (mem_neg.mp (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp ht).2).2).2
            (ZFSet.mem_inter.mp ht).1
      · -- Case `union`
        have hnk := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (n + k))
        have hBnk := borel_mem _ hX _ hnk
        have hchild_spec : ∀ H, ∀ hH : IsGeneric P H, u ∈ H →
            (∀ m ∈ ZFSet.omega.{u},
              snocSeq s m ∈ dom (val H E_name) ∧
              apply (val H r_name) (snocSeq s m) ∈ apply (val H r_name) s) ∧
            apply (val H E_name) s = ZFSet.sep
              (fun t ↦ ∃ m ∈ ZFSet.omega.{u}, t ∈ apply (val H E_name) (snocSeq s m))
              (tuples M.carrier c.X (zfNat k)) := by
          intro H hH huH
          have hpH := hH.upward huH hp hup
          obtain ⟨hdet, hev⟩ := hEval H hH (hH.upward hpH hp₀ hpp₀)
          obtain ⟨hsd, -⟩ := hdom_rk H hH hpH
          have hpair := hfc_truth hu h1m hfc H hH huH
          rcases hev.node s hsd with ⟨_, _, _, _, _, _, hc', -⟩ | ⟨hc', -⟩ |
            ⟨-, hch, heq⟩
          · exact (tag_ne_12' (hdet s _ _ hpair hc')).elim
          · exact (tag_ne_01' (hdet s _ _ hc' hpair)).elim
          · rw [tuples_eq_of_subset (N := (M.extend P hH).carrier)
                (subset_genericExtension P hH.one_mem) hX k] at heq
            exact ⟨hch, heq⟩
        have hrel_u : Definable2 M.carrier fun m B ↦ Matches c n k E_name u (snocSeq s m) B := by
          have hum : u ∈ M.carrier := TransitiveModel.trans hPm hu
          have hm3 := def_matches c n k hEm
          have hsn : Definable2 M.carrier fun y m ↦ y = snocSeq s m :=
            ((def_snocSeq (V := M.carrier)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hsm
              |>.of_iff fun _ _ ↦ by
                simp only [Function.comp_apply, envCons_zero, envCons_succ]
          have h1 : Definable2 M.carrier fun m B ↦
              ∃ s' ∈ M.carrier, s' = snocSeq s m ∧ Matches c n k E_name u s' B := by
            have hm2 : Definable2 M.carrier fun s' B ↦ Matches c n k E_name u s' B :=
              (hm3.spec hum).of_iff fun _ _ ↦ by
                simp only [envCons_zero, envCons_succ]
            zfdef [hsn, hm2]
          exact h1.of_iff fun ρ hρ ↦
            ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
             fun h ↦ ⟨snocSeq s (ρ 0), snocSeq_mem hsm (hρ 0), rfl, h⟩⟩
        obtain ⟨f, hfm, hff, hfm_spec⟩ := exists_selector_of_definable hω hBnk hrel_u
          fun m hm ↦ by
            obtain ⟨Bm, hBm⟩ := hchild_matches hu hup (snocSeq_mem_finSeqs hs hm) fun H hH huH ↦ by
              obtain ⟨hch, _⟩ := hchild_spec H hH huH
              exact ⟨(hch m hm).1, (hdom_rk H hH (hH.upward huH hp hup)).2 (hch m hm).2⟩
            exact ⟨Bm, hBm.1, hBm⟩
        let B := ZFSet.sUnion (ran f)
        have hB_borel : B ∈ borel M.carrier c.X (zfNat (n + k)) :=
          (borel_closed hX hnk).join (ran f) (ran_mem hfm)
            (fun z hz ↦ by
              obtain ⟨m, hm⟩ := mem_ran.mp hz; exact (ZFSet.pair_mem_prod.mp (hff.1 hm)).2)
            (countable_range hω isCountableIn_omega hfm hff)
        have hB_sub : B ⊆ rectProd c n k u := fun t ht ↦ by
          obtain ⟨A, hA, htA⟩ := ZFSet.mem_sUnion.mp ht
          obtain ⟨m, hm⟩ := mem_ran.mp hA
          have hmw := (ZFSet.pair_mem_prod.mp (hff.1 hm)).1
          have hAeq : A = apply f m := (apply_eq_of_mem (isFunction_of_isFunc hff) hm).symm
          exact (hfm_spec m hmw).2.1 (hAeq ▸ htA)
        refine ⟨B, hB_borel, hB_sub, fun y hy r hr hru ↦ ?_⟩
        have hfib_sub {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u}) :
            fiberSlice c n k (apply f m) y ⊆ fiberSlice c n k B y := fun x hx ↦
          let ⟨hxt, hct⟩ := mem_fiberSlice.mp hx
          mem_fiberSlice.mpr ⟨hxt, ZFSet.mem_sUnion.mpr
            ⟨apply f m, mem_ran.mpr ⟨m, graph hff hm⟩, hct⟩⟩
        have hiff_un : ∀ H, ∀ hH : IsGeneric P H, r ∈ H →
            (y ∈ apply (val H E_name) s ↔
              ∃ m ∈ ZFSet.omega.{u}, y ∈ apply (val H E_name) (snocSeq s m)) := by
          intro H hH hrH
          obtain ⟨-, heq⟩ := hchild_spec H hH (hH.upward hrH hu hru)
          rw [heq, ZFSet.mem_sep]
          exact and_iff_right hy
        constructor
        · intro hf
          obtain ⟨H, hH, hrH⟩ := exists_generic M P hr
          obtain ⟨A₁, hpA₁, hyA₁⟩ := (forcesAt_iff_generics hr hEm hEN hsm
            (TransitiveModel.trans (tuples_mem _ hX _ hkm) hy)).mp hf H hH hrH
          have huH := hH.upward hrH hu hru
          obtain ⟨hch, -⟩ := hchild_spec H hH huH
          obtain ⟨-, hev⟩ := hEval H hH (hH.upward (hH.upward huH hp hup) hp₀ hpp₀)
          rw [← apply_eq_of_mem hev.eFun hpA₁] at hyA₁
          obtain ⟨m, hm, hym'⟩ := (hiff_un H hH hrH).mp hyA₁
          have hsmm : snocSeq s m ∈ M.carrier := snocSeq_mem hsm (TransitiveModel.trans hω hm)
          have hym : y ∈ M.carrier := TransitiveModel.trans (tuples_mem _ hX _ hkm) hy
          have hAm : apply (val H E_name) (snocSeq s m) ∈ (M.extend P hH).carrier :=
            apply_mem (M := (M.extend P hH).carrier)
              (show val H E_name ∈ (M.extend P hH).carrier from ⟨E_name, hEm, hEN, rfl⟩)
              (subset_genericExtension P hH.one_mem hsmm)
          obtain ⟨Am, hAmM, hAmN, hAmv⟩ := hAm
          have h1 : val H (opairName P.one (check P.one (snocSeq s m)) Am) ∈ val H E_name := by
            rw [val_opairName hH.one_mem, val_check hH.one_mem, hAmv]
            exact pair_apply_mem hev.eFun (hch m hm).1
          have h2 : val H (check P.one y) ∈ val H Am := by
            rw [val_check hH.one_mem, hAmv]; exact hym'
          obtain ⟨r₁, hr₁H, hfr₁⟩ := (truth_mem hH
            (opairName_mem P.one_mem (check_mem P.one_mem hsmm) hAmM)
            hEm (isName_opairName P.one_mem_P (isName_check P.one_mem_P _) hAmN) hEN).mp h1
          obtain ⟨r₂, hr₂H, hfr₂⟩ := (truth_mem hH
            (check_mem P.one_mem hym) hAmM (isName_check P.one_mem_P y) hAmN).mp h2
          obtain ⟨r', hr'H, hr'r, hr'1⟩ := hH.directed hrH hr₁H
          obtain ⟨r₃, hr₃H, hr₃', hr₃2⟩ := hH.directed hr'H hr₂H
          have hr₃ := hH.subset hr₃H
          have hr₃r := hr₃'.trans hr'r
          have hfm_at : ForcesAt P E_name r₃ (snocSeq s m) y :=
            fun q hq hqr ↦ ⟨q, hq, P.le_refl q hq, Am, hAmM, hAmN,
              ForcesMem.mono hfr₁ (hqr.trans (hr₃'.trans hr'1)),
              ForcesMem.mono hfr₂ (hqr.trans hr₃2)⟩
          obtain ⟨r₄, hr₄, hr₄3, hens_m⟩ :=
            ((hfm_spec m hm).2.2 y hy r₃ hr₃ (hr₃r.trans hru)).1 hfm_at
          exact ⟨r₄, hr₄, hr₄3.trans hr₃r, hens_m.mono (hfib_sub hm)⟩
        · intro hens
          refine ForcesAt.of_dense fun r₁ hr₁ hr₁r ↦ ?_
          by_contra! hno
          have hn := TransitiveModel.trans hω (zfNat_mem_omega n)
          have hBn := borel_mem _ hX _ hn
          let S := ZFSet.sep (fun A ↦ ∃ m ∈ ZFSet.omega.{u},
            A = fiberSlice c n k (apply f m) y) (borel M.carrier c.X (zfNat n))
          have hrel_S : Definable2 M.carrier fun A m ↦ A = fiberSlice c n k (apply f m) y :=
            def_fiberSlice_app c n k hfm
              (TransitiveModel.trans (tuples_mem _ hX _ hkm) hy)
          have hSm : S ∈ M.carrier := sep_mem_of_definable (by zfdef [hrel_S]) hBn
          have hSc : IsCountableIn M.carrier S :=
            SouslinPair.countable_of_relation hSm hω isCountableIn_omega
              (R := fun A m ↦ A = fiberSlice c n k (apply f m) y) hrel_S
              (fun _ hA ↦ (ZFSet.mem_sep.mp hA).2)
              (fun _ _ _ _ _ _ h1 h2 ↦ h1.trans h2.symm)
          have hom : Ensures c (zfNat n) r₁
              (neg (tuples M.carrier c.X (zfNat n)) (ZFSet.sUnion S)) := by
            refine omit_union c hn (TransitiveModel.trans hPm hr₁) hSm hSc fun A hA ↦ ?_
            obtain ⟨m, hm, rfl⟩ := (ZFSet.mem_sep.mp hA).2
            have hfb : fiberSlice c n k (apply f m) y ∈ borel M.carrier c.X (zfNat n) :=
              fiberSlice_borel c hy (hfm_spec m hm).1
            refine (resolved c (zfNat_mem_omega n) hfb).omit (zfNat_mem_omega n)
              (c.forest.mem_power.mp hr₁)
              (TransitiveModel.trans hBn hfb) fun r₂ hr₂f hr₂1 hens_m ↦ ?_
            have hr₂ : r₂ ∈ P.P := c.forest.mem_power.mpr hr₂f
            have hr₂le : P.Le r₂ r₁ := c.forest.le_iff.mpr ⟨hr₂f, c.forest.mem_power.mp hr₁, hr₂1⟩
            have hfm_at := ((hfm_spec m hm).2.2 y hy r₂ hr₂ (hr₂le.trans (hr₁r.trans hru))).2 hens_m
            have hfs_at : ForcesAt P E_name r₂ s y :=
              (forcesAt_iff_generics hr₂ hEm hEN hsm
                (TransitiveModel.trans (tuples_mem _ hX _ hkm) hy)).mpr fun H hH hr₂H ↦ by
                have hrH := hH.upward hr₂H hr (hr₂le.trans hr₁r)
                have huH := hH.upward hrH hu hru
                obtain ⟨-, hev⟩ := hEval H hH (hH.upward (hH.upward huH hp hup) hp₀ hpp₀)
                obtain ⟨hsd, -⟩ := hdom_rk H hH (hH.upward huH hp hup)
                have hsmm : snocSeq s m ∈ M.carrier :=
                  snocSeq_mem hsm (TransitiveModel.trans hω hm)
                obtain ⟨Am, hpAm, hyAm⟩ := (forcesAt_iff_generics hr₂ hEm hEN hsmm
                  (TransitiveModel.trans (tuples_mem _ hX _ hkm) hy)).mp hfm_at H hH hr₂H
                have hch := (hchild_spec H hH huH).1 m hm
                rw [← apply_eq_of_mem hev.eFun hpAm] at hyAm
                exact ⟨apply (val H E_name) s, pair_apply_mem hev.eFun hsd,
                  (hiff_un H hH hrH).mpr ⟨m, hm, hyAm⟩⟩
            exact hno r₂ hr₂ hr₂le hfs_at
          have hpos := positive_inter (zfNat_mem_omega n)
            (hens.below (c.forest.le_iff.mp hr₁r).2.2) hom
            (compatible_self (c.forest.mem_power.mp hr₁))
          obtain ⟨t, -, -, -, ht⟩ := hpos ∅ (empty_mem M.carrier) (ZFSet.empty_subset _)
            ⟨∅, empty_mem M.carrier,
              ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
              fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
          obtain ⟨htB, htN⟩ := ZFSet.mem_inter.mp ht
          obtain ⟨hxt, hct⟩ := mem_fiberSlice.mp htB
          obtain ⟨A, hA, hct_A⟩ := ZFSet.mem_sUnion.mp hct
          obtain ⟨m, hm⟩ := mem_ran.mp hA
          have hmw := (ZFSet.pair_mem_prod.mp (hff.1 hm)).1
          have hAeq : A = apply f m := (apply_eq_of_mem (isFunction_of_isFunc hff) hm).symm
          exact (mem_neg.mp htN).2 (ZFSet.mem_sUnion.mpr
            ⟨fiberSlice c n k (apply f m) y,
              ZFSet.mem_sep.mpr ⟨fiberSlice_borel c hy (hfm_spec m hmw).1, m, hmw, rfl⟩,
              mem_fiberSlice.mpr ⟨hxt, hAeq ▸ hct_A⟩⟩)
  exact hmain

/-- Helper: every countable subset of a ground set `X` in a ccc extension is covered
by a ground countable subset of `X`. -/
private theorem ccc_subset_ground_countable {P : ForcingPoset M.carrier}
    (hccc : HasCCC M.carrier P) (hG : IsGeneric P G)
    {X D : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hD : D ∈ (M.extend P hG).carrier) (hDX : D ⊆ X)
    (hDc : IsCountableIn (M.extend P hG).carrier D) :
    ∃ D₀ ∈ M.carrier, D₀ ⊆ X ∧ IsCountableIn M.carrier D₀ ∧ D ⊆ D₀ := by
  by_cases hne : ∃ d₀ ∈ D, True
  · obtain ⟨d₀, hd₀, -⟩ := hne
    let V' := (M.extend P hG).carrier
    have hMN : M.carrier ⊆ V' := subset_genericExtension P hG.one_mem
    obtain ⟨g, hgm, hgfunc, hginj⟩ := hDc
    have hrel : Definable2 V' fun m x ↦
        (∃ z ∈ D, ZFSet.pair z m ∈ g ∧ x = z) ∨
        ((∀ z ∈ D, ZFSet.pair z m ∉ g) ∧ x = d₀) := by
      have hd₀m : d₀ ∈ V' := TransitiveModel.trans hD hd₀
      zfdef
    obtain ⟨f, hfm, hff, hfspec⟩ := exists_selector_of_definable (hMN omega_mem) hD hrel
      fun m _ ↦ by
        by_cases h : ∃ z ∈ D, ZFSet.pair z m ∈ g
        · obtain ⟨z, hzD, hzg⟩ := h; exact ⟨z, hzD, .inl ⟨z, hzD, hzg, rfl⟩⟩
        · push Not at h; exact ⟨d₀, hd₀, .inr ⟨h, rfl⟩⟩
    have hfX : ZFSet.IsFunc ZFSet.omega.{u} X f :=
      ⟨fun z hz ↦ by
        obtain ⟨m, hm, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hm, hDX hx⟩, hff.2⟩
    obtain ⟨F, hFm, hFfun, hFdom, hFcnt, hFhit⟩ :=
      ccc_countable_approx M P hccc hG omega_mem hX hfm hfX
    refine ⟨ZFSet.sUnion (ran F), sUnion_mem (ran_mem hFm), ?_, ?_, ?_⟩
    · intro x hx
      obtain ⟨Y, hY, hxY⟩ := ZFSet.mem_sUnion.mp hx
      obtain ⟨m, hm⟩ := mem_ran.mp hY
      have hmw : m ∈ ZFSet.omega.{u} := hFdom ▸ mem_dom.mpr ⟨Y, hm⟩
      exact (hFcnt m hmw).1 ((apply_eq_of_mem hFfun hm).symm ▸ hxY)
    · refine isCountableIn_sUnion_of_isCountableIn (ran_mem hFm) ?_ ?_
      · have hFf : ZFSet.IsFunc ZFSet.omega.{u} (ran F) F :=
          ⟨fun z hz ↦ by
            obtain ⟨m, y, rfl⟩ := hFfun.1 z hz
            exact ZFSet.pair_mem_prod.mpr ⟨hFdom ▸ mem_dom.mpr ⟨y, hz⟩, mem_ran.mpr ⟨m, hz⟩⟩,
           fun m hm ↦ ⟨apply F m, pair_apply_mem hFfun (hFdom.symm ▸ hm),
            fun y hy ↦ (apply_eq_of_mem hFfun hy).symm⟩⟩
        exact countable_range omega_mem isCountableIn_omega hFm hFf
      · intro Y hY
        obtain ⟨m, hm⟩ := mem_ran.mp hY
        have hmw : m ∈ ZFSet.omega.{u} := hFdom ▸ mem_dom.mpr ⟨Y, hm⟩
        exact (apply_eq_of_mem hFfun hm) ▸ (hFcnt m hmw).2
    · intro z hz
      let m := apply g z
      have hmw := apply_mem_codomain hgfunc hz
      have hzg := graph hgfunc hz
      have hfm_eq : apply f m = z := by
        rcases hfspec m hmw with ⟨x, hxD, hxg, he⟩ | ⟨hnone, -⟩
        · exact he.trans (hginj x hxD z hz m hmw hxg hzg)
        · exact (hnone z hz hzg).elim
      exact ZFSet.mem_sUnion.mpr ⟨apply F m,
        mem_ran.mpr ⟨m, pair_apply_mem hFfun (hFdom.symm ▸ hmw)⟩,
        hfm_eq ▸ hFhit m hmw⟩
  · have hDe : D = ∅ := ZFSet.ext fun x ↦
      ⟨fun hx ↦ (hne ⟨x, hx, trivial⟩).elim, fun hx ↦ (ZFSet.notMem_empty x hx).elim⟩
    rw [hDe]
    exact ⟨∅, empty_mem M.carrier, ZFSet.empty_subset _,
      ⟨∅, empty_mem M.carrier, ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, ZFSet.empty_subset _⟩

/-- Helper: ground relation recording `Ensures c (zfNat n) r (fiberSlice c n k B y)`. -/
private def fiberEnsRel (c : Construction M.carrier) (n k : ℕ) : ZFSet.{u} :=
  let borel_nk := borel M.carrier c.X (zfNat (n + k))
  let tuples_k := tuples M.carrier c.X (zfNat k)
  let P := (extraZero c n).P
  ZFSet.sep (fun z ↦ ∃ B ∈ borel_nk, ∃ y ∈ tuples_k, ∃ r ∈ P,
    z = ZFSet.pair B (ZFSet.pair y r) ∧ Ensures c (zfNat n) r (fiberSlice c n k B y))
    (ZFSet.prod borel_nk (ZFSet.prod tuples_k P))

/-- Helper: `fiberEnsRel` belongs to `M.carrier`. -/
private theorem fiberEnsRel_mem (c : Construction M.carrier) (n k : ℕ) :
    fiberEnsRel c n k ∈ M.carrier := by
  have hX := c.mem_X
  have hn : zfNat.{u} n ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
  have hk : zfNat.{u} k ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega k)
  have hnk : zfNat.{u} (n + k) ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (n + k))
  have hTn := tuples_mem _ hX _ hn
  have hTk := tuples_mem _ hX _ hk
  have hBnk := borel_mem _ hX _ hnk
  have hPm := (extraZero c n).P_mem
  have hens := def_ensures c hn
  have hct_def : Definable3 M.carrier fun t x y ↦ t = concatTuple n k x y := by
    have hfn : Definable1 M.carrier IsFunction :=
      (Delta0Pred.isFunction (TransitiveModel.trans (M := M.carrier))
        (TransitiveModel.nonempty (M := M.carrier)) 0).toDefinable
    have hbuild : ∀ m : ℕ, m ≤ n + k →
        Definable3 M.carrier fun t x y ↦
          ∀ i ∈ zfNat m, ZFSet.pair i (apply (concatTuple n k x y) i) ∈ t := by
      intro m hm
      induction m with
      | zero =>
        exact (Delta0Pred.eq TransitiveModel.nonempty 0 0).toDefinable.of_iff fun _ _ ↦ by
          simp [zfNat]
      | succ m ih =>
        have hmm : zfNat.{u} m ∈ M.carrier :=
          TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega m)
        have hstep : Definable3 M.carrier fun t x y ↦
            if m < n then ZFSet.pair (zfNat m) (apply x (zfNat m)) ∈ t
            else ZFSet.pair (zfNat m) (apply y (zfNat (m - n))) ∈ t := by
          split_ifs with hlt
          · have h1 : Definable3 M.carrier fun t x _ ↦
                ∃ v ∈ M.carrier, v = apply x (zfNat m) ∧ ZFSet.pair (zfNat m) v ∈ t := by
              zfdef [def_app (V := M.carrier), app_mem (V := M.carrier)]
            exact h1.of_iff fun ρ hρ ↦
              ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
               fun h ↦ ⟨apply (ρ 1) (zfNat m), app_mem (ρ 1) (hρ 1) _ hmm, rfl, h⟩⟩
          · have hmn : zfNat.{u} (m - n) ∈ M.carrier :=
              TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (m - n))
            have h1 : Definable3 M.carrier fun t _ y ↦
                ∃ v ∈ M.carrier, v = apply y (zfNat (m - n)) ∧ ZFSet.pair (zfNat m) v ∈ t := by
              zfdef [def_app (V := M.carrier), app_mem (V := M.carrier)]
            exact h1.of_iff fun ρ hρ ↦
              ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
               fun h ↦ ⟨apply (ρ 2) (zfNat (m - n)), app_mem (ρ 2) (hρ 2) _ hmn, rfl, h⟩⟩
        have heq_m : ∀ x y, apply (concatTuple n k x y) (zfNat m) =
            if m < n then apply x (zfNat m) else apply y (zfNat (m - n)) := fun x y ↦ by
          change apply (zfFinSeq (n + k) fun i : Fin (n + k) ↦
            if i.val < n then apply x (zfNat i.val) else apply y (zfNat (i.val - n)))
            (zfNat m) = _
          exact tuple_apply (f := fun i : Fin (n + k) ↦
            if i.val < n then apply x (zfNat i.val) else apply y (zfNat (i.val - n))) ⟨m, hm⟩
        exact ((ih (Nat.le_of_succ_le hm)).and hstep).of_iff fun ρ _ ↦ by
          simp only [zfNat, ZFSet.mem_insert_iff]
          constructor
          · rintro ⟨h1, h2⟩ i (rfl | hi)
            · rw [heq_m]; split_ifs with hlt <;> simpa [hlt] using h2
            · exact h1 i hi
          · intro h
            refine ⟨fun i hi ↦ h i (.inr hi), ?_⟩
            have hm' := h (zfNat m) (.inl rfl)
            rw [heq_m] at hm'
            split_ifs with hlt <;> simpa [hlt] using hm'
    have hd : Definable3 M.carrier fun t x y ↦
        IsFunction t ∧ dom t = zfNat (n + k) ∧
          ∀ i ∈ zfNat (n + k), ZFSet.pair i (apply (concatTuple n k x y) i) ∈ t := by
      zfdef [hfn, hbuild (n + k) le_rfl]
    refine hd.of_iff fun ρ _ ↦ ?_
    let f : Fin (n + k) → ZFSet.{u} := fun i ↦
      if i.val < n then apply (ρ 1) (zfNat i.val) else apply (ρ 2) (zfNat (i.val - n))
    have hcf : IsFunction (concatTuple n k (ρ 1) (ρ 2)) := isFunction_zfFinSeq f
    have hdomf : dom (concatTuple n k (ρ 1) (ρ 2)) = zfNat (n + k) := dom_zfFinSeq f
    constructor
    · rintro ⟨htf, hdom, hall⟩
      refine ZFSet.ext fun z ↦ ?_
      constructor
      · intro hz
        obtain ⟨i, v, rfl⟩ := htf.1 z hz
        have hi : i ∈ zfNat (n + k) := hdom ▸ mem_dom.mpr ⟨v, hz⟩
        obtain ⟨j, rfl⟩ := index_cases hi
        have hveq := htf.2 (zfNat j.val) v _ hz (hall (zfNat j.val) hi)
        rw [hveq]
        have happ : apply (concatTuple n k (ρ 1) (ρ 2)) (zfNat j.val) = f j :=
          tuple_apply (f := f) j
        rw [happ]; exact mem_zfFinSeq_iff.mpr ⟨j, rfl⟩
      · intro hz
        obtain ⟨j, rfl⟩ := mem_zfFinSeq_iff.mp hz
        have happ : apply (concatTuple n k (ρ 1) (ρ 2)) (zfNat j.val) = f j :=
          tuple_apply (f := f) j
        have hmem := hall (zfNat j.val) (index_mem j)
        rw [happ] at hmem; exact hmem
    · intro heq
      change ρ 0 = concatTuple n k (ρ 1) (ρ 2) at heq
      rw [heq]
      refine ⟨hcf, hdomf, fun i hi ↦ ?_⟩
      obtain ⟨j, rfl⟩ := index_cases hi
      have happ : apply (concatTuple n k (ρ 1) (ρ 2)) (zfNat j.val) = f j :=
        tuple_apply (f := f) j
      rw [happ]; exact mem_zfFinSeq_iff.mpr ⟨j, rfl⟩
  have hfib_def : Definable3 M.carrier fun B y F ↦ F = fiberSlice c n k B y := by
    have h1 : Definable3 M.carrier fun B y F ↦
        ∀ x ∈ M.carrier, x ∈ F ↔ x ∈ tuples M.carrier c.X (zfNat n) ∧
          ∃ t ∈ M.carrier, t = concatTuple n k x y ∧ t ∈ B := by
      zfdef [hct_def]
    exact h1.of_iff fun ρ hρ ↦ by
      have hfm : fiberSlice c n k (ρ 0) (ρ 1) ∈ M.carrier := by
        have hsd : Definable1 M.carrier fun x ↦
            ∃ t ∈ M.carrier, t = concatTuple n k x (ρ 1) ∧ t ∈ ρ 0 :=
          (DefinablePred.ex (((hct_def.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec (hρ 1)).and
            (Delta0Pred.mem_const (hρ 0) 0).toDefinable)).of_iff fun _ _ ↦ by
              simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact sep_mem_of_definable (hsd.of_iff fun ρ' hρ' ↦
          ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
           fun h ↦ ⟨concatTuple n k (ρ' 0) (ρ 1), concatTuple_mem n k (hρ' 0) (hρ 1), rfl, h⟩⟩)
          hTn
      constructor
      · intro hall
        refine ZFSet.ext fun x ↦ ?_
        constructor
        · intro hx
          obtain ⟨hxt, _, _, rfl, hB⟩ := (hall x (TransitiveModel.trans (hρ 2) hx)).mp hx
          exact mem_fiberSlice.mpr ⟨hxt, hB⟩
        · intro hx
          obtain ⟨hxt, hB⟩ := mem_fiberSlice.mp hx
          exact (hall x (TransitiveModel.trans hfm hx)).mpr
            ⟨hxt, concatTuple n k x (ρ 1),
              concatTuple_mem n k (TransitiveModel.trans hTn hxt) (hρ 1), rfl, hB⟩
      · intro heq x hx
        rw [heq, mem_fiberSlice]
        exact and_congr_right fun _ ↦
          ⟨fun h ↦ ⟨concatTuple n k x (ρ 1), concatTuple_mem n k hx (hρ 1), rfl, h⟩,
           fun ⟨_, _, rfl, h⟩ ↦ h⟩
  have h1 : Definable1 M.carrier fun z ↦
      ∃ B ∈ borel M.carrier c.X (zfNat (n + k)),
      ∃ y ∈ tuples M.carrier c.X (zfNat k),
      ∃ r ∈ (extraZero c n).P,
        z = ZFSet.pair B (ZFSet.pair y r) ∧
        ∃ F ∈ M.carrier, F = fiberSlice c n k B y ∧ Ensures c (zfNat n) r F := by
    zfdef [hfib_def, hens]
  have hdef : Definable1 M.carrier fun z ↦
      ∃ B ∈ borel M.carrier c.X (zfNat (n + k)),
      ∃ y ∈ tuples M.carrier c.X (zfNat k),
      ∃ r ∈ (extraZero c n).P,
        z = ZFSet.pair B (ZFSet.pair y r) ∧ Ensures c (zfNat n) r (fiberSlice c n k B y) :=
    h1.of_iff fun _ _ ↦
      exists_congr fun B ↦ and_congr_right fun hB ↦
      exists_congr fun y ↦ and_congr_right fun hy ↦
      exists_congr fun r ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ by
        have hfm : fiberSlice c n k B y ∈ M.carrier := by
          have hym := TransitiveModel.trans hTk hy
          have hsd : Definable1 M.carrier fun x ↦
              ∃ t ∈ M.carrier, t = concatTuple n k x y ∧ t ∈ B :=
            (DefinablePred.ex (((hct_def.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hym).and
              (Delta0Pred.mem_const (TransitiveModel.trans hBnk hB) 0).toDefinable)).of_iff
              fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]
          exact sep_mem_of_definable (hsd.of_iff fun ρ' hρ' ↦
            ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
             fun h ↦ ⟨concatTuple n k (ρ' 0) y, concatTuple_mem n k (hρ' 0) hym, rfl, h⟩⟩) hTn
        exact ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨fiberSlice c n k B y, hfm, rfl, h⟩⟩
  exact sep_mem_of_definable hdef (prod_mem hBnk (prod_mem hTk hPm))

/-- Helper: ground relation recording `Ensures c (zfNat (n + k)) p B`. -/
private def prodEnsRel (c : Construction M.carrier) (n k : ℕ) : ZFSet.{u} :=
  let Q := (extraZero c (n + k)).P
  let borel_nk := borel M.carrier c.X (zfNat (n + k))
  ZFSet.sep (fun z ↦ ∃ p ∈ Q, ∃ B ∈ borel_nk,
    z = ZFSet.pair p B ∧ Ensures c (zfNat (n + k)) p B)
    (ZFSet.prod Q borel_nk)

/-- Helper: `prodEnsRel` belongs to `M.carrier`. -/
private theorem prodEnsRel_mem (c : Construction M.carrier) (n k : ℕ) :
    prodEnsRel c n k ∈ M.carrier := by
  have hnk : zfNat.{u} (n + k) ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (n + k))
  have hBnk := borel_mem _ c.mem_X _ hnk
  have hQm := (extraZero c (n + k)).P_mem
  have hens := def_ensures c hnk
  have hdef : Definable1 M.carrier fun z ↦
      ∃ p ∈ (extraZero c (n + k)).P, ∃ B ∈ borel M.carrier c.X (zfNat (n + k)),
        z = ZFSet.pair p B ∧ Ensures c (zfNat (n + k)) p B := by
    zfdef [hens]
  exact sep_mem_of_definable hdef (prod_mem hQm hBnk)

set_option linter.longDeclaration false in
/-- Helper: `FullThetaTower.zero'` for any construction `c : Construction M.carrier`. -/
def FullThetaTower.zero' (c : Construction M.carrier) : FullThetaTower M c.X where
  order := extraZero c
  forget := forgetZero c
  ccc := extraZero_ccc c
  proj := hasProjection_extraZero c
  quotient := fun n G hG k ↦ by
    let P := extraZero c n
    let Q := extraZero c (n + k)
    let V' := (M.extend P hG).carrier
    have hMN : M.carrier ⊆ V' := subset_genericExtension P hG.one_mem
    have hX : c.X ∈ M.carrier := c.mem_X
    have hPos_m : positives V' c.X (zfNat k) ∈ V' :=
      positives_mem (hMN hX)
        (hMN (TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega k)))
    have hQC_m : quotientCarrier P Q (forgetZero c n k) G ∈ V' :=
      (quotientPoset P Q (forgetZero c n k) (hasProjection_extraZero c n k) hG).P_mem
    have hGm : genericSet P G ∈ V' := genericSet_mem_genericExtension P hG.toIsFilter
    cases k with
    | zero =>
      have hone_qc : Q.one ∈ quotientCarrier P Q (forgetZero c n 0) G :=
        (mem_quotientCarrier (hπ := hasProjection_extraZero c n 0) hG).mpr
          ⟨Q.one_mem_P, by
            have heq : apply (forgetZero c n 0) Q.one = P.one := by
              rw [apply_forgetZero c Q.one_mem_P]
              refine func_ext (dropLast_func (c.forest.mem_power.mp Q.one_mem_P))
                (c.forest.mem_power.mp P.one_mem_P) fun i hi ↦ ?_
              obtain ⟨j, rfl⟩ := index_cases hi
              rw [apply_dropLast (c.forest.mem_power.mp Q.one_mem_P) hi]
              change apply (zfFinSeq (n + 0) fun _ ↦ rndBinSeqs) (zfNat j.val) =
                apply (zfFinSeq n fun _ ↦ rndBinSeqs) (zfNat j.val)
              rw [tuple_apply (i := ⟨j.val, by omega⟩), tuple_apply (i := j)]
            rw [heq]; exact hG.one_mem⟩
      let e := ZFSet.prod (positives V' c.X (zfNat 0)) {Q.one}
      refine ⟨e, prod_mem hPos_m (singleton_mem (hMN Q.one_mem)), ?_, fun A hA B hB _ ↦ ?_⟩
      · refine ⟨fun z hz ↦ by
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
            exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_singleton.mp hb) ▸ hone_qc⟩,
          fun a ha ↦ ⟨Q.one, ZFSet.mem_prod.mpr ⟨a, ha, Q.one, ZFSet.mem_singleton.mpr rfl, rfl⟩,
            fun y hy ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
      · have hsub0 {S : ZFSet.{u}} (hS : S ∈ positives V' c.X (zfNat 0)) : S = {∅} := by
          have hSsub := borel_sub (hMN hX)
            (hMN (TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega 0)))
            (mem_positives.mp hS).1
          obtain ⟨t, ht, _, _, htS⟩ := (mem_positives.mp hS).2 ∅ (empty_mem V')
            (ZFSet.empty_subset _) ⟨∅, empty_mem V',
              ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
              fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
          have hte : t = ∅ := ZFSet.ext fun z ↦
            ⟨fun hz ↦ by
              obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp
                (((mem_tuples (hMN hX) (zfNat_mem_omega 0)).mp ht).1 hz)
              exact (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim,
             fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
          refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ (ZFSet.mem_singleton.mp hz) ▸ hte ▸ htS⟩
          refine ZFSet.mem_singleton.mpr (ZFSet.ext fun w ↦
            ⟨fun hw ↦ by
              obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp
                (((mem_tuples (hMN hX) (zfNat_mem_omega 0)).mp (hSsub hz)).1 hw)
              exact (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim,
             fun hw ↦ (ZFSet.notMem_empty w hw).elim⟩)
        rw [hsub0 hA, hsub0 hB]
        have hself : ({∅} : ZFSet.{u}) ∩ {∅} = {∅} :=
          ZFSet.ext fun x ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).1, fun h ↦ ZFSet.mem_inter.mpr ⟨h, h⟩⟩
        rw [hself, ← hsub0 hA]
        exact (mem_positives.mp hA).2
    | succ k' =>
      let k := k' + 1
      have hk_w : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
      have h0k : (∅ : ZFSet.{u}) ∈ zfNat k := zfNat_mem_iff.mpr (Nat.zero_lt_succ k')
      have hnk : zfNat.{u} (n + k) ∈ M.carrier :=
        TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (n + k))
      have hk_m : zfNat.{u} k ∈ M.carrier := TransitiveModel.trans (M := M.carrier) omega_mem hk_w
      have hBnk : borel M.carrier c.X (zfNat (n + k)) ∈ M.carrier := borel_mem _ hX _ hnk
      have hTk : tuples M.carrier c.X (zfNat k) ∈ M.carrier := tuples_mem _ hX _ hk_m
      have hER : prodEnsRel c n k ∈ V' := hMN (prodEnsRel_mem c n k)
      have hFR : fiberEnsRel c n k ∈ V' := hMN (fiberEnsRel_mem c n k)
      have hBnkV : borel M.carrier c.X (zfNat (n + k)) ∈ V' := hMN hBnk
      have hTkV : tuples M.carrier c.X (zfNat k) ∈ V' := hMN hTk
      let Good (A p : ZFSet.{u}) : Prop :=
        ∃ B ∈ borel M.carrier c.X (zfNat (n + k)),
          ZFSet.pair p B ∈ prodEnsRel c n k ∧
          ∀ y ∈ tuples M.carrier c.X (zfNat k),
            y ∈ A ↔ ∃ r ∈ genericSet P G, ZFSet.pair B (ZFSet.pair y r) ∈ fiberEnsRel c n k
      have hGood_def : Definable2 V' Good := by unfold Good; zfdef
      have hGood_exists : ∀ A ∈ positives V' c.X (zfNat k),
          ∃ p ∈ quotientCarrier P Q (forgetZero c n k) G, Good A p := by
        intro A hA
        have hAb := (mem_positives.mp hA).1
        have hAp := (mem_positives.mp hA).2
        have hreal : ∀ t ∈ tuples V' c.X (zfNat k), apply (apply t ∅) ∅ ∈ ZFSet.omega.{u} := by
          intro t ht
          have htf := (mem_tuples (hMN hX) hk_w).mp ht
          have hxt := apply_mem_codomain htf h0k
          have hcf := (mem_cantorRealsIn.mp (c.points hxt)).2
          have hbit := apply_mem_codomain hcf (zfNat_mem_omega 0)
          obtain ⟨b, hb⟩ := index_cases hbit
          change apply (apply t ∅) (zfNat 0) ∈ ZFSet.omega.{u}
          rw [hb]; exact zfNat_mem_omega b.val
        obtain ⟨C, hCm, hCsub, hCdet, E, hEm, α, hαm, r, hrm, hev, hrt, hvl⟩ :=
          exists_code_of_borel (hMN hX) hk_w h0k hreal hAb
        have hαM : α ∈ M.carrier := (isOrdinal_mem_genericExtension_iff hG hev.ord).mp hαm
        obtain ⟨C_name, hCNm, hCNN, hCNv⟩ := hCm
        obtain ⟨E_name, hENm, hENN, hENv⟩ := hEm
        obtain ⟨r_name, hrNm, hrNN, hrNv⟩ := hrm
        -- Use `truth_lemma` on `uniform_isDetCode ∧ uniform_isCodeEval`.
        let φ_ok := (uniform_isDetCode.reindex (fun _ ↦ 2)).and
          (uniform_isCodeEval.reindex (fun i ↦ i))
        obtain ⟨ψ, hψ⟩ := φ_ok
        let ρ : ℕ → ZFSet.{u} := fun i ↦
          match i with
          | 0 => check P.one c.X
          | 1 => check P.one (zfNat k)
          | 2 => C_name
          | 3 => E_name
          | 4 => check P.one α
          | 5 => r_name
          | _ => ∅
        have hρM : ∀ i, ρ i ∈ M.carrier := fun i ↦ by
          match i with
          | 0 => exact check_mem P.one_mem hX
          | 1 => exact check_mem P.one_mem hk_m
          | 2 => exact hCNm
          | 3 => exact hENm
          | 4 => exact check_mem P.one_mem hαM
          | 5 => exact hrNm
          | _ + 6 => exact empty_mem M.carrier
        have hρN : ∀ i, IsName P.P (ρ i) := fun i ↦ by
          match i with
          | 0 => exact isName_check P.one_mem_P _
          | 1 => exact isName_check P.one_mem_P _
          | 2 => exact hCNN
          | 3 => exact hENN
          | 4 => exact isName_check P.one_mem_P _
          | 5 => exact hrNN
          | _ + 6 => exact isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
        have hψ_iff {H} (hH : IsGeneric P H) :
            Realize (genericExtension M.carrier P.P H) ψ (val H ∘ ρ) ↔
              IsDetCode (val H C_name) ∧
              IsCodeEval (M.extend P hH).carrier c.X (zfNat k)
                (val H C_name) (val H E_name) α (val H r_name) := by
          refine (hψ (M.extend P hH).carrier _ fun i ↦ ⟨_, hρM i, hρN i, rfl⟩).trans ?_
          simp [ρ, val_check hH.one_mem]
        obtain ⟨p₁, hp₁G, hfp₁⟩ := (truth_lemma hG ψ hρM hρN).mp ((hψ_iff hG).mpr
          ⟨hCNv ▸ hCdet, by rw [hCNv, hENv, hrNv]; exact hev⟩)
        -- Also force `(∅, A_name) ∈ E_name`.
        have hAm : A ∈ V' := TransitiveModel.trans (positives_mem (hMN hX) (hMN hk_m)) hA
        obtain ⟨A_name, hANm, hANN, hANv⟩ := hAm
        have hpair0 : val G (opairName P.one (check P.one ∅) A_name) ∈ val G E_name := by
          rw [val_opairName hG.one_mem, val_check hG.one_mem, hANv, hENv, ← hvl]
          exact pair_apply_mem hev.eFun hrt
        obtain ⟨p₂, hp₂G, hfp₂⟩ := (truth_mem hG
          (opairName_mem P.one_mem (check_mem P.one_mem (empty_mem M.carrier)) hANm)
          hENm (isName_opairName P.one_mem_P (isName_check P.one_mem_P _) hANN) hENN).mp hpair0
        obtain ⟨p₀, hp₀G, hp₀1, hp₀2⟩ := hG.directed hp₁G hp₂G
        have hp₀ := hG.subset hp₀G
        have hEval : ∀ H, ∀ hH : IsGeneric P H, p₀ ∈ H →
            IsDetCode (val H C_name) ∧
            IsCodeEval (M.extend P hH).carrier c.X (zfNat k)
              (val H C_name) (val H E_name) α (val H r_name) := fun H hH hp₀H ↦
          (hψ_iff hH).mp ((truth_lemma hH ψ hρM hρN).mpr
            ⟨p₁, hH.upward hp₀H (hG.subset hp₁G) hp₀1, hfp₁⟩)
        have hrt_all : ∀ H, ∀ hH : IsGeneric P H, p₀ ∈ H →
            ∅ ∈ dom (val H E_name) ∧ apply (val H r_name) ∅ ⊆ α := fun H hH hp₀H ↦ by
          have ht := (truth_mem hH
            (opairName_mem P.one_mem (check_mem P.one_mem (empty_mem M.carrier)) hANm)
            hENm (isName_opairName P.one_mem_P (isName_check P.one_mem_P _) hANN) hENN).mpr
            ⟨p₂, hH.upward hp₀H (hG.subset hp₂G) hp₀2, hfp₂⟩
          rw [val_opairName hH.one_mem, val_check hH.one_mem] at ht
          have h0d : (∅ : ZFSet.{u}) ∈ dom (val H E_name) := mem_dom.mpr ⟨_, ht⟩
          have hevH := (hEval H hH hp₀H).2
          have hrk := hevH.rank_mem ∅ h0d
          exact ⟨h0d, fun z hz ↦ hevH.ord.isTransitive _ hrk hz⟩
        have h0_fs : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
          mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
            ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ by simp [zfNat] at h⟩⟩
        obtain ⟨B, hBmatch⟩ := exists_matches_of_eval hCNm hCNN hENm hENN hrNm hrNN hp₀ hEval
          hev.ord hαM α hev.ord (fun _ h ↦ h) p₀ hp₀ (P.le_refl p₀ hp₀) ∅ h0_fs hrt_all
        -- `G`-truth equivalence for `B`.
        have hG_iff : ∀ y ∈ tuples M.carrier c.X (zfNat k),
            y ∈ A ↔ ∃ r ∈ genericSet P G, ZFSet.pair B (ZFSet.pair y r) ∈ fiberEnsRel c n k := by
          intro y hy
          have hym : y ∈ M.carrier := TransitiveModel.trans hTk hy
          have hBy_m : B ∈ borel M.carrier c.X (zfNat (n + k)) := hBmatch.1
          constructor
          · intro hyA
            have h1 : val G (opairName P.one (check P.one ∅) A_name) ∈ val G E_name := by
              rw [val_opairName hG.one_mem, val_check hG.one_mem, hANv, hENv, ← hvl]
              exact pair_apply_mem hev.eFun hrt
            have h2 : val G (check P.one y) ∈ val G A_name := by
              rw [val_check hG.one_mem, hANv]; exact hyA
            obtain ⟨r₁, hr₁G, hfr₁⟩ := (truth_mem hG
              (opairName_mem P.one_mem (check_mem P.one_mem (empty_mem M.carrier)) hANm)
              hENm (isName_opairName P.one_mem_P (isName_check P.one_mem_P _) hANN) hENN).mp h1
            obtain ⟨r₂, hr₂G, hfr₂⟩ := (truth_mem hG
              (check_mem P.one_mem hym) hANm (isName_check P.one_mem_P y) hANN).mp h2
            obtain ⟨r', hr'G, hr'0, hr'1⟩ := hG.directed hp₀G hr₁G
            obtain ⟨r₀, hr₀G, hr₀', hr₀2⟩ := hG.directed hr'G hr₂G
            have hn := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
            have hfib_m : fiberSlice c n k B y ∈ M.carrier :=
              TransitiveModel.trans (borel_mem _ hX _ hn) (fiberSlice_borel c hy hBy_m)
            have hDy_def : Definable1 M.carrier fun r ↦
                Ensures c (zfNat n) r (fiberSlice c n k B y) :=
              ((def_ensures c hn).reindex (fun | 0 => 1 | _ => 0)).spec hfib_m
                |>.of_iff fun _ _ ↦ by
                  simp only [Function.comp_apply, envCons_zero, envCons_succ]
            have hDy_d : ∀ q ∈ P.P, P.Le q r₀ → ∃ r ∈ P.P, P.Le r q ∧
                Ensures c (zfNat n) r (fiberSlice c n k B y) := by
              intro q hq hqr₀
              have hq0 : P.Le q p₀ := hqr₀.trans (hr₀'.trans hr'0)
              have hfq : ForcesAt P E_name q ∅ y := fun w hw hwq ↦
                ⟨w, hw, P.le_refl w hw, A_name, hANm, hANN,
                  ForcesMem.mono hfr₁ (hwq.trans (hqr₀.trans (hr₀'.trans hr'1))),
                  ForcesMem.mono hfr₂ (hwq.trans (hqr₀.trans hr₀2))⟩
              exact (hBmatch.2.2 y hy q hq hq0).1 hfq
            obtain ⟨r, hrG, hrEns, -⟩ := hG.meets_definable_denseBelow hr₀G hDy_def hDy_d
            exact ⟨r, (mem_genericSet hG.subset).mpr hrG, by
              unfold fiberEnsRel
              exact ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨hBy_m, ZFSet.pair_mem_prod.mpr ⟨hy, hG.subset hrG⟩⟩,
                  B, hBy_m, y, hy, r, hG.subset hrG, rfl, hrEns⟩⟩
          · rintro ⟨r, hrG, hrel⟩
            have hrG' := (mem_genericSet hG.subset).mp hrG
            unfold fiberEnsRel at hrel
            obtain ⟨_, B', _, y', _, r', _, hpeq, hens⟩ := ZFSet.mem_sep.mp hrel
            obtain ⟨rfl, hpeq'⟩ := ZFSet.pair_inj.mp hpeq
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq'
            obtain ⟨w, hwG, hwr, hw0⟩ := hG.directed hrG' hp₀G
            have hf := (hBmatch.2.2 y hy w (hG.subset hwG) hw0).2
              (hens.below (c.forest.le_iff.mp hwr).2.2)
            obtain ⟨A₀, hpA₀, hyA₀⟩ := (forcesAt_iff_generics (hG.subset hwG) hENm hENN
              (empty_mem M.carrier) hym).mp hf G hG hwG
            have hA₀eq : A₀ = A := (apply_eq_of_mem (hENv ▸ hev.eFun) hpA₀).symm.trans
              (by rw [hENv, hvl])
            exact hA₀eq ▸ hyA₀
        -- Density below `p₀`: find `q ∈ quotientCarrier` ensuring `B`.
        let DA := ZFSet.sep (fun r₀ ↦ P.Le r₀ p₀ ∧
          ((∃ p ∈ Q.P, apply (forgetZero c n k) p = r₀ ∧ Ensures c (zfNat (n + k)) p B) ∨
           ∀ p ∈ Q.P, P.Le (apply (forgetZero c n k) p) r₀ →
             ¬ Ensures c (zfNat (n + k)) p B)) P.P
        have hDA_def : Definable1 M.carrier fun r₀ ↦
            P.Le r₀ p₀ ∧
            ((∃ p ∈ Q.P, apply (forgetZero c n k) p = r₀ ∧ Ensures c (zfNat (n + k)) p B) ∨
             ∀ p ∈ Q.P, P.Le (apply (forgetZero c n k) p) r₀ →
               ¬ Ensures c (zfNat (n + k)) p B) := by
          have hT := TransitiveModel.trans (M := M.carrier)
          have hQm := Q.P_mem
          have hfm := (hasProjection_extraZero c n k).mem
          have hBm : B ∈ M.carrier := TransitiveModel.trans hBnk hBmatch.1
          have hle_p0 : Definable1 M.carrier fun r₀ ↦ P.Le r₀ p₀ :=
            (((CapturePatterns.le_def P).reindex (fun | 0 => 1 | _ => 0)).spec
              (TransitiveModel.trans P.P_mem hp₀)).of_iff fun _ _ ↦ by
                simp only [Function.comp_apply, envCons_zero, envCons_succ]
          have hens_B : Definable1 M.carrier fun p ↦ Ensures c (zfNat (n + k)) p B :=
            (((def_ensures c hnk).reindex (fun | 0 => 1 | _ => 0)).spec hBm).of_iff fun _ _ ↦ by
              simp only [Function.comp_apply, envCons_zero, envCons_succ]
          have happ_g : Definable2 M.carrier fun p r₀ ↦ apply (forgetZero c n k) p = r₀ :=
            (((def_app (V := M.carrier)).reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hfm).of_iff
              fun ρ _ ↦ by
                simp only [Function.comp_apply, envCons_zero, envCons_succ]
                exact eq_comm
          have hd1 : Definable1 M.carrier fun r₀ ↦
              ∃ p ∈ Q.P, apply (forgetZero c n k) p = r₀ ∧ Ensures c (zfNat (n + k)) p B :=
            (DefinablePred.bex_const hT hQm
              ((happ_g.reindex (fun | 0 => 0 | _ => 1)).and
                (hens_B.reindex (fun _ ↦ 0)))).of_iff fun _ _ ↦ Iff.rfl
          have hd2 : Definable1 M.carrier fun r₀ ↦
              ∀ p ∈ Q.P, P.Le (apply (forgetZero c n k) p) r₀ →
                ¬ Ensures c (zfNat (n + k)) p B := by
            have hinner : DefinablePred M.carrier fun ρ ↦
                ∃ w ∈ M.carrier, apply (forgetZero c n k) (ρ 0) = w ∧ P.Le w (ρ 1) :=
              DefinablePred.ex ((happ_g.reindex (fun | 0 => 1 | _ => 0)).and
                ((CapturePatterns.le_def P).reindex (fun | 0 => 0 | _ => 2)))
            have hinner' : DefinablePred M.carrier fun ρ ↦
                P.Le (apply (forgetZero c n k) (ρ 0)) (ρ 1) →
                  ¬ Ensures c (zfNat (n + k)) (ρ 0) B :=
              (hinner.imp ((hens_B.reindex (fun _ ↦ 0)).not)).of_iff fun ρ hρ ↦ by
                constructor
                · intro h hle; exact h ⟨_, app_mem _ hfm (ρ 0) (hρ 0), rfl, hle⟩
                · rintro h ⟨_, _, rfl, hle⟩; exact h hle
            exact (DefinablePred.ball_const hT hQm hinner').of_iff fun _ _ ↦ Iff.rfl
          exact hle_p0.and (hd1.or hd2)
        have hDA_d : ∀ q ∈ P.P, P.Le q p₀ → ∃ r₀ ∈ P.P, P.Le r₀ q ∧
            P.Le r₀ p₀ ∧
            ((∃ p ∈ Q.P, apply (forgetZero c n k) p = r₀ ∧ Ensures c (zfNat (n + k)) p B) ∨
             ∀ p ∈ Q.P, P.Le (apply (forgetZero c n k) p) r₀ →
               ¬ Ensures c (zfNat (n + k)) p B) := by
          intro q hq hqp₀
          by_cases h : ∃ p ∈ Q.P, P.Le (apply (forgetZero c n k) p) q ∧
              Ensures c (zfNat (n + k)) p B
          · obtain ⟨p, hpQ, hle, hens⟩ := h
            exact ⟨apply (forgetZero c n k) p,
              apply_mem_codomain (hasProjection_extraZero c n k).func hpQ,
              hle, hle.trans hqp₀, .inl ⟨p, hpQ, rfl, hens⟩⟩
          · push Not at h
            exact ⟨q, hq, P.le_refl q hq, hqp₀, .inr h⟩
        obtain ⟨r₀, hr₀G, hr₀D, -⟩ := hG.meets_definable_denseBelow hp₀G hDA_def hDA_d
        rcases hr₀D.2 with ⟨p, hpQ, hgp, hens⟩ | hnone
        · refine ⟨p, (mem_quotientCarrier (hπ := hasProjection_extraZero c n k) hG).mpr
            ⟨hpQ, hgp.symm ▸ hr₀G⟩, B, hBmatch.1, (by
              unfold prodEnsRel
              exact ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨hpQ, hBmatch.1⟩, p, hpQ, B, hBmatch.1, rfl, hens⟩),
            hG_iff⟩
        · exfalso
          have hr₀P := hG.subset hr₀G
          let qtop := concatTuple n k r₀ (c.forest.power k).one
          have hqtop_f : ZFSet.IsFunc (zfNat (n + k)) c.J qtop := tuple_func fun i ↦ by
            split_ifs with hi
            · exact apply_mem_codomain (c.forest.mem_power.mp hr₀P) (index_mem ⟨i.val, hi⟩)
            · exact apply_mem_codomain (c.forest.mem_power.mp (c.forest.power k).one_mem_P)
                (index_mem ⟨i.val - n, by omega⟩)
          have hqtop_Q : qtop ∈ Q.P := c.forest.mem_power.mpr hqtop_f
          have hdl_qtop : dropLast n qtop = r₀ := by
            refine func_ext (dropLast_func hqtop_f) (c.forest.mem_power.mp hr₀P) fun i hi ↦ ?_
            obtain ⟨j, rfl⟩ := index_cases hi
            rw [apply_dropLast hqtop_f hi]
            change apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
              if s.val < n then apply r₀ (zfNat s.val)
              else apply (c.forest.power k).one (zfNat (s.val - n))) (zfNat j.val) = _
            rw [tuple_apply (i := ⟨j.val, by omega⟩)]
            simp [j.isLt]
          obtain ⟨α₀, hα₀, hom⟩ := (resolved c (zfNat_mem_omega (n + k)) hBmatch.1).omit
            (zfNat_mem_omega (n + k)) hqtop_f (TransitiveModel.trans hBnk hBmatch.1)
            fun p hpf hpq hens ↦ by
              have hpQ := c.forest.mem_power.mpr hpf
              have hgp : P.Le (apply (forgetZero c n k) p) r₀ := by
                rw [apply_forgetZero c hpQ, ← hdl_qtop]
                refine c.forest.le_iff.mpr ⟨dropLast_func hpf, dropLast_func hqtop_f, fun i hi ↦ ?_⟩
                have hsub : i ∈ zfNat (n + k) := by
                  obtain ⟨j, rfl⟩ := index_cases hi; exact index_mem (Fin.castAdd k j)
                rw [apply_dropLast hpf hi, apply_dropLast hqtop_f hi]
                exact hpq i hsub
              exact hnone p hpQ hgp hens
          have hold_cnt : IsCountableIn V' (c.old α₀) :=
            let ⟨g, hgm, hgf, hgi⟩ := c.count_old hα₀; ⟨g, hMN hgm, hgf, hgi⟩
          obtain ⟨y, hyT, hyd, hya, hyA⟩ := hAp (c.old α₀) (hMN (c.mem_old hα₀))
            (c.old_sub hα₀) hold_cnt
          have hyTk : y ∈ tuples M.carrier c.X (zfNat k) := by
            rwa [← tuples_eq_of_subset hMN hX k]
          obtain ⟨r, hrG, hrel⟩ := (hG_iff y hyTk).mp hyA
          have hrG' := (mem_genericSet hG.subset).mp hrG
          unfold fiberEnsRel at hrel
          obtain ⟨_, B', _, y', _, r', _, hpeq, hens_r⟩ := ZFSet.mem_sep.mp hrel
          obtain ⟨rfl, hpeq'⟩ := ZFSet.pair_inj.mp hpeq
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq'
          obtain ⟨r_c, hrcG, hrc_r, hrc_0⟩ := hG.directed hrG' hr₀G
          obtain ⟨β, hβ, hens_β⟩ := hens_r.below (c.forest.le_iff.mp hrc_r).2.2
          have hy_ran_m : ran y ∈ M.carrier := ran_mem (TransitiveModel.trans hTk hyTk)
          have hy_ran_s : ran y ⊆ c.X := fun z hz ↦ by
            obtain ⟨i, hi⟩ := mem_ran.mp hz
            exact (ZFSet.pair_mem_prod.mp (((mem_tuples hX hk_w).mp hyTk).1 hi)).2
          have hy_ran_c : IsCountableIn M.carrier (ran y) :=
            countable_range hk_m (isCountableIn_of_subset hk_m omega_mem
              (fun _ hi ↦ by obtain ⟨j, rfl⟩ := index_cases hi; exact zfNat_mem_omega j.val)
              isCountableIn_omega) (TransitiveModel.trans hTk hyTk)
              ((mem_tuples hX hk_w).mp hyTk)
          obtain ⟨γ, hγ, hγ_cov⟩ := c.bound hy_ran_m hy_ran_c hy_ran_s
          obtain ⟨δ₁, hδ₁, h1a, h1b⟩ := higher hα₀ hβ
          obtain ⟨δ, hδ, h2a, h2b⟩ := higher hδ₁ hγ
          obtain ⟨x, hxL, hx_on⟩ := late_rectangle c (zfNat_mem_omega n)
            (c.forest.mem_power.mp (hG.subset hrcG)) hδ
          have hx_in : x ∈ fiberSlice c n k B y :=
            hens_β x (hxL.earlier (sub_stage hδ
              ((isOrdinal_aleph1In.mem hδ).isTransitive δ₁ h2a h1b))) hx_on
          have hct_late : Late c (zfNat (n + k)) α₀ (concatTuple n k x y) := by
            refine ⟨concatTuple_mem_tuples hX hxL.1 hyTk, ?_, ?_⟩
            · intro i hi j hj hij
              obtain ⟨i, rfl⟩ := index_cases hi
              obtain ⟨j, rfl⟩ := index_cases hj
              have hval (m : Fin (n + k)) :
                  apply (concatTuple n k x y) (zfNat m.val) =
                    if m.val < n then apply x (zfNat m.val)
                    else apply y (zfNat (m.val - n)) :=
                tuple_apply (f := fun s : Fin (n + k) ↦
                  if s.val < n then apply x (zfNat s.val)
                  else apply y (zfNat (s.val - n))) m
              rw [hval i, hval j] at hij
              split_ifs at hij with hi' hj' hj'
              · exact hxL.2.1 (zfNat i.val) (index_mem ⟨i.val, hi'⟩)
                  (zfNat j.val) (index_mem ⟨j.val, hj'⟩) hij
              · exfalso
                have hmemR : apply x (zfNat i.val) ∈ ran y := by
                  rw [hij]
                  exact mem_ran.mpr ⟨zfNat (j.val - n),
                    graph ((mem_tuples hX hk_w).mp hyTk) (index_mem ⟨j.val - n, by omega⟩)⟩
                exact hxL.2.2 (zfNat i.val) (index_mem ⟨i.val, hi'⟩)
                  (c.old_mono (sub_stage hδ h2b) (hγ_cov hmemR))
              · exfalso
                have hmemR : apply x (zfNat j.val) ∈ ran y := by
                  rw [← hij]
                  exact mem_ran.mpr ⟨zfNat (i.val - n),
                    graph ((mem_tuples hX hk_w).mp hyTk) (index_mem ⟨i.val - n, by omega⟩)⟩
                exact hxL.2.2 (zfNat j.val) (index_mem ⟨j.val, hj'⟩)
                  (c.old_mono (sub_stage hδ h2b) (hγ_cov hmemR))
              · have h := hyd (zfNat (i.val - n)) (index_mem ⟨i.val - n, by omega⟩)
                  (zfNat (j.val - n)) (index_mem ⟨j.val - n, by omega⟩) hij
                exact congrArg zfNat (by have := zfNat_injective h; omega)
            · intro i hi
              obtain ⟨i, rfl⟩ := index_cases hi
              have hval : apply (concatTuple n k x y) (zfNat i.val) =
                  if i.val < n then apply x (zfNat i.val)
                  else apply y (zfNat (i.val - n)) :=
                tuple_apply (f := fun s : Fin (n + k) ↦
                  if s.val < n then apply x (zfNat s.val)
                  else apply y (zfNat (s.val - n))) i
              rw [hval]
              split_ifs with hi'
              · exact (hxL.earlier (sub_stage hδ
                  ((isOrdinal_aleph1In.mem hδ).isTransitive δ₁ h2a h1a))).2.2
                  _ (index_mem ⟨i.val, hi'⟩)
              · exact hya _ (index_mem ⟨i.val - n, by omega⟩)
          have hct_on : On (zfNat (n + k)) (concatTuple n k x y) qtop := by
            intro i hi
            obtain ⟨i, rfl⟩ := index_cases hi
            have hval_ct : apply (concatTuple n k x y) (zfNat i.val) =
                if i.val < n then apply x (zfNat i.val)
                else apply y (zfNat (i.val - n)) :=
              tuple_apply (f := fun s : Fin (n + k) ↦
                if s.val < n then apply x (zfNat s.val)
                else apply y (zfNat (s.val - n))) i
            have hval_q : apply qtop (zfNat i.val) =
                if i.val < n then apply r₀ (zfNat i.val)
                else apply (c.forest.power k).one (zfNat (i.val - n)) :=
              tuple_apply (f := fun s : Fin (n + k) ↦
                if s.val < n then apply r₀ (zfNat s.val)
                else apply (c.forest.power k).one (zfNat (s.val - n))) i
            rw [hval_ct, hval_q]
            split_ifs with hi'
            · exact (hx_on.mono (c.forest.le_iff.mp hrc_0).2.2) _ (index_mem ⟨i.val, hi'⟩)
            · change InTreeBody _ (apply (zfFinSeq k (fun _ ↦ rndBinSeqs)) _)
              rw [tuple_apply (i := ⟨i.val - n, by omega⟩)]
              exact fun _ h _ ↦ h
          exact (mem_neg.mp (hom (concatTuple n k x y) hct_late hct_on)).2
            (mem_fiberSlice.mp hx_in).2
      obtain ⟨e, hem, hef, heval⟩ := exists_selector_of_definable hPos_m hQC_m hGood_def
        hGood_exists
      refine ⟨e, hem, hef, fun A hA B hB hcompat ↦ ?_⟩
      obtain ⟨r, hrQC, hrA, hrB⟩ := hcompat
      obtain ⟨hrQ, hr0G⟩ := (mem_quotientCarrier (hπ := hasProjection_extraZero c n k) hG).mp hrQC
      have hleA := ((quotientPoset_le (hπ := hasProjection_extraZero c n k) hG).mp hrA).1
      have hleB := ((quotientPoset_le (hπ := hasProjection_extraZero c n k) hG).mp hrB).1
      obtain ⟨BA, hBAb, hEA, hA_iff⟩ := heval A hA
      obtain ⟨BB, hBBb, hEB, hB_iff⟩ := heval B hB
      unfold prodEnsRel at hEA hEB
      obtain ⟨_, _, _, _, _, hpA, hensA⟩ := ZFSet.mem_sep.mp hEA
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpA
      obtain ⟨_, _, _, _, _, hpB, hensB⟩ := ZFSet.mem_sep.mp hEB
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpB
      have hens_AB : Ensures c (zfNat (n + k)) r (BA ∩ BB) :=
        (hensA.below (c.forest.le_iff.mp hleA).2.2).inter
          (hensB.below (c.forest.le_iff.mp hleB).2.2)
      obtain ⟨α, hα, hins⟩ := hens_AB
      -- Verify `Positive V' c.X (zfNat k) (A ∩ B)`.
      intro D hDm hDX hDc
      obtain ⟨D₀, hD₀m, hD₀X, hD₀c, hDD₀⟩ :=
        ccc_subset_ground_countable (extraZero_ccc c n) hG hX hDm hDX hDc
      obtain ⟨β, hβ, hβ_cov⟩ := c.bound hD₀m hD₀c hD₀X
      obtain ⟨δ₁, hδ₁, h1a, h1b⟩ := higher hα hβ
      let r₀ := dropLast n r
      let r₁ := dropFirst n k r
      have hrf := c.forest.mem_power.mp hrQ
      have hr₀_f : ZFSet.IsFunc (zfNat n) c.J r₀ := dropLast_func hrf
      have hr₁_f : ZFSet.IsFunc (zfNat k) c.J r₁ :=
        tuple_func fun i ↦ apply_mem_codomain hrf (index_mem (Fin.natAdd n i))
      have hr₀_G : r₀ ∈ G := by
        change dropLast n r ∈ G
        rw [← apply_forgetZero c hrQ]
        exact hr0G
      obtain ⟨y, hyL, hy_on⟩ := late_rectangle c (zfNat_mem_omega k) hr₁_f hδ₁
      have hy_ran_m : ran y ∈ M.carrier := ran_mem (TransitiveModel.trans hTk hyL.1)
      have hy_ran_s : ran y ⊆ c.X := fun z hz ↦ by
        obtain ⟨i, hi⟩ := mem_ran.mp hz
        exact (ZFSet.pair_mem_prod.mp (((mem_tuples hX hk_w).mp hyL.1).1 hi)).2
      have hy_ran_c : IsCountableIn M.carrier (ran y) :=
        countable_range hk_m (isCountableIn_of_subset hk_m omega_mem
          (fun _ hi ↦ by obtain ⟨j, rfl⟩ := index_cases hi; exact zfNat_mem_omega j.val)
          isCountableIn_omega) (TransitiveModel.trans hTk hyL.1)
          ((mem_tuples hX hk_w).mp hyL.1)
      obtain ⟨γ, hγ, hγ_cov⟩ := c.bound hy_ran_m hy_ran_c hy_ran_s
      obtain ⟨δ, hδ, h2a, h2b⟩ := higher hδ₁ hγ
      have h_ens_fib : Ensures c (zfNat n) r₀ (fiberSlice c n k (BA ∩ BB) y) := by
        refine ⟨δ, hδ, fun x hxL hx_on ↦
          mem_fiberSlice.mpr ⟨hxL.1, hins (concatTuple n k x y) ?_ ?_⟩⟩
        · refine ⟨concatTuple_mem_tuples hX hxL.1 hyL.1, ?_, ?_⟩
          · intro i hi j hj hij
            obtain ⟨i, rfl⟩ := index_cases hi
            obtain ⟨j, rfl⟩ := index_cases hj
            have hval (m : Fin (n + k)) :
                apply (concatTuple n k x y) (zfNat m.val) =
                  if m.val < n then apply x (zfNat m.val)
                  else apply y (zfNat (m.val - n)) :=
              tuple_apply (f := fun s : Fin (n + k) ↦
                if s.val < n then apply x (zfNat s.val)
                else apply y (zfNat (s.val - n))) m
            rw [hval i, hval j] at hij
            split_ifs at hij with hi' hj' hj'
            · exact hxL.2.1 _ (index_mem ⟨i.val, hi'⟩) _ (index_mem ⟨j.val, hj'⟩) hij
            · exfalso
              have hmemR : apply x (zfNat i.val) ∈ ran y := by
                rw [hij]
                exact mem_ran.mpr ⟨zfNat (j.val - n),
                  graph ((mem_tuples hX hk_w).mp hyL.1) (index_mem ⟨j.val - n, by omega⟩)⟩
              exact hxL.2.2 _ (index_mem ⟨i.val, hi'⟩)
                (c.old_mono (sub_stage hδ h2b) (hγ_cov hmemR))
            · exfalso
              have hmemR : apply x (zfNat j.val) ∈ ran y := by
                rw [← hij]
                exact mem_ran.mpr ⟨zfNat (i.val - n),
                  graph ((mem_tuples hX hk_w).mp hyL.1) (index_mem ⟨i.val - n, by omega⟩)⟩
              exact hxL.2.2 _ (index_mem ⟨j.val, hj'⟩)
                (c.old_mono (sub_stage hδ h2b) (hγ_cov hmemR))
            · have h := hyL.2.1 _ (index_mem ⟨i.val - n, by omega⟩)
                _ (index_mem ⟨j.val - n, by omega⟩) hij
              exact congrArg zfNat (by have := zfNat_injective h; dsimp only at this; omega)
          · intro i hi
            obtain ⟨i, rfl⟩ := index_cases hi
            have hval : apply (concatTuple n k x y) (zfNat i.val) =
                if i.val < n then apply x (zfNat i.val)
                else apply y (zfNat (i.val - n)) :=
              tuple_apply (f := fun s : Fin (n + k) ↦
                if s.val < n then apply x (zfNat s.val)
                else apply y (zfNat (s.val - n))) i
            rw [hval]
            split_ifs with hi'
            · exact (hxL.earlier (sub_stage hδ
                ((isOrdinal_aleph1In.mem hδ).isTransitive δ₁ h2a h1a))).2.2
                _ (index_mem ⟨i.val, hi'⟩)
            · exact (hyL.earlier (sub_stage hδ₁ h1a)).2.2 _ (index_mem ⟨i.val - n, by omega⟩)
        · intro i hi
          obtain ⟨i, rfl⟩ := index_cases hi
          have hval : apply (concatTuple n k x y) (zfNat i.val) =
              if i.val < n then apply x (zfNat i.val)
              else apply y (zfNat (i.val - n)) :=
            tuple_apply (f := fun s : Fin (n + k) ↦
              if s.val < n then apply x (zfNat s.val)
              else apply y (zfNat (s.val - n))) i
          rw [hval]
          split_ifs with hi'
          · have h := hx_on (zfNat i.val) (index_mem ⟨i.val, hi'⟩)
            rwa [apply_dropLast hrf (index_mem ⟨i.val, hi'⟩)] at h
          · have h := hy_on (zfNat (i.val - n)) (index_mem ⟨i.val - n, by omega⟩)
            rw [apply_dropFirst (i := ⟨i.val - n, by omega⟩)] at h
            rwa [show n + (i.val - n) = i.val by omega] at h
      have hyA : y ∈ A := (hA_iff y hyL.1).mpr
        ⟨r₀, (mem_genericSet hG.subset).mpr hr₀_G, by
          unfold fiberEnsRel
          exact ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hBAb, ZFSet.pair_mem_prod.mpr ⟨hyL.1, hG.subset hr₀_G⟩⟩,
              BA, hBAb, y, hyL.1, r₀, hG.subset hr₀_G, rfl,
              h_ens_fib.mono fun x hx ↦ mem_fiberSlice.mpr
                ⟨(mem_fiberSlice.mp hx).1, (ZFSet.mem_inter.mp (mem_fiberSlice.mp hx).2).1⟩⟩⟩
      have hyB : y ∈ B := (hB_iff y hyL.1).mpr
        ⟨r₀, (mem_genericSet hG.subset).mpr hr₀_G, by
          unfold fiberEnsRel
          exact ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hBBb, ZFSet.pair_mem_prod.mpr ⟨hyL.1, hG.subset hr₀_G⟩⟩,
              BB, hBBb, y, hyL.1, r₀, hG.subset hr₀_G, rfl,
              h_ens_fib.mono fun x hx ↦ mem_fiberSlice.mpr
                ⟨(mem_fiberSlice.mp hx).1, (ZFSet.mem_inter.mp (mem_fiberSlice.mp hx).2).2⟩⟩⟩
      exact ⟨y, by rw [tuples_eq_of_subset hMN hX k]; exact hyL.1, hyL.2.1,
        ((hyL.earlier (sub_stage hδ₁ h1b)).2.2).mono (fun z hz ↦ hβ_cov (hDD₀ hz)),
        ZFSet.mem_inter.mpr ⟨hyA, hyB⟩⟩

end TopologyByExample.Forcing.CaptureTheta
