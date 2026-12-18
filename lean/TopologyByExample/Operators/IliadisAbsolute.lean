/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Sets.OpenCover
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.SparseTwin074
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle033
public import TopologyByExample.Theorems.TinyBundle045

/-!
# Iliadis absolute (Gleason cover) of a regular Hausdorff space

For a regular Hausdorff space `Y`, the Iliadis absolute `E(Y)` is the space of convergent
ultrafilters on the complete Boolean algebra `RO(Y)` of regular open subsets of `Y`, realised as a
closed subspace of `Y × StoneRO Y`.

The coordinate projection `proj : E(Y) → Y` is a perfect irreducible continuous surjection, while
`toStone : E(Y) → StoneRO Y` is a dense topological embedding into the compact extremally
disconnected Stone space of `RO(Y)`. Consequently:
* `E(Y)` is Hausdorff, regular, and extremally disconnected;
* `E(Y)` is `σ`-compact whenever `Y` is `σ`-compact, and non-compact whenever `Y` is non-compact;
* `E(Y)` is meagre whenever `Y` is a countable union of closed nowhere dense sets;
* `E(Y)` satisfies the countable chain condition if and only if `Y` does;
* `E(Y)` is non-separable whenever `Y` is non-separable;
* `#E(Y) ≤ 2^𝔠` whenever `Y` is ccc of weight at most `𝔠`, and `#Y ≤ #E(Y)` always;
* `E(Y)` contains a copy of `βℕ` whenever `Y` contains an infinite compact subset.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function
open Cardinal hiding univ

namespace TopologyByExample.IliadisAbsolute

universe u

