/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BabelCubeBrouwer

/-!
# Topological strict refinement, single-set characterisation, and Babel cube complements

This module establishes:

* **Topological strict refinement for finite T₀ direct factors of connected spaces**
  (`topological_strict_refinement_connected`): given a homeomorphism `e : G₁ × Y₁ ≃ₜ G₂ × Y₂`
  with `G₁, G₂` nonempty connected finite T₀ spaces and `Y₁, Y₂` nonempty connected T₀ spaces,
  the two finite projections admit a common finite T₀ direct-factor refinement
  `G₁ × Y₁ ≃ₜ (A × B × C) × Z`. The proof combines Hashimoto's slice-closure lemma
  (`FinitePoset.Refinement.slice_closed`) with the fact that the monotone rectangular bands on a
  finite poset form an antichain (hence a discrete finite space), forcing the coordinate-splitting
  operation to be constant on connected `Y₁` and `Y₂`.
* **Single-set Brouwer-type characterisation of the connected Babel cube**
  (`dependsOnSingleFiniteFactor_iff_dependsOnFiniteFactor_of_connected`,
  `connectedBabelCube_nonempty_homeomorph_iff_brouwer_single`): for any nonempty connected T₀
  space, splitting every *single* compact open subset off a finite T₀ direct factor already implies
  splitting every *finite family* of compact open subsets. Consequently, a second-countable
  spectral space is homeomorphic to `ConnectedBabelCube` if and only if it is nonempty and
  connected, every single compact open subset depends on a finite T₀ direct factor, and every
  nonempty connected finite T₀ space is a direct factor.
* **Component reduction for disconnected spaces**
  (`dependsOnSingleFiniteFactor_connectedComponent`,
  `connectedComponent_homeomorph_connectedBabelCube_of_single`): in any second-countable spectral
  space satisfying `DependsOnSingleFiniteFactor`, every connected component inherits the property
  and is therefore a countable product of nonempty connected finite T₀ spaces; if `AllFactors` also
  holds, every connected component is homeomorphic to `ConnectedBabelCube` and no component is open.
* **Compact open subsets of `ConnectedBabelCube`**
  (`connectedBabelCube_nonempty_homeomorph_of_isCompact_isOpen_isConnected`,
  `connectedBabelCube_exists_fin_homeomorph_of_isCompact_isOpen`,
  `connectedBabelCube_exists_disconnected_isCompact_isOpen`): every nonempty connected compact open
  subset is homeomorphic to `ConnectedBabelCube`, every nonempty compact open subset is a finite
  discrete product `Fin n × ConnectedBabelCube` (`n ≥ 1`), and disconnected compact open subsets
  exist (e.g. pulling back the two maximal points of the 3-point V-poset).
* **Non-homogeneity of the compact open lattices**
  (`connectedBabelCube_exists_dense_and_nondense_compact_open`,
  `babelCube_exists_dense_and_nondense_compact_open`): unlike the Fraïssé limit of finite bounded
  distributive lattices, both cubes possess a dense proper nonempty compact open subset (from the
  Sierpiński factor) alongside a nonempty compact open subset disjoint from another nonempty
  compact open subset (from the 3-point V-poset), so no self-homeomorphism maps one to the other.
* **Infinite specialisation chains**
  (`connectedBabelCube_exists_infinite_specializes_chain`,
  `babelCube_exists_infinite_specializes_chain`): both cubes contain infinite strictly ascending
  specialisation chains, contrasting with `BabelCubeBrouwer.finite_specializes_interval_pi`, which
  forbids infinite totally ordered specialisation *intervals*.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open TopologyByExample.FinitePoset.Refinement
open TopologyByExample.BabelCubeBrouwer

namespace TopologyByExample

namespace BabelCubeRefinement

/-! ### Discreteness of rectangular bands and bijections on finite posets -/

