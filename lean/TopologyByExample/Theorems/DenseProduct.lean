/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteFamilyExpansions
public import TopologyByExample.Theorems.CpExtraDensity
public import TopologyByExample.Theorems.TinyBundle001

/-!
# Dense subspaces of products

Let `F : X → C → K` be inducing with dense range, where `K` is separable and second countable. The
closure of an open subset of `X` is determined by countably many coordinates. So a family of points
of `X` that is constant on each countable set of coordinates, up to countably many members, cannot
be split by open sets into two uncountable parts with disjoint closures. We call such a family
thick if moreover its subsets are closed. A continuous real function is constant on a thick family
up to countably many members, and a space with a thick family is not countably paracompact.

## Main definitions

* `TopologyByExample.IsThick`: thick families of points.

## Main statements

* `TopologyByExample.DenseProduct.exists_countable_control`: closures of open sets in a product.
* `TopologyByExample.DenseProduct.isPreconnected`: connectedness from countable sets of coordinates.
* `TopologyByExample.IsThick.exists_const` and
  `TopologyByExample.IsThick.not_countablyParacompactSpace`.
* `TopologyByExample.metacompactSpace_of_pieces`: metacompactness from maps to metrizable spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

/-- An uncountable family of different points, all of whose subsets are closed, such that every
open set with uncountably many members of the family has all but countably many in its closure. -/
structure IsThick {X ι : Type*} [TopologicalSpace X] (e : ι → X) : Prop where
  /-- The points are different. -/
  injective : Function.Injective e
  /-- There are uncountably many of them. -/
  uncountable : Uncountable ι
  /-- Every set of members is closed. -/
  isClosed : ∀ S : Set ι, IsClosed (e '' S)
  /-- Closures of open sets with uncountably many members contain almost all members. -/
  closure : ∀ U : Set X, IsOpen U → ¬{i | e i ∈ U}.Countable → {i | e i ∉ closure U}.Countable

namespace IsThick

variable {X ι : Type*} [TopologicalSpace X] {e : ι → X}

/-- A continuous real function is constant on a thick family up to countably many members. -/
theorem exists_const (h : IsThick e) {f : X → ℝ} (hf : Continuous f) :
    ∃ c, {i | f (e i) ≠ c}.Countable := by
  have := h.uncountable
  have key (q : ℝ) : {i | f (e i) < q}.Countable ∨ {i | q < f (e i)}.Countable := by
    refine or_iff_not_imp_left.2 fun hq ↦ ?_
    have h0 := h.closure {x | f x < q} (isOpen_lt hf continuous_const) hq
    refine h0.mono fun i (hi : q < f (e i)) ↦ show e i ∉ _ from fun hi' ↦ ?_
    have h1 : f (e i) ≤ q := closure_minimal (s := {x | f x < q}) (t := {x | f x ≤ q})
      (fun x (hx : f x < q) ↦ show f x ≤ q from hx.le) (isClosed_le hf continuous_const) hi'
    exact hi.not_ge h1
  let A : Set ℝ := {q | {i | f (e i) < q}.Countable}
  have hdown {q r : ℝ} (hr : r ∈ A) (hqr : q ≤ r) : q ∈ A :=
    Countable.mono (fun i (hi : f (e i) < q) ↦ hi.trans_le hqr) hr
  have hne : A.Nonempty := by
    by_contra hA
    refine not_countable_univ (α := ι) ((countable_iUnion fun n : ℕ ↦
      (key (-n)).resolve_left fun h' ↦ hA ⟨_, h'⟩).mono fun i _ ↦ ?_)
    obtain ⟨n, hn⟩ := exists_nat_gt (-f (e i))
    exact mem_iUnion.2 ⟨n, by simp only [mem_ofPred_eq]; linarith⟩
  have hbdd : BddAbove A := by
    by_contra hA
    refine not_countable_univ (α := ι) (Countable.mono
      (s₂ := ⋃ n : ℕ, {i | f (e i) < n}) (fun i _ ↦ ?_) (countable_iUnion fun n ↦ ?_))
    · obtain ⟨n, hn⟩ := exists_nat_gt (f (e i))
      exact mem_iUnion.2 ⟨n, hn⟩
    · obtain ⟨q, hq, hn⟩ := not_bddAbove_iff.1 hA n
      exact hdown hq hn.le
  refine ⟨sSup A, ?_⟩
  have hlow (n : ℕ) : {i | f (e i) < sSup A - 1 / (n + 1)}.Countable := by
    obtain ⟨q, hq, hn⟩ := exists_lt_of_lt_csSup hne
      (show sSup A - 1 / ((n : ℝ) + 1) < sSup A by
        linarith [Nat.one_div_pos_of_nat (α := ℝ) (n := n)])
    exact hdown hq hn.le
  have hup (n : ℕ) : {i | sSup A + 1 / (n + 1) < f (e i)}.Countable := by
    refine (key _).resolve_left fun h' ↦ ?_
    have := le_csSup hbdd h'
    linarith [Nat.one_div_pos_of_nat (α := ℝ) (n := n)]
  refine ((countable_iUnion hlow).union (countable_iUnion hup)).mono fun i hi ↦ ?_
  rcases lt_or_gt_of_ne hi with h' | h'
  · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 h')
    exact Or.inl (mem_iUnion.2 ⟨n, by simp only [mem_ofPred_eq]; linarith⟩)
  · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 h')
    exact Or.inr (mem_iUnion.2 ⟨n, by simp only [mem_ofPred_eq]; linarith⟩)

