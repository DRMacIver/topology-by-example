/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductScale
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductChain

/-!
# A product bound from one supercompact cardinal

Let `κ` be supercompact in a countable transitive model `M`, and let `ν` be the successor of
`2 ^ κ` in `M`. In a forcing extension of `M` there is an increasing sequence of regular
uncountable cardinals `L n < ν` such that every family of `ν` functions in the product of the
`L n` has an upper bound modulo finite sets. The cardinal `ν` is regular in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel OpenSplit

/-- Forcing with the `ν`-chain condition preserves regular cardinals from `ν` on. -/
theorem regular_of_chain {M : CTM.{u}} {P : ForcingPoset M.carrier} {ν θ : ZFSet.{u}}
    (hν : ν ∈ M.carrier) (hr : IsRegularUncountableIn M.carrier ν)
    (hc : HasKappaCC M.carrier P ν) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hθ : θ ∈ M.carrier) (hθr : IsRegularCardinalIn M.carrier θ) (hs : ν ⊆ θ) :
    IsRegularCardinalIn (M.extend P hG).carrier θ := by
  refine ⟨hasKappaCC_preserves_cardinals_ge M P hν hr.1 hr.2 hc hG hθ hθr.1 hs, hθr.2.1,
    fun α hα f hf hff ↦ ?_⟩
  have hαM := trans hθ hα
  obtain ⟨F, hF, hFf, hFd, hFs, hFc⟩ := hasKappaCC_approx M P hν hc hG hαM hθ hf hff
  have hω := hs hr.2
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hαM hθ
    (P := fun x β ↦ ∀ y ∈ apply F x, y ∈ β) (by zfdef) fun x hx ↦ by
      obtain ⟨h1, δ, hδ, h2⟩ := hFs x hx
      exact exists_bound_lt_of_regular hθ hθr hω (apply_mem hF (trans hαM hx)) h1 ⟨δ, hs hδ, h2⟩
  obtain ⟨β, hβ, h⟩ := hθr.2.2 α hα g hg hgf
  exact ⟨β, hβ, fun x hx ↦ (hθr.1.1.mem hβ).isTransitive _ (h x hx) (hgs x hx _ (hFc x hx))⟩

/-- A regular uncountable cardinal `ν` and an increasing sequence of regular uncountable cardinals
below `ν` with a bounded product. -/
structure Ground (V : Set ZFSet.{u}) [TransitiveModel V] (ν L : ZFSet.{u}) : Prop where
  nmem : ν ∈ V
  regular : IsRegularUncountableIn V ν
  lmem : L ∈ V
  func : ZFSet.IsFunc ZFSet.omega ν L
  factor : ∀ n ∈ ZFSet.omega, IsRegularUncountableIn V (apply L n)
  increasing : ∀ n ∈ ZFSet.omega, ∀ m ∈ n, apply L m ∈ apply L n
  bound : ProductBoundIn V ν L

/-- The parameters of the forcing from a supercompact cardinal. -/
theorem exists_setup {V : Set ZFSet.{u}} [TransitiveModel V] {κ l : ZFSet.{u}}
    (h : IsSupercompactIn V κ) (hl : l ∈ V) (hr : IsRegularCardinalIn V l) (hκ : κ ∈ l) :
    ∃ S : Setup V, S.κ = κ ∧ S.l = l := by
  have ho := hr.1.1
  obtain ⟨U, hB⟩ := Base.of_supercompact h (insert_mem hl hl) (ZFSet.isOrdinal_succ ho)
    fun x hx ↦ ZFSet.mem_insert_of_mem _ (ho.isTransitive _ hκ hx)
  obtain ⟨T, hT⟩ := hB.exists_types
  exact ⟨⟨κ, insert l l, U, T, l, hB, hT, ZFSet.mem_insert _ _, hr, hκ,
    fun α hα ↦ (ZFSet.mem_insert_iff.1 hα).symm⟩, rfl, rfl⟩

/-- **A bounded product of regular cardinals from one supercompact cardinal.** -/
theorem exists_ground (M : CTM.{u}) {κ : ZFSet.{u}} (h : IsSupercompactIn M.carrier κ) :
    ∃ N : CTM.{u}, M.carrier ⊆ N.carrier ∧ ∃ ν L, Ground N.carrier ν L := by
  have hk := h.1
  have hc : IsCardinalIn M.carrier κ := h.2.2.1.1
  have hw : ZFSet.omega ⊆ κ := h.2.2.1.2.1
  have hW := powersetIn_mem (M := M.carrier) hk
  have hμ := cardIn_mem hW
  have hμc := isCardinalIn_cardIn hW
  have hkW := inj_power hk hc
  have hωW := hasInjectionIn_trans omega_mem hk hW (hasInjectionIn_of_subset omega_mem hw) hkW
  have hν : Setup.big M.carrier κ ∈ M.carrier := cardSuccIn_mem hμ
  obtain ⟨hνr, hνω⟩ := isRegularCardinalIn_cardSuccIn hμ hμc (omega_subset_cardIn hW hωW)
  change IsRegularCardinalIn M.carrier (Setup.big M.carrier κ) at hνr
  change ZFSet.omega ∈ Setup.big M.carrier κ at hνω
  have hκν : κ ∈ Setup.big M.carrier κ := (mem_cardSuccIn_iff hμ hk hc.1).2
    (hasInjectionIn_trans hk hW hμ hkW (hasInjectionIn_cardIn hW))
  have hl := cardSuccIn_mem hν
  have hlr := (isRegularCardinalIn_cardSuccIn hν hνr.1 hνr.2.1).1
  have hνl := mem_cardSuccIn_of_isOrdinal hν hνr.1.1
  obtain ⟨S, hSκ, hSl⟩ := exists_setup h hl hlr (hlr.1.1.mem_trans hκν hνl)
  obtain ⟨G, hG, -⟩ := exists_generic M S.poset S.poset.one_mem_P
  have hchain := S.chain
  rw [hSκ] at hchain
  have hsub : M.carrier ⊆ (M.extend S.poset hG).carrier :=
    subset_genericExtension S.poset hG.one_mem
  obtain ⟨L, hL, s, hLf, hLr, hLi, hs⟩ := S.exists_scale hG
  have hκν' : S.κ ⊆ Setup.big M.carrier κ := hSκ ▸ hνr.1.1.isTransitive _ hκν
  have hpres {θ : ZFSet.{u}} := regular_of_chain (θ := θ) hν ⟨hνr, hνω⟩ hchain hG
  have hbound := (hs _ hκν').bound (hsub S.lV) (hpres S.lV S.reg (hSl ▸
    hlr.1.1.isTransitive _ hνl)) (hSl ▸ hνl) fun n hn ↦ (hLr n hn).1.1.1
  exact ⟨M.extend S.poset hG, hsub, _, L, hsub hν, ⟨hpres hν hνr fun _ h ↦ h, hνω⟩, hL,
    isFunc_mono hLf hκν', fun n hn ↦ S.regular_below hG (apply_mem_codomain hLf hn) (hLr n hn),
    hLi, hbound⟩

end TopologyByExample.Forcing.ProductModel
