/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.RuledViews
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LayerOrders
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Analysis.Real.OfDigits
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Sequentially compact spaces from hidden binary digits

Let `I` be an uncountable set. To every nonempty finite sequence in `I` we assign a pair `(a, b)` of
points of the Cantor set. The rule prescribes the pair `(0, a')` if `(a', b')` is the pair of the
sequence without its first term, and `(0, u)` for sequences of length one, where `u` is a root
value. We consider the families of pairs that follow this rule outside a countable set.

The sum of the ternary numbers with the digits of `a` and `b` gives a function of a pair with values
in the unit interval. It is surjective, but for fixed `a` its values form a Cantor set. The topology
of pointwise convergence of these sums makes our set of families a connected and locally connected
space. All its paths are constant, because along a path the first member `a` of each pair is
constant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.HiddenTree

/-- The Cantor set. -/
abbrev Cantor : Type := ℕ → Bool

/-- The zero sequence. -/
abbrev zero : Cantor := fun _ ↦ false

/-- The rule on the nonempty finite sequences in `I`. -/
@[simps!]
def rule (I : Type) : Rule (I × List I) Cantor (Cantor × Cantor) :=
  .tree I (fun u ↦ (zero, u)) fun z ↦ (zero, z.1)

/-! ### Sums of digits -/

/-- The sum of two binary digits as a ternary digit. -/
def digit : Bool → Bool → Fin 3
  | false, false => 0
  | true, false => 1
  | false, true => 1
  | true, true => 2

/-- The number in the unit interval whose ternary digits are the sums of the digits of two points of
the Cantor set. -/
noncomputable def sum (z : Cantor × Cantor) : unitInterval :=
  ⟨Real.ofDigits fun n ↦ digit (z.1 n) (z.2 n), Real.ofDigits_nonneg _, Real.ofDigits_le_one _⟩

/-- The sum is continuous. -/
theorem continuous_sum : Continuous sum := by
  refine Continuous.subtype_mk (Real.continuous_ofDigits.comp (continuous_pi fun n ↦ ?_)) _
  have h : Continuous fun p : Bool × Bool ↦ digit p.1 p.2 := continuous_of_discreteTopology
  have h' : Continuous fun z : Cantor × Cantor ↦ (z.1 n, z.2 n) :=
    ((continuous_apply n).comp continuous_fst).prodMk ((continuous_apply n).comp continuous_snd)
  exact h.comp h'

/-- Every number in the unit interval is such a sum. -/
theorem surjective_sum : Function.Surjective sum := by
  rintro ⟨x, hx⟩
  obtain ⟨d, -, hd⟩ := Real.ofDigits_SurjOn (b := 3) (by norm_num) hx
  refine ⟨(fun n ↦ decide (d n = 2), fun n ↦ decide (d n ≠ 0)), Subtype.ext ?_⟩
  refine (congrArg Real.ofDigits (funext fun n ↦ ?_)).trans hd
  dsimp only
  generalize d n = i
  fin_cases i <;> rfl

/-- The sum with a fixed first member is an injective function of the second one. -/
theorem sum_injective (a : Cantor) : Function.Injective fun b ↦ sum (a, b) := by
  have key (b : Cantor) : ((sum (a, b) : unitInterval) : ℝ) =
      (cantorFunction (1 / 3) a + cantorFunction (1 / 3) b) / 3 := by
    have hs (f : Cantor) := summable_cantor_function f (c := 1 / 3) (by norm_num) (by norm_num)
    rw [cantorFunction, cantorFunction, ← (hs a).tsum_add (hs b), ← tsum_div_const]
    refine tsum_congr fun n ↦ ?_
    simp only [Real.ofDigitsTerm, cantorFunctionAux]
    cases a n <;> cases b n <;> simp [digit, pow_succ] <;> ring
  intro b b' h
  refine cantorFunction_injective (c := 1 / 3) (by norm_num) (by norm_num) ?_
  have h' := congrArg (Subtype.val : unitInterval → ℝ) h
  simp only [key] at h'
  linarith

/-! ### Children -/

variable {I : Type}