/-- A space with a thick family is not countably paracompact. -/
theorem not_countablyParacompactSpace (h : IsThick e) : ¬CountablyParacompactSpace X := by
  intro _
  have := h.uncountable
  -- Split the index set into countably many uncountable parts.
  obtain ⟨k, hk⟩ : ∃ k : ι → ℕ, ∀ n, ¬(k ⁻¹' {n}).Countable := by
    obtain ⟨φ⟩ : Nonempty (ι ≃ ι × ℕ) := by
      refine Cardinal.eq.1 ?_
      simp [Cardinal.mul_eq_left (Cardinal.aleph0_le_mk ι) (Cardinal.aleph0_le_mk ι)
        Cardinal.aleph0_ne_zero]
    refine ⟨fun i ↦ (φ i).2, fun n hn ↦ not_countable_univ (α := ι) ?_⟩
    refine (hn.preimage (f := fun i ↦ φ.symm (i, n)) fun i j hij ↦ ?_).mono fun i _ ↦ by simp
    exact congrArg Prod.fst (φ.symm.injective hij)
  let U (n : ℕ) : Set X := (e '' {i | n ≤ k i})ᶜ
  obtain ⟨V, hVo, hVu, hVl, hVr⟩ := CountablyParacompactSpace.locallyFinite_refinement (range U)
    (countable_range _) (forall_mem_range.2 fun n ↦ (h.isClosed _).isOpen_compl) (by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : ∃ i, e i = x
      · obtain ⟨i, rfl⟩ := hx
        refine mem_sUnion.2 ⟨_, mem_range_self (k i + 1), ?_⟩
        rintro ⟨j, hj, hij⟩
        rw [h.injective hij] at hj
        exact absurd hj (by simp)
      · exact mem_sUnion.2 ⟨_, mem_range_self 0, fun ⟨i, _, hi⟩ ↦ hx ⟨i, hi⟩⟩)
  -- The union of the members inside no `U m` with `m ≤ n` contains the members of the part `n`.
  let G (n : ℕ) : Set V := {v | ¬∃ m ≤ n, (v : Set X) ⊆ U m}
  have hG (n : ℕ) : {i | e i ∉ _root_.closure (⋃ v ∈ G n, (v : Set X))}.Countable := by
    refine h.closure _ (isOpen_biUnion fun v _ ↦ hVo _ v.property) fun hc ↦ hk n (hc.mono ?_)
    intro i (hi : k i = n)
    obtain ⟨v, hv, hiv⟩ := mem_sUnion.1 (hVu.symm ▸ mem_univ (e i) : e i ∈ ⋃₀ V)
    refine mem_iUnion₂.2 ⟨⟨v, hv⟩, ?_, hiv⟩
    rintro ⟨m, hm, hvm⟩
    exact hvm hiv ⟨i, hm.trans hi.ge, rfl⟩
  obtain ⟨i, hi⟩ : ∃ i, ∀ n, e i ∈ _root_.closure (⋃ v ∈ G n, (v : Set X)) := by
    by_contra! hc
    exact not_countable_univ (α := ι) ((countable_iUnion hG).mono fun i _ ↦ mem_iUnion.2 (hc i))
  obtain ⟨W, hW, hfin⟩ := hVl (e i)
  choose m hm using fun v : V ↦ (hVr v v.property)
  choose r hr using fun v : V ↦ (hm v).1
  obtain ⟨n, hn⟩ := (hfin.image r).bddAbove
  obtain ⟨x, hxW, hx⟩ := mem_closure_iff_nhds.1 (hi n) W hW
  obtain ⟨v, hv, hxv⟩ := mem_iUnion₂.1 hx
  exact hv ⟨r v, hn ⟨v, ⟨x, hxv, hxW⟩, rfl⟩, (hr v).symm ▸ (hm v).2⟩

/-- The set of members of a thick family is closed. -/
theorem isClosed_range (h : IsThick e) : IsClosed (range e) := image_univ ▸ h.isClosed univ

/-- If every point has a neighbourhood with at most one member of a family, then every set of
members is closed. -/
theorem _root_.TopologyByExample.isClosed_image_of_subsingleton [T1Space X]
    (h : ∀ x, ∃ U ∈ 𝓝 x, (U ∩ range e).Subsingleton) (S : Set ι) : IsClosed (e '' S) := by
  refine isClosed_of_closure_subset fun g hg ↦ ?_
  obtain ⟨U, hU, hs⟩ := h g
  by_contra hgS
  obtain ⟨f, hf⟩ := mem_closure_iff_nhds.1 hg U hU
  have hfg : g ≠ f := fun h ↦ hgS (h ▸ hf.2)
  obtain ⟨f', hf', hS'⟩ := mem_closure_iff_nhds.1 hg (U ∩ {f}ᶜ)
    (inter_mem hU (isOpen_compl_singleton.mem_nhds hfg))
  exact hf'.2 (hs ⟨hf'.1, image_subset_range _ _ hS'⟩ ⟨hf.1, image_subset_range _ _ hf.2⟩)

/-- An uncountable subfamily of a thick family is thick. -/
theorem comp (h : IsThick e) {κ : Type*} [Uncountable κ] {u : κ → ι}
    (hu : Function.Injective u) : IsThick (e ∘ u) where
  injective := h.injective.comp hu
  uncountable := inferInstance
  isClosed S := image_comp e u S ▸ h.isClosed _
  closure U hU hc := (h.closure U hU fun h' ↦ hc (h'.preimage hu)).preimage hu

