/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Antichains
public import TopologyByExample.Forcing.CoherentTree.ProductChain
public import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.CoherentTree.Skeleton
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.CoherentTree.Branches

/-!
# Posets with a ccc square add no uncountable chains to Souslin trees

Let `T` be a Souslin tree and let `Q` be a poset whose square is ccc. Then `T` has no uncountable
chain in the extension by `Q`. Otherwise there are, for each countable ordinal `δ`, two conditions
which put two incomparable nodes into the chain, where the nodes have the same predecessors up to
the level `δ`. Countably many of these pairs of conditions suffice to be compatible with all
others. If `δ` is larger than the heights of the nodes for these countably many pairs then the pair
for `δ` is incompatible with them.

So in the extension the strict order of `T` is a tree order without uncountable chains
(`thinOrder_extend`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.KeptPair

open TransitiveModel CoherentTree

/-- All elements of the domain of `t` belong to `δ`. -/
private def Low (O t δ : ZFSet.{u}) : Prop :=
  ∀ b ∈ O, ∀ c ∈ zfNat.{u} 2, ZFSet.pair b c ∈ t → b ∈ δ

/-- The domain of `t` contains `δ`. -/
private def High (t δ : ZFSet.{u}) : Prop :=
  ∀ b ∈ δ, ∃ c ∈ zfNat.{u} 2, ZFSet.pair b c ∈ t

section Tree

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T s t x δ : ZFSet.{u}}

private theorem below (hTN : T ∈ N) (hT : IsBinarySouslinTreeIn N T)
    (hs : s ∈ T) (ht : t ∈ T) (hx : x ∈ T) (hsx : s ⊆ x) (htx : t ⊆ x) : s ⊆ t ∨ t ⊆ s :=
  b3_souslin_compat_comparable hTN hT ⟨x, hx,
    (b3SouslinTreePoset_le_iff hTN hT).mpr ⟨hx, hs, hsx⟩,
    (b3SouslinTreePoset_le_iff hTN hT).mpr ⟨hx, ht, htx⟩⟩

private theorem subset_of_low (hT : IsBinarySouslinTreeIn N T) (hs : s ∈ T)
    (h : s ⊆ t ∨ t ⊆ s) (hl : Low (aleph1In N) s δ) (hh : High t δ) : s ⊆ t := by
  rcases h with h | h
  · exact h
  intro z hz
  obtain ⟨α, hα, hf⟩ := hT.1 s hs
  obtain ⟨b, hb, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  obtain ⟨c', -, h'⟩ := hh b (hl b (isOrdinal_aleph1In.isTransitive _ hα hb) c hc hz)
  exact (isFunction_of_isFunc hf).2 _ _ _ hz (h h') ▸ h'

private theorem exists_height (hT : IsBinarySouslinTreeIn N T) (hs : s ∈ T) :
    ∃ α ∈ aleph1In N, Low (aleph1In N) s α ∧ High s α := by
  obtain ⟨α, hα, hf⟩ := hT.1 s hs
  refine ⟨α, hα, fun b _ c _ h ↦ (ZFSet.pair_mem_prod.mp (hf.1 h)).1, fun b hb ↦ ?_⟩
  obtain ⟨c, hc, -⟩ := hf.2 b hb
  exact ⟨c, (ZFSet.pair_mem_prod.mp (hf.1 hc)).2, hc⟩

private theorem Low.mono {O δ' : ZFSet.{u}} (h : Low O t δ) (hs : δ ⊆ δ') : Low O t δ' :=
  fun b hb c hc hz ↦ hs (h b hb c hc hz)

private theorem High.mono {δ' : ZFSet.{u}} (h : High t δ) (hs : δ' ⊆ δ) : High t δ' :=
  fun b hb ↦ h b (hs hb)

private theorem exists_sup {α β : ZFSet.{u}} (hα : α ∈ aleph1In N) (hβ : β ∈ aleph1In N) :
    ∃ γ ∈ aleph1In N, α ⊆ γ ∧ β ⊆ γ := by
  have ho := isOrdinal_aleph1In (M := N)
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hα) (ho.mem hβ) with h | rfl | h
  exacts [⟨β, hβ, (ho.mem hβ).isTransitive _ h, fun _ h ↦ h⟩, ⟨α, hα, fun _ h ↦ h, fun _ h ↦ h⟩,
    ⟨α, hα, fun _ h ↦ h, (ho.mem hα).isTransitive _ h⟩]

