/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidLineSpace
public import TopologyByExample.Theorems.IsolatedLayers
public import TopologyByExample.Theorems.GridProperties

/-!
# Two isolated sequences at every point of a Noetherian space

Add to a space `J` two sequences of isolated points converging to each point, and two further
points. A neighbourhood of the further point of index `i` contains all sequences of index `i`
except for finitely many. If `J` is Noetherian and `T₁`, the resulting space is compact and
coherent, and it is semiregular if `J` is also infinite. We apply this to the space of
`RigidLineSpace`. This gives a compact, coherent, semiregular and sequential space that is not
well-filtered, all of whose retracts are closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Two sequences of isolated points for each point of `J`, and two further points. -/
def Rows (J : Type*) := J ⊕ (J × ℕ × Bool) ⊕ Bool

namespace Rows

variable {J : Type*}

/-- A point of the original space. -/
def base (a : J) : Rows J := .inl a

/-- An isolated point. -/
def dot (d : J × ℕ × Bool) : Rows J := .inr (.inl d)

/-- One of the two further points. -/
def tip (i : Bool) : Rows J := .inr (.inr i)

theorem base_injective : Function.Injective (base (J := J)) := Sum.inl_injective

theorem dot_injective : Function.Injective (dot (J := J)) :=
  Sum.inr_injective.comp Sum.inl_injective

theorem tip_injective : Function.Injective (tip (J := J)) :=
  Sum.inr_injective.comp Sum.inr_injective

@[simp] theorem base_ne_dot (a : J) (d) : base a ≠ dot d := Sum.inl_ne_inr

@[simp] theorem base_ne_tip (a : J) (i) : base a ≠ tip i := Sum.inl_ne_inr

@[simp] theorem dot_ne_tip (d) (i) : dot (J := J) d ≠ tip i :=
  fun h ↦ Sum.inl_ne_inr (Sum.inr_injective h)

@[simp] theorem dot_ne_base (a : J) (d) : dot d ≠ base a := (base_ne_dot a d).symm

@[simp] theorem tip_ne_base (a : J) (i) : tip i ≠ base a := (base_ne_tip a i).symm

@[simp] theorem tip_ne_dot (d) (i) : tip i ≠ dot (J := J) d := (dot_ne_tip d i).symm

@[simp] theorem base_inj {a b : J} : base a = base b ↔ a = b := base_injective.eq_iff

@[simp] theorem dot_inj {d e : J × ℕ × Bool} : dot d = dot e ↔ d = e := dot_injective.eq_iff

@[simp] theorem tip_inj {i j : Bool} : tip (J := J) i = tip j ↔ i = j := tip_injective.eq_iff

