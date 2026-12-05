import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_2.I1_2_2
import Engelking.Ch1.S1_3.I1_3_9
import Engelking.Ch1.S1_5.I1_5_D_Tychonoff_examples
open Set Topology
namespace Engelking

universe u

/-- A point of an open set of the Sorgenfrey line has a right-half-open interval `[x, q[` inside
the set. -/
private theorem sorg_nbhd {U : Set SorgenfreyLine} (hU : IsOpen U) (x : ℝ)
    (hx : (show SorgenfreyLine from x) ∈ U) :
    ∃ q : ℚ, x < q ∧ ∀ y : ℝ, x ≤ y → y < (q : ℝ) → (show SorgenfreyLine from y) ∈ U := by
  obtain ⟨A, hA, hUA⟩ := (isOpen_sorgenfreyLine_iff U).1 hU
  have hx' : x ∈ ⋃₀ A := by
    rw [← hUA]
    exact hx
  obtain ⟨B, hBA, hxB⟩ := mem_sUnion.1 hx'
  obtain ⟨a, q, -, rfl⟩ := hA hBA
  refine ⟨q, hxB.2, fun y hxy hyq => ?_⟩
  have hmem : y ∈ ⋃₀ A := mem_sUnion.2 ⟨Ico a (q : ℝ), hBA, hxB.1.trans hxy, hyq⟩
  rw [← hUA] at hmem
  exact hmem

/-- The basic intervals `[x, q[` (`q` rational, `x < q`) form a countable neighbourhood base at `x`. -/
private theorem sorg_hasBasis (x : ℝ) :
    (𝓝 (show SorgenfreyLine from x)).HasBasis (fun q : ℚ => x < (q : ℝ))
      (fun q : ℚ => (Ico (α := ℝ) x (q : ℝ) : Set SorgenfreyLine)) := by
  refine Filter.hasBasis_iff.2 fun t => ⟨fun ht => ?_, fun ⟨q, hq, hsub⟩ => ?_⟩
  · obtain ⟨V, hVt, hVo, hxV⟩ := mem_nhds_iff.1 ht
    obtain ⟨q, hq, hsub⟩ := sorg_nbhd hVo x hxV
    exact ⟨q, hq, fun y hy => hVt (hsub y hy.1 hy.2)⟩
  · exact Filter.mem_of_superset
      ((sorgenfreyBase_isOpen_aux hq).mem_nhds ⟨le_refl _, hq⟩) hsub

/-- Engelking 3.8.D.sorgenfrey-properties. The Sorgenfrey line is separable. -/
theorem sorgenfreyLine_separable : Separable SorgenfreyLine :=
  separable_sorgenfreyLine

/-- Engelking 3.8.D.sorgenfrey-properties. The Sorgenfrey line is first-countable. -/
theorem sorgenfreyLine_firstCountable : FirstCountable SorgenfreyLine := by
  refine firstCountable_iff.2 ⟨fun x => ?_⟩
  exact (sorg_hasBasis x).isCountablyGenerated

