/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointFamilies.Internal
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Points of a product of point families

Let `X` be a set of indices in a transitive model, and let a point family belong to each index. The
points of the product choose a member of each family. We code such a choice by the set of all pairs
`(ξ, z)` for which the chosen member with index `ξ` contains `z`.

Each family is first countable, and every sequence has a cluster point. So a sequence of points of
the product has, for each countable set of indices, a subsequence which converges at all of these
indices.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ A N S W b k l n m s t u x y z ξ η σ : ZFSet.{u}}

/-- The square of `ω`. -/
@[expose] def sq : ZFSet.{u} := ZFSet.prod ZFSet.omega ZFSet.omega

/-- The set of all subsets of the square of `ω`. -/
abbrev rlsq (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} := powersetIn V sq

/-- The subsets of `W` with index `ξ` in the table `τ`. -/
@[expose] def sec (V : Set ZFSet.{u}) [TransitiveModel V] (W τ ξ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ZFSet.pair ξ t ∈ τ) (powersetIn V W)

/-- Tables `τ` and `φ` of point families and of their covers, with indices in `X`. Different indices
have different families or different covers. -/
structure Fams (V : Set ZFSet.{u}) [TransitiveModel V] (X τ φ : ZFSet.{u}) : Prop where
  index_mem : X ∈ V
  points_mem : τ ∈ V
  points_sub : τ ⊆ ZFSet.prod X (rlsq V)
  cover_mem : φ ∈ V
  family : ∀ ξ ∈ X, IsPointFamilyIn V (sec V sq τ ξ) (sec V ZFSet.omega φ ξ)
  ext : ∀ ξ ∈ X, ∀ η ∈ X, sec V sq τ ξ = sec V sq τ η →
    sec V ZFSet.omega φ ξ = sec V ZFSet.omega φ η → ξ = η

/-- The point `x` is near `P` at the index `ξ`. -/
@[expose] def NearAt (x ξ : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  ∃ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair ξ (ZFSet.pair m j) ∈ x → P j

/-- The member of the family with index `ξ` chosen by `x` is `t`. -/
@[expose] def Picks (x ξ t : ZFSet.{u}) : Prop := ∀ z ∈ sq, ZFSet.pair ξ z ∈ x ↔ z ∈ t

/-- The set of points of the product. -/
@[expose] def pts (V : Set ZFSet.{u}) [TransitiveModel V] (X τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∀ ξ ∈ X, ∃ t ∈ powersetIn V sq, ZFSet.pair ξ t ∈ τ ∧ Picks x ξ t)
    (powersetIn V (ZFSet.prod X sq))

theorem sq_mem : sq ∈ V := prod_mem omega_mem omega_mem

theorem pair_mem_sq : ZFSet.pair m n ∈ sq ↔ m ∈ ZFSet.omega ∧ n ∈ ZFSet.omega :=
  ZFSet.pair_mem_prod

theorem mem_sec (hW : W ∈ V) : t ∈ sec V W τ ξ ↔ t ∈ V ∧ t ⊆ W ∧ ZFSet.pair ξ t ∈ τ := by
  rw [sec, ZFSet.mem_sep, mem_powersetIn hW, and_assoc]

theorem Picks.near_iff {P : ZFSet.{u} → Prop} (h : Picks x ξ t) :
    NearAt x ξ P ↔ NearIn t P := by
  refine exists_congr fun m ↦ and_congr_right fun hm ↦ forall₂_congr fun j hj ↦ ?_
  rw [h _ (pair_mem_sq.mpr ⟨hm, hj⟩)]

theorem Picks.row_iff (h : Picks x ξ t) (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) :
    ZFSet.pair ξ (ZFSet.pair n m) ∈ x ↔ ZFSet.pair n m ∈ t := h _ (pair_mem_sq.mpr ⟨hn, hm⟩)

theorem NearAt.mono {P Q : ZFSet.{u} → Prop} (h : NearAt x ξ P)
    (hPQ : ∀ j ∈ ZFSet.omega, P j → Q j) : NearAt x ξ Q :=
  let ⟨m, hm, h⟩ := h
  ⟨m, hm, fun j hj h' ↦ hPQ j hj (h j hj h')⟩

namespace Fams

variable (S₀ : Fams V X τ φ)