/-- Regular open subsets of a topological space `Y`. -/
abbrev RO (Y : Type u) [TopologicalSpace Y] : Type u :=
  {U : Set Y // IsRegularOpen U}

section RO

variable {Y : Type u} [TopologicalSpace Y]

/-- Regularisation `int(cl(s))` of any subset is regular open. -/
theorem isRegularOpen_interior_closure (s : Set Y) : IsRegularOpen (interior (closure s)) := by
  change interior (closure (interior (closure s))) = interior (closure s)
  apply subset_antisymm
  · exact interior_mono (closure_minimal interior_subset isClosed_closure)
  · exact interior_maximal subset_closure isOpen_interior

/-- The complement of the closure of a regular open set is regular open. -/
theorem isRegularOpen_compl_closure (a : RO Y) : IsRegularOpen (closure a.val)ᶜ := by
  change interior (closure (closure a.val)ᶜ) = (closure a.val)ᶜ
  rw [closure_compl, interior_compl, a.property]

/-- Bottom element `∅` of `RO Y`. -/
def roBot : RO Y := ⟨∅, isRegularOpen_empty⟩

/-- Top element `univ` of `RO Y`. -/
def roTop : RO Y := ⟨univ, isRegularOpen_univ⟩

/-- Regularisation `int(cl(s))` as an element of `RO Y`. -/
def regOpen (s : Set Y) : RO Y := ⟨interior (closure s), isRegularOpen_interior_closure s⟩

/-- Meet `a ∩ b` in `RO Y`. -/
def roInf (a b : RO Y) : RO Y := ⟨a.val ∩ b.val, a.property.inter b.property⟩

/-- Complement `(closure a)ᶜ` in `RO Y`. -/
def roCompl (a : RO Y) : RO Y := ⟨(closure a.val)ᶜ, isRegularOpen_compl_closure a⟩

/-- Supremum `int(cl(⋃ a ∈ S, a))` in `RO Y`. -/
def roSup (S : Set (RO Y)) : RO Y := regOpen (⋃ a ∈ S, a.val)

theorem roCompl_compl (a : RO Y) : roCompl (roCompl a) = a := by
  apply Subtype.ext
  change (closure (closure a.val)ᶜ)ᶜ = a.val
  rw [closure_compl, compl_compl, a.property]

theorem roInf_eq_bot_iff {a b : RO Y} : roInf a b = roBot ↔ Disjoint a.val b.val := by
  constructor
  · intro h
    rw [disjoint_iff_inter_eq_empty]
    exact congrArg Subtype.val h
  · intro h
    apply Subtype.ext
    exact disjoint_iff_inter_eq_empty.1 h

/-- For any regular open set `a`, `a ∪ (closure a)ᶜ` is dense and open. -/
theorem dense_union_roCompl (a : RO Y) : Dense (a.val ∪ (roCompl a).val) := by
  intro y
  rw [mem_closure_iff]
  intro o ho hyo
  by_cases h : (o ∩ a.val).Nonempty
  · obtain ⟨z, hzo, hza⟩ := h
    exact ⟨z, hzo, Or.inl hza⟩
  · refine ⟨y, hyo, Or.inr ?_⟩
    intro hycl
    exact h (mem_closure_iff.1 hycl o ho hyo)

end RO

/-- The Stone space of `RO Y`, realised as Boolean homomorphisms `RO Y → Bool`. -/
abbrev StoneRO (Y : Type u) [TopologicalSpace Y] : Type u :=
  {u : RO Y → Bool //
    u roBot = false ∧
    u roTop = true ∧
    (∀ a b : RO Y, u (roInf a b) = (u a && u b)) ∧
    (∀ a : RO Y, u (roCompl a) = !(u a))}

section StoneRO

variable {Y : Type u} [TopologicalSpace Y]

theorem isClosed_stoneRO_set :
    IsClosed {u : RO Y → Bool |
      u roBot = false ∧
      u roTop = true ∧
      (∀ a b : RO Y, u (roInf a b) = (u a && u b)) ∧
      (∀ a : RO Y, u (roCompl a) = !(u a))} := by
  have h1 : IsClosed {u : RO Y → Bool | u roBot = false} :=
    isClosed_eq (continuous_apply roBot) continuous_const
  have h2 : IsClosed {u : RO Y → Bool | u roTop = true} :=
    isClosed_eq (continuous_apply roTop) continuous_const
  have h3 : IsClosed {u : RO Y → Bool | ∀ a b : RO Y, u (roInf a b) = (u a && u b)} := by
    have : {u : RO Y → Bool | ∀ a b : RO Y, u (roInf a b) = (u a && u b)} =
        ⋂ a : RO Y, ⋂ b : RO Y, {u : RO Y → Bool | u (roInf a b) = (u a && u b)} := by
      ext u; simp only [Subtype.forall, mem_ofPred_eq, mem_iInter]
    rw [this]
    exact isClosed_iInter fun a ↦ isClosed_iInter fun b ↦
      isClosed_eq (continuous_apply (roInf a b))
        (by
          have hc : Continuous (fun u : RO Y → Bool ↦ (u a, u b)) :=
            (continuous_apply a).prodMk (continuous_apply b)
          exact (continuous_of_discreteTopology (f := fun p : Bool × Bool ↦ p.1 && p.2)).comp hc)
  have h4 : IsClosed {u : RO Y → Bool | ∀ a : RO Y, u (roCompl a) = !(u a)} := by
    have : {u : RO Y → Bool | ∀ a : RO Y, u (roCompl a) = !(u a)} =
        ⋂ a : RO Y, {u : RO Y → Bool | u (roCompl a) = !(u a)} := by
      ext u; simp only [Subtype.forall, mem_ofPred_eq, mem_iInter]
    rw [this]
    exact isClosed_iInter fun a ↦
      isClosed_eq (continuous_apply (roCompl a))
        (by
          have hc : Continuous (fun u : RO Y → Bool ↦ u a) := continuous_apply a
          exact (continuous_of_discreteTopology (f := fun b : Bool ↦ !b)).comp hc)
  have heq : {u : RO Y → Bool |
      u roBot = false ∧ u roTop = true ∧
      (∀ a b : RO Y, u (roInf a b) = (u a && u b)) ∧
      (∀ a : RO Y, u (roCompl a) = !(u a))} =
      {u | u roBot = false} ∩ ({u | u roTop = true} ∩
        ({u | ∀ a b : RO Y, u (roInf a b) = (u a && u b)} ∩
          {u | ∀ a : RO Y, u (roCompl a) = !(u a)})) := by
    ext u; simp only [Subtype.forall, mem_ofPred_eq, mem_inter_iff]
  rw [heq]
  exact h1.inter (h2.inter (h3.inter h4))

instance instCompactSpaceStoneRO : CompactSpace (StoneRO Y) :=
  isCompact_iff_compactSpace.1 isClosed_stoneRO_set.isCompact

/-- Basic clopen set `{u ∈ StoneRO Y | u a = true}`. -/
def clopen (a : RO Y) : Set (StoneRO Y) :=
  {u : StoneRO Y | u.val a = true}

theorem isClopen_clopen (a : RO Y) : IsClopen (clopen a) := by
  have hcont : Continuous (fun u : StoneRO Y ↦ u.val a) :=
    (continuous_apply a).comp continuous_subtypeVal
  exact ⟨(isClosed_discrete {true}).preimage hcont, (isOpen_discrete {true}).preimage hcont⟩

theorem clopen_bot : clopen (roBot : RO Y) = ∅ := by
  ext u; simp only [clopen, mem_ofPred_eq, u.property.1, Bool.false_eq_true, mem_empty_iff_false]

theorem clopen_top : clopen (roTop : RO Y) = univ := by
  ext u; simp only [clopen, mem_ofPred_eq, u.property.2.1, mem_univ]

theorem clopen_inter (a b : RO Y) : clopen (roInf a b) = clopen a ∩ clopen b := by
  ext u; simp only [clopen, mem_ofPred_eq, u.property.2.2.1, Bool.and_eq_true, mem_inter_iff]

theorem clopen_compl (a : RO Y) : clopen (roCompl a) = (clopen a)ᶜ := by
  ext u; simp only [clopen, mem_ofPred_eq, u.property.2.2.2, Bool.not_eq_eq_eq_not, Bool.not_true,
      mem_compl_iff, Bool.not_eq_true]

theorem clopen_mono {a b : RO Y} (h : a.val ⊆ b.val) : clopen a ⊆ clopen b := by
  intro u hua
  have heq : roInf a b = a := Subtype.ext (inter_eq_left.2 h)
  have h1 := u.property.2.2.1 a b
  rw [heq, hua] at h1
  change u.val b = true
  simpa only [Bool.true_and] using h1.symm

/-- The basic clopen sets `{clopen a | a : RO Y}` form a topological basis of `StoneRO Y`. -/
theorem isTopologicalBasis_clopen : IsTopologicalBasis (range (clopen (Y := Y))) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨a, rfl⟩; exact (isClopen_clopen a).isOpen
  · intro u U hu hU
    rw [isOpen_induced_iff] at hU
    obtain ⟨V, hVo, rfl⟩ := hU
    rw [isOpen_pi_iff] at hVo
    obtain ⟨I, W, hW, hIW⟩ := hVo u.val hu
    let lit : RO Y → RO Y := fun a ↦ if u.val a = true then a else roCompl a
    have hlit : ∀ a : RO Y, u ∈ clopen (lit a) := by
      intro a
      by_cases ha : u.val a = true
      · simp only [clopen, ha, ↓reduceIte, mem_ofPred_eq, lit]
      · simp only [clopen, ha, Bool.false_eq_true, ↓reduceIte, mem_ofPred_eq, u.property.2.2.2,
          Bool.not_false, lit]
    have hbig_ex : ∀ J : Finset (RO Y), ∃ big : RO Y, clopen big = ⋂ a ∈ J, clopen (lit a) := by
      intro J
      induction J using Finset.induction_on with
      | empty => exact ⟨roTop, by simp [clopen_top]⟩
      | insert a s _ ih =>
        obtain ⟨b, hb⟩ := ih
        refine ⟨roInf (lit a) b, ?_⟩
        simp only [clopen_inter, hb, Finset.mem_insert, iInter_iInter_eq_or_left]
    obtain ⟨big, hbig⟩ := hbig_ex I
    refine ⟨clopen big, ⟨big, rfl⟩, ?_, ?_⟩
    · rw [hbig]; exact mem_iInter₂.2 fun a _ ↦ hlit a
    · intro v hv
      rw [hbig] at hv
      apply hIW
      intro a ha
      have hva := mem_iInter₂.1 hv a ha
      have heq : v.val a = u.val a := by
        by_cases hua : u.val a = true
        · have hv : v.val a = true := by simpa [lit, clopen, hua] using hva
          rw [hv, hua]
        · have huaf : u.val a = false := Bool.eq_false_iff.2 hua
          have hv : v.val a = false := by
            simpa [lit, clopen, hua, v.property.2.2.2] using hva
          rw [hv, huaf]
      rw [heq]
      exact (hW a ha).2

/-- Existence of a convergent ultrafilter on `RO Y` containing `a` whenever `y ∈ closure a`. -/
theorem exists_convergent_mem {y : Y} {a : RO Y} (hy : y ∈ closure a.val) :
    ∃ u : StoneRO Y, (∀ b : RO Y, y ∈ b.val → u.val b = true) ∧ u.val a = true := by
  classical
  let S : Set (Set Y) :=
    {V | IsOpen V ∧ y ∈ V} ∪ {a.val} ∪ {W | IsOpen W ∧ Dense W}
  let H : Filter Y := Filter.generate S
  have hH_neBot : H.NeBot := by
    rw [Filter.generate_neBot_iff]
    intro T hTsub hTfin
    have hVW : ∀ t : Finset (Set Y), (↑t : Set (Set Y)) ⊆ S →
        ∃ V W : Set Y, IsOpen V ∧ y ∈ V ∧ IsOpen W ∧ Dense W ∧
          V ∩ a.val ∩ W ⊆ ⋂ s ∈ t, s := by
      intro t
      induction t using Finset.induction_on with
      | empty =>
        intro _
        exact ⟨univ, univ, isOpen_univ, trivial, isOpen_univ, dense_univ, by simp⟩
      | insert s t hst ih =>
        intro hsub
        have hs : s ∈ S := hsub (by simp)
        have ht : (↑t : Set (Set Y)) ⊆ S := (Finset.coe_subset.2 (Finset.subset_insert s t)).trans
          hsub
        obtain ⟨V, W, hVo, hyV, hWo, hWd, hsubt⟩ := ih ht
        rcases hs with (⟨hso, hys⟩ | rfl) | ⟨hso, hsd⟩
        · refine ⟨V ∩ s, W, hVo.inter hso, ⟨hyV, hys⟩, hWo, hWd, ?_⟩
          intro z ⟨⟨⟨hzV, hzs⟩, hza⟩, hzW⟩
          simp only [Finset.mem_insert, mem_iInter, forall_eq_or_imp]
          exact ⟨hzs, mem_iInter₂.1 (hsubt ⟨⟨hzV, hza⟩, hzW⟩)⟩
        · refine ⟨V, W, hVo, hyV, hWo, hWd, ?_⟩
          intro z ⟨⟨hzV, hza⟩, hzW⟩
          simp only [Finset.mem_insert, mem_iInter, forall_eq_or_imp]
          exact ⟨hza, mem_iInter₂.1 (hsubt ⟨⟨hzV, hza⟩, hzW⟩)⟩
        · refine ⟨V, W ∩ s, hVo, hyV, hWo.inter hso, hWd.inter_of_isOpen_left hsd hWo, ?_⟩
          intro z ⟨⟨hzV, hza⟩, ⟨hzW, hzs⟩⟩
          simp only [Finset.mem_insert, mem_iInter, forall_eq_or_imp]
          exact ⟨hzs, mem_iInter₂.1 (hsubt ⟨⟨hzV, hza⟩, hzW⟩)⟩
    obtain ⟨V, W, hVo, hyV, _, hWd, hsub⟩ := hVW hTfin.toFinset (by simpa using hTsub)
    have hVa_ne : (V ∩ a.val).Nonempty := mem_closure_iff.1 hy V hVo hyV
    have hVa_open : IsOpen (V ∩ a.val) := hVo.inter a.property.isOpen
    obtain ⟨z, ⟨hzV, hza⟩, hzW⟩ := hWd.inter_open_nonempty (V ∩ a.val) hVa_open hVa_ne
    refine ⟨z, ?_⟩
    have hzI := hsub ⟨⟨hzV, hza⟩, hzW⟩
    intro s hs
    exact mem_iInter₂.1 hzI s (hTfin.mem_toFinset.2 hs)
  let F : Ultrafilter Y := Ultrafilter.of H
  have hFH : (F : Filter Y) ≤ H := Ultrafilter.of_le H
  let f : RO Y → Bool := fun b ↦ decide (b.val ∈ F)
  have hf_bot : f roBot = false := by
    simp only [f, roBot, decide_eq_false_iff_not]
    exact Filter.empty_notMem (F : Filter Y)
  have hf_top : f roTop = true := by
    simp only [f, roTop, decide_eq_true_eq]
    exact Filter.univ_mem
  have hf_inf : ∀ b c : RO Y, f (roInf b c) = (f b && f c) := by
    intro b c
    have hinter : b.val ∩ c.val ∈ F ↔ b.val ∈ F ∧ c.val ∈ F :=
      Filter.inter_mem_iff (f := (F : Filter Y))
    by_cases hb : b.val ∈ F <;> by_cases hc : c.val ∈ F <;>
      simp [f, roInf, hinter, hb, hc]
  have hf_compl : ∀ b : RO Y, f (roCompl b) = !(f b) := by
    intro b
    have hdense_mem : b.val ∪ (roCompl b).val ∈ F :=
      hFH (Filter.mem_generate_of_mem (Or.inr ⟨b.property.isOpen.union (roCompl b).property.isOpen,
        dense_union_roCompl b⟩))
    have hdisj : Disjoint b.val (roCompl b).val :=
      disjoint_compl_right.mono_left subset_closure
    by_cases hb : b.val ∈ F
    · have hnot : (roCompl b).val ∉ F := by
        intro hcb
        have hempty : (∅ : Set Y) ∈ (F : Filter Y) :=
          disjoint_iff_inter_eq_empty.1 hdisj ▸ Filter.inter_mem hb hcb
        exact Filter.empty_notMem (F : Filter Y) hempty
      simp only [hnot, decide_false, hb, decide_true, Bool.not_true, f]
    · have hcb : (roCompl b).val ∈ F :=
        (Ultrafilter.union_mem_iff.1 hdense_mem).resolve_left hb
      simp only [hcb, decide_true, hb, decide_false, Bool.not_false, f]
  refine ⟨⟨f, hf_bot, hf_top, hf_inf, hf_compl⟩, ?_, ?_⟩
  · intro b hyb
    simp only [f, decide_eq_true_eq]
    exact hFH (Filter.mem_generate_of_mem (Or.inl (Or.inl ⟨b.property.isOpen, hyb⟩)))
  · simp only [f, decide_eq_true_eq]
    exact hFH (Filter.mem_generate_of_mem (Or.inl (Or.inr rfl)))

end StoneRO

/-- The Iliadis absolute (Gleason cover) `E(Y)` of a space `Y`: convergent ultrafilters on
`RO(Y)`, realised as a closed subspace of `Y × StoneRO Y`. -/
abbrev Space (Y : Type u) [TopologicalSpace Y] : Type u :=
  {p : Y × StoneRO Y // ∀ a : RO Y, p.1 ∈ a.val → p.2.val a = true}

section Space

variable {Y : Type u} [TopologicalSpace Y]

/-- The canonical projection `E(Y) → Y`. -/
def proj (p : Space Y) : Y := p.val.1

/-- The canonical map `E(Y) → StoneRO Y`. -/
def toStone (p : Space Y) : StoneRO Y := p.val.2

theorem continuous_proj : Continuous (proj (Y := Y)) :=
  continuous_fst.comp continuous_subtypeVal

theorem continuous_toStone : Continuous (toStone (Y := Y)) :=
  continuous_snd.comp continuous_subtypeVal

theorem proj_surjective : Surjective (proj (Y := Y)) := by
  intro y
  obtain ⟨u, hu, _⟩ := exists_convergent_mem (y := y) (a := roTop) (by simp [roTop])
  exact ⟨⟨(y, u), hu⟩, rfl⟩

instance instNonempty [Nonempty Y] : Nonempty (Space Y) :=
  let ⟨y⟩ := ‹Nonempty Y›
  let ⟨p, _⟩ := proj_surjective y
  ⟨p⟩

theorem mem_closure_of_clopen {p : Space Y} {a : RO Y} (h : p.val.2.val a = true) :
    p.val.1 ∈ closure a.val := by
  by_contra hnot
  have h1 := p.property (roCompl a) hnot
  rw [p.val.2.property.2.2.2 a, h] at h1
  simp only [Bool.not_true, Bool.false_eq_true] at h1

/-- `Space Y` is a closed subspace of `Y × StoneRO Y`. -/
theorem isClosed_space_set :
    IsClosed {p : Y × StoneRO Y | ∀ a : RO Y, p.1 ∈ a.val → p.2.val a = true} := by
  have heq : {p : Y × StoneRO Y | ∀ a : RO Y, p.1 ∈ a.val → p.2.val a = true} =
      ⋂ a : RO Y, (a.valᶜ ×ˢ (univ : Set (StoneRO Y))) ∪
        ((univ : Set Y) ×ˢ clopen a) := by
    ext ⟨y, u⟩
    simp only [mem_ofPred_eq, mem_iInter, mem_union, mem_prod, mem_compl_iff, mem_univ,
      and_true, true_and, clopen]
    exact forall_congr' fun a ↦ imp_iff_not_or
  rw [heq]
  exact isClosed_iInter fun a ↦
    (a.property.isOpen.isClosed_compl.prod isClosed_univ).union
      (isClosed_univ.prod (isClopen_clopen a).isClosed)

theorem isClosedMap_proj : IsClosedMap (proj (Y := Y)) := by
  intro F hF
  have hF' : IsClosed ((Subtype.val : Space Y → Y × StoneRO Y) '' F) :=
    isClosed_space_set.isClosedEmbedding_subtypeVal.isClosedMap F hF
  have himg : proj '' F = Prod.fst '' ((Subtype.val : Space Y → Y × StoneRO Y) '' F) := by
    ext y
    simp only [mem_image, proj]
    constructor
    · rintro ⟨p, hp, rfl⟩; exact ⟨p.val, ⟨p, hp, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨p, hp, rfl⟩, rfl⟩; exact ⟨p, hp, rfl⟩
  rw [himg]
  exact isClosedMap_fst_of_compactSpace _ hF'

/-- Preimages of compact sets under `proj` are compact (`proj` is a proper / perfect map). -/
theorem isCompact_preimage_proj {K : Set Y} (hK : IsCompact K) :
    IsCompact (proj ⁻¹' K) := by
  have hsub : (Subtype.val : Space Y → Y × StoneRO Y) '' (proj ⁻¹' K) =
      (K ×ˢ (univ : Set (StoneRO Y))) ∩
        {p : Y × StoneRO Y | ∀ a : RO Y, p.1 ∈ a.val → p.2.val a = true} := by
    ext ⟨y, u⟩
    simp only [mem_image, mem_preimage, proj, Subtype.exists, mem_inter_iff, mem_prod, mem_univ,
      and_true, mem_ofPred_eq]
    constructor
    · rintro ⟨_, hcond, hyK, rfl⟩; exact ⟨hyK, hcond⟩
    · rintro ⟨hyK, hcond⟩; exact ⟨⟨y, u⟩, hcond, hyK, rfl⟩
  have hcomp : IsCompact ((Subtype.val : Space Y → Y × StoneRO Y) '' (proj ⁻¹' K)) := by
    rw [hsub]
    exact (hK.prod isCompact_univ).inter_right isClosed_space_set
  exact isClosed_space_set.isClosedEmbedding_subtypeVal.isInducing.isCompact_iff.2 hcomp

/-- For Hausdorff `Y`, `toStone : Space Y → StoneRO Y` is injective. -/
theorem toStone_injective [T2Space Y] : Injective (toStone (Y := Y)) := by
  intro p q hpq
  apply Subtype.ext
  apply Prod.ext _ hpq
  by_contra hne
  obtain ⟨U, V, hUo, hVo, hpU, hqV, hUV⟩ := t2_separation hne
  let a : RO Y := regOpen U
  have hpa : p.val.1 ∈ a.val := interior_maximal subset_closure hUo hpU
  have hqac : q.val.1 ∈ (roCompl a).val := by
    intro hcl
    have hclU : q.val.1 ∈ closure U := by
      have : closure a.val ⊆ closure U := closure_minimal interior_subset isClosed_closure
      exact this hcl
    obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.1 hclU V hVo hqV
    exact Set.disjoint_left.1 hUV hzU hzV
  have h1 : p.val.2.val a = true := p.property a hpa
  have h2 : q.val.2.val (roCompl a) = true := q.property (roCompl a) hqac
  have h2' : p.val.2.val (roCompl a) = true := by
    change (toStone p).val (roCompl a) = true
    rw [hpq]; exact h2
  rw [p.val.2.property.2.2.2 a, h1] at h2'
  simp only [Bool.not_true, Bool.false_eq_true] at h2'

/-- For regular Hausdorff `Y`, `toStone : Space Y → StoneRO Y` is a topological embedding. -/
theorem isEmbedding_toStone [T2Space Y] [RegularSpace Y] : IsEmbedding (toStone (Y := Y)) := by
  refine ⟨⟨?_⟩, toStone_injective⟩
  apply le_antisymm
  · exact continuous_toStone.le_induced
  · intro U hU
    rw [isOpen_induced_iff] at hU
    obtain ⟨W, hWo, rfl⟩ := hU
    rw [isOpen_induced_iff]
    refine ⟨⋃ (a : RO Y) (_ : toStone ⁻¹' clopen a ⊆ Subtype.val ⁻¹' W), clopen a,
      isOpen_iUnion fun a ↦ isOpen_iUnion fun _ ↦ (isClopen_clopen a).isOpen, ?_⟩
    ext p
    simp only [mem_preimage, mem_iUnion]
    constructor
    · rintro ⟨a, hsub, hpa⟩; exact hsub hpa
    · intro hpW
      rw [isOpen_prod_iff] at hWo
      obtain ⟨V₁, V₂, hV₁o, hV₂o, hpV₁, hpV₂, hVsub⟩ := hWo p.val.1 p.val.2 hpW
      obtain ⟨C, hCnhds, hCc, hCV₁⟩ := exists_mem_nhds_isClosed_subset (hV₁o.mem_nhds hpV₁)
      obtain ⟨G, hGC, hGo, hpG⟩ := mem_nhds_iff.1 hCnhds
      obtain ⟨_, ⟨c, rfl⟩, hpc, hcV₂⟩ :=
        isTopologicalBasis_clopen.exists_subset_of_mem_open hpV₂ hV₂o
      let a : RO Y := roInf (regOpen G) c
      refine ⟨a, ?_, ?_⟩
      · intro q hqa
        have hqa' : toStone q ∈ clopen (regOpen G) ∧ toStone q ∈ clopen c := by
          simpa [a, clopen_inter] using hqa
        have hq1 : q.val.1 ∈ V₁ := by
          have hcl := mem_closure_of_clopen hqa'.1
          have hsubcl : closure (regOpen G).val ⊆ closure G :=
            closure_minimal interior_subset isClosed_closure
          exact hCV₁ (hCc.closure_subset_iff.2 hGC (hsubcl hcl))
        exact hVsub ⟨hq1, hcV₂ hqa'.2⟩
      · have hp1 : p.val.1 ∈ (regOpen G).val := interior_maximal subset_closure hGo hpG
        have hp2 : p.val.2.val (regOpen G) = true := p.property (regOpen G) hp1
        change toStone p ∈ clopen a
        rw [clopen_inter]
        exact ⟨hp2, hpc⟩

/-- Basic clopen sets `toStone ⁻¹' clopen a` form a basis of `Space Y` for regular Hausdorff `Y`. -/
theorem isTopologicalBasis_preimage_clopen [T2Space Y] [RegularSpace Y] :
    IsTopologicalBasis (range (fun a : RO Y ↦ toStone ⁻¹' clopen a)) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨a, rfl⟩; exact (isClopen_clopen a).isOpen.preimage continuous_toStone
  · intro p U hpU hUo
    rw [isEmbedding_toStone.isInducing.isOpen_iff] at hUo
    obtain ⟨W, hWo, rfl⟩ := hUo
    obtain ⟨_, ⟨a, rfl⟩, hpa, haW⟩ :=
      isTopologicalBasis_clopen.exists_subset_of_mem_open hpU hWo
    exact ⟨toStone ⁻¹' clopen a, ⟨a, rfl⟩, hpa, preimage_mono haW⟩

theorem preimage_proj_subset_preimage_clopen (a : RO Y) :
    proj ⁻¹' a.val ⊆ toStone ⁻¹' clopen a :=
  fun p hp ↦ p.property a hp

theorem preimage_clopen_nonempty_iff (a : RO Y) :
    (toStone ⁻¹' clopen a).Nonempty ↔ a.val.Nonempty := by
  constructor
  · rintro ⟨p, hp⟩
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty] at hempty
    have ha : a = roBot := Subtype.ext hempty
    rw [ha, clopen_bot] at hp
    exact hp
  · rintro ⟨y, hy⟩
    obtain ⟨p, rfl⟩ := proj_surjective y
    exact ⟨p, preimage_proj_subset_preimage_clopen a hy⟩

/-- For regular Hausdorff `Y`, `Space Y` is regular. -/
theorem regularSpace [T2Space Y] [RegularSpace Y] : RegularSpace (Space Y) :=
  isEmbedding_toStone.isInducing.regularSpace

/-- For regular Hausdorff `Y`, `Space Y` is extremally disconnected. -/
theorem extremallyDisconnected [T2Space Y] [RegularSpace Y] :
    ExtremallyDisconnected (Space Y) := by
  constructor
  intro U hUo
  let S : Set (RO Y) := {a : RO Y | toStone ⁻¹' clopen a ⊆ U}
  let b : RO Y := roSup S
  suffices hcl : closure U = toStone ⁻¹' clopen b by
    rw [hcl]
    exact (isClopen_clopen b).isOpen.preimage continuous_toStone
  apply subset_antisymm
  · refine closure_minimal ?_ ((isClopen_clopen b).isClosed.preimage continuous_toStone)
    intro p hpU
    obtain ⟨_, ⟨a, rfl⟩, hpa, haU⟩ :=
      isTopologicalBasis_preimage_clopen.exists_subset_of_mem_open hpU hUo
    have hab : a.val ⊆ b.val :=
      interior_maximal ((subset_biUnion_of_mem (u := fun x : RO Y ↦ x.val) haU).trans
        subset_closure) a.property.isOpen
    exact clopen_mono hab hpa
  · intro p hpb
    rw [mem_closure_iff]
    intro V hVo hpV
    obtain ⟨_, ⟨c, rfl⟩, hpc, hcV⟩ :=
      isTopologicalBasis_preimage_clopen.exists_subset_of_mem_open hpV hVo
    have hbc_ne : (b.val ∩ c.val).Nonempty := by
      have : p ∈ toStone ⁻¹' clopen (roInf b c) := by
        change toStone p ∈ clopen (roInf b c)
        rw [clopen_inter]
        exact ⟨hpb, hpc⟩
      exact (preimage_clopen_nonempty_iff (roInf b c)).1 ⟨p, this⟩
    obtain ⟨y, hyb, hyc⟩ := hbc_ne
    have hycl : y ∈ closure (⋃ a ∈ S, a.val) := interior_subset hyb
    obtain ⟨z, hzc, hzU⟩ := mem_closure_iff.1 hycl c.val c.property.isOpen hyc
    rcases mem_iUnion₂.1 hzU with ⟨a, haS, hza⟩
    obtain ⟨q, hq⟩ := (preimage_clopen_nonempty_iff (roInf a c)).2 ⟨z, hza, hzc⟩
    have hq' : q ∈ toStone ⁻¹' clopen a ∧ q ∈ toStone ⁻¹' clopen c := by
      simpa only [mem_preimage, clopen_inter, preimage_inter, mem_inter_iff] using hq
    exact ⟨q, hcV hq'.2, haS hq'.1⟩

/-- If `Y` is `σ`-compact, so is `Space Y`. -/
theorem sigmaCompactSpace [SigmaCompactSpace Y] : SigmaCompactSpace (Space Y) := by
  refine ⟨⟨fun n ↦ proj ⁻¹' compactCovering Y n,
    fun n ↦ isCompact_preimage_proj (isCompact_compactCovering Y n), ?_⟩⟩
  rw [← preimage_iUnion, iUnion_compactCovering, preimage_univ]

/-- If `Y` is not compact, neither is `Space Y`. -/
theorem not_compactSpace (hnc : ¬CompactSpace Y) : ¬CompactSpace (Space Y) := by
  intro hc
  apply hnc
  rw [← isCompact_univ_iff, ← proj_surjective.range_eq]
  exact isCompact_range continuous_proj

/-- If `Y` is not separable, neither is `Space Y`. -/
theorem not_separableSpace (hns : ¬SeparableSpace Y) : ¬SeparableSpace (Space Y) := by
  intro hs
  exact hns (proj_surjective.denseRange.separableSpace continuous_proj)

/-- The preimage of a closed nowhere dense subset of `Y` is nowhere dense in `Space Y`. -/
theorem isNowhereDense_preimage_proj [T2Space Y] [RegularSpace Y] {F : Set Y}
    (hFc : IsClosed F) (hFint : interior F = ∅) :
    IsNowhereDense (proj ⁻¹' F) := by
  rw [IsNowhereDense, (hFc.preimage continuous_proj).closure_eq, eq_empty_iff_forall_notMem]
  intro p hp
  obtain ⟨_, ⟨a, rfl⟩, hpa, haF⟩ :=
    isTopologicalBasis_preimage_clopen.exists_subset_of_mem_open hp isOpen_interior
  have ha_sub : a.val ⊆ F := by
    intro y hy
    obtain ⟨q, rfl⟩ := proj_surjective y
    have hq : q ∈ interior (proj ⁻¹' F) := haF (preimage_proj_subset_preimage_clopen a hy)
    exact (interior_subset hq : q ∈ proj ⁻¹' F)
  have ha_ne : a.val.Nonempty := (preimage_clopen_nonempty_iff a).1 ⟨p, hpa⟩
  obtain ⟨y, hy⟩ := ha_ne
  have : y ∈ interior F := interior_maximal ha_sub a.property.isOpen hy
  rw [hFint] at this
  exact this

/-- If `Y` is covered by countably many closed sets with empty interior, `Space Y` is meagre. -/
theorem isMeagre_univ [T2Space Y] [RegularSpace Y]
    {ι : Type*} [Countable ι] (F : ι → Set Y)
    (hFc : ∀ i, IsClosed (F i)) (hFint : ∀ i, interior (F i) = ∅)
    (hcov : ⋃ i, F i = univ) :
    IsMeagre (Set.univ : Set (Space Y)) := by
  have huniv : (Set.univ : Set (Space Y)) = ⋃ i, proj ⁻¹' F i := by
    rw [← preimage_iUnion, hcov, preimage_univ]
  rw [huniv]
  exact isMeagre_iUnion fun i ↦ (isNowhereDense_preimage_proj (hFc i) (hFint i)).isMeagre

/-- `Space Y` satisfies ccc if `Y` satisfies ccc. -/
theorem countableChainCondition [T2Space Y] [RegularSpace Y]
    (hccc : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set (Space Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSd
  have hpick : ∀ s : S, ∃ a : RO Y, a.val.Nonempty ∧ toStone ⁻¹' clopen a ⊆ s.val := by
    rintro ⟨s, hs⟩
    obtain ⟨hso, ⟨p, hps⟩⟩ := hSo s hs
    obtain ⟨_, ⟨a, rfl⟩, hpa, has⟩ :=
      isTopologicalBasis_preimage_clopen.exists_subset_of_mem_open hps hso
    exact ⟨a, (preimage_clopen_nonempty_iff a).1 ⟨p, hpa⟩, has⟩
  choose f hfne hfsub using hpick
  let g : S → Set Y := fun s ↦ (f s).val
  have hg_inj : Injective g := by
    intro s₁ s₂ heq
    by_contra hne
    obtain ⟨y, hy⟩ := hfne s₁
    have hy2 : y ∈ (f s₂).val := by
      change y ∈ g s₂
      rw [← heq]
      exact hy
    obtain ⟨p, rfl⟩ := proj_surjective y
    have hp1 : p ∈ s₁.val := hfsub s₁ (preimage_proj_subset_preimage_clopen (f s₁) hy)
    have hp2 : p ∈ s₂.val := hfsub s₂ (preimage_proj_subset_preimage_clopen (f s₂) hy2)
    exact Set.disjoint_left.1 (hSd s₁.property s₂.property (Subtype.coe_ne_coe.2 hne)) hp1 hp2
  have hg_disj : (range g).PairwiseDisjoint id := by
    rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
    have hsne : s₁ ≠ s₂ := fun h ↦ hne (congrArg g h)
    change Disjoint (g s₁) (g s₂)
    rw [Set.disjoint_left]
    intro y hy1 hy2
    obtain ⟨p, rfl⟩ := proj_surjective y
    exact Set.disjoint_left.1 (hSd s₁.property s₂.property (Subtype.coe_ne_coe.2 hsne))
      (hfsub s₁ (preimage_proj_subset_preimage_clopen (f s₁) hy1))
      (hfsub s₂ (preimage_proj_subset_preimage_clopen (f s₂) hy2))
  have hrc : (range g).Countable := hccc (range g)
    (forall_mem_range.2 fun s ↦ ⟨(f s).property.isOpen, hfne s⟩) hg_disj
  have hSc : Countable S :=
    (countable_coe_iff.2 hrc).of_equiv _ (Equiv.ofInjective g hg_inj).symm
  exact countable_coe_iff.1 hSc

/-- If `Y` does not satisfy ccc, neither does `Space Y`. -/
theorem not_countableChainCondition
    (hnc : ¬∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ¬∀ S : Set (Set (Space Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  apply hnc
  intro S hSo hSd
  let g : S → Set (Space Y) := fun s ↦ proj ⁻¹' s.val
  have hg_inj : Injective g := by
    intro s₁ s₂ heq
    apply Subtype.ext
    ext y
    obtain ⟨p, rfl⟩ := proj_surjective y
    exact Set.ext_iff.1 heq p
  have hg_open : ∀ u ∈ range g, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨s, rfl⟩
    obtain ⟨hso, ⟨y, hy⟩⟩ := hSo s.val s.property
    obtain ⟨p, rfl⟩ := proj_surjective y
    exact ⟨hso.preimage continuous_proj, ⟨p, hy⟩⟩
  have hg_disj : (range g).PairwiseDisjoint id := by
    rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
    have hsne : s₁ ≠ s₂ := fun h ↦ hne (congrArg g h)
    exact (hSd s₁.property s₂.property (Subtype.coe_ne_coe.2 hsne)).preimage proj
  have hrc : (range g).Countable := hccc (range g) hg_open hg_disj
  have hSc : Countable S :=
    (countable_coe_iff.2 hrc).of_equiv _ (Equiv.ofInjective g hg_inj).symm
  exact countable_coe_iff.1 hSc

/-- Lower cardinality bound `#Y ≤ #(Space Y)`. -/
theorem mk_le_space : #Y ≤ #(Space Y) :=
  Cardinal.mk_le_of_surjective proj_surjective

/-- Upper cardinality bound: if `Y` is regular Hausdorff, ccc, and of weight at most `𝔠`,
then `#(Space Y) ≤ 2 ^ 𝔠`. -/
theorem card_le_two_to_c [T2Space Y]
    (hccc : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    (hw : WeightAtMostContinuum Y) :
    #(Space Y) ≤ 2 ^ 𝔠 := by
  obtain ⟨B, hBbasis, hBcard⟩ := hw.out
  have hmax : ∀ a : RO Y, ∃ D : Set (Set Y),
      D ⊆ B ∧ (∀ d ∈ D, d.Nonempty ∧ d ⊆ a.val) ∧ D.PairwiseDisjoint id ∧
      closure (⋃₀ D) = closure a.val := by
    intro a
    let P : Set (Set (Set Y)) :=
      {D | D ⊆ B ∧ (∀ d ∈ D, d.Nonempty ∧ d ⊆ a.val) ∧ D.PairwiseDisjoint id}
    obtain ⟨D, hDP, hDmax⟩ := zorn_subset P (fun c hc hchain ↦ by
      refine ⟨⋃₀ c, ⟨?_, ?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
      · rintro d ⟨s, hs, hds⟩; exact (hc hs).1 hds
      · rintro d ⟨s, hs, hds⟩; exact (hc hs).2.1 d hds
      · rintro d₁ ⟨s₁, hs₁, hd₁⟩ d₂ ⟨s₂, hs₂, hd₂⟩ hne
        rcases hchain.total hs₁ hs₂ with hsub | hsub
        · exact (hc hs₂).2.2 (hsub hd₁) hd₂ hne
        · exact (hc hs₁).2.2 hd₁ (hsub hd₂) hne)
    refine ⟨D, hDP.1, hDP.2.1, hDP.2.2, subset_antisymm ?_ ?_⟩
    · exact closure_mono (sUnion_subset fun d hd ↦ (hDP.2.1 d hd).2)
    · refine closure_minimal ?_ isClosed_closure
      intro y hya
      by_contra hycl
      have hopen : IsOpen (a.val ∩ (closure (⋃₀ D))ᶜ) :=
        a.property.isOpen.inter isClosed_closure.isOpen_compl
      have hyin : y ∈ a.val ∩ (closure (⋃₀ D))ᶜ := ⟨hya, hycl⟩
      obtain ⟨b, hbB, hyb, hbsub⟩ := hBbasis.exists_subset_of_mem_open hyin hopen
      have hbnot : b ∉ D := fun hbD ↦
        (hbsub hyb).2 (subset_closure (subset_sUnion_of_mem hbD hyb))
      have hins : insert b D ∈ P := by
        refine ⟨insert_subset hbB hDP.1, ?_, ?_⟩
        · rintro d (rfl | hd)
          · exact ⟨⟨y, hyb⟩, hbsub.trans inter_subset_left⟩
          · exact hDP.2.1 d hd
        · refine hDP.2.2.insert fun d hd _ ↦ ?_
          change Disjoint b d
          rw [Set.disjoint_left]
          intro z hzb hzd
          exact (hbsub hzb).2 (subset_closure (subset_sUnion_of_mem hd hzd))
      exact hbnot (hDmax hins (subset_insert b D) (mem_insert b D))
  choose fam hfamB hfamSub hfamDisj hfamCl using hmax
  have hfamCnt : ∀ a : RO Y, (fam a).Countable := fun a ↦
    hccc (fam a) (fun d hd ↦ ⟨hBbasis.isOpen (hfamB a hd), (hfamSub a d hd).1⟩) (hfamDisj a)
  let decode : (ℕ → Option B) → Set (Set Y) :=
    fun g ↦ {d : Set Y | ∃ n : ℕ, ∃ b : B, g n = some b ∧ b.val = d}
  have henc : ∀ a : RO Y, ∃ g : ℕ → Option B, decode g = fam a := by
    intro a
    by_cases hempty : (fam a).Nonempty
    · obtain ⟨f, hf⟩ := (hfamCnt a).exists_eq_range hempty
      refine ⟨fun n ↦ some ⟨f n, hfamB a (hf.symm ▸ mem_range_self n)⟩, ?_⟩
      ext d
      simp only [decode, mem_ofPred_eq, Option.some.injEq, exists_eq_left']
      rw [hf, mem_range]
    · rw [Set.not_nonempty_iff_eq_empty] at hempty
      refine ⟨fun _ ↦ none, ?_⟩
      ext d
      simp [decode, hempty]
  choose enc henc_eq using henc
  have henc_inj : Injective enc := by
    intro a₁ a₂ heq
    apply Subtype.ext
    have hfam_eq : fam a₁ = fam a₂ := by rw [← henc_eq a₁, ← henc_eq a₂, heq]
    have hcl_eq : closure a₁.val = closure a₂.val := by rw [← hfamCl a₁, ← hfamCl a₂, hfam_eq]
    rw [← a₁.property, ← a₂.property, hcl_eq]
  have hRO_le : #(RO Y) ≤ 𝔠 := by
    have h1 : #(RO Y) ≤ #(ℕ → Option B) := Cardinal.mk_le_of_injective henc_inj
    have hopt : #(Option B) ≤ 𝔠 := by
      rw [Cardinal.mk_option]
      exact (add_le_add_left hBcard 1).trans
        (add_le_of_le aleph0_le_continuum le_rfl (one_le_aleph0.trans aleph0_le_continuum))
    have h2 : #(ℕ → Option B) ≤ 𝔠 := by
      rw [Cardinal.mk_arrow, Cardinal.mk_nat]
      simp only [Cardinal.lift_uzero, Cardinal.lift_aleph0]
      calc
        #(Option B) ^ (ℵ₀ : Cardinal.{u}) ≤ (𝔠 : Cardinal.{u}) ^ (ℵ₀ : Cardinal.{u}) :=
          Cardinal.power_le_power_right hopt
        _ = 𝔠 := by
          rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]
    exact h1.trans h2
  have hSpace_le : #(Space Y) ≤ #(RO Y → Bool) :=
    Cardinal.mk_le_of_injective (Subtype.val_injective.comp toStone_injective)
  calc
    #(Space Y) ≤ #(RO Y → Bool) := hSpace_le
    _ = 2 ^ #(RO Y) := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool]
      simp only [Cardinal.lift_uzero, Cardinal.lift_ofNat]
    _ ≤ 2 ^ 𝔠 := Cardinal.power_le_power_left (by norm_num) hRO_le

/-- One inductive step for extracting a discrete sequence with disjoint open neighbourhoods. -/
private structure DisjointStep (X : Type u) [TopologicalSpace X] where
  openSet : Set X
  subSet : Set X
  isOpen_openSet : IsOpen openSet
  subset_openSet : subSet ⊆ openSet
  infinite_subSet : subSet.Infinite

/-- Helper: in a regular Hausdorff space `X`, any infinite subset `C` admits a sequence of points
in `C` separated by pairwise disjoint open sets in `X`. -/
private theorem exists_disjoint_open_seq_in_subset {X : Type u} [TopologicalSpace X]
    [T2Space X] [RegularSpace X] {C : Set X} (hC : C.Infinite) :
    ∃ (x : ℕ → X) (W : ℕ → Set X),
      (∀ n, x n ∈ C) ∧ (∀ n, IsOpen (W n)) ∧ (∀ n, x n ∈ W n) ∧
      Pairwise (Disjoint on W) := by
  have hstep : ∀ st : DisjointStep X,
      ∃ (x : X) (W : Set X) (st' : DisjointStep X),
        x ∈ st.subSet ∧ IsOpen W ∧ x ∈ W ∧ W ⊆ st.openSet ∧
        st'.openSet ⊆ st.openSet ∧ st'.subSet ⊆ st.subSet ∧ Disjoint W st'.openSet := by
    intro st
    obtain ⟨a, haS, b, hbS, hab⟩ := st.infinite_subSet.nontrivial
    obtain ⟨U, V, hUo, hVo, haU, hbV, hUV⟩ := t2_separation hab
    obtain ⟨CU, hCUnhds, hCUc, hCUsub⟩ := exists_mem_nhds_isClosed_subset
      ((hUo.inter st.isOpen_openSet).mem_nhds ⟨haU, st.subset_openSet haS⟩)
    obtain ⟨U', hU'CU, hU'o, haU'⟩ := mem_nhds_iff.1 hCUnhds
    obtain ⟨CV, hCVnhds, hCVc, hCVsub⟩ := exists_mem_nhds_isClosed_subset
      ((hVo.inter st.isOpen_openSet).mem_nhds ⟨hbV, st.subset_openSet hbS⟩)
    obtain ⟨V', hV'CV, hV'o, hbV'⟩ := mem_nhds_iff.1 hCVnhds
    have hdisjC : Disjoint CU CV :=
      hUV.mono (hCUsub.trans inter_subset_left) (hCVsub.trans inter_subset_left)
    have hcov : st.subSet ⊆ (st.subSet ∩ (st.openSet ∩ CUᶜ)) ∪
        (st.subSet ∩ (st.openSet ∩ CVᶜ)) := by
      intro z hz
      by_cases hzu : z ∈ CU
      · right; exact ⟨hz, st.subset_openSet hz, fun hzv ↦ Set.disjoint_left.1 hdisjC hzu hzv⟩
      · left; exact ⟨hz, st.subset_openSet hz, hzu⟩
    rcases (Set.infinite_union.1 (st.infinite_subSet.mono hcov)) with h1 | h2
    · refine ⟨a, U', ⟨st.openSet ∩ CUᶜ, st.subSet ∩ (st.openSet ∩ CUᶜ),
        st.isOpen_openSet.inter hCUc.isOpen_compl, inter_subset_right, h1⟩,
        haS, hU'o, haU', hU'CU.trans (hCUsub.trans inter_subset_right),
        inter_subset_left, inter_subset_left, ?_⟩
      exact disjoint_compl_right.mono hU'CU inter_subset_right
    · refine ⟨b, V', ⟨st.openSet ∩ CVᶜ, st.subSet ∩ (st.openSet ∩ CVᶜ),
        st.isOpen_openSet.inter hCVc.isOpen_compl, inter_subset_right, h2⟩,
        hbS, hV'o, hbV', hV'CV.trans (hCVsub.trans inter_subset_right),
        inter_subset_left, inter_subset_left, ?_⟩
      exact disjoint_compl_right.mono hV'CV inter_subset_right
  choose pt openW nextSt hpt hWo hptW hWsub hOsub hSsub hdisj using hstep
  let seq : ℕ → DisjointStep X := Nat.rec
    ⟨univ, C, isOpen_univ, subset_univ C, hC⟩ (fun _ st ↦ nextSt st)
  have hS_sub : ∀ n, (seq n).subSet ⊆ C := by
    intro n
    induction n with
    | zero => exact subset_rfl
    | succ n ih => exact (hSsub (seq n)).trans ih
  have hO_anti : ∀ m n, m ≤ n → (seq n).openSet ⊆ (seq m).openSet := by
    intro m n hmn
    induction hmn with
    | refl => exact subset_rfl
    | @step k _ ih => exact (hOsub (seq k)).trans ih
  refine ⟨fun n ↦ pt (seq n), fun n ↦ openW (seq n),
    fun n ↦ hS_sub n (hpt (seq n)), fun n ↦ hWo (seq n), fun n ↦ hptW (seq n), ?_⟩
  intro m n hmn
  wlog hlt : m < n generalizing m n
  · exact (this hmn.symm (lt_of_le_of_ne (not_lt.1 hlt) hmn.symm)).symm
  have hWn : openW (seq n) ⊆ (seq (m + 1)).openSet :=
    (hWsub (seq n)).trans (hO_anti (m + 1) n hlt)
  exact (hdisj (seq m)).mono_right hWn

/-- Every extremally disconnected regular Hausdorff space containing an infinite compact subset
contains a copy of `βℕ`. -/
theorem containsBetaNat_of_infinite_compact {X : Type u} [TopologicalSpace X]
    [T2Space X] [RegularSpace X] [ExtremallyDisconnected X]
    {C : Set X} (hCc : IsCompact C) (hCinf : C.Infinite) :
    ContainsBetaNat X := ⟨by
  obtain ⟨x, W, hxC, hWo, hxW, hWdisj⟩ := exists_disjoint_open_seq_in_subset hCinf
  have : CompactSpace C := isCompact_iff_compactSpace.1 hCc
  let xC : ℕ → C := fun n ↦ ⟨x n, hxC n⟩
  let βxC : Ultrafilter ℕ → C := Ultrafilter.extend xC
  let f : Ultrafilter ℕ → X := Subtype.val ∘ βxC
  have hf_cont : Continuous f := continuous_subtypeVal.comp (continuous_ultrafilter_extend xC)
  have hf_inj : Injective f := by
    intro p q hpq
    by_contra hne
    obtain ⟨A, hAp, hAq⟩ : ∃ A : Set ℕ, A ∈ p ∧ Aᶜ ∈ q := by
      by_contra hall
      push Not at hall
      apply hne
      ext A
      constructor
      · intro hAp; exact Ultrafilter.compl_notMem_iff.1 (hall A hAp)
      · intro hAq
        by_contra hAnp
        have hAcp : Aᶜ ∈ p := Ultrafilter.compl_mem_iff_notMem.2 hAnp
        have hAccq := hall Aᶜ hAcp
        rw [compl_compl] at hAccq
        exact hAccq hAq
    let G₁ : Set X := ⋃ n ∈ A, W n
    let G₂ : Set X := ⋃ n ∈ Aᶜ, W n
    have hG₁o : IsOpen G₁ := isOpen_biUnion fun n _ ↦ hWo n
    have hG₂o : IsOpen G₂ := isOpen_biUnion fun n _ ↦ hWo n
    have hG12 : Disjoint G₁ G₂ := by
      rw [Set.disjoint_left]
      rintro y hy1 hy2
      rcases mem_iUnion₂.1 hy1 with ⟨m, hmA, hym⟩
      rcases mem_iUnion₂.1 hy2 with ⟨n, hnAc, hyn⟩
      have hmn : m ≠ n := fun h ↦ hnAc (h ▸ hmA)
      exact Set.disjoint_left.1 (hWdisj hmn) hym hyn
    have hcl_disj : Disjoint (closure G₁) (closure G₂) :=
      ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hG12 hG₁o hG₂o
    have hp_cl : f p ∈ closure G₁ := by
      have hp_mem : p ∈ closure ((pure : ℕ → Ultrafilter ℕ) '' A) := by
        rw [mem_closure_iff_nhds]
        intro U hU
        obtain ⟨_, ⟨B, rfl⟩, hBp, hBU⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hU
        obtain ⟨n, hnB, hnA⟩ := Ultrafilter.nonempty_of_mem (inter_mem hBp hAp)
        exact ⟨pure n, hBU (by simpa using hnB), mem_image_of_mem _ hnA⟩
      have himg := image_closure_subset_closure_image hf_cont (mem_image_of_mem f hp_mem)
      refine closure_mono ?_ himg
      rintro _ ⟨_, ⟨n, hnA, rfl⟩, rfl⟩
      have hext : βxC (pure n) = xC n := congrFun (ultrafilter_extend_extends xC) n
      change (βxC (pure n)).val ∈ G₁
      rw [hext]
      exact mem_biUnion hnA (hxW n)
    have hq_cl : f q ∈ closure G₂ := by
      have hq_mem : q ∈ closure ((pure : ℕ → Ultrafilter ℕ) '' Aᶜ) := by
        rw [mem_closure_iff_nhds]
        intro U hU
        obtain ⟨_, ⟨B, rfl⟩, hBq, hBU⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hU
        obtain ⟨n, hnB, hnAc⟩ := Ultrafilter.nonempty_of_mem (inter_mem hBq hAq)
        exact ⟨pure n, hBU (by simpa using hnB), mem_image_of_mem _ hnAc⟩
      have himg := image_closure_subset_closure_image hf_cont (mem_image_of_mem f hq_mem)
      refine closure_mono ?_ himg
      rintro _ ⟨_, ⟨n, hnAc, rfl⟩, rfl⟩
      have hext : βxC (pure n) = xC n := congrFun (ultrafilter_extend_extends xC) n
      change (βxC (pure n)).val ∈ G₂
      rw [hext]
      exact mem_biUnion hnAc (hxW n)
    exact Set.disjoint_left.1 hcl_disj hp_cl (hpq ▸ hq_cl)
  exact ⟨f, (hf_cont.isClosedEmbedding hf_inj).isEmbedding⟩⟩

/-- If `Y` contains an infinite compact subset, `Space Y` contains a copy of `βℕ`. -/
theorem containsBetaNat [T2Space Y] [RegularSpace Y]
    {K : Set Y} (hKc : IsCompact K) (hKinf : K.Infinite) :
    ContainsBetaNat (Space Y) := by
  have : RegularSpace (Space Y) := regularSpace
  have : ExtremallyDisconnected (Space Y) := extremallyDisconnected
  have hpre_inf : (proj ⁻¹' K).Infinite :=
    hKinf.preimage fun y _ ↦ proj_surjective y
  exact containsBetaNat_of_infinite_compact (isCompact_preimage_proj hKc) hpre_inf

end Space

end TopologyByExample.IliadisAbsolute
