/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.TreeIncidence
public import Mathlib.Topology.Instances.Nat

/-!
# Continuous families of translations in the tree topology

Suppose a compact Hausdorff parameter space gives a family of translations,
locally constant in each coordinate, with supports contained in a fixed
finite union of branches. On the ambient product the action is continuous
coordinatewise. For a proper closed set F, project the inverse image of F
over a closed neighbourhood of the parameter. The projection is still closed
in the product and its supports are still limited to finitely many branches.

Along any branch, translation in the successive coordinates therefore extends
jointly continuously to the identity at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

open Axes

variable (M : ℕ → Model) {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]

private def act (g : Z → GroupOf M) (p : Z × E M) : E M :=
  fun i ↦ ⟨(g p.1).val i * (p.2 i).val⟩

private theorem parametric (g : Z → GroupOf M) (hg : Limited (range g))
    (hl : ∀ i z, ∀ᶠ w in 𝓝 z, (g w).val i = (g z).val i) :
    Continuous (fun p : Z × GroupOf M ↦ g p.1 * p.2) := by
  have ha : Continuous (act M g) := by
    apply continuous_pi
    intro i
    rw [continuous_iff_continuousAt]
    intro p
    have hc : Continuous (fun w : Z × E M ↦
        left (M i).S ((g p.1).val i) (w.2 i)) :=
      (left _ _).continuous.comp ((continuous_apply i).comp continuous_snd)
    apply hc.continuousAt.congr
    filter_upwards [continuousAt_fst.eventually (hl i p.1)] with w hw
    change (⟨(g p.1).val i * (w.2 i).val⟩ : (M i).X) =
      ⟨(g w.1).val i * (w.2 i).val⟩
    rw [hw]
  apply continuous_def.mpr
  intro U hu
  apply isOpen_prod_iff.mpr
  intro z x hx
  change g z * x ∈ U at hx
  obtain ⟨hs, hc⟩ := hu ⟨_, hx⟩
  have hmem : (z, embed M x) ∈ act M g ⁻¹' (embed M '' Uᶜ)ᶜ := by
    rintro ⟨y, hy, he⟩
    change embed M y = embed M (g z * x) at he
    exact hy ((embed_injective M he).symm ▸ hx)
  obtain ⟨P, V, hp, _, hz, hv, hsub⟩ :=
    isOpen_prod_iff.mp (hc.isOpen_compl.preimage ha) _ _ hmem
  obtain ⟨C, hcz, hcc, hcp⟩ := exists_mem_nhds_isClosed_subset (hp.mem_nhds hz)
  let B := {y : GroupOf M | ∃ t ∈ C, g t * y ∉ U}
  have hb : Limited B := by
    obtain ⟨S, hS, hs⟩ := hs
    obtain ⟨T, hT, ht⟩ := hg
    refine ⟨S ∪ T, hS.union hT, ?_⟩
    rintro y ⟨t, _, hy⟩ i hi
    have he : (g t).val i * y.val i = 1 := hs _ hy i (fun h ↦ hi (.inl h))
    rwa [ht _ (mem_range_self t) i (fun h ↦ hi (.inr h)), one_mul] at he
  have hB : IsClosed B := by
    apply closed_of_limited M hb
    have he : embed M '' B =
        Prod.snd '' ((Prod.fst ⁻¹' C) ∩ act M g ⁻¹' (embed M '' Uᶜ)) := by
      ext y
      constructor
      · rintro ⟨b, ⟨t, ht, hh⟩, rfl⟩
        exact ⟨(t, embed M b), ⟨ht, _, hh, rfl⟩, rfl⟩
      rintro ⟨⟨t, y⟩, ⟨ht, b, hb, he⟩, rfl⟩
      have heq : embed M ((g t)⁻¹ * b) = y := by
        funext i
        apply Point.ext
        have hi : b.val i = (g t).val i * (y i).val := congrArg Point.val (congrFun he i)
        change ((g t).val i)⁻¹ * b.val i = (y i).val
        rw [hi, inv_mul_cancel_left]
      exact ⟨_, ⟨t, ht, by rwa [mul_inv_cancel_left]⟩, heq⟩
    rw [he]
    exact isClosedMap_snd_of_compactSpace _ ((hcc.preimage continuous_fst).inter (hc.preimage ha))
  refine ⟨interior C, Bᶜ, isOpen_interior, hB.isOpen_compl, mem_interior_iff_mem_nhds.mpr hcz,
    ?_, ?_⟩
  · rintro ⟨t, ht, hh⟩
    exact hsub (show (t, embed M x) ∈ P ×ˢ V from ⟨hcp ht, hv⟩) ⟨_, hh, rfl⟩
  rintro ⟨t, y⟩ ⟨ht, hy⟩
  exact by_contra fun hn ↦ hy ⟨t, interior_subset ht, hn⟩

/-- Translation by any fixed element is continuous. -/
theorem cont (a : GroupOf M) : Continuous (fun x ↦ a * x) := by
  have h : Limited (range fun _ : Unit ↦ a) := by
    simpa only [range_const] using limited_singleton a
  exact (parametric M _ h (fun _ _ ↦ Eventually.of_forall fun _ ↦ rfl)).comp
    (continuous_const (y := ()) |>.prodMk continuous_id)

/-- Left translations for the topology supported on paths. -/
def translate (a : GroupOf M) : GroupOf M ≃ₜ GroupOf M where
  toFun x := a * x
  invFun x := a⁻¹ * x
  left_inv := inv_mul_cancel_left a
  right_inv := mul_inv_cancel_left a
  continuous_toFun := cont M a
  continuous_invFun := cont M a⁻¹

/-- A translation in one successive coordinate on a branch tends to the
identity, jointly with its argument. -/
theorem path_continuous (a : ∀ i, (M i).G) (p : Tree.Path) :
    Continuous (fun t : OnePoint ℕ × GroupOf M ↦
      (t.1.elim (Homeomorph.refl _) (fun n ↦
        translate M (put (Tree.node p n) (a (Tree.node p n))))) t.2) := by
  let g := fun z : OnePoint ℕ ↦ z.elim (1 : GroupOf M)
    (fun n ↦ put (Tree.node p n) (a (Tree.node p n)))
  have hg : Limited (range g) := by
    refine ⟨range (Tree.node p), Tree.small_path p, ?_⟩
    rintro _ ⟨z, rfl⟩ i hi
    cases z with
    | infty => rfl
    | coe n => exact put_other (fun he ↦ hi ⟨n, he.symm⟩) _
  apply (parametric M g hg ?_).congr
  · rintro ⟨z, x⟩
    cases z with
    | infty => exact one_mul x
    | coe n => rfl
  intro i z
  cases z with
  | coe n =>
    have ho : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
      simpa using (OnePoint.isOpen_image_coe.mpr (isOpen_discrete ({n} : Set ℕ)))
    filter_upwards [ho.mem_nhds (mem_singleton _)] with w hw
    rw [mem_singleton_iff.mp hw]
  | infty =>
    let S := (Tree.node p) ⁻¹' {i}
    have hs : S.Finite := (finite_singleton i).preimage (Tree.inj p).injOn
    have ho : IsOpen (((↑) '' S : Set (OnePoint ℕ))ᶜ) := (hs.image _).isClosed.isOpen_compl
    filter_upwards [ho.mem_nhds OnePoint.infty_notMem_image_coe] with w hw
    cases w with
    | infty => rfl
    | coe n => exact put_other (fun he ↦ hw ⟨n, he.symm, rfl⟩) _

end TopologyByExample.Spaces.Incidence.BoundedAxes
