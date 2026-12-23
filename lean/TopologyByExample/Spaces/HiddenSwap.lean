/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HiddenTree
public import TopologyByExample.Operators.LayeredPairs

/-!
# A strongly connected space from hidden binary digits

We assign a pair `(a, b)` of points of the Cantor set to every nonempty finite sequence in an
uncountable set `I`, and consider the families that follow a rule outside a countable set. The rule
prescribes `(0, a')` for a sequence of length at least two, where `(a', b')` is the pair of the
sequence without its first term, and `(u + w, u)` for a sequence of length one, where `(u, w)` is a
pair of root values. The sums are taken modulo `2` in each digit. The topology is that of pointwise
convergence of the second members.

Replacing every pair `(a, b)` by `(a, b + a)` and exchanging the root values gives an involution of
the set of families. It is not continuous, but it commutes with the limits of the sequences that we
need. The orbits form a strongly connected, locally connected and sequentially compact space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.HiddenSwap

open HiddenTree Rule.View

/-- The sum modulo `2` in each digit. -/
def add (a b : Cantor) : Cantor := fun n ↦ a n ^^ b n

/-- Adding the same element twice changes nothing. -/
@[simp] theorem add_add (a b : Cantor) : add (add b a) a = b := by
  funext n; simp [add]

/-- The zero sequence is neutral. -/
@[simp] theorem add_zero (a : Cantor) : add a zero = a := by
  funext n; simp [add]

/-- Adding the same element twice on the left changes nothing. -/
theorem add_left (a b : Cantor) : add a (add a b) = b := by
  funext n; simp [add]

/-- The addition is commutative. -/
theorem add_comm (a b : Cantor) : add a b = add b a := by
  funext n; simp [add, Bool.xor_comm]

/-- The addition is continuous. -/
theorem continuous_add : Continuous fun z : Cantor × Cantor ↦ add z.1 z.2 := by
  refine continuous_pi fun n ↦ ?_
  have h : Continuous fun p : Bool × Bool ↦ (p.1 ^^ p.2) := continuous_of_discreteTopology
  have h' : Continuous fun z : Cantor × Cantor ↦ (z.1 n, z.2 n) :=
    ((continuous_apply n).comp continuous_fst).prodMk ((continuous_apply n).comp continuous_snd)
  exact h.comp h'

/-- The rule on the nonempty finite sequences in `I`. -/
@[simps!]
def rule (I : Type) : Rule (I × List I) (Cantor × Cantor) (Cantor × Cantor) :=
  .tree I (fun r ↦ (add r.1 r.2, r.1)) fun z ↦ (zero, z.1)

/-- The families with the topology of pointwise convergence of the second members. -/
abbrev Seconds (I : Type) : Type := (rule I).View (Prod.snd : Cantor × Cantor → Cantor)

variable {I : Type}

/-- The involution of the values. -/
def flip (z : Cantor × Cantor) : Cantor × Cantor := (z.1, add z.2 z.1)

/-- The map of the values is an involution. -/
@[simp] theorem flip_flip (z : Cantor × Cantor) : flip (flip z) = z :=
  Prod.ext rfl (add_add _ _)

/-- The rule prescribes the images of the values for the exchanged root values. -/
theorem expected_swap (r : Cantor × Cantor) (f : I × List I → Cantor × Cantor) (t : I × List I) :
    (rule I).expected r.swap (flip ∘ f) t = flip ((rule I).expected r f t) := by
  obtain ⟨i, _ | ⟨j, l⟩⟩ := t
  · refine Prod.ext (add_comm _ _) ?_
    exact (add_left r.1 r.2).symm
  · exact Prod.ext rfl (add_zero _).symm

/-- The involution of the families. -/
def swap (x : Seconds I) : Seconds I where
  root := x.root.swap
  val := flip ∘ x.val
  countable := by
    refine x.countable.mono fun t ht ↦ ?_
    exact fun (h : x.val t = _) ↦ ht ((congrArg flip h).trans (expected_swap _ _ t).symm)

/-- The map of the families is an involution. -/
@[simp] theorem swap_swap (x : Seconds I) : swap (swap x) = x :=
  Rule.Point.ext rfl (funext fun _ ↦ flip_flip _)

variable {P : Type} (e : ℕ → P) (o : P)

/-- The label of a family is given by the first root value. -/
noncomputable def level : Seconds I → P := layer fun r ↦ Rule.label e o r.1

