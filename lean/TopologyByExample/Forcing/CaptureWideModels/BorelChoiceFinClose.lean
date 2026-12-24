/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceStep0
public import TopologyByExample.Forcing.PPoint.Recursion

/-!
# Internal `pairMeetZF` closure and unconditional `m = 0` Borel choices

Constructs the internal countable `pairMeetZF`-closure `reqFinClosure` of any
countable `BorelReqFIP` family `𝒞` inside `V` (via `ω`-recursion on the
ambient set `ZFSet.prod ZFSet.omega (powersetIn V (powersetIn V (ω × X)))`),
and proves `borel_choice_zero_fip`:

1. `tuples_sub_powerset_omega_prod`: every tuple in `tuples V X (zfNat n)` lies
   in `powersetIn V (ZFSet.prod ZFSet.omega X)`, so every Borel set of every
   finite arity lies in `powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega X))`.
2. `reqFinClosure_exists`: given `𝒞 ∈ V`, `IsCountableIn V 𝒞`, and
   `BorelReqFIP alg r 𝒞`, produces `𝒞' ∈ V`, `IsCountableIn V 𝒞'` containing
   `𝒞`, closed under `pairMeetZF`, and satisfying `h𝒞fip` for
   `borel_choice_zero_of_pairClosed`.
3. `borel_choice_zero_fip`: unconditional `m = 0` Borel choice theorem
   (`guides.md` lines 59–69) for any `BorelChoiceAlg` with `PosDef` (both
   `powersetAlg` and `borelConeAlg`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V9 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Every `borel V X (zfNat n)` is contained in
`powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega X))`. -/
theorem borel_sub_amb (hx : X ∈ V) (n : ℕ) {M : ZFSet.{u}} (hM : M ∈ borel V X (zfNat n)) :
    M ∈ powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP1 := powersetIn_mem (prod_mem hω hx)
  refine (mem_powersetIn hP1).mpr
    ⟨TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V9 n)) hM, fun t ht ↦ ?_⟩
  have htn := borel_sub hx (zfNat_mem_V9 n) hM ht
  have htf := (mem_tuples hx (zfNat_mem_omega n)).mp htn
  refine (mem_powersetIn (prod_mem hω hx)).mpr
    ⟨TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V9 n)) htn, fun z hz ↦ ?_⟩
  obtain ⟨i, hi, x, hxX, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
  exact ZFSet.pair_mem_prod.mpr
    ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi, hxX⟩

/-- One step of the `pairMeetZF` closure: `S ∪ { (N₁ + N₂, pairMeet M₁ M₂) | ... }`. -/
def reqFinStep (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) (r ext : ℕ)
    (S : ZFSet.{u}) : ZFSet.{u} :=
  let amb := ZFSet.prod ZFSet.omega.{u} (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)))
  S ∪ ZFSet.sep (fun p ↦ ∃ p₁ ∈ S, ∃ p₂ ∈ S,
    ∃ N₁ ∈ ZFSet.omega.{u}, ∃ N₂ ∈ ZFSet.omega.{u}, ∃ M₁ ∈ V, ∃ M₂ ∈ V,
      p₁ = ZFSet.pair N₁ M₁ ∧ p₂ = ZFSet.pair N₂ M₂ ∧
      p = ZFSet.pair (ordAdd N₁ N₂) (pairMeetZF V X (zfNat r) N₁ N₂ (zfNat ext) M₁ M₂)) amb

