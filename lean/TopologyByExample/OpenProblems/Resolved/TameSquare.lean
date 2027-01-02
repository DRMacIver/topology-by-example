/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TamePieces

/-!
# The square of a space with piecewise translations

Let `W` be the coarse space of the previous files. In `W × W` the closed irreducible sets are the
points, the rows, the columns and the whole space. So every homeomorphism maps rows to rows and
columns to columns, or exchanges the two families, and it is a product of two homeomorphisms of
`W`, possibly followed by the exchange of the coordinates. It follows that the homeomorphisms of
`W × W` are periodic and have fixed points. Two points of a row are never mapped to two points
with no common coordinate.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.TamePieces

open TopologyByExample.TamePieces

private abbrev Q := W × W

private def row (b : W) : Set Q := {z | z.2 = b}

private def col (a : W) : Set Q := {z | z.1 = a}

private theorem fst_or_snd {Z : Set Q} (hi : IsPreirreducible Z) {U V : Set W} (hU : IsOpen U)
    (hV : IsOpen V) (hd : ∀ z ∈ Z, z.1 ∈ U → z.2 ∉ V) :
    (∀ z ∈ Z, z.1 ∉ U) ∨ ∀ z ∈ Z, z.2 ∉ V := by
  by_contra h
  push Not at h
  obtain ⟨⟨x, hx, hxU⟩, y, hy, hyV⟩ := h
  obtain ⟨w, hw, hwU, hwV⟩ := hi _ _ (hU.preimage continuous_fst) (hV.preimage continuous_snd)
    ⟨x, hx, hxU⟩ ⟨y, hy, hyV⟩
  exact hd w hw hwU hwV

/-- A closed irreducible set with two points is a row, a column or everything. -/
private theorem classify {Z : Set Q} (hc : IsClosed Z) (hi : IsPreirreducible Z)
    (hn : Z.Nontrivial) : (∃ b, Z = row b) ∨ (∃ a, Z = col a) ∨ Z = univ := by
  have h1 := irreducible_cases isClosed_closure
    (hi.image Prod.fst continuous_fst.continuousOn).closure
  have h2 := irreducible_cases isClosed_closure
    (hi.image Prod.snd continuous_snd.continuousOn).closure
  have hmem : ∀ x : Q, x.1 ∈ closure (Prod.fst '' Z) → x.2 ∈ closure (Prod.snd '' Z) → x ∈ Z := by
    intro x hx1 hx2
    by_contra hx
    obtain ⟨U, V, hU, hV, hxU, hxV, hUV⟩ := isOpen_prod_iff.1 hc.isOpen_compl x.1 x.2 hx
    rcases fst_or_snd hi hU hV fun z hz h h' ↦ hUV ⟨h, h'⟩ hz with h | h
    · obtain ⟨_, hw, z, hz, rfl⟩ := mem_closure_iff.1 hx1 U hU hxU
      exact h z hz hw
    · obtain ⟨_, hw, z, hz, rfl⟩ := mem_closure_iff.1 hx2 V hV hxV
      exact h z hz hw
  have hsub1 : ∀ z ∈ Z, z.1 ∈ closure (Prod.fst '' Z) := fun z hz ↦
    subset_closure (mem_image_of_mem _ hz)
  have hsub2 : ∀ z ∈ Z, z.2 ∈ closure (Prod.snd '' Z) := fun z hz ↦
    subset_closure (mem_image_of_mem _ hz)
  obtain ⟨x, hx, y, hy, hxy⟩ := hn
  rcases h1 with h1 | h1
  · rcases h2 with h2 | h2
    · exact (hxy (Prod.ext (h1 (hsub1 x hx) (hsub1 y hy)) (h2 (hsub2 x hx) (hsub2 y hy)))).elim
    · refine .inr (.inl ⟨x.1, Subset.antisymm (fun z hz ↦ h1 (hsub1 z hz) (hsub1 x hx))
        fun z hz ↦ hmem z ?_ (h2 ▸ mem_univ _)⟩)
      rw [show z.1 = x.1 from hz]
      exact hsub1 x hx
  · rcases h2 with h2 | h2
    · refine .inl ⟨x.2, Subset.antisymm (fun z hz ↦ h2 (hsub2 z hz) (hsub2 x hx))
        fun z hz ↦ hmem z (h1 ▸ mem_univ _) ?_⟩
      rw [show z.2 = x.2 from hz]
      exact hsub2 x hx
    · exact .inr (.inr (eq_univ_of_forall fun z ↦ hmem z (h1 ▸ mem_univ _) (h2 ▸ mem_univ _)))

