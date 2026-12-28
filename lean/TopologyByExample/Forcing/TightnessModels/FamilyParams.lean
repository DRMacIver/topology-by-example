/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.MeasureTheory.Covering.Besicovitch
public import TopologyByExample.Forcing.CreatureQSet.Poset
public import TopologyByExample.Forcing.MeasuredQSet.Instances
public import TopologyByExample.Forcing.MeasuredQSet.Params
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.TightnessModels.ClubTower
public import TopologyByExample.Forcing.TightnessModels.LevelFunctions
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.MeasuredQSet.InModel
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Posets of trees for families of larger models

The poset of trees with big sets of labels is defined from a family of functions of the ground
model. We use the same big sets of labels for a family which belongs to a larger model. In this way
the results on the posets of trees apply to the families given by closed unbounded sets and
relations of the larger model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelCoding

open TransitiveModel PartitionForcing CreatureQSet Filter

section Valid

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]

/-- The formula for validity says that the family avoids slaloms and that the first uncountable
ordinal is the same. -/
theorem validOn_iff_avoiding {x σ : ZFSet.{u}} {s : ℕ → ℕ} (hMV : M ⊆ V) (hσ : Width M s σ)
    (hx : ∀ l j a, ZFSet.pair l (ZFSet.pair j a) ∈ x → a ∈ ZFSet.omega.{u}) :
    Params.ValidOn V x (aleph1In M) ZFSet.omega σ ↔
      aleph1In V = aleph1In M ∧ CreatureQSet.Avoiding V s x := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : (¬∃ f ∈ V, IsInjection (aleph1In M) ZFSet.omega f) ↔ aleph1In V = aleph1In M := by
    constructor
    · intro h
      refine (eq_aleph1In_of_char (hMV aleph1In_mem) isOrdinal_aleph1In h fun a ha ↦ ?_).symm
      obtain ⟨f, hf, h⟩ := isCountableIn_of_mem_aleph1In ha
      exact ⟨f, hMV hf, h⟩
    · intro h hc
      exact not_isCountableIn_aleph1In (M := V) (h ▸ hc)
  have hslim {S : ZFSet.{u}} (hS : S ∈ V) : ((∀ q ∈ S, ∃ n ∈ ZFSet.omega.{u},
      ∃ a ∈ ZFSet.omega.{u}, q = ZFSet.pair n a) ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ c ∈ ZFSet.omega.{u},
      ZFSet.pair n c ∈ σ → ∃ y ∈ V, (∀ a ∈ y, a ∈ ZFSet.omega) ∧
        (∀ a ∈ ZFSet.omega.{u}, a ∈ y ↔ ZFSet.pair n a ∈ S) ∧ ∃ f ∈ V, IsInjection y c f) ↔
      Slim V ZFSet.omega s S := by
    have hsz {y : ZFSet.{u}} {n : ℕ} (hy : y ∈ V) (hyω : ∀ a ∈ y, a ∈ ZFSet.omega)
        (hyi : ∀ a ∈ ZFSet.omega.{u}, a ∈ y ↔ ZFSet.pair (zfNat n) a ∈ S)
        (hS : ∀ a, ZFSet.pair (zfNat n) a ∈ S → a ∈ ZFSet.omega) :
        (∃ f ∈ V, IsInjection y (zfNat (s n)) f) ↔ (slice S n).encard ≤ s n := by
      refine (hasInjectionIn_iff_size hy (zfNat_mem _)
        (size_zfNat (s n) ▸ ENat.natCast_ne_top _)).trans ?_
      rw [size_zfNat]
      refine iff_of_eq (congrArg (· ≤ _) (congrArg Set.encard (Set.ext fun a ↦ ?_)))
      exact ⟨fun h ↦ (hyi a (hyω a h)).mp h, fun h ↦ (hyi a (hS a h)).mpr h⟩
    constructor
    · rintro ⟨hs, h⟩
      have hs' : S ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun q hq ↦ by
        obtain ⟨n, hn, a, ha, rfl⟩ := hs q hq
        exact ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩
      refine ⟨hS, hs', fun n ↦ ?_⟩
      obtain ⟨y, hy, hyω, hyi, hf⟩ := h _ (zfNat_mem_omega n) _ (zfNat_mem_omega _) (hσ.val n)
      exact (hsz hy hyω hyi fun a ha ↦ (ZFSet.pair_mem_prod.mp (hs' ha)).2).mp hf
    · intro h
      refine ⟨fun q hq ↦ ZFSet.mem_prod.mp (h.sub hq), fun n hn c _ hc ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain rfl := hσ.eq hc
      have hn := zfNat_mem (M := V) n
      have hy : ZFSet.sep (fun a ↦ ZFSet.pair (zfNat n) a ∈ S) ZFSet.omega ∈ V :=
        sep_mem_of_definable (by zfdef) hω
      have hyω : ∀ a ∈ ZFSet.sep (fun a ↦ ZFSet.pair (zfNat n) a ∈ S) ZFSet.omega,
        a ∈ ZFSet.omega := fun a ha ↦ (ZFSet.mem_sep.mp ha).1
      have hyi : ∀ a ∈ ZFSet.omega.{u}, a ∈ ZFSet.sep (fun a ↦ ZFSet.pair (zfNat n) a ∈ S)
        ZFSet.omega ↔ ZFSet.pair (zfNat n) a ∈ S := fun a ha ↦
          ZFSet.mem_sep.trans (and_iff_right ha)
      exact ⟨_, hy, hyω, hyi, (hsz hy hyω hyi fun a ha ↦
        (ZFSet.pair_mem_prod.mp (h.sub ha)).2).mpr (h.bound n)⟩
  have hmiss {ξ S : ZFSet.{u}} : (∀ l ∈ aleph1In M, ξ ⊆ l → ∃ k ∈ ZFSet.omega.{u},
      ∀ j ∈ ZFSet.omega.{u}, k ⊆ j → ∀ a ∈ ZFSet.omega.{u},
        ZFSet.pair l (ZFSet.pair j a) ∈ x → ZFSet.pair j a ∉ S) ↔
      ∀ l ∈ aleph1In M, ξ ⊆ l → ∀ᶠ j : ℕ in Filter.atTop, CreatureQSet.Misses x l S (zfNat j) := by
    refine forall₃_congr fun l _ _ ↦ ?_
    rw [exists_mem_omega, Filter.eventually_atTop]
    refine exists_congr fun k ↦ ⟨fun h j hj a ha ↦ ?_, fun h j hj hkj a _ ha ↦ ?_⟩
    · exact h _ (zfNat_mem_omega j) (zfNat_subset_iff.mpr hj) a
        (hx _ _ _ ha) ha
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact h j (zfNat_subset_iff.mp hkj) a ha
  constructor
  · rintro ⟨h, h'⟩
    have h := h1.mp h
    refine ⟨h, fun S hS ↦ ?_⟩
    obtain ⟨hS1, hS2⟩ := (hslim hS.mem).mpr hS
    obtain ⟨ξ, hξ, hx⟩ := h' S hS.mem hS1 hS2
    rw [h]
    exact ⟨ξ, hξ, hmiss.mp hx⟩
  · rintro ⟨h, h'⟩
    refine ⟨h1.mpr h, fun S hS hS1 hS2 ↦ ?_⟩
    obtain ⟨ξ, hξ, hx⟩ := h' S ((hslim hS).mp ⟨hS1, hS2⟩)
    rw [h] at hξ hx
    exact ⟨ξ, hξ, hmiss.mpr hx⟩

end Valid

/-- The labels of the sets which contain the values of the functions in the family `x`. The set `U`
gives the sets of points. -/
def edges (I x U : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ l ∈ I, ∃ j ∈ ZFSet.omega.{u}, ∃ d ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    ZFSet.pair l (ZFSet.pair j a) ∈ x ∧ ZFSet.pair j (ZFSet.pair d a) ∈ U ∧
      z = ZFSet.pair (ZFSet.pair l j) d) (ZFSet.prod (ZFSet.prod I ZFSet.omega) ZFSet.omega)

/-- The set of labels belongs to the model. -/
theorem edges_mem {N : Set ZFSet.{u}} [TransitiveModel N] {I x U : ZFSet.{u}} (hI : I ∈ N)
    (hx : x ∈ N) (hU : U ∈ N) : edges I x U ∈ N := by
  have hω := omega_mem (M := N)
  exact sep_mem_of_definable (by zfdef) (prod_mem (prod_mem hI hω) hω)

/-- The data in the ground model for the posets which code relations on the differences of a
tower. -/
structure ClubData (M : Set ZFSet.{u}) [TransitiveModel M] where
  /-- The big sets of labels, and a family of functions. -/
  D : Params M
  /-- The points in the sets with the given labels. -/
  U : ZFSet.{u}
  U_mem : U ∈ M
  mem_U : ∀ j d a : ℕ, ZFSet.pair (zfNat j) (ZFSet.pair (zfNat d) (zfNat a)) ∈ U ↔
    d < D.N j ∧ D.r j d a
  /-- The list of slaloms. -/
  φ : ZFSet.{u}
  /-- The levels. -/
  B : ZFSet.{u}
  /-- The partial functions. -/
  f : ZFSet.{u}
  /-- The fixed family. -/
  y : ZFSet.{u}
  tower : IsLevelTower M Num.P φ B f y
  slaloms : ∀ S, Slim M ZFSet.omega (fun n ↦ Num.s n * Num.s' n) S →
    ∃ v ∈ aleph1In M, ZFSet.pair v S ∈ φ

/-- The number of points is large in comparison with the slaloms in the list. -/
private theorem mul_lt (j : ℕ) : (j + 1) * (Num.s j * Num.s' j + 1) < Num.P j := by
  have h : 2 * (j + 1) ≤ Num.s' j := by
    refine le_trans ?_ ((Nat.le_mul_of_pos_left _ (by omega)).trans (Num.mul_W_le j))
    have h₁ : 1 ≤ ∏ i ∈ Finset.range (j + 1), Num.N i := Finset.prod_pos fun i _ ↦ Num.N_pos i
    have h₂ := Num.one_le_m j
    exact Nat.mul_le_mul (Nat.mul_le_mul h₁ (by omega : 2 ≤ 2 * Num.m j)) le_rfl |>.trans'
      (by omega)
  rw [← Num.s'_pow, ← Num.s'_mul]
  generalize Num.s' j = q at h
  have h₁ : 2 * (j + 1) * (q * q * q) ≤ q * (q * q * q) := Nat.mul_le_mul h le_rfl
  have h₂ : 2 * 1 * 1 ≤ q * q * q :=
    Nat.mul_le_mul (Nat.mul_le_mul (by omega) (by omega)) (by omega)
  have h₃ : q * 2 ≤ q * (q * q * q) := Nat.mul_le_mul le_rfl h₂
  have h₄ : q ^ 4 = q * (q * q * q) := by ring
  rw [h₄]
  nlinarith

/-- **The data exist under CH**, with the measured creatures. -/
theorem exists_clubData {M : Set ZFSet.{u}} [TransitiveModel M] (hCH : CHIn M) :
    ∃ (K : ClubData M) (r : ℕ → ℕ → ℕ → Prop)
      (h : ∀ j, MeasuredQSet.Uniform (Num.P j) (MeasuredQSet.labels j) (MeasuredQSet.patt j) j
        (r j)), K.D.r = r ∧ K.D.N = MeasuredQSet.labels ∧
          K.D.sys ≍ MeasuredQSet.measuredSystem h := by
  obtain ⟨π, hπ⟩ := exists_width_of_primrec (V := M) Num.primrec_P
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := M) Num.primrec_s
  obtain ⟨σ', hσ'⟩ := exists_width_of_primrec (V := M) Num.primrec_s'
  obtain ⟨φ, B, f, y, hT, hs⟩ := exists_isLevelTower_slaloms hCH (hσ.mul hσ').choose_spec hπ mul_lt
  obtain ⟨x, hx, hav⟩ := exists_avoiding hCH hσ hπ Num.mul_s_lt
  obtain ⟨r, h, -, ⟨ν, hν⟩, ⟨ρ, hρ, hr⟩, β, hβ, hβi⟩ := MeasuredQSet.exists_measured_mem M
  have hfix (j : ℕ) : fixed (Num.P j) (r j) {d | d < MeasuredQSet.labels j} = ∅ := by
    obtain ⟨F, hF, hc⟩ := (MeasuredQSet.measuredSystem h).all (le_refl j)
    have := hc.card
    rwa [Nat.sub_self, zero_mul, Nat.le_zero, Finset.card_eq_zero, hF] at this
  obtain ⟨D, h1, h2, h3, -⟩ := exists_params_of_family hx hav (MeasuredQSet.measuredSystem h) hfix
    (fun j ↦ show 0 < MeasuredQSet.patt j by unfold MeasuredQSet.patt; omega) (fun j ↦ by
      refine le_trans (le_of_eq ?_) (MeasuredQSet.pow_nodes_le j)
      rfl) hν hρ hr hβ hβi
  have hω := omega_mem (M := M)
  have hνM := hν.mem
  refine ⟨⟨D, _, sep_mem_of_definable (P := fun z ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ d ∈ ZFSet.omega.{u},
    ∃ a ∈ ZFSet.omega.{u}, z = ZFSet.pair j (ZFSet.pair d a) ∧
      ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair j n ∈ ν ∧ d ∈ n) (by zfdef) hρ, fun j d a ↦ ?_, φ, B, f, y,
    hT, hs⟩, r, h, h1, h2, h3⟩
  rw [ZFSet.mem_sep, hr, h1, h2, and_comm]
  refine and_congr_left fun _ ↦ ⟨?_, fun hd ↦ ⟨_, zfNat_mem_omega j, _, zfNat_mem_omega d, _,
    zfNat_mem_omega a, rfl, _, zfNat_mem_omega _, hν.val j, zfNat_mem_iff.mpr hd⟩⟩
  rintro ⟨j', -, d', -, a', -, he, n, -, hn, hd⟩
  obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he'
  exact zfNat_mem_iff.mp (hν.eq hn ▸ hd)

namespace ClubData

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] (K : ClubData M)

/-- The parameters for a family which belongs to a larger model. -/
def params (hMN : M ⊆ N) (h1 : aleph1In N = aleph1In M) {x : ZFSet.{u}} (hx : IsFamily N Num.P x)
    (hav : CreatureQSet.Avoiding N Num.s x) : Params N where
  r := K.D.r
  N := K.D.N
  sys := K.D.sys
  fixed_all := K.D.fixed_all
  fix_pos := K.D.fix_pos
  pow_le := K.D.pow_le
  ν := K.D.ν
  width_N := ⟨hMN K.D.width_N.mem, K.D.width_N.func, K.D.width_N.val⟩
  β := K.D.β
  β_mem := hMN K.D.β_mem
  mem_β := K.D.mem_β
  x := x
  family := hx
  avoiding := hav
  E := edges (aleph1In M) x K.U
  E_mem := edges_mem (hMN aleph1In_mem) hx.mem (hMN K.U_mem)
  mem_E l j d := by
    constructor
    · intro h
      obtain ⟨-, l', -, j', -, d', -, a, ha, hax, hU, he⟩ := ZFSet.mem_sep.mp h
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      exact ⟨a, hax, (K.mem_U _ _ _).mp hU⟩
    · rintro ⟨a, hax, h⟩
      have hl := h1 ▸ (ZFSet.pair_mem_prod.mp (hx.sub hax)).1
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hl, zfNat_mem_omega j⟩, zfNat_mem_omega d⟩, l, hl, _, zfNat_mem_omega j, _,
          zfNat_mem_omega d, _, zfNat_mem_omega a, hax, (K.mem_U _ _ _).mpr h, rfl⟩

end ClubData

end TopologyByExample.Forcing.LevelCoding
