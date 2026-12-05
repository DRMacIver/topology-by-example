import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_4.I2_4_6
import Engelking.Ch2.S2_4.I2_4_11

open Set Topology

namespace Engelking

-- LOCAL DEF: the wrapping map `x ↦ (cos 2πx, sin 2πx)` of 2.4.11. It is defined here only because
-- the example needs it and it is not in the glossary. The same name is used in the 2.4.11 file.
/-- Engelking 2.4.16 (local): the map wrapping the real line around the circle. -/
noncomputable def wrapMap' (x : ℝ) : Circle :=
  ⟨![Real.cos (2 * Real.pi * x), Real.sin (2 * Real.pi * x)], by
    simp [unitSphere, Fin.sum_univ_two, Real.cos_sq_add_sin_sq]⟩

-- LOCAL DEF: the quotient mapping `g = f | I : I → S¹` of 2.4.11.
/-- Engelking 2.4.16 (local): the restriction of `wrapMap'` to the unit interval `I`. -/
noncomputable def wrapMapI' : unitInterval → Circle :=
  wrapMap' ∘ Subtype.val

-- LOCAL DEF: the subset `A = (0,1]` of the unit interval `I`.
/-- Engelking 2.4.16 (local): the half-open set `(0,1]`, as a subset of `I`. -/
def unitOpenHalf : Set unitInterval :=
  {x | 0 < (x : ℝ)}

-- LOCAL DEF: the restriction `g | A : A → S¹`.
/-- Engelking 2.4.16 (local): the restriction of `wrapMapI'` to `A = (0,1]`. -/
noncomputable def gRestrict : ↥unitOpenHalf → Circle :=
  fun a => wrapMapI' a.1

-- LOCAL DEF: the mapping `h = id_{S¹} ▽ (g | A) : S¹ ⊕ A → S¹`. The combination is given by
-- `Sum.elim`, since the glossary's `IsCombination` is for covers indexed by a family of sets.
/-- Engelking 2.4.16 (local): the combination of `id` on `S¹` and `g | A` on `A`. -/
noncomputable def combH : Circle ⊕ ↥unitOpenHalf → Circle :=
  Sum.elim (id : Circle → Circle) gRestrict

/-- Engelking 2.4.16 (local): `gRestrict` is continuous. -/
theorem gRestrict_continuous : Continuous gRestrict :=
  continuous_wrapMapI.comp continuous_subtype_val

/-- Engelking 2.4.16. The set `A = (0,1]` is open in the unit interval `I`. -/
theorem isOpen_unitOpenHalf : IsOpen unitOpenHalf :=
  isOpen_lt continuous_const continuous_subtype_val

/-- Engelking 2.4.16. The restriction of `g` to `A = (0,1]` is one-to-one. -/
theorem injOn_wrapMapI_unitOpenHalf : InjOn wrapMapI' unitOpenHalf := by
  intro x hx y hy h
  have hx' : 0 < (x : ℝ) := hx
  have hy' : 0 < (y : ℝ) := hy
  have h' : wrapMap (x : ℝ) = wrapMap (y : ℝ) := h
  obtain ⟨n, hn⟩ := (wrapMap_ker_iff _ _).1 h'
  have hx1 : (x : ℝ) ≤ 1 := x.2.2
  have hy1 : (y : ℝ) ≤ 1 := y.2.2
  have hn1 : (n : ℝ) < 1 := by linarith
  have hn2 : (-1 : ℝ) < n := by linarith
  have hn1' : n < 1 := by exact_mod_cast hn1
  have hn2' : -1 < n := by exact_mod_cast hn2
  have hn0 : n = 0 := by omega
  subst hn0
  push_cast at hn
  exact Subtype.ext (by linarith)

/-- Engelking 2.4.16. The restriction of `g` to `A = (0,1]` maps `A` onto the whole circle. -/
theorem image_wrapMapI_unitOpenHalf : wrapMapI' '' unitOpenHalf = univ := by
  apply Set.eq_univ_of_forall
  intro c
  obtain ⟨t, ht, htc⟩ := (wrapMap_bijOn_Ioc_length_one 0).surjOn (mem_univ c)
  have ht' : 0 < t ∧ t ≤ 1 := by simpa using ht
  have hI : t ∈ unitInterval := ⟨ht'.1.le, ht'.2⟩
  exact ⟨⟨t, hI⟩, ht'.1, htc⟩

/-- Engelking 2.4.16. The restriction of `g` to `A = (0,1]` is not a homeomorphism. -/
theorem not_isHomeomorphism_gRestrict : ¬ IsHomeomorphism gRestrict := by
  intro hH
  obtain ⟨e, -⟩ := isHomeomorph_iff_exists_homeomorph.1 (isHomeomorphism_iff.1 hH)
  have : CompactSpace Circle := Function.Surjective.compactSpace continuous_wrapMapI wrapMapI_surj
  have hK : IsCompact (univ : Set ↥unitOpenHalf) := by
    have h1 := (e.isCompact_preimage (s := (univ : Set Circle))).2 isCompact_univ
    rwa [preimage_univ] at h1
  have hT : IsCompact (Ioc (0 : ℝ) 1) := by
    have h1 : IsCompact ((fun a : ↥unitOpenHalf => ((a : unitInterval) : ℝ)) '' univ) :=
      hK.image (f := fun a : ↥unitOpenHalf => ((a : unitInterval) : ℝ))
        (continuous_subtype_val.comp continuous_subtype_val)
    have h2 : (fun a : ↥unitOpenHalf => ((a : unitInterval) : ℝ)) '' univ = Ioc 0 1 := by
      ext r
      constructor
      · rintro ⟨a, -, rfl⟩
        exact ⟨a.2, a.1.2.2⟩
      · rintro ⟨h1, h2⟩
        exact ⟨⟨⟨r, h1.le, h2⟩, h1⟩, mem_univ _, rfl⟩
    rwa [h2] at h1
  have h0 : (0 : ℝ) ∈ closure (Ioc (0 : ℝ) 1) := by
    rw [closure_Ioc zero_ne_one]
    exact ⟨le_refl _, zero_le_one⟩
  rw [hT.isClosed.closure_eq] at h0
  exact lt_irrefl _ h0.1

