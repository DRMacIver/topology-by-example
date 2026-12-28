/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Record
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Correct predictions at the height of a submodel

Apply diamond to one relation obtained by coding the union of a continuous chain of
countable elementary submodels. At a correct guess, decoding below the height of a member
of that chain recovers precisely its dense sets and narrow tables.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit LadderDiamond

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A D W X e d p K θ w u : ZFSet.{u}}

private theorem succ_ne (x : ZFSet.{u}) : insert x x ≠ (∅ : ZFSet.{u}) :=
  fun he ↦ ZFSet.notMem_empty x (he ▸ ZFSet.mem_insert x x)

/-- At the right height the simultaneous code gives the required local predictions. -/
theorem rightAt_of_guess (hm : Model V θ K) (hf : finSeqs A ∈ K) (hw : w ∈ K)
    (hi : IsInjection (finSeqs A) (aleph1In V) w) (hu : IsInjection D ZFSet.omega u)
    (hc : Cut V X e K)
    (hg : ∀ n ∈ ZFSet.omega, ∀ α ∈ Model.height V K, ∀ β ∈ Model.height V K,
      DiamondTable.entry d p (Model.height V K) n α β ↔ Record V A D W w u X e n α β) :
    RightAt V A D W w u d p X e K := by
  have hword := fun t ht ↦ word_mem_iff hm hf hw hi (t := t) ht
  have hr (n) (hn : n ∈ ZFSet.omega) (α) (ha : α ∈ Model.height V K) (t) (ht : t ∈ finSeqs A)
      (hk : t ∈ K) :
      DiamondTable.entry d p (Model.height V K) n α (apply w t) ↔
        (n = ∅ ∧ ∀ Y ∈ X, apply e Y = α → WordDense A Y → t ∈ Y) ∨
        ∃ x ∈ D, n = insert (apply u x) (apply u x) ∧
          ∃ Φ ∈ X, apply e Φ = α ∧ Narrow V A W Φ ∧ x ∈ apply Φ t := by
    rw [hg _ hn _ ha _ ((hword t ht).mpr hk)]
    exact ⟨fun ⟨s, hs, he, h⟩ ↦ hi.apply_inj hs ht he ▸ h, fun h ↦ ⟨_, ht, rfl, h⟩⟩
  refine ⟨hc, hword, fun α ha t ht hk ↦ ?_, fun α ha t ht hk x hx ↦ ?_⟩
  · rw [hr _ ZFSet.omega_zero α ha t ht hk]
    constructor
    · rintro (⟨-, h⟩ | ⟨x, -, he, -⟩)
      · exact fun Y hY ↦ h Y (hc.sub hY)
      · exact (succ_ne _ he.symm).elim
    exact fun h ↦ .inl ⟨rfl, fun Y hY he ↦ h Y ((hc.mem _).mpr ⟨hY, he.symm ▸ ha⟩) he⟩
  rw [hr _ (ZFSet.omega_succ (apply_mem_codomain hu.1 hx)) α ha t ht hk]
  constructor
  · rintro (⟨he, -⟩ | ⟨y, hy, he, Φ, hΦ, he', h⟩)
    · exact (succ_ne _ he).elim
    obtain rfl := hu.apply_inj hx hy (insert_self_inj he)
    exact ⟨Φ, (hc.mem _).mpr ⟨hΦ, he'.symm ▸ ha⟩, he', h⟩
  exact fun ⟨Φ, hΦ, h⟩ ↦ .inr ⟨x, hx, rfl, Φ, hc.sub hΦ, h⟩

/-- For any parameters some model has correct predictions omitting at least one bit. -/
theorem exists_rightAt (hd : DiamondTable V d p) (hA : A ∈ V) (hD : D ∈ V) (hW : W ∈ V)
    (hw : w ∈ V) (hi : IsInjection (finSeqs A) (aleph1In V) w)
    (hu : u ∈ V) (hj : IsInjection D ZFSet.omega u)
    (xs : List ZFSet.{u}) (hxs : ∀ x ∈ xs, x ∈ V) :
    ∃ θ K X e, Model V θ K ∧ (∀ x ∈ xs, x ∈ K) ∧
      apply d (Model.height V K) ≠ Model.height V K ∧ RightAt V A D W w u d p X e K := by
  have hf := finSeqs_mem_of_mem hA
  obtain ⟨X, hX, e, he, hcut⟩ := exists_coding (V := V) (p :: w :: finSeqs A :: xs)
    (by simpa [hd.pairing, hw, hf] using hxs)
  obtain ⟨T, -, hT, hg⟩ := hd.guess (record_def hA hD hW hw hu hX he)
  obtain ⟨θ, K, hK, hk, hs, hc⟩ := hcut T hT
  simp only [List.mem_cons, forall_eq_or_imp] at hs
  obtain ⟨hp, hw', hf', hxs'⟩ := hs
  have hm : Elementary.ElemModel V θ K :=
    ⟨⟨hK.mem, hK.regular, hK.large⟩, hK.elem.1, hK.elem.2.2, p, hp⟩
  have hr := hg θ K hm hp hk
  refine ⟨θ, K, X, e, hK, hxs', ?_, rightAt_of_guess hK hf' hw' hi hj hc hr⟩
  -- The tag 1 at the empty table cannot code a narrow value.
  have hz : (∅ : ZFSet.{u}) ∈ K := hm.omega_sub ZFSet.omega_zero
  have ho : (∅ : ZFSet.{u}) ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  have h1 : zfNat.{u} 1 ∈ K := hm.omega_sub (zfNat_mem_omega 1)
  have h1o : zfNat.{u} 1 ∈ aleph1In V := omega_subset_aleph1In (zfNat_mem_omega 1)
  have ha := hc.below hz
  have hcode : DiamondTable.code p (zfNat 1) (apply e ∅) ∅ ∈ Model.height V K :=
    ZFSet.mem_inter.mpr ⟨hm.lookup hp
      (hm.pair h1 (hm.lookup hp (hm.pair (ZFSet.mem_inter.mp ha).1 hz))),
      DiamondTable.code_mem hd.inj h1o (ZFSet.mem_inter.mp ha).2 ho⟩
  intro hall
  have hh : DiamondTable.code p (zfNat 1) (apply e ∅) ∅ ∈ apply d (Model.height V K) :=
    hall.symm ▸ hcode
  obtain ⟨t, ht, -, h⟩ := (hr _ (zfNat_mem_omega 1) _ ha _ (ZFSet.mem_inter.mpr ⟨hz, ho⟩)).mp hh
  rcases h with ⟨he, -⟩ | ⟨_, -, -, Φ, hΦ, he, hn, -⟩
  · exact succ_ne ∅ he
  obtain rfl := hc.inj.apply_inj hΦ (hc.sub hz) he
  obtain ⟨_, -, h⟩ := hn.2
  obtain ⟨_, -, hx, -⟩ := h t ht
  exact ZFSet.notMem_empty _ hx

end TopologyByExample.Forcing.FanIteration
