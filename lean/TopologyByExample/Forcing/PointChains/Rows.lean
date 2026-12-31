/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Approx
import TopologyByExample.Forcing.PartitionTight.Closure

/-!
# Meeting sets of conditions near a prescribed point

It suffices for the boxes admitting no suitable extension to form a
member of the ideal. This is useful both for ordinary dense sets and
for sets of conditions generic over an initial segment of a chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PartitionTight PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ J ξ t s b W C A K θ y p q D m k : ZFSet.{u}}

/-- The boxes in which there is no extension belonging to `D`. -/
def missed (V : Set ZFSet.{u}) [TransitiveModel V] (X D p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun b ↦ ¬ ∃ q ∈ D, CondLe V X q p ∧ Fits V X (sup p) (sup q) b) (bxs V X)

/-- The row with index `m` of `t`. -/
def row (t m : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun j ↦ ZFSet.pair m j ∈ t) ZFSet.omega

/-- The new points at the specified coordinate are near `A`. -/
def Within (V : Set ZFSet.{u}) [TransitiveModel V] (ξ A p q : ZFSet.{u}) : Prop :=
  ∀ t ∈ rlsq V, ZFSet.pair ξ t ∈ sup q → ZFSet.pair ξ t ∉ sup p → NearIn t (· ∈ A)

theorem Within.mono {B} (h : Within V ξ A p q) (hs : A ⊆ B) : Within V ξ B p q := by
  intro t ht h1 h2
  obtain ⟨m, hm, h⟩ := h t ht h1 h2
  exact ⟨m, hm, fun j hj h' ↦ hs (h j hj h')⟩

