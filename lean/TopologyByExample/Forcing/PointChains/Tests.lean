/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Rows
import TopologyByExample.Forcing.PartitionTight.Closure

/-!
# Tests on rows of a single point

An extension can be confined to a row by first approximating the desired
point outside the family of missed boxes. To keep a promise, it suffices
to commit to a single further row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PartitionTight PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ J ξ t s b W A K θ y p q D m k O : ZFSet.{u}}

/-- The boxes in a promise containing all new points so far and the
specified row at the single coordinate still form a positive family. -/
def Keeps (V : Set ZFSet.{u}) [TransitiveModel V] (X J ξ p O q A : ZFSet.{u}) : Prop :=
  ∀ W ∈ J, ∃ b ∈ O, b ∉ W ∧ Fits V X (sup p) (sup q) b ∧
    ∀ B ∈ realsIn V, ZFSet.pair ξ B ∈ b → A ⊆ B

theorem Keeps.mono {B} (h : Keeps V X J ξ p O q A) (hs : B ⊆ A) :
    Keeps V X J ξ p O q B := by
  intro W hW
  obtain ⟨b, hb, h, hf, h'⟩ := h W hW
  exact ⟨b, hb, h, hf, fun C hC hbc ↦ fun _ hj ↦ h' C hC hbc (hs hj)⟩

theorem definable_keeps (hX : X ∈ V) (hJ : J ∈ V) (hξ : ξ ∈ V) :
    DefinablePred V fun ρ ↦ Keeps V X J ξ (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have hr := realsIn_mem (V := V)
  have hf := definable_fits hX
  unfold Keeps
  zfdef [hf, definable_sup] <;> exact fun _ ↦ sup_mem

variable (S : Single V X τ φ J ξ)

include S

theorem row_mono (ht : t ∈ sec V natPairs τ ξ) (hm : m ∈ ZFSet.omega)
    (hk : k = m ∨ k ∈ m) : row t m ⊆ row t k := by
  rcases hk with rfl | h
  · exact fun _ h ↦ h
  intro j hj
  obtain ⟨hj, h'⟩ := ZFSet.mem_sep.mp hj
  exact ZFSet.mem_sep.mpr ⟨hj, S.family.antitone t ht m hm k h j hj h'⟩

theorem row_box (hA : A ∈ realsIn V) : ({ZFSet.pair ξ A} : ZFSet.{u}) ∈ bxs V X :=
  ((mem_fms S.fams.index_mem).mp (single_mem_fms S.fams.index_mem S.mem hA)).2.1
    (ZFSet.mem_singleton.mpr rfl)

theorem within_box (hA : A ∈ realsIn V) (h : Fits V X (sup p) (sup q) {ZFSet.pair ξ A}) :
    Within V ξ A p q := h ξ S.mem A hA (ZFSet.mem_singleton.mpr rfl)

theorem pick_box (ht : Picks y ξ t) (hm : m ∈ ZFSet.omega) :
    InBox V X y {ZFSet.pair ξ (row t m)} := by
  refine (S.boxes_iff ht).mpr fun A _ hA ↦ ?_
  obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hA)
  exact near_iff.mpr ⟨m, hm, fun _ h ↦ h⟩

variable (hK : Model V θ K)

include hK

