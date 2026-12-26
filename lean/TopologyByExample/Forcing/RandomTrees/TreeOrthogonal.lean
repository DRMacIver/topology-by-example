/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.TreeIdeal
public import TopologyByExample.Forcing.RandomSouslin.Cross
import TopologyByExample.Forcing.CreatureQSet.Thin
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.HechlerIteration.Poset

/-!
# The ideal of a forced Souslin relation has no uncountable orthogonal set

Let a ccc poset be represented by sets of positive measure, and let the condition `p₀` force a
relation on `ω₁` to be a transitive Souslin relation. Each uncountable set `S` in the model has an
infinite subset in the ideal of the relation.

Otherwise for each countable ordinal `δ` there are finitely many points such that all but finitely
many members of `S` below `δ` are related to one of them with probability bounded below. For
otherwise members of `S` which are related to the first `n` of countably many points with
probability below `2⁻ⁿ`, one for each `n`, would form an infinite set in the ideal. The number of
points and the bound can be chosen independently of `δ`. A uniform ultrafilter on `ω₁` then gives
an unbounded subset `J` of `S` and points `g δ` such that for each `s ∈ J`, for almost all `δ`, the
relation of `s` and `g δ` has probability bounded below. This is impossible for a Souslin relation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel FilterMiller
open Hechler (mem_iff_apply)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}
  {p₀ E S : ZFSet.{u}}

