/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Limit
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TowerAutomorphisms.Chain
import TopologyByExample.Forcing.TowerAutomorphisms.Pairs
import all TopologyByExample.Forcing.TowerAutomorphisms.Pairs

/-!
# Uniform sets of conditions of the iteration of tower forcings

Each uncountable set of normal conditions of the stage `η + 1` has an uncountable subset whose
members have the same last stem and the same number of promises at `η` with levels below `β`, and
whose supports have only `η` and coordinates below `β` in common in pairs. Here `β` is `0` or the
successor of a common member of the supports.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel CccPrecaliber

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {β η A : ZFSet.{u}}

/-- A finite set of members of a set of the model is listed by a function of the model. -/
private theorem exists_list {M : Set ZFSet.{u}} [TransitiveModel M] {U : ZFSet.{u}} (hU : U ∈ M)
    {S : Set ZFSet.{u}} (hS : S.Finite) (hSU : ∀ x ∈ S, x ∈ U) :
    ∃ J : ℕ, ∃ g ∈ M, ZFSet.IsFunc (zfNat J) U g ∧
      ∀ x, (∃ l ∈ zfNat.{u} J, ZFSet.pair l x ∈ g) ↔ x ∈ S := by
  induction S, hS using Set.Finite.induction_on with
  | empty =>
    refine ⟨0, ∅, empty_mem M, ⟨ZFSet.empty_subset _, fun l hl ↦ ?_⟩, fun x ↦
      iff_of_false (fun ⟨_, _, h⟩ ↦ ZFSet.notMem_empty _ h) id⟩
    exact absurd hl (by simp [zfNat])
  | @insert a S _ _ ih =>
    obtain ⟨J, g, hg, hgf, h⟩ := ih fun x hx ↦ hSU x (.inr hx)
    have ha := hSU a (.inl rfl)
    have hs : zfNat.{u} (J + 1) = insert (zfNat J) (zfNat J) := rfl
    have hJ : zfNat.{u} J ∈ M := trans omega_mem (zfNat_mem_omega J)
    refine ⟨J + 1, g ∪ {ZFSet.pair (zfNat J) a}, union_mem hg (singleton_mem
      (pair_mem hJ (trans hU ha))), ⟨fun z hz ↦ ?_, fun l hl ↦ ?_⟩, fun x ↦ ?_⟩
    · rcases ZFSet.mem_union.mp hz with hz | hz
      · obtain ⟨l, hl, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hs ▸ ZFSet.mem_insert_of_mem _ hl, hx⟩
      · rw [ZFSet.mem_singleton.mp hz]
        exact ZFSet.pair_mem_prod.mpr ⟨hs ▸ ZFSet.mem_insert _ _, ha⟩
    · rcases ZFSet.mem_insert_iff.mp (hs ▸ hl) with rfl | hl
      · refine ⟨a, ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)), fun y hy ↦ ?_⟩
        rcases ZFSet.mem_union.mp hy with hy | hy
        · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hgf.1 hy)).1).elim
        · exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2
      · obtain ⟨x, hx, hu⟩ := hgf.2 l hl
        refine ⟨x, ZFSet.mem_union.mpr (.inl hx), fun y hy ↦ ?_⟩
        rcases ZFSet.mem_union.mp hy with hy | hy
        · exact hu y hy
        · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)
          exact (ZFSet.mem_irrefl _ hl).elim
    · constructor
      · rintro ⟨l, hl, hx⟩
        rcases ZFSet.mem_union.mp hx with hx | hx
        · exact .inr ((h x).mp ⟨l, (ZFSet.pair_mem_prod.mp (hgf.1 hx)).1, hx⟩)
        · exact .inl (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hx)).2
      · rintro (rfl | hx)
        · exact ⟨_, hs ▸ ZFSet.mem_insert _ _, ZFSet.mem_union.mpr
            (.inr (ZFSet.mem_singleton.mpr rfl))⟩
        · obtain ⟨l, hl, hx⟩ := (h x).mpr hx
          exact ⟨l, hs ▸ ZFSet.mem_insert_of_mem _ hl, ZFSet.mem_union.mpr (.inl hx)⟩

