/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ConeDihedral.Space
public import Mathlib.Topology.Irreducible

/-!
# Rigidity of the cone-dihedral space

Every autohomeomorphism of the cone-dihedral space is a left translation.

The infinite irreducible proper closed sets are exactly the translates `y · A m` of the levels
of the gadget (`ConeDihedral.isIrred_iff`). One inclusion: `A m` is irreducible because each
trace of a subbasic set on `A 0` is finite or a level up to a finite set, and the blocks are
infinite. The other: such a set lies in a gadget (it cannot lie in a piece, whose traces are Hausdorff); off one
coset the representation of its points in the gadget is unique, and separating two values of the
apex coordinate by disjoint open sets of the cone topology splits the gadget; so the set lies in
a translate `y · A 0`, and then equals some `y · A j`. These sets form disjoint ω-chains under
inclusion, so a homeomorphism `φ` maps `y · A m` to `φ y · A m`, hence each block `y · B m` to
`φ y · B m`. The colours `a`, `s`, `t` are recognised by the blocks containing them and their
inverses, so `φ` commutes with right translation by generators, and `φ` is left translation by
`φ 1`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ConeDihedral

open TopologyByExample.ConeIntegers

/-! ### Translates of the levels -/

/-- The translate `y · A m`. -/
def xA (y : Pt) (m : ℕ) : Set Pt := {z | y⁻¹ * z ∈ A m}

theorem xA_eq_gadget (y : Pt) (m : ℕ) : xA y m = gadget {y.z} y.d m := by
  ext x
  constructor
  · intro hx
    refine ⟨y⁻¹ * x, hx, ?_, ?_⟩
    · change x.z - (-y.z + x.z) ∈ ({y.z} : Set ℤ)
      simp
    · change x.d = y.d * (y.d⁻¹ * x.d)
      rw [mul_inv_cancel_left]
  · rintro ⟨a, ha, hz, hd⟩
    have hz' : x.z - a.z = y.z := hz
    have e : y⁻¹ * x = a := by
      ext
      · change -y.z + x.z = a.z
        omega
      · change y.d⁻¹ * x.d = a.d
        rw [hd, inv_mul_cancel_left]
    change y⁻¹ * x ∈ A m
    rw [e]
    exact ha

theorem isClosed_xA (y : Pt) (m : ℕ) : IsClosed (xA y m) := by
  rw [xA_eq_gadget]
  exact (isSub_gadget (isConeCompact_singleton _) _ _).isClosed

theorem xA_one (m : ℕ) : xA 1 m = A m := by
  ext x
  simp [xA]

theorem isClosed_A (m : ℕ) : IsClosed (A m) := xA_one m ▸ isClosed_xA 1 m

theorem image_A (y : Pt) (m : ℕ) : mulLeftHomeo y '' A m = xA y m := by
  ext x
  simp only [mem_image, mulLeftHomeo_apply, xA, mem_ofPred_eq]
  exact ⟨by rintro ⟨a, ha, rfl⟩; simpa using ha, fun h ↦ ⟨_, h, by simp⟩⟩

theorem mem_xA_self (y : Pt) (m : ℕ) : y ∈ xA y m := by
  simp [xA, one_mem_A]

theorem xA_antitone (y : Pt) : Antitone (xA y) := fun _ _ h _ hx ↦ A_antitone h hx

/-! ### Traces on the gadget -/