/-- A permutation of a finite partial order that moves every element upwards is the identity. -/
private theorem fin_perm_eq_id_of_le {α : Type*} [PartialOrder α] [Finite α]
    (σ : Equiv.Perm α) (hσ : ∀ x, x ≤ σ x) (x : α) : σ x = x := by
  have hmono : ∀ n : ℕ, x ≤ (σ^[n]) x := by
    intro n
    induction n with
    | zero => exact le_rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact ih.trans (hσ _)
  have hper : ∃ m n : ℕ, m < n ∧ (σ^[m]) x = (σ^[n]) x := by
    have hnotinj : ¬ Injective (fun n : ℕ ↦ (σ^[n]) x) := fun hinj ↦
      Infinite.not_finite (Finite.of_injective _ hinj)
    rw [Injective] at hnotinj
    push Not at hnotinj
    obtain ⟨m, n, heq, hne⟩ := hnotinj
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact ⟨m, n, hlt, heq⟩
    · exact ⟨n, m, hgt, heq.symm⟩
  obtain ⟨m, n, hlt, heq⟩ := hper
  have hstep : ∀ k : ℕ, (σ^[k]) x = (σ^[k]) ((σ^[n - m]) x) → x = (σ^[n - m]) x := by
    intro k hk
    induction k with
    | zero => exact hk
    | succ k ih =>
      apply ih
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply'] at hk
      exact σ.injective hk
  have hcycle : x = (σ^[n - m]) x := by
    apply hstep m
    rw [← Function.iterate_add_apply, Nat.add_sub_cancel' hlt.le]
    exact heq
  have hpos : 1 ≤ n - m := by omega
  have hle1 : σ x ≤ (σ^[n - m]) x := by
    have : ∀ k : ℕ, σ x ≤ (σ^[k + 1]) x := fun k ↦ by
      induction k with
      | zero => exact le_rfl
      | succ k ih =>
        rw [Function.iterate_succ_apply']
        exact ih.trans (hσ _)
    have heq' : n - m = (n - m - 1) + 1 := by omega
    rw [heq']
    exact this (n - m - 1)
  exact le_antisymm (hle1.trans hcycle.symm.le) (hσ x)

/-- If two bijections `f, g : α → β` into a finite partial order satisfy `f ≤ g` pointwise, then
`f = g`. -/
private theorem eq_of_bijective_le {α β : Type*} [PartialOrder β] [Finite β]
    {f g : α → β} (hf : Bijective f) (hg : Bijective g) (hle : ∀ a, f a ≤ g a) : f = g := by
  let ef : α ≃ β := Equiv.ofBijective f hf
  let eg : α ≃ β := Equiv.ofBijective g hg
  let σ : Equiv.Perm β := ef.symm.trans eg
  have hσ : ∀ b : β, b ≤ σ b := fun b ↦
    calc b = ef (ef.symm b) := (ef.apply_symm_apply b).symm
      _ = f (ef.symm b) := rfl
      _ ≤ g (ef.symm b) := hle (ef.symm b)
      _ = σ b := rfl
  funext a
  have h1 := fin_perm_eq_id_of_le σ hσ (f a)
  have h2 : σ (f a) = g a := by
    change eg (ef.symm (ef a)) = g a
    rw [ef.symm_apply_apply]
    rfl
  exact (h2.symm.trans h1).symm

/-- A monotone rectangular band operation on a partial order `G`. -/
private def IsRectBand {G : Type*} [PartialOrder G] (s : G × G → G) : Prop :=
  Monotone s ∧ (∀ x, s (x, x) = x) ∧ (∀ a b c d, s (s (a, b), s (c, d)) = s (a, d))

/-- The subspace of monotone rectangular band operations on a finite T₀ space is discrete: any two
pointwise-comparable rectangular bands are equal. -/
private theorem rectBand_eq_of_le {G : Type*} [PartialOrder G] [Finite G]
    {s₁ s₂ : G × G → G} (h₁ : IsRectBand s₁) (h₂ : IsRectBand s₂)
    (hle : ∀ p, s₁ p ≤ s₂ p) : s₁ = s₂ := by
  let ψ₁ : G × G → G × G := fun p ↦ (s₁ (p.1, p.2), s₁ (p.2, p.1))
  let ψ₂ : G × G → G × G := fun p ↦ (s₂ (p.1, p.2), s₂ (p.2, p.1))
  have hinv₁ : Involutive ψ₁ := fun ⟨x, y⟩ ↦ by
    ext <;> simp [ψ₁, h₁.2.2, h₁.2.1]
  have hinv₂ : Involutive ψ₂ := fun ⟨x, y⟩ ↦ by
    ext <;> simp [ψ₂, h₂.2.2, h₂.2.1]
  have heq : ψ₁ = ψ₂ :=
    eq_of_bijective_le hinv₁.bijective hinv₂.bijective fun ⟨x, y⟩ ↦
      Prod.mk_le_mk.mpr ⟨hle (x, y), hle (y, x)⟩
  funext ⟨x, y⟩
  exact congrArg Prod.fst (congrFun heq (x, y))

/-- A finite T₀ space whose specialisation relation is equality is discrete. -/
private theorem discreteTopology_of_specializes_eq {α : Type*} [TopologicalSpace α] [Finite α]
    (h : ∀ x y : α, x ⤳ y → x = y) : DiscreteTopology α := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  rw [isOpen_iff_forall_specializes]
  intro y z hyz hz
  rw [Set.mem_singleton_iff] at hz ⊢
  exact (h y z hyz).trans hz

/-! ### Topological strict refinement for finite T₀ direct factors of connected spaces -/

/-- The specialisation partial order on a T₀ space, with `a ≤ b ↔ b ⤳ a`. -/
private theorem isUpperSet_specializationOrder (G : Type*) [TopologicalSpace G] [Finite G]
    [T0Space G] :
    @Topology.IsUpperSet G _ (specializationOrder G).toPreorder := by
  let _ : PartialOrder G := specializationOrder G
  constructor
  ext s
  rw [isOpen_iff_forall_specializes]
  change _ ↔ IsUpperSet s
  exact ⟨fun h x y hxy ↦ h y x hxy, fun h y x hyx ↦ h hyx⟩

/-- Every continuous map between finite T₀ spaces is monotone in the specialisation order, and
conversely every monotone map is continuous. -/
private def homeomorph_of_orderIso_finite {A B : Type*} [TopologicalSpace A]
    [TopologicalSpace B] [Finite A] [Finite B] [T0Space A] [T0Space B]
    (e : @OrderIso A B (specializationOrder A).toLE (specializationOrder B).toLE) :
    A ≃ₜ B := by
  let _ : PartialOrder A := specializationOrder A
  let _ : PartialOrder B := specializationOrder B
  have : Topology.IsUpperSet A := isUpperSet_specializationOrder A
  have : Topology.IsUpperSet B := isUpperSet_specializationOrder B
  exact
    { toEquiv := e.toEquiv
      continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.mp e.monotone
      continuous_invFun := Topology.IsUpperSet.monotone_iff_continuous.mp e.symm.monotone }

/-- Given a homeomorphism `e : G₁ × Y₁ ≃ₜ G₂ × Y₂` with `G₁` a nonempty connected finite T₀ space,
`Y₁` a nonempty connected T₀ space, and `G₂, Y₂` T₀ spaces, there is a constant rectangular band
splitting `G₁ ≃ₜ A × B` whose `B`-coordinate does not affect `pr₁ ∘ e` and whose `A`-coordinate
does not affect `pr₂ ∘ e`. -/
private theorem exists_constant_split_left {G₁ Y₁ G₂ Y₂ : Type}
    [TopologicalSpace G₁] [TopologicalSpace Y₁] [TopologicalSpace G₂] [TopologicalSpace Y₂]
    [Finite G₁] [ConnectedSpace G₁] [T0Space G₁]
    [ConnectedSpace Y₁] [T0Space Y₁]
    [T0Space G₂] [T0Space Y₂]
    (e : G₁ × Y₁ ≃ₜ G₂ × Y₂) :
    ∃ (A B : Type) (_ : TopologicalSpace A) (_ : Finite A) (_ : ConnectedSpace A) (_ : T0Space A)
      (_ : TopologicalSpace B) (_ : Finite B) (_ : ConnectedSpace B) (_ : T0Space B)
      (hG₁ : G₁ ≃ₜ A × B),
      (∀ (a : A) (b₁ b₂ : B) (y : Y₁),
        (e (hG₁.symm (a, b₁), y)).1 = (e (hG₁.symm (a, b₂), y)).1) ∧
      (∀ (a₁ a₂ : A) (b : B) (y : Y₁),
        (e (hG₁.symm (a₁, b), y)).2 = (e (hG₁.symm (a₂, b), y)).2) := by
  let _ : PartialOrder G₁ := specializationOrder G₁
  let _ : PartialOrder Y₁ := specializationOrder Y₁
  let _ : PartialOrder G₂ := specializationOrder G₂
  let _ : PartialOrder Y₂ := specializationOrder Y₂
  have hU₁ : Topology.IsUpperSet G₁ := isUpperSet_specializationOrder G₁
  have hZ₁ : ZigzagConnected G₁ := zigzagConnected_of_preconnected G₁
  let eo : G₁ × Y₁ ≃o G₂ × Y₂ :=
    { toEquiv := e.toEquiv
      map_rel_iff' := fun {p q} ↦ by
        change (e p).1 ≤ (e q).1 ∧ (e p).2 ≤ (e q).2 ↔ p.1 ≤ q.1 ∧ p.2 ≤ q.2
        change (e q).1 ⤳ (e p).1 ∧ (e q).2 ⤳ (e p).2 ↔ q.1 ⤳ p.1 ∧ q.2 ⤳ p.2
        rw [← specializes_prod, ← specializes_prod]
        exact e.isInducing.specializes_iff }
  let Φ : Y₁ → (G₁ × G₁ → G₁) :=
    fun y p ↦ (e.symm ((e (p.1, y)).1, (e (p.2, y)).2)).1
  have hΦ_slice : ∀ (y : Y₁) (g₁ g₂ : G₁),
      e.symm ((e (g₁, y)).1, (e (g₂, y)).2) = (Φ y (g₁, g₂), y) := fun y g₁ g₂ ↦
    Prod.ext rfl (slice_closed eo hZ₁ y g₁ g₂)
  have hΦ_rect : ∀ y : Y₁, IsRectBand (Φ y) := by
    intro y
    refine ⟨?_, ?_, ?_⟩
    · intro ⟨a₁, b₁⟩ ⟨a₂, b₂⟩ ⟨ha, hb⟩
      have h1 : eo (a₁, y) ≤ eo (a₂, y) := eo.monotone ⟨ha, le_rfl⟩
      have h2 : eo (b₁, y) ≤ eo (b₂, y) := eo.monotone ⟨hb, le_rfl⟩
      exact (eo.symm.monotone (show ((eo (a₁, y)).1, (eo (b₁, y)).2) ≤
        ((eo (a₂, y)).1, (eo (b₂, y)).2) from ⟨h1.1, h2.2⟩)).1
    · intro g
      simp only [Prod.mk.eta, Homeomorph.symm_apply_apply, Φ]
    · intro a b c d
      have hab : e (Φ y (a, b), y) = ((e (a, y)).1, (e (b, y)).2) := by
        rw [← hΦ_slice y a b, e.apply_symm_apply]
      have hcd : e (Φ y (c, d), y) = ((e (c, y)).1, (e (d, y)).2) := by
        rw [← hΦ_slice y c d, e.apply_symm_apply]
      change (e.symm ((e (Φ y (a, b), y)).1, (e (Φ y (c, d), y)).2)).1 = _
      rw [hab, hcd]
  have hΦ_cont : Continuous Φ := by
    refine continuous_pi fun ⟨g₁, g₂⟩ ↦ ?_
    have hc1 : Continuous (fun y : Y₁ ↦ (e (g₁, y)).1) :=
      continuous_fst.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
    have hc2 : Continuous (fun y : Y₁ ↦ (e (g₂, y)).2) :=
      continuous_snd.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
    exact continuous_fst.comp (e.symm.continuous.comp (hc1.prodMk hc2))
  let R : Type := {s : G₁ × G₁ → G₁ // IsRectBand s}
  have hR_disc : DiscreteTopology R := by
    refine discreteTopology_of_specializes_eq fun s₁ s₂ hspec ↦ ?_
    have hle : ∀ p, s₂.val p ≤ s₁.val p := fun p ↦
      Topology.IsUpperSet.specializes_iff_le.mp
        (specializes_pi.mp (hspec.map (continuous_subtypeVal : Continuous (Subtype.val : R → _))) p)
    exact Subtype.ext (rectBand_eq_of_le s₂.property s₁.property hle).symm
  let ΦR : Y₁ → R := fun y ↦ ⟨Φ y, hΦ_rect y⟩
  have hΦR_cont : Continuous ΦR := hΦ_cont.subtype_mk _
  let y₀ : Y₁ := Classical.arbitrary Y₁
  have hΦ_const : ∀ y : Y₁, Φ y = Φ y₀ := fun y ↦
    congrArg Subtype.val
      (IsPreconnected.constant isPreconnected_univ hΦR_cont.continuousOn (mem_univ y) (mem_univ y₀))
  let s : G₁ × G₁ → G₁ := Φ y₀
  have hs : IsRectBand s := hΦ_rect y₀
  let g₀ : G₁ := Classical.arbitrary G₁
  let A : Type := {g : G₁ // ∃ x : G₁, s (x, g₀) = g}
  let B : Type := {g : G₁ // ∃ x : G₁, s (g₀, x) = g}
  have hleft : ∀ x y : G₁, s (s (x, y), g₀) = s (x, g₀) := fun x y ↦ by
    simpa only [hs.2.1] using hs.2.2 x y g₀ g₀
  have hright : ∀ x y : G₁, s (g₀, s (x, y)) = s (g₀, y) := fun x y ↦ by
    simpa only [hs.2.1] using hs.2.2 g₀ g₀ x y
  have hinv : ∀ x : G₁, s (s (x, g₀), s (g₀, x)) = x := fun x ↦
    (hs.2.2 x g₀ g₀ x).trans (hs.2.1 x)
  let oG₁ : G₁ ≃o A × B :=
    { toFun := fun x ↦ (⟨s (x, g₀), x, rfl⟩, ⟨s (g₀, x), x, rfl⟩)
      invFun := fun p ↦ s (p.1.val, p.2.val)
      left_inv := hinv
      right_inv := fun ⟨⟨_, x, rfl⟩, ⟨_, y, rfl⟩⟩ ↦ by
        apply Prod.ext
        · apply Subtype.ext
          change s (s (s (x, g₀), s (g₀, y)), g₀) = s (x, g₀)
          rw [hs.2.2, hleft]
        · apply Subtype.ext
          change s (g₀, s (s (x, g₀), s (g₀, y))) = s (g₀, y)
          rw [hs.2.2, hright]
      map_rel_iff' := fun {x y} ↦ by
        rw [Prod.mk_le_mk]
        change (s (x, g₀) ≤ s (y, g₀) ∧ s (g₀, x) ≤ s (g₀, y)) ↔ x ≤ y
        constructor
        · rintro ⟨h1, h2⟩
          have h3 : s (s (x, g₀), s (g₀, x)) ≤ s (s (y, g₀), s (g₀, y)) :=
            hs.1 (Prod.mk_le_mk.mpr ⟨h1, h2⟩)
          simpa only [ge_iff_le, hinv] using h3
        · intro hxy
          exact ⟨hs.1 (Prod.mk_le_mk.mpr ⟨hxy, le_rfl⟩),
            hs.1 (Prod.mk_le_mk.mpr ⟨le_rfl, hxy⟩)⟩ }
  let hG₁ : G₁ ≃ₜ A × B :=
    homeomorph_of_orderIso_finite
      { toEquiv := oG₁.toEquiv
        map_rel_iff' := fun {x y} ↦ by
          have hA_ind : IsInducing (Subtype.val : A → G₁) := ⟨rfl⟩
          have hB_ind : IsInducing (Subtype.val : B → G₁) := ⟨rfl⟩
          have hA : (oG₁ x).1 ≤ (oG₁ y).1 ↔ (oG₁ y).1 ⤳ (oG₁ x).1 :=
            (Topology.IsUpperSet.specializes_iff_le (α := G₁)).symm.trans hA_ind.specializes_iff
          have hB : (oG₁ x).2 ≤ (oG₁ y).2 ↔ (oG₁ y).2 ⤳ (oG₁ x).2 :=
            (Topology.IsUpperSet.specializes_iff_le (α := G₁)).symm.trans hB_ind.specializes_iff
          have hG : x ≤ y ↔ y ⤳ x := (Topology.IsUpperSet.specializes_iff_le (α := G₁)).symm
          change oG₁ y ⤳ oG₁ x ↔ y ⤳ x
          rw [specializes_prod, ← hA, ← hB, ← hG, ← Prod.le_def]
          exact oG₁.map_rel_iff }
  have hsymm : ∀ (a : A) (b : B), hG₁.symm (a, b) = s (a.val, b.val) := fun _ _ ↦ rfl
  have hconnA : ConnectedSpace A :=
    @ConnectedSpace.mk _ _
      ⟨by
        have hsurj : Surjective (Prod.fst ∘ hG₁) := fun a ↦
          ⟨hG₁.symm (a, ⟨s (g₀, g₀), g₀, rfl⟩), by simp⟩
        simpa [hsurj.range_eq] using isPreconnected_range (continuous_fst.comp hG₁.continuous)⟩
      ⟨⟨s (g₀, g₀), g₀, rfl⟩⟩
  have hconnB : ConnectedSpace B :=
    @ConnectedSpace.mk _ _
      ⟨by
        have hsurj : Surjective (Prod.snd ∘ hG₁) := fun b ↦
          ⟨hG₁.symm (⟨s (g₀, g₀), g₀, rfl⟩, b), by simp⟩
        simpa [hsurj.range_eq] using isPreconnected_range (continuous_snd.comp hG₁.continuous)⟩
      ⟨⟨s (g₀, g₀), g₀, rfl⟩⟩
  refine ⟨A, B, inferInstance, inferInstance, hconnA, inferInstance,
    inferInstance, inferInstance, hconnB, inferInstance, hG₁, ?_, ?_⟩
  · intro a b₁ b₂ y
    have hstep : e (s (hG₁.symm (a, b₁), hG₁.symm (a, b₂)), y) =
        ((e (hG₁.symm (a, b₁), y)).1, (e (hG₁.symm (a, b₂), y)).2) := by
      have h1 := hΦ_slice y (hG₁.symm (a, b₁)) (hG₁.symm (a, b₂))
      rw [hΦ_const y] at h1
      rw [← h1, e.apply_symm_apply]
    have hval : s (hG₁.symm (a, b₁), hG₁.symm (a, b₂)) = hG₁.symm (a, b₂) := by
      rw [hsymm, hsymm]
      obtain ⟨_, x, rfl⟩ := a
      obtain ⟨_, u₁, rfl⟩ := b₁
      obtain ⟨_, u₂, rfl⟩ := b₂
      exact hs.2.2 (s (x, g₀)) (s (g₀, u₁)) (s (x, g₀)) (s (g₀, u₂))
    rw [hval] at hstep
    exact (congrArg Prod.fst hstep).symm
  · intro a₁ a₂ b y
    have hstep : e (s (hG₁.symm (a₁, b), hG₁.symm (a₂, b)), y) =
        ((e (hG₁.symm (a₁, b), y)).1, (e (hG₁.symm (a₂, b), y)).2) := by
      have h1 := hΦ_slice y (hG₁.symm (a₁, b)) (hG₁.symm (a₂, b))
      rw [hΦ_const y] at h1
      rw [← h1, e.apply_symm_apply]
    have hval : s (hG₁.symm (a₁, b), hG₁.symm (a₂, b)) = hG₁.symm (a₁, b) := by
      rw [hsymm, hsymm]
      obtain ⟨_, x₁, rfl⟩ := a₁
      obtain ⟨_, x₂, rfl⟩ := a₂
      obtain ⟨_, u, rfl⟩ := b
      exact hs.2.2 (s (x₁, g₀)) (s (g₀, u)) (s (x₂, g₀)) (s (g₀, u))
    rw [hval] at hstep
    simpa only using congrArg Prod.snd hstep

/-- A continuous family of bijections from `A` to a finite T₀ space `A'` indexed by a connected
space `Y` is constant. -/
private theorem const_of_continuous_bijective {Y A A' : Type} [TopologicalSpace Y]
    [ConnectedSpace Y] [Finite A] [TopologicalSpace A'] [Finite A'] [T0Space A']
    (f : Y → (A → A')) (hf_cont : Continuous f) (hf_bij : ∀ y, Bijective (f y)) (y y₀ : Y) :
    f y = f y₀ := by
  let _ : PartialOrder A' := specializationOrder A'
  have _ : Topology.IsUpperSet A' := isUpperSet_specializationOrder A'
  let Bij : Type := {α : A → A' // Bijective α}
  have hBij_disc : DiscreteTopology Bij := by
    refine discreteTopology_of_specializes_eq fun α₁ α₂ hspec ↦ ?_
    have hle : ∀ a, α₂.val a ≤ α₁.val a := fun a ↦
      Topology.IsUpperSet.specializes_iff_le.mp
        (specializes_pi.mp (hspec.map (continuous_subtypeVal : Continuous (Subtype.val : Bij → _)))
          a)
    exact Subtype.ext (eq_of_bijective_le α₂.property α₁.property hle).symm
  let fB : Y → Bij := fun z ↦ ⟨f z, hf_bij z⟩
  have hfB_cont : Continuous fB := hf_cont.subtype_mk _
  exact congrArg Subtype.val
    (IsPreconnected.constant isPreconnected_univ hfB_cont.continuousOn (mem_univ y) (mem_univ y₀))

/-- Splitting a direct factor `C` off `Y₁` given continuous section/retraction data. -/
private def splitFactorFromRetract {Y₁ Y₂ C : Type} [TopologicalSpace Y₁] [TopologicalSpace Y₂]
    [TopologicalSpace C] (c₀ : C) (pC : Y₁ → C) (f : Y₁ → Y₂) (h : C → Y₂ → Y₁)
    (hpC : Continuous pC) (hf : Continuous f) (hh : Continuous (fun p : C × Y₂ ↦ h p.1 p.2))
    (hid2 : ∀ y, h (pC y) (f y) = y) (hid3 : ∀ c w, pC (h c w) = c)
    (hid4 : ∀ c y, f (h c (f y)) = f y) :
    Y₁ ≃ₜ C × {y : Y₁ // pC y = c₀} where
  toFun y := (pC y, ⟨h c₀ (f y), hid3 c₀ (f y)⟩)
  invFun cz := h cz.1 (f cz.2.val)
  left_inv y := by
    change h (pC y) (f (h c₀ (f y))) = y
    rw [hid4 c₀ y, hid2 y]
  right_inv := fun ⟨c, ⟨z, hz⟩⟩ ↦ by
    apply Prod.ext
    · exact hid3 c (f z)
    · apply Subtype.ext
      change h c₀ (f (h c (f z))) = z
      rw [hid4 c z, ← hz, hid2 z]
  continuous_toFun := hpC.prodMk ((hh.comp (continuous_const.prodMk hf)).subtype_mk _)
  continuous_invFun := hh.comp
    (continuous_fst.prodMk (hf.comp (continuous_subtypeVal.comp continuous_snd)))

/-- **Topological strict refinement for finite T₀ direct factors of connected spaces.**
Given a homeomorphism `e : G₁ × Y₁ ≃ₜ G₂ × Y₂` with `G₁, G₂` nonempty connected finite T₀ spaces
and `Y₁, Y₂` nonempty connected T₀ spaces, there exist nonempty connected finite T₀ spaces
`A, B, C`, a nonempty connected T₀ space `Z`, and a homeomorphism
`Θ : G₁ × Y₁ ≃ₜ (A × B × C) × Z` together with continuous projections `p₁ : A × B × C → G₁` and
`p₂ : A × B × C → G₂` such that both `Prod.fst` and `Prod.fst ∘ e` factor through
`Prod.fst ∘ Θ`. -/
theorem topological_strict_refinement_connected {G₁ Y₁ G₂ Y₂ : Type}
    [TopologicalSpace G₁] [TopologicalSpace Y₁] [TopologicalSpace G₂] [TopologicalSpace Y₂]
    [Finite G₁] [ConnectedSpace G₁] [T0Space G₁]
    [ConnectedSpace Y₁] [T0Space Y₁]
    [Finite G₂] [ConnectedSpace G₂] [T0Space G₂]
    [ConnectedSpace Y₂] [T0Space Y₂]
    (e : G₁ × Y₁ ≃ₜ G₂ × Y₂) :
    ∃ (H : Type) (_ : TopologicalSpace H) (_ : Finite H) (_ : ConnectedSpace H) (_ : T0Space H)
      (Z : Type) (_ : TopologicalSpace Z) (_ : ConnectedSpace Z) (_ : T0Space Z)
      (Θ : G₁ × Y₁ ≃ₜ H × Z) (p₁ : H → G₁) (p₂ : H → G₂),
      Continuous p₁ ∧ Continuous p₂ ∧
      (∀ x, x.1 = p₁ (Θ x).1) ∧ (∀ x, (e x).1 = p₂ (Θ x).1) := by
  obtain ⟨A, B, _, _, _, _, _, _, _, _, hG₁, hG₁_b, hG₁_a⟩ := exists_constant_split_left e
  obtain ⟨A', C, _, _, _, _, _, _, _, _, hG₂, hG₂_c, hG₂_a'⟩ := exists_constant_split_left e.symm
  let E : (A × B) × Y₁ ≃ₜ (A' × C) × Y₂ :=
    ((hG₁.symm.prodCongr (Homeomorph.refl Y₁)).trans e).trans
      (hG₂.prodCongr (Homeomorph.refl Y₂))
  have hE_b : ∀ (a : A) (b₁ b₂ : B) (y : Y₁), (E ((a, b₁), y)).1 = (E ((a, b₂), y)).1 := by
    intro a b₁ b₂ y
    change hG₂ (e (hG₁.symm (a, b₁), y)).1 = hG₂ (e (hG₁.symm (a, b₂), y)).1
    rw [hG₁_b a b₁ b₂ y]
  have hE_a : ∀ (a₁ a₂ : A) (b : B) (y : Y₁), (E ((a₁, b), y)).2 = (E ((a₂, b), y)).2 :=
    hG₁_a
  have hEinv_c : ∀ (a' : A') (c₁ c₂ : C) (w : Y₂),
      (E.symm ((a', c₁), w)).1 = (E.symm ((a', c₂), w)).1 := by
    intro a' c₁ c₂ w
    change hG₁ (e.symm (hG₂.symm (a', c₁), w)).1 = hG₁ (e.symm (hG₂.symm (a', c₂), w)).1
    rw [hG₂_c a' c₁ c₂ w]
  have hEinv_a' : ∀ (a'₁ a'₂ : A') (c : C) (w : Y₂),
      (E.symm ((a'₁, c), w)).2 = (E.symm ((a'₂, c), w)).2 :=
    hG₂_a'
  let a₀ : A := Classical.arbitrary A
  let b₀ : B := Classical.arbitrary B
  let a'₀ : A' := Classical.arbitrary A'
  let c₀ : C := Classical.arbitrary C
  -- The `C`-coordinate of `E ((a, b), y)` depends only on `y`.
  have hC_indep : ∀ (a₁ a₂ : A) (b₁ b₂ : B) (y : Y₁),
      (E ((a₁, b₁), y)).1.2 = (E ((a₂, b₂), y)).1.2 := by
    intro a₁ a₂ b₁ b₂ y
    rw [congrArg Prod.snd (hE_b a₁ b₁ b₀ y), congrArg Prod.snd (hE_b a₂ b₂ b₀ y)]
    let p₁ := E ((a₁, b₀), y)
    let p₂ := E ((a₂, b₀), y)
    have hw : p₁.2 = p₂.2 := hE_a a₁ a₂ b₀ y
    have hcheck : E.symm ((p₂.1.1, p₁.1.2), p₂.2) = ((a₂, b₀), y) := by
      apply Prod.ext
      · calc (E.symm ((p₂.1.1, p₁.1.2), p₂.2)).1
            = (E.symm ((p₂.1.1, p₂.1.2), p₂.2)).1 := hEinv_c p₂.1.1 p₁.1.2 p₂.1.2 p₂.2
          _ = (E.symm p₂).1 := rfl
          _ = (a₂, b₀) := by simp only [Homeomorph.symm_apply_apply, p₂]
      · calc (E.symm ((p₂.1.1, p₁.1.2), p₂.2)).2
            = (E.symm ((p₁.1.1, p₁.1.2), p₂.2)).2 := hEinv_a' p₂.1.1 p₁.1.1 p₁.1.2 p₂.2
          _ = (E.symm ((p₁.1.1, p₁.1.2), p₁.2)).2 := by rw [← hw]
          _ = (E.symm p₁).2 := rfl
          _ = y := by simp only [Homeomorph.symm_apply_apply, p₁]
    have hEeq : ((p₂.1.1, p₁.1.2), p₂.2) = p₂ := by
      have := congrArg E hcheck
      simpa only [Homeomorph.apply_symm_apply] using this
    exact congrArg (fun q ↦ q.1.2) hEeq
  -- Symmetrically, the `B`-coordinate of `E.symm ((a', c), w)` depends only on `w`.
  have hB_indep : ∀ (a'₁ a'₂ : A') (c₁ c₂ : C) (w : Y₂),
      (E.symm ((a'₁, c₁), w)).1.2 = (E.symm ((a'₂, c₂), w)).1.2 := by
    intro a'₁ a'₂ c₁ c₂ w
    rw [congrArg Prod.snd (hEinv_c a'₁ c₁ c₀ w), congrArg Prod.snd (hEinv_c a'₂ c₂ c₀ w)]
    let q₁ := E.symm ((a'₁, c₀), w)
    let q₂ := E.symm ((a'₂, c₀), w)
    have hy : q₁.2 = q₂.2 := hEinv_a' a'₁ a'₂ c₀ w
    have hcheck : E ((q₂.1.1, q₁.1.2), q₂.2) = ((a'₂, c₀), w) := by
      apply Prod.ext
      · calc (E ((q₂.1.1, q₁.1.2), q₂.2)).1
            = (E ((q₂.1.1, q₂.1.2), q₂.2)).1 := hE_b q₂.1.1 q₁.1.2 q₂.1.2 q₂.2
          _ = (E q₂).1 := rfl
          _ = (a'₂, c₀) := by simp only [Homeomorph.apply_symm_apply, q₂]
      · calc (E ((q₂.1.1, q₁.1.2), q₂.2)).2
            = (E ((q₁.1.1, q₁.1.2), q₂.2)).2 := hE_a q₂.1.1 q₁.1.1 q₁.1.2 q₂.2
          _ = (E ((q₁.1.1, q₁.1.2), q₁.2)).2 := by rw [← hy]
          _ = (E q₁).2 := rfl
          _ = w := by simp only [Homeomorph.apply_symm_apply, q₁]
    have hEeq : ((q₂.1.1, q₁.1.2), q₂.2) = q₂ := by
      have := congrArg E.symm hcheck
      simpa only [Homeomorph.symm_apply_apply] using this
    exact congrArg (fun q ↦ q.1.2) hEeq
  -- Define the extracted coordinate maps.
  let pC : Y₁ → C := fun y ↦ (E ((a₀, b₀), y)).1.2
  let fY₂ : B → Y₁ → Y₂ := fun b y ↦ (E ((a₀, b), y)).2
  let qB : Y₂ → B := fun w ↦ (E.symm ((a'₀, c₀), w)).1.2
  let hY₁ : C → Y₂ → Y₁ := fun c w ↦ (E.symm ((a'₀, c), w)).2
  have hpC_cont : Continuous pC :=
    continuous_snd.comp (continuous_fst.comp
      (E.continuous.comp (continuous_const.prodMk continuous_id)))
  have hfY₂_cont : Continuous (fun p : B × Y₁ ↦ fY₂ p.1 p.2) :=
    continuous_snd.comp (E.continuous.comp
      (((continuous_const.prodMk continuous_fst).prodMk continuous_snd)))
  have hhY₁_cont : Continuous (fun p : C × Y₂ ↦ hY₁ p.1 p.2) :=
    continuous_snd.comp (E.symm.continuous.comp
      (((continuous_const.prodMk continuous_fst).prodMk continuous_snd)))
  -- Four algebraic identities from `E ∘ E.symm = id` and `E.symm ∘ E = id`.
  have id1 : ∀ (b : B) (y : Y₁), qB (fY₂ b y) = b := fun b y ↦ by
    let p := E ((a₀, b), y)
    have h1 : qB p.2 = (E.symm ((p.1.1, p.1.2), p.2)).1.2 := hB_indep a'₀ p.1.1 c₀ p.1.2 p.2
    simpa [qB, fY₂, p] using h1
  have id2 : ∀ (b : B) (y : Y₁), hY₁ (pC y) (fY₂ b y) = y := fun b y ↦ by
    let p := E ((a₀, b), y)
    have hc : pC y = p.1.2 := hC_indep a₀ a₀ b₀ b y
    calc hY₁ (pC y) p.2
        = (E.symm ((a'₀, p.1.2), p.2)).2 := by rw [hc]
      _ = (E.symm ((p.1.1, p.1.2), p.2)).2 := hEinv_a' a'₀ p.1.1 p.1.2 p.2
      _ = (E.symm p).2 := rfl
      _ = y := by simp [p]
  have id3 : ∀ (c : C) (w : Y₂), pC (hY₁ c w) = c := fun c w ↦ by
    let q := E.symm ((a'₀, c), w)
    have h1 : pC q.2 = (E ((q.1.1, q.1.2), q.2)).1.2 := hC_indep a₀ q.1.1 b₀ q.1.2 q.2
    simpa [pC, hY₁, q] using h1
  have id4 : ∀ (c : C) (w : Y₂), fY₂ (qB w) (hY₁ c w) = w := fun c w ↦ by
    let q := E.symm ((a'₀, c), w)
    have hb : qB w = q.1.2 := hB_indep a'₀ a'₀ c₀ c w
    calc fY₂ (qB w) q.2
        = (E ((a₀, q.1.2), q.2)).2 := by rw [hb]
      _ = (E ((q.1.1, q.1.2), q.2)).2 := hE_a a₀ q.1.1 q.1.2 q.2
      _ = (E q).2 := rfl
      _ = w := by simp only [Homeomorph.apply_symm_apply, q]
  -- Constancy of `a ↦ (E ((a, b₀), y)).1.1` as a map `Y₁ → (A → A')`.
  let fA' : Y₁ → (A → A') := fun y a ↦ (E ((a, b₀), y)).1.1
  have hfA'_bij : ∀ y : Y₁, Bijective (fA' y) := by
    intro y
    let w := fY₂ b₀ y
    let inv : A' → A := fun a' ↦ (E.symm ((a', pC y), w)).1.1
    refine Function.bijective_iff_has_inverse.mpr ⟨inv, fun a ↦ ?_, fun a' ↦ ?_⟩
    · have hc : pC y = (E ((a, b₀), y)).1.2 := hC_indep a₀ a b₀ b₀ y
      have hw : w = (E ((a, b₀), y)).2 := hE_a a₀ a b₀ y
      change (E.symm (((E ((a, b₀), y)).1.1, pC y), w)).1.1 = a
      rw [hc, hw]
      simp only [Prod.mk.eta, Homeomorph.symm_apply_apply]
    · let q := E.symm ((a', pC y), w)
      have hb : q.1.2 = b₀ := by
        calc q.1.2 = qB w := (hB_indep a'₀ a' c₀ (pC y) w).symm
          _ = b₀ := id1 b₀ y
      have hy : q.2 = y := by
        calc q.2 = hY₁ (pC y) w := (hEinv_a' a'₀ a' (pC y) w).symm
          _ = y := id2 b₀ y
      have hq : ((inv a', b₀), y) = q := by
        ext <;> simp [inv, q, hb, hy]
      change (E ((inv a', b₀), y)).1.1 = a'
      rw [hq]
      simp only [Homeomorph.apply_symm_apply, q]
  have hfA'_cont : Continuous fA' :=
    continuous_pi fun a ↦
      continuous_fst.comp (continuous_fst.comp
        (E.continuous.comp (continuous_const.prodMk continuous_id)))
  let y₀ : Y₁ := Classical.arbitrary Y₁
  have hfA'_const : ∀ y : Y₁, fA' y = fA' y₀ := fun y ↦
    const_of_continuous_bijective fA' hfA'_cont hfA'_bij y y₀
  let α : A → A' := fA' y₀
  have hα_cont : Continuous α :=
    continuous_fst.comp (continuous_fst.comp
      (E.continuous.comp ((continuous_id.prodMk continuous_const).prodMk continuous_const)))
  -- Split `Y₁ ≃ₜ C × Z` where `Z = {y : Y₁ // pC y = c₀}`.
  let Z : Type := {y : Y₁ // pC y = c₀}
  have hZ_ne : Nonempty Z := ⟨⟨hY₁ c₀ (fY₂ b₀ y₀), id3 c₀ (fY₂ b₀ y₀)⟩⟩
  let θ₁ : Y₁ ≃ₜ C × Z :=
    splitFactorFromRetract c₀ pC (fY₂ b₀) hY₁ hpC_cont
      (hfY₂_cont.comp (continuous_const.prodMk continuous_id)) hhY₁_cont
      (id2 b₀) id3 (fun c y ↦ by simpa [id1 b₀ y] using id4 c (fY₂ b₀ y))
  have hconnZ : ConnectedSpace Z :=
    @ConnectedSpace.mk _ _
      ⟨by
        have hsurj : Surjective (Prod.snd ∘ θ₁) := fun z ↦ ⟨θ₁.symm (c₀, z), by simp⟩
        simpa [hsurj.range_eq] using isPreconnected_range (continuous_snd.comp θ₁.continuous)⟩
      hZ_ne
  let Θ : G₁ × Y₁ ≃ₜ ((A × B) × C) × Z :=
    ((hG₁.prodCongr θ₁).trans (Homeomorph.prodAssoc (A × B) C Z).symm)
  let p₁ : (A × B) × C → G₁ := fun abc ↦ hG₁.symm abc.1
  let p₂ : (A × B) × C → G₂ := fun abc ↦ hG₂.symm (α abc.1.1, abc.2)
  refine ⟨(A × B) × C, inferInstance, inferInstance, inferInstance, inferInstance,
    Z, inferInstance, hconnZ, inferInstance, Θ, p₁, p₂,
    hG₁.symm.continuous.comp continuous_fst,
    hG₂.symm.continuous.comp
      ((hα_cont.comp (continuous_fst.comp continuous_fst)).prodMk continuous_snd),
    fun ⟨g, y⟩ ↦ ?_, fun ⟨g, y⟩ ↦ ?_⟩
  · change g = hG₁.symm (hG₁ g)
    exact (hG₁.symm_apply_apply g).symm
  · have hE1 : (E (hG₁ g, y)).1 = (α (hG₁ g).1, pC y) := by
      apply Prod.ext
      · calc (E (hG₁ g, y)).1.1
            = (E (((hG₁ g).1, b₀), y)).1.1 := congrArg Prod.fst (hE_b (hG₁ g).1 (hG₁ g).2 b₀ y)
          _ = fA' y (hG₁ g).1 := rfl
          _ = α (hG₁ g).1 := congrFun (hfA'_const y) (hG₁ g).1
      · exact hC_indep (hG₁ g).1 a₀ (hG₁ g).2 b₀ y
    have hE2 : hG₂ (e (g, y)).1 = (E (hG₁ g, y)).1 := by
      simp only [Homeomorph.trans_apply, Homeomorph.coe_prodCongr, Homeomorph.refl_apply,
          Prod.map_apply, Homeomorph.symm_apply_apply, id_eq, Prod.map_fst, E]
    have h3 : (e (g, y)).1 = hG₂.symm (α (hG₁ g).1, pC y) := by
      rw [← hE1, ← hE2, hG₂.symm_apply_apply]
    exact h3

/-! ### Single-set finite-factor splitting for `ConnectedBabelCube` -/

/-- Every single compact open subset of `X` depends on some finite T₀ direct factor of `X`. -/
def DependsOnSingleFiniteFactor (X : Type) [TopologicalSpace X] : Prop :=
  ∀ U : Set X, IsCompact U → IsOpen U →
    ∃ (G : Type) (_ : TopologicalSpace G) (_ : Finite G) (_ : T0Space G)
      (Y : Type) (_ : TopologicalSpace Y) (e : X ≃ₜ G × Y) (V : Set G),
      IsOpen V ∧ U = e ⁻¹' (V ×ˢ Set.univ)

/-- For any nonempty connected T₀ space `X`, splitting every *single* compact open subset off a
finite T₀ direct factor is equivalent to splitting every *finite family* of compact open subsets
simultaneously. -/
theorem dependsOnSingleFiniteFactor_iff_dependsOnFiniteFactor_of_connected (X : Type)
    [TopologicalSpace X] [ConnectedSpace X] [T0Space X] :
    DependsOnSingleFiniteFactor X ↔ DependsOnFiniteFactor X := by
  classical
  constructor
  · intro h S
    induction S using Finset.induction_on with
    | empty =>
      intro _
      exact ⟨Unit, inferInstance, inferInstance, inferInstance, X, inferInstance,
        (Homeomorph.uniqueProd Unit X).symm, fun _ hU ↦ (Finset.notMem_empty _ hU).elim⟩
    | @insert U T hUT ih =>
      intro hS
      obtain ⟨G₁, _, _, _, Y₁, _, e₁, hG₁⟩ :=
        ih fun W hW ↦ hS W (Finset.mem_insert_of_mem hW)
      have hU := hS U (Finset.mem_insert_self U T)
      obtain ⟨G₂, _, _, _, Y₂, _, e₂, V₂, hV₂o, hV₂eq⟩ := h U hU.1 hU.2
      have hconnG₁ : ConnectedSpace G₁ :=
        @ConnectedSpace.mk _ _
          ⟨by
            have hsurj : Surjective (Prod.fst ∘ e₁) := fun g ↦
              ⟨e₁.symm (g, (e₁ (Classical.arbitrary X)).2), by simp⟩
            simpa [hsurj.range_eq] using isPreconnected_range (continuous_fst.comp e₁.continuous)⟩
          ⟨(e₁ (Classical.arbitrary X)).1⟩
      have hconnY₁ : ConnectedSpace Y₁ :=
        @ConnectedSpace.mk _ _
          ⟨by
            have hsurj : Surjective (Prod.snd ∘ e₁) := fun y ↦
              ⟨e₁.symm ((e₁ (Classical.arbitrary X)).1, y), by simp⟩
            simpa [hsurj.range_eq] using isPreconnected_range (continuous_snd.comp e₁.continuous)⟩
          ⟨(e₁ (Classical.arbitrary X)).2⟩
      have hconnG₂ : ConnectedSpace G₂ :=
        @ConnectedSpace.mk _ _
          ⟨by
            have hsurj : Surjective (Prod.fst ∘ e₂) := fun g ↦
              ⟨e₂.symm (g, (e₂ (Classical.arbitrary X)).2), by simp⟩
            simpa [hsurj.range_eq] using isPreconnected_range (continuous_fst.comp e₂.continuous)⟩
          ⟨(e₂ (Classical.arbitrary X)).1⟩
      have hconnY₂ : ConnectedSpace Y₂ :=
        @ConnectedSpace.mk _ _
          ⟨by
            have hsurj : Surjective (Prod.snd ∘ e₂) := fun y ↦
              ⟨e₂.symm ((e₂ (Classical.arbitrary X)).1, y), by simp⟩
            simpa [hsurj.range_eq] using isPreconnected_range (continuous_snd.comp e₂.continuous)⟩
          ⟨(e₂ (Classical.arbitrary X)).2⟩
      have ht0Y₁ : T0Space Y₁ := by
        let g₁₀ : G₁ := Classical.arbitrary G₁
        have hemb : IsEmbedding (fun y : Y₁ ↦ e₁.symm (g₁₀, y)) :=
          e₁.symm.isEmbedding.comp
            ⟨⟨by
              ext s
              constructor
              · intro hs; exact ⟨Set.univ ×ˢ s, isOpen_univ.prod hs, by ext y; simp⟩
              · rintro ⟨W, hW, rfl⟩; exact hW.preimage (continuous_const.prodMk continuous_id)⟩,
              fun _ _ h ↦ (Prod.mk.inj h).2⟩
        exact hemb.t0Space
      have ht0Y₂ : T0Space Y₂ := by
        let g₂₀ : G₂ := Classical.arbitrary G₂
        have hemb : IsEmbedding (fun y : Y₂ ↦ e₂.symm (g₂₀, y)) :=
          e₂.symm.isEmbedding.comp
            ⟨⟨by
              ext s
              constructor
              · intro hs; exact ⟨Set.univ ×ˢ s, isOpen_univ.prod hs, by ext y; simp⟩
              · rintro ⟨W, hW, rfl⟩; exact hW.preimage (continuous_const.prodMk continuous_id)⟩,
              fun _ _ h ↦ (Prod.mk.inj h).2⟩
        exact hemb.t0Space
      obtain ⟨H, _, _, _, _, Z, _, _, _, Θ, p₁, p₂, hp₁, hp₂, hfac₁, hfac₂⟩ :=
        topological_strict_refinement_connected (e₁.symm.trans e₂)
      refine ⟨H, inferInstance, inferInstance, inferInstance, Z, inferInstance, e₁.trans Θ, ?_⟩
      intro W hW
      rcases Finset.mem_insert.mp hW with rfl | hWT
      · refine ⟨p₂ ⁻¹' V₂, hV₂o.preimage hp₂, ?_⟩
        ext x
        rw [hV₂eq]
        have hfx := hfac₂ (e₁ x)
        simp only [Homeomorph.trans_apply, Homeomorph.symm_apply_apply] at hfx
        simp only [mem_preimage, mem_prod, hfx, mem_univ, and_true, Homeomorph.trans_apply]
      · obtain ⟨V₁, hV₁o, hV₁eq⟩ := hG₁ W hWT
        refine ⟨p₁ ⁻¹' V₁, hV₁o.preimage hp₁, ?_⟩
        ext x
        rw [hV₁eq]
        have hfx := hfac₁ (e₁ x)
        simp only [mem_preimage, mem_prod, hfx, mem_univ, and_true, Homeomorph.trans_apply]
  · intro h U hUc hUo
    obtain ⟨G, _, _, _, Y, _, e, hG⟩ := h {U} (by simp [hUc, hUo])
    obtain ⟨V, hVo, hVeq⟩ := hG U (Finset.mem_singleton_self U)
    exact ⟨G, inferInstance, inferInstance, inferInstance, Y, inferInstance, e, V, hVo, hVeq⟩

/-- **Sharp intrinsic Brouwer-type characterisation of the connected Babel cube.**
A second-countable spectral space `X` is homeomorphic to `ConnectedBabelCube` if and only if `X`
is nonempty and connected, every *single* compact open subset of `X` depends on a finite T₀ direct
factor of `X`, and every nonempty connected finite T₀ space is a direct factor of `X`. -/
theorem connectedBabelCube_nonempty_homeomorph_iff_brouwer_single (X : Type) [TopologicalSpace X]
    [SecondCountableTopology X] [SpectralSpace X] :
    Nonempty (X ≃ₜ ConnectedBabelCube) ↔
      ConnectedSpace X ∧ DependsOnSingleFiniteFactor X ∧ UniversalFactors X := by
  rw [connectedBabelCube_nonempty_homeomorph_iff_brouwer]
  exact ⟨fun ⟨hc, hd, hu⟩ ↦
      ⟨hc, (dependsOnSingleFiniteFactor_iff_dependsOnFiniteFactor_of_connected X).mpr hd, hu⟩,
    fun ⟨hc, hs, hu⟩ ↦
      ⟨hc, (dependsOnSingleFiniteFactor_iff_dependsOnFiniteFactor_of_connected X).mp hs, hu⟩⟩

/-! ### Component reduction for disconnected spaces -/

/-- A closed subspace of a spectral space is spectral. -/
private theorem spectralSpace_of_isClosed {X : Type*} [TopologicalSpace X] [SpectralSpace X]
    {C : Set X} (hC : IsClosed C) : SpectralSpace C := by
  have hcl : IsClosedEmbedding (Subtype.val : C → X) := hC.isClosedEmbedding_subtypeVal
  have : CompactSpace C := isCompact_iff_compactSpace.mp hC.isCompact
  have : QuasiSober C :=
    { sober := fun {S} hSirr hScl ↦ by
        obtain ⟨y, hy⟩ := QuasiSober.sober (hSirr.image _ continuous_subtypeVal.continuousOn)
          (hcl.isClosedMap S hScl)
        obtain ⟨x, hxS, rfl⟩ := hy.mem
        refine ⟨x, ?_⟩
        rw [isGenericPoint_iff_specializes]
        intro z
        rw [← hcl.isInducing.specializes_iff]
        have hz : (x : X) ⤳ z ↔ (z : X) ∈ Subtype.val '' S :=
          (isGenericPoint_iff_specializes.mp hy) z
        rw [hz, hcl.injective.mem_set_image] }
  have : PrespectralSpace C := PrespectralSpace.of_isClosedEmbedding _ hcl
  have : QuasiSeparatedSpace C := by
    refine ⟨fun U V hUo hUc hVo hVc ↦ ?_⟩
    have hlift : ∀ W : Set C, IsOpen W → IsCompact W →
        ∃ W' : Set X, IsOpen W' ∧ IsCompact W' ∧ Subtype.val ⁻¹' W' = W := by
      intro W hWo hWc
      obtain ⟨O, hOo, rfl⟩ := isOpen_induced_iff.mp hWo
      have hcov : ∀ z ∈ (Subtype.val ⁻¹' O : Set C), ∃ B : Set X,
          IsOpen B ∧ IsCompact B ∧ (z : X) ∈ B ∧ B ⊆ O := fun z hz ↦ by
        obtain ⟨B, ⟨hBo, hBc⟩, hzB, hBO⟩ :=
          PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
            (show (z : X) ∈ O from hz) hOo
        exact ⟨B, hBo, hBc, hzB, hBO⟩
      choose B hBo hBc hzB hBO using hcov
      have hUcov : (Subtype.val ⁻¹' O : Set C) ⊆
          ⋃ z : {z : C // z ∈ Subtype.val ⁻¹' O}, Subtype.val ⁻¹' B z.val z.property :=
        fun z hz ↦ Set.mem_iUnion.mpr ⟨⟨z, hz⟩, hzB z hz⟩
      obtain ⟨F, hF⟩ := hWc.elim_finite_subcover
        (fun z : {z : C // z ∈ Subtype.val ⁻¹' O} ↦ Subtype.val ⁻¹' B z.val z.property)
        (fun z ↦ (hBo z.val z.property).preimage continuous_subtypeVal) hUcov
      refine ⟨⋃ z ∈ F, B z.val z.property, isOpen_biUnion fun z _ ↦ hBo z.val z.property,
        Finset.isCompact_biUnion _ fun z _ ↦ hBc z.val z.property, ?_⟩
      ext z
      simp only [Set.mem_preimage, Set.mem_iUnion]
      refine ⟨?_, fun hz ↦ ?_⟩
      · rintro ⟨w, _, hzw⟩
        exact hBO w.val w.property hzw
      · obtain ⟨w, hwF, hzw⟩ := Set.mem_iUnion₂.mp (hF hz)
        exact ⟨w, hwF, hzw⟩
    obtain ⟨U', hU'o, hU'c, rfl⟩ := hlift U hUo hUc
    obtain ⟨V', hV'o, hV'c, rfl⟩ := hlift V hVo hVc
    have hinter : IsCompact (U' ∩ V') :=
      QuasiSeparatedSpace.inter_isCompact U' V' hU'o hU'c hV'o hV'c
    have hcl_inter : IsCompact (C ∩ (U' ∩ V')) := hinter.inter_left hC
    have heq : (Subtype.val : C → X) '' ((Subtype.val ⁻¹' U') ∩ (Subtype.val ⁻¹' V')) =
        C ∩ (U' ∩ V') := by
      ext y
      simp only [Set.mem_image, Set.mem_inter_iff, Set.mem_preimage]
      exact ⟨fun ⟨⟨a, haC⟩, haU, hay⟩ ↦ hay ▸ ⟨haC, haU⟩, fun ⟨hyC, hyU⟩ ↦ ⟨⟨y, hyC⟩, hyU, rfl⟩⟩
    exact hcl.isInducing.isCompact_iff.mpr (heq ▸ hcl_inter)
  exact {}

/-- In a spectral space satisfying `DependsOnSingleFiniteFactor`, every connected component
inherits `DependsOnSingleFiniteFactor`. -/
theorem dependsOnSingleFiniteFactor_connectedComponent {X : Type} [TopologicalSpace X]
    [SpectralSpace X] (hX : DependsOnSingleFiniteFactor X) (x : X) :
    DependsOnSingleFiniteFactor (connectedComponent x) := by
  intro U hUc hUo
  obtain ⟨O, hOo, rfl⟩ := isOpen_induced_iff.mp hUo
  have hcov : ∀ z ∈ (Subtype.val ⁻¹' O : Set (connectedComponent x)), ∃ B : Set X,
      IsOpen B ∧ IsCompact B ∧ (z : X) ∈ B ∧ B ⊆ O := fun z hz ↦ by
    obtain ⟨B, ⟨hBo, hBc⟩, hzB, hBO⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
        (show (z : X) ∈ O from hz) hOo
    exact ⟨B, hBo, hBc, hzB, hBO⟩
  choose B hBo hBc hzB hBO using hcov
  have hUcov : (Subtype.val ⁻¹' O : Set (connectedComponent x)) ⊆
      ⋃ z : {z : connectedComponent x // z ∈ Subtype.val ⁻¹' O},
        Subtype.val ⁻¹' B z.val z.property :=
    fun z hz ↦ Set.mem_iUnion.mpr ⟨⟨z, hz⟩, hzB z hz⟩
  obtain ⟨F, hF⟩ := hUc.elim_finite_subcover
    (fun z : {z : connectedComponent x // z ∈ Subtype.val ⁻¹' O} ↦
      Subtype.val ⁻¹' B z.val z.property)
    (fun z ↦ (hBo z.val z.property).preimage continuous_subtypeVal) hUcov
  let U' : Set X := ⋃ z ∈ F, B z.val z.property
  have hU'o : IsOpen U' := isOpen_biUnion fun z _ ↦ hBo z.val z.property
  have hU'c : IsCompact U' := Finset.isCompact_biUnion _ fun z _ ↦ hBc z.val z.property
  have hU'pre : (Subtype.val : connectedComponent x → X) ⁻¹' U' = Subtype.val ⁻¹' O := by
    ext z
    simp only [U', Set.mem_preimage, Set.mem_iUnion]
    refine ⟨fun ⟨w, _, hzw⟩ ↦ hBO w.val w.property hzw, fun hz ↦ ?_⟩
    obtain ⟨w, hwF, hzw⟩ := Set.mem_iUnion₂.mp (hF hz)
    exact ⟨w, hwF, hzw⟩
  obtain ⟨G, _, _, _, Y, _, e, V, hVo, hVeq⟩ := hX U' hU'c hU'o
  have himg : e '' connectedComponent x =
      connectedComponent (e x).1 ×ˢ connectedComponent (e x).2 := by
    rw [← connectedComponent_prod]
    apply le_antisymm (e.continuous.image_connectedComponent_subset x)
    intro z hz
    have t := e.symm.continuous.image_connectedComponent_subset (e x)
    rw [e.symm_apply_apply] at t
    exact ⟨e.symm z, t (mem_image_of_mem _ hz), e.apply_symm_apply z⟩
  let eC : connectedComponent x ≃ₜ
      (connectedComponent (e x).1) × (connectedComponent (e x).2) :=
    (e.image (connectedComponent x)).trans
      ((Homeomorph.setCongr himg).trans (Homeomorph.Set.prod _ _))
  refine ⟨connectedComponent (e x).1, inferInstance, inferInstance, inferInstance,
    connectedComponent (e x).2, inferInstance, eC, Subtype.val ⁻¹' V,
    hVo.preimage continuous_subtypeVal, ?_⟩
  ext z
  rw [← hU'pre]
  simp only [Set.mem_preimage, Set.mem_prod, Set.mem_univ, and_true]
  have hf : (eC z).1.val = (e z.val).1 := rfl
  rw [hf, hVeq]
  simp only [mem_preimage, mem_prod, mem_univ, and_true]

/-- In any second-countable spectral space `X` satisfying `DependsOnSingleFiniteFactor` and
`AllFactors`, every connected component of `X` is homeomorphic to `ConnectedBabelCube` and no
connected component of `X` is open. -/
theorem connectedComponent_homeomorph_connectedBabelCube_of_single (X : Type) [TopologicalSpace X]
    [SecondCountableTopology X] [SpectralSpace X]
    (hS : DependsOnSingleFiniteFactor X) (hA : AllFactors X) (x : X) :
    Nonempty (connectedComponent x ≃ₜ ConnectedBabelCube) ∧ ¬ IsOpen (connectedComponent x) := by
  have hspecC : SpectralSpace (connectedComponent x) :=
    spectralSpace_of_isClosed isClosed_connectedComponent
  have hconnC : ConnectedSpace (connectedComponent x) :=
    isConnected_iff_connectedSpace.mp isConnected_connectedComponent
  have hSC : DependsOnSingleFiniteFactor (connectedComponent x) :=
    dependsOnSingleFiniteFactor_connectedComponent hS x
  have hunivC : UniversalFactors (connectedComponent x) := by
    intro F _ _ _ _
    obtain ⟨R, _, ⟨e⟩⟩ := hA F
    have himg : e '' connectedComponent x = Set.univ ×ˢ connectedComponent (e x).2 := by
      rw [← PreconnectedSpace.connectedComponent_eq_univ (e x).1, ← connectedComponent_prod]
      apply le_antisymm (e.continuous.image_connectedComponent_subset x)
      intro z hz
      have t := e.symm.continuous.image_connectedComponent_subset (e x)
      rw [e.symm_apply_apply] at t
      exact ⟨e.symm z, t (mem_image_of_mem _ hz), e.apply_symm_apply z⟩
    exact ⟨connectedComponent (e x).2, inferInstance,
      ⟨(e.image _).trans ((Homeomorph.setCongr himg).trans
        ((Homeomorph.Set.prod _ _).trans ((Homeomorph.Set.univ F).prodCongr (Homeomorph.refl _))))⟩⟩
  refine ⟨(connectedBabelCube_nonempty_homeomorph_iff_brouwer_single _).mpr
    ⟨hconnC, hSC, hunivC⟩, ?_⟩
  intro hopen
  have hcomp : IsCompact (connectedComponent x) := isClosed_connectedComponent.isCompact
  obtain ⟨G, _, _, _, Y, _, e, V, _, hVeq⟩ := hS (connectedComponent x) hcomp hopen
  have hYconn : ConnectedSpace Y := by
    have hVne : V.Nonempty := by
      refine ⟨(e x).1, ?_⟩
      have hx : x ∈ e ⁻¹' (V ×ˢ Set.univ) := hVeq ▸ mem_connectedComponent
      exact hx.1
    obtain ⟨v₀, hv₀⟩ := hVne
    have hsurj : Surjective ((Prod.snd ∘ e) ∘ (Subtype.val : connectedComponent x → X)) :=
      fun y ↦ by
      have hm : e.symm (v₀, y) ∈ connectedComponent x := by
        rw [hVeq]; simp only [mem_preimage, Homeomorph.apply_symm_apply, mem_prod, hv₀, mem_univ,
            and_self]
      exact ⟨⟨e.symm (v₀, y), hm⟩, by simp⟩
    have : PreconnectedSpace (connectedComponent x) := hconnC.toPreconnectedSpace
    exact @ConnectedSpace.mk _ _
      ⟨by
        simpa [hsurj.range_eq] using
          isPreconnected_range ((continuous_snd.comp e.continuous).comp
            (continuous_subtypeVal : Continuous (Subtype.val : connectedComponent x → X)))⟩
      ⟨(e x).2⟩
  let n : ℕ := Nat.card G + 1
  obtain ⟨R, _, ⟨g⟩⟩ := hA (Fin n)
  let f : G × Y ≃ₜ Fin n × R := e.symm.trans g
  let y₀ : Y := Classical.arbitrary Y
  have hsurj : Surjective (fun a : G ↦ (f (a, y₀)).1) := by
    intro i
    obtain ⟨⟨a, y⟩, hay⟩ := f.surjective (i, (g x).2)
    have hcont : Continuous (fun y' : Y ↦ (f (a, y')).1) :=
      continuous_fst.comp (f.continuous.comp (continuous_const.prodMk continuous_id))
    have heq := IsPreconnected.constant isPreconnected_univ hcont.continuousOn
      (mem_univ y₀) (mem_univ y)
    exact ⟨a, heq.trans (by rw [hay])⟩
  have hcard := Nat.card_le_card_of_surjective _ hsurj
  rw [Nat.card_fin] at hcard
  exact Nat.not_succ_le_self _ hcard

/-! ### Compact open subsets of the connected Babel cube -/

/-- The 3-point V-poset `{bot < left, bot < right}` with the upper-set topology, a connected finite
T₀ space whose open set `{left, right}` is discrete of size 2. -/
private inductive VPoset : Type
  | bot
  | left
  | right
  deriving DecidableEq

private instance : PartialOrder VPoset where
  le a b := a = b ∨ a = .bot
  le_refl _ := Or.inl rfl
  le_trans a b c h1 h2 := by
    rcases h1 with rfl | rfl
    · exact h2
    · exact Or.inr rfl
  le_antisymm a b h1 h2 := by
    rcases h1 with rfl | rfl
    · rfl
    · rcases h2 with h | h
      · exact h.symm
      · exact h.symm

private instance : TopologicalSpace VPoset := Topology.upperSet VPoset
private instance : Topology.IsUpperSet VPoset := ⟨rfl⟩

private instance : Finite VPoset :=
  Finite.of_injective (fun v : VPoset ↦ match v with
    | .bot => (0 : Fin 3)
    | .left => 1
    | .right => 2) (by intro a b h; cases a <;> cases b <;> simp_all)

private instance : T0Space VPoset := by
  rw [t0Space_iff_inseparable]
  intro a b hab
  exact le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes')
    (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes)

private instance : ConnectedSpace VPoset := by
  have : PreconnectedSpace VPoset := by
    rw [preconnectedSpace_iff_clopen]
    intro s hs
    by_cases h0 : VPoset.bot ∈ s
    · right
      ext a
      simp only [Set.mem_univ, iff_true]
      exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs.isOpen (Or.inr rfl) h0
    · left
      ext a
      simp only [Set.mem_empty_iff_false, iff_false]
      intro ha
      have hspec : a ⤳ VPoset.bot := Topology.IsUpperSet.specializes_iff_le.mpr (Or.inr rfl)
      exact h0 (hspec.mem_closed hs.isClosed ha)
  exact ⟨⟨.bot⟩⟩

private theorem vposet_isOpen_left : IsOpen ({VPoset.left} : Set VPoset) := by
  rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
  intro a b hab ha
  rw [Set.mem_singleton_iff] at ha ⊢
  subst ha
  rcases hab with rfl | h0
  · rfl
  · cases h0

private theorem vposet_isOpen_right : IsOpen ({VPoset.right} : Set VPoset) := by
  rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
  intro a b hab ha
  rw [Set.mem_singleton_iff] at ha ⊢
  subst ha
  rcases hab with rfl | h0
  · rfl
  · cases h0

/-- Every nonempty connected compact open subset of `ConnectedBabelCube` is homeomorphic to
`ConnectedBabelCube`. -/
theorem connectedBabelCube_nonempty_homeomorph_of_isCompact_isOpen_isConnected
    {K : Set ConnectedBabelCube} (hKc : IsCompact K) (hKo : IsOpen K) (hKconn : IsConnected K) :
    Nonempty (K ≃ₜ ConnectedBabelCube) := by
  classical
  have hdep : DependsOnFiniteFactor ConnectedBabelCube :=
    dependsOnFiniteFactor_pi (fun i : BabelCube.ConnectedIndex ↦ BabelCube.Factor i.val)
  -- Express `K` as a cylinder depending on a finite set `E` of coordinates.
  have hpoint : ∀ x ∈ K, ∃ (I : Finset BabelCube.ConnectedIndex)
      (u : ∀ i : BabelCube.ConnectedIndex, Set (BabelCube.Factor i.val)),
      (∀ i ∈ I, IsOpen (u i) ∧ x i ∈ u i) ∧ Set.pi (↑I) u ⊆ K :=
    fun x hx ↦ isOpen_pi_iff.mp hKo x hx
  choose I u hu hsub using hpoint
  have hcov : K ⊆ ⋃ x : K, Set.pi (↑(I x.val x.property)) (u x.val x.property) := fun x hx ↦
    Set.mem_iUnion.mpr ⟨⟨x, hx⟩, fun i hi ↦ (hu x hx i hi).2⟩
  obtain ⟨F, hF⟩ := hKc.elim_finite_subcover
    (fun x : K ↦ Set.pi (↑(I x.val x.property)) (u x.val x.property))
    (fun x ↦ isOpen_set_pi (I x.val x.property).finite_toSet
      fun i hi ↦ (hu x.val x.property i hi).1) hcov
  let E : Finset BabelCube.ConnectedIndex := F.biUnion (fun x ↦ I x.val x.property)
  let A : Set (∀ i : E, BabelCube.Factor i.val.val) :=
    (fun x : ConnectedBabelCube ↦ fun i : E ↦ x i.val) '' K
  have hK_iff : ∀ x : ConnectedBabelCube, x ∈ K ↔ (fun i : E ↦ x i.val) ∈ A := by
    intro x
    refine ⟨fun hx ↦ ⟨x, hx, rfl⟩, ?_⟩
    rintro ⟨y, hyK, hyx⟩
    obtain ⟨z, hzF, hyz⟩ := Set.mem_iUnion₂.mp (hF hyK)
    refine hsub z.val z.property fun i hi ↦ ?_
    have hiE : i ∈ E := Finset.mem_biUnion.mpr ⟨z, hzF, hi⟩
    have hxy : x i = y i := (congrFun hyx ⟨i, hiE⟩).symm
    rw [hxy]
    exact hyz i hi
  have hAconn : IsConnected A :=
    hKconn.image _ (continuous_pi fun i : E ↦ continuous_apply i.val).continuousOn
  exact ConnectedBabelCube.nonempty_homeomorph_of_cylinder E A hAconn K hK_iff

/-- Every nonempty compact open subset of `ConnectedBabelCube` is homeomorphic to
`Fin n × ConnectedBabelCube` for some `n ≥ 1` (with the discrete topology on `Fin n`). -/
theorem connectedBabelCube_exists_fin_homeomorph_of_isCompact_isOpen
    {K : Set ConnectedBabelCube} (hKc : IsCompact K) (hKo : IsOpen K) (hKne : K.Nonempty) :
    ∃ n : ℕ, 0 < n ∧ Nonempty (K ≃ₜ Fin n × ConnectedBabelCube) := by
  classical
  have hpoint : ∀ x ∈ K, ∃ (I : Finset BabelCube.ConnectedIndex)
      (u : ∀ i : BabelCube.ConnectedIndex, Set (BabelCube.Factor i.val)),
      (∀ i ∈ I, IsOpen (u i) ∧ x i ∈ u i) ∧ Set.pi (↑I) u ⊆ K :=
    fun x hx ↦ isOpen_pi_iff.mp hKo x hx
  choose I u hu hsub using hpoint
  have hcov : K ⊆ ⋃ x : K, Set.pi (↑(I x.val x.property)) (u x.val x.property) := fun x hx ↦
    Set.mem_iUnion.mpr ⟨⟨x, hx⟩, fun i hi ↦ (hu x hx i hi).2⟩
  obtain ⟨F, hF⟩ := hKc.elim_finite_subcover
    (fun x : K ↦ Set.pi (↑(I x.val x.property)) (u x.val x.property))
    (fun x ↦ isOpen_set_pi (I x.val x.property).finite_toSet
      fun i hi ↦ (hu x.val x.property i hi).1) hcov
  let E : Finset BabelCube.ConnectedIndex := F.biUnion (fun x ↦ I x.val x.property)
  let A : Set (∀ i : E, BabelCube.Factor i.val.val) :=
    (fun x : ConnectedBabelCube ↦ fun i : E ↦ x i.val) '' K
  have hK_iff : ∀ x : ConnectedBabelCube, x ∈ K ↔ (fun i : E ↦ x i.val) ∈ A := by
    intro x
    refine ⟨fun hx ↦ ⟨x, hx, rfl⟩, ?_⟩
    rintro ⟨y, hyK, hyx⟩
    obtain ⟨z, hzF, hyz⟩ := Set.mem_iUnion₂.mp (hF hyK)
    refine hsub z.val z.property fun i hi ↦ ?_
    have hiE : i ∈ E := Finset.mem_biUnion.mpr ⟨z, hzF, hi⟩
    have hxy : x i = y i := (congrFun hyx ⟨i, hiE⟩).symm
    rw [hxy]
    exact hyz i hi
  let eSplit : ConnectedBabelCube ≃ₜ
      (∀ i : E, BabelCube.Factor i.val.val) ×
      (∀ i : {i : BabelCube.ConnectedIndex // i ∉ E}, BabelCube.Factor i.val.val) :=
    Homeomorph.piEquivPiSubtypeProd (· ∈ E)
      (fun i : BabelCube.ConnectedIndex ↦ BabelCube.Factor i.val)
  have hKimg : eSplit '' K = A ×ˢ Set.univ := by
    ext ⟨p, q⟩
    simp only [Set.mem_image, Set.mem_prod, Set.mem_univ, and_true]
    constructor
    · rintro ⟨x, hxK, hxe⟩
      have hp : p = fun i : E ↦ x i.val := (congrArg Prod.fst hxe).symm
      rw [hp]
      exact (hK_iff x).mp hxK
    · intro hpA
      refine ⟨eSplit.symm (p, q), ?_, eSplit.apply_symm_apply _⟩
      rw [hK_iff]
      have hfst : (fun i : E ↦ (eSplit.symm (p, q)) i.val) = p := by
        ext i
        have := congrArg Prod.fst (eSplit.apply_symm_apply (p, q))
        exact congrFun this i
      rw [hfst]
      exact hpA
  obtain ⟨eTail⟩ := ConnectedBabelCube.nonempty_homeomorph_tail E
  obtain ⟨eNorm⟩ := ConnectedBabelCube.nonempty_homeomorph_normalForm
  let eK : K ≃ₜ A × ConnectedBabelCube :=
    ((eSplit.image K).trans ((Homeomorph.setCongr hKimg).trans
      ((Homeomorph.Set.prod A Set.univ).trans
        ((Homeomorph.refl A).prodCongr
          ((Homeomorph.Set.univ _).trans (eTail.trans eNorm.symm))))))
  -- Decompose the finite T₀ space `A` into its clopen connected components.
  have hAne : Nonempty A :=
    let ⟨x, hx⟩ := hKne
    ⟨⟨fun i : E ↦ x i.val, x, hx, rfl⟩⟩
  obtain ⟨f, ⟨eSum⟩⟩ := sum_components (A : Type)
  have hComp : ∀ i : ConnectedComponents (A : Type),
      Nonempty (connectedComponent (f i) × ConnectedBabelCube ≃ₜ ConnectedBabelCube) := fun i ↦ by
    have : ConnectedSpace (connectedComponent (f i)) :=
      isConnected_iff_connectedSpace.mp isConnected_connectedComponent
    obtain ⟨habs⟩ := ConnectedBabelCube.nonempty_homeomorph_prod_finite
      (connectedComponent (f i))
    exact ⟨(Homeomorph.prodComm _ _).trans habs⟩
  have hCCfin : Finite (ConnectedComponents (A : Type)) :=
    Finite.of_surjective _ ConnectedComponents.surjective_coe
  have hCCne : Nonempty (ConnectedComponents (A : Type)) :=
    ⟨ConnectedComponents.mk (Classical.arbitrary A)⟩
  let n : ℕ := Nat.card (ConnectedComponents (A : Type))
  have hn : 0 < n := Nat.card_pos
  let eFin : ConnectedComponents (A : Type) ≃ Fin n :=
    (Finite.equivFin (ConnectedComponents (A : Type)))
  have hCCdisc : DiscreteTopology (ConnectedComponents (A : Type)) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro c
    have hq : Topology.IsQuotientMap
        (ConnectedComponents.mk : A → ConnectedComponents (A : Type)) :=
      ConnectedComponents.isQuotientMap_coe
    rw [← hq.isOpen_preimage]
    have hcomp : IsClosed ((ConnectedComponents.mk ⁻¹' ({c} : Set _))ᶜ) := by
      have hcompl : (ConnectedComponents.mk ⁻¹' ({c} : Set _))ᶜ =
          ⋃ a ∈ ({a : A | ConnectedComponents.mk a ≠ c} : Set A), connectedComponent a := by
        ext x
        simp only [Set.mem_compl_iff, Set.mem_preimage, Set.mem_singleton_iff, Set.mem_iUnion,
          Set.mem_ofPred_eq]
        constructor
        · intro hx
          exact ⟨x, hx, mem_connectedComponent⟩
        · rintro ⟨a, ha, hxa⟩
          have h1 : connectedComponent a = connectedComponent x := connectedComponent_eq hxa
          have h2 : ConnectedComponents.mk x = ConnectedComponents.mk a :=
            ConnectedComponents.coe_eq_coe.mpr h1.symm
          exact h2 ▸ ha
      rw [hcompl]
      exact (Set.toFinite _).isClosed_biUnion fun a _ ↦ isClosed_connectedComponent
    simpa only [compl_compl] using hcomp.isOpen_compl
  let eFinTop : ConnectedComponents (A : Type) ≃ₜ Fin n := Homeomorph.ofDiscrete eFin
  let eSigmaProd : (Σ _ : ConnectedComponents (A : Type), ConnectedBabelCube) ≃ₜ
      ConnectedComponents (A : Type) × ConnectedBabelCube :=
    { toFun := fun p ↦ (p.1, p.2)
      invFun := fun p ↦ ⟨p.1, p.2⟩
      left_inv := fun ⟨_, _⟩ ↦ rfl
      right_inv := fun ⟨_, _⟩ ↦ rfl
      continuous_toFun := continuous_sigma fun _ ↦ continuous_const.prodMk continuous_id
      continuous_invFun := by
        rw [continuous_def]
        intro U hU
        rw [isOpen_sigma_iff] at hU
        have hpre : (fun p : ConnectedComponents (A : Type) × ConnectedBabelCube ↦
            (⟨p.1, p.2⟩ : Σ _ : ConnectedComponents (A : Type), ConnectedBabelCube)) ⁻¹' U =
            ⋃ c : ConnectedComponents (A : Type),
              ({c} : Set (ConnectedComponents (A : Type))) ×ˢ (Sigma.mk c ⁻¹' U) := by
          ext ⟨c, x⟩
          simp only [mem_preimage, mem_iUnion, mem_prod, mem_singleton_iff, exists_eq_left']
        rw [hpre]
        exact isOpen_iUnion fun c ↦ (isOpen_discrete _).prod (hU c) }
  let eAprod : A × ConnectedBabelCube ≃ₜ Fin n × ConnectedBabelCube :=
    ((eSum.prodCongr (Homeomorph.refl _)).trans Homeomorph.sigmaProdDistrib).trans
      ((mapSum fun i ↦ (hComp i).some).trans
        (eSigmaProd.trans (eFinTop.prodCongr (Homeomorph.refl _))))
  exact ⟨n, hn, ⟨eK.trans eAprod⟩⟩

/-- `ConnectedBabelCube` admits a nonempty compact open subset that is not preconnected (hence not
homeomorphic to `ConnectedBabelCube`). -/
theorem connectedBabelCube_exists_disconnected_isCompact_isOpen :
    ∃ K : Set ConnectedBabelCube,
      IsCompact K ∧ IsOpen K ∧ K.Nonempty ∧ ¬ IsPreconnected K ∧
      ¬ Nonempty (K ≃ₜ ConnectedBabelCube) := by
  obtain ⟨iV, ⟨eV⟩⟩ := BabelCube.exists_homeomorph VPoset
  have hconnV : ConnectedSpace (BabelCube.Factor iV) := BabelCube.connectedSpace_of_homeomorph eV
  let jV : BabelCube.ConnectedIndex := ⟨iV, hconnV⟩
  let U₁ : Set ConnectedBabelCube := (fun x ↦ eV.symm (x jV)) ⁻¹' {VPoset.left}
  let U₂ : Set ConnectedBabelCube := (fun x ↦ eV.symm (x jV)) ⁻¹' {VPoset.right}
  let K : Set ConnectedBabelCube := U₁ ∪ U₂
  have hcont : Continuous (fun x : ConnectedBabelCube ↦ eV.symm (x jV)) :=
    eV.symm.continuous.comp (continuous_apply jV)
  have hU₁o : IsOpen U₁ := vposet_isOpen_left.preimage hcont
  have hU₂o : IsOpen U₂ := vposet_isOpen_right.preimage hcont
  have hKo : IsOpen K := hU₁o.union hU₂o
  have hKc : IsCompact K := by
    classical
    let eS := Homeomorph.piSplitAt jV
      (fun k : BabelCube.ConnectedIndex ↦ BabelCube.Factor k.val)
    have hKeq : K = eS ⁻¹' ((eV '' ({VPoset.left, VPoset.right} : Set VPoset)) ×ˢ Set.univ) := by
      ext x
      change eV.symm (x jV) = VPoset.left ∨ eV.symm (x jV) = VPoset.right ↔
        (eS x).1 ∈ eV '' ({VPoset.left, VPoset.right} : Set VPoset) ∧ (eS x).2 ∈ Set.univ
      have hf : (eS x).1 = x jV := rfl
      rw [hf]
      simp only [Set.mem_univ, and_true, Set.mem_image, Set.mem_insert_iff, Set.mem_singleton_iff]
      constructor
      · rintro (h1 | h2)
        · exact ⟨.left, Or.inl rfl, by rw [← h1, eV.apply_symm_apply]⟩
        · exact ⟨.right, Or.inr rfl, by rw [← h2, eV.apply_symm_apply]⟩
      · rintro ⟨v, rfl | rfl, hv⟩
        · left; rw [← hv, eV.symm_apply_apply]
        · right; rw [← hv, eV.symm_apply_apply]
    rw [hKeq]
    exact eS.isCompact_preimage.mpr ((Set.toFinite _).isCompact.prod isCompact_univ)
  classical
  let z : ConnectedBabelCube := Classical.arbitrary ConnectedBabelCube
  let x₁ : ConnectedBabelCube := fun k ↦ if h : k = jV then h ▸ eV .left else z k
  let x₂ : ConnectedBabelCube := fun k ↦ if h : k = jV then h ▸ eV .right else z k
  have hx₁ : x₁ ∈ U₁ := by
    change eV.symm (x₁ jV) = VPoset.left
    simp only [dite_eq_ite, ↓reduceIte, Homeomorph.symm_apply_apply, x₁]
  have hx₂ : x₂ ∈ U₂ := by
    change eV.symm (x₂ jV) = VPoset.right
    simp only [dite_eq_ite, ↓reduceIte, Homeomorph.symm_apply_apply, x₂]
  have hnotpre : ¬ IsPreconnected K := by
    intro hpre
    have hinter := hpre U₁ U₂ hU₁o hU₂o Subset.rfl ⟨x₁, Or.inl hx₁, hx₁⟩ ⟨x₂, Or.inr hx₂, hx₂⟩
    obtain ⟨y, _, hy₁, hy₂⟩ := hinter
    have h1 : eV.symm (y jV) = VPoset.left := hy₁
    have h2 : eV.symm (y jV) = VPoset.right := hy₂
    exact VPoset.noConfusion (h1.symm.trans h2)
  have hnothe : ¬ Nonempty (K ≃ₜ ConnectedBabelCube) := by
    rintro ⟨e⟩
    have hKconn : PreconnectedSpace K :=
      @PreconnectedSpace.mk _ _ <| by
        simpa only [e.symm.surjective.range_eq] using isPreconnected_range e.symm.continuous
    exact hnotpre (isPreconnected_iff_preconnectedSpace.mpr hKconn)
  exact ⟨K, hKc, hKo, ⟨x₁, Or.inl hx₁⟩, hnotpre, hnothe⟩

/-! ### Non-homogeneity of the compact open lattices (contrast with the Fraïssé limit) -/

/-- A helper constructing a dense proper nonempty compact open set and a pair of disjoint nonempty
compact open sets in any product of finite T₀ spaces that contains both the 2-point chain and
`VPoset` as factors. -/
private theorem exists_dense_and_nondense_compact_open_pi {ι : Type} (F : ι → Type)
    [∀ i, TopologicalSpace (F i)] [∀ i, Finite (F i)] [∀ i, Nonempty (F i)]
    (iS : ι) (eS : BabelCube.Chain 1 ≃ₜ F iS)
    (iV : ι) (eV : VPoset ≃ₜ F iV) :
    ∃ U₁ U₂ U₃ : Set (∀ i, F i),
      IsCompact U₁ ∧ IsOpen U₁ ∧ U₁.Nonempty ∧ U₁ ≠ Set.univ ∧ Dense U₁ ∧
      IsCompact U₂ ∧ IsOpen U₂ ∧ U₂.Nonempty ∧
      IsCompact U₃ ∧ IsOpen U₃ ∧ U₃.Nonempty ∧ Disjoint U₂ U₃ ∧
      (∀ e : (∀ i, F i) ≃ₜ (∀ i, F i), e '' U₁ ≠ U₂) := by
  let c0 : BabelCube.Chain 1 := (0 : Fin 2)
  let c1 : BabelCube.Chain 1 := (1 : Fin 2)
  have hc01 : c0 ≠ c1 := Fin.zero_ne_one
  have hc_le1 : ∀ a : BabelCube.Chain 1, a ≤ c1 := fun a ↦ Fin.le_last a
  classical
  let fS : (∀ i, F i) → BabelCube.Chain 1 := fun x ↦ eS.symm (x iS)
  have hfS : Continuous fS := eS.symm.continuous.comp (continuous_apply iS)
  have hS1o : IsOpen ({c1} : Set (BabelCube.Chain 1)) := by
    rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
    intro a b hab ha
    rw [Set.mem_singleton_iff] at ha ⊢
    subst ha
    exact le_antisymm (hc_le1 b) hab
  let U₁ : Set (∀ i, F i) := fS ⁻¹' {c1}
  have hU₁o : IsOpen U₁ := hS1o.preimage hfS
  have hU₁c : IsCompact U₁ := by
    let eSp := Homeomorph.piSplitAt iS F
    have heq : U₁ = eSp ⁻¹' ({eS c1} ×ˢ Set.univ) := by
      ext x
      have hf : (eSp x).1 = x iS := rfl
      simp only [U₁, fS, Set.mem_preimage, Set.mem_singleton_iff, Set.mem_prod, Set.mem_univ,
        and_true, hf]
      exact ⟨fun h ↦ by rw [← h, eS.apply_symm_apply], fun h ↦ by rw [h, eS.symm_apply_apply]⟩
    rw [heq]
    exact eSp.isCompact_preimage.mpr (isCompact_singleton.prod isCompact_univ)
  let z : ∀ i, F i := Classical.arbitrary _
  have hU₁ne : U₁.Nonempty := ⟨Function.update z iS (eS c1), by simp [U₁, fS]⟩
  have hU₁proper : U₁ ≠ Set.univ := fun h ↦ by
    have hm : Function.update z iS (eS c0) ∈ U₁ := by rw [h]; trivial
    have h01 : c0 = c1 := by simpa only [mem_preimage, update_self, Homeomorph.symm_apply_apply,
        mem_singleton_iff, U₁, fS] using hm
    exact hc01 h01
  have hU₁dense : Dense U₁ := by
    rw [dense_iff_inter_open]
    intro W hWo ⟨x, hxW⟩
    let y : ∀ i, F i := Function.update x iS (eS c1)
    have hspec : y ⤳ x := specializes_pi.mpr fun i ↦ by
      by_cases hi : i = iS
      · subst hi
        simp only [y, Function.update_self]
        have hs : c1 ⤳ eS.symm (x i) :=
          Topology.IsUpperSet.specializes_iff_le.mpr (hc_le1 _)
        simpa only [Homeomorph.apply_symm_apply] using eS.isInducing.specializes_iff.mpr hs
      · simp only [ne_eq, hi, not_false_eq_true, update_of_ne, specializes_rfl, y]
    exact ⟨y, hspec.mem_open hWo hxW, by simp [U₁, fS, y]⟩
  let fV : (∀ i, F i) → VPoset := fun x ↦ eV.symm (x iV)
  have hfV : Continuous fV := eV.symm.continuous.comp (continuous_apply iV)
  let U₂ : Set (∀ i, F i) := fV ⁻¹' {VPoset.left}
  let U₃ : Set (∀ i, F i) := fV ⁻¹' {VPoset.right}
  have hU₂o : IsOpen U₂ := vposet_isOpen_left.preimage hfV
  have hU₃o : IsOpen U₃ := vposet_isOpen_right.preimage hfV
  have hU₂c : IsCompact U₂ := by
    let eSp := Homeomorph.piSplitAt iV F
    have heq : U₂ = eSp ⁻¹' ({eV .left} ×ˢ Set.univ) := by
      ext x
      have hf : (eSp x).1 = x iV := rfl
      simp only [U₂, fV, Set.mem_preimage, Set.mem_singleton_iff, Set.mem_prod, Set.mem_univ,
        and_true, hf]
      exact ⟨fun h ↦ by rw [← h, eV.apply_symm_apply], fun h ↦ by rw [h, eV.symm_apply_apply]⟩
    rw [heq]
    exact eSp.isCompact_preimage.mpr (isCompact_singleton.prod isCompact_univ)
  have hU₃c : IsCompact U₃ := by
    let eSp := Homeomorph.piSplitAt iV F
    have heq : U₃ = eSp ⁻¹' ({eV .right} ×ˢ Set.univ) := by
      ext x
      have hf : (eSp x).1 = x iV := rfl
      simp only [U₃, fV, Set.mem_preimage, Set.mem_singleton_iff, Set.mem_prod, Set.mem_univ,
        and_true, hf]
      exact ⟨fun h ↦ by rw [← h, eV.apply_symm_apply], fun h ↦ by rw [h, eV.symm_apply_apply]⟩
    rw [heq]
    exact eSp.isCompact_preimage.mpr (isCompact_singleton.prod isCompact_univ)
  have hU₂ne : U₂.Nonempty := ⟨Function.update z iV (eV .left), by simp [U₂, fV]⟩
  have hU₃ne : U₃.Nonempty := ⟨Function.update z iV (eV .right), by simp [U₃, fV]⟩
  have hdisj : Disjoint U₂ U₃ := Set.disjoint_left.mpr fun x hx2 hx3 ↦ by
    have h1 : fV x = VPoset.left := hx2
    have h2 : fV x = VPoset.right := hx3
    exact VPoset.noConfusion (h1.symm.trans h2)
  refine ⟨U₁, U₂, U₃, hU₁c, hU₁o, hU₁ne, hU₁proper, hU₁dense,
    hU₂c, hU₂o, hU₂ne, hU₃c, hU₃o, hU₃ne, hdisj, fun e heq ↦ ?_⟩
  have hdense2 : Dense U₂ := by
    rw [← heq]
    exact e.surjective.denseRange.dense_image e.continuous hU₁dense
  obtain ⟨y, hy3, hy2⟩ := dense_iff_inter_open.mp hdense2 U₃ hU₃o hU₃ne
  exact Set.disjoint_left.mp hdisj hy2 hy3

/-- `ConnectedBabelCube` has both a dense proper nonempty compact open subset and a nonempty
compact open subset disjoint from another nonempty compact open subset; in particular its lattice
of compact open subsets is not ultrahomogeneous (unlike the Fraïssé limit of finite bounded
distributive lattices). -/
theorem connectedBabelCube_exists_dense_and_nondense_compact_open :
    ∃ U₁ U₂ U₃ : Set ConnectedBabelCube,
      IsCompact U₁ ∧ IsOpen U₁ ∧ U₁.Nonempty ∧ U₁ ≠ Set.univ ∧ Dense U₁ ∧
      IsCompact U₂ ∧ IsOpen U₂ ∧ U₂.Nonempty ∧
      IsCompact U₃ ∧ IsOpen U₃ ∧ U₃.Nonempty ∧ Disjoint U₂ U₃ ∧
      (∀ e : ConnectedBabelCube ≃ₜ ConnectedBabelCube, e '' U₁ ≠ U₂) := by
  obtain ⟨iS, ⟨eS⟩⟩ := BabelCube.exists_homeomorph (BabelCube.Chain 1)
  have hconnS : ConnectedSpace (BabelCube.Factor iS) := BabelCube.connectedSpace_of_homeomorph eS
  obtain ⟨iV, ⟨eV⟩⟩ := BabelCube.exists_homeomorph VPoset
  have hconnV : ConnectedSpace (BabelCube.Factor iV) := BabelCube.connectedSpace_of_homeomorph eV
  exact exists_dense_and_nondense_compact_open_pi
    (fun i : BabelCube.ConnectedIndex ↦ BabelCube.Factor i.val) ⟨iS, hconnS⟩ eS ⟨iV, hconnV⟩ eV

/-- `BabelCube` has both a dense proper nonempty compact open subset and a nonempty compact open
subset disjoint from another nonempty compact open subset; in particular its lattice of compact
open subsets is not ultrahomogeneous. -/
theorem babelCube_exists_dense_and_nondense_compact_open :
    ∃ U₁ U₂ U₃ : Set BabelCube,
      IsCompact U₁ ∧ IsOpen U₁ ∧ U₁.Nonempty ∧ U₁ ≠ Set.univ ∧ Dense U₁ ∧
      IsCompact U₂ ∧ IsOpen U₂ ∧ U₂.Nonempty ∧
      IsCompact U₃ ∧ IsOpen U₃ ∧ U₃.Nonempty ∧ Disjoint U₂ U₃ ∧
      (∀ e : BabelCube ≃ₜ BabelCube, e '' U₁ ≠ U₂) := by
  obtain ⟨iS, ⟨eS⟩⟩ := BabelCube.exists_homeomorph (BabelCube.Chain 1)
  obtain ⟨iV, ⟨eV⟩⟩ := BabelCube.exists_homeomorph VPoset
  exact exists_dense_and_nondense_compact_open_pi BabelCube.Factor iS eS iV eV

/-! ### Infinite specialisation chains in both Babel cubes -/

/-- Helper constructing an infinite strictly ascending specialisation chain in any product
`∀ p : ι × ℕ, F p.1` where one factor `F iS` is homeomorphic to the 2-point chain. -/
private theorem exists_infinite_specializes_chain_normalForm {ι : Type} (F : ι → Type)
    [∀ i, TopologicalSpace (F i)] [∀ i, Nonempty (F i)]
    (iS : ι) (eS : BabelCube.Chain 1 ≃ₜ F iS) :
    ∃ c : ℕ → (∀ p : ι × ℕ, F p.1), Injective c ∧ ∀ m n, m ≤ n → c n ⤳ c m := by
  let c0 : BabelCube.Chain 1 := (0 : Fin 2)
  let c1 : BabelCube.Chain 1 := (1 : Fin 2)
  have hc01 : c0 ≠ c1 := Fin.zero_ne_one
  classical
  let base : ∀ p : ι × ℕ, F p.1 := fun _ ↦ Classical.arbitrary _
  let f : ℕ → (∀ p : ι × ℕ, F p.1) := fun n p ↦
    if h : p.1 = iS then
      if p.2 < n then h ▸ eS c1 else h ▸ eS c0
    else base p
  refine ⟨f, ?_, ?_⟩
  · intro m n hmn
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hval := congrFun hmn (iS, m)
      have h01 : eS c0 = eS c1 := by simpa [f, hlt] using hval
      exact hc01 (eS.injective h01)
    · have hval := congrFun hmn (iS, n)
      have h10 : eS c1 = eS c0 := by simpa [f, hgt] using hval
      exact hc01 (eS.injective h10).symm
  · intro m n hmn
    refine specializes_pi.mpr fun ⟨i, k⟩ ↦ ?_
    by_cases hi : i = iS
    · subst hi
      simp only [f, dite_true]
      by_cases hm : k < m
      · have hn : k < n := lt_of_lt_of_le hm hmn
        simp only [hn, ↓reduceIte, hm, specializes_rfl]
      · by_cases hn : k < n
        · simp only [hm, hn, ↓reduceIte]
          have hs : c1 ⤳ c0 :=
            Topology.IsUpperSet.specializes_iff_le.mpr (Fin.zero_le (1 : Fin 2))
          exact eS.isInducing.specializes_iff.mpr hs
        · simp only [hn, ↓reduceIte, hm, specializes_rfl]
    · simp [f, hi, specializes_rfl]

/-- `ConnectedBabelCube` contains an infinite strictly ascending specialisation chain
(even though every totally ordered specialisation *interval* is finite). -/
theorem connectedBabelCube_exists_infinite_specializes_chain :
    ∃ c : ℕ → ConnectedBabelCube, Injective c ∧ ∀ m n, m ≤ n → c n ⤳ c m := by
  obtain ⟨iS, ⟨eS⟩⟩ := BabelCube.exists_homeomorph (BabelCube.Chain 1)
  have hconnS : ConnectedSpace (BabelCube.Factor iS) := BabelCube.connectedSpace_of_homeomorph eS
  obtain ⟨eNorm⟩ := ConnectedBabelCube.nonempty_homeomorph_normalForm
  obtain ⟨f, hfinj, hfspec⟩ := exists_infinite_specializes_chain_normalForm
    (fun i : BabelCube.ConnectedIndex ↦ BabelCube.Factor i.val) ⟨iS, hconnS⟩ eS
  exact ⟨fun n ↦ eNorm.symm (f n), eNorm.symm.injective.comp hfinj,
    fun m n hmn ↦ eNorm.symm.isInducing.specializes_iff.mpr (hfspec m n hmn)⟩

/-- `BabelCube` contains an infinite strictly ascending specialisation chain
(even though every totally ordered specialisation *interval* is finite). -/
theorem babelCube_exists_infinite_specializes_chain :
    ∃ c : ℕ → BabelCube, Injective c ∧ ∀ m n, m ≤ n → c n ⤳ c m := by
  obtain ⟨iS, ⟨eS⟩⟩ := BabelCube.exists_homeomorph (BabelCube.Chain 1)
  obtain ⟨eNorm⟩ := BabelCube.nonempty_homeomorph_normalForm
  obtain ⟨f, hfinj, hfspec⟩ := exists_infinite_specializes_chain_normalForm
    BabelCube.Factor iS eS
  exact ⟨fun n ↦ eNorm.symm (f n), eNorm.symm.injective.comp hfinj,
    fun m n hmn ↦ eNorm.symm.isInducing.specializes_iff.mpr (hfspec m n hmn)⟩

assert_standard_axioms topological_strict_refinement_connected
assert_standard_axioms dependsOnSingleFiniteFactor_iff_dependsOnFiniteFactor_of_connected
assert_standard_axioms connectedBabelCube_nonempty_homeomorph_iff_brouwer_single
assert_standard_axioms connectedComponent_homeomorph_connectedBabelCube_of_single
assert_standard_axioms connectedBabelCube_nonempty_homeomorph_of_isCompact_isOpen_isConnected
assert_standard_axioms connectedBabelCube_exists_fin_homeomorph_of_isCompact_isOpen
assert_standard_axioms connectedBabelCube_exists_disconnected_isCompact_isOpen
assert_standard_axioms connectedBabelCube_exists_dense_and_nondense_compact_open
assert_standard_axioms babelCube_exists_dense_and_nondense_compact_open
assert_standard_axioms connectedBabelCube_exists_infinite_specializes_chain
assert_standard_axioms babelCube_exists_infinite_specializes_chain

end BabelCubeRefinement

end TopologyByExample
