/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A core with countably many attached spaces

In the product of a core with a sequence of pointed factors, allow at most one coordinate
to be away from its root. When that happens the core coordinate must equal the corresponding
attachment point. These conditions are closed in a product of T₁ spaces. Projections to the
core and to individual factors are left inverses to the respective inclusions.

Given a self-map, first restrict it to the core and project back. A fixed point of this
projected map is either fixed in the full space or maps to a nonroot point of an attached
copy. In the latter case, restricting the map to that copy and projecting to its varying
coordinate gives a self-map moving the root. Any fixed point of this last map is therefore
away from the root, so the coordinate determines the full image and yields a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample.ArclessAttachment

variable {X T : Type*}

/-- A nonroot coordinate determines both the core point and every other coordinate. -/
def Good (d : ℕ → X) (r : ℕ → T) (z : X × (ℕ → T)) : Prop :=
  ∀ n, z.2 n ≠ r n → z.1 = d n ∧ ∀ m, m ≠ n → z.2 m = r m

/-- Attach the copy of `T` with root `r n` at `d n` for each natural number `n`. -/
abbrev Space (d : ℕ → X) (r : ℕ → T) := {z : X × (ℕ → T) // Good d r z}

/-- The inclusion of the core. -/
def core (d : ℕ → X) (r : ℕ → T) (x : X) : Space d r :=
  ⟨(x, r), fun _ h ↦ (h rfl).elim⟩

/-- The inclusion of the `n`-th attached copy. -/
def leaf (d : ℕ → X) (r : ℕ → T) (n : ℕ) (t : T) : Space d r := by
  refine ⟨(d n, update r n t), ?_⟩
  intro k hk
  have he : k = n := by
    by_contra h
    exact hk (update_of_ne h ..)
  subst k
  exact ⟨rfl, fun m hm ↦ update_of_ne hm ..⟩

variable (d : ℕ → X) (r : ℕ → T)

/-- The root of a copy is its point of attachment. -/
@[simp] theorem leaf_root (n : ℕ) : leaf d r n (r n) = core d r (d n) :=
  Subtype.ext (Prod.ext rfl (update_eq_self n r))

/-- The coordinate belonging to the copy recovers its parameter. -/
@[simp] theorem leaf_self (n : ℕ) (t : T) : (leaf d r n t).val.2 n = t :=
  update_self ..

/-- Other coordinates of this copy are fixed at their roots. -/
theorem leaf_other {n m : ℕ} (h : m ≠ n) (t : T) : (leaf d r n t).val.2 m = r m :=
  update_of_ne h ..

variable {d r}

/-- A point with no active coordinate belongs to the core. -/
theorem eq_core {z : Space d r} (h : ∀ n, z.val.2 n = r n) : z = core d r z.val.1 :=
  Subtype.ext (Prod.ext rfl (funext h))

/-- An active coordinate determines the entire point. -/
theorem eq_leaf {z : Space d r} {n : ℕ} (h : z.val.2 n ≠ r n) :
    z = leaf d r n (z.val.2 n) := by
  obtain ⟨hx, hy⟩ := z.property n h
  refine Subtype.ext (Prod.ext hx (funext fun m ↦ ?_))
  by_cases hm : m = n
  · subst m
    exact (leaf_self ..).symm
  · exact (hy m hm).trans (leaf_other d r hm _).symm

/-- Every point belongs to the core or to one of the attached copies. -/
theorem core_or_leaf (z : Space d r) :
    z ∈ range (core d r) ∨ ∃ n, z ∈ range (leaf d r n) := by
  by_cases h : ∀ n, z.val.2 n = r n
  · exact Or.inl ⟨_, (eq_core h).symm⟩
  · obtain ⟨n, hn⟩ := not_forall.mp h
    exact Or.inr ⟨n, _, (eq_leaf hn).symm⟩

variable [TopologicalSpace X] [TopologicalSpace T] (d r)

/-- The core inclusion is continuous. -/
theorem continuous_core : Continuous (core d r) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- Each copy is included continuously. -/
theorem continuous_leaf (n : ℕ) : Continuous (leaf d r n) := by
  apply Continuous.subtype_mk
  exact continuous_const.prodMk
    (Continuous.update (A := fun _ : ℕ ↦ T) (f := fun _ : T ↦ r) continuous_const n continuous_id)

/-- The defining restrictions are closed coordinate conditions. -/
theorem isClosed_good [T1Space X] [T1Space T] : IsClosed {z | Good d r z} := by
  have he : {z | Good d r z} =
      ⋂ n, {z : X × (ℕ → T) | z.2 n = r n} ∪
        ({z | z.1 = d n} ∩ ⋂ m, ⋂ (_ : m ≠ n), {z | z.2 m = r m}) := by
    ext z
    simp only [Good, mem_ofPred_eq, mem_iInter, mem_union, mem_inter_iff]
    exact forall_congr' fun n ↦ or_iff_not_imp_left.symm
  rw [he]
  refine isClosed_iInter fun n ↦ IsClosed.union ?_ (IsClosed.inter ?_ ?_)
  · exact isClosed_singleton.preimage ((continuous_apply n).comp continuous_snd)
  · exact isClosed_singleton.preimage continuous_fst
  · exact isClosed_iInter fun m ↦ isClosed_iInter fun _ ↦
      isClosed_singleton.preimage ((continuous_apply m).comp continuous_snd)

/-- The core is a closed copy of the original space. -/
theorem isClosedEmbedding_core [T1Space T] : IsClosedEmbedding (core d r) := by
  have hi : LeftInverse (fun z : Space d r ↦ z.val.1) (core d r) := fun _ ↦ rfl
  refine ⟨hi.isEmbedding continuous_subtypeVal.fst (continuous_core d r), ?_⟩
  have he : range (core d r) = {z : Space d r | z.val.2 = r} := by
    ext z
    exact ⟨by rintro ⟨x, rfl⟩; rfl, fun h ↦ ⟨_, (eq_core (congrFun h)).symm⟩⟩
  rw [he]
  exact isClosed_singleton.preimage continuous_subtypeVal.snd

/-- Each attached copy is a closed copy of the factor. -/
theorem isClosedEmbedding_leaf [T1Space X] [T1Space T] (n : ℕ) :
    IsClosedEmbedding (leaf d r n) := by
  have hi : LeftInverse (fun z : Space d r ↦ z.val.2 n) (leaf d r n) := leaf_self d r n
  refine ⟨hi.isEmbedding ((continuous_apply n).comp continuous_subtypeVal.snd)
    (continuous_leaf d r n), ?_⟩
  have he : range (leaf d r n) = {z : Space d r | z.val.1 = d n} ∩
      ⋂ m, ⋂ (_ : m ≠ n), {z | z.val.2 m = r m} := by
    ext z
    simp only [mem_inter_iff, mem_iInter, mem_ofPred_eq]
    constructor
    · rintro ⟨t, rfl⟩
      exact ⟨rfl, fun m hm ↦ leaf_other d r hm t⟩
    · rintro ⟨hx, hy⟩
      refine ⟨z.val.2 n, Subtype.ext (Prod.ext hx.symm (funext fun m ↦ ?_))⟩
      by_cases hm : m = n
      · subst m
        exact leaf_self ..
      · exact (leaf_other d r hm _).trans (hy m hm).symm
  rw [he]
  exact (isClosed_singleton.preimage continuous_subtypeVal.fst).inter
    (isClosed_iInter fun m ↦ isClosed_iInter fun _ ↦
      isClosed_singleton.preimage ((continuous_apply m).comp continuous_subtypeVal.snd))

/-- If the attached factor has the fixed-point property, attaching the copies
preserves and reflects the fixed-point property. -/
theorem fixedPointProperty_iff [FixedPointProperty T] :
    FixedPointProperty (Space d r) ↔ FixedPointProperty X := by
  constructor
  · intro h
    refine ⟨fun f hf ↦ ?_⟩
    obtain ⟨z, hz⟩ := h.out (fun z ↦ core d r (f z.val.1))
      ((continuous_core d r).comp (hf.comp continuous_subtypeVal.fst))
    exact ⟨z.val.1, congrArg (fun y : Space d r ↦ y.val.1) hz⟩
  · intro h
    refine ⟨fun f hf ↦ ?_⟩
    obtain ⟨x, hx⟩ := h.out (fun x ↦ (f (core d r x)).val.1)
      (hf.comp (continuous_core d r)).subtypeVal.fst
    by_cases hroot : ∀ n, (f (core d r x)).val.2 n = r n
    · exact ⟨core d r x, (eq_core hroot).trans (congrArg (core d r) hx)⟩
    obtain ⟨n, hn⟩ := not_forall.mp hroot
    have hdx : d n = x := ((f (core d r x)).property n hn).1.symm.trans hx
    obtain ⟨t, ht⟩ := FixedPointProperty.out (fun t ↦ (f (leaf d r n t)).val.2 n)
      ((continuous_apply n).comp (hf.comp (continuous_leaf d r n)).subtypeVal.snd)
    have hne : t ≠ r n := by
      rintro rfl
      exact hn (by simpa only [leaf_root, hdx] using ht)
    exact ⟨leaf d r n t, (eq_leaf (fun he ↦ hne (ht.symm.trans he))).trans
      (congrArg (leaf d r n) ht)⟩

end TopologyByExample.ArclessAttachment
