/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle007
public import TopologyByExample.Theorems.LeafBundle008
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.MillerPlaneContinuum
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle005
public import TopologyByExample.Theorems.TinyBundle033

/-!
# A hyperconnected extension of the telophase space

Every nonempty open set contains an upper tail of indiscrete intervals. Bridges from
points of the telophase space to the intervals give local injective paths. Diagonalising
against the finite sets of labels on a path forces it to stay in the original space near
either doubled endpoint, so no injective path joins them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
open Topology hiding upper
open scoped unitInterval

namespace TopologyByExample.HyperconnectedTelophase

open WithOrigins

/-- Finite sets of labels, directed by inclusion. -/
abbrev Index := Finset (I → ℕ)

/-- A bridge joins a base point to the upper tail beginning at its index. -/
inductive Space
  | base (x : Telophase)
  | bridge (x : Telophase) (i : Index)
  | upper (i : Index) (t : I)

open Space

instance : Nontrivial Space := ⟨upper ∅ 0, upper ∅ 1, by simp⟩

/-- The index of an added point, with the empty label set on the base. -/
def index : Space → Index
  | base _ => ∅
  | bridge _ i | upper i _ => i

/-- Open sets have open traces, contain bridges eventually, and include the upper
intervals prescribed by their added points. -/
def Admissible (U : Set Space) : Prop :=
  IsOpen (base ⁻¹' U) ∧
  (∀ x, base x ∈ U → ∃ i : Index, ∀ j ≥ i, bridge x j ∈ U) ∧
  (∀ x i, bridge x i ∈ U → base x ∈ U) ∧
  ∀ z ∈ U, z ∉ range base → ∀ j ≥ index z, ∀ t, upper j t ∈ U

instance : TopologicalSpace Space where
  IsOpen := Admissible
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨∅, fun _ _ ↦ trivial⟩, fun _ _ _ ↦ trivial,
    fun _ _ _ _ _ _ ↦ trivial⟩
  isOpen_inter U V hU hV := by
    classical
    refine ⟨hU.1.inter hV.1, ?_, fun x i h ↦ ⟨hU.2.2.1 x i h.1, hV.2.2.1 x i h.2⟩,
      fun z h hz j hj t ↦ ⟨hU.2.2.2 z h.1 hz j hj t, hV.2.2.2 z h.2 hz j hj t⟩⟩
    intro x hx
    obtain ⟨i, hi⟩ := hU.2.1 x hx.1
    obtain ⟨k, hk⟩ := hV.2.1 x hx.2
    exact ⟨i ⊔ k, fun j hj ↦ ⟨hi j (le_sup_left.trans hj), hk j (le_sup_right.trans hj)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · intro x hx
      obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hx
      obtain ⟨i, hi⟩ := (hS U hU).2.1 x hx
      exact ⟨i, fun j hj ↦ mem_sUnion.mpr ⟨U, hU, hi j hj⟩⟩
    · intro x i hx
      obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hx
      exact mem_sUnion.mpr ⟨U, hU, (hS U hU).2.2.1 x i hx⟩
    · intro z hz h j hj t
      obtain ⟨U, hU, hz⟩ := mem_sUnion.mp hz
      exact mem_sUnion.mpr ⟨U, hU, (hS U hU).2.2.2 z hz h j hj t⟩

private theorem admissible {U : Set Space} (h : IsOpen U) : Admissible U := h

private theorem tail {U : Set Space} (h : IsOpen U) (hne : U.Nonempty) :
    ∃ i : Index, ∀ j ≥ i, ∀ t, upper j t ∈ U := by
  obtain ⟨z, hz⟩ := hne
  by_cases hb : z ∈ range base
  · obtain ⟨x, rfl⟩ := hb
    obtain ⟨i, hi⟩ := (admissible h).2.1 x hz
    exact ⟨i, (admissible h).2.2.2 _ (hi i le_rfl) (by simp)⟩
  exact ⟨_, (admissible h).2.2.2 _ hz hb⟩

/-- Two nonempty opens contain a common indiscrete interval. -/
theorem hyperconnected : PreirreducibleSpace Space := by
  classical
  refine ⟨fun U V hU hV a b ↦ ?_⟩
  obtain ⟨i, hi⟩ := tail hU a.right
  obtain ⟨j, hj⟩ := tail hV b.right
  exact ⟨upper (i ⊔ j) 0, trivial, hi _ le_sup_left _, hj _ le_sup_right _⟩

private def region (A : Set Telophase) (i : Index) : Set Space := {z | match z with
  | base x => x ∈ A
  | bridge x j => x ∈ A ∧ i ≤ j
  | upper j _ => i ≤ j}

private theorem isOpen_region {A : Set Telophase} (hA : IsOpen A) (i : Index) :
    IsOpen (region A i) := by
  refine ⟨hA, fun _ hx ↦ ⟨i, fun _ hj ↦ ⟨hx, hj⟩⟩, fun _ _ hx ↦ hx.1, ?_⟩
  intro z hz hn j hj s
  cases z with
  | base x => exact (hn (mem_range_self x)).elim
  | bridge x k => exact le_trans (show i ≤ k from hz.2) hj
  | upper k t => exact le_trans (show i ≤ k from hz) hj

private theorem replace_continuous {f : I → Space} (hf : Continuous f) (u : I) (z : Space)
    (hz : ∀ V : Set Space, IsOpen V → z ∈ V → f u ∈ V) :
    Continuous (fun t ↦ if t = u then z else f t) := by
  rw [continuous_def]
  intro V hV
  by_cases h : z ∈ V
  · convert hV.preimage hf using 1
    ext t
    by_cases ht : t = u
    · subst t
      simp [h, hz V hV h]
    simp [ht]
  · convert (hV.preimage hf).inter (isClosed_singleton (x := u)).isOpen_compl using 1
    ext t
    by_cases ht : t = u <;> simp [ht, h]

private def Joined (U : Set Space) (x y : Space) :=
  ∃ p : Path x y, Function.Injective p ∧ ∀ t, p t ∈ U

private theorem Joined.symm {U : Set Space} {x y : Space} (h : Joined U x y) : Joined U y x := by
  obtain ⟨p, hp, hU⟩ := h
  exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective, fun t ↦ hU _⟩

private theorem through_upper {U : Set Space} (hU : IsOpen U) {x y : Space}
    (hx : x ∈ U) (nx : x ∉ range base) (ny : y ∉ range base) (hy : y ∈ U) (hne : x ≠ y) :
    ∃ p : Path x y, Function.Injective p ∧ ∀ t, p t ∈ U ∧ p t ∉ range base := by
  classical
  obtain ⟨a, ha⟩ := (index x ∪ index y).exists_notMem
  let j := insert a (index x ⊔ index y)
  have lx : index x ≤ j := le_sup_left.trans (Finset.subset_insert _ _)
  have ly : index y ≤ j := le_sup_right.trans (Finset.subset_insert _ _)
  have hxj (t : I) : upper j t ≠ x := by
    intro h
    apply ha
    apply Finset.mem_union_left
    rw [← h]
    exact Finset.mem_insert_self _ _
  have hyj (t : I) : upper j t ≠ y := by
    intro h
    apply ha
    apply Finset.mem_union_right
    rw [← h]
    exact Finset.mem_insert_self _ _
  have hcont : Continuous (upper j) := by
    rw [continuous_def]
    intro V hV
    rcases (upper j ⁻¹' V).eq_empty_or_nonempty with e | ⟨s, hs⟩
    · rw [e]; exact isOpen_empty
    have he : upper j ⁻¹' V = univ := eq_univ_of_forall fun t ↦
      (admissible hV).2.2.2 (upper j s) hs (by simp) j le_rfl t
    rw [he]
    exact isOpen_univ
  let p : Path x y := {
    toFun := fun t ↦ if t = 1 then y else if t = 0 then x else upper j t
    source' := by simp
    target' := by simp
    continuous_toFun := by
      have h0 := replace_continuous hcont 0 x
        (fun V hV h ↦ (admissible hV).2.2.2 _ h nx j lx _)
      apply replace_continuous h0
      intro V hV h
      simpa using (admissible hV).2.2.2 _ h ny j ly 1 }
  refine ⟨p, ?_, ?_⟩
  · intro s t h
    change (if s = 1 then y else if s = 0 then x else upper j s) =
      (if t = 1 then y else if t = 0 then x else upper j t) at h
    split_ifs at h <;> grind
  · intro t
    change (if t = 1 then y else if t = 0 then x else upper j t) ∈ U ∧
      (if t = 1 then y else if t = 0 then x else upper j t) ∉ range base
    split_ifs
    · exact ⟨hy, ny⟩
    · exact ⟨hx, nx⟩
    · exact ⟨(admissible hU).2.2.2 _ hx nx _ lx _, by simp⟩

private theorem base_path {U : Set Space} (h : InjectivelyPathConnectedSpace (base ⁻¹' U))
    {x y : Telophase} (hx : base x ∈ U) (hy : base y ∈ U) (hne : x ≠ y) :
    ∃ p : Path (base x) (base y), Function.Injective p ∧ ∀ t, p t ∈ U ∧ p t ∈ range base := by
  obtain ⟨p, hp⟩ := h.exists_injective_path ⟨x, hx⟩ ⟨y, hy⟩ (fun e ↦ hne (congrArg Subtype.val e))
  have hb : Continuous base := continuous_def.mpr fun V hV ↦ (admissible hV).1
  exact ⟨p.map (hb.comp continuous_subtypeVal), fun _ _ e ↦
    hp (Subtype.ext (base.inj e)),
    fun t ↦ ⟨(p t).property, mem_range_self _⟩⟩

private theorem from_base {U : Set Space} (hU : IsOpen U)
    (h : InjectivelyPathConnectedSpace (base ⁻¹' U))
    {x : Telophase} {z : Space} (hx : base x ∈ U) (hz : z ∈ U) (nz : z ∉ range base) :
    Joined U (base x) z := by
  classical
  obtain ⟨y, hy, hyx⟩ : ∃ y, base y ∈ U ∧ y ≠ x := by
    by_contra! he
    have e : base ⁻¹' U = {x} := eq_singleton_iff_unique_mem.mpr ⟨hx, fun y hy ↦ he y hy⟩
    have : PathPreconnectedSpace Telophase := Telophase.pathPreconnectedSpace
    have ho := (admissible hU).1
    rw [e] at ho
    have un := IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty _)
    have eqx (i : Bool) : (origin i : Telophase) = x :=
      mem_singleton_iff.mp (un.symm ▸ mem_univ _ : (origin i : Telophase) ∈ {x})
    exact Bool.false_ne_true (origin_injective ((eqx false).trans (eqx true).symm))
  obtain ⟨p, hp, hpU⟩ := base_path h hx hy hyx.symm
  obtain ⟨i, hi⟩ := (admissible hU).2.1 y hy
  obtain ⟨a, ha⟩ := (index z).exists_notMem
  let j := insert a i
  have hne : bridge y j ≠ z := by
    intro he
    apply ha
    rw [← he]
    exact Finset.mem_insert_self _ _
  have hb := hi j (Finset.subset_insert _ _)
  let q : Path (base x) (bridge y j) := {
    toFun := fun t ↦ if t = 1 then bridge y j else p t
    continuous_toFun := replace_continuous p.continuous 1 _ fun V hV hv ↦ by
      rw [p.target]
      exact (admissible hV).2.2.1 y j hv
    source' := by simp
    target' := by simp }
  have hq (s) (hs : s ≠ 1) : q s = p s := ite_eq_right hs
  have hq' (s) (hs : s ≠ 1) : q s ∈ range base := by rw [hq s hs]; exact (hpU s).2
  have hiq : Function.Injective q := by
    intro s t he
    by_cases hs : s = 1
    · by_contra hn
      have ht := hq' t (by grind)
      rw [← he, hs, q.target] at ht
      simp at ht
    by_cases ht : t = 1
    · have hh := hq' s hs
      rw [he, ht, q.target] at hh
      simp at hh
    exact hp (by rwa [← hq s hs, ← hq t ht])
  obtain ⟨r, hr, hrU⟩ := through_upper hU hb (by simp) nz hz hne
  refine ⟨q.trans r, injective_path_trans q r hiq hr ?_, ?_⟩
  · intro s t he
    have hs : s = 1 := by
      by_contra hn
      exact (hrU t).2 (he ▸ hq' s hn)
    exact ⟨hs, hr (by rw [← he, hs, q.target, r.source])⟩
  · have hqu (s) : q s ∈ U := by
      by_cases he : s = 1
      · rw [he, q.target]
        exact hb
      rw [hq s he]
      exact (hpU s).1
    intro t
    rw [Path.trans_apply]
    split
    · exact hqu _
    · exact (hrU _).1

private theorem joined_open {U : Set Space} (ho : IsOpen U)
    (h : InjectivelyPathConnectedSpace (base ⁻¹' U)) : InjectivelyPathConnectedSpace U := by
  refine ⟨fun ⟨x, hx⟩ ⟨y, hy⟩ hne ↦ ?_⟩
  have ne : x ≠ y := fun e ↦ hne (Subtype.ext e)
  have hj : Joined U x y := by
    by_cases a : x ∈ range base
    · obtain ⟨u, rfl⟩ := a
      by_cases b : y ∈ range base
      · obtain ⟨v, rfl⟩ := b
        obtain ⟨p, hp, hU⟩ := base_path h hx hy fun e ↦ ne (congrArg base e)
        exact ⟨p, hp, fun t ↦ (hU t).1⟩
      exact from_base ho h hx hy b
    by_cases b : y ∈ range base
    · obtain ⟨v, rfl⟩ := b
      exact (from_base ho h hy hx a).symm
    obtain ⟨p, hp, hU⟩ := through_upper ho hx a b hy ne
    exact ⟨p, hp, fun t ↦ (hU t).1⟩
  obtain ⟨p, hp, hU⟩ := hj
  exact ⟨⟨⟨fun t ↦ ⟨p t, hU t⟩, p.continuous.subtype_mk _⟩, Subtype.ext p.source,
    Subtype.ext p.target⟩, fun _ _ e ↦ hp (congrArg Subtype.val e)⟩

/-- The extension is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Space := by
  refine ⟨fun z U ho hz ↦ ?_⟩
  have aux : ∃ A : Set Telophase, IsOpen A ∧ A ⊆ base ⁻¹' U ∧
      InjectivelyPathConnectedSpace A ∧ z ∈ region A ∅ := by
    have around (x) (hx : base x ∈ U) :=
      Telophase.locallyInjectivelyPathConnectedSpace.exists_open x _ (admissible ho).1 hx
    cases z with
    | base x =>
      obtain ⟨A, hA, hx, hs, hp⟩ := around x hz
      exact ⟨A, hA, hs, hp, hx⟩
    | bridge x j =>
      obtain ⟨A, hA, hx, hs, hp⟩ := around x ((admissible ho).2.2.1 x j hz)
      exact ⟨A, hA, hs, hp, hx, Finset.empty_subset _⟩
    | upper j t =>
      exact ⟨∅, isOpen_empty, empty_subset _, ⟨fun x ↦ (notMem_empty _ x.property).elim⟩,
        Finset.empty_subset _⟩
  obtain ⟨A, hA, hs, hp, h⟩ := aux
  have hv := ho.inter (isOpen_region hA ∅)
  refine ⟨_, hv, ⟨hz, h⟩, inter_subset_left, joined_open hv ?_⟩
  rwa [preimage_inter, show base ⁻¹' region A ∅ = A from rfl, inter_eq_right.mpr hs]

private def height : Space → I
  | base x => proj x
  | _ => 0

private theorem continuousOn_height : ContinuousOn height (range base) := by
  rw [continuousOn_iff']
  intro V hV
  refine ⟨region (proj ⁻¹' V) ∅, isOpen_region (hV.preimage continuous_proj) _, ?_⟩
  ext z
  by_cases hz : z ∈ range base
  · obtain ⟨x, rfl⟩ := hz
    rfl
  simp [hz]

/-- Diagonalisation keeps any given path in the original space near each visit to it. -/
private theorem isOpen_times {x y : Space} (p : Path x y) : IsOpen (p ⁻¹' range base) := by
  classical
  choose a ha using fun t : I ↦ ((index (p t)).image (fun f ↦ f t)).exists_notMem
  have h (t : I) : a ∉ index (p t) := fun hm ↦ ha t (Finset.mem_image_of_mem _ hm)
  have e : p ⁻¹' range base = p ⁻¹' region univ {a} := by
    ext t
    specialize h t
    rw [mem_preimage, mem_preimage]
    generalize p t = z at h ⊢
    cases z with
    | base x => simp [region]
    | bridge x j => simp [region, show a ∉ j from h]
    | upper j s => simp [region, show a ∉ j from h]
  rw [e]
  exact (isOpen_region isOpen_univ _).preimage p.continuous

private theorem unique_height {z w : Space} (hz : z ∈ range base) (hw : w ∈ range base)
    (hl : height z < 1) (he : height z = height w) : z = w := by
  obtain ⟨x, rfl⟩ := hz
  obtain ⟨y, rfl⟩ := hw
  obtain ⟨r, i, rfl⟩ := exists_mk x
  obtain ⟨s, j, rfl⟩ := exists_mk y
  change r = s at he
  subst s
  exact congrArg base (mk_eq_mk_of_ne hl.ne i j)

/-- No injective path joins the two copies of the endpoint. -/
theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace Space := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_injective_path (base (origin false)) (base (origin true))
    (fun e ↦ Bool.false_ne_true (origin_injective (base.inj e)))
  let A := p ⁻¹' range base
  have hA : IsOpen A := isOpen_times p
  have h₀ : (0 : I) ∈ A := by simp [A]
  have h₁ : (1 : I) ∈ A := by simp [A]
  obtain ⟨u, hu, su⟩ := exists_Ico_subset_of_mem_nhds (hA.mem_nhds h₀) ⟨1, zero_lt_one⟩
  obtain ⟨v, hv, sv⟩ := exists_Ioc_subset_of_mem_nhds (hA.mem_nhds h₁) ⟨0, zero_lt_one⟩
  obtain ⟨a, ha, hau⟩ := exists_between hu
  obtain ⟨b, hbb, hb⟩ := exists_between (max_lt hv (hau.trans_le (show u ≤ 1 from le_top)))
  have ca : Icc 0 a ⊆ A := fun _ ht ↦ su ⟨ht.1, ht.2.trans_lt hau⟩
  have cb : Icc b 1 ⊆ A := fun _ ht ↦ sv ⟨(max_lt_iff.mp hbb).1.trans_le ht.1, ht.2⟩
  let f := height ∘ p
  have hf : ContinuousOn f A :=
    continuousOn_height.comp p.continuous.continuousOn (fun _ ht ↦ ht)
  have f₀ : f 0 = 1 := congrArg height p.source
  have f₁ : f 1 = 1 := congrArg height p.target
  have lt (t : I) (ht : t ∈ A) (ht₀ : 0 < t) (ht₁ : t < 1) : f t < 1 := by
    obtain ⟨x, hx⟩ := ht
    obtain ⟨r, i, rfl⟩ := exists_mk x
    change height (p t) < 1
    rw [← hx]
    change r < 1
    refine lt_of_le_of_ne le_top ?_
    rintro rfl
    cases i
    · exact ht₀.ne (hp (p.source.trans hx))
    · exact ht₁.ne (hp (hx.symm.trans p.target.symm))
  have hab := (max_lt_iff.mp hbb).2
  have hfa := lt a (ca (right_mem_Icc.mpr ha.le)) ha (hab.trans hb)
  have hfb := lt b (cb (left_mem_Icc.mpr hb.le)) (ha.trans hab) hb
  let m := max (f a) (f b)
  have hm : m < 1 := max_lt hfa hfb
  obtain ⟨s, hs, hsm⟩ := intermediate_value_Icc' ha.le (hf.mono ca)
    (show m ∈ Icc (f a) (f 0) from ⟨le_max_left _ _, f₀.symm ▸ hm.le⟩)
  obtain ⟨t, ht, htm⟩ := intermediate_value_Icc hb.le (hf.mono cb)
    (show m ∈ Icc (f b) (f 1) from ⟨le_max_right _ _, f₁.symm ▸ hm.le⟩)
  exact (hs.2.trans_lt (hab.trans_le ht.1)).ne
    (hp (unique_height (ca hs) (cb ht) (show f s < 1 by rwa [hsm]) (hsm.trans htm.symm)))

end TopologyByExample.HyperconnectedTelophase
