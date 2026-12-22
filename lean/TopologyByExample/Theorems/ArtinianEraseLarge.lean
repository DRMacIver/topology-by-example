/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianEraseClosed
public import TopologyByExample.Theorems.ArtinianDoubledEnds
import TopologyByExample.Theorems.LeafBundle025
import all TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions

/-!
# Small closed fibres after erasing closed marks

Keep the marked isolated points. Use doubletons on closed points
and large fibres elsewhere so that pseudonormality still fails.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

universe u

open InfiniteBase

variable {X : Type u} [TopologicalSpace X] [ArtinianSpace X] [T0Space X]
  [Infinite X] {P : X → Prop} {H D C : Prop}

/-- With a marked isolated point but no marked closed point, double
the closed fibres while increasing the total size arbitrarily. -/
theorem Marks.small_closed (f : Marks P True False H D C) {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ)
    (hbad : ¬CollectionwiseHausdorffSpace X) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Large X Y κ ∧
      HasIsolatedPoint Y ∧ ¬HasClosedPoint Y ∧ CollectionwiseHausdorffSpace Y ∧
      ¬VanDouwenDSpace Y ∧ (HasCutPoint Y ↔ C) ∧ ¬LocallyInjectivelyPathConnectedSpace Y ∧
      ¬PseudonormalSpace Y ∧ ¬HomeomorphismFixedPointProperty Y ∧
      (∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨d, _, hd, hnd, _⟩ := two_middle (X := X)
  obtain ⟨_, b, c, -, -, hp⟩ := InfiniteBase.choose hd
  obtain ⟨hb, hc, hab, hac, -, hcb⟩ := hp hbad
  let S (x : X) := P x ∧ IsOpen ({x} : Set X)
  let T (x : X) := IsClosed ({x} : Set X)
  have ht : (2 : Cardinal.{u}) < ℵ₀ := ofNat_lt_aleph0
  obtain ⟨Y, t, p, m, h, hs, hsmall, hlarge, hm⟩ := three_sizes S T (ht.trans_le hk)
  have hy := large h hk hm (hlarge d (fun he ↦ hd he.2) hnd)
  have hn (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ False :=
    iff_false_intro fun he ↦ f.closed.mp ⟨x, hx, ((hs x).mp he).1⟩
  obtain ⟨a, ha, hna, hpa⟩ := f.high
  have he := (hs a).mpr ⟨hpa trivial, ha⟩
  obtain ⟨e, hne, heP, heM⟩ := f.move
  have he' := invariant_sizes h hs hsmall hlarge e fun x ↦
    ⟨and_congr (heP x).symm (endpoint_image e x).1.symm, (endpoint_image e x).2.symm⟩
  refine ⟨Y, t, hy, h.endpoints.1.mpr ⟨a, ha, he⟩, ?_,
    (cwh_all h hn).mpr (Or.inl id), fun hY ↦ ((dSpace_all h hn).mp hY).1, ?_, ?_,
    InfiniteBase.not_pseudo h hab hac hb hc hcb ((hsmall b (Or.inr hb)).trans ht.le), ?_, ?_⟩
  · rw [h.endpoints.2]
    rintro ⟨x, hx, h₁⟩
    exact (hn _ hx).mp h₁
  · rw [h.cut_iff, ← f.cuts]
    constructor
    · rintro ⟨hpc, x, hx, h₁⟩
      exact ⟨hpc, x, hx, ((hs x).mp h₁).1⟩
    rintro ⟨hpc, x, hx, hp⟩
    have ho := (isClosed_or_isOpen_of_cut hx).resolve_left fun h ↦ f.closed.mp ⟨x, h, hp⟩
    exact ⟨hpc, x, hx, (hs x).mpr ⟨hp, ho⟩⟩
  · intro hY
    have hu : m a < 𝔠 := by rw [he]; exact one_le_aleph0.trans_lt aleph0_lt_continuum
    exact hna (h.local_paths_iff.mp hY a ha hu).1
  · intro hf
    obtain ⟨x, hx, hx'⟩ := h.hfpp_iff.mp hf e he'
    exact heM x ((hs x).mp hx').1 hx
  by_contra h'
  exact hne (((h.trivial_stabilizer_iff hy.not_t0).mp h').1 e he')

end TopologyByExample.MarkedFibres.Moving
