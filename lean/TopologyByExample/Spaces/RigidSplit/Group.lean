/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.MetricSpace.Polish
import TopologyByExample.Spaces.BernsteinGroupCoincidence
import TopologyByExample.Theorems.SparseTwin022
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.SetTheory.Cardinal.Finsupp
import Mathlib.Topology.MetricSpace.Perfect

/-!
# A rigid subgroup of the Cantor group

Let `X` be the group of sequences of integers modulo two. A set `Γ ⊆ X × X` is wide if no set
`A ⊆ X` with fewer than `𝔠` points has the property that every `(x, y) ∈ Γ` satisfies `x ∈ A`,
`y ∈ A` or `x + y ∈ A`. By a recursion of length `𝔠` we construct a subgroup `G` of `X` with the
following property: every closed wide set contains a point `(x, y)` with `x ∈ G` and `y ∉ G`, and
`x` can be chosen outside a given countable set.

Consequently a function that maps `G` to `G` and is continuous outside a countable set is, outside
a countable set, made up of countably many pieces on each of which it is a constant or a
translation. The group also meets every uncountable `G_δ`-set in uncountably many points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
The theorem that collects the statements at the end was added by Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

noncomputable section

open Set Function Filter Topology TopologicalSpace Cardinal
open TopologyByExample.BernsteinRecursion

namespace TopologyByExample.RigidGroup

/-- The group of sequences of integers modulo two. -/
public abbrev Seq : Type := ℕ → ZMod 2

public instance : SecondCountableTopology Seq := inferInstance

public instance : PolishSpace Seq :=
  { (inferInstance : SecondCountableTopology Seq),
    (inferInstance : IsCompletelyMetrizableSpace Seq) with }

public theorem add_self (x : Seq) : x + x = 0 := by
  funext n
  exact CharTwo.add_self_eq_zero (x n)

public theorem add_add_cancel (x y : Seq) : x + (x + y) = y := by
  rw [← add_assoc, add_self, zero_add]

/-- A set of pairs that is not covered by few vertical, horizontal and diagonal lines. -/
def Wide (Γ : Set (Seq × Seq)) : Prop :=
  ∀ A : Set Seq, #A < 𝔠 → ∃ p ∈ Γ, p.1 ∉ A ∧ p.2 ∉ A ∧ p.1 + p.2 ∉ A

theorem mk_seq : #Seq = 𝔠 := by
  simp [Seq]

