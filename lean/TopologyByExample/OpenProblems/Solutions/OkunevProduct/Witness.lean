/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.OkunevProduct.Product
public import TopologyByExample.OpenProblems.Solutions.OkunevProduct.Lift

/-!
# Two countably tight groups with `G_δ` points whose product is not countably tight

Combining the pieces of this directory: take the uncountable set `B` of `exists_reserved`, the
countably tight group `K = C_p(X_B, 2)`, the countable group `H` of `Product`, and the lift
`G = E(K)` of `Lift`. Then `G` and `H` are Hausdorff topological groups of countable tightness
in which every point is a `G_δ`-set, `H` is countable (so `σ`-compact), and `G × H` is not
countably tight, because it maps openly onto `K × H`, which is not countably tight by Okunev's
argument. Since points of `G × H` are `G_δ`-sets, `G × H` has neither countable `G_δ`-tightness
nor countable `δ`-tightness, while `G` and `H` have both.

The multiplicative versions `Gw` and `Hw` are the witnesses used for Open Problems 1.6.2 and
5.5.1 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Cardinal
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Solutions.OkunevProduct

/-! ### Tightness and the two `G_δ` versions -/

section General

variable {X : Type} [TopologicalSpace X]

theorem isGDeltaTight_of_countablyTight [h : CountablyTightSpace X] : IsGDeltaTight X := by
  intro 𝒢 x _ hx
  obtain ⟨C, hC, hCc, hxC⟩ := h.out _ _ hx
  choose U hU hcU using fun c (hc : c ∈ C) ↦ mem_sUnion.mp (hC hc)
  have : Countable C := hCc.to_subtype
  refine ⟨range fun c : C ↦ U c.val c.property, ?_, countable_range _, closure_mono ?_ hxC⟩
  · rintro _ ⟨c, rfl⟩
    exact hU c.val c.property
  · intro c hc
    exact mem_sUnion.mpr ⟨_, ⟨⟨c, hc⟩, rfl⟩, hcU c hc⟩

theorem isDeltaTight_of_countablyTight [h : CountablyTightSpace X] : IsDeltaTight X := by
  intro 𝒢 x _ hx
  obtain ⟨C, hC, hCc, hxC⟩ := h.out _ _ hx
  exact ⟨C, hC, hCc, hxC⟩

omit [TopologicalSpace X] in
theorem sUnion_singletons (A : Set X) : ⋃₀ ((fun a ↦ ({a} : Set X)) '' A) = A := by
  ext x
  simp

theorem not_isGDeltaTight_of (hG : ∀ x : X, IsGδ ({x} : Set X))
    (h : ¬ CountablyTightSpace X) : ¬ IsGDeltaTight X := by
  intro hX
  refine h ⟨fun A x hx ↦ ?_⟩
  obtain ⟨ℋ, hℋ, hℋc, hxℋ⟩ := hX ((fun a ↦ ({a} : Set X)) '' A) x
    (by rintro _ ⟨a, -, rfl⟩; exact hG a) (by rwa [sUnion_singletons])
  refine ⟨⋃₀ ℋ, (sUnion_mono hℋ).trans (sUnion_singletons A).subset, ?_, hxℋ⟩
  refine hℋc.sUnion fun s hs ↦ ?_
  obtain ⟨a, -, rfl⟩ := hℋ hs
  exact countable_singleton a

theorem not_isDeltaTight_of (hG : ∀ x : X, IsGδ ({x} : Set X))
    (h : ¬ CountablyTightSpace X) : ¬ IsDeltaTight X := by
  intro hX
  refine h ⟨fun A x hx ↦ ?_⟩
  obtain ⟨M, hM, hMc, hxM⟩ := hX ((fun a ↦ ({a} : Set X)) '' A) x
    (by rintro _ ⟨a, -, rfl⟩; exact hG a) (by rwa [sUnion_singletons])
  exact ⟨M, hM.trans (sUnion_singletons A).subset, hMc, hxM⟩