/-- Every open cover of the Sorgenfrey line has a countable subcover. -/
private theorem sorg_countable_subcovers : HasCountableOpenSubcovers SorgenfreyLine := by
  intro S U hU
  have hex : ∀ z : ℝ, ∃ t : S, ∃ q : ℚ, z < q ∧
      ∀ y : ℝ, z ≤ y → y < (q : ℝ) → (show SorgenfreyLine from y) ∈ U t := by
    intro z
    have hcov : ⋃ t, U t = univ := hU.1
    have hz : (show SorgenfreyLine from z) ∈ ⋃ t, U t := by
      rw [hcov]
      exact mem_univ _
    obtain ⟨t, ht⟩ := mem_iUnion.1 hz
    obtain ⟨q, hq, hsub⟩ := sorg_nbhd (hU.2 t) z ht
    exact ⟨t, q, hq, hsub⟩
  choose s r hr hsub using hex
  -- Witnesses for the point at which a rational bound `q` is attained at the least possible point.
  have hW0 : ∀ q : ℚ, ∃ z : ℝ, (∃ y : ℝ, r y = q ∧ ∀ x : ℝ, r x = q → ¬ x < y) →
      (r z = q ∧ ∀ x : ℝ, r x = q → ¬ x < z) := by
    intro q
    by_cases h : ∃ y : ℝ, r y = q ∧ ∀ x : ℝ, r x = q → ¬ x < y
    · obtain ⟨y, hy⟩ := h
      exact ⟨y, fun _ => hy⟩
    · exact ⟨0, fun h' => absurd h' h⟩
  choose W0 hW0 using hW0
  -- Witnesses lying strictly to the left of a rational point, for a given bound `q`.
  have hW : ∀ q a : ℚ, ∃ x : ℝ, (∃ x' : ℝ, r x' = q ∧ x' < (a : ℝ)) →
      (r x = q ∧ x < (a : ℝ)) := by
    intro q a
    by_cases h : ∃ x' : ℝ, r x' = q ∧ x' < (a : ℝ)
    · obtain ⟨x', hx'⟩ := h
      exact ⟨x', fun _ => hx'⟩
    · exact ⟨0, fun h' => absurd h' h⟩
  choose W hW using hW
  have key : ∀ y : ℝ, ∃ e ∈ (Set.range W0 ∪ Set.range (fun p : ℚ × ℚ => W p.1 p.2)),
      e ≤ y ∧ y < (r e : ℝ) := by
    intro y
    by_cases hA : ∃ x' : ℝ, r x' = r y ∧ x' < y
    · obtain ⟨x', hx'q, hx'y⟩ := hA
      obtain ⟨a, hxa, hay⟩ := exists_rat_btwn hx'y
      have hWa := hW (r y) a ⟨x', hx'q, hxa⟩
      refine ⟨W (r y) a, Or.inr ⟨(r y, a), rfl⟩, le_of_lt (hWa.2.trans hay), ?_⟩
      rw [hWa.1]
      exact hr y
    · have hmin : ∃ y0 : ℝ, r y0 = r y ∧ ∀ x : ℝ, r x = r y → ¬ x < y0 :=
        ⟨y, rfl, fun x hx hxy => hA ⟨x, hx, hxy⟩⟩
      have hz := hW0 (r y) hmin
      refine ⟨W0 (r y), Or.inl ⟨r y, rfl⟩, ?_, ?_⟩
      · exact not_lt.1 (hz.2 y rfl)
      · rw [hz.1]
        exact hr y
  have hE : (Set.range W0 ∪ Set.range (fun p : ℚ × ℚ => W p.1 p.2)).Countable :=
    (Set.countable_range W0).union (Set.countable_range _)
  refine ⟨s '' (Set.range W0 ∪ Set.range (fun p : ℚ × ℚ => W p.1 p.2)), hE.image s, ?_⟩
  refine eq_univ_of_forall fun y => ?_
  obtain ⟨e, he, hle, hlt⟩ := key y
  exact mem_iUnion₂.2 ⟨s e, mem_image_of_mem s he, hsub e y hle hlt⟩

/-- Engelking 3.8.D.sorgenfrey-properties. The Sorgenfrey line has the Lindelöf property. -/
theorem sorgenfreyLine_isLindelofSpace : IsLindelofSpace SorgenfreyLine := by
  refine ⟨?_, sorg_countable_subcovers⟩
  have : T35Space SorgenfreyLine := isTychonoff_iff_t35Space.1 sorgenfreyLine_isTychonoff
  exact isRegularSpace_iff_t3Space.2 inferInstance

/-- Engelking 3.8.D.sorgenfrey-properties. The Sorgenfrey line is not second-countable. -/
theorem sorgenfreyLine_not_secondCountable : ¬ SecondCountable SorgenfreyLine := by
  intro h
  unfold SecondCountable at h
  rw [weight_sorgenfreyLine_eq_continuum] at h
  exact absurd h (not_le.2 Cardinal.aleph0_lt_continuum)

end Engelking
