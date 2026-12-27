/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.SequentialModels.FreeTransfer
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.RandomExtension.Splitting

/-!
# Relations which are splitting below an infinite set

Let `R` be a relation of being far between sets of natural numbers which splits all infinite subsets
of an infinite set `b`. An injection `j` of the natural numbers into `b` gives a splitting relation:
two sets are far if their images under `j` are far for `R`. The images of the members of a free
sequence for the new relation form a free sequence for `R`. Hence for the existence of free
sequences in the extensions by a Souslin tree it suffices to consider relations which split all
infinite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

private theorem not_finite_of_unbounded {x : ZFSet.{u}} (hx : x ⊆ ZFSet.omega)
    (h : ∀ k ∈ ZFSet.omega, ∃ n ∈ x, k ∈ n) :
    ¬ Set.Finite {n | n ∈ x} := by
  intro hf
  obtain ⟨m, hm⟩ := (hf.preimage zfNat_injective.injOn).bddAbove
  obtain ⟨n, hn, hmn⟩ := h _ (zfNat_mem_omega m)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hx hn)
  exact (zfNat_mem_iff.mp hmn).not_ge (hm hn)

private theorem unbounded_of_not_finite {x : ZFSet.{u}} (hx : x ⊆ ZFSet.omega)
    (h : ¬ Set.Finite {n | n ∈ x}) : ∀ k ∈ ZFSet.omega, ∃ n ∈ x, k ∈ n := by
  intro k hk
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
  by_contra hc
  refine h (((Set.finite_le_nat m).image zfNat.{u}).subset fun n hn ↦ ?_)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hx hn)
  exact ⟨n, not_lt.mp fun hl ↦ hc ⟨_, hn, zfNat_mem_iff.mpr hl⟩, rfl⟩

/-- The image of a set of natural numbers under `j`. -/
private noncomputable def im (j c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n ↦ ∃ k ∈ c, ZFSet.pair k n ∈ j) ZFSet.omega

private theorem im_mono {j c c' : ZFSet.{u}} (h : c ⊆ c') : im j c ⊆ im j c' := fun _ hn ↦
  let ⟨hn, k, hk, h'⟩ := ZFSet.mem_sep.mp hn
  ZFSet.mem_sep.mpr ⟨hn, k, h hk, h'⟩

private theorem im_mem {N : Set ZFSet.{u}} [TransitiveModel N] {j c : ZFSet.{u}} (hj : j ∈ N)
    (hc : c ∈ N) : im j c ∈ powersetIn N ZFSet.omega := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  exact (mem_powersetIn hω).mpr ⟨sep_mem_of_definable (by zfdef) hω, ZFSet.sep_subset⟩

