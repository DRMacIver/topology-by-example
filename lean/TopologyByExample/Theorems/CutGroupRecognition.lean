/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointCharacterisations
public import TopologyByExample.Theorems.LeafBundle025
public import TopologyByExample.Theorems.ExistingCharacterisations
public import TopologyByExample.Theorems.Submetrizable
import all TopologyByExample.Theorems.CutPointCharacterisations

/-!
# Connected topological groups with a cut point

A separation of the punctured group gives the positive cone of a linear
order. The order topology is always coarser and agrees with the given
topology in the locally connected case.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.CutGroups

open Characterisations

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [PreconnectedSpace G]

private structure Sides (U V : Set G) : Prop where
  left : IsOpen U
  right : IsOpen V
  disj : Disjoint U V
  cover : U ∪ V = ({1} : Set G)ᶜ

namespace Sides

variable {U V A B : Set G}

omit [IsTopologicalGroup G] [PreconnectedSpace G] in
private theorem symm (h : Sides U V) : Sides V U :=
  ⟨h.right, h.left, h.disj.symm, (union_comm V U).trans h.cover⟩

omit [IsTopologicalGroup G] [PreconnectedSpace G] in
private theorem ne (h : Sides U V) {x : G} (hx : x ∈ U) : x ≠ 1 :=
  h.cover.subset (Or.inl hx)

omit [IsTopologicalGroup G] in
private theorem side (h : Sides U V) : IsPreconnected (U ∪ {1}) :=
  (isClosed_and_isPreconnected_side h.left h.right h.disj h.cover).2

omit [IsTopologicalGroup G] [PreconnectedSpace G] in
private theorem stays (h : Sides U V) {S : Set G} (hs : IsPreconnected S)
    {x : G} (hx : x ∈ U) (hxs : x ∈ S) (hn : 1 ∉ S) : S ⊆ U :=
  hs.subset_left_of_subset_union h.left h.right h.disj
    (h.cover.symm ▸ (show S ⊆ ({1} : Set G)ᶜ from fun _ hy he ↦ hn (he ▸ hy))) ⟨x, hxs, hx⟩

/-- A translate of a side with its endpoint stays on one side if it misses the identity. -/
private theorem mul_left (h : Sides U V) (k : Sides A B) {x y : G}
    (hx : x ∈ U) (hy : y ∈ A) (hi : x⁻¹ ∉ A) : x * y ∈ U := by
  have hc := k.side.image (x * ·) (continuous_const.mul continuous_id).continuousOn
  refine h.stays hc hx ⟨1, Or.inr rfl, mul_one _⟩ ?_ ⟨y, Or.inl hy, rfl⟩
  rintro ⟨z, hz | hz, he⟩
  · exact hi ((eq_inv_of_mul_eq_one_right he) ▸ hz)
  · simp only [show z = 1 from hz, mul_one] at he
    exact h.ne hx he

private theorem mul_right (h : Sides U V) (k : Sides A B) {x y : G}
    (hx : x ∈ U) (hy : y ∈ A) (hi : y⁻¹ ∉ U) : x * y ∈ A := by
  have hc := h.side.image (· * y) (continuous_id.mul continuous_const).continuousOn
  refine k.stays hc hy ⟨1, Or.inr rfl, one_mul _⟩ ?_ ⟨x, Or.inl hx, rfl⟩
  rintro ⟨z, hz | hz, he⟩
  · exact hi ((eq_inv_of_mul_eq_one_left he) ▸ hz)
  · simp only [show z = 1 from hz, one_mul] at he
    exact k.ne hy he

