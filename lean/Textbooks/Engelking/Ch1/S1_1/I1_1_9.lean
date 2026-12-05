import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_D_O1_O3_
open Set Topology
namespace Engelking

/-- Engelking 1.1.9. The natural topology on the real line, described by the open sets
`naturalOpens`: a set is open when each of its points has a symmetric open interval around it
contained in the set. -/
-- LOCAL DEF: the family of sets in Example 1.1.9 (the natural topology on ℝ), not in the glossary.
def naturalOpens : Set (Set ℝ) :=
  {U | ∀ x ∈ U, ∃ ε > 0, Ioo (x - ε) (x + ε) ⊆ U}

/-- Unfolding of membership in `naturalOpens`. -/
theorem mem_naturalOpens_iff {U : Set ℝ} :
    U ∈ naturalOpens ↔ ∀ x ∈ U, ∃ ε > 0, Ioo (x - ε) (x + ε) ⊆ U :=
  Iff.rfl

/-- Every open interval `(a, b)` is in `naturalOpens`: around each of its points, the largest
symmetric interval that still fits inside `(a, b)` works. -/
theorem Ioo_mem_naturalOpens (a b : ℝ) : Ioo a b ∈ naturalOpens := by
  refine mem_naturalOpens_iff.2 fun x hx => ?_
  have h1 : 0 < x - a := by linarith [hx.1]
  have h2 : 0 < b - x := by linarith [hx.2]
  refine ⟨min (x - a) (b - x), lt_min h1 h2, fun z hz => ⟨?_, ?_⟩⟩
  · linarith [hz.1, min_le_left (x - a) (b - x)]
  · linarith [hz.2, min_le_right (x - a) (b - x)]