/-- Uncountably many conditions have the same number of promises with levels below `β`. -/
private theorem exists_list_piece (ok : D.Ok N.carrier) (hη : η ∈ aleph2In N.carrier)
    (hβ : β ∈ N.carrier) (hA : A ∈ N.carrier) (hAd : A ⊆ fsDomain N.carrier (insert η η))
    (hAu : ¬ IsCountableIn N.carrier A) (hAn : ∀ q ∈ A, η ∈ dom q ∧ ∃ k L, NormalAt D k L q)
    (B : Book N) :
    ∃ A' ∈ N.carrier, A' ⊆ A ∧ ¬ IsCountableIn N.carrier A' ∧ ∃ J : ℕ,
      ∀ q ∈ A', ∃ g ∈ N.carrier, Lists D η β J q g := by
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hO : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hηM := trans aleph2In_mem hη
  have hE := ok.E_mem
  have hXU := sUnion_mem ok.X_mem
  let R (J q : ZFSet.{u}) : Prop := ∃ g ∈ N.carrier, ZFSet.IsFunc J (ZFSet.sUnion D.X) g ∧
    ∀ x ∈ ZFSet.sUnion D.X, (∃ l ∈ J, ZFSet.pair l x ∈ g) ↔
      ((∃ a ∈ aleph1In N.carrier, ZFSet.pair η a ∈ q ∧ ZFSet.pair η (ZFSet.pair a x) ∈ D.E) ∧
        ∃ ζ ∈ β, ∃ ν ∈ N.carrier, x = ZFSet.pair ζ ν)
  have hR : Definable2 N.carrier R := by zfdef
  have hiff {J : ℕ} {q : ZFSet.{u}} (hq : q ∈ A) :
      R (zfNat J) q ↔ ∃ g ∈ N.carrier, Lists D η β J q g := by
    refine exists_congr fun g ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      forall₂_congr fun x hx ↦ iff_congr Iff.rfl ?_
    obtain ⟨hqf, -, -, ha⟩ := cond_spec (B.index_succ hη) (hAd hq)
    have ha := ha η (hAn q hq).1
    have h1 : (∃ a ∈ aleph1In N.carrier, ZFSet.pair η a ∈ q ∧
        ZFSet.pair η (ZFSet.pair a x) ∈ D.E) ↔ x ∈ D.pr η (apply q η) := by
      refine Iff.trans ⟨fun ⟨a, _, h1, h2⟩ ↦ ⟨hx, ?_⟩, fun h ↦ ⟨_, ha.1, ha.2, h.2⟩⟩
        ZFSet.mem_sep.symm
      rwa [apply_eq_of_mem hqf h1]
    refine (and_congr h1 ⟨fun ⟨ζ, h1, ν, _, h2⟩ ↦ ⟨ζ, h1, ν, h2⟩,
      fun ⟨ζ, h1, ν, h2⟩ ↦ ⟨ζ, h1, ν, ?_, h2⟩⟩).trans ZFSet.mem_sep.symm
    subst h2
    exact trans (trans (trans hXU hx) (show {ζ, ν} ∈ ZFSet.pair ζ ν by simp [ZFSet.pair]))
      (show ν ∈ ({ζ, ν} : ZFSet.{u}) by simp)
  have hm (J : ZFSet.{u}) (hJ : J ∈ ZFSet.omega) : ZFSet.sep (R J) A ∈ N.carrier := by
    have hJN := trans hω hJ
    exact sep_mem_of_definable (by simp only [R]; zfdef) hA
  by_contra! hno
  refine hAu (isCountableIn_of_cover hω hA isCountableIn_omega hR (fun J hJ ↦ ?_) fun q hq ↦ ?_)
  · by_contra hu
    obtain ⟨J, rfl⟩ := mem_omega_iff.mp hJ
    obtain ⟨q, hq, h⟩ := hno _ (hm _ hJ) ZFSet.sep_subset hu J
    obtain ⟨hqA, hqR⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨g, hg, h'⟩ := (hiff hqA).mp hqR
    exact h g hg h'
  · obtain ⟨hηq, k, L, hL⟩ := hAn q hq
    obtain ⟨J, g, hg, hgf, h⟩ := exists_list hXU (S := {x | x ∈ low (D.pr η (apply q η)) β})
      ((ok.finite L hL.mem).subset fun x hx ↦ low_subset (hL.prom η hηq ▸ low_subset hx))
      fun x hx ↦ (ZFSet.mem_sep.mp (low_subset hx)).1
    exact ⟨_, zfNat_mem_omega J, (hiff hq).mpr ⟨g, hg, hgf, fun x _ ↦ h x⟩⟩

