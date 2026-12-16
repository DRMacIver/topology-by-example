/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle01
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Spaces.SigmaProduct.Bundle01`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.SigmaProduct.Basic
section _Consolidated_001

/-!
# The Σ-product of a group: elements of countable support

For an index type `I` and a group `M`, the elements of the product `I → M` whose support
`{i | x i ≠ 1}` is countable form a subgroup `sigmaProduct I M` (the Σ-product of copies of `M`
based at the identity). With the subspace topology it is a Hausdorff topological group whenever
`M` is.

When `M` is compact, this subgroup is countably compact: a sequence lies in the image of the
compact product over the countable union `J` of its supports, extended by `1` off `J`. When `M`
is moreover second countable the same argument shows that it is sequentially compact. When `M` is
second countable it also has countable tightness: if `x` lies in the closure of `A`, a
closing-off argument produces countable sets `J₀ ⊆ J₁ ⊆ ⋯` of coordinates, starting from the
support of `x`, and countably many points of `A` meeting every basic box over finitely many
coordinates of `Jₙ`, whose supports lie in `Jₙ₊₁`; these points accumulate at `x`.

The file also provides the extension by `1` of a function defined on a set of coordinates
(`SigmaProduct.padFun`, and `SigmaProduct.pad` for countable sets), the diagonal copies
`SigmaProduct.diagonalOn` of `M` on countable sets of coordinates, and a closing-off lemma
`SigmaProduct.exists_countable_closed_off`.

These are standard facts about Σ-products. The write-up of the arguments for sequential
compactness and countable tightness follows a sketch proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and was checked by the agents and by Lean.

The material on sequential compactness, countable tightness, extension by `1` and closing off was
written by Claude (Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
The diagonal copies and the countable compactness of the Σ-product of an arbitrary compact group
were written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

variable (I M : Type*) [Group M]

/-- The subgroup of `I → M` of the elements with countable support. -/
def sigmaProduct : Subgroup (I → M) where
  carrier := {x | (mulSupport x).Countable}
  one_mem' := by simp
  mul_mem' := fun hx hy => (hx.union hy).mono (mulSupport_mul _ _)
  inv_mem' := fun {x} hx => by
    change (mulSupport x⁻¹).Countable
    rwa [mulSupport_inv]

variable {I M}

/-- Membership in the Σ-product: countable support. -/
theorem mem_sigmaProduct {x : I → M} : x ∈ sigmaProduct I M ↔ (mulSupport x).Countable :=
  Iff.rfl

namespace SigmaProduct

/-- The support of an element of `sigmaProduct I M` is countable. -/
theorem countable_support (x : sigmaProduct I M) : {i | x.val i ≠ 1}.Countable :=
  x.property

/-- A countable family of elements of the Σ-product is supported on a common countable set. -/
theorem common_support {D : Set (sigmaProduct I M)} (hD : D.Countable) :
    ∃ s : Set I, s.Countable ∧ ∀ x ∈ D, mulSupport x.val ⊆ s :=
  ⟨⋃ x ∈ D, mulSupport x.val, hD.biUnion fun x _ ↦ x.property,
    fun x hx ↦ subset_iUnion₂ (s := fun x (_ : x ∈ D) ↦ mulSupport x.val) x hx⟩

/-- The diagonal copy of `M` on a countable set `s` of coordinates, extended by the identity. -/
noncomputable def diagonalOn {s : Set I} (hs : s.Countable) : M →* sigmaProduct I M where
  toFun t := ⟨s.mulIndicator (fun _ ↦ t), hs.mono mulSupport_mulIndicator_subset⟩
  map_one' := Subtype.ext (mulIndicator_one (M := M) s)
  map_mul' x y := Subtype.ext (s.mulIndicator_mul (fun _ ↦ x) (fun _ ↦ y))

/-- The value of a diagonal copy. -/
theorem diagonalOn_apply {s : Set I} (hs : s.Countable) (t : M) (i : I) :
    (diagonalOn hs t).val i = s.mulIndicator (fun _ ↦ t) i :=
  rfl

open scoped Classical in
/-- Extension of a function on `J` by `1` outside `J`. -/
noncomputable def padFun (J : Set I) (y : J → M) : I → M :=
  fun i => if h : i ∈ J then y ⟨i, h⟩ else 1

/-- `padFun J y` agrees with `y` on `J`. -/
theorem padFun_of_mem {J : Set I} (y : J → M) {i : I} (h : i ∈ J) : padFun J y i = y ⟨i, h⟩ := by
  simp [padFun, h]

/-- `padFun J y` is `1` off `J`. -/
theorem padFun_of_notMem {J : Set I} (y : J → M) {i : I} (h : i ∉ J) : padFun J y i = 1 := by
  simp [padFun, h]

/-- The support of `padFun J y` lies in `J`. -/
theorem padFun_support_subset (J : Set I) (y : J → M) : {i | padFun J y i ≠ 1} ⊆ J :=
  fun i hi => by
    by_contra h
    exact hi (padFun_of_notMem y h)

/-- Restricting `padFun J y` to `J` gives back `y`. -/
theorem restrict_padFun (J : Set I) (y : J → M) : (fun i : J => padFun J y i) = y :=
  funext fun i => padFun_of_mem y i.property

/-- A function supported in `J` is the extension by `1` of its restriction to `J`. -/
theorem padFun_restrict {J : Set I} {x : I → M} (hx : {i | x i ≠ 1} ⊆ J) :
    padFun J (fun i : J => x i) = x := by
  funext i
  by_cases h : i ∈ J
  · exact padFun_of_mem _ h
  · rw [padFun_of_notMem _ h]
    by_contra h'
    exact h (hx fun e => h' e.symm)

/-- Extend a function defined on a countable set `J` of coordinates by `1` off `J`, as an element
of the Σ-product. -/
noncomputable def pad (J : Set I) (hJ : J.Countable) (y : J → M) : sigmaProduct I M :=
  ⟨padFun J y, hJ.mono (padFun_support_subset J y)⟩

/-- The underlying function of `pad J hJ y` is `padFun J y`. -/
theorem pad_val {J : Set I} (hJ : J.Countable) (y : J → M) : (pad J hJ y).val = padFun J y := rfl

/-- Restricting to `J` and extending by `1` gives back an element supported in `J`. -/
theorem pad_restrict (J : Set I) (hJ : J.Countable) (x : sigmaProduct I M)
    (hx : mulSupport x.val ⊆ J) : pad J hJ (fun i => x.val i) = x :=
  Subtype.ext (padFun_restrict hx)

/-- Closing off: for an operation `g` sending finite sets of coordinates to countable sets, there
is a countable set `J` containing `g F` for every finite `F ⊆ J`. -/
theorem exists_countable_closed_off (g : Finset I → Set I) (hg : ∀ F, (g F).Countable) :
    ∃ J : Set I, J.Countable ∧ ∀ F : Finset I, (F : Set I) ⊆ J → g F ⊆ J := by
  let step : Set I → Set I := fun s => s ∪ ⋃ F ∈ {F : Finset I | (F : Set I) ⊆ s}, g F
  let Js : ℕ → Set I := fun n => step^[n] ∅
  have hsucc (n : ℕ) : Js (n + 1) = step (Js n) := iterate_succ_apply' _ _ _
  have hc (n : ℕ) : (Js n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih =>
      rw [hsucc]
      refine ih.union (Set.Countable.biUnion ?_ fun F _ => hg F)
      refine Set.Countable.mono ?_
        ((countable_ofPred_finite_subset ih).preimage Finset.coe_injective)
      exact fun F hF => ⟨F.finite_toSet, hF⟩
  have hmono : Monotone Js := monotone_nat_of_le_succ fun n => by
    rw [hsucc]
    exact subset_union_left
  refine ⟨⋃ n, Js n, countable_iUnion hc, fun F hF => ?_⟩
  obtain ⟨n, hn⟩ := hmono.directed_le.exists_mem_subset_of_finset_subset_biUnion hF
  refine Subset.trans ?_ (subset_iUnion Js (n + 1))
  rw [hsucc]
  have hF' : F ∈ {F : Finset I | (F : Set I) ⊆ Js n} := hn
  exact (subset_biUnion_of_mem (u := g) hF').trans subset_union_right

variable [TopologicalSpace M]

/-- Extension by `1` is continuous. -/
theorem continuous_padFun (J : Set I) : Continuous (padFun (M := M) J) := by
  refine continuous_pi fun i => ?_
  by_cases h : i ∈ J
  · simpa only [padFun_of_mem _ h] using continuous_apply (⟨i, h⟩ : J)
  · simpa only [padFun_of_notMem _ h] using (continuous_const : Continuous fun _ : J → M => (1 : M))

/-- Extension by `1` is continuous. -/
theorem continuous_pad (J : Set I) (hJ : J.Countable) : Continuous (pad (M := M) J hJ) :=
  (continuous_padFun J).subtype_mk _

/-- The Σ-product of a compact group is countably compact. A sequence lies in the image of the
compact product over the union of its supports, extended by `1`. -/
instance countablyCompactSpace_sigmaProduct [CompactSpace M] :
    CountablyCompactSpace (sigmaProduct I M) := by
  refine isCountablyCompact_univ_iff.mp (.of_seq_clusterPt fun x _ ↦ ?_)
  obtain ⟨s, hs, hx⟩ := common_support (countable_range x)
  let cut : (I → M) → sigmaProduct I M := fun f ↦
    ⟨s.mulIndicator f, hs.mono mulSupport_mulIndicator_subset⟩
  have hc : Continuous cut := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    by_cases hi : i ∈ s
    · simpa only [mulIndicator_of_mem hi] using (continuous_apply (A := fun _ : I ↦ M) i)
    · simp only [mulIndicator_of_notMem hi]
      exact continuous_const
  have hmem : ∀ n, x n ∈ range cut := fun n ↦
    ⟨(x n).val, Subtype.ext (mulIndicator_eq_self.mpr (hx _ (mem_range_self n)))⟩
  obtain ⟨a, -, ha⟩ :=
    (isCompact_range hc).isCountablyCompact.seq_clusterPt x (Eventually.of_forall hmem)
  exact ⟨a, mem_univ _, ha⟩

/-- The Σ-product of a compact second-countable group is sequentially compact. -/
instance seqCompactSpace_sigmaProduct [CompactSpace M] [SecondCountableTopology M] :
    SeqCompactSpace (sigmaProduct I M) := by
  refine ⟨fun {s} _ => ?_⟩
  set J := ⋃ n, mulSupport (s n).val
  have hJ : J.Countable := countable_iUnion fun n => (s n).property
  have : Countable J := hJ.to_subtype
  let t (n : ℕ) : J → M := fun i => (s n).val i
  obtain ⟨u, φ, hφ, hu⟩ := CompactSpace.tendsto_subseq t
  have ht (n : ℕ) : pad J hJ (t n) = s n :=
    pad_restrict J hJ (s n) (subset_iUnion (fun k => mulSupport (s k).val) n)
  exact ⟨pad J hJ u, trivial, φ, hφ, by
    simpa only [comp_def, ht] using (continuous_pad J hJ).continuousAt.tendsto.comp hu⟩

/-- The Σ-product of a second-countable group has countable tightness. -/
instance countablyTightSpace_sigmaProduct [SecondCountableTopology M] :
    CountablyTightSpace (sigmaProduct I M) := by
  refine ⟨fun A x hx => ?_⟩
  classical
  set b := countableBasis M
  have hb : IsTopologicalBasis b := isBasis_countableBasis M
  let box (F : Finset (I × Set M)) : Set (sigmaProduct I M) := {y | ∀ p ∈ F, y.val p.1 ∈ p.2}
  let Φ (S : Set I) : Set (Finset (I × Set M)) := {F | ∀ p ∈ F, p.1 ∈ S ∧ p.2 ∈ b}
  have hΦ (S : Set I) (hS : S.Countable) : (Φ S).Countable := by
    refine MapsTo.countable_of_injOn (f := fun F : Finset (I × Set M) => (F : Set (I × Set M)))
      (t := {t | t.Finite ∧ t ⊆ S ×ˢ b}) (fun F hF => ⟨F.finite_toSet, fun p hp => hF p hp⟩)
      Finset.coe_injective.injOn ?_
    exact countable_ofPred_finite_subset (hS.prod (countable_countableBasis M))
  have hbox (S : Set I) (F : Finset (I × Set M)) (hF : F ∈ Φ S) : IsOpen (box F) := by
    have : box F = ⋂ p ∈ F, (fun y : sigmaProduct I M => y.val p.1) ⁻¹' p.2 := by
      ext y
      simp [box]
    rw [this]
    exact isOpen_biInter_finset fun p hp =>
      (hb.isOpen (hF p hp).2).preimage ((continuous_apply p.1).comp continuous_subtypeVal)
  have key (F : Finset (I × Set M)) : ∃ a, (A ∩ box F).Nonempty → a ∈ A ∩ box F := by
    by_cases h : (A ∩ box F).Nonempty
    · exact ⟨h.some, fun _ => h.some_mem⟩
    · exact ⟨x, fun h' => absurd h' h⟩
  choose c hc using key
  let step (S : Set I) : Set I := S ∪ ⋃ F ∈ Φ S, mulSupport (c F).val
  let J (n : ℕ) : Set I := step^[n] (mulSupport x.val)
  have hJs (n : ℕ) : J (n + 1) = step (J n) := iterate_succ_apply' step n _
  have hJc (n : ℕ) : (J n).Countable := by
    induction n with
    | zero => exact x.property
    | succ n ih =>
      rw [hJs]
      exact ih.union ((hΦ _ ih).biUnion fun F _ => (c F).property)
  have hJmono : Monotone J := monotone_nat_of_le_succ fun n => by
    rw [hJs]
    exact subset_union_left
  let K := ⋃ n, J n
  refine ⟨c '' ⋃ n, {F ∈ Φ (J n) | (A ∩ box F).Nonempty}, ?_, ?_, ?_⟩
  · rintro _ ⟨F, hF, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 hF
    exact (hc F hn.2).1
  · exact (countable_iUnion fun n => (hΦ _ (hJc n)).mono (sep_subset _ _)).image c
  rw [mem_closure_iff]
  intro o ho hxo
  obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.1 ho
  obtain ⟨E, u, hu, hEu⟩ := isOpen_pi_iff.1 ht x.val hxo
  have hV (i : I) (hi : i ∈ E) : ∃ V ∈ b, x.val i ∈ V ∧ V ⊆ u i :=
    hb.exists_subset_of_mem_open (hu i hi).2 (hu i hi).1
  choose! V hVb hxV hVu using hV
  let E' := E.filter (· ∈ K)
  have hm (i : I) (hi : i ∈ E') : ∃ m, i ∈ J m := mem_iUnion.1 (Finset.mem_filter.1 hi).2
  choose! m hm using hm
  set n := E'.sup m
  have hn (i : I) (hi : i ∈ E') : i ∈ J n := hJmono (Finset.le_sup hi) (hm i hi)
  let F := E'.image fun i => (i, V i)
  have hFΦ : F ∈ Φ (J n) := by
    intro p hp
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hp
    exact ⟨hn i hi, hVb i (Finset.mem_filter.1 hi).1⟩
  have hxF : x ∈ box F := by
    intro p hp
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hp
    exact hxV i (Finset.mem_filter.1 hi).1
  have hne : (A ∩ box F).Nonempty := by
    rw [inter_comm]
    exact mem_closure_iff.1 hx _ (hbox _ _ hFΦ) hxF
  obtain ⟨-, hcF⟩ := hc F hne
  refine ⟨c F, ?_, mem_image_of_mem c (mem_iUnion.2 ⟨n, hFΦ, hne⟩)⟩
  apply hEu
  intro i hi
  by_cases hiK : i ∈ K
  · exact hVu i hi (hcF (i, V i) (Finset.mem_image_of_mem _ (Finset.mem_filter.2 ⟨hi, hiK⟩)))
  · have h1 : (c F).val i = 1 := by
      by_contra h
      refine hiK (mem_iUnion.2 ⟨n + 1, ?_⟩)
      rw [hJs]
      exact Or.inr (mem_biUnion hFΦ h)
    have h2 : x.val i = 1 := by
      by_contra h
      exact hiK (mem_iUnion.2 ⟨0, h⟩)
    rw [h1, ← h2]
    exact (hu i hi).2

/-- The Σ-product of a Hausdorff topological group is a Hausdorff topological group. -/
theorem isTopologicalGroup_t2_sigmaProduct [IsTopologicalGroup M] [T2Space M] :
    IsTopologicalGroup (sigmaProduct I M) ∧ T2Space (sigmaProduct I M) :=
  ⟨inferInstance, inferInstance⟩

end SigmaProduct

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.SigmaProduct.FiniteDiscrete
section _Consolidated_002

/-!
# The Σ-product of a finite discrete group

Let `M` be a discrete group, `I` a type, and `sigmaProduct I M` the topological group of
countably supported elements of `I → M` (compact when `M` is finite). We show:

* `mem_closure_iff_cylinder`: closure in `I → M` is described by finite sets of coordinates;
* `dense_sigmaProduct`: the Σ-product is dense in `I → M`;
* `disjoint_closure_of_isClosed`: two disjoint closed subsets of `sigmaProduct I M` have disjoint
  closures in `I → M`, when `M` is finite;
* `normalSpace`: hence the Σ-product of a finite discrete group is normal;
* `exists_countable_factorization`: a continuous real function on it depends only on countably
  many coordinates, so it factors through the restriction `restrictHom J` to a countable set `J`
  of coordinates, a continuous homomorphism onto the second-countable group `J → M`;
* `not_lindelofSpace`: it is not Lindelöf when `I` is uncountable and `M` is nontrivial;
  more generally (`not_lindelofSpace_of_le`), no subgroup of `I → M` containing the Σ-product
  and missing some point of `I → M` is Lindelöf.

Countable compactness, normality and the factorization of continuous real functions for such
Σ-products are known; the arguments written out here were proposed by an AI model (OpenAI's
Codex, GPT-6.2 Astra) and checked by the agents and by Lean. Not checked by a human.

Except for `dense_sigmaProduct` and `not_lindelofSpace_of_le`, this file was written by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman). Those two results
were written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.SigmaProduct

variable {I M : Type*} [Group M] [TopologicalSpace M]

section Discrete

variable [DiscreteTopology M]

omit [Group M] in
/-- In a power of a discrete space, a point lies in the closure of `T` iff for every finite set
of coordinates some point of `T` agrees with it there. -/
theorem mem_closure_iff_cylinder {T : Set (I → M)} {p : I → M} :
    p ∈ closure T ↔ ∀ F : Finset I, ∃ t ∈ T, ∀ i ∈ F, t i = p i := by
  constructor
  · intro hp F
    have ho : IsOpen {t : I → M | ∀ i ∈ F, t i = p i} := by
      have e : {t : I → M | ∀ i ∈ F, t i = p i} = ⋂ i ∈ F, (fun t : I → M => t i) ⁻¹' {p i} := by
        ext; simp
      rw [e]
      exact isOpen_biInter_finset fun i _ => (isOpen_discrete _).preimage (continuous_apply i)
    obtain ⟨t, ht, htT⟩ := mem_closure_iff.1 hp _ ho fun _ _ => rfl
    exact ⟨t, htT, ht⟩
  · intro h
    rw [mem_closure_iff]
    intro U hU hpU
    obtain ⟨F, u, hu, hFU⟩ := isOpen_pi_iff.1 hU p hpU
    obtain ⟨t, htT, ht⟩ := h F
    exact ⟨t, hFU fun i hi => (ht i hi) ▸ (hu i hi).2, htT⟩

/-- The Σ-product of a discrete group is dense in the full power. -/
theorem dense_sigmaProduct : Dense (sigmaProduct I M : Set (I → M)) := by
  intro x
  apply mem_closure_iff_cylinder.mpr
  intro F
  let p := pad (F : Set I) F.countable_toSet fun i => x i
  exact ⟨p.val, p.property, fun i hi => padFun_of_mem (fun j : (F : Set I) => x j) hi⟩

/-- If `C` is closed in `sigmaProduct I M`, `J` is countable, and for every finite `F` some point of
`C`, supported in `J` whenever `F ⊆ J`, agrees with `p` on `F`, then `p` truncated to `J` lies
in `C`. -/
private theorem pad_mem_of_closed {C : Set (sigmaProduct I M)} (hC : IsClosed C) {J : Set I}
    (hJ : J.Countable) (p : I → M) (c : Finset I → sigmaProduct I M) (hcC : ∀ F, c F ∈ C)
    (hcp : ∀ F, ∀ i ∈ F, (c F).val i = p i)
    (hcJ : ∀ F : Finset I, (F : Set I) ⊆ J → {i | (c F).val i ≠ 1} ⊆ J) :
    pad J hJ (fun i : J => p i) ∈ C := by
  classical
  rw [← hC.closure_eq, closure_subtype, mem_closure_iff_cylinder]
  intro E
  refine ⟨(c (E.filter (· ∈ J))).val, mem_image_of_mem _ (hcC _), fun i hi => ?_⟩
  rw [pad_val]
  by_cases hiJ : i ∈ J
  · rw [padFun_of_mem _ hiJ]
    exact hcp _ i (Finset.mem_filter.2 ⟨hi, hiJ⟩)
  · rw [padFun_of_notMem _ hiJ]
    by_contra h
    exact hiJ (hcJ _ (fun j hj => (Finset.mem_filter.1 hj).2) h)

/-- **Coordinate lemma.** Disjoint closed subsets of `sigmaProduct I M` have disjoint closures in
the full power `I → M`. -/
theorem disjoint_closure_of_isClosed {A B : Set (sigmaProduct I M)} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (Subtype.val '' A)) (closure (Subtype.val '' B)) := by
  rw [Set.disjoint_left]
  intro p hpA hpB
  have key : ∀ {C : Set (sigmaProduct I M)}, p ∈ closure (Subtype.val '' C) →
      ∀ F : Finset I, ∃ x ∈ C, ∀ i ∈ F, x.val i = p i := by
    intro C hC F
    obtain ⟨_, ⟨x, hx, rfl⟩, h⟩ := mem_closure_iff_cylinder.1 hC F
    exact ⟨x, hx, h⟩
  choose a haA hap using key hpA
  choose b hbB hbp using key hpB
  obtain ⟨J, hJ, hJF⟩ := exists_countable_closed_off
    (fun F => {i | (a F).val i ≠ 1} ∪ {i | (b F).val i ≠ 1})
    (fun F => (countable_support (a F)).union (countable_support (b F)))
  exact disjoint_left.1 hAB
    (pad_mem_of_closed hA hJ p a haA hap fun F hF => subset_union_left.trans (hJF F hF))
    (pad_mem_of_closed hB hJ p b hbB hbp fun F hF => subset_union_right.trans (hJF F hF))

/-- No subgroup of `I → M` containing the Σ-product and missing a point `p` of `I → M` is
Lindelöf. -/
theorem not_lindelofSpace_of_le {G : Subgroup (I → M)} (h : sigmaProduct I M ≤ G)
    {p : I → M} (hp : p ∉ G) : ¬ LindelofSpace G := by
  intro _
  let U (i : I) := {x : G | x.val i ≠ p i}
  have hU (i : I) : IsOpen (U i) :=
    isOpen_ne_fun ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  have cover : (univ : Set G) ⊆ ⋃ i, U i := by
    intro x _
    obtain ⟨i, hi⟩ := Function.ne_iff.mp (show x.val ≠ p from fun e => hp (e ▸ x.property))
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨J, hJ, hcov⟩ := isLindelof_univ.elim_countable_subcover U hU cover
  let x := pad J hJ (fun j => p j)
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (⟨x.val, h x.property⟩ : G)))
  obtain ⟨hiJ, hx⟩ := mem_iUnion.mp hi
  exact hx (padFun_of_mem (fun j : J => p j) hiJ)

end Discrete

variable [DiscreteTopology M] [Finite M]

/-- `sigmaProduct I M` is not Lindelöf when `I` is uncountable and `M` nontrivial. -/
theorem not_lindelofSpace [Nontrivial M] (hI : ¬ Countable I) :
    ¬ LindelofSpace (sigmaProduct I M) := by
  intro hL
  have : CompactSpace (sigmaProduct I M) := LindelofSpace.compactSpace
  obtain ⟨m, hm⟩ := exists_ne (1 : M)
  have hcl : IsClosed (range (Subtype.val : sigmaProduct I M → I → M)) :=
    (isCompact_range continuous_subtypeVal).isClosed
  have hmem : (fun _ : I => m) ∈ closure (range (Subtype.val : sigmaProduct I M → I → M)) := by
    classical
    rw [mem_closure_iff_cylinder]
    intro F
    have hsupp : {i | (if i ∈ F then m else 1) ≠ 1}.Countable := by
      refine F.countable_toSet.mono fun i hi => ?_
      by_contra h
      exact hi (ite_eq_right_iff.2 fun hc => absurd hc h)
    exact ⟨_, ⟨⟨_, hsupp⟩, rfl⟩, fun i hi => ite_eq_left_iff.2 fun hc => absurd hi hc⟩
  rw [hcl.closure_eq] at hmem
  obtain ⟨x, hx⟩ := hmem
  have huniv : {i | x.val i ≠ 1} = univ := by
    ext i
    simp [hx, hm]
  exact hI (countable_univ_iff.1 (huniv ▸ x.property))

/-- `sigmaProduct I M` is normal. -/
instance normalSpace : NormalSpace (sigmaProduct I M) := by
  refine ⟨fun A B hA hB hAB => ?_⟩
  have hsep := normal_separation isClosed_closure isClosed_closure
    (disjoint_closure_of_isClosed hA hB hAB)
  exact (hsep.preimage continuous_subtypeVal).mono
    (fun x hx => subset_closure (mem_image_of_mem _ hx))
    (fun x hx => subset_closure (mem_image_of_mem _ hx))

/-- A continuous real function on `sigmaProduct I M` separates two levels `q < q'` by finitely many
coordinates. -/
private theorem exists_finset_separating {f : sigmaProduct I M → ℝ} (hf : Continuous f) (q q' : ℚ) :
    ∃ F : Finset I, ∀ x y : sigmaProduct I M, f x ≤ q → (q' : ℝ) ≤ f y → q < q' →
      ∃ i ∈ F, x.val i ≠ y.val i := by
  by_cases hqq : q < q'
  · let A := f ⁻¹' Iic (q : ℝ)
    let B := f ⁻¹' Ici (q' : ℝ)
    have hAB : Disjoint A B := by
      rw [Set.disjoint_left]
      intro x hxA hxB
      have h1 : f x ≤ q := hxA
      have h2 : (q' : ℝ) ≤ f x := hxB
      have h3 : (q : ℝ) < q' := by exact_mod_cast hqq
      linarith
    have hd := disjoint_closure_of_isClosed (isClosed_Iic.preimage hf)
      (isClosed_Ici.preimage hf) hAB
    have hK : IsCompact (closure (Subtype.val '' A) ×ˢ closure (Subtype.val '' B)) :=
      isClosed_closure.isCompact.prod isClosed_closure.isCompact
    obtain ⟨F, hF⟩ := hK.elim_finite_subcover
      (fun i : I => {pq : (I → M) × (I → M) | pq.1 i ≠ pq.2 i})
      (fun i => isOpen_ne_fun ((continuous_apply i).comp continuous_fst)
        ((continuous_apply i).comp continuous_snd))
      (by
        rintro ⟨p, p'⟩ ⟨hp, hp'⟩
        have hne : p ≠ p' := fun h => disjoint_left.1 hd hp (h ▸ hp')
        obtain ⟨i, hi⟩ := Function.ne_iff.1 hne
        exact mem_iUnion.2 ⟨i, hi⟩)
    refine ⟨F, fun x y hx hy _ => ?_⟩
    have := hF (mk_mem_prod (subset_closure (mem_image_of_mem Subtype.val (show x ∈ A from hx)))
      (subset_closure (mem_image_of_mem Subtype.val (show y ∈ B from hy))))
    simpa only [mem_iUnion, mem_ofPred_eq, exists_prop] using this
  · exact ⟨∅, fun _ _ _ _ h => absurd h hqq⟩

/-- Restriction of `sigmaProduct I M` to a set `J` of coordinates, a homomorphism. -/
def restrictHom (J : Set I) : sigmaProduct I M →* (J → M) :=
  MonoidHom.mk' (fun x i => x.val i) fun _ _ => rfl

omit [DiscreteTopology M] [Finite M] in
/-- Restriction is continuous. -/
theorem continuous_restrictHom (J : Set I) : Continuous (restrictHom (M := M) J) :=
  continuous_pi fun i => (continuous_apply i.val).comp continuous_subtypeVal

omit [TopologicalSpace M] [DiscreteTopology M] [Finite M] in
/-- Restriction undoes `pad`. -/
theorem restrictHom_pad {J : Set I} (hJ : J.Countable) (y : J → M) :
    restrictHom J (pad J hJ y) = y :=
  restrict_padFun J y

/-- Every continuous real function on `sigmaProduct I M` depends on countably many coordinates:
it factors through the restriction to a countable set `J` of coordinates, followed by extension
by `1`. -/
theorem exists_countable_factorization {f : sigmaProduct I M → ℝ} (hf : Continuous f) :
    ∃ (J : Set I) (hJ : J.Countable), ∀ x, f (pad J hJ (restrictHom J x)) = f x := by
  choose F hF using exists_finset_separating hf
  let J : Set I := ⋃ qq : ℚ × ℚ, (F qq.1 qq.2 : Set I)
  have hJ : J.Countable := countable_iUnion fun qq => (F _ _).countable_toSet
  have key (x y : sigmaProduct I M) (hxy : restrictHom J x = restrictHom J y) : ¬ f x < f y := by
    intro hlt
    obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hlt
    obtain ⟨q', hqq', hq'y⟩ := exists_rat_btwn hqy
    obtain ⟨i, hiF, hi⟩ := hF q q' x y hxq.le hq'y.le (by exact_mod_cast hqq')
    exact hi (congrFun hxy ⟨i, mem_iUnion.2 ⟨(q, q'), hiF⟩⟩)
  refine ⟨J, hJ, fun x => ?_⟩
  have h := (restrictHom_pad hJ (restrictHom J x)).symm
  exact le_antisymm (not_lt.1 (key _ _ h)) (not_lt.1 (key _ _ h.symm))

end TopologyByExample.SigmaProduct

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.SigmaProduct.Extent
section _Consolidated_003

/-!
# Extent and `ℝ`-factorizability of Σ-products

* `topExtent_le`: the Σ-product of a compact group has countable extent, since it is countably
  compact and so every closed discrete subset is finite;
* `rFactorizableGroup`: the Σ-product of a finite discrete group is `ℝ`-factorizable, since every
  continuous real function factors through the restriction to a countable set of coordinates.

The arguments were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function
open TopologyByExample.OpenProblems (topExtent)
open scoped Cardinal

namespace TopologyByExample.SigmaProduct

variable {I M : Type} [Group M] [TopologicalSpace M]

/-- The extent of the Σ-product of a compact group (for instance a finite one) is countable: it is
countably compact, so every closed discrete subset is finite. -/
theorem topExtent_le [CompactSpace M] : topExtent (sigmaProduct I M) ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨D, hDc, hDd, rfl⟩
  by_contra h
  have hinf : D.Infinite := fun hf => h hf.countable.le_aleph0
  obtain ⟨a, -, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ D) hinf
  have haD : a ∈ D := hDc.closure_eq ▸ mem_closure_iff_clusterPt.2 ha.clusterPt
  have hbot := discreteTopology_subtype_iff.1 (isDiscrete_iff_discreteTopology.1 hDd) a haD
  exact ha.ne hbot

/-- The Σ-product of a finite discrete group is `ℝ`-factorizable: every continuous real function
factors through the restriction to a countable set of coordinates. -/
theorem rFactorizableGroup [DiscreteTopology M] [Finite M] [IsTopologicalGroup M] :
    RFactorizableGroup (sigmaProduct I M) := by
  intro f hf
  obtain ⟨J, hJ, h⟩ := exists_countable_factorization hf
  have : Countable J := hJ.to_subtype
  exact ⟨J → M, inferInstance, inferInstance, restrictHom J, f ∘ pad J hJ, inferInstance,
    inferInstance, inferInstance, continuous_restrictHom J,
    fun y => ⟨pad J hJ y, restrictHom_pad hJ y⟩, hf.comp (continuous_pad J hJ),
    fun x => (h x).symm⟩

end TopologyByExample.SigmaProduct

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.SigmaProduct.PerfectGroup
section _Consolidated_004

/-!
# Dense pseudocompact subgroups of the Σ-product of a finite perfect group

Let `F` be a finite discrete group and `sigmaProduct ι F` the countably supported elements of
`ι → F`. A dense pseudocompact subgroup realizes every countable coordinate pattern of the
group (`exists_match`): its projection onto countably many coordinates is pseudocompact in a
second countable metrizable space, hence compact and closed.

Given two elements, first match the first element on the support of the second, then match the
second on the support of the first match. The resulting commutator is exactly the original one
(`commutator_mem`). When `F` is perfect, the subgroup therefore contains every diagonal copy of
`F` on a countable set of coordinates, and finiteness of `F` gives the whole group
(`eq_univ_of_dense_pseudocompact`): the Σ-product of a finite discrete perfect group has no
proper dense pseudocompact subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter TopologicalSpace
open scoped commutatorElement

namespace TopologyByExample.SigmaProduct

variable {ι F : Type*} [Group F] [TopologicalSpace F] [Finite F] [DiscreteTopology F]

/-- Projecting a dense pseudocompact subspace onto countably many coordinates yields
the entire projection. Its image is pseudocompact in a second countable metrizable
space, hence compact and closed. -/
theorem exists_match {D : Set (sigmaProduct ι F)} (hd : Dense D) (hp : PseudocompactSpace D)
    {s : Set ι} (hs : s.Countable) (g : sigmaProduct ι F) :
    ∃ x ∈ D, ∀ i ∈ s, x.val i = g.val i := by
  have : Countable s := hs
  let p : sigmaProduct ι F → (s → F) := fun x i ↦ x.val i.val
  have pc : Continuous p := continuous_pi fun i ↦
    (continuous_apply i.val).comp continuous_subtypeVal
  let q : D → (s → F) := p ∘ Subtype.val
  have qc : Continuous q := pc.comp continuous_subtypeVal
  have : PseudocompactSpace (range q) :=
    PseudocompactSpace.of_surjective qc.rangeFactorization rangeFactorization_surjective
  have : CountablyCompactSpace (range q) :=
    countablyCompactSpace_of_limitPointCompact
      limitPointCompact_of_normalSpace_of_pseudocompactSpace
  have hc : IsCompact (range q) := isCompact_iff_compactSpace.mpr LindelofSpace.compactSpace
  have hg : p g ∈ range q :=
    hd.denseRange_subtypeVal.induction_on (p := fun x ↦ p x ∈ range q) g
      (hc.isClosed.preimage pc) (fun x ↦ mem_range_self x)
  obtain ⟨x, hx⟩ := hg
  exact ⟨x.val, x.property, fun i hi ↦ congrFun hx ⟨i, hi⟩⟩

/-- Matching twice suffices to recover any commutator exactly. The coordinates for
the second match depend on the element obtained in the first match. -/
theorem commutator_mem {H : Subgroup (sigmaProduct ι F)} (hd : Dense (H : Set (sigmaProduct ι F)))
    (hp : PseudocompactSpace H) (a b : sigmaProduct ι F) : ⁅a, b⁆ ∈ H := by
  obtain ⟨x, hx, hxa⟩ := exists_match hd hp (s := mulSupport b.val) b.property a
  obtain ⟨y, hy, hyb⟩ := exists_match hd hp (s := mulSupport x.val) x.property b
  have he : ⁅x, y⁆ = ⁅a, b⁆ := by
    apply Subtype.ext
    funext i
    change ⁅x.val i, y.val i⁆ = ⁅a.val i, b.val i⁆
    calc
      _ = ⁅x.val i, b.val i⁆ := by
        by_cases h : x.val i = 1
        · simp [h]
        · rw [hyb i h]
      _ = _ := by
        by_cases h : b.val i = 1
        · simp [h]
        · rw [hxa i h]
  rw [← he, commutatorElement_def]
  exact H.mul_mem (H.mul_mem (H.mul_mem hx hy) (H.inv_mem hx)) (H.inv_mem hy)

omit [TopologicalSpace F] [Finite F] [DiscreteTopology F] in
/-- For perfect factors, a subgroup containing all commutators contains each copy
of the factor supported diagonally on a countable set. -/
theorem diagonalOn_mem (hF : commutator F = ⊤) {H : Subgroup (sigmaProduct ι F)}
    (hc : ∀ a b : sigmaProduct ι F, ⁅a, b⁆ ∈ H) {s : Set ι} (hs : s.Countable) (t : F) :
    diagonalOn hs t ∈ H := by
  have hle : commutator F ≤ H.comap (diagonalOn hs) := by
    rw [commutator_eq_closure, Subgroup.closure_le]
    intro c h
    obtain ⟨a, b, rfl⟩ := mem_commutatorSet_iff.mp h
    rw [SetLike.mem_coe, Subgroup.mem_comap, map_commutatorElement]
    exact hc _ _
  rw [hF] at hle
  exact hle (Subgroup.mem_top t)

omit [TopologicalSpace F] [Finite F] [DiscreteTopology F] in
/-- A function with only finitely many values is a product of finitely many diagonal
elements. At each step remove the coordinates having one specified nonidentity value. -/
theorem mem_of_diagonalOn {H : Subgroup (sigmaProduct ι F)}
    (hd : ∀ {s : Set ι} (hs : s.Countable) (t : F), diagonalOn hs t ∈ H)
    {T : Set F} (hT : T.Finite) (g : sigmaProduct ι F)
    (hg : ∀ i, g.val i ≠ 1 → g.val i ∈ T) : g ∈ H := by
  induction T, hT using Set.Finite.induction_on generalizing g with
  | empty =>
    have he : g = 1 := Subtype.ext (funext fun i ↦ not_not.mp (fun h ↦ hg i h))
    exact he.symm ▸ H.one_mem
  | @insert a T _ _ ih =>
    let s := {i | g.val i = a} ∩ mulSupport g.val
    have hs : s.Countable := (show (mulSupport g.val).Countable from g.property).mono
      inter_subset_right
    let d := diagonalOn hs a
    have hm : d⁻¹ * g ∈ H := by
      apply ih
      intro i hi
      change (s.mulIndicator (fun _ ↦ a) i)⁻¹ * g.val i ≠ 1 at hi
      change (s.mulIndicator (fun _ ↦ a) i)⁻¹ * g.val i ∈ T
      by_cases h : i ∈ s
      · have he : g.val i = a := h.1
        simp [mulIndicator_of_mem h, he] at hi
      · simp only [mulIndicator_of_notMem h, inv_one, one_mul] at hi ⊢
        exact (mem_insert_iff.mp (hg i hi)).resolve_left (fun he ↦ h ⟨he, hi⟩)
    simpa only [d, mul_inv_cancel_left] using H.mul_mem (hd hs a) hm

/-- The countable-support subgroup of any power of a finite discrete perfect group
has no proper dense pseudocompact subgroup. -/
theorem eq_univ_of_dense_pseudocompact (hF : commutator F = ⊤) {H : Subgroup (sigmaProduct ι F)}
    (hd : Dense (H : Set (sigmaProduct ι F))) (hp : PseudocompactSpace H) :
    (H : Set (sigmaProduct ι F)) = univ := by
  refine eq_univ_of_forall fun g ↦ ?_
  exact mem_of_diagonalOn (diagonalOn_mem hF (commutator_mem hd hp)) (finite_univ) g
    (fun _ _ ↦ mem_univ _)

end TopologyByExample.SigmaProduct

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.SigmaProduct.Properties
section _Consolidated_005

/-!
# Further properties of the Σ-product of a group

For a group `M` and an index type `I`, `sigmaProduct I M` is the subgroup of `I → M` of the
elements with countable support. This file builds on Lucas Wiman’s
`SigmaProduct.Basic` and `SigmaProduct.FiniteDiscrete`.

* `single i m` is the element with value `m` at `i` and `1` elsewhere.
* `not_isGδ_singleton_one`: if `M` is nontrivial and `I` is uncountable, the identity is
  not a `Gδ` point. Countably many basic neighbourhoods of the identity together restrict
  only countably many coordinates. At a fresh coordinate, `single i m` with `m ≠ 1` belongs
  to all of them. If `M` is also T₁, this rules out perfect normality and first countability.
* `frechetUrysohnSpace_sigmaProduct`: the Σ-product of a second-countable group is
  Fréchet–Urysohn. By countable tightness a closure point of `A` is a closure point of a countable
  subset, and all the supports involved lie in one countable set `J` of coordinates. Restriction
  to `J` lands in the first-countable space `J → M`, and extension by `1` brings a convergent
  sequence back.
* `not_separableSpace`: for nontrivial T₁ `M` and uncountable `I`, a countable set misses
  the open set of elements nontrivial at a coordinate outside the union of its supports.
* `not_weaklyLocallyCompactSpace`: for nontrivial discrete `M` and uncountable `I`, a compact
  neighbourhood of the identity would be closed in `I → M` and contain a basic box whose
  closure has a point of uncountable support.
* `totallySeparatedSpace_sigmaProduct`: coordinates with values in a discrete group separate
  points by clopen sets.
* `not_weightAtMostContinuum`: for nontrivial T₀ `M`, fix `m ≠ 1`. The elements `single i m`
  distinguish the coordinates. If there are more than `2 ^ 𝔠` coordinates, the Σ-product
  has too many points to have a basis of cardinality at most `𝔠`.
* `glue`, `unglue` and `not_completelyNormalSpace_sum`: the Σ-product over `J ⊕ ℕ` contains a copy
  of the product of the Σ-product over `J` with the sequence space `ℕ → M`. By Katětov's theorem
  it is not completely normal when `J` is uncountable and `M` is finite, discrete and nontrivial.

These are standard facts about Σ-products.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.SigmaProduct

universe u

variable {I J M : Type*} [Group M]

/-! ### Elements supported at one coordinate -/

open scoped Classical in
/-- The element with value `m` at the coordinate `i` and `1` elsewhere. -/
noncomputable def single (i : I) (m : M) : sigmaProduct I M :=
  ⟨fun j => if j = i then m else 1, (countable_singleton i).mono fun j hj => by
    by_contra h
    exact hj (ite_eq_right h)⟩

/-- The value of `single i m` at `i`. -/
@[simp]
theorem single_apply_same (i : I) (m : M) : (single i m).val i = m :=
  ite_eq_left rfl

/-- The value of `single i m` away from `i`. -/
theorem single_apply_of_ne {i j : I} (m : M) (h : j ≠ i) : (single i m).val j = 1 :=
  ite_eq_right h

/-- Distinct coordinates give distinct elements `single i m`, for `m ≠ 1`. -/
theorem single_injective {m : M} (hm : m ≠ 1) :
    Injective fun i : I => (single i m : sigmaProduct I M) := by
  intro i j hij
  by_contra hne
  have h : (single i m).val i = (single j m).val i := congrArg (fun x => x.val i) hij
  rw [single_apply_same, single_apply_of_ne m hne] at h
  exact hm h

variable [TopologicalSpace M]

/-! ### The identity is not a `Gδ` point -/

/-- Over an uncountable index type, the identity of the Σ-product of a nontrivial group is not a
`Gδ` point. -/
theorem not_isGδ_singleton_one [Nontrivial M] (hI : ¬ Countable I) :
    ¬ IsGδ ({1} : Set (sigmaProduct I M)) := by
  rintro ⟨T, hTo, hTc, hT⟩
  have key : ∀ t ∈ T, ∃ F : Finset I,
      ∀ y : sigmaProduct I M, (∀ i ∈ F, y.val i = 1) → y ∈ t := by
    intro t ht
    have h1 : (1 : sigmaProduct I M) ∈ t := by
      have h : (1 : sigmaProduct I M) ∈ ⋂₀ T := hT ▸ mem_singleton _
      exact h t ht
    obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.1 (hTo t ht)
    obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.1 hU _ h1
    refine ⟨F, fun y hy => hsub fun i hi => ?_⟩
    rw [hy i hi]
    exact (hu i hi).2
  choose! F hF using key
  have hJ : (⋃ t ∈ T, (F t : Set I)).Countable :=
    hTc.biUnion fun t _ => (F t).countable_toSet
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ t ∈ T, (F t : Set I) := by
    by_contra h
    push Not at h
    exact hI (countable_univ_iff.1 (hJ.mono fun i _ => h i))
  obtain ⟨m, hm⟩ := exists_ne (1 : M)
  have hmem : single i m ∈ ⋂₀ T := by
    intro t ht
    refine hF t ht _ fun j hj => single_apply_of_ne m ?_
    rintro rfl
    exact hi (mem_biUnion ht hj)
  rw [← hT, mem_singleton_iff] at hmem
  have h : (single i m).val i = (1 : sigmaProduct I M).val i := by rw [hmem]
  rw [single_apply_same] at h
  exact hm h

/-- Over an uncountable index type, the Σ-product of a nontrivial `T₁` group is not perfectly
normal. -/
theorem not_perfectlyNormalSpace [Nontrivial M] [T1Space M] (hI : ¬ Countable I) :
    ¬ PerfectlyNormalSpace (sigmaProduct I M) := fun _ =>
  not_isGδ_singleton_one hI
    (PerfectlyNormalSpace.closed_gdelta (isClosed_singleton (x := (1 : sigmaProduct I M))))

/-- Over an uncountable index type, the Σ-product of a nontrivial `T₁` group is not first
countable. -/
theorem not_firstCountableTopology [Nontrivial M] [T1Space M] (hI : ¬ Countable I) :
    ¬ FirstCountableTopology (sigmaProduct I M) := fun _ =>
  not_isGδ_singleton_one hI (IsGδ.singleton (1 : sigmaProduct I M))

/-! ### Sequences -/

/-- The Σ-product of a second-countable group is Fréchet–Urysohn. -/
instance frechetUrysohnSpace_sigmaProduct [SecondCountableTopology M] :
    FrechetUrysohnSpace (sigmaProduct I M) := by
  refine ⟨fun A x hx => ?_⟩
  obtain ⟨C, hCA, hCc, hxC⟩ := CountablyTightSpace.out A x hx
  set S : Set I := mulSupport x.val ∪ ⋃ c ∈ C, mulSupport c.val with hS
  have hSc : S.Countable := x.property.union (hCc.biUnion fun c _ => c.property)
  have : Countable S := hSc.to_subtype
  let r : sigmaProduct I M → S → M := fun y i => y.val i
  have hr : Continuous r :=
    continuous_pi fun i => (continuous_apply i.val).comp continuous_subtypeVal
  have h1 : r x ∈ closure (r '' C) :=
    image_closure_subset_closure_image hr (mem_image_of_mem r hxC)
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 h1
  choose c hc hcu using hu
  have hpc (n : ℕ) : pad S hSc (u n) = c n := by
    rw [← hcu n]
    exact pad_restrict S hSc (c n) fun i hi => Or.inr (mem_biUnion (hc n) hi)
  have hpx : pad S hSc (r x) = x := pad_restrict S hSc x subset_union_left
  refine ⟨c, fun n => hCA (hc n), ?_⟩
  have h2 := ((continuous_pad S hSc).tendsto (r x)).comp hlim
  rw [hpx] at h2
  exact h2.congr fun n => hpc n

/-! ### Separability -/

/-- Over an uncountable index type, the Σ-product of a nontrivial `T₁` group is not separable. -/
theorem not_separableSpace [Nontrivial M] [T1Space M] (hI : ¬ Countable I) :
    ¬ SeparableSpace (sigmaProduct I M) := by
  intro h
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense (sigmaProduct I M)
  have hJ : (⋃ d ∈ D, mulSupport d.val).Countable := hDc.biUnion fun d _ => d.property
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ d ∈ D, mulSupport d.val := by
    by_contra h
    push Not at h
    exact hI (countable_univ_iff.1 (hJ.mono fun i _ => h i))
  obtain ⟨m, hm⟩ := exists_ne (1 : M)
  have ho : IsOpen {y : sigmaProduct I M | y.val i ≠ 1} :=
    isOpen_compl_singleton.preimage ((continuous_apply i).comp continuous_subtypeVal)
  have hne : {y : sigmaProduct I M | y.val i ≠ 1}.Nonempty :=
    ⟨single i m, (single_apply_same i m).trans_ne hm⟩
  obtain ⟨d, hd, hdD⟩ := hD.inter_open_nonempty _ ho hne
  exact hi (mem_biUnion hdD hd)

/-! ### Compact neighbourhoods -/

/-- Over an uncountable index type, no neighbourhood of the identity of the Σ-product of a
nontrivial discrete group is compact. -/
theorem not_weaklyLocallyCompactSpace [DiscreteTopology M] [Nontrivial M] (hI : ¬ Countable I) :
    ¬ WeaklyLocallyCompactSpace (sigmaProduct I M) := by
  classical
  intro h
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (1 : sigmaProduct I M)
  obtain ⟨U, hU, hUK⟩ := (mem_nhds_subtype _ _ _).1 hKn
  obtain ⟨V, hVU, hV, h1V⟩ := mem_nhds_iff.1 hU
  obtain ⟨F, u, hu, hFV⟩ := isOpen_pi_iff.1 hV _ h1V
  obtain ⟨m, hm⟩ := exists_ne (1 : M)
  let z : I → M := fun i => if i ∈ F then 1 else m
  have hcl : IsClosed (Subtype.val '' K : Set (I → M)) :=
    (hK.image continuous_subtypeVal).isClosed
  have hz : z ∈ closure (Subtype.val '' K : Set (I → M)) := by
    rw [mem_closure_iff_cylinder]
    intro G
    have hsupp : (fun i => if i ∈ G then z i else 1) ∈ sigmaProduct I M := by
      refine mem_sigmaProduct.2 (G.countable_toSet.mono fun i hi => ?_)
      by_contra hiG
      exact hi (ite_eq_right hiG)
    refine ⟨_, ⟨⟨_, hsupp⟩, hUK (hVU (hFV fun i hi => ?_)), rfl⟩, fun i hi => ite_eq_left hi⟩
    change (if i ∈ G then z i else 1) ∈ u i
    have hval : (if i ∈ G then z i else 1) = 1 := by
      split_ifs with hG
      · exact ite_eq_left (Finset.mem_coe.1 hi)
      · rfl
    rw [hval]
    exact (hu i hi).2
  rw [hcl.closure_eq] at hz
  obtain ⟨y, -, hy⟩ := hz
  have hsub : (↑F : Set I)ᶜ ⊆ mulSupport y.val := by
    intro i hi
    have hiF : i ∉ F := hi
    rw [hy]
    change (if i ∈ F then 1 else m) ≠ 1
    rw [ite_eq_right hiF]
    exact hm
  have hall : (univ : Set I).Countable := by
    rw [← union_compl_self (↑F : Set I)]
    exact F.countable_toSet.union (y.property.mono hsub)
  exact hI (countable_univ_iff.1 hall)

/-! ### Clopen separation -/

/-- The Σ-product of a discrete group is totally separated. -/
instance totallySeparatedSpace_sigmaProduct [DiscreteTopology M] :
    TotallySeparatedSpace (sigmaProduct I M) := by
  rw [totallySeparatedSpace_iff_exists_isClopen]
  intro x y hxy
  obtain ⟨i, hi⟩ : ∃ i, x.val i ≠ y.val i := by
    by_contra h
    push Not at h
    exact hxy (Subtype.ext (funext h))
  have hc : Continuous fun z : sigmaProduct I M => z.val i :=
    (continuous_apply i).comp continuous_subtypeVal
  exact ⟨(fun z : sigmaProduct I M => z.val i) ⁻¹' {x.val i},
    (isClopen_discrete _).preimage hc, rfl, fun h => hi (Eq.symm h)⟩

/-! ### Weight -/

open scoped Cardinal in
/-- Over an index type of cardinality greater than `2 ^ 𝔠`, the Σ-product of a nontrivial `T₀`
group has no basis of cardinality at most `𝔠`. -/
theorem not_weightAtMostContinuum {I M : Type u} [Group M] [TopologicalSpace M] [T0Space M]
    [Nontrivial M] (hI : 2 ^ 𝔠 < #I) : ¬ WeightAtMostContinuum (sigmaProduct I M) := by
  intro h
  obtain ⟨m, hm⟩ := exists_ne (1 : M)
  have h1 : #I ≤ #(sigmaProduct I M) := Cardinal.mk_le_of_injective (single_injective hm)
  exact (hI.trans_le h1).not_ge h.mk_le_two_power

/-! ### Splitting off countably many coordinates -/

/-- Glue an element of the Σ-product over `J` and a sequence into an element of the Σ-product
over `J ⊕ ℕ`. -/
def glue (p : sigmaProduct J M × (ℕ → M)) : sigmaProduct (J ⊕ ℕ) M :=
  ⟨Sum.elim p.1.val p.2, ((p.1.property.image Sum.inl).union (countable_range Sum.inr)).mono
    fun s hs => by
      cases s with
      | inl j => exact Or.inl ⟨j, hs, rfl⟩
      | inr n => exact Or.inr ⟨n, rfl⟩⟩

/-- Split an element of the Σ-product over `J ⊕ ℕ` into its part over `J` and its sequence. -/
def unglue (z : sigmaProduct (J ⊕ ℕ) M) : sigmaProduct J M × (ℕ → M) :=
  (⟨fun j => z.val (Sum.inl j), (z.property.preimage Sum.inl_injective).mono fun _ hj => hj⟩,
    fun n => z.val (Sum.inr n))

omit [TopologicalSpace M] in
/-- Splitting undoes gluing. -/
theorem unglue_glue (p : sigmaProduct J M × (ℕ → M)) : unglue (glue p) = p :=
  rfl

/-- Gluing is continuous. -/
theorem continuous_glue : Continuous (glue : sigmaProduct J M × (ℕ → M) → _) := by
  refine Continuous.subtype_mk (continuous_pi fun s => ?_) _
  cases s with
  | inl j => exact (continuous_apply j).comp (continuous_subtypeVal.comp continuous_fst)
  | inr n => exact (continuous_apply n).comp continuous_snd

/-- Splitting is continuous. -/
theorem continuous_unglue : Continuous (unglue : sigmaProduct (J ⊕ ℕ) M → _) := by
  have h1 : Continuous fun z : sigmaProduct (J ⊕ ℕ) M => (unglue z).1 :=
    continuous_induced_rng.2 (continuous_pi fun j =>
      (continuous_apply (Sum.inl j)).comp continuous_subtypeVal)
  have h2 : Continuous fun z : sigmaProduct (J ⊕ ℕ) M => (unglue z).2 :=
    continuous_pi fun n => (continuous_apply (Sum.inr n)).comp continuous_subtypeVal
  exact h1.prodMk h2

/-- Gluing is an embedding. -/
theorem isEmbedding_glue : IsEmbedding (glue : sigmaProduct J M × (ℕ → M) → _) :=
  .of_leftInverse unglue_glue continuous_unglue continuous_glue

/-- The Σ-product over `J ⊕ ℕ` of a finite nontrivial discrete group is not completely normal
when `J` is uncountable: it contains the product of a space that is not perfectly normal with the
sequence space `ℕ → M`. -/
theorem not_completelyNormalSpace_sum [DiscreteTopology M] [Finite M] [Nontrivial M]
    (hJ : ¬ Countable J) : ¬ CompletelyNormalSpace (sigmaProduct (J ⊕ ℕ) M) := by
  intro h
  have hp : CompletelyNormalSpace (sigmaProduct J M × (ℕ → M)) :=
    (isEmbedding_glue (J := J) (M := M)).isInducing.completelyNormalSpace
  refine not_completelyNormalSpace_prod_of_firstCountable (X := sigmaProduct J M) (Y := ℕ → M)
    (not_perfectlyNormalSpace hJ) (fun hd => ?_) hp
  have : Finite (ℕ → M) := finite_of_compact_of_discrete
  exact not_finite (ℕ → M)

end TopologyByExample.SigmaProduct

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.SigmaProduct.LargeIndex
section _Consolidated_006

/-!
# A countably compact group that is not realcompact

`Space` is the Σ-product of copies of the two-element discrete group over the index type
`Set (Set ℝ) ⊕ ℕ`: the functions to the two-element group that are trivial off a countable set of
coordinates, as a subspace of the product. It is a Hausdorff topological group.

The index type has more than `2 ^ 𝔠` elements, so the weight of `Space` exceeds `𝔠`, and its
summand `ℕ` splits off a copy of the Cantor group, which is used for the failure of complete
normality.

`Space` is normal, sequentially compact, countably compact, Fréchet–Urysohn, countably tight and
totally separated. It is not Lindelöf. A realcompact pseudocompact space is compact, and so is a
countably compact paracompact or metacompact space, so `Space` is not realcompact, paracompact or
metacompact. It is not separable, weakly locally compact, first countable, perfectly normal or
completely normal, and has no basis of cardinality at most `𝔠`.

The general statements are in `SigmaProduct.Basic`, `SigmaProduct.FiniteDiscrete` and
`SigmaProduct.Properties`. These are standard facts about Σ-products.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function TopologicalSpace
open TopologyByExample.SigmaProduct
open scoped Cardinal

namespace TopologyByExample.SigmaProduct.LargeIndex

/-- The two-element discrete group. -/
abbrev Two := Multiplicative (ZMod 2)

instance : Nontrivial Two := inferInstanceAs (Nontrivial (ZMod 2))

instance : Finite Two := inferInstanceAs (Finite (ZMod 2))

/-- The index type: more than `2 ^ 𝔠` coordinates, with a countably infinite block split off. -/
abbrev Index : Type := Set (Set ℝ) ⊕ ℕ

/-- The Σ-product of copies of the two-element group over `Index`. -/
abbrev Space : Type := sigmaProduct Index Two

/-- The first block of coordinates is uncountable. -/
theorem not_countable_block : ¬ Countable (Set (Set ℝ)) := fun _ =>
  have : Countable (Set ℝ) := (singleton_injective (α := Set ℝ)).countable
  have : Countable ℝ := (singleton_injective (α := ℝ)).countable
  Cardinal.not_countable_real (countable_univ_iff.2 this)

/-- The index type is uncountable. -/
theorem not_countable_index : ¬ Countable Index := fun _ =>
  not_countable_block (Sum.inl_injective (α := Set (Set ℝ)) (β := ℕ)).countable

/-- The index type has more than `2 ^ 𝔠` elements. -/
theorem two_power_continuum_lt_mk_index : 2 ^ 𝔠 < #Index :=
  calc (2 : Cardinal) ^ 𝔠 < 2 ^ (2 : Cardinal) ^ 𝔠 := Cardinal.cantor _
    _ = #(Set (Set ℝ)) := by rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]
    _ ≤ #Index := Cardinal.mk_le_of_injective Sum.inl_injective

/-- `Space` is a topological group. -/
theorem has_admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure Space :=
  ⟨⟨inferInstance, inferInstance⟩⟩

/-- `Space` is Hausdorff. -/
theorem has_t2 : T2Space Space :=
  inferInstance

/-- `Space` is normal. -/
theorem has_normal : NormalSpace Space :=
  inferInstance

/-- `Space` is countably compact. -/
theorem has_countablyCompact : CountablyCompactSpace Space :=
  inferInstance

/-- `Space` is sequentially compact. -/
theorem has_sequentiallyCompact : SeqCompactSpace Space :=
  inferInstance

/-- `Space` has countable tightness. -/
theorem has_countableTightness : CountablyTightSpace Space :=
  inferInstance

/-- `Space` is totally separated. -/
theorem has_totallySeparated : TotallySeparatedSpace Space :=
  inferInstance

/-- `Space` is not Lindelöf. -/
theorem no_lindelof : ¬(LindelofSpace Space) :=
  not_lindelofSpace not_countable_index

/-- `Space` is not compact. -/
theorem no_compact : ¬(CompactSpace Space) := fun _ =>
  no_lindelof inferInstance

/-- `Space` is not realcompact: it is pseudocompact and not compact. -/
theorem no_realcompact : ¬(RealcompactSpace Space) := fun _ =>
  no_compact RealcompactSpace.compactSpace

/-- `Space` is not separable. -/
theorem no_separable : ¬(SeparableSpace Space) :=
  not_separableSpace not_countable_index

/-- `Space` is not weakly locally compact. -/
theorem no_weaklyLocallyCompact : ¬(WeaklyLocallyCompactSpace Space) :=
  not_weaklyLocallyCompactSpace not_countable_index

/-- `Space` has no basis of cardinality at most `𝔠`. -/
theorem no_weightAtMostC : ¬(WeightAtMostContinuum Space) :=
  not_weightAtMostContinuum two_power_continuum_lt_mk_index

/-- `Space` is Fréchet–Urysohn. -/
theorem has_frechetUrysohn : FrechetUrysohnSpace Space :=
  inferInstance

/-- `Space` is not completely normal. -/
theorem no_completelyNormal : ¬(CompletelyNormalSpace Space) :=
  not_completelyNormalSpace_sum not_countable_block

/-- `Space` is not first countable. -/
theorem no_firstCountable : ¬(FirstCountableTopology Space) :=
  not_firstCountableTopology not_countable_index

/-- `Space` is not perfectly normal. -/
theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Space) :=
  not_perfectlyNormalSpace not_countable_index

/-- `Space` is not metacompact: it is countably compact and not compact. -/
theorem no_metacompact : ¬(MetacompactSpace Space) := fun _ =>
  no_compact compactSpace_of_metacompactSpace_of_countablyCompactSpace

/-- `Space` is not paracompact: it is countably compact and not compact. -/
theorem no_paracompact : ¬(ParacompactSpace Space) := fun _ =>
  no_compact compactSpace_of_paracompactSpace_of_countablyCompactSpace

end TopologyByExample.SigmaProduct.LargeIndex

end

end _Consolidated_006
