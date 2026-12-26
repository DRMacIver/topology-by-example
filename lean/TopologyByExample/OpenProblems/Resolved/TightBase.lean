/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Order.Interval.Set.Infinite

/-!
# Local bases at points of countable tightness

Let `T` be a subset of a compact Hausdorff space and let `a` be a point of `T` such that every local
`π`-base of `T` at `a` gives a local base of the same cardinality. If the space has countable
tightness at `a`, then the least cardinality `κ` of a local base is countable or has countable
cofinality. This is a variant of a theorem of Shapirovskii.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TightBase

variable {B : Type} [TopologicalSpace B]

/-- The traces of the neighbourhoods `O j` on `T` are a local base of `T` at `a`. -/
def Base (a : B) (T : Set B) {J : Type} (O : J → Set B) : Prop :=
  (∀ j, O j ∈ 𝓝 a) ∧ ∀ W ∈ 𝓝 a, ∃ j, O j ∩ T ⊆ W

/-- Every local `π`-base of `T` at `a` gives a local base of the same cardinality. -/
def PiBase (a : B) (T : Set B) : Prop :=
  ∀ (J : Type) (V : J → Set B), (∀ j, IsOpen (V j)) → (∀ j, (V j ∩ T).Nonempty) →
    (∀ W ∈ 𝓝 a, ∃ j, V j ∩ T ⊆ W) → ∃ O : J → Set B, Base a T O

/-- Countable tightness at a point. -/
def TightAt (a : B) : Prop := ∀ A : Set B, a ∈ closure A → ∃ C ⊆ A, C.Countable ∧ a ∈ closure C

theorem mk_Iio_lt_ord {κ : Cardinal.{0}} (ξ : κ.ord.ToType) : #(Iio ξ) < κ := by
  have := Cardinal.mk_Iio_lt ξ (by simp)
  rwa [mk_ord_toType] at this

