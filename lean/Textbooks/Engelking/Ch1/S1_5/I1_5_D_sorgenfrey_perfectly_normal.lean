import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_5.I1_5_D_sorgenfrey_normal
open Set Topology
namespace Engelking

universe u

/-! ### Auxiliary facts about the Sorgenfrey line

Points of `SorgenfreyLine` are real numbers; we work with `Set ℝ` and transport to the Sorgenfrey
topology by defeq. The strategy follows the book: every open set `U` of the Sorgenfrey line is a
countable union of intervals `[p, q[` (`q` rational) contained in `U`; these intervals are clopen,
so the complement of a closed set is a countable union of closed sets, i.e. the closed set is a
`G_δ`. -/

/-- The intervals `[p, q[` with `q` rational are open in the Sorgenfrey line. -/
private theorem isOpen_Ico_sorgenfrey' (p : ℝ) (q : ℚ) (h : p < q) :
    IsOpen (X := SorgenfreyLine) ((Set.Ico p q : Set ℝ) : Set SorgenfreyLine) := by
  refine (isOpen_sorgenfreyLine_iff _).2 ⟨{Set.Ico p q}, Set.singleton_subset_iff.2 ⟨p, q, h, rfl⟩, ?_⟩
  exact (Set.sUnion_singleton _).symm

/-- The intervals `[a, r[` with `r` rational are closed in the Sorgenfrey line: the complement is
a union of intervals `[y, q[` with `q` rational. -/
private def ofS (x : SorgenfreyLine) : ℝ := x

private theorem isClosed_Ico_sorgenfrey (a : ℝ) (r : ℚ) :
    IsClosed (X := SorgenfreyLine) ((Set.Ico a (r : ℝ) : Set ℝ) : Set SorgenfreyLine) := by
  refine isOpen_compl_iff.1 (isOpen_iff_forall_mem_open.2 fun y hy => ?_)
  have hy' : ¬ (a ≤ ofS y ∧ ofS y < (r : ℝ)) := hy
  by_cases hya : ofS y < a
  · obtain ⟨q, hyq, hqa⟩ := exists_rat_btwn hya
    refine ⟨((Set.Ico (ofS y) (q : ℝ) : Set ℝ) : Set SorgenfreyLine), fun z hz hzI => ?_,
      isOpen_Ico_sorgenfrey' _ _ hyq, ⟨le_rfl, hyq⟩⟩
    have hz1 : ofS z < q := hz.2
    have hz2 : a ≤ ofS z := hzI.1
    linarith
  · have hya' : a ≤ ofS y := not_lt.1 hya
    obtain ⟨q, hyq⟩ := exists_rat_gt (ofS y)
    refine ⟨((Set.Ico (ofS y) (q : ℝ) : Set ℝ) : Set SorgenfreyLine), fun z hz hzI => ?_,
      isOpen_Ico_sorgenfrey' _ _ hyq, ⟨le_rfl, hyq⟩⟩
    have hz1 : ofS y ≤ ofS z := hz.1
    have hz2 : ofS z < (r : ℝ) := hzI.2
    have hr : (r : ℝ) ≤ ofS y := by
      by_contra hc
      exact hy' ⟨hya', lt_of_not_ge hc⟩
    linarith

/-- If `U` is open in the Sorgenfrey line and `y ∈ U`, then `[y, q[ ⊆ U` for some rational `q > y`. -/
private theorem exists_rat_Ico_subset_of_isOpen (U : Set SorgenfreyLine) (hU : IsOpen U)
    (y : ℝ) (hy : y ∈ (U : Set ℝ)) : ∃ q : ℚ, y < q ∧ Set.Ico y q ⊆ (U : Set ℝ) := by
  rw [isOpen_sorgenfreyLine_iff] at hU
  obtain ⟨A, hA, hUA⟩ := hU
  have hy2 : y ∈ ⋃₀ A := by
    rw [← hUA]
    exact hy
  obtain ⟨I, hI, hyI⟩ := Set.mem_sUnion.1 hy2
  obtain ⟨x, q, _, rfl⟩ := hA hI
  refine ⟨q, hyI.2, fun z hz => ?_⟩
  have hzI : z ∈ (⋃₀ A : Set ℝ) := Set.mem_sUnion.2 ⟨_, hI, ⟨hyI.1.trans hz.1, hz.2⟩⟩
  exact (congrArg (fun s : Set ℝ => z ∈ s) hUA).mpr hzI

