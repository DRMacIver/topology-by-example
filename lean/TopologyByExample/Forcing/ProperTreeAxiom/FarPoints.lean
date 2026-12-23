/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SymmetricSystems.Far
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# The points of a relation of being far

Let `R` be a splitting relation of being far between sets of natural numbers in a transitive model.
The points are all nonprincipal ultrafilters of the model. A point `x` is off the set `X` if `X` is
far from a member of `x`, so that `x` is in the interior of the complement of `X`. In contrast to
the list `SymmetricSystems.Points` there is no hypothesis on the continuum.

* `FarPoints`: the relation with the set of points. `exists_farPoints` proves that it exists.
* `FarPoints.InCl`: the infinite set `b` is in the closure of a set of points.
* `FarPoints.exists_mem_of_inCl`: if `b` is in the closure of `c` and belongs to a point off `X`,
  then some point of `c` is off `X`.
* `FarPoints.exists_nbhd`: each point is off the complement of a set which is far from an infinite
  subset of a given infinite set.
* `FarPoints.exists_pair`: finitely many neighbourhoods and requirements give one pair of far sets.
* `FarPoints.isFreeSequenceOn`: a criterion for free sequences.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel IndependentSplitting SymmetricSystems

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B C D E W X a b c x y α : ZFSet.{u}}

/-- The sets of natural numbers in the model. -/
local notation "𝒫ω" => powersetIn V ZFSet.omega

/-- A splitting relation of being far and the set of nonprincipal ultrafilters. -/
structure FarPoints (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The relation. -/
  R : ZFSet.{u}
  /-- The relation belongs to the model. -/
  R_mem : R ∈ V
  /-- The relation is one of being far. -/
  far : IsFarOn ZFSet.omega (powersetIn V ZFSet.omega) R
  /-- The relation is splitting. -/
  split : IsSplittingFarOn ZFSet.omega (powersetIn V ZFSet.omega) R
  /-- The set of points. -/
  Pt : ZFSet.{u}
  /-- The set of points belongs to the model. -/
  Pt_mem : Pt ∈ V
  /-- The points are sets of sets of natural numbers. -/
  Pt_sub : Pt ⊆ powersetIn V (powersetIn V ZFSet.omega)
  /-- The points are ultrafilters. -/
  ultra : ∀ x ∈ Pt, IsUltrafilterIn V x
  /-- Each infinite set belongs to a point. -/
  cover : ∀ b ∈ infs V, ∃ x ∈ Pt, b ∈ x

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

/-- The set of points exists. -/
theorem exists_farPoints {R : ZFSet.{u}} (hR : R ∈ V) (hf : IsFarOn ZFSet.omega 𝒫ω R)
    (hs : IsSplittingFarOn ZFSet.omega 𝒫ω R) : ∃ D : FarPoints V, D.R = R := by
  have hω := omega_mem (M := V)
  have hP := powersetIn_mem hω
  have hPP := powersetIn_mem hP
  refine ⟨⟨R, hR, hf, hs, ZFSet.sep (Ult 𝒫ω ZFSet.omega) (powersetIn V 𝒫ω),
    sep_mem_of_definable (by unfold Ult; zfdef) hPP, ZFSet.sep_subset,
    fun x hx ↦ (ult_iff (ZFSet.mem_sep.mp hx).1).mp (ZFSet.mem_sep.mp hx).2, fun b hb ↦ ?_⟩, rfl⟩
  obtain ⟨y, hy, hyU, h⟩ := exists_ultrafilter_mem hb
  exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, (ult_iff hy).mpr hyU⟩, h⟩

namespace FarPoints

variable (Q : FarPoints V)

theorem pow_of_mem (hx : x ∈ Q.Pt) (h : A ∈ x) : A ∈ 𝒫ω :=
  ((mem_powersetIn (powersetIn_mem omega_mem)).mp (Q.Pt_sub hx)).2 h

/-- The members of a point are infinite. -/
theorem infs_of_mem (hx : x ∈ Q.Pt) (h : A ∈ x) : A ∈ infs V := by
  have hA := (mem_powersetIn omega_mem).mp (Q.pow_of_mem hx h)
  exact mem_infs.mpr ⟨hA.1, hA.2, fun m hm ↦
    let ⟨j, _, h, h'⟩ := (Q.ultra x hx).often A h m hm; ⟨j, h', h⟩⟩

/-- A point which contains `a` contains each set which almost contains `a`. -/
theorem mem_of_almost (hx : x ∈ Q.Pt) (ha : a ∈ x) (hb : b ∈ 𝒫ω)
    (hab : AlmostSubset a b) : b ∈ x := by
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
def Off (X x : ZFSet.{u}) : Prop := ∃ E ∈ x, ZFSet.pair X E ∈ Q.R

theorem Off.mono (h : Q.Off X x) (hx : x ∈ Q.Pt) (hX : X ∈ 𝒫ω) (hW : W ∈ 𝒫ω) (hs : W ⊆ X) :
    Q.Off W x :=
  let ⟨E, hE, h⟩ := h
  ⟨E, hE, Q.mono hW hX (Q.pow_of_mem hx hE) hs h⟩

/-- The pairs of a set `X` and a point which is off `X`. -/
noncomputable def offTab : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ X ∈ 𝒫ω, ∃ x ∈ Q.Pt, ∃ E ∈ 𝒫ω, z = ZFSet.pair X x ∧
    E ∈ x ∧ ZFSet.pair X E ∈ Q.R) (ZFSet.prod 𝒫ω (Q.Pt))

