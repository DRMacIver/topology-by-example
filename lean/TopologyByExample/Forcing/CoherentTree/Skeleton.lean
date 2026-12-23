/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Truth
public import TopologyByExample.Forcing.SouslinPair.Coherent
import all TopologyByExample.Forcing.Layer012
import all TopologyByExample.Forcing.SouslinPair.Coherent
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.CoherentTree.Antichains
import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.Sacks.Luzin

/-!
# One node on every level of a Souslin tree

Choose a node of each countable level of a Souslin tree. The indices, ordered by inclusion of the
chosen nodes, form a tree order on `ω₁` which refines the usual order and which has no uncountable
chain and no uncountable antichain. Apart from the statement about antichains this is a property
given by a formula.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel SouslinPair

/-- A tree order on `κ`, contained in the usual order, without uncountable chains in `K`. -/
structure IndexTree (K : Set ZFSet.{u}) (κ R : ZFSet.{u}) : Prop where
  lt : ∀ z ∈ R, ∃ α ∈ κ, ∃ β ∈ κ, z = ZFSet.pair α β ∧ α ∈ β
  trans : ∀ α ∈ κ, ∀ β ∈ κ, ∀ γ ∈ κ, ZFSet.pair α β ∈ R → ZFSet.pair β γ ∈ R →
    ZFSet.pair α γ ∈ R
  tree : ∀ α ∈ κ, ∀ β ∈ κ, ∀ γ ∈ κ, ZFSet.pair α γ ∈ R → ZFSet.pair β γ ∈ R →
    α = β ∨ ZFSet.pair α β ∈ R ∨ ZFSet.pair β α ∈ R
  chain : ∀ C ∈ K, (∀ α ∈ C, α ∈ κ) → (∀ α ∈ C, ∀ β ∈ C, α ∈ β → ZFSet.pair α β ∈ R) →
    HasInjectionIn K C ZFSet.omega

/-- Being an index tree is given by a formula. -/
theorem IndexTree.pureFormula (k r w : ℕ) :
    PureFormula (fun K (ρ : ℕ → ZFSet.{u}) ↦ ρ w = ZFSet.omega → IndexTree K (ρ k) (ρ r)) := by
  have h₁ : PureFormula (fun _ (ρ : ℕ → ZFSet.{u}) ↦ ∀ z ∈ ρ r, ∃ α ∈ ρ k, ∃ β ∈ ρ k,
      z = ZFSet.pair α β ∧ α ∈ β) := (PureDelta0.ball r (PureDelta0.bex (k + 1)
    (PureDelta0.bex (k + 2) ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 1 0))))).toPureFormula
  have h₂ : PureFormula (fun _ (ρ : ℕ → ZFSet.{u}) ↦ ∀ α ∈ ρ k, ∀ β ∈ ρ k, ∀ γ ∈ ρ k,
      ZFSet.pair α β ∈ ρ r → ZFSet.pair β γ ∈ ρ r → ZFSet.pair α γ ∈ ρ r) :=
    (PureDelta0.ball k (PureDelta0.ball (k + 1) (PureDelta0.ball (k + 2)
      ((PureDelta0.pair_mem 2 1 (r + 3)).imp ((PureDelta0.pair_mem 1 0 (r + 3)).imp
        (PureDelta0.pair_mem 2 0 (r + 3))))))).toPureFormula
  have h₃ : PureFormula (fun _ (ρ : ℕ → ZFSet.{u}) ↦ ∀ α ∈ ρ k, ∀ β ∈ ρ k, ∀ γ ∈ ρ k,
      ZFSet.pair α γ ∈ ρ r → ZFSet.pair β γ ∈ ρ r →
        α = β ∨ ZFSet.pair α β ∈ ρ r ∨ ZFSet.pair β α ∈ ρ r) :=
    (PureDelta0.ball k (PureDelta0.ball (k + 1) (PureDelta0.ball (k + 2)
      ((PureDelta0.pair_mem 2 0 (r + 3)).imp ((PureDelta0.pair_mem 1 0 (r + 3)).imp
        ((PureDelta0.eq 2 1).or ((PureDelta0.pair_mem 2 1 (r + 3)).or
          (PureDelta0.pair_mem 1 2 (r + 3))))))))).toPureFormula
  have h₄ : PureFormula (fun K (ρ : ℕ → ZFSet.{u}) ↦ ∀ C ∈ K, (∀ α ∈ C, α ∈ ρ k) →
      (∀ α ∈ C, ∀ β ∈ C, α ∈ β → ZFSet.pair α β ∈ ρ r) → HasInjectionIn K C (ρ w)) :=
    (((PureDelta0.ball 0 (PureDelta0.mem 0 (k + 2))).toPureFormula.imp
      ((PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.mem 1 0).imp
        (PureDelta0.pair_mem 1 0 (r + 3))))).toPureFormula.imp
          (PureFormula.hasInjectionIn 0 (w + 1)))).all).of_iff fun _ _ _ _ ↦ Iff.rfl
  have h₀ : PureFormula (fun _ (ρ : ℕ → ZFSet.{u}) ↦ ρ w = ZFSet.omega) :=
    (PureDelta0.isOmega w).toPureFormula
  refine (h₀.imp (h₁.and (h₂.and (h₃.and h₄)))).of_iff fun T _ ρ _ ↦
    ⟨fun h hw ↦ ?_, fun h hw ↦ ?_⟩
  · obtain ⟨a, b, c, d⟩ := h hw
    exact ⟨a, b, c, hw ▸ d⟩
  obtain ⟨a, b, c, d⟩ := h hw
  exact ⟨a, b, c, hw ▸ d⟩

