/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Preparation
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# Stabilising labels along a decreasing chain

Suppose every set of labels collected along a decreasing chain is
countable. If the order has lower bounds for countable chains, each
condition has a refinement below which only countably many labels can
occur. Otherwise we can keep choosing new labels for `ω₁` steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X Y A B f α x y p : ZFSet.{u}}

/-- First projections preserve countability. -/
theorem dom_countable (hB : B ∈ V) (hc : IsCountableIn V B) : IsCountableIn V (dom B) := by
  have hy := ran_mem hB
  refine SouslinPair.countable_of_relation (dom_mem hB) hB hc
    (R := fun x z ↦ ∃ y ∈ ran B, z = ZFSet.pair x y) (by zfdef) ?_ ?_
  · intro x hx
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact ⟨_, hy, y, mem_ran.mpr ⟨x, hy⟩, rfl⟩
  · rintro x - x' - z - ⟨y, -, rfl⟩ ⟨y', -, h⟩
    exact (ZFSet.pair_inj.mp h).1

/-- Second projections preserve countability. -/
theorem ran_countable (hB : B ∈ V) (hc : IsCountableIn V B) : IsCountableIn V (ran B) := by
  have hx := dom_mem hB
  refine SouslinPair.countable_of_relation (ran_mem hB) hB hc
    (R := fun y z ↦ ∃ x ∈ dom B, z = ZFSet.pair x y) (by zfdef) ?_ ?_
  · intro y hy
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact ⟨_, hx, x, mem_dom.mpr ⟨y, hx⟩, rfl⟩
  · rintro y - y' - z - ⟨x, -, rfl⟩ ⟨x', -, h⟩
    exact (ZFSet.pair_inj.mp h).2

/-- The values of a function on a countable domain form a countable set. -/
theorem values_countable (hA : A ∈ V) (hc : IsCountableIn V A) (hf : f ∈ V)
    (h : ZFSet.IsFunc A B f) : IsCountableIn V (ran f) :=
  isCountableIn_of_hasInjectionIn (ran_mem hf) hA (hasInjectionIn_ran_of_func hA hf h) hc

/-- For an internal countable chain of elements of a possibly restricted poset,
there is a common stronger element in the same set. -/
def Closed (P : ForcingPoset V) (X : ZFSet.{u}) : Prop :=
  ∀ C ∈ ctbl V X, (∀ x ∈ C, ∀ y ∈ C, P.Le x y ∨ P.Le y x) →
    ∃ q ∈ X, ∀ x ∈ C, P.Le q x

variable {P : ForcingPoset V}

/-- The forcing order is definable. -/
theorem le_def (P : ForcingPoset V) : Definable2 V P.Le :=
  (P.delta0_le 0 1).toDefinable

private def Fresh (P : ForcingPoset V) (X Y p : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (α f z : ZFSet.{u}) : Prop :=
  ∃ x ∈ X, ∃ y ∈ Y, z = ZFSet.pair x y ∧ R x y ∧ P.Le x p ∧
    ∀ i ∈ α, ∀ x' ∈ X, ∀ y' ∈ Y, ZFSet.pair i (ZFSet.pair x' y') ∈ f →
      P.Le x x' ∧ y ≠ y'

private theorem earlier {i j x' y' : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hf : ZFSet.IsFunc α (ZFSet.prod X Y) f)
    (h : ∀ i ∈ α, Fresh P X Y p R i (restrict f i) (apply f i))
    (hi : ZFSet.pair i (ZFSet.pair x y) ∈ f)
    (hj : ZFSet.pair j (ZFSet.pair x' y') ∈ f) (hij : i ∈ j) :
    P.Le x' x ∧ y' ≠ y := by
  have hjα := (ZFSet.pair_mem_prod.mp (hf.1 hj)).1
  obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hf.1 hi)).2
  obtain ⟨u, -, v, -, he, -, -, h'⟩ := h j hjα
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
    ((apply_eq_of_mem (isFunction_of_isFunc hf) hj).symm.trans he)
  exact h' i hij x hx y hy (mem_restrict.mpr ⟨hi, i, hij, _, rfl⟩)

