/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.MergingFamilies.Pointed
public import TopologyByExample.Theorems.SequentialFamilies.Principle
import all TopologyByExample.Theorems.SequentialFamilies.Principle

/-!
# Pointed families and perfectly normal spaces

Suppose that for each pointed family there is an infinite set of natural numbers which is almost
contained in all neighbourhoods of its closed sets. Then every countably compact perfectly normal
space is compact. For if the space is not compact, it contains a sequence `d` and an increasing
sequence of `ω₁` open sets which covers the closure of `d`, while no member of it does. The points
of this closure and the closed complements of the open sets, with sequences of neighbourhoods of
them, form a pointed family. An infinite set as above has a cluster point outside all the open
sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Filter Set Topology

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller SequentialFamily

/-- In the model `N`, for each pointed family there is an infinite set of natural numbers which is
almost contained in all neighbourhoods of its closed sets. -/
@[expose] def PointedFilledIn (N : Set ZFSet.{u}) : Prop :=
  ∀ T A, IsPointed N T A → ∃ B : Set ℕ, Real N B ∧ B.Infinite ∧
    ∀ a : Set (ℕ × ℕ), st a ∈ A → ∀ n, ∃ m, ∀ k ∈ B, m ≤ k → (n, k) ∈ a

/-- For each pointed family there is an infinite set of natural numbers which is almost contained
in all neighbourhoods of its closed sets. -/
@[expose] def PointedFilled : Prop := PointedFilledIn (univ : Set ZFSet.{0})

/-- The set of codes of a set of sets. -/
private noncomputable def codes {α : Type} [Coded α] (S : Set (Set α)) : ZFSet.{0} :=
  ZFSet.sep (fun x ↦ ∃ y ∈ S, x = st y) (ZFSet.powerset ZFSet.omega)

private theorem mem_codes {α : Type} [Coded α] {S : Set (Set α)} {y : Set α} :
    st y ∈ codes S ↔ y ∈ S := by
  rw [codes, ZFSet.mem_sep, ZFSet.mem_powerset]
  refine ⟨fun ⟨_, z, hz, h⟩ ↦ ?_, fun h ↦ ⟨st_subset y, y, h, rfl⟩⟩
  rwa [← rd_st y, h, rd_st]

/-- The closed sets `K a` decrease and have an empty intersection, and `W a` is a sequence of
neighbourhoods of `K a` whose closures have the intersection `K a`. The sequence `d` takes each
value infinitely often, and all sets `K a` are subsets of the closure of its range. -/
private structure Frame {X : Type*} [TopologicalSpace X] (d : ℕ → X) (K : OmegaOne → Set X)
    (W : OmegaOne → ℕ → Set X) : Prop where
  often : ∀ k m, ∃ l, m ≤ l ∧ d l = d k
  sub : ∀ a, K a ⊆ closure (range d)
  closed : ∀ a, IsClosed (K a)
  anti : Antitone K
  empty : ∀ x, ∃ a, x ∉ K a
  isOpen : ∀ a n, IsOpen (W a n)
  subset : ∀ a n, K a ⊆ W a n
  inter : ∀ a x, (∀ n, x ∈ closure (W a n)) → x ∈ K a
  dense : ∃ S ⊆ closure (range d), S.Countable ∧ ∀ a, (closure S ∩ K a).Nonempty
  choose : ∀ E ⊆ closure (range d), (∀ a, (E ∩ K a).Nonempty) →
    ∃ S ⊆ E, S.Countable ∧ ∀ a, (closure S ∩ K a).Nonempty

section Space

variable {X : Type*} [TopologicalSpace X]

/-- A regular basis at each point: the closure of each neighbourhood lies in the one before. -/
private theorem exists_basis [RegularSpace X] [FirstCountableTopology X] (x : X) :
    ∃ V : ℕ → Set X, (𝓝 x).HasAntitoneBasis V ∧ (∀ i, IsOpen (V i)) ∧
      ∀ i, ∃ k, closure (V k) ⊆ V i := by
  obtain ⟨V, hV, hVo⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  refine ⟨V, hVo, fun i ↦ (hV i).2, fun i ↦ ?_⟩
  obtain ⟨F, hF, hFc, hFV⟩ := exists_mem_nhds_isClosed_subset (hVo.mem i)
  obtain ⟨k, hk⟩ := hVo.mem_iff.mp hF
  exact ⟨k, (closure_minimal hk hFc).trans hFV⟩