theorem offTab_mem : Q.offTab ∈ V := by
  have h1 := Q.Pt_mem
  have hP := powersetIn_mem (omega_mem (M := V))
  have hR := Q.R_mem
  exact sep_mem_of_definable (by zfdef) (prod_mem hP h1)

theorem mem_offTab : ZFSet.pair X x ∈ Q.offTab ↔ X ∈ 𝒫ω ∧ x ∈ Q.Pt ∧ Q.Off X x := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hX, hx, E, hE, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hX, hx⟩,
    X, hX, x, hx, E, Q.pow_of_mem hx hE, rfl, hE, h⟩⟩
  rintro ⟨-, X, hX, x, hx, E, -, h, hE, hR⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact ⟨hX, hx, E, hE, hR⟩

/-- The set `b` is in the closure of the set `c` of points: no infinite subset of `b` is far from a
common member of the points of `c`. -/
def InCl (c b : ZFSet.{u}) : Prop :=
  ¬ ∃ a ∈ infs V, a ⊆ b ∧ ∃ A ∈ 𝒫ω, ZFSet.pair A a ∈ Q.R ∧ ∀ y ∈ c, A ∈ y

/-- **Closures and interiors.** -/
theorem exists_mem_of_inCl (hc : c ⊆ Q.Pt) (h : Q.InCl c b) (hx : x ∈ Q.Pt)
    (hb : b ∈ x) (hX : X ∈ 𝒫ω) (hXx : Q.Off X x) : ∃ y ∈ c, Q.Off X y := by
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

private theorem exists_nbhd_half (hy : y ∈ Q.Pt) (hA : A ∈ 𝒫ω) (hC : C ∈ y)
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

/-- The closure of the empty set of points is empty. -/
theorem not_inCl_empty (hb : b ∈ infs V) : ¬ Q.InCl ∅ b := by
  obtain ⟨i, hi, -⟩ := Q.cover b hb
  obtain ⟨W, hW, a, ha, hab, h, -⟩ := Q.exists_nbhd hi hb
  exact fun h' ↦ h' ⟨a, ha, hab, W, hW, h, fun y hy ↦ (ZFSet.notMem_empty y hy).elim⟩