theorem mk_Iic_lt_ord {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (ξ : κ.ord.ToType) : #(Iic ξ) < κ := by
  rw [← insert_Iio]
  refine (mk_insert_le).trans_lt (add_lt_of_lt hκ (mk_Iio_lt_ord ξ) ?_)
  exact one_lt_aleph0.trans_le hκ

variable [CompactSpace B] [T2Space B]

/-- The least cardinality of a local base has countable cofinality if it is not countable. -/
theorem exists_cofinal {a : B} {T : Set B} (haT : a ∈ T) (hom : PiBase a T) (ht : TightAt a)
    {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) {O : κ.ord.ToType → Set B} (hO : Base a T O)
    (hmin : ∀ (J : Type), #J < κ → ∀ O : J → Set B, ¬ Base a T O) :
    ∃ s : ℕ → κ.ord.ToType, ∀ ξ, ∃ n, ξ ≤ s n := by
  classical
  by_contra! hcof
  -- the choice of the sets `W`
  have hstep (α : κ.ord.ToType) (Wα : ∀ β < α, Set B) : ∃ U : Set B, IsOpen U ∧ a ∈ U ∧
      ∀ (ξ : Iic α) (E : Finset (Iio α)),
        (interior (O ξ) ∩ (⋂ β ∈ E, (closure (Wα β.val β.property))ᶜ) ∩ T).Nonempty →
          ¬ interior (O ξ) ∩ (⋂ β ∈ E, (closure (Wα β.val β.property))ᶜ) ∩ T ⊆ closure U := by
    let C (p : Iic α × Finset (Iio α)) : Set B :=
      interior (O p.1) ∩ ⋂ β ∈ p.2, (closure (Wα β.val β.property))ᶜ
    let J := {p : Iic α × Finset (Iio α) // (C p ∩ T).Nonempty}
    have hJ : #J < κ := by
      refine (mk_subtype_le _).trans_lt ?_
      rw [mk_prod, lift_id, lift_id]
      refine mul_lt_of_lt hκ.le (mk_Iic_lt_ord hκ.le α) ?_
      rcases finite_or_infinite (Iio α) with h | h
      · exact ((lt_aleph0_iff_finite.2 (by
          have := Fintype.ofFinite (Iio α)
          infer_instance)).trans hκ)
      · rw [mk_finset_of_infinite]
        exact mk_Iio_lt_ord α
    have h1 : ¬ ∀ W ∈ 𝓝 a, ∃ j : J, C j.val ∩ T ⊆ W := fun h ↦ by
      obtain ⟨O', hO'⟩ := hom J (fun j ↦ C j.val) (fun j ↦ isOpen_interior.inter
        (isOpen_biInter_finset fun β _ ↦ isClosed_closure.isOpen_compl)) (fun j ↦ j.property) h
      exact hmin J hJ O' hO'
    push Not at h1
    obtain ⟨W, hW, h1⟩ := h1
    obtain ⟨W', hW', hWc, hWW⟩ := exists_mem_nhds_isClosed_subset hW
    refine ⟨interior W', isOpen_interior, mem_interior_iff_mem_nhds.2 hW', fun ξ E hne h ↦ ?_⟩
    exact h1 ⟨(ξ, E), hne⟩ (h.trans ((closure_minimal interior_subset hWc).trans hWW))
  have hwf : WellFounded ((· < ·) : κ.ord.ToType → κ.ord.ToType → Prop) := wellFounded_lt
  let W : κ.ord.ToType → Set B := hwf.fix fun α ih ↦ (hstep α ih).choose
  have hW (α) : W α = (hstep α fun β _ ↦ W β).choose := hwf.fix_eq _ _
  have hWs (α) := (hstep α fun β _ ↦ W β).choose_spec
  simp only [← hW] at hWs
  -- the finite intersections are nonempty
  have hfin (ξ : κ.ord.ToType) (E : Finset κ.ord.ToType) : (∀ β ∈ E, ξ ≤ β) →
      (interior (O ξ) ∩ (⋂ β ∈ E, (closure (W β))ᶜ) ∩ T).Nonempty := by
    induction E using Finset.induction_on_max with
    | empty => exact fun _ ↦ ⟨a, by simpa using ⟨mem_interior_iff_mem_nhds.2 (hO.1 ξ), haT⟩⟩
    | insert m E hm ih =>
      intro hE
      have h1 := ih fun β hβ ↦ hE β (Finset.mem_insert_of_mem hβ)
      let E' : Finset (Iio m) := E.subtype (· ∈ Iio m)
      have h2 : ⋂ β ∈ E', (closure (W β.val))ᶜ = ⋂ β ∈ E, (closure (W β))ᶜ := by
        ext y
        simp only [mem_iInter, E', Finset.mem_subtype, Subtype.forall]
        exact ⟨fun h β hβ ↦ h β (hm β hβ) hβ, fun h β _ hβ ↦ h β hβ⟩
      have h3 := (hWs m).2.2 ⟨ξ, hE m (Finset.mem_insert_self _ _)⟩ E'
      rw [h2] at h3
      obtain ⟨y, hy, hym⟩ := not_subset.1 (h3 h1)
      refine ⟨y, ⟨hy.1.1, ?_⟩, hy.2⟩
      rw [Finset.set_biInter_insert]
      exact ⟨hym, hy.1.2⟩
  let F (ξ : κ.ord.ToType) : Set B := ⋂ β : Ici ξ, (W β.val)ᶜ
  have hFc (ξ) : IsClosed (F ξ) := isClosed_iInter fun β ↦ (hWs β.val).1.isClosed_compl
  have hFa (ξ) : a ∉ F ξ := fun h ↦ mem_iInter.1 h ⟨ξ, self_mem_Ici⟩ (hWs ξ).2.1
  have hFm {ξ η} (h : ξ ≤ η) : F ξ ⊆ F η := fun y hy ↦
    mem_iInter.2 fun β ↦ mem_iInter.1 hy ⟨β.val, h.trans β.property⟩
  have hFO (ξ) : (closure (O ξ ∩ T) ∩ F ξ).Nonempty := by
    refine isClosed_closure.isCompact.inter_iInter_nonempty _
      (fun β ↦ (hWs β.val).1.isClosed_compl) fun u ↦ ?_
    obtain ⟨y, ⟨hy, hy'⟩, hyT⟩ := hfin ξ (u.image Subtype.val) fun β hβ ↦ by
      obtain ⟨β, -, rfl⟩ := Finset.mem_image.1 hβ
      exact β.property
    refine ⟨y, subset_closure ⟨interior_subset hy, hyT⟩, mem_iInter₂.2 fun β hβ ↦ ?_⟩
    exact fun h ↦ mem_iInter₂.1 hy' β.val (Finset.mem_image_of_mem _ hβ) (subset_closure h)
  have hcl : a ∈ closure (⋃ ξ, F ξ) := by
    refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
    obtain ⟨U', hU', hUc, hUU⟩ := exists_mem_nhds_isClosed_subset hU
    obtain ⟨ξ, hξ⟩ := hO.2 U' hU'
    obtain ⟨y, hy, hyF⟩ := hFO ξ
    exact ⟨y, hUU (closure_minimal hξ hUc hy), mem_iUnion.2 ⟨ξ, hyF⟩⟩
  obtain ⟨C, hC, hCc, haC⟩ := ht _ hcl
  have hne : C.Nonempty := closure_nonempty_iff.1 ⟨a, haC⟩
  obtain ⟨c, rfl⟩ := hCc.exists_eq_range hne
  choose s hs using fun n ↦ mem_iUnion.1 (hC (mem_range_self n))
  obtain ⟨ξ, hξ⟩ := hcof s
  refine hFa ξ (closure_minimal ?_ (hFc ξ) haC)
  rintro _ ⟨n, rfl⟩
  exact hFm (hξ n).le (hs n)

end TopologyByExample.OpenProblems.Resolved.TightBase