private theorem row_eq (b : W) : row b = (fun a : W ↦ (a, b)) '' univ := by
  ext ⟨a, c⟩; simp [row, eq_comm]

private theorem col_eq (a : W) : col a = (fun b : W ↦ (a, b)) '' univ := by
  ext ⟨c, b⟩; simp [col, eq_comm]

private theorem isClosed_row (b : W) : IsClosed (row b) :=
  isClosed_singleton.preimage continuous_snd

private theorem isClosed_col (a : W) : IsClosed (col a) :=
  isClosed_singleton.preimage continuous_fst

private theorem irr_row (b : W) : IsPreirreducible (row b) := by
  rw [row_eq]; exact preirreducible.image _ (by fun_prop)

private theorem irr_col (a : W) : IsPreirreducible (col a) := by
  rw [col_eq]; exact preirreducible.image _ (by fun_prop)

/-- The image of a line is a line. -/
private theorem image_line (h : Q ≃ₜ Q) {Z : Set Q} (hc : IsClosed Z) (hi : IsPreirreducible Z)
    (hn : Z.Nontrivial) (hu : Z ≠ univ) : (∃ b, h '' Z = row b) ∨ ∃ a, h '' Z = col a := by
  rcases classify (h.isClosed_image.2 hc) (hi.image h h.continuous.continuousOn)
    (hn.image h.injective) with h1 | h1 | h1
  · exact .inl h1
  · exact .inr h1
  · refine (hu (eq_univ_of_forall fun x ↦ ?_)).elim
    obtain ⟨y, hy, hyx⟩ := (h1 ▸ mem_univ (h x) : h x ∈ h '' Z)
    exact h.injective hyx ▸ hy

private theorem image_row (h : Q ≃ₜ Q) (b : W) :
    (∃ b', h '' row b = row b') ∨ ∃ a, h '' row b = col a := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne W
  refine image_line h (isClosed_row b) (irr_row b)
    ⟨(x, b), rfl, (y, b), rfl, fun h ↦ hxy (congrArg Prod.fst h)⟩ fun hu ↦ ?_
  have h1 : ∀ z : W, z = b := fun z ↦ (hu ▸ mem_univ (z, z) : (z, z) ∈ row b)
  exact hxy ((h1 x).trans (h1 y).symm)

private theorem image_col (h : Q ≃ₜ Q) (a : W) :
    (∃ b, h '' col a = row b) ∨ ∃ a', h '' col a = col a' := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne W
  refine image_line h (isClosed_col a) (irr_col a)
    ⟨(a, x), rfl, (a, y), rfl, fun h ↦ hxy (congrArg Prod.snd h)⟩ fun hu ↦ ?_
  have h1 : ∀ z : W, z = a := fun z ↦ (hu ▸ mem_univ (z, z) : (z, z) ∈ col a)
  exact hxy ((h1 x).trans (h1 y).symm)

