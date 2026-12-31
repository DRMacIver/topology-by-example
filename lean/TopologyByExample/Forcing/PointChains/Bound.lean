/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Tests
import TopologyByExample.Forcing.NoNewReals.Chain

/-!
# A lower bound from eventual row commitments

The sequence of conditions need not itself be an element of the model.
Its range is sufficient. A row is committed at stage `n` if every new
point from then on is near that row. This description also works when
the sequence is obtained by interpreting names in different extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PPointLimit
open FarRelationRows (fst snd fst_pair snd_pair fst_mem snd_mem definable_fst definable_snd)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ J ξ t s b W A K θ y p q D m k O a : ZFSet.{u}}
variable {Q : ℕ → ZFSet.{u}}

/-- All additions from `n` onwards are near `A`. -/
@[expose] def Future (V : Set ZFSet.{u}) [TransitiveModel V] (ξ : ZFSet.{u})
    (Q : ℕ → ZFSet.{u}) (n : ℕ) (A : ZFSet.{u}) : Prop :=
  ∀ j ≥ n, Within V ξ A (Q j) (Q (j + 1))

theorem Future.later {m' : ℕ} (h : Future V ξ Q m' A) {n : ℕ} (hn : m' ≤ n) :
    Future V ξ Q n A := fun _ hj ↦ h _ (hn.trans hj)

theorem Future.mono {n : ℕ} {B} (h : Future V ξ Q n A) (hs : A ⊆ B) :
    Future V ξ Q n B := fun _ hj ↦ (h _ hj).mono hs

theorem Future.within {n j : ℕ} (h : Future V ξ Q n A) (hj : n ≤ j) :
    Within V ξ A (Q n) (Q j) := by
  induction j, hj using Nat.le_induction with
  | base => exact fun _ _ h h' ↦ (h' h).elim
  | succ j hj ih => exact ih.trans (h j hj)

private theorem definable_restriction (hX : X ∈ V) (ha : a ∈ V) : Definable2 V
    fun w O ↦ O = restr V X (snd w) (sup (fst w)) a := by
  have hf := definable_fits hX
  have h : Definable2 V fun w O ↦ (∀ b ∈ O, b ∈ snd w ∧ Fits V X (sup (fst w)) a b) ∧
      ∀ b ∈ snd w, Fits V X (sup (fst w)) a b → b ∈ O := by
    zfdef [hf, definable_sup, definable_fst, definable_snd] <;>
      first | exact fun _ ↦ sup_mem | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun b ↦ ?_, fun he ↦ ?_⟩
  · exact ⟨fun h ↦ mem_restr.mpr (h1 b h), fun h ↦ h2 b (mem_restr.mp h).1 (mem_restr.mp h).2⟩
  · change ρ 1 = _ at he
    rw [he]
    exact ⟨fun b hb ↦ mem_restr.mp hb, fun b h1 h2 ↦ mem_restr.mpr ⟨h1, h2⟩⟩

variable (S : Single V X τ φ J ξ) (hK : Model V θ K)

include S hK

