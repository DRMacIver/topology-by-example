/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.RigidPseudoArcTree.Basic
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Puncture components in the limit of attached copies

When the fibre of a finite truncation over a point is a singleton, the retraction
on its complement gives an equivalence of connected components. A point outside
all finite stages has preconnected complement because the union of the finite
stages is dense and preconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.RigidPseudoArcTree

section General

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The number of connected components of a puncture when that number is finite. -/
def punctureComponentCount (p : X) : ℕ := Nat.card (ConnectedComponents ({p}ᶜ : Set X))

/-- A homeomorphism preserves the number of components of every puncture. -/
theorem punctureComponentCount_homeomorph (e : X ≃ₜ Y) (p : X) :
    punctureComponentCount (e p) = punctureComponentCount p := by
  have he : e '' ({p}ᶜ : Set X) = ({e p}ᶜ : Set Y) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩ he
      exact hx (e.injective he)
    · intro hy
      refine ⟨e.symm y, ?_, e.apply_symm_apply y⟩
      intro h
      exact hy ((e.apply_symm_apply y).symm.trans (congrArg e h))
  let f := (e.isEmbedding.homeomorphImage ({p}ᶜ : Set X)).trans (Homeomorph.setCongr he)
  have hF (y : ({e p}ᶜ : Set Y)) : IsConnected (f ⁻¹' {y}) := by
    have hw : f ⁻¹' ({y} : Set ({e p}ᶜ : Set Y)) = {f.symm y} := by
      ext x
      exact ⟨fun hx ↦ f.injective (hx.trans (f.apply_symm_apply y).symm),
        fun hx ↦ (congrArg f hx).trans (f.apply_symm_apply y)⟩
    rw [hw]
    exact isConnected_singleton
  exact Nat.card_congr (f.isQuotientMap.isCoinducing.connectedComponentsHomeomorph hF).toEquiv.symm

/-- A dense set of points uniquely determined by their puncture component counts
forces every autohomeomorphism to fix the entire space. -/
theorem rigidSpace_of_dense_unique_punctureComponentCount [T2Space X]
    {D : Set X} (hD : Dense D)
    (h : ∀ x ∈ D, ∀ y : X, punctureComponentCount y = punctureComponentCount x → y = x) :
    RigidSpace X where
  out e := by
    ext p
    exact congrFun (e.continuous.ext_on hD continuous_id fun x hx ↦
      h x hx (e x) (punctureComponentCount_homeomorph e x)) p

end General

section Attached

variable {P : Type*} [TopologicalSpace P] {o : P} {parent : ℕ → ℕ} {attachment : ℕ → P}

local notation "T" => Attached o parent attachment

/-- Truncation to a finite set of coordinates is continuous. -/
theorem continuous_trunc (hparent : ∀ n ≠ 0, parent n < n) (N : ℕ) :
    Continuous (trunc (o := o) (attachment := attachment) hparent N) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro n
  by_cases hn : n < N
  · simpa [trunc, hn, Function.comp_def] using (continuous_apply n).comp (continuous_subtypeVal :
      Continuous (Subtype.val : T → (ℕ → P)))
  · simpa [trunc, hn] using (continuous_const : Continuous (fun _ : T ↦ o))

/-- A finite truncation whose fibre over `p` is a singleton induces an equivalence of
connected components of the full and finite-stage punctures. -/
def connectedComponentsPunctureEquiv [PreconnectedSpace P] (hparent : ∀ n ≠ 0, parent n < n)
    {N : ℕ} {p : T} (hp : p ∈ finiteStage N)
    (hfibre : ∀ x : T, trunc hparent N x = p → x = p) :
    ConnectedComponents ({p}ᶜ : Set T) ≃ ConnectedComponents (finiteStage N \ {p} : Set T) := by
  let U := ({p}ᶜ : Set T)
  let V : Set T := finiteStage N \ {p}
  let r (x : U) : V := ⟨trunc hparent N x.val, trunc_mem_finiteStage hparent N x.val,
    fun hx ↦ x.property (hfibre x.val hx)⟩
  let i (x : V) : U := ⟨x.val, x.property.2⟩
  have hr : Continuous r := ((continuous_trunc hparent N).comp continuous_subtypeVal).subtype_mk _
  have hi : Continuous i := continuous_subtypeVal.subtype_mk _
  have hri : Function.RightInverse i r := fun x ↦ Subtype.ext
    (trunc_eq_self hparent x.property.1)
  have hco : IsCoinducing r := isCoinducing_iff.2 fun s ↦
    ⟨fun hs ↦ by
      have ho := hs.preimage hi
      change IsOpen ((r ∘ i) ⁻¹' s) at ho
      rwa [hri.comp_eq_id, preimage_id] at ho, fun hs ↦ hs.preimage hr⟩
  have hconn (y : V) : IsConnected (r ⁻¹' {y}) := by
    refine ⟨⟨i y, hri y⟩, IsInducing.subtypeVal.isPreconnected_image.1 ?_⟩
    have he : (Subtype.val : U → T) '' (r ⁻¹' {y}) =
        trunc hparent N ⁻¹' ({y.val} : Set T) := by
      ext x
      constructor
      · rintro ⟨z, hz, rfl⟩
        exact congrArg Subtype.val hz
      · intro hx
        have hxU : x ∈ U := by
          intro h
          have hxp : x = p := h
          subst x
          exact y.property.2 ((trunc_eq_self hparent hp).symm.trans hx).symm
        exact ⟨⟨x, hxU⟩, Subtype.ext hx, rfl⟩
    rw [he]
    exact preconnected_preimage_trunc hparent isPreconnected_singleton
      (singleton_subset_iff.2 y.property.1)
  exact (hco.connectedComponentsHomeomorph hconn).toEquiv

private def baseTuple : T := ⟨fun _ ↦ o, fun _ _ ↦ Or.inl rfl, fun _ _ _ _ _ _ ↦ Or.inl rfl⟩

omit [TopologicalSpace P] in
private theorem baseTuple_mem (N : ℕ) : (baseTuple : T) ∈ finiteStage N := fun _ _ ↦ rfl

omit [TopologicalSpace P] in
private theorem trunc_zero (hparent : ∀ n ≠ 0, parent n < n) (x : T) :
    trunc hparent 0 x = baseTuple := by
  apply Subtype.ext
  funext n
  simp [trunc, baseTuple]

/-- Every finite stage is preconnected when its factors are preconnected. -/
theorem preconnected_finiteStage [PreconnectedSpace P] (hparent : ∀ n ≠ 0, parent n < n)
    (N : ℕ) : IsPreconnected (finiteStage N : Set T) := by
  have hzero : trunc hparent 0 ⁻¹' ({baseTuple} : Set T) = univ := by
    ext x
    simpa only [mem_univ, iff_true, mem_preimage, mem_singleton_iff] using trunc_zero hparent x
  have huniv : IsPreconnected (univ : Set T) := hzero ▸
    preconnected_preimage_trunc hparent isPreconnected_singleton
      (singleton_subset_iff.2 (baseTuple_mem 0))
  have hN : (trunc hparent N) '' (univ : Set T) = finiteStage N := by
    ext x
    exact ⟨by rintro ⟨y, -, rfl⟩; exact trunc_mem_finiteStage hparent N y,
      fun hx ↦ ⟨x, mem_univ x, trunc_eq_self hparent hx⟩⟩
  exact hN ▸ huniv.image _ (continuous_trunc hparent N).continuousOn

/-- The union of finite stages is dense in the space of compatible tuples. -/
theorem dense_finiteStages (hparent : ∀ n ≠ 0, parent n < n) :
    Dense (⋃ N : ℕ, (finiteStage N : Set T)) := by
  intro x
  exact mem_closure_of_tendsto (tendsto_trunc hparent x)
    (.of_forall fun N ↦ mem_iUnion.2 ⟨N, trunc_mem_finiteStage hparent N x⟩)

/-- A set dense on every finite stage is dense in the compatible space. -/
theorem dense_of_finiteStage_subset_closure (hparent : ∀ n ≠ 0, parent n < n)
    {D : Set T} (hD : ∀ N, finiteStage N ⊆ closure D) : Dense D :=
  fun x ↦ closure_minimal (iUnion_subset hD) isClosed_closure (dense_finiteStages hparent x)

/-- A stable finite truncation transfers a finite puncture component count. -/
theorem punctureComponentCount_eq_of_finite_equiv [PreconnectedSpace P]
    (hparent : ∀ n ≠ 0, parent n < n) {N k : ℕ} {p : T} (hp : p ∈ finiteStage N)
    (hfibre : ∀ x : T, trunc hparent N x = p → x = p)
    (e : ConnectedComponents (finiteStage N \ {p} : Set T) ≃ Fin k) :
    punctureComponentCount p = k := by
  rw [punctureComponentCount, Nat.card_congr ((connectedComponentsPunctureEquiv hparent hp
    hfibre).trans e), Nat.card_fin]

/-- A point at infinite depth has preconnected complement. -/
theorem preconnected_puncture_of_infinite [PreconnectedSpace P] (hparent : ∀ n ≠ 0, parent n < n)
    {p : T} (hp : ∀ N, p ∉ finiteStage N) : IsPreconnected ({p}ᶜ : Set T) := by
  have hU : IsPreconnected (⋃ N : ℕ, (finiteStage N : Set T)) :=
    isPreconnected_iUnion ⟨baseTuple, mem_iInter.2 baseTuple_mem⟩
      (preconnected_finiteStage hparent)
  refine hU.subset_closure (iUnion_subset fun N x hx hxp ↦ ?_)
    (fun x _ ↦ dense_finiteStages hparent x)
  exact hp N ((show x = p from hxp) ▸ hx)

/-- A point outside every finite stage has exactly one puncture component. -/
theorem punctureComponentCount_of_infinite [PreconnectedSpace P] (hparent : ∀ n ≠ 0, parent n < n)
    {p : T} (hp : ∀ N, p ∉ finiteStage N) : punctureComponentCount p = 1 := by
  let : PreconnectedSpace ({p}ᶜ : Set T) :=
    isPreconnected_iff_preconnectedSpace.1 (preconnected_puncture_of_infinite hparent hp)
  let : Nonempty ({p}ᶜ : Set T) :=
    ⟨⟨baseTuple, fun h ↦ hp 0 ((show (baseTuple : T) = p from h) ▸ baseTuple_mem 0)⟩⟩
  exact Nat.card_unique

end Attached

end TopologyByExample.RigidPseudoArcTree