/-- Covering lemma. Let `W ⊆ ℝ` be such that each `y ∈ W` has a rational `q > y` with
`[y, q[ ⊆ W`. Then `W` is the union of a countable family `S` of intervals `[p.1, p.2[` contained
in `W`, where `p.2` is rational and `p.1` is either rational or lies in
`A = W \ interior W`. -/
private theorem exists_countable_Ico_cover (W : Set ℝ)
    (hW : ∀ y ∈ W, ∃ q : ℚ, y < q ∧ Set.Ico y q ⊆ W) :
    ∃ S : Set (ℝ × ℚ), S.Countable ∧ W = ⋃ p ∈ S, Set.Ico p.1 p.2 ∧
      ∀ p ∈ S, Set.Ico p.1 p.2 ⊆ W := by
  -- the set `A` of points of `W` which are not interior points of `W` (in `ℝ`)
  set A : Set ℝ := {a | a ∈ W ∧ a ∉ interior W} with hAdef
  -- for `a ∈ W`, rationals `a < Q a < R a` with `[a, R a[ ⊆ W`
  have hQR : ∀ a ∈ W, ∃ q r : ℚ, a < q ∧ (q : ℝ) < r ∧ Set.Ico a r ⊆ W := by
    intro a ha
    obtain ⟨r, har, hsub⟩ := hW a ha
    obtain ⟨q, haq, hqr⟩ := exists_rat_btwn har
    exact ⟨q, r, haq, hqr, hsub⟩
  choose! Q R hQR using hQR
  -- if `a < b` are in `W` and `Q a = Q b`, then `b` is an interior point of `W`
  have key : ∀ a ∈ W, ∀ b ∈ W, a < b → (Q a : ℝ) = (Q b : ℝ) → b ∈ interior W := by
    intro a ha b hb hlt heq
    have hbQ : b < (Q b : ℝ) := (hQR b hb).1
    have hQa : (Q a : ℝ) < (R a : ℝ) := (hQR a ha).2.1
    have hbR : b < (R a : ℝ) := by linarith
    have hsubI : Set.Ioo a (R a) ⊆ interior W :=
      interior_maximal (fun x hx => (hQR a ha).2.2 ⟨hx.1.le, hx.2⟩) isOpen_Ioo
    exact hsubI ⟨hlt, hbR⟩
  -- `Q` is injective on `A`, hence `A` is countable
  have hinj : Set.InjOn Q A := by
    intro a ha b hb hab
    rcases lt_trichotomy a b with h | h | h
    · exact absurd (key a ha.1 b hb.1 h (by rw [hab])) hb.2
    · exact h
    · exact absurd (key b hb.1 a ha.1 h (by rw [hab])) ha.2
  have hAc : A.Countable :=
    Set.MapsTo.countable_of_injOn (Set.mapsTo_univ _ _) hinj Set.countable_univ
  -- the index set
  set S : Set (ℝ × ℚ) := {p | Set.Ico p.1 p.2 ⊆ W ∧ (p.1 ∈ A ∨ ∃ q : ℚ, p.1 = (q : ℝ))} with hSdef
  refine ⟨S, ?_, ?_, fun p hp => hp.1⟩
  · have hsub : S ⊆ (A ∪ Set.range (Rat.cast : ℚ → ℝ)) ×ˢ (Set.univ : Set ℚ) := by
      intro p hp
      refine ⟨?_, Set.mem_univ _⟩
      rcases hp.2 with h | ⟨q, hq⟩
      · exact Or.inl h
      · exact Or.inr ⟨q, hq.symm⟩
    exact Set.Countable.mono hsub ((hAc.union (Set.countable_range _)).prod Set.countable_univ)
  · ext y
    constructor
    · intro hy
      by_cases hyi : y ∈ interior W
      · rw [mem_interior_iff_mem_nhds, mem_nhds_iff_exists_Ioo_subset] at hyi
        obtain ⟨l, u, hyLU, hLU⟩ := hyi
        obtain ⟨q1, hl1, hq1y⟩ := exists_rat_btwn hyLU.1
        obtain ⟨q2, hyq2, hq2u⟩ := exists_rat_btwn hyLU.2
        have hsub : Set.Ico (q1 : ℝ) q2 ⊆ W := fun x hx =>
          hLU ⟨hl1.trans_le hx.1, hx.2.trans hq2u⟩
        refine Set.mem_iUnion₂.2 ⟨((q1 : ℝ), q2), ⟨hsub, Or.inr ⟨q1, rfl⟩⟩, ?_⟩
        exact ⟨hq1y.le, hyq2⟩
      · refine Set.mem_iUnion₂.2 ⟨(y, R y), ⟨(hQR y hy).2.2, Or.inl ⟨hy, hyi⟩⟩, ?_⟩
        exact ⟨le_rfl, (hQR y hy).1.trans (hQR y hy).2.1⟩
    · intro hy
      obtain ⟨p, hp, hyp⟩ := Set.mem_iUnion₂.1 hy
      exact hp.1 hyp

/-- Engelking 1.5.D.sorgenfrey-perfectly-normal. The Sorgenfrey line is perfectly normal, that is,
it is normal and every closed set is a `G_δ`-set. -/
theorem sorgenfreyLine_isPerfectlyNormal : IsPerfectlyNormal SorgenfreyLine := by
  refine ⟨sorgenfreyLine_isNormalSpace, fun C hC => ?_⟩
  -- the complement of `C`, as a set of reals, is a countable union of intervals `[p.1, p.2[`
  obtain ⟨S, hSc, hSeq, hSsub⟩ := exists_countable_Ico_cover {y : ℝ | (y : SorgenfreyLine) ∉ C}
    (fun y hy => exists_rat_Ico_subset_of_isOpen Cᶜ hC.isOpen_compl y hy)
  refine ⟨(fun p : ℝ × ℚ => (((Set.Ico p.1 (p.2 : ℝ) : Set ℝ) : Set SorgenfreyLine))ᶜ) '' S,
    ?_, ?_, ?_⟩
  · rintro _ ⟨p, _, rfl⟩
    exact (isClosed_Ico_sorgenfrey p.1 p.2).isOpen_compl
  · exact hSc.image _
  · ext y
    constructor
    · intro hyC t ht
      obtain ⟨p, hp, rfl⟩ := ht
      exact fun hyI => hSsub p hp hyI hyC
    · intro hyI
      by_contra hyC
      have hyW : (y : ℝ) ∈ {y : ℝ | (y : SorgenfreyLine) ∉ C} := hyC
      rw [hSeq] at hyW
      obtain ⟨p, hp, hyp⟩ := Set.mem_iUnion₂.1 hyW
      exact hyI _ ⟨p, hp, rfl⟩ hyp

end Engelking