/-- Uncountable sets of normal conditions have uniform uncountable subsets. -/
theorem exists_thin (ok : D.Ok N.carrier) (hη : η ∈ aleph2In N.carrier) (hA : A ∈ N.carrier)
    (hAd : A ⊆ fsDomain N.carrier (insert η η)) (hAu : ¬ IsCountableIn N.carrier A)
    (hAn : ∀ q ∈ A, η ∈ dom q ∧ ∃ k L, NormalAt D k L q) (B : Book N) :
    ∃ A' ∈ N.carrier, A' ⊆ A ∧ ¬ IsCountableIn N.carrier A' ∧ ∃ β, B.Index β ∧ β ⊆ η ∧
      (β = ∅ ∨ ∃ μ ∈ aleph2In N.carrier, β = insert μ μ ∧ ∀ q ∈ A', μ ∈ dom q) ∧
      (∃ k, ∀ q ∈ A', η ∈ dom q ∧ ∃ L, NormalAt D k L q) ∧
      (∀ q ∈ A', ∀ q' ∈ A', D.st η (apply q η) = D.st η (apply q' η)) ∧
      (∀ q ∈ A', ∀ q' ∈ A', q ≠ q' → ∀ γ ∈ dom q, γ ∈ dom q' → γ ∈ β ∨ γ = η) ∧
      ∃ J : ℕ, ∀ q ∈ A', ∃ g ∈ N.carrier, Lists D η β J q g := by
  have hα := B.index_succ hη
  have hi := B.index_lt hη
  have ho := B.index_ordinal hi
  obtain ⟨A₁, hA₁, hs₁, hu₁, hst⟩ := exists_stem_piece ok hη hA hAd hAu hAn B
  obtain ⟨A₂, hA₂, hs₂, hu₂, ρ, hρ⟩ := exists_delta hα hA₁ (fun _ h ↦ hAd (hs₁ h)) hu₁
  have hA₂A {q : ZFSet.{u}} (h : q ∈ A₂) : q ∈ A := hs₁ (hs₂ h)
  have hd {q : ZFSet.{u}} (h : q ∈ A₂) := hAd (hA₂A h)
  obtain ⟨q₀, hq₀, q₁, hq₁, hne⟩ := exists_ne_of_uncountable hA₂ hu₂
  have hρd {q : ZFSet.{u}} (hq : q ∈ A₂) : ρ ⊆ dom q := by
    obtain ⟨q', hq', hne'⟩ : ∃ q' ∈ A₂, q ≠ q' := by
      by_cases h : q = q₀
      exacts [⟨q₁, hq₁, h ▸ hne⟩, ⟨q₀, hq₀, h⟩]
    exact fun x hx ↦ (ZFSet.mem_inter.mp (hρ q hq q' hq' hne' ▸ hx)).1
  -- the stage `β` contains the root below `η`, and is `0` or the successor of a member of the root
  obtain ⟨β, hβ, hβη, hρβ, hβ0⟩ : ∃ β, B.Index β ∧ β ⊆ η ∧ (∀ γ ∈ ρ, γ ∈ η → γ ∈ β) ∧
      (β = ∅ ∨ ∃ μ ∈ aleph2In N.carrier, β = insert μ μ ∧ μ ∈ ρ) := by
    have hfin : {γ | γ ∈ ρ ∧ γ ∈ η}.Finite :=
      (cond_spec hα (hd hq₀)).2.1.subset fun γ h ↦ hρd hq₀ h.1
    by_cases h0 : {γ | γ ∈ ρ ∧ γ ∈ η}.Nonempty
    · obtain ⟨μ, ⟨hμ, hμη⟩, hmax⟩ := exists_max hfin h0 fun _ h ↦ ho.mem h.2
      have hμ2 := B.index_subset hi hμη
      refine ⟨insert μ μ, B.index_succ hμ2, fun x hx ↦ ?_,
        fun γ hγ hγη ↦ ZFSet.mem_insert_iff.mpr (hmax γ ⟨hγ, hγη⟩).symm, .inr ⟨μ, hμ2, rfl, hμ⟩⟩
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      exacts [hμη, ho.isTransitive _ hμη hx]
    · exact ⟨∅, B.index_lt (omega_subset_alephNatIn 2 (zfNat_mem_omega 0)),
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun γ h h' ↦ (h0 ⟨γ, h, h'⟩).elim, .inl rfl⟩
  obtain ⟨A₃, hA₃, hs₃, hu₃, hJ⟩ := exists_list_piece ok hη (B.index_mem hβ) hA₂
    (fun _ h ↦ hd h) hu₂ (fun q h ↦ hAn q (hA₂A h)) B
  obtain ⟨hη₀, k, L₀, hL₀⟩ := hAn q₀ (hA₂A hq₀)
  refine ⟨A₃, hA₃, fun _ h ↦ hA₂A (hs₃ h), hu₃, β, hβ, hβη, hβ0.imp id fun ⟨μ, h1, h2, h3⟩ ↦
    ⟨μ, h1, h2, fun q hq ↦ hρd (hs₃ hq) h3⟩, ⟨k, fun q hq ↦ ?_⟩, fun q hq q' hq' ↦
      hst q (hs₂ (hs₃ hq)) q' (hs₂ (hs₃ hq')), fun q hq q' hq' hne γ h h' ↦ ?_, hJ⟩
  · obtain ⟨hηq, k', L, hL⟩ := hAn q (hA₂A (hs₃ hq))
    obtain rfl : k = k' := (hL₀.stem η hη₀).unique
      (hst q₀ (hs₂ hq₀) q (hs₂ (hs₃ hq)) ▸ hL.stem η hηq)
    exact ⟨hηq, L, hL⟩
  · exact ((ZFSet.mem_insert_iff.mp ((cond_spec hα (hd (hs₃ hq))).2.2.1 h)).imp id fun hγ ↦
      hρβ γ (hρ q (hs₃ hq) q' (hs₃ hq') hne ▸ ZFSet.mem_inter.mpr ⟨h, h'⟩) hγ).symm

end TopologyByExample.Forcing.Tower