/-- The trace of a subbasic set on `A 0` is finite or a level up to a finite set. -/
theorem IsSub.trace_A {S : Set Pt} (hS : IsSub S) :
    ∃ F : Set Pt, F.Finite ∧ (S ∩ A 0 ⊆ F ∨ ∃ k, A k ⊆ S ∧ S ∩ A 0 ⊆ A k ∪ F) := by
  rcases hS with ⟨L, h, -, rfl⟩ | ⟨L, h, k, -, rfl⟩
  · exact ⟨_, finite_fibre h, Or.inl fun x ⟨hx, hx0⟩ ↦ ⟨hx0, hx.2⟩⟩
  by_cases hh : h = 1
  · subst hh
    refine ⟨_, finite_fibre 1, ?_⟩
    by_cases h0 : (0 : ℤ) ∈ L
    · refine Or.inr ⟨k, fun a ha ↦ ⟨a, ha, by simpa using h0, by simp⟩, ?_⟩
      rintro x ⟨⟨a, ha, -, hxd⟩, hx0⟩
      by_cases hd : x.d = 1
      · exact Or.inr ⟨hx0, hd⟩
      · left
        rw [one_mul] at hxd
        rwa [eq_of_d_eq hx0 (A_antitone (Nat.zero_le k) ha) hxd hd]
    · refine Or.inl ?_
      rintro x ⟨⟨a, ha, hxa, hxd⟩, hx0⟩
      refine ⟨hx0, ?_⟩
      by_contra hd
      rw [one_mul] at hxd
      rw [eq_of_d_eq hx0 (A_antitone (Nat.zero_le k) ha) hxd hd, sub_self] at hxa
      exact h0 hxa
  · refine ⟨_, finite_shift hh, Or.inl ?_⟩
    rintro x ⟨⟨a, ha, -, hxd⟩, hx0⟩
    exact ⟨hx0, a, A_antitone (Nat.zero_le k) ha, hxd⟩

/-- If a level is covered by finitely many subbasic sets, one of them contains it. -/
theorem exists_A_subset {m : ℕ} {I : Finset (Set Pt)} (hI : ∀ S ∈ I, IsSub S)
    (hA : A m ⊆ ⋃₀ (I : Set (Set Pt))) : ∃ S ∈ I, A m ⊆ S := by
  classical
  have h := fun S (hS : S ∈ I) ↦ (hI S hS).trace_A
  choose F hF hFS using h
  let G : Set Pt := ⋃ S ∈ I.attach, F S.val S.property
  have hG : G.Finite := (Finset.finite_toSet _).biUnion fun S _ ↦ hF _ _
  obtain ⟨z, hzB, hzG⟩ := ((infinite_B m).sdiff hG).nonempty
  have hzA : z ∈ A m := (mem_A_of_mem_B hzB).2 le_rfl
  obtain ⟨S, hS, hzS⟩ := hA hzA
  have hz0 : z ∈ A 0 := A_antitone (Nat.zero_le m) hzA
  have hzF : z ∉ F S hS := fun h ↦ hzG (mem_iUnion₂.2 ⟨⟨S, hS⟩, Finset.mem_attach _ _, h⟩)
  rcases hFS S hS with h1 | ⟨k, hkS, h2⟩
  · exact absurd (h1 ⟨hzS, hz0⟩) hzF
  · rcases h2 ⟨hzS, hz0⟩ with hzk | hzF'
    · exact ⟨S, hS, (A_antitone ((mem_A_of_mem_B hzB).1 hzk)).trans hkS⟩
    · exact absurd hzF' hzF

theorem isIrreducible_A (m : ℕ) : IsIrreducible (A m) := by
  classical
  refine ⟨⟨1, one_mem_A m⟩, isPreirreducible_iff_isClosed_union_isClosed.2 ?_⟩
  intro z₁ z₂ hz₁ hz₂ hA
  by_contra hne
  push Not at hne
  obtain ⟨⟨p₁, hp₁A, hp₁⟩, ⟨p₂, hp₂A, hp₂⟩⟩ :=
    (⟨not_subset.1 hne.1, not_subset.1 hne.2⟩ : (∃ p ∈ A m, p ∉ z₁) ∧ ∃ p ∈ A m, p ∉ z₂)
  obtain ⟨I₁, hI₁, hzI₁, hpI₁⟩ := exists_finset_isSub hz₁ hp₁
  obtain ⟨I₂, hI₂, hzI₂, hpI₂⟩ := exists_finset_isSub hz₂ hp₂
  obtain ⟨S, hS, hAS⟩ := exists_A_subset (I := I₁ ∪ I₂)
    (fun S hS ↦ (Finset.mem_union.1 hS).elim (hI₁ S) (hI₂ S)) fun x hx ↦ by
      rcases hA hx with h | h
      · obtain ⟨S, hS, hxS⟩ := hzI₁ h
        exact ⟨S, Finset.mem_union_left _ hS, hxS⟩
      · obtain ⟨S, hS, hxS⟩ := hzI₂ h
        exact ⟨S, Finset.mem_union_right _ hS, hxS⟩
  rcases Finset.mem_union.1 hS with hS | hS
  · exact hpI₁ ⟨S, hS, hAS hp₁A⟩
  · exact hpI₂ ⟨S, hS, hAS hp₂A⟩