variable {e o}

/-- Every element occurs as a label. -/
theorem label_surjective (he : Function.Surjective e) :
    Function.Surjective fun r : Cantor × Cantor ↦ Rule.label e o r.1 :=
  (Rule.label_surjective he).comp Prod.fst_surjective

/-- The first member is the second member at some child. -/
theorem exists_child [Uncountable I] {C : Set (rule I).Point} (hC : C.Countable) (t : I × List I) :
    ∃ j, ∀ x ∈ C, x.val (j, t.1 :: t.2) = (zero, (x.val t).1) := by
  have hD : (⋃ x ∈ C, {t | x.val t ≠ (rule I).expected x.root x.val t}).Countable :=
    hC.biUnion fun x _ ↦ x.countable
  by_contra! h
  refine not_countable_univ (α := I) ((hD.preimage (f := fun j ↦ (j, t.1 :: t.2))
    fun _ _ h ↦ congrArg Prod.fst h).mono fun j _ ↦ ?_)
  obtain ⟨x, hx, hxt⟩ := h j
  exact mem_biUnion hx hxt

/-- Countably many families follow the rule at some sequence of length one. -/
theorem exists_start [Uncountable I] {C : Set (rule I).Point} (hC : C.Countable) :
    ∃ j, ∀ x ∈ C, x.val (j, []) = (add x.root.1 x.root.2, x.root.1) := by
  have hD : (⋃ x ∈ C, {t | x.val t ≠ (rule I).expected x.root x.val t}).Countable :=
    hC.biUnion fun x _ ↦ x.countable
  by_contra! h
  refine not_countable_univ (α := I) ((hD.preimage (f := fun j ↦ (j, []))
    fun _ _ h ↦ congrArg Prod.fst h).mono fun j _ ↦ ?_)
  obtain ⟨x, hx, hxt⟩ := h j
  exact mem_biUnion hx hxt

/-- A family is determined by its second members. -/
theorem coord_injective [Uncountable I] : Function.Injective (coord : Seconds I → _) := by
  intro x y hxy
  have hC : ({x, y} : Set (rule I).Point).Countable := (countable_singleton y).insert x
  have hv (t : I × List I) : x.val t = y.val t := by
    refine Prod.ext ?_ (congrFun hxy t)
    obtain ⟨j, hj⟩ := exists_child hC t
    have h : (x.val _).2 = (y.val _).2 := congrFun hxy (j, t.1 :: t.2)
    rwa [hj x (.inl rfl), hj y (.inr rfl)] at h
  refine Rule.Point.ext ?_ (funext hv)
  obtain ⟨j, hj⟩ := exists_start hC
  have h := hv (j, [])
  rw [hj x (.inl rfl), hj y (.inr rfl)] at h
  obtain ⟨h1, h2 : x.root.1 = y.root.1⟩ := Prod.ext_iff.1 h
  refine Prod.ext h2 ?_
  have h3 := congrArg (add x.root.1) h1
  simp only at h3
  rwa [add_left, h2, add_left] at h3

/-- The second members embed the space in a power of the Cantor set. -/
theorem isEmbedding_coord [Uncountable I] : IsEmbedding (coord : Seconds I → _) :=
  ⟨isInducing_coord, coord_injective⟩

/-- The space of families is Hausdorff. -/
instance [Uncountable I] : T2Space (Seconds I) := isEmbedding_coord.t2Space

/-- The space of families is regular. -/
instance : RegularSpace (Seconds I) := isInducing_coord.regularSpace

/-- Every point of the Cantor set is a second member. -/
theorem surjective_snd : Function.Surjective (Prod.snd : Cantor × Cantor → Cantor) :=
  Prod.snd_surjective

