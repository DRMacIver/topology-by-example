/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SymmetricSystems.InfPoset
public import TopologyByExample.Forcing.SequentialModels.FreeCriterion
public import TopologyByExample.Forcing.SequentialModels.FreeTransfer
public import TopologyByExample.Forcing.IndependentSplitting.Uniform
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Neighbourhoods for a relation of being far

Let `R` be a splitting relation of being far between sets of natural numbers in a transitive model.
We consider families of nonprincipal ultrafilters, called points, such that each infinite set
belongs to one of them. A point `x` is off the set `X` if `X` is far from a member of `x`, so that
`x` is in the interior of the complement of `X`.

* `FarFamily`: the relation with a family of points. `exists_farFamily` gives the family of all
  nonprincipal ultrafilters.
* `Points`: a list of `ℵ₁` points with a list of the infinite sets. `exists_points` proves that
  they exist under the continuum hypothesis, and `Points.family` is the family of these points.
* `FarFamily.InCl`: the infinite set `b` is in the closure of a set of points.
* `FarFamily.exists_mem_of_inCl`: if `b` is in the closure of `c` and belongs to a point off `X`,
  then some point of `c` is off `X`.
* `FarFamily.exists_nbhd`: each point is off the complement of a set which is far from an infinite
  subset of a given infinite set.
* `FarFamily.exists_pair`: finitely many neighbourhoods and infinite sets give one pair of far sets.
* `FarFamily.isFreeSequenceOn`: a criterion for free sequences.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.SymmetricSystems

open Forcing TransitiveModel IndependentSplitting
open TopologyByExample.Forcing (isOrdinal_omega)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B C D E W X a b c x y α : ZFSet.{u}}

/-- The sets of natural numbers in the model. -/
local notation "𝒫ω" => powersetIn V ZFSet.omega

theorem inter_pow (hA : A ∈ 𝒫ω) (hB : B ∈ 𝒫ω) : A ∩ B ∈ 𝒫ω := by
  have hω := omega_mem (M := V)
  rw [mem_powersetIn hω] at *
  exact ⟨inter_mem hA.1 hB.1, fun _ h ↦ hA.2 (ZFSet.mem_inter.mp h).1⟩

theorem union_pow (hA : A ∈ 𝒫ω) (hB : B ∈ 𝒫ω) : A ∪ B ∈ 𝒫ω := by
  have hω := omega_mem (M := V)
  rw [mem_powersetIn hω] at *
  exact ⟨union_mem hA.1 hB.1, fun _ h ↦ (ZFSet.mem_union.mp h).elim (hA.2 ·) (hB.2 ·)⟩

theorem compl_pow (hA : A ∈ 𝒫ω) : ZFSet.omega \ A ∈ 𝒫ω := by
  have hω := omega_mem (M := V)
  rw [mem_powersetIn hω] at *
  exact ⟨sdiff_mem hω hA.1, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩

