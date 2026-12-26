/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureCovers
public import Mathlib.Topology.NhdsWithin
import Mathlib.Tactic.TypeStar

/-!
# Products of quasi-H-closed spaces

A space is quasi-H-closed if and only if every ultrafilter has a point such that
the closure of every open neighbourhood of the point belongs to the ultrafilter.
This yields an arbitrary product theorem. A tube argument also treats the product
of an almost Lindelöf space with a quasi-H-closed space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace QuasiHClosedSpace

/-- Quasi-H-closedness is equivalent to the existence of a θ-limit for every ultrafilter. -/
theorem iff_ultrafilter :
    QuasiHClosedSpace X ↔ ∀ F : Ultrafilter X,
      ∃ x : X, ∀ U : Set X, IsOpen U → x ∈ U → closure U ∈ F := by
  classical
  constructor
  · intro h F
    by_contra! hn
    choose U ho hx hbad using hn
    obtain ⟨s, hs, hcov⟩ := ClosureCover.elim (b := .finite) h U ho (fun x ↦ ⟨x, hx x⟩)
    have hfull : (⋃ x ∈ s, closure (U x)) = univ :=
      eq_univ_of_forall fun y ↦ by
        obtain ⟨x, hx, hy⟩ := hcov y
        exact mem_iUnion₂.mpr ⟨x, hx, hy⟩
    have hm : (⋃ x ∈ s, closure (U x)) ∈ F := hfull.symm ▸ univ_mem
    obtain ⟨x, -, hm⟩ := (Ultrafilter.finite_biUnion_mem_iff hs).mp hm
    exact hbad x hm
  · intro h 𝒰 ho hc
    by_contra hn
    have hmiss (s : Finset 𝒰) : ∃ x : X, ∀ i ∈ s, x ∉ closure (i : Set X) := by
      by_contra! hcov
      refine hn ⟨Subtype.val '' (s : Set 𝒰), image_subset_iff.mpr fun i _ ↦ i.property,
        s.finite_toSet.image _, fun x ↦ ?_⟩
      obtain ⟨i, hi, hx⟩ := hcov x
      exact ⟨i.val, mem_image_of_mem _ hi, hx⟩
    choose p hp using hmiss
    let G : Ultrafilter (Finset 𝒰) := Ultrafilter.of atTop
    obtain ⟨x, hx⟩ := h (G.map p)
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
    let i : 𝒰 := ⟨U, hU⟩
    have hm : ∀ᶠ s in (G : Filter (Finset 𝒰)), p s ∈ closure U :=
      Ultrafilter.mem_map.mp (hx U (ho U hU) hxU)
    have ht : ∀ᶠ s in (G : Filter (Finset 𝒰)), i ∈ s :=
      Ultrafilter.of_le atTop ((eventually_ge_atTop ({i} : Finset 𝒰)).mono
        fun _ hs ↦ hs (Finset.mem_singleton_self _))
    obtain ⟨s, hs, hsp⟩ := (ht.and hm).exists
    exact hp s i hs hsp

