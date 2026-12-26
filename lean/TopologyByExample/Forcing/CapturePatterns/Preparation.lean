/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CapturePatterns.Base
public import TopologyByExample.Forcing.Layer028

/-!
# The forcing that chooses coherent assignments

A condition is a countable family of pairwise coherent assignments.
Strengthening means adjoining assignments, so a decreasing countable
sequence has its union as a lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D E F s t v w p q a b X : ZFSet.{u}}

/-- The forcing order on a family of sets ordered by reverse inclusion. -/
def extensions (hX : X ∈ V) (he : ∅ ∈ X) : ForcingPoset V where
  P := X
  le := ZFSet.pairSep (fun s t ↦ t ⊆ s) X X
  one := ∅
  P_mem := hX
  le_mem := pairSep_mem (by zfdef) hX hX
  one_mem := empty_mem V
  one_mem_P := he
  le_subset := Filling.pairSep_subset
  le_refl := fun _ h ↦ Filling.pair_mem_pairSep.mpr ⟨h, h, fun _ h ↦ h⟩
  le_trans := fun _ _ _ h k ↦ by
    obtain ⟨hp, -, h₁⟩ := Filling.pair_mem_pairSep.mp h
    obtain ⟨-, hr, h₂⟩ := Filling.pair_mem_pairSep.mp k
    exact Filling.pair_mem_pairSep.mpr ⟨hp, hr, fun _ h ↦ h₁ (h₂ h)⟩
  le_one := fun _ h ↦ Filling.pair_mem_pairSep.mpr ⟨h, he, ZFSet.empty_subset _⟩

/-- The forcing comparison consists of membership and reverse inclusion. -/
theorem extensions_le {hX : X ∈ V} {he : ∅ ∈ X} :
    (extensions hX he).Le s t ↔ s ∈ X ∧ t ∈ X ∧ t ⊆ s :=
  Filling.pair_mem_pairSep

variable {wide : Bool}

/-- Conditions in the preparation over the coordinates in `D`. -/
def families (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) (wide : Bool := false) :=
  ZFSet.sep (fun a ↦ ∀ s ∈ a, ∀ t ∈ a, CoherentIn V D s t) (ctbl V (assignments V D wide))

/-- The family of conditions is an internal set. -/
theorem families_mem (hD : D ∈ V) : families V D wide ∈ V :=
  sep_mem_of_definable (by zfdef [definable_coherentIn hD]) (ctbl_mem (assignments_mem hD))

/-- A condition is countable and its members are pairwise coherent. -/
theorem mem_families (hD : D ∈ V) :
    a ∈ families V D wide ↔ a ∈ V ∧ a ⊆ assignments V D wide ∧ IsCountableIn V a ∧
      ∀ s ∈ a, ∀ t ∈ a, Coherent s t := by
  rw [families, ZFSet.mem_sep, mem_ctbl (assignments_mem hD)]
  constructor
  · rintro ⟨⟨hm, ha, hc⟩, h⟩
    exact ⟨hm, ha, hc, fun s hs t ht ↦ (coherentIn_iff hD (ha hs) (ha ht)).mp (h s hs t ht)⟩
  · rintro ⟨hm, ha, hc, h⟩
    exact ⟨⟨hm, ha, hc⟩, fun s hs t ht ↦ (coherentIn_iff hD (ha hs) (ha ht)).mpr (h s hs t ht)⟩

/-- The empty family is a condition. -/
theorem empty_mem_families (hD : D ∈ V) : ∅ ∈ families V D wide :=
  (mem_families hD).mpr ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- The countably closed preparation, adding coherent assignments on the coordinates in `D`. -/
def prep (hD : D ∈ V) (wide : Bool := false) : ForcingPoset V :=
  extensions (families_mem (wide := wide) hD) (empty_mem_families hD)

/-- The elements of the preparation poset. -/
theorem mem_prep {hD : D ∈ V} :
    a ∈ (prep hD wide).P ↔ a ∈ V ∧ a ⊆ assignments V D wide ∧ IsCountableIn V a ∧
      ∀ s ∈ a, ∀ t ∈ a, Coherent s t :=
  mem_families hD

