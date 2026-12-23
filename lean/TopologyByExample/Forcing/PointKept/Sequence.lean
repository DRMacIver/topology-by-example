/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Fix
public import TopologyByExample.Forcing.PointKept.Patch
public import TopologyByExample.Forcing.PointKept.Cover
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# Sequences of conditions in a submodel

We consider a countable elementary submodel which contains the parameters of the poset of trees.
Sequences of good steps can be found in the submodel. For almost all members of such a sequence
the point is not heavy, and the functions whose index is not in the submodel avoid the fixed points
of the choices of labels for all members of the sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable ProperIteration Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N s S F G a r : ZFSet.{u}} {l : ℕ → ℕ} {n e : ℕ}

/-- The submodel `N` contains the parameters of the poset of trees and the function `l`. -/
structure Setting (D : Params M) (V : Set ZFSet.{u}) [TransitiveModel V] (T Y H θ N : ZFSet.{u})
    (l : ℕ → ℕ) : Prop where
  sub : M ⊆ V
  T_mem : T ∈ V
  Y_mem : Y ∈ V
  model : ArithModel V θ N
  valid : D.Valid V
  large : Large V (D.conds V T Y) H
  env : (env D V T Y H).In {x | x ∈ N}
  x_mem : D.x ∈ N
  ar : Ar (reals N) fun p : ℕ × ℕ ↦ l p.1 = p.2
  labels : D.N = MeasuredQSet.labels
  thins : D.sys.Thins
  narrow : Narrow D.sys.fix

namespace Setting

variable (h : Setting D V T Y H θ N l)

include h

/-- The sets of the environment belong to the model. -/
theorem env_mem : (PointKept.env D V T Y H).In V := by
  have h1 {x : ZFSet.{u}} (hx : x ∈ {x | x ∈ N}) : x ∈ V := h.model.model.trans hx
  have hE := h.env
  exact ⟨h1 hE.C, h1 hE.H, h1 hE.full, h1 hE.β, h1 hE.E, h1 hE.Ω, h1 hE.T, h1 hE.Y, h1 hE.omega,
    h1 hE.empty, h1 hE.lengths, h1 hE.extensions, h1 hE.code, h1 hE.grid, h1 hE.index, h1 hE.entry⟩

/-- Sets of natural numbers in the model belong to the large set. -/
theorem nats_mem : ∀ O ∈ V, O ⊆ ZFSet.omega → O ∈ H := fun _ hO hs ↦
  h.large.sub hO h.large.omega hs

/-- Tables belong to the large set. -/
theorem table_mem (hG : IsTable l e (D.poset h.sub h.T_mem h.Y_mem) G) (hGV : G ∈ V) : G ∈ H := by
  have hC : codeSet.{u} ∈ H := h.nats_mem _ codeSet_mem (natSet_subset _)
  exact h.large.sub hGV (h.large.prod h.large.poset (h.large.prod
    (h.large.prod h.large.omega h.large.omega) hC)) hG.sub

/-- Functions from the natural numbers to triples are sequences. -/
theorem exists_isSeq (hs : (PointKept.env D V T Y H).Fun s)
    (ht : ∀ L : ℕ, ∃ y, ZFSet.pair (zfNat L) y ∈ s) :
    ∃ (ℓ : ℕ → ℕ) (S F : ℕ → ZFSet.{u}), IsSeq (D.conds V T Y) H H s ℓ S F := by
  have h1 (L : ℕ) : ∃ (k : ℕ) (S F : ZFSet.{u}), S ∈ D.conds V T Y ∧ F ∈ H ∧
      ZFSet.pair (zfNat L) (ZFSet.pair (zfNat k) (ZFSet.pair S F)) ∈ s := by
    obtain ⟨y, hy⟩ := ht L
    obtain ⟨k, hk, z, hz, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hs.1 _ hy)).2
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨S, hS, F, hF, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ⟨k, S, F, hS, hF, hy⟩
  choose ℓ S F hS hF hm using h1
  refine ⟨ℓ, S, F, hm, fun i y hy ↦ ?_, hS, hF, fun i L G hG ↦ ?_, fun i v hv ↦
    cone_mem_conds h.sub h.valid (hS i) hv⟩
  · exact hs.2 _ (zfNat_mem_omega i) _ (ZFSet.pair_mem_prod.mp (hs.1 _ hy)).2 _
      (ZFSet.pair_mem_prod.mp (hs.1 _ (hm i))).2 hy (hm i)
  · exact (h.large.of_pair (h.large.trans.mem_trans hG (hF i))).2