/-- A point which is off a set contains the complement of the set. -/
theorem compl_mem_of_off {i : ZFSet.{u}} (hi : i ∈ Q.Pt) (hX : X ∈ 𝒫ω) (h : Q.Off X i) :
    ZFSet.omega \ X ∈ i := by
  obtain ⟨C, hC, h⟩ := h
  have hC' := Q.pow_of_mem hi hC
  have hc := (mem_powersetIn omega_mem).mp (compl_pow hX)
  exact (Q.ultra i hi).upward C hC _ hc.1 hc.2 fun n hn ↦ ZFSet.mem_sdiff.mpr
    ⟨((mem_powersetIn omega_mem).mp hC').2 hn, fun hn' ↦ Q.far.2.1 X hX C hC' h n hn' hn⟩

/-- Finitely many neighbourhoods and members of the directed set give one pair of far sets. -/
theorem exists_pair (hX : ZFSet.IsFunc Q.Pt 𝒫ω X)
    (hB : ZFSet.IsFunc (Q.Pt) (infs V) B)
    (hR : ∀ j ∈ Q.Pt, ZFSet.pair (ZFSet.omega \ apply X j) (apply B j) ∈ Q.R)
    {s : Set ZFSet.{u}} (hs : s.Finite) (hne : s.Nonempty) (hs1 : ∀ x ∈ s, x ∈ Q.Pt) :
    ∃ A ∈ 𝒫ω, ∃ C ∈ 𝒫ω, ZFSet.pair A C ∈ Q.R ∧ ∀ i ∈ Q.Pt,
      ((∃ x ∈ s, Q.Off (apply X x) i) → A ∈ i) ∧
        ((∀ x ∈ s, apply B x ∈ i) → C ∈ i) := by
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
      (ξ ⊆ η → apply B ξ ∈ x) ∧ (η ∈ ξ → apply A ξ ∈ x)) :
    IsFreeSequenceOn L (aleph1In V) 𝒫ω ZFSet.omega Q.R A B := by
  have hfin {s : ZFSet.{u}} (h : ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn L s n) :
      Set.Finite {x | x ∈ s} := by
    obtain ⟨n, hn, f, -, hf, hi⟩ := h
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine CohenSymmetry.finite_relation ((Set.finite_lt_nat n).image zfNat.{u})
      (fun y x ↦ x ∈ s ∧ ZFSet.pair x y ∈ f) (fun y _ x x' h h' ↦ ?_) fun x hx ↦ ?_
    · exact hi x h.1 x' h'.1 y (ZFSet.pair_mem_prod.mp (hf.1 h.2)).2 h.2 h'.2
    · obtain ⟨y, hy, -⟩ := hf.2 x hx
      have hyn := (ZFSet.pair_mem_prod.mp (hf.1 hy)).2
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hyn)
      exact ⟨_, ⟨k, zfNat_mem_iff.mp hyn, rfl⟩, hx, hy⟩
  have hp {F ξ : ZFSet.{u}} (hF : ZFSet.IsFunc (aleph1In V) 𝒫ω F) (hξ : ξ ∈ aleph1In V) :
      ZFSet.pair ξ (apply F ξ) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hξ)
  refine ⟨hA, hB, fun ξ hξ a _ b _ ha hb ↦ ?_, fun η hη s _ t _ hs ht hsη htη ↦ ?_⟩
  · rw [← apply_eq_of_mem (isFunction_of_isFunc hA) ha,
      ← apply_eq_of_mem (isFunction_of_isFunc hB) hb]
    exact hR ξ hξ
  obtain ⟨x, hx, hxs⟩ := h η hη
  have hu := Q.ultra x hx
  obtain ⟨E, hE, hEs⟩ := hu.exists_finite (hfin hs.2) (F := apply B) fun ξ hξ ↦
    (hxs ξ (hs.1 hξ)).1 (hsη ξ hξ)
  obtain ⟨E', hE', hEt⟩ := hu.exists_finite (hfin ht.2) (F := apply A) fun ξ hξ ↦
    (hxs ξ (ht.1 hξ)).2 (htη ξ hξ)
  obtain ⟨n, hn, -, hnE⟩ := hu.often _ (hu.inter _ hE _ hE') ∅ ZFSet.omega_zero
  obtain ⟨hnE, hnE'⟩ := ZFSet.mem_inter.mp hnE
  exact ⟨n, hn, fun ξ hξ ↦ ⟨_, apply_mem_codomain hB (hs.1 hξ), hp hB (hs.1 hξ), hEs ξ hξ hnE⟩,
    fun ξ hξ ↦ ⟨_, apply_mem_codomain hA (ht.1 hξ), hp hA (ht.1 hξ), hEt ξ hξ hnE'⟩⟩

end FarPoints

end TopologyByExample.FiniteChains
