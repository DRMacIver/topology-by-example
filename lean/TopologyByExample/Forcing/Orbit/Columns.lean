/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Table

/-!
# Commuting a finite change with restriction of conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {R D π N z j e C Y A p q i α β g h : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W
local notation "κ" => aleph2In V

namespace Table

variable (t : Table V π e C Y A) (l : Layout V R D π N z j e C Y)
  (hg : g ∈ finSubsetsIn V (aleph1In V)) (hp : p ∈ fsDomain V (aleph2In V))

include t hg hp

theorem point : apply (apply A g) p ∈ fsDomain V κ := (t.map g hg p hp).1

theorem support : dom (apply (apply A g) p) = dom p := (t.map g hg p hp).2.1

theorem value (hβ : β ∈ dom p) :
    apply (apply (apply A g) p) β = apply (labels V π e C Y β g) (apply p β) :=
  (t.map g hg p hp).2.2 β hβ

omit hp in
theorem prefix_mem (ha : α ∈ V) (hs : α ⊆ κ) (hp : p ∈ fsDomain V α) :
    apply (apply A g) p ∈ fsDomain V α := by
  obtain ⟨h, hd⟩ := (mem_fsDomain_iff_dom_subset ha aleph2In_mem hs).mp hp
  exact (mem_fsDomain_iff_dom_subset ha aleph2In_mem hs).mpr
    ⟨t.point hg h, by rwa [t.support hg h]⟩

omit t hg in
theorem label_mem (hβ : β ∈ dom p) : apply p β ∈ W :=
  have h := (mem_fsDomain aleph2In_mem).mp hp
  (ZFSet.pair_mem_prod.mp (h.2.1 (pair_apply_mem h.2.2.1 hβ))).2

omit t hg in
theorem eq_of_same (hq : q ∈ fsDomain V κ) (hd : dom q = dom p)
    (he : ∀ β ∈ dom p, apply q β = apply p β) : q = p := by
  have h := ((mem_fsDomain aleph2In_mem).mp hq).2.2.1.isFunc_dom_ran
  rw [hd] at h
  exact isFunc_ext h ((mem_fsDomain aleph2In_mem).mp hp).2.2.1.isFunc_dom_ran he

omit hp in
theorem one : apply (apply A g) ∅ = ∅ := by
  have h : (∅ : ZFSet.{u}) ∈ fsDomain V κ := empty_mem_fsDomain aleph2In_mem
  exact eq_of_same h (t.point hg h) (t.support hg h) fun _ h' ↦
    (ZFSet.notMem_empty _ (dom_empty ▸ h')).elim

theorem cut (ha : α ∈ V) (hs : α ⊆ κ) :
    restrict (apply (apply A g) p) α = apply (apply A g) (restrict p α) := by
  have hr {q} (h : q ∈ fsDomain V κ) : restrict q α ∈ fsDomain V κ :=
    fsDomain_mono ha aleph2In_mem hs (restrict_mem_fsDomain aleph2In_mem ha hs h)
  have hm := t.point hg hp
  refine eq_of_same (t.point hg (hr hp)) (hr hm) ?_ ?_
  · rw [t.support hg (hr hp), dom_restrict, t.support hg hp, dom_restrict]
  intro β hβ
  rw [t.support hg (hr hp)] at hβ
  rw [t.value hg (hr hp) hβ]
  rw [dom_restrict] at hβ
  obtain ⟨hd, hb⟩ := ZFSet.mem_inter.mp hβ
  have hd' : β ∈ dom (apply (apply A g) p) := by rwa [t.support hg hp]
  rw [apply_restrict ((mem_fsDomain aleph2In_mem).mp hm).2.2.1 hd' hb, t.value hg hp hd,
    apply_restrict ((mem_fsDomain aleph2In_mem).mp hp).2.2.1 hd hb]

include l

omit hg in
theorem id : apply (apply A ∅) p = p := by
  have h : (∅ : ZFSet.{u}) ∈ Γ := empty_mem_finSubsetsIn aleph1In_mem
  refine eq_of_same hp (t.point h hp) (t.support h hp) fun β hβ ↦ ?_
  rw [t.value h hp hβ, l.id β (label_mem hp hβ)]

theorem mul (hh : h ∈ Γ) : apply (apply A g) (apply (apply A h) p) =
    apply (apply A (add g h)) p := by
  have hk := add_fin aleph1In_mem hg hh
  refine eq_of_same (t.point hk hp) (t.point hg (t.point hh hp)) ?_ ?_
  · rw [t.support hg (t.point hh hp), t.support hh hp, t.support hk hp]
  intro β hβ
  rw [t.support hk hp] at hβ
  have hβ' : β ∈ dom (apply (apply A h) p) := by rwa [t.support hh hp]
  rw [t.value hg (t.point hh hp) hβ', t.value hh hp hβ, t.value hk hp hβ,
    l.mul hg hh β (label_mem hp hβ)]

end Table

end TopologyByExample.Forcing.Orbit