theorem wide_prod {C : Set Seq} (hC : #C = 𝔠) : Wide (C ×ˢ Set.univ) := by
  intro A hA
  obtain ⟨x, hx, hxA⟩ := exists_outside hC hA
  have h1 : #((x + ·) '' A : Set Seq) < 𝔠 := mk_image_le.trans_lt hA
  obtain ⟨y, -, hy⟩ := exists_outside (C := (univ : Set Seq)) (mk_univ.trans mk_seq)
    ((mk_union_le A ((x + ·) '' A)).trans_lt (add_lt_of_lt aleph0_le_continuum hA h1))
  refine ⟨(x, y), ⟨hx, mem_univ _⟩, hxA, fun h ↦ hy (.inl h), fun h ↦ hy (.inr ⟨_, h, ?_⟩)⟩
  exact add_add_cancel x y

theorem small_span {B : Set Seq} (hb : #B < 𝔠) : #(Submodule.span (ZMod 2) B) < 𝔠 := by
  have hn : #(insert 0 B : Set Seq) < 𝔠 := mk_insert_le.trans_lt
    (add_one_lt_of_lt aleph0_le_continuum hb)
  have : Nonempty (insert 0 B : Set Seq) := ⟨0, mem_insert _ _⟩
  let f := Finsupp.linearCombination (ZMod 2) (Subtype.val : (insert 0 B : Set Seq) → Seq)
  have he : (Submodule.span (ZMod 2) (insert 0 B) : Set Seq) = range f := by
    ext x
    exact Finsupp.mem_span_iff_linearCombination (ZMod 2) _ x
  rw [← Submodule.span_insert_zero]
  change #(Submodule.span (ZMod 2) (insert 0 B) : Set Seq) < 𝔠
  rw [he]
  refine mk_range_le.trans_lt ?_
  rcases finite_or_infinite (insert 0 B : Set Seq) with h | h
  · have : Finite ((insert 0 B : Set Seq) →₀ ZMod 2) :=
      Finite.of_equiv _ Finsupp.equivFunOnFinite.symm
    exact (mk_lt_aleph0).trans aleph0_lt_continuum
  · rw [mk_finsupp_of_infinite]
    exact max_lt hn ((mk_le_aleph0_iff.mpr inferInstance).trans_lt aleph0_lt_continuum)

/-- Recursion along a well-founded relation for conditions that only depend on earlier values. -/
theorem exists_rec {α β : Type*} [Preorder α] [WellFoundedLT α] [Nonempty β]
    (R : α → (α → β) → β → Prop)
    (hR : ∀ a f g y, (∀ b < a, f b = g b) → R a f y → R a g y)
    (h : ∀ a f, ∃ y, R a f y) : ∃ f : α → β, ∀ a, R a f (f a) := by
  classical
  choose s hs using h
  let ext (a : α) (ih : ∀ b < a, β) (b : α) : β :=
    if h : b < a then ih b h else Classical.arbitrary β
  let f : α → β := wellFounded_lt.fix fun a ih ↦ s a (ext a ih)
  have hf (a : α) : f a = s a (ext a fun b _ ↦ f b) := wellFounded_lt.fix_eq _ a
  refine ⟨f, fun a ↦ ?_⟩
  rw [hf]
  refine hR a _ _ _ (fun b hb ↦ ?_) (hs a _)
  simp [ext, hb]

/-- The span of the points that were chosen before a stage. -/
def before (i : Index) (f : Index → Seq × Seq) : Submodule (ZMod 2) Seq :=
  Submodule.span (ZMod 2) ((fun j ↦ (f j).1) '' Iio i ∪ (fun j ↦ (f j).2) '' Iio i)

theorem small_before (i : Index) (f : Index → Seq × Seq) : #(before i f) < 𝔠 :=
  small_span ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
    (mk_image_le.trans_lt (cardinal_initial i)) (mk_image_le.trans_lt (cardinal_initial i))))

theorem before_congr {i : Index} {f g : Index → Seq × Seq} (h : ∀ j < i, f j = g j) :
    before i f = before i g := by
  have h1 : (fun j ↦ (f j).1) '' Iio i = (fun j ↦ (g j).1) '' Iio i :=
    image_congr fun j hj ↦ congrArg Prod.fst (h j hj)
  have h2 : (fun j ↦ (f j).2) '' Iio i = (fun j ↦ (g j).2) '' Iio i :=
    image_congr fun j hj ↦ congrArg Prod.snd (h j hj)
  rw [before, before, h1, h2]

