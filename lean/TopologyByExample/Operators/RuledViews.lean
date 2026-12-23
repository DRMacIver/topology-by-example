/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.RuledFunctions
public import TopologyByExample.Theorems.DenseLayers
public import TopologyByExample.Theorems.DenseProduct
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Hidden root values

Consider the functions that follow a rule outside a countable set, with the topology of pointwise
convergence of the composition with a function `v`. The root value is hidden in this topology:
nonempty open sets contain functions with every root value. We label the points by a function of the
root value with values in an ordered set and pass to the layered topology.

## Main definitions

* `TopologyByExample.Rule.View`: the space of functions that follow a rule outside a countable set.
* `TopologyByExample.Rule.label`: a function on the Cantor set that is suitable for the labels.

## Main statements

* `TopologyByExample.Rule.View.seqCompactSpace`: the layered topology is sequentially compact.
* `TopologyByExample.Rule.View.preconnectedSpace` and
  `TopologyByExample.Rule.View.locallyConnectedSpace`.
* `TopologyByExample.Rule.View.not_separableSpace` and
  `TopologyByExample.Rule.View.not_countablyTightSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Rule

/-! ### Labels -/

section Label

variable {P : Type*} (e : ℕ → P) (o : P)

open scoped Classical in
/-- The value of `e` at the first index of a nonzero digit, and `o` if there is none. -/
noncomputable def label (u : ℕ → Bool) : P :=
  if h : ∃ n, u n = true then e (Nat.find h) else o

variable {e o}

/-- The label is determined by the digits up to the first one that is not zero. -/
theorem label_eq {u : ℕ → Bool} {n : ℕ} (hn : u n = true) (h : ∀ m < n, u m = false) :
    label e o u = e n := by
  classical
  have hu : ∃ n, u n = true := ⟨n, hn⟩
  rw [label, dite_eq_left hu, (Nat.find_eq_iff hu).2 ⟨hn, fun m hm ↦ by simp [h m hm]⟩]

/-- Every element occurs as a label. -/
theorem label_surjective (he : Function.Surjective e) : Function.Surjective (label e o) := by
  intro p
  obtain ⟨n, rfl⟩ := he p
  exact ⟨fun m ↦ decide (m = n), label_eq (by simp) fun m hm ↦ by simp [hm.ne]⟩

/-- The label cannot decrease in the neighbourhood of a point if `o` is the least element. -/
theorem eventually_label_le [Preorder P] (ho : ∀ p, o ≤ p) (u : ℕ → Bool) :
    ∀ᶠ w in 𝓝 u, label e o u ≤ label e o w := by
  classical
  by_cases h : ∃ n, u n = true
  · have hn : ∀ᶠ w in 𝓝 u, ∀ m ∈ Iic (Nat.find h), w m = u m :=
      (finite_Iic _).eventually_all.2 fun m _ ↦
        (continuous_apply m).continuousAt.eventually_mem ((isOpen_discrete {u m}).mem_nhds rfl)
    filter_upwards [hn] with w hw
    rw [label_eq (Nat.find_spec h) fun m hm ↦ by simpa using Nat.find_min h hm,
      label_eq ((hw _ self_mem_Iic).trans (Nat.find_spec h)) fun m hm ↦
        (hw m hm.le).trans (by simpa using Nat.find_min h hm)]
  · refine .of_forall fun w ↦ ?_
    rw [label, dite_eq_right h]
    exact ho _

/-- Two different elements of the Cantor set with the same label. -/
theorem exists_label_eq : ∃ u w : ℕ → Bool, u ≠ w ∧ label e o u = label e o w := by
  refine ⟨fun n ↦ decide (n = 0), fun _ ↦ true, fun h ↦ by simpa using congrFun h 1, ?_⟩
  rw [label_eq (n := 0) (by simp) (by simp), label_eq (n := 0) rfl (by simp)]

end Label

/-! ### The space -/

variable {T R Z K P : Type*}

/-- The functions that follow the rule outside a countable set, as a space with the topology of
pointwise convergence of the composition with `v`. -/
def View (ρ : Rule T R Z) (_ : Z → K) := ρ.Point

namespace View

variable {ρ : Rule T R Z} {v : Z → K} {lab : R → P}

/-- The visible values of a point. -/
def coord (x : View ρ v) (t : T) : K := v (x.val t)

/-- The topology of pointwise convergence of the visible values. -/
instance [TopologicalSpace K] : TopologicalSpace (View ρ v) := .induced coord inferInstance

/-- The label of a point. -/
def layer (lab : R → P) (x : View ρ v) : P := lab x.root

/-- There are points with given visible values on a countable set and given root value. -/
theorem exists_coord_eq (hv : Function.Surjective v) {A : Set T} (hA : A.Countable) (r : R)
    (k : T → K) : ∃ x : View ρ v, x.root = r ∧ ∀ t ∈ A, x.coord t = k t := by
  choose g hg using fun t ↦ hv (k t)
  exact ⟨Point.ofFill hA r g, rfl, fun t ht ↦ (congrArg v (ρ.fill_of_mem ht)).trans (hg t)⟩

/-- The point of the preceding statement can be chosen outside a countable set. -/
theorem exists_coord_eq_notMem [Uncountable K] [Uncountable T] (hv : Function.Surjective v)
    {A : Set T} (hA : A.Countable) (r : R) (k : T → K) {E : Set (View ρ v)} (hE : E.Countable) :
    ∃ x : View ρ v, x.root = r ∧ x ∉ E ∧ ∀ t ∈ A, x.coord t = k t := by
  classical
  obtain ⟨i, hi⟩ : ∃ i, i ∉ A := by
    by_contra! h
    exact not_countable_univ (hA.mono fun i _ ↦ h i)
  obtain ⟨a, ha⟩ : ∃ a, a ∉ (fun x ↦ coord x i) '' E := by
    by_contra! h
    exact not_countable_univ ((hE.image fun x ↦ coord x i).mono fun a _ ↦ h a)
  obtain ⟨x, hx, hxk⟩ := exists_coord_eq (ρ := ρ) hv (hA.insert i) r
    fun t ↦ if t = i then a else k t
  refine ⟨x, hx, fun h ↦ ha ⟨x, h, by simpa using hxk i (.inl rfl)⟩, fun t ht ↦ ?_⟩
  simpa [show t ≠ i from fun h ↦ hi (h ▸ ht)] using hxk t (.inr ht)

variable [TopologicalSpace K]

/-- The visible values determine the topology. -/
theorem isInducing_coord : IsInducing (coord : View ρ v → T → K) := ⟨rfl⟩

/-- Points with any label are dense in the power. -/
theorem denseRange_coord (hv : Function.Surjective v) (r : R) :
    DenseRange fun x : {x : View ρ v // x.root = r} ↦ x.val.coord := by
  refine dense_iff_inter_open.2 fun U hU ⟨k, hk⟩ ↦ ?_
  obtain ⟨s, A, hA, hs⟩ := isOpen_pi_iff.1 hU k hk
  obtain ⟨x, hx, hxk⟩ := exists_coord_eq (ρ := ρ) hv s.countable_toSet r k
  refine ⟨_, hs fun t ht ↦ ?_, ⟨x, hx⟩, rfl⟩
  change x.coord t ∈ A t
  exact (hxk t ht).symm ▸ (hA t ht).2

/-- The layers are dense. -/
theorem denseLayers (hv : Function.Surjective v) (hl : Function.Surjective lab) :
    DenseLayers (layer lab : View ρ v → P) where
  exists_mem U hU hn p := by
    obtain ⟨W, hW, rfl⟩ := isInducing_coord.isOpen_iff.1 hU
    obtain ⟨r, rfl⟩ := hl p
    obtain ⟨x, hx⟩ := hn
    obtain ⟨_, hy, y, rfl⟩ := (denseRange_coord (ρ := ρ) hv r).inter_open_nonempty W hW ⟨_, hx⟩
    exact ⟨y.val, hy, congrArg lab y.property⟩

/-- The layered topology is sequentially compact. -/
theorem seqCompactSpace [Preorder P] [TopologicalSpace R] [CompactSpace R] [MetrizableSpace R]
    [TopologicalSpace Z] [CompactSpace Z] [MetrizableSpace Z] (h0 : Continuous ρ.start)
    (h1 : Continuous ρ.next) (hv : Continuous v) (hl : ∀ u, ∀ᶠ w in 𝓝 u, lab u ≤ lab w) :
    SeqCompactSpace (Layered (layer lab : View ρ v → P)) := by
  refine DenseLayers.seqCompactSpace fun x ↦ ?_
  obtain ⟨y, φ, hφ, hr, hy⟩ := Point.exists_subseq h0 h1 x
  refine ⟨y, φ, hφ, ?_, hr.eventually (hl y.root)⟩
  exact isInducing_coord.tendsto_nhds_iff.2
    (tendsto_pi_nhds.2 fun t ↦ (hv.tendsto _).comp (hy t))

/-- The countable chain condition. -/
theorem ccc [SeparableSpace K] [Nonempty R] (hv : Function.Surjective v) :
    ∀ S : Set (Set (View ρ v)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  DenseProduct.countableChainCondition isInducing_coord
    ((denseRange_coord (ρ := ρ) hv (Classical.arbitrary R)).mono (by
      rintro _ ⟨x, rfl⟩
      exact ⟨x.val, rfl⟩))

/-! ### Connectedness -/

section Connected

variable [SecondCountableTopology K]

/-- The points of a layer outside a countable set whose values at finitely many indices lie in given
connected open sets form a connected set. -/
theorem isPreconnected_layer_sdiff [Uncountable T] [Uncountable K] [PreconnectedSpace K]
    (hv : Function.Surjective v) (hl : Function.Surjective lab) (s : Finset T) {A : T → Set K}
    (hA : ∀ t ∈ s, IsOpen (A t) ∧ IsPreconnected (A t)) (p : P) {E : Set (View ρ v)}
    (hE : E.Countable) :
    IsPreconnected {x : View ρ v | (∀ t ∈ s, x.coord t ∈ A t) ∧ layer lab x = p ∧ x ∉ E} := by
  classical
  let S := {x : View ρ v // layer lab x = p ∧ x ∉ E}
  let F : S → T → K := fun x ↦ x.val.coord
  have hF : IsInducing F := isInducing_coord.comp ⟨rfl⟩
  obtain ⟨r, hr⟩ := hl p
  have hd : DenseRange F := by
    refine dense_iff_inter_open.2 fun U hU ⟨k, hk⟩ ↦ ?_
    obtain ⟨s, A, hA, hs⟩ := isOpen_pi_iff.1 hU k hk
    obtain ⟨x, hx, hxE, hxk⟩ := exists_coord_eq_notMem (ρ := ρ) hv s.countable_toSet r k hE
    refine ⟨_, hs fun t ht ↦ ?_, ⟨x, (congrArg lab hx).trans hr, hxE⟩, rfl⟩
    change x.coord t ∈ A t
    exact (hxk t ht).symm ▸ (hA t ht).2
  have hN : IsOpen {x : S | ∀ t ∈ s, F x t ∈ A t} := by
    simp only [ofPred_forall]
    exact isOpen_biInter_finset fun t ht ↦
      (hA t ht).1.preimage ((continuous_apply t).comp hF.continuous)
  have h := DenseProduct.isPreconnected hF hd hN fun J hJ x hx y hy ↦ by
    refine ⟨univ.pi fun t ↦ if t ∈ s then A t else univ, isPreconnected_univ_pi fun t ↦ ?_,
      fun t _ ↦ ?_, fun t _ ↦ ?_, fun f hf ↦ ?_⟩
    · split_ifs with ht
      exacts [(hA t ht).2, isPreconnected_univ]
    · dsimp only
      split_ifs with ht
      exacts [hx t ht, trivial]
    · dsimp only
      split_ifs with ht
      exacts [hy t ht, trivial]
    · obtain ⟨z, hz, hzE, hzf⟩ := exists_coord_eq_notMem (ρ := ρ) hv
        (hJ.union s.countable_toSet) r f hE
      refine ⟨⟨z, (congrArg lab hz).trans hr, hzE⟩, fun t ht ↦ ?_,
        fun t ht ↦ (hzf t (.inl ht)).symm⟩
      have : f t ∈ if t ∈ s then A t else univ := hf t trivial
      rw [ite_eq_left ht] at this
      change z.coord t ∈ A t
      rwa [hzf t (.inr ht)]
  convert h.image Subtype.val continuous_subtypeVal.continuousOn using 1
  ext x
  exact ⟨fun hx ↦ ⟨⟨x, hx.2⟩, hx.1, rfl⟩, by rintro ⟨x, hx, rfl⟩; exact ⟨hx, x.property⟩⟩

/-- The points of a layer whose values at finitely many indices lie in given connected open sets
form a connected set. -/
theorem isPreconnected_layer [Uncountable T] [Uncountable K] [PreconnectedSpace K]
    (hv : Function.Surjective v) (hl : Function.Surjective lab) (s : Finset T) {A : T → Set K}
    (hA : ∀ t ∈ s, IsOpen (A t) ∧ IsPreconnected (A t)) (p : P) :
    IsPreconnected {x : View ρ v | (∀ t ∈ s, x.coord t ∈ A t) ∧ layer lab x = p} := by
  simpa using isPreconnected_layer_sdiff (ρ := ρ) hv hl s hA p countable_empty

variable [Uncountable T] [Uncountable K] [PreconnectedSpace K] [Preorder P]

/-- The layered topology is connected. -/
theorem preconnectedSpace (hv : Function.Surjective v) (hl : Function.Surjective lab) {o : P}
    (ho : ∀ p, o ≤ p) : PreconnectedSpace (Layered (layer lab : View ρ v → P)) := by
  have := denseLayers (ρ := ρ) hv hl
  have h := DenseLayers.isPreconnected_above (ℓ := (layer lab : View ρ v → P)) (U := Set.univ)
    isOpen_univ (fun p ↦ by
      simpa using isPreconnected_layer (ρ := ρ) hv hl ∅ (A := fun _ ↦ Set.univ) (by simp) p) o
  refine ⟨?_⟩
  rwa [show {y : Layered (layer lab : View ρ v → P) | y.base ∈ Set.univ ∧ o ≤ layer lab y.base} =
    Set.univ     from eq_univ_of_forall fun x ↦ And.intro trivial (ho _)] at h

/-- The layered topology is locally connected. -/
theorem locallyConnectedSpace [LocallyConnectedSpace K] (hv : Function.Surjective v)
    (hl : Function.Surjective lab) :
    LocallyConnectedSpace (Layered (layer lab : View ρ v → P)) := by
  classical
  have := denseLayers (ρ := ρ) hv hl
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun x U hU ↦ ?_
  obtain ⟨V, hV, hxV, hVU⟩ := Layered.mem_nhds_iff'.1 hU
  obtain ⟨W, hW, rfl⟩ := isInducing_coord.isOpen_iff.1 hV
  obtain ⟨s, A, hA, hs⟩ := isOpen_pi_iff.1 hW _ hxV
  have hB (t : T) : ∃ B : Set K, t ∈ s → B ⊆ A t ∧ IsOpen B ∧ x.base.coord t ∈ B ∧
      IsConnected B := by
    by_cases ht : t ∈ s
    · obtain ⟨B, h1, h2, h3, h4⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
        ‹LocallyConnectedSpace K› _ _ ((hA t ht).1.mem_nhds (hA t ht).2)
      exact ⟨B, fun _ ↦ ⟨h1, h2, h3, h4⟩⟩
    · exact ⟨∅, fun h ↦ (ht h).elim⟩
  choose B hB using hB
  have hO : IsOpen {y : View ρ v | ∀ t ∈ s, y.coord t ∈ B t} := by
    simp only [ofPred_forall]
    exact isOpen_biInter_finset fun t ht ↦
      (hB t ht).2.1.preimage ((continuous_apply t).comp isInducing_coord.continuous)
  refine ⟨{y | y.base ∈ {y : View ρ v | ∀ t ∈ s, y.coord t ∈ B t} ∧
    layer lab x.base ≤ layer lab y.base}, fun y hy ↦ ?_, Layered.isOpen_above hO _,
    ⟨fun t ht ↦ (hB t ht).2.2.1, le_rfl⟩, ⟨x, fun t ht ↦ (hB t ht).2.2.1, le_rfl⟩, ?_⟩
  · exact hVU y (hs fun t ht ↦ (hB t ht).1 (hy.1 t ht)) hy.2
  · exact DenseLayers.isPreconnected_above hO
      (fun p ↦ isPreconnected_layer hv hl s (fun t ht ↦ ⟨(hB t ht).2.1, (hB t ht).2.2.2.2⟩) p) _

/-- No countable set has a totally disconnected complement in the layered topology. -/
theorem not_hasCountableDispersionSet [Nonempty R] (hv : Function.Surjective v)
    (hl : Function.Surjective lab) :
    ¬HasCountableDispersionSet (Layered (layer lab : View ρ v → P)) := by
  classical
  rintro ⟨D, hD, h⟩
  let r := Classical.arbitrary R
  have hE := hD.image Layered.base
  have hc := isPreconnected_layer_sdiff (ρ := ρ) hv hl ∅ (A := fun _ ↦ Set.univ) (by simp)
    (lab r) hE
  simp only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true, true_and] at hc
  have hm : ContinuousOn (Layered.mk (ℓ := (layer lab : View ρ v → P)))
      {x | layer lab x = lab r ∧ x ∉ Layered.base '' D} := fun x hx s hs ↦ by
    obtain ⟨V, hV, hxV, hVs⟩ := Layered.mem_nhds_iff'.1 hs
    refine mem_map.2 ?_
    filter_upwards [mem_nhdsWithin_of_mem_nhds (hV.mem_nhds hxV), self_mem_nhdsWithin] with y h1 h2
    exact hVs _ h1 (hx.1.trans h2.1.symm).le
  obtain ⟨i⟩ : Nonempty T := inferInstance
  obtain ⟨a, b, hab⟩ := exists_pair_ne K
  obtain ⟨x, hx, hxE, hxa⟩ := exists_coord_eq_notMem (ρ := ρ) hv (countable_singleton i) r
    (fun _ ↦ a) hE
  obtain ⟨y, hy, hyE, hyb⟩ := exists_coord_eq_notMem (ρ := ρ) hv (countable_singleton i) r
    (fun _ ↦ b) hE
  have hs := h _ (by rintro _ ⟨z, hz, rfl⟩ hzD; exact hz.2 ⟨_, hzD, rfl⟩) (hc.image _ hm)
    (mem_image_of_mem _ ⟨congrArg lab hx, hxE⟩) (mem_image_of_mem _ ⟨congrArg lab hy, hyE⟩)
  have hxy : x = y := congrArg Layered.base hs
  exact hab ((hxa i rfl).symm.trans (hxy ▸ hyb i rfl))

end Connected

/-! ### Separability and tightness -/

section Roots

omit [TopologicalSpace K] in
/-- If uncountably many indices have no parent, then countably many points follow the rule at some
index without parent outside a given countable set. -/
theorem exists_index (hT : ¬{t | ρ.parent t = none}.Countable) {C : Set (View ρ v)}
    (hC : C.Countable) {B : Set T} (hB : B.Countable) :
    ∃ t ∉ B, ∀ x ∈ C, x.coord t = v (ρ.start x.root) := by
  let D : Set T := ⋃ x ∈ C, {t | x.val t ≠ ρ.expected x.root x.val t}
  have hD : D.Countable := hC.biUnion fun x _ ↦ x.countable
  by_contra! h
  refine hT ((hB.union hD).mono fun t (ht : ρ.parent t = none) ↦ or_iff_not_imp_left.2 fun hb ↦ ?_)
  obtain ⟨x, hx, hxt⟩ := h t hb
  refine mem_biUnion hx fun h' ↦ hxt (congrArg v (h'.trans ?_))
  rw [expected, ht, Option.elim_none]

/-- The space is not separable if uncountably many indices have no parent. -/
theorem not_separableSpace [T2Space K] [Nontrivial K] [Nonempty R] (hv : Function.Surjective v)
    (hT : ¬{t | ρ.parent t = none}.Countable) : ¬SeparableSpace (View ρ v) := by
  classical
  rintro ⟨C, hC, hCd⟩
  obtain ⟨i, -, hi⟩ := exists_index hT hC countable_empty
  obtain ⟨j, hij, hj⟩ := exists_index hT hC (countable_singleton i)
  obtain ⟨a, b, hab⟩ := exists_pair_ne K
  obtain ⟨x, -, hx⟩ := exists_coord_eq (ρ := ρ) hv ((countable_singleton j).insert i)
    (Classical.arbitrary R) fun t ↦ if t = i then a else b
  have h (t : T) : Continuous fun x : View ρ v ↦ x.coord t :=
    (continuous_apply t).comp isInducing_coord.continuous
  have hcl : IsClosed {x : View ρ v | x.coord i = x.coord j} := isClosed_eq (h i) (h j)
  have hxC := closure_minimal (fun y hy ↦ (hi y hy).trans (hj y hy).symm) hcl (hCd x)
  have hxi : x.coord i = a := by simpa using hx i (.inl rfl)
  have hxj : x.coord j = b := by simpa [show j ≠ i from hij] using hx j (.inr rfl)
  exact hab (hxi.symm.trans (Eq.trans hxC hxj))

/-- The layered topology is not countably tight if uncountably many indices have no parent and there
are root values with comparable labels that give different values at these indices. -/
theorem not_countablyTightSpace [T2Space K] [Preorder P]
    (hT : ¬{t | ρ.parent t = none}.Countable) {r s : R} (hrs : lab r ≤ lab s)
    (hne : v (ρ.start r) ≠ v (ρ.start s)) :
    ¬CountablyTightSpace (Layered (layer lab : View ρ v → P)) := by
  classical
  intro ht
  let x : View ρ v := Point.ofFill countable_empty r fun _ ↦ ρ.start r
  let y (J : {J : Set T // J.Countable}) : View ρ v := Point.ofFill J.property s x.val
  have hx : (⟨x⟩ : Layered (layer lab : View ρ v → P)) ∈ closure (range fun J ↦ ⟨y J⟩) := by
    refine Layered.mem_closure_iff'.2 fun V hV hxV ↦ ?_
    obtain ⟨W, hW, rfl⟩ := isInducing_coord.isOpen_iff.1 hV
    obtain ⟨F, A, hA, hs⟩ := isOpen_pi_iff.1 hW _ hxV
    refine ⟨_, ⟨⟨F, F.countable_toSet⟩, rfl⟩, hs fun t ht ↦ ?_, hrs⟩
    have : (y ⟨F, F.countable_toSet⟩).coord t = x.coord t := congrArg v (ρ.fill_of_mem ht)
    exact this ▸ (hA t ht).2
  obtain ⟨C, hCy, hC, hxC⟩ := ht.out _ _ hx
  obtain ⟨t, -, ht⟩ := exists_index hT ((hC.image Layered.base).insert x) countable_empty
  have hcl : IsClosed {z : Layered (layer lab : View ρ v → P) | z.base.coord t = v (ρ.start s)} :=
    isClosed_singleton.preimage (((continuous_apply t).comp isInducing_coord.continuous).comp
      Layered.continuous_base)
  have hxt := closure_minimal (fun z hz ↦ ?_) hcl hxC
  · exact hne ((ht x (.inl rfl)).symm.trans hxt)
  · obtain ⟨J, rfl⟩ := hCy hz
    exact ht (y J) (.inr ⟨_, hz, rfl⟩)

end Roots

end View

end TopologyByExample.Rule
