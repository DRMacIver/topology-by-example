/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedPolish

/-!
# Total disconnectedness of the thin seed

Connected subsets project to a single Cantor coordinate. A nontrivial vertical
interval would meet a completed row, and then also one of the deleted open
intervals adjacent to a retained midpoint. Thus all connected subsets are
singletons.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5ThinSeed.StripData

variable (d : StripData)

/-- A strip point on a row is one of that row's retained ports. -/
theorem mem_ports_of_mem_strip_row {p : Ambient} (hp : p ∈ d.strip) {n : ℕ}
    (hn : p ∈ d.row n) : p ∈ d.ports n := by
  by_contra hm
  exact hp (mem_iUnion.mpr ⟨n, hn, hm⟩)

/-- No nontrivial vertical interval lies in the residual strip. -/
theorem not_vertical_interval_subset (c : Horizontal) {a b : ℝ} (hab : a < b) :
    ¬(fun t : ℝ ↦ (c, t)) '' Icc a b ⊆ d.strip := by
  intro hsub
  obtain ⟨n, t, ht, htn⟩ := d.vertical_dense c a b hab
  have htS : (c, t) ∈ d.strip := hsub ⟨t, ⟨ht.1.le, ht.2.le⟩, rfl⟩
  obtain ⟨k, hkt⟩ := d.mem_ports_of_mem_strip_row htS htn
  have hc : d.coordinate (n, k) = c := congrArg Prod.fst hkt
  have hmid : d.midpoint (n, k) = t := congrArg Prod.snd hkt
  have hlow : d.lower n c < t := by
    simpa only [hc, hmid] using d.lower_lt_midpoint (n, k)
  obtain ⟨s, hls, hst⟩ := exists_between (max_lt ht.1 hlow)
  have hsa : a < s := (le_max_left _ _).trans_lt hls
  have hsl : d.lower n c < s := (le_max_right _ _).trans_lt hls
  have hsS : (c, s) ∈ d.strip := hsub ⟨s, ⟨hsa.le, (hst.trans ht.2).le⟩, rfl⟩
  have hsn : (c, s) ∈ d.row n := ⟨hsl.le, hst.le.trans htn.2⟩
  obtain ⟨l, hls⟩ := d.mem_ports_of_mem_strip_row hsS hsn
  have hlk : l = k := congrArg Prod.snd
    (d.coordinate_injective ((congrArg Prod.fst hls).trans hc.symm))
  have hst' : t = s := hmid.symm.trans (by simpa only [hlk, port] using congrArg Prod.snd hls)
  exact (ne_of_lt hst) hst'.symm

/-- The full residual strip is totally disconnected. -/
theorem isTotallyDisconnected_strip : IsTotallyDisconnected d.strip := by
  have : TotallyDisconnectedSpace Horizontal :=
    cantorSetHomeomorphNatToBool.symm.totallyDisconnectedSpace
  intro S hSS hS x hx y hy
  have hfst : (Prod.fst '' S).Subsingleton :=
    (hS.image Prod.fst continuous_fst.continuousOn).subsingleton
  have hxy : x.1 = y.1 := hfst (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  have hcoord (z : Ambient) (hz : z ∈ S) : z.1 = x.1 :=
    hfst (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
  have hI := (hS.image Prod.snd continuous_snd.continuousOn).ordConnected
  have hvertical {a b : ℝ} (ha : a ∈ Prod.snd '' S) (hb : b ∈ Prod.snd '' S) :
      (fun t : ℝ ↦ (x.1, t)) '' Icc a b ⊆ d.strip := by
    rintro _ ⟨t, ht, rfl⟩
    obtain ⟨z, hz, hzt⟩ := hI.out ha hb ht
    have he : z = (x.1, t) := Prod.ext (hcoord z hz) hzt
    change (x.1, t) ∈ d.strip
    rw [← he]
    exact hSS hz
  apply Prod.ext hxy
  rcases lt_trichotomy x.2 y.2 with hlt | he | hgt
  · exact False.elim (d.not_vertical_interval_subset x.1 hlt
      (hvertical (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)))
  · exact he
  · exact False.elim (d.not_vertical_interval_subset x.1 hgt
      (hvertical (mem_image_of_mem _ hy) (mem_image_of_mem _ hx)))

instance : TotallyDisconnectedSpace d.Space :=
  totallyDisconnectedSpace_subtype_iff.mpr
    (fun S hS ↦ d.isTotallyDisconnected_strip S (hS.trans d.thin_subset_strip))

end TopologyByExample.Conj5ThinSeed.StripData