variable {K : Set ZFSet.{u}} [TransitiveModel K] {T : ZFSet.{u}}

/-- A Souslin tree has no uncountable chain. -/
private theorem isCountableIn_chain (hT : T ∈ K) (hS : IsBinarySouslinTreeIn K T) {C f : ZFSet.{u}}
    (hC : C ∈ K) (hf : f ∈ K) (hfT : ZFSet.IsFunc (aleph1In K) T f)
    (hd : ∀ α x, ZFSet.pair α x ∈ f → dom x = α) (hCκ : C ⊆ aleph1In K)
    (hc : ∀ α ∈ C, ∀ β ∈ C, ∀ x y, ZFSet.pair α x ∈ f → ZFSet.pair β y ∈ f → α ∈ β → x ⊆ y) :
    IsCountableIn K C := by
  have ht := TransitiveModel.trans (M := K)
  have hn := TransitiveModel.nonempty (M := K)
  by_contra hu
  let B := ZFSet.sep (fun t ↦ ∃ α ∈ C, ∃ x ∈ T, ZFSet.pair α x ∈ f ∧ t ⊆ x) T
  have hB : B ∈ K := sep_mem_of_definable ((DefinablePred.bex_const ht hC
    (DefinablePred.bex_const ht hT ((Delta0Pred.pair_mem_const ht hn hf 1 0).toDefinable.and
      (PureDelta0.subset 2 0).toDefinablePred))).of_iff fun _ _ ↦ Iff.rfl) hT
  have hcmp {α β x y} (hα : α ∈ C) (hβ : β ∈ C) (hx : ZFSet.pair α x ∈ f)
      (hy : ZFSet.pair β y ∈ f) : x ⊆ y ∨ y ⊆ x := by
    rcases (isOrdinal_aleph1In.mem (hCκ hα)).mem_trichotomous
      (isOrdinal_aleph1In.mem (hCκ hβ)) with h | rfl | h
    · exact .inl (hc α hα β hβ x y hx hy h)
    · exact .inl ((isFunction_of_isFunc hfT).2 _ _ _ hx hy ▸ fun _ h ↦ h)
    exact .inr (hc β hβ α hα y x hy hx h)
  have hbin {t} (h : t ∈ T) : Bin (dom t) t := by
    obtain ⟨α, -, h⟩ := hS.1 t h
    exact (dom_eq_of_isFunc h).symm ▸ h
  -- two nodes below a common node are comparable
  have hbelow {s t x} (hs : s ∈ T) (ht' : t ∈ T) (hx : x ∈ T) (hsx : s ⊆ x) (htx : t ⊆ x) :
      s ⊆ t ∨ t ⊆ s :=
    b3_souslin_compat_comparable hT hS ⟨x, hx, (b3SouslinTreePoset_le_iff hT hS).mpr ⟨hx, hs, hsx⟩,
      (b3SouslinTreePoset_le_iff hT hS).mpr ⟨hx, ht', htx⟩⟩
  have hchain {s t} (hs : s ∈ B) (ht' : t ∈ B) : s ⊆ t ∨ t ⊆ s := by
    obtain ⟨hs, α, hα, x, hx, hαx, hsx⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨ht', β, hβ, y, hy, hβy, hty⟩ := ZFSet.mem_sep.mp ht'
    rcases hcmp hα hβ hαx hβy with h | h
    · exact hbelow hs ht' hy (fun _ hz ↦ h (hsx hz)) hty
    exact hbelow hs ht' hx hsx fun _ hz ↦ h (hty hz)
  have hbr : IsBranch K T {t | t ∈ B} := by
    refine ⟨fun s hs ↦ (ZFSet.mem_sep.mp hs).1, fun s hs t ht ↦ hchain hs ht, fun s hs t ht h ↦ ?_,
      fun α hα ↦ ?_⟩
    · obtain ⟨-, α, hα, x, hx, hαx, hsx⟩ := ZFSet.mem_sep.mp hs
      exact ZFSet.mem_sep.mpr ⟨ht, α, hα, x, hx, hαx, fun _ hz ↦ hsx (h hz)⟩
    obtain ⟨β, hβ, hαβ⟩ := unbounded_of_uncountable_aleph1 hC hCκ hu α hα
    obtain ⟨x, hx, -⟩ := hfT.2 β (hCκ hβ)
    have hxT := (ZFSet.pair_mem_prod.mp (hfT.1 hx)).2
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hxT, β, hβ, x, hxT, hx, fun _ h ↦ h⟩, (hd β x hx).symm ▸
      (isOrdinal_aleph1In.mem (hCκ hβ)).isTransitive _ hαβ⟩
  obtain ⟨p, hp, hpB⟩ := (hbr.isGeneric hT hS).meets_dense (T \ B) (sdiff_mem hT hB) fun p hp ↦ by
    have hz : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (show 0 < 2 by decide)
    have ho : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by decide)
    have h0 := hS.2.2.2.1 p hp _ hz
    have h1 := hS.2.2.2.1 p hp _ ho
    have hs {c} (h : insert (ZFSet.pair (dom p) c) p ∈ T) :
        (b3SouslinTreePoset T hT hS).Le (insert (ZFSet.pair (dom p) c) p) p :=
      (b3SouslinTreePoset_le_iff hT hS).mpr ⟨h, hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩
    by_cases h0B : insert (ZFSet.pair (dom p) ∅) p ∈ B
    · refine ⟨_, ZFSet.mem_sdiff.mpr ⟨h1, fun h1B ↦ ?_⟩, hs h1⟩
      have hne : (∅ : ZFSet.{u}) ≠ zfNat.{u} 1 := zfNat_ne_of_ne (show 0 ≠ 1 by decide)
      rcases hchain h0B h1B with h | h
      · exact hne ((hbin h1).uniq (h (ZFSet.mem_insert _ _)) (ZFSet.mem_insert _ _))
      exact hne ((hbin h0).uniq (ZFSet.mem_insert _ _) (h (ZFSet.mem_insert _ _)))
    exact ⟨_, ZFSet.mem_sdiff.mpr ⟨h0, h0B⟩, hs h0⟩
  exact (ZFSet.mem_sdiff.mp hpB).2 hp

/-- **The skeleton of a Souslin tree**: an index tree on `ω₁` without uncountable antichains. -/
theorem exists_indexTree (hT : T ∈ K) (hS : IsBinarySouslinTreeIn K T) :
    ∃ R ∈ K, IndexTree K (aleph1In K) R ∧
      ∀ A ∈ K, A ⊆ aleph1In K → ¬ IsCountableIn K A → ∃ α ∈ A, ∃ β ∈ A, ZFSet.pair α β ∈ R := by
  have ht := TransitiveModel.trans (M := K)
  have hn := TransitiveModel.nonempty (M := K)
  have h1 := aleph1In_mem (M := K)
  have ho := isOrdinal_aleph1In (M := K)
  have hz : (∅ : ZFSet.{u}) ∈ aleph1In K := omega_subset_aleph1In ZFSet.omega_zero
  have he := (souslinTree_empty_and_inj hT hS).1
  obtain ⟨f, hf, hff, hfd⟩ := Singular.select_rel h1 hT (R := fun α x ↦ dom x = α)
    ((pureDelta0_dom_eq 1 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl) fun α hα ↦ by
      obtain ⟨s, hs, hd, -⟩ := hS.2.2.2.2.1 ∅ he α hα (fun x hx ↦ by
        obtain ⟨_, h⟩ := mem_dom.mp hx
        exact (ZFSet.notMem_empty _ h).elim)
      exact ⟨s, hs, hd⟩
  have hfn := isFunction_of_isFunc hff
  let Q (α β : ZFSet.{u}) := α ∈ β ∧ ∃ x ∈ T, ∃ y ∈ T, ZFSet.pair α x ∈ f ∧ ZFSet.pair β y ∈ f ∧
    x ⊆ y
  have hQ : Definable2 K Q := ((DefinablePred.mem hn 0 1).and (DefinablePred.bex_const ht hT
    (DefinablePred.bex_const ht hT ((Delta0Pred.pair_mem_const ht hn hf 2 1).toDefinable.and
      ((Delta0Pred.pair_mem_const ht hn hf 3 0).toDefinable.and
        (PureDelta0.subset 1 0).toDefinablePred))))).of_iff fun _ _ ↦ Iff.rfl
  have hR (α β) : ZFSet.pair α β ∈ ZFSet.pairSep Q (aleph1In K) (aleph1In K) ↔
      α ∈ aleph1In K ∧ β ∈ aleph1In K ∧ Q α β := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨_, ha, _, hb, rfl, h⟩⟩
  have hcomp {α β x y z} (hx : x ∈ T) (hy : y ∈ T) (hz : z ∈ T) (hαx : ZFSet.pair α x ∈ f)
      (hβy : ZFSet.pair β y ∈ f) (hαβ : α ∈ β) (hxz : x ⊆ z) (hyz : y ⊆ z) : x ⊆ y := by
    have hle := @b3SouslinTreePoset_le_iff K _ T hT hS
    rcases b3_souslin_compat_comparable hT hS ⟨z, hz, hle.mpr ⟨hz, hx, hxz⟩,
      hle.mpr ⟨hz, hy, hyz⟩⟩ with h | h
    · exact h
    have hd : dom y ⊆ dom x := fun ξ hξ ↦ by
      obtain ⟨c, hc⟩ := mem_dom.mp hξ
      exact mem_dom.mpr ⟨c, h hc⟩
    rw [hfd _ _ hαx, hfd _ _ hβy] at hd
    exact (ZFSet.mem_irrefl _ (hd hαβ)).elim
  refine ⟨_, pairSep_mem hQ h1 h1, ⟨fun z hz ↦ ?_, fun α hα β hβ γ hγ h h' ↦ ?_,
    fun α hα β hβ γ hγ h h' ↦ ?_, fun C hC hCκ hc ↦ ?_⟩, fun A hA hAκ hu ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, he, h⟩ := (ZFSet.mem_pairSep).mp hz
    exact ⟨a, ha, b, hb, he, h.1⟩
  · obtain ⟨-, -, hαβ, x, hx, y, hy, hαx, hβy, hxy⟩ := (hR _ _).mp h
    obtain ⟨-, -, hβγ, y', hy', z, hz, hβy', hγz, hyz⟩ := (hR _ _).mp h'
    obtain rfl := hfn.2 _ _ _ hβy hβy'
    exact (hR _ _).mpr ⟨hα, hγ, (ho.mem hγ).isTransitive _ hβγ hαβ, x, hx, z, hz, hαx, hγz,
      fun _ h ↦ hyz (hxy h)⟩
  · obtain ⟨-, -, -, x, hx, z, hz, hαx, hγz, hxz⟩ := (hR _ _).mp h
    obtain ⟨-, -, -, y, hy, z', hz', hβy, hγz', hyz⟩ := (hR _ _).mp h'
    obtain rfl := hfn.2 _ _ _ hγz hγz'
    rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h | h | h
    · exact .inr (.inl ((hR _ _).mpr ⟨hα, hβ, h, x, hx, y, hy, hαx, hβy,
        hcomp hx hy hz hαx hβy h hxz hyz⟩))
    · exact .inl h
    exact .inr (.inr ((hR _ _).mpr ⟨hβ, hα, h, y, hy, x, hx, hβy, hαx,
      hcomp hy hx hz hβy hαx h hyz hxz⟩))
  · refine isCountableIn_chain hT hS hC hf hff hfd hCκ fun α hα β hβ x y hx hy h ↦ ?_
    obtain ⟨-, -, -, x', -, y', -, hx', hy', h⟩ := (hR _ _).mp (hc α hα β hβ h)
    rwa [hfn.2 _ _ _ hx hx', hfn.2 _ _ _ hy hy']
  by_contra hno
  push Not at hno
  let B := ZFSet.sep (fun x ↦ dom x ∈ A ∧ ZFSet.pair (dom x) x ∈ f) T
  have hB : B ∈ K := by
    have : B = ZFSet.sep (fun x ↦ ∃ α ∈ A, ZFSet.pair α x ∈ f) T := by
      ext x
      rw [ZFSet.mem_sep, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ ⟨fun h ↦ ⟨_, h⟩, fun ⟨α, hα, h⟩ ↦ (hfd _ _ h).symm ▸ ⟨hα, h⟩⟩
    rw [this]
    exact sep_mem_of_definable ((DefinablePred.bex_const ht hA
      (Delta0Pred.pair_mem_const ht hn hf 0 1).toDefinable).of_iff fun _ _ ↦ Iff.rfl) hT
  have hBc := hS.2.2.2.2.2 B hB ZFSet.sep_subset fun s hs t ht hne h ↦ by
    obtain ⟨hs, hsA, hsf⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨ht, htA, htf⟩ := ZFSet.mem_sep.mp ht
    have hd : dom s ⊆ dom t := fun ξ hξ ↦ by
      obtain ⟨c, hc⟩ := mem_dom.mp hξ
      exact mem_dom.mpr ⟨c, h hc⟩
    refine hno _ hsA _ htA ((hR _ _).mpr ⟨hAκ hsA, hAκ htA, ?_, s, hs, t, ht, hsf, htf, h⟩)
    rcases (ho.mem (hAκ hsA)).mem_trichotomous (ho.mem (hAκ htA)) with h' | h' | h'
    · exact h'
    · exact (hne (hfn.2 _ _ _ hsf (h' ▸ htf))).elim
    exact (ZFSet.mem_irrefl _ (hd h')).elim
  refine hu (countable_of_relation hA hB hBc (R := fun α x ↦ ZFSet.pair α x ∈ f)
    ((Delta0Pred.pair_mem_const ht hn hf 0 1).toDefinable.of_iff fun _ _ ↦ Iff.rfl) (fun α hα ↦ ?_)
      fun α _ β _ x _ h h' ↦ (hfd _ _ h).symm.trans (hfd _ _ h'))
  obtain ⟨x, hx, -⟩ := hff.2 α (hAκ hα)
  have hd := hfd _ _ hx
  exact ⟨x, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hff.1 hx)).2, hd.symm ▸ hα,
    hd.symm ▸ hx⟩, hx⟩

end TopologyByExample.Forcing.CoherentTree