/-- A set of pairwise comparable nodes whose heights belong to a countable set is countable. -/
private theorem countable_of_heights (hT : IsBinarySouslinTreeIn N T) {K : Set ZFSet.{u}}
    [TransitiveModel K] (h1 : aleph1In K = aleph1In N) {C γ : ZFSet.{u}} (hC : C ∈ K)
    (hCT : C ⊆ T) (hc : ∀ s ∈ C, ∀ t ∈ C, s ⊆ t ∨ t ⊆ s) (hγ : γ ∈ aleph1In N)
    (h : ∀ s ∈ C, ∃ α ∈ γ, Low (aleph1In N) s α ∧ High s α) : IsCountableIn K C := by
  have hγK : γ ∈ K := TransitiveModel.trans aleph1In_mem (h1.symm ▸ hγ)
  have h2 : zfNat.{u} 2 ∈ K := trans omega_mem (zfNat_mem_omega 2)
  have hO : aleph1In N ∈ K := h1 ▸ aleph1In_mem
  generalize hOe : aleph1In N = O at *
  refine SouslinPair.countable_of_relation hC hγK (isCountableIn_of_mem_aleph1In (h1.symm ▸ hγ))
    (R := fun s α ↦ Low O s α ∧ High s α) (by unfold Low High; zfdef) h
      fun s hs t ht α _ h h' ↦ ?_
  subst hOe
  exact subset_antisymm (subset_of_low hT (hCT hs) (hc s hs t ht) h.1 h'.2)
    (subset_of_low hT (hCT ht) (hc t ht s hs) h'.1 h.2)

/-- A Souslin tree has no uncountable chain. -/
private theorem countable_chain (hTN : T ∈ N) (hT : IsBinarySouslinTreeIn N T) {C : ZFSet.{u}}
    (hC : C ∈ N) (hCT : C ⊆ T) (hc : ∀ s ∈ C, ∀ t ∈ C, s ⊆ t ∨ t ⊆ s) : IsCountableIn N C := by
  by_contra hu
  let B := ZFSet.sep (fun t ↦ ∃ x ∈ C, t ⊆ x) T
  have hB : B ∈ N := sep_mem_of_definable (by zfdef) hTN
  have hbr : IsBranch N T {t | t ∈ B} := by
    refine ⟨fun s hs ↦ (ZFSet.mem_sep.mp hs).1, fun s hs t ht ↦ ?_, fun s hs t ht h ↦ ?_,
      fun α hα ↦ ?_⟩
    · obtain ⟨hs, x, hx, hsx⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨ht, y, hy, hty⟩ := ZFSet.mem_sep.mp ht
      rcases hc x hx y hy with h | h
      · exact below hTN hT hs ht (hCT hy) (fun _ hz ↦ h (hsx hz)) hty
      · exact below hTN hT hs ht (hCT hx) hsx fun _ hz ↦ h (hty hz)
    · obtain ⟨-, x, hx, hsx⟩ := ZFSet.mem_sep.mp hs
      exact ZFSet.mem_sep.mpr ⟨ht, x, hx, fun _ hz ↦ hsx (h hz)⟩
    by_contra! hno
    refine hu (countable_of_heights hT rfl hC hCT hc hα fun s hs ↦ ?_)
    obtain ⟨β, hβ, h1, h2⟩ := exists_height hT (hCT hs)
    refine ⟨β, ?_, h1, h2⟩
    have ho := isOrdinal_aleph1In (M := N)
    have hd (h : α ⊆ β) : False := hno s (ZFSet.mem_sep.mpr ⟨hCT hs, s, hs, fun _ h ↦ h⟩)
      fun a ha ↦ by
        obtain ⟨c, -, h'⟩ := h2 a (h ha)
        exact mem_dom.mpr ⟨c, h'⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hβ) (ho.mem hα) with h | rfl | h
    exacts [h, (hd fun _ h ↦ h).elim, (hd ((ho.mem hβ).isTransitive _ h)).elim]
  obtain ⟨p, hp, hpB⟩ := (hbr.isGeneric hTN hT).meets_dense (T \ B) (sdiff_mem hTN hB) fun p hp ↦ by
    have hz : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (show 0 < 2 by decide)
    have ho : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by decide)
    have h0 := hT.2.2.2.1 p hp _ hz
    have h1 := hT.2.2.2.1 p hp _ ho
    have hs {c} (h : insert (ZFSet.pair (dom p) c) p ∈ T) :
        (b3SouslinTreePoset T hTN hT).Le (insert (ZFSet.pair (dom p) c) p) p :=
      (b3SouslinTreePoset_le_iff hTN hT).mpr ⟨h, hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩
    by_cases h0B : insert (ZFSet.pair (dom p) ∅) p ∈ B
    · refine ⟨_, ZFSet.mem_sdiff.mpr ⟨h1, fun h1B ↦ ?_⟩, hs h1⟩
      obtain ⟨-, x, hx, h0x⟩ := ZFSet.mem_sep.mp h0B
      obtain ⟨-, y, hy, h1y⟩ := ZFSet.mem_sep.mp h1B
      have key {w} (hw : w ∈ T) (h0w : ZFSet.pair (dom p) ∅ ∈ w)
          (h1w : ZFSet.pair (dom p) (zfNat.{u} 1) ∈ w) : False := by
        obtain ⟨α, -, hf⟩ := hT.1 w hw
        have := (isFunction_of_isFunc hf).2 _ _ _ h0w h1w
        exact zfNat_ne_of_ne (show 0 ≠ 1 by decide) this
      have h0x := h0x (ZFSet.mem_insert _ _)
      have h1y := h1y (ZFSet.mem_insert _ _)
      exact (hc x hx y hy).elim (fun h ↦ key (hCT hy) (h h0x) h1y)
        fun h ↦ key (hCT hx) h0x (h h1y)
    · exact ⟨_, ZFSet.mem_sdiff.mpr ⟨h0, h0B⟩, hs h0⟩
  exact (ZFSet.mem_sdiff.mp hpB).2 hp

/-- The combinatorial part: no monotone relation between conditions and nodes describes an
uncountable chain below `p`. -/
private theorem false_of_chain (hTN : T ∈ N) (hT : IsBinarySouslinTreeIn N T) {Q : ForcingPoset N}
    (hQ : HasCCC N (b3ProdPoset Q Q)) {p E : ZFSet.{u}} (hp : p ∈ Q.P) (hE : E ∈ N)
    (hm : ∀ u v s, Q.Le v u → ZFSet.pair u s ∈ E → ZFSet.pair v s ∈ E)
    (hc : ∀ u ∈ Q.P, Q.Le u p → ∀ s ∈ T, ∀ t ∈ T, ZFSet.pair u s ∈ E → ZFSet.pair u t ∈ E →
      s ⊆ t ∨ t ⊆ s)
    (hu : ∀ γ ∈ aleph1In N, ∀ u ∈ Q.P, Q.Le u p → ∃ v ∈ Q.P, Q.Le v u ∧ ∃ s ∈ T, High s γ ∧
      ZFSet.pair v s ∈ E) : False := by
  have hO := aleph1In_mem (M := N)
  have h2 : zfNat.{u} 2 ∈ N := trans omega_mem (zfNat_mem_omega 2)
  have hpN := trans Q.P_mem hp
  have hQP := Q.P_mem
  have hQl := Q.le_mem
  let O := aleph1In N
  have hON : O ∈ N := hO
  -- two conditions which split above the level `δ`
  have hsplit : ∀ δ ∈ aleph1In N, ∃ u ∈ Q.P, Q.Le u p ∧ ∃ v ∈ Q.P, Q.Le v p ∧ ∃ s ∈ T, ∃ t ∈ T,
      ZFSet.pair u s ∈ E ∧ ZFSet.pair v t ∈ E ∧ ¬ s ⊆ t ∧ ¬ t ⊆ s ∧ High s δ ∧ High t δ ∧
        ∀ x ∈ T, Low (aleph1In N) x δ → (x ⊆ s ↔ x ⊆ t) := by
    intro δ hδ
    by_contra! hno
    have hδN := trans hO hδ
    obtain ⟨u₀, hu₀, hup, s₀, hs₀, hsδ, hus⟩ := hu δ hδ p hp (Q.le_refl p hp)
    let B := ZFSet.sep (fun s ↦ High s δ ∧ ∃ u ∈ Q.P, ZFSet.pair u u₀ ∈ Q.le ∧
      ZFSet.pair u s ∈ E) T
    have hu₀N := trans Q.P_mem hu₀
    have hB : B ∈ N := sep_mem_of_definable (by unfold High; zfdef) hTN
    have hlow {s x : ZFSet.{u}} (hs : s ∈ B) (hx : x ∈ T) (hxl : Low (aleph1In N) x δ) :
        x ⊆ s ↔ x ⊆ s₀ := by
      obtain ⟨hsT, hsh, u, hu, huu, hus'⟩ := ZFSet.mem_sep.mp hs
      have h := hc u hu (Q.le_trans huu hup) s hsT s₀ hs₀ hus' (hm _ _ _ huu hus)
      constructor <;> intro hxs <;> rcases h with h | h
      · exact fun z hz ↦ h (hxs hz)
      · exact subset_of_low hT hx (below hTN hT hx hs₀ hsT hxs h) hxl hsδ
      · exact subset_of_low hT hx (below hTN hT hx hsT hs₀ hxs h) hxl hsh
      · exact fun z hz ↦ h (hxs hz)
    have hBc : ∀ s ∈ B, ∀ t ∈ B, s ⊆ t ∨ t ⊆ s := by
      intro s hs t ht
      by_contra! hst
      obtain ⟨hsT, hsh, u, hu, huu, hus'⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨htT, hth, v, hv, hvu, hvt⟩ := ZFSet.mem_sep.mp ht
      obtain ⟨x, hx, hxl, h⟩ := hno u hu (Q.le_trans huu hup) v hv (Q.le_trans hvu hup) s hsT t htT
        hus' hvt hst.1 hst.2 hsh hth
      have h' := (hlow hs hx hxl).trans (hlow ht hx hxl).symm
      tauto
    have hBu : IsCountableIn N B := countable_chain hTN hT hB ZFSet.sep_subset hBc
    obtain ⟨α, hα, hαB⟩ := exists_countable_bound hB hBu
      (R := fun s α ↦ Low O s α) (by unfold Low; zfdef) fun s hs ↦ by
        obtain ⟨α, hα, h, -⟩ := exists_height hT (ZFSet.mem_sep.mp hs).1
        exact ⟨α, hα, h⟩
    obtain ⟨γ, hγ, h1, h2⟩ := exists_sup hα hδ
    obtain ⟨v, hv, hvu, s, hs, hsγ, hvs⟩ := hu γ hγ u₀ hu₀ hup
    obtain ⟨β, hβ, hsβ⟩ := hαB s (ZFSet.mem_sep.mpr ⟨hs, hsγ.mono h2, v, hv, hvu, hvs⟩)
    obtain ⟨c, hc, h⟩ := hsγ β (h1 hβ)
    exact ZFSet.mem_irrefl β (hsβ β (isOrdinal_aleph1In.isTransitive _ hα hβ) c hc h)
  -- the pairs of conditions with incomparable nodes
  let W (a δ : ZFSet.{u}) : Prop := ∃ u ∈ Q.P, ∃ v ∈ Q.P, a = ZFSet.pair u v ∧
    ZFSet.pair u p ∈ Q.le ∧ ZFSet.pair v p ∈ Q.le ∧ ∃ s ∈ T, ∃ t ∈ T, ZFSet.pair u s ∈ E ∧
      ZFSet.pair v t ∈ E ∧ ¬ s ⊆ t ∧ ¬ t ⊆ s ∧ Low O s δ ∧ Low O t δ
  have hW : Definable2 N W := by
    unfold W Low
    zfdef
  let Z := ZFSet.sep (fun a ↦ ∃ δ ∈ O, W a δ) (ZFSet.prod Q.P Q.P)
  have hZ : Z ∈ N := sep_mem_of_definable (by zfdef [hW]) (prod_mem hQP hQP)
  have hZi {u v s t : ZFSet.{u}} (hu : u ∈ Q.P) (hv : v ∈ Q.P) (hup : Q.Le u p) (hvp : Q.Le v p)
      (hs : s ∈ T) (ht : t ∈ T) (h : ZFSet.pair u s ∈ E) (h' : ZFSet.pair v t ∈ E)
      (h1 : ¬ s ⊆ t) (h2 : ¬ t ⊆ s) : ZFSet.pair u v ∈ Z := by
    obtain ⟨α, hα, h3, -⟩ := exists_height hT hs
    obtain ⟨β, hβ, h4, -⟩ := exists_height hT ht
    obtain ⟨γ, hγ, h5, h6⟩ := exists_sup hα hβ
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩, γ, hγ, u, hu, v, hv, rfl, hup, hvp,
      s, hs, t, ht, h, h', h1, h2, h3.mono h5, h4.mono h6⟩
  obtain ⟨A, hA, hAZ, hAm⟩ := exists_max_antichain_in_subset (b3ProdPoset Q Q) hZ
    ZFSet.sep_subset
  obtain ⟨hAN, hAa⟩ := (mem_antichainsIn _).mp hA
  obtain ⟨α, hα, hαA⟩ := exists_countable_bound hAN (hQ A hAN hAa) hW fun a ha ↦
    (ZFSet.mem_sep.mp (hAZ ha)).2
  obtain ⟨u, hu', hup, v, hv, hvp, s, hs, t, ht, hus, hvt, h1, h2, hsα, htα, hlow⟩ := hsplit α hα
  obtain ⟨a, ha, hcomp⟩ := hAm _ (hZi hu' hv hup hvp hs ht hus hvt h1 h2)
  obtain ⟨δ, hδ, u', hu'', v', hv', rfl, -, -, s', hs', t', ht', hus', hvt', h3, h4, hsl, htl⟩ :=
    hαA a ha
  have hδα := (isOrdinal_aleph1In.mem hα).isTransitive _ hδ
  obtain ⟨⟨r, hr, hru, hru'⟩, r', hr', hrv, hrv'⟩ :=
    (b3ProdPoset_compat_iff hu' hv hu'' hv').mp hcomp
  have h5 : s' ⊆ s := subset_of_low hT hs' (hc r hr (Q.le_trans hru hup) s' hs' s hs
    (hm _ _ _ hru' hus') (hm _ _ _ hru hus)) (hsl.mono hδα) hsα
  have h6 : t' ⊆ t := subset_of_low hT ht' (hc r' hr' (Q.le_trans hrv hvp) t' ht' t ht
    (hm _ _ _ hrv' hvt') (hm _ _ _ hrv hvt)) (htl.mono hδα) htα
  exact (below hTN hT hs' ht' ht ((hlow s' hs' (hsl.mono hδα)).mp h5) h6).elim h3 h4

end Tree

/-- A set of pairwise comparable nodes of a Souslin tree in the extension by a poset with a ccc
square is countable. -/
theorem countable_chain_extend {N : CTM.{u}} {T : ZFSet.{u}} (hTN : T ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier T) {Q : ForcingPoset N.carrier}
    (hQc : HasCCC N.carrier Q) (hQ : HasCCC N.carrier (b3ProdPoset Q Q)) {H : Set ZFSet.{u}}
    (hH : IsGeneric Q H) {C : ZFSet.{u}} (hC : C ∈ (N.extend Q hH).carrier) (hCT : C ⊆ T)
    (hc : ∀ s ∈ C, ∀ t ∈ C, s ⊆ t ∨ t ⊆ s) : IsCountableIn (N.extend Q hH).carrier C := by
  by_contra hu
  have h1 : aleph1In (N.extend Q hH).carrier = aleph1In N.carrier := ccc_aleph1In_eq N Q hQc hH
  obtain ⟨E, hE, hm, hEC⟩ := exists_decisions N Q hH hC hTN
  have hO := aleph1In_mem (M := N.carrier)
  have h2 : zfNat.{u} 2 ∈ N.carrier := trans omega_mem (zfNat_mem_omega 2)
  have hQP := Q.P_mem
  have hQl := Q.le_mem
  -- a condition below which the forced nodes are comparable
  let I (u : ZFSet.{u}) : Prop := ∃ s ∈ T, ∃ t ∈ T, ZFSet.pair u s ∈ E ∧ ZFSet.pair u t ∈ E ∧
    ¬ s ⊆ t ∧ ¬ t ⊆ s
  have hI : Definable1 N.carrier I := by
    unfold I
    zfdef
  have hdec {J : ZFSet.{u} → Prop} (hJ : Definable1 N.carrier J) :
      ∃ u ∈ H, J u ∨ ∀ v ∈ Q.P, ZFSet.pair v u ∈ Q.le → ¬ J v := by
    obtain ⟨u, hu, h, -⟩ := hH.meets_definable_denseBelow hH.one_mem
      (Q := fun u ↦ J u ∨ ∀ v ∈ Q.P, ZFSet.pair v u ∈ Q.le → ¬ J v) (by zfdef [hJ])
        fun q hq _ ↦ by
          by_cases h : ∃ v ∈ Q.P, ZFSet.pair v q ∈ Q.le ∧ J v
          · obtain ⟨v, hv, hvq, h⟩ := h
            exact ⟨v, hv, hvq, .inl h⟩
          · push Not at h
            exact ⟨q, hq, Q.le_refl q hq, .inr h⟩
    exact ⟨u, hu, h⟩
  obtain ⟨p₁, hp₁, h₁⟩ := hdec hI
  have h₁ := h₁.resolve_left fun ⟨s, hs, t, ht, h, h', h3, h4⟩ ↦
    (hc s ((hEC s hs).mpr ⟨p₁, hp₁, h⟩) t ((hEC t ht).mpr ⟨p₁, hp₁, h'⟩)).elim h3 h4
  -- a condition below which nodes of all heights can be forced
  let J (u : ZFSet.{u}) : Prop := ∃ γ ∈ aleph1In N.carrier, ∀ v ∈ Q.P, ZFSet.pair v u ∈ Q.le →
    ∀ s ∈ T, High s γ → ZFSet.pair v s ∉ E
  have hJ : Definable1 N.carrier J := by
    unfold J High
    zfdef
  obtain ⟨p₂, hp₂, h₂⟩ := hdec hJ
  have h₂ := h₂.resolve_left fun ⟨γ, hγ, h⟩ ↦ hu <| countable_of_heights hT h1 hC hCT hc hγ
    fun s hs ↦ by
      obtain ⟨α, hα, h3, h4⟩ := exists_height hT (hCT hs)
      refine ⟨α, ?_, h3, h4⟩
      have ho := isOrdinal_aleph1In (M := N.carrier)
      by_contra hαγ
      have hγα : γ ⊆ α := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hα) (ho.mem hγ) with h | rfl | h
        exacts [(hαγ h).elim, fun _ h ↦ h, (ho.mem hα).isTransitive _ h]
      obtain ⟨q, hq, hqs⟩ := (hEC s (hCT hs)).mp hs
      obtain ⟨r, hr, hrp, hrq⟩ := hH.directed hp₂ hq
      exact h r (hH.subset hr) hrp s (hCT hs) (h4.mono hγα) (hm _ _ _ hrq hqs)
  obtain ⟨p, hp, hpp₁, hpp₂⟩ := hH.directed hp₁ hp₂
  refine false_of_chain hTN hT hQ (hH.subset hp) hE hm (fun u hu hup s hs t ht h h' ↦ ?_)
    fun γ hγ u hu hup ↦ ?_
  · by_contra! hst
    exact h₁ u hu (Q.le_trans hup hpp₁) ⟨s, hs, t, ht, h, h', hst.1, hst.2⟩
  · by_contra! hno
    exact h₂ u hu (Q.le_trans hup hpp₂) ⟨γ, hγ, hno⟩

/-- The strict order of a tree of sequences. -/
noncomputable def treeOrder (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun s t ↦ s ⊆ t ∧ s ≠ t) T T

theorem mem_treeOrder {T s t : ZFSet.{u}} :
    ZFSet.pair s t ∈ treeOrder T ↔ s ∈ T ∧ t ∈ T ∧ s ⊆ t ∧ s ≠ t := by
  refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ ?_, fun ⟨h1, h2, h⟩ ↦
    ⟨s, h1, t, h2, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hb, h⟩

theorem treeOrder_mem {N : Set ZFSet.{u}} [TransitiveModel N] {T : ZFSet.{u}} (hT : T ∈ N) :
    treeOrder T ∈ N := pairSep_mem (by zfdef) hT hT

/-- The strict order of a Souslin tree has no uncountable chain in the extension by a poset with a
ccc square. -/
theorem thinOrder_extend {N : CTM.{u}} {T : ZFSet.{u}} (hTN : T ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier T) {Q : ForcingPoset N.carrier}
    (hQc : HasCCC N.carrier Q) (hQ : HasCCC N.carrier (b3ProdPoset Q Q)) {H : Set ZFSet.{u}}
    (hH : IsGeneric Q H) : ThinOrder (N.extend Q hH).carrier T (treeOrder T) := by
  have hs : N.carrier ⊆ (N.extend Q hH).carrier := subset_genericExtension _ hH.one_mem
  have h1 : aleph1In (N.extend Q hH).carrier = aleph1In N.carrier := ccc_aleph1In_eq N Q hQc hH
  refine ⟨fun x h ↦ (mem_treeOrder.mp h).2.2.2 rfl, fun x y z h h' ↦ ?_, fun x y z h h' ↦ ?_,
    fun y hy ↦ ?_, fun C hC hCT h ↦ countable_chain_extend hTN hT hQc hQ hH hC hCT
      fun s hs t ht ↦ ?_⟩
  · obtain ⟨hx, hy, h2, h3⟩ := mem_treeOrder.mp h
    obtain ⟨-, hz, h4, h5⟩ := mem_treeOrder.mp h'
    refine mem_treeOrder.mpr ⟨hx, hz, fun _ h ↦ h4 (h2 h), fun he ↦ h3 ?_⟩
    subst he
    exact subset_antisymm h2 h4
  · obtain ⟨hx, hz, h2, -⟩ := mem_treeOrder.mp h
    obtain ⟨hy, -, h4, -⟩ := mem_treeOrder.mp h'
    by_cases he : x = y
    · exact .inl he
    · exact .inr ((below hTN hT hx hy hz h2 h4).imp (fun h ↦ mem_treeOrder.mpr ⟨hx, hy, h, he⟩)
        fun h ↦ mem_treeOrder.mpr ⟨hy, hx, h, Ne.symm he⟩)
  · obtain ⟨α, hα, hl, -⟩ := exists_height hT hy
    have hsα := isLimitOrdinal_aleph1In.2.2 α hα
    have hTK := hs hTN
    have hyK := hs (trans hTN hy)
    have hDK := treeOrder_mem hTK
    refine countable_of_heights hT h1 (sep_mem_of_definable (by zfdef) hTK) ZFSet.sep_subset
      (fun s hs t ht ↦ ?_) hsα fun s hs ↦ ?_
    · obtain ⟨hs, hsy⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨ht, hty⟩ := ZFSet.mem_sep.mp ht
      exact below hTN hT hs ht hy (mem_treeOrder.mp hsy).2.2.1 (mem_treeOrder.mp hty).2.2.1
    · obtain ⟨hs, hsy⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨β, hβ, h3, h4⟩ := exists_height hT hs
      refine ⟨β, ?_, h3, h4⟩
      have ho := isOrdinal_aleph1In (M := N.carrier)
      rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hβ) (ho.mem hα) with h | h | h
      · exact ZFSet.mem_insert_of_mem _ h
      · exact h ▸ ZFSet.mem_insert _ _
      · obtain ⟨c, hc, h⟩ := h4 α h
        exact (ZFSet.mem_irrefl α (hl α hα c hc ((mem_treeOrder.mp hsy).2.2.1 h))).elim
  · by_cases he : s = t
    · exact .inl (he ▸ fun _ h ↦ h)
    · exact (h s hs t ht he).imp (fun h ↦ (mem_treeOrder.mp h).2.2.1)
        fun h ↦ (mem_treeOrder.mp h).2.2.1

end TopologyByExample.Forcing.KeptPair