/-- The inversion-invariant part of a side must be empty. -/
private theorem inv (h : Sides U V) (hv : V.Nonempty) {x : G} (hx : x ∈ U) : x⁻¹ ∈ V := by
  have hx1 := h.ne hx
  have hi : x⁻¹ ∈ U ∪ V := h.cover.symm.subset (inv_ne_one.mpr hx1)
  rcases hi with hi | hi
  · let W := U ∩ (Inv.inv ⁻¹' U)
    have k : Sides W (V ∪ (Inv.inv ⁻¹' V)) := by
      refine ⟨h.left.inter (h.left.preimage continuous_inv),
        h.right.union (h.right.preimage continuous_inv), Set.disjoint_left.mpr ?_, ?_⟩
      · rintro z hz (hz' | hz')
        · exact Set.disjoint_left.mp h.disj hz.1 hz'
        · exact Set.disjoint_left.mp h.disj hz.2 hz'
      ext z
      constructor
      · rintro (hz | hz | hz)
        · exact h.ne hz.1
        · exact h.symm.ne hz
        · exact inv_ne_one.mp (h.symm.ne hz)
      intro hz
      rcases h.cover.symm.subset hz with hu | hv'
      · rcases h.cover.symm.subset (show z⁻¹ ≠ 1 from inv_ne_one.mpr hz) with hu' | hv'
        · exact Or.inl ⟨hu, hu'⟩
        · exact Or.inr (Or.inr hv')
      exact Or.inr (Or.inl hv')
    obtain ⟨y, hy⟩ := hv
    have hxw : x ∈ W := ⟨hx, hi⟩
    have h1 := k.mul_left h.symm hxw hy (Set.disjoint_left.mp h.disj hi)
    have h2 := k.mul_right h.symm hxw hy (fun hw ↦
      Set.disjoint_left.mp h.disj (show y ∈ U by simpa using (show y⁻¹⁻¹ ∈ U from hw.2)) hy)
    exact (Set.disjoint_left.mp h.disj h1.1 h2).elim
  exact hi

end Sides

/-- A separation at the identity induces an invariant order with closed graph. -/
theorem ordered [T1Space G] (hc : ¬ IsPreconnected ({1}ᶜ : Set G)) :
    ∃ _ : LinearOrder G, MulLeftStrictMono G ∧ MulRightStrictMono G ∧ OrderClosedTopology G := by
  classical
  obtain ⟨U, V, hu, hv, hne, hne', hd, he⟩ :=
    exists_separation_of_not_isPreconnected isClosed_singleton hc
  have h : Sides U V := ⟨hu, hv, hd, he⟩
  let R (x y : G) := x⁻¹ * y ∈ U
  have hor : IsStrictTotalOrder G R := {
    irrefl := fun x hx ↦ h.ne hx (inv_mul_cancel x)
    trans := by
      intro x y z hxy hyz
      have hm := h.mul_left h hxy hyz (Set.disjoint_right.mp hd (h.inv hne' hxy))
      simpa [R, mul_assoc] using hm
    trichotomous := by
      intro x y hxy hyx
      by_contra hn
      have hx : x⁻¹ * y ∈ U ∪ V :=
        he.symm.subset (show x⁻¹ * y ≠ 1 by rw [Ne, inv_mul_eq_one]; exact hn)
      rcases hx with hx | hx
      · exact hxy hx
      exact hyx (by simpa [R] using h.symm.inv hne hx) }
  let o := linearOrderOfSTO R
  refine ⟨o, ⟨?_⟩, ⟨?_⟩, ⟨?_⟩⟩
  · intro a x y hxy
    change (a * x)⁻¹ * (a * y) ∈ U
    simpa [mul_assoc] using (show x⁻¹ * y ∈ U from hxy)
  · intro a x y hxy
    have hs := isPreconnected_range (f := fun b : G ↦ b⁻¹ * (x⁻¹ * y) * b)
      (by fun_prop)
    have h1 : x⁻¹ * y ∈ range (fun b : G ↦ b⁻¹ * (x⁻¹ * y) * b) := ⟨1, by simp⟩
    have hn : 1 ∉ range (fun b : G ↦ b⁻¹ * (x⁻¹ * y) * b) := by
      rintro ⟨b, hb⟩
      apply h.ne (show x⁻¹ * y ∈ U from hxy)
      change b⁻¹ * (x⁻¹ * y) * b = 1 at hb
      rw [mul_assoc, inv_mul_eq_one] at hb
      exact mul_right_cancel (hb.symm.trans (one_mul b).symm)
    change (x * a)⁻¹ * (y * a) ∈ U
    simpa [mul_assoc] using h.stays hs hxy h1 hn (mem_range_self a)
  · apply isOpen_compl_iff.mp
    have ho : IsOpen ((fun p : G × G ↦ p.2⁻¹ * p.1) ⁻¹' U) := hu.preimage (by fun_prop)
    convert ho using 1
    ext p
    exact (not_le : ¬ p.1 ≤ p.2 ↔ p.2 < p.1)

section Order

variable [LinearOrder G] [MulLeftStrictMono G] [MulRightStrictMono G]
  [MulLeftMono G] [MulRightMono G]

omit [IsTopologicalGroup G] [MulRightStrictMono G] [MulLeftMono G] in
private theorem arch [OrderTopology G] (a : G) {b : G} (hb : 1 < b) :
    ∃ n : ℕ, a < b ^ n := by
  by_contra! hn
  obtain ⟨u, hu⟩ := BookOrderTopology.exists_isLUB_of_preconnected
    (range_nonempty (fun n : ℕ ↦ b ^ n)) ⟨a, by rintro _ ⟨n, rfl⟩; exact hn n⟩
  have hle : u ≤ u * b⁻¹ := by
    apply hu.2
    rintro _ ⟨n, rfl⟩
    rw [le_mul_inv_iff_mul_le, ← pow_succ]
    exact hu.1 (mem_range_self _)
  exact (mul_lt_of_lt_one_right' u (inv_lt_one'.mpr hb)).not_ge hle

omit [IsTopologicalGroup G] in
private theorem sep [OrderTopology G] [Nontrivial G]
    {a : G} (ha : 1 < a) (b : ℕ → G) (hb : ∀ n, b n ^ (n + 1) = a) : SeparableSpace G := by
  classical
  have hb1 (n : ℕ) : 1 < b n := by
    by_contra! hle
    exact ha.not_ge ((hb n) ▸ Left.pow_le_one_of_le hle (n + 1))
  let S := range (fun p : ℕ × ℕ ↦ b p.1 ^ p.2)
  have pos {x y : G} (hx : 1 ≤ x) (hxy : x < y) : ∃ z ∈ S, z ∈ Ioo x y := by
    have h : 1 < x⁻¹ * y := lt_inv_mul_iff_lt.mpr hxy
    obtain ⟨n, hn⟩ := arch a h
    have hbn : b n < x⁻¹ * y := by
      by_contra! hle
      have hl := (pow_right_monotone h.le (Nat.le_succ n)).trans (pow_left_mono (n + 1) hle)
      exact hn.not_ge (hl.trans_eq (hb n))
    have he := arch x (hb1 n)
    have hk := Nat.find_spec he
    obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero (show Nat.find he ≠ 0 by
      intro h0
      rw [h0, pow_zero] at hk
      exact hx.not_gt hk)
    have hle := le_of_not_gt (Nat.find_min he (show m < Nat.find he by omega))
    rw [hm, pow_succ] at hk
    refine ⟨_, ⟨(n, m + 1), rfl⟩, by simpa [pow_succ] using hk, ?_⟩
    change b n ^ (m + 1) < y
    rw [pow_succ]
    exact lt_of_le_of_lt (mul_le_mul_left hle _) (lt_inv_mul_iff_mul_lt.mp hbn)
  have hc : S.Countable := countable_range _
  refine ⟨S ∪ Inv.inv '' S, hc.union (hc.image _), dense_of_exists_between ?_⟩
  intro x y hxy
  rcases le_or_gt 1 x with hx | hx
  · obtain ⟨z, hz, h⟩ := pos hx hxy
    exact ⟨z, Or.inl hz, h⟩
  rcases le_or_gt y 1 with hy | hy
  · obtain ⟨z, hz, h1, h2⟩ := pos (one_le_inv'.mpr hy) (inv_lt_inv_iff.mpr hxy)
    exact ⟨z⁻¹, Or.inr ⟨z, hz, rfl⟩, by simpa using inv_lt_inv_iff.mpr h2,
      by simpa using inv_lt_inv_iff.mpr h1⟩
  exact ⟨1, Or.inl ⟨(0, 0), pow_zero _⟩, hx, hy⟩

omit [MulLeftStrictMono G] [MulRightStrictMono G] [MulRightMono G] in
private theorem roots [OrderClosedTopology G] {a : G} (ha : 1 < a) (n : ℕ) :
    ∃ x : G, x ^ (n + 1) = a := by
  have h : Continuous (fun x : G ↦ x ^ (n + 1)) := continuous_id.pow _
  exact intermediate_value_univ 1 a h
    ⟨by simpa using ha.le, by simpa using
      (pow_right_monotone ha.le (show 1 ≤ n + 1 by omega))⟩

omit [IsTopologicalGroup G] in
private theorem homeo [OrderTopology G] [Nontrivial G]
    {a : G} (ha : 1 < a) (b : ℕ → G) (hb : ∀ n, b n ^ (n + 1) = a) :
    Nonempty (G ≃ₜ ℝ) := by
  have := sep ha b hb
  have : HomogeneousSpace G := by
    constructor
    intro x y
    exact ⟨(OrderIso.mulLeft (y * x⁻¹)).toHomeomorph, show y * x⁻¹ * x = y by simp⟩
  exact connected_separable_lots_homogeneous_nontrivial ⟨inferInstance, inferInstance⟩
    (not_subsingleton _)

end Order

variable {X : Type*} [t : TopologicalSpace X] [HasCutPoint X]
  [hg : AdmitsTopologicalGroupStructure X]

/-- A connected topological group with a cut point admits a coarser topology of a line. -/
theorem coarser : ∃ τ : TopologicalSpace X, t ≤ τ ∧ Nonempty (@Homeomorph X ℝ τ _) := by
  classical
  obtain ⟨g, h⟩ := hg.out
  have : HomogeneousSpace X := by
    constructor
    intro x y
    exact ⟨Homeomorph.mulLeft (y * x⁻¹), show y * x⁻¹ * x = y by simp⟩
  have hc := HasCutPoint.cutPointSpace (X := X)
  have := ForbiddenTriples.t0Space_of_cutPointSpace (X := X)
  have hn : Nontrivial X := by
    by_contra! hs
    exact hc.cut 1 (Set.subsingleton_of_subsingleton (s := ({1}ᶜ : Set X))).isPreconnected
  obtain ⟨o, hl, hr, ho⟩ := ordered (hc.cut 1)
  have := mulLeftMono_of_mulLeftStrictMono X
  have := mulRightMono_of_mulRightStrictMono X
  obtain ⟨z, hz⟩ := exists_ne (1 : X)
  obtain ⟨a, ha⟩ : ∃ a : X, 1 < a := by
    rcases hz.lt_or_gt with hl | hr
    · exact ⟨z⁻¹, by simpa using mul_lt_mul_right hl z⁻¹⟩
    exact ⟨z, hr⟩
  choose b hb using roots ha
  let τ : TopologicalSpace X := Preorder.topology X
  let : TopologicalSpace X := t
  have hle : t ≤ τ := by
    change _ ≤ generateFrom _
    rw [le_generateFrom_iff_subset_isOpen]
    rintro U ⟨x, rfl | rfl⟩
    · exact isOpen_Ioi
    exact isOpen_Iio
  refine ⟨τ, hle, ?_⟩
  have hpre : @PreconnectedSpace X τ := @PreconnectedSpace.mk X τ (by
    intro U V hu hv
    exact isPreconnected_univ _ _ (hle _ hu) (hle _ hv))
  let : TopologicalSpace X := τ
  have : OrderTopology X := ⟨rfl⟩
  exact homeo ha b hb

/-- The order topology witnesses submetrizability, even without local connectedness. -/
theorem submetrizable : SubmetrizableSpace X := by
  obtain ⟨τ, hle, ⟨e⟩⟩ := coarser (X := X)
  have hm : @MetrizableSpace X τ := e.isEmbedding.metrizableSpace
  let := t
  exact ⟨τ, hle, hm⟩

/-- The continuous bijection onto the line fixes the cardinality. -/
theorem cardinality : Cardinal.mk X = Cardinal.continuum := by
  obtain ⟨τ, _, ⟨e⟩⟩ := coarser (X := X)
  simpa [Cardinal.mk_real] using Cardinal.mk_congr (e.toEquiv.trans Equiv.ulift.symm)

private theorem both {Y : Type*} [TopologicalSpace Y] [PreconnectedSpace Y]
    (f : Y ≃ ℝ) (hf : Continuous f) {V : Set Y} (hv : IsOpen V) {x : Y} (hx : x ∈ V) :
    ∃ y ∈ V, f x < f y := by
  by_contra! hn
  have he : f ⁻¹' Iic (f x) = V ∪ f ⁻¹' Iio (f x) := by
    ext y
    change f y ≤ f x ↔ y ∈ V ∨ f y < f x
    refine ⟨fun h ↦ h.eq_or_lt.imp (fun h' ↦ (show y = x from f.injective h').symm ▸ hx) id,
      fun h ↦ h.elim (hn y) LT.lt.le⟩
  have hc : IsClopen (f ⁻¹' Iic (f x)) :=
    ⟨isClosed_Iic.preimage hf, by rw [he]; exact hv.union (isOpen_Iio.preimage hf)⟩
  obtain ⟨z, hz⟩ := f.surjective (f x + 1)
  have hle : f z ≤ f x := (hc.eq_univ ⟨x, le_rfl⟩).symm.subset (mem_univ z)
  rw [hz] at hle
  exact (lt_add_one _).not_ge hle

/-- Local connectedness makes the continuous bijection onto the line open. -/
theorem line [LocallyConnectedSpace X] : Nonempty (X ≃ₜ ℝ) := by
  obtain ⟨τ, hle, ⟨e⟩⟩ := coarser (X := X)
  let f := e.toEquiv
  have he : Continuous[τ, _] f := e.continuous
  obtain ⟨ho⟩ := he
  let := t
  have hf : Continuous f := ⟨fun U hu ↦ hle _ (ho U hu)⟩
  refine ⟨f.toHomeomorphOfContinuousOpen hf ?_⟩
  intro U hu
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨V, ⟨hv, hxv, hc⟩, hs⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hu.mem_nhds hx)
  obtain ⟨b, hb, hxb⟩ := both f hf hv hxv
  obtain ⟨a, ha, hxa⟩ := both (f.trans (Equiv.neg ℝ)) hf.neg hv hxv
  have hax : f a < f x := neg_lt_neg_iff.mp hxa
  exact Filter.mem_of_superset (Icc_mem_nhds hax hxb)
    ((hc.isPreconnected.intermediate_value ha hb hf.continuousOn).trans (image_mono hs))

/-- Even a single nondegenerate compact connected subset suffices to recognise the line. -/
theorem line_of_continuum (hn : ¬ PunctiformSpace X) : Nonempty (X ≃ₜ ℝ) := by
  obtain ⟨τ, hle, ⟨e⟩⟩ := coarser (X := X)
  let f := e.toEquiv
  have he : Continuous[τ, _] f := e.continuous
  obtain ⟨ho⟩ := he
  let := t
  have hf : Continuous f := ⟨fun U hu ↦ hle _ (ho U hu)⟩
  obtain ⟨K, hk, hp, hnt⟩ : ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ ¬ K.Subsingleton := by
    by_contra! h
    exact hn ⟨h⟩
  have hnt' : (f '' K).Nontrivial := (Set.not_subsingleton_iff.mp hnt).image f.injective
  obtain ⟨a, ha, b, hb, hab⟩ := hnt'.exists_lt
  obtain ⟨c, hc⟩ := exists_between hab
  have hI : Ioo a b ⊆ f '' K :=
    Ioo_subset_Icc_self.trans ((hp.image f hf.continuousOn).Icc_subset ha hb)
  obtain ⟨z, hz⟩ := f.surjective c
  have hz' : f z ∈ Ioo a b := hz.symm ▸ hc
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let g : K → ℝ := f ∘ Subtype.val
  have hi : IsClosedEmbedding g := (hf.comp continuous_subtypeVal).isClosedEmbedding
    (f.injective.comp Subtype.val_injective)
  have localBasis (U : Set X) (hu : U ∈ 𝓝 z) :
      ∃ V ∈ 𝓝 z, IsPreconnected V ∧ V ⊆ U := by
    obtain ⟨W, hwu, hw, hzw⟩ := mem_nhds_iff.mp hu
    have hcl := ((hk.inter_right hw.isClosed_compl).image hf).isClosed
    have hm : f z ∈ (f '' (K ∩ Wᶜ))ᶜ := by
      rintro ⟨y, hy, heq⟩
      exact hy.2 (f.injective heq ▸ hzw)
    obtain ⟨l, r, hzr, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
      ((isOpen_Ioo.inter hcl.isOpen_compl).mem_nhds ⟨hz', hm⟩)
    let J := Ioo l r
    have hj : J ⊆ f '' K := (hsub.trans inter_subset_left).trans hI
    have hv : f ⁻¹' J ⊆ K := (preimage_mono hj).trans
      (preimage_image_eq _ f.injective).subset
    refine ⟨f ⁻¹' J, (isOpen_Ioo.preimage hf).mem_nhds hzr, ?_, ?_⟩
    · have heq : g '' (g ⁻¹' J) = J := image_preimage_eq_of_subset (by
        intro x hx
        obtain ⟨y, hy, rfl⟩ := hj hx
        exact ⟨⟨y, hy⟩, rfl⟩)
      have hp' : IsPreconnected (g ⁻¹' J) :=
        hi.isEmbedding.isInducing.isPreconnected_image.mp (by rw [heq]; exact isPreconnected_Ioo)
      have ht : Subtype.val '' (g ⁻¹' J) = f ⁻¹' J :=
        Set.ext fun x ↦ ⟨by rintro ⟨y, hy, rfl⟩; exact hy, fun hx ↦ ⟨⟨x, hv hx⟩, hx, rfl⟩⟩
      rw [← ht]
      exact hp'.image _ continuous_subtypeVal.continuousOn
    intro x hx
    apply hwu
    by_contra h
    exact (hsub hx).2 ⟨x, ⟨hv hx, h⟩, rfl⟩
  have : LocallyConnectedSpace X := by
    rw [locallyConnectedSpace_iff_connected_subsets]
    intro x U hu
    obtain ⟨a, d⟩ := hg.out
    let m := Homeomorph.mulLeft (x * z⁻¹)
    have hm : m z = x := show x * z⁻¹ * z = x by simp
    obtain ⟨V, hv, hp, hs⟩ := localBasis (m ⁻¹' U)
      (m.continuous.continuousAt (hm.symm ▸ hu))
    exact ⟨m '' V, hm ▸ m.isOpenMap.image_mem_nhds hv,
      hp.image _ m.continuous.continuousOn, image_subset_iff.mpr hs⟩
  exact line

end TopologyByExample.CutGroups