/-- The complement of a point is in `naturalOpens`: a point `z ≠ y` is separated from `y` by the
interval of radius `|z - y|` around `z`. -/
theorem compl_singleton_mem_naturalOpens (y : ℝ) : ({y}ᶜ : Set ℝ) ∈ naturalOpens := by
  refine mem_naturalOpens_iff.2 fun z hz => ?_
  have hz' : z ≠ y := hz
  have hpos : 0 < |z - y| := abs_pos.2 (sub_ne_zero.2 hz')
  refine ⟨|z - y|, hpos, fun w hw => ?_⟩
  have hwy : w ≠ y := by
    intro h
    rw [h] at hw
    rcases abs_cases (z - y) with ⟨h1, _⟩ | ⟨h1, _⟩ <;> linarith [hw.1, hw.2]
  exact hwy

/-- Engelking 1.1.9. The natural family of open sets on the real line contains the empty set
and the whole line, is closed under binary intersections, and is closed under arbitrary unions
(axioms (O1)–(O3)). -/
theorem naturalOpens_O1_O3 :
    (∅ ∈ naturalOpens) ∧ (univ ∈ naturalOpens) ∧
      (∀ U ∈ naturalOpens, ∀ V ∈ naturalOpens, U ∩ V ∈ naturalOpens) ∧
      (∀ 𝒰 : Set (Set ℝ), 𝒰 ⊆ naturalOpens → ⋃₀ 𝒰 ∈ naturalOpens) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine mem_naturalOpens_iff.2 fun x hx => ?_
    simp at hx
  · refine mem_naturalOpens_iff.2 fun x _ => ⟨1, one_pos, fun y _ => mem_univ y⟩
  · intro U hU V hV
    refine mem_naturalOpens_iff.2 fun x hx => ?_
    obtain ⟨ε, hε, hsub⟩ := mem_naturalOpens_iff.1 hU x hx.1
    obtain ⟨δ, hδ, hsub'⟩ := mem_naturalOpens_iff.1 hV x hx.2
    have h1 : min ε δ ≤ ε := min_le_left _ _
    have h2 : min ε δ ≤ δ := min_le_right _ _
    refine ⟨min ε δ, lt_min hε hδ, fun y hy => ⟨?_, ?_⟩⟩
    · exact hsub ⟨by linarith [hy.1], by linarith [hy.2]⟩
    · exact hsub' ⟨by linarith [hy.1], by linarith [hy.2]⟩
  · intro 𝒰 h𝒰
    refine mem_naturalOpens_iff.2 fun x hx => ?_
    obtain ⟨U, hU𝒰, hxU⟩ := hx
    obtain ⟨ε, hε, hsub⟩ := mem_naturalOpens_iff.1 (h𝒰 hU𝒰) x hxU
    exact ⟨ε, hε, fun y hy => ⟨U, hU𝒰, hsub hy⟩⟩

/-- Engelking 1.1.9. Hypothesis shape used below: `T` is a topology on `ℝ` whose open sets are exactly
the members of `naturalOpens`, i.e. `T` is the space `(R, 𝒪)` of the book. -/
def IsNaturalTopology (T : TopologicalSpace ℝ) : Prop :=
  ∀ U : Set ℝ, IsOpen[T] U ↔ U ∈ naturalOpens

/-- Engelking 1.1.9. In the space `(R, 𝒪)`, a set is closed if and only if, whenever a sequence of
its points converges to a real number, that limit belongs to the set. -/
theorem isClosed_natural_iff_seq_limit_mem (T : TopologicalSpace ℝ) (hT : IsNaturalTopology T)
    (A : Set ℝ) :
    IsClosed[T] A ↔
      ∀ (u : ℕ → ℝ) (y : ℝ), (∀ n, u n ∈ A) →
        Filter.Tendsto u Filter.atTop (@nhds ℝ T y) → y ∈ A := by
  let := T
  rw [← isOpen_compl_iff]
  constructor
  · intro hO u y hu hlim
    by_contra hy
    obtain ⟨ε, hε, hsub⟩ := mem_naturalOpens_iff.1 ((hT _).1 hO) y hy
    have hnhds : Ioo (y - ε) (y + ε) ∈ 𝓝 y :=
      IsOpen.mem_nhds ((hT _).2 (Ioo_mem_naturalOpens _ _)) ⟨by linarith, by linarith⟩
    obtain ⟨n, hn⟩ := (hlim.eventually (Filter.eventually_mem_set.2 hnhds)).exists
    exact (hsub hn) (hu n)
  · intro hseq
    refine (hT _).2 (mem_naturalOpens_iff.2 fun x hx => ?_)
    by_contra hno
    have h : ∀ n : ℕ, ∃ z ∈ A, z ∈ Ioo (x - 1 / ((n : ℝ) + 1)) (x + 1 / ((n : ℝ) + 1)) := by
      intro n
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      by_contra hc
      apply hno
      refine ⟨1 / ((n : ℝ) + 1), hpos, fun z hz => ?_⟩
      by_contra hzA
      exact hc ⟨z, by simpa using hzA, hz⟩
    choose u huA hu using h
    have hlim : Filter.Tendsto u Filter.atTop (𝓝 x) := by
      refine tendsto_nhds.2 fun s hs hxs => ?_
      obtain ⟨ε, hε, hsub⟩ := mem_naturalOpens_iff.1 ((hT s).1 hs) x hxs
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      refine Filter.eventually_atTop.2 ⟨N, fun n hn => hsub ⟨?_, ?_⟩⟩
      · have hle : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
          one_div_le_one_div_of_le (by positivity) (by
            have : (N : ℝ) ≤ n := by exact_mod_cast hn
            linarith)
        linarith [(hu n).1]
      · have hle : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
          one_div_le_one_div_of_le (by positivity) (by
            have : (N : ℝ) ≤ n := by exact_mod_cast hn
            linarith)
        linarith [(hu n).2]
    exact hx (hseq u x huA hlim)

/-- Engelking 1.1.9. The open intervals with rational end-points. -/
-- LOCAL DEF: the family of open intervals with rational end-points in Example 1.1.9.
def rationalIntervals : Set (Set ℝ) :=
  {I | ∃ a b : ℚ, I = Ioo (a : ℝ) (b : ℝ)}

/-- The family of open intervals with rational end-points is countable. -/
theorem rationalIntervals_countable : rationalIntervals.Countable := by
  have h : rationalIntervals = Set.range (fun p : ℚ × ℚ => Ioo (p.1 : ℝ) (p.2 : ℝ)) := by
    ext I
    constructor
    · rintro ⟨a, b, rfl⟩
      exact ⟨(a, b), rfl⟩
    · rintro ⟨p, rfl⟩
      exact ⟨p.1, p.2, rfl⟩
  rw [h]
  exact Set.countable_range _

/-- Engelking 1.1.9. The family of open intervals with rational end-points is a base for `(R, 𝒪)`. -/
theorem rationalIntervals_isBase (T : TopologicalSpace ℝ) (hT : IsNaturalTopology T) :
    @IsBase ℝ T rationalIntervals := by
  let := T
  rw [isBase_iff_forall_isNbhd]
  refine ⟨?_, ?_⟩
  · rintro U ⟨a, b, rfl⟩
    exact (hT _).2 (Ioo_mem_naturalOpens _ _)
  · intro x V hV
    obtain ⟨hVo, hxV⟩ := hV
    obtain ⟨ε, hε, hsub⟩ := mem_naturalOpens_iff.1 ((hT V).1 hVo) x hxV
    obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (show x - ε < x by linarith)
    obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (show x < x + ε by linarith)
    exact ⟨Ioo (a : ℝ) (b : ℝ), ⟨a, b, rfl⟩, ⟨ha2, hb1⟩,
      fun z hz => hsub ⟨by linarith [hz.1], by linarith [hz.2]⟩⟩

/-- Engelking 1.1.9. Among all bases of `(R, 𝒪)`, the family of open intervals with rational
end-points has the least possible cardinality, so its cardinality equals the weight. -/
theorem rationalIntervals_minimal (T : TopologicalSpace ℝ) (hT : IsNaturalTopology T) :
    @IsBase ℝ T rationalIntervals ∧
      ∀ B : Set (Set ℝ), @IsBase ℝ T B → Cardinal.mk rationalIntervals ≤ Cardinal.mk B := by
  refine ⟨rationalIntervals_isBase T hT, fun B hB => ?_⟩
  let := T
  -- A base is infinite: if it were finite, the points of `ℝ` would inject into its finitely many
  -- subfamilies, since points `x ≠ y` are separated by a basic set missing `y`.
  have hinf : B.Infinite := by
    intro hfin
    let g : ℝ → Set (Set ℝ) := fun x => {W | W ∈ B ∧ x ∈ W}
    have hinj : Function.Injective g := by
      intro x y hxy
      by_contra hne
      obtain ⟨U, hUB, hxU, hUsub⟩ :=
        (isBase_iff_forall_isNbhd.1 hB).2 x {y}ᶜ ⟨(hT _).2 (compl_singleton_mem_naturalOpens y), hne⟩
      have hU : U ∈ g y := hxy ▸ ⟨hUB, hxU⟩
      exact hUsub hU.2 rfl
    have hmem : ∀ x, g x ∈ 𝒫 B := fun x W hW => hW.1
    exact (Set.infinite_of_injective_forall_mem hinj hmem) hfin.powerset
  have := hinf.to_subtype
  exact (Cardinal.mk_le_aleph0_iff.2 rationalIntervals_countable.to_subtype).trans
    (Cardinal.aleph0_le_mk B)

/-- Engelking 1.1.9. The cardinality of that base is the weight of `(R, 𝒪)`. -/
theorem rationalIntervals_card_eq_weight (T : TopologicalSpace ℝ) (hT : IsNaturalTopology T) :
    Cardinal.mk rationalIntervals = @weight ℝ T := by
  let := T
  apply le_antisymm
  · obtain ⟨B, hB, hmk⟩ := exists_isBase_mk_eq_weight (X := ℝ)
    rw [← hmk]
    exact (rationalIntervals_minimal T hT).2 B hB
  · exact weight_le_mk (rationalIntervals_isBase T hT)

/-- Engelking 1.1.9. `(R, 𝒪)` is second-countable. -/
theorem natural_secondCountable (T : TopologicalSpace ℝ) (hT : IsNaturalTopology T) :
    @SecondCountable ℝ T := by
  unfold SecondCountable
  exact (le_of_eq (rationalIntervals_card_eq_weight T hT).symm).trans
    (Cardinal.mk_le_aleph0_iff.2 rationalIntervals_countable.to_subtype)

/-- Engelking 1.1.9. `(R, 𝒪)` is first-countable. -/
theorem natural_firstCountable (T : TopologicalSpace ℝ) (hT : IsNaturalTopology T) :
    @FirstCountable ℝ T := by
  let := T
  have : SecondCountableTopology ℝ := secondCountable_iff.1 (natural_secondCountable T hT)
  exact firstCountable_iff.2 inferInstance

end Engelking
