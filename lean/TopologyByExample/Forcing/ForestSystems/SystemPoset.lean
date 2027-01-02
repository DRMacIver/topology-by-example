/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ForestSystems.SystemCodes
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# The poset of systems of nodes

The systems of nodes in a transitive model, ordered by strength, form a poset. Only countably many
elements of the tree occur in a system, and each countable set of elements is contained in one which
is closed downwards.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit CccPrecaliber FilterMiller

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R X p q r E E' a a' x y : ZFSet.{u}} {j : ℕ}

theorem pair_mem_sep₂ {φ : ZFSet.{u} → ZFSet.{u} → Prop} {A B : ZFSet.{u}} :
    ZFSet.pair x y ∈ ZFSet.pairSep φ A B ↔ x ∈ A ∧ y ∈ B ∧ φ x y := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨ha, hb, h⟩ ↦ ⟨x, ha, y, hb, rfl, h⟩⟩
  rintro ⟨_, ha, _, hb, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hb, h⟩

/-! ### The poset -/

/-- The set of all systems of nodes in the model. -/
noncomputable def conds (V : Set ZFSet.{u}) [TransitiveModel V] (T R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsSys T R) (powersetIn V (amb V T))

theorem conds_mem (hT : T ∈ V) (hR : R ∈ V) : conds V T R ∈ V :=
  sep_mem_of_definable (definable_isSys hT hR) (powersetIn_mem (amb_mem hT))

theorem mem_conds (hT : T ∈ V) : p ∈ conds V T R ↔ p ∈ V ∧ IsSys T R p := by
  rw [conds, ZFSet.mem_sep, mem_powersetIn (amb_mem hT)]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, h.2.subset_amb hT⟩, h.2⟩⟩

/-- The system with only one node on each level. -/
noncomputable def oneSys : ZFSet.{u} := ZFSet.prod ZFSet.omega {ZFSet.pair ∅ ∅}

theorem nd_oneSys : Nd oneSys.{u} j E a ↔ E = ∅ ∧ a = ∅ := by
  rw [Nd, oneSys, ZFSet.pair_mem_prod, and_iff_right (zfNat_mem_omega j), ZFSet.mem_singleton,
    ZFSet.pair_inj]

theorem oneSys_mem : oneSys ∈ V :=
  prod_mem omega_mem (singleton_mem (pair_mem (empty_mem V) (empty_mem V)))

theorem not_inDom_oneSys : ¬ InDom oneSys x := by
  rintro ⟨j, E, a, h, hx⟩
  obtain ⟨rfl, -⟩ := nd_oneSys.mp h
  exact ZFSet.notMem_empty x hx

theorem isSys_oneSys : IsSys T R oneSys := by
  have hn {n j E a} (h : Nd oneSys j E a) : Norm T R oneSys n j E a := fun Y _ _ ↦ by
    obtain ⟨rfl, rfl⟩ := nd_oneSys.mp h
    exact ⟨∅, ∅, nd_oneSys.mpr ⟨rfl, rfl⟩, .refl, fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩
  refine ⟨fun z hz ↦ ?_, fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_, fun h x hx ↦ ?_, ⟨∅, ∅,
    nd_oneSys.mpr ⟨rfl, rfl⟩, fun E' a' h ↦ nd_oneSys.mp h⟩, fun j ↦ ?_, fun h ↦ ?_,
    fun h h' _ ↦ ?_, fun n ↦ ⟨0, fun j _ E a h ↦ hn h⟩, hn, fun h ↦ (not_inDom_oneSys h).elim,
    fun h ↦ (not_inDom_oneSys h).elim⟩
  · obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact ⟨j, ∅, ∅, by rw [ZFSet.mem_singleton.mp hy]⟩
  · obtain ⟨rfl, -⟩ := nd_oneSys.mp h
    exact ZFSet.empty_subset _
  · obtain ⟨rfl, -⟩ := nd_oneSys.mp h
    simp
  · obtain ⟨rfl, rfl⟩ := nd_oneSys.mp h
    exact fun _ h ↦ h
  · obtain ⟨rfl, rfl⟩ := nd_oneSys.mp h
    exact (ZFSet.notMem_empty x hx).elim
  · refine (Set.finite_singleton (ZFSet.pair ∅ ∅)).subset ?_
    rintro _ ⟨E, a, rfl, h⟩
    obtain ⟨rfl, rfl⟩ := nd_oneSys.mp h
    rfl
  · obtain ⟨rfl, rfl⟩ := nd_oneSys.mp h
    exact ⟨∅, ∅, nd_oneSys.mpr ⟨rfl, rfl⟩, .refl⟩
  · obtain ⟨rfl, rfl⟩ := nd_oneSys.mp h
    obtain ⟨rfl, rfl⟩ := nd_oneSys.mp h'
    exact ⟨rfl, rfl⟩