/-- For any wide sets `Γ i` and countable sets `N i` that are indexed by an ordinal of size `𝔠`,
some subgroup contains the first but not the second coordinate of a point of each set. -/
theorem exists_group (Γ : Index → Set (Seq × Seq)) (hΓ : ∀ i, Wide (Γ i)) (N : Index → Set Seq)
    (hN : ∀ i, (N i).Countable) :
    ∃ G : AddSubgroup Seq, ∀ i, ∃ p ∈ Γ i, p.1 ∈ G ∧ p.1 ∉ N i ∧ p.2 ∉ G := by
  classical
  obtain ⟨f, hf⟩ := exists_rec
    (fun (i : Index) (f : Index → Seq × Seq) (p : Seq × Seq) ↦ p ∈ Γ i ∧ p.1 ∉ N i ∧
      p.1 ∉ before i f ∧ p.2 ∉ before i f ∧ p.1 + p.2 ∉ before i f)
    (fun i f g p h hp ↦ by rwa [← before_congr h]) fun i f ↦ by
      obtain ⟨p, hp, h1, h2, h3⟩ := hΓ i (N i ∪ before i f) ((mk_union_le _ _).trans_lt
        (add_lt_of_lt aleph0_le_continuum ((hN i).le_aleph0.trans_lt aleph0_lt_continuum)
          (small_before i f)))
      exact ⟨p, hp, fun h ↦ h1 (.inl h), fun h ↦ h1 (.inr h), fun h ↦ h2 (.inr h),
        fun h ↦ h3 (.inr h)⟩
  let G := Submodule.span (ZMod 2) (range fun i ↦ (f i).1)
  refine ⟨G.toAddSubgroup, fun i ↦ ⟨f i, (hf i).1, ?_, (hf i).2.1, fun h ↦ ?_⟩⟩
  · exact Submodule.subset_span ⟨i, rfl⟩
  have hx {j m : Index} (h : j < m) : (f j).1 ∈ before m f :=
    Submodule.subset_span (.inl ⟨j, h, rfl⟩)
  have hy {j m : Index} (h : j < m) : (f j).2 ∈ before m f :=
    Submodule.subset_span (.inr ⟨j, h, rfl⟩)
  obtain ⟨c, hc⟩ := (Finsupp.mem_span_range_iff_exists_finsupp).1
    (show (f i).2 ∈ Submodule.span (ZMod 2) (range fun i ↦ (f i).1) from h)
  rcases c.support.eq_empty_or_nonempty with h0 | h0
  · rw [Finsupp.support_eq_empty.1 h0, Finsupp.sum_zero_index] at hc
    exact (hf i).2.2.2.1 (hc ▸ zero_mem _)
  let m := c.support.max' h0
  have hm : m ∈ c.support := c.support.max'_mem h0
  have h1 : c m = 1 := by
    have : ∀ u : ZMod 2, u ≠ 0 → u = 1 := by decide
    exact this _ (Finsupp.mem_support_iff.1 hm)
  let r := ∑ j ∈ c.support.erase m, c j • (f j).1
  have hr : (f m).1 + r = (f i).2 := by
    rw [← hc, Finsupp.sum, ← Finset.add_sum_erase _ _ hm, h1, one_smul]
  have hrm : r ∈ before m f := by
    refine sum_mem fun j hj ↦ Submodule.smul_mem _ _ (hx ?_)
    have := Finset.mem_erase.1 hj
    exact lt_of_le_of_ne (c.support.le_max' j this.2) this.1
  rcases lt_trichotomy m i with h2 | h2 | h2
  · refine (hf i).2.2.2.1 ?_
    rw [← hr]
    refine add_mem (hx h2) (sum_mem fun j hj ↦ Submodule.smul_mem _ _ (hx ?_))
    exact (c.support.le_max' j (Finset.mem_erase.1 hj).2).trans_lt h2
  · refine (hf i).2.2.2.2 ?_
    rw [← hr, ← h2, add_add_cancel]
    exact hrm
  · refine (hf m).2.2.1 ?_
    have : (f m).1 = (f i).2 + r := by
      rw [← hr, add_assoc, add_self, add_zero]
    rw [this]
    exact add_mem (hy h2) hrm

theorem exists_dense_range {Γ : Set (Seq × Seq)} (h : IsClosed Γ) (hn : Γ.Nonempty) :
    ∃ d : ℕ → Seq × Seq, closure (range d) = Γ := by
  have := hn.to_subtype
  obtain ⟨d, hd⟩ := exists_dense_seq Γ
  refine ⟨fun n ↦ d n, subset_antisymm (closure_minimal ?_ h) fun x hx ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (d n).property
  · have h1 := hd ⟨x, hx⟩
    rw [closure_subtype, ← range_comp] at h1
    exact h1

/-- There is a subgroup that contains the first but not the second coordinate of some point of
each closed wide set. The first coordinate can be chosen outside a given countable set. -/
theorem exists_rigid : ∃ G : AddSubgroup Seq, ∀ Γ : Set (Seq × Seq), IsClosed Γ → Wide Γ →
    ∀ N : Set Seq, N.Countable → ∃ p ∈ Γ, p.1 ∈ G ∧ p.1 ∉ N ∧ p.2 ∉ G := by
  classical
  have hc : #((ℕ → Seq × Seq) × (ℕ → Seq)) = 𝔠 := by
    simp
  obtain ⟨φ⟩ := Cardinal.eq.1 (cardinal_index.trans hc.symm)
  have hu : Wide Set.univ := by
    rw [← univ_prod_univ]
    exact wide_prod (mk_univ.trans mk_seq)
  obtain ⟨G, hG⟩ := exists_group
    (fun i ↦ if Wide (closure (range (φ i).1)) then closure (range (φ i).1) else univ)
    (fun i ↦ by split_ifs with h; exacts [h, hu]) (fun i ↦ range (φ i).2)
    fun i ↦ countable_range _
  refine ⟨G, fun Γ hΓ hw N hN ↦ ?_⟩
  have hne : Γ.Nonempty := by
    obtain ⟨p, hp, -⟩ := hw ∅ (by simp [continuum_pos])
    exact ⟨p, hp⟩
  obtain ⟨d, hd⟩ := exists_dense_range hΓ hne
  obtain ⟨e, he⟩ : ∃ e : ℕ → Seq, N ⊆ range e := by
    obtain ⟨e, he⟩ := (hN.insert 0).exists_eq_range (insert_nonempty _ _)
    exact ⟨e, he ▸ subset_insert _ _⟩
  obtain ⟨p, hp, h1, h2, h3⟩ := hG (φ.symm (d, e))
  simp only [Equiv.apply_symm_apply, hd, ite_eq_left hw] at hp h2
  exact ⟨p, hp, h1, fun h ↦ h2 (he h), h3⟩

/-- The rigid subgroup of the group of sequences. -/
public def G : AddSubgroup Seq := exists_rigid.choose

theorem rigid {Γ : Set (Seq × Seq)} (hΓ : IsClosed Γ) (hw : Wide Γ) {N : Set Seq}
    (hN : N.Countable) : ∃ p ∈ Γ, p.1 ∈ G ∧ p.1 ∉ N ∧ p.2 ∉ G :=
  exists_rigid.choose_spec Γ hΓ hw N hN

/-- The rigid subgroup meets every uncountable `G_δ`-set outside any countable set. -/
public theorem exists_mem {S : Set Seq} (hS : IsGδ S) (hc : ¬S.Countable) {N : Set Seq}
    (hN : N.Countable) : ∃ x ∈ S, x ∈ G ∧ x ∉ N := by
  have : PolishSpace S := hS.polishSpace
  obtain ⟨f, -, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (α := S) (C := univ) fun h ↦ hc (countable_coe_iff.1 (countable_univ_iff.1 h))
  let C := range fun b ↦ (f b : Seq)
  have hC : IsClosed C := (isCompact_range (continuous_subtypeVal.comp hf)).isClosed
  have hm : #C = 𝔠 := by
    rw [mk_range_eq (fun b ↦ (f b : Seq)) (Subtype.val_injective.comp hi)]
    simp
  obtain ⟨p, ⟨⟨b, hb⟩, -⟩, h1, h2, -⟩ := rigid (hC.prod isClosed_univ) (wide_prod hm) hN
  exact ⟨p.1, hb ▸ (f b).property, h1, h2⟩

public theorem isClopen_eq {X : Type*} [TopologicalSpace X] {f : X → ZMod 2} (hf : Continuous f)
    (c : ZMod 2) : IsClopen {x | f x = c} := by
  have h := (isClopen_discrete ({c} : Set (ZMod 2))).preimage hf
  have he : f ⁻¹' {c} = {x | f x = c} := by
    ext x
    simp
  rwa [he] at h

/-- The rigid subgroup is dense, and remains so after the removal of a countable set. -/
public theorem exists_mem_cylinder (c : Seq) (k : ℕ) {N : Set Seq} (hN : N.Countable) :
    ∃ x ∈ G, x ∉ N ∧ ∀ i < k, x i = c i := by
  have hS : IsOpen {x : Seq | ∀ i < k, x i = c i} := by
    have : {x : Seq | ∀ i < k, x i = c i} = ⋂ i ∈ Iio k, {x : Seq | x i = c i} := by
      ext x
      simp
    rw [this]
    exact (finite_Iio k).isOpen_biInter fun i _ ↦
      (isClopen_eq (continuous_apply i) (c i)).isOpen
  suffices h : ¬{x : Seq | ∀ i < k, x i = c i}.Countable by
    obtain ⟨x, hx, hG, hxN⟩ := exists_mem hS.isGδ h hN
    exact ⟨x, hG, hxN, hx⟩
  intro h
  have h1 : Injective fun (x : Seq) (i : ℕ) ↦ if i < k then c i else x (i - k) := by
    intro x y h
    funext i
    simpa using congrFun h (i + k)
  have h2 : (univ : Set Seq).Countable := by
    refine (h.preimage_of_injOn h1.injOn).mono fun x _ ↦ ?_
    rw [mem_preimage]
    exact fun i hi ↦ ite_eq_left hi
  have h3 := h2.le_aleph0
  rw [mk_univ, mk_seq] at h3
  exact h3.not_gt aleph0_lt_continuum

theorem mem_of_closure {N : Set Seq} {g : Seq → Seq} (hg : ContinuousOn g Nᶜ) {p : Seq × Seq}
    (hp : p ∈ closure ((fun t ↦ (t, g t)) '' Nᶜ)) (h : p.1 ∉ N) : p.2 = g p.1 := by
  let l := 𝓝[(fun t ↦ (t, g t)) '' Nᶜ] p
  have : l.NeBot := mem_closure_iff_nhdsWithin_neBot.1 hp
  have h1 : Tendsto Prod.fst l (𝓝[Nᶜ] p.1) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · exact (continuous_fst.tendsto p).mono_left nhdsWithin_le_nhds
    · refine eventually_mem_nhdsWithin.mono ?_
      rintro _ ⟨t, ht, rfl⟩
      exact ht
  have h2 : Tendsto Prod.snd l (𝓝 p.2) :=
    (continuous_snd.tendsto p).mono_left nhdsWithin_le_nhds
  refine tendsto_nhds_unique h2 (((hg p.1 h).tendsto.comp h1).congr' ?_)
  refine eventually_mem_nhdsWithin.mono ?_
  rintro _ ⟨t, ht, rfl⟩
  rfl

/-- A function that is continuous outside a countable set and maps the rigid subgroup to itself is
covered by countably many constants and translations. -/
public theorem exists_cover {N : Set Seq} (hN : N.Countable) {g : Seq → Seq}
    (hg : ContinuousOn g Nᶜ) (hG : ∀ t ∈ G, t ∉ N → g t ∈ G) :
    ∃ A : Set Seq, A.Countable ∧ ∀ t ∉ N, t ∈ A ∨ g t ∈ A ∨ t + g t ∈ A := by
  let Y := {t : Seq // t ∉ N}
  let Good (U : Set Y) : Prop :=
    ∃ A : Set Seq, A.Countable ∧ ∀ t ∈ U, (t : Seq) ∈ A ∨ g t ∈ A ∨ (t : Seq) + g t ∈ A
  suffices h : Good univ by
    obtain ⟨A, hA, h⟩ := h
    exact ⟨A, hA, fun t ht ↦ h ⟨t, ht⟩ (mem_univ _)⟩
  let W : Set Y := ⋃₀ {U | IsOpen U ∧ Good U}
  have : SecondCountableTopology Y :=
    IsEmbedding.subtypeVal.secondCountableTopology
  have hW : Good W := by
    obtain ⟨T, hT, hTs, hTe⟩ := isOpen_sUnion_countable {U : Set Y | IsOpen U ∧ Good U}
      fun U hU ↦ hU.1
    choose! A hA hAc using fun U (hU : U ∈ T) ↦ (hTs hU).2
    refine ⟨⋃ U ∈ T, A U, hT.biUnion hA, fun t ht ↦ ?_⟩
    obtain ⟨U, hU, htU⟩ := (show t ∈ ⋃₀ T from hTe ▸ ht)
    have h1 {z : Seq} (hz : z ∈ A U) : z ∈ ⋃ U ∈ T, A U := mem_biUnion hU hz
    exact (hAc U hU t htU).imp h1 (Or.imp h1 h1)
  have hWo : IsOpen W := isOpen_sUnion fun U hU ↦ hU.1
  rcases (Wᶜ).eq_empty_or_nonempty with h0 | h0
  · rwa [compl_empty_iff.1 h0] at hW
  exfalso
  have hgc : Continuous fun t : Y ↦ g t := continuousOn_iff_continuous_domRestrict.1 hg
  have : PolishSpace Y := (hN.isGδ_compl).polishSpace
  have : PolishSpace (Wᶜ : Set Y) := hWo.isClosed_compl.polishSpace
  have := h0.to_subtype
  let f (i : Fin 3) (t : (Wᶜ : Set Y)) : Seq := ![(t : Seq), g t, (t : Seq) + g t] i
  have hf (i : Fin 3) : Continuous (f i) := by
    have h1 : Continuous fun t : (Wᶜ : Set Y) ↦ ((t : Y) : Seq) :=
      continuous_subtypeVal.comp continuous_subtypeVal
    have h2 : Continuous fun t : (Wᶜ : Set Y) ↦ g ((t : Y) : Seq) :=
      hgc.comp continuous_subtypeVal
    fin_cases i
    exacts [h1, h2, h1.add h2]
  have hv (i : Fin 3) (x : (Wᶜ : Set Y)) : ¬∀ᶠ z in 𝓝 x, f i z = f i x := by
    intro h
    obtain ⟨U, hU, hUs⟩ := (mem_nhds_subtype _ _ _).1 h
    obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.1 hU
    obtain ⟨A, hA, hAc⟩ := hW
    refine x.property (mem_sUnion.2 ⟨V, ⟨hV, insert (f i x) A, hA.insert _, fun t ht ↦ ?_⟩, hxV⟩)
    by_cases htW : t ∈ W
    · have h1 {z : Seq} (hz : z ∈ A) : z ∈ insert (f i x) A := mem_insert_of_mem _ hz
      exact (hAc t htW).imp h1 (Or.imp h1 h1)
    · have h1 : f i ⟨t, htW⟩ = f i x := hUs (hVU ht)
      have h2 : f i ⟨t, htW⟩ ∈ insert (f i x) A := h1 ▸ mem_insert _ _
      fin_cases i
      exacts [.inl h2, .inr (.inl h2), .inr (.inr h2)]
  have hw : Wide (closure ((fun t ↦ (t, g t)) '' Nᶜ)) := by
    intro A hA
    obtain ⟨x, hx⟩ := BernsteinGroup.avoid_tests f hf hv hA
    exact ⟨_, subset_closure ⟨x, x.val.property, rfl⟩, hx 0, hx 1, hx 2⟩
  obtain ⟨p, hp, h1, h2, h3⟩ := rigid isClosed_closure hw hN
  exact h3 (mem_of_closure hg hp h2 ▸ hG _ h1 h2)

/-- The subgroup contains a point of every uncountable `G_δ`-set outside every countable set. If a
function is continuous outside a countable set and maps the members of the subgroup to members of
the subgroup, then it is made up of countably many pieces on each of which it is a constant or a
translation. -/
public theorem rigid_subgroup {N : Set Seq} (hN : N.Countable) :
    (∀ S : Set Seq, IsGδ S → ¬S.Countable → ∃ x ∈ S, x ∈ G ∧ x ∉ N) ∧
    ∀ g : Seq → Seq, ContinuousOn g Nᶜ → (∀ t ∈ G, t ∉ N → g t ∈ G) →
      ∃ A : Set Seq, A.Countable ∧ ∀ t ∉ N, t ∈ A ∨ g t ∈ A ∨ t + g t ∈ A :=
  ⟨fun _ hS hc ↦ exists_mem hS hc hN, fun _ hg hG ↦ exists_cover hN hg hG⟩

end TopologyByExample.RigidGroup
