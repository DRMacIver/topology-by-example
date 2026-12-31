/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTree.Codes
public import TopologyByExample.Forcing.Poset.Product
public import TopologyByExample.Forcing.Souslin.Poset
import all TopologyByExample.Forcing.SouslinPair.Diamond
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A merging half of a Souslin pair

On the even coordinates of a merging tree we can still merge nodes. Lift the two
nodes, prescribe the desired digits on even coordinates, and choose any available
digit on odd coordinates. This gives a pair of independent trees, the first
admitting the symmetries needed for the orbit construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.OrbitPair

open TransitiveModel OrbitTree SouslinPair

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W c e : ZFSet.{u}}

private theorem lift_even (h : Merging V W) {α s : ZFSet.{u}}
    (hs : s ∈ halves V (double V) W) (hb : Bin α s) :
    ∃ x ∈ W, Bin (double V α) x ∧ Proj (double V) s x := by
  obtain ⟨β, -, hβ, hx⟩ := exists_tight track_even (isBinarySouslinTreeIn_iff.mp h.tree).1 hs
  rwa [← hb.dom_eq, hβ.dom_eq]

private theorem merging_even (h : Merging V W) : Merging V (halves V (double V) W) := by
  refine ⟨halves_mem track_even h.mem, halves_souslin track_even (Set.Subset.refl V) rfl
    h.mem (isBinarySouslinTreeIn_iff.mp h.tree).1 h.tree, ?_⟩
  intro α hα s hs t ht z hz hsb htb hzb hsub
  obtain ⟨x, hx, hxb, hxs⟩ := lift_even h hs hsb
  obtain ⟨y, hy, hyb, hyt⟩ := lift_even h ht htb
  let P (η b : ZFSet.{u}) := ZFSet.pair η b ∈ x ∪ y ∧
    ∀ ξ ∈ α, ZFSet.pair ξ η ∈ doubleGraph V → ZFSet.pair ξ b ∈ z
  have hw {ξ} (hξ : ξ ∈ α) := isOrdinal_aleph1In.isTransitive.mem_trans hξ hα
  have ht (η) (hη : η ∈ double V α) : ∃ b ∈ zfNat 2, P η b := by
    by_cases hev : ∃ ξ ∈ α, ZFSet.pair ξ η ∈ doubleGraph V
    · obtain ⟨ξ, hξ, he⟩ := hev
      obtain rfl := (mem_doubleGraph (hw hξ)).mp he
      obtain ⟨b, hb⟩ := hzb.total hξ
      refine ⟨b, hzb.digit hb, ZFSet.mem_union.mpr
        ((ZFSet.mem_union.mp (hsub hb)).imp (hxs ξ b) (hyt ξ b)), ?_⟩
      intro ζ hζ hd
      rwa [← double_inj (hw hξ) (hw hζ) ((mem_doubleGraph (hw hζ)).mp hd)]
    obtain ⟨b, hb⟩ := hxb.total hη
    exact ⟨b, hxb.digit hb, ZFSet.mem_union.mpr (.inl hb),
      fun ξ hξ he ↦ (hev ⟨ξ, hξ, he⟩).elim⟩
  have hαv := trans aleph1In_mem hα
  have hu := union_mem (trans h.mem hx) (trans h.mem hy)
  have hd := doubleGraph_mem (M := V)
  obtain ⟨v, hv, hvb, hp⟩ := exists_selector_of_definable (trans aleph1In_mem (double_mem hα))
    zfNat_two_mem (P := P) (by unfold P; zfdef) ht
  have hvw : v ∈ W := by
    refine h.merge _ (double_mem hα) _ hx _ hy _ hv hxb hyb hvb ?_
    intro p hpv
    obtain ⟨η, hη, b, -, rfl⟩ := ZFSet.mem_prod.mp (hvb.1 hpv)
    rw [← apply_eq_of_mem (isFunction_of_isFunc hvb) hpv]
    exact (hp η hη).1
  refine mem_halves.mpr ⟨hz, v, hvw, α, hα, α, hα, fun _ hh ↦ hh, hvb, hzb, ?_⟩
  intro ξ b hb
  have hξ := hzb.idx hb
  have he := (hp _ (double_lt hα hξ)).2 ξ hξ ((mem_doubleGraph (hw hξ)).mpr rfl)
  rw [hzb.uniq hb he]
  exact pair_apply_mem_of_isFunc hvb (double_lt hα hξ)