/-- Case analysis on the points. -/
@[elab_as_elim]
theorem rec' {p : Rows J → Prop} (h : ∀ a, p (base a)) (h' : ∀ d, p (dot d)) (h'' : ∀ i, p (tip i))
    (x) : p x :=
  Sum.rec h (Sum.rec h' h'') x

variable [TopologicalSpace J]

/-- A set is open if its trace on `J` is open, and it contains almost all points of the sequences
of each of its points in `J`, and almost all sequences of each of its further points. -/
instance : TopologicalSpace (Rows J) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (∀ a i, base a ∈ U → {n | dot (a, n, i) ∉ U}.Finite) ∧
    ∀ i, tip i ∈ U → {a | ∃ n, dot (a, n, i) ∉ U}.Finite
  isOpen_univ := by simp
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun a i ha ↦ ?_, fun i hi ↦ ?_⟩
    · exact ((hU.2.1 a i ha.1).union (hV.2.1 a i ha.2)).subset fun n hn ↦ not_and_or.mp hn
    · refine ((hU.2.2 i hi.1).union (hV.2.2 i hi.2)).subset fun a ⟨n, hn⟩ ↦ ?_
      exact (not_and_or.mp hn).imp (.intro n) (.intro n)
  isOpen_sUnion S hS := by
    refine ⟨?_, fun a i ⟨U, hU, ha⟩ ↦ ?_, fun i ⟨U, hU, hi⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · exact ((hS U hU).2.1 a i ha).subset fun n hn h ↦ hn ⟨U, hU, h⟩
    · exact ((hS U hU).2.2 i hi).subset fun a ⟨n, hn⟩ ↦ ⟨n, fun h ↦ hn ⟨U, hU, h⟩⟩

theorem isOpen_iff {U : Set (Rows J)} : IsOpen U ↔ IsOpen (base ⁻¹' U) ∧
    (∀ a i, base a ∈ U → {n | dot (a, n, i) ∉ U}.Finite) ∧
      ∀ i, tip i ∈ U → {a | ∃ n, dot (a, n, i) ∉ U}.Finite := Iff.rfl

theorem isClosed_iff {C : Set (Rows J)} : IsClosed C ↔ IsClosed (base ⁻¹' C) ∧
    (∀ a i, base a ∉ C → {n | dot (a, n, i) ∈ C}.Finite) ∧
      ∀ i, tip i ∉ C → {a | ∃ n, dot (a, n, i) ∈ C}.Finite := by
  rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, isOpen_compl_iff]
  simp only [mem_compl_iff, not_not]

theorem continuous_base : Continuous (base (J := J)) := continuous_def.mpr fun _ hU ↦ hU.1

theorem isOpen_dot (d : J × ℕ × Bool) : IsOpen ({dot d} : Set (Rows J)) := by
  refine isOpen_iff.mpr ⟨?_, fun a i h ↦ (base_ne_dot a d h).elim,
    fun i h ↦ (tip_ne_dot d i h).elim⟩
  convert isOpen_empty (X := J)
  ext a
  simp

instance t1Space [T1Space J] : T1Space (Rows J) where
  t1 x := by
    refine isClosed_iff.mpr ⟨?_, fun a i _ ↦ ?_, fun i _ ↦ ?_⟩
    · exact ((finite_singleton x).preimage base_injective.injOn).isClosed
    · exact ((finite_singleton x).preimage dot_injective.injOn).preimage
        (f := fun n ↦ (a, n, i)) fun _ _ _ _ h ↦ by simpa using h
    · refine (((finite_singleton x).preimage dot_injective.injOn).image Prod.fst).subset ?_
      rintro a ⟨n, hn⟩
      exact ⟨(a, n, i), hn, rfl⟩

omit [TopologicalSpace J] in
/-- An infinite set of isolated points has an infinite subset with a closed limit. The limit is
either the point of a sequence that meets the set in an infinite set, or a further point. -/
theorem exists_limit {E : Set (J × ℕ × Bool)} (hi : E.Infinite) :
    (∃ a i, {n | (a, n, i) ∈ E}.Infinite) ∨ ∃ i, ∃ T ⊆ E, T.Infinite ∧ (∀ d ∈ T, d.2.2 = i) ∧
      T.InjOn Prod.fst := by
  by_contra! h
  obtain ⟨hc, hT⟩ := h
  have hf (i : Bool) : {a | ∃ n, (a, n, i) ∈ E}.Finite := by
    by_contra hinf
    choose! g hg using fun a (ha : a ∈ {a | ∃ n, (a, n, i) ∈ E}) ↦ ha
    refine hT i ((fun a ↦ (a, g a, i)) '' {a | ∃ n, (a, n, i) ∈ E}) ?_ ?_ ?_ ?_
    · rintro _ ⟨a, ha, rfl⟩
      exact hg a ha
    · exact Set.Infinite.image (fun a _ b _ h ↦ congrArg Prod.fst h) hinf
    · rintro _ ⟨a, _, rfl⟩
      rfl
    · rintro _ ⟨a, _, rfl⟩ _ ⟨b, _, rfl⟩ (rfl : a = b)
      rfl
  refine hi ((finite_iUnion fun i ↦ (hf i).biUnion fun a _ ↦
    (hc a i).image fun n ↦ (a, n, i)).subset ?_)
  rintro ⟨a, n, i⟩ h
  exact mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨a, ⟨n, h⟩, n, h, rfl⟩⟩

/-- A subset of a sequence has the point of the sequence as a closed limit. -/
theorem closedLimit_base [T1Space J] (a : J) (i : Bool) (N : Set ℕ) :
    ClosedLimit ((fun n ↦ dot (a, n, i)) '' N) (base a) where
  isClosed := by
    refine isClosed_iff.mpr ⟨?_, fun b j hb ↦ ?_, fun j _ ↦ ?_⟩
    · convert isClosed_singleton (x := a)
      ext b
      simp
    · refine finite_empty.subset fun n hn ↦ hb ?_
      rcases hn with h | ⟨m, _, h⟩
      · exact (dot_ne_base _ _ h).elim
      · exact .inl (congrArg base (congrArg Prod.fst (dot_injective h)).symm)
    · refine (finite_singleton a).subset ?_
      rintro b ⟨n, h | ⟨m, _, h⟩⟩
      · exact (dot_ne_base _ _ h).elim
      · exact (congrArg Prod.fst (dot_injective h)).symm
  finite_sdiff U hU ha := by
    refine ((hU.2.1 a i ha).image fun n ↦ dot (a, n, i)).subset ?_
    rintro _ ⟨⟨n, _, rfl⟩, hn⟩
    exact ⟨n, hn, rfl⟩

/-- A set with at most one point in each sequence of index `i` has a further point as a closed
limit. -/
theorem closedLimit_tip {T : Set (J × ℕ × Bool)} {i : Bool} (hT : ∀ d ∈ T, d.2.2 = i)
    (hinj : T.InjOn Prod.fst) : ClosedLimit (dot '' T) (tip i) where
  isClosed := by
    refine isClosed_iff.mpr ⟨?_, fun b j _ ↦ ?_, fun j hj ↦ ?_⟩
    · convert isClosed_empty (X := J)
      ext b
      simp
    · refine Set.Subsingleton.finite ?_
      rintro n (h | ⟨d, hd, h⟩) m (h' | ⟨d', hd', h'⟩)
      · exact (dot_ne_tip _ _ h).elim
      · exact (dot_ne_tip _ _ h).elim
      · exact (dot_ne_tip _ _ h').elim
      · obtain rfl := dot_injective h
        obtain rfl := dot_injective h'
        exact congrArg (fun d ↦ d.2.1) (hinj hd hd' rfl)
    · refine finite_empty.subset ?_
      rintro b ⟨n, h | ⟨d, hd, h⟩⟩
      · exact (dot_ne_tip _ _ h).elim
      · obtain rfl := dot_injective h
        exact hj (.inl (congrArg tip (hT _ hd)))
  finite_sdiff U hU hi := by
    refine (Set.Finite.of_finite_image (f := Prod.fst) ((hU.2.2 i hi).subset ?_)
      (hinj.mono (s₁ := {d ∈ T | dot d ∉ U}) (sep_subset _ _))).image dot |>.subset ?_
    · rintro _ ⟨⟨a, n, j⟩, ⟨hd, hn⟩, rfl⟩
      obtain rfl : j = i := hT _ hd
      exact ⟨n, hn⟩
    · rintro _ ⟨⟨d, hd, rfl⟩, hn⟩
      exact ⟨d, ⟨hd, hn⟩, rfl⟩

theorem isolatedLayer [T1Space J] [TopologicalSpace.NoetherianSpace J] :
    IsolatedLayer (range (dot (J := J))) where
  isOpen_singleton := by
    rintro _ ⟨d, rfl⟩
    exact isOpen_dot d
  isCompact K hK := by
    have h : K = base '' (base ⁻¹' K) ∪ tip '' (tip ⁻¹' K) := by
      ext x
      induction x using rec' with
      | h a => simp
      | h' d => simpa using fun h ↦ hK h (mem_range_self d)
      | h'' i => simp
    rw [h]
    exact ((TopologicalSpace.NoetherianSpace.isCompact _).image continuous_base).union
      (toFinite _).isCompact
  exists_limit T hT hi := by
    obtain ⟨E, rfl⟩ := subset_range_iff_exists_image_eq.mp hT
    rcases exists_limit hi.of_image with ⟨a, i, h⟩ | ⟨i, S, hS, h, hi, hinj⟩
    · refine ⟨_, ?_, h.image fun n _ m _ h ↦ ?_, _, closedLimit_base a i _⟩
      · rintro _ ⟨n, hn, rfl⟩
        exact ⟨_, hn, rfl⟩
      · simpa using h
    · exact ⟨_, image_mono hS, h.image dot_injective.injOn, _, closedLimit_tip hi hinj⟩

/-- Regular openness follows from a condition on the traces on the isolated points. -/
theorem interior_closure_eq {V : Set (Rows J)} (hV : IsOpen V)
    (h : ∀ a, (∀ i, {n | dot (a, n, i) ∉ V}.Finite) → base a ∈ V)
    (h' : ∀ i, {a | ∃ n, dot (a, n, i) ∉ V}.Finite → tip i ∈ V) :
    interior (closure V) = V := by
  refine (interior_maximal subset_closure hV).antisymm' fun x hx ↦ ?_
  have hd (d) (h : dot d ∈ interior (closure V)) : dot d ∈ V := by
    obtain ⟨_, rfl, h⟩ := mem_closure_iff.mp (interior_subset h) _ (isOpen_dot d) rfl
    exact h
  have ho := isOpen_iff.mp (isOpen_interior (s := closure V))
  induction x using rec' with
  | h a => exact h a fun i ↦ (ho.2.1 a i hx).subset fun n hn h ↦ hn (hd _ h)
  | h' d => exact hd d hx
  | h'' i => exact h' i ((ho.2.2 i hx).subset fun a ⟨n, hn⟩ ↦ ⟨n, fun h ↦ hn (hd _ h)⟩)

theorem semiregularSpace [T1Space J] [Infinite J] : SemiregularSpace (Rows J) := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU ▸ isOpen_interior)
    fun x U hx hU ↦ ?_⟩
  induction x using rec' with
  | h a =>
    let V : Set (Rows J) := base '' (base ⁻¹' U) ∪ dot '' {d | dot d ∈ U ∧ base d.1 ∈ U ∧ d.2.1 ≠ 0}
    have hb (b) : base b ∈ V ↔ base b ∈ U := by simp [V]
    have hd (d) : dot d ∈ V ↔ dot d ∈ U ∧ base d.1 ∈ U ∧ d.2.1 ≠ 0 := by simp [V]
    have ht (i) : tip i ∉ V := by simp [V]
    have hV : IsOpen V := by
      refine isOpen_iff.mpr ⟨?_, fun b i hbV ↦ ?_, fun i hi ↦ (ht i hi).elim⟩
      · convert hU.1 using 1
        ext b
        exact hb b
      · rw [hb] at hbV
        refine ((hU.2.1 b i hbV).union (finite_singleton 0)).subset fun n hn ↦ ?_
        by_contra hc
        rw [mem_union, not_or] at hc
        exact hn ((hd _).mpr ⟨not_not.mp hc.1, hbV, hc.2⟩)
    refine ⟨V, interior_closure_eq hV (fun b hf ↦ ?_) (fun i hf ↦ ?_), (hb a).mpr hx, ?_⟩
    · obtain ⟨n, hn⟩ := (hf true).infinite_compl.nonempty
      exact (hb b).mpr ((hd _).mp (not_not.mp hn)).2.1
    · refine (infinite_univ (hf.subset fun b _ ↦ ⟨0, fun h ↦ ?_⟩)).elim
      exact ((hd _).mp h).2.2 rfl
    · rintro _ (⟨b, h, rfl⟩ | ⟨d, h, rfl⟩)
      exacts [h, h.1]
  | h' d =>
    refine ⟨{dot d}, ?_, rfl, singleton_subset_iff.mpr hx⟩
    change interior (closure _) = _
    rw [isClosed_singleton.closure_eq, (isOpen_dot d).interior_eq]
  | h'' i =>
    let V : Set (Rows J) := insert (tip i) (dot '' {d | dot d ∈ U ∧ d.2.2 = i})
    have hb (b) : base b ∉ V := by simp [V]
    have hd (d) : dot d ∈ V ↔ dot d ∈ U ∧ d.2.2 = i := by simp [V]
    have ht (j) : tip j ∈ V ↔ j = i := by simp [V]
    have hV : IsOpen V := by
      refine isOpen_iff.mpr ⟨?_, fun b _ hbV ↦ (hb b hbV).elim, fun j hj ↦ ?_⟩
      · convert isOpen_empty (X := J)
        exact eq_empty_of_forall_notMem hb
      · obtain rfl := (ht j).mp hj
        exact (hU.2.2 j hx).subset fun b ⟨n, hn⟩ ↦ ⟨n, fun h ↦ hn ((hd _).mpr ⟨h, rfl⟩)⟩
    refine ⟨V, interior_closure_eq hV (fun b hf ↦ ?_) (fun j hf ↦ ?_), (ht i).mpr rfl, ?_⟩
    · obtain ⟨n, hn⟩ := (hf !i).infinite_compl.nonempty
      exact (Bool.not_ne_self i ((hd _).mp (not_not.mp hn)).2).elim
    · obtain ⟨b, hb⟩ := hf.infinite_compl.nonempty
      have : dot (b, 0, j) ∈ V := by
        by_contra h
        exact hb ⟨0, h⟩
      exact (ht j).mpr ((hd _).mp this).2
    · rintro _ (rfl | ⟨d, h, rfl⟩)
      exacts [hx, h.1]

theorem sequentialSpace [T1Space J] [SequentialSpace J] : SequentialSpace (Rows J) where
  isClosed_of_seq S hS := by
    have key {T : Set (Rows J)} {x} (hT : T ⊆ S) (hi : T.Infinite) (h : ClosedLimit T x) :
        x ∈ S := by
      let e := hi.natEmbedding
      refine hS (x := fun k ↦ (e k).val) (fun k ↦ hT (e k).property)
        (tendsto_nhds.mpr fun U hU hx ↦ ?_)
      have hinj : Function.Injective fun k ↦ (e k).val := Subtype.val_injective.comp e.injective
      rw [← Nat.cofinite_eq_atTop]
      refine mem_of_superset
        (hinj.tendsto_cofinite (h.finite_sdiff U hU hx).compl_mem_cofinite) fun k hk ↦ ?_
      by_contra hn
      exact hk ⟨(e k).property, hn⟩
    refine isClosed_iff.mpr ⟨?_, fun a i ha ↦ ?_, fun i hi ↦ ?_⟩
    · exact IsSeqClosed.isClosed fun x a hx ha ↦ hS (x := fun n ↦ base (x n)) hx
        ((continuous_base.tendsto a).comp ha)
    · by_contra hinf
      refine ha (key ?_ (Set.Infinite.image (fun n _ m _ h ↦ ?_) hinf) (closedLimit_base a i _))
      · rintro _ ⟨n, hn, rfl⟩
        exact hn
      · simpa using h
    · by_contra hinf
      choose! g hg using fun a (ha : a ∈ {a | ∃ n, dot (a, n, i) ∈ S}) ↦ ha
      refine hi (key ?_ (Set.Infinite.image dot_injective.injOn
        (Set.Infinite.image (f := fun a ↦ (a, g a, i)) (fun a _ b _ h ↦ ?_) hinf))
        (closedLimit_tip (i := i) ?_ ?_))
      · rintro _ ⟨_, ⟨a, ha, rfl⟩, rfl⟩
        exact hg a ha
      · exact congrArg Prod.fst h
      · rintro _ ⟨a, _, rfl⟩
        rfl
      · rintro _ ⟨a, _, rfl⟩ _ ⟨b, _, rfl⟩ (rfl : a = b)
        rfl

/-- A preirreducible set with more than one point lies in the original space. -/
theorem subset_range_base [T1Space J] {S : Set (Rows J)} (hS : IsPreirreducible S) :
    S.Subsingleton ∨ S ⊆ range base := by
  by_cases h : ∃ d, dot d ∈ S
  · obtain ⟨d, hd⟩ := h
    refine .inl fun x hx y hy ↦ ?_
    have key {z} (hz : z ∈ S) : z = dot d := by
      by_contra hne
      obtain ⟨w, _, h, h'⟩ := hS {dot d} {dot d}ᶜ (isOpen_dot d) isOpen_compl_singleton
        ⟨_, hd, rfl⟩ ⟨z, hz, hne⟩
      exact h' h
    rw [key hx, key hy]
  push Not at h
  by_cases h' : ∃ i, tip i ∈ S
  · obtain ⟨i, hi⟩ := h'
    refine .inl fun x hx y hy ↦ ?_
    have ho : IsOpen (insert (tip i) (range (dot (J := J)))) := by
      refine isOpen_iff.mpr ⟨?_, fun a _ ha ↦ by simp at ha, fun _ _ ↦ by simp⟩
      convert isOpen_empty (X := J)
      ext a
      simp
    have key {z} (hz : z ∈ S) : z = tip i := by
      by_contra hne
      obtain ⟨w, hw, h1, h2⟩ := hS _ {tip i}ᶜ ho isOpen_compl_singleton
        ⟨_, hi, mem_insert _ _⟩ ⟨z, hz, hne⟩
      rcases h1 with h1 | ⟨d, rfl⟩
      exacts [h2 h1, h d hw]
    rw [key hx, key hy]
  · push Not at h'
    refine .inr fun x hx ↦ ?_
    induction x using rec' with
    | h a => exact mem_range_self a
    | h' d => exact (h d hx).elim
    | h'' i => exact (h' i hx).elim

theorem closedRetracts [T1Space J] [PreirreducibleSpace J] (hJ : ClosedRetracts J) :
    ClosedRetracts (Rows J) := by
  refine ⟨fun A f hf hA he ↦ isClosed_iff.mpr ⟨?_, fun a i ha ↦ ?_, fun i hi ↦ ?_⟩⟩
  · have hirr : IsPreirreducible (range (f ∘ base)) := by
      rw [← image_univ]
      exact PreirreducibleSpace.isPreirreducible_univ.image _ (hf.comp continuous_base).continuousOn
    have hsub : base '' (base ⁻¹' A) ⊆ range (f ∘ base) := by
      rintro _ ⟨a, ha, rfl⟩
      exact ⟨a, he ha⟩
    rcases subset_range_base hirr with h | h
    · refine Set.Finite.isClosed (Set.Subsingleton.finite fun a ha b hb ↦ base_injective ?_)
      exact h (hsub ⟨a, ha, rfl⟩) (hsub ⟨b, hb, rfl⟩)
    · choose g hg using fun a ↦ h (mem_range_self a)
      have hgc : Continuous g := by
        have hi : IsInducing (base (J := J)) := by
          refine ⟨le_antisymm continuous_base.le_induced fun U hU ↦ ?_⟩
          refine ⟨base '' U ∪ range dot, isOpen_iff.mpr ⟨?_, fun _ _ _ ↦ by simp,
            fun _ _ ↦ by simp⟩, ?_⟩
          · convert hU
            ext a
            simp
          · ext a
            simp
        rw [hi.continuous_iff]
        convert hf.comp continuous_base
        exact funext hg
      refine hJ.out (base ⁻¹' A) g hgc (fun a ↦ ?_) fun a ha ↦ base_injective ?_
      · rw [mem_preimage, hg]
        exact hA _
      · exact (hg a).trans (he ha)
  · by_contra hinf
    refine ha ?_
    have h := (closedLimit_base a i {n | dot (a, n, i) ∈ A}).map_eq
      (Set.Infinite.image (fun n _ m _ h ↦ by simpa using h) hinf) ?_ hf ?_
    · exact h ▸ hA _
    · rintro _ ⟨n, _, rfl⟩
      exact isOpen_dot _
    · rintro _ ⟨n, hn, rfl⟩
      exact he hn
  · by_contra hinf
    refine hi ?_
    choose! g hg using fun a (ha : a ∈ {a | ∃ n, dot (a, n, i) ∈ A}) ↦ ha
    have h := (closedLimit_tip (i := i)
      (T := (fun a ↦ (a, g a, i)) '' {a | ∃ n, dot (a, n, i) ∈ A}) ?_ ?_).map_eq
      (Set.Infinite.image dot_injective.injOn (Set.Infinite.image
        (fun a _ b _ h ↦ congrArg Prod.fst h) hinf)) ?_ hf ?_
    · exact h ▸ hA _
    · rintro _ ⟨a, _, rfl⟩
      rfl
    · rintro _ ⟨a, _, rfl⟩ _ ⟨b, _, rfl⟩ (rfl : a = b)
      rfl
    · rintro _ ⟨_, _, rfl⟩
      exact isOpen_dot _
    · rintro _ ⟨_, ⟨a, ha, rfl⟩, rfl⟩
      exact he (hg a ha)

theorem not_kcSpace [TopologicalSpace.NoetherianSpace J] (a : J)
    (ha : ¬IsOpen ({a} : Set J)) : ¬KCSpace (Rows J) := by
  intro h
  have := h.isClosed_of_isCompact _
    ((TopologicalSpace.NoetherianSpace.isCompact ({a}ᶜ : Set J)).image continuous_base)
  have := this.preimage continuous_base
  rw [preimage_image_eq _ base_injective, isClosed_compl_iff] at this
  exact ha this

theorem not_wellFilteredSpace [T1Space J] [TopologicalSpace.NoetherianSpace J] [Infinite J] :
    ¬WellFilteredSpace (Rows J) := by
  classical
  intro _
  let K (F : Finset J) : Set (Rows J) := base '' (F : Set J)ᶜ
  have hdir : DirectedOn (· ⊇ ·) (range K) := by
    rintro _ ⟨F, rfl⟩ _ ⟨G, rfl⟩
    refine ⟨_, ⟨F ∪ G, rfl⟩, image_mono ?_, image_mono ?_⟩ <;>
      simp only [compl_subset_compl, Finset.coe_union, subset_union_left, subset_union_right]
  have hcs : ∀ C ∈ range K, IsCompact C ∧ IsSaturated C := by
    rintro _ ⟨F, rfl⟩
    refine ⟨(TopologicalSpace.NoetherianSpace.isCompact _).image continuous_base,
      isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ ?_⟩
    exact (specLE_iff_specializes.1 hxy).eq ▸ hx
  have hint : ⋂₀ range K ⊆ ∅ := by
    intro x hx
    obtain ⟨a, _, rfl⟩ := hx _ ⟨∅, rfl⟩
    obtain ⟨b, hb, h⟩ := hx _ ⟨{a}, rfl⟩
    exact hb (by simp [base_injective h])
  obtain ⟨_, ⟨F, rfl⟩, hF⟩ := WellFilteredSpace.exists_subset_of_sInter_subset (range K)
    (range_nonempty _) hdir hcs ∅ isOpen_empty hint
  obtain ⟨a, ha⟩ := F.finite_toSet.infinite_compl.nonempty
  exact hF ⟨a, ha, rfl⟩

theorem not_coreCompactSpace [T1Space J] [Nonempty J]
    (hJ : ∀ U : Set J, IsOpen U → U.Nonempty → U.Infinite) : ¬CoreCompactSpace (Rows J) := by
  classical
  intro h
  obtain ⟨a⟩ := ‹Nonempty J›
  have ho : IsOpen (range (tip (J := J)))ᶜ := (toFinite _).isClosed.isOpen_compl
  obtain ⟨W, hW, haW, hWU⟩ := h.exists_wayBelowOpen _ ho (base a) (by simp)
  choose! g hg using fun b (hb : base b ∈ W) ↦ (hW.2.1 b true hb).infinite_compl.nonempty
  let T : Set (J × ℕ × Bool) := (fun b ↦ (b, g b, true)) '' (base ⁻¹' W)
  have hT : (dot '' T).Infinite := Set.Infinite.image dot_injective.injOn (Set.Infinite.image
    (fun a _ b _ h ↦ congrArg Prod.fst h) (hJ _ hW.1 ⟨a, haW⟩))
  have hTc : ClosedLimit (dot '' T) (tip true) := by
    refine closedLimit_tip ?_ ?_
    · rintro _ ⟨a, _, rfl⟩
      rfl
    · rintro _ ⟨a, _, rfl⟩ _ ⟨b, _, rfl⟩ (rfl : a = b)
      rfl
  have hTW : dot '' T ⊆ W := by
    rintro _ ⟨_, ⟨b, hb, rfl⟩, rfl⟩
    exact not_not.mp (hg b hb)
  let 𝒰 : Set (Set (Rows J)) := insert (insert (tip true) (dot '' T))ᶜ ((fun d ↦ {dot d}) '' T)
  have h𝒰 : ∀ S ∈ 𝒰, IsOpen S := by
    rintro _ (rfl | ⟨d, _, rfl⟩)
    exacts [hTc.isClosed.isOpen_compl, isOpen_dot d]
  have hcov : (range (tip (J := J)))ᶜ ⊆ ⋃₀ 𝒰 := by
    intro x hx
    by_cases h : x ∈ dot '' T
    · obtain ⟨d, hd, rfl⟩ := h
      exact ⟨_, .inr ⟨d, hd, rfl⟩, rfl⟩
    · exact ⟨_, .inl rfl, fun h' ↦ h'.elim (fun h' ↦ hx (h' ▸ mem_range_self true)) h⟩
  obtain ⟨F, hF, hFf, hWF⟩ := hWU.2 𝒰 h𝒰 hcov
  refine hT ((hFf.biUnion (t := fun S ↦ S ∩ dot '' T) fun S hS ↦ ?_).subset fun x hx ↦ ?_)
  · rcases hF hS with rfl | ⟨d, _, rfl⟩
    · exact finite_empty.subset fun x hx ↦ hx.1 (.inr hx.2)
    · exact (finite_singleton _).subset inter_subset_left
  · obtain ⟨S, hS, hxS⟩ := hWF (hTW hx)
    exact mem_iUnion₂.mpr ⟨S, hS, hxS, hx⟩

end Rows

namespace RigidLineRows

/-- The space of rows over the rigid space of countable lines. -/
abbrev Space := Rows RigidLineSpace.Space

open Rows RigidLineSpace

instance compactSpace : CompactSpace Space := isolatedLayer.compactSpace

theorem coherentSpace : CoherentSpace Space := isolatedLayer.coherentSpace

theorem semiregularSpace : SemiregularSpace Space := Rows.semiregularSpace

theorem sequentialSpace : SequentialSpace Space :=
  have := RigidLineSpace.sequentialSpace
  Rows.sequentialSpace

theorem closedRetracts : ClosedRetracts Space := Rows.closedRetracts RigidLineSpace.closedRetracts

theorem infinite_of_isOpen (U : Set RigidLineSpace.Space) (hU : IsOpen U) (h : U.Nonempty) :
    U.Infinite := fun hf ↦ not_countable_univ
  ((hf.countable.union (countable_compl hU h)).mono (union_compl_self U).ge)

theorem not_coreCompactSpace : ¬CoreCompactSpace Space :=
  Rows.not_coreCompactSpace infinite_of_isOpen

theorem not_wellFilteredSpace : ¬WellFilteredSpace Space := Rows.not_wellFilteredSpace

theorem not_kcSpace : ¬KCSpace Space :=
  let ⟨a⟩ := (inferInstance : Nonempty RigidLineSpace.Space)
  Rows.not_kcSpace a fun h ↦ infinite_of_isOpen _ h (singleton_nonempty a) (finite_singleton a)

theorem countable_compl_base {U : Set Space} (hU : IsOpen U) (h : (base ⁻¹' U).Nonempty) :
    {a | base a ∉ U}.Countable := RigidLineSpace.countable_compl hU.1 h

theorem omegaRothberger : CoverGames.Wins .omega .one .sequence Space := by
  obtain ⟨a⟩ := (inferInstance : Nonempty RigidLineSpace.Space)
  refine omegaRothberger_of_countable_compl
    ((finite_singleton (base a)).union (finite_range tip)) fun U hU h ↦ ?_
  have hd (i : Bool) : {d : _ × ℕ × Bool | dot d ∉ U ∧ d.2.2 = i}.Countable := by
    refine ((hU.2.2 i (h (.inr (mem_range_self i)))).countable.biUnion fun b _ ↦
      countable_range fun n ↦ (b, n, i)).mono ?_
    rintro ⟨b, n, j⟩ ⟨hn, rfl⟩
    exact mem_iUnion₂.mpr ⟨b, ⟨n, hn⟩, n, rfl⟩
  refine (((countable_compl_base hU ⟨a, h (.inl rfl)⟩).image base).union
    ((countable_iUnion hd).image dot)).mono fun x hx ↦ ?_
  induction x using rec' with
  | h b => exact .inl ⟨b, hx, rfl⟩
  | h' d => exact .inr ⟨d, mem_iUnion.mpr ⟨d.2.2, hx, rfl⟩, rfl⟩
  | h'' i => exact (hx (h (.inr (mem_range_self i)))).elim

theorem stronglyChoquetSpace : StronglyChoquetSpace Space := by
  refine StronglyChoquetSpace.tactic
    (fun _ x _ V ↦ (x ∈ range dot → V ⊆ {x}) ∧ ∀ i, x = tip i → V ⊆ insert x (range dot)) ?_ ?_
  · intro _ x U hU
    induction x using rec' with
    | h a => exact ⟨U, hU, Subset.rfl, by simp, by simp⟩
    | h' d => exact ⟨{dot d}, (isOpen_dot d).mem_nhds rfl,
        singleton_subset_iff.mpr (mem_of_mem_nhds hU), fun _ ↦ Subset.rfl, by simp⟩
    | h'' i =>
      have ho : IsOpen (insert (tip i) (range dot) : Set Space) := by
        refine isOpen_iff.mpr ⟨?_, fun a _ ha ↦ by simp at ha, fun _ _ ↦ by simp⟩
        convert isOpen_empty (X := RigidLineSpace.Space)
        ext a
        simp
      exact ⟨U ∩ insert (tip i) (range dot),
        inter_mem hU (ho.mem_nhds (mem_insert _ _)), inter_subset_left, by simp,
        fun _ _ ↦ inter_subset_right⟩
  · intro x U hU ha h
    have hmem (n) := mem_of_mem_nhds (hU n)
    by_cases hd : ∃ n, x n ∈ range dot
    · obtain ⟨n, hn⟩ := hd
      obtain ⟨V, _, _, hV, hUV⟩ := h n
      refine ⟨x n, fun m ↦ ?_⟩
      rcases le_or_gt m n with hm | hm
      · exact ha hm (hmem n)
      · exact (hV.1 hn (hUV (ha hm (hmem m))) : x m = x n) ▸ hmem m
    push Not at hd
    by_cases ht : ∃ n i, x n = tip i
    · obtain ⟨n, i, hn⟩ := ht
      obtain ⟨V, _, _, hV, hUV⟩ := h n
      refine ⟨x n, fun m ↦ ?_⟩
      rcases le_or_gt m n with hm | hm
      · exact ha hm (hmem n)
      · exact ((hV.2 i hn (hUV (ha hm (hmem m)))).resolve_right (hd m) : x m = x n) ▸ hmem m
    push Not at ht
    have hc (n : ℕ) : {a | base a ∉ U n}.Countable := by
      obtain ⟨W, hWU, hW, hxW⟩ := mem_nhds_iff.mp (hU n)
      have h1 := hd n
      have h2 := ht n
      generalize x n = y at hxW h1 h2
      induction y using rec' with
      | h a =>
        refine (countable_compl_base hW ⟨a, hxW⟩).mono ?_
        exact fun b (hb : base b ∉ U n) (h : base b ∈ W) ↦ hb (hWU h)
      | h' d => exact (h1 (mem_range_self d)).elim
      | h'' i => exact (h2 i rfl).elim
    obtain ⟨a, ha⟩ : ∃ a, a ∉ ⋃ n, {a | base a ∉ U n} := by
      by_contra! h
      exact not_countable_univ ((countable_iUnion hc).mono fun a _ ↦ h a)
    exact ⟨base a, fun n ↦ by
      by_contra hn
      exact ha (mem_iUnion.mpr ⟨n, hn⟩)⟩

end RigidLineRows

end TopologyByExample
