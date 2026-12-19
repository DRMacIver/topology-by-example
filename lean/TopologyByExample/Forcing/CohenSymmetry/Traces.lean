/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Density

/-!
# Cofinal traces of a matrix of Cohen names

For a condition in the generic filter, keep the entries admitting a compatible
witness with the correct generic values on the root. This set is internal to
the extension. It contains the corresponding column of cofinally many rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  {C D F J R S i p q c n H : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Witness q agrees with the filter H at every bit in the root. -/
def Correct (R H q : ZFSet.{u}) : Prop :=
  ∀ x ∈ R, ∀ m ∈ ZFSet.omega, ∀ b ∈ zfNat 2, Bit q x m b → ∃ s ∈ H, Bit s x m b

/-- A trace contains the integers whose witnesses can be combined with p
and have the prescribed values at the root. -/
def traceSet (P D F R H i c p : ZFSet.{u}) :=
  ZFSet.sep (fun n ↦ ∃ d ∈ D, d = ZFSet.pair c n ∧ ∃ q ∈ P,
    Hit F i d q ∧ (∃ r ∈ P, p ⊆ r ∧ q ⊆ r) ∧ Correct R H q) ZFSet.omega

/-- The trace is definable in any model containing the data, in particular
the extension containing its generic filter. -/
theorem trace_mem {P : ZFSet.{u}} (hP : P ∈ N) (hd : D ∈ N) (hf : F ∈ N)
    (hr : R ∈ N) (hh : H ∈ N) (hi : i ∈ N) (hc : c ∈ N) (hp : p ∈ N) :
    traceSet P D F R H i c p ∈ N := by
  have ht := trans (M := N)
  have hn := nonempty (M := N)
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have corr : Definable1 N (Correct R H) :=
    DefinablePred.ball_const ht hr (DefinablePred.ball_const ht hw
      (DefinablePred.ball_const ht (ht hw (zfNat_mem_omega 2))
        ((bit_def 3 2 1 0).imp (DefinablePred.bex_const ht hh (bit_def 0 3 2 1)))))
  have compatible : Definable1 N (fun q ↦ ∃ r ∈ P, p ⊆ r ∧ q ⊆ r) :=
    DefinablePred.bex_const ht hP (((Delta0Pred.subset ht hn 0 1).spec hp).toDefinable.and
      (Delta0Pred.subset ht hn 1 0).toDefinable)
  apply sep_mem_of_definable _ hw
  exact DefinablePred.bex_const ht hd
    (((Delta0Pred.isPair ht hn 0 2 1).spec hc).toDefinable.and
      (DefinablePred.bex_const ht hP
        ((((hit_def hf).spec hi).reindex (fun | 0 => 1 | _ => 0)).and (compatible.and corr))))

/-- A column indexed by c from row i in the generic interpretation of F. -/
def Entry (F : ZFSet.{u}) (G : Set ZFSet.{u}) (i c n : ZFSet.{u}) : Prop :=
  ∃ a ∈ G, Hit F i (ZFSet.pair c n) a

namespace Twins

variable (h : Twins M (ZFSet.prod C ZFSet.omega) F J R S)
include h

/-- The trace of every chosen row covers cofinally many actual entries. -/
theorem trace_cofinal (hG : IsGeneric (Add M) G) (hi : i ∈ J) (hc : c ∈ C)
    (hp : p ∈ G) {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M) :
    ∃ j ∈ aleph2In M, γ ∈ j ∧ ∀ n ∈ ZFSet.omega, Entry F G j c n →
      n ∈ traceSet (Add M).P (ZFSet.prod C ZFSet.omega) F R (genericSet (Add M) G) i c p := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨j, hj, hγj, s, hs, hcp⟩ := h.repeat_bits hG hi hp hγ
  refine ⟨j, h.large.sub hj, hγj, ?_⟩
  rintro n hn ⟨a, ha, hhit⟩
  have hd := ZFSet.pair_mem_prod.mpr ⟨hc, hn⟩
  obtain ⟨q, hq, ht⟩ := h.transfer j hj i hi _ hd a hhit
  have hqp := h.condition _ hi _ hd _ hq
  have hback : Copies (fun y x ↦ Link S j i x y) p s := by
    rintro y x ⟨k, hk', hx, hy⟩
    exact hcp y x ⟨k, hk', hy, hx⟩
  obtain ⟨r, hr, hrp, hrq⟩ :=
    ht.compat hk hqp (hG.subset hp) hback (hG.toIsFilter.compat hs ha)
  refine ZFSet.mem_sep.mpr ⟨hn, _, hd, rfl, q, hqp, hq, ⟨r, hr,
    ((cohenPoset_le_iff hk).mp hrp).2.2, ((cohenPoset_le_iff hk).mp hrq).2.2⟩,
    fun x hx m _ b _ hb ↦ ?_⟩
  obtain ⟨y, hy, hyb⟩ := ht x m b hb
  have he := (h.transport _ hj _ hi).left hy (h.fixed _ hj _ hi _ hx)
  exact ⟨a, (mem_genericSet hG.subset).mpr ha, he ▸ hyb⟩

/-- Correct witnesses on different rows agree at every common coordinate. -/
theorem correct_compat (hG : IsGeneric (Add M) G)
    {j a b d e : ZFSet.{u}} (hi : i ∈ J) (hj : j ∈ J) (hne : i ≠ j)
    (hd : d ∈ ZFSet.prod C ZFSet.omega) (he : e ∈ ZFSet.prod C ZFSet.omega)
    (ha : Hit F i d a) (hb : Hit F j e b)
    (hca : Correct R (genericSet (Add M) G) a)
    (hcb : Correct R (genericSet (Add M) G) b) : (Add M).Compat a b := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  have hap := h.condition _ hi _ hd _ ha
  have hbp := h.condition _ hj _ he _ hb
  apply compatible_of_bits hk hap hbp
  intro x m u v hu hv
  have hx : x ∈ R := by
    rw [← h.delta _ hi _ hj hne]
    exact ZFSet.mem_inter.mpr ⟨ha.on_support hd hu, hb.on_support he hv⟩
  have h1 := bit_bounds hk hap hu
  have h2 := bit_bounds hk hbp hv
  obtain ⟨p, hp, hpu⟩ := hca x hx m h1.1.2 u h1.2 hu
  obtain ⟨q, hq, hqv⟩ := hcb x hx m h2.1.2 v h2.2 hv
  exact compatible_bits hk (hG.toIsFilter.compat ((mem_genericSet hG.subset).mp hp)
    ((mem_genericSet hG.subset).mp hq)) hpu hqv

end Twins

end TopologyByExample.Forcing.CohenSymmetry
