/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.OstaszewskiModels.Ground
public import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.ConvergenceModels.LastStep
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.TreeIteration.SouslinPreserve

/-!
# Tables on a Souslin tree

Let `S` be a Souslin tree and let `D` be a relation between nodes and elements of a set, which says
what a node decides. We give the tables which code a sequence of partial colourings, one for each
node of a level, as one sequence: a level `Γ(δ)` whose nodes decide the relevant part of `D` at `δ`,
an injection of the product of each level with `ω` into `ω`, an extension in the level `Γ(δ)` of
each node below `δ`, and a closed unbounded set of ordinals below which `D` is decided.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel Runs IndependentSplitting

/-- The node `s` decides `z`: either `D` holds at `s` and `z`, or at no node above `s`. -/
@[expose] def Settles (S D s z : ZFSet.{u}) : Prop :=
  ZFSet.pair s z ∈ D ∨ ∀ y ∈ S, s ⊆ y → ¬ ZFSet.pair y z ∈ D

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S D : ZFSet.{u}}

theorem definable_settles (hS : S ∈ M) (hD : D ∈ M) : Definable2 M (Settles S D) := by
  unfold Settles
  zfdef

private theorem definable_dom : Definable2 M (fun s γ : ZFSet.{u} ↦ dom s = γ) :=
  (pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl

/-- The nodes above some level decide all members of a given countable set. -/
theorem exists_settled_level (hS : S ∈ M) (hT : IsBinarySouslinTreeIn M S) (hD : D ∈ M)
    (hm : ∀ y ∈ S, ∀ z ∈ S, ∀ i, y ⊆ z → ZFSet.pair y i ∈ D → ZFSet.pair z i ∈ D)
    {I a : ZFSet.{u}} (hI : I ∈ M) (hIc : IsCountableIn M I) (ha : a ∈ M) :
    ∃ γ ∈ aleph1In M, ∀ s ∈ S, γ ⊆ dom s → ∀ i ∈ I, Settles S D s (ZFSet.pair a i) := by
  have hs := definable_settles hS hD
  have hP : Definable2 M fun i t ↦ ZFSet.pair t (ZFSet.pair a i) ∈ D := by zfdef
  refine hT.exists_level hS (P := fun s ↦ ∀ i ∈ I, Settles S D s (ZFSet.pair a i))
    (by zfdef [hs]) (fun y hy z hz hyz h i hi ↦ ?_) fun x hx ↦ ?_
  · exact (h i hi).imp (hm y hy z hz _ hyz) fun h w hw hzw ↦ h w hw (hyz.trans hzw)
  · exact hT.exists_settling hS hI hIc hP (fun i _ y hy z hz ↦ hm y hy z hz _) hx

/-- For each `δ` there is a level above `δ` whose nodes decide all pairs of a number and a finite
subset of `δ`. -/
theorem exists_levels (hS : S ∈ M) (hT : IsBinarySouslinTreeIn M S) (hD : D ∈ M)
    (hm : ∀ y ∈ S, ∀ z ∈ S, ∀ i, y ⊆ z → ZFSet.pair y i ∈ D → ZFSet.pair z i ∈ D) :
    ∃ Γ ∈ M, ZFSet.IsFunc (aleph1In M) (aleph1In M) Γ ∧
      ∀ δ ∈ aleph1In M, δ ⊆ apply Γ δ ∧ ∀ s ∈ S, dom s = apply Γ δ → ∀ n ∈ ZFSet.omega,
        ∀ F ∈ b3FinSubsetsIn M (aleph1In M), F ⊆ δ →
          Settles S D s (ZFSet.pair δ (ZFSet.pair n F)) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hΦ := b3FinSubsetsIn_mem (M := M) h1
  have hs := definable_settles hS hD
  have hd := definable_dom (M := M)
  refine exists_selector_of_definable (P := fun δ γ ↦ δ ⊆ γ ∧ ∀ s ∈ S, dom s = γ →
    ∀ n ∈ ZFSet.omega, ∀ F ∈ b3FinSubsetsIn M (aleph1In M), F ⊆ δ →
      Settles S D s (ZFSet.pair δ (ZFSet.pair n F))) h1 h1 (by zfdef [hs, hd]) fun δ hδ ↦ ?_
  have hδM := trans h1 hδ
  have hc := isCountableIn_of_mem_aleph1In hδ
  have hF := b3FinSubsetsIn_mem (M := M) hδM
  obtain ⟨γ, hγ, h⟩ := exists_settled_level hS hT hD hm (prod_mem hw hF)
    (isCountableIn_prod hw hF isCountableIn_omega
      (b3_hasInjectionIn_finSubsetsIn hδM hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hc)) hδM
  refine ⟨_, union_mem_aleph1In hδ hγ, fun x hx ↦ ZFSet.mem_union.mpr (.inl hx),
    fun s hs hsd n hn F hF' hFδ ↦ h s hs (fun x hx ↦ hsd ▸ ZFSet.mem_union.mpr (.inr hx)) _
      (ZFSet.pair_mem_prod.mpr ⟨hn, ?_⟩)⟩
  exact (isFins_b3FinSubsetsIn hδM F).mpr ⟨hFδ, ((isFins_b3FinSubsetsIn h1 F).mp hF').2⟩

/-- There is a function on `S × ω` with values in `ω` which is injective on the product of each
level with `ω`. -/
theorem exists_level_code (hS : S ∈ M) (hT : IsBinarySouslinTreeIn M S) :
    ∃ k ∈ M, ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) ZFSet.omega k ∧
      ∀ s ∈ S, ∀ t ∈ S, dom s = dom t → ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∀ x,
        ZFSet.pair (ZFSet.pair s n) x ∈ k → ZFSet.pair (ZFSet.pair t m) x ∈ k →
          s = t ∧ n = m := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hd := definable_dom (M := M)
  let W := ZFSet.prod (ZFSet.prod S ZFSet.omega.{u}) ZFSet.omega
  have hW : W ∈ M := prod_mem (prod_mem hS hw) hw
  have hPW := powersetIn_mem hW
  let P (γ i : ZFSet.{u}) : Prop := (∀ s ∈ S, dom s = γ → ∀ n ∈ ZFSet.omega, ∃ x ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair s n) x ∈ i ∧
        ∀ y ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair s n) y ∈ i → y = x) ∧
    ∀ s ∈ S, dom s = γ → ∀ t ∈ S, dom t = γ → ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      ∀ x ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair s n) x ∈ i → ZFSet.pair (ZFSet.pair t m) x ∈ i →
        s = t ∧ n = m
  have hP : Definable2 M P := by unfold P; zfdef [hd]
  obtain ⟨f, hf, hff, hfP⟩ := exists_selector_of_definable h1 hPW hP fun γ hγ ↦ by
    have hγM := trans h1 hγ
    have hL : ZFSet.sep (fun t ↦ dom t = γ) S ∈ M := sep_mem_of_definable (by zfdef [hd]) hS
    obtain ⟨i, hi, hii⟩ := isCountableIn_prod hL hw (isCountableIn_treeLevel hS hT hγ)
      isCountableIn_omega
    have hm {s n : ZFSet.{u}} (hs : s ∈ S) (hsd : dom s = γ) (hn : n ∈ ZFSet.omega) :
        ZFSet.pair s n ∈ ZFSet.prod (ZFSet.sep (fun t ↦ dom t = γ) S) ZFSet.omega :=
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hs, hsd⟩, hn⟩
    refine ⟨i, (mem_powersetIn hW).mpr ⟨hi, fun z hz ↦ ?_⟩, fun s hs hsd n hn ↦ ?_,
      fun s hs hsd t ht htd n hn m hm' x hx h h' ↦ ZFSet.pair_inj.mp
        (hii.2 _ (hm hs hsd hn) _ (hm ht htd hm') x hx h h')⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hii.1.1 hz)
      obtain ⟨c, hc, d, hd, rfl⟩ := ZFSet.mem_prod.mp ha
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hc).1, hd⟩, hb⟩
    · obtain ⟨x, hx, hu⟩ := hii.1.2 _ (hm hs hsd hn)
      exact ⟨x, (ZFSet.pair_mem_prod.mp (hii.1.1 hx)).2, hx, fun y _ hy ↦ hu y hy⟩
  have hdS {s : ZFSet.{u}} (hs : s ∈ S) := hT.isOrdinal_dom hs
  let k := ZFSet.sep (fun z ↦ ∃ s ∈ S, ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ ZFSet.omega.{u},
    z = ZFSet.pair (ZFSet.pair s n) x ∧ ∃ γ ∈ aleph1In M, dom s = γ ∧ ∃ i ∈ powersetIn M W,
      ZFSet.pair γ i ∈ f ∧ z ∈ i) W
  have hk : k ∈ M := sep_mem_of_definable (by zfdef [hd]) hW
  have hkm {s n x : ZFSet.{u}} (hs : s ∈ S) (hn : n ∈ ZFSet.omega) (hx : x ∈ ZFSet.omega) :
      ZFSet.pair (ZFSet.pair s n) x ∈ k ↔
        ZFSet.pair (ZFSet.pair s n) x ∈ apply f (dom s) := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, s', -, n', -, x', -, he, γ, hγ, hsd, i, -, hi, h⟩
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      subst hsd
      rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hi]
    · intro h
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hn⟩, hx⟩, s, hs, n, hn, x, hx,
        rfl, _, hdS hs, rfl, _, apply_mem_codomain hff (hdS hs), pair_apply_mem
          (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hdS hs), h⟩
  refine ⟨k, hk, ⟨ZFSet.sep_subset, fun z hz ↦ ?_⟩, fun s hs t ht hst n hn m hm x h h' ↦ ?_⟩
  · obtain ⟨s, hs, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨x, hx, hi, hu⟩ := (hfP _ (hdS hs)).1 s hs rfl n hn
    refine ⟨x, (hkm hs hn hx).mpr hi, fun y hy ↦ ?_⟩
    have hyw := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hy)).2
    exact hu y hyw ((hkm hs hn hyw).mp hy)
  · have hx := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h)).2
    exact (hfP _ (hdS hs)).2 s hs rfl t ht hst.symm n hn m hm x hx ((hkm hs hn hx).mp h)
      (hst ▸ (hkm ht hm hx).mp h')

/-- Each node below `δ` has an extension in the level `Γ(δ)`. -/
theorem exists_extensions (hS : S ∈ M) (hT : IsBinarySouslinTreeIn M S) {Γ : ZFSet.{u}}
    (hΓ : Γ ∈ M) (hΓf : ZFSet.IsFunc (aleph1In M) (aleph1In M) Γ)
    (hΓδ : ∀ δ ∈ aleph1In M, δ ⊆ apply Γ δ) :
    ∃ σ ∈ M, ZFSet.IsFunc (ZFSet.prod (aleph1In M) S) S σ ∧ ∀ δ ∈ aleph1In M, ∀ p ∈ S,
      dom p ∈ δ → dom (apply σ (ZFSet.pair δ p)) = apply Γ δ ∧
        p ⊆ apply σ (ZFSet.pair δ p) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hd := definable_dom (M := M)
  obtain ⟨σ, hσ, hσf, h⟩ := exists_selector_of_definable (I := ZFSet.prod (aleph1In M) S) (B := S)
    (P := fun z s ↦ ∃ δ ∈ aleph1In M, ∃ p ∈ S, z = ZFSet.pair δ p ∧ ∀ α ∈ δ, dom p = α →
      ∃ γ ∈ aleph1In M, ZFSet.pair δ γ ∈ Γ ∧ dom s = γ ∧ p ⊆ s) (prod_mem h1 hS) hS
    (by zfdef [hd]) fun z hz ↦ by
      obtain ⟨δ, hδ, p, hp, rfl⟩ := ZFSet.mem_prod.mp hz
      have hg := apply_mem_codomain hΓf hδ
      by_cases hpd : dom p ∈ δ
      · obtain ⟨s, hs, hsd, hps⟩ := hT.2.2.2.2.1 p hp _ hg
          (((isOrdinal_aleph1In.mem hδ).isTransitive _ hpd).trans (hΓδ δ hδ))
        exact ⟨s, hs, δ, hδ, p, hp, rfl, fun _ _ _ ↦ ⟨_, hg, pair_apply_mem
          (isFunction_of_isFunc hΓf) ((dom_eq_of_isFunc hΓf).symm ▸ hδ), hsd, hps⟩⟩
      · exact ⟨p, hp, δ, hδ, p, hp, rfl, fun α hα h ↦ (hpd (h ▸ hα)).elim⟩
  refine ⟨σ, hσ, hσf, fun δ hδ p hp hpd ↦ ?_⟩
  obtain ⟨δ', -, p', -, he, h⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨hδ, hp⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨γ, -, hγ, h2, h3⟩ := h _ hpd rfl
  exact ⟨h2.trans (apply_eq_of_mem (isFunction_of_isFunc hΓf) hγ).symm, h3⟩

/-- On a closed unbounded set of `δ`, for each `β` in `δ` there is a level below `δ` whose nodes
decide `β` and have a code with `β` in `δ`. -/
theorem exists_club_settled (hS : S ∈ M) (hT : IsBinarySouslinTreeIn M S) (hD : D ∈ M)
    (hm : ∀ y ∈ S, ∀ z ∈ S, ∀ i, y ⊆ z → ZFSet.pair y i ∈ D → ZFSet.pair z i ∈ D)
    {c B : ZFSet.{u}} (hc : c ∈ M) (hcf : ZFSet.IsFunc (ZFSet.prod S B) (aleph1In M) c)
    (hB : aleph1In M ⊆ B) :
    ∃ E ∈ M, IsClubIn M E ∧ ∀ δ ∈ E, ∀ β ∈ δ, ∃ ε ∈ δ, ∀ t ∈ S, dom t = ε →
      Settles S D t β ∧ ∃ q ∈ δ, ZFSet.pair (ZFSet.pair t β) q ∈ c := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hd := definable_dom (M := M)
  have hs := definable_settles hS hD
  obtain ⟨E, hE, hEc, h⟩ := exists_club_closed (M := M)
    (R := fun β ρ ↦ ∃ ε ∈ ρ, ∀ t ∈ S, dom t = ε →
      Settles S D t β ∧ ∃ q ∈ ρ, ZFSet.pair (ZFSet.pair t β) q ∈ c)
    (by zfdef [hd, hs]) fun β hβ ↦ by
      have hβM := trans h1 hβ
      obtain ⟨γ, hγ, h⟩ := hT.exists_level hS (P := fun s ↦ Settles S D s β) (by zfdef [hs])
        (fun y hy z hz hyz h ↦ h.imp (hm y hy z hz _ hyz)
          fun h w hw hzw ↦ h w hw (hyz.trans hzw)) fun x hx ↦ by
          by_cases h : ∃ y ∈ S, x ⊆ y ∧ ZFSet.pair y β ∈ D
          · obtain ⟨y, hy, hxy, h⟩ := h
            exact ⟨y, hy, hxy, .inl h⟩
          · push Not at h
            exact ⟨x, hx, fun _ h ↦ h, .inr h⟩
      have hγM := trans h1 hγ
      obtain ⟨α, hα, hb⟩ := exists_countable_bound (N := M)
        (sep_mem_of_definable (P := fun t ↦ dom t = γ) (by zfdef [hd]) hS)
        (isCountableIn_treeLevel hS hT hγ) (R := fun t q ↦ ZFSet.pair (ZFSet.pair t β) q ∈ c)
        (by zfdef) fun t ht ↦ by
          have hz := ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp ht).1, hB hβ⟩
          exact ⟨_, apply_mem_codomain hcf hz, pair_apply_mem (isFunction_of_isFunc hcf)
            ((dom_eq_of_isFunc hcf).symm ▸ hz)⟩
      refine ⟨_, union_mem_aleph1In (succ_mem_aleph1 hγ) hα, γ, by simp [ZFSet.mem_union],
        fun t ht htd ↦ ⟨h t ht (htd ▸ fun _ h ↦ h), ?_⟩⟩
      obtain ⟨q, hq, hqc⟩ := hb t (ZFSet.mem_sep.mpr ⟨ht, htd⟩)
      exact ⟨q, ZFSet.mem_union.mpr (.inr hq), hqc⟩
  refine ⟨E, hE, hEc, fun δ hδ β hβ ↦ ?_⟩
  have hδo := isOrdinal_aleph1In.mem (hEc.1 hδ)
  obtain ⟨ρ', hρ', -, ρ, hρ, ε, hε, h⟩ := (h δ hδ).2 β hβ
  have hρδ := hδo.isTransitive _ hρ' hρ
  exact ⟨ε, hδo.isTransitive _ hρδ hε, fun t ht htd ↦ (h t ht htd).imp_right
    fun ⟨q, hq, h⟩ ↦ ⟨q, hδo.isTransitive _ hρδ hq, h⟩⟩

end TopologyByExample.Forcing.DiamondModels