/-- If one row is mapped to a row then all lines keep their direction. -/
private theorem preserves (h : Q ≃ₜ Q) (hr : ∃ b b', h '' row b = row b') :
    (∀ z z' : Q, z.2 = z'.2 → (h z).2 = (h z').2) ∧
      ∀ z z' : Q, z.1 = z'.1 → (h z).1 = (h z').1 := by
  obtain ⟨b, b', hb⟩ := hr
  have hbz : ∀ x, (h (x, b)).2 = b' := fun x ↦
    (hb ▸ mem_image_of_mem h (show (x, b) ∈ row b from rfl) : h (x, b) ∈ row b')
  constructor
  · intro z z' hz
    rcases image_row h z.2 with ⟨c, hc⟩ | ⟨a, ha⟩
    · have h1 : h z ∈ row c := hc ▸ mem_image_of_mem h rfl
      have h2 : h z' ∈ row c := hc ▸ mem_image_of_mem h hz.symm
      exact h1.trans h2.symm
    · -- a column meets the image of the row over `b`
      have h1 : ((a, b') : Q) ∈ h '' row z.2 := by rw [ha]; rfl
      have h2 : ((a, b') : Q) ∈ h '' row b := by rw [hb]; rfl
      obtain ⟨u, hu, hu'⟩ := h1
      obtain ⟨v, hv, hv'⟩ := h2
      have huv : u = v := h.injective (hu'.trans hv'.symm)
      have hzb : z.2 = b := by rw [← show u.2 = z.2 from hu, huv]; exact hv
      have h3 : z = (z.1, b) := Prod.ext rfl hzb
      have h4 : z' = (z'.1, b) := Prod.ext rfl (hz.symm.trans hzb)
      rw [h3, h4, hbz, hbz]
  · intro z z' hz
    rcases image_col h z.1 with ⟨c, hc⟩ | ⟨a, ha⟩
    · exfalso
      obtain ⟨x, y, hxy⟩ := exists_pair_ne W
      have hcb : c = b' := by
        have h1 : h (z.1, b) ∈ row c := hc ▸ mem_image_of_mem h rfl
        exact h1.symm.trans (hbz z.1)
      have h2 : h '' col z.1 = h '' row b := by rw [hc, hb, hcb]
      have h3 : ∀ w : W, w = b := fun w ↦ by
        obtain ⟨v, hv, hv'⟩ :=
          (h2 ▸ mem_image_of_mem h (show (z.1, w) ∈ col z.1 from rfl) : h (z.1, w) ∈ h '' row b)
        have h4 : v = (z.1, w) := h.injective hv'
        rw [h4] at hv
        exact hv
      exact hxy ((h3 x).trans (h3 y).symm)
    · have h1 : h z ∈ col a := ha ▸ mem_image_of_mem h rfl
      have h2 : h z' ∈ col a := ha ▸ mem_image_of_mem h hz.symm
      exact h1.trans h2.symm

private theorem preserves_symm (h : Q ≃ₜ Q) (hr : ∃ b b', h '' row b = row b') :
    ∃ b b', h.symm '' row b = row b' := by
  obtain ⟨b, b', hb⟩ := hr
  refine ⟨b', b, ?_⟩
  rw [← hb, ← image_comp]
  simp

private theorem exists_product (h : Q ≃ₜ Q) (hr : ∃ b b', h '' row b = row b') :
    ∃ φ ψ : W ≃ₜ W, ∀ z, h z = (φ z.1, ψ z.2) := by
  obtain ⟨h1, h2⟩ := preserves h hr
  obtain ⟨h3, h4⟩ := preserves h.symm (preserves_symm h hr)
  obtain ⟨o, -, -⟩ := exists_pair_ne W
  let φ : W ≃ₜ W :=
    { toFun := fun a ↦ (h (a, o)).1
      invFun := fun a ↦ (h.symm (a, o)).1
      left_inv := fun a ↦ by
        change (h.symm ((h (a, o)).1, o)).1 = a
        rw [h4 ((h (a, o)).1, o) (h (a, o)) rfl, h.symm_apply_apply]
      right_inv := fun a ↦ by
        change (h ((h.symm (a, o)).1, o)).1 = a
        rw [h2 ((h.symm (a, o)).1, o) (h.symm (a, o)) rfl, h.apply_symm_apply]
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  let ψ : W ≃ₜ W :=
    { toFun := fun a ↦ (h (o, a)).2
      invFun := fun a ↦ (h.symm (o, a)).2
      left_inv := fun a ↦ by
        change (h.symm (o, (h (o, a)).2)).2 = a
        rw [h3 (o, (h (o, a)).2) (h (o, a)) rfl, h.symm_apply_apply]
      right_inv := fun a ↦ by
        change (h (o, (h.symm (o, a)).2)).2 = a
        rw [h1 (o, (h.symm (o, a)).2) (h.symm (o, a)) rfl, h.apply_symm_apply]
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  exact ⟨φ, ψ, fun z ↦ Prod.ext (h2 z (z.1, o) rfl) (h1 z (o, z.2) rfl)⟩

/-- Every homeomorphism of the square is a product or a product followed by the exchange. -/
private theorem cases_homeo (h : Q ≃ₜ Q) :
    (∃ φ ψ : W ≃ₜ W, ∀ z, h z = (φ z.1, ψ z.2)) ∨ ∃ φ ψ : W ≃ₜ W, ∀ z, h z = (ψ z.2, φ z.1) := by
  obtain ⟨o, -, -⟩ := exists_pair_ne W
  rcases image_row h o with ⟨b, hb⟩ | ⟨a, ha⟩
  · exact .inl (exists_product h ⟨o, b, hb⟩)
  · refine .inr ?_
    obtain ⟨φ, ψ, hφ⟩ := exists_product (h.trans (Homeomorph.prodComm W W)) ⟨o, a, by
      have : ⇑(h.trans (Homeomorph.prodComm W W)) = Prod.swap ∘ h := rfl
      rw [this, image_comp, ha]
      ext ⟨x, y⟩
      simp [col, row, eq_comm]⟩
    refine ⟨φ, ψ, fun z ↦ ?_⟩
    have h1 : Prod.swap (h z) = (φ z.1, ψ z.2) := hφ z
    rw [← Prod.swap_swap (h z), h1]
    rfl

private theorem period_product (φ ψ : W ≃ₜ W) :
    ∃ n, 0 < n ∧ (fun z : Q ↦ (φ z.1, ψ z.2))^[n] = id := by
  obtain ⟨m, hm, hφ⟩ := TorsionHomeomorphismGroup.out φ
  obtain ⟨n, hn, hψ⟩ := TorsionHomeomorphismGroup.out ψ
  refine ⟨m * n, Nat.mul_pos hm hn, ?_⟩
  have h1 : (fun z : Q ↦ (φ z.1, ψ z.2)) = Prod.map φ ψ := rfl
  rw [h1, Prod.map_iterate, iterate_mul, hφ, iterate_id, mul_comm, iterate_mul, hψ, iterate_id]
  rfl

private instance : TorsionHomeomorphismGroup Q := by
  refine ⟨fun h ↦ ?_⟩
  rcases cases_homeo h with ⟨φ, ψ, hh⟩ | ⟨φ, ψ, hh⟩
  · rw [show (h : Q → Q) = fun z ↦ (φ z.1, ψ z.2) from funext hh]
    exact period_product φ ψ
  · obtain ⟨n, hn, hn'⟩ := period_product (φ.trans ψ) (ψ.trans φ)
    refine ⟨2 * n, by omega, ?_⟩
    rw [iterate_mul, ← hn']
    congr 1
    funext z
    change h (h z) = _
    rw [hh, hh]
    rfl

private instance : HomeomorphismFixedPointProperty Q := by
  refine ⟨fun h ↦ ?_⟩
  rcases cases_homeo h with ⟨φ, ψ, hh⟩ | ⟨φ, ψ, hh⟩
  · obtain ⟨a, ha⟩ := exists_other φ
    obtain ⟨b, hb⟩ := exists_other ψ
    exact ⟨(a, b), by rw [hh, ha, hb]⟩
  · obtain ⟨a, ha⟩ := exists_other (φ.trans ψ)
    exact ⟨(a, φ a), by rw [hh]; exact Prod.ext ha rfl⟩

private theorem exists_product_map (x y : Q) :
    ∃ h : Q ≃ₜ Q, h x = y := by
  obtain ⟨f, hf⟩ := HomogeneousSpace.out x.1 y.1
  obtain ⟨g, hg⟩ := HomogeneousSpace.out x.2 y.2
  exact ⟨f.prodCongr g, Prod.ext hf hg⟩

private instance : HomogeneousSpace Q := ⟨exists_product_map⟩

private theorem not_countable : ¬ CountableHomeomorphismGroup Q := by
  intro h
  have := h.out
  obtain ⟨o, -, -⟩ := exists_pair_ne W
  have h1 : Surjective fun h : Q ≃ₜ Q ↦ (h (o, o)).1 := fun a ↦ by
    obtain ⟨h, hh⟩ := exists_product_map (o, o) (a, o)
    exact ⟨h, by simp only [hh]⟩
  exact not_countable_iff.2 inferInstance h1.countable

private theorem not_two_Q : ¬ StronglyTwoHomogeneousSpace Q := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne W
  obtain ⟨f, h1, h2⟩ := h.out (a, a) (a, b) (a, a) (b, b)
    (fun h ↦ hab (congrArg Prod.snd h)) (fun h ↦ hab (congrArg Prod.snd h))
  rcases cases_homeo f with ⟨φ, ψ, hh⟩ | ⟨φ, ψ, hh⟩
  · rw [hh] at h1 h2
    exact hab ((congrArg Prod.fst h1).symm.trans (congrArg Prod.fst h2))
  · rw [hh] at h1 h2
    exact hab ((congrArg Prod.snd h1).symm.trans (congrArg Prod.snd h2))

/-- **TBE-OP-11650.** There is a homogeneous T₀ space with uncountably many homeomorphisms, all of
them periodic and with fixed points, that is not doubly transitive. -/
public theorem op11650 : FrontierMined.HomeomorphismObstructionRowMUA11650 :=
  ⟨Q, inferInstance, inferInstance, not_countable, inferInstance, inferInstance, not_two_Q,
    inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.TamePieces
