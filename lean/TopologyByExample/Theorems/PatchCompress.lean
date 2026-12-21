/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PatchCone
import Mathlib.Topology.UrysohnsLemma
import all TopologyByExample.Theorems.AnchorHigher

/-!
# Pushing maps into the base of the cone

Separate the inverse images of the base and apex by a continuous real function.
Contract the map into the bridge on a closed band of intermediate levels.
This enables a replacement that avoids the apex and agrees with the original
on a neighbourhood of the inverse image of the base. A common specialisation
supplies the required relative homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.PatchCone

variable {M Y : Type} [TopologicalSpace M] [TopologicalSpace Y]

private theorem paste_band (u : C(M, ℝ)) (p : C(M, Y)) (e : Y)
    (k : C(↥(u ⁻¹' Icc 1 2), Y))
    (hl : ∀ z, u z.val = 1 → k z = p z.val) (hr : ∀ z, u z.val = 2 → k z = e) :
    ∃ q : C(M, Y), (∀ x, u x ≤ 1 → q x = p x) ∧
      (∀ x, 2 ≤ u x → q x = e) ∧ ∀ z, q z.val = k z := by
  classical
  let L := u ⁻¹' Iic 1
  let R := u ⁻¹' Ici 2
  let B := u ⁻¹' Icc 1 2
  let g := fun x ↦ if h : x ∈ B then k ⟨x, h⟩ else if u x ≤ 1 then p x else e
  have gl (x : M) (hx : u x ≤ 1) : g x = p x := by
    unfold g
    split
    · rename_i h
      exact hl _ (hx.antisymm h.1)
    · rfl
  have gr (x : M) (hx : 2 ≤ u x) : g x = e := by
    unfold g
    split
    · rename_i h
      exact hr _ (h.2.antisymm hx)
    · exact ite_eq_right (by linarith)
  have gb (z : B) : g z.val = k z := by simp [g, z.property]
  refine ⟨⟨g, ?_⟩, gl, gr, gb⟩
  have hL : IsClosed L := isClosed_Iic.preimage u.continuous
  have hR : IsClosed R := isClosed_Ici.preimage u.continuous
  have hB : IsClosed B := isClosed_Icc.preimage u.continuous
  have hcov : L ∪ R ∪ B = univ := eq_univ_of_forall fun x ↦ by
    by_cases h : u x ≤ 1
    · exact Or.inl (Or.inl h)
    by_cases h' : 2 ≤ u x
    · exact Or.inl (Or.inr h')
    exact Or.inr ⟨le_of_not_ge h, le_of_not_ge h'⟩
  rw [← continuousOn_univ, ← hcov]
  refine ((p.continuous.continuousOn.congr (s := L) gl).union_of_isClosed
    (continuousOn_const.congr (show EqOn g (fun _ ↦ e) R from gr)) hL hR).union_of_isClosed
      ?_ (hL.union hR) hB
  rw [continuousOn_iff_continuous_domRestrict, show B.domRestrict g = k from funext gb]
  exact k.continuous

variable {E : Type} [TopologicalSpace E]

private theorem replace_upper {i : E → Y} (hi : IsEmbedding i) (u : C(M, ℝ)) (p : C(M, Y))
    (hb : ∀ z : ↥(u ⁻¹' Icc 1 2), p z.val ∈ range i)
    (h : ∀ g : C(↥(u ⁻¹' Icc 1 2), E), g.Nullhomotopic) :
    ∃ q : C(M, Y), (∀ x, u x ≤ 1 → q x = p x) ∧ ∀ x, 1 ≤ u x → q x ∈ range i := by
  let B := u ⁻¹' Icc 1 2
  choose g hg using hb
  have cg : Continuous g := hi.continuous_iff.mpr (by
    rw [show i ∘ g = p ∘ Subtype.val from funext hg]
    exact p.continuous.comp continuous_subtypeVal)
  obtain ⟨e, ⟨H⟩⟩ := h ⟨g, cg⟩
  let t : B → I := fun z ↦ ⟨u z.val - 1, sub_nonneg.mpr z.property.1,
    sub_le_iff_le_add.mpr (by linarith [show u z.val ≤ 2 from z.property.2])⟩
  have ct : Continuous t :=
    ((u.continuous.comp continuous_subtypeVal).sub continuous_const).subtype_mk _
  let k : C(B, Y) := ⟨fun z ↦ i (H (t z, z)),
    hi.continuous.comp (H.continuous.comp (ct.prodMk continuous_id))⟩
  have hl (z : B) (hz : u z.val = 1) : k z = p z.val := by
    have ht : t z = 0 := Subtype.ext (by simp [t, hz])
    change i (H (t z, z)) = p z.val
    rw [ht, H.apply_zero]
    exact hg z
  have hr (z : B) (hz : u z.val = 2) : k z = i e := by
    have ht : t z = 1 := Subtype.ext (by norm_num [t, hz])
    change i (H (t z, z)) = i e
    rw [ht, H.apply_one]
    rfl
  obtain ⟨q, hq, hqe, hqk⟩ := paste_band u p (i e) k hl hr
  refine ⟨q, hq, fun x hx ↦ ?_⟩
  rcases le_total 2 (u x) with h' | h'
  · exact ⟨e, (hqe x h').symm⟩
  exact ⟨_, (hqk ⟨x, hx, h'⟩).symm⟩

private theorem rel_of_spec {p q : C(M, Y)} {S : Set M} (hs : IsClosed S)
    (h : ∀ x, p x ⤳ q x) (he : EqOn p q S) : p.HomotopicRel q S :=
  Anchor.lift_rel hs (u := p) (v := p) (fun _ ↦ specializes_refl _) h he (.refl p)

private theorem through_apex {p q : C(M, Y)} {S T : Set M} (hs : IsClosed S)
    (hT : IsClosed T) (a : Y) (hp : ∀ x ∈ T, p x ⤳ a) (hq : ∀ x ∈ T, q x ⤳ a)
    (he : EqOn p q Tᶜ) (hS : S ⊆ Tᶜ) : p.HomotopicRel q S := by
  classical
  let w : C(M, Y) := ⟨T.piecewise (fun _ ↦ a) p,
    Anchor.continuous_splice hT continuous_const p.continuous hp⟩
  have hw (x : M) (hx : x ∈ T) : w x = a := piecewise_eq_of_mem T (fun _ ↦ a) p hx
  have hw' (x : M) (hx : x ∉ T) : w x = p x := piecewise_eq_of_notMem T (fun _ ↦ a) p hx
  have hwp : EqOn w p S := fun x hx ↦ hw' x (hS hx)
  refine (rel_of_spec hs ?_ hwp.symm).trans
    (rel_of_spec hs ?_ (hwp.trans (he.mono hS)).symm).symm
  · intro x
    by_cases hx : x ∈ T
    · rw [hw x hx]
      exact hp x hx
    rw [hw' x hx]
  · intro x
    by_cases hx : x ∈ T
    · rw [hw x hx]
      exact hq x hx
    rw [hw' x hx, he hx]

variable {X : Type} [TopologicalSpace X] (f : C(E, X))

private theorem outside_base {a : Space f} (h : a ∉ range (base f)) :
    a = apex f ∨ a ∈ range (bridge f) := by
  rcases a with _ | (x | e)
  · exact Or.inl rfl
  · exact (h ⟨x, rfl⟩).elim
  · exact Or.inr ⟨e, rfl⟩

private theorem base_eq (z : side f) (hz : z.val ∈ range (base f)) :
    z.val = base f (proj f z) := by
  rcases z with ⟨z, h⟩
  obtain ⟨x, rfl⟩ : z ∈ range (base f) := hz
  rfl

/-- If all maps from metrizable spaces into the bridge are nullhomotopic,
then maps into the cone compress into the base relative to any closed subset
already mapped into the base. -/
theorem compress (h : ∀ {M : Type} [TopologicalSpace M] [MetrizableSpace M]
    (p : C(M, E)), p.Nullhomotopic) : Compress f := by
  intro M _ _ p S hs hm
  have hA : IsClosed ({apex f} : Set (Space f)) := isOpen_compl_iff.mp (open_side f)
  have hd : Disjoint (p ⁻¹' range (base f)) (p ⁻¹' {apex f}) := by
    rw [disjoint_left]
    rintro x ⟨z, hz⟩ (he : p x = apex f)
    cases hz.trans he
  obtain ⟨v, hv0, hv1, _⟩ := exists_continuous_zero_one_of_isClosed
    ((closed_base f).preimage p.continuous) (hA.preimage p.continuous) hd
  let u : C(M, ℝ) := ⟨fun x ↦ 3 * v x, continuous_const.mul v.continuous⟩
  have h0 {x : M} (hx : p x ∈ range (base f)) : u x = 0 := by
    change 3 * v x = 0
    rw [show v x = 0 from hv0 hx, mul_zero]
  have h3 {x : M} (hx : p x = apex f) : u x = 3 := by
    change 3 * v x = 3
    rw [show v x = 1 from hv1 hx, mul_one]
  have hu {x : M} (hx : 1 ≤ u x) : p x ∉ range (base f) := by
    intro hz
    linarith [h0 hz]
  have hb (z : ↥(u ⁻¹' Icc 1 2)) : p z.val ∈ range (bridge f) := by
    refine (outside_base f (hu z.property.1)).resolve_left fun ha ↦ ?_
    linarith [h3 ha, show u z.val ≤ 2 from z.property.2]
  obtain ⟨q, hql, hqr⟩ := replace_upper (bridge_embedding f).isEmbedding u p hb h
  let T := u ⁻¹' Ici 1
  have hT : IsClosed T := isClosed_Ici.preimage u.continuous
  have hS : S ⊆ Tᶜ := fun _ hx ht ↦ hu ht (hm hx)
  have he : EqOn p q Tᶜ := fun x hx ↦ (hql x (le_of_not_ge hx)).symm
  have hpq : p.HomotopicRel q S := by
    refine through_apex hs hT (apex f) ?_ ?_ he hS
    · intro x hx
      rcases outside_base f (hu hx) with hh | ⟨e, hh⟩
      · rw [hh]
      rw [← hh]
      exact bridge_apex f e
    · intro x hx
      obtain ⟨e, hh⟩ := hqr x hx
      rw [← hh]
      exact bridge_apex f e
  have hqside (x : M) : q x ∈ side f := by
    by_cases hx : x ∈ T
    · obtain ⟨e, hh⟩ := hqr x hx
      rw [← hh]
      change bridge f e ≠ apex f
      intro ha
      cases ha
    rw [← he hx]
    change p x ≠ apex f
    intro ha
    exact hx (show 1 ≤ u x by linarith [h3 ha])
  let l : C(M, ↥(side f)) := ⟨fun x ↦ ⟨q x, hqside x⟩, q.continuous.subtype_mk _⟩
  refine ⟨(proj f).comp l, hpq.trans (rel_of_spec hs (fun x ↦ proj_specializes f (l x)) ?_)⟩
  intro x hx
  apply base_eq f (l x)
  change q x ∈ range (base f)
  rw [← he (hS hx)]
  exact hm hx

end TopologyByExample.PatchCone