theorem isIrreducible_xA (y : Pt) (m : ℕ) : IsIrreducible (xA y m) := by
  rw [← image_A]
  exact (isIrreducible_A m).image _ (mulLeftHomeo y).continuous.continuousOn

theorem infinite_xA (y : Pt) (m : ℕ) : (xA y m).Infinite := by
  rw [← image_A]
  exact ((infinite_B m).mono fun x hx ↦ (mem_A_of_mem_B hx).2 le_rfl).image
    (mulLeftHomeo y).injective.injOn

theorem xA_ne_univ (y : Pt) (m : ℕ) : xA y m ≠ univ := by
  intro h
  have hmem : y * ⟨5, 1⟩ ∈ xA y m := h ▸ mem_univ _
  have h0 : (⟨5, 1⟩ : Pt) ∈ A 0 := A_antitone (Nat.zero_le m) (by simpa [xA] using hmem)
  rcases fibre_one_subset ⟨h0, rfl⟩ with h | h | h
  · simpa [one_eq_mk] using congrArg Pt.z h
  · simpa [ct] using congrArg Pt.z h
  · simpa [ctInv] using congrArg Pt.z h

/-! ### Chains -/

/-- Inclusions between translates of levels: `x · A m ⊆ y · A n` only if `x = y` and `n ≤ m`. -/
theorem eq_and_le_of_xA_subset {x y : Pt} {m n : ℕ} (h : xA x m ⊆ xA y n) : x = y ∧ n ≤ m := by
  have hmem : ∀ w ∈ B m, y⁻¹ * x * w ∈ A n := fun w hw ↦ by
    have := h (show x * w ∈ xA x m by simpa [xA] using (mem_A_of_mem_B hw).2 le_rfl)
    simpa [xA, mul_assoc] using this
  have hδ : (y⁻¹ * x).d = 1 := by
    by_contra hδ
    refine infinite_B m (((finite_shift hδ).preimage
      (mul_right_injective (y⁻¹ * x)).injOn).subset fun w hw ↦ ?_)
    exact ⟨A_antitone (Nat.zero_le n) (hmem w hw), w,
      A_antitone (Nat.zero_le m) ((mem_A_of_mem_B hw).2 le_rfl), by simp⟩
  obtain ⟨w, hwB, hwd⟩ := (infinite_B_d_ne_one m).nonempty
  have hw0 : w ∈ A 0 := A_antitone (Nat.zero_le m) ((mem_A_of_mem_B hwB).2 le_rfl)
  have ha := hmem w hwB
  have hd : (y⁻¹ * x * w).d = w.d := by rw [Pt.mul_d, hδ, one_mul]
  have hz := z_eq_zero (A_antitone (Nat.zero_le n) ha) (hd ▸ hwd)
  have hwz := z_eq_zero hw0 hwd
  have hyx : y⁻¹ * x = 1 := by
    ext
    · simp only [Pt.mul_z] at hz
      simpa [hwz] using hz
    · exact hδ
  have hxy : x = y := by
    rw [← mul_inv_cancel_left y x, hyx, mul_one]
  refine ⟨hxy, ?_⟩
  rw [hyx, one_mul] at ha
  exact (mem_A_of_mem_B hwB).1 ha

theorem xA_inj {x y : Pt} {m n : ℕ} (h : xA x m = xA y n) : x = y ∧ m = n := by
  obtain ⟨hxy, h1⟩ := eq_and_le_of_xA_subset h.subset
  obtain ⟨-, h2⟩ := eq_and_le_of_xA_subset h.symm.subset
  exact ⟨hxy, le_antisymm h2 h1⟩

/-! ### Classification of infinite irreducible proper closed sets -/