private theorem pair_mem_pairSep {R : ZFSet.{u} → ZFSet.{u} → Prop} {A B a b : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep R A B ↔ a ∈ A ∧ b ∈ B ∧ R a b := by
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨a', ha, b', hb, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, h⟩
  · exact fun ⟨ha, hb, h⟩ ↦ ⟨a, ha, b, hb, rfl, h⟩

/-- Each member of `S` below `δ` is one of the first `n` values of `c`, or related to one of them
with probability bounded below. -/
private def Caught (m : MeasureRep.{u, v} M.carrier P) (p₀ E S δ n c : ZFSet.{u}) : Prop :=
  ∀ s ∈ S, s ∈ δ → (∃ i ∈ n, ZFSet.pair i s ∈ c) ∨
    ∃ k ∈ n, ∃ a ∈ aleph1In M.carrier, ZFSet.pair k a ∈ c ∧ ¬ Small m p₀ E {s} a (de ℕ n)

private theorem definable2_singleton : Definable2 M.carrier (fun y s : ZFSet.{u} ↦ y = {s}) := by
  have h : Definable2 M.carrier (fun y s : ZFSet.{u} ↦ s ∈ y ∧ ∀ a ∈ y, a = s) := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun a ↦ ?_, fun h ↦ ?_⟩
  · rw [ZFSet.mem_singleton]
    exact ⟨h2 a, fun h ↦ h ▸ h1⟩
  · rw [h]
    simp

private theorem definable3_small_singleton (hp : p₀ ∈ P.P) (hE : E ∈ M.carrier) :
    Definable3 M.carrier (fun s a n ↦ Small m p₀ E {s} a (de ℕ n)) := by
  have hsm := definable3_small m hp hE
  have hsi := definable2_singleton (M := M)
  have h : Definable3 M.carrier (fun s a n ↦ ∃ y ∈ M.carrier, y = ({s} : ZFSet.{u}) ∧
      Small m p₀ E y a (de ℕ n)) := by zfdef [hsm, hsi]
  refine h.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, singleton_mem (hρ 0), rfl, h⟩⟩
  rintro ⟨_, -, rfl, h⟩
  exact h

private theorem definable3_caught (hp : p₀ ∈ P.P) (hE : E ∈ M.carrier) (hS : S ∈ M.carrier) :
    Definable3 M.carrier (Caught m p₀ E S) := by
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h := definable3_small_singleton (m := m) hp hE
  unfold Caught
  zfdef [h]

/-- If every member of the ideal inside `S` is finite, then the members of `S` below a countable
ordinal are caught by finitely many points. -/
private theorem exists_caught (h₀ : IsForcedTransitive M P p₀ E) (hP : HasCCC M.carrier P)
    (hS : S ∈ M.carrier) (hSW : S ⊆ aleph1In M.carrier)
    (hno : ∀ x ∈ treeIdeal P p₀ E, x ⊆ S → {a | a ∈ x}.Finite) {δ : ZFSet.{u}}
    (hδ : δ ∈ aleph1In M.carrier) :
    ∃ n ∈ ZFSet.omega, ∃ c ∈ funsIn M.carrier ZFSet.omega (aleph1In M.carrier),
      Caught m p₀ E S δ n c := by
  classical
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨γ, hγW, h0γ, hδγ, hγ⟩ := exists_types_below h₀ hP hδ
  obtain ⟨c, hc, hcf, hcp, hcu, hcs⟩ := CreatureQSet.exists_enumeration hγW h0γ
  have hγs := isOrdinal_aleph1In.isTransitive _ hγW
  have hcF : c ∈ funsIn M.carrier ZFSet.omega (aleph1In M.carrier) := by
    refine (mem_funsIn hω hW).mpr ⟨hc, fun x hx ↦ ?_, hcf.2⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hcf.1 hx)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hγs hb⟩
  by_contra hcon
  have hcon (n : ℕ) : ∃ s ∈ S, s ∈ δ ∧ (∀ i < n, apply c (zfNat i) ≠ s) ∧
      ∀ k < n, Small m p₀ E {s} (apply c (zfNat k)) n := by
    have h : ¬ Caught m p₀ E S δ (zfNat n) c := fun h ↦
      hcon ⟨_, zfNat_mem_omega n, c, hcF, h⟩
    unfold Caught at h
    push Not at h
    obtain ⟨s, hs, hsδ, h1, h2⟩ := h
    refine ⟨s, hs, hsδ, fun i hi he ↦ h1 _ (zfNat_mem_iff.mpr hi) (he ▸ hcp i), fun k hk ↦ ?_⟩
    have h := h2 _ (zfNat_mem_iff.mpr hk) _
      (hγs (apply_mem_codomain hcf (zfNat_mem_omega k))) (hcp k)
    have hn : de ℕ (zfNat.{u} n) = n := nt_zfNat n
    rwa [hn] at h
  -- a sequence of members of `S` whose union belongs to the ideal
  let R (n z : ZFSet.{u}) := ∃ s ∈ S, s ∈ δ ∧ z = {s} ∧ (∀ i ∈ n, ZFSet.pair i s ∉ c) ∧
    ∀ k ∈ n, ∀ a ∈ aleph1In M.carrier, ZFSet.pair k a ∈ c → Small m p₀ E z a (de ℕ n)
  have hδM := trans hW hδ
  have hR : Definable2 M.carrier R := by
    have hsm := definable3_small m h₀.mem_P h₀.mem
    have hsi := definable2_singleton (M := M)
    unfold R
    zfdef [hsm, hsi]
  obtain ⟨Z, hZ, hZf, hZR⟩ := exists_selector_of_definable hω (powersetIn_mem hW) hR
    fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨s, hs, hsδ, h1, h2⟩ := hcon n
      refine ⟨{s}, (mem_powersetIn hW).mpr ⟨singleton_mem (trans hS hs), fun a ha ↦
        ZFSet.mem_singleton.mp ha ▸ hSW hs⟩, s, hs, hsδ, rfl, fun i hi hic ↦ ?_,
        fun k hk a _ hka ↦ ?_⟩
      · obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hi)
        exact h1 i (zfNat_mem_iff.mp hi) (hcu hic).symm
      · obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hk)
        obtain rfl := hcu hka
        have hn : de ℕ (zfNat.{u} n) = n := nt_zfNat n
        rw [hn]
        exact h2 k (zfNat_mem_iff.mp hk)
  choose s hs hsδ hsz hsi hss using fun n : ℕ ↦ hZR _ (zfNat_mem_omega n)
  have hy := mem_treeIdeal_of_small (m := m) h₀ hδ hγW hγ (c := fun k ↦ apply c (zfNat k)) hcs hZ
    (z := fun n ↦ apply Z (zfNat n))
    (fun n ↦ ((mem_powersetIn hW).mp (apply_mem_codomain hZf (zfNat_mem_omega n))).1)
    (fun n w ↦ mem_iff_apply hZf (zfNat_mem_omega n))
    (fun n a ha ↦ by
      rw [hsz n, ZFSet.mem_singleton] at ha
      exact ha ▸ hsδ n)
    (fun n α hα ↦ by
      rw [hsz n]
      refine .of_finite ((mem_finSubsetsIn_iff hW).mpr ⟨fun a ha ↦ ?_, ?_⟩)
      · exact ZFSet.mem_singleton.mp ha ▸ hSW (hs n)
      · simp)
    (fun n k hk ↦ by
      have h := hss n _ (zfNat_mem_iff.mpr hk) _
        (hγs (apply_mem_codomain hcf (zfNat_mem_omega k))) (hcp k)
      have hn : de ℕ (zfNat.{u} n) = n := nt_zfNat n
      rwa [hn] at h)
    (y := ZFSet.sUnion (ran Z)) (sUnion_mem (ran_mem hZ)) (fun β hβ ↦ by
      obtain ⟨w, hw, hβ⟩ := ZFSet.mem_sUnion.mp hβ
      obtain ⟨n, hn⟩ := mem_ran.mp hw
      have hnω := (ZFSet.pair_mem_prod.mp (hZf.1 hn)).1
      obtain rfl := (mem_iff_apply hZf hnω).mp hn
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnω
      exact ⟨n, hβ⟩)
  have hsy (n : ℕ) : s n ∈ ZFSet.sUnion (ran Z) := ZFSet.mem_sUnion.mpr
    ⟨_, mem_ran.mpr ⟨_, (mem_iff_apply hZf (zfNat_mem_omega n)).mpr rfl⟩, by
      rw [hsz n]
      simp⟩
  have hyS : ZFSet.sUnion (ran Z) ⊆ S := fun β hβ ↦ by
    obtain ⟨w, hw, hβ⟩ := ZFSet.mem_sUnion.mp hβ
    obtain ⟨n, hn⟩ := mem_ran.mp hw
    have hnω := (ZFSet.pair_mem_prod.mp (hZf.1 hn)).1
    obtain rfl := (mem_iff_apply hZf hnω).mp hn
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnω
    rw [hsz n, ZFSet.mem_singleton] at hβ
    exact hβ ▸ hs n
  have hfin : (Set.range s).Finite := (hno _ hy hyS).subset (by rintro _ ⟨n, rfl⟩; exact hsy n)
  -- the finitely many members are among the first values of `c`
  choose! κ hκ using hcs
  obtain ⟨n, hn⟩ := (hfin.image κ).bddAbove
  refine hsi (n + 1) (zfNat (κ (s (n + 1)))) (zfNat_mem_iff.mpr ?_) ?_
  · exact Nat.lt_succ_of_le (hn ⟨_, ⟨n + 1, rfl⟩, rfl⟩)
  · have h := hcp (κ (s (n + 1)))
    rwa [hκ _ (hδγ (hsδ (n + 1)))] at h