omit h in
/-- The entries of a sequence all of whose entries have a property. -/
theorem all_entry {ℓ : ℕ → ℕ} {Ss Fs : ℕ → ZFSet.{u}} (hs : IsSeq (D.conds V T Y) H H s ℓ Ss Fs)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : (PointKept.env D V T Y H).All R s) (L : ℕ) : R (zfNat L) (zfNat (ℓ L)) (Ss L) (Fs L) := by
  obtain ⟨m, -, z, -, hm, S, -, F, -, rfl, h1⟩ := hR _ (zfNat_mem_omega L)
  obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp (hs.unique L _ hm)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h1

/-- Sequences with a property which is given by a bounded formula can be found in the submodel. -/
theorem exists_seq_mem {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hb : BDef N fun ρ ↦ (PointKept.env D V T Y H).All R (ρ 0))
    (hs : ∃ s ∈ V, (PointKept.env D V T Y H).Fun s ∧ (PointKept.env D V T Y H).All R s) :
    ∃ s ∈ N, ∃ (ℓ : ℕ → ℕ) (Ss Fs : ℕ → ZFSet.{u}), (PointKept.env D V T Y H).Fun s ∧
      IsSeq (D.conds V T Y) H H s ℓ Ss Fs ∧ ∀ L : ℕ, R (zfNat L) (zfNat (ℓ L)) (Ss L) (Fs L) := by
  have hN := h.model
  have hne := hN.nonempty
  have hω := hN.omega
  have hE : ZFSet.prod (D.conds V T Y) H ∈ N := h.env.entry
  have hp1 := prod_mem_submodel hN.model hω hE
  have hp2 := prod_mem_submodel hN.model hω hp1
  have hf : BDef N fun ρ ↦ (PointKept.env D V T Y H).Fun (ρ 0) := by
    unfold Env.Fun
    dsimp only [PointKept.env]
    bdef hne
  obtain ⟨s, hsV, hsf, hsR⟩ := hs
  obtain ⟨s, hsN, hsf, hsR⟩ := exists_mem_model hN.model hp2
    (R := fun s ↦ (PointKept.env D V T Y H).Fun s ∧ (PointKept.env D V T Y H).All R s)
    (hf.and hb) hsV
    (fun q hq ↦ hsf.1 q hq) ⟨hsf, hsR⟩
  obtain ⟨ℓ, Ss, Fs, hseq⟩ := h.exists_isSeq hsf fun L ↦ by
    obtain ⟨m, -, z, -, hm, -⟩ := hsR _ (zfNat_mem_omega L)
    exact ⟨_, hm⟩
  exact ⟨s, hsN, ℓ, Ss, Fs, hsf, hseq, all_entry hseq hsR⟩

