/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DuplicateSelections
public import TopologyByExample.Spaces.CountableLadderTree
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PSpaceCovers
public import TopologyByExample.Theorems.PSpaceGroupable
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Spaces.LadderTreeCopies
import TopologyByExample.Theorems.DuplicateCovering
import TopologyByExample.Theorems.SparseTwin022
import TopologyByExample.Theorems.TinyBundle015
import all TopologyByExample.Spaces.LadderTree
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Topology.MetricSpace.Polish

/-!
# The ladder tree with Bernstein exceptional sets

The countable ordinals are embedded in the Cantor space, and each finite sequence of countable
ordinals is assigned a Bernstein set disjoint from the image and from the other Bernstein sets. A
set of ordinals is small for a finite sequence if the closure of its image misses the Bernstein
set of that sequence. Small sets are countable, and they are the exceptional sets of the topology.
Each finite sequence also has an isolated leaf, and an uncountable set of further isolated points
accumulates at all finite sequences.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample

/-- In a T₁ sequential space whose compact sets are closed, compact sets are sequentially
compact. -/
theorem isSeqCompact_of_isCompact_of_sequential {X : Type*} [TopologicalSpace X] [T1Space X]
    [SequentialSpace X] {K : Set X} (hK : IsCompact K) (hc : IsClosed K) : IsSeqCompact K := by
  intro u hu
  by_contra! h
  have hno (p : X) (φ : ℕ → ℕ) (hφ : StrictMono φ) : ¬Tendsto (u ∘ φ) atTop (𝓝 p) := fun ht ↦
    h p (hc.mem_of_tendsto ht (.of_forall fun _ ↦ hu _)) φ hφ ht
  have hconst (p : X) (hp : ∃ᶠ n in atTop, u n = p) : False := by
    obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop hp
    exact hno p φ hφ (tendsto_const_nhds.congr fun n ↦ (he n).symm)
  have hA (m : ℕ) : IsClosed (u '' Ici m) := by
    refine IsSeqClosed.isClosed fun v p hv hp ↦ ?_
    by_contra hpA
    choose n hn hnv using hv
    have hinf : Tendsto n atTop atTop := by
      suffices h : ∀ j, ∀ᶠ k in atTop, n k ≠ j by
        refine tendsto_atTop.mpr fun b ↦ ?_
        filter_upwards [(eventually_all_finite (finite_Iio b)).mpr fun j _ ↦ h j] with k hk
        exact not_lt.mp fun hb ↦ hk _ hb rfl
      intro j
      by_cases hj : j ∈ Ici m
      · have hne : p ∈ ({u j}ᶜ : Set X) := fun h ↦ hpA (h ▸ mem_image_of_mem u hj)
        filter_upwards [hp.eventually (isOpen_compl_singleton.mem_nhds hne)] with k hk hkj
        exact hk (by rw [← hnv k, hkj]; rfl)
      · exact .of_forall fun k hk ↦ hj (hk ▸ hn k)
    obtain ⟨ψ, hψ, hnψ⟩ := strictMono_subseq_of_tendsto_atTop hinf
    refine hno p (n ∘ ψ) hnψ ((hp.comp hψ.tendsto_atTop).congr fun k ↦ (hnv _).symm)
  obtain ⟨q, hq⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun m ↦ u '' Ici m) (directed_of_isDirected_le fun _ _ h ↦ image_mono (Ici_subset_Ici.mpr h))
    (fun m ↦ ⟨u m, m, self_mem_Ici, rfl⟩)
    (fun m ↦ hK.of_isClosed_subset (hA m) (image_subset_iff.mpr fun n _ ↦ hu n)) hA
  refine hconst q (frequently_atTop.mpr fun m ↦ ?_)
  obtain ⟨n, hn, he⟩ := mem_iInter.mp hq m
  exact ⟨n, hn, he⟩

namespace BernsteinLadderTree

open OrdinalCombinatorics CoverGames
open LadderTree (I)

/-- The Cantor space. -/
abbrev Cantor := ℕ → Bool

/-- The index type of the Bernstein recursion. -/
private abbrev Stage := BernsteinRecursion.Index