/-- **Points for a relation of being far.** A splitting relation of being far and a family of
ultrafilters, called points, such that each infinite set belongs to one of them. -/
structure FarFamily (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The relation. -/
  R : ZFSet.{u}
  /-- The relation belongs to the model. -/
  R_mem : R ∈ V
  /-- The relation is one of being far. -/
  far : IsFarOn ZFSet.omega (powersetIn V ZFSet.omega) R
  /-- The relation is splitting. -/
  split : IsSplittingFarOn ZFSet.omega (powersetIn V ZFSet.omega) R
  /-- The set of the indices of the points. -/
  Pt : ZFSet.{u}
  /-- The set of indices belongs to the model. -/
  Pt_mem : Pt ∈ V
  /-- The point with a given index. -/
  val : ZFSet.{u} → ZFSet.{u}
  /-- The points are sets of sets of natural numbers. -/
  val_sub : ∀ x ∈ Pt, val x ⊆ powersetIn V ZFSet.omega
  /-- The points are ultrafilters. -/
  ultra : ∀ x ∈ Pt, IsUltrafilterIn V (val x)
  /-- Each infinite set belongs to a point. -/
  cover : ∀ b ∈ infs V, ∃ x ∈ Pt, b ∈ val x
  /-- The pairs of the index of a point and a member of the point. -/
  tab : ZFSet.{u}
  /-- The set of these pairs belongs to the model. -/
  tab_mem : tab ∈ V
  /-- The members of `tab`. -/
  mem_tab : ∀ {x a}, ZFSet.pair x a ∈ tab ↔ x ∈ Pt ∧ a ∈ val x

/-! ### Ultrafilters -/

theorem _root_.TopologyByExample.IndependentSplitting.IsUltrafilterIn.omega_mem' {U : ZFSet.{u}}
    (hU : IsUltrafilterIn V U) : ZFSet.omega ∈ U := by
  rcases hU.ultra _ omega_mem fun _ h ↦ h with h | h
  · exact h
  · obtain ⟨j, -, -, hj⟩ := hU.often _ h ∅ ZFSet.omega_zero
    exact ((ZFSet.mem_sdiff.mp hj).2 (ZFSet.mem_sdiff.mp hj).1).elim

/-- A finite family of members of an ultrafilter has a member of the ultrafilter below it. -/
theorem _root_.TopologyByExample.IndependentSplitting.IsUltrafilterIn.exists_finite
    {U : ZFSet.{u}} (hU : IsUltrafilterIn V U) {L : Set ZFSet.{u}} (hL : L.Finite)
    {F : ZFSet.{u} → ZFSet.{u}} (hF : ∀ ξ ∈ L, F ξ ∈ U) : ∃ E ∈ U, ∀ ξ ∈ L, E ⊆ F ξ := by
  induction L, hL using Set.Finite.induction_on with
  | empty => exact ⟨_, hU.omega_mem', fun _ h ↦ h.elim⟩
  | @insert x s _ _ ih =>
    obtain ⟨E, hE, h⟩ := ih fun ξ hξ ↦ hF ξ (.inr hξ)
    refine ⟨E ∩ F x, hU.inter _ hE _ (hF x (.inl rfl)), fun ξ hξ z hz ↦ ?_⟩
    obtain ⟨hz, hz'⟩ := ZFSet.mem_inter.mp hz
    rcases hξ with rfl | hξ
    exacts [hz', h ξ hξ hz]

private def Ult (p w y : ZFSet.{u}) : Prop :=
  (∀ A ∈ y, ∀ m ∈ w, ∃ j ∈ w, m ∈ j ∧ j ∈ A) ∧
    (∀ A ∈ y, ∀ B ∈ y, ∃ C ∈ y, ∀ n ∈ C, n ∈ A ∧ n ∈ B) ∧
    (∀ A ∈ y, ∀ B ∈ p, A ⊆ B → B ∈ y) ∧
    ∀ A ∈ p, A ∈ y ∨ ∃ B ∈ y, ∀ n ∈ B, n ∉ A

private theorem ult_iff (hy : y ∈ powersetIn V 𝒫ω) :
    Ult 𝒫ω ZFSet.omega y ↔ IsUltrafilterIn V y := by
  have hω := omega_mem (M := V)
  have hP := powersetIn_mem hω
  obtain ⟨hyV, hyP⟩ := (mem_powersetIn hP).mp hy
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    refine ⟨hyV, h1, fun A hA B hB ↦ ?_, fun A hA B hB hBω h ↦ h3 A hA B
      ((mem_powersetIn hω).mpr ⟨hB, hBω⟩) h, fun A hA hAω ↦ ?_⟩
    · obtain ⟨C, hC, h⟩ := h2 A hA B hB
      exact h3 C hC _ (inter_pow (hyP hA) (hyP hB)) fun n hn ↦ ZFSet.mem_inter.mpr (h n hn)
    · have hA' : A ∈ 𝒫ω := (mem_powersetIn hω).mpr ⟨hA, hAω⟩
      refine (h4 A hA').imp_right fun ⟨B, hB, h⟩ ↦ h3 B hB _ (compl_pow hA') fun n hn ↦
        ZFSet.mem_sdiff.mpr ⟨((mem_powersetIn hω).mp (hyP hB)).2 hn, h n hn⟩
  · intro h
    refine ⟨h.often, fun A hA B hB ↦ ⟨_, h.inter A hA B hB, fun n hn ↦ ZFSet.mem_inter.mp hn⟩,
      fun A hA B hB hAB ↦ ?_, fun A hA ↦ ?_⟩
    · obtain ⟨hB, hBω⟩ := (mem_powersetIn hω).mp hB
      exact h.upward A hA B hB hBω hAB
    · obtain ⟨hA, hAω⟩ := (mem_powersetIn hω).mp hA
      exact (h.ultra A hA hAω).imp_right fun h ↦ ⟨_, h, fun n hn ↦ (ZFSet.mem_sdiff.mp hn).2⟩

/-- Each infinite set belongs to a nonprincipal ultrafilter. -/
theorem exists_ultrafilter_mem (hb : b ∈ infs V) :
    ∃ y ∈ powersetIn V 𝒫ω, IsUltrafilterIn V y ∧ b ∈ y := by
  have hω := omega_mem (M := V)
  have hP := powersetIn_mem hω
  have hbV := (mem_infs.mp hb).1
  obtain ⟨U, hU⟩ := exists_isUltrafilterIn (N := V)
  have hUV := hU.mem
  obtain ⟨e, he, hef, h⟩ := exists_selector_of_definable (M := V) (I := ZFSet.omega) (B := b)
    (P := fun n m ↦ n ∈ m) hω hbV (by zfdef) fun n hn ↦ (mem_infs.mp hb).2.2 n hn
  have hei := isFunction_of_isFunc hef
  have hp {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ZFSet.pair n (apply e n) ∈ e :=
    pair_apply_mem hei ((dom_eq_of_isFunc hef).symm ▸ hn)
  let y := ZFSet.sep (fun A ↦ ∃ Z ∈ U, ∀ n ∈ Z, n ∈ ZFSet.omega → ∃ m ∈ A, ZFSet.pair n m ∈ e) 𝒫ω
  have hy : y ∈ V := sep_mem_of_definable (by zfdef) hP
  have hm {A : ZFSet.{u}} : A ∈ y ↔ A ∈ 𝒫ω ∧ ∃ Z ∈ U, ∀ n ∈ Z, n ∈ ZFSet.omega →
      ∃ m ∈ A, ZFSet.pair n m ∈ e :=
    ZFSet.mem_sep
  refine ⟨y, (mem_powersetIn hP).mpr ⟨hy, ZFSet.sep_subset⟩, ⟨hy, fun A hA m hm' ↦ ?_,
    fun A hA B hB ↦ ?_, fun A hA B hB hBω hAB ↦ ?_, fun A hA hAω ↦ ?_⟩, ?_⟩
  · obtain ⟨hA, Z, hZ, h'⟩ := hm.mp hA
    obtain ⟨n, hn, hmn, hnZ⟩ := hU.often Z hZ m hm'
    obtain ⟨j, hj, hnj⟩ := h' n hnZ hn
    have hjω := ((mem_powersetIn hω).mp hA).2 hj
    have := h n hn
    rw [apply_eq_of_mem hei hnj] at this
    exact ⟨j, hjω, (isOrdinal_omega.mem hjω).isTransitive _ this hmn, hj⟩
  · obtain ⟨hA, Z, hZ, h₁⟩ := hm.mp hA
    obtain ⟨hB, Z', hZ', h₂⟩ := hm.mp hB
    refine hm.mpr ⟨inter_pow hA hB, _, hU.inter Z hZ Z' hZ', fun n hn hnω ↦ ?_⟩
    obtain ⟨hn, hn'⟩ := ZFSet.mem_inter.mp hn
    obtain ⟨m, hm, hnm⟩ := h₁ n hn hnω
    obtain ⟨m', hm', hnm'⟩ := h₂ n hn' hnω
    exact ⟨m, ZFSet.mem_inter.mpr ⟨hm, hei.2 n m' m hnm' hnm ▸ hm'⟩, hnm⟩
  · obtain ⟨hA, Z, hZ, h₁⟩ := hm.mp hA
    exact hm.mpr ⟨(mem_powersetIn hω).mpr ⟨hB, hBω⟩, Z, hZ, fun n hn hnω ↦
      let ⟨m, hm, h⟩ := h₁ n hn hnω; ⟨m, hAB hm, h⟩⟩
  · have hA' : A ∈ 𝒫ω := (mem_powersetIn hω).mpr ⟨hA, hAω⟩
    have hZ : ZFSet.sep (fun n ↦ ∃ m ∈ A, ZFSet.pair n m ∈ e) ZFSet.omega ∈ V :=
      sep_mem_of_definable (by zfdef) hω
    refine (hU.ultra _ hZ ZFSet.sep_subset).imp (fun h ↦ hm.mpr ⟨hA', _, h, fun n hn _ ↦
      (ZFSet.mem_sep.mp hn).2⟩) fun h ↦ hm.mpr ⟨compl_pow hA', _, h, fun n hn hnω ↦ ?_⟩
    refine ⟨apply e n, ZFSet.mem_sdiff.mpr ⟨infs_omega hb (apply_mem_codomain hef hnω),
      fun h' ↦ (ZFSet.mem_sdiff.mp hn).2 (ZFSet.mem_sep.mpr ⟨hnω, _, h', hp hnω⟩)⟩, hp hnω⟩
  · exact hm.mpr ⟨infs_sub hb, _, hU.omega_mem', fun n hn _ ↦
      ⟨_, apply_mem_codomain hef hn, hp hn⟩⟩

/-- The family of all nonprincipal ultrafilters. -/
theorem exists_farFamily {R : ZFSet.{u}} (hR : R ∈ V) (hf : IsFarOn ZFSet.omega 𝒫ω R)
    (hs : IsSplittingFarOn ZFSet.omega 𝒫ω R) : ∃ D : FarFamily V, D.R = R := by
  have hP := powersetIn_mem (omega_mem (M := V))
  have hPP := powersetIn_mem hP
  let Pt := ZFSet.sep (Ult 𝒫ω ZFSet.omega) (powersetIn V 𝒫ω)
  have hPt : Pt ∈ V := sep_mem_of_definable (by unfold Ult; zfdef) hPP
  have hsub {x : ZFSet.{u}} (hx : x ∈ Pt) : x ⊆ 𝒫ω :=
    ((mem_powersetIn hP).mp (ZFSet.mem_sep.mp hx).1).2
  refine ⟨⟨R, hR, hf, hs, Pt, hPt, fun x ↦ x, fun _ ↦ hsub,
    fun x hx ↦ (ult_iff (ZFSet.mem_sep.mp hx).1).mp (ZFSet.mem_sep.mp hx).2, fun b hb ↦ ?_,
    ZFSet.sep (fun z ↦ ∃ x ∈ Pt, ∃ a ∈ x, z = ZFSet.pair x a) (ZFSet.prod Pt 𝒫ω),
    sep_mem_of_definable (by zfdef) (prod_mem hPt hP), fun {x a} ↦ ZFSet.mem_sep.trans
      ⟨?_, fun ⟨hx, ha⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hsub hx ha⟩, x, hx, a, ha, rfl⟩⟩⟩, rfl⟩
  · obtain ⟨y, hy, hyU, h⟩ := exists_ultrafilter_mem hb
    exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, (ult_iff hy).mpr hyU⟩, h⟩
  · rintro ⟨-, x, hx, a, ha, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨hx, ha⟩

namespace FarFamily

variable (Q : FarFamily V)

theorem pow_of_mem (hx : x ∈ Q.Pt) (h : A ∈ Q.val x) : A ∈ 𝒫ω := Q.val_sub x hx h

/-- The members of a point are infinite. -/
theorem infs_of_mem (hx : x ∈ Q.Pt) (h : A ∈ Q.val x) : A ∈ infs V := by
  have hA := (mem_powersetIn omega_mem).mp (Q.pow_of_mem hx h)
  exact mem_infs.mpr ⟨hA.1, hA.2, fun m hm ↦
    let ⟨j, _, h, h'⟩ := (Q.ultra x hx).often A h m hm; ⟨j, h', h⟩⟩

/-- A point which contains `a` contains each set which almost contains `a`. -/
theorem mem_of_almost (hx : x ∈ Q.Pt) (ha : a ∈ Q.val x) (hb : b ∈ 𝒫ω)
    (hab : AlmostSubset a b) : b ∈ Q.val x := by
  obtain ⟨hbV, hbω⟩ := (mem_powersetIn omega_mem).mp hb
  refine ((Q.ultra x hx).ultra b hbV hbω).resolve_right fun h ↦ ?_
  obtain ⟨N, hN, h'⟩ := hab
  obtain ⟨j, -, hNj, hj⟩ := (Q.ultra x hx).often _ ((Q.ultra x hx).inter _ ha _ h) N hN
  obtain ⟨hj, hj'⟩ := ZFSet.mem_inter.mp hj
  exact (ZFSet.mem_sdiff.mp hj').2 (h' j hj hNj)

theorem symm (hA : A ∈ 𝒫ω) (hB : B ∈ 𝒫ω) (h : ZFSet.pair A B ∈ Q.R) : ZFSet.pair B A ∈ Q.R :=
  Q.far.1 A hA B hB h

theorem mono (hA : A ∈ 𝒫ω) (hC : C ∈ 𝒫ω) (hB : B ∈ 𝒫ω) (hAC : A ⊆ C)
    (h : ZFSet.pair C B ∈ Q.R) : ZFSet.pair A B ∈ Q.R := Q.far.2.2.1 A hA C hC B hB hAC h

theorem mono_right (hA : A ∈ 𝒫ω) (hC : C ∈ 𝒫ω) (hB : B ∈ 𝒫ω) (hAC : A ⊆ C)
    (h : ZFSet.pair B C ∈ Q.R) : ZFSet.pair B A ∈ Q.R :=
  Q.symm hA hB (Q.mono hA hC hB hAC (Q.symm hB hC h))

theorem union (hA : A ∈ 𝒫ω) (hC : C ∈ 𝒫ω) (hB : B ∈ 𝒫ω)
    (h : ZFSet.pair A B ∈ Q.R) (h' : ZFSet.pair C B ∈ Q.R) : ZFSet.pair (A ∪ C) B ∈ Q.R :=
  Q.far.2.2.2.1 A hA C hC B hB _ (union_pow hA hC) rfl h h'

theorem between (hA : A ∈ 𝒫ω) (hB : B ∈ 𝒫ω) (h : ZFSet.pair A B ∈ Q.R) :
    ∃ C ∈ 𝒫ω, ZFSet.pair A C ∈ Q.R ∧ ZFSet.pair (ZFSet.omega \ C) B ∈ Q.R := by
  obtain ⟨C, hC, h₁, D, hD, hDC, h₂⟩ := Q.far.2.2.2.2 A hA B hB h
  refine ⟨C, hC, h₁, ?_⟩
  convert h₂
  ext n
  rw [ZFSet.mem_sdiff]
  exact ⟨fun h ↦ (hDC n h.1).mpr h.2, fun h ↦
    have hn := ((mem_powersetIn omega_mem).mp hD).2 h
    ⟨hn, (hDC n hn).mp h⟩⟩

/-- The point `x` is in the interior of the complement of `X`. -/
def Off (X x : ZFSet.{u}) : Prop := ∃ E ∈ Q.val x, ZFSet.pair X E ∈ Q.R

theorem Off.mono (h : Q.Off X x) (hx : x ∈ Q.Pt) (hX : X ∈ 𝒫ω) (hW : W ∈ 𝒫ω) (hs : W ⊆ X) :
    Q.Off W x :=
  let ⟨E, hE, h⟩ := h
  ⟨E, hE, Q.mono hW hX (Q.pow_of_mem hx hE) hs h⟩

/-- The pairs of a set `X` and a point which is off `X`. -/
noncomputable def offTab : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ X ∈ 𝒫ω, ∃ x ∈ Q.Pt, ∃ E ∈ 𝒫ω, z = ZFSet.pair X x ∧
    ZFSet.pair x E ∈ Q.tab ∧ ZFSet.pair X E ∈ Q.R) (ZFSet.prod 𝒫ω Q.Pt)

theorem offTab_mem : Q.offTab ∈ V := by
  have h1 := Q.Pt_mem
  have hP := powersetIn_mem (omega_mem (M := V))
  have hk := Q.tab_mem
  have hR := Q.R_mem
  exact sep_mem_of_definable (by zfdef) (prod_mem hP h1)

theorem mem_offTab : ZFSet.pair X x ∈ Q.offTab ↔ X ∈ 𝒫ω ∧ x ∈ Q.Pt ∧ Q.Off X x := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hX, hx, E, hE, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hX, hx⟩,
    X, hX, x, hx, E, Q.pow_of_mem hx hE, rfl, Q.mem_tab.mpr ⟨hx, hE⟩, h⟩⟩
  rintro ⟨-, X, hX, x, hx, E, -, h, hE, hR⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact ⟨hX, hx, E, (Q.mem_tab.mp hE).2, hR⟩

/-- The set `b` is in the closure of the set `c` of points: no infinite subset of `b` is far from a
common member of the points of `c`. -/
def InCl (c b : ZFSet.{u}) : Prop :=
  ¬ ∃ a ∈ infs V, a ⊆ b ∧ ∃ A ∈ 𝒫ω, ZFSet.pair A a ∈ Q.R ∧ ∀ y ∈ c, A ∈ Q.val y

theorem inCl_iff (hc : c ⊆ Q.Pt) : Q.InCl c b ↔ ¬ ∃ a ∈ infs V, a ⊆ b ∧ ∃ A ∈ 𝒫ω,
    ZFSet.pair A a ∈ Q.R ∧ ∀ y ∈ c, ZFSet.pair y A ∈ Q.tab := by
  refine not_congr (exists_congr fun a ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun A ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      forall₂_congr fun y hy ↦ ?_)
  rw [Q.mem_tab, and_iff_right (hc hy)]

/-- **Closures and interiors.** -/
theorem exists_mem_of_inCl (hc : c ⊆ Q.Pt) (h : Q.InCl c b) (hx : x ∈ Q.Pt)
    (hb : b ∈ Q.val x) (hX : X ∈ 𝒫ω) (hXx : Q.Off X x) : ∃ y ∈ c, Q.Off X y := by
  obtain ⟨E, hE, hXE⟩ := hXx
  have hE' := Q.pow_of_mem hx hE
  obtain ⟨C, hC, h₁, h₂⟩ := Q.between hX hE' hXE
  obtain ⟨hCV, hCω⟩ := (mem_powersetIn omega_mem).mp hC
  by_contra! hno
  have hi := (Q.ultra x hx).inter _ hE _ hb
  refine h ⟨_, Q.infs_of_mem hx hi, fun _ h ↦ (ZFSet.mem_inter.mp h).2, _, compl_pow hC,
    Q.mono_right (Q.pow_of_mem hx hi) hE' (compl_pow hC) (fun _ h ↦ (ZFSet.mem_inter.mp h).1) h₂,
    fun y hy ↦ ((Q.ultra y (hc hy)).ultra C hCV hCω).resolve_left fun h ↦ hno y hy ⟨C, h, h₁⟩⟩

/-- A point which is off each of finitely many sets is off a set which contains them. -/
theorem exists_off_finite (hx : x ∈ Q.Pt) {L : Set ZFSet.{u}} (hL : L.Finite)
    (hne : L.Nonempty) {F : ZFSet.{u} → ZFSet.{u}} (hF : ∀ ξ ∈ L, F ξ ∈ 𝒫ω)
    (h : ∀ ξ ∈ L, Q.Off (F ξ) x) : ∃ X ∈ 𝒫ω, Q.Off X x ∧ ∀ ξ ∈ L, F ξ ⊆ X := by
  induction L, hL using Set.Finite.induction_on with
  | empty => exact (Set.not_nonempty_empty hne).elim
  | @insert a s _ _ ih =>
    have ha := hF a (.inl rfl)
    have hao := h a (.inl rfl)
    by_cases hs : s.Nonempty
    swap
    · exact ⟨_, ha, hao, fun ξ hξ ↦ by
        rcases hξ with rfl | hξ
        exacts [fun _ h ↦ h, (hs ⟨ξ, hξ⟩).elim]⟩
    obtain ⟨X, hX, ⟨E, hE, hXE⟩, hs⟩ := ih hs (fun ξ hξ ↦ hF ξ (.inr hξ)) fun ξ hξ ↦ h ξ (.inr hξ)
    obtain ⟨E', hE', haE⟩ := hao
    have hi := (Q.ultra x hx).inter _ hE _ hE'
    have hi' := Q.pow_of_mem hx hi
    refine ⟨X ∪ F a, union_pow hX ha, ⟨_, hi, Q.union hX ha hi'
      (Q.mono_right hi' (Q.pow_of_mem hx hE) hX (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hXE)
      (Q.mono_right hi' (Q.pow_of_mem hx hE') ha (fun _ h ↦ (ZFSet.mem_inter.mp h).2) haE)⟩,
      fun ξ hξ z hz ↦ ZFSet.mem_union.mpr ?_⟩
    rcases hξ with rfl | hξ
    exacts [.inr hz, .inl (hs ξ hξ hz)]

private theorem exists_nbhd_half (hy : y ∈ Q.Pt) (hA : A ∈ 𝒫ω) (hC : C ∈ Q.val y)
    (h : ZFSet.pair A C ∈ Q.R) (hb : b ∈ 𝒫ω)
    (hbA : ∀ k ∈ ZFSet.omega, ∃ n ∈ b, k ∈ n ∧ n ∈ A) :
    ∃ W ∈ 𝒫ω, ∃ a ∈ infs V, a ⊆ b ∧ ZFSet.pair W a ∈ Q.R ∧ Q.Off (ZFSet.omega \ W) y := by
  obtain ⟨W, hW, h₁, h₂⟩ := Q.between hA (Q.pow_of_mem hy hC) h
  have hi := inter_pow hb hA
  have hi' := (mem_powersetIn omega_mem).mp hi
  refine ⟨W, hW, b ∩ A, mem_infs.mpr ⟨hi'.1, hi'.2, fun k hk ↦ ?_⟩,
    fun _ h ↦ (ZFSet.mem_inter.mp h).1, Q.mono_right hi hA hW
      (fun _ h ↦ (ZFSet.mem_inter.mp h).2) (Q.symm hA hW h₁), C, hC, h₂⟩
  obtain ⟨n, hn, hkn, hnA⟩ := hbA k hk
  exact ⟨n, ZFSet.mem_inter.mpr ⟨hn, hnA⟩, hkn⟩

/-- **Small neighbourhoods.** Each point is in the interior of a set which is far from an infinite
subset of a given infinite set. -/
theorem exists_nbhd (hy : y ∈ Q.Pt) (hb : b ∈ infs V) :
    ∃ W ∈ 𝒫ω, ∃ a ∈ infs V, a ⊆ b ∧ ZFSet.pair W a ∈ Q.R ∧ Q.Off (ZFSet.omega \ W) y := by
  have hb' := infs_sub hb
  obtain ⟨A, hA, B, hB, hAB, h₁, h₂⟩ := Q.split b hb' (mem_infs.mp hb).2.2
  obtain ⟨C, hC, h₃, h₄⟩ := Q.between hA hB hAB
  obtain ⟨hCV, hCω⟩ := (mem_powersetIn omega_mem).mp hC
  rcases (Q.ultra y hy).ultra C hCV hCω with h | h
  · exact Q.exists_nbhd_half hy hA h h₃ hb' h₁
  · exact Q.exists_nbhd_half hy hB h (Q.symm (compl_pow hC) hB h₄) hb' h₂

/-- A point which is off a set contains the complement of the set. -/
theorem compl_mem_of_off {i : ZFSet.{u}} (hi : i ∈ Q.Pt) (hX : X ∈ 𝒫ω) (h : Q.Off X i) :
    ZFSet.omega \ X ∈ Q.val i := by
  obtain ⟨C, hC, h⟩ := h
  have hC' := Q.pow_of_mem hi hC
  have hc := (mem_powersetIn omega_mem).mp (compl_pow hX)
  exact (Q.ultra i hi).upward C hC _ hc.1 hc.2 fun n hn ↦ ZFSet.mem_sdiff.mpr
    ⟨((mem_powersetIn omega_mem).mp hC').2 hn, fun hn' ↦ Q.far.2.1 X hX C hC' h n hn' hn⟩

/-- Finitely many neighbourhoods and infinite sets give one pair of far sets. -/
theorem exists_pair (hX : ZFSet.IsFunc (Q.Pt) 𝒫ω X)
    (hB : ZFSet.IsFunc (Q.Pt) (infs V) B)
    (hR : ∀ j ∈ Q.Pt, ZFSet.pair (ZFSet.omega \ apply X j) (apply B j) ∈ Q.R)
    {s : Set ZFSet.{u}} (hs : s.Finite) (hne : s.Nonempty) (hs1 : ∀ x ∈ s, x ∈ Q.Pt) :
    ∃ A ∈ 𝒫ω, ∃ C ∈ 𝒫ω, ZFSet.pair A C ∈ Q.R ∧ ∀ i ∈ Q.Pt,
      ((∃ x ∈ s, Q.Off (apply X x) i) → A ∈ Q.val i) ∧
        ((∀ x ∈ s, apply B x ∈ Q.val i) → C ∈ Q.val i) := by
  have hA' {x} (hx : x ∈ Q.Pt) := compl_pow (apply_mem_codomain hX hx)
  have hC' {x} (hx : x ∈ Q.Pt) := infs_sub (apply_mem_codomain hB hx)
  induction s, hs using Set.Finite.induction_on with
  | empty => exact (Set.not_nonempty_empty hne).elim
  | @insert a s _ _ ih =>
    have ha := hs1 a (.inl rfl)
    by_cases h : s.Nonempty
    swap
    · refine ⟨_, hA' ha, _, hC' ha, hR a ha, fun i hi ↦ ⟨?_, fun h ↦ h a (.inl rfl)⟩⟩
      rintro ⟨x, rfl | hx, hxi⟩
      exacts [Q.compl_mem_of_off hi (apply_mem_codomain hX ha) hxi, (h ⟨x, hx⟩).elim]
    obtain ⟨A, hA, C, hC, hAC, h⟩ := ih h fun x hx ↦ hs1 x (.inr hx)
    have hI := inter_pow hC (hC' ha)
    refine ⟨_, union_pow hA (hA' ha), _, hI, Q.union hA (hA' ha) hI
      (Q.mono_right hI hC hA (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hAC)
      (Q.mono_right hI (hC' ha) (hA' ha) (fun _ h ↦ (ZFSet.mem_inter.mp h).2) (hR a ha)),
      fun i hi ↦ ⟨?_, fun h' ↦ (Q.ultra i hi).inter _
        ((h i hi).2 fun x hx ↦ h' x (.inr hx)) _ (h' a (.inl rfl))⟩⟩
    have hU := (mem_powersetIn omega_mem).mp (union_pow hA (hA' ha))
    rintro ⟨x, rfl | hx, hxi⟩
    · exact (Q.ultra i hi).upward _ (Q.compl_mem_of_off hi (apply_mem_codomain hX ha) hxi) _
        hU.1 hU.2 fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
    · exact (Q.ultra i hi).upward _ ((h i hi).1 ⟨x, hx, hxi⟩) _
        hU.1 hU.2 fun _ h ↦ ZFSet.mem_union.mpr (.inl h)

/-- **A criterion for free sequences.** -/
theorem isFreeSequenceOn {L : Set ZFSet.{u}} {A B : ZFSet.{u}}
    (hA : ZFSet.IsFunc (aleph1In V) 𝒫ω A) (hB : ZFSet.IsFunc (aleph1In V) 𝒫ω B)
    (hR : ∀ ξ ∈ aleph1In V, ZFSet.pair (apply A ξ) (apply B ξ) ∈ Q.R)
    (h : ∀ η ∈ aleph1In V, ∃ x ∈ Q.Pt, ∀ ξ ∈ aleph1In V,
      (ξ ⊆ η → apply B ξ ∈ Q.val x) ∧ (η ∈ ξ → apply A ξ ∈ Q.val x)) :
    IsFreeSequenceOn L (aleph1In V) 𝒫ω ZFSet.omega Q.R A B :=
  isFreeSequenceOn_of_filters hA hB hR fun η hη ↦
    let ⟨x, hx, h⟩ := h η hη
    have hu := Q.ultra x hx
    ⟨(· ∈ Q.val x), (hu.exists_finite Set.finite_empty (F := id) fun _ h ↦ h.elim).elim
      fun _ hE ↦ hu.upward _ hE.1 _ omega_mem (fun _ h ↦ h)
        ((mem_powersetIn omega_mem).mp (Q.pow_of_mem hx hE.1)).2, fun h h' ↦ hu.inter _ h _ h',
      fun h ↦ let ⟨n, hn, _, h⟩ := hu.often _ h ∅ ZFSet.omega_zero; ⟨n, hn, h⟩, h⟩

end FarFamily

/-! ### Lists of points -/

/-- A splitting relation of being far, a list of ultrafilters and a list of the infinite sets. -/
structure Points (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The relation. -/
  R : ZFSet.{u}
  /-- The relation belongs to the model. -/
  R_mem : R ∈ V
  /-- The relation is one of being far. -/
  far : IsFarOn ZFSet.omega (powersetIn V ZFSet.omega) R
  /-- The relation is splitting. -/
  split : IsSplittingFarOn ZFSet.omega (powersetIn V ZFSet.omega) R
  /-- The list of points. -/
  k : ZFSet.{u}
  /-- The list belongs to the model. -/
  k_mem : k ∈ V
  /-- The points are sets of sets of natural numbers. -/
  k_func : ZFSet.IsFunc (aleph1In V) (powersetIn V (powersetIn V ZFSet.omega)) k
  /-- The points are ultrafilters. -/
  k_ultra : ∀ i ∈ aleph1In V, IsUltrafilterIn V (apply k i)
  /-- Each infinite set belongs to a point. -/
  k_cover : ∀ b ∈ infs V, ∃ i ∈ aleph1In V, b ∈ apply k i
  /-- The list of infinite sets. -/
  r : ZFSet.{u}
  /-- The list belongs to the model. -/
  r_mem : r ∈ V
  /-- The members of the list are infinite. -/
  r_func : ZFSet.IsFunc (aleph1In V) (infs V) r
  /-- Each infinite set is in the list. -/
  r_surj : ∀ b ∈ infs V, ∃ i ∈ aleph1In V, apply r i = b

/-- **Under the continuum hypothesis the lists exist.** -/
theorem exists_points (hCH : CHIn V) {R : ZFSet.{u}} (hR : R ∈ V)
    (hf : IsFarOn ZFSet.omega 𝒫ω R) (hs : IsSplittingFarOn ZFSet.omega 𝒫ω R) :
    ∃ D : Points V, D.R = R := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hP := powersetIn_mem hω
  have hPP := powersetIn_mem hP
  have hi := infs_mem (V := V)
  obtain ⟨r, hr, hrf, hrs⟩ := hasSurjectionIn_of_hasInjectionIn hi h1 omega_mem_infs
    (hasInjectionIn_trans hi hP h1 (hasInjectionIn_of_subset hi infs_sub) hCH)
  have hrp {i : ZFSet.{u}} (hi : i ∈ aleph1In V) : ZFSet.pair i (apply r i) ∈ r :=
    pair_apply_mem (isFunction_of_isFunc hrf) ((dom_eq_of_isFunc hrf).symm ▸ hi)
  obtain ⟨k, hk, hkf, h⟩ := exists_selector_of_definable (M := V) (I := aleph1In V)
    (B := powersetIn V 𝒫ω)
    (P := fun i y ↦ Ult 𝒫ω ZFSet.omega y ∧ ∃ b ∈ y, ZFSet.pair i b ∈ r) h1 hPP
    (by unfold Ult; zfdef) fun i hi ↦ by
      obtain ⟨y, hy, hyU, h⟩ := exists_ultrafilter_mem (apply_mem_codomain hrf hi)
      exact ⟨y, hy, (ult_iff hy).mpr hyU, _, h, hrp hi⟩
  have hsurj (b) (hb : b ∈ infs V) : ∃ i ∈ aleph1In V, apply r i = b :=
    let ⟨i, hi, h⟩ := hrs b hb; ⟨i, hi, apply_eq_of_mem (isFunction_of_isFunc hrf) h⟩
  refine ⟨⟨R, hR, hf, hs, k, hk, hkf, fun i hi ↦ (ult_iff (apply_mem_codomain hkf hi)).mp
    (h i hi).1, fun b hb ↦ ?_, r, hr, hrf, hsurj⟩, rfl⟩
  obtain ⟨i, hi, rfl⟩ := hsurj b hb
  obtain ⟨-, b, hb, hib⟩ := h i hi
  exact ⟨i, hi, apply_eq_of_mem (isFunction_of_isFunc hrf) hib ▸ hb⟩

namespace Points

variable (Q : Points V)

theorem pow_of_mem (hx : x ∈ aleph1In V) (h : A ∈ apply Q.k x) : A ∈ 𝒫ω :=
  ((mem_powersetIn (powersetIn_mem omega_mem)).mp (apply_mem_codomain Q.k_func hx)).2 h

/-- The pairs of a point and one of its members. -/
noncomputable def tab : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ x ∈ aleph1In V, ∃ a ∈ 𝒫ω, ∃ y ∈ powersetIn V 𝒫ω, z = ZFSet.pair x a ∧
    ZFSet.pair x y ∈ Q.k ∧ a ∈ y) (ZFSet.prod (aleph1In V) 𝒫ω)

theorem tab_mem : Q.tab ∈ V := by
  have h1 := aleph1In_mem (M := V)
  have hP := powersetIn_mem (omega_mem (M := V))
  have hPP := powersetIn_mem hP
  have hk := Q.k_mem
  exact sep_mem_of_definable (by zfdef) (prod_mem h1 hP)

theorem mem_tab : ZFSet.pair x a ∈ Q.tab ↔ x ∈ aleph1In V ∧ a ∈ apply Q.k x := by
  have hf := isFunction_of_isFunc Q.k_func
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hx, ha⟩ ↦ ?_⟩
  · rintro ⟨-, x, hx, a, -, y, -, h, hxy, ha⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨hx, (apply_eq_of_mem hf hxy).symm ▸ ha⟩
  · have ha' := Q.pow_of_mem hx ha
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ha'⟩, x, hx, a, ha', _, apply_mem_codomain Q.k_func hx,
      rfl, pair_apply_mem hf ((dom_eq_of_isFunc Q.k_func).symm ▸ hx), ha⟩

/-- The points in the list. -/
noncomputable abbrev family : FarFamily V where
  R := Q.R
  R_mem := Q.R_mem
  far := Q.far
  split := Q.split
  Pt := aleph1In V
  Pt_mem := aleph1In_mem
  val := apply Q.k
  val_sub _ hx _ := Q.pow_of_mem hx
  ultra := Q.k_ultra
  cover := Q.k_cover
  tab := Q.tab
  tab_mem := Q.tab_mem
  mem_tab := Q.mem_tab

end Points

end TopologyByExample.SymmetricSystems