/-- There are uncountably many sequences of length one. -/
theorem not_countable_roots [Uncountable I] :
    ¬{t : I × List I | (rule I).parent t = none}.Countable := fun h ↦
  not_countable_univ (α := I) ((h.preimage (f := fun i ↦ (i, []))
    fun _ _ h ↦ congrArg Prod.fst h).mono fun _ _ ↦ rfl)

/-- Countably many points follow the rule at some child of a given index. -/
theorem exists_child [Uncountable I] {C : Set (rule I).Point} (hC : C.Countable) (t : I × List I) :
    ∃ j, ∀ x ∈ C, x.val (j, t.1 :: t.2) = (zero, (x.val t).1) := by
  have hD : (⋃ x ∈ C, {t | x.val t ≠ (rule I).expected x.root x.val t}).Countable :=
    hC.biUnion fun x _ ↦ x.countable
  by_contra! h
  refine not_countable_univ (α := I) ((hD.preimage (f := fun j ↦ (j, t.1 :: t.2))
    fun _ _ h ↦ congrArg Prod.fst h).mono fun j _ ↦ ?_)
  obtain ⟨x, hx, hxt⟩ := h j
  exact mem_biUnion hx hxt

/-- Countably many points follow the rule at some sequence of length one. -/
theorem exists_start [Uncountable I] {C : Set (rule I).Point} (hC : C.Countable) :
    ∃ j, ∀ x ∈ C, x.val (j, []) = (zero, x.root) := by
  have hD : (⋃ x ∈ C, {t | x.val t ≠ (rule I).expected x.root x.val t}).Countable :=
    hC.biUnion fun x _ ↦ x.countable
  by_contra! h
  refine not_countable_univ (α := I) ((hD.preimage (f := fun j ↦ (j, []))
    fun _ _ h ↦ congrArg Prod.fst h).mono fun j _ ↦ ?_)
  obtain ⟨x, hx, hxt⟩ := h j
  exact mem_biUnion hx hxt

