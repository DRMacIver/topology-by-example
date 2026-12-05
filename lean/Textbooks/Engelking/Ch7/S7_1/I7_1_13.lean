import Engelking.Glossary.Ch7
import Engelking.Ch3.S3_6.I3_6_2
open Set Topology
namespace Engelking

universe u

/-- If `q` and `r` are continuous and `A`, `B` are their zero sets, disjoint sets are completely
separated: the function `|q| / (|q| + |r|)` does the job. -/
private theorem sep_of_zero_sets {X : Type u} [TopologicalSpace X] {A B : Set X} {q r : X → ℝ}
    (hq : Continuous q) (hr : Continuous r) (hA : ∀ x, x ∈ A ↔ q x = 0)
    (hB : ∀ x, x ∈ B ↔ r x = 0) (hd : A ∩ B = ∅) : CompletelySeparated A B := by
  have hnot : ∀ x, |q x| + |r x| ≠ 0 := by
    intro x h
    have h1 : q x = 0 := abs_eq_zero.1 (by linarith [abs_nonneg (q x), abs_nonneg (r x)])
    have h2 : r x = 0 := abs_eq_zero.1 (by linarith [abs_nonneg (q x), abs_nonneg (r x)])
    have hm : x ∈ A ∩ B := ⟨(hA x).2 h1, (hB x).2 h2⟩
    simp [hd] at hm
  have hI : ∀ x, |q x| / (|q x| + |r x|) ∈ Icc (0:ℝ) 1 := by
    intro x
    have ha := abs_nonneg (q x)
    have hb := abs_nonneg (r x)
    have hp : 0 < |q x| + |r x| := lt_of_le_of_ne (add_nonneg ha hb) (Ne.symm (hnot x))
    exact ⟨div_nonneg ha hp.le, (div_le_one hp).2 (le_add_of_nonneg_right hb)⟩
  have hcont : Continuous fun x => |q x| / (|q x| + |r x|) :=
    hq.abs.div (hq.abs.add hr.abs) hnot
  refine ⟨fun x => ⟨_, hI x⟩, hcont.subtype_mk _, ?_, ?_⟩
  · intro x hx
    have hx' : q x = 0 := (hA x).1 hx
    apply Subtype.ext
    simp [hx']
  · intro x hx
    have hx' : r x = 0 := (hB x).1 hx
    have hq0 : |q x| ≠ 0 := abs_ne_zero.2 (fun h => hnot x (by simp [h, hx']))
    apply Subtype.ext
    simp [hx', hq0]

/-- In a normal space, two disjoint closed sets are completely separated (Urysohn). -/
private theorem sep_of_closed_of_normal {X : Type u} [TopologicalSpace X] (hN : IsNormalSpace X)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hd : A ∩ B = ∅) :
    CompletelySeparated A B := by
  have : NormalSpace X := (isNormalSpace_iff.1 hN).2
  obtain ⟨f, hs0, ht1, hf⟩ :=
    exists_continuous_zero_one_of_isClosed hA hB (Set.disjoint_iff_inter_eq_empty.2 hd)
  refine ⟨fun x => ⟨f x, hf x⟩, f.continuous.subtype_mk _, fun y hy => Subtype.ext ?_,
    fun y hy => Subtype.ext ?_⟩
  · simpa using hs0 hy
  · simpa using ht1 hy

/-- Membership in `C ∩ {b | 1/2 ≤ c b}` (with `C = p⁻¹' {0}`) is the vanishing of a sum of two
nonnegative terms. -/
private theorem mem_inter_iff_sum_zero {X : Type u} (p c : X → ℝ) (C : Set X)
    (hC : C = p ⁻¹' {0}) (a : X) :
    a ∈ C ∩ {b | (1/2:ℝ) ≤ c b} ↔ |p a| + max (1/2 - c a) 0 = 0 := by
  subst hC
  constructor
  · rintro ⟨h1, h2⟩
    have h1' : p a = 0 := h1
    have h2' : (1/2:ℝ) ≤ c a := h2
    rw [h1', abs_zero, zero_add, max_eq_right (show 1/2 - c a ≤ (0:ℝ) by linarith)]
  · intro h
    have hm : 0 ≤ max (1/2 - c a) 0 := le_max_right _ _
    have hl : 1/2 - c a ≤ max (1/2 - c a) 0 := le_max_left _ _
    have hp0 : |p a| = 0 := by linarith [abs_nonneg (p a)]
    exact ⟨abs_eq_zero.1 hp0, show (1/2:ℝ) ≤ c a by linarith⟩

/-- If a point of `βX` lies in the closures of `σ[A]` and `σ[B]`, and disjoint `A`, `B` are
completely separated, this is impossible (Corollary 3.6.2); so `A ∩ B` is nonempty. -/
private theorem inter_nonempty_of_mem_closure {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {A B : Set X} (hsep : A ∩ B = ∅ → CompletelySeparated A B)
    {p : StoneCech X} (hA : p ∈ closure (stoneCechUnit '' A))
    (hB : p ∈ closure (stoneCechUnit '' B)) : (A ∩ B).Nonempty := by
  by_contra hne
  rw [Set.not_nonempty_iff_eq_empty] at hne
  have hcs := hsep hne
  have hdisj := beta_closure_disjoint_of_completelySeparated hX A B hcs
  have hm : p ∈ closure ((betaCompactification X hX).c '' A) ∩
      closure ((betaCompactification X hX).c '' B) := ⟨hA, hB⟩
  rw [hdisj] at hm
  exact hm

/-- Engelking 7.1.13. For open subsets `U`, `V` of a Tychonoff space `X`, the operator `Ex` takes
the intersection to the intersection: `Ex (U ∩ V) = Ex U ∩ Ex V`. -/
theorem ex_inter_eq_inter_ex {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) :
    Ex (U ∩ V) = Ex U ∩ Ex V := by
  have _ := hX
  have _ := hU
  have _ := hV
  unfold Ex
  rw [compl_inter, Set.image_union, closure_union, compl_union]

/-- Engelking 7.1.13. For open subsets `U`, `V` of a Tychonoff space `X`, the union of the
`Ex`-images is contained in the `Ex`-image of the union: `Ex U ∪ Ex V ⊆ Ex (U ∪ V)`. -/
theorem ex_union_subset_ex_union {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) :
    Ex U ∪ Ex V ⊆ Ex (U ∪ V) := by
  have _ := hX
  have _ := hU
  have _ := hV
  exact Set.union_subset (Ex_mono Set.subset_union_left) (Ex_mono Set.subset_union_right)

/-- Engelking 7.1.13. For open subsets `U`, `V` of a Tychonoff space `X` which are both functionally
open, or in which `X` is normal, the operator `Ex` takes the union to the union:
`Ex (U ∪ V) = Ex U ∪ Ex V`. -/
theorem ex_union_eq_union_ex_of_functionallyOpen_or_normal {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : (IsFunctionallyOpen U ∧ IsFunctionallyOpen V) ∨ IsNormalSpace X) :
    Ex (U ∪ V) = Ex U ∪ Ex V := by
  have key : closure (stoneCechUnit '' Uᶜ) ∩ closure (stoneCechUnit '' Vᶜ) ⊆
      closure (stoneCechUnit '' (Uᶜ ∩ Vᶜ)) := by
    rintro x ⟨hxA, hxB⟩
    rw [mem_closure_iff]
    intro G hG hxG
    -- Urysohn function on `βX`: zero off `G`, one at `x`.
    obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hG.isClosed_compl
      isClosed_singleton (disjoint_singleton_right.2 (fun h => h hxG))
    have hfs : Continuous fun a : X => f (stoneCechUnit a) :=
      f.continuous.comp continuous_stoneCechUnit
    have h1 : f x = 1 := by simpa using hf1 (Set.mem_singleton x)
    have hWo : IsOpen {y : StoneCech X | (1/2:ℝ) < f y} :=
      isOpen_lt continuous_const f.continuous
    have hxW : x ∈ {y : StoneCech X | (1/2:ℝ) < f y} := by
      show (1/2:ℝ) < f x
      rw [h1]; norm_num
    -- `x` lies in the closures of `U^c ∩ F` and `V^c ∩ F`, where `F = {1/2 ≤ f}`.
    have hxA' : x ∈ closure (stoneCechUnit ''
        (Uᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)})) := by
      refine closure_mono ?_ (hWo.inter_closure
        (show x ∈ {y : StoneCech X | (1/2:ℝ) < f y} ∩ closure (stoneCechUnit '' Uᶜ) from
          ⟨hxW, hxA⟩))
      rintro y ⟨hyW, a, ha, rfl⟩
      exact ⟨a, ⟨ha, le_of_lt (show (1/2:ℝ) < f (stoneCechUnit a) from hyW)⟩, rfl⟩
    have hxB' : x ∈ closure (stoneCechUnit ''
        (Vᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)})) := by
      refine closure_mono ?_ (hWo.inter_closure
        (show x ∈ {y : StoneCech X | (1/2:ℝ) < f y} ∩ closure (stoneCechUnit '' Vᶜ) from
          ⟨hxW, hxB⟩))
      rintro y ⟨hyW, a, ha, rfl⟩
      exact ⟨a, ⟨ha, le_of_lt (show (1/2:ℝ) < f (stoneCechUnit a) from hyW)⟩, rfl⟩
    -- The sets `U^c ∩ F`, `V^c ∩ F` are functionally closed (or closed in a normal space), so
    -- disjointness forces complete separation.
    have hsepT : (Uᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)}) ∩
        (Vᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)}) = ∅ →
        CompletelySeparated (Uᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)})
          (Vᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)}) := by
      intro hdisj
      rcases hUV with ⟨hUf, hVf⟩ | hN
      · obtain ⟨p, hp, hpU⟩ := isFunctionallyClosed_iff_exists_real.1 hUf
        obtain ⟨q, hq, hqV⟩ := isFunctionallyClosed_iff_exists_real.1 hVf
        have hc1 : Continuous (fun a : X => |p a| + max (1/2 - f (stoneCechUnit a)) 0) :=
          hp.abs.add ((continuous_const.sub hfs).max continuous_const)
        have hc2 : Continuous (fun a : X => |q a| + max (1/2 - f (stoneCechUnit a)) 0) :=
          hq.abs.add ((continuous_const.sub hfs).max continuous_const)
        exact sep_of_zero_sets hc1 hc2
          (fun a => mem_inter_iff_sum_zero p (fun a => f (stoneCechUnit a)) Uᶜ hpU a)
          (fun a => mem_inter_iff_sum_zero q (fun a => f (stoneCechUnit a)) Vᶜ hqV a) hdisj
      · have hAc : IsClosed (Uᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)}) :=
          hU.isClosed_compl.inter (isClosed_le continuous_const hfs)
        have hBc : IsClosed (Vᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)}) :=
          hV.isClosed_compl.inter (isClosed_le continuous_const hfs)
        exact sep_of_closed_of_normal hN hAc hBc hdisj
    obtain ⟨a, ha⟩ := inter_nonempty_of_mem_closure hX hsepT hxA' hxB'
    have hfa : (1/2:ℝ) ≤ f (stoneCechUnit a) := ha.1.2
    have hσG : stoneCechUnit a ∈ G := by
      by_contra hnG
      have h0 : f (stoneCechUnit a) = 0 := by simpa using hf0 hnG
      linarith
    exact ⟨stoneCechUnit a, ⟨hσG, a, ⟨ha.1.1, ha.2.1⟩, rfl⟩⟩
  refine Set.Subset.antisymm ?_
    (Set.union_subset (Ex_mono Set.subset_union_left) (Ex_mono Set.subset_union_right))
  have e1 : Ex (U ∪ V) = (closure (stoneCechUnit '' (Uᶜ ∩ Vᶜ)))ᶜ := by
    unfold Ex
    rw [compl_union]
  have e2 : Ex U ∪ Ex V = (closure (stoneCechUnit '' Uᶜ) ∩ closure (stoneCechUnit '' Vᶜ))ᶜ := by
    unfold Ex
    rw [compl_inter]
  rw [e1, e2]
  exact compl_subset_compl.2 key

end Engelking