/-- **The poset of systems of nodes.** -/
noncomputable def sysPoset (hT : T ∈ V) (hR : R ∈ V) : ForcingPoset V where
  P := conds V T R
  le := ZFSet.pairSep Below (conds V T R) (conds V T R)
  one := oneSys
  P_mem := conds_mem hT hR
  le_mem := pairSep_mem definable_below (conds_mem hT hR) (conds_mem hT hR)
  one_mem := oneSys_mem
  one_mem_P := (mem_conds hT).mpr ⟨oneSys_mem, isSys_oneSys⟩
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ pair_mem_sep₂.mpr ⟨hp, hp, .refl⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, -, h₁⟩ := pair_mem_sep₂.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_sep₂.mp h'
    exact pair_mem_sep₂.mpr ⟨hp, hr, h₁.trans h₂⟩
  le_one := fun p hp ↦ by
    refine pair_mem_sep₂.mpr ⟨hp, (mem_conds hT).mpr ⟨oneSys_mem, isSys_oneSys⟩,
      fun x hx ↦ (not_inDom_oneSys hx).elim, fun j E a _ ↦ ⟨0, ∅, ∅, nd_oneSys.mpr ⟨rfl, rfl⟩,
        ZFSet.empty_subset _, fun x _ hx ↦ (not_inDom_oneSys hx).elim,
          fun x hx ↦ (not_inDom_oneSys hx).elim⟩⟩

theorem sysPoset_le {hT : T ∈ V} {hR : R ∈ V} : (sysPoset hT hR).Le q p ↔
    q ∈ conds V T R ∧ p ∈ conds V T R ∧ Below q p := pair_mem_sep₂

/-! ### Countable sets of nodes -/

/-- The set of all elements of `T` which occur in `p`. -/
noncomputable def dm (T p : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (InDom p) T

theorem dm_mem (hT : T ∈ V) (hp : p ∈ V) : dm T p ∈ V :=
  sep_mem_of_definable (def_inDom (.const hp) (.var 0)) hT

theorem mem_dm (hp : IsSys T R p) : x ∈ dm T p ↔ InDom p x := by
  refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
  rintro ⟨j, E, a, hn, hx⟩
  exact hp.sub hn hx

/-- Only countably many elements occur in a system. -/
theorem isCountableIn_dm (hT : T ∈ V) (hpV : p ∈ V) (hp : IsSys T R p) :
    IsCountableIn V (dm T p) := by
  have hD : Definable2 V (fun n x ↦ ∃ E ∈ V, ∃ a ∈ V, Nd p (de ℕ n) E a ∧ x ∈ E) := by
    unfold Definable2; nddef
  have h := isCountableIn_biUnion (M := V) omega_mem hT isCountableIn_omega hD fun n _ ↦ ?_
  · refine hasInjectionIn_trans (dm_mem hT hpV) (sep_mem_of_definable (by zfdef [hD]) hT)
      omega_mem (hasInjectionIn_of_subset (dm_mem hT hpV) fun x hx ↦ ?_) h
    obtain ⟨hx, j, E, a, hn, hxE⟩ := ZFSet.mem_sep.mp hx
    exact ZFSet.mem_sep.mpr ⟨hx, zfNat j, zfNat_mem_omega j, E, (hn.mem_model hpV).1, a,
      (hn.mem_model hpV).2, (show de ℕ (zfNat j) = j from nt_zfNat j).symm ▸ hn, hxE⟩
  · refine isCountableIn_of_finite (sep_mem₂ hD hT (TransitiveModel.trans omega_mem ‹_›)) ?_
    obtain ⟨k, hk⟩ : ∃ k, k = de ℕ n := ⟨_, rfl⟩
    rw [← hk]
    refine ((Set.Finite.biUnion (hp.level k)
      (t := fun z ↦ {x | ∃ E a, z = ZFSet.pair E a ∧ Nd p k E a ∧ x ∈ E}) ?_)).subset ?_
    · rintro _ ⟨E, a, rfl, hn⟩
      refine (hp.fin hn).subset fun x ⟨E', a', he, _, hx⟩ ↦ ?_
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hx
    · rintro x hx
      obtain ⟨-, E, -, a, -, hn, hx⟩ := ZFSet.mem_sep.mp hx
      exact Set.mem_biUnion (show ZFSet.pair E a ∈ _ from ⟨E, a, rfl, hn⟩) ⟨E, a, rfl, hn, hx⟩

/-- Each countable set of nodes is contained in one which is closed downwards. -/
theorem IsThinTree.exists_down (h : IsThinTree V T R) (hX : X ∈ V) (hc : IsCountableIn V X)
    (hXT : X ⊆ T) : ∃ D ∈ V, IsCountableIn V D ∧ X ⊆ D ∧ D ⊆ T ∧
      ∀ x ∈ D, ∀ y ∈ T, ZFSet.pair y x ∈ R → y ∈ D := by
  have hT := h.mem
  have hR := h.rel_mem
  refine ⟨_, sep_mem_of_definable (by zfdef) hT, isCountableIn_biUnion hX hT hc
    (R := fun x y ↦ ZFSet.pair y x ∈ R) (by zfdef) fun x hx ↦ h.below x (hXT hx),
      fun x hx ↦ ZFSet.mem_sep.mpr ⟨hXT hx, x, hx, h.refl x (hXT hx)⟩, ZFSet.sep_subset,
        fun x hx y hy hyx ↦ ?_⟩
  obtain ⟨hxT, z, hz, hxz⟩ := ZFSet.mem_sep.mp hx
  exact ZFSet.mem_sep.mpr ⟨hy, z, hz, h.trans y hy x hxT z (hXT hz) hyx hxz⟩

end TopologyByExample.Forcing.CompactLSpaces