/-- The number of points. -/
theorem mk_point {κ : Cardinal} (hκ : κ ^ ℵ₀ = κ) (hc : 𝔠 ≤ κ) (hI : #I ≤ κ) :
    #(rule I).Point ≤ κ := by
  have hC : #Cantor ≤ κ := by simpa using hc
  refine Rule.Point.mk_le hκ ?_ hC ?_ ((nat_lt_continuum 2).le.trans hc)
  · rw [mk_prod, lift_id, lift_id]
    have hω : ℵ₀ ≤ κ := aleph0_le_continuum.trans hc
    exact (mul_le_mul' hI ((mk_list_le_max I).trans (max_le hω hI))).trans (mul_eq_self hω).le
  · rw [mk_prod]
    simp only [lift_id]
    exact (mul_le_mul' hC hC).trans (mul_eq_self (aleph0_le_continuum.trans hc)).le

/-! ### The connected space -/

/-- The families of pairs with the topology of pointwise convergence of the sums. -/
abbrev Sums (I : Type) : Type := (rule I).View sum

variable [Uncountable I]

/-- A family is determined by its sums. -/
theorem coord_injective :
    Function.Injective (Rule.View.coord : Sums I → I × List I → unitInterval) := by
  intro x y hxy
  have hC : ({x, y} : Set (rule I).Point).Countable := (countable_singleton y).insert x
  have ha (t : I × List I) : (x.val t).1 = (y.val t).1 := by
    obtain ⟨j, hj⟩ := exists_child hC t
    have h : sum (x.val _) = sum (y.val _) := congrFun hxy (j, t.1 :: t.2)
    rw [hj x (.inl rfl), hj y (.inr rfl)] at h
    exact sum_injective _ h
  refine Rule.Point.ext ?_ (funext fun t ↦ Prod.ext (ha t) ?_)
  · obtain ⟨j, hj⟩ := exists_start hC
    have h : sum (x.val _) = sum (y.val _) := congrFun hxy (j, [])
    rw [hj x (.inl rfl), hj y (.inr rfl)] at h
    exact sum_injective _ h
  · have h : sum ((x.val t).1, (x.val t).2) = sum ((y.val t).1, (y.val t).2) := congrFun hxy t
    rw [ha t] at h
    exact sum_injective _ h

/-- The sums embed the space in a power of the unit interval. -/
theorem isEmbedding_coord : IsEmbedding (Rule.View.coord : Sums I → I × List I → unitInterval) :=
  ⟨Rule.View.isInducing_coord, coord_injective⟩

/-- The space is completely regular and Hausdorff. -/
instance : T35Space (Sums I) := isEmbedding_coord.t35Space

/-- A function from the unit interval to the Cantor set is constant if it preserves limits of
sequences. -/
theorem eq_of_seqContinuous {f : unitInterval → Cantor} (hf : SeqContinuous f)
    (r s : unitInterval) : f r = f s :=
  (isPreconnected_range hf.continuous).subsingleton (mem_range_self r) (mem_range_self s)

/-- Paths are constant. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace (Sums I) := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  have hγ (t : I × List I) : Continuous fun s ↦ (γ s).coord t :=
    (continuous_apply t).comp (Rule.View.isInducing_coord.continuous.comp γ.continuous)
  have h0 : IsClosedEmbedding fun b ↦ sum (zero, b) :=
    (continuous_sum.comp (continuous_const.prodMk continuous_id)).isClosedEmbedding
      (sum_injective _)
  have ha (t : I × List I) (r s : unitInterval) : ((γ r).val t).1 = ((γ s).val t).1 := by
    refine eq_of_seqContinuous (f := fun s ↦ ((γ s).val t).1) (fun p s hp ↦ ?_) r s
    obtain ⟨j, hj⟩ := exists_child ((countable_range fun n ↦ γ (p n)).insert (γ s)) t
    refine h0.isInducing.tendsto_nhds_iff.2 ?_
    have h := ((hγ (j, t.1 :: t.2)).tendsto s).comp hp
    have hs : (γ s).coord (j, t.1 :: t.2) = _ := congrArg sum (hj _ (.inl rfl))
    rw [hs] at h
    exact h.congr fun n ↦ congrArg sum (hj _ (.inr ⟨n, rfl⟩))
  have hb (t : I × List I) (r s : unitInterval) : (γ r).coord t = (γ s).coord t := by
    let a := ((γ 0).val t).1
    have h1 : IsClosedEmbedding fun b ↦ sum (a, b) :=
      (continuous_sum.comp (continuous_const.prodMk continuous_id)).isClosedEmbedding
        (sum_injective _)
    have he (s) : (γ s).coord t = sum (a, ((γ s).val t).2) :=
      congrArg sum (Prod.ext (ha t s 0) rfl)
    have hc : Continuous fun s ↦ ((γ s).val t).2 :=
      h1.isInducing.continuous_iff.2 ((hγ t).congr he)
    rw [he, he, eq_of_seqContinuous hc.seqContinuous r s]
  have := coord_injective (funext fun t ↦ hb t 0 1)
  rwa [γ.source, γ.target] at this

/-! ### The layered topology -/

/-- The space of families with the layered topology. -/
abbrev Space (I : Type) {P : Type} (e : ℕ → P) (o : P) : Type :=
  Layered (Rule.View.layer (Rule.label e o) : Sums I → P)

variable {P : Type} {e : ℕ → P} {o : P}

omit [Uncountable I] in
/-- The layers are dense. -/
theorem denseLayers (he : Function.Surjective e) :
    DenseLayers (Rule.View.layer (Rule.label e o) : Sums I → P) :=
  Rule.View.denseLayers surjective_sum (Rule.label_surjective he)

/-- The unit interval is uncountable. -/
theorem uncountable_unitInterval : Uncountable unitInterval := by
  refine ⟨fun h ↦ ?_⟩
  have h' : (Icc (0 : ℝ) 1).Countable := h
  rw [← le_aleph0_iff_set_countable, mk_Icc_real zero_lt_one] at h'
  exact h'.not_gt aleph0_lt_continuum

omit [Uncountable I] in
/-- The space is sequentially compact. -/
theorem seqCompactSpace [Preorder P] (ho : ∀ p, o ≤ p) : SeqCompactSpace (Space I e o) :=
  Rule.View.seqCompactSpace (continuous_const.prodMk continuous_id)
    (continuous_const.prodMk continuous_fst) continuous_sum (Rule.eventually_label_le ho)

/-- The space is connected. -/
theorem preconnectedSpace [Preorder P] (he : Function.Surjective e) (ho : ∀ p, o ≤ p) :
    PreconnectedSpace (Space I e o) :=
  have := uncountable_unitInterval
  Rule.View.preconnectedSpace surjective_sum (Rule.label_surjective he) ho

/-- The space is locally connected. -/
theorem locallyConnectedSpace [Preorder P] (he : Function.Surjective e) :
    LocallyConnectedSpace (Space I e o) :=
  have := uncountable_unitInterval
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  Rule.View.locallyConnectedSpace surjective_sum (Rule.label_surjective he)

/-- No countable set has a totally disconnected complement. -/
theorem not_hasCountableDispersionSet [Preorder P] (he : Function.Surjective e) :
    ¬HasCountableDispersionSet (Space I e o) :=
  have := uncountable_unitInterval
  Rule.View.not_hasCountableDispersionSet surjective_sum (Rule.label_surjective he)

/-- Paths in the layered topology are constant. -/
theorem totallyPathDisconnectedSpace_layered [Preorder P] :
    TotallyPathDisconnectedSpace (Space I e o) :=
  ⟨fun _ _ h ↦ Layered.base_injective
    (totallyPathDisconnectedSpace.eq_of_joined _ _ (h.map Layered.continuous_base))⟩

omit [Uncountable I] in
/-- The countable chain condition. -/
theorem ccc [Preorder P] [Countable P] (he : Function.Surjective e) :
    ∀ S : Set (Set (Space I e o)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  have := denseLayers (I := I) (o := o) he
  DenseLayers.ccc (Rule.View.ccc surjective_sum)

/-- The space is not separable. -/
theorem not_separableSpace [Preorder P] : ¬SeparableSpace (Space I e o) := fun _ ↦
  Rule.View.not_separableSpace (ρ := rule I) surjective_sum not_countable_roots
    ((Layered.equiv (Rule.View.layer (Rule.label e o) : Sums I → P)).surjective.denseRange
      |>.separableSpace Layered.continuous_base)

/-- The space is not countably tight. -/
theorem not_countablyTightSpace [Preorder P] : ¬CountablyTightSpace (Space I e o) := by
  obtain ⟨u, w, hne, h⟩ := Rule.exists_label_eq (e := e) (o := o)
  exact Rule.View.not_countablyTightSpace not_countable_roots h.le
    fun h' ↦ hne (sum_injective _ h')

/-- The space is semiregular if the order is separative. -/
theorem semiregularSpace [Preorder P] (he : Function.Surjective e)
    (hP : ∀ p q : P, ¬p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬r ≤ s) : SemiregularSpace (Space I e o) :=
  have := denseLayers (I := I) (o := o) he
  DenseLayers.semiregularSpace hP

/-- The number of points is the number of indices if this is a sufficiently large power. -/
theorem mk_space (hc : 𝔠 ≤ #I) (hI : #I ^ ℵ₀ = #I) : #(Space I e o) = #I := by
  classical
  have : Nonempty I := inferInstance
  refine (mk_congr (Layered.equiv _)).trans (le_antisymm (mk_point hI hc le_rfl) ?_)
  let x (i : I) : (rule I).Point := .ofFill (countable_singleton (i, [])) zero
    fun _ ↦ (zero, fun _ ↦ true)
  have h1 (i : I) : (x i).val (i, []) = (zero, fun _ ↦ true) := (rule I).fill_of_mem rfl
  have h2 (i j : I) (h : j ≠ i) : (x i).val (j, []) = (zero, zero) :=
    (rule I).fill_of_notMem (by simpa using h)
  refine mk_le_of_injective (f := x) fun i j h ↦ by_contra fun hn ↦ ?_
  have h3 := (h1 i).symm.trans ((congrArg (fun x ↦ x.val (i, [])) h).trans (h2 j i hn))
  simpa using congrFun (congrArg Prod.snd h3) 0

end TopologyByExample.HiddenTree
