/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerTables

/-!
# The density threshold for powers

An elementary version of the Hewitt–Marczewski–Pondiczery
theorem. For nontrivial Hausdorff factors, distinct coordinates
have distinct traces on any dense set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open Cardinal Cardinals

universe u

variable {I X : Type u} [TopologicalSpace X] {κ : Cardinal.{u}}

/-- Realise every finite choice of entries from a small dense set. -/
theorem density_upper [Nonempty X] (hk : ℵ₀ ≤ κ) (hx : density X ≤ κ)
    (hi : #I ≤ 2 ^ κ) : density (I → X) ≤ κ := by
  classical
  obtain ⟨D, hd, hD⟩ := (density_le_iff hk).mp hx
  have : Nonempty D := hd.nonempty.to_subtype
  have : Infinite κ.out := by rw [← aleph0_le_mk_iff, mk_out]; exact hk
  have hl : #I ≤ #(κ.out → Bool) := by
    rw [mk_arrow, mk_out, mk_bool, lift_two, lift_uzero]
    exact hi
  obtain ⟨e⟩ := hl
  let f (t : Table.Code κ.out D) (i : I) : X := (Table.read e t i).val
  refine (density_le_iff hk).mpr ⟨range f, ?_, mk_range_le.trans (Table.size hk (mk_out _).le hD)⟩
  rw [dense_iff_inter_open]
  rintro U hu ⟨x, hx⟩
  obtain ⟨F, V, hv, he⟩ := isOpen_pi_iff.mp hu x hx
  have hit (i : F) : ∃ d : D, d.val ∈ V i := by
    obtain ⟨d, h₁, h₂⟩ := hd.inter_open_nonempty _ (hv i i.property).1
      ⟨x i, (hv i i.property).2⟩
    exact ⟨⟨d, h₂⟩, h₁⟩
  choose d hit using hit
  obtain ⟨t, ht⟩ := Table.write e e.injective F d
  refine ⟨_, he ?_, mem_range_self t⟩
  intro i hi
  change (Table.read e t (⟨i, hi⟩ : F).val).val ∈ V i
  rw [ht]
  exact hit ⟨i, hi⟩

/-- The traces of one open set distinguish all coordinates. -/
theorem density_lower [T2Space X] [Nontrivial X] (hk : ℵ₀ ≤ κ)
    (hd : density (I → X) ≤ κ) : #I ≤ 2 ^ κ := by
  classical
  obtain ⟨D, hd, hD⟩ := (density_le_iff hk).mp hd
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨U, V, hu, hv, ha, hb, huv⟩ := t2_separation hab
  let g (i : I) := {z : D | z.val i ∈ U}
  have h : Injective g := by
    intro i j he
    by_contra hij
    have ho := (hu.preimage (continuous_apply (A := fun _ : I ↦ X) i)).inter
      (hv.preimage (continuous_apply (A := fun _ : I ↦ X) j))
    obtain ⟨x, ⟨hx, hy⟩, hd'⟩ := hd.inter_open_nonempty _ ho
      ⟨update (fun _ ↦ a) j b, by simpa [hij] using And.intro ha hb⟩
    have hm : (⟨x, hd'⟩ : D) ∈ g i := hx
    rw [he] at hm
    exact disjoint_left.mp huv hm hy
  exact (mk_le_of_injective h).trans (mk_set.trans_le (power_le_power_left two_ne_zero hD))


/-- Density in powers of a nontrivial Hausdorff factor of density at most κ. -/
theorem density_iff [T2Space X] [Nontrivial X] (hk : ℵ₀ ≤ κ) (hx : density X ≤ κ) :
    density (I → X) ≤ κ ↔ #I ≤ 2 ^ κ :=
  ⟨density_lower hk, density_upper hk hx⟩


end TopologyByExample.MartinPower