/-- **Sequences of good steps in the submodel.** -/
theorem exists_good_seq (hS : S ∈ N) (hF : F ∈ N) (hFH : F ∈ H) (ha : a ∈ N) (hG : G ∈ N)
    (hr : Readable l e (D.poset h.sub h.T_mem h.Y_mem) S F)
    (hGt : IsTable l e (D.poset h.sub h.T_mem h.Y_mem) G) (has : a ⊆ aleph1In M)
    (haf : {z | z ∈ a}.Finite) (n : ℕ) :
    ∃ s ∈ N, ∃ (ℓ : ℕ → ℕ) (Ss Fs : ℕ → ZFSet.{u}), (PointKept.env D V T Y H).Fun s ∧
      IsSeq (D.conds V T Y) H H s ℓ Ss Fs ∧ ∀ L, Good D T Y S F a n G L (ℓ L) (Ss L) (Fs L) := by
  have hN := h.model
  have hVt {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ V := hN.model.trans hx
  have hFs (L : ℕ) (G' : ZFSet.{u}) (hG' : ZFSet.pair (zfNat L) G' ∈ F) : G' ∈ H :=
    (h.large.of_pair (h.large.trans.mem_trans hG' hFH)).2
  have hFs' (L G' : ZFSet.{u}) (hG' : ZFSet.pair L G' ∈ F) : G' ∈ H :=
    (h.large.of_pair (h.large.trans.mem_trans hG' hFH)).2
  have hGH := h.table_mem hGt (hVt hG)
  obtain ⟨s, hs, ℓ, Ss, Fs, h1, h2, h3⟩ := h.exists_seq_mem
    (Env.bdef_entry h.env hN.nonempty hS hF ha (hN.nat n) hG)
    (Env.exists_all h.env_mem (Env.definable_entry h.env_mem (hVt hS) (hVt hF) (hVt ha)
      (hVt (hN.nat n)) (hVt hG)) fun L hL ↦ by
        obtain ⟨L, rfl⟩ := mem_omega_iff.mp hL
        obtain ⟨k, S', hS', hg⟩ := hr.exists_good h.valid hGt (hVt hG) (hVt ha) has haf n L
        exact ⟨_, zfNat_mem_omega k, S', hS', _, h.large.insert (h.large.pair
          (h.large.trans.mem_trans (zfNat_mem_omega L) h.large.omega) hGH) hFH,
          (entry_iff_good h.sub h.valid hr.cond hS' has hFs' h.nats_mem).mpr hg⟩)
  exact ⟨s, hs, ℓ, Ss, Fs, h1, h2, fun L ↦ (entry_iff_good h.sub h.valid hr.cond (h2.cond L) has
    hFs' h.nats_mem).mp (h3 L)⟩

/-- **Sequences of first steps in the submodel.** -/
theorem exists_start_seq (hr : r ∈ N) (hrs : ∀ L : ℕ, ∃ p ∈ D.conds V T Y,
      ZFSet.pair (zfNat L) p ∈ r) (hru : ∀ (L : ℕ) p p', ZFSet.pair (zfNat L) p ∈ r →
        ZFSet.pair (zfNat L) p' ∈ r → p = p') (hG : G ∈ N)
    (hGt : IsTable l e (D.poset h.sub h.T_mem h.Y_mem) G) :
    ∃ s ∈ N, ∃ (ℓ : ℕ → ℕ) (Ss Fs : ℕ → ZFSet.{u}), (PointKept.env D V T Y H).Fun s ∧
      IsSeq (D.conds V T Y) H H s ℓ Ss Fs ∧ ∀ L : ℕ,
        (∀ p, ZFSet.pair (zfNat L) p ∈ r → Ss L ⊆ p) ∧
        (∀ z, z ∈ Fs L ↔ z = ZFSet.pair (zfNat L) G) ∧
          Readable l e (D.poset h.sub h.T_mem h.Y_mem) (Ss L) (Fs L) := by
  have hN := h.model
  have hVt {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ V := hN.model.trans hx
  have h0H : (∅ : ZFSet.{u}) ∈ H := h.large.trans.mem_trans ZFSet.omega_zero h.large.omega
  have hGH := h.table_mem hGt (hVt hG)
  obtain ⟨s, hs, ℓ, Ss, Fs, h1, h2, h3⟩ := h.exists_seq_mem
    (Env.bdef_start h.env hN.nonempty hr hG)
    (Env.exists_all h.env_mem (Env.definable_start h.env_mem (hVt hr) (hVt hG)) fun L hL ↦ by
      obtain ⟨L, rfl⟩ := mem_omega_iff.mp hL
      obtain ⟨p, hp, hpr⟩ := hrs L
      have hr0 : Readable l e (D.poset h.sub h.T_mem h.Y_mem) p ∅ :=
        ⟨hp, by simp, fun z hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
      obtain ⟨k, S', hS', hg⟩ := hr0.exists_good h.valid hGt (hVt hG) (empty_mem V)
        (ZFSet.empty_subset _) (by simp) 0 L
      refine ⟨_, zfNat_mem_omega k, S', hS', _, h.large.insert (h.large.pair
        (h.large.trans.mem_trans (zfNat_mem_omega L) h.large.omega) hGH) h0H,
        ⟨p, hp, hpr, fun t ht ↦ hg.step.sub ht⟩, adds_iff.mpr hg.mem,
          (decAll_iff h.sub h.valid hS').mpr hg.all⟩)
  refine ⟨s, hs, ℓ, Ss, Fs, h1, h2, fun L ↦ ?_⟩
  obtain ⟨⟨p, hp, hpr, hsub⟩, ha, hd⟩ := h3 L
  have hF (z : ZFSet.{u}) : z ∈ Fs L ↔ z = ZFSet.pair (zfNat L) G := by
    rw [adds_iff.mp ha z, or_iff_right (ZFSet.notMem_empty z)]
  refine ⟨fun p' hp' ↦ hru L p p' hpr hp' ▸ fun t ht ↦ hsub t ht, hF, h2.cond L, ?_, fun z hz ↦
    ⟨L, G, (hF z).mp hz, hGt, (decAll_iff h.sub h.valid (h2.cond L)).mp hd⟩⟩
  exact (Set.finite_singleton (ZFSet.pair (zfNat L) G)).subset fun z hz ↦ (hF z).mp hz

end Setting

end TopologyByExample.Forcing.PointKept
