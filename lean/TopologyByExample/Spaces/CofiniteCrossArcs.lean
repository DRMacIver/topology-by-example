/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteCrossCompact
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.SparseTwin014

/-!
# Injective paths in open subsets of cofinite grids

When both factors have at least continuum many points, three injective
paths along coordinate lines suffice. A fresh intermediate column avoids
having to retrace any part of the path.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.CofiniteCross

open CrossTopology

variable {A B : Type} {U : Set (Grid A B)}

private theorem linePath {C D : Type} (hc : 𝔠 ≤ #C) (f : Label C → Grid A B)
    (hf : Continuous f) (hi : Injective f) (g : Grid A B → D) (d : D) (hg : ∀ a, g (f a) = d)
    (ho : IsOpen U) ⦃x y : Label C⦄ (hx : f x ∈ U) (hy : f y ∈ U) (hne : x ≠ y) :
    ∃ p : Path (⟨f x, hx⟩ : U) ⟨f y, hy⟩, Injective p ∧ ∀ t, g (p t) = d := by
  have ht := _root_.CofiniteTopology.isOpen_iff.mp (ho.preimage hf) ⟨x, hx⟩
  let k : (f ⁻¹' U) → U := fun a ↦ ⟨f a, a.property⟩
  have hk : Continuous k := (hf.comp continuous_subtypeVal).subtype_mk _
  have hj : Injective k := fun _ _ h ↦ Subtype.ext (hi (congrArg Subtype.val h))
  obtain ⟨p, hp⟩ := (ArcExampleCoverage.cofinite_subspace hc ht).exists_injective_path
    ⟨x, hx⟩ ⟨y, hy⟩ (fun h ↦ hne (congrArg Subtype.val h))
  exact ⟨p.map hk, hj.comp hp, fun t ↦ hg (p t)⟩

/-- In an open set any two distinct points are joined by an injective path,
using a fresh column to pass between different rows. -/
theorem open_injectivelyPathConnected (ha : 𝔠 ≤ #A) (hb : 𝔠 ≤ #B) (ho : IsOpen U) :
    InjectivelyPathConnectedSpace U := by
  have := CofiniteTopology.uncountable_of_continuum_le ha
  have rows (y : Label B) := linePath ha (row y) (continuous_row y)
    (fun _ _ h ↦ congrArg Space.fst h) Space.snd y (fun _ ↦ rfl) ho
  constructor
  rintro ⟨⟨x, y⟩, hp⟩ ⟨⟨z, w⟩, hq⟩ hne
  rcases eq_or_ne y w with rfl | hy
  · obtain ⟨p, hi, _⟩ := rows y hp hq (fun h ↦ hne (Subtype.ext (Space.ext h rfl)))
    exact ⟨p, hi⟩
  have h₁ := _root_.CofiniteTopology.isOpen_iff.mp ((isOpen_iff.mp ho).2 y) ⟨x, hp⟩
  have h₂ := _root_.CofiniteTopology.isOpen_iff.mp ((isOpen_iff.mp ho).2 w) ⟨z, hq⟩
  obtain ⟨a, ha'⟩ := ((h₁.union h₂).union (toFinite {x, z})).exists_notMem
  have h₃ : row y a ∈ U := not_not.mp fun h ↦ ha' (.inl (.inl h))
  have h₄ : row w a ∈ U := not_not.mp fun h ↦ ha' (.inl (.inr h))
  obtain ⟨p, hi, hp'⟩ := rows y hp h₃ fun h ↦ ha' (.inr (.inl h.symm))
  obtain ⟨q, hj, hq'⟩ := linePath hb (col a) (continuous_col a)
    (fun _ _ h ↦ congrArg Space.snd h) Space.fst a (fun _ ↦ rfl) ho h₃ h₄ hy
  obtain ⟨r, hk, hr'⟩ := rows w h₄ hq fun h ↦ ha' (.inr (.inr h))
  have h : Injective (p.trans q) := by
    refine injective_trans hi hj fun s t e ↦ Subtype.ext (Space.ext ?_ (hp' s))
    rw [e]
    exact hq' t
  refine ⟨(p.trans q).trans r, injective_trans h hk fun s t e ↦ ?_⟩
  have hw : ((p.trans q s).val).snd = w := by rw [e]; exact hr' t
  refine Subtype.ext (Space.ext ?_ hw)
  rcases (Path.trans_range p q).le (mem_range_self s) with ⟨i, he⟩ | ⟨i, he⟩
  · exact (hy ((hp' i).symm.trans ((congrArg (fun u : U ↦ u.val.snd) he).trans hw))).elim
  exact (congrArg (fun u : U ↦ u.val.fst) he).symm.trans (hq' i)

/-- In particular the entire grid is injectively path connected. -/
theorem injectivelyPathConnected (ha : 𝔠 ≤ #A) (hb : 𝔠 ≤ #B) :
    InjectivelyPathConnectedSpace (Grid A B) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mp
    (open_injectivelyPathConnected ha hb isOpen_univ)

/-- Open neighbourhoods supply the required local bases. -/
theorem locallyInjectivelyPathConnected (ha : 𝔠 ≤ #A) (hb : 𝔠 ≤ #B) :
    LocallyInjectivelyPathConnectedSpace (Grid A B) :=
  ⟨fun _ U ho hx ↦ ⟨U, ho, hx, Subset.rfl, open_injectivelyPathConnected ha hb ho⟩⟩

end TopologyByExample.CofiniteCross