variable {d : ℕ → X} {K : OmegaOne → Set X} {W : OmegaOne → ℕ → Set X} {V : X → ℕ → Set X}

/-- The description of a point by the traces of its neighbourhoods beyond given numbers. -/
private def desc (d : ℕ → X) (V : X → ℕ → Set X) (x : X) : Set (ℕ × ℕ) :=
  {p | p.1 ≤ p.2 ∧ d p.2 ∈ V x p.1}

/-- The description of a closed set by the traces of its neighbourhoods. -/
private def trace (d : ℕ → X) (W : OmegaOne → ℕ → Set X) (a : OmegaOne) : Set (ℕ × ℕ) :=
  {p | d p.2 ∈ W a p.1}

/-- The sequence of descriptions of the terms of a sequence. -/
private def descs (d : ℕ → X) (V : X → ℕ → Set X) (e : ℕ → X) : Set ((ℕ × ℕ) × ℕ) :=
  {p | (p.1.2, p.2) ∈ desc d V (e p.1.1)}

omit [TopologicalSpace X] in
private theorem pt_descs (e : ℕ → X) (j : ℕ) : pt (descs d V e) j = desc d V (e j) := rfl

/-- The points all of whose neighbourhoods contain the values on nonempty members of `C` beyond
each number. -/
private def Acc (d : ℕ → X) (C : Set (Finset ℕ)) : Set X :=
  {x | ∀ O ∈ 𝓝 x, ∀ m, ∃ u ∈ C, u.Nonempty ∧ ∀ c ∈ u, m ≤ c ∧ d c ∈ O}

private theorem isClosed_acc (C : Set (Finset ℕ)) : IsClosed (Acc d C) := by
  refine isClosed_iff_nhds.mpr fun x hx O hO m ↦ ?_
  obtain ⟨y, hy, hyA⟩ := hx _ (interior_mem_nhds.mpr hO)
  obtain ⟨u, hu, h0, h⟩ := hyA _ (isOpen_interior.mem_nhds hy) m
  exact ⟨u, hu, h0, fun c hc ↦ ⟨(h c hc).1, interior_subset (h c hc).2⟩⟩

variable (hV : ∀ x, (𝓝 x).HasAntitoneBasis (V x)) (hVo : ∀ x i, IsOpen (V x i))
  (hVc : ∀ x i, ∃ k, closure (V x k) ⊆ V x i)

include hV in
private theorem adh_iff {C : Set (Finset ℕ)} {x : X} : Adh C (desc d V x) ↔ x ∈ Acc d C := by
  constructor
  · intro h O hO m
    obtain ⟨i, hi⟩ := (hV x).mem_iff.mp hO
    obtain ⟨u, hu, h0, h⟩ := h (max i m)
    exact ⟨u, hu, h0, fun c hc ↦ ⟨(le_max_right _ _).trans (h c hc).1,
      hi ((hV x).antitone (le_max_left _ _) (h c hc).2)⟩⟩
  · exact fun h i ↦ h _ ((hV x).mem i) i

include hV in
/-- A point in the closure of the range of `d` is in the closure of the trace of each of its
neighbourhoods. -/
private theorem mem_closure_desc (hd : ∀ k m, ∃ l, m ≤ l ∧ d l = d k) {x : X}
    (hx : x ∈ closure (range d)) (i : ℕ) {O : Set X} (h : ∀ c, (i, c) ∈ desc d V x → d c ∈ O) :
    x ∈ closure O := by
  refine mem_closure_iff_nhds.mpr fun Q hQ ↦ ?_
  obtain ⟨_, h', k, rfl⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hQ ((hV x).mem i))
  obtain ⟨l, hl, hlk⟩ := hd k i
  exact ⟨d l, hlk ▸ h'.1, h l ⟨hl, hlk ▸ h'.2⟩⟩