/-- An infinite irreducible set is not contained in a piece. -/
theorem not_subset_piece {C : Set Pt} (hirr : IsIrreducible C) (hinf : C.Infinite) {L : Set ℤ}
    (hL : IsConeCompact L) (h : DihedralGroup 0) : ¬C ⊆ piece L h := by
  intro hC
  obtain ⟨c₁, hc₁, c₂, hc₂, hne⟩ := hinf.nontrivial
  have hz : c₁.z ≠ c₂.z := fun e ↦ hne (Pt.ext e ((hC hc₁).2.trans (hC hc₂).2.symm))
  obtain ⟨U, V, hU, hV, hc₁U, hc₂V, hUV⟩ := exists_open_separation hz
  have hcov : C ⊆ piece (L \ U) h ∪ piece (L \ V) h := fun x hx ↦ by
    obtain ⟨hxL, hxd⟩ := hC hx
    by_cases hxU : x.z ∈ U
    · exact Or.inr ⟨⟨hxL, Set.disjoint_left.1 hUV hxU⟩, hxd⟩
    · exact Or.inl ⟨⟨hxL, hxU⟩, hxd⟩
  rcases isPreirreducible_iff_isClosed_union_isClosed.1 hirr.2 _ _
    (isSub_piece (hL.diff hU) h).isClosed (isSub_piece (hL.diff hV) h).isClosed hcov with h1 | h1
  · exact (h1 hc₁).1.2 hc₁U
  · exact (h1 hc₂).1.2 hc₂V

