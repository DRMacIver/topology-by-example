/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Stages
public import TopologyByExample.Forcing.FilledTowers.Order
import all TopologyByExample.Forcing.MixedIteration.Stages
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.OstaszewskiTrees.Reflect
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.FilledTowers.Dense
import TopologyByExample.Forcing.FilledTowers.Good
import TopologyByExample.Forcing.FilledTowers.Pairs

/-!
# Tower forcings keep a filling family

Let `f` be a filling family of partial functions on `ω₁`. If the iterations of all lengths up to
`η` are filling and the stage `η` uses a tower forcing, then the iteration of length `η + 1` is
filling. Among uncountably many indexed conditions we may choose uncountably many whose normal
extensions have the same last stem and supports which form a `Δ`-system. We apply the assumption
to the restrictions of these extensions to a stage `β` which contains the root below `η`. It gives
finitely many conditions with prescribed values of the functions, and a common stronger condition
of their restrictions. By the amalgamation of finitely many normal conditions they have a common
stronger condition.

So all stages of the iteration are filling if the iterands at the free stages keep the iteration
filling.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel CccPrecaliber Tower Filling

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {f η : ZFSet.{u}}

/-- Let `W` be an indexed family of conditions of length `η + 1` with uncountably many indices,
where `η` is a stage in `D.T`. There are a stage `β ≤ η` and an indexed family of conditions of
length `β` with uncountably many indices, such that finitely many members of `W` have a common
stronger condition if the conditions with the same indices in the second family have one. -/
theorem exists_amalgam_family (ok : D.Ok N.carrier) (ht : IsTower D B) (hηT : η ∈ D.T)
    {W : ZFSet.{u}} (hW : W ∈ N.carrier)
    (hu : ∀ γ ∈ aleph1In N.carrier, ∃ ξ ∈ aleph1In N.carrier,
      ∃ p ∈ fsDomain N.carrier (insert η η), γ ∈ ξ ∧ ZFSet.pair ξ p ∈ W) :
    ∃ β, B.Index β ∧ β ⊆ η ∧ ∃ V ∈ N.carrier,
      V ⊆ ZFSet.prod (aleph1In N.carrier) (fsDomain N.carrier β) ∧
      (∀ γ ∈ aleph1In N.carrier, ∃ ξ ∈ aleph1In N.carrier, ∃ q ∈ fsDomain N.carrier β,
        γ ∈ ξ ∧ ZFSet.pair ξ q ∈ V) ∧
      ∀ m : ℕ, 0 < m → ∀ c q : ℕ → ZFSet.{u}, (∀ v < m, ∀ v' < m, v ≠ v' → c v ≠ c v') →
        (∀ v < m, ZFSet.pair (c v) (q v) ∈ V) → ∀ r ∈ fsDomain N.carrier β,
        (∀ v < m, ZFSet.pair r (q v) ∈ fsIterLe N.carrier B.f β) →
        ∃ t ∈ fsDomain N.carrier (insert η η), ∀ v < m, ∃ p ∈ fsDomain N.carrier (insert η η),
          ZFSet.pair (c v) p ∈ W ∧ ZFSet.pair t p ∈ fsIterLe N.carrier B.f (insert η η) := by
  have hη := ok.T_sub hηT
  have hα := B.index_succ hη
  have hg : ∀ γ ∈ insert η η, γ ∈ D.T → B.Good γ := fun γ _ h ↦ good ok ht h
  have hO : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hP : fsDomain N.carrier (insert η η) ∈ N.carrier := fsDomain_mem (B.index_mem hα)
  have hle : fsIterLe N.carrier B.f (insert η η) ∈ N.carrier := (B.poset hα).le_mem
  obtain ⟨Q, hQd, hQn⟩ := definable_normal ok hα 0
  -- choose normal extensions with `η` in the support
  let R (ξ q : ZFSet.{u}) : Prop := Q q ∧ (∃ b ∈ aleph1In N.carrier, ZFSet.pair η b ∈ q) ∧
    ∃ p ∈ fsDomain N.carrier (insert η η), ZFSet.pair ξ p ∈ W ∧
      ZFSet.pair q p ∈ fsIterLe N.carrier B.f (insert η η)
  have hηM := trans aleph2In_mem hη
  have hR : Definable2 N.carrier R := by zfdef [hQd]
  have hId : Definable1 N.carrier fun ξ ↦
      ∃ q ∈ fsDomain N.carrier (insert η η), R ξ q := by zfdef [hR]
  have hI := sep_mem_of_definable hId hO
  set I := ZFSet.sep (fun ξ ↦ ∃ q ∈ fsDomain N.carrier (insert η η), R ξ q) (aleph1In N.carrier)
    with hIdef
  have hIO : I ⊆ aleph1In N.carrier := ZFSet.sep_subset
  have hIu : ¬ IsCountableIn N.carrier I := by
    refine SubOstaszewski.not_isCountableIn_of_unbounded hI hIO fun γ hγ ↦ ?_
    obtain ⟨ξ, hξ, p, hp, hγξ, hpW⟩ := hu γ hγ
    obtain ⟨p', hp', hpp, -, hd⟩ := exists_larger (S := {η}) ht hα hp (Set.finite_singleton η)
      (by simp)
    obtain ⟨q, hq, hqp, hdq, n, -, L, hn⟩ := exists_normal_le ok ht hα hg 0 hp'
    have hηq := (cond_spec hα hq).2.2.2 η (hdq (hd η rfl))
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, q, hq, (hQn q hq).mpr ⟨n, n.zero_le, L, hn⟩, ⟨_, hηq⟩, p, hp,
      hpW, (B.poset hα).le_trans hqp hpp⟩, hγξ⟩
  obtain ⟨F, hFM, hFf, hFR⟩ := exists_selector_of_definable hI hP hR
    fun ξ hξ ↦ (ZFSet.mem_sep.mp hξ).2
  have hFi := isFunction_of_isFunc hFf
  have hFq {ξ : ZFSet.{u}} (hξ : ξ ∈ I) := apply_mem_codomain hFf hξ
  have hFp {ξ : ZFSet.{u}} (hξ : ξ ∈ I) : ZFSet.pair ξ (apply F ξ) ∈ F :=
    pair_apply_mem hFi ((dom_eq_of_isFunc hFf).symm ▸ hξ)
  have hFn {ξ : ZFSet.{u}} (hξ : ξ ∈ I) : ∃ k L, NormalAt D k L (apply F ξ) :=
    let ⟨n, _, L, h⟩ := (hQn _ (hFq hξ)).mp (hFR ξ hξ).1
    ⟨n, L, h⟩
  have hFη {ξ : ZFSet.{u}} (hξ : ξ ∈ I) : η ∈ dom (apply F ξ) :=
    let ⟨b, _, h⟩ := (hFR ξ hξ).2.1
    mem_dom.mpr ⟨b, h⟩
  -- uncountably many of them have the same last stem
  obtain ⟨S, hS, C, hC, hCc, hS1, hS2⟩ := exists_stem_code ok B hη hηT
  have hSF : Definable2 N.carrier fun s ξ ↦
      ∃ q ∈ fsDomain N.carrier (insert η η), ZFSet.pair ξ q ∈ F ∧ S s q := by zfdef [hS]
  obtain ⟨s, hs, hu₁⟩ : ∃ s ∈ C, ¬ IsCountableIn N.carrier (ZFSet.sep (fun ξ ↦
      ∃ q ∈ fsDomain N.carrier (insert η η), ZFSet.pair ξ q ∈ F ∧ S s q) I) := by
    by_contra! hno
    refine hIu (isCountableIn_of_cover hC hI hCc hSF hno fun ξ hξ ↦ ?_)
    obtain ⟨s, hs, h⟩ := hS1 _ (hFq hξ) (hFη hξ) (hFn hξ)
    exact ⟨s, hs, _, hFq hξ, hFp hξ, h⟩
  have hI₁ := sep_mem₂ hSF hI (trans hC hs)
  set I₁ := ZFSet.sep (fun ξ ↦
    ∃ q ∈ fsDomain N.carrier (insert η η), ZFSet.pair ξ q ∈ F ∧ S s q) I with hI₁def
  have hI₁I : I₁ ⊆ I := ZFSet.sep_subset
  have hstem {ξ ξ' : ZFSet.{u}} (hξ : ξ ∈ I₁) (hξ' : ξ' ∈ I₁) :
      D.st η (apply (apply F ξ) η) = D.st η (apply (apply F ξ') η) := by
    obtain ⟨h, q, hq, hqF, h1⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨h', q', hq', hqF', h1'⟩ := ZFSet.mem_sep.mp hξ'
    obtain rfl := apply_eq_of_mem hFi hqF
    obtain rfl := apply_eq_of_mem hFi hqF'
    exact hS2 s _ hq _ hq' (hFη h) (hFη h') h1 h1'
  -- the supports of uncountably many of these form a `Δ`-system
  have hαM := B.index_mem hα
  obtain ⟨d, hdM, hdf, hds⟩ := exists_selector_of_definable hI₁ (nsvFinSubsetsIn_mem hαM)
    (P := fun ξ x ↦ ∃ q ∈ fsDomain N.carrier (insert η η), ZFSet.pair ξ q ∈ F ∧ x = dom q)
    (by zfdef) fun ξ hξ ↦ by
      have hq := hFq (hI₁I hξ)
      obtain ⟨hqM, -, -, hfin⟩ := (mem_fsDomain hαM).mp hq
      exact ⟨_, (mem_nsvFinSubsetsIn hαM).mpr ⟨dom_mem hqM, (cond_spec hα hq).2.2.1, hfin⟩,
        _, hq, hFp (hI₁I hξ), rfl⟩
  have hda {ξ : ZFSet.{u}} (hξ : ξ ∈ I₁) : apply d ξ = dom (apply F ξ) := by
    obtain ⟨q, -, hqF, h⟩ := hds ξ hξ
    rw [h, apply_eq_of_mem hFi hqF]
  obtain ⟨U, hU, hUs, hUu, ρ, -, -, -, hΔ⟩ :=
    exists_uncountable_delta_subset hI₁ hαM hdM hu₁ hdf
  have hUI {ξ : ZFSet.{u}} (hξ : ξ ∈ U) : ξ ∈ I := hI₁I (hUs hξ)
  have hr {ξ ξ' : ZFSet.{u}} (hξ : ξ ∈ U) (hξ' : ξ' ∈ U) (hne : ξ ≠ ξ') :
      dom (apply F ξ) ∩ dom (apply F ξ') = ρ := by
    rw [← hda (hUs hξ), ← hda (hUs hξ')]
    exact hΔ ξ hξ ξ' hξ' hne
  obtain ⟨x, hx, y, hy, hxy⟩ := exists_ne_of_uncountable hU hUu
  have hρ {ξ : ZFSet.{u}} (hξ : ξ ∈ U) : ρ ⊆ dom (apply F ξ) := fun γ hγ ↦ by
    obtain ⟨ξ', hξ', hne⟩ : ∃ ξ' ∈ U, ξ ≠ ξ' := by
      by_cases h : ξ = x
      exacts [⟨y, hy, h ▸ hxy⟩, ⟨x, hx, h⟩]
    exact (ZFSet.mem_inter.mp (hr hξ hξ' hne ▸ hγ)).1
  obtain ⟨β, hβ⟩ := exists_isRootStage (D := D) (B := B) hη hηT (hFq (hUI hx))
    (hFn (hUI hx)) (hFn (hUI hy)) (hr hx hy hxy)
  have hβα : β ⊆ insert η η := fun _ h ↦ ZFSet.mem_insert_of_mem _ (hβ.subset h)
  have hβM := B.index_mem hβ.index
  -- the restrictions of these conditions to the stage `β`
  have hRβ : Definable2 N.carrier fun ξ q ↦ ξ ∈ U ∧
      ∃ p ∈ fsDomain N.carrier (insert η η), ZFSet.pair ξ p ∈ F ∧ q = restrict p β := by zfdef
  refine ⟨β, hβ.index, hβ.subset, _, pairSep_mem hRβ hO (fsDomain_mem hβM), pairSep_subset,
    fun γ hγ ↦ ?_, fun m hm c q hne hcq r hrd hrq ↦ ?_⟩
  · obtain ⟨ξ, hξ, hγξ⟩ := unbounded_of_uncountable_aleph1 hU (fun _ h ↦ hIO (hUI h)) hUu _ hγ
    have hq := Book.restrict_mem_domain hα hβ.index hβα (hFq (hUI hξ))
    exact ⟨ξ, hIO (hUI hξ), _, hq, hγξ, pair_mem_pairSep.mpr ⟨hIO (hUI hξ), hq, hξ, _,
      hFq (hUI hξ), hFp (hUI hξ), rfl⟩⟩
  have hv' (v : ℕ) (h : v < m) : c v ∈ U ∧ q v = restrict (apply F (c v)) β := by
    obtain ⟨-, -, hξ, p, -, hpF, h⟩ := pair_mem_pairSep.mp (hcq v h)
    exact ⟨hξ, h.trans (apply_eq_of_mem hFi hpF ▸ rfl)⟩
  have hc (v : ℕ) (h : v < m) := (hv' v h).1
  have hrc (v : ℕ) (h : v < m) :
      ZFSet.pair r (restrict (apply F (c v)) β) ∈ fsIterLe N.carrier B.f β :=
    (hv' v h).2 ▸ hrq v h
  have hn' (v : ℕ) (h : v < m) := hFn (hUI (hc v h))
  choose! k L hnk using hn'
  have hk (v : ℕ) (h : v < m) : k v = k 0 := by
    have h1 := (hnk v h).stem η (hFη (hUI (hc v h))) hηT
    rw [hstem (hUs (hc v h)) (hUs (hc 0 hm))] at h1
    exact h1.unique ((hnk 0 hm).stem η (hFη (hUI (hc 0 hm))) hηT)
  obtain ⟨t, htd, h⟩ := exists_below (p := fun v ↦ apply F (c v)) (L := L) (k := k 0) ok ht hη hηT
    (fun γ hγ ↦ hg γ (ZFSet.mem_insert_of_mem _ hγ)) hβ hrd hm (fun v h ↦ hFq (hUI (hc v h)))
    (fun v h ↦ hk v h ▸ hnk v h) (fun v h ↦ hFη (hUI (hc v h)))
    (fun v h ↦ hstem (hUs (hc v h)) (hUs (hc 0 hm))) (fun v h ↦ hρ (hc v h))
    (fun v h v' h' hne' ↦ hr (hc v h) (hc v' h')
      (hne v h v' h' hne')) hrc
  refine ⟨t, htd, fun v hvm ↦ ?_⟩
  have hcI := hUI (hc v hvm)
  obtain ⟨-, -, p, hp, hpW, hqp⟩ := hFR _ hcI
  exact ⟨p, hp, hpW, (B.poset hα).le_trans ((h v hvm).le ht hα htd (hFq hcI)) hqp⟩

/-- A stage in `D.T` keeps the iteration filling. -/
theorem fillsRel_tower (ok : D.Ok N.carrier) (ht : IsTower D B) (hηT : η ∈ D.T)
    (hf : IsFunction f) (ih : ∀ β, B.Index β → β ⊆ η → FillsRel N.carrier (aleph1In N.carrier) f
      (fsDomain N.carrier β) (fsIterLe N.carrier B.f β)) :
    FillsRel N.carrier (aleph1In N.carrier) f (fsDomain N.carrier (insert η η))
      (fsIterLe N.carrier B.f (insert η η)) := by
  intro W hW _ hu κ hκ
  obtain ⟨β, hβ, hβη, V, hV, hVs, hVu, h⟩ := exists_amalgam_family ok ht hηT hW hu
  obtain ⟨n, hn, hκn, r, hrd, hv⟩ := ih β hβ hβη V hV hVs hVu κ hκ
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have hm : 0 < m := by
    rcases Nat.eq_zero_or_pos m with rfl | h
    exacts [(ZFSet.notMem_empty _ hκn).elim, h]
  have hv' (v : ℕ) (h : v < m) := hv _ ((zfNat_mem_zfNat_iff v m).mpr h)
  choose! c hc q hq hcq hval hrq using hv'
  obtain ⟨t, htd, ht⟩ := h m hm c q (fun v h v' h' hne he ↦
    hne (zfNat_injective (hf.2 _ _ _ (hval v h) (he ▸ hval v' h')))) hcq r hrd hrq
  refine ⟨_, hn, hκn, t, htd, fun v hvm ↦ ?_⟩
  obtain ⟨v, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hvm)
  replace hvm := (zfNat_mem_zfNat_iff v m).mp hvm
  obtain ⟨p, hp, hpW, htp⟩ := ht v hvm
  exact ⟨c v, hc v hvm, p, hp, hpW, hval v hvm, htp⟩

/-- If the iterands at the free stages keep the iteration filling, then all stages of the iteration
are filling. -/
theorem fillsRel_stages (ok : D.Ok N.carrier) (ht : IsTower D B) (hf : IsFunction f)
    (h : Fills N.carrier (aleph1In N.carrier) f)
    (hs : ∀ β ∈ aleph2In N.carrier, β ∉ D.T → B.Good β →
      StageFills N.carrier f β (fsIterLe N.carrier B.f β) (apply B.f β)) {α : ZFSet.{u}}
    (hα : B.Index α) : FillsRel N.carrier (aleph1In N.carrier) f (fsDomain N.carrier α)
      (fsIterLe N.carrier B.f α) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    have hαo := B.index_ordinal hα
    have hαs := B.index_subset hα
    by_cases h0 : α = ∅
    · subst h0
      exact fillsRel_zero B.mem B.func hα h
    by_cases hl : ∀ β ∈ α, insert β β ∈ α
    · exact fillsRel_limit B.mem B.func hf hα h0 hl fun β hβ ↦ ih β hβ (B.index_of_mem hα hβ)
    push Not at hl
    obtain ⟨β, hβ, hβα⟩ := hl
    have hβ2 := hαs hβ
    have he : α = insert β β := by
      rcases (B.index_ordinal (B.index_succ hβ2)).mem_trichotomous hαo with h | h | h
      · exact (hβα h).elim
      · exact h.symm
      · rcases ZFSet.mem_insert_iff.mp h with h | h
        · exact (ZFSet.mem_irrefl β (h ▸ hβ)).elim
        · exact (ZFSet.mem_irrefl α (hαo.isTransitive _ hβ h)).elim
    subst he
    have hβi := B.index_lt hβ2
    by_cases hT : β ∈ D.T
    · refine fillsRel_tower ok ht hT hf fun γ hγ hγβ ↦ ih γ ?_ hγ
      rcases (B.index_ordinal hγ).mem_trichotomous (B.index_ordinal hβi) with h | rfl | h
      · exact ZFSet.mem_insert_of_mem _ h
      · exact ZFSet.mem_insert _ _
      · exact (ZFSet.mem_irrefl _ (hγβ h)).elim
    · exact fillsRel_succ B.mem B.func hβ2 (ih β hβ hβi) (hs β hβ2 hT)

end TopologyByExample.Forcing.MixedTower