/-- Helper: `reqFinStep` keeps `S` countable in `V`. -/
theorem reqFinStep_countable (hx : X ∈ V) (r ext : ℕ) {S : ZFSet.{u}}
    (hSm : S ∈ V) (hSc : IsCountableIn V S)
    (hS_sub : ∀ p ∈ S, ∃ N : ℕ, ∃ M ∈ borel V X (zfNat (r + N + ext)),
      p = ZFSet.pair (zfNat N) M) :
    reqFinStep V X r ext S ∈ V ∧ IsCountableIn V (reqFinStep V X r ext S) ∧
    (∀ p ∈ reqFinStep V X r ext S, ∃ N : ℕ, ∃ M ∈ borel V X (zfNat (r + N + ext)),
      p = ZFSet.pair (zfNat N) M) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP1 := powersetIn_mem (prod_mem hω hx)
  have hP2 := powersetIn_mem hP1
  have hAmb := prod_mem hω hP2
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hpm := def_pairMeetZF hx r ext
  have hpm_m : ∀ N₁ ∈ V, ∀ N₂ ∈ V, ∀ M₁ ∈ V, ∀ M₂ ∈ V,
      pairMeetZF V X (zfNat r) N₁ N₂ (zfNat ext) M₁ M₂ ∈ V :=
    fun _ h1 _ h2 _ h3 _ h4 ↦ pairMeetZF_mem hx (zfNat_mem_V9 r) h1 h2 (zfNat_mem_V9 ext) h3 h4
  have hdef_R : Definable2 V fun q p ↦
      ∃ p₁ ∈ S, ∃ p₂ ∈ S, q = ZFSet.pair p₁ p₂ ∧
      ∃ N₁ ∈ ZFSet.omega.{u}, ∃ N₂ ∈ ZFSet.omega.{u}, ∃ M₁ ∈ V, ∃ M₂ ∈ V,
        p₁ = ZFSet.pair N₁ M₁ ∧ p₂ = ZFSet.pair N₂ M₂ ∧
        ∃ s ∈ V, s = ordAdd N₁ N₂ ∧
        ∃ M ∈ V, M = pairMeetZF V X (zfNat r) N₁ N₂ (zfNat ext) M₁ M₂ ∧ p = ZFSet.pair s M := by
    have _ := hSm
    have hpm' : DefinablePred V fun ρ ↦
        ρ 0 = pairMeetZF V X (zfNat r) (ρ 5) (ρ 4) (zfNat ext) (ρ 3) (ρ 2) :=
      (hpm.reindex fun | 0 => 5 | 1 => 4 | 2 => 3 | 3 => 2 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
    zfdef [hadd, hadd_m, hpm']
  let New := ZFSet.sep (fun p ↦ ∃ p₁ ∈ S, ∃ p₂ ∈ S,
    ∃ N₁ ∈ ZFSet.omega.{u}, ∃ N₂ ∈ ZFSet.omega.{u}, ∃ M₁ ∈ V, ∃ M₂ ∈ V,
      p₁ = ZFSet.pair N₁ M₁ ∧ p₂ = ZFSet.pair N₂ M₂ ∧
      p = ZFSet.pair (ordAdd N₁ N₂) (pairMeetZF V X (zfNat r) N₁ N₂ (zfNat ext) M₁ M₂))
    (ZFSet.prod ZFSet.omega.{u} (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X))))
  have hNew_m : New ∈ V := by
    have hdef_p : Definable1 V fun p ↦ ∃ q ∈ ZFSet.prod S S,
        ∃ p₁ ∈ S, ∃ p₂ ∈ S, q = ZFSet.pair p₁ p₂ ∧
        ∃ N₁ ∈ ZFSet.omega.{u}, ∃ N₂ ∈ ZFSet.omega.{u}, ∃ M₁ ∈ V, ∃ M₂ ∈ V,
          p₁ = ZFSet.pair N₁ M₁ ∧ p₂ = ZFSet.pair N₂ M₂ ∧
          ∃ s ∈ V, s = ordAdd N₁ N₂ ∧
          ∃ M ∈ V, M = pairMeetZF V X (zfNat r) N₁ N₂ (zfNat ext) M₁ M₂ ∧ p = ZFSet.pair s M := by
      have _ := prod_mem hSm hSm
      zfdef [hdef_R]
    have hEq : New = ZFSet.sep (fun p ↦ ∃ q ∈ ZFSet.prod S S,
        ∃ p₁ ∈ S, ∃ p₂ ∈ S, q = ZFSet.pair p₁ p₂ ∧
        ∃ N₁ ∈ ZFSet.omega.{u}, ∃ N₂ ∈ ZFSet.omega.{u}, ∃ M₁ ∈ V, ∃ M₂ ∈ V,
          p₁ = ZFSet.pair N₁ M₁ ∧ p₂ = ZFSet.pair N₂ M₂ ∧
          ∃ s ∈ V, s = ordAdd N₁ N₂ ∧
          ∃ M ∈ V, M = pairMeetZF V X (zfNat r) N₁ N₂ (zfNat ext) M₁ M₂ ∧ p = ZFSet.pair s M)
        (ZFSet.prod ZFSet.omega.{u}
          (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)))) := ZFSet.ext fun p ↦ by
      simp only [New, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
      · rintro ⟨p₁, hp₁, p₂, hp₂, N₁, hN₁, N₂, hN₂, M₁, hM₁, M₂, hM₂, e1, e2, ep⟩
        exact ⟨ZFSet.pair p₁ p₂, ZFSet.pair_mem_prod.mpr ⟨hp₁, hp₂⟩, p₁, hp₁, p₂, hp₂, rfl,
          N₁, hN₁, N₂, hN₂, M₁, hM₁, M₂, hM₂, e1, e2,
          _, hadd_m _ (TransitiveModel.trans hω hN₁) _ (TransitiveModel.trans hω hN₂), rfl,
          _, hpm_m _ (TransitiveModel.trans hω hN₁) _ (TransitiveModel.trans hω hN₂) _ hM₁ _ hM₂,
          rfl, ep⟩
      · rintro ⟨_, -, p₁, hp₁, p₂, hp₂, -, N₁, hN₁, N₂, hN₂, M₁, hM₁, M₂, hM₂, e1, e2,
          _, -, rfl, _, -, rfl, ep⟩
        exact ⟨p₁, hp₁, p₂, hp₂, N₁, hN₁, N₂, hN₂, M₁, hM₁, M₂, hM₂, e1, e2, ep⟩
    rw [hEq]; exact sep_mem_of_definable hdef_p hAmb
  have hNew_sub : ∀ p ∈ New, ∃ N : ℕ, ∃ M ∈ borel V X (zfNat (r + N + ext)),
      p = ZFSet.pair (zfNat N) M := by
    intro p hp
    obtain ⟨-, p₁, hp₁, p₂, hp₂, N₁, -, N₂, -, M₁, -, M₂, -, e1, e2, rfl⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨n₁, M₁', hM₁'b, e1'⟩ := hS_sub p₁ hp₁
    obtain ⟨n₂, M₂', hM₂'b, e2'⟩ := hS_sub p₂ hp₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e1.symm.trans e1')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e2.symm.trans e2')
    rw [ordAdd_zfNat, pairMeetZF_eq_zfNat hx r n₁ n₂ ext M₁ M₂]
    exact ⟨n₁ + n₂, pairMeet V X r n₁ n₂ ext M₁ M₂,
      pairMeet_borel hx r n₁ n₂ ext hM₁'b hM₂'b, rfl⟩
  have hNew_cnt : IsCountableIn V New := by
    let g := ZFSet.pairSep (fun q p ↦
      ∃ p₁ ∈ S, ∃ p₂ ∈ S, q = ZFSet.pair p₁ p₂ ∧
      ∃ N₁ ∈ ZFSet.omega.{u}, ∃ N₂ ∈ ZFSet.omega.{u}, ∃ M₁ ∈ V, ∃ M₂ ∈ V,
        p₁ = ZFSet.pair N₁ M₁ ∧ p₂ = ZFSet.pair N₂ M₂ ∧
        ∃ s ∈ V, s = ordAdd N₁ N₂ ∧
        ∃ M ∈ V, M = pairMeetZF V X (zfNat r) N₁ N₂ (zfNat ext) M₁ M₂ ∧ p = ZFSet.pair s M)
      (ZFSet.prod S S) New
    have hgm : g ∈ V := pairSep_mem hdef_R (prod_mem hSm hSm) hNew_m
    have hgf : ZFSet.IsFunc (ZFSet.prod S S) New g := ⟨Filling.pairSep_subset, fun q hq ↦ by
      obtain ⟨p₁, hp₁, p₂, hp₂, rfl⟩ := ZFSet.mem_prod.mp hq
      obtain ⟨n₁, M₁, hM₁b, e1⟩ := hS_sub p₁ hp₁
      obtain ⟨n₂, M₂, hM₂b, e2⟩ := hS_sub p₂ hp₂
      have hM₁m := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V9 (r + n₁ + ext))) hM₁b
      have hM₂m := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V9 (r + n₂ + ext))) hM₂b
      have hMb := pairMeet_borel hx r n₁ n₂ ext hM₁b hM₂b
      have hpm_eq : pairMeetZF V X (zfNat r) (zfNat n₁) (zfNat n₂) (zfNat ext) M₁ M₂ =
          pairMeet V X r n₁ n₂ ext M₁ M₂ := pairMeetZF_eq_zfNat hx r n₁ n₂ ext M₁ M₂
      have hmem_new : ZFSet.pair (zfNat (n₁ + n₂)) (pairMeet V X r n₁ n₂ ext M₁ M₂) ∈ New :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega (n₁ + n₂), borel_sub_amb hx (r + (n₁ + n₂) + ext) hMb⟩,
          p₁, hp₁, p₂, hp₂, zfNat n₁, zfNat_mem_omega n₁, zfNat n₂, zfNat_mem_omega n₂,
          M₁, hM₁m, M₂, hM₂m, e1, e2, by rw [ordAdd_zfNat, hpm_eq]⟩
      refine ⟨ZFSet.pair (zfNat (n₁ + n₂)) (pairMeet V X r n₁ n₂ ext M₁ M₂),
        Filling.pair_mem_pairSep.mpr ⟨hq, hmem_new, p₁, hp₁, p₂, hp₂, rfl,
          zfNat n₁, zfNat_mem_omega n₁, zfNat n₂, zfNat_mem_omega n₂,
          M₁, hM₁m, M₂, hM₂m, e1, e2,
          _, ordAdd_mem (zfNat_mem_V9 n₁) (zfNat_mem_V9 n₂), rfl,
          _, pairMeetZF_mem hx (zfNat_mem_V9 r) (zfNat_mem_V9 n₁) (zfNat_mem_V9 n₂)
            (zfNat_mem_V9 ext) hM₁m hM₂m, rfl, by rw [ordAdd_zfNat, hpm_eq]⟩,
        fun p' hp' ↦ ?_⟩
      obtain ⟨p₁', -, p₂', -, hqp, N₁', -, N₂', -, M₁', -, M₂', -, e1', e2',
        _, -, rfl, _, -, rfl, rfl⟩ := (Filling.pair_mem_pairSep.mp hp').2.2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e1.symm.trans e1')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e2.symm.trans e2')
      rw [ordAdd_zfNat, hpm_eq]⟩
    have hran : ran g = New := ZFSet.ext fun p ↦ by
      rw [mem_ran]
      constructor
      · rintro ⟨q, hqp⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 hqp)).2
      · intro hp
        obtain ⟨-, p₁, hp₁, p₂, hp₂, N₁, hN₁, N₂, hN₂, M₁, hM₁, M₂, hM₂, e1, e2, rfl⟩ :=
          ZFSet.mem_sep.mp hp
        exact ⟨ZFSet.pair p₁ p₂, Filling.pair_mem_pairSep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hp₁, hp₂⟩, hp, p₁, hp₁, p₂, hp₂, rfl,
            N₁, hN₁, N₂, hN₂, M₁, hM₁, M₂, hM₂, e1, e2,
            _, hadd_m _ (TransitiveModel.trans hω hN₁) _ (TransitiveModel.trans hω hN₂), rfl,
            _, hpm_m _ (TransitiveModel.trans hω hN₁) _ (TransitiveModel.trans hω hN₂) _ hM₁ _ hM₂,
            rfl, rfl⟩⟩
    rw [← hran]
    exact countable_range (prod_mem hSm hSm) (isCountableIn_prod_bc hSm hSm hSc hSc) hgm hgf
  refine ⟨union_mem hSm hNew_m, isCountableIn_union hSm hNew_m hSc hNew_cnt, fun p hp ↦ ?_⟩
  rcases ZFSet.mem_union.mp hp with h1 | h2
  · exact hS_sub p h1
  · exact hNew_sub p h2

