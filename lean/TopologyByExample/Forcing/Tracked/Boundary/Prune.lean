/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary.Stems
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Definability.Choice

/-!
# Reaching outside an exception at a fixed stem

If infinitely many immediate successors of a stem have an accessible
clopen outside the exception in a prescribed neighbourhood, a single such
clopen is accessible at infinitely many of them. A promise blocking that
clopen at the parent then excludes all those successors. The stem forcing
criterion gives a pruning avoiding every stem with such a clopen, contrary
to density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel SubOstaszewski Hechler IndependentSplitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A : Boundary.{u}} {Q : ForcingPoset V}
  {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
  {F e D p q t b U J : ZFSet.{u}}

/-- At this stem a test inside the neighbourhood and outside the exception is accessible. -/
def GoodStem (A : Boundary.{u}) (Q : ForcingPoset V) (F e D q U J t : ZFSet.{u}) : Prop :=
  ∃ b ∈ A.T.B, Outside b U J ∧ Possible Q F e D q t b

variable (hC : IsStemCopy V L F Q.le Q.P e) (hT : A.T.Internal V)
  (hcl : A.Cluster V) (hD : IsFamily Q A.T.B D) (hq : q ∈ Q.P)
  (ho : A.Offers Q p D q) (hU : U ∈ A.T.B) (hJ : A.J ∈ V) (hj : J ∈ A.J)

include hC hT hcl hD hq ho hU hj

private theorem children {K : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hK : K ∈ V)
    (hk : Often (· ∈ K)) (hg : ∀ k ∈ K, A.GoodStem Q F e D q U J (snoc t k)) :
    ∃ b ∈ A.T.B, Outside b U J ∧ ∀ i ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
      i ∈ k ∧ k ∈ K ∧ Possible Q F e D q (snoc t k) b := by
  have hB := hT.b_mem
  have hw := omega_mem (M := V)
  have hFS : natSeqs.{u} ∈ V := natSeqs_mem
  have htV := trans hFS ht
  have hqV := trans Q.P_mem hq
  obtain ⟨f, hf, hff, hr⟩ := exists_selector_of_definable hw (powersetIn_mem hB)
    (P := fun i E ↦ ∃ k ∈ K, i ∈ k ∧ k ∈ ZFSet.omega ∧ ∃ v ∈ natSeqs.{u}, v = snoc t k ∧
      ∀ b ∈ A.T.B, b ∈ E ↔ Possible Q F e D q v b)
    (by zfdef [definable_snoc, def_possible hC hD.mem hqV]) fun i hi ↦ by
      obtain ⟨k, hkw, hik, hkK⟩ := hk i hi
      have hv := snoc_mem_finSeqs ht hkw
      exact ⟨_, (mem_powersetIn hB).mpr ⟨kernel_mem hC hT hD.mem hqV (trans hFS hv),
        ZFSet.sep_subset⟩, k, hkK, hik, hkw, _, hv, rfl, fun b hb ↦
        mem_kernel.trans (and_iff_right hb)⟩
  obtain ⟨b, hb, hb', h⟩ := hcl U hU J hj f hf hff fun i hi ↦ by
    obtain ⟨k, hkK, -, -, _, hv, rfl, he⟩ := hr i hi
    have hs := ((mem_powersetIn hB).mp (apply_mem_codomain hff hi)).2
    have heq : apply f i = A.kernel Q F e D q (snoc t k) := by
      ext b
      exact ⟨fun h ↦ mem_kernel.mpr ⟨hs h, (he b (hs h)).mp h⟩, fun h ↦
        (he b (mem_kernel.mp h).1).mpr (mem_kernel.mp h).2⟩
    rw [heq]
    obtain ⟨b, hb, hb', h⟩ := hg k hkK
    exact ⟨hit_kernel hC hB hv ho, b, mem_kernel.mpr ⟨hb, h⟩, outside_iff.mp hb'⟩
  refine ⟨b, hb, outside_iff.mpr hb', fun i hi ↦ ?_⟩
  obtain ⟨m, hm, him, hbm⟩ := h i hi
  obtain ⟨k, hkK, hmk, hkw, _, -, rfl, he⟩ := hr m hm
  exact ⟨k, hkw, (isOrdinal_omega.mem hkw).isTransitive.mem_trans him hmk, hkK,
    (he b hb).mp hbm⟩

private theorem excludes (ht : t ∈ natSeqs.{u}) (hn : ¬ A.GoodStem Q F e D q U J t)
    (K : ZFSet.{u}) (hK : K ∈ V) (_hs : K ⊆ ZFSet.omega) (hk : Often (· ∈ K))
    (hg : ∀ k ∈ K, A.GoodStem Q F e D q U J (snoc t k)) :
    ∃ K' ∈ V, K' ⊆ K ∧ Often (· ∈ K') ∧ ∃ φ ∈ F, ∀ k ∈ K', ¬ L (snoc t k) φ t φ := by
  have hFS : natSeqs.{u} ∈ V := natSeqs_mem
  have htV := trans hFS ht
  have hqV := trans Q.P_mem hq
  obtain ⟨b, hb, hb', h⟩ := children hC hT hcl hD hq ho hU hj ht hK hk hg
  have hn : ¬ Possible Q F e D q t b := fun h ↦ hn ⟨b, hb, hb', h⟩
  unfold Possible at hn
  push Not at hn
  obtain ⟨φ, hφ, r, hr, htr, hr'⟩ := hn
  have hbV := trans hT.b_mem hb
  refine ⟨ZFSet.sep (fun k ↦ ∃ v ∈ natSeqs.{u}, v = snoc t k ∧ Possible Q F e D q v b) K,
    sep_mem_of_definable (by zfdef [definable_snoc, def_possible hC hD.mem hqV]) hK,
    ZFSet.sep_subset, fun i hi ↦ ?_, φ, hφ, fun k hk hle ↦ ?_⟩
  · obtain ⟨k, hkw, hik, hkK, h⟩ := h i hi
    exact ⟨k, hkw, hik, ZFSet.mem_sep.mpr ⟨hkK, _, snoc_mem_finSeqs ht hkw, rfl, h⟩⟩
  obtain ⟨-, _, hv, rfl, hpos⟩ := ZFSet.mem_sep.mp hk
  obtain ⟨s, hs, he⟩ := hC.surj _ hv φ hφ
  have hsr : Q.Le s r := (hC.le_iff s hs r hr _ hv t ht φ hφ φ hφ he htr).mpr hle
  obtain ⟨u, hu, hus, huq, hub⟩ := hpos φ hφ s hs he
  exact hr' u hu (hus.trans hsr) huq hub

omit hU hj in
include hJ in
/-- A stem occurring below the condition already has accessible hits outside
all exceptions in every neighbourhood of the point. -/
theorem reaches_kernel {r ψ : ZFSet.{u}} (ht : t ∈ natSeqs.{u})
    (hψ : ψ ∈ F) (hr : r ∈ Q.P) (hrq : Q.Le r q) (htr : ZFSet.pair r (ZFSet.pair t ψ) ∈ e) :
    A.Reaches p (A.kernel Q F e D q t) := by
  intro U hU hpU J hj
  have hB := hT.b_mem
  have hUV := trans hB hU
  have hjV := trans hJ hj
  have hqV := trans Q.P_mem hq
  have hg : Definable1 V (A.GoodStem Q F e D q U J) := by
    unfold GoodStem Outside
    zfdef [def_possible hC hD.mem hqV]
  suffices A.GoodStem Q F e D q U J t by
    obtain ⟨b, hb, h, h'⟩ := this
    exact ⟨b, mem_kernel.mpr ⟨hb, h'⟩, outside_iff.mp h⟩
  by_contra hn
  obtain ⟨φ, hφ, hbad⟩ := hC.exclude _ hg
    (fun _ hu ↦ excludes hC hT hcl hD hq ho hU hj hu) t ht hn
  obtain ⟨s, hs, hts⟩ := hC.surj t ht φ hφ
  obtain ⟨-, -, u, hu, -, hus, hur⟩ := same_stem hC ht hφ hψ hs hr hts htr
  have huq := hur.trans hrq
  obtain ⟨v, hv, hvu, b, hb, h, hvb⟩ := (ho u hu huq).2 U hU hpU J hj
  obtain ⟨a, ha, χ, hχ, hav⟩ := hC.total v hv
  exact hbad a ha χ hχ ((hC.le_iff v hv s hs a ha t ht χ hχ φ hφ hav hts).mp (hvu.trans hus))
    ⟨b, hb, h, possible_of_decision hC ha hχ hv hav (hvu.trans huq) hD hvb⟩

end TopologyByExample.Forcing.Tracked.Boundary
