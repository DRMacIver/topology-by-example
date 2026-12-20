/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.JournalFollowUps
import TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part03

/-!
# Products and disjoint copies of Scott-sober multipliers

Reassociation preserves the Scott topology. An equality-ordered tag gives a second
multiplier that removes the greatest element while preserving failure of core-compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ScottProductMultipliers

open QagtPartQ3 JournalFollowUps Solutions.TbeOp0221

variable {P Q : Type} [PartialOrder P] [PartialOrder Q]

private theorem dcpo_prod (hp : IsDcpo P) (hq : IsDcpo Q) : IsDcpo (P × Q) := by
  intro d hd hdir
  have hd' : DirectedOn (· ≤ ·) d := hdir
  obtain ⟨x, hx, hx'⟩ := hp _ (hd.image Prod.fst) hd'.fst
  obtain ⟨y, hy, hy'⟩ := hq _ (hd.image Prod.snd) hd'.snd
  refine ⟨(x, y), fun z hz ↦ ⟨hx _ (mem_image_of_mem _ hz), hy _ (mem_image_of_mem _ hz)⟩,
    fun u hu ↦ ⟨hx' _ ?_, hy' _ ?_⟩⟩
  · rintro _ ⟨a, ha, rfl⟩
    exact (hu _ ha).1
  · rintro _ ⟨a, ha, rfl⟩
    exact (hu _ ha).2

private theorem continuous_scott {f : P → Q} (hf : ScottContinuous f) :
    @Continuous P Q (scottTop P) (scottTop Q) f := by
  let : TopologicalSpace P := scottTop P
  let : TopologicalSpace Q := scottTop Q
  have : IsScott P univ := ⟨scottTop_eq⟩
  have : IsScott Q univ := ⟨scottTop_eq⟩
  exact (IsScott.scottContinuousOn_iff_continuous (D := univ) (fun _ _ _ ↦ trivial)).mp
    hf.scottContinuousOn

/-- It suffices to recover each irreducible closed set through a sober Scott space.
The section can depend on the set. -/
private theorem principal (hs : @IsSoberSpace Q (scottTop Q))
    {F : Set P} (hc : ScottClosed F) (hi : OrdIrred F) {f : P → Q} {g : Q → P}
    (hf : ScottContinuous f) (hg : ScottContinuous g) (h : ∀ x ∈ F, g (f x) = x) :
    ∃ x, F = Iic x := by
  let : TopologicalSpace P := scottTop P
  let : TopologicalSpace Q := scottTop Q
  have hi' : IsIrreducible (f '' F) :=
    (isIrreducible_scottTop_iff.mpr hi).image f (continuous_scott hf).continuousOn
  obtain ⟨y, hy, -⟩ := hs _ isClosed_closure hi'.closure
  rw [closure_singleton_scottTop] at hy
  have hsub : closure (f '' F) ⊆ g ⁻¹' F := by
    apply closure_minimal _ ((isClosed_scottTop_iff.mpr hc).preimage (continuous_scott hg))
    rintro _ ⟨x, hx, rfl⟩
    change g (f x) ∈ F
    rwa [h x hx]
  refine ⟨g y, Subset.antisymm (fun x hx ↦ ?_) (fun x hx ↦ hc.1 hx
    (hsub (hy.subset self_mem_Iic)))⟩
  have hxy : f x ≤ y := hy.symm.subset (subset_closure (mem_image_of_mem f hx))
  exact (h x hx) ▸ hg.monotone hxy

private theorem reassociate {R : Type} [PartialOrder R]
    (hs : @IsSoberSpace (P × Q × R) (scottTop (P × Q × R))) :
    @IsSoberSpace ((P × Q) × R) (scottTop ((P × Q) × R)) := by
  let e := OrderIso.prodAssoc P Q R
  exact isSoberSpace_of_forall fun _ hc hi ↦ principal hs hc hi (f := e) (g := e.symm)
    (fun _ _ _ _ h ↦ e.isLUB_image'.mpr h) (fun _ _ _ _ h ↦ e.symm.isLUB_image'.mpr h)
    (fun _ _ ↦ e.symm_apply_apply _)

/-- TBE-OP-11247. Compose the two multipliers and reassociate the underlying order. -/
theorem productClosed : SoberProductMultiplierProductClosed := by
  intro P₁ P₂ _ _ _ _ h₁ hd₂ _ h₂ Q _ hd hs
  exact reassociate (h₁ _ (dcpo_prod hd₂ hd) (h₂ _ hd hs))

private inductive Tag where
  | left
  | right