include hV hVo hVc in
private theorem cl_iff (hd : ∀ k m, ∃ l, m ≤ l ∧ d l = d k) {e : ℕ → X}
    (he : ∀ j, e j ∈ closure (range d)) {x : X} :
    Cl (descs d V e) (desc d V x) ↔ x ∈ closure (range e) := by
  constructor
  · refine fun h ↦ mem_closure_iff_nhds.mpr fun O hO ↦ ?_
    obtain ⟨i, hi⟩ := (hV x).mem_iff.mp hO
    obtain ⟨k, hk⟩ := hVc x i
    obtain ⟨j, l, h⟩ := h k
    exact ⟨e j, hi (hk (mem_closure_desc hV hd (he j) l fun c hc ↦ (h c hc).2)), j, rfl⟩
  · intro h i
    obtain ⟨_, h', j, rfl⟩ := mem_closure_iff_nhds.mp h _ ((hV x).mem i)
    obtain ⟨k, hk⟩ := (hV (e j)).mem_iff.mp ((hVo x i).mem_nhds h')
    exact ⟨j, max k i, fun c hc ↦ ⟨(le_max_right _ _).trans hc.1,
      hk ((hV (e j)).antitone (le_max_left _ _) hc.2)⟩⟩

include hV in
private theorem out_iff (hF : Frame d K W) {x : X} (hx : x ∈ closure (range d)) {a : OmegaOne} :
    Out (trace d W a) (desc d V x) ↔ x ∈ K a := by
  constructor
  · refine fun h ↦ hF.inter a x fun n ↦ ?_
    obtain ⟨m, hm⟩ := h n
    exact mem_closure_desc hV hF.often hx m hm
  · intro h n
    obtain ⟨m, hm⟩ := (hV x).mem_iff.mp ((hF.isOpen a n).mem_nhds (hF.subset a n h))
    exact ⟨m, fun k hk ↦ hm hk.2⟩

private theorem real_univ {α : Type} [Coded α] (S : Set α) : Real (univ : Set ZFSet.{0}) S :=
  mem_univ _

include hV hVo hVc in
/-- **The pointed family of a space.** -/
private theorem Frame.isPointed [CountablyCompactSpace X] (hF : Frame d K W) :
    IsPointed (univ : Set ZFSet.{0}) (codes (desc d V '' closure (range d)))
      (codes (range (trace d W))) := by
  have hT {y : Set (ℕ × ℕ)} (hy : st y ∈ codes (desc d V '' closure (range d))) :
      ∃ x ∈ closure (range d), desc d V x = y := mem_codes.mp hy
  have hT' {x : X} (hx : x ∈ closure (range d)) :
      st (desc d V x) ∈ codes (desc d V '' closure (range d)) := mem_codes.mpr ⟨x, hx, rfl⟩
  have hA {b : Set (ℕ × ℕ)} (hb : st b ∈ codes (range (trace d W))) : ∃ a, trace d W a = b :=
    mem_codes.mp hb
  have hA' (a : OmegaOne) : st (trace d W a) ∈ codes (range (trace d W)) := mem_codes.mpr ⟨a, rfl⟩
  have hP {Z : Set ((ℕ × ℕ) × ℕ)} (hZ : Pts (codes (desc d V '' closure (range d))) Z) :
      ∃ e : ℕ → X, (∀ j, e j ∈ closure (range d)) ∧ Z = descs d V e := by
    choose e he h using fun j ↦ hT (hZ j)
    refine ⟨e, he, Set.ext fun p ↦ ?_⟩
    change _ ↔ (p.1.2, p.2) ∈ desc d V (e p.1.1)
    rw [h]
    rfl
  -- a countable set of points gives a sequence
  have hS {S : Set X} (hSd : S ⊆ closure (range d)) (hSc : S.Countable)
      (hSl : ∀ a, (closure S ∩ K a).Nonempty) : ∃ e : ℕ → X, range e = S ∧
        Large (codes (desc d V '' closure (range d))) (codes (range (trace d W)))
          (Cl (descs d V e)) := by
    have hne : S.Nonempty := by
      obtain ⟨x, hx, -⟩ := hSl ⊥
      exact closure_nonempty_iff.mp ⟨x, hx⟩
    obtain ⟨e, rfl⟩ := hSc.exists_eq_range hne
    refine ⟨e, rfl, fun b hb ↦ ?_⟩
    obtain ⟨a, rfl⟩ := hA hb
    obtain ⟨x, hx, hxa⟩ := hSl a
    exact ⟨_, hT' (hF.sub a hxa), (cl_iff hV hVo hVc hF.often fun j ↦ hSd ⟨j, rfl⟩).mpr hx,
      (out_iff hV hF (hF.sub a hxa)).mpr hxa⟩
  constructor
  · exact mem_univ _
  · exact mem_univ _
  · exact ⟨_, hA' ⊥⟩
  · intro y hy i i' c hi hc
    obtain ⟨x, -, rfl⟩ := hT hy
    exact ⟨hi.trans hc.1, (hV x).antitone hi hc.2⟩
  · intro y hy i
    obtain ⟨x, hx, rfl⟩ := hT hy
    obtain ⟨_, h, k, rfl⟩ := mem_closure_iff_nhds.mp hx _ ((hV x).mem i)
    obtain ⟨l, hl, hlk⟩ := hF.often k i
    exact ⟨l, hl, hlk ▸ h⟩
  · intro y hy m
    obtain ⟨x, -, rfl⟩ := hT hy
    exact ⟨m, fun c hc ↦ hc.1⟩
  · intro a b ha hb
    obtain ⟨a, rfl⟩ := hA ha
    obtain ⟨b, rfl⟩ := hA hb
    refine ⟨_, hA' (max a b), fun y hy h ↦ ?_⟩
    obtain ⟨x, hx, rfl⟩ := hT hy
    rw [out_iff hV hF hx] at h ⊢
    rw [out_iff hV hF hx]
    exact ⟨hF.anti (le_max_left a b) h, hF.anti (le_max_right a b) h⟩
  · intro a ha Z _ hZ hZa y hy hyZ
    obtain ⟨a, rfl⟩ := hA ha
    obtain ⟨e, he, rfl⟩ := hP hZ
    obtain ⟨x, hx, rfl⟩ := hT hy
    rw [cl_iff hV hVo hVc hF.often he] at hyZ
    refine (out_iff hV hF hx).mpr (closure_minimal ?_ (hF.closed a) hyZ)
    rintro _ ⟨j, rfl⟩
    exact (out_iff hV hF (he j)).mp (hZa j)
  · obtain ⟨S, hSd, hSc, hSl⟩ := hF.dense
    obtain ⟨e, rfl, h⟩ := hS hSd hSc hSl
    exact ⟨descs d V e, real_univ _, fun j ↦ hT' (hSd ⟨j, rfl⟩), h⟩
  · intro Z C a _ _ ha hZ hl
    obtain ⟨a, rfl⟩ := hA ha
    choose e he hZe using fun k ↦ hP (hZ k)
    simp only [hZe] at hl ⊢
    let D (k : ℕ) : Set X := closure (range (e k)) ∩ Acc d {u | (k, u) ∈ C}
    have hD k : IsClosed (D k) := isClosed_closure.inter (isClosed_acc _)
    obtain ⟨S, hSE, hSc, hSl⟩ := hF.choose ((⋂ k, D k) ∩ K a)
      (inter_subset_right.trans (hF.sub a)) fun b ↦ by
        have hc n : ∃ x, (∀ k < n, x ∈ D k) ∧ x ∈ K (max a b) := by
          obtain ⟨y, hy, hyD, hyb⟩ := hl n _ (hA' (max a b))
          obtain ⟨x, hx, rfl⟩ := hT hy
          exact ⟨x, fun k hk ↦ ⟨(cl_iff hV hVo hVc hF.often (he k)).mp (hyD k hk).1,
            (adh_iff hV).mp (hyD k hk).2⟩, (out_iff hV hF hx).mp hyb⟩
        choose x hx hxK using hc
        obtain ⟨z, -, hz⟩ := (isClosed_univ (X := X)).isCountablyCompact.seq_clusterPt x
          (Eventually.of_forall fun _ ↦ mem_univ _)
        have hzK : z ∈ K (max a b) :=
          (hF.closed _).mem_of_mapClusterPt hz (Eventually.of_forall hxK)
        exact ⟨z, ⟨mem_iInter.mpr fun k ↦ (hD k).mem_of_mapClusterPt hz <|
          (eventually_gt_atTop k).mono fun n hn ↦ hx n k hn, hF.anti (le_max_left a b) hzK⟩,
            hF.anti (le_max_right a b) hzK⟩
    have hSd : S ⊆ closure (range d) := fun x hx ↦ hF.sub a (hSE hx).2
    obtain ⟨f, rfl, h⟩ := hS hSd hSc hSl
    refine ⟨descs d V f, real_univ _, fun j ↦ hT' (hSd ⟨j, rfl⟩), h, fun j ↦ ?_⟩
    rw [pt_descs]
    have hj := hSE ⟨j, rfl⟩
    refine ⟨(out_iff hV hF (hSd ⟨j, rfl⟩)).mpr hj.2, fun k ↦ ?_⟩
    have := mem_iInter.mp hj.1 k
    exact ⟨(cl_iff hV hVo hVc hF.often (he k)).mpr this.1, (adh_iff hV).mpr this.2⟩

end Space

/-- **Pointed families and perfectly normal spaces.** If for each pointed family there is an
infinite set of natural numbers almost contained in all neighbourhoods of its closed sets, then
every countably compact perfectly normal space is compact. -/
theorem PointedFilled.compactSpace (hP : PointedFilled) {X : Type*}
    [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] : CompactSpace X := by
  have hperf (s : Set X) (hs : IsClosed s) : IsGδ s := hs.isGδ
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  suffices LindelofSpace X from LindelofSpace.compactSpace
  by_contra hL
  obtain ⟨y, V, hV, hyV, hsep⟩ := exists_closure_rightSeparated hL
  obtain ⟨G, hGo, hG⟩ :=
    isGδ_iff_eq_iInter_nat.1 (hperf _ (isOpen_iUnion hV).isClosed_compl)
  have hW : (⋃ α, V α) = ⋃ n, (G n)ᶜ := by rw [← compl_iInter, ← hG, compl_compl]
  obtain ⟨m, hm⟩ : ∃ m, ¬{α | y α ∈ (G m)ᶜ}.Countable := by
    by_contra! h
    refine not_countable_univ ((countable_iUnion h).mono fun α _ ↦ ?_)
    have : y α ∈ ⋃ n, (G n)ᶜ := hW ▸ mem_iUnion.2 ⟨α, hyV α⟩
    simpa using this
  obtain ⟨C, hCS, hCc, hT⟩ := exists_countable_closure_uncountable hperf y V hV hyV hsep hm
  have hCne : C.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    rintro rfl
    exact hT (by simp)
  obtain ⟨c, rfl⟩ := hCc.exists_eq_range hCne
  -- a sequence which takes each value infinitely often
  let d (k : ℕ) : X := y (c k.unpair.1)
  have hdr : range d = y '' range c := by
    ext x
    constructor
    · rintro ⟨k, rfl⟩
      exact ⟨_, ⟨_, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨k, rfl⟩, rfl⟩
      exact ⟨Nat.pair k 0, by simp [d]⟩
  let U (a : OmegaOne) : Set X := ⋃ b ≤ a, V b
  have hU a : IsOpen (U a) := isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ hV b
  have hmU : Monotone U := fun a b h ↦
    iUnion₂_subset fun c hc ↦ subset_biUnion_of_mem (u := V) (show c ∈ Iic b from hc.trans h)
  have hd : closure (range d) ⊆ ⋃ a, U a := by
    have h1 : closure (range d) ⊆ (G m)ᶜ := closure_minimal (by
      rw [hdr]
      rintro _ ⟨_, ⟨k, rfl⟩, rfl⟩
      exact hCS ⟨k, rfl⟩) (hGo m).isClosed_compl
    intro x hx
    obtain ⟨a, ha⟩ := mem_iUnion.mp (hW ▸ mem_iUnion.mpr ⟨m, h1 hx⟩ : x ∈ ⋃ α, V α)
    exact mem_iUnion.mpr ⟨a, mem_iUnion₂.mpr ⟨a, le_rfl, ha⟩⟩
  have h0 a : ¬ closure (range d) ⊆ U a := fun h ↦ by
    refine hT ((OmegaOne.countable_Iic a).mono fun γ hγ ↦ ?_)
    by_contra hγa
    obtain ⟨b, hb, hγb⟩ := mem_iUnion₂.mp (h (hdr ▸ hγ.2))
    exact hsep b γ (hb.trans_lt (not_le.mp hγa)) (subset_closure hγb)
  -- neighbourhoods of the closed sets outside the open sets `U a`
  have hK a : IsClosed (closure (range d) \ U a) := isClosed_closure.sdiff (hU a)
  have hN a : ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧ (∀ n, closure (range d) \ U a ⊆ W n) ∧
      ∀ x, (∀ n, x ∈ closure (W n)) → x ∈ closure (range d) \ U a := by
    obtain ⟨O, hO, hKO⟩ := isGδ_iff_eq_iInter_nat.mp (hperf _ (hK a))
    choose Q hQo hKQ hQO using fun n ↦ normal_exists_closure_subset (hK a) (hO n)
      (hKO ▸ iInter_subset O n)
    exact ⟨Q, hQo, hKQ, fun x hx ↦ hKO ▸ mem_iInter.mpr fun n ↦ hQO n (hx n)⟩
  choose W hWo hWK hKW using hN
  have hc (E : Set X) (hE : E ⊆ closure (range d))
      (hl : ∀ a, (E ∩ (closure (range d) \ U a)).Nonempty) :
      ∃ S ⊆ E, S.Countable ∧ ∀ a, (closure S ∩ (closure (range d) \ U a)).Nonempty := by
    obtain ⟨S, hSE, hSc, h⟩ := exists_countable hperf hU hmU (hE.trans hd) fun a h ↦
      let ⟨x, hx, hxa⟩ := hl a
      hxa.2 (h hx)
    refine ⟨S, hSE, hSc, fun a ↦ ?_⟩
    obtain ⟨x, hx, hxa⟩ := not_subset.mp (h a)
    exact ⟨x, hx, closure_minimal (hSE.trans hE) isClosed_closure hx, hxa⟩
  have hF : Frame d (fun a ↦ closure (range d) \ U a) W := {
    often := fun k m ↦ ⟨Nat.pair k.unpair.1 m, Nat.right_le_pair _ _, by simp [d]⟩
    sub := fun a ↦ sdiff_subset
    closed := hK
    anti := fun a b h ↦ sdiff_subset_sdiff_right (hmU h)
    empty := fun x ↦ by
      by_cases hx : x ∈ closure (range d)
      · obtain ⟨a, ha⟩ := mem_iUnion.mp (hd hx)
        exact ⟨a, fun h ↦ h.2 ha⟩
      · exact ⟨⊥, fun h ↦ hx h.1⟩
    isOpen := hWo
    subset := hWK
    inter := hKW
    dense := hc _ subset_rfl fun a ↦
      let ⟨x, hx, hxa⟩ := not_subset.mp (h0 a)
      ⟨x, hx, hx, hxa⟩
    choose := hc }
  choose V' hV' hVo' hVc' using fun x : X ↦ exists_basis x
  obtain ⟨B, -, hBi, hB⟩ := hP _ _ (hF.isPointed hV' hVo' hVc')
  obtain ⟨φ, hφ, hφB⟩ := extraction_forall_of_frequently (P := fun _ k ↦ k ∈ B)
    fun _ ↦ Nat.frequently_atTop_iff_infinite.mpr hBi
  obtain ⟨x, -, hx⟩ := (isClosed_univ (X := X)).isCountablyCompact.seq_clusterPt (d ∘ φ)
    (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨a, ha⟩ := hF.empty x
  refine ha (hKW a x fun n ↦ isClosed_closure.mem_of_mapClusterPt hx ?_)
  obtain ⟨m, hm⟩ := hB (trace d W a) (mem_codes.mpr ⟨a, rfl⟩) n
  exact (eventually_ge_atTop m).mono fun k hk ↦
    subset_closure (hm _ (hφB k) (hk.trans (hφ.id_le k)))

end TopologyByExample.Forcing.MergeTree
