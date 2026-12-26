/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Rows
public import TopologyByExample.Forcing.TightnessModels.FamilyParams
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.MeasuredQSet.InModel
import TopologyByExample.Forcing.MeasuredQSet.Splitting
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import all TopologyByExample.Forcing.TightnessModels.ClubFamily
import all TopologyByExample.Forcing.CreatureQSet.Numbers

/-!
# Coded families which avoid the slaloms of the measured ground model

The measured ground model has a sequence of slaloms `S δ` for `δ < ω₁`. We choose the functions of a
level tower such that they also avoid these slaloms. Then in each family of functions given by a
closed unbounded set and a relation, the function with index `l` avoids `S δ` whenever `δ ≤ l`. For
this, the slaloms with number `v` in the list for the level tower contain `S v` and `S (v + 1)`,
since the function with index `v + 1` may have values which avoid only the slaloms with numbers up
to `v`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LevelCoding

open TransitiveModel PartitionForcing CreatureQSet Filter
open BoundedQSet hiding IsTower

section Lists

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P s t : ℕ → ℕ} {B f y φ φ' C h l v S : ZFSet.{u}}

/-- A level tower for a list of slaloms is a level tower for each list of smaller slaloms. -/
theorem IsLevelTower.mono (hT : IsLevelTower V P φ' B f y)
    (h : ∀ v ∈ aleph1In V, ∀ S, ZFSet.pair v S ∈ φ → ∃ S', S ⊆ S' ∧ ZFSet.pair v S' ∈ φ') :
    IsLevelTower V P φ B f y :=
  have ho := isOrdinal_aleph1In (M := V)
  { hT with
    slalom_new := fun i hi j hj l hl S hS ↦ by
      have hj' := ho.isTransitive _ hi hj
      have hl' : l ∈ aleph1In V := (ZFSet.mem_insert_iff.mp hl).elim (fun h ↦ h ▸ hj')
        fun h ↦ ho.isTransitive _ hj' h
      obtain ⟨S', hSS, hS'⟩ := h l hl' S hS
      exact (hT.slalom_new i hi j hj l hl S' hS').mono fun k hk hB a ha hm ↦ hk hB a ha (hSS hm)
    slalom_family := fun i hi l hl S hS ↦ by
      have hl' : l ∈ aleph1In V := (ZFSet.mem_insert_iff.mp hl).elim (fun h ↦ h ▸ hi)
        fun h ↦ ho.isTransitive _ hi h
      obtain ⟨S', hSS, hS'⟩ := h l hl' S hS
      exact (hT.slalom_family i hi l hl S' hS').mono fun k hk a ha hm ↦ hk a ha (hSS hm) }

/-- **Level towers which avoid a list of all slaloms and a given sequence of slaloms.** -/
theorem exists_isLevelTower_sequence {π σ τ Q : ZFSet.{u}} (hCH : CHIn V) (hσ : Width V s σ)
    (hτ : Width V (fun j ↦ s j + t j) τ) (hπ : Width V P π)
    (hP : ∀ j, (j + 1) * (s j + t j + 1) < P j) (hQ : Q ∈ V)
    (hQs : ∀ v ∈ aleph1In V, ∀ j : ℕ, {a | ZFSet.pair v (ZFSet.pair (zfNat j) a) ∈ Q}.encard ≤ t j)
    (hQω : Q ⊆ ZFSet.prod (aleph1In V) (ZFSet.prod ZFSet.omega ZFSet.omega)) :
    ∃ φ B f y, IsLevelTower V P φ B f y ∧
      (∀ S, Slim V ZFSet.omega s S → ∃ v ∈ aleph1In V, ZFSet.pair v S ∈ φ) ∧
      ∃ φ', IsLevelTower V P φ' B f y ∧ ∀ v ∈ aleph1In V, ∃ S, ZFSet.pair v S ∈ φ' ∧
        ∀ q, ZFSet.pair v q ∈ Q → q ∈ S := by
  have hω := omega_mem (M := V)
  have hωω := prod_mem hω hω
  have h1 := aleph1In_mem (M := V)
  have h2 := powersetIn_mem hωω
  let T := ZFSet.sep (fun S ↦ Slim V ZFSet.omega s S)
    (powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hT : T ∈ V := sep_mem_of_definable (definable_slim hσ hω) h2
  have hTi {S} : S ∈ T ↔ Slim V ZFSet.omega s S :=
    ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ (mem_powersetIn hωω).mpr ⟨h.mem, h.sub⟩)
  let T' := ZFSet.sep (fun S ↦ Slim V ZFSet.omega (fun j ↦ s j + t j) S)
    (powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hT' : T' ∈ V := sep_mem_of_definable (definable_slim hτ hω) h2
  have hTi' {S} : S ∈ T' ↔ Slim V ZFSet.omega (fun j ↦ s j + t j) S :=
    ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ (mem_powersetIn hωω).mpr ⟨h.mem, h.sub⟩)
  have h0 : ∅ ∈ T := hTi.mpr ⟨empty_mem V, ZFSet.empty_subset _, fun n ↦
    le_of_eq_of_le (Set.encard_eq_zero.mpr (Set.eq_empty_iff_forall_notMem.mpr
      fun _ ↦ ZFSet.notMem_empty _)) zero_le⟩
  have hT1 : HasInjectionIn V T (aleph1In V) :=
    hasInjectionIn_trans hT h2 h1 (hasInjectionIn_of_subset hT fun _ h ↦ (ZFSet.mem_sep.mp h).1)
      (hasInjectionIn_trans h2 (powersetIn_mem hω) h1
        (hasInjectionIn_powersetIn_of_hasInjectionIn hωω hω hasInjectionIn_omega_prod_omega) hCH)
  obtain ⟨φ, hφ, hφf, hφs⟩ := hasSurjectionIn_of_hasInjectionIn hT h1 h0 hT1
  let φ' := ZFSet.pairSep (fun v S' ↦ ∃ S ∈ T, ZFSet.pair v S ∈ φ ∧
    ∀ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega, q ∈ S' ↔ (q ∈ S ∨ ZFSet.pair v q ∈ Q))
    (aleph1In V) T'
  have hφ' : φ' ∈ V := pairSep_mem (by zfdef) h1 hT'
  have hφi {v S' : ZFSet.{u}} : ZFSet.pair v S' ∈ φ' ↔ v ∈ aleph1In V ∧ S' ∈ T' ∧
      ∃ S ∈ T, ZFSet.pair v S ∈ φ ∧
        ∀ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega, q ∈ S' ↔ (q ∈ S ∨ ZFSet.pair v q ∈ Q) := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h, h', h''⟩ ↦ ⟨v, h, S', h', rfl, h''⟩⟩
    rintro ⟨x, hx, y, hy, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hx, hy, h⟩
  have key {v S : ZFSet.{u}} (hv : v ∈ aleph1In V) (hS : ZFSet.pair v S ∈ φ) :
      ∃ S', S ⊆ S' ∧ ZFSet.pair v S' ∈ φ' ∧ ∀ q, ZFSet.pair v q ∈ Q → q ∈ S' := by
    have hST := (ZFSet.pair_mem_prod.mp (hφf.1 hS)).2
    have hSs := hTi.mp hST
    have hSV := hSs.mem
    have hvV := trans h1 hv
    let S' := ZFSet.sep (fun q ↦ q ∈ S ∨ ZFSet.pair v q ∈ Q) (ZFSet.prod ZFSet.omega ZFSet.omega)
    have hS'V : S' ∈ V := sep_mem_of_definable (by zfdef) hωω
    refine ⟨S', fun q hq ↦ ZFSet.mem_sep.mpr ⟨hSs.sub hq, .inl hq⟩, hφi.mpr ⟨hv, hTi'.mpr
      ⟨hS'V, ZFSet.sep_subset, fun n ↦ ?_⟩, S, hST, hS, fun q hq ↦ ZFSet.mem_sep.trans
        (and_iff_right hq)⟩, fun q hq ↦ ZFSet.mem_sep.mpr
          ⟨(ZFSet.pair_mem_prod.mp (hQω hq)).2, .inr hq⟩⟩
    have hsub : slice S' n ⊆ slice S n ∪ {a | ZFSet.pair v (ZFSet.pair (zfNat n) a) ∈ Q} :=
      fun a ha ↦ (ZFSet.mem_sep.mp ha).2
    refine (Set.encard_le_encard hsub).trans ((Set.encard_union_le _ _).trans ?_)
    push_cast
    exact add_le_add (hSs.bound n) (hQs v hv n)
  have hφf' : ZFSet.IsFunc (aleph1In V) T' φ' := by
    refine ⟨fun z hz ↦ ?_, fun v hv ↦ ?_⟩
    · obtain ⟨v, hv, S, hS, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hv, hS⟩
    · obtain ⟨S, hS, hu⟩ := hφf.2 v hv
      obtain ⟨S', -, h', -⟩ := key hv hS
      refine ⟨S', h', fun S₂ h₂ ↦ ?_⟩
      obtain ⟨-, h₃, S₁, -, h₄, h₅⟩ := hφi.mp h'
      obtain ⟨-, h₃', S₁', -, h₄', h₅'⟩ := hφi.mp h₂
      obtain rfl := hu _ h₄
      obtain rfl := hu _ h₄'
      refine ZFSet.ext fun q ↦ ⟨fun hq ↦ ?_, fun hq ↦ ?_⟩
      · have := (hTi'.mp h₃').sub hq
        exact (h₅ q this).mpr ((h₅' q this).mp hq)
      · have := (hTi'.mp h₃).sub hq
        exact (h₅' q this).mpr ((h₅ q this).mp hq)
  obtain ⟨B, f, y, h⟩ := exists_isLevelTower hCH hπ hT' (fun S hS ↦ hTi'.mp hS) hφ' hφf' hP
  refine ⟨φ, B, f, y, h.mono fun v hv S hS ↦ (key hv hS).imp fun _ h ↦ ⟨h.1, h.2.1⟩,
    fun S hS ↦ hφs S (hTi.mpr hS), φ', h, fun v hv ↦ ?_⟩
  obtain ⟨S, hS, -⟩ := hφf.2 v hv
  exact (key hv hS).imp fun _ h ↦ h.2

/-- The function with index `l` avoids a slalom which is contained in the slaloms with the number
`l` and, if `l` is a successor, with the number of its predecessor. -/
theorem IsLevelTower.misses_self (hT : IsLevelTower V P φ B f y) (hCI : C ⊆ aleph1In V)
    (hl : l ∈ aleph1In V) (h₁ : ∃ S', S ⊆ S' ∧ ZFSet.pair l S' ∈ φ)
    (h₂ : ∀ v ∈ l, l = insert v v → ∃ S', S ⊆ S' ∧ ZFSet.pair v S' ∈ φ) :
    ∀ᶠ k : ℕ in atTop, CreatureQSet.Misses (clubFamily (aleph1In V) C h B f y) l S (zfNat k) := by
  have ho := isOrdinal_aleph1In (M := V)
  have hCo : ∀ x ∈ C, ZFSet.IsOrdinal x := fun x hx ↦ ho.mem (hCI hx)
  obtain ⟨S₁, hS₁, hS₁φ⟩ := h₁
  have hc : ∀ᶠ k : ℕ in atTop, ∀ a, Coded C h B f l (zfNat k) a → ZFSet.pair (zfNat k) a ∉ S := by
    by_cases hex : ∃ γ δ, Source C l γ δ
    · obtain ⟨γ, δ, hs⟩ := hex
      obtain ⟨S', hSS, v, hv, hS'⟩ : ∃ S', S ⊆ S' ∧ ∃ v ∈ insert γ γ, ZFSet.pair v S' ∈ φ := by
        rcases hs.2.2.2.2 with rfl | ⟨-, hγl, hγ⟩
        · exact ⟨S₁, hS₁, l, ZFSet.mem_insert _ _, hS₁φ⟩
        · have hlγ : l = insert γ γ := by
            refine ZFSet.ext fun β ↦ ⟨fun hβ ↦ ZFSet.mem_insert_iff.mpr ?_, fun hβ ↦ ?_⟩
            · exact (((ho.mem hl).mem hβ).mem_trichotomous (hCo γ hs.1)).elim .inr fun h ↦
                h.elim .inl fun h ↦ (hγ β hβ h).elim
            · exact (ZFSet.mem_insert_iff.mp hβ).elim (fun h ↦ h ▸ hγl) fun h ↦
                (ho.mem hl).isTransitive _ hγl h
          obtain ⟨S', h, h'⟩ := h₂ γ hγl hlγ
          exact ⟨S', h, γ, ZFSet.mem_insert _ _, h'⟩
      filter_upwards [hT.slalom_new δ (hCI hs.2.1) γ hs.2.2.1 v hv S' hS'] with k hk a ha hm
      obtain ⟨γ', hγ', δ', hδ', hγδ', hs', h₃, -, h₅, h₆⟩ := ha
      obtain ⟨rfl, rfl⟩ := Source.unique hCo hs ⟨hγ', hδ', hγδ', hs', h₆.imp And.left And.left⟩
      exact hk h₃ a h₅ (hSS hm)
    · refine .of_forall fun k a ha ↦ ?_
      obtain ⟨γ', hγ', δ', hδ', hγδ', hs', -, -, -, h₆⟩ := ha
      exact (hex ⟨γ', δ', hγ', hδ', hγδ', hs', h₆.imp And.left And.left⟩).elim
  filter_upwards [hc, hT.slalom_family l hl l (ZFSet.mem_insert _ _) S₁ hS₁φ] with k h₁ h₂ a ha
  obtain ⟨-, -, -, ha | ⟨-, ha⟩⟩ := mem_clubFamily.mp ha
  exacts [h₁ a ha, fun hm ↦ h₂ a ha (hS₁ hm)]

end Lists

section Base

open MeasuredModel MeasuredQSet PartitionTight

variable {M : CTM.{u}} {ι r : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

/-- The slaloms of the stages form a set in the model. -/
private theorem exists_slaloms {V : Set ZFSet.{u}} [TransitiveModel V] (h : IsBase V ι r U) :
    ∃ Q ∈ V, ∀ v q a, ZFSet.pair v (ZFSet.pair q a) ∈ Q ↔ v ∈ aleph1In V ∧
      ∃ i j : ℕ, q = zfNat i ∧ a = zfNat j ∧ j ∈ MeasuredModel.slalom (U v) i := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hPω := powersetIn_mem hω
  have hr := h.mem
  obtain ⟨π, hπ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  have h2 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  refine ⟨_, sep_mem_of_definable (P := fun z ↦ ∃ α ∈ aleph1In V, ∃ q ∈ ZFSet.omega.{u},
    ∃ v ∈ ZFSet.omega.{u}, z = ZFSet.pair α (ZFSet.pair q v) ∧
      ∃ w ∈ powersetIn V ZFSet.omega, ZFSet.pair α w ∈ r ∧ ∃ i ∈ ZFSet.omega.{u},
        ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair q v) i ∈ π ∧
          ZFSet.pair (ZFSet.pair (zfNat 1) i) j ∈ π ∧ j ∈ w) (by zfdef)
    (prod_mem h1 (prod_mem hω hω)), fun α q v ↦ ZFSet.mem_sep.trans ?_⟩
  have hf := isFunction_of_isFunc h.func
  have hpr {α} (hα : α ∈ aleph1In V) : ZFSet.pair α (natSet (U α)) ∈ r := by
    rw [← (h.real α hα).2]
    exact pair_apply_mem hf ((dom_eq_of_isFunc h.func).symm ▸ hα)
  constructor
  · rintro ⟨-, α', hα, q', hq, v', hv, he, w, -, hw, i, hi, j, hj, h3, h4, h5⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    rw [hp] at h3
    subst h3
    rw [hp] at h4
    subst h4
    rw [hf.2 _ _ _ hw (hpr hα)] at h5
    exact ⟨hα, q, v, rfl, rfl, (zfNat_mem_natSet (S := U α)).mp h5⟩
  · rintro ⟨hα, q, v, rfl, rfl, hv⟩
    have hq := zfNat_mem_omega.{u} q
    have hv' := zfNat_mem_omega.{u} v
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.pair_mem_prod.mpr ⟨hq, hv'⟩⟩, α, hα, _, hq, _, hv',
      rfl, _, (ZFSet.pair_mem_prod.mp (h.func.1 (hpr hα))).2, hpr hα, _, zfNat_mem_omega _, _,
      zfNat_mem_omega _, (hp _ _ _).mpr rfl, (hp _ _ _).mpr rfl, zfNat_mem_natSet.mpr hv⟩

/-- The width of the slaloms in the list for the level tower. -/
private theorem width_lt (j : ℕ) :
    (j + 1) * (Num.s j * Num.s' j + 2 * Num.s j + 1) < Num.P j := by
  have h₀ : 2 * (j + 1) ≤ Num.W j := by
    have h₁ : 1 ≤ ∏ i ∈ Finset.range (j + 1), Num.N i := Finset.prod_pos fun i _ ↦ Num.N_pos i
    have h₂ := Num.one_le_m j
    exact Nat.mul_le_mul (Nat.mul_le_mul h₁ (by omega : 2 ≤ 2 * Num.m j)) le_rfl |>.trans'
      (by omega)
  have h : 2 * (j + 1) ≤ Num.s' j :=
    h₀.trans ((Nat.le_mul_of_pos_left _ (by omega)).trans (Num.mul_W_le j))
  have h4 : 4 ≤ Num.s' j := by
    refine le_trans ?_ (Num.pow_W_le j)
    have h₁ : 2 ≤ (j + 1) * Num.W j := by nlinarith
    calc 4 = 2 ^ 2 := rfl
      _ ≤ ((j + 1) * Num.W j) ^ 2 := Nat.pow_le_pow_left h₁ 2
      _ ≤ _ := Nat.pow_le_pow_right (by omega) (by omega)
  rw [← Num.s'_pow, ← Num.s'_mul]
  generalize Num.s' j = q at h h4
  have h₁ := Nat.mul_le_mul h (le_refl (q * q * q + 2 * (q * q) + 1))
  have h₂ : 4 * (q * q) ≤ q * (q * q) := Nat.mul_le_mul h4 le_rfl
  have h₃ : 1 < q * q := by nlinarith
  have h₅ : q * (q * q * q + 2 * (q * q) + 1) < 2 * q ^ 4 := by
    have : q * q * q + 2 * (q * q) + 1 < 2 * (q * q * q) := by nlinarith
    calc _ < q * (2 * (q * q * q)) := Nat.mul_lt_mul_of_pos_left this (by omega)
      _ = 2 * q ^ 4 := by ring
  nlinarith

/-- In all families given by codes, the function with index `l` avoids the slalom `S δ` of the
ground model if `δ ≤ l`. -/
@[expose] def ClubData.Shuns (K : ClubData M.carrier) (U : ZFSet.{u} → Set ℕ) : Prop :=
  ∀ C h, C ⊆ aleph1In M.carrier → ∀ δ ∈ aleph1In M.carrier, ∀ l ∈ aleph1In M.carrier, l ∉ δ →
    ∀ᶠ j : ℕ in atTop, ∀ a ∈ MeasuredModel.slalom (U δ) j,
      ZFSet.pair l (ZFSet.pair (zfNat j) (zfNat a)) ∉
        clubFamily (aleph1In M.carrier) C h K.B K.f K.y

/-- **The data exist under CH for the measured creatures and the measured ground model.** -/
theorem exists_measuredClubData (hCH : CHIn M.carrier) :
    ∃ (U : ZFSet.{u} → Set ℕ) (K : ClubData M.carrier), IsMeasured M U K.D ∧ K.Shuns U := by
  obtain ⟨ι, r₀, U, hB⟩ := exists_isBase hCH
  have ho := isOrdinal_aleph1In (M := M.carrier)
  have h1 := aleph1In_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have hωω := prod_mem hω hω
  have hsp := Primrec.nat_iff.mpr Num.primrec_s
  have hsp' := Primrec.nat_iff.mpr Num.primrec_s'
  obtain ⟨π, hπ⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_P
  have hm := Primrec.nat_mul.comp hsp hsp'
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := M.carrier) (Primrec.nat_iff.mp hm)
  obtain ⟨τ, hτ⟩ := exists_width_of_primrec (V := M.carrier) (Primrec.nat_iff.mp
    (Primrec.nat_add.comp hm (Primrec.nat_mul.comp (.const 2) hsp)))
  -- The slaloms with numbers `v` and `v + 1`.
  obtain ⟨Q₀, hQ₀, hQi⟩ := exists_slaloms hB
  let Q := ZFSet.pairSep (fun v q ↦ ZFSet.pair v q ∈ Q₀ ∨ ∃ w ∈ aleph1In M.carrier,
    (v ∈ w ∧ (∀ x ∈ w, x = v ∨ x ∈ v) ∧ ∀ x ∈ v, x ∈ w) ∧ ZFSet.pair w q ∈ Q₀)
    (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hQ : Q ∈ M.carrier := pairSep_mem (by zfdef) h1 hωω
  have hs {v w : ZFSet.{u}} : (v ∈ w ∧ (∀ x ∈ w, x = v ∨ x ∈ v) ∧ ∀ x ∈ v, x ∈ w) ↔
      w = insert v v :=
    ⟨fun ⟨h, h', h''⟩ ↦ ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_insert_iff.mpr (h' x hx),
      fun hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h₁ ↦ h₁ ▸ h) (h'' x)⟩, fun h ↦ h ▸
        ⟨ZFSet.mem_insert _ _, fun x hx ↦ ZFSet.mem_insert_iff.mp hx,
          fun x hx ↦ ZFSet.mem_insert_of_mem _ hx⟩⟩
  have hQm {v q : ZFSet.{u}} (hv : v ∈ aleph1In M.carrier) : ZFSet.pair v q ∈ Q ↔
      q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∧ (ZFSet.pair v q ∈ Q₀ ∨
        ZFSet.pair (insert v v) q ∈ Q₀) := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨hq, h⟩ ↦ ⟨v, hv, q, hq, rfl, h.imp_right fun h ↦
      ⟨_, isLimitOrdinal_aleph1In.2.2 v hv, hs.mpr rfl, h⟩⟩⟩
    rintro ⟨v', -, q', hq, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨hq, h.imp_right ?_⟩
    rintro ⟨w, -, hw, h⟩
    exact hs.mp hw ▸ h
  have hcard {v : ZFSet.{u}} (hv : v ∈ aleph1In M.carrier) (j : ℕ) :
      {a | ZFSet.pair v (ZFSet.pair (zfNat j) a) ∈ Q₀}.encard ≤ Num.s j := by
    obtain ⟨G, -, hG, -⟩ := hB.stage v hv
    refine le_trans (le_of_eq_of_le ?_ (Set.encard_image_le (zfNat.{u}) _))
      (few_iff.mp (hG.few j))
    refine congrArg _ (Set.ext fun a ↦ (hQi v _ a).trans ⟨?_, ?_⟩)
    · rintro ⟨-, i, a, hi, rfl, ha⟩
      obtain rfl := zfNat_injective hi
      exact ⟨a, ha, rfl⟩
    · rintro ⟨a, ha, rfl⟩
      exact ⟨hv, j, a, rfl, rfl, ha⟩
  obtain ⟨φ, B, f, y, hT, hφ, φ', hT', hφ'⟩ := exists_isLevelTower_sequence (P := Num.P)
    (s := fun j ↦ Num.s j * Num.s' j) (t := fun j ↦ 2 * Num.s j) hCH hσ hτ hπ width_lt hQ
    (fun v hv j ↦ by
      refine (Set.encard_le_encard (t := {a | ZFSet.pair v (ZFSet.pair (zfNat j) a) ∈ Q₀} ∪
        {a | ZFSet.pair (insert v v) (ZFSet.pair (zfNat j) a) ∈ Q₀}) fun a ha ↦
          ((hQm hv).mp ha).2).trans ((Set.encard_union_le _ _).trans ?_)
      refine (add_le_add (hcard hv j)
        (hcard (isLimitOrdinal_aleph1In.2.2 v hv) j)).trans (le_of_eq ?_)
      push_cast
      ring) (fun z hz ↦ by
        obtain ⟨v, hv, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hv, hq⟩)
  -- The parameters.
  obtain ⟨r, h, -, ⟨ν, hν⟩, ⟨ρ, hρ, hr⟩, β, hβ, hβi⟩ := exists_measured_mem M.carrier
  have hfix (j : ℕ) : fixed (Num.P j) (r j) {d | d < MeasuredQSet.labels j} = ∅ := by
    obtain ⟨F, hF, hc⟩ := (measuredSystem h).all (le_refl j)
    have := hc.card
    rwa [Nat.sub_self, zero_mul, Nat.le_zero, Finset.card_eq_zero, hF] at this
  obtain ⟨D, h1', h2, h3, h4⟩ := exists_params_of_family hB.isFamily hB.avoiding (measuredSystem h)
    hfix (fun j ↦ show 0 < patt j by unfold patt; omega) (fun j ↦ by
      refine le_trans (le_of_eq ?_) (pow_nodes_le j)
      rfl) hν hρ hr hβ hβi
  have hνM := hν.mem
  refine ⟨U, ⟨D, _, sep_mem_of_definable (P := fun z ↦ ∃ j ∈ ZFSet.omega.{u},
    ∃ d ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, z = ZFSet.pair j (ZFSet.pair d a) ∧
      ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair j n ∈ ν ∧ d ∈ n) (by zfdef) hρ, fun j d a ↦ ?_, φ, B, f, y,
    hT, hφ⟩, ⟨⟨ι, r₀, hB⟩, h2, ⟨r, h, h1', h3⟩, MeasuredQSet.System.Thins.of_heq
      (thins_measuredSystem h) h1' h2 h3, CreatureTower.treeFacts D, h4⟩,
      fun C h' hC δ hδ l hl hlδ ↦ ?_⟩
  · rw [ZFSet.mem_sep, hr, h1', h2, and_comm]
    refine and_congr_left fun _ ↦ ⟨?_, fun hd ↦ ⟨_, zfNat_mem_omega j, _, zfNat_mem_omega d, _,
      zfNat_mem_omega a, rfl, _, zfNat_mem_omega _, hν.val j, zfNat_mem_iff.mpr hd⟩⟩
    rintro ⟨j', -, d', -, a', -, he, n, -, hn, hd⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he'
    exact zfNat_mem_iff.mp (hν.eq hn ▸ hd)
  · -- The functions avoid the slaloms.
    let S := ZFSet.sep (fun q ↦ ZFSet.pair δ q ∈ Q₀) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega)
    have hS₁ : ∃ S', S ⊆ S' ∧ ZFSet.pair δ S' ∈ φ' := by
      obtain ⟨S', h, h'⟩ := hφ' δ hδ
      exact ⟨S', fun q hq ↦ h' q ((hQm hδ).mpr ((ZFSet.mem_sep.mp hq).imp_right .inl)), h⟩
    have key : ∀ᶠ k : ℕ in atTop,
        CreatureQSet.Misses (clubFamily (aleph1In M.carrier) C h' B f y) l S (zfNat k) := by
      rcases (ho.mem hδ).mem_trichotomous (ho.mem hl) with hδl | rfl | hδl
      · obtain ⟨S', h, h'⟩ := hS₁
        exact (hT'.misses hC h' hl hδl).mono fun k hk a ha hm ↦ hk a ha (h hm)
      · refine hT'.misses_self hC hδ hS₁ fun v hv he ↦ ?_
        have hv1 := ho.isTransitive _ hδ hv
        obtain ⟨S', h, h'⟩ := hφ' v hv1
        exact ⟨S', fun q hq ↦ h' q ((hQm hv1).mpr ((ZFSet.mem_sep.mp hq).imp_right fun h ↦
          .inr (he ▸ h))), h⟩
      · exact (hlδ hδl).elim
    filter_upwards [key] with j hj a ha hx
    exact hj _ hx (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j,
      zfNat_mem_omega a⟩, (hQi _ _ _).mpr ⟨hδ, j, a, rfl, rfl, ha⟩⟩)

end Base

end TopologyByExample.Forcing.LevelCoding
