/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Poset
public import TopologyByExample.Forcing.OstaszewskiFull.Meets
import TopologyByExample.Forcing.Miller.Antichain
import TopologyByExample.Forcing.Miller.Fusion
import TopologyByExample.Forcing.Miller.Graft
import TopologyByExample.Forcing.Miller.Keep
import TopologyByExample.Forcing.Miller.Narrow
import TopologyByExample.Forcing.Layer026
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Miller forcing meets dense sets

Let `N` be a countable elementary submodel. We build a fusion sequence of Miller trees such that
every node of every tree of the sequence has a condition of `N` below its cone. At each step the
cones at the sites are replaced by conditions of `N` in the next set. Hence countably many sets
which are dense in `N` are predense below one Miller tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit PartitionForcing TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D N R S T s t θ : ZFSet.{u}}

/-- A condition below a tree containing `t` in which all nodes are comparable with `t` is below the
cone of the tree at `t`. -/
private theorem le_cone (hS : IsMillerTree V S) (hT : IsMillerTree V T) (ht : t ∈ T) (hST : S ⊆ T)
    (hc : ∀ x ∈ S, x ⊆ t ∨ t ⊆ x) : (millerPoset V).Le S (millerSubtree T t) :=
  millerPoset_le_iff.mpr ⟨hS, hT.subtree ht, fun x hx ↦ ZFSet.mem_sep.mpr ⟨hST hx, hc x hx⟩⟩

/-- Below the cone of `T` at each node there is a condition in `N`. -/
private def Good (V : Set ZFSet.{u}) [TransitiveModel V] (N T : ZFSet.{u}) : Prop :=
  ∀ t ∈ T, ∃ S ∈ N, S ∈ millerP V ∧ S ⊆ T ∧ ∀ x ∈ S, x ⊆ t ∨ t ⊆ x

/-- Finite sequences of natural numbers belong to `N`. -/
private theorem finSeqs_mem (hN : Model V θ N) (hPN : millerP V ∈ N)
    (ht : t ∈ finSeqs ZFSet.omega) : t ∈ N := by
  have he : ZFSet.sUnion (millerP V) = finSeqs ZFSet.omega := ZFSet.ext fun x ↦ by
    refine ZFSet.mem_sUnion.trans ⟨fun ⟨S, hS, hx⟩ ↦ (mem_millerP.mp hS).2.1 hx, fun hx ↦
      ⟨_, mem_millerP.mpr finSeqs_omega_isMillerTree, hx⟩⟩
  exact hN.countable_subset (he ▸ hN.sUnion_mem hPN) isCountableIn_finSeqs_omega ht

/-- A tree in `N` has conditions in `N` below its cones. -/
private theorem cone_mem (hN : Model V θ N) (hPN : millerP V ∈ N) (hTN : T ∈ N)
    (hT : IsMillerTree V T) (ht : t ∈ T) :
    millerSubtree T t ∈ N ∧ millerSubtree T t ∈ millerP V :=
  ⟨hN.sep hTN ((PureDelta0.subset 0 1).or (PureDelta0.subset 1 0)) [t]
    (by simp [finSeqs_mem hN hPN (hT.2.1 ht)]) fun _ _ ↦ Iff.rfl, mem_millerP.mpr (hT.subtree ht)⟩