/-- `reqFinStep` belongs to `V` for any `S ∈ V`. -/
theorem reqFinStep_mem (hx : X ∈ V) (r ext : ℕ) {S : ZFSet.{u}} (hSm : S ∈ V) :
    reqFinStep V X r ext S ∈ V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP1 := powersetIn_mem (prod_mem hω hx)
  have hP2 := powersetIn_mem hP1
  have hAmb := prod_mem hω hP2
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hpm := def_pairMeetZF hx r ext
  have hpm_m : ∀ N₁ ∈ V, ∀ N₂ ∈ V, ∀ M₁ ∈ V, ∀ M₂ ∈ V,
      pairMeetZF V X (zfNat r) N₁ N₂ (zfNat ext) M₁ M₂ ∈ V :=
    fun _ h1 _ h2 _ h3 _ h4 ↦ pairMeetZF_mem hx (zfNat_mem_V9 r) h1 h2 (zfNat_mem_V9 ext) h3 h4
  have hpm' : DefinablePred V fun ρ ↦
      ρ 0 = pairMeetZF V X (zfNat r) (ρ 5) (ρ 4) (zfNat ext) (ρ 3) (ρ 2) :=
    (hpm.reindex fun | 0 => 5 | 1 => 4 | 2 => 3 | 3 => 2 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
  have _ := hSm
  refine union_mem hSm (sep_mem_of_definable ?_ hAmb)
  have h1 : Definable1 V fun p ↦ ∃ p₁ ∈ S, ∃ p₂ ∈ S,
      ∃ N₁ ∈ ZFSet.omega.{u}, ∃ N₂ ∈ ZFSet.omega.{u}, ∃ M₁ ∈ V, ∃ M₂ ∈ V,
        p₁ = ZFSet.pair N₁ M₁ ∧ p₂ = ZFSet.pair N₂ M₂ ∧
        ∃ s ∈ V, s = ordAdd N₁ N₂ ∧
        ∃ M ∈ V, M = pairMeetZF V X (zfNat r) N₁ N₂ (zfNat ext) M₁ M₂ ∧
          p = ZFSet.pair s M := by
    zfdef [hadd, hadd_m, hpm']
  exact h1.of_iff fun _ _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun N₁ ↦ and_congr_right fun hN₁ ↦ exists_congr fun N₂ ↦ and_congr_right fun hN₂ ↦
    exists_congr fun M₁ ↦ and_congr_right fun hM₁ ↦ exists_congr fun M₂ ↦ and_congr_right fun hM₂ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, rfl, _, _, rfl, he⟩ ↦ he,
       fun he ↦ ⟨_, hadd_m _ (TransitiveModel.trans hω hN₁) _ (TransitiveModel.trans hω hN₂),
         rfl, _, pairMeetZF_mem hx (zfNat_mem_V9 r) (TransitiveModel.trans hω hN₁)
           (TransitiveModel.trans hω hN₂) (zfNat_mem_V9 ext) hM₁ hM₂, rfl, he⟩⟩

/-- Existence of the internal countable `pairMeetZF`-closure of any countable
family `𝒞` of Borel request pairs `(zfNat N, M)`. -/
theorem reqFinClosure_exists (hx : X ∈ V) (r ext : ℕ)
    {𝒞 : ZFSet.{u}} (h𝒞m : 𝒞 ∈ V) (h𝒞cnt : IsCountableIn V 𝒞)
    (h𝒞_sub : ∀ p ∈ 𝒞, ∃ N : ℕ, ∃ M ∈ borel V X (zfNat (r + N + ext)),
      p = ZFSet.pair (zfNat N) M) :
    ∃ 𝒞' ∈ V, IsCountableIn V 𝒞' ∧ 𝒞 ⊆ 𝒞' ∧
      (∀ p ∈ 𝒞', ∃ N : ℕ, ∃ M ∈ borel V X (zfNat (r + N + ext)),
        p = ZFSet.pair (zfNat N) M) ∧
      (∀ p₁ ∈ 𝒞', ∀ p₂ ∈ 𝒞', ∀ N₁ M₁ N₂ M₂,
        p₁ = ZFSet.pair (zfNat N₁) M₁ → p₂ = ZFSet.pair (zfNat N₂) M₂ →
        ZFSet.pair (zfNat (N₁ + N₂)) (pairMeet V X r N₁ N₂ ext M₁ M₂) ∈ 𝒞') ∧
      (∀ (P : ZFSet.{u} → Prop),
        (∀ p ∈ 𝒞, P p) →
        (∀ S, (∀ p ∈ S, P p) → ∀ p ∈ reqFinStep V X r ext S, P p) →
        ∀ p ∈ 𝒞', P p) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP1 := powersetIn_mem (prod_mem hω hx)
  have hP2 := powersetIn_mem hP1
  have hAmb := prod_mem hω hP2
  have hPA := powersetIn_mem hAmb
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hpm := def_pairMeetZF hx r ext
  have hpm' : DefinablePred V fun ρ ↦
      ρ 0 = pairMeetZF V X (zfNat r) (ρ 5) (ρ 4) (zfNat ext) (ρ 3) (ρ 2) :=
    (hpm.reindex fun | 0 => 5 | 1 => 4 | 2 => 3 | 3 => 2 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
  have hstep_def : Definable2 V fun S T ↦ T = reqFinStep V X r ext S := by
    have _ := hAmb
    have h : Definable2 V fun S T ↦ ∀ p ∈ V, p ∈ T ↔ p ∈ S ∨
        (p ∈ ZFSet.prod ZFSet.omega.{u}
            (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X))) ∧
          ∃ p₁ ∈ S, ∃ p₂ ∈ S,
          ∃ N₁ ∈ ZFSet.omega.{u}, ∃ N₂ ∈ ZFSet.omega.{u}, ∃ M₁ ∈ V, ∃ M₂ ∈ V,
            p₁ = ZFSet.pair N₁ M₁ ∧ p₂ = ZFSet.pair N₂ M₂ ∧
            ∃ s ∈ V, s = ordAdd N₁ N₂ ∧
            ∃ M ∈ V, M = pairMeetZF V X (zfNat r) N₁ N₂ (zfNat ext) M₁ M₂ ∧
              p = ZFSet.pair s M) := by
      zfdef [hadd, hadd_m, hpm']
    exact h.of_iff fun ρ hρ ↦ by
      have hsm := reqFinStep_mem hx r ext (hρ 0)
      have hiff : ∀ p, (∃ p₁ ∈ ρ 0, ∃ p₂ ∈ ρ 0,
            ∃ N₁ ∈ ZFSet.omega.{u}, ∃ N₂ ∈ ZFSet.omega.{u}, ∃ M₁ ∈ V, ∃ M₂ ∈ V,
              p₁ = ZFSet.pair N₁ M₁ ∧ p₂ = ZFSet.pair N₂ M₂ ∧
              ∃ s ∈ V, s = ordAdd N₁ N₂ ∧
              ∃ M ∈ V, M = pairMeetZF V X (zfNat r) N₁ N₂ (zfNat ext) M₁ M₂ ∧
                p = ZFSet.pair s M) ↔
          (∃ p₁ ∈ ρ 0, ∃ p₂ ∈ ρ 0,
            ∃ N₁ ∈ ZFSet.omega.{u}, ∃ N₂ ∈ ZFSet.omega.{u}, ∃ M₁ ∈ V, ∃ M₂ ∈ V,
              p₁ = ZFSet.pair N₁ M₁ ∧ p₂ = ZFSet.pair N₂ M₂ ∧
              p = ZFSet.pair (ordAdd N₁ N₂)
                (pairMeetZF V X (zfNat r) N₁ N₂ (zfNat ext) M₁ M₂)) := fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun N₁ ↦ and_congr_right fun hN₁ ↦
        exists_congr fun N₂ ↦ and_congr_right fun hN₂ ↦
        exists_congr fun M₁ ↦ and_congr_right fun hM₁ ↦
        exists_congr fun M₂ ↦ and_congr_right fun hM₂ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, rfl, _, _, rfl, he⟩ ↦ he,
           fun he ↦ ⟨_, hadd_m _ (TransitiveModel.trans hω hN₁) _ (TransitiveModel.trans hω hN₂),
             rfl, _, pairMeetZF_mem hx (zfNat_mem_V9 r) (TransitiveModel.trans hω hN₁)
               (TransitiveModel.trans hω hN₂) (zfNat_mem_V9 ext) hM₁ hM₂, rfl, he⟩⟩
      constructor
      · intro hall; refine ZFSet.ext fun p ↦ ?_
        by_cases hpm' : p ∈ V
        · rw [hall p hpm', reqFinStep, ZFSet.mem_union, ZFSet.mem_sep, hiff p]
        · exact ⟨fun h1 ↦ (hpm' (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (hpm' (TransitiveModel.trans hsm h1)).elim⟩
      · intro he p _; rw [he, reqFinStep, ZFSet.mem_union, ZFSet.mem_sep, hiff p]
  let R (n g T : ZFSet.{u}) : Prop :=
    (n = ∅ ∧ T = 𝒞) ∨
    (∃ m ∈ n, n = insert m m ∧ ∃ S ∈ V, ZFSet.pair m S ∈ g ∧ T = reqFinStep V X r ext S)
  have hR_def : Definable3 V R := by
    have _ := h𝒞m; have _ : (∅ : ZFSet.{u}) ∈ V := empty_mem V
    zfdef [hstep_def]
  have h0_mem : (∅ : ZFSet.{u}) ∈ powersetIn V (ZFSet.prod ZFSet.omega.{u}
      (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)))) :=
    (mem_powersetIn hAmb).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  obtain ⟨T, hTm, hTf, hTspec⟩ :=
    exists_recursion_of_definable hω isOrdinal_omega hPA h0_mem hR_def
  have h𝒞_in : 𝒞 ∈ powersetIn V (ZFSet.prod ZFSet.omega.{u}
      (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)))) := by
    refine (mem_powersetIn hAmb).mpr ⟨h𝒞m, fun p hp ↦ ?_⟩
    obtain ⟨N, M, hMb, rfl⟩ := h𝒞_sub p hp
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega N, borel_sub_amb hx (r + N + ext) hMb⟩
  have hT_zero : apply T (zfNat 0) = 𝒞 := by
    have h0 := hTspec ∅ ZFSet.omega_zero ⟨𝒞, h𝒞_in, .inl ⟨rfl, rfl⟩⟩
    rcases h0 with ⟨_, h⟩ | ⟨m, hm, _, _⟩
    · exact h
    · exact (ZFSet.notMem_empty m hm).elim
  have hT_succ : ∀ k : ℕ, apply T (zfNat (k + 1)) = reqFinStep V X r ext (apply T (zfNat k)) := by
    intro k
    have hskw : zfNat.{u} (k + 1) ∈ ZFSet.omega.{u} := zfNat_mem_omega (k + 1)
    have hkm : zfNat.{u} k ∈ zfNat.{u} (k + 1) := zfNat_mem_iff.mpr (Nat.lt_succ_self k)
    have hprev_in := apply_mem_codomain hTf (zfNat_mem_omega k)
    have hprev_m := TransitiveModel.trans hPA hprev_in
    have hprev_pair : ZFSet.pair (zfNat k) (apply T (zfNat k)) ∈ restrict T (zfNat (k + 1)) :=
      mem_restrict.mpr ⟨CaptureVertices.graph hTf (zfNat_mem_omega k), ⟨zfNat k, hkm, _, rfl⟩⟩
    have hnext_in : reqFinStep V X r ext (apply T (zfNat k)) ∈
        powersetIn V (ZFSet.prod ZFSet.omega.{u}
          (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)))) :=
      (mem_powersetIn hAmb).mpr ⟨reqFinStep_mem hx r ext hprev_m, fun p hp ↦
        (ZFSet.mem_union.mp hp).elim (((mem_powersetIn hAmb).mp hprev_in).2 ·)
          (fun h ↦ (ZFSet.mem_sep.mp h).1)⟩
    have hs := hTspec (zfNat (k + 1)) hskw
      ⟨_, hnext_in, .inr ⟨zfNat k, hkm, rfl, apply T (zfNat k), hprev_m, hprev_pair, rfl⟩⟩
    rcases hs with ⟨he, _⟩ | ⟨m, hm, hme, S, -, hmS, hTe⟩
    · exact (ZFSet.notMem_empty (zfNat k) (he ▸ hkm)).elim
    · have hmeq : m = zfNat k := by
        have := congrArg ZFSet.rank hme
        rw [rank_zfNat, ZFSet.rank_insert, max_eq_left (Order.le_succ m.rank)] at this
        have hmo := (isOrdinal_zfNat (k + 1)).mem hm
        have hmr : m.rank = (k : Ordinal.{u}) := by
          have h2 := congrArg ZFSet.rank hme
          rw [rank_zfNat, ZFSet.rank_insert, max_eq_left (Order.le_succ m.rank)] at h2
          rw [Nat.cast_succ, ← Order.succ_eq_add_one] at h2
          exact Order.succ_injective h2.symm
        rw [← hmo.toZFSet_rank_eq, hmr, zfNat_eq_toZFSet]
      subst hmeq
      have hSeq : S = apply T (zfNat k) :=
        (apply_eq_of_mem (isFunction_of_isFunc hTf) (mem_restrict.mp hmS).1).symm
      exact hTe.trans (congrArg (reqFinStep V X r ext) hSeq)
  have hT_props : ∀ k : ℕ,
      apply T (zfNat k) ∈ V ∧ IsCountableIn V (apply T (zfNat k)) ∧
      (∀ p ∈ apply T (zfNat k), ∃ N : ℕ, ∃ M ∈ borel V X (zfNat (r + N + ext)),
        p = ZFSet.pair (zfNat N) M) := by
    intro k
    induction k with
    | zero => rw [hT_zero]; exact ⟨h𝒞m, h𝒞cnt, h𝒞_sub⟩
    | succ k ih =>
      rw [hT_succ k]; exact reqFinStep_countable hx r ext ih.1 ih.2.1 ih.2.2
  have hT_mono : ∀ {j k : ℕ}, j ≤ k → apply T (zfNat j) ⊆ apply T (zfNat k) := by
    intro j k hjk
    induction hjk with
    | refl => exact fun _ h ↦ h
    | step _ ih => exact fun p hp ↦ by rw [hT_succ]; exact ZFSet.mem_union.mpr (.inl (ih hp))
  let 𝒞' := ZFSet.sUnion (ran T)
  have h𝒞'm : 𝒞' ∈ V := sUnion_mem (ran_mem hTm)
  have h𝒞'cnt : IsCountableIn V 𝒞' :=
    hasInjectionIn_sUnion_of_indexed_countable hω hasInjectionIn_omega_prod_omega hTm
      (isFunction_of_isFunc hTf) (dom_eq_of_isFunc hTf) fun n hn ↦ by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn; exact (hT_props k).2.1
  have hmem_𝒞' : ∀ {p : ZFSet.{u}}, p ∈ 𝒞' ↔ ∃ k : ℕ, p ∈ apply T (zfNat k) := by
    intro p; rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨S, hS, hpS⟩
      obtain ⟨n, hnS⟩ := mem_ran.mp hS
      have hnw : n ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hTf.1 hnS)).1
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnw
      exact ⟨k, (apply_eq_of_mem (isFunction_of_isFunc hTf) hnS) ▸ hpS⟩
    · rintro ⟨k, hp⟩
      exact ⟨apply T (zfNat k),
        mem_ran.mpr ⟨zfNat k, CaptureVertices.graph hTf (zfNat_mem_omega k)⟩, hp⟩
  refine ⟨𝒞', h𝒞'm, h𝒞'cnt, fun p hp ↦ hmem_𝒞'.mpr ⟨0, hT_zero.symm ▸ hp⟩, ?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨k, hpk⟩ := hmem_𝒞'.mp hp
    exact (hT_props k).2.2 p hpk
  · intro p₁ hp₁ p₂ hp₂ N₁ M₁ N₂ M₂ e1 e2
    obtain ⟨k₁, h1⟩ := hmem_𝒞'.mp hp₁
    obtain ⟨k₂, h2⟩ := hmem_𝒞'.mp hp₂
    let k := max k₁ k₂
    have h1' : p₁ ∈ apply T (zfNat k) := hT_mono (le_max_left k₁ k₂) h1
    have h2' : p₂ ∈ apply T (zfNat k) := hT_mono (le_max_right k₁ k₂) h2
    obtain ⟨n₁, M₁', hM₁'b, e1'⟩ := (hT_props k).2.2 p₁ h1'
    obtain ⟨n₂, M₂', hM₂'b, e2'⟩ := (hT_props k).2.2 p₂ h2'
    obtain ⟨hN1, rfl⟩ := ZFSet.pair_inj.mp (e1.symm.trans e1')
    obtain ⟨hN2, rfl⟩ := ZFSet.pair_inj.mp (e2.symm.trans e2')
    have hN1e : N₁ = n₁ := zfNat_injective hN1
    have hN2e : N₂ = n₂ := zfNat_injective hN2
    subst hN1e hN2e
    have hMb := pairMeet_borel hx r N₁ N₂ ext hM₁'b hM₂'b
    have hM₁m := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V9 (r + N₁ + ext))) hM₁'b
    have hM₂m := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V9 (r + N₂ + ext))) hM₂'b
    refine hmem_𝒞'.mpr ⟨k + 1, ?_⟩
    rw [hT_succ k, reqFinStep, ZFSet.mem_union]
    refine .inr (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega (N₁ + N₂), borel_sub_amb hx (r + (N₁ + N₂) + ext) hMb⟩,
      p₁, h1', p₂, h2', zfNat N₁, zfNat_mem_omega N₁, zfNat N₂, zfNat_mem_omega N₂,
      M₁, hM₁m, M₂, hM₂m, e1, e2, ?_⟩)
    rw [ordAdd_zfNat, pairMeetZF_eq_zfNat hx r N₁ N₂ ext M₁ M₂]
  · intro P hP0 hPstep p hp
    obtain ⟨k, hpk⟩ := hmem_𝒞'.mp hp
    have hind : ∀ j : ℕ, ∀ q ∈ apply T (zfNat j), P q := by
      intro j; induction j with
      | zero => rw [hT_zero]; exact hP0
      | succ j ih => rw [hT_succ j]; exact hPstep _ ih
    exact hind k p hpk