/-- An infinite irreducible set inside a gadget lies in a translate `y · A 0`. -/
theorem exists_subset_xA_zero {C : Set Pt} (hirr : IsIrreducible C) (hinf : C.Infinite)
    {L : Set ℤ} (hL : IsConeCompact L) (h : DihedralGroup 0) (k : ℕ) (hC : C ⊆ gadget L h k) :
    ∃ y, C ⊆ xA y 0 := by
  have hT := (isSub_gadget hL h k).small_trace h
  -- a point off the coset `h`
  have hex : ∃ c ∈ C, c.d ≠ h := by
    by_contra hne
    push Not at hne
    exact not_subset_piece hirr hinf hT h fun x hx ↦
      inter_coset_subset_piece _ h ⟨hC hx, hne x hx⟩
  obtain ⟨c₀, hc₀, hc₀d⟩ := hex
  obtain ⟨a₀, ha₀, hla₀, hda₀⟩ := hC hc₀
  have uniq : ∀ {c : Pt} {a a' : Pt}, c.d ≠ h → a ∈ A k → a' ∈ A k → c.d = h * a.d →
      c.d = h * a'.d → a = a' := fun hcd ha ha' hd hd' ↦
    eq_of_d_eq (A_antitone (Nat.zero_le k) ha) (A_antitone (Nat.zero_le k) ha')
      (mul_left_cancel (hd.symm.trans hd')) fun e ↦ hcd (by rw [hd, e, mul_one])
  let l := c₀.z - a₀.z
  have hcov : C ⊆ gadget {l} h k ∪ piece (trace (gadget L h k) h) h := by
    intro c hc
    by_cases hcd : c.d = h
    · exact Or.inr (inter_coset_subset_piece _ h ⟨hC hc, hcd⟩)
    left
    obtain ⟨a, ha, hla, hda⟩ := hC hc
    refine ⟨a, ha, ?_, hda⟩
    by_contra hne
    obtain ⟨U, V, hU, hV, hlU, hlV, hUV⟩ := exists_open_separation (Ne.symm hne)
    have hsplit : C ⊆ gadget (L \ U) h k ∪ gadget (L \ V) h k := fun x hx ↦ by
      obtain ⟨b, hb, hlb, hdb⟩ := hC hx
      by_cases hU' : x.z - b.z ∈ U
      · exact Or.inr ⟨b, hb, ⟨hlb, Set.disjoint_left.1 hUV hU'⟩, hdb⟩
      · exact Or.inl ⟨b, hb, ⟨hlb, hU'⟩, hdb⟩
    rcases isPreirreducible_iff_isClosed_union_isClosed.1 hirr.2 _ _
      (isSub_gadget (hL.diff hU) h k).isClosed (isSub_gadget (hL.diff hV) h k).isClosed hsplit
      with h1 | h1
    · obtain ⟨b, hb, hlb, hdb⟩ := h1 hc₀
      rw [uniq hc₀d hb ha₀ hdb hda₀] at hlb
      exact hlb.2 hlU
    · obtain ⟨b, hb, hlb, hdb⟩ := h1 hc
      rw [uniq hcd hb ha hdb hda] at hlb
      exact hlb.2 hlV
  rcases isPreirreducible_iff_isClosed_union_isClosed.1 hirr.2 _ _
    (isSub_gadget (isConeCompact_singleton l) h k).isClosed
      (isSub_piece hT h).isClosed hcov with h1 | h1
  · refine ⟨⟨l, h⟩, fun x hx ↦ ?_⟩
    rw [xA_eq_gadget]
    exact gadget_mono subset_rfl h (Nat.zero_le k) (h1 hx)
  · exact absurd h1 (not_subset_piece hirr hinf hT h)

/-- An infinite irreducible closed subset of `A 0` is a level `A j`. -/
theorem eq_A_of_subset {C : Set Pt} (hC : IsClosed C) (hirr : IsIrreducible C)
    (hinf : C.Infinite) (h0 : C ⊆ A 0) : ∃ j, C = A j := by
  classical
  have hex : ∃ j, ¬C ⊆ A (j + 1) := by
    obtain ⟨c, hc, hc1⟩ := (hinf.sdiff (Set.finite_singleton (1 : Pt))).nonempty
    rcases h0 hc with h | ⟨j, -, hj⟩
    · exact absurd h hc1
    · exact ⟨j, fun hsub ↦ by have := (mem_A_of_mem_B hj).1 (hsub hc); omega⟩
  let j := Nat.find hex
  have hCj : C ⊆ A j := by
    rcases Nat.eq_zero_or_pos j with hj | hj
    · rw [hj]
      exact h0
    · obtain ⟨i, hi⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
      have := Nat.find_min hex (show i < j by omega)
      push Not at this
      rwa [hi]
  refine ⟨j, hCj.antisymm fun z hz ↦ ?_⟩
  by_contra hzC
  obtain ⟨S, hS, hCS, hzS⟩ := exists_isSub_of_isIrreducible hC hirr hzC
  obtain ⟨F, hF, hFS⟩ := hS.trace_A
  rcases hFS with h1 | ⟨k, hkS, h2⟩
  · exact hinf (hF.subset fun x hx ↦ h1 ⟨hCS hx, h0 hx⟩)
  · have hcov : C ⊆ A k ∪ F := fun x hx ↦ h2 ⟨hCS hx, h0 hx⟩
    rcases isPreirreducible_iff_isClosed_union_isClosed.1 hirr.2 _ _ (isClosed_A k) hF.isClosed hcov
      with h3 | h3
    · have hkj : k ≤ j := by
        by_contra hkj
        exact Nat.find_spec hex (h3.trans (A_antitone (by omega)))
      exact hzS (hkS (A_antitone hkj hz))
    · exact hinf (hF.subset h3)

/-- The infinite irreducible proper closed sets. -/
def IsIrred (C : Set Pt) : Prop := IsClosed C ∧ IsIrreducible C ∧ C.Infinite ∧ C ≠ univ

/-- The infinite irreducible proper closed sets are exactly the translates of the levels. -/
theorem isIrred_iff {C : Set Pt} : IsIrred C ↔ ∃ y m, C = xA y m := by
  constructor
  · rintro ⟨hC, hirr, hinf, hne⟩
    obtain ⟨p, hp⟩ : ∃ p, p ∉ C := by
      by_contra h
      push Not at h
      exact hne (eq_univ_of_forall h)
    obtain ⟨S, hS, hCS, -⟩ := exists_isSub_of_isIrreducible hC hirr hp
    rcases hS with ⟨L, h, hL, rfl⟩ | ⟨L, h, k, hL, rfl⟩
    · exact absurd hCS (not_subset_piece hirr hinf hL h)
    obtain ⟨y, hy⟩ := exists_subset_xA_zero hirr hinf hL h k hCS
    -- translate back to `A 0`
    let e := mulLeftHomeo y⁻¹
    have he0 : e '' C ⊆ A 0 := by
      rintro _ ⟨x, hx, rfl⟩
      simpa [e, xA] using hy hx
    obtain ⟨j, hj⟩ := eq_A_of_subset (e.isClosed_image.2 hC)
      (hirr.image _ e.continuous.continuousOn) (hinf.image e.injective.injOn) he0
    refine ⟨y, j, ?_⟩
    have : C = mulLeftHomeo y '' (e '' C) := by
      rw [image_image]
      simp only [e, mulLeftHomeo_apply, mul_inv_cancel_left, image_id']
    rw [this, hj, image_A]
  · rintro ⟨y, m, rfl⟩
    exact ⟨isClosed_xA y m, isIrreducible_xA y m, infinite_xA y m, xA_ne_univ y m⟩

theorem IsIrred.image {C : Set Pt} (hC : IsIrred C) (φ : Pt ≃ₜ Pt) : IsIrred (φ '' C) := by
  obtain ⟨h1, h2, h3, h4⟩ := hC
  refine ⟨φ.isClosed_image.2 h1, h2.image _ φ.continuous.continuousOn,
    h3.image φ.injective.injOn, fun h ↦ h4 (eq_univ_of_forall fun p ↦
      φ.injective.mem_set_image.1 (h ▸ mem_univ (φ p)))⟩

/-! ### Homeomorphisms preserve the translates of levels -/

theorem exists_image_xA (φ : Pt ≃ₜ Pt) (y : Pt) (m : ℕ) : ∃ y' n, φ '' xA y m = xA y' n :=
  isIrred_iff.1 ((isIrred_iff.2 ⟨y, m, rfl⟩).image φ)

/-- A homeomorphism does not lower the level of a translate of a level. -/
theorem exists_image_xA_le (φ : Pt ≃ₜ Pt) (y : Pt) (m : ℕ) :
    ∃ y' n, φ '' xA y m = xA y' n ∧ m ≤ n := by
  induction m with
  | zero =>
    obtain ⟨y', n, h⟩ := exists_image_xA φ y 0
    exact ⟨y', n, h, Nat.zero_le n⟩
  | succ i ih =>
    obtain ⟨y', n, h, hin⟩ := ih
    obtain ⟨y'', n', h'⟩ := exists_image_xA φ y (i + 1)
    have hsub : xA y'' n' ⊆ xA y' n := by
      rw [← h, ← h']
      exact image_mono (xA_antitone y (Nat.le_succ i))
    obtain ⟨rfl, hnn⟩ := eq_and_le_of_xA_subset hsub
    refine ⟨y'', n', h', ?_⟩
    have hne : n' ≠ n := by
      rintro rfl
      have : xA y i = xA y (i + 1) := (Set.image_injective.2 φ.injective) (h.trans h'.symm)
      have := (xA_inj this).2
      omega
    omega

theorem exists_image_xA_eq (φ : Pt ≃ₜ Pt) (y : Pt) (m : ℕ) : ∃ y', φ '' xA y m = xA y' m := by
  obtain ⟨y', n, h, hmn⟩ := exists_image_xA_le φ y m
  obtain ⟨y'', n', h', hnn'⟩ := exists_image_xA_le φ.symm y' n
  have e : φ.symm '' (φ '' xA y m) = xA y m := by
    rw [image_image]
    simp
  rw [← h, e] at h'
  obtain ⟨-, rfl⟩ := xA_inj h'
  exact ⟨y', by rw [h, show n = m by omega]⟩

theorem image_xA (φ : Pt ≃ₜ Pt) (y : Pt) (m : ℕ) : φ '' xA y m = xA (φ y) m := by
  obtain ⟨y', hy'⟩ := exists_image_xA_eq φ y m
  suffices φ y = y' by rw [hy', this]
  have hk : ∀ k, φ y ∈ xA y' k := by
    intro k
    rcases le_total k m with hkm | hmk
    · exact xA_antitone y' hkm (hy' ▸ mem_image_of_mem φ (mem_xA_self y m))
    · obtain ⟨y'', hy''⟩ := exists_image_xA_eq φ y k
      have hsub : xA y'' k ⊆ xA y' m := by
        rw [← hy', ← hy'']
        exact image_mono (xA_antitone y hmk)
      obtain ⟨rfl, -⟩ := eq_and_le_of_xA_subset hsub
      exact hy'' ▸ mem_image_of_mem φ (mem_xA_self y k)
  have := iInter_A hk
  rw [← mul_inv_cancel_left y' (φ y), this, mul_one]

theorem mem_B_iff (φ : Pt ≃ₜ Pt) (y z : Pt) (m : ℕ) :
    (φ y)⁻¹ * φ z ∈ B m ↔ y⁻¹ * z ∈ B m := by
  have key : ∀ k, (φ y)⁻¹ * φ z ∈ A k ↔ y⁻¹ * z ∈ A k := fun k ↦ by
    change φ z ∈ xA (φ y) k ↔ z ∈ xA y k
    rw [← image_xA, φ.injective.mem_set_image]
  rw [← mem_A_diff, ← mem_A_diff, Set.mem_sdiff, Set.mem_sdiff, key, key]

/-- A homeomorphism commutes with right translation by a colour. -/
theorem map_mul_colour (φ : Pt ≃ₜ Pt) {c : Pt} {i j : ℕ}
    (hc : ∀ u, (u ∈ B i ∧ u⁻¹ ∈ B j) ↔ u = c) (y : Pt) : φ (y * c) = φ y * c := by
  have h := (hc c).2 rfl
  have hu : (φ y)⁻¹ * φ (y * c) ∈ B i ∧ ((φ y)⁻¹ * φ (y * c))⁻¹ ∈ B j := by
    refine ⟨(mem_B_iff φ y (y * c) i).2 (by simpa using h.1), ?_⟩
    rw [mul_inv_rev, inv_inv, mem_B_iff φ (y * c) y j]
    simpa using h.2
  calc φ (y * c) = φ y * ((φ y)⁻¹ * φ (y * c)) := (mul_inv_cancel_left _ _).symm
    _ = φ y * c := by rw [(hc _).1 hu]

/-- The elements `g` with `φ (y * g) = φ y * g` for all `y`. -/
def commutant (φ : Pt ≃ₜ Pt) : Subgroup Pt where
  carrier := {g | ∀ y, φ (y * g) = φ y * g}
  one_mem' y := by simp
  mul_mem' {g h} hg hh y := by rw [← mul_assoc, hh, hg, mul_assoc]
  inv_mem' {g} hg y := by
    have := hg (y * g⁻¹)
    rw [inv_mul_cancel_right] at this
    rw [this, mul_inv_cancel_right]

theorem mem_commutant_zpow_ct (φ : Pt ≃ₜ Pt) (z : ℤ) : (⟨z, rr 0⟩ : Pt) ∈ commutant φ := by
  have hct : ct ∈ commutant φ := map_mul_colour φ (fun _ ↦ colour_t)
  induction z using Int.induction_on with
  | zero => exact (commutant φ).one_mem
  | succ n ih =>
    convert (commutant φ).mul_mem ih hct using 1
    ext <;> simp [ct]
  | pred n ih =>
    convert (commutant φ).mul_mem ih ((commutant φ).inv_mem hct) using 1
    ext <;> simp [ct, sub_eq_add_neg]

theorem mem_commutant_zpow_ca (φ : Pt ≃ₜ Pt) (i : ℤ) : (⟨0, rr i⟩ : Pt) ∈ commutant φ := by
  have hca : ca ∈ commutant φ := map_mul_colour φ (fun _ ↦ colour_a)
  induction i using Int.induction_on with
  | zero => exact (commutant φ).one_mem
  | succ n ih =>
    convert (commutant φ).mul_mem ih hca using 1
    ext <;> simp [ca]
  | pred n ih =>
    convert (commutant φ).mul_mem ih ((commutant φ).inv_mem hca) using 1
    ext <;> simp [ca, sub_eq_add_neg]

theorem commutant_eq_top (φ : Pt ≃ₜ Pt) (g : Pt) : g ∈ commutant φ := by
  have hcs : cs ∈ commutant φ := map_mul_colour φ (fun _ ↦ colour_s)
  rcases dihedral_cases g.d with ⟨i, hi⟩ | ⟨i, hi⟩
  · convert (commutant φ).mul_mem (mem_commutant_zpow_ct φ g.z) (mem_commutant_zpow_ca φ i)
      using 1
    ext <;> simp [hi]
  · convert (commutant φ).mul_mem ((commutant φ).mul_mem (mem_commutant_zpow_ct φ g.z) hcs)
      (mem_commutant_zpow_ca φ i) using 1
    ext <;> simp [hi, cs]

/-- Every autohomeomorphism is a left translation. -/
theorem eq_mulLeftHomeo (φ : Pt ≃ₜ Pt) : φ = mulLeftHomeo (φ 1) := by
  refine Homeomorph.ext fun g ↦ ?_
  have := commutant_eq_top φ g 1
  rw [one_mul] at this
  exact this

end TopologyByExample.ConeDihedral