/-- The image of a thick family under a closed embedding is thick. -/
theorem map (h : IsThick e) {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedEmbedding f) : IsThick (f ∘ e) where
  injective := hf.injective.comp h.injective
  uncountable := h.uncountable
  isClosed S := image_comp f e S ▸ hf.isClosedMap _ (h.isClosed _)
  closure U hU hc := by
    refine (h.closure _ (hU.preimage hf.continuous) hc).mono fun i hi ↦ ?_
    exact show e i ∉ _root_.closure (f ⁻¹' U) from fun hi' ↦
      hi (hf.continuous.closure_preimage_subset _ hi')

end IsThick

namespace DenseProduct

variable {C K : Type*} [TopologicalSpace K]

/-- The closure of an open set in a power of a second countable space is determined by countably
many coordinates. -/
theorem exists_countable_control [SecondCountableTopology K] {U : Set (C → K)} (hU : IsOpen U) :
    ∃ J : Set C, J.Countable ∧ ∀ f g : C → K, EqOn f g J → f ∈ closure U → g ∈ closure U := by
  classical
  -- A maximal family of disjoint basic open sets inside `U`.
  let P : Set (Set (C → K)) := {W | W.Nonempty ∧ W ⊆ U ∧ ∃ (s : Finset C) (A : C → Set K),
    (∀ i, IsOpen (A i)) ∧ W = (s : Set C).pi A}
  have hz : ∀ c ⊆ {M : Set (Set (C → K)) | M ⊆ P ∧ M.PairwiseDisjoint id}, IsChain (· ⊆ ·) c →
      ∃ ub ∈ {M : Set (Set (C → K)) | M ⊆ P ∧ M.PairwiseDisjoint id}, ∀ s ∈ c, s ⊆ ub := by
    refine fun c hc hch ↦ ⟨⋃₀ c, ⟨sUnion_subset fun M hM ↦ (hc hM).1, ?_⟩,
      fun M hM ↦ subset_sUnion_of_mem hM⟩
    exact (pairwiseDisjoint_sUnion hch.directedOn).2 fun M hM ↦ (hc hM).2
  obtain ⟨M, hM⟩ : ∃ M : Set (Set (C → K)),
      Maximal (fun M : Set (Set (C → K)) ↦ M ⊆ P ∧ M.PairwiseDisjoint id) M := by
    exact zorn_subset _ hz
  have hPo {W} (hW : W ∈ P) : IsOpen W := by
    obtain ⟨-, -, s, A, hA, rfl⟩ := hW
    exact isOpen_set_pi s.finite_toSet fun i _ ↦ hA i
  have hMc : M.Countable := ccc_pi_of_separable (Y := fun _ : C ↦ K) M
    (fun W hW ↦ ⟨hPo (hM.prop.1 hW), (hM.prop.1 hW).1⟩) hM.prop.2
  have hM' (W : Set (C → K)) (hW : W ∈ M) : ∃ (s : Finset C) (A : C → Set K),
      (∀ i, IsOpen (A i)) ∧ W = (s : Set C).pi A := (hM.prop.1 hW).2.2
  choose! s A hA hW using hM'
  refine ⟨⋃ W ∈ M, s W, hMc.biUnion fun W _ ↦ (s W).countable_toSet, fun f g hfg hf ↦ ?_⟩
  refine mem_closure_iff.2 fun O hO hgO ↦ ?_
  obtain ⟨t, B, hB, ht⟩ := isOpen_pi_iff.1 hO g hgO
  -- Some member of the family contains a point close to `f` on the coordinates of `t` in `J`.
  let t' : Finset C := t.filter fun i ↦ i ∈ ⋃ W ∈ M, (s W : Set C)
  have ho : IsOpen ((t' : Set C).pi B) := isOpen_set_pi t'.finite_toSet fun i hi ↦
    (hB i (Finset.mem_filter.1 hi).1).1
  obtain ⟨h, hht, hhU⟩ := mem_closure_iff.1 hf _ ho fun i hi ↦
    hfg (Finset.mem_filter.1 hi).2 ▸ (hB i (Finset.mem_filter.1 hi).1).2
  obtain ⟨r, D, hD, hr⟩ := isOpen_pi_iff.1 (ho.inter hU) h ⟨hht, hhU⟩
  obtain ⟨W, hWM, k, hk, hkW⟩ : ∃ W ∈ M, ∃ k ∈ (t' : Set C).pi B, k ∈ W := by
    by_contra! hc
    let D' : C → Set K := fun i ↦ if i ∈ r then D i else univ
    have hD' : (r : Set C).pi D' = (r : Set C).pi D :=
      Set.pi_congr rfl fun i hi ↦ ite_eq_left (Finset.mem_coe.1 hi)
    have hN : (r : Set C).pi D ∈ P := ⟨⟨h, fun i hi ↦ (hD i hi).2⟩, fun x hx ↦ (hr hx).2, r, D',
      fun i ↦ by
        by_cases hi : i ∈ r
        · simpa [D', hi] using (hD i hi).1
        · simp [D', hi], hD'.symm⟩
    have hMN := hM.le_of_ge (y := insert ((r : Set C).pi D) M) ⟨insert_subset hN hM.prop.1,
      hM.prop.2.insert fun W hW _ ↦ disjoint_left.2 fun x hx hx' ↦ hc W hW x (hr hx).1 hx'⟩
      (subset_insert _ _)
    exact hc _ (hMN (mem_insert _ _)) h hht fun i hi ↦ (hD i hi).2
  -- Change that point outside the coordinates of the member.
  refine ⟨fun i ↦ if i ∈ s W then k i else g i, ht fun i hi ↦ ?_,
    (hM.prop.1 hWM).2.1 ((hW W hWM).ge ?_)⟩
  · dsimp only
    split_ifs with hs
    · exact hk i (Finset.mem_filter.2 ⟨hi, mem_biUnion hWM hs⟩)
    · exact (hB i hi).2
  · intro i hi
    simpa [Finset.mem_coe.1 hi] using (hW W hWM).le hkW i hi

variable {X : Type*} [TopologicalSpace X] {F : X → C → K}

/-- Closures of open sets under a map to a product with dense range. -/
theorem closure_preimage (hF : IsInducing F) (hd : DenseRange F) {W : Set (C → K)}
    (hW : IsOpen W) : closure (F ⁻¹' W) = F ⁻¹' closure W := by
  rw [hF.closure_eq_preimage_closure_image, image_preimage_eq_inter_range]
  exact congrArg _ (Subset.antisymm (closure_mono inter_subset_left)
    (closure_minimal (hd.open_subset_closure_inter hW) isClosed_closure))

/-- A family of points that is constant on every countable set of coordinates, up to countably many
members, satisfies the last condition for thick families. -/
theorem closure_of_const [SecondCountableTopology K] (hF : IsInducing F) (hd : DenseRange F)
    {ι : Type*} {e : ι → X}
    (he : ∀ J : Set C, J.Countable → ∃ c : C → K, {i | ¬EqOn (F (e i)) c J}.Countable)
    {U : Set X} (hU : IsOpen U) (hc : ¬{i | e i ∈ U}.Countable) :
    {i | e i ∉ closure U}.Countable := by
  obtain ⟨W, hW, rfl⟩ := hF.isOpen_iff.1 hU
  obtain ⟨J, hJ, hJW⟩ := exists_countable_control hW
  obtain ⟨c, hc'⟩ := he J hJ
  obtain ⟨i, hi, hic⟩ : ∃ i, e i ∈ F ⁻¹' W ∧ EqOn (F (e i)) c J := by
    by_contra! h
    exact hc (hc'.mono fun i hi ↦ h i hi)
  refine hc'.mono fun j (hj : e j ∉ _) ↦ show ¬EqOn _ _ _ from fun hjc ↦ hj ?_
  rw [closure_preimage hF hd hW]
  exact hJW _ _ (hic.trans hjc.symm) (subset_closure hi)

/-- The countable chain condition of a dense subspace of a power of a separable space. -/
theorem countableChainCondition [SeparableSpace K] (hF : IsInducing F) (hd : DenseRange F) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  ccc_of_isDenseInducing ⟨hF, hd⟩ (ccc_pi_of_separable (Y := fun _ : C ↦ K))

/-- An open set `N` is connected if, for any countable set `J` of coordinates, any two of its
points lie in a connected set of functions that agree on `J` with points of `N`. -/
theorem isPreconnected [SecondCountableTopology K] (hF : IsInducing F) (hd : DenseRange F)
    {N : Set X} (hN : IsOpen N) (h : ∀ J : Set C, J.Countable → ∀ x ∈ N, ∀ y ∈ N,
      ∃ Φ : Set (C → K), IsPreconnected Φ ∧ F x ∈ Φ ∧ F y ∈ Φ ∧
        ∀ f ∈ Φ, ∃ z ∈ N, EqOn f (F z) J) : IsPreconnected N := by
  intro U V hU hV hUV ⟨x, hxN, hxU⟩ ⟨y, hyN, hyV⟩
  by_contra hne
  have hdis : Disjoint (N ∩ U) (N ∩ V) := disjoint_left.2 fun z hz hz' ↦ hne ⟨z, hz.1, hz.2, hz'.2⟩
  obtain ⟨W, hW, hWU⟩ := hF.isOpen_iff.1 (hN.inter hU)
  obtain ⟨W', hW', hWV⟩ := hF.isOpen_iff.1 (hN.inter hV)
  obtain ⟨J, hJ, hJW⟩ := exists_countable_control hW
  obtain ⟨J', hJ', hJW'⟩ := exists_countable_control hW'
  obtain ⟨Φ, hΦ, hx, hy, hz⟩ := h (J ∪ J') (hJ.union hJ') x hxN y hyN
  have h1 {z : X} (hz : z ∈ N ∩ U) : F z ∈ closure W := subset_closure (hWU.symm ▸ hz : z ∈ F ⁻¹' W)
  have h2 {z : X} (hz : z ∈ N ∩ V) : F z ∈ closure W' :=
    subset_closure (hWV.symm ▸ hz : z ∈ F ⁻¹' W')
  obtain ⟨f, hf, hfW, hfW'⟩ := isPreconnected_closed_iff.1 hΦ _ _ isClosed_closure isClosed_closure
    (fun f hf ↦ by
      obtain ⟨z, hzN, hfz⟩ := hz f hf
      rcases hUV hzN with h | h
      · exact Or.inl (hJW _ _ (hfz.symm.mono subset_union_left) (h1 ⟨hzN, h⟩))
      · exact Or.inr (hJW' _ _ (hfz.symm.mono subset_union_right) (h2 ⟨hzN, h⟩)))
    ⟨_, hx, h1 ⟨hxN, hxU⟩⟩ ⟨_, hy, h2 ⟨hyN, hyV⟩⟩
  obtain ⟨z, hzN, hfz⟩ := hz f hf
  have h3 : z ∈ closure (N ∩ U) := by
    rw [← hWU, closure_preimage hF hd hW]
    exact hJW _ _ (hfz.mono subset_union_left) hfW
  have h4 : z ∈ closure (N ∩ V) := by
    rw [← hWV, closure_preimage hF hd hW']
    exact hJW' _ _ (hfz.mono subset_union_right) hfW'
  rcases hUV hzN with h | h
  · exact (hdis.closure_right (hN.inter hU)).le_bot ⟨⟨hzN, h⟩, h4⟩
  · exact (hdis.closure_left (hN.inter hV)).le_bot ⟨h3, ⟨hzN, h⟩⟩

/-- A dense subspace of an uncountable power of a Hausdorff space with two points has no countable
neighbourhood bases. -/
theorem not_isCountablyGenerated_nhds [T2Space K] [Nontrivial K] [Uncountable C]
    (hF : IsInducing F) (hd : DenseRange F) (x : X) : ¬(𝓝 x).IsCountablyGenerated := by
  classical
  intro _
  obtain ⟨V, hV⟩ := (𝓝 x).exists_antitone_basis
  have h (n : ℕ) : ∃ (s : Finset C) (A : C → Set K), (∀ i ∈ s, IsOpen (A i) ∧ F x i ∈ A i) ∧
      F ⁻¹' (s : Set C).pi A ⊆ V n := by
    obtain ⟨W, hW, hWV⟩ := (hF.nhds_eq_comap x ▸ hV.mem n : V n ∈ comap F (𝓝 (F x)))
    obtain ⟨O, hOW, hO, hx⟩ := mem_nhds_iff.1 hW
    obtain ⟨s, A, hA, hs⟩ := isOpen_pi_iff.1 hO _ hx
    exact ⟨s, A, hA, (preimage_mono (hs.trans hOW)).trans hWV⟩
  choose s A hA hs using h
  obtain ⟨c, hc⟩ : ∃ c, c ∉ ⋃ n, (s n : Set C) := by
    by_contra! hc
    exact not_countable_univ (α := C) ((countable_iUnion fun n ↦ (s n).countable_toSet).mono
      fun c _ ↦ hc c)
  obtain ⟨b, hb⟩ := exists_ne (F x c)
  obtain ⟨O, O', hO, hO', hxO, hbO', hOO'⟩ := t2_separation hb.symm
  obtain ⟨n, -, hn⟩ := hV.toHasBasis.mem_iff.1 (hF.continuous.continuousAt.preimage_mem_nhds
    (((hO.preimage (continuous_apply c))).mem_nhds hxO))
  have ho : IsOpen ((s n : Set C).pi (A n) ∩ {f | f c ∈ O'}) :=
    (isOpen_set_pi (s n).finite_toSet fun i hi ↦ (hA n i hi).1).inter
      (hO'.preimage (continuous_apply c))
  obtain ⟨y, hy, hy'⟩ := hd.exists_mem_open ho ⟨fun i ↦ if i ∈ s n then F x i else b,
    fun i hi ↦ by simpa [Finset.mem_coe.1 hi] using (hA n i hi).2, by
      have : c ∉ s n := fun h ↦ hc (mem_iUnion.2 ⟨n, h⟩)
      simpa [this] using hbO'⟩
  exact hOO'.le_bot ⟨hn (hs n hy), hy'⟩

/-- The functions that factor through a given map `r` and take their values at finitely many
points, separated by `r`, in given connected sets form a connected set. -/
theorem isPreconnected_factor {T : Type*} [PreconnectedSpace K] (r : C → T) {s : Set C}
    (hs : InjOn r s) {A : C → Set K} (hA : ∀ i ∈ s, IsPreconnected (A i)) :
    IsPreconnected {f : C → K | (∃ φ : T → K, f = φ ∘ r) ∧ ∀ i ∈ s, f i ∈ A i} := by
  classical
  let B (t : T) : Set K := {k | ∀ i ∈ s, r i = t → k ∈ A i}
  have hB : IsPreconnected (univ.pi B) := isPreconnected_univ_pi fun t ↦ by
    by_cases h : ∃ i ∈ s, r i = t
    · obtain ⟨i, hi, rfl⟩ := h
      convert hA i hi using 1
      ext k
      exact ⟨fun h ↦ h i hi rfl, fun h j hj hij ↦ hs hj hi hij ▸ h⟩
    · convert isPreconnected_univ (α := K) using 1
      exact eq_univ_of_forall fun k i hi hit ↦ (h ⟨i, hi, hit⟩).elim
  have he : {f : C → K | (∃ φ : T → K, f = φ ∘ r) ∧ ∀ i ∈ s, f i ∈ A i} =
      (fun φ : T → K ↦ φ ∘ r) '' univ.pi B := by
    refine Set.ext fun f ↦ ?_
    constructor
    · rintro ⟨⟨φ, rfl⟩, h⟩
      exact ⟨φ, fun t _ i hi hit ↦ hit ▸ h i hi, rfl⟩
    · rintro ⟨φ, h, rfl⟩
      exact ⟨⟨φ, rfl⟩, fun i hi ↦ h _ trivial i hi rfl⟩
  rw [he]
  exact hB.image _ (by fun_prop : Continuous fun φ : T → K ↦ φ ∘ r).continuousOn

/-- The path connected version of the preceding statement. -/
theorem isPathConnected_factor {T : Type*} [PathConnectedSpace K] (r : C → T) {s : Set C}
    (hs : InjOn r s) {A : C → Set K} (hA : ∀ i ∈ s, IsPathConnected (A i)) :
    IsPathConnected {f : C → K | (∃ φ : T → K, f = φ ∘ r) ∧ ∀ i ∈ s, f i ∈ A i} := by
  classical
  let B (t : T) : Set K := {k | ∀ i ∈ s, r i = t → k ∈ A i}
  have hB : IsPathConnected (univ.pi B) := .pi fun t ↦ by
    by_cases h : ∃ i ∈ s, r i = t
    · obtain ⟨i, hi, rfl⟩ := h
      convert hA i hi using 1
      ext k
      exact ⟨fun h ↦ h i hi rfl, fun h j hj hij ↦ hs hj hi hij ▸ h⟩
    · convert isPathConnected_univ (X := K) using 1
      exact eq_univ_of_forall fun k i hi hit ↦ (h ⟨i, hi, hit⟩).elim
  have he : {f : C → K | (∃ φ : T → K, f = φ ∘ r) ∧ ∀ i ∈ s, f i ∈ A i} =
      (fun φ : T → K ↦ φ ∘ r) '' univ.pi B := by
    refine Set.ext fun f ↦ ?_
    constructor
    · rintro ⟨⟨φ, rfl⟩, h⟩
      exact ⟨φ, fun t _ i hi hit ↦ hit ▸ h i hi, rfl⟩
    · rintro ⟨φ, h, rfl⟩
      exact ⟨⟨φ, rfl⟩, fun i hi ↦ h _ trivial i hi rfl⟩
  rw [he]
  exact hB.image (by fun_prop : Continuous fun φ : T → K ↦ φ ∘ r)

end DenseProduct

/-- Suppose that `X` is covered by sets `D i` with open neighbourhoods `W i` such that every point
lies in only finitely many `W i`, and that for each `i` there is a continuous map of `X` to a
pseudometrizable space that induces the neighbourhoods of the points of `D i` in `D i`. Then `X` is
metacompact. -/
theorem metacompactSpace_of_pieces {X : Type*} [TopologicalSpace X] {ι : Type*}
    {D W : ι → Set X} (hW : ∀ i, IsOpen (W i)) (hDW : ∀ i, D i ⊆ W i) (hD : ∀ x, ∃ i, x ∈ D i)
    (hf : ∀ x, {i | x ∈ W i}.Finite) {R : ι → Type*} [∀ i, TopologicalSpace (R i)]
    [∀ i, PseudoMetrizableSpace (R i)] {ρ : ∀ i, X → R i} (hρ : ∀ i, Continuous (ρ i))
    (h : ∀ i, ∀ x ∈ D i, ∀ U ∈ 𝓝 x, ∃ B ∈ 𝓝 (ρ i x), D i ∩ ρ i ⁻¹' B ⊆ U) :
    MetacompactSpace X := by
  refine ⟨fun U hU hu ↦ ?_⟩
  choose u hu' hx using fun x ↦ mem_sUnion.mp (hu.symm ▸ mem_univ x : x ∈ ⋃₀ U)
  -- For each `i` a point-finite family of open sets that covers `D i`.
  have key (i : ι) : ∃ G : D i → Set X, (∀ d, IsOpen (G d) ∧ G d ⊆ W i ∩ u d) ∧
      (∀ x, {d | x ∈ G d}.Finite) ∧ D i ⊆ ⋃ d, G d := by
    have hB (d : D i) : ∃ B : Set (R i), IsOpen B ∧ ρ i d ∈ B ∧ D i ∩ ρ i ⁻¹' B ⊆ u d := by
      obtain ⟨B, hB, hs⟩ := h i d d.property _ ((hU _ (hu' d)).mem_nhds (hx d))
      obtain ⟨B', hBB, hB', hd⟩ := mem_nhds_iff.1 hB
      exact ⟨B', hB', hd, (inter_subset_inter_right _ (preimage_mono hBB)).trans hs⟩
    choose B hBo hdB hBu using hB
    let O : Set (R i) := ⋃ d, B d
    have : ParacompactSpace O := by
      let := pseudoMetrizableSpacePseudoMetric O
      infer_instance
    obtain ⟨v, hvo, hvu, hvl, hvB⟩ := precise_refinement (fun d ↦ ((↑) ⁻¹' B d : Set O))
      (fun d ↦ (hBo d).preimage continuous_subtypeVal)
      (eq_univ_of_forall fun z ↦ by simpa using mem_iUnion.1 z.property)
    have hO : IsOpen O := isOpen_iUnion hBo
    refine ⟨fun d ↦ W i ∩ u d ∩ ρ i ⁻¹' ((↑) '' v d), fun d ↦ ⟨((hW i).inter (hU _ (hu' d))).inter
      ((hO.isOpenMap_subtypeVal _ (hvo d)).preimage (hρ i)), inter_subset_left⟩, fun x ↦ ?_,
      fun x hxD ↦ ?_⟩
    · by_cases hxO : ρ i x ∈ O
      · refine (hvl.point_finite ⟨_, hxO⟩).subset fun d hd ↦ ?_
        obtain ⟨z, hz, hzx⟩ := hd.2
        have : z = ⟨_, hxO⟩ := Subtype.ext hzx
        exact this ▸ hz
      · refine finite_empty.subset fun d hd ↦ hxO ?_
        obtain ⟨z, -, hzx⟩ := hd.2
        exact hzx ▸ z.property
    · obtain ⟨d, hd⟩ := mem_iUnion.1 (hvu.symm ▸ mem_univ
        (⟨ρ i x, mem_iUnion.2 ⟨⟨x, hxD⟩, hdB _⟩⟩ : O))
      exact mem_iUnion.2 ⟨d, ⟨hDW i hxD, hBu d ⟨hxD, hvB d hd⟩⟩, _, hd, rfl⟩
  choose G hG hGf hGD using key
  refine ⟨range fun p : Σ i, D i ↦ G p.1 p.2, forall_mem_range.2 fun p ↦ (hG p.1 p.2).1,
    eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_,
    forall_mem_range.2 fun p ↦ ⟨_, hu' p.2, (hG p.1 p.2).2.trans inter_subset_right⟩⟩
  · obtain ⟨i, hi⟩ := hD x
    obtain ⟨d, hd⟩ := mem_iUnion.1 (hGD i hi)
    exact mem_sUnion.2 ⟨_, ⟨⟨i, d⟩, rfl⟩, hd⟩
  · have hfin : {p : Σ i, D i | x ∈ G p.1 p.2}.Finite := by
      refine (((hf x).sigma fun i _ ↦ hGf i x)).subset fun p hp ↦ ?_
      exact ⟨((hG p.1 p.2).2 hp).1, hp⟩
    refine Finite.of_finite_image ((hfin.image fun p ↦ G p.1 p.2).subset ?_)
      Subtype.val_injective.injOn
    rintro _ ⟨⟨_, p, rfl⟩, hp, rfl⟩
    exact ⟨p, hp, rfl⟩

end TopologyByExample