/-- Semantic expansion of a request `(N, M)` as a finite conjunction of
reindexed requests from `𝒞`. -/
def ExpandsTo (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r ext : ℕ) (𝒞 : ZFSet.{u}) (N : ℕ) (M : ZFSet.{u}) : Prop :=
  ∃ l : List (Σ k : ℕ, ZFSet.{u} × (Fin k → Fin N)),
    (∀ e ∈ l, ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞) ∧
    ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N), ∀ z ∈ tuples V X (zfNat ext),
      concatTuple (r + N) ext (concatTuple r N a u) z ∈ M ↔
        ∀ e ∈ l, concatTuple (r + e.1) ext
          (concatTuple r e.1 a (reindexTuple N e.1 e.2.2 u)) z ∈ e.2.1

/-- Helper: `reindexTuple N N id u = u`. -/
private theorem reindexTuple_id (hx : X ∈ V) {N : ℕ} {u : ZFSet.{u}}
    (hu : u ∈ tuples V X (zfNat N)) :
    reindexTuple N N id u = u := by
  have hf1 := (mem_tuples hx (zfNat_mem_omega N)).mp (reindexTuple_mem_tuples hx id hu)
  have hf2 := (mem_tuples hx (zfNat_mem_omega N)).mp hu
  refine func_ext hf1 hf2 fun i hi ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hi
  exact apply_reindexTuple id u s