theorem topPseudocharacter_le_of (hG : ∀ x : X, IsGδ ({x} : Set X)) :
    topPseudocharacter X ≤ ℵ₀ := by
  unfold topPseudocharacter
  refine ciSup_le' fun x ↦ ?_
  obtain ⟨T, hTo, hTc, hT⟩ := hG x
  have hmem : #T ∈ {κ : Cardinal | ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧
      ⋂₀ 𝒰 = {x} ∧ #𝒰 = κ} := ⟨T, hTo, hT.symm, rfl⟩
  exact (csInf_le' hmem).trans hTc.le_aleph0

theorem isGδ_singleton_prod {Y : Type} [TopologicalSpace Y] (hX : ∀ x : X, IsGδ ({x} : Set X))
    (hY : ∀ y : Y, IsGδ ({y} : Set Y)) (p : X × Y) : IsGδ ({p} : Set (X × Y)) := by
  have : ({p} : Set (X × Y)) = Prod.fst ⁻¹' {p.1} ∩ Prod.snd ⁻¹' {p.2} := by
    ext q
    simp [Prod.ext_iff]
  rw [this]
  exact ((hX p.1).preimage continuous_fst).inter ((hY p.2).preimage continuous_snd)

theorem isGδ_singleton_of_countable [T1Space X] [Countable X] (x : X) : IsGδ ({x} : Set X) := by
  simpa using (to_countable ({x}ᶜ : Set X)).isGδ_compl

theorem sigmaCompactSpace_of_countable [Countable X] [Nonempty X] : SigmaCompactSpace X := by
  obtain ⟨e, he⟩ := exists_surjective_nat X
  refine ⟨⟨fun n ↦ {e n}, fun n ↦ isCompact_singleton, eq_univ_of_forall fun x ↦ ?_⟩⟩
  obtain ⟨n, rfl⟩ := he x
  exact mem_iUnion.mpr ⟨n, rfl⟩

end General

/-! ### The witnesses -/

/-- The uncountable set `B` of `exists_reserved`. -/
def Bw : Set Cantor := exists_reserved.choose

theorem not_countable_Bw : ¬ Bw.Countable := exists_reserved.choose_spec.1

theorem good_Bw : Good Bw := exists_reserved.choose_spec.2

instance : CountablyTightSpace (Kgrp Bw) := countablyTightSpace_K good_Bw

/-- The additive version of the first witness, `E(C_p(X_B, 2))`. -/
abbrev Ea : Type := Egrp (Kgrp Bw)

/-- The additive version of the second (countable) witness. -/
abbrev Ha : Type := Hgrp Bw

instance : CountablyTightSpace Ea := countablyTightSpace_E

instance : CountablyTightSpace Ha := countablyTightSpace_of_countable

theorem isGδ_singleton_Ea (x : Ea) : IsGδ ({x} : Set Ea) := isGδ_singleton_E x

theorem isGδ_singleton_Ha (x : Ha) : IsGδ ({x} : Set Ha) := isGδ_singleton_of_countable x

theorem not_countablyTightSpace_Ea_prod : ¬ CountablyTightSpace (Ea × Ha) := by
  intro h
  apply not_countablyTightSpace_prod not_countable_Bw
  exact CountablyTightSpace.of_isOpenMap (f := Prod.map proj id)
    (continuous_proj.prodMap continuous_id) (isOpenMap_proj.prodMap IsOpenMap.id)
    (surjective_proj.prodMap surjective_id)

/-- The first witness: a Hausdorff group of countable tightness with `G_δ` points. -/
abbrev Gw : Type := Multiplicative Ea

/-- The second witness: a countable Hausdorff group. -/
abbrev Hw : Type := Multiplicative Ha

instance : CountablyTightSpace Gw := inferInstanceAs (CountablyTightSpace Ea)

instance : CountablyTightSpace Hw := inferInstanceAs (CountablyTightSpace Ha)

instance : T2Space Gw := inferInstanceAs (T2Space Ea)

instance : T2Space Hw := inferInstanceAs (T2Space Ha)

instance : SigmaCompactSpace Hw :=
  haveI : Countable Hw := inferInstanceAs (Countable Ha)
  sigmaCompactSpace_of_countable

theorem isGδ_singleton_Gw (x : Gw) : IsGδ ({x} : Set Gw) := isGδ_singleton_Ea x

theorem isGδ_singleton_Hw (x : Hw) : IsGδ ({x} : Set Hw) := isGδ_singleton_Ha x

theorem not_countablyTightSpace_prod_w : ¬ CountablyTightSpace (Gw × Hw) :=
  not_countablyTightSpace_Ea_prod

theorem isGδ_singleton_prod_w (p : Gw × Hw) : IsGδ ({p} : Set (Gw × Hw)) :=
  isGδ_singleton_prod isGδ_singleton_Gw isGδ_singleton_Hw p

/-- The product `Gw × Hw` does not have countable `G_δ`-tightness. -/
theorem not_isGDeltaTight_prod_w : ¬ IsGDeltaTight (Gw × Hw) :=
  not_isGDeltaTight_of isGδ_singleton_prod_w not_countablyTightSpace_prod_w

/-- The product `Gw × Hw` does not have countable `δ`-tightness. -/
theorem not_isDeltaTight_prod_w : ¬ IsDeltaTight (Gw × Hw) :=
  not_isDeltaTight_of isGδ_singleton_prod_w not_countablyTightSpace_prod_w

end TopologyByExample.OpenProblems.Solutions.OkunevProduct