/-- **The lower bound.** Every row is eventually committed. For every
promise a committed row witnesses that the promise is kept. -/
theorem bound {R : ZFSet.{u}} (hR : R ∈ V) (he : ∀ z, z ∈ R ↔ ∃ n, z = Q n)
    (hy : y ∈ pts V X τ) (ht : Picks y ξ t) (hc : ∀ n, Q n ∈ S.poset.P)
    (hk : ∀ n, Q n ∈ K) (hl : ∀ n, S.poset.Le (Q (n + 1)) (Q n))
    (hf : ∀ k ∈ ZFSet.omega, ∃ n, Future V ξ Q n (row t k))
    (hp : ∀ n, ∀ O ∈ pro (Q n), ∃ m ≥ n, ∃ k ∈ ZFSet.omega,
      Keeps V X J ξ (Q n) O (Q m) (row t k) ∧ Future V ξ Q m (row t k)) :
    ∃ q ∈ S.poset.P, (∀ n, S.poset.Le q (Q n)) ∧
      ∀ A, Future V ξ Q 0 A → Within V ξ A (Q 0) q := by
  have hX := S.fams.index_mem
  have hτ := S.fams.points_mem
  have hKc := hK.elem.2.1
  have hKV := hK.elem.1
  have hpr := proms_mem hX S.ideal.mem
  have hξK := S.index_mem hK (pars_model hK (hc 0) (hk 0)).1
  have hsup (n) := (mem_ctbl hτ).mp (mem_conds (hc n)).1
  have hpro (n) := (mem_ctbl hpr).mp (mem_conds (hc n)).2.1
  let a := ZFSet.sep (fun w ↦ ∃ x ∈ R, w ∈ sup x) τ
  have ha : a ∈ V := sep_mem_of_definable (by
    zfdef [definable_sup]
    exact fun _ ↦ sup_mem) hτ
  have ham {w} : w ∈ a ↔ ∃ n, w ∈ sup (Q n) := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, h⟩
      obtain ⟨n, rfl⟩ := (he x).mp hx
      exact ⟨n, h⟩
    · rintro ⟨n, h⟩
      exact ⟨(hsup n).2.1 h, _, (he _).mpr ⟨n, rfl⟩, h⟩
  have haK : a ⊆ K := fun w hw ↦ by
    obtain ⟨n, h⟩ := ham.mp hw
    exact hK.countable_subset (pars_model hK (hc n) (hk n)).2.1 (hsup n).2.2 h
  let G (n : ℕ) := ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega,
    z = ZFSet.pair ξ k ∧ Future V ξ Q n (row t k)) (ZFSet.prod X ZFSet.omega)
  have hg {n : ℕ} {k} (hk : k ∈ ZFSet.omega) :
      ZFSet.pair ξ k ∈ G n ↔ Future V ξ Q n (row t k) := by
    constructor
    · intro h
      obtain ⟨-, _, _, h', h⟩ := ZFSet.mem_sep.mp h
      rwa [← (ZFSet.pair_inj.mp h').2] at h
    · exact fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨S.mem, hk⟩, k, hk, rfl, h⟩
  have C : Chain V X τ φ J K y a Q G := by
    refine ⟨hc, fun n ↦ (S.le_iff.mp (hl n)).2.2, ?_, ?_, ?_, ?_,
      fun n _ h ↦ ham.mpr ⟨n, h⟩, fun _ _ _ h ↦ ham.mp h, ?_⟩
    · intro n η hη u hu h1 h2 k hk hkg
      obtain rfl := S.eq hη
      obtain ⟨m, hm, h⟩ := (hg hk).mp hkg n le_rfl u hu h1 h2
      exact ⟨m, hm, fun j hj h' ↦ (ht.row_iff hk hj).mpr (ZFSet.mem_sep.mp (h j hj h')).2⟩
    · intro n z hz
      obtain ⟨hz, k, hk, rfl, h⟩ := ZFSet.mem_sep.mp hz
      exact ZFSet.mem_sep.mpr ⟨hz, k, hk, rfl, h.later n.le_succ⟩
    · intro η hη _ k hk
      obtain rfl := S.eq hη
      exact (hf k hk).imp fun _ ↦ (hg hk).mpr
    · intro n O hO
      obtain ⟨m, hm, k, hk, hkeep, h⟩ := hp n O hO
      refine ⟨m, hm, fun ⟨W, hW, hbad⟩ ↦ ?_⟩
      obtain ⟨b, hb, hw, hfit, hin⟩ := hkeep W hW
      refine hw (hbad b hb hfit fun η hη A hA hA' ↦ ?_)
      obtain rfl := S.eq hη
      exact ⟨k, hk, (hg hk).mpr h, fun j hj hj' ↦
        hin A hA hA' (ZFSet.mem_sep.mpr ⟨hj, (ht.row_iff hk hj).mp hj'⟩)⟩
    · exact fun _ _ _ _ _ η hη _ _ _ ↦ ZFSet.mem_inter.mpr ⟨hη, (S.eq hη).symm ▸ hξK⟩
  have hsmall : Small V X τ φ a := fun η hη ↦
    C.small S.fams hy ZFSet.sep_subset hη ((S.eq hη).symm ▸ hξK)
  have hA := prod_mem hKV hKV
  have hr := definable_restriction hX ha
  obtain ⟨Z, hZ, hZc, hZm⟩ := NoNewReals.exists_countable_image hr hA
    (isCountableIn_prod hKV hKV hKc hKc) fun u hu ↦
      ⟨_, ⟨restr_mem hX (snd_mem (trans hA hu)) (sup_mem (fst_mem (trans hA hu))) ha, rfl⟩,
        fun _ h ↦ h.2⟩
  let Φ := Z ∩ proms V X J
  have hΦ : Φ ∈ V := inter_mem hZ hpr
  have hq : cond V X τ φ J a Φ ∈ conds V X τ φ J := mk_mem.mpr ⟨(mem_ctbl hτ).mpr ⟨ha,
    ZFSet.sep_subset, isCountableIn_of_subset ha hKV haK hKc⟩, (mem_ctbl hpr).mpr ⟨hΦ,
      fun _ h ↦ (ZFSet.mem_inter.mp h).2, isCountableIn_of_subset hΦ hZ
        (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hZc⟩, hsmall⟩
  refine ⟨_, hq, fun n ↦ S.le_iff.mpr ⟨hq, hc n, ?_⟩, fun A hA u hu h h' ↦ ?_⟩
  · refine ⟨by rw [sup_mk]; exact C.sub n, fun O hO ↦ ?_⟩
    rw [sup_mk, pro_mk]
    have hOK := hK.countable_subset (pars_model hK (hc n) (hk n)).2.2.1 (hpro n).2.2 hO
    have hOf := (mem_proms.mp ((hpro n).2.1 hO)).1
    have hm := restr_mem hX (trans (fms_mem hX) hOf) (hsup n).1 ha
    exact ZFSet.mem_inter.mpr ⟨(hZm _).mpr ⟨hm, _, ZFSet.pair_mem_prod.mpr ⟨hk n, hOK⟩,
      by rw [fst_pair, snd_pair]⟩, mem_proms.mpr ⟨fms_subset hX hOf hm restr_subset,
        C.promise (n := n) hO⟩⟩
  · rw [sup_mk] at h
    obtain ⟨n, hn⟩ := ham.mp h
    exact hA.within (Nat.zero_le n) u hu hn h'

end TopologyByExample.Forcing.PointProduct.Single