include S₀

theorem pts_mem : pts V X τ ∈ V := by
  have h1 := S₀.index_mem
  have h2 := S₀.points_mem
  have h3 := sq_mem (V := V)
  have h4 := powersetIn_mem h3
  refine sep_mem_of_definable ?_ (powersetIn_mem (prod_mem h1 h3))
  unfold Picks
  zfdef

theorem mem_pts : x ∈ pts V X τ ↔ x ∈ V ∧ x ⊆ ZFSet.prod X sq ∧
    ∀ ξ ∈ X, ∃ t ∈ sec V sq τ ξ, Picks x ξ t := by
  rw [pts, ZFSet.mem_sep, mem_powersetIn (prod_mem S₀.index_mem sq_mem), and_assoc]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun ξ _ ↦
    exists_congr fun t ↦ ?_
  rw [sec, ZFSet.mem_sep, and_assoc]

theorem exists_pick (hx : x ∈ pts V X τ) (hξ : ξ ∈ X) :
    ∃ t ∈ sec V sq τ ξ, Picks x ξ t := (S₀.mem_pts.mp hx).2.2 ξ hξ

/-- The rows of a point are decreasing. -/
theorem row_anti (hx : x ∈ pts V X τ) (hξ : ξ ∈ X) (hn : n ∈ ZFSet.omega) (hm : m ∈ n)
    (hj : k ∈ ZFSet.omega) (h : ZFSet.pair ξ (ZFSet.pair n k) ∈ x) :
    ZFSet.pair ξ (ZFSet.pair m k) ∈ x := by
  obtain ⟨t, ht, h'⟩ := S₀.exists_pick hx hξ
  have hm' := isOrdinal_omega.isTransitive _ hn hm
  exact (h'.row_iff hm' hj).mpr ((S₀.family ξ hξ).antitone t ht n hn m hm k hj
    ((h'.row_iff hn hj).mp h))

/-- The rows of a point are not empty. -/
theorem row_nonempty (hx : x ∈ pts V X τ) (hξ : ξ ∈ X) (hn : n ∈ ZFSet.omega) :
    ∃ j ∈ ZFSet.omega, ZFSet.pair ξ (ZFSet.pair n j) ∈ x := by
  obtain ⟨t, ht, h'⟩ := S₀.exists_pick hx hξ
  obtain ⟨j, hj, h⟩ := (S₀.family ξ hξ).row_nonempty t ht n hn
  exact ⟨j, hj, (h'.row_iff hn hj).mpr h⟩

omit [TransitiveModel V] S₀ in
/-- A point is near its own rows. -/
theorem near_row (hn : n ∈ ZFSet.omega) :
    NearAt x ξ fun j ↦ ZFSet.pair ξ (ZFSet.pair n j) ∈ x := ⟨n, hn, fun _ _ h ↦ h⟩

omit S₀ in
/-- Of two natural numbers one is contained in the other. -/
theorem max_omega (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, (m = k ∨ m ∈ k) ∧ (n = k ∨ n ∈ k) := by
  rcases (isOrdinal_omega.mem hm).mem_trichotomous (isOrdinal_omega.mem hn) with h | h | h
  exacts [⟨n, hn, .inr h, .inl rfl⟩, ⟨n, hn, .inl h, .inl rfl⟩, ⟨m, hm, .inl rfl, .inr h⟩]

/-- A point which is near two sets is near their intersection. -/
theorem near_and {P Q : ZFSet.{u} → Prop} (hx : x ∈ pts V X τ) (hξ : ξ ∈ X)
    (hP : NearAt x ξ P) (hQ : NearAt x ξ Q) : NearAt x ξ fun j ↦ P j ∧ Q j := by
  obtain ⟨m, hm, h1⟩ := hP
  obtain ⟨n, hn, h2⟩ := hQ
  obtain ⟨k, hk, hmk, hnk⟩ := max_omega hm hn
  refine ⟨k, hk, fun j hj h ↦ ⟨h1 j hj ?_, h2 j hj ?_⟩⟩
  · rcases hmk with rfl | hmk
    exacts [h, S₀.row_anti hx hξ hk hmk hj h]
  · rcases hnk with rfl | hnk
    exacts [h, S₀.row_anti hx hξ hk hnk hj h]

/-- No point is near two disjoint sets. -/
theorem not_near_disjoint {P : ZFSet.{u} → Prop} (hx : x ∈ pts V X τ) (hξ : ξ ∈ X)
    (hP : NearAt x ξ P) (hQ : NearAt x ξ fun j ↦ ¬ P j) : False := by
  obtain ⟨m, hm, h⟩ := S₀.near_and hx hξ hP hQ
  obtain ⟨j, hj, h'⟩ := S₀.row_nonempty hx hξ hm
  exact (h j hj h').2 (h j hj h').1

/-- Choosing a member of each family gives a point of the product. -/
theorem exists_point {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 V P)
    (h : ∀ ξ ∈ X, ∃ t ∈ sec V sq τ ξ, P ξ t) :
    ∃ x ∈ pts V X τ, ∀ ξ ∈ X, ∃ t ∈ sec V sq τ ξ, Picks x ξ t ∧ P ξ t := by
  have h1 := S₀.index_mem
  have h2 := S₀.points_mem
  have h3 := sq_mem (V := V)
  have h4 := powersetIn_mem h3
  obtain ⟨F, hF, hFf, hFP⟩ := exists_selector_of_definable
    (P := fun ξ t ↦ ZFSet.pair ξ t ∈ τ ∧ P ξ t) h1 h4 (by zfdef [hP]) fun ξ hξ ↦ by
      obtain ⟨t, ht, h⟩ := h ξ hξ
      obtain ⟨ht, ht'⟩ := ZFSet.mem_sep.mp ht
      exact ⟨t, ht, ht', h⟩
  let x := ZFSet.sep (fun p ↦ ∃ ξ ∈ X, ∃ z ∈ sq, p = ZFSet.pair ξ z ∧
    ∃ t ∈ powersetIn V sq, ZFSet.pair ξ t ∈ F ∧ z ∈ t) (ZFSet.prod X sq)
  have hx : x ∈ V := sep_mem_of_definable (by zfdef) (prod_mem h1 h3)
  have hp (ξ) (hξ : ξ ∈ X) : Picks x ξ (apply F ξ) := fun z hz ↦ by
    rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hξ, hz⟩)]
    constructor
    · rintro ⟨_, -, _, -, he, t, -, ht, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact apply_eq_of_mem (isFunction_of_isFunc hFf) ht ▸ h
    · exact fun h ↦ ⟨ξ, hξ, z, hz, rfl, _, apply_mem_codomain hFf hξ,
        pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hξ), h⟩
  have hs (ξ) (hξ : ξ ∈ X) : apply F ξ ∈ sec V sq τ ξ :=
    ZFSet.mem_sep.mpr ⟨apply_mem_codomain hFf hξ, (hFP ξ hξ).1⟩
  exact ⟨x, S₀.mem_pts.mpr ⟨hx, ZFSet.sep_subset, fun ξ hξ ↦ ⟨_, hs ξ hξ, hp ξ hξ⟩⟩,
    fun ξ hξ ↦ ⟨_, hs ξ hξ, hp ξ hξ, (hFP ξ hξ).2⟩⟩

end Fams

/-! ### Convergent subsequences -/

/-- Along `N` the points of the sequence `σ` converge to `t` at the index `ξ`. -/
@[expose] def Conv (Y σ N ξ t : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ l ∈ N, m ∈ l → ∃ x ∈ Y, ZFSet.pair l x ∈ σ ∧
    NearAt x ξ fun j ↦ ZFSet.pair k j ∈ t

theorem Conv.mono {Y : ZFSet.{u}} (h : Conv Y σ N ξ t) (hS : S ⊆ N) : Conv Y σ S ξ t :=
  fun k hk ↦ let ⟨m, hm, h⟩ := h k hk; ⟨m, hm, fun l hl ↦ h l (hS hl)⟩

/-- The members of a natural number form a finite set. -/
theorem finite_of_mem_omega (hn : n ∈ ZFSet.omega) : {x | x ∈ n}.Finite := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  induction n with
  | zero => exact Set.finite_empty.subset fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  | succ n ih => exact ((ih (zfNat_mem_omega n)).insert (zfNat n)).subset fun x hx ↦
      ZFSet.mem_insert_iff.mp hx

/-- A finite set of natural numbers is bounded. -/
theorem exists_bound_finite {s : Set ZFSet.{u}} (hs : s.Finite)
    (h : ∀ x ∈ s, x ∈ ZFSet.omega) : ∃ m ∈ ZFSet.omega, ∀ x ∈ s, x ∈ m := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨∅, ZFSet.omega_zero, fun _ h ↦ h.elim⟩
  | @insert a s _ _ ih =>
    obtain ⟨m, hm, h1⟩ := ih fun x hx ↦ h x (.inr hx)
    obtain ⟨k, hk, h2, h3⟩ := Fams.max_omega hm (h a (.inl rfl))
    have hko := isOrdinal_omega.mem (ZFSet.omega_succ hk)
    refine ⟨insert k k, ZFSet.omega_succ hk, fun x hx ↦ ?_⟩
    have hs (y) (hy : y = k ∨ y ∈ k) : y ∈ insert k k := ZFSet.mem_insert_iff.mpr hy
    rcases hx with rfl | hx
    · exact hs _ h3
    · exact hko.isTransitive _ (hs _ h2) (h1 x hx)

namespace Fams

variable (S₀ : Fams V X τ φ)

include S₀

/-- A sequence has a subsequence which converges at a given index. -/
private theorem exists_conv_one (hσ : σ ∈ V) (hσf : ZFSet.IsFunc ZFSet.omega (pts V X τ) σ)
    (hN : N ∈ V) (hNi : IsInfiniteSubOmega N) (hξ : ξ ∈ X) :
    ∃ N' ∈ V, IsInfiniteSubOmega N' ∧ N' ⊆ N ∧ ∃ t ∈ sec V sq τ ξ,
      Conv (pts V X τ) σ N' ξ t := by
  have hω := omega_mem (M := V)
  have hY := S₀.pts_mem
  have h2 := S₀.points_mem
  have h3 := sq_mem (V := V)
  have h4 := powersetIn_mem h3
  have hξV := trans S₀.index_mem hξ
  have hT : sec V sq τ ξ ∈ V := sep_mem_of_definable (by zfdef) h4
  have hσF := isFunction_of_isFunc hσf
  have hval {l : ZFSet.{u}} (hl : l ∈ ZFSet.omega) := apply_mem_codomain hσf hl
  have hpv {l : ZFSet.{u}} (hl : l ∈ ZFSet.omega) : ZFSet.pair l (apply σ l) ∈ σ :=
    pair_apply_mem hσF ((dom_eq_of_isFunc hσf).symm ▸ hl)
  obtain ⟨s, hs, hsf, hsv⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := sec V sq τ ξ)
    (P := fun k t ↦ ∃ l ∈ N, k ∈ l ∧ ∃ x ∈ pts V X τ, ZFSet.pair l x ∈ σ ∧ Picks x ξ t) hω hT
    (by unfold Picks; zfdef) fun k hk ↦ by
      obtain ⟨l, hl, hkl⟩ := hNi.2 k hk
      obtain ⟨t, ht, h⟩ := S₀.exists_pick (hval (hNi.1 hl)) hξ
      exact ⟨t, ht, l, hl, hkl, _, hval (hNi.1 hl), hpv (hNi.1 hl), h⟩
  obtain ⟨t, ht, hc⟩ := (S₀.family ξ hξ).cluster s hs hsf
  have htV := trans hT ht
  obtain ⟨g, hg, hgf, hgv⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := N)
    (P := fun n l ↦ n ∈ l ∧ ∃ x ∈ pts V X τ, ZFSet.pair l x ∈ σ ∧
      NearAt x ξ fun j ↦ ZFSet.pair n j ∈ t) hω hN (by unfold NearAt; zfdef) fun n hn ↦ by
      obtain ⟨k, hk, hnk, y, -, hky, h⟩ := hc n hn n hn
      obtain ⟨l, hl, hkl, x, hx, hlx, hp⟩ := hsv k hk
      rw [apply_eq_of_mem (isFunction_of_isFunc hsf) hky] at hp
      exact ⟨l, hl, (isOrdinal_omega.mem (hNi.1 hl)).isTransitive _ hkl hnk, x, hx, hlx,
        hp.near_iff.mpr h⟩
  have hgF := isFunction_of_isFunc hgf
  have hr {l : ZFSet.{u}} : l ∈ ran g ↔ ∃ n ∈ ZFSet.omega, l = apply g n := by
    refine mem_ran.trans ⟨fun ⟨n, hn⟩ ↦ ⟨n, (ZFSet.pair_mem_prod.mp (hgf.1 hn)).1,
      (apply_eq_of_mem hgF hn).symm⟩, ?_⟩
    rintro ⟨n, hn, rfl⟩
    exact ⟨n, pair_apply_mem hgF ((dom_eq_of_isFunc hgf).symm ▸ hn)⟩
  have hrN : ran g ⊆ N := fun l hl ↦ by
    obtain ⟨n, hn, rfl⟩ := hr.mp hl
    exact apply_mem_codomain hgf hn
  refine ⟨ran g, ran_mem hg, ⟨fun l hl ↦ hNi.1 (hrN hl), fun n hn ↦ ⟨_, hr.mpr ⟨n, hn, rfl⟩,
    (hgv n hn).1⟩⟩, hrN, t, ht, fun k hk ↦ ?_⟩
  obtain ⟨m, hm, hb⟩ := exists_bound_finite ((finite_of_mem_omega hk).image (apply g))
    fun x hx ↦ by
      obtain ⟨n, hn, rfl⟩ := hx
      exact hNi.1 (apply_mem_codomain hgf (isOrdinal_omega.isTransitive _ hk hn))
  refine ⟨m, hm, fun l hl hml ↦ ?_⟩
  obtain ⟨n, hn, rfl⟩ := hr.mp hl
  obtain ⟨-, x, hx, hlx, h⟩ := hgv n hn
  refine ⟨x, hx, hlx, h.mono fun j hj hnj ↦ ?_⟩
  rcases (isOrdinal_omega.mem hk).mem_trichotomous (isOrdinal_omega.mem hn) with h | rfl | h
  · exact (S₀.family ξ hξ).antitone t ht n hn k h j hj hnj
  · exact hnj
  · exact (ZFSet.mem_asymm hml (hb _ ⟨n, h, rfl⟩)).elim

/-- **Convergent subsequences.** A sequence of points of the product has a subsequence which
converges at all members of a countable set of indices. -/
theorem exists_conv (hσ : σ ∈ V) (hσf : ZFSet.IsFunc ZFSet.omega (pts V X τ) σ)
    (hN : N ∈ V) (hNi : IsInfiniteSubOmega N) (hu : u ∈ V) (huX : u ⊆ X)
    (huc : IsCountableIn V u) :
    ∃ N' ∈ V, IsInfiniteSubOmega N' ∧ N' ⊆ N ∧ ∃ y ∈ pts V X τ, ∀ ξ ∈ u, ∀ k ∈ ZFSet.omega,
      ∃ m ∈ ZFSet.omega, ∀ l ∈ N', m ∈ l →
        NearAt (apply σ l) ξ fun j ↦ ZFSet.pair ξ (ZFSet.pair k j) ∈ y := by
  have hω := omega_mem (M := V)
  have hY := S₀.pts_mem
  have h2 := S₀.points_mem
  have h4 := powersetIn_mem (sq_mem (V := V))
  have hP := powersetIn_mem hω
  obtain ⟨S, hS, hSi, hSN, hSc⟩ : ∃ S ∈ V, IsInfiniteSubOmega S ∧ S ⊆ N ∧
      ∀ ξ ∈ u, ∃ t ∈ sec V sq τ ξ, Conv (pts V X τ) σ S ξ t := by
    by_cases hw : ∃ w, w ∈ u
    swap
    · exact ⟨N, hN, hNi, fun _ h ↦ h, fun ξ hξ ↦ (hw ⟨ξ, hξ⟩).elim⟩
    obtain ⟨w, hw⟩ := hw
    let B := ZFSet.pairSep (fun S l ↦ IsInfiniteSubOmega S ∧ S ⊆ N ∧ l ∈ S)
      (powersetIn V ZFSet.omega) ZFSet.omega
    have hB : B ∈ V := pairSep_mem (by unfold IsInfiniteSubOmega; zfdef) hP hω
    have hmB {S l : ZFSet.{u}} : ZFSet.pair S l ∈ B ↔ S ∈ V ∧ IsInfiniteSubOmega S ∧ S ⊆ N ∧
        l ∈ S := by
      rw [ZFSet.mem_pairSep]
      constructor
      · rintro ⟨S', hS', l', -, he, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨trans hP hS', h⟩
      · exact fun ⟨h1, h2, h3, h4⟩ ↦ ⟨S, (mem_powersetIn hω).mpr ⟨h1, h2.1⟩, l, h2.1 h4, rfl,
          h2, h3, h4⟩
    obtain ⟨l₀, hl₀, -⟩ := hNi.2 ∅ ZFSet.omega_zero
    obtain ⟨f, hf, -, r, v, hran, hrA, hr0, hstep, hv⟩ := TreePoset.exists_run hB
      (hmB.mpr ⟨hN, hNi, fun _ h ↦ h, hl₀⟩) hu huc hw
      (R := fun ξ p q ↦ ∃ S ∈ powersetIn V ZFSet.omega, ∃ l ∈ ZFSet.omega,
        ∃ S' ∈ powersetIn V ZFSet.omega, ∃ l' ∈ ZFSet.omega, p = ZFSet.pair S l ∧
          q = ZFSet.pair S' l' ∧ S' ⊆ S ∧ l ∈ l' ∧ ∃ t ∈ powersetIn V sq, ZFSet.pair ξ t ∈ τ ∧
            Conv (pts V X τ) σ S' ξ t)
      (by unfold Conv NearAt; zfdef) fun ξ hξ p hp ↦ by
        obtain ⟨S, -, l, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
        obtain ⟨hS, hSi, hSN, hl⟩ := hmB.mp hp
        obtain ⟨S', hS', hSi', hSS, t, ht, hc⟩ := S₀.exists_conv_one hσ hσf hS hSi (huX hξ)
        obtain ⟨l', hl', hll⟩ := hSi'.2 l (hSi.1 hl)
        obtain ⟨ht1, ht2⟩ := ZFSet.mem_sep.mp ht
        exact ⟨_, hmB.mpr ⟨hS', hSi', fun _ h ↦ hSN (hSS h), hl'⟩, S,
          (mem_powersetIn hω).mpr ⟨hS, hSi.1⟩, l, hSi.1 hl, S',
          (mem_powersetIn hω).mpr ⟨hS', hSi'.1⟩, l', hSi'.1 hl', rfl, rfl, hSS, hll, t, ht1, ht2,
          hc⟩
    have hc (n) : ∃ S l, r n = ZFSet.pair S l := by
      obtain ⟨S, -, l, -, h, -⟩ := ZFSet.mem_pairSep.mp (hrA n)
      exact ⟨S, l, h⟩
    choose T l hrn using hc
    have hT (n) := hmB.mp (hrn n ▸ hrA n)
    have hst (n) : T (n + 1) ⊆ T n ∧ l n ∈ l (n + 1) ∧ ∃ t ∈ sec V sq τ (v n),
        Conv (pts V X τ) σ (T (n + 1)) (v n) t := by
      obtain ⟨S, -, k, -, S', -, k', -, h1, h2, h3, h4, t, ht, ht', h5⟩ := hstep n
      rw [hrn] at h1 h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact ⟨h3, h4, t, ZFSet.mem_sep.mpr ⟨ht, ht'⟩, h5⟩
    have hlω (n) : l n ∈ ZFSet.omega := (hT n).2.1.1 (hT n).2.2.2
    have hTm {m n : ℕ} (h : m ≤ n) : T n ⊆ T m := by
      induction n, h using Nat.le_induction with
      | base => exact fun _ h ↦ h
      | succ n _ ih => exact fun _ h ↦ ih ((hst n).1 h)
    have hlm {m n : ℕ} (h : m < n) : l m ∈ l n := by
      induction n, h using Nat.le_induction with
      | base => exact (hst m).2.1
      | succ n _ ih => exact (isOrdinal_omega.mem (hlω (n + 1))).isTransitive _ (hst n).2.1 ih
    let S := ZFSet.sep (fun l ↦ ∃ p ∈ ran f, ∃ S ∈ powersetIn V ZFSet.omega, p = ZFSet.pair S l)
      ZFSet.omega
    have hrf := ran_mem hf
    have hS : S ∈ V := sep_mem_of_definable (by zfdef) hω
    have hmS {k : ZFSet.{u}} : k ∈ S ↔ ∃ n, k = l n := by
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, p, hp, S', -, h⟩
        obtain ⟨n, rfl⟩ := (hran p).mp hp
        rw [hrn] at h
        exact ⟨n, (ZFSet.pair_inj.mp h).2.symm⟩
      · rintro ⟨n, rfl⟩
        exact ⟨hlω n, _, (hran _).mpr ⟨n, rfl⟩, _, (mem_powersetIn hω).mpr
          ⟨(hT n).1, (hT n).2.1.1⟩, hrn n⟩
    refine ⟨S, hS, ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩, fun k hk ↦ ?_, fun ξ hξ ↦ ?_⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨_, hmS.mpr ⟨n + 1, rfl⟩, ?_⟩
      have h (n : ℕ) : zfNat n ⊆ l n := by
        induction n with
        | zero => exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim
        | succ n ih =>
          intro x hx
          rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
          · rcases ((isOrdinal_omega.mem (zfNat_mem_omega n)).subset_iff_eq_or_mem
              (isOrdinal_omega.mem (hlω n))).mp ih with he | he
            · exact he ▸ (hst n).2.1
            · exact (isOrdinal_omega.mem (hlω (n + 1))).isTransitive _ (hst n).2.1 he
          · exact (isOrdinal_omega.mem (hlω (n + 1))).isTransitive _ (hst n).2.1 (ih hx)
      exact h (n + 1) (ZFSet.mem_insert _ _)
    · obtain ⟨n, rfl⟩ := hmS.mp hk
      exact (hT n).2.2.1 (hT n).2.2.2
    · obtain ⟨n, -, rfl⟩ := hv ξ hξ 0
      obtain ⟨-, -, t, ht, hc⟩ := hst n
      refine ⟨t, ht, fun k hk ↦ ?_⟩
      obtain ⟨m, hm, h⟩ := hc k hk
      obtain ⟨m', hm', h1, h2⟩ := max_omega hm (hlω n)
      refine ⟨m', hm', fun k hk hmk ↦ ?_⟩
      obtain ⟨i, rfl⟩ := hmS.mp hk
      have hlo := isOrdinal_omega.mem (hlω i)
      have hlt {a : ZFSet.{u}} (h : a = m' ∨ a ∈ m') : a ∈ l i := by
        rcases h with rfl | h
        exacts [hmk, hlo.isTransitive _ hmk h]
      have hni : n + 1 ≤ i := by
        by_contra hni
        rcases Nat.lt_or_ge i n with hi | hi
        · exact ZFSet.mem_asymm (hlt h2) (hlm hi)
        · obtain rfl : i = n := by omega
          exact ZFSet.mem_irrefl _ (hlt h2)
      exact h _ (hTm hni (hT i).2.2.2) (hlt h1)
  obtain ⟨y, hy, hyc⟩ := S₀.exists_point
    (P := fun ξ t ↦ ξ ∈ u → Conv (pts V X τ) σ S ξ t) (by unfold Conv NearAt; zfdef) fun ξ hξ ↦ by
      by_cases h : ξ ∈ u
      · obtain ⟨t, ht, h⟩ := hSc ξ h
        exact ⟨t, ht, fun _ ↦ h⟩
      · obtain ⟨t, ht⟩ := (S₀.family ξ hξ).nonempty
        exact ⟨t, ht, fun h' ↦ (h h').elim⟩
  refine ⟨S, hS, hSi, hSN, y, hy, fun ξ hξ k hk ↦ ?_⟩
  obtain ⟨t, -, hp, hc⟩ := hyc ξ (huX hξ)
  obtain ⟨m, hm, h⟩ := hc hξ k hk
  refine ⟨m, hm, fun l hl hml ↦ ?_⟩
  obtain ⟨x, -, hlx, h⟩ := h l hl hml
  rw [apply_eq_of_mem (isFunction_of_isFunc hσf) hlx]
  exact h.mono fun j hj h ↦ (hp.row_iff hk hj).mpr h

end Fams

end TopologyByExample.Forcing.PointProduct