/-- **The step of the fusion.** -/
private theorem exists_step (hN : Model V θ N) (hPN : millerP V ∈ N) (hD : D ∈ V)
    (hDN : ∀ n a, ZFSet.pair n a ∈ D → a ∈ N ∧ a ∈ millerP V)
    (hd : ∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ N, r ∈ millerP V →
      ∃ a, ZFSet.pair n a ∈ D ∧ (millerPoset V).Le a r) (hT : IsMillerTree V T)
    (hg : Good V N T) (n : ℕ) :
    ∃ S, Good V N S ∧ MillerLeAt V (zfNat n) S T ∧ ∀ r, (millerPoset V).Le r S →
      ∃ a, ZFSet.pair (zfNat n) a ∈ D ∧ (millerPoset V).Compat r a := by
  have hω := zfNat_mem_omega.{u} n
  have hn : zfNat n ∈ V := trans omega_mem hω
  let I := ZFSet.sep (MillerSite (zfNat n) T) T
  have hI : I ∈ V := millerSite_mem hn hT.1
  have hQ : DefinablePred V (fun ρ ↦ (millerPoset V).Le (ρ 1) (millerSubtree T (ρ 0))) :=
    (DefinablePred.ex (((PureDelta0.millerSubtree 0 2 1).toDefinablePred.spec hT.1).and
      ((millerPoset V).delta0_le 2 0).toDefinable)).of_iff fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h,
          fun h ↦ ⟨_, laverSubtree_mem hT.1 (hρ 0), rfl, h⟩⟩
  obtain ⟨F, hF, hf, hFs⟩ := Singular.select_rel hI (millerPoset V).P_mem
    (R := fun v q ↦ (millerPoset V).Le q (millerSubtree T v) ∧ ZFSet.pair (zfNat n) q ∈ D)
    ((hQ.and (DefinablePred.mem' (.pair (.const hn) (.var 1)) (.const hD))).of_iff
      fun _ _ ↦ Iff.rfl) fun v hv ↦ by
        have hvT := ZFSet.sep_subset hv
        obtain ⟨S, hS, hSP, hST, hc⟩ := hg v hvT
        obtain ⟨a, ha, haS⟩ := hd _ hω S hS hSP
        exact ⟨a, (hDN _ _ ha).2, haS.trans (le_cone (mem_millerP.mp hSP) hT hvT hST hc), ha⟩
  have hFa {v} (hv : v ∈ I) := hFs v _
    (pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hv))
  have hG : MillerGraft V (zfNat n) T I F :=
    ⟨hT, millerSites_all T hω, hF, hf, fun v hv ↦ (hFa hv).1⟩
  have hU := hG.union_tree
  refine ⟨_, fun t ht ↦ ?_, hG.leAt, fun r hr ↦ ?_⟩
  · obtain ⟨v, hv, htv⟩ := hG.mem_iff.mp ht
    have hvN := (hDN _ _ (hFa hv).2).1
    have hsub : apply F v ⊆ ZFSet.sUnion (ran F) := fun x hx ↦ hG.mem_iff.mpr ⟨v, hv, hx⟩
    have hp := hG.piece hv
    obtain ⟨h₁, h₂⟩ := cone_mem hN hPN hvN hp htv
    exact ⟨_, h₁, h₂, fun x hx ↦ hsub (ZFSet.sep_subset hx), fun x hx ↦ (ZFSet.mem_sep.mp hx).2⟩
  · obtain ⟨v, hv, hc⟩ := hG.predense hω hr
    exact ⟨_, (hFa hv).2, hc⟩

/-- **Miller forcing meets dense sets.** -/
theorem meetsDense_miller : MeetsDense V (millerPoset V) := by
  intro θ N hN hP hL D hD hDN hd p hpN hp
  have hPV : millerP V ∈ V := millerP_mem
  have hNV := hN.elem.1
  have hle := definable_le (millerPoset V)
  let C := ZFSet.sep (Good V N) (millerP V)
  have hC : C ∈ V := sep_mem_of_definable (by unfold Good; zfdef) hPV
  let R (n T T' : ZFSet.{u}) := MillerLeAt V n T' T ∧ ∀ r ∈ millerP V, (millerPoset V).Le r T' →
    ∃ a ∈ N, ZFSet.pair n a ∈ D ∧ ∃ c ∈ millerP V, (millerPoset V).Le c r ∧ (millerPoset V).Le c a
  have hR : DefinablePred V fun ρ ↦ R (ρ 0) (ρ 1) (ρ 3) :=
    (DefinablePred.millerLeAt 0 3 1).and (by zfdef [hle])
  have hpT := mem_millerP.mp hp
  have hpC : p ∈ C := ZFSet.mem_sep.mpr ⟨hp, fun t ht ↦
    have h := cone_mem hN hP hpN hpT ht
    ⟨_, h.1, h.2, ZFSet.sep_subset, fun x hx ↦ (ZFSet.mem_sep.mp hx).2⟩⟩
  obtain ⟨f, hf, hff, a, b, ha0, -, hab, hs⟩ := partial_sequence (V := V) hC
    (singleton_mem (TransitiveModel.empty_mem V)) hpC (ZFSet.mem_singleton.mpr rfl)
    (R := fun n T _ T' _ ↦ R n T T') hR
  have haC (i : ℕ) : a i ∈ C := by
    have h := apply_mem_codomain hff (zfNat_mem_omega i)
    rw [hab] at h
    exact (ZFSet.pair_mem_prod.mp h).1
  have hstep (i : ℕ) : R (zfNat i) (a i) (a (i + 1)) := by
    obtain ⟨hT, hg⟩ := ZFSet.mem_sep.mp (haC i)
    obtain ⟨S, hS, hST, h⟩ := exists_step hN hP hD hDN hd (mem_millerP.mp hT) hg i
    refine hs i ⟨S, ZFSet.mem_sep.mpr ⟨mem_millerP.mpr hST.tree, hS⟩, ∅,
      ZFSet.mem_singleton.mpr rfl, hST, fun r _ hr ↦ ?_⟩
    obtain ⟨a, ha, hc⟩ := h r hr
    exact ⟨a, (hDN _ _ ha).1, ha, hc⟩
  have hent {i : ℕ} {x} : ZFSet.pair (zfNat i) x ∈ f ↔ x = ZFSet.pair (a i) (b i) := by
    rw [← hab]
    exact ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hff) h).symm, fun h ↦ h ▸
      pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega i)⟩
  have hbC (i : ℕ) : b i ∈ ({∅} : ZFSet.{u}) := by
    have h := apply_mem_codomain hff (zfNat_mem_omega i)
    rw [hab] at h
    exact (ZFSet.pair_mem_prod.mp h).2
  obtain ⟨g, hg, hgf, hga⟩ := exists_selector_of_definable (P := fun n T ↦
    ∃ y ∈ ({∅} : ZFSet.{u}), ZFSet.pair n (ZFSet.pair T y) ∈ f) omega_mem hPV
    (by have h1 : ({∅} : ZFSet.{u}) ∈ V := singleton_mem (TransitiveModel.empty_mem V); zfdef)
    fun n hn ↦ by
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨a i, ZFSet.sep_subset (haC i), b i, hbC i, hent.mpr rfl⟩
  have hgi (i : ℕ) : apply g (zfNat i) = a i := by
    obtain ⟨_, -, h⟩ := hga _ (zfNat_mem_omega i)
    exact (ZFSet.pair_inj.mp (hent.mp h)).1
  obtain ⟨q, hq, hqa⟩ := miller_fusion hg hgf fun n hn ↦ by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    change MillerLeAt V _ (apply g (zfNat (i + 1))) _
    rw [hgi, hgi]
    exact (hstep i).1
  refine ⟨q, ?_, fun n r hr ↦ ?_⟩
  · have := (hqa _ (zfNat_mem_omega 0)).le
    rwa [hgi, ha0] at this
  · have h := (hqa _ (zfNat_mem_omega (n + 1))).le
    rw [hgi] at h
    obtain ⟨c, -, hc, h⟩ := (hstep n).2 r hr.mem_left (hr.trans h)
    exact ⟨c, hc, h⟩

end TopologyByExample.Forcing.SubOstaszewski
