/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.RefinedLindelofProducts
public import TopologyByExample.Theorems.GerlitsNagyDelta
import TopologyByExample.Theorems.CpDevelopable
import TopologyByExample.Theorems.GammaJordan
import TopologyByExample.Theorems.OmegaLindelofPowers

/-!
# The Gerlits–Nagy properties and the cocountable refinement

Thin a refined ω-cover to countably many basic sets. At each step
protect finitely many of the exceptional points before putting the
deleted points back. The resulting ordinary open families admit
diagonal selection for the γ property, or a lower-limit argument for δ.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.CocountableRefinement

open SelectionPrinciples CoverGames

variable {X : Type*} [TopologicalSpace X] {𝒰 : Set (Set (CocountableRefinement X))}

private theorem around_finite (hu : 𝒰 ∈ omegaCovers (CocountableRefinement X))
    (s : Finset (CocountableRefinement X)) :
    ∃ A C : Set X, IsOpen A ∧ C.Countable ∧ (s : Set _) ⊆ toOrig ⁻¹' (A \ C) ∧
      ∃ U ∈ 𝒰, toOrig ⁻¹' (A \ C) ⊆ U := by
  obtain ⟨U, hm, hs⟩ := hu.2.finite_subset s
  choose! V ho B hb hx ht using fun x (h : x ∈ s) ↦
    isOpen_iff.mp (hu.1.isOpen U hm) x (hs h)
  let A := ⋃ x ∈ s, V x
  let C := A \ (ofOrig ⁻¹' U)
  have hc : C.Countable := by
    refine (s.countable_toSet.biUnion (fun x h ↦ hb x h)).mono fun y hy ↦ ?_
    obtain ⟨x, h, hyx⟩ := mem_iUnion₂.mp hy.1
    exact mem_iUnion₂.mpr ⟨x, h, by_contra fun hn ↦ hy.2 (ht x h (ofOrig y) ⟨hyx, hn⟩)⟩
  refine ⟨A, C, isOpen_biUnion fun x h ↦ ho x h, hc, fun x h ↦ ?_, U, hm, ?_⟩
  · exact ⟨mem_iUnion₂.mpr ⟨x, h, (hx x h).1⟩, fun hn ↦ hn.2 (hs h)⟩
  exact fun x hx ↦ by_contra fun h ↦ hx.2 ⟨hx.1, h⟩

private def admits (𝒰 : Set (Set (CocountableRefinement X))) (B : Set X) :=
  {V : Set X | IsOpen V ∧ ∃ U ∈ 𝒰, toOrig ⁻¹' (V ∩ B) ⊆ U}

private theorem protect (h : GerlitsNagyDelta X)
    (hu : 𝒰 ∈ omegaCovers (CocountableRefinement X)) :
    ∃ B : ℕ → Set X, (∀ x, ∀ᶠ n in atTop, x ∈ B n) ∧
      ∀ n (s : Finset X), ∃ V ∈ admits 𝒰 (B n), (s : Set X) ⊆ V := by
  choose A C ho hc hm ht using around_finite hu
  let W (s) := (toOrig ⁻¹' (A s \ C s) : Set (CocountableRefinement X))
  obtain ⟨T, he, hs⟩ := (omega_iff.mpr h.omegaLindelof).thin_omega W
    (fun s ↦ isOpen_sdiff_countable (ho s) (hc s))
    (fun s hf ↦ ⟨hf.toFinset, by simpa only [Finite.coe_toFinset] using hm hf.toFinset⟩)
  let D := ⋃ i ∈ T, C i
  have : Countable D := (he.biUnion fun i _ ↦ hc i).to_subtype
  obtain ⟨e, hi⟩ := Countable.exists_injective_nat D
  let E (n : ℕ) := Subtype.val '' (e ⁻¹' Iic n)
  have hf (n) : (E n).Finite := ((finite_Iic n).preimage hi.injOn).image _
  refine ⟨fun n ↦ Dᶜ ∪ E n, fun x ↦ ?_, fun n s ↦ ?_⟩
  · by_cases hx : x ∈ D
    · exact (eventually_ge_atTop (e ⟨x, hx⟩)).mono fun _ hk ↦ .inr ⟨⟨x, hx⟩, hk, rfl⟩
    exact Eventually.of_forall fun _ ↦ .inl hx
  obtain ⟨i, hit, his⟩ := hs _ ((s.finite_toSet.union (hf n)).image ofOrig)
  obtain ⟨U, hu, hsub⟩ := ht i
  refine ⟨A i, ⟨ho i, U, hu, fun x hx ↦ hsub ?_⟩, fun x hx ↦
    (his ⟨x, .inl hx, rfl⟩).1⟩
  rcases hx.2 with hD | hE
  · exact ⟨hx.1, fun h ↦ hD (mem_iUnion₂.mpr ⟨i, hit, h⟩)⟩
  exact his ⟨toOrig x, .inr hE, rfl⟩

/-- The γ property survives countable deletions in the topology. -/
theorem gamma_iff : OmegaGamma (CocountableRefinement X) ↔ OmegaGamma X := by
  refine ⟨fun h ↦ h.of_surjective continuous_toOrig toOrig_surjective, fun h U hu ↦ ?_⟩
  obtain ⟨B, hb, hc⟩ := protect h.delta hu
  obtain ⟨v, hv⟩ := h.diagonal (fun n (i : admits U (B n)) ↦ i.val)
    (fun _ i ↦ i.property.1) (by
      intro n s
      obtain ⟨V, hV, hs⟩ := hc n s
      exact ⟨⟨V, hV⟩, hs⟩)
  choose W hw hs using fun n ↦ (v n).property.2
  refine ⟨range W, range_subset_iff.mpr hw, range_mem_gammaCovers_of_eventually W
    (fun n ↦ hu.1.isOpen _ (hw n)) (fun n h ↦ hu.1.not_univ (h ▸ hw n)) fun x ↦ ?_⟩
  exact ((hv (toOrig x)).and (hb (toOrig x))).mono fun n hn ↦ hs n hn

/-- The δ property survives countable deletions in the topology. -/
theorem delta_iff : GerlitsNagyDelta (CocountableRefinement X) ↔ GerlitsNagyDelta X := by
  refine ⟨fun h ↦ h.image continuous_toOrig toOrig_surjective, fun h U hu L hl hlim ↦ ?_⟩
  obtain ⟨B, hb, hc⟩ := protect h hu
  have mem (n) : ∃ V ∈ L, toOrig ⁻¹' B n ⊆ V := by
    let M := {A : Set X | ∃ V ∈ L, toOrig ⁻¹' (A ∩ B n) ⊆ V}
    have hs : admits U (B n) ⊆ M := by
      rintro A ⟨-, V, hv, ht⟩
      exact ⟨V, hl hv, ht⟩
    suffices huniv : univ ∈ M by simpa [M] using huniv
    by_cases he : univ ∈ admits U (B n)
    · exact hs he
    have hm : admits U (B n) ∈ omegaCovers X :=
      mem_omegaCovers_of_forall_finset_subset (fun _ hi ↦ hi.1) he (hc n)
    refine h _ hm M hs fun A ha ↦ ?_
    choose V hv ht using ha
    refine ⟨_, hlim V hv, fun x hx ↦ ?_⟩
    obtain ⟨m, hmx⟩ := mem_iUnion.mp hx.1
    exact mem_iUnion.mpr ⟨m, mem_iInter.mpr fun k ↦ ht k.val ⟨mem_iInter.mp hmx k, hx.2⟩⟩
  choose V hv hs using mem
  have he : (⋃ n : ℕ, ⋂ k : {m : ℕ // n ≤ m}, V k.val) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hb (toOrig x))
    exact mem_iUnion.mpr ⟨n, mem_iInter.mpr fun k ↦ hs k.val (hn _ k.property)⟩
  exact he ▸ hlim V hv

end TopologyByExample.CocountableRefinement