open Cardinal in
/-- The countable ordinals embed in the Cantor space with disjoint Bernstein sets, one for each
finite sequence of countable ordinals, outside the image. -/
theorem exists_pieces : ∃ (P : List I → Set Cantor) (r : I → Cantor), Function.Injective r ∧
    (∀ t a, r a ∉ P t) ∧ (∀ s t y, y ∈ P s → y ∈ P t → s = t) ∧
    ∀ t F, IsClosed F → ¬F.Countable → (F ∩ P t).Nonempty := by
  let 𝒞 := {F : Set Cantor // IsClosed F ∧ ¬F.Countable}
  have hpol : PolishSpace Cantor := {}
  have hcantor : #Cantor = continuum := by simp
  have hI : #I ≤ continuum := by
    simpa only [I, RudinDowker.cardinal_index, Nat.cast_zero, zero_add] using aleph_one_le_continuum
  have hinfI : Infinite I := aleph0_le_mk_iff.mp (by
    simpa only [I, RudinDowker.cardinal_index, Nat.cast_zero, zero_add] using aleph0_le_aleph 1)
  have h𝒞 : #𝒞 ≤ continuum := by
    have hs : #(Set (countableBasis Cantor)) ≤ continuum := by
      rw [mk_set, ← two_power_aleph0]
      exact power_le_power_left two_ne_zero (countable_countableBasis Cantor).le_aleph0
    refine (mk_le_of_injective (f := fun F : 𝒞 ↦
      {b : countableBasis Cantor | b.val ⊆ F.valᶜ}) fun F G h ↦ Subtype.ext ?_).trans hs
    have key (F : 𝒞) : F.valᶜ = ⋃₀ {b ∈ countableBasis Cantor | b ⊆ F.valᶜ} :=
      (isBasis_countableBasis Cantor).open_eq_sUnion' F.property.1.isOpen_compl
    refine compl_injective ((key F).trans (Eq.trans ?_ (key G).symm))
    congr 1
    ext b
    exact and_congr_right fun hb ↦ Set.ext_iff.mp h ⟨b, hb⟩
  have hne : Nonempty (𝒞 × (List I ⊕ I)) :=
    ⟨⟨univ, isClosed_univ, fun h ↦ by
      have := (mk_univ (α := Cantor)).symm.trans_le h.le_aleph0
      exact (aleph0_lt_continuum.trans_eq hcantor.symm).not_ge this⟩, Sum.inl []⟩
  have hle : #(𝒞 × (List I ⊕ I)) ≤ #Stage := by
    rw [BernsteinRecursion.cardinal_index, mk_prod, lift_id, lift_id]
    refine (mul_le_mul' h𝒞 ?_).trans (mul_eq_self aleph0_le_continuum).le
    rw [mk_sum, lift_id, lift_id, mk_list_eq_mk]
    exact (add_le_add hI hI).trans (add_eq_self aleph0_le_continuum).le
  obtain ⟨e⟩ := hle
  let g : Stage → 𝒞 × (List I ⊕ I) := Function.invFun e
  have hg (q) : g (e q) = q := Function.leftInverse_invFun e.injective q
  have hC (a : Stage) : #((g a).1.val) = continuum := by
    refine le_antisymm ((mk_set_le _).trans hcantor.le) ?_
    obtain ⟨f, hf, -, hinj⟩ := (g a).1.property.1.exists_nat_bool_injection_of_not_countable
      (g a).1.property.2
    refine hcantor.symm.le.trans (mk_le_of_injective (f := fun x ↦ ⟨f x, hf ⟨x, rfl⟩⟩) ?_)
    exact fun x y h ↦ hinj (congrArg Subtype.val h)
  let p (a : Stage) : Cantor := (BernsteinRecursion.pairs (fun a ↦ (g a).1.val) hC a).1
  have hp : Function.Injective p := BernsteinRecursion.first_injective _ hC
  have hpm (a) : p a ∈ (g a).1.val := (BernsteinRecursion.pairs_spec _ hC a).1
  let F₀ := (Classical.choice hne).1
  refine ⟨fun t ↦ {y | ∃ F, p (e (F, Sum.inl t)) = y}, fun a ↦ p (e (F₀, Sum.inr a)),
    fun a b h ↦ ?_, ?_, ?_, fun t F hF hF' ↦ ?_⟩
  · simpa using e.injective (hp h)
  · rintro t a ⟨F, h⟩
    simpa using e.injective (hp h)
  · rintro s t _ ⟨F, h⟩ ⟨G, rfl⟩
    have := e.injective (hp h)
    simp only [Prod.mk.injEq, Sum.inl.injEq] at this
    exact this.2
  · refine ⟨_, ?_, ⟨F, hF, hF'⟩, rfl⟩
    have := hpm (e (⟨F, hF, hF'⟩, Sum.inl t))
    rwa [hg] at this

/-- The Bernstein set of a finite sequence. -/
def piece : List I → Set Cantor := exists_pieces.choose

/-- The embedding of the countable ordinals in the Cantor space. -/
def code : I → Cantor := exists_pieces.choose_spec.choose

theorem code_injective : Function.Injective code := exists_pieces.choose_spec.choose_spec.1

theorem code_notMem (t : List I) (a : I) : code a ∉ piece t :=
  exists_pieces.choose_spec.choose_spec.2.1 t a

theorem piece_inj {s t : List I} {y : Cantor} (hs : y ∈ piece s) (ht : y ∈ piece t) : s = t :=
  exists_pieces.choose_spec.choose_spec.2.2.1 s t y hs ht

theorem piece_meets (t : List I) {F : Set Cantor} (hF : IsClosed F) (h : ¬F.Countable) :
    (F ∩ piece t).Nonempty :=
  exists_pieces.choose_spec.choose_spec.2.2.2 t F hF h

/-! ### Small sets of ordinals -/

/-- A set of ordinals whose image has no closure point in the Bernstein set of `t`. -/
def Small (t : List I) (S : Set I) : Prop := Disjoint (closure (code '' S)) (piece t)

theorem Small.mono {t : List I} {S T : Set I} (h : Small t T) (hS : S ⊆ T) : Small t S :=
  h.mono_left (closure_mono (image_mono hS))

theorem Small.union {t : List I} {S T : Set I} (hS : Small t S) (hT : Small t T) :
    Small t (S ∪ T) := by
  rw [Small, image_union, closure_union]
  exact hS.union_left hT

theorem small_of_finite (t : List I) {S : Set I} (hS : S.Finite) : Small t S := by
  rw [Small, (hS.image code).isClosed.closure_eq]
  rintro A hA hA' x hx
  obtain ⟨a, -, rfl⟩ := hA hx
  exact code_notMem t a (hA' hx)

theorem Small.countable {t : List I} {S : Set I} (h : Small t S) : S.Countable := by
  by_contra hS
  have : ¬(closure (code '' S)).Countable := fun hc ↦
    hS (countable_of_injective_of_countable_image code_injective.injOn (hc.mono subset_closure))
  obtain ⟨y, hy, hyt⟩ := piece_meets t isClosed_closure this
  exact disjoint_left.mp h hy hyt

/-- A sequence of ordinals whose codes converge into the Bernstein set of `t` leaves the sets
that are small for `t`. -/
theorem Small.eventually_notMem {t : List I} {S : Set I} (h : Small t S) {a : ℕ → I} {y : Cantor}
    (hy : y ∈ piece t) (ha : Tendsto (code ∘ a) atTop (𝓝 y)) : ∀ᶠ n in atTop, a n ∉ S := by
  filter_upwards [ha.eventually (isClosed_closure.isOpen_compl.mem_nhds
    fun hc ↦ disjoint_left.mp h hc hy)] with n hn hS
  exact hn (subset_closure (mem_image_of_mem code hS))

theorem exists_seq_of_not_small {t : List I} {S : Set I} (h : ¬Small t S) :
    ∃ a : ℕ → I, (∀ n, a n ∈ S) ∧ ∃ y ∈ piece t, Tendsto (code ∘ a) atTop (𝓝 y) := by
  obtain ⟨y, hy, hyt⟩ := not_disjoint_iff.mp h
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.mp hy
  choose a ha he using hu
  exact ⟨a, ha, y, hyt, hlim.congr fun n ↦ (he n).symm⟩

/-- The range of a sequence whose codes converge is small wherever the limit does not belong. -/
theorem small_range {t : List I} {a : ℕ → I} {y : Cantor}
    (ha : Tendsto (code ∘ a) atTop (𝓝 y)) (hy : y ∉ piece t) : Small t (range a) := by
  refine disjoint_left.mpr fun z hz hzt ↦ ?_
  have hcl := ha.isCompact_insert_range.isClosed
  have := closure_minimal (t := insert y (range (code ∘ a)))
    (by rw [← range_comp]; exact subset_insert _ _) hcl hz
  rcases this with rfl | ⟨n, rfl⟩
  · exact hy hzt
  · exact code_notMem _ _ hzt

theorem not_small_univ (t : List I) : ¬Small t univ := fun h ↦ by
  obtain ⟨b, hb⟩ := exists_bound_of_countable h.countable
  exact lt_irrefl b (hb (mem_univ b))

/-! ### The space -/

/-- The points of the ladder tree, a leaf for each finite sequence, and further points indexed
by the countable ordinals. -/
inductive Space
  /-- A point of the ladder tree. -/
  | base (x : LadderTree.Space)
  /-- The leaf at a finite sequence. -/
  | leaf (t : List I)
  /-- A point outside the tree. -/
  | shared (a : I)

open Space

/-- A finite sequence as a point. -/
abbrev nd (t : List I) : Space := base (.node t)

instance : Inhabited Space := ⟨nd []⟩

instance : Nontrivial Space := ⟨⟨nd [], leaf [], Space.noConfusion⟩⟩

/-- The point of the ladder tree under a point of the tree part. -/
def trunk : Space → Option LadderTree.Space
  | base x => some x
  | leaf t => some (.node t)
  | shared _ => none

/-- The points of the tree part extending a finite sequence. -/
def cone (t : List I) : Set Space := {p | ∃ x, trunk p = some x ∧ x ∈ LadderTree.cone t}

theorem base_mem_cone {x : LadderTree.Space} {t : List I} :
    base x ∈ cone t ↔ x ∈ LadderTree.cone t := by simp [cone, trunk]

theorem leaf_mem_cone {s t : List I} : leaf s ∈ cone t ↔ t <+: s := by
  simp [cone, trunk, LadderTree.mem_cone_node]

theorem nd_mem_cone {s t : List I} : nd s ∈ cone t ↔ t <+: s := by
  simp [base_mem_cone, LadderTree.mem_cone_node]

theorem shared_notMem_cone {a : I} {t : List I} : shared a ∉ cone t := by simp [cone, trunk]

theorem cone_mono {s t : List I} (h : t <+: s) : cone s ⊆ cone t :=
  fun _ ⟨x, hx, hs⟩ ↦ ⟨x, hx, LadderTree.cone_mono h hs⟩

theorem mem_cone_cases {t : List I} {p : Space} (h : p ∈ cone t) :
    p = nd t ∨ p = leaf t ∨ ∃ a, p ∈ cone (t ++ [a]) := by
  obtain ⟨x, hx, ht⟩ := h
  rcases LadderTree.mem_cone_cases ht with rfl | ⟨a, ha⟩
  · cases p with
    | base y => exact Or.inl (congrArg _ (Option.some.inj hx))
    | leaf s => exact Or.inr (Or.inl (congrArg _ (LadderTree.Space.node.inj (Option.some.inj hx))))
    | shared a => cases hx
  · exact Or.inr (Or.inr ⟨a, x, hx, ha⟩)

/-- The terms of a point of the tree part. -/
def entry (p : Space) (n : ℕ) : Option I := (trunk p).bind fun x ↦ LadderTree.entry x n

theorem entry_of_mem {t : List I} {p : Space} (h : p ∈ cone t) {i : ℕ} (hi : i < t.length) :
    entry p i = some t[i] := by
  obtain ⟨x, hx, ht⟩ := h
  simpa [entry, hx] using ht i hi

theorem mem_cone_append {t : List I} {a : I} {p : Space} :
    p ∈ cone (t ++ [a]) ↔ p ∈ cone t ∧ entry p t.length = some a := by
  constructor
  · intro h
    exact ⟨cone_mono (List.prefix_append _ _) h, by simpa using entry_of_mem h (i := t.length)⟩
  · rintro ⟨⟨x, hx, ht⟩, ha⟩
    exact ⟨x, hx, LadderTree.mem_cone_append.mpr ⟨ht, by simpa [entry, hx] using ha⟩⟩

theorem cone_child_inj {t : List I} {a b : I} {p : Space} (ha : p ∈ cone (t ++ [a]))
    (hb : p ∈ cone (t ++ [b])) : a = b :=
  Option.some.inj ((mem_cone_append.mp ha).2.symm.trans (mem_cone_append.mp hb).2)

theorem eq_of_mem_cone {s t : List I} {p : Space} (hs : p ∈ cone s) (ht : p ∈ cone t)
    (h : s.length = t.length) : s = t :=
  List.ext_getElem h fun _ hi hi' ↦
    Option.some.inj ((entry_of_mem hs hi).symm.trans (entry_of_mem ht hi'))

/-- The ordinals `a` such that a set does not contain the whole cone over `t ++ [a]`. -/
def missed (U : Set Space) (t : List I) : Set I := {a | ¬cone (t ++ [a]) ⊆ U}

/-- The indices of the points outside the tree that do not belong to a set. -/
def absent (U : Set Space) : Set I := {a | shared a ∉ U}

/-- A set is open if for each finite sequence in it the exceptional sets are small. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ t, nd t ∈ U → Small t (missed U t) ∧ Small t (absent U)
  isOpen_univ t _ := by
    have h1 : missed univ t = ∅ := eq_empty_of_forall_notMem fun a h ↦ h (subset_univ _)
    have h2 : absent univ = ∅ := eq_empty_of_forall_notMem fun a h ↦ h (mem_univ _)
    rw [h1, h2]
    exact ⟨small_of_finite t finite_empty, small_of_finite t finite_empty⟩
  isOpen_inter U V hU hV t ht := by
    refine ⟨((hU t ht.1).1.union (hV t ht.2).1).mono fun a ha ↦ ?_,
      ((hU t ht.1).2.union (hV t ht.2).2).mono fun a ha ↦ ?_⟩
    · by_contra h
      rw [mem_union, not_or] at h
      exact ha (subset_inter (not_not.mp h.1) (not_not.mp h.2))
    · by_contra h
      rw [mem_union, not_or] at h
      exact ha ⟨not_not.mp h.1, not_not.mp h.2⟩
  isOpen_sUnion 𝒰 h := by
    rintro t ⟨U, hU, ht⟩
    exact ⟨(h U hU t ht).1.mono fun a ha h' ↦ ha (h'.trans (subset_sUnion_of_mem hU)),
      (h U hU t ht).2.mono fun a ha h' ↦ ha ⟨U, hU, h'⟩⟩

theorem isOpen_iff {U : Set Space} : IsOpen U ↔
    ∀ t, nd t ∈ U → Small t (missed U t) ∧ Small t (absent U) := Iff.rfl

theorem isClosed_iff {A : Set Space} : IsClosed A ↔ ∀ t, nd t ∉ A →
    Small t {a | (cone (t ++ [a]) ∩ A).Nonempty} ∧ Small t {a | shared a ∈ A} := by
  rw [← isOpen_compl_iff, isOpen_iff]
  have h1 (t) : missed Aᶜ t = {a | (cone (t ++ [a]) ∩ A).Nonempty} := by
    ext a
    rw [missed, mem_ofPred_eq, mem_ofPred_eq, subset_compl_iff_disjoint_right,
      not_disjoint_iff_nonempty_inter]
  have h2 : absent Aᶜ = {a | shared a ∈ A} := by
    ext a
    simp [absent]
  simp_rw [h1, h2]
  rfl

/-- All points other than finite sequences are isolated. -/
theorem isOpen_singleton {p : Space} (hp : ∀ t, p ≠ nd t) : IsOpen ({p} : Set Space) :=
  fun t ht ↦ (hp t (mem_singleton_iff.mp ht).symm).elim

theorem isolated_or (p : Space) : IsOpen ({p} : Set Space) ∨ ∃ t, p = nd t := by
  by_cases h : ∃ t, p = nd t
  · exact Or.inr h
  · exact Or.inl (isOpen_singleton (not_exists.mp h))

instance : T1Space Space where
  t1 p := by
    refine isClosed_iff.mpr fun t _ ↦ ⟨small_of_finite t (Subsingleton.finite ?_),
      small_of_finite t (Subsingleton.finite ?_)⟩
    · rintro a ⟨_, ha, rfl⟩ b ⟨_, hb, h⟩
      rw [mem_singleton_iff.mp h] at hb
      exact cone_child_inj ha hb
    · rintro a rfl b h
      exact (shared.inj h).symm

/-- The union of a cone with the points outside the tree is open. -/
theorem isOpen_cone_union (t : List I) : IsOpen (cone t ∪ range shared) := by
  intro s hs
  have hs : t <+: s := by
    rcases hs with h | ⟨a, h⟩
    · exact nd_mem_cone.mp h
    · cases h
  refine ⟨(small_of_finite s finite_empty).mono fun a ha ↦ ha ?_,
    (small_of_finite s finite_empty).mono fun a ha ↦ ha (Or.inr ⟨a, rfl⟩)⟩
  exact (cone_mono (hs.trans (List.prefix_append _ _))).trans subset_union_left

theorem isClosed_cone (t : List I) : IsClosed (cone t) := by
  refine isClosed_iff.mpr fun s hs ↦ ⟨small_of_finite s (Subsingleton.finite ?_),
    (small_of_finite s finite_empty).mono fun a ha ↦ shared_notMem_cone ha⟩
  have key {a : I} {p : Space} (h : p ∈ cone (s ++ [a])) (ht : p ∈ cone t) :
      ∃ h : s.length < t.length, a = t[s.length] := by
    by_cases hl : s.length < t.length
    · exact ⟨hl, Option.some.inj ((mem_cone_append.mp h).2.symm.trans (entry_of_mem ht hl))⟩
    · refine (hs (nd_mem_cone.mpr (List.prefix_iff_getElem?.mpr fun _ hi ↦ ?_))).elim
      have hi' := hi.trans_le (not_lt.mp hl)
      rw [List.getElem?_eq_getElem hi']
      exact ((entry_of_mem (mem_cone_append.mp h).1 hi').symm.trans (entry_of_mem ht hi))
  rintro a ⟨p, hp, hpt⟩ b ⟨q, hq, hqt⟩
  obtain ⟨_, rfl⟩ := key hp hpt
  obtain ⟨_, rfl⟩ := key hq hqt
  rfl

/-! ### Convergent sequences -/

theorem tendsto_of_mem_cone {t : List I} {a : ℕ → I} {y : Cantor} (hy : y ∈ piece t)
    (ha : Tendsto (code ∘ a) atTop (𝓝 y)) {x : ℕ → Space} (hx : ∀ n, x n ∈ cone (t ++ [a n])) :
    Tendsto x atTop (𝓝 (nd t)) := by
  refine tendsto_nhds.mpr fun U hU ht ↦ ?_
  filter_upwards [(hU t ht).1.eventually_notMem hy ha] with n hn
  exact not_not.mp hn (hx n)

theorem tendsto_shared {t : List I} {a : ℕ → I} {y : Cantor} (hy : y ∈ piece t)
    (ha : Tendsto (code ∘ a) atTop (𝓝 y)) :
    Tendsto (fun n ↦ shared (a n)) atTop (𝓝 (nd t)) := by
  refine tendsto_nhds.mpr fun U hU ht ↦ ?_
  filter_upwards [(hU t ht).2.eventually_notMem hy ha] with n hn
  exact not_not.mp hn

instance : SequentialSpace Space where
  isClosed_of_seq A hA := by
    refine isClosed_iff.mpr fun t ht ↦ ⟨?_, ?_⟩ <;> by_contra h
    · obtain ⟨a, ha, y, hy, hlim⟩ := exists_seq_of_not_small h
      choose x hx hxA using ha
      exact ht (hA hxA (tendsto_of_mem_cone hy hlim hx))
    · obtain ⟨a, ha, y, hy, hlim⟩ := exists_seq_of_not_small h
      exact ht (hA ha (tendsto_shared hy hlim))

/-- A sequence converging to a finite sequence without taking it as a value has a subsequence of
one of two forms. -/
theorem exists_subseq {t : List I} {x : ℕ → Space} (hx : Tendsto x atTop (𝓝 (nd t)))
    (hne : ∀ᶠ n in atTop, x n ≠ nd t) : ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ a : ℕ → I, ∃ y ∈ piece t,
      Tendsto (code ∘ a) atTop (𝓝 y) ∧
      ((∀ n, x (φ n) ∈ cone (t ++ [a n])) ∨ ∀ n, x (φ n) = shared (a n)) := by
  have hev : ∀ᶠ n in atTop, (∃ a, x n ∈ cone (t ++ [a])) ∨ ∃ a, x n = shared a := by
    filter_upwards [hne, hx.eventually ((isOpen_cone_union t).mem_nhds
      (Or.inl (nd_mem_cone.mpr List.prefix_rfl))), hx.eventually
      (isOpen_compl_singleton (x := leaf t) |>.mem_nhds (Space.noConfusion))] with n h1 h2 h3
    rcases h2 with h2 | ⟨a, h2⟩
    · rcases mem_cone_cases h2 with h | h | h
      · exact (h1 h).elim
      · exact (h3 h).elim
      · exact Or.inl h
    · exact Or.inr ⟨a, h2.symm⟩
  rcases frequently_or_distrib.mp hev.frequently with h | h
  · obtain ⟨φ, hφ, ha⟩ := extraction_of_frequently_atTop h
    choose a ha using ha
    obtain ⟨y, ψ, hψ, hy⟩ := CompactSpace.tendsto_subseq (code ∘ a)
    refine ⟨φ ∘ ψ, hφ.comp hψ, a ∘ ψ, y, ?_, hy, Or.inl fun n ↦ ha _⟩
    by_contra hyt
    have hlim := hx.comp (hφ.comp hψ).tendsto_atTop
    have hfin (b : I) : ∀ᶠ n in atTop, a (ψ n) ≠ b := by
      filter_upwards [hlim.eventually ((isClosed_cone (t ++ [b])).isOpen_compl.mem_nhds fun h ↦ by
        simpa using (nd_mem_cone.mp h).length_le)] with n hn he
      exact hn (he ▸ ha (ψ n))
    have hcl : IsClosed (range (x ∘ φ ∘ ψ)) := by
      refine isClosed_iff.mpr fun u _ ↦ ⟨?_, (small_of_finite u finite_empty).mono ?_⟩
      · rcases lt_trichotomy u.length t.length with hl | hl | hl
        · refine small_of_finite u (Subsingleton.finite ?_)
          rintro b ⟨_, hb, n, rfl⟩ c ⟨_, hc, m, rfl⟩
          have h1 := (mem_cone_append.mp hb).2
          have h2 := (mem_cone_append.mp hc).2
          have h1' := entry_of_mem (mem_cone_append.mp (ha (ψ n))).1 hl
          have h2' := entry_of_mem (mem_cone_append.mp (ha (ψ m))).1 hl
          exact Option.some.inj (h1.symm.trans (h1'.trans (h2'.symm.trans h2)))
        · by_cases hu : u = t
          · subst hu
            refine (small_range hy hyt).mono ?_
            rintro b ⟨_, hb, n, rfl⟩
            exact ⟨n, cone_child_inj (ha (ψ n)) hb⟩
          · refine (small_of_finite u finite_empty).mono ?_
            rintro b ⟨_, hb, n, rfl⟩
            exact hu (eq_of_mem_cone (mem_cone_append.mp hb).1 (mem_cone_append.mp (ha (ψ n))).1 hl)
        · obtain ⟨N, hN⟩ := eventually_atTop.mp (hfin u[t.length])
          refine small_of_finite u (((finite_Iio N).image fun n ↦
            (entry (x (φ (ψ n))) u.length).getD u[t.length]).subset ?_)
          rintro b ⟨_, hb, n, rfl⟩
          have h1 := entry_of_mem (mem_cone_append.mp hb).1 hl
          have h2 := (mem_cone_append.mp hb).2
          refine ⟨n, not_le.mp fun hn ↦ hN n hn ?_, by
            change (entry ((x ∘ φ ∘ ψ) n) u.length).getD _ = b
            rw [h2]
            rfl⟩
          exact Option.some.inj ((mem_cone_append.mp (ha (ψ n))).2.symm.trans h1)
      · rintro b ⟨n, hn⟩
        have h := ha (ψ n)
        rw [show x (φ (ψ n)) = shared b from hn] at h
        exact shared_notMem_cone h
    obtain ⟨n, hn⟩ := hcl.mem_of_tendsto hlim (.of_forall mem_range_self)
    have := ha (ψ n)
    rw [show x (φ (ψ n)) = nd t from hn] at this
    simpa using (nd_mem_cone.mp this).length_le
  · obtain ⟨φ, hφ, ha⟩ := extraction_of_frequently_atTop h
    choose a ha using ha
    obtain ⟨y, ψ, hψ, hy⟩ := CompactSpace.tendsto_subseq (code ∘ a)
    refine ⟨φ ∘ ψ, hφ.comp hψ, a ∘ ψ, y, ?_, hy, Or.inr fun n ↦ ha _⟩
    by_contra hyt
    have hcl : IsClosed (range (x ∘ φ ∘ ψ) ∪ {p | ∃ s, y ∈ piece s ∧ p = nd s}) := by
      refine isClosed_iff.mpr fun u hu ↦ ⟨small_of_finite u (Subsingleton.finite ?_), ?_⟩
      · have key {b : I} (hb : (cone (u ++ [b]) ∩ (range (x ∘ φ ∘ ψ) ∪
            {p | ∃ s, y ∈ piece s ∧ p = nd s})).Nonempty) : ∃ s, y ∈ piece s ∧ nd s ∈
              cone (u ++ [b]) := by
          obtain ⟨_, hb, ⟨n, rfl⟩ | ⟨s, hs, rfl⟩⟩ := hb
          · rw [show (x ∘ φ ∘ ψ) n = _ from ha (ψ n)] at hb
            exact (shared_notMem_cone hb).elim
          · exact ⟨s, hs, hb⟩
        intro b hb c hc
        obtain ⟨s, hs, hsb⟩ := key hb
        obtain ⟨s', hs', hsc⟩ := key hc
        rw [piece_inj hs' hs] at hsc
        exact cone_child_inj hsb hsc
      · refine (small_range hy fun h ↦ hu (Or.inr ⟨u, h, rfl⟩)).mono ?_
        rintro b (⟨n, hn⟩ | ⟨s, -, h⟩)
        · exact ⟨n, shared.inj ((ha (ψ n)).symm.trans hn)⟩
        · cases h
    rcases hcl.mem_of_tendsto (hx.comp (hφ.comp hψ).tendsto_atTop)
      (.of_forall fun n ↦ Or.inl (mem_range_self n)) with ⟨n, hn⟩ | ⟨s, hs, h⟩
    · have := (ha (ψ n)).symm.trans hn
      cases this
    · cases h
      exact hyt hs

theorem leaf_ne {t : List I} {a : I} : leaf t ∉ cone (t ++ [a]) := fun h ↦ by
  simpa using (leaf_mem_cone.mp h).length_le

theorem nd_notMem_child {t : List I} {a : I} : nd t ∉ cone (t ++ [a]) := fun h ↦ by
  simpa using (nd_mem_cone.mp h).length_le

/-- A sequence cannot converge to two finite sequences. -/
private theorem length_not_lt {s t : List I} {x : ℕ → Space} (hs : Tendsto x atTop (𝓝 (nd s)))
    (ht : Tendsto x atTop (𝓝 (nd t))) (hne : s ≠ t) : ¬s.length < t.length := fun hl ↦ by
  have hns : ∀ᶠ n in atTop, x n ≠ nd s := ht.eventually (isOpen_compl_singleton.mem_nhds
    fun h ↦ hne (LadderTree.Space.node.inj (base.inj h)).symm)
  have hnt : ∀ᶠ n in atTop, x n ≠ nd t := hs.eventually (isOpen_compl_singleton.mem_nhds
    fun h ↦ hne (LadderTree.Space.node.inj (base.inj h)))
  obtain ⟨φ, hφ, a, y, hy, ha, h⟩ := exists_subseq hs hns
  have ht' := ht.comp hφ.tendsto_atTop
  obtain ⟨ψ, hψ, b, z, hz, hb, h'⟩ := exists_subseq ht' (hφ.tendsto_atTop.eventually hnt)
  rcases h with h | h
  · have hc : ∀ᶠ n in atTop, x (φ n) ∈ (cone (s ++ [t[s.length]]))ᶜ :=
      (hs.comp hφ.tendsto_atTop).eventually
        ((isClosed_cone _).isOpen_compl.mem_nhds nd_notMem_child)
    obtain ⟨n, hn⟩ := (hψ.tendsto_atTop.eventually hc).exists
    rcases h' with h' | h'
    · refine hn (mem_cone_append.mpr ⟨(mem_cone_append.mp (h (ψ n))).1, ?_⟩)
      exact entry_of_mem (mem_cone_append.mp (h' n)).1 hl
    · have := h (ψ n)
      rw [show x (φ (ψ n)) = _ from h' n] at this
      exact shared_notMem_cone this
  · rcases h' with h' | h'
    · have := h' 0
      rw [show (x ∘ φ) (ψ 0) = _ from h (ψ 0)] at this
      exact shared_notMem_cone this
    · have hab : a ∘ ψ = b := funext fun n ↦ shared.inj ((h (ψ n)).symm.trans (h' n))
      have : y = z := tendsto_nhds_unique (ha.comp hψ.tendsto_atTop) (by
        rw [Function.comp_assoc, hab]; exact hb)
      exact hne (piece_inj hy (this ▸ hz))

instance : UniqueSequentialLimitsSpace Space where
  eq_of_tendsto := by
    have iso {x : ℕ → Space} {p q : Space} (hp : IsOpen ({p} : Set Space))
        (hx : Tendsto x atTop (𝓝 p)) (hy : Tendsto x atTop (𝓝 q)) : p = q := by
      by_contra h
      obtain ⟨n, h1, h2⟩ := ((hx.eventually (hp.mem_nhds rfl)).and
        (hy.eventually (isOpen_compl_singleton.mem_nhds (Ne.symm h)))).exists
      exact h2 h1
    intro x p q hp hq
    rcases isolated_or p with h | ⟨s, rfl⟩
    · exact iso h hp hq
    rcases isolated_or q with h | ⟨t, rfl⟩
    · exact (iso h hq hp).symm
    by_contra h
    have hne : s ≠ t := fun h' ↦ h (h' ▸ rfl)
    rcases lt_trichotomy s.length t.length with hl | hl | hl
    · exact length_not_lt hp hq hne hl
    · have hev (u v : List I) (huv : u.length = v.length) (hu : Tendsto x atTop (𝓝 (nd u)))
          (hv : Tendsto x atTop (𝓝 (nd v))) (hne : u ≠ v) : ∀ᶠ n in atTop, x n ∉ cone u :=
        hv.eventually ((isClosed_cone u).isOpen_compl.mem_nhds
          fun h ↦ hne ((nd_mem_cone.mp h).eq_of_length huv))
      have hns : ∀ᶠ n in atTop, x n ≠ nd s := hq.eventually (isOpen_compl_singleton.mem_nhds
        fun h ↦ hne (LadderTree.Space.node.inj (base.inj h)).symm)
      have hnt : ∀ᶠ n in atTop, x n ≠ nd t := hp.eventually (isOpen_compl_singleton.mem_nhds
        fun h ↦ hne (LadderTree.Space.node.inj (base.inj h)))
      obtain ⟨φ, hφ, a, y, hy, ha, h⟩ := exists_subseq hp hns
      obtain ⟨ψ, hψ, b, z, hz, hb, h'⟩ := exists_subseq (hq.comp hφ.tendsto_atTop)
        (hφ.tendsto_atTop.eventually hnt)
      rcases h with h | h
      · obtain ⟨n, hn⟩ := (hφ.tendsto_atTop.eventually (hev s t hl hp hq hne)).exists
        exact hn (mem_cone_append.mp (h n)).1
      · rcases h' with h' | h'
        · have := h' 0
          rw [show (x ∘ φ) (ψ 0) = _ from h (ψ 0)] at this
          exact shared_notMem_cone this
        · have hab : a ∘ ψ = b := funext fun n ↦ shared.inj ((h (ψ n)).symm.trans (h' n))
          have : y = z := tendsto_nhds_unique (ha.comp hψ.tendsto_atTop) (by
            rw [Function.comp_assoc, hab]; exact hb)
          exact hne (piece_inj hy (this ▸ hz))
    · exact length_not_lt hq hp hne.symm hl

instance : KCSpace Space := kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace

theorem isSeqCompact {K : Set Space} (hK : IsCompact K) : IsSeqCompact K :=
  isSeqCompact_of_isCompact_of_sequential hK (KCSpace.isClosed_of_isCompact K hK)

/-! ### Separation and the strong Choquet game -/

/-- Every open set containing a finite sequence contains all but countably many of the points
outside the tree. -/
theorem countable_absent {U : Set Space} (hU : IsOpen U) {t : List I} (ht : nd t ∈ U) :
    (absent U).Countable := (hU t ht).2.countable

theorem not_t2Space : ¬T2Space Space := fun _ ↦ by
  obtain ⟨a⟩ : Nonempty I := inferInstance
  obtain ⟨U, V, hU, hV, h1, h2, hd⟩ := t2_separation (show nd [] ≠ nd [a] from fun h ↦ by cases h)
  obtain ⟨b, hb⟩ := exists_bound_of_countable
    ((countable_absent hU h1).union (countable_absent hV h2))
  have h : b ∉ absent U ∪ absent V := fun h ↦ lt_irrefl b (hb h)
  rw [mem_union, not_or] at h
  exact disjoint_left.mp hd (not_not.mp h.1) (not_not.mp h.2)

instance : StronglyChoquetSpace Space where
  out := by
    classical
    refine ⟨fun _ _ p ↦ if IsOpen ({p.1} : Set Space) then {p.1} else p.2, fun n t p hp ↦ ?_,
      fun p hp hr ↦ ?_⟩
    · dsimp only
      split_ifs with h
      · exact ⟨h.mem_nhds rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hp)⟩
      · exact ⟨hp, Subset.rfl⟩
    dsimp only at hr
    have hsub (n) : (p (n + 1)).2 ⊆ (p n).2 := by
      refine (hr n).trans ?_
      split_ifs
      · exact singleton_subset_iff.mpr (mem_of_mem_nhds (hp n))
      · exact Subset.rfl
    have hanti : Antitone fun n ↦ (p n).2 := antitone_nat_of_succ_le hsub
    by_cases h : ∃ n, IsOpen ({(p n).1} : Set Space)
    · obtain ⟨n, hn⟩ := h
      refine ⟨(p n).1, fun m ↦ ?_⟩
      have h1 : (p n).1 ∈ (p (max (n + 1) m)).2 := by
        have h2 := (hanti (le_max_left (n + 1) m)).trans (hr n)
        rw [ite_eq_left_of_eq_true _ _ (eq_true hn)] at h2
        have h3 := mem_of_mem_nhds (hp (max (n + 1) m))
        rwa [mem_singleton_iff.mp (h2 h3)] at h3
      exact hanti (le_max_right _ _) h1
    · have hc (n) : {a | shared a ∉ (p n).2}.Countable := by
        obtain ⟨t, ht⟩ := (isolated_or (p n).1).resolve_left fun h' ↦ h ⟨n, h'⟩
        obtain ⟨U, hUp, hU, hx⟩ := mem_nhds_iff.mp (hp n)
        refine (countable_absent hU (ht ▸ hx)).mono fun a ha ↦ ?_
        exact fun hau : shared a ∈ U ↦ ha (hUp hau)
      obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_iUnion hc)
      exact ⟨shared b, fun n ↦ by_contra fun h' ↦ lt_irrefl b (hb (mem_iUnion.mpr ⟨n, h'⟩))⟩

/-- Each finite sequence is the limit of leaves over its one-term extensions. -/
theorem exists_leaves (t : List I) :
    ∃ a : ℕ → I, Tendsto (fun n ↦ leaf (t ++ [a n])) atTop (𝓝 (nd t)) := by
  obtain ⟨a, -, y, hy, ha⟩ := exists_seq_of_not_small (not_small_univ t)
  exact ⟨a, tendsto_of_mem_cone hy ha fun n ↦ leaf_mem_cone.mpr List.prefix_rfl⟩

instance : SemiregularSpace Space := by
  refine semiregularSpace_of_isolated {p | IsOpen ({p} : Set Space)} (fun _ h ↦ h)
    fun p U hU hp ↦ ?_
  rcases isolated_or p with h | ⟨t, rfl⟩
  · refine ⟨{p}, h, rfl, singleton_subset_iff.mpr hp, fun c hc ↦ ?_⟩
    rcases isolated_or c with hci | ⟨s, rfl⟩
    · exact subset_closure ⟨hci, fun h' ↦ hc (mem_singleton_iff.mp h' ▸ hp)⟩
    · obtain ⟨a, ha⟩ := exists_leaves s
      refine mem_closure_of_tendsto ha ?_
      filter_upwards [ha.eventually (isOpen_compl_singleton.mem_nhds
        fun h' ↦ hc (mem_singleton_iff.mp h' ▸ hp))] with n hn
      exact ⟨isOpen_singleton fun _ ↦ Space.noConfusion, hn⟩
  let M : Set Space := {nd t} ∪ (⋃ a ∈ (missed U t)ᶜ, cone (t ++ [a])) ∪ shared '' (absent U)ᶜ
  have hMU : M ⊆ U := by
    rintro _ ((rfl | h) | ⟨a, ha, rfl⟩)
    · exact hp
    · obtain ⟨a, ha, h⟩ := mem_iUnion₂.mp h
      exact not_not.mp ha h
    · exact not_not.mp ha
  refine ⟨M, fun s hs ↦ ⟨?_, ?_⟩, Or.inl (Or.inl rfl), hMU, fun c hc ↦ ?_⟩
  · rcases hs with (hs | hs) | ⟨a, -, hs⟩
    · obtain rfl := LadderTree.Space.node.inj (base.inj (mem_singleton_iff.mp hs))
      exact (hU s hp).1.mono fun a ha ↦ by_contra fun h ↦
        ha ((subset_biUnion_of_mem (u := fun a ↦ cone (s ++ [a])) h).trans
          (subset_union_right.trans subset_union_left))
    · obtain ⟨a, ha, hs⟩ := mem_iUnion₂.mp hs
      refine (small_of_finite s finite_empty).mono fun b hb ↦ hb ?_
      exact (cone_mono ((nd_mem_cone.mp hs).trans (List.prefix_append _ _))).trans
        ((subset_biUnion_of_mem (u := fun a ↦ cone (t ++ [a])) ha).trans
          (subset_union_right.trans subset_union_left))
    · cases hs
  · exact (hU s (hMU hs)).2.mono fun a ha ↦ by_contra fun h ↦ ha (Or.inr ⟨a, h, rfl⟩)
  · rcases isolated_or c with hci | ⟨s, rfl⟩
    · exact subset_closure ⟨hci, fun h' ↦ hc (hMU h')⟩
    obtain ⟨a, ha⟩ := exists_leaves s
    refine mem_closure_of_tendsto ha (.of_forall fun n ↦
      ⟨isOpen_singleton fun _ ↦ Space.noConfusion, ?_⟩)
    rintro ((h | h) | ⟨b, -, h⟩)
    · cases h
    · obtain ⟨b, hb, h⟩ := mem_iUnion₂.mp h
      rcases List.prefix_concat_iff.mp (leaf_mem_cone.mp h) with h | h
      · refine hc ?_
        rw [← (List.append_inj' h rfl).1]
        exact hp
      · exact hc (not_not.mp hb (nd_mem_cone.mpr h))
    · cases h

/-! ### Covering properties -/

private theorem mk_limitStage : Cardinal.mk LimitStage = Cardinal.mk I := by
  refine le_antisymm (Cardinal.mk_subtype_le _) (not_lt.mp fun h ↦ ?_)
  have hc : Countable LimitStage := by
    rw [← Cardinal.mk_le_aleph0_iff]
    refine Order.lt_succ_iff.mp ?_
    rw [Cardinal.succ_aleph0]
    refine h.trans_eq ?_
    simp only [I, RudinDowker.cardinal_index, Nat.cast_zero, zero_add]
  obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_range (Subtype.val : LimitStage → I))
  obtain ⟨d, hd, hbd⟩ := isClub_limitStages.isCofinal b
  exact (hb ⟨⟨d, hd⟩, rfl⟩ : d < b).not_ge hbd

/-- A numbering of the limit stages by the countable ordinals. -/
private def number : LimitStage ≃ I := (Cardinal.eq.mp mk_limitStage).some

/-- The map from the duplicate of the ladder tree with countable exceptional sets. -/
private def cover : AlexandroffDuplicate CountableLadderTree.Space → Space
  | (x, false) => base x
  | (.node t, true) => leaf t
  | (.branch d, true) => shared (number d)

private theorem cover_surjective : Function.Surjective cover := by
  rintro (x | t | a)
  · exact ⟨(x, false), rfl⟩
  · exact ⟨(.node t, true), rfl⟩
  · exact ⟨(.branch (number.symm a), true), congrArg shared (number.apply_symm_apply a)⟩

private theorem continuous_cover : Continuous cover := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
  induction p using AlexandroffDuplicate.induction with
  | outer x =>
    exact mem_of_superset ((AlexandroffDuplicate.isOpen_singleton_outer x).mem_nhds rfl)
      (singleton_subset_iff.mpr hp)
  | inner x =>
    rw [AlexandroffDuplicate.mem_nhds_inner_iff]
    cases x with
    | branch d =>
      refine ⟨_, (CountableLadderTree.isOpen_branch d).mem_nhds rfl, fun q hq hne ↦ ?_⟩
      induction q using AlexandroffDuplicate.induction with
      | inner y => rwa [show y = _ from hq]
      | outer y => exact (hne (congrArg _ hq)).elim
    | node t =>
      have ht : nd t ∈ U := hp
      obtain ⟨b, hb⟩ := exists_bound_of_countable
        (((hU t ht).2.countable.image number.symm).image Subtype.val)
      let W : Set CountableLadderTree.Space :=
        {.node t} ∪ ⋃ a ∈ {a | b ≤ a ∧ a ∉ missed U t}, CountableLadderTree.cone (t ++ [a])
      have hW : IsOpen W := by
        rintro s (hs | hs)
        · obtain rfl := LadderTree.Space.node.inj (mem_singleton_iff.mp hs)
          refine ⟨Iio b ∪ missed U s, (to_countable _).union (hU s ht).1.countable, fun a ha ↦ ?_⟩
          rw [mem_union, not_or] at ha
          exact (subset_biUnion_of_mem (u := fun a ↦ CountableLadderTree.cone (s ++ [a]))
            (show a ∈ {a | b ≤ a ∧ a ∉ missed U s} from ⟨not_lt.mp ha.1, ha.2⟩)).trans
              subset_union_right
        · obtain ⟨a, ha, hs⟩ := mem_iUnion₂.mp hs
          refine ⟨∅, countable_empty, fun c _ ↦ ?_⟩
          exact (LadderTree.cone_mono ((LadderTree.mem_cone_node.mp hs).trans
            (List.prefix_append _ _))).trans
              ((subset_biUnion_of_mem (u := fun a ↦ CountableLadderTree.cone (t ++ [a])) ha).trans
                subset_union_right)
      refine ⟨W, hW.mem_nhds (Or.inl rfl), fun q hq hne ↦ ?_⟩
      induction q using AlexandroffDuplicate.induction with
      | inner y =>
        rcases hq with hq | hq
        · rwa [show y = _ from hq]
        · obtain ⟨a, ha, hq⟩ := mem_iUnion₂.mp hq
          exact not_not.mp ha.2 (base_mem_cone.mpr hq)
      | outer y =>
        rcases hq with hq | hq
        · exact (hne (congrArg _ hq)).elim
        · obtain ⟨a, ha, hq⟩ := mem_iUnion₂.mp hq
          cases y with
          | node s => exact not_not.mp ha.2 (leaf_mem_cone.mpr (LadderTree.mem_cone_node.mp hq))
          | branch d =>
            refine not_not.mp fun h ↦ ?_
            have hd : d.val < b := hb ⟨d, ⟨number d, h, number.symm_apply_apply d⟩, rfl⟩
            have he := (LadderTree.mem_cone_append.mp hq).2
            have : LadderTree.rung d t.length = a := Option.some.inj he
            exact (LadderTree.rung_lt d t.length).not_ge (this ▸ hd.le.trans ha.1)

instance : LindelofSpace Space where
  isLindelof_univ := by
    have : LindelofSpace (AlexandroffDuplicate CountableLadderTree.Space) :=
      AlexandroffDuplicate.lindelofSpace_iff.mpr inferInstance
    rw [← cover_surjective.range_eq]
    exact isLindelof_range continuous_cover

theorem omegaChooseGroupable : SelectionPrinciples.OmegaChooseGroupable Space :=
  SelectionPrinciples.OmegaChooseGroupable.image continuous_cover cover_surjective
    (AlexandroffDuplicate.omegaChooseGroupable_lift PSpace.omegaChooseGroupable)

theorem omegaRothberger : Wins .omega .one .sequence Space := by
  choose g hg using cover_surjective
  refine Wins.simulate (AlexandroffDuplicate.wins_omega_lift
    (PSpace.omegaRothberger (X := CountableLadderTree.Space))) (fun s ↦ g '' s)
    (fun s hs ↦ Set.Finite.image g hs) fun U hU ↦
    ⟨(fun u ↦ cover ⁻¹' u) '' U, ⟨hU.1.image _, ?_, ?_, fun s hs ↦ ?_⟩, fun v ↦ g ⁻¹' v, ?_, ?_⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (hU.2.1 u hu).preimage continuous_cover
  · rintro hk ⟨u, hu, he⟩
    refine hU.2.2.1 hk ?_
    rwa [← cover_surjective.preimage_injective (he.trans preimage_univ.symm)]
  · obtain ⟨u, hu, hs⟩ := hU.2.2.2 (cover '' s) (Set.Finite.image cover hs)
    exact ⟨_, mem_image_of_mem _ hu, image_subset_iff.mp hs⟩
  · rintro _ ⟨u, hu, rfl⟩
    change (cover ∘ g) ⁻¹' u ∈ U
    rwa [show cover ∘ g = id from funext hg]
  · exact fun s _ v _ h ↦ image_subset_iff.mp h

/-- The second player has no winning strategy in the Menger game. -/
theorem not_strategicMenger : ¬Wins .point .fin .history Space := by
  refine fun h ↦ LadderTree.not_strategicMenger (h.simulate (fun s ↦ base '' s) ?_ fun U hU ↦ ?_)
  · rintro _ ⟨x, rfl⟩
    exact ⟨base x, image_singleton⟩
  let e (u : Set LadderTree.Space) : Set Space := {p | ∀ x, p = base x → x ∈ u}
  have he (u) : base ⁻¹' e u = u := by
    ext x
    exact ⟨fun h ↦ h x rfl, fun h y hy ↦ base.inj hy ▸ h⟩
  refine ⟨e '' U, ⟨hU.1.image _, ?_, fun h ↦ (h rfl).elim, ?_⟩, fun v ↦ base ⁻¹' v, ?_,
    fun s _ v _ h ↦ image_subset_iff.mp h⟩
  · rintro _ ⟨u, hu, rfl⟩ t ht
    obtain ⟨S, hS, hs⟩ := (LadderTree.isOpen_iff.mp (hU.2.1 u hu)).1 t (ht _ rfl)
    refine ⟨small_of_finite t (hS.subset fun a ha ↦ by_contra fun h ↦ ha ?_),
      (small_of_finite t finite_empty).mono fun a ha ↦ ha fun x h ↦ by cases h⟩
    rintro _ hp x rfl
    exact hs a h (base_mem_cone.mp hp)
  · rintro _ ⟨p, rfl⟩
    cases p with
    | base x =>
      obtain ⟨u, hu, hx⟩ := hU.2.2.2 {x} ⟨x, rfl⟩
      exact ⟨_, mem_image_of_mem e hu, singleton_subset_iff.mpr fun y hy ↦
        base.inj hy ▸ hx rfl⟩
    | leaf t =>
      obtain ⟨u, hu⟩ := hU.1
      exact ⟨_, mem_image_of_mem e hu, singleton_subset_iff.mpr fun y hy ↦ by cases hy⟩
    | shared a =>
      obtain ⟨u, hu⟩ := hU.1
      exact ⟨_, mem_image_of_mem e hu, singleton_subset_iff.mpr fun y hy ↦ by cases hy⟩
  · rintro _ ⟨u, hu, rfl⟩
    change base ⁻¹' e u ∈ U
    rwa [he]

/-- A leaf is an isolated point. -/
theorem hasIsolatedPoint : HasIsolatedPoint Space :=
  ⟨leaf [], isOpen_singleton fun _ ↦ Space.noConfusion⟩

end BernsteinLadderTree

end TopologyByExample
