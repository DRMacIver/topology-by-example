/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactGraph
import all TopologyByExample.Spaces.IncidenceTopology
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Separating finite patterns in a contact graph

For distinct multipliers `a` and `b`, only finitely many `z` can give contact for
the same ordinary vertex pair at both `a * z` and `b * z`. In one orientation
of a point-block pair this follows from finite block intersections. In the
other orientation the two labels have a fixed nonidentity right difference.

If every translation caused a contact, a free ultrafilter on the varying
factor `z` would select a pair for each multiplier. No pair can be selected
twice, contradicting finiteness of the patterns.

The subgroup and exclusion refinements are by Codex (OpenAI GPT-6).
This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample.Spaces.ContactGraph

open Incidence (Model Point)

variable {M : Model} {A : Type}

private theorem point_block {a b : M.G} (hab : a ≠ b) (x i : M.G) :
    {z : M.G | i⁻¹ * (a * z * x) ∈ M.S ∧ i⁻¹ * (b * z * x) ∈ M.S}.Finite := by
  have hn : a⁻¹ * i ≠ b⁻¹ * i := fun h ↦ hab (inv_injective (mul_right_cancel h))
  let f (z : M.G) : Point M.S := ⟨z * x⟩
  have hi : Function.Injective f := fun _ _ h ↦ mul_right_cancel (congrArg Point.val h)
  refine ((Incidence.block_inter M.labels M.fc hn).preimage hi.injOn).subset ?_
  intro z hz
  change (a⁻¹ * i)⁻¹ * (z * x) ∈ M.S ∧ (b⁻¹ * i)⁻¹ * (z * x) ∈ M.S
  change i⁻¹ * (a * z * x) ∈ M.S ∧ i⁻¹ * (b * z * x) ∈ M.S at hz
  simpa only [mul_inv_rev, inv_inv, mul_assoc] using hz

private theorem block_point {a b : M.G} (hab : a ≠ b) (i x : M.G) :
    {z : M.G | (a * z * i)⁻¹ * x ∈ M.S ∧ (b * z * i)⁻¹ * x ∈ M.S}.Finite := by
  let d := x⁻¹ * a * b⁻¹ * x
  have hd : d ≠ 1 := by
    intro h
    apply hab
    have he := congrArg (fun t ↦ x * t * x⁻¹ * b) h
    simpa [d, mul_assoc] using he
  let f (z : M.G) := (a * z * i)⁻¹ * x
  have hi : Function.Injective f := by
    intro z w h
    change (a * z * i)⁻¹ * x = (a * w * i)⁻¹ * x at h
    exact mul_left_cancel (mul_right_cancel (inv_injective (mul_right_cancel h)))
  refine ((M.labels.finite d hd).preimage hi.injOn).subset ?_
  rintro z ⟨ha, hb⟩
  refine ⟨ha, ?_⟩
  simpa [f, d, mul_assoc] using hb

private theorem common_contacts {a b : M.G} (hab : a ≠ b) (x y : V M A)
    (hx : ∀ c, x ≠ V.apex c) (hy : ∀ c, y ≠ V.apex c) :
    {z : M.G | Touch (shift (a * z) x) y ∧ Touch (shift (b * z) x) y}.Finite := by
  have he (u v : M.G) : {z : M.G | a * z * u = v ∧ b * z * u = v}.Finite := by
    refine (finite_empty (α := M.G)).subset ?_
    rintro z ⟨h, k⟩
    exact False.elim (hab (mul_right_cancel (mul_right_cancel (h.trans k.symm))))
  cases x with
  | apex c => exact (hx c rfl).elim
  | pt u =>
    cases y with
    | apex c => exact (hy c rfl).elim
    | pt v | leaf v => exact he u v
    | block i => exact point_block (M := M) hab u i
  | block i =>
    cases y with
    | apex c => exact (hy c rfl).elim
    | pt v => exact block_point (M := M) hab i v
    | block j => exact he i j
    | leaf _ => simp [shift, Touch]
  | leaf u =>
    cases y with
    | apex c => exact (hy c rfl).elim
    | pt v => exact (he u v).subset fun _ h ↦ ⟨Eq.symm h.1, Eq.symm h.2⟩
    | block _ => simp [shift, Touch]
    | leaf v => exact he u v