/-- Strengthening in the preparation means adding assignments. -/
theorem prep_le {hD : D ∈ V} :
    (prep hD wide).Le a b ↔ a ∈ (prep hD wide).P ∧ b ∈ (prep hD wide).P ∧ b ⊆ a :=
  extensions_le

/-- Adjoin one assignment coherent with all the old assignments. -/
theorem insert_prep {hD : D ∈ V} (ha : a ∈ (prep hD wide).P) (hs : s ∈ assignments V D wide)
    (hcoh : ∀ t ∈ a, Coherent s t) : (prep hD wide).Le (insert s a) a := by
  obtain ⟨hm, hp, hc, h⟩ := mem_prep.mp ha
  have hx := trans (assignments_mem hD) hs
  refine prep_le.mpr ⟨mem_prep.mpr ⟨insert_mem hx hm, fun _ hx ↦
    (ZFSet.mem_insert_iff.mp hx).elim (fun he ↦ he ▸ hs) fun h ↦ hp h,
    isCountableIn_insert hx hm hc, ?_⟩, ha, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩
  intro x hx y hy
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hxs <;>
    rcases ZFSet.mem_insert_iff.mp hy with rfl | hys
  · exact coherent_self ((mem_assignments hD).mp hs).2.2.1
  · exact hcoh _ hys
  · exact (hcoh _ hxs).symm
  · exact h x hxs y hys

/-- Two coherent families with coherent cross pairs are compatible. -/
theorem union_prep {hD : D ∈ V} (ha : a ∈ (prep hD wide).P) (hb : b ∈ (prep hD wide).P)
    (h : ∀ s ∈ a, ∀ t ∈ b, Coherent s t) : a ∪ b ∈ (prep hD wide).P := by
  obtain ⟨hm, hp, hc, h₁⟩ := mem_prep.mp ha
  obtain ⟨hn, hq, hd, h₂⟩ := mem_prep.mp hb
  refine mem_prep.mpr ⟨union_mem hm hn, fun _ h ↦
    (ZFSet.mem_union.mp h).elim (fun h ↦ hp h) fun h ↦ hq h,
    isCountableIn_union hm hn hc hd, ?_⟩
  intro s hs t ht
  rcases ZFSet.mem_union.mp hs with hs | hs <;> rcases ZFSet.mem_union.mp ht with ht | ht
  exacts [h₁ s hs t ht, h s hs t ht, (h t ht s hs).symm, h₂ s hs t ht]

/-- The compatibility criterion for preparation conditions. -/
theorem prep_compat {hD : D ∈ V} (ha : a ∈ (prep hD wide).P) (hb : b ∈ (prep hD wide).P) :
    (prep hD wide).Compat a b ↔ ∀ s ∈ a, ∀ t ∈ b, Coherent s t := by
  constructor
  · rintro ⟨p, hp, h₁, h₂⟩ s hs t ht
    exact (mem_prep.mp hp).2.2.2 s ((prep_le.mp h₁).2.2 hs) t ((prep_le.mp h₂).2.2 ht)
  · intro h
    have hu := union_prep ha hb h
    exact ⟨_, hu, prep_le.mpr ⟨hu, ha, fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩,
      prep_le.mpr ⟨hu, hb, fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩⟩

/-- The support of a family of assignments. -/
def support (a : ZFSet.{u}) : ZFSet.{u} := dom (ZFSet.sUnion a)

/-- A coordinate is in the support if some member of the family assigns it a value. -/
theorem mem_support : s ∈ support a ↔ ∃ t ∈ a, s ∈ dom t := by
  constructor
  · intro h
    obtain ⟨y, hy⟩ := mem_dom.mp h
    obtain ⟨t, ht, hy⟩ := ZFSet.mem_sUnion.mp hy
    exact ⟨t, ht, mem_dom.mpr ⟨y, hy⟩⟩
  · rintro ⟨t, ht, h⟩
    obtain ⟨y, hy⟩ := mem_dom.mp h
    exact mem_dom.mpr ⟨y, ZFSet.mem_sUnion.mpr ⟨t, ht, hy⟩⟩