/-- **It suffices to consider relations which split all infinite sets.** -/
theorem farSequencesOverTree_of_splitting (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S)
    (h : ∀ R ∈ N.carrier, R ⊆ ZFSet.prod (powersetIn N.carrier ZFSet.omega)
        (powersetIn N.carrier ZFSet.omega) →
      IsFarOn ZFSet.omega (powersetIn N.carrier ZFSet.omega) R →
      IsSplittingFarOn ZFSet.omega (powersetIn N.carrier ZFSet.omega) R →
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (b3SouslinTreePoset S hS hT) G),
        HasFreeSequenceOver N.carrier (N.extend _ hG).carrier R) :
    FarSequencesOverTree N hS hT := by
  intro R hR hF b hb hbi hsp G hG
  let P := powersetIn N.carrier ZFSet.omega
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hP : P ∈ N.carrier := powersetIn_mem hω
  obtain ⟨hbN, hbω⟩ := (mem_powersetIn hω).mp hb
  obtain ⟨j, hj, hjf, hji⟩ := hasInjectionIn_omega_of_infinite hbN hbi
  have hjmem {k n : ZFSet.{u}} (h : ZFSet.pair k n ∈ j) : k ∈ ZFSet.omega ∧ n ∈ b :=
    ZFSet.pair_mem_prod.mp (hjf.1 h)
  have hjk {k n n' : ZFSet.{u}} (h : ZFSet.pair k n ∈ j) (h' : ZFSet.pair k n' ∈ j) : n = n' :=
    (hjf.2 k (hjmem h).1).unique h h'
  have hjn {k k' n : ZFSet.{u}} (h : ZFSet.pair k n ∈ j) (h' : ZFSet.pair k' n ∈ j) : k = k' :=
    hji k (hjmem h).1 k' (hjmem h').1 n (hjmem h).2 h h'
  have him {c : ZFSet.{u}} (hc : c ∈ P) : im j c ∈ P := im_mem hj (trans hP hc)
  -- The preimage.
  let pre (A : ZFSet.{u}) := ZFSet.sep (fun k ↦ ∃ n ∈ A, ZFSet.pair k n ∈ j) ZFSet.omega
  have hpre {A : ZFSet.{u}} (hA : A ∈ P) : pre A ∈ P := by
    have := trans hP hA
    exact (mem_powersetIn hω).mpr ⟨sep_mem_of_definable (by zfdef) hω, ZFSet.sep_subset⟩
  have himpre (A : ZFSet.{u}) : im j (pre A) ⊆ A := fun n hn ↦ by
    obtain ⟨-, k, hk, h⟩ := ZFSet.mem_sep.mp hn
    obtain ⟨-, n', hn', h'⟩ := ZFSet.mem_sep.mp hk
    exact hjk h h' ▸ hn'
  let R' := ZFSet.sep (fun z ↦ ∃ A ∈ P, ∃ B ∈ P, z = ZFSet.pair A B ∧
    ∃ A' ∈ P, ∃ B' ∈ P, ZFSet.pair A' B' ∈ R ∧
      (∀ n ∈ ZFSet.omega, n ∈ A' ↔ ∃ k ∈ A, ZFSet.pair k n ∈ j) ∧
      ∀ n ∈ ZFSet.omega, n ∈ B' ↔ ∃ k ∈ B, ZFSet.pair k n ∈ j) (ZFSet.prod P P)
  have hR'N : R' ∈ N.carrier := sep_mem_of_definable (by zfdef) (prod_mem hP hP)
  have hR' {A B : ZFSet.{u}} (hA : A ∈ P) (hB : B ∈ P) :
      ZFSet.pair A B ∈ R' ↔ ZFSet.pair (im j A) (im j B) ∈ R := by
    have key {A A' : ZFSet.{u}} (hA' : A' ∈ P)
        (h : ∀ n ∈ ZFSet.omega, n ∈ A' ↔ ∃ k ∈ A, ZFSet.pair k n ∈ j) : A' = im j A := by
      ext n
      rw [im, ZFSet.mem_sep]
      exact ⟨fun hn ↦ have hω := ((mem_powersetIn hω).mp hA').2 hn; ⟨hω, (h n hω).mp hn⟩,
        fun hn ↦ (h n hn.1).mpr hn.2⟩
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, A₁, hA₁, B₁, hB₁, he, A', hA', B', hB', hR, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact key hA' h1 ▸ key hB' h2 ▸ hR
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hA, hB⟩, A, hA, B, hB, rfl, _, him hA, _, him hB, h,
        fun n hn ↦ ZFSet.mem_sep.trans (and_iff_right hn),
        fun n hn ↦ ZFSet.mem_sep.trans (and_iff_right hn)⟩
  have hinf {c : ZFSet.{u}} (hc : c ⊆ ZFSet.omega) (h : ∀ k ∈ ZFSet.omega, ∃ n ∈ c, k ∈ n) :
      ∀ k ∈ ZFSet.omega, ∃ n ∈ im j c, k ∈ n := by
    refine unbounded_of_not_finite ZFSet.sep_subset fun hf ↦ not_finite_of_unbounded hc h ?_
    refine CohenSymmetry.finite_relation hf (fun n k ↦ ZFSet.pair k n ∈ j)
      (fun n _ k k' h h' ↦ hjn h h') fun k hk ↦ ?_
    obtain ⟨n, hn, -⟩ := hjf.2 k (hc hk)
    exact ⟨n, ZFSet.mem_sep.mpr ⟨hbω (hjmem hn).2, k, hk, hn⟩, hn⟩
  obtain ⟨h1, h2, h3, h4, h5⟩ := hF
  have hdown {A A' B B' : ZFSet.{u}} (hA : A ∈ P) (hA' : A' ∈ P) (hB : B ∈ P) (hB' : B' ∈ P)
      (hAA : A ⊆ A') (hBB : B ⊆ B') (h : ZFSet.pair A' B' ∈ R) : ZFSet.pair A B ∈ R :=
    h1 B hB A hA (h3 B hB B' hB' A hA hBB (h1 A hA B' hB' (h3 A hA A' hA' B' hB' hAA h)))
  have hfar : IsFarOn ZFSet.omega P R' := by
    refine ⟨fun A hA B hB h ↦ (hR' hB hA).mpr (h1 _ (him hA) _ (him hB) ((hR' hA hB).mp h)),
      fun A hA B hB h n hn hn' ↦ ?_, fun A hA A' hA' B hB hAA h ↦ (hR' hA hB).mpr
        (h3 _ (him hA) _ (him hA') _ (him hB) (im_mono hAA) ((hR' hA' hB).mp h)),
      fun A hA A' hA' B hB C hC he h h' ↦ (hR' hC hB).mpr (h4 _ (him hA) _ (him hA') _ (him hB) _
        (him hC) ?_ ((hR' hA hB).mp h) ((hR' hA' hB).mp h')), fun A hA B hB h ↦ ?_⟩
    · obtain ⟨m, hm, -⟩ := hjf.2 n (((mem_powersetIn hω).mp hA).2 hn)
      have hmω := hbω (hjmem hm).2
      exact h2 _ (him hA) _ (him hB) ((hR' hA hB).mp h) m (ZFSet.mem_sep.mpr ⟨hmω, n, hn, hm⟩)
        (ZFSet.mem_sep.mpr ⟨hmω, n, hn', hm⟩)
    · subst he
      ext n
      simp only [im, ZFSet.mem_union, ZFSet.mem_sep, or_and_right, exists_or, and_or_left]
    · obtain ⟨C, hC, hAC, D, hD, hDC, hDB⟩ := h5 _ (him hA) _ (him hB) ((hR' hA hB).mp h)
      refine ⟨pre C, hpre hC, (hR' hA (hpre hC)).mpr (hdown (him hA) (him hA) (him (hpre hC)) hC
        (fun _ h ↦ h) (himpre C) hAC), pre D, hpre hD, fun n hn ↦ ?_, (hR' (hpre hD) hB).mpr
        (hdown (him (hpre hD)) hD (him hB) (him hB) (himpre D) (fun _ h ↦ h) hDB)⟩
      obtain ⟨m, hm, -⟩ := hjf.2 n hn
      have hmω := hbω (hjmem hm).2
      have hpm {E : ZFSet.{u}} : n ∈ pre E ↔ m ∈ E := by
        rw [ZFSet.mem_sep]
        exact ⟨fun ⟨_, m', hm', h⟩ ↦ hjk h hm ▸ hm', fun h ↦ ⟨hn, m, h, hm⟩⟩
      rw [hpm, hpm]
      exact hDC m hmω
  have hsplit : IsSplittingFarOn ZFSet.omega P R' := by
    intro c hc hcu
    have hcω := ((mem_powersetIn hω).mp hc).2
    have hcb : im j c ⊆ b := fun n hn ↦
      let ⟨_, _, _, h⟩ := ZFSet.mem_sep.mp hn; (hjmem h).2
    obtain ⟨A, hA, B, hB, hAB, hcA, hcB⟩ := hsp _ (him hc) hcb ⟨ZFSet.sep_subset, hinf hcω hcu⟩
    have hpull {A : ZFSet.{u}} (h : ∀ k ∈ ZFSet.omega, ∃ n ∈ im j c, k ∈ n ∧ n ∈ A) :
        ∀ k ∈ ZFSet.omega, ∃ n ∈ c, k ∈ n ∧ n ∈ pre A := by
      have hu : ∀ k ∈ ZFSet.omega, ∃ n ∈ im j c ∩ A, k ∈ n := fun k hk ↦
        let ⟨n, hn, hkn, hnA⟩ := h k hk; ⟨n, ZFSet.mem_inter.mpr ⟨hn, hnA⟩, hkn⟩
      have hu' : ∀ k ∈ ZFSet.omega, ∃ n ∈ c ∩ pre A, k ∈ n := by
        refine unbounded_of_not_finite (fun _ h ↦ hcω (ZFSet.mem_inter.mp h).1) fun hf ↦
          not_finite_of_unbounded
            (fun _ h ↦ ZFSet.sep_subset (ZFSet.mem_inter.mp h).1) hu ?_
        refine CohenSymmetry.finite_relation hf (fun k n ↦ ZFSet.pair k n ∈ j)
          (fun n _ k k' h h' ↦ hjk h h') fun n hn ↦ ?_
        obtain ⟨hn, hnA⟩ := ZFSet.mem_inter.mp hn
        obtain ⟨-, k, hk, hkn⟩ := ZFSet.mem_sep.mp hn
        exact ⟨k, ZFSet.mem_inter.mpr ⟨hk, ZFSet.mem_sep.mpr ⟨hcω hk, n, hnA, hkn⟩⟩, hkn⟩
      intro k hk
      obtain ⟨n, hn, hkn⟩ := hu' k hk
      exact ⟨n, (ZFSet.mem_inter.mp hn).1, hkn, (ZFSet.mem_inter.mp hn).2⟩
    exact ⟨pre A, hpre hA, pre B, hpre hB, (hR' (hpre hA) (hpre hB)).mpr
      (hdown (him (hpre hA)) hA (him (hpre hB)) hB (himpre A) (himpre B) hAB), hpull hcA, hpull hcB⟩
  -- The images of a free sequence.
  obtain ⟨A, hA, B, hB, hAf, hBf, hAB, hfree⟩ := h R' hR'N ZFSet.sep_subset hfar hsplit G hG
  let L := (N.extend _ hG).carrier
  have hNL : N.carrier ⊆ L := subset_genericExtension _ hG.one_mem
  have hPL : P ∈ L := hNL hP
  have h1L : aleph1In N.carrier ∈ L := hNL aleph1In_mem
  have hjL := hNL hj
  have hωL := hNL hω
  let tr (A : ZFSet.{u}) := ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In N.carrier, ∃ a' ∈ P,
    z = ZFSet.pair ξ a' ∧ ∃ a ∈ P, ZFSet.pair ξ a ∈ A ∧
      ∀ n ∈ ZFSet.omega, n ∈ a' ↔ ∃ k ∈ a, ZFSet.pair k n ∈ j) (ZFSet.prod (aleph1In N.carrier) P)
  have htrL {A : ZFSet.{u}} (hA : A ∈ L) : tr A ∈ L :=
    sep_mem_of_definable (by zfdef) (prod_mem h1L hPL)
  have htr {A ξ a' : ZFSet.{u}} (hAf : ZFSet.IsFunc (aleph1In N.carrier) P A) :
      ZFSet.pair ξ a' ∈ tr A ↔ ∃ a ∈ P, ZFSet.pair ξ a ∈ A ∧ a' = im j a := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨hp, ξ', -, a₁, -, he, a, ha, hξa, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨a, ha, hξa, ZFSet.ext fun n ↦ ?_⟩
      have hω' := ((mem_powersetIn hω).mp (ZFSet.pair_mem_prod.mp hp).2).2
      rw [im, ZFSet.mem_sep]
      exact ⟨fun hn ↦ ⟨hω' hn, (h n (hω' hn)).mp hn⟩, fun hn ↦ (h n hn.1).mpr hn.2⟩
    · rintro ⟨a, ha, hξa, rfl⟩
      have hξ := (ZFSet.pair_mem_prod.mp (hAf.1 hξa)).1
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, him ha⟩, ξ, hξ, _, him ha, rfl, a, ha, hξa,
        fun n hn ↦ ZFSet.mem_sep.trans (and_iff_right hn)⟩
  have htrf {A : ZFSet.{u}} (hAf : ZFSet.IsFunc (aleph1In N.carrier) P A) :
      ZFSet.IsFunc (aleph1In N.carrier) P (tr A) := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ ↦ ?_⟩
    obtain ⟨a, ha, hu⟩ := hAf.2 ξ hξ
    refine ⟨im j a, (htr hAf).mpr ⟨a, (ZFSet.pair_mem_prod.mp (hAf.1 ha)).2, ha, rfl⟩,
      fun a' ha' ↦ ?_⟩
    obtain ⟨a₁, -, ha₁, rfl⟩ := (htr hAf).mp ha'
    rw [hu a₁ ha₁]
  refine ⟨tr A, htrL hA, tr B, htrL hB, htrf hAf, htrf hBf, fun ξ hξ a ha b hb h h' ↦ ?_,
    fun η hη s hs t ht hs' ht' hsη htη ↦ ?_⟩
  · obtain ⟨a₀, ha₀, hξa, rfl⟩ := (htr hAf).mp h
    obtain ⟨b₀, hb₀, hξb, rfl⟩ := (htr hBf).mp h'
    exact (hR' ha₀ hb₀).mp (hAB ξ hξ a₀ ha₀ b₀ hb₀ hξa hξb)
  · obtain ⟨n, hn, hB', hA'⟩ := hfree η hη s hs t ht hs' ht' hsη htη
    obtain ⟨m, hm, -⟩ := hjf.2 n hn
    have hmω := hbω (hjmem hm).2
    refine ⟨m, hmω, fun ξ hξ ↦ ?_, fun ξ hξ ↦ ?_⟩
    · obtain ⟨b, hb, hξb, hnb⟩ := hB' ξ hξ
      exact ⟨_, him hb, (htr hBf).mpr ⟨b, hb, hξb, rfl⟩, ZFSet.mem_sep.mpr ⟨hmω, n, hnb, hm⟩⟩
    · obtain ⟨a, ha, hξa, hna⟩ := hA' ξ hξ
      exact ⟨_, him ha, (htr hAf).mpr ⟨a, ha, hξa, rfl⟩, ZFSet.mem_sep.mpr ⟨hmω, n, hna, hm⟩⟩

end TopologyByExample.Forcing