/-- There are families with given labels and with given second members at finitely many indices
such that the same holds for the image under the involution. They can be chosen outside a countable
set. -/
theorem exists_swap [Uncountable I] (he : Function.Surjective e) (U V : Set (Seconds I))
    (hU : IsOpen U) (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty) (p q : P)
    {D : Set (Seconds I)} (hD : D.Countable) :
    ∃ x ∈ U, swap x ∈ V ∧ level e o x = p ∧ level e o (swap x) = q ∧ x ∉ D := by
  classical
  obtain ⟨W, hW, rfl⟩ := isInducing_coord.isOpen_iff.1 hU
  obtain ⟨W', hW', rfl⟩ := isInducing_coord.isOpen_iff.1 hV
  obtain ⟨y, hy⟩ := hUn
  obtain ⟨z, hz⟩ := hVn
  obtain ⟨s, A, hA, hs⟩ := isOpen_pi_iff.1 hW _ hy
  obtain ⟨s', A', hA', hs'⟩ := isOpen_pi_iff.1 hW' _ hz
  obtain ⟨u, rfl⟩ := Rule.label_surjective (o := o) he p
  obtain ⟨w, rfl⟩ := Rule.label_surjective (o := o) he q
  have hc : (↑s ∪ ↑s' : Set (I × List I)).Countable := s.countable_toSet.union s'.countable_toSet
  obtain ⟨i, hi⟩ : ∃ i, i ∉ (↑s ∪ ↑s' : Set (I × List I)) := by
    by_contra! h
    exact not_countable_univ (hc.mono fun i _ ↦ h i)
  obtain ⟨c, hcD⟩ : ∃ c, c ∉ (fun x ↦ coord x i) '' D := by
    by_contra! h
    have : Uncountable Cantor := by
      rw [← not_countable_iff, ← mk_le_aleph0_iff, not_le]
      simpa using aleph0_lt_continuum
    exact not_countable_univ ((hD.image fun x ↦ coord x i).mono fun a _ ↦ h a)
  let g : I × List I → Cantor × Cantor :=
    fun t ↦ if t = i then (zero, c) else (add (y.coord t) (z.coord t), y.coord t)
  let x : Seconds I := .ofFill (hc.insert i) (u, w) g
  have hx (t : I × List I) (ht : t ∈ (↑s ∪ ↑s' : Set (I × List I))) :
      x.val t = (add (y.coord t) (z.coord t), y.coord t) := by
    have h : t ≠ i := fun h ↦ hi (h ▸ ht)
    exact ((rule I).fill_of_mem (mem_insert_of_mem i ht)).trans (by simp only [g, h, ite_false])
  refine ⟨x, hs fun t ht ↦ ?_, hs' fun t ht ↦ ?_, rfl, rfl, fun h ↦ hcD ⟨x, h, ?_⟩⟩
  · change (x.val t).2 ∈ A t
    rw [hx t (.inl ht)]
    exact (hA t ht).2
  · change add (x.val t).2 (x.val t).1 ∈ A' t
    rw [hx t (.inr ht), add_left]
    exact (hA' t ht).2
  · have h : x.val i = g i := (rule I).fill_of_mem (mem_insert i _)
    exact (congrArg Prod.snd h).trans (by simp only [g, ite_true])

variable [PartialOrder P]

/-- The pairing of the families with their images under the involution. -/
noncomputable def pairing [Uncountable I] (he : Function.Surjective e) :
    Pairing (Layered (level (I := I) e o)) where
  partner x := ⟨swap x.base⟩
  partner_partner x := congrArg Layered.mk (swap_swap _)
  dense U V hU hV hUn hVn := by
    obtain ⟨x, hx⟩ := hUn
    obtain ⟨y, hy⟩ := hVn
    obtain ⟨A, hA, hxA, hAU⟩ := hU x hx
    obtain ⟨B, hB, hyB, hBV⟩ := hV y hy
    obtain ⟨z, hzA, hzB, h1, h2, -⟩ := exists_swap (o := o) he A B hA hB ⟨_, hxA⟩ ⟨_, hyB⟩
      (level e o x.base) (level e o y.base) countable_empty
    exact ⟨⟨z⟩, hAU _ hzA h1.ge, hBV _ hzB h2.ge⟩

/-- The space of orbits. -/
abbrev Orbits (I : Type) [Uncountable I] (he : Function.Surjective e) (o : P) : Type :=
  Paired (pairing (I := I) (o := o) he)

variable [Uncountable I] {he : Function.Surjective e}

/-- The space of orbits is sequentially compact. -/
theorem seqCompactSpace (ho : ∀ p, o ≤ p) : SeqCompactSpace (Orbits I he o) := by
  refine ⟨fun q _ ↦ ?_⟩
  choose x hx using fun n ↦ Paired.mk_surjective (q n)
  have h0 : Continuous (rule I).start := continuous_add.prodMk continuous_fst
  have h1 : Continuous (rule I).next := continuous_const.prodMk continuous_fst
  obtain ⟨y, φ, hφ, hr, hy⟩ := Rule.Point.exists_subseq h0 h1 fun n ↦ (x n).base
  refine ⟨Paired.mk _ ⟨y⟩, trivial, φ, hφ, fun A hA ↦ ?_⟩
  obtain ⟨U, hU, hyU, hUA⟩ := Paired.mem_nhds_iff.1 hA
  obtain ⟨hU1, hU2⟩ := Paired.mk_mem_inside.1 hyU
  have key (z : Seconds I) (c : ℕ → Seconds I) (hz : (⟨z⟩ : Layered (level (I := I) e o)) ∈ U)
      (hcr : Tendsto (fun n ↦ (c n).root) atTop (𝓝 z.root))
      (hc : ∀ t, Tendsto (fun n ↦ (c n).coord t) atTop (𝓝 (z.coord t))) :
      ∀ᶠ n in atTop, (⟨c n⟩ : Layered (level (I := I) e o)) ∈ U := by
    obtain ⟨V, hV, hzV, hVU⟩ := hU _ hz
    have h2 : Tendsto c atTop (𝓝 z) := isInducing_coord.tendsto_nhds_iff.2 (tendsto_pi_nhds.2 hc)
    filter_upwards [h2.eventually (hV.mem_nhds hzV),
      ((continuous_fst.tendsto _).comp hcr).eventually (Rule.eventually_label_le ho z.root.1)]
      with n hn hn'
    exact hVU _ hn hn'
  have h := (key y (fun n ↦ (x (φ n)).base) hU1 hr fun t ↦
      (continuous_snd.tendsto _).comp (hy t)).and (key (swap y) (fun n ↦ swap (x (φ n)).base) hU2
      ((continuous_swap.tendsto _).comp hr) fun t ↦
      ((continuous_add.comp continuous_swap).tendsto _).comp (hy t))
  refine mem_map.2 ?_
  filter_upwards [h] with n hn
  have h' : Paired.mk (pairing he) (x (φ n)) ∈ Paired.inside (pairing he) U :=
    Paired.mk_mem_inside.2 hn
  exact hUA (by rwa [hx (φ n)] at h')

omit [Uncountable I] [PartialOrder P] in
/-- The layers are dense. -/
theorem denseLayers (he : Function.Surjective e) : DenseLayers (level (I := I) e o) :=
  Rule.View.denseLayers surjective_snd (label_surjective he)

/-- Different points have disjoint closed neighbourhoods in the layered topology. -/
instance : T25Space (Layered (level (I := I) e o)) :=
  .of_injective_continuous (f := Layered.base) (fun _ _ h ↦ congrArg Layered.mk h)
    Layered.continuous_base

/-- The space of orbits is semiregular if the order is separative. -/
theorem semiregularSpace (hP : ∀ p q : P, ¬p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬r ≤ s) :
    SemiregularSpace (Orbits I he o) := by
  have := denseLayers (I := I) (o := o) he
  have := DenseLayers.semiregularSpace (ℓ := level (I := I) e o) hP
  exact Paired.semiregularSpace_of_t25

/-- The space of orbits is meagre in itself if the order is countable without maximal elements. -/
theorem isMeagre_univ [Countable P] [NoMaxOrder P] : IsMeagre (univ : Set (Orbits I he o)) :=
  have := denseLayers (I := I) (o := o) he
  Paired.isMeagre_univ DenseLayers.isMeagre_univ

/-- The countable chain condition. -/
theorem ccc [Countable P] : ∀ S : Set (Set (Orbits I he o)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := denseLayers (I := I) (o := o) he
  Paired.ccc (DenseLayers.ccc (Rule.View.ccc surjective_snd))

/-- The space of orbits is not separable. -/
theorem not_separableSpace : ¬SeparableSpace (Orbits I he o) := by
  rintro ⟨D, hD, hDd⟩
  have hc : (Layered.base '' (Paired.mk (pairing he) ⁻¹' D) : Set (Seconds I)).Countable := by
    refine .image ((hD.biUnion (t := fun q _ ↦ Paired.mk (pairing he) ⁻¹' {q}) fun q _ ↦ ?_).mono
      fun z hz ↦ mem_biUnion (x := Paired.mk _ z) hz rfl) _
    obtain ⟨a, rfl⟩ := Paired.mk_surjective q
    exact (toFinite {a, (pairing he).partner a}).countable.mono fun z hz ↦
      Paired.mk_eq_mk.1 (show Paired.mk _ a = Paired.mk _ z from (mem_singleton_iff.1 hz).symm)
  refine Rule.View.not_separableSpace (ρ := rule I) surjective_snd ?_ ⟨_, hc, ?_⟩
  · exact fun h ↦ not_countable_univ (α := I) ((h.preimage (f := fun i ↦ (i, []))
      fun _ _ h ↦ congrArg Prod.fst h).mono fun _ _ ↦ rfl)
  · refine dense_iff_inter_open.2 fun U hU hn ↦ ?_
    obtain ⟨x, hx, hx', -⟩ := exists_swap (o := o) he U U hU hU hn hn o o countable_empty
    obtain ⟨q, hq, hqD⟩ := hDd.inter_open_nonempty _
      (Paired.isOpen_inside (P := pairing he) (hU.preimage Layered.continuous_base))
      ⟨Paired.mk _ ⟨x⟩, Paired.mk_mem_inside.2 ⟨hx, hx'⟩⟩
    obtain ⟨a, rfl⟩ := Paired.mk_surjective q
    exact ⟨a.base, (Paired.mk_mem_inside.1 hq).1, a, hqD, rfl⟩

/-- No countable set has a totally disconnected complement. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet (Orbits I he o) := by
  obtain ⟨r⟩ : Nonempty (Cantor × Cantor) := inferInstance
  let x₀ : Seconds I := .ofFill countable_empty r fun _ ↦ r
  have : Nonempty (Layered (level (I := I) e o)) := ⟨⟨x₀⟩⟩
  have : Uncountable (Layered (level (I := I) e o)) := by
    rw [← not_countable_iff]
    intro hc
    obtain ⟨x, -, -, -, -, hx⟩ := exists_swap (o := o) he univ univ isOpen_univ isOpen_univ
      ⟨x₀, trivial⟩ ⟨x₀, trivial⟩ o o
      ((countable_univ (α := Layered (level (I := I) e o))).image Layered.base)
    exact hx ⟨⟨x⟩, trivial, rfl⟩
  refine Paired.not_hasCountableDispersionSet fun D hD U V hU hV ⟨x, hx⟩ ⟨y, hy⟩ ↦ ?_
  obtain ⟨A, hA, hxA, hAU⟩ := hU x hx
  obtain ⟨B, hB, hyB, hBV⟩ := hV y hy
  obtain ⟨z, hzA, hzB, h1, h2, hzD⟩ := exists_swap (o := o) he A B hA hB ⟨_, hxA⟩ ⟨_, hyB⟩
    (level e o x.base) (level e o y.base) (hD.image Layered.base)
  exact ⟨⟨z⟩, hAU _ hzA h1.ge, hBV _ hzB h2.ge, fun h ↦ hzD ⟨_, h, rfl⟩⟩

/-- The space of orbits is not countably tight. -/
theorem not_countablyTightSpace (ho : ∀ p, o ≤ p) : ¬CountablyTightSpace (Orbits I he o) := by
  classical
  intro ht
  let one : Cantor := fun _ ↦ true
  have hself (a : Cantor) : add a a = zero := by funext n; simp [add]
  let x (A : {A : Set (I × List I) // A.Countable}) (u : Cantor) : Seconds I :=
    .ofFill A.property (u, u) fun _ ↦ (zero, zero)
  have hfst (A) (u) (t) : ((x A u).val t).1 = zero := by
    refine (rule I).induction (motive := fun t ↦ ((x A u).val t).1 = zero) (fun t ih ↦ ?_) t
    by_cases h : t ∈ A.val
    · exact congrArg Prod.fst ((rule I).fill_of_mem h)
    · refine (congrArg Prod.fst ((rule I).fill_of_notMem h)).trans ?_
      obtain ⟨i, _ | ⟨j, l⟩⟩ := t
      exacts [hself u, rfl]
  have hsw (A) (u) : swap (x A u) = x A u := Rule.Point.ext rfl (funext fun t ↦
    Prod.ext rfl ((congrArg (add _) (hfst A u t)).trans (add_zero _)))
  let x₀ := x ⟨∅, countable_empty⟩ zero
  have hzero (t) : x₀.val t = (zero, zero) := by
    refine (rule I).induction (motive := fun t ↦ x₀.val t = _) (fun t ih ↦ ?_) t
    refine ((rule I).fill_of_notMem (notMem_empty t)).trans ?_
    obtain ⟨i, _ | ⟨j, l⟩⟩ := t
    · exact Prod.ext (hself zero) rfl
    · exact Prod.ext rfl (congrArg Prod.fst (ih (j, l) rfl))
  let q (y : Seconds I) : Orbits I he o := Paired.mk _ ⟨y⟩
  have hx : q x₀ ∈ closure (range fun A ↦ q (x A one)) := by
    refine mem_closure_iff_nhds.2 fun S hS ↦ ?_
    obtain ⟨U, hU, hxU, hUS⟩ := Paired.mem_nhds_iff.1 hS
    obtain ⟨V, hV, hxV, hVU⟩ := hU _ (Paired.mk_mem_inside.1 hxU).1
    obtain ⟨W, hW, rfl⟩ := isInducing_coord.isOpen_iff.1 hV
    obtain ⟨F, A, hA, hs⟩ := isOpen_pi_iff.1 hW _ hxV
    have hy : (⟨x ⟨F, F.countable_toSet⟩ one⟩ : Layered (level (I := I) e o)) ∈ U := by
      refine hVU _ (hs fun t ht ↦ ?_) ?_
      · have h1 : (x ⟨F, F.countable_toSet⟩ one).coord t = x₀.coord t :=
          congrArg Prod.snd (((rule I).fill_of_mem ht).trans (hzero t).symm)
        exact h1 ▸ (hA t ht).2
      · refine le_of_eq_of_le ?_ (ho _)
        rw [level, layer, Rule.label, dite_eq_right]
        simp [x₀, x]
    refine ⟨_, hUS (Paired.mk_mem_inside.2 ⟨hy, ?_⟩), ⟨F, F.countable_toSet⟩, rfl⟩
    change (⟨swap _⟩ : Layered (level (I := I) e o)) ∈ U
    rwa [hsw]
  obtain ⟨C, hCy, hC, hxC⟩ := ht.out _ _ hx
  have hc' : ∃ A : Orbits I he o → {A : Set (I × List I) // A.Countable},
      ∀ c ∈ C, q (x (A c) one) = c := by
    have : Nonempty {A : Set (I × List I) // A.Countable} := ⟨⟨∅, countable_empty⟩⟩
    choose! A hA using hCy
    exact ⟨A, fun c hc ↦ hA hc⟩
  obtain ⟨A, hA⟩ := hc'
  obtain ⟨j, hj⟩ := exists_start (hC.image fun c ↦ x (A c) one)
  have hopen : IsOpen {z : Layered (level (I := I) e o) | z.base.coord (j, []) ≠ one} :=
    (isClosed_singleton.preimage (((continuous_apply (j, [])).comp
      isInducing_coord.continuous).comp Layered.continuous_base)).isOpen_compl
  have h0 (z : Seconds I) (hz : z = x₀) : z.coord (j, []) ≠ one := by
    rw [hz, coord, hzero]
    exact fun h ↦ by simpa using congrFun h 0
  obtain ⟨c, hc, hcC⟩ := mem_closure_iff.1 hxC _ (Paired.isOpen_inside (P := pairing he) hopen)
    (Paired.mk_mem_inside.2 ⟨h0 _ rfl, h0 _ (hsw _ _)⟩)
  exact hc _ (hA c hcC) (congrArg Prod.snd (hj _ (mem_image_of_mem _ hcC)))

/-- Points with countable images in the space of orbits: membership in an open set that contains a
point and its partner is eventually inherited along convergent sequences. -/
theorem eventually_mem {q : ℕ → Orbits I he o} {x : ℕ → Layered (level (I := I) e o)}
    (hq : ∀ n, Paired.mk _ (x n) = q n) {z : Seconds I}
    (h : Tendsto q atTop (𝓝 (Paired.mk _ ⟨z⟩))) {U : Set (Seconds I)} (hU : IsOpen U) (hz : z ∈ U)
    (hz' : swap z ∈ U) : ∀ᶠ n in atTop, (x n).base ∈ U := by
  filter_upwards [h.eventually ((Paired.isOpen_inside (P := pairing he)
    (hU.preimage Layered.continuous_base)).mem_nhds (Paired.mk_mem_inside.2 ⟨hz, hz'⟩))] with n hn
  rw [← hq n] at hn
  exact (Paired.mk_mem_inside.1 hn).1

/-- Paths in the space of orbits are constant. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace (Orbits I he o) := by
  classical
  refine ⟨fun q r ⟨γ⟩ ↦ ?_⟩
  choose y hy using fun s ↦ Paired.mk_surjective (γ s)
  let z (s : unitInterval) : Seconds I := (y s).base
  have hc (t : I × List I) : Continuous fun x : Seconds I ↦ x.coord t :=
    (continuous_apply t).comp isInducing_coord.continuous
  have hlim (p : ℕ → unitInterval) (s) (hp : Tendsto p atTop (𝓝 s)) :
      Tendsto (fun n ↦ γ (p n)) atTop (𝓝 (Paired.mk _ ⟨z s⟩)) := by
    have h := (γ.continuous.tendsto s).comp hp
    rwa [← hy s] at h
  -- The first members are constant.
  have ha (t : I × List I) (r s : unitInterval) : ((z r).val t).1 = ((z s).val t).1 := by
    refine eq_of_seqContinuous (f := fun s ↦ ((z s).val t).1) (fun p s hp ↦ ?_) r s
    obtain ⟨j, hj⟩ := exists_child ((countable_range fun n ↦ z (p n)).insert (z s)) t
    refine tendsto_nhds.2 fun O hO hs ↦ mem_map.1 ?_
    have hs0 : (z s).val (j, t.1 :: t.2) = _ := hj _ (.inl rfl)
    have h1 : (z s).coord (j, t.1 :: t.2) ∈ O := by rw [coord, hs0]; exact hs
    have h2 : (swap (z s)).coord (j, t.1 :: t.2) ∈ O := by
      change add ((z s).val _).2 ((z s).val _).1 ∈ O
      rw [hs0]
      exact (add_zero _).symm ▸ hs
    refine mem_map.2 ?_
    filter_upwards [eventually_mem (fun n ↦ hy (p n)) (hlim p s hp)
      (hO.preimage (hc (j, t.1 :: t.2))) h1 h2] with n hn
    have hn' : ((z (p n)).val (j, t.1 :: t.2)).2 ∈ O := hn
    rwa [hj _ (.inr ⟨n, rfl⟩)] at hn'
  let a (t : I × List I) := ((z 0).val t).1
  have ha' (t s) : ((z s).val t).1 = a t := ha t s 0
  have hval (s : unitInterval) (x : Seconds I) (hx : ∀ t, (x.val t).1 = a t)
      (h : x.coord = (z s).coord) : x = z s := coord_injective h
  have hend : Paired.mk (pairing (I := I) (o := o) he) ⟨z 0⟩ = Paired.mk _ ⟨z 1⟩ := by
    by_cases h0 : ∀ t, a t = zero
    · -- All orbits are single points.
      have hsw (s) : swap (z s) = z s := coord_injective (funext fun t ↦ by
        change add ((z s).val t).2 ((z s).val t).1 = ((z s).val t).2
        rw [ha', h0, add_zero])
      have hb (t : I × List I) : (z 0).coord t = (z 1).coord t := by
        refine eq_of_seqContinuous (f := fun s ↦ (z s).coord t) (fun p s hp ↦ ?_) 0 1
        refine tendsto_nhds.2 fun O hO hs ↦ mem_map.1 ?_
        exact eventually_mem (fun n ↦ hy (p n)) (hlim p s hp) (hO.preimage (hc t)) hs
          (show (swap (z s)).coord t ∈ O from (hsw s).symm ▸ hs)
      rw [coord_injective (funext hb)]
    · push Not at h0
      obtain ⟨t₀, ht₀⟩ := h0
      obtain ⟨m, hm⟩ : ∃ m, a t₀ m = true := by
        by_contra! h
        exact ht₀ (funext fun m ↦ by simpa using h m)
      -- The representative of the orbit whose digit `m` at `t₀` is zero.
      let c (t : I × List I) (x : Seconds I) : Cantor :=
        if x.coord t₀ m = false then x.coord t else add (x.coord t) (a t)
      have hD : Continuous fun x : Seconds I ↦ x.coord t₀ m := (continuous_apply m).comp (hc t₀)
      have hsc (t : I × List I) : Continuous (c t) := by
        refine continuous_if (fun x hx ↦ ?_) (hc t).continuousOn
          ((continuous_add.comp ((hc t).prodMk continuous_const)).continuousOn)
        have hcl : IsClopen {x : Seconds I | x.coord t₀ m = false} :=
          (isClopen_discrete {false}).preimage hD
        rw [hcl.frontier_eq] at hx
        exact hx.elim
      have hcs (t s) : c t (swap (z s)) = c t (z s) := by
        have h1 (t) : (swap (z s)).coord t = add ((z s).coord t) (a t) := by
          rw [← ha' t s]; rfl
        have h2 : (swap (z s)).coord t₀ m = !(z s).coord t₀ m := by
          rw [h1, add, hm, Bool.xor_true]
        simp only [c, h1 t, h2]
        cases (z s).coord t₀ m <;> simp
      have hb (t : I × List I) : c t (z 0) = c t (z 1) := by
        refine eq_of_seqContinuous (f := fun s ↦ c t (z s)) (fun p s hp ↦ ?_) 0 1
        refine tendsto_nhds.2 fun O hO hs ↦ mem_map.1 ?_
        exact eventually_mem (fun n ↦ hy (p n)) (hlim p s hp) (hO.preimage (hsc t)) hs
          (show c t (swap (z s)) ∈ O from (hcs t s).symm ▸ hs)
      -- Every point is equivalent to the point with these coordinates.
      have hrep (s) : ∃ x : Seconds I, Paired.mk (pairing (I := I) (o := o) he) ⟨x⟩ =
          Paired.mk _ ⟨z s⟩ ∧ ∀ t, x.coord t = c t (z s) := by
        by_cases h : (z s).coord t₀ m = false
        · exact ⟨z s, rfl, fun t ↦ (ite_eq_left h).symm⟩
        · refine ⟨swap (z s), Paired.mk_eq_mk.2 (.inr ?_), fun t ↦ ?_⟩
          · exact (congrArg Layered.mk (swap_swap (z s))).symm
          · refine Eq.trans ?_ (ite_eq_right h).symm
            rw [← ha' t s]; rfl
      obtain ⟨x, hx, hxc⟩ := hrep 0
      obtain ⟨w, hw, hwc⟩ := hrep 1
      rw [← hx, ← hw, coord_injective (funext fun t ↦ (hxc t).trans ((hb t).trans (hwc t).symm))]
  have h0 := hy 0
  have h1 := hy 1
  rw [γ.source] at h0
  rw [γ.target] at h1
  exact h0.symm.trans (hend.trans h1)

/-- The number of orbits is the number of indices if this is a sufficiently large power. -/
theorem mk_orbits (hc : 𝔠 ≤ #I) (hI : #I ^ ℵ₀ = #I) : #(Orbits I he o) = #I := by
  classical
  have : Nonempty I := inferInstance
  have hω : ℵ₀ < #I := aleph0_lt_continuum.trans_le hc
  have hCC : #(Cantor × Cantor) ≤ #I := by simpa using hc
  have hle : #(Seconds I) ≤ #I := by
    refine Rule.Point.mk_le hI ?_ hCC hCC ((nat_lt_continuum 2).le.trans hc)
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' le_rfl ((mk_list_le_max I).trans (max_le hω.le le_rfl))).trans
      (mul_eq_self hω.le).le
  have hge : #I ≤ #(Seconds I) := by
    let x (i : I) : (rule I).Point := .ofFill (countable_singleton (i, [])) (zero, zero)
      fun _ ↦ (zero, fun _ ↦ true)
    have h1 (i : I) : (x i).val (i, []) = (zero, fun _ ↦ true) := (rule I).fill_of_mem rfl
    have h2 (i j : I) (h : j ≠ i) : (x i).val (j, []) = (add zero zero, zero) :=
      (rule I).fill_of_notMem (by simpa using h)
    refine mk_le_of_injective (f := x) fun i j h ↦ by_contra fun hn ↦ ?_
    have h3 := (h1 i).symm.trans ((congrArg (fun x ↦ x.val (i, [])) h).trans (h2 j i hn))
    simpa using congrFun (congrArg Prod.snd h3) 0
  have he : #(Layered (level (I := I) e o)) = #I :=
    (mk_congr (Layered.equiv _)).trans (le_antisymm hle hge)
  exact (Paired.mk_eq_mk_base (he.symm ▸ hω)).trans he

end TopologyByExample.HiddenSwap
