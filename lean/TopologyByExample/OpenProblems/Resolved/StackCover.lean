/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.StackSpace
import Mathlib.Tactic

/-!
# The constructed space is a finite union of sets of dimension one

The pieces of the space are sorted by the system of partitions used for them, and by the two
members of the cover of `S` which are used on the two levels. The space belonging to each choice has
large inductive dimension at most one, by the lemma on partitions which split along a map.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved

theorem Tails.map_injective {T K ι K' ι' : Type} {D : ι → Type} {g : ∀ i, D i → K}
    {D' : ι' → Type} {g' : ∀ i, D' i → K'} {h : K → K'} {e : ι → ι'} {m : ∀ i, D i → D' (e i)}
    {hm : ∀ i d, h (g i d) = g' (e i) (m i d)} (hh : Function.Injective h)
    (he : Function.Injective e) (hmi : ∀ i, Function.Injective (m i)) :
    Function.Injective (Tails.map (T := T) h e m hm) := by
  intro x y hxy
  rcases Tails.cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩ <;>
    rcases Tails.cases y with ⟨k', rfl⟩ | ⟨a', i', d', rfl⟩
  · rw [Tails.map_base, Tails.map_base] at hxy
    rw [hh (Tails.base_injective hxy)]
  · rw [Tails.map_base, Tails.map_pt] at hxy
    exact (Tails.base_ne_pt hxy).elim
  · rw [Tails.map_base, Tails.map_pt] at hxy
    exact (Tails.base_ne_pt hxy.symm).elim
  · rw [Tails.map_pt, Tails.map_pt] at hxy
    obtain ⟨rfl, h1⟩ := Tails.pt_injective hxy
    obtain rfl := he (congrArg Sigma.fst h1)
    rw [hmi i (eq_of_heq (Sigma.mk.inj_iff.1 h1).2)]

theorem Tails.totallyDisconnectedSpace {T K ι : Type} {D : ι → Type} {g : ∀ i, D i → K}
    [TopologicalSpace K] [∀ i, TopologicalSpace (D i)] [T2Space K]
    [∀ i, CompactSpace (D i)] [∀ i, T2Space (D i)] (hg : ∀ i, Continuous (g i))
    [TotallyDisconnectedSpace K] [∀ i, TotallyDisconnectedSpace (D i)] :
    TotallyDisconnectedSpace (Tails T g) := by
  classical
  refine ⟨fun C _ hC x hx y hy ↦ ?_⟩
  have key : ∀ x ∈ C, ∀ a i d, x = Tails.pt g a i d → ∀ y ∈ C, y = x := by
    rintro x hx a i d rfl y hy
    have h1 : C ⊆ Tails.box g a {i} := IsPreconnected.subset_isClopen hC (Tails.isClopen_box a {i})
      ⟨_, hx, Tails.pt_mem_box.2 ⟨le_rfl, Finset.mem_singleton_self i⟩⟩
    have h2 : C ⊆ range fun p : Iic a × D i ↦ Tails.pt g p.1.val i p.2 := by
      intro z hz
      obtain ⟨b, j, e, hb, hj, rfl⟩ := h1 hz
      obtain rfl := Finset.mem_singleton.1 hj
      exact ⟨(⟨b, hb⟩, e), rfl⟩
    have he := Tails.isClosedEmbedding_pt hg a i
    have h3 := he.isEmbedding.isTotallyDisconnected_range.2 inferInstance
    exact h3 C h2 hC hy hx
  rcases Tails.cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩
  · rcases Tails.cases y with ⟨k', rfl⟩ | ⟨a, i, d, rfl⟩
    · have h := (IsPreconnected.image hC _ Tails.continuous_proj.continuousOn).subsingleton
        (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
      exact congrArg _ h
    · exact key _ hy a i d rfl _ hx
  · exact (key _ hx a i d rfl _ hy).symm

namespace Stack

open Tails ClosedUnions TopologyByExample.OpenProblems.Resolved.Splits

variable (A : Stack) (s : Bool) (c c' : A.ι)

/-- The pieces which use one system of partitions. -/
abbrev Sorted : Type := {i : A.Idx // A.side i = s}

/-- The projection of the sorted pieces. -/
def nuS (i : A.Sorted s) (x : A.cov i.val c) : A.K := A.nu i.val x.val

theorem continuous_nuS (i : A.Sorted s) : Continuous (A.nuS s c i) :=
  (A.continuous_nu i.val).comp continuous_subtypeVal

/-- The projection of the zero-dimensional covers of the sorted pieces. -/
def nuZ (i : A.Sorted s) (x : A.Win i.val c) : A.Zt := x.val

/-- The sorted part of `K1`. -/
abbrev KS : Type := Tails A.T1 fun i (d : A.cov i.val c × A.C c) ↦ A.nuS s c i d.1

/-- The sorted part of `K0`. -/
abbrev ZS : Type := Tails A.T1 fun i (d : A.Win i.val c × Ultrafilter (A.C c)) ↦ A.nuZ s c i d.1

/-- The map between the zero-dimensional pieces and the pieces. -/
def quo (i : A.Sorted s) (x : A.Win i.val c) : A.cov i.val c :=
  ⟨A.cls i.val (A.restr _ x.val), _, x.property, rfl⟩

theorem continuous_quo (i : A.Sorted s) : Continuous (A.quo s c i) :=
  ((A.continuous_cls _).comp ((A.continuous_restr _).comp continuous_subtypeVal)).subtype_mk _

instance (i : A.Idx) : CompactSpace (A.cov i c) :=
  isCompact_iff_compactSpace.1 (A.isClosed_cov i c).isCompact

theorem cut_space (c : A.ι) : Cut 2 (univ : Set (A.C c)) := by
  refine cut_preimage (A.isClosed_C c).isClosedEmbedding_subtypeVal ?_
  rw [image_univ, Subtype.range_coe]
  exact A.cut_C c

theorem comm_quo (i : A.Sorted s) (d : A.Win i.val c × Ultrafilter (A.C c)) :
    A.pr (A.nuZ s c i d.1) = A.nuS s c i (Prod.map (A.quo s c i) (ultraLim (A.C c)) d).1 := rfl

/-- The covering of the sorted part. -/
noncomputable def coverS : A.ZS s c → A.KS s c :=
  Tails.map A.pr id (fun i ↦ Prod.map (A.quo s c i) (ultraLim (A.C c))) (A.comm_quo s c)

theorem splitCut_coverS : SplitCut (A.coverS s c) := by
  refine splitCut_map (A.continuous_nuS s c) (fun i ↦ continuous_subtypeVal)
    (fun _ ↦ A.cut_space c) (A.continuous_quo s c) (fun _ ↦ fine_ultraLim) (A.comm_quo s c)
    fun U V hU hV hUV ↦ ?_
  obtain ⟨n, hn1, hn2⟩ := A.exists_P s U V hU hV hUV
  have hb (b : Bool) (h : ¬b = true) : b = false := Bool.eq_false_iff.2 h
  refine ⟨_, _, A.isClosed_P s n true, A.isClosed_P s n false, A.union_P s n, hn1, hn2,
    A.cut_P s n, {x | x.val.2 s n = true}, fun i ↦ {x | A.sgn i.val x.val n = true}, ?_, ?_, ?_,
    fun i ↦ ⟨?_, ?_, ?_, ?_⟩⟩
  · exact (isClopen_discrete {true}).preimage (by fun_prop : Continuous fun x : A.Zt ↦ x.val.2 s n)
  · intro x hx
    have h := x.property s n
    rwa [show x.val.2 s n = true from hx] at h
  · intro x hx
    have h := x.property s n
    rwa [hb _ hx] at h
  · refine (isClopen_discrete {true}).preimage (f := fun x : A.cov i.val c ↦ A.sgn i.val x.val n) ?_
    exact (continuous_apply n).comp ((A.continuous_sgn i.val).comp continuous_subtypeVal)
  · intro x hx
    have h := A.nu_mem i.val x.val n
    rwa [show A.sgn i.val x.val n = true from hx, i.property] at h
  · intro x hx
    have h := A.nu_mem i.val x.val n
    rwa [hb _ hx, i.property] at h
  · intro x
    obtain ⟨i, rfl⟩ := i
    exact Iff.rfl

instance : CompactSpace (A.KS s c) :=
  Tails.compactSpace fun i ↦ (A.continuous_nuS s c i).comp continuous_fst

instance : T2Space (A.KS s c) := Tails.t2Space

instance : CompactSpace (A.ZS s c) :=
  Tails.compactSpace fun _ ↦ continuous_subtypeVal.comp continuous_fst

instance : T2Space (A.ZS s c) := Tails.t2Space

instance : TotallyDisconnectedSpace (A.ZS s c) :=
  Tails.totallyDisconnectedSpace fun _ ↦ continuous_subtypeVal.comp continuous_fst

theorem continuous_coverS : Continuous (A.coverS s c) :=
  Tails.continuous_map (fun i ↦ (A.continuous_nuS s c i).comp continuous_fst) A.continuous_pr
    (fun i ↦ (A.continuous_quo s c i).prodMap continuous_ultraLim) fun Φ ↦ Φ.finite_toSet

/-- One of the finitely many spaces of dimension one which cover the constructed space. -/
abbrev Part : Type := Tails A.T2 fun (_ : Unit) (d : A.ZS s c × A.C c') ↦ A.coverS s c d.1

theorem cut_part : Cut 2 (univ : Set (A.Part s c c')) := by
  refine (splitCut_map (T := A.T2) (N := fun _ : Unit ↦ A.ZS s c) (C := fun _ ↦ A.C c')
    (ν := fun _ ↦ A.coverS s c) (G₀ := Empty) (N₀ := fun _ ↦ Empty) (C₀ := fun _ ↦ Empty)
    (ν₀ := fun _ ↦ id) (h := Empty.elim) (n := fun _ ↦ Empty.elim) (γ := fun _ ↦ Empty.elim)
    (fun _ ↦ A.continuous_coverS s c) (fun _ ↦ continuous_id) (fun _ ↦ A.cut_space c')
    (fun _ ↦ continuous_of_const fun x ↦ x.elim)
    (fun _ O _ ↦ ⟨∅, isClopen_empty, fun x ↦ x.elim, fun x ↦ x.elim⟩) (fun _ d ↦ d.1.elim)
    fun U V hU hV hUV ↦ ?_).cut
  obtain ⟨P, Q, hP, hQ, hPQ, h1, h2, h3, R, hR, h4, h5⟩ := A.splitCut_coverS s c U V hU hV hUV
  exact ⟨P, Q, hP, hQ, hPQ, h1, h2, h3, ∅, fun _ ↦ R, isClopen_empty, fun x ↦ x.elim,
    fun x ↦ x.elim, fun _ ↦ ⟨hR, h4, h5, fun x ↦ x.elim⟩⟩

/-- The inclusion of the sorted part of `K1`. -/
def inK : A.KS s c → A.K1 :=
  Tails.map id Subtype.val (fun _ q ↦ ⟨(q.1.val, q.2.val), c, q.1.property, q.2.property⟩)
    fun _ _ ↦ rfl

/-- The inclusion of the sorted part of `K0`. -/
def inZ : A.ZS s c → A.K0 := Tails.map id (fun i ↦ (i.val, c)) (fun _ ↦ id) fun _ _ ↦ rfl

theorem comm_in (x : A.ZS s c) : A.inK s c (A.coverS s c x) = A.cover (A.inZ s c x) := by
  rcases Tails.cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩
  · rfl
  · unfold inK coverS inZ cover
    simp only [Tails.map_pt]
    rfl

/-- The inclusion of one of the spaces of dimension one. -/
noncomputable def inX : A.Part s c c' → A.Next :=
  Tails.map (A.inK s c) id (fun _ d ↦ (A.inZ s c d.1, d.2.val)) fun _ d ↦ A.comm_in s c d.1

theorem finite_pair (Φ : Finset (A.Idx × A.ι)) :
    {i : A.Sorted s | (i.val, c) ∈ Φ}.Finite :=
  Φ.finite_toSet.preimage fun _ _ _ _ h ↦ Subtype.ext (Prod.ext_iff.1 h).1

theorem injective_inZ : Function.Injective (A.inZ s c) := by
  unfold inZ
  refine Tails.map_injective (fun _ _ h ↦ h) (fun i j h ↦ ?_) (fun _ _ _ h ↦ h)
  exact Subtype.ext (Prod.ext_iff.1 h).1

theorem isClosedEmbedding_inX : IsClosedEmbedding (A.inX s c c') := by
  have : CompactSpace (A.Part s c c') :=
    Tails.compactSpace fun _ ↦ (A.continuous_coverS s c).comp continuous_fst
  have hK : Continuous (A.inK s c) := Tails.continuous_map A.continuous_gQ continuous_id
    (fun i ↦ .subtype_mk (by fun_prop) _)
    fun Φ ↦ Φ.finite_toSet.preimage Subtype.val_injective.injOn
  have hZ : Continuous (A.inZ s c) := Tails.continuous_map A.continuous_gZ continuous_id
    (fun i ↦ continuous_id) (A.finite_pair s c)
  refine Continuous.isClosedEmbedding (Tails.continuous_map A.continuous_gX hK
    (fun _ ↦ (hZ.comp continuous_fst).prodMk (continuous_subtypeVal.comp continuous_snd))
    fun Φ ↦ Φ.finite_toSet) ?_
  refine Tails.map_injective (Tails.map_injective (fun _ _ h ↦ h) Subtype.val_injective
    fun i p q h ↦ ?_) (fun _ _ h ↦ h) fun _ p q h ↦ ?_
  · have h1 := Prod.ext_iff.1 (congrArg Subtype.val h)
    exact Prod.ext (Subtype.ext h1.1) (Subtype.ext h1.2)
  · have h1 := Prod.ext_iff.1 h
    exact Prod.ext (A.injective_inZ s c h1.1) (Subtype.ext h1.2)

theorem exists_inX [Nonempty A.S] (x : A.Next) : ∃ s c c', x ∈ range (A.inX s c c') := by
  obtain ⟨y₀⟩ := (inferInstance : Nonempty A.S)
  obtain ⟨c₀, -⟩ := mem_iUnion.1 (A.iUnion_C.ge (mem_univ y₀))
  have hK (x : A.K1) : ∃ s c, x ∈ range (A.inK s c) := by
    rcases Tails.cases x with ⟨k, rfl⟩ | ⟨a, i, ⟨q, c, hq⟩, rfl⟩
    · exact ⟨true, c₀, base _ k, rfl⟩
    · exact ⟨A.side i, c, pt _ a ⟨i, rfl⟩ (⟨q.1, hq.1⟩, ⟨q.2, hq.2⟩), Tails.map_pt _ _ _⟩
  have hZ (x : A.K0) : ∃ s c, x ∈ range (A.inZ s c) := by
    rcases Tails.cases x with ⟨k, rfl⟩ | ⟨a, ⟨i, c⟩, d, rfl⟩
    · exact ⟨true, c₀, base _ k, rfl⟩
    · exact ⟨A.side i, c, pt _ a ⟨i, rfl⟩ d, Tails.map_pt _ _ _⟩
  rcases Tails.cases x with ⟨k, rfl⟩ | ⟨a, _, ⟨κ, y⟩, rfl⟩
  · obtain ⟨s, c, k, rfl⟩ := hK k
    exact ⟨s, c, c₀, base _ k, rfl⟩
  · obtain ⟨s, c, κ, rfl⟩ := hZ κ
    obtain ⟨c', hc'⟩ := mem_iUnion.1 (A.iUnion_C.ge (mem_univ y))
    exact ⟨s, c, c', pt _ a () (κ, ⟨y, hc'⟩), Tails.map_pt _ _ _⟩

/-- The constructed space has a finite closed cover by sets of dimension one. -/
theorem exists_cover [Nonempty A.S] : ∃ (J : Type) (_ : Finite J) (F : J → Set A.Next),
    (∀ j, IsClosed (F j)) ∧ (⋃ j, F j = univ) ∧ ∀ j, Cut 2 (F j) := by
  refine ⟨Bool × A.ι × A.ι, inferInstance, fun j ↦ range (A.inX j.1 j.2.1 j.2.2),
    fun j ↦ (A.isClosedEmbedding_inX _ _ _).isClosed_range, ?_, fun j ↦ ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, c, c', h⟩ := A.exists_inX x
    exact mem_iUnion.2 ⟨(s, c, c'), h⟩
  · change Cut 2 (range (A.inX j.1 j.2.1 j.2.2))
    rw [← image_univ]
    exact cut_image (A.isClosedEmbedding_inX _ _ _) (A.cut_part _ _ _)

end Stack

end TopologyByExample.OpenProblems.Resolved