/-- Helper: `reindexTuple` composes. -/
private theorem reindexTuple_comp (hx : X ∈ V) {n₁ n₂ n₃ : ℕ}
    (f : Fin n₂ → Fin n₃) (g : Fin n₁ → Fin n₂) {u : ZFSet.{u}}
    (hu : u ∈ tuples V X (zfNat n₃)) :
    reindexTuple n₂ n₁ g (reindexTuple n₃ n₂ f u) = reindexTuple n₃ n₁ (f ∘ g) u := by
  have h1 := reindexTuple_mem_tuples hx f hu
  have hf1 := (mem_tuples hx (zfNat_mem_omega n₁)).mp (reindexTuple_mem_tuples hx g h1)
  have hf2 := (mem_tuples hx (zfNat_mem_omega n₁)).mp (reindexTuple_mem_tuples hx (f ∘ g) hu)
  refine func_ext hf1 hf2 fun i hi ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hi
  rw [apply_reindexTuple g _ s, apply_reindexTuple f u (g s), apply_reindexTuple (f ∘ g) u s]
  rfl

/-- Helper: split a tuple of length `N₁ + N₂` into its prefix and suffix. -/
private theorem concat_split_tuple (hx : X ∈ V) {N₁ N₂ : ℕ} {u : ZFSet.{u}}
    (hu : u ∈ tuples V X (zfNat (N₁ + N₂))) :
    let u₁ := reindexTuple (N₁ + N₂) N₁ (fun i ↦ ⟨i.val, by omega⟩) u
    let u₂ := reindexTuple (N₁ + N₂) N₂ (fun i ↦ ⟨N₁ + i.val, by omega⟩) u
    u₁ ∈ tuples V X (zfNat N₁) ∧ u₂ ∈ tuples V X (zfNat N₂) ∧
    concatTuple N₁ N₂ u₁ u₂ = u := by
  intro u₁ u₂
  have h1 := reindexTuple_mem_tuples hx (fun i : Fin N₁ ↦ ⟨i.val, by omega⟩) hu
  have h2 := reindexTuple_mem_tuples hx (fun i : Fin N₂ ↦ ⟨N₁ + i.val, by omega⟩) hu
  refine ⟨h1, h2, ?_⟩
  have hf1 := (mem_tuples hx (zfNat_mem_omega (N₁ + N₂))).mp (concatTuple_mem_tuples hx h1 h2)
  have hf2 := (mem_tuples hx (zfNat_mem_omega (N₁ + N₂))).mp hu
  refine func_ext hf1 hf2 fun i hi ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hi
  change apply (zfFinSeq (N₁ + N₂) fun t ↦
    if t.val < N₁ then apply u₁ (zfNat t.val) else apply u₂ (zfNat (t.val - N₁)))
    (zfNat s.val) = apply u (zfNat s.val)
  rw [tuple_apply (i := s)]
  by_cases hlt : s.val < N₁
  · rw [ite_eq_left hlt]
    exact apply_reindexTuple (fun i : Fin N₁ ↦ ⟨i.val, by omega⟩) u ⟨s.val, hlt⟩
  · rw [ite_eq_right hlt]
    let ι₂ : Fin N₂ → Fin (N₁ + N₂) := fun i ↦ ⟨N₁ + i.val, by omega⟩
    have h := apply_reindexTuple ι₂ u ⟨s.val - N₁, by omega⟩
    change apply (reindexTuple (N₁ + N₂) N₂ ι₂ u) (zfNat (s.val - N₁)) = apply u (zfNat s.val)
    rw [h]; congr 1; congr 1; dsimp [ι₂]; omega