/-- Every product of quasi-H-closed spaces is quasi-H-closed. -/
theorem pi {ι : Type*} {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    (h : ∀ i, QuasiHClosedSpace (A i)) : QuasiHClosedSpace (∀ i, A i) := by
  refine iff_ultrafilter.mpr fun F ↦ ?_
  choose p hp using fun i ↦ iff_ultrafilter.mp (h i) (F.map (Function.eval i))
  refine ⟨p, fun U ho hx ↦ ?_⟩
  obtain ⟨s, V, hv, hsub⟩ := isOpen_pi_iff.mp ho p hx
  have ht : ∀ᶠ f in (F : Filter (∀ i, A i)), ∀ i ∈ s, f i ∈ closure (V i) :=
    (eventually_all_finset s).mpr fun i hi ↦
      Ultrafilter.mem_map.mp (hp i _ (hv i hi).1 (hv i hi).2)
  exact ht.mono fun f hf ↦ closure_mono hsub (mem_closure_pi.mpr hf)

/-- Finitely many selected closures over a point cover a closed tube over that point. -/
theorem tube (h : QuasiHClosedSpace Y) (𝒰 : Set (Set (X × Y))) (ho : ∀ U ∈ 𝒰, IsOpen U)
    (hc : ⋃₀ 𝒰 = univ) (x : X) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ ∃ t ⊆ 𝒰, t.Finite ∧
      ∀ z : X × Y, z.1 ∈ closure W → ∃ U ∈ t, z ∈ closure U := by
  choose U hu hx using fun y : Y ↦ mem_sUnion.mp
    (hc.symm ▸ mem_univ (x, y) : (x, y) ∈ ⋃₀ 𝒰)
  choose A B ha hxA hb hyB hsub using fun y ↦ mem_nhds_prod_iff'.mp
    ((ho _ (hu y)).mem_nhds (hx y))
  obtain ⟨s, hs, hcov⟩ := ClosureCover.elim (b := .finite) h B hb (fun y ↦ ⟨y, hyB y⟩)
  have hf : s.Finite := hs
  refine ⟨⋂ y ∈ s, A y, hf.isOpen_biInter (fun y _ ↦ ha y),
    mem_iInter₂.mpr (fun y _ ↦ hxA y), U '' s, image_subset_iff.mpr (fun y _ ↦ hu y),
    hf.image U, fun z hz ↦ ?_⟩
  obtain ⟨y, hy, hzy⟩ := hcov z.2
  refine ⟨U y, mem_image_of_mem U hy, closure_mono (hsub y) ?_⟩
  rw [closure_prod_eq]
  exact ⟨closure_mono (biInter_subset_of_mem hy) hz, hzy⟩

/-- Quasi-H-closed factors preserve either of the two closure selection bounds. -/
theorem prod_closureCover {b : ClosureCoverSize} (hX : ClosureCover b X)
    (hY : QuasiHClosedSpace Y) : ClosureCover b (X × Y) := by
  intro 𝒰 ho hc
  choose W hw hx t ht hf hcov using hY.tube 𝒰 ho hc
  obtain ⟨s, hs, hsel⟩ := hX.elim W hw (fun x ↦ ⟨x, hx x⟩)
  refine ⟨⋃ x ∈ s, t x, iUnion₂_subset fun x _ ↦ ht x, hs.biUnion_finite hf, fun z ↦ ?_⟩
  obtain ⟨x, hxs, hzx⟩ := hsel z.1
  obtain ⟨U, hU, hzU⟩ := hcov x z hzx
  exact ⟨U, mem_iUnion₂.mpr ⟨x, hxs, hU⟩, hzU⟩

/-- Binary products preserve quasi-H-closedness across different universes. -/
theorem prod (hX : QuasiHClosedSpace X) (hY : QuasiHClosedSpace Y) :
    QuasiHClosedSpace (X × Y) :=
  prod_closureCover (b := .finite) hX hY

/-- Quasi-H-closedness of a nonempty binary product is equivalent to that of its factors. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    QuasiHClosedSpace (X × Y) ↔ QuasiHClosedSpace X ∧ QuasiHClosedSpace Y :=
  ⟨fun h ↦ ⟨image h continuous_fst Prod.fst_surjective,
    image h continuous_snd Prod.snd_surjective⟩, fun h ↦ prod h.1 h.2⟩

/-- A countable power is quasi-H-closed exactly when its base is. -/
theorem power_iff : QuasiHClosedSpace (ℕ → X) ↔ QuasiHClosedSpace X :=
  ⟨of_power, fun h ↦ pi fun _ ↦ h⟩

end QuasiHClosedSpace

/-- A quasi-H-closed factor preserves the almost Lindelöf property. -/
theorem AlmostLindelofSpace.prod_quasiHClosed (hX : AlmostLindelofSpace X)
    (hY : QuasiHClosedSpace Y) : AlmostLindelofSpace (X × Y) :=
  QuasiHClosedSpace.prod_closureCover (b := .countable) hX hY

end TopologyByExample