/-- Use the even and odd projections as a single code for a pair of conditions.
Two comparable codes give compatible first coordinates by surjectivity of decoding. -/
private theorem product_ccc (h : Merging V W) (hc : Codes V (halves V (double V) W) c e)
    {S : ZFSet.{u}} (he : S = halves V (fun ξ ↦ insert (double V ξ) (double V ξ)) W)
    (hs : S ∈ V) (ht : IsBinarySouslinTreeIn V S)
    (P : ForcingPoset V) (hP : P.P = aleph1In V) (hR : P.le = order (aleph1In V) e) :
    HasCCC V (prodPoset P (souslinTreePoset S hs ht)) := by
  subst S
  let E := ZFSet.pairSep (Lies V (double V)) (halves V (double V) W) W
  let O := ZFSet.pairSep (Lies V (fun ξ ↦ insert (double V ξ) (double V ξ)))
    (halves V (fun ξ ↦ insert (double V ξ) (double V ξ)) W) W
  have hE : E ∈ V := pairSep_mem (lies_def track_even) hc.mem h.mem
  have hO : O ∈ V := pairSep_mem (lies_def track_odd) hs h.mem
  intro A hA ha
  let R := ZFSet.pairSep (fun p w ↦ ∃ i ∈ P.P,
    ∃ s ∈ halves V (fun ξ ↦ insert (double V ξ) (double V ξ)) W,
      p = ZFSet.pair i s ∧ ZFSet.pair (apply e i) w ∈ E ∧ ZFSet.pair s w ∈ O) A W
  have hPV := P.P_mem
  have hd := hc.decoding
  have hRV : R ∈ V := pairSep_mem (by zfdef) hA h.mem
  refine countable_of_code h.mem h.tree hA hRV (fun p hp ↦ ?_) ?_
  · obtain ⟨i, hi, s, hsi, rfl⟩ := ZFSet.mem_prod.mp (ha.1 hp)
    rw [hP] at hi
    have hi' := apply_mem_codomain hc.func hi
    obtain ⟨w, hw, hw₁, hw₂⟩ := exists_code h.mem (isBinarySouslinTreeIn_iff.mp h.tree).1
      h.merge hi' hsi
    refine ⟨w, hw, pair_mem_pairSep.mpr ⟨hp, hw, i, hP.symm ▸ hi, s, hsi, rfl, ?_⟩⟩
    exact ⟨pair_mem_pairSep.mpr ⟨hi', hw, hw₁⟩, pair_mem_pairSep.mpr ⟨hsi, hw, hw₂⟩⟩
  intro p hp q hq w _ x hx hpw hqx hwx
  obtain ⟨-, -, i, hi, s, hsi, rfl, hsw, htw⟩ := pair_mem_pairSep.mp hpw
  obtain ⟨-, -, k, hk, t, hti, rfl, hsx, htx⟩ := pair_mem_pairSep.mp hqx
  obtain ⟨u, hu, hui, huk⟩ := lies_common track_even h.mem hx hwx
    (pair_mem_pairSep.mp hsw).2.2 (pair_mem_pairSep.mp hsx).2.2
  obtain ⟨v, hv, hvs, hvt⟩ := lies_common track_odd h.mem hx hwx
    (pair_mem_pairSep.mp htw).2.2 (pair_mem_pairSep.mp htx).2.2
  by_contra hne
  refine ha.2 _ hp _ hq hne ((prodPoset_compat_iff hi hsi hk hti).mpr
    ⟨⟨code c u, hP.symm ▸ hc.code_mem hu, ?_, ?_⟩, ⟨v, hv,
      (souslinTreePoset_le_iff _ ht).mpr ⟨hv, hsi, hvs⟩,
      (souslinTreePoset_le_iff _ ht).mpr ⟨hv, hti, hvt⟩⟩⟩)
  · rw [ForcingPoset.Le, hR, pair_order, hc.dec _ hu]
    exact ⟨hc.code_mem hu, hP ▸ hi, hui⟩
  · rw [ForcingPoset.Le, hR, pair_order, hc.dec _ hu]
    exact ⟨hc.code_mem hu, hP ▸ hk, huk⟩

/-- The first half has a numbered merging presentation independent of the second half. -/
public theorem exists_codes_pair (hd : DiamondIn V) :
    ∃ T c e S, Codes V T c e ∧ ∃ hs : S ∈ V, ∃ ht : IsBinarySouslinTreeIn V S,
      ∀ P : ForcingPoset V, P.P = aleph1In V → P.le = order (aleph1In V) e →
        HasCCC V (prodPoset P (souslinTreePoset S hs ht)) := by
  obtain ⟨W, hw, hw', hm⟩ := diamondIn_exists_merging_souslin hd
  have h : Merging V W := ⟨hw, hw', hm⟩
  obtain ⟨c, e, hc⟩ := (merging_even h).exists_codes (diamondIn_implies_chIn hd)
  have hs := halves_mem track_odd hw
  have ht := halves_souslin track_odd (Set.Subset.refl V) rfl hw
    (isBinarySouslinTreeIn_iff.mp hw').1 hw'
  exact ⟨_, c, e, _, hc, hs, ht, product_ccc h hc rfl hs ht⟩

end TopologyByExample.Forcing.OrbitPair