/-- Helper: `ExpandsTo` is preserved by `pairMeet`. -/
private theorem expandsTo_pairMeet (hx : X ∈ V) {r ext N₁ N₂ : ℕ} {𝒞 M₁ M₂ : ZFSet.{u}}
    (h1 : ExpandsTo V X r ext 𝒞 N₁ M₁) (h2 : ExpandsTo V X r ext 𝒞 N₂ M₂) :
    ExpandsTo V X r ext 𝒞 (N₁ + N₂) (pairMeet V X r N₁ N₂ ext M₁ M₂) := by
  obtain ⟨l₁, hl₁, hiff₁⟩ := h1
  obtain ⟨l₂, hl₂, hiff₂⟩ := h2
  let ι₁ : Fin N₁ → Fin (N₁ + N₂) := fun i ↦ ⟨i.val, by omega⟩
  let ι₂ : Fin N₂ → Fin (N₁ + N₂) := fun i ↦ ⟨N₁ + i.val, by omega⟩
  let l : List (Σ k : ℕ, ZFSet.{u} × (Fin k → Fin (N₁ + N₂))) :=
    l₁.map (fun e ↦ ⟨e.1, e.2.1, ι₁ ∘ e.2.2⟩) ++
    l₂.map (fun e ↦ ⟨e.1, e.2.1, ι₂ ∘ e.2.2⟩)
  refine ⟨l, fun e he ↦ ?_, fun a ha u hu z hz ↦ ?_⟩
  · rcases List.mem_append.mp he with h | h
    · obtain ⟨e', he', rfl⟩ := List.mem_map.mp h; exact hl₁ e' he'
    · obtain ⟨e', he', rfl⟩ := List.mem_map.mp h; exact hl₂ e' he'
  · obtain ⟨hu₁, hu₂, huc⟩ := concat_split_tuple hx hu
    have h1' : reindexTuple (N₁ + N₂) N₁ ι₁ u ∈ tuples V X (zfNat N₁) := hu₁
    have h2' : reindexTuple (N₁ + N₂) N₂ ι₂ u ∈ tuples V X (zfNat N₂) := hu₂
    conv_lhs => rw [← huc]
    rw [mem_pairMeet_concat hx ha h1' h2' hz, hiff₁ a ha _ h1' z hz, hiff₂ a ha _ h2' z hz]
    constructor
    · rintro ⟨H1, H2⟩ e he
      rcases List.mem_append.mp he with h | h
      · obtain ⟨e', he', rfl⟩ := List.mem_map.mp h
        rw [← reindexTuple_comp hx ι₁ e'.2.2 hu]; exact H1 e' he'
      · obtain ⟨e', he', rfl⟩ := List.mem_map.mp h
        rw [← reindexTuple_comp hx ι₂ e'.2.2 hu]; exact H2 e' he'
    · intro H
      refine ⟨fun e' he' ↦ ?_, fun e' he' ↦ ?_⟩
      · have := H ⟨e'.1, e'.2.1, ι₁ ∘ e'.2.2⟩
          (List.mem_append_left _ (List.mem_map.mpr ⟨e', he', rfl⟩))
        rwa [← reindexTuple_comp hx ι₁ e'.2.2 hu] at this
      · have := H ⟨e'.1, e'.2.1, ι₂ ∘ e'.2.2⟩
          (List.mem_append_right _ (List.mem_map.mpr ⟨e', he', rfl⟩))
        rwa [← reindexTuple_comp hx ι₂ e'.2.2 hu] at this

/-- Unconditional `m = 0` Borel choice theorem (`guides.md` lines 59–69) for any
`BorelChoiceAlg` with `PosDef` and any countable `BorelReqFIP` request family `𝒞`. -/
theorem borel_choice_zero_fip (hx : X ∈ V) (hsec : Sections V X)
    {ext : ℕ} (alg : BorelChoiceAlg V X ext) (hpd : alg.PosDef) (r : ℕ)
    {𝒞 : ZFSet.{u}} (h𝒞m : 𝒞 ∈ V) (h𝒞cnt : IsCountableIn V 𝒞)
    (hfip : BorelReqFIP alg r 𝒞)
    (A : ℕ → ZFSet.{u}) (hA : ∀ k, A k ∈ borel V X (zfNat (r + ext))) :
    ∃ Φ : ℕ → ZFSet.{u}, (∀ k, Φ k ∈ borel V X (zfNat r)) ∧
      ∃ S : ℕ → ZFSet.{u},
        S 0 = tuples V X (zfNat (r + ext)) ∧
        (∀ k, S (k + 1) = signedFiber V X r ext (A k) (Φ k) ∩ S k) ∧
        ∀ k, S k ∈ borel V X (zfNat (r + ext)) ∧
          ∀ p ∈ 𝒞, ∀ N M, p = ZFSet.pair (zfNat N) M →
            ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
              alg.pos (r + N) (liftOuter V X r N ext (S k) ∩ M) (concatTuple r N a u) := by
  obtain ⟨𝒞', h𝒞'm, h𝒞'cnt, h𝒞_sub, h𝒞'_shape, h𝒞'_pair, h𝒞'_ind⟩ :=
    reqFinClosure_exists hx r ext h𝒞m h𝒞cnt hfip.1
  have hexp : ∀ p ∈ 𝒞', ∀ N M, p = ZFSet.pair (zfNat N) M → ExpandsTo V X r ext 𝒞 N M := by
    refine h𝒞'_ind (fun p ↦ ∀ N M, p = ZFSet.pair (zfNat N) M → ExpandsTo V X r ext 𝒞 N M)
      (fun p hp N M hpEq ↦ ?_) (fun W hW p hp N M hpEq ↦ ?_)
    · rw [hpEq] at hp
      refine ⟨[⟨N, M, id⟩], fun e he ↦ by rw [List.mem_singleton.mp he]; exact hp,
        fun a _ u hu z _ ↦ ?_⟩
      simp only [List.mem_singleton, forall_eq, reindexTuple_id hx hu]
    · rcases ZFSet.mem_union.mp hp with h1 | h2
      · exact hW p h1 N M hpEq
      · obtain ⟨-, p₁, hp₁, p₂, hp₂, N₁, hN₁ω, N₂, hN₂ω, M₁, -, M₂, -, e1, e2, he⟩ :=
          ZFSet.mem_sep.mp h2
        obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN₁ω
        obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₂ω
        rw [ordAdd_zfNat, pairMeetZF_eq_zfNat hx r n₁ n₂ ext M₁ M₂] at he
        obtain ⟨hNe, hMe⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans he)
        have hN : N = n₁ + n₂ := zfNat_injective hNe
        subst hN hMe
        exact expandsTo_pairMeet hx (hW p₁ hp₁ n₁ M₁ e1) (hW p₂ hp₂ n₂ M₂ e2)
  have h𝒞'_fip : ∀ p ∈ 𝒞', ∀ N M, p = ZFSet.pair (zfNat N) M →
      M ∈ borel V X (zfNat (r + N + ext)) ∧
      ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
        alg.pos (r + N) M (concatTuple r N a u) := by
    intro p hp N M hpEq
    obtain ⟨N', M', hM'b, hpEq'⟩ := h𝒞'_shape p hp
    obtain ⟨hNe, hMe⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans hpEq')
    subst hMe; have hN := zfNat_injective hNe; subst hN
    refine ⟨hM'b, fun a ha u hu ↦ ?_⟩
    obtain ⟨l, hl, hiff⟩ := hexp p hp N M hpEq
    let s := l.map (fun e ↦ (⟨e.1, e.2.1, reindexTuple N e.1 e.2.2 u⟩ :
      Σ _ : ℕ, ZFSet.{u} × ZFSet.{u}))
    have hpos_r := hfip.2 s (fun e he ↦ by
      obtain ⟨e', he', rfl⟩ := List.mem_map.mp he
      exact ⟨hl e' he', reindexTuple_mem_tuples hx e'.2.2 hu⟩) a ha
    let σ : Fin r → Fin (r + N) := fun i ↦ ⟨i.val, by omega⟩
    have hσ_eq : reindexTuple (r + N) r σ (concatTuple r N a u) = a := by
      have hau := concatTuple_mem_tuples hx ha hu
      have hf1 := (mem_tuples hx (zfNat_mem_omega r)).mp (reindexTuple_mem_tuples hx σ hau)
      have hf2 := (mem_tuples hx (zfNat_mem_omega r)).mp ha
      refine func_ext hf1 hf2 fun i hi ↦ ?_
      obtain ⟨s', rfl⟩ := index_cases hi
      rw [apply_reindexTuple σ _ s']
      change apply (zfFinSeq (r + N) fun t ↦
        if t.val < r then apply a (zfNat t.val) else apply u (zfNat (t.val - r)))
        (zfNat s'.val) = apply a (zfNat s'.val)
      rw [tuple_apply (i := ⟨s'.val, by omega⟩), ite_eq_left s'.isLt]
    have hre := (alg.pos_reindex σ _ (concatTuple r N a u) (concatTuple_mem_tuples hx ha hu)).mp
      (by rwa [hσ_eq])
    refine (alg.pos_congr (r + N) _ M (concatTuple r N a u) (concatTuple_mem_tuples hx ha hu)
      fun z hz ↦ ?_).mp hre
    let σ' : Fin (r + ext) → Fin (r + N + ext) := fun i ↦
      if h : i.val < r then ⟨(σ ⟨i.val, h⟩).val, by omega⟩ else ⟨r + N + (i.val - r), by omega⟩
    have hct := concatTuple_mem_tuples hx (concatTuple_mem_tuples hx ha hu) hz
    have hσ'_eq : reindexTuple (r + N + ext) (r + ext) σ'
        (concatTuple (r + N) ext (concatTuple r N a u) z) = concatTuple r ext a z := by
      have hf1 := (mem_tuples hx (zfNat_mem_omega (r + ext))).mp
        (reindexTuple_mem_tuples hx σ' hct)
      have hf2 := (mem_tuples hx (zfNat_mem_omega (r + ext))).mp (concatTuple_mem_tuples hx ha hz)
      refine func_ext hf1 hf2 fun i hi ↦ ?_
      obtain ⟨s', rfl⟩ := index_cases hi
      rw [apply_reindexTuple σ' _ s']
      dsimp only [σ', σ]
      by_cases hlt : s'.val < r
      · rw [dite_eq_left hlt]
        change apply (zfFinSeq (r + N + ext) fun t ↦
          if t.val < r + N then apply (concatTuple r N a u) (zfNat t.val)
          else apply z (zfNat (t.val - (r + N)))) (zfNat s'.val) =
          apply (zfFinSeq (r + ext) fun t ↦
            if t.val < r then apply a (zfNat t.val) else apply z (zfNat (t.val - r)))
            (zfNat s'.val)
        rw [tuple_apply (i := ⟨s'.val, by omega⟩), ite_eq_left (by dsimp; omega),
          tuple_apply (i := s'), ite_eq_left hlt]
        change apply (zfFinSeq (r + N) fun t ↦
          if t.val < r then apply a (zfNat t.val) else apply u (zfNat (t.val - r)))
          (zfNat s'.val) = _
        rw [tuple_apply (i := ⟨s'.val, by omega⟩), ite_eq_left hlt]
      · rw [dite_eq_right hlt]
        change apply (zfFinSeq (r + N + ext) fun t ↦
          if t.val < r + N then apply (concatTuple r N a u) (zfNat t.val)
          else apply z (zfNat (t.val - (r + N)))) (zfNat (r + N + (s'.val - r))) =
          apply (zfFinSeq (r + ext) fun t ↦
            if t.val < r then apply a (zfNat t.val) else apply z (zfNat (t.val - r)))
            (zfNat s'.val)
        rw [tuple_apply (i := ⟨r + N + (s'.val - r), by omega⟩), ite_eq_right (by dsimp; omega),
          tuple_apply (i := s'), ite_eq_right hlt]
        congr 1; congr 1; dsimp; omega
    have htail : (zfFinSeq ext fun i ↦
        apply (concatTuple r ext a z) (zfNat (r + i.val))) = z :=
      reindex_tail_concat hx ha hz
    simp only [ZFSet.mem_sep, hct, true_and, s, List.mem_map, forall_exists_index, and_imp,
      forall_apply_eq_imp_iff₂]
    rw [hσ'_eq, htail]
    simp only [concatTuple_mem_tuples hx ha hz, true_and]
    exact (hiff a ha u hu z hz).symm
  obtain ⟨Φ, hΦ, S, hS0, hSs, hSprop⟩ :=
    borel_choice_zero_of_pairClosed hx hsec alg hpd r h𝒞'm h𝒞'cnt
      (fun p hp ↦ let ⟨N, M, _, e⟩ := h𝒞'_shape p hp; ⟨N, M, e⟩)
      h𝒞'_fip h𝒞'_pair A hA
  exact ⟨Φ, hΦ, S, hS0, hSs, fun k ↦ ⟨(hSprop k).1, fun p hp N M hpEq ↦
    (hSprop k).2 p (h𝒞_sub hp) N M hpEq⟩⟩

end TopologyByExample.Forcing.CaptureWideModels