private theorem fresh_step {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hX : X ∈ V) (hs : X ⊆ P.P) (hY : Y ∈ V) (hp : p ∈ X)
    (hc : Closed P X) (hn : ∀ q ∈ X, P.Le q p → ∀ B ∈ ctbl V Y,
      ∃ x ∈ X, P.Le x q ∧ ∃ y ∈ Y, R x y ∧ y ∉ B)
    (hα : α ∈ aleph1In V) (hfm : f ∈ V) (hf : ZFSet.IsFunc α (ZFSet.prod X Y) f)
    (h : ∀ i ∈ α, Fresh P X Y p R i (restrict f i) (apply f i)) :
    ∃ z ∈ ZFSet.prod X Y, Fresh P X Y p R α f z := by
  have hcm := ran_mem hfm
  have hcc := values_countable (trans aleph1In_mem hα) (isCountableIn_of_mem_aleph1In hα) hfm hf
  have hr {x y} (hxy : ZFSet.pair x y ∈ ran f) : x ∈ X ∧ y ∈ Y ∧ P.Le x p := by
    obtain ⟨i, hi⟩ := mem_ran.mp hxy
    obtain ⟨hiα, hxy⟩ := ZFSet.pair_mem_prod.mp (hf.1 hi)
    obtain ⟨u, hu, v, hv, he, -, h₁, -⟩ := h i hiα
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
      ((apply_eq_of_mem (isFunction_of_isFunc hf) hi).symm.trans he)
    exact ⟨hu, hv, h₁⟩
  have he {x} (hx : x ∈ dom (ran f)) : x ∈ X ∧ P.Le x p := by
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact ⟨(hr hy).1, (hr hy).2.2⟩
  have hb : ran (ran f) ∈ ctbl V Y := (mem_ctbl hY).mpr
    ⟨ran_mem hcm, fun y hy ↦ (hr (mem_ran.mp hy).choose_spec).2.1, ran_countable hcm hcc⟩
  have hC : insert p (dom (ran f)) ∈ ctbl V X := (mem_ctbl hX).mpr
    ⟨insert_mem (trans hX hp) (dom_mem hcm),
      fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hp) fun h ↦ (he h).1,
      isCountableIn_insert (trans hX hp) (dom_mem hcm) (dom_countable hcm hcc)⟩
  have hlin : ∀ u ∈ insert p (dom (ran f)), ∀ v ∈ insert p (dom (ran f)),
      P.Le u v ∨ P.Le v u := by
    intro u hu v hv
    rcases ZFSet.mem_insert_iff.mp hu with hu0 | hu <;>
      rcases ZFSet.mem_insert_iff.mp hv with hv0 | hv
    · subst u v
      exact Or.inl (P.le_refl _ (hs hp))
    · subst u
      exact Or.inr (he hv).2
    · subst v
      exact Or.inl (he hu).2
    obtain ⟨y, hy⟩ := mem_dom.mp hu
    obtain ⟨i, hi⟩ := mem_ran.mp hy
    obtain ⟨z, hz⟩ := mem_dom.mp hv
    obtain ⟨j, hj⟩ := mem_ran.mp hz
    have ho := isOrdinal_aleph1In.mem hα
    rcases ZFSet.IsOrdinal.mem_trichotomous
        (ho.mem (ZFSet.pair_mem_prod.mp (hf.1 hi)).1)
        (ho.mem (ZFSet.pair_mem_prod.mp (hf.1 hj)).1) with hij | hij | hij
    · exact Or.inr (earlier hf h hi hj hij).1
    · subst j
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hf).2 i _ _ hi hj)
      exact Or.inl (P.le_refl _ (he hu).2.mem_left)
    · exact Or.inl (earlier hf h hj hi hij).1
  obtain ⟨q, hq, hlow⟩ := hc _ hC hlin
  obtain ⟨x, hx, hxq, y, hy, hR, hnew⟩ := hn _ hq (hlow _ (ZFSet.mem_insert _ _)) _ hb
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, x, hx, y, hy, rfl, hR,
    hxq.trans (hlow _ (ZFSet.mem_insert _ _)), ?_⟩
  intro i _ x' _ y' _ h'
  have h' := mem_ran.mpr ⟨i, h'⟩
  exact ⟨hxq.trans (hlow _ (ZFSet.mem_insert_of_mem _ (mem_dom.mpr ⟨_, h'⟩))),
    fun he ↦ hnew (he.symm ▸ mem_ran.mpr ⟨_, h'⟩)⟩


/-- Suppose distinct labels of comparable conditions are related by `S`, and
all sets of pairwise related labels are countable. Below a stronger condition
there are only countably many possible labels. -/
theorem exists_stable {R S : ZFSet.{u} → ZFSet.{u} → Prop}
    (hX : X ∈ V) (hs : X ⊆ P.P) (hY : Y ∈ V) (hp : p ∈ X)
    (hc : Closed P X) (hR : Definable2 V R)
    (hthin : ∀ B ∈ V, B ⊆ Y → (∀ y ∈ B, ∀ z ∈ B, y ≠ z → S y z) → IsCountableIn V B)
    (hpairs : ∀ x ∈ X, ∀ x' ∈ X, (P.Le x x' ∨ P.Le x' x) →
      ∀ y ∈ Y, ∀ y' ∈ Y, R x y → R x' y' → y ≠ y' → S y y') :
    ∃ q ∈ X, P.Le q p ∧ ∃ B ∈ ctbl V Y, ∀ x ∈ X, P.Le x q → ∀ y ∈ Y, R x y → y ∈ B := by
  by_contra! hn
  have hpm := trans hX hp
  have hd : Definable3 V (Fresh P X Y p R) := by
    unfold Fresh
    zfdef [le_def P, hR]
  obtain ⟨x, hx, -, y, hy, -, -⟩ := hn p hp (P.le_refl _ (hs hp)) ∅
    ((mem_ctbl hY).mpr ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩)
  obtain ⟨f, hf, h⟩ := exists_ord_seq_of_step aleph1In_mem isOrdinal_aleph1In
    (prod_mem hX hY) (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩) hd
      (fun _ hα _ hfm hf h ↦ fresh_step hX hs hY hp hc hn hα hfm hf h)
  obtain ⟨hfm, hf⟩ := (mem_funsIn aleph1In_mem (prod_mem hX hY)).mp hf
  have hfb {z} (hz : z ∈ ran (ran f)) :
      ∃ i ∈ aleph1In V, ∃ u ∈ X, z ∈ Y ∧ ZFSet.pair i (ZFSet.pair u z) ∈ f ∧ R u z := by
    obtain ⟨u, hu⟩ := mem_ran.mp hz
    obtain ⟨i, hi⟩ := mem_ran.mp hu
    have hiα := (ZFSet.pair_mem_prod.mp (hf.1 hi)).1
    obtain ⟨u', hu', z', hz', he, h', -⟩ := h i hiα
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
      ((apply_eq_of_mem (isFunction_of_isFunc hf) hi).symm.trans he)
    exact ⟨i, hiα, u, hu', hz', hi, h'⟩
  have hb := ran_mem (ran_mem hfm)
  have hbc : IsCountableIn V (ran (ran f)) := by
    refine hthin _ hb (fun z hz ↦ ?_) ?_
    · obtain ⟨-, -, -, -, hy, -⟩ := hfb hz
      exact hy
    intro z hz w hw hne
    obtain ⟨i, hi, a, ha, hzY, hi', ha'⟩ := hfb hz
    obtain ⟨j, hj, b, hb, hwY, hj', hb'⟩ := hfb hw
    refine hpairs a ha b hb ?_ z hzY w hwY ha' hb' hne
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hi)
        (isOrdinal_aleph1In.mem hj) with hij | hij | hij
    · exact Or.inr (earlier hf h hi' hj' hij).1
    · subst j
      exact (hne (ZFSet.pair_inj.mp ((isFunction_of_isFunc hf).2 i _ _ hi' hj')).2).elim
    · exact Or.inl (earlier hf h hj' hi' hij).1
  refine not_isCountableIn_aleph1In (M := V) (SouslinPair.countable_of_relation
    aleph1In_mem hb hbc (R := fun i z ↦ ∃ u ∈ X, ZFSet.pair i (ZFSet.pair u z) ∈ f)
    (by zfdef) ?_ ?_)
  · intro i hi
    obtain ⟨w, hw, -⟩ := hf.2 i hi
    obtain ⟨u, hu, z, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hf.1 hw)).2
    exact ⟨z, mem_ran.mpr ⟨u, mem_ran.mpr ⟨i, hw⟩⟩, u, hu, hw⟩
  · rintro i hi j hj z - ⟨u, -, hu⟩ ⟨v, -, hv⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hi)
        (isOrdinal_aleph1In.mem hj) with hij | hij | hij
    · exact ((earlier hf h hu hv hij).2 rfl).elim
    · exact hij
    · exact ((earlier hf h hv hu hij).2 rfl).elim

end TopologyByExample.Forcing.CapturePatterns