/-- **No uncountable orthogonal set.** Each uncountable set of the model contains an infinite
member of the ideal of a forced transitive Souslin relation. -/
theorem exists_infinite_mem_treeIdeal (m : MeasureRep.{u, v} M.carrier P)
    (h₀ : IsForcedTransitive M P p₀ E) (hP : HasCCC M.carrier P) (hS : S ∈ M.carrier)
    (hSW : S ⊆ aleph1In M.carrier) (hSu : IsCofinalAleph1In M.carrier S) :
    ∃ x ∈ treeIdeal P p₀ E, x ⊆ S ∧ {a | a ∈ x}.Infinite := by
  classical
  by_contra hno
  have hno : ∀ x ∈ treeIdeal P p₀ E, x ⊆ S → {a | a ∈ x}.Finite := by
    intro x hx hxS
    by_contra h
    exact hno ⟨x, hx, hxS, h⟩
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hF := funsIn_mem hω hW
  have hpM := trans P.P_mem h₀.mem_P
  have hcd := definable3_caught (m := m) h₀.mem_P h₀.mem hS
  -- the same number of points for all ordinals
  obtain ⟨n, hn, hnu⟩ := (isCofinalAleph1In_aleph1In (M := M.carrier)).exists_fibre hW
    (fun _ h ↦ h) hω (hasInjectionIn_refl hω)
    (K := fun δ n ↦ ∃ c ∈ funsIn M.carrier ZFSet.omega (aleph1In M.carrier), Caught m p₀ E S δ n c)
    (by
      generalize funsIn M.carrier ZFSet.omega (aleph1In M.carrier) = F at *
      zfdef [hcd]) fun δ hδ ↦ exists_caught (m := m) h₀ hP hS hSW hno hδ
  have hall (δ : ZFSet.{u}) (hδ : δ ∈ aleph1In M.carrier) :
      ∃ c ∈ funsIn M.carrier ZFSet.omega (aleph1In M.carrier), Caught m p₀ E S δ n c := by
    obtain ⟨δ', hδ', hδδ⟩ := hnu δ hδ
    obtain ⟨hδW, c, hc, h⟩ := ZFSet.mem_sep.mp hδ'
    exact ⟨c, hc, fun s hs hsδ ↦ h s hs (mem_aleph1In_trans hδW hsδ hδδ)⟩
  obtain ⟨C, hC, hCf, hCc⟩ := exists_selector_of_definable hW hF
    (P := fun δ c ↦ Caught m p₀ E S δ n c)
    (by
      have hnM := trans hω hn
      zfdef [hcd]) hall
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hCm (δ : ZFSet.{u}) (hδ : δ ∈ aleph1In M.carrier) :=
    (mem_funsIn hω hW).mp (apply_mem_codomain hCf hδ)
  -- the `k`-th point for `δ`
  let g (k : ℕ) := ZFSet.pairSep (fun δ a ↦ ∃ c ∈ funsIn M.carrier ZFSet.omega (aleph1In M.carrier),
    ZFSet.pair δ c ∈ C ∧ ZFSet.pair (zfNat k) a ∈ c) (aleph1In M.carrier) (aleph1In M.carrier)
  have hgm (k : ℕ) : g k ∈ M.carrier := by
    have hk : zfNat.{u} k ∈ M.carrier := trans hω (zfNat_mem_omega k)
    refine pairSep_mem ?_ hW hW
    generalize funsIn M.carrier ZFSet.omega (aleph1In M.carrier) = F at *
    zfdef
  have hgi (k : ℕ) {δ a : ZFSet.{u}} (hδ : δ ∈ aleph1In M.carrier) :
      ZFSet.pair δ a ∈ g k ↔ a = apply (apply C δ) (zfNat k) := by
    rw [pair_mem_pairSep, ← mem_iff_apply (hCm δ hδ).2 (zfNat_mem_omega k)]
    constructor
    · rintro ⟨-, -, c, -, hδc, h⟩
      exact (mem_iff_apply hCf hδ).mp hδc ▸ h
    · intro h
      exact ⟨hδ, (ZFSet.pair_mem_prod.mp ((hCm δ hδ).2.1 h)).2, _, apply_mem_codomain hCf hδ,
        (mem_iff_apply hCf hδ).mpr rfl, h⟩
  have hgf (k : ℕ) : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) (g k) := by
    refine ⟨fun x hx ↦ ?_, fun δ hδ ↦ ⟨_, (hgi k hδ).mpr rfl, fun a ha ↦ (hgi k hδ).mp ha⟩⟩
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  have hga (k : ℕ) {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M.carrier) :
      apply (g k) δ = apply (apply C δ) (zfNat k) :=
    (hgi k hδ).mp ((mem_iff_apply (hgf k) hδ).mpr rfl)
  obtain ⟨U, hU, -⟩ := exists_isUniformUltrafilterIn (isCofinalAleph1In_aleph1In (M := M.carrier))
    hW fun _ h ↦ h
  -- the ordinals for which `s` is the `i`-th point, or related to the `i`-th point
  let T (s : ZFSet.{u}) : Fin n ⊕ Fin n → ZFSet.{u} → Prop := Sum.elim
    (fun i δ ↦ ZFSet.pair δ s ∈ g i)
    (fun k δ ↦ ∃ a ∈ aleph1In M.carrier, ZFSet.pair δ a ∈ g k ∧
      ¬ Small m p₀ E {s} a (de ℕ (zfNat.{u} n)))
  let A (s : ZFSet.{u}) (i : Fin n ⊕ Fin n) := ZFSet.sep (T s i) (aleph1In M.carrier)
  have hsm := definable3_small_singleton (m := m) h₀.mem_P h₀.mem
  have hnM : zfNat.{u} n ∈ M.carrier := trans hω hn
  have hAm (s : ZFSet.{u}) (hs : s ∈ S) (i : Fin n ⊕ Fin n) :
      A s i ∈ M.carrier ∧ A s i ⊆ aleph1In M.carrier := by
    have hsM := trans hS hs
    refine ⟨sep_mem_of_definable ?_ hW, ZFSet.sep_subset⟩
    rcases i with i | k
    · have := hgm i
      have h : Definable1 M.carrier (fun δ ↦ ZFSet.pair δ s ∈ g i) := by zfdef
      exact h
    · have := hgm k
      have h : Definable1 M.carrier (fun δ ↦ ∃ a ∈ aleph1In M.carrier, ZFSet.pair δ a ∈ g k ∧
          ¬ Small m p₀ E {s} a (de ℕ (zfNat.{u} n))) := by zfdef [hsm]
      exact h
  have hsU (s : ZFSet.{u}) (hs : s ∈ S) : ∃ i, A s i ∈ U := by
    by_contra h
    push Not at h
    obtain ⟨δ, hδ, hsδ, hδA⟩ := hU.exists_common Finset.univ
      (fun i ↦ aleph1In M.carrier \ A s i)
      (fun i _ ↦ (hU.ultra _ (hAm s hs i).1 (hAm s hs i).2).resolve_left (h i)) (hSW hs)
    rcases hCc δ hδ s hs hsδ with ⟨i, hi, h1⟩ | ⟨k, hk, a, ha, h1, h2⟩
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hi)
      refine (ZFSet.mem_sdiff.mp (hδA (.inl ⟨i, zfNat_mem_iff.mp hi⟩) (Finset.mem_univ _))).2
        (ZFSet.mem_sep.mpr ⟨hδ, (hgi i hδ).mpr ?_⟩)
      exact (mem_iff_apply (hCm δ hδ).2 (zfNat_mem_omega i)).mp h1
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hk)
      refine (ZFSet.mem_sdiff.mp (hδA (.inr ⟨k, zfNat_mem_iff.mp hk⟩) (Finset.mem_univ _))).2
        (ZFSet.mem_sep.mpr ⟨hδ, a, ha, (hgi k hδ).mpr ?_, h2⟩)
      exact (mem_iff_apply (hCm δ hδ).2 (zfNat_mem_omega k)).mp h1
  obtain ⟨i, -, hi⟩ := hSu.exists_of_finite hSW Finset.univ
    (fun i ↦ ZFSet.sep (fun s ↦ A s i ∈ U) S) fun s hs ↦
      let ⟨i, hi⟩ := hsU s hs; ⟨i, Finset.mem_univ _, ZFSet.mem_sep.mpr ⟨hs, hi⟩⟩
  rcases i with i | k
  · -- at most one point can be the `i`-th point for almost all ordinals
    obtain ⟨s, hs, h0⟩ := hi _ (omega_mem_aleph1In (M := M.carrier))
    obtain ⟨hsS, hs⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨t, ht, hst⟩ := hi s (hSW hsS)
    obtain ⟨htS, ht⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨δ, hδ, -⟩ := hU.unbounded _ (hU.inter _ hs _ ht) _
      (omega_mem_aleph1In (M := M.carrier))
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hδ
    obtain ⟨hδW, h1⟩ := ZFSet.mem_sep.mp h1
    have h3 := ((hgi i hδW).mp h1).trans ((hgi i hδW).mp (ZFSet.mem_sep.mp h2).2).symm
    exact ZFSet.mem_irrefl _ (h3 ▸ hst)
  · -- the relation is likely for almost all pairs
    let J := ZFSet.sep (fun s ↦ A s (.inr k) ∈ U) S
    have hUm := hU.mem
    have hJ : J ∈ M.carrier := by
      have hgk := hgm k
      have h : Definable1 M.carrier (fun s ↦ ∃ B ∈ U, ∀ δ ∈ B, ∃ a ∈ aleph1In M.carrier,
          ZFSet.pair δ a ∈ g k ∧ ¬ Small m p₀ E {s} a (de ℕ (zfNat.{u} n))) := by
        zfdef [hsm]
      have he : J = ZFSet.sep (fun s ↦ ∃ B ∈ U, ∀ δ ∈ B, ∃ a ∈ aleph1In M.carrier,
          ZFSet.pair δ a ∈ g k ∧ ¬ Small m p₀ E {s} a (de ℕ (zfNat.{u} n))) S := by
        ext s
        simp only [J, ZFSet.mem_sep]
        refine and_congr_right fun hs ↦ ⟨fun h ↦ ⟨_, h, fun δ hδ ↦ (ZFSet.mem_sep.mp hδ).2⟩, ?_⟩
        rintro ⟨B, hB, h⟩
        exact hU.upward B hB _ (hAm s hs _).1 (hAm s hs _).2 fun δ hδ ↦
          ZFSet.mem_sep.mpr ⟨hU.subset B hB hδ, h δ hδ⟩
      exact he ▸ sep_mem_of_definable h hS
    have hid (ξ : ZFSet.{u}) (hξ : ξ ∈ aleph1In M.carrier) :
        apply (idFunc (aleph1In M.carrier)) ξ = ξ :=
      ((mem_iff_apply (isBijection_idFunc _).1.1 hξ).mp
        (pair_mem_idFunc.mpr ⟨hξ, rfl⟩)).symm
    refine h₀.toIsForcedRelation.false_of_large m hP (f := idFunc (aleph1In M.carrier))
      (idFunc_mem hW) (isBijection_idFunc _).1.1 (hgm k) (hgf k) hU hJ
      (fun s hs ↦ hSW (ZFSet.mem_sep.mp hs).1) hi (fun γ hγ ↦ ⟨γ, hγ, fun ξ hξ h ↦ ?_⟩)
      (2 ^ n) fun ξ hξ ↦ ?_
    · rwa [hid ξ (hSW (ZFSet.mem_sep.mp hξ).1)]
    · obtain ⟨hξS, hξU⟩ := ZFSet.mem_sep.mp hξ
      refine ⟨_, hξU, fun η hη ↦ ?_⟩
      obtain ⟨hη, a, ha, hηa, h⟩ := ZFSet.mem_sep.mp hη
      obtain rfl := (mem_iff_apply (hgf k) hη).mp hηa
      have hnn : de ℕ (zfNat.{u} n) = n := nt_zfNat n
      unfold Small at h
      push Not at h
      obtain ⟨r, hr, hrp, hc, hle⟩ := h
      rw [hnn] at hle
      refine ⟨r, hrp, ?_, by exact_mod_cast hle⟩
      rw [hid ξ (hSW hξS)]
      refine (h₀.regular _).up r hr fun q hqr ↦ ?_
      obtain ⟨s, -, hsq, β, hβ, h⟩ := hc.2 q hqr.mem_left hqr
      obtain rfl := ZFSet.mem_singleton.mp hβ
      exact ⟨s, hsq, h⟩

end TopologyByExample.Forcing.RandomTrees
