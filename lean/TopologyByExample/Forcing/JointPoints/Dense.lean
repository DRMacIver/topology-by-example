/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Maps
import TopologyByExample.Forcing.Definability.PurePairs

/-!
# Dense sets and auxiliary functions

Say an open set fails if no extension in a given dense set puts every new
entry in that open set outside a specified small open set. The union of
all failures on a fixed finite support is small. Indeed, otherwise we could
add the failures as one promise and the small open set as a commitment,
then extend into the dense set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K θ F G v f g C U W x p q D α i : ZFSet.{u}} {a b c : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Bounded reading of a position in the sequence. -/
def Entry (q α x : ZFSet.{u}) :=
  ∃ r t, q = ZFSet.pair r t ∧ ∃ s u, r = ZFSet.pair s u ∧
    ∃ w b, s = ZFSet.pair w b ∧ ∃ n f, b = ZFSet.pair n f ∧ ZFSet.pair α x ∈ f

theorem entry_iff (hq : Cond V I J q) :
    Entry q α x ↔ α ∈ len q ∧ x = apply (seq q) α := by
  have h : Entry q α x ↔ ZFSet.pair α x ∈ seq q := by
    conv_lhs => rw [hq.eq]
    simp [pack, Entry, ZFSet.pair_inj]
  rw [h]
  have hf := isFunction_of_isFunc hq.func
  constructor
  · exact fun h ↦ ⟨(ZFSet.pair_mem_prod.mp (hq.func.1 h)).1, (apply_eq_of_mem hf h).symm⟩
  · rintro ⟨hα, rfl⟩
    exact pair_apply_mem hf ((dom_eq_of_isFunc hq.func).symm ▸ hα)

theorem b_entry (ha : BTerm K a) (hb : BTerm K b) (hc : BTerm K c) :
    BDef K fun ρ ↦ Entry (a ρ) (b ρ) (c ρ) :=
  BDef.atom (B := fun q α x _ ↦ Entry q α x) (fun q α x _ ↦
    PureDelta0.bex_pair q (.bex_pair 1 (.bex_pair 1 (.bex_pair 0
      (.pair_mem (α + 8) (x + 8) 0))))) (fun _ _ _ _ _ ↦ Iff.rfl) ha hb hc hc

/-- An extension putting every new tuple in `W` outside `F`. -/
def Responds (V : Set ZFSet.{u}) [TransitiveModel V] (I J p F W q : ZFSet.{u}) :=
  ZFSet.pair q p ∈ ZFSet.pairSep Below (conds V I J) (conds V I J) ∧
    ∀ α ∈ aleph1In V, α ∉ len p → ∀ x ∈ tuples V I, Entry q α x → x ∈ W ∧ x ∉ F

theorem responds_iff (H : Ideal V I J) :
    Responds V I J p F W q ↔ H.poset.Le q p ∧
      ∀ α ∈ len q, α ∉ len p → apply (seq q) α ∈ W ∧ apply (seq q) α ∉ F := by
  refine and_congr_right fun h ↦ ?_
  have hq := (H.le_iff.mp h).1
  constructor
  · exact fun h α hα hn ↦ h _ (hq.ordinal hα) hn _ (hq.point hα) ((entry_iff hq).mpr ⟨hα, rfl⟩)
  · intro h α _ hn x _ he
    obtain ⟨hα, rfl⟩ := (entry_iff hq).mp he
    exact h α hα hn

theorem Context.b_responds (M : Context V I J θ K) (hp : Cond V I J p) (hpk : p ∈ K)
    (ha : BTerm K a) (hb : BTerm K b) (hc : BTerm K c) :
    BDef K fun ρ ↦ Responds V I J p (a ρ) (b ρ) (c ρ) := by
  have hne := M.nonempty
  have hl := (components M.toModel hp hpk).2.1
  exact .and (.pairMem hc (.const hpk) (.const M.order))
    (.ball (.const (M.aleph1 M.indices)) (.imp (.not (.mem (.var hne 0) (.const hl)))
      (.ball (.const M.points) (.imp (b_entry hc.shift.shift (.var hne 1) (.var hne 0))
        (.and (.mem (.var hne 0) hb.shift.shift) (.not (.mem (.var hne 0) ha.shift.shift)))))))

private theorem dense_small (H : Ideal V I J) (hp : Cond V I J p) (hd : H.poset.IsDense D)
    (hv : v ∈ finSubsetsIn V I) (hj : F ∈ J) (ho : F ∈ opens V I v)
    (hc : C ∈ V) (hs : C ⊆ opens V I v)
    (hfail : ∀ W ∈ C, ¬ ∃ q ∈ D, Responds V I J p F W q) : ZFSet.sUnion C ∈ J := by
  by_contra hn
  obtain ⟨r, hr, hvr, hrp, hF⟩ := H.add_commit hp hv hj ho
  obtain ⟨s, hs', hsr, hC⟩ := H.add_promise (H.le_iff.mp hr).1
    ((mem_promises H.mem).mpr ⟨v, hv, hc, hs, hn⟩) (fun _ h ↦ opens_mono hvr (hs h))
  obtain ⟨q, hq, he⟩ := hd s hs'.mem_left
  obtain ⟨hq', -, h⟩ := H.le_iff.mp he
  obtain ⟨_, _, _, _, hpos⟩ := (mem_promises H.mem).mp (hq'.promise H (h.pro _ hC))
  have heq : residual q s C = ∅ := by
    refine (ZFSet.eq_empty _).mpr fun W hw ↦ ?_
    obtain ⟨hw, hh⟩ := mem_residual.mp hw
    refine hfail W hw ⟨q, hq, (responds_iff H).mpr
      ⟨he.trans (hs'.trans hr), fun α hα hn ↦ ?_⟩⟩
    rw [← hrp] at hn
    exact ⟨hh α hα (hsr.symm ▸ hn), (H.le_iff.mp (he.trans hs')).2.2.avoids _ hF α hα hn⟩
  exact hpos (by simpa [heq] using H.empty)

/-- One auxiliary function suffices for meeting a prescribed dense set
at any support. -/
theorem Context.dense_map (M : Context V I J θ K) (H : Ideal V I J) (hp : Cond V I J p)
    (hpk : p ∈ K) (hd : H.poset.IsDense D) (hdk : D ∈ K) :
    ∃ f ∈ K, Enlarges V I J f ∧ ∀ v ∈ finSubsetsIn V I, ∀ F ∈ J, F ∈ opens V I v → F ∈ K →
      ∀ W ∈ opens V I v, W ∈ K → ∀ x ∈ W, x ∉ value f v F → ∃ q ∈ K, q ∈ D ∧
        H.poset.Le q p ∧ ∀ α ∈ len q, α ∉ len p → apply (seq q) α ∈ W ∧ apply (seq q) α ∉ F := by
  have hne := M.nonempty
  let R (v F G : ZFSet.{u}) := ∀ W ∈ basis V I, OpenAt V I v W →
    (¬ ∃ q ∈ D, Responds V I J p F W q) → ∀ x ∈ W, x ∈ G
  have hb : BDef K fun ρ ↦ R (ρ 2) (ρ 1) (ρ 0) := by
    refine .ball (.const M.basis_model) (.imp (M.b_openAt (.var hne 3) (.var hne 0))
      (.imp (.not (.bex (.const hdk) (M.b_responds hp hpk (.var hne 3)
        (.var hne 1) (.var hne 0)))) ?_))
    bdef hne
  obtain ⟨f, hf, he, h⟩ := M.choose_map H hb fun v hv F hj ho ↦ by
    let C := ZFSet.sep (fun W ↦ ¬ ∃ q ∈ D, Responds V I J p F W q) (opens V I v)
    have hc : C ∈ V := by
      have hR : Definable2 V (fun F W ↦ ∃ q ∈ D, Responds V I J p F W q) :=
        def_of_bdef M.toModel (.bex (.const hdk)
          (M.b_responds hp hpk (.var hne 1) (.var hne 2) (.var hne 0)))
      have hF := trans H.memJ hj
      exact sep_mem_of_definable (by zfdef [hR])
        (opens_mem H.mem (mem_of_mem_finSubsetsIn H.mem hv))
    have hs : C ⊆ opens V I v := ZFSet.sep_subset
    have hsmall := dense_small H hp hd hv hj ho hc hs fun _ h ↦ (ZFSet.mem_sep.mp h).2
    refine ⟨_, H.union hj hsmall, opens_union H.mem ho (opens_sUnion H.mem hc hs),
      fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun W _ hW hn x hx ↦ ?_⟩
    exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr
      ⟨W, ZFSet.mem_sep.mpr ⟨(openAt_iff H.mem hv).mp hW, hn⟩, hx⟩))
  refine ⟨f, hf, he, fun v hv F hj ho hk W hw hwk x hx hn ↦ ?_⟩
  have hr : ∃ q ∈ D, Responds V I J p F W q := Classical.byContradiction fun h' ↦
    hn (h v hv F hj ho W ((mem_basis H.mem).mpr ⟨v, hv, hw⟩) ((openAt_iff H.mem hv).mpr hw)
      h' x hx)
  obtain ⟨q, hq, hqD, hr⟩ := witness M.toModel hdk
    (M.b_responds hp hpk (.const hk) (.const hwk) (.var hne 0)) hr
  exact ⟨q, hq, hqD, (responds_iff H).mp hr⟩

end TopologyByExample.Forcing.CompactPoints.Joint
