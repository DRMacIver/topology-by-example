/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.CompactHausdorffProperties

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