/-- A point outside the missed boxes supplies a suitable extension.
Only a row neighbourhood of the point has to belong to the submodel. -/
theorem enter (hL : S.poset.le ∈ K) (hp : p ∈ S.poset.P) (hpK : p ∈ K)
    (hD : D ∈ K) (hs : D ⊆ S.poset.P) (htK : t ∈ K)
    (hx : ∀ b ∈ missed V X D p, ¬ Inside V ξ t b) (hn : NearIn t (· ∈ A)) :
    ∃ q ∈ D, q ∈ K ∧ S.poset.Le q p ∧ Within V ξ A p q := by
  have P := (pars_model hK hp hpK).1
  have hξ := S.index_mem hK P
  have hω := hK.omega_mem P.index
  obtain ⟨m, hm, hsub⟩ := near_iff.mp hn
  have hr := row_mem (hK.trans htK) hm
  have hmK := hK.countable_subset hω isCountableIn_omega hm
  have hrK : row t m ∈ K := hK.sep hω (PureDelta0.pair_mem 1 0 2) [m, t] (by simp [hmK, htK])
    fun _ _ ↦ Iff.rfl
  have hbK : ({ZFSet.pair ξ (row t m)} : ZFSet.{u}) ∈ K := by
    refine hK.finite_mem hξ ((Set.finite_singleton _).subset fun _ h ↦ ZFSet.mem_singleton.mp h)
      fun z hz ↦ ?_
    rw [ZFSet.mem_singleton.mp hz]
    exact hK.pair hξ hrK
  obtain ⟨q, hqD, hqK, hqp, hf⟩ := (S.test hK hL hp hpK hD hs).2 _ (S.row_box hr) hbK
    fun hb ↦ hx _ hb fun B _ h ↦ by
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)
      exact near_iff.mpr ⟨m, hm, fun _ h ↦ h⟩
  exact ⟨q, hqD, hqK, hqp, (S.within_box hr hf).mono hsub⟩

/-- Meeting the prescribed set of conditions close to an external point. -/
theorem enter_row (hL : S.poset.le ∈ K) (hp : p ∈ S.poset.P) (hpK : p ∈ K)
    (hD : D ∈ K) (hs : D ⊆ S.poset.P) (hJ : missed V X D p ∈ J)
    (hy : Avoids V X τ J K y) (ht : Picks y ξ t) (htT : t ∈ sec V natPairs τ ξ)
    (hm : m ∈ ZFSet.omega) : ∃ q ∈ D, q ∈ K ∧ S.poset.Le q p ∧ Within V ξ (row t m) p q := by
  have hr := row_mem (trans S.points_mem htT) hm
  obtain ⟨s, -, hsK, hi, hx⟩ := S.approx hK (pars_model hK hp hpK).1 hy hJ
    (S.test hK hL hp hpK hD hs).1 (S.row_box hr) (S.pick_box ht hm)
  exact S.enter hK hL hp hpK hD hs hsK hx (hi _ hr (ZFSet.mem_singleton.mpr rfl))

/-- At one coordinate, finitely many row commitments can be replaced by one. -/
theorem exists_keeps (hy : Avoids V X τ J K y) (ht : Picks y ξ t)
    (htT : t ∈ sec V natPairs τ ξ) (hqK : q ∈ K) (hqp : S.poset.Le q p)
    (hO : O ∈ pro p) : ∃ m ∈ ZFSet.omega, Keeps V X J ξ p O q (row t m) := by
  have P := (pars_model hK hqp.mem_left hqK).1
  obtain ⟨hu, -, -⟩ := idx_mem S.fams.index_mem hK.elem
  have h0 : ∅ ∈ gds V (X ∩ K) := (mem_gds hu).mpr ⟨ZFSet.empty_subset _,
    Set.finite_empty.subset fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨g, hg, -, h⟩ := S.toSetting.exists_kept hK P hK.elem hy hqp.mem_left hqK
    (S.le_iff.mp hqp).2.2 hO h0
  have hf : {k | k ∈ ZFSet.omega ∧ ZFSet.pair ξ k ∈ g}.Finite :=
    (((mem_gds hu).mp hg).2.image FarRelationRows.snd).subset fun _ h ↦
      ⟨_, h.2, FarRelationRows.snd_pair⟩
  obtain ⟨m, hm, hl⟩ := exists_omega_bound_finite hf fun _ h ↦ h.1
  refine ⟨m, hm, fun W hW ↦ ?_⟩
  by_contra hn
  refine h ⟨W, hW, fun b hb hf hh ↦ Classical.byContradiction fun hn' ↦
    hn ⟨b, hb, hn', hf, fun B hB hp ↦ ?_⟩⟩
  obtain ⟨k, hk, hkg, hr⟩ := hh ξ S.mem B hB hp
  intro j hj
  obtain ⟨hj, hj'⟩ := ZFSet.mem_sep.mp (S.row_mono htT hm (.inr (hl k ⟨hk, hkg⟩)) hj)
  exact hr j hj ((ht.row_iff hk hj).mpr hj')

end TopologyByExample.Forcing.PointProduct.Single