/-- Engelking 2.4.16. The restriction of `g` to `A = (0,1]` is not a quotient mapping. -/
theorem not_isQuotientMapping_gRestrict : ¬ IsQuotientMapping gRestrict := by
  intro hQ
  apply not_isHomeomorphism_gRestrict
  apply isHomeomorphism_iff.2
  refine isHomeomorph_iff_isQuotientMap_injective.2 ⟨(isQuotientMapping_iff.1 hQ).2, ?_⟩
  intro a b h
  exact Subtype.ext (injOn_wrapMapI_unitOpenHalf a.2 b.2 h)

/-- Engelking 2.4.16. The combination `h = id_{S¹} ▽ (g | A)` on `S¹ ⊕ A` is a quotient mapping. -/
theorem isQuotientMapping_combH : IsQuotientMapping combH := by
  have hcont : Continuous combH := Continuous.sumElim continuous_id gRestrict_continuous
  refine isQuotientMapping_of_restriction_isQuotientMapping hcont
    (A := Set.range (Sum.inl : Circle → Circle ⊕ ↥unitOpenHalf)) ?_ ?_
  · ext y
    exact ⟨fun _ => mem_univ _, fun _ => ⟨Sum.inl y, ⟨y, rfl⟩, rfl⟩⟩
  · let e := (IsEmbedding.inl (X := Circle) (Y := ↥unitOpenHalf)).toHomeomorph
    have hfun : (fun a : Set.range (Sum.inl : Circle → Circle ⊕ ↥unitOpenHalf) =>
        combH (a : Circle ⊕ ↥unitOpenHalf)) = ⇑e.symm := by
      funext a
      rcases a with ⟨_, y, rfl⟩
      exact (e.symm_apply_eq.2 rfl).symm
    show IsQuotientMapping (fun a : Set.range (Sum.inl : Circle → Circle ⊕ ↥unitOpenHalf) =>
        combH (a : Circle ⊕ ↥unitOpenHalf))
    rw [hfun]
    exact isQuotientMapping_iff.2 ⟨e.symm.continuous, e.symm.isQuotientMap⟩

/-- Engelking 2.4.16. The combination `h` restricted to the copy of `S¹` in `S¹ ⊕ A` is the identity
of `S¹`. -/
theorem combH_inl (x : Circle) : combH (Sum.inl x) = x := rfl

/-- Engelking 2.4.16. The combination `h` restricted to the copy of `A` in `S¹ ⊕ A` equals `g | A`. -/
theorem combH_inr (a : ↥unitOpenHalf) : combH (Sum.inr a) = gRestrict a := rfl

/-- Engelking 2.4.16. The copy of `A` inside the sum `S¹ ⊕ A` is an open subset. -/
theorem isOpen_range_inr :
    IsOpen (Set.range (Sum.inr : ↥unitOpenHalf → Circle ⊕ ↥unitOpenHalf)) :=
  _root_.isOpen_range_inr

/-- Engelking 2.4.16. The copy of `A` inside the sum `S¹ ⊕ A` is a closed subset. -/
theorem isClosed_range_inr :
    IsClosed (Set.range (Sum.inr : ↥unitOpenHalf → Circle ⊕ ↥unitOpenHalf)) :=
  _root_.isClosed_range_inr

/-- Engelking 2.4.16. The restriction of the quotient mapping `h` to the open-and-closed copy of `A`
in `S¹ ⊕ A` is not a quotient mapping. -/
theorem not_isQuotientMapping_combH_restrict_range_inr :
    ¬ IsQuotientMapping
      (fun p : ↥(Set.range (Sum.inr : ↥unitOpenHalf → Circle ⊕ ↥unitOpenHalf)) => combH p.1) := by
  intro hQ
  let e := (IsEmbedding.inr (X := Circle) (Y := ↥unitOpenHalf)).toHomeomorph
  have hR : IsQuotientMap (fun p : ↥(Set.range (Sum.inr : ↥unitOpenHalf → Circle ⊕ ↥unitOpenHalf)) =>
      combH p.1) := (isQuotientMapping_iff.1 hQ).2
  have hgeq : gRestrict = (fun p : ↥(Set.range (Sum.inr : ↥unitOpenHalf → Circle ⊕ ↥unitOpenHalf)) =>
      combH p.1) ∘ ⇑e := by
    funext a
    rfl
  apply not_isQuotientMapping_gRestrict
  have hq : IsQuotientMap gRestrict := by
    rw [hgeq]
    exact hR.comp e.isQuotientMap
  exact isQuotientMapping_iff.2 ⟨gRestrict_continuous, hq⟩

end Engelking
