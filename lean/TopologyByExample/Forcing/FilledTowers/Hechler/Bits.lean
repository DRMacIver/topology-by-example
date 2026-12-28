/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Hechler.Fixed
public import TopologyByExample.Forcing.FilledTowers.Hechler.Couple
public import TopologyByExample.Forcing.FreeHechler.Splitting
public import TopologyByExample.Forcing.FilledTowers.Book
import TopologyByExample.Forcing.FilledTowers.Dense
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A splitting family from the early single-bit stages

The first uncountably many successor stages can be arranged into uncountably many disjoint
countable blocks. The generic bits in these blocks form a splitting family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.WithHechler

open TransitiveModel Hechler Book

variable {M : CTM.{u}} {B : Book M} {D : Code.{u}} {A β R g : ZFSet.{u}} {G : Set ZFSet.{u}}

private theorem bit_iff (h : Coin.Order (aleph1In M.carrier) R) :
    FilterBit (aleph1In M.carrier) R g ↔ zfNat 1 ∈ g := by
  have hw : ZFSet.omega.{u} ⊆ aleph1In M.carrier := omega_subset_aleph1In
  have h1 := hw (zfNat_mem_omega 1)
  have h2 := hw (zfNat_mem_omega 2)
  have ha : HasIncompatible (aleph1In M.carrier) (fun i j ↦ ZFSet.pair i j ∈ R) (zfNat 1) := by
    refine ⟨_, h2, ?_⟩
    rintro ⟨k, hk, hk₁, hk₂⟩
    exact absurd (zfNat_injective ((((h _ hk _ h1).mp hk₁).1 rfl).symm.trans
      (((h _ hk _ h2).mp hk₂).2 rfl))) (by decide)
  have hn {i} (hi : i ∈ zfNat 1) : ¬ HasIncompatible (aleph1In M.carrier)
      (fun a b ↦ ZFSet.pair a b ∈ R) i := by
    obtain ⟨n, hn, rfl⟩ := mem_zfNat_nat_iff.mp hi
    obtain rfl : n = 0 := by omega
    rintro ⟨j, hj, hj'⟩
    exact hj' ⟨j, hj, (h j hj _ (hw (zfNat_mem_omega 0))).mpr
      ⟨fun e ↦ (Nat.zero_ne_one (zfNat_injective e)).elim,
        fun e ↦ absurd (zfNat_injective e) (by decide)⟩,
      (h j hj j hj).mpr ⟨id, id⟩⟩
  refine ⟨?_, fun h ↦ ⟨_, h1, h, ha, fun _ h ↦ hn h⟩⟩
  rintro ⟨i, hi, hi', hc, hl⟩
  rcases (isOrdinal_aleph1In.mem hi).mem_trichotomous (isOrdinal_aleph1In.mem h1) with e | e | e
  exacts [(hn e hc).elim, e ▸ hi', (hl _ e ha).elim]

private theorem coordinates (M : CTM.{u}) : ∃ f ∈ M.carrier,
    IsInjection (ZFSet.prod (aleph1In M.carrier) ZFSet.omega) (aleph1In M.carrier) f ∧
    ∀ i ∈ ZFSet.prod (aleph1In M.carrier) ZFSet.omega,
      apply f i ∉ limitStages M.carrier := by
  have ho := aleph1In_mem (M := M.carrier)
  obtain ⟨g, hg, hi⟩ := hasInjectionIn_infinite_ord_prod_omega ho
    isOrdinal_aleph1In omega_subset_aleph1In
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable (prod_mem ho omega_mem) ho
    (P := fun i v ↦ v = insert (apply g i) (apply g i)) (by zfdef) fun i hi' ↦
      ⟨_, isLimitOrdinal_aleph1In.2.2 _ (apply_mem_codomain hi.1 hi'), rfl⟩
  refine ⟨f, hf, ⟨hff, fun i hi' j hj v _ h₁ h₂ ↦ hi.apply_inj hi' hj (insert_self_inj ?_)⟩,
    fun i hi ↦ by rw [he i hi]; exact insert_notMem_limitStages _⟩
  rw [← he i hi', ← he j hj, apply_eq_of_mem (isFunction_of_isFunc hff) h₁,
    apply_eq_of_mem (isFunction_of_isFunc hff) h₂]

/-- With tower stages at the non-successors, the single bits yield a splitting family. -/
theorem splitting (h : WithHechler D B A) (ht : D.T = limitStages M.carrier)
    (hg : IsGeneric (B.poset B.index_top) G) :
    SplittingNumberEqAleph1In (M.extend _ hg).carrier := by
  obtain ⟨f, hf, hi, hs⟩ := coordinates M
  refine FlipsOn.splitting (xs := [A, D.E, ZFSet.sUnion D.X]) ?_ h.list.mem
    (by simp [h.list.mem, h.ok.E_mem, sUnion_mem h.ok.X_mem]) hf hi hg
  intro θ K k hk p hp
  simp only [List.forall_mem_cons] at hk
  obtain ⟨ha, he, hx, -⟩ := hk
  obtain ⟨r, hr, hle, -, n, -, L, hn⟩ :=
    exists_normal_le h.ok h.tower B.index_top (fun _ hβ _ ↦ h.good hβ) 0 hp
  let J := ZFSet.sep (fun β ↦ β ∉ K ∧ β ∉ dom r) (aleph1In M.carrier)
  have hJ : J ∈ M.carrier := by
    have hK := k.internal
    have hd := dom_mem (trans (fsDomain_mem aleph2In_mem) hr)
    exact sep_mem_of_definable (by zfdef) aleph1In_mem
  obtain ⟨G, H, hG, hH, hg', hh', hm⟩ := h.couple hJ hr ⟨n, L, hn⟩
    fun _ h' h ↦ (ZFSet.mem_sep.mp h).2.2 h'
  have eq := h.transfer k ha he hx (J := J) (fun _ hk h ↦ (ZFSet.mem_sep.mp h).2.1 hk)
    B.index_top hG hH hm
  refine ⟨G, H, hG, hH, hG.upward hg' hp hle, hH.upward hh' hp hle, eq,
    {x | x ∈ dom r}, (Tower.cond_spec B.index_top hr).2.1, fun ξ hξ m hm' ↦ ?_⟩
  intro β
  have hξm := ZFSet.pair_mem_prod.mpr ⟨hξ, hm'⟩
  have hn : β ∉ D.T := ht.symm ▸ hs _ hξm
  have ho : β ∈ aleph1In M.carrier := apply_mem_codomain hi.1 hξm
  have hβ := isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In ho
  have hj := B.index_lt hβ
  have hj' := B.index_succ hβ
  have hc := h.coin β hβ hn ho
  have hhg := res_generic B.index_top hj (B.index_subset hj) hH
  have hcg := hc _ (res_generic B.index_top hj (B.index_subset hj) hG)
  have hch := hc _ hhg
  have h' := coord_isGenericSet hβ (h.good hβ)
    (res_generic B.index_top hj' (B.index_subset hj') hH)
  rw [res_res hj' hj (subset_insert_self β), coord_res B.index_top hj'
    (B.index_subset hj') hH (ZFSet.mem_insert _ _)] at h'
  have := ext_model hj hhg
  intro hv hd hbit
  have hb : β ∈ J := ZFSet.mem_sep.mpr ⟨ho, hv, hd⟩
  have hflip := hm β hβ _ (omega_subset_aleph1In (zfNat_mem_omega 1))
    _ (omega_subset_aleph1In (zfNat_mem_omega 2)) (by
      simpa only [Pair, hn, ho, ↓reduceIte] using Coin.Match.swap hb)
  exact iff_not_self (((bit_iff hch).symm.trans hbit.symm).trans
    ((bit_iff hcg).trans (hflip.trans (hch.opposite omega_subset_aleph1In h'))))

end TopologyByExample.Forcing.MixedTower.WithHechler