theorem Within.trans {r} (h : Within V ξ A p q) (h' : Within V ξ A q r) :
    Within V ξ A p r := by
  intro t ht h1 h2
  by_cases h3 : ZFSet.pair ξ t ∈ sup q
  exacts [h t ht h3 h2, h' t ht h1 h3]

theorem row_mem (ht : t ∈ V) (hm : m ∈ ZFSet.omega) : row t m ∈ realsIn V := by
  have hmv := trans (omega_mem (M := V)) hm
  exact (mem_powersetIn omega_mem).mpr ⟨sep_mem_of_definable (by zfdef) omega_mem,
    ZFSet.sep_subset⟩

theorem near_row_iff : NearIn s (· ∈ row t m) ↔
    NearIn s (fun j ↦ ZFSet.pair m j ∈ t) := by
  refine exists_congr fun k ↦ and_congr_right fun _ ↦ forall₂_congr fun j hj ↦ ?_
  exact imp_congr_right fun _ ↦ ZFSet.mem_sep.trans (and_iff_right hj)

theorem near_iff : NearIn s (· ∈ A) ↔ ∃ k ∈ ZFSet.omega, row s k ⊆ A :=
  ⟨fun ⟨k, hk, h⟩ ↦ ⟨k, hk, fun j hj ↦ h j (ZFSet.mem_sep.mp hj).1 (ZFSet.mem_sep.mp hj).2⟩,
    fun ⟨k, hk, h⟩ ↦ ⟨k, hk, fun _ hj h' ↦ h (ZFSet.mem_sep.mpr ⟨hj, h'⟩)⟩⟩

variable (S : Single V X τ φ J ξ)

include S

theorem countable : IsCountableIn V X := isCountableIn_of_finite S.fams.index_mem
  ((Set.finite_singleton ξ).subset fun _ h ↦ S.eq h)

theorem missed_family (hp : p ∈ S.poset.P) (hD : D ∈ V) : missed V X D p ∈ fms V X := by
  have hX := S.fams.index_mem
  have hf := definable_fits hX
  have hl := definable_condLe hX
  have hpV := trans S.poset.P_mem hp
  have ha := sup_mem hpV
  refine (mem_fms hX).mpr ⟨?_, ZFSet.sep_subset, X, hX, fun _ h ↦ h, S.countable,
    fun _ _ _ h _ _ _ ↦ h⟩
  exact sep_mem_of_definable (by
    zfdef [hf, hl, definable_sup]
    exact fun _ ↦ sup_mem) (bxs_mem hX)

theorem missed_dense (hp : p ∈ S.poset.P) (hD : D ∈ V) (hs : D ⊆ S.poset.P)
    (hd : S.poset.IsDense D) : missed V X D p ∈ J := by
  convert S.toSetting.dense_mem_ideal hp hD hs
    (fun q hq ↦ let ⟨r, hr, h⟩ := hd q hq; ⟨r, hr, (S.le_iff.mp h).2.2⟩)
    S.fams.index_mem (fun _ h ↦ h) S.countable using 1
  ext b
  rw [missed, ZFSet.mem_sep, ZFSet.mem_sep, and_iff_right (show OnSet V X b X from
    fun _ h _ _ _ ↦ h)]

/-- The relation recording supports of conditions in a member of the submodel. -/
theorem support_relation (hK : Model V θ K) (P : HasPars V X τ φ J K)
    (hD : D ∈ K) (hs : D ⊆ S.poset.P) :
    ∃ E ∈ K, ∀ q ∈ D, ∀ x, ZFSet.pair q x ∈ E ↔ x ∈ sup q := by
  let E := ZFSet.sep (fun z ↦ ∃ q x, z = ZFSet.pair q x ∧ ∃ a b, q = ZFSet.pair a b ∧
    ∃ s t, a = ZFSet.pair s t ∧ x ∈ s) (ZFSet.prod D τ)
  have hE : E ∈ K := hK.sep (Model.prod_mem hK hD P.points) (R := fun ρ ↦ ∃ q x,
    ρ 0 = ZFSet.pair q x ∧ ∃ a b, q = ZFSet.pair a b ∧ ∃ s t, a = ZFSet.pair s t ∧ x ∈ s)
    (.bex_pair 0 (.bex_pair 1 (.bex_pair 1 (PureDelta0.mem 4 1)))) [] (by simp) fun _ _ ↦ Iff.rfl
  have hEm {q x} (hq : q ∈ D) : ZFSet.pair q x ∈ E ↔ x ∈ sup q := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨-, _, _, h, _, _, h', _, _, h'', h'''⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      rw [h', sup, FarRelationRows.fst_pair, h'', FarRelationRows.fst_pair]
      exact h'''
    · exact fun h ↦ ⟨⟨hq, ((mem_ctbl S.fams.points_mem).mp (mem_conds (hs hq)).1).2.1 h⟩,
        q, x, rfl, _, _, eq_mk (hs hq), _, _, rfl, h⟩
  exact ⟨E, hE, fun _ h _ ↦ hEm h⟩

variable (hK : Model V θ K) (hL : S.poset.le ∈ K)

include hK hL

/-- The test is in the submodel, and a successful box in the submodel has a
witness there. -/
theorem test (hp : p ∈ S.poset.P) (hpK : p ∈ K) (hD : D ∈ K) (hs : D ⊆ S.poset.P) :
    missed V X D p ∈ K ∧ ∀ b ∈ bxs V X, b ∈ K → b ∉ missed V X D p →
      ∃ q ∈ D, q ∈ K ∧ S.poset.Le q p ∧ Fits V X (sup p) (sup q) b := by
  obtain ⟨P, ha, -⟩ := pars_model hK hp hpK
  have hX := P.index
  have hω := hK.omega_mem hX
  have hne : ∃ x, x ∈ K := ⟨_, hX⟩
  have hr := P.reals
  have ht := P.squares
  obtain ⟨E, hE, hEm⟩ := S.support_relation hK P hD hs
  let R (b q : ZFSet.{u}) : Prop := ZFSet.pair q p ∈ S.poset.le ∧ ∀ η ∈ X, ∀ A ∈ realsIn V,
    ZFSet.pair η A ∈ b → ∀ t ∈ rlsq V, ZFSet.pair q (ZFSet.pair η t) ∈ E →
      ZFSet.pair η t ∉ sup p → ∃ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair m j ∈ t → j ∈ A
  have hR {b q} (hq : q ∈ D) : R b q ↔ CondLe V X q p ∧ Fits V X (sup p) (sup q) b := by
    refine and_congr ⟨fun h ↦ (S.le_iff.mp h).2.2, fun h ↦ S.le_iff.mpr ⟨hs hq, hp, h⟩⟩ ?_
    refine forall₂_congr fun η _ ↦ forall₂_congr fun A _ ↦ imp_congr_right fun _ ↦
      forall₂_congr fun t _ ↦ ?_
    rw [hEm q hq]
    exact Iff.rfl
  have he : ZFSet.sep (fun b ↦ ¬ ∃ q ∈ D, R b q) (bxs V X) = missed V X D p := by
    ext b
    rw [missed, ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ not_congr (exists_congr fun q ↦ and_congr_right (hR (q := q)))
  rw [← he]
  refine ⟨sep_mem_model hK P.boxes (by unfold R; bdef hne), fun b hb hbK hn ↦ ?_⟩
  have hex : ∃ q ∈ D, R b q := Classical.byContradiction fun h ↦ hn (ZFSet.mem_sep.mpr ⟨hb, h⟩)
  obtain ⟨q, hqK, hq⟩ := hK.pick (sep_mem_model hK hD (R := R b) (by unfold R; bdef hne))
    (let ⟨q, hq, h⟩ := hex; ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩⟩)
  obtain ⟨hqD, hR'⟩ := ZFSet.mem_sep.mp hq
  exact ⟨q, hqD, hqK, hR'.1, ((hR hqD).mp hR').2⟩

end TopologyByExample.Forcing.PointProduct.Single
