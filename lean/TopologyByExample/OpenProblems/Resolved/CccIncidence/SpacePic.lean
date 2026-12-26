/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.SpacePromise

/-!
# The isomorphism theorem for a safe system of spaces

The inner and outer expansion method gives simultaneous total masters
for every safe system satisfying the expansion hypotheses. This is
the double limit version of the preservation argument of Eisworth,
Nyikos and Shelah in *Gently killing S-spaces*.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit

namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {A B W R θ K L h : ZFSet.{u}}

/-- The union of two sections is a section. -/
theorem sections_union (ha : a ∈ sections V) (hb : b ∈ sections V) : a ∪ b ∈ sections V := by
  obtain ⟨ha, hs⟩ := (mem_powersetIn aleph1In_mem).mp ha
  obtain ⟨hb, ht⟩ := (mem_powersetIn aleph1In_mem).mp hb
  exact (mem_powersetIn aleph1In_mem).mpr ⟨union_mem ha hb,
    fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hs h) (fun h ↦ ht h)⟩

/-- An individual positive point imposes a smallness test. Choose a tail inside a
small neighbourhood of the outer limit to protect it. -/
theorem protect_point (H : Pair T.scheme T.I θ K L h) (hr : T.Regular)
    (C : T.Chain K L (Model.height V K) R) (hp : p ∈ side T.scheme.system K)
    (hi : i ∈ T.I) (hx : x ∈ aleph1In V) (ht : ZFSet.pair i x ∈ p) :
    ∃ z ∈ T.masks (Model.height V K) R, ∀ b, Avoid (both h p) b z →
      T.scheme.Test (ZFSet.pair i x) b := by
  have hk := (H.point_mem hp ht).1
  obtain ⟨s, hs, hj, hin⟩ := T.small_of_mem (ZFSet.mem_inter.mp hp).2 hi hx ht
  obtain ⟨A, ha, w, -, W, hw, ho⟩ := C.supply i hi (ZFSet.mem_union.mpr (.inl hk))
  obtain ⟨ε, he, s', hs', hj', hin'⟩ := ho.2.2.1
  refine ⟨_, T.outside_mask H.iso.model₁.height_mem hi ha hw ho he, fun b hb ↦ Or.inl
    ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩, i, hi, x, hx, rfl, _, sections_union hs hs',
      hr.join _ hi _ hs _ hs' hj hj', fun y hy hby ↦ ZFSet.mem_union.mpr ?_⟩⟩
  by_cases h : ZFSet.pair ε y ∈ W
  · exact .inr (hin' y hy h)
  have h' := hb _ hby (T.mem_outside.mpr ⟨hi, hy, rfl, h⟩)
  exact .inl (hin y hy ((H.left_eq hp hi hk hy).mp h'))

/-- All left tests can be secured by restrictions. -/
theorem protect_left (H : Pair T.scheme T.I θ K L h) (hr : T.Regular) (hs : T.Safe)
    (C : T.Chain K L (Model.height V K) R) (hp : p ∈ side T.scheme.system K)
    (ht : t ∈ p) :
    ∃ z ∈ T.masks (Model.height V K) R, ∀ b, Avoid (both h p) b z → T.scheme.Test t b := by
  have he := (T.scheme.system.mem_conds.mp (ZFSet.mem_inter.mp hp).2).2.2.2 _ ht
  rcases show T.scheme.Test t p from he with ⟨-, i, hi, x, hx, rfl, -⟩ | ⟨u, -, f, -, a, -, rfl, -⟩
  · exact T.protect_point H hr C hp hi hx ht
  exact T.protect_promise H hr hs C hp ht

/-- Reversing the two models gives precisely the same family of restrictions. -/
theorem swap_chain (H : Pair T.scheme T.I θ K L h) (C : T.Chain K L (Model.height V K) R) :
    T.Chain L K (Model.height V L) R := by
  rw [← H.iso.height_eq]
  refine ⟨C.mem, C.nonempty, C.cof, C.refine, fun i hi h ↦ C.supply i hi ?_⟩
  exact ZFSet.mem_union.mpr (ZFSet.mem_union.mp h).symm

/-- Finite restrictions over one chain give the full fusion criterion. -/
theorem restrictions (H : Pair T.scheme T.I θ K L h) (hr : T.Regular) (hs : T.Safe)
    (C : T.Chain K L (Model.height V K) R) :
    Restrictions T.scheme.system θ K L h (T.masks (Model.height V K) R) := by
  have hd := H.iso.model₁.height_mem
  have hw : ZFSet.omega ∈ Model.height V K :=
    ZFSet.mem_inter.mpr ⟨H.iso.model₁.omega_mem H.left, omega_mem_aleph1In⟩
  refine ⟨H.iso, H.left, H.fixed, T.masks_mem (trans aleph1In_mem hd) C.mem,
    ⟨_, T.empty_mask C hw⟩, fun _ ha _ hb ↦ ⟨_, T.union_mask hd C ha hb,
      fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩, ?_,
    fun _ hp _ hz _ hk he hden ↦ T.dense H hr C hp hz hk he hden⟩
  intro p hp t ht
  have h : ∃ z ∈ T.masks (Model.height V K) R, ∀ b, Avoid (both h p) b z → T.scheme.Test t b := by
    rcases ZFSet.mem_union.mp ht with ht | ht
    · exact T.protect_left H hr hs C hp ht
    obtain ⟨g, G, hi⟩ := H.reverse
    have he : both g (apply h p) = both h p := by
      rw [both, both, hi _ (ZFSet.mem_inter.mp hp).1]
      ext x
      rw [ZFSet.mem_union, ZFSet.mem_union, or_comm]
    have hc := T.protect_left G hr hs (T.swap_chain H C) (H.image hp) ht
    rwa [he, ← H.iso.height_eq] at hc
  obtain ⟨z, hz, he⟩ := h
  exact ⟨z, hz, fun b _ _ ↦ he b⟩

/-- Simultaneous total masters for safe families admitting outer expansions. -/
theorem totalPic (hr : T.Regular) (hs : T.Safe) (he : T.Expands) (hi : T.I ⊆ A) :
    TotalPicOn A T.poset := by
  apply totalPicOn_of_bounds
  intro θ K L h H hf _ hp _ hfix _
  have G : Pair T.scheme T.I θ K L h :=
    ⟨H, T.coordinates hr, hp, hfix, fun i h ↦ hf i (hi h)⟩
  obtain ⟨R, hc⟩ := T.exists_chain G he
  exact ⟨_, (T.restrictions G hr hs hc).toBounds⟩

/-- The isomorphism condition used in the iteration. -/
theorem pic (hr : T.Regular) (hs : T.Safe) (he : T.Expands) (hi : T.I ⊆ A) :
    IsPicOn A T.poset := (T.totalPic hr hs he hi).pic

/-- The space forcing is totally proper. -/
theorem total (hr : T.Regular) (hs : T.Safe) (he : T.Expands) :
    RowHitting.TotallyProper V T.poset := (T.totalPic hr hs he (A := T.I) (fun _ h ↦ h)).total

/-- The space forcing is proper. -/
theorem proper (hr : T.Regular) (hs : T.Safe) (he : T.Expands) :
    IsProperIn V T.poset := (T.total hr hs he).isProperIn

end SpaceData

end TopologyByExample.Forcing.ENS