/-- Supports are internal. -/
theorem support_mem (ha : a ∈ V) : support a ∈ V := dom_mem (sUnion_mem ha)

/-- The support of a condition lies in the set of coordinates. -/
theorem support_sub {hD : D ∈ V} (ha : a ∈ (prep hD wide).P) : support a ⊆ D := by
  intro x hx
  obtain ⟨t, ht, hx⟩ := mem_support.mp hx
  exact dom_sub hD ((mem_prep.mp ha).2.1 ht) hx

/-- A preparation condition has countable support. -/
theorem support_countable {hD : D ∈ V} (ha : a ∈ (prep hD wide).P) :
    IsCountableIn V (support a) := by
  obtain ⟨hm, hp, hc, -⟩ := mem_prep.mp ha
  exact hasInjectionIn_dom_sUnion omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hm hc
    fun _ h ↦ ((mem_assignments hD).mp (hp h)).2.2.2

/-- A countable family of pairwise compatible preparation conditions has a common extension. -/
theorem sUnion_prep {hD : D ∈ V} (hp : X ∈ V) (hc : IsCountableIn V X)
    (hs : X ⊆ (prep hD wide).P) (h : ∀ a ∈ X, ∀ b ∈ X, (prep hD wide).Compat a b) :
    ZFSet.sUnion X ∈ (prep hD wide).P := by
  refine mem_prep.mpr ⟨sUnion_mem hp, fun s hs' ↦ ?_,
    isCountableIn_sUnion_of_isCountableIn hp hc (fun _ ha ↦ (mem_prep.mp (hs ha)).2.2.1),
    fun s hs' t ht' ↦ ?_⟩
  · obtain ⟨a, ha, hs'⟩ := ZFSet.mem_sUnion.mp hs'
    exact (mem_prep.mp (hs ha)).2.1 hs'
  · obtain ⟨a, ha, hs'⟩ := ZFSet.mem_sUnion.mp hs'
    obtain ⟨b, hb, ht'⟩ := ZFSet.mem_sUnion.mp ht'
    exact (prep_compat (hs ha) (hs hb)).mp (h a ha b hb) s hs' t ht'

/-- The preparation is countably closed. -/
theorem prep_closed (hD : D ∈ V) (wide : Bool := false) : IsCountablyClosedIn V (prep hD wide) := by
  rw [isCountablyClosedIn_iff_isSigmaClosed]
  intro f hf hfun hd
  have hr : ran f ⊆ (prep hD wide).P := by
    intro a ha
    obtain ⟨i, hi⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hfun.1 hi)).2
  have hle {i j : ℕ} (hij : i ≤ j) : (prep hD wide).Le (apply f (zfNat j)) (apply f (zfNat i)) := by
    induction j, hij using Nat.le_induction with
    | base => exact (prep hD wide).le_refl _ (hd i).mem_right
    | succ j _ ih => exact (hd j).trans ih
  have hm {a} (ha : a ∈ ran f) : ∃ i : ℕ, apply f (zfNat i) = a := by
    obtain ⟨i, hi⟩ := mem_ran.mp ha
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfun.1 hi)).1
    exact ⟨m, apply_eq_of_mem (isFunction_of_isFunc hfun) hi⟩
  have hu : ZFSet.sUnion (ran f) ∈ (prep hD wide).P := by
    refine sUnion_prep (ran_mem hf) (hasInjectionIn_ran_of_func omega_mem hf hfun) hr ?_
    intro a ha b hb
    obtain ⟨i, rfl⟩ := hm ha
    obtain ⟨j, rfl⟩ := hm hb
    exact ⟨_, (hd (max i j)).mem_right, hle (le_max_left _ _), hle (le_max_right _ _)⟩
  refine ⟨_, hu, fun n ↦ prep_le.mpr ⟨hu, (hd n).mem_right, fun x hx ↦ ?_⟩⟩
  have hi : zfNat n ∈ dom f := (dom_eq_of_isFunc hfun).symm ▸ zfNat_mem_omega n
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hfun) hi⟩,
    hx⟩

end TopologyByExample.Forcing.CapturePatterns