private theorem avoid_in (H : Subgroup M.G) [Infinite H]
    (D E : Set (V M A)) (hd : D.Finite) (he : E.Finite)
    (hd' : ∀ a, V.apex a ∉ D) (he' : ∀ a, V.apex a ∉ E)
    (K : Set M.G) (hk : K.Finite) :
    ∃ g : M.G, g ∈ H ∧ g ∉ K ∧ ∀ x ∈ D, ∀ y ∈ E, ¬ Touch (shift g x) y := by
  by_contra h
  push Not at h
  let : Finite D := hd.to_subtype
  let : Finite E := he.to_subtype
  have select (a : H) : ∃ p : ↥D × ↥E,
      ∀ᶠ (z : H) in hyperfilter H, Touch (shift (a.val * z.val) p.1.val) p.2.val := by
    apply (Ultrafilter.eventually_exists_iff (f := hyperfilter H)
      (P := fun (p : ↥D × ↥E) (z : H) ↦ Touch (shift (a.val * z.val) p.1.val) p.2.val)).mp
    have hinj : Function.Injective (fun z : H ↦ a.val * z.val) :=
      fun _ _ e ↦ Subtype.ext (mul_left_cancel e)
    have hK : ∀ᶠ (z : H) in hyperfilter H, a.val * z.val ∉ K :=
      Ultrafilter.compl_mem_iff_notMem.mpr (hk.preimage hinj.injOn).notMem_hyperfilter
    filter_upwards [hK] with z hz
    obtain ⟨x, hx, y, hy, hxy⟩ := h (a.val * z.val) (H.mul_mem a.property z.property) hz
    exact ⟨(⟨x, hx⟩, ⟨y, hy⟩), hxy⟩
  choose p hp using select
  apply not_injective_infinite_finite p
  intro a b heq
  by_contra hab
  have ha := hp a
  rw [heq] at ha
  have hx (c : A) : (p b).1.val ≠ V.apex c := fun h ↦ hd' c (h ▸ (p b).1.property)
  have hy (c : A) : (p b).2.val ≠ V.apex c := fun h ↦ he' c (h ▸ (p b).2.property)
  have hf := common_contacts (a := a.val) (b := b.val) (fun e ↦ hab (Subtype.ext e)) _ _ hx hy
  exact (hf.preimage (Subtype.val_injective (p := (· ∈ H))).injOn).notMem_hyperfilter
    (ha.and (hp b))

/-- A translate of one finite pattern of ordinary vertices avoids all contacts
with another, including coincidences of vertices. -/
public theorem avoid (D E : Set (V M A)) (hd : D.Finite) (he : E.Finite)
    (hd' : ∀ a, V.apex a ∉ D) (he' : ∀ a, V.apex a ∉ E) :
    ∃ g : M.G, ∀ x ∈ D, ∀ y ∈ E, ¬ Touch (shift g x) y := by
  let : Infinite (⊤ : Subgroup M.G) := Infinite.of_injective
    (fun g : M.G ↦ (⟨g, trivial⟩ : (⊤ : Subgroup M.G))) (fun _ _ h ↦ congrArg Subtype.val h)
  obtain ⟨g, _, _, hg⟩ := avoid_in ⊤ D E hd he hd' he' ∅ finite_empty
  exact ⟨g, hg⟩

/-- An infinite centre supplies translates commuting with all neighbourhood tests. -/
public theorem avoid_center [Infinite (Subgroup.center M.G)]
    (D E : Set (V M A)) (hd : D.Finite) (he : E.Finite)
    (hd' : ∀ a, V.apex a ∉ D) (he' : ∀ a, V.apex a ∉ E)
    (K : Set M.G) (hk : K.Finite) :
    ∃ g : M.G, g ∈ Subgroup.center M.G ∧ g ∉ K ∧ ∀ x ∈ D, ∀ y ∈ E, ¬ Touch (shift g x) y :=
  avoid_in _ D E hd he hd' he' K hk

end TopologyByExample.Spaces.ContactGraph