private instance : PartialOrder Tag where
  le := Eq
  le_refl _ := rfl
  le_trans _ _ _ := Eq.trans
  le_antisymm _ _ h _ := h

private theorem tag_dcpo : IsDcpo Tag := by
  rintro d ⟨a, ha⟩ hd
  refine ⟨a, fun b hb ↦ ?_, fun _ hu ↦ hu a ha⟩
  obtain ⟨c, _, hbc, hac⟩ := hd b hb a ha
  exact le_trans hbc (show c ≤ a from Eq.symm hac)

private theorem tag_multiplier (hs : @IsSoberSpace P (scottTop P)) :
    @IsSoberSpace (Tag × P) (scottTop (Tag × P)) := by
  apply isSoberSpace_of_forall
  intro F hc hi
  let : TopologicalSpace (Tag × P) := scottTop (Tag × P)
  let : TopologicalSpace Tag := scottTop Tag
  let side (t : Tag) : Set (Tag × P) := Prod.fst ⁻¹' Iic t
  have closed (t : Tag) : ScottClosed (side t) :=
    isClosed_scottTop_iff.mp ((isClosed_scottTop_iff.mpr (scottClosed_Iic t)).preimage
      (continuous_scott ScottContinuous.fst))
  have cover : F ⊆ side .left ∪ side .right := by
    rintro ⟨(_ | _), x⟩ _
    · exact Or.inl rfl
    · exact Or.inr rfl
  obtain ⟨t, ht⟩ : ∃ t, F ⊆ side t :=
    (hi.2 _ _ (closed .left) (closed .right) cover).elim
      (fun h ↦ ⟨_, h⟩) (fun h ↦ ⟨_, h⟩)
  exact principal hs hc hi ScottContinuous.snd
    ((ScottContinuous.const t).prodMk ScottContinuous.id)
    (fun _ hx ↦ Prod.ext (Eq.symm (ht hx)) rfl)

private theorem core_of_tagged (hc : @IsCoreCompactSpace (Tag × P) (scottTop (Tag × P))) :
    @IsCoreCompactSpace P (scottTop P) := by
  classical
  let : TopologicalSpace P := scottTop P
  let : TopologicalSpace (Tag × P) := scottTop (Tag × P)
  let i : P → Tag × P := fun x ↦ (.left, x)
  let p : Tag × P → P := Prod.snd
  have hi : Continuous i := continuous_scott
    ((ScottContinuous.const Tag.left).prodMk ScottContinuous.id)
  have hp : Continuous p := continuous_scott ScottContinuous.snd
  intro x U hU hx
  obtain ⟨V, hv, hxv, hvu, hw⟩ := hc (i x) _ (hU.preimage hp) hx
  refine ⟨i ⁻¹' V, hv.preimage hi, hxv, fun y hy ↦ hvu hy, ?_⟩
  intro A ho hcov
  obtain ⟨F, hf, hfc⟩ := hw (preimage p '' A)
    (by rintro _ ⟨W, hw, rfl⟩; exact (ho W hw).preimage hp) (by
      intro y hy
      obtain ⟨W, hw, hyw⟩ := hcov hy
      exact ⟨_, ⟨W, hw, rfl⟩, hyw⟩)
  refine ⟨F.image (preimage i), ?_, ?_⟩
  · intro W hw
    obtain ⟨B, hb, rfl⟩ := Finset.mem_image.mp hw
    obtain ⟨C, hC, rfl⟩ := hf _ hb
    exact hC
  · intro y hy
    obtain ⟨B, hb, hyb⟩ := mem_iUnion₂.mp (hfc hy)
    exact mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem _ hb, hyb⟩

/-- TBE-OP-11248. Two disjoint copies of a non-core-compact multiplier have no top. -/
theorem topFree : TopFreeNonCoreCompactSoberMultiplier := by
  by_contra hn
  apply Solutions.SoberMultiplier.op0811
  intro P _ hd hs hm
  by_contra hc
  apply hn
  refine ⟨Tag × P, inferInstance, dcpo_prod tag_dcpo hd, tag_multiplier hs,
    mt core_of_tagged hc, ?_, fun Q _ hq hqs ↦ reassociate (tag_multiplier (hm Q hq hqs))⟩
  rintro ⟨⟨t, x⟩, ht⟩
  have h : Tag.left = Tag.right := Eq.trans (ht (.left, x)).1 (Eq.symm (ht (.right, x)).1)
  cases h

end TopologyByExample.OpenProblems.Resolved.ScottProductMultipliers
