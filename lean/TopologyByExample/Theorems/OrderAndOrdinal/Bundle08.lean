/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Order.Interval.Set.OrdConnectedComponent
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Order.SuccPred.Fin
import Mathlib.Order.Sum.Order
import Mathlib.Topology.Order.SuccPred
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Spaces.CompactHausdorff.Bundle06
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle11
public import TopologyByExample.Theorems.General.Bundle07
import all TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle18
import all TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
import all TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.General.Bundle25
import all TopologyByExample.Theorems.General.Bundle25
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle03
import all TopologyByExample.Theorems.Separation.Bundle03
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.Separation.Bundle05
import all TopologyByExample.Theorems.Separation.Bundle05
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Theorems.OrderAndOrdinal.Bundle08`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.InfiniteComponentBoundaryOrder
section _Consolidated_001

/-!
# Infinite puncture components force unbounded boundary sizes

Each of finitely many chosen components forces a different boundary point
in every sufficiently small neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X] [T1Space X]
variable [LocallyConnectedSpace X] [PreconnectedSpace X]

/-- Infinitely many puncture components rule out every uniform finite bound
on neighborhood boundaries. -/
theorem infinite_components_unbounded_boundaries (c : X)
    [Infinite (ConnectedComponents ({c}ᶜ : Set X))] (n : ℕ) :
    ∃ U : Set X, IsOpen U ∧ c ∈ U ∧
      ∀ V : Set X, IsOpen V → c ∈ V → V ⊆ U → Nonempty (Fin (n + 1) ↪ frontier V) := by
  classical
  let e := Infinite.natEmbedding (ConnectedComponents ({c}ᶜ : Set X))
  choose x hx using fun i : Fin (n + 1) ↦ ConnectedComponents.surjective_coe (e i.val)
  let U : Set X := (range (fun i ↦ (x i).val))ᶜ
  have hUo : IsOpen U := (finite_range (fun i ↦ (x i).val)).isClosed.isOpen_compl
  have hcU : c ∈ U := by
    rintro ⟨i, hi⟩
    exact (x i).property (mem_singleton_iff.mpr hi)
  refine ⟨U, hUo, hcU, ?_⟩
  intro V hVo hcV hVU
  let C (i : Fin (n + 1)) := connectedComponentIn ({c}ᶜ : Set X) (x i).val
  have hpoint (i : Fin (n + 1)) : ∃ y ∈ C i, y ∈ frontier V := by
    have hCc : IsConnected (C i) := isConnected_connectedComponentIn_iff.mpr (x i).property
    let : ConnectedSpace (C i) := isConnected_iff_connectedSpace.mp hCc
    let S : Set (C i) := (Subtype.val : C i → X) ⁻¹' V
    have hSne : S.Nonempty := by
      obtain ⟨y, hyV, hyC⟩ := mem_closure_iff.mp (puncture_mem_closure_component c (x i))
        V hVo hcV
      exact ⟨⟨y, hyC⟩, hyV⟩
    have hSproper : S ≠ univ := by
      intro he
      have hyS : (⟨(x i).val, mem_connectedComponentIn (x i).property⟩ : C i) ∈ S :=
        he.symm ▸ mem_univ _
      exact hVU hyS (mem_range_self i)
    obtain ⟨y, hy⟩ := nonempty_frontier_iff.mpr ⟨hSne, hSproper⟩
    exact ⟨y.val, y.property, continuous_subtypeVal.frontier_preimage_subset V hy⟩
  choose y hyC hyV using hpoint
  have hyc (i : Fin (n + 1)) : y i ∈ ({c}ᶜ : Set X) :=
    connectedComponentIn_subset ({c}ᶜ : Set X) (x i).val (hyC i)
  have hcomp (i : Fin (n + 1)) : ConnectedComponents.mk ⟨y i, hyc i⟩ = e i.val := by
    have hi := hyC i
    change y i ∈ connectedComponentIn ({c}ᶜ : Set X) (x i).val at hi
    rw [connectedComponentIn_eq_image (x i).property] at hi
    obtain ⟨z, hz, hzy⟩ := hi
    have he : (⟨y i, hyc i⟩ : ({c}ᶜ : Set X)) = z := Subtype.ext hzy.symm
    rw [he]
    exact (ConnectedComponents.coe_eq_coe'.mpr hz).trans (hx i)
  refine ⟨⟨fun i ↦ ⟨y i, hyV i⟩, ?_⟩⟩
  intro i j he
  apply Fin.ext
  apply e.injective
  rw [← hcomp i, ← hcomp j]
  have heval : y i = y j := congrArg (fun z : frontier V ↦ z.val) he
  exact congrArg ConnectedComponents.mk (Subtype.ext heval)

end TopologyByExample.DendriteTheory

end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.OmegaOneShrinking
section _Consolidated_002

/-!
# `ω₁` is shrinking

Every open cover of `ω₁` has a closed shrinking.  The proof follows the pressing down argument:
choose for each limit `α` a member `f α` containing `α` and `g α < α` with `(g α, α] ⊆ f α`.  Some
value `c` of `g` is taken at cofinally many limits.  The initial segment `[0, c]` is compact and
is shrunk by a finite subcover.  Above `c`, either one member contains `(c, ∞)`, or every member
is the value of `f` at boundedly many of these limits, and one selects the least limit for each
member; the intervals `(c, α]` for the selected `α` are closed and cover.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SatV2

section General

variable {X : Type*} [TopologicalSpace X]

/-- In a normal space, an open cover with a closed shrinking has an open shrinking. -/
theorem shrinkingSpace_of_closed [NormalSpace X]
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ F : Set X → Set X, (∀ u ∈ U, IsClosed (F u) ∧ F u ⊆ u) ∧ ∀ x, ∃ u ∈ U, x ∈ F u) :
    ShrinkingSpace X := by
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨F, hF, hcov⟩ := h U hUo hU
  have hW : ∀ u ∈ U, ∃ W : Set X, IsOpen W ∧ F u ⊆ W ∧ closure W ⊆ u := fun u hu ↦
    normal_exists_closure_subset (hF u hu).1 (hUo u hu) (hF u hu).2
  choose! W hWo hFW hWcl using hW
  refine ⟨W, fun u hu ↦ ⟨hWo u hu, hWcl u hu⟩, fun x ↦ ?_⟩
  obtain ⟨u, hu, hx⟩ := hcov x
  exact ⟨u, hu, hFW u hu hx⟩

end General

open OmegaOne

/-- A limit ordinal of `ω₁`: a point above the least one with no immediate predecessor. -/
def IsLim (x : OmegaOne) : Prop := ⊥ < x ∧ ∀ y < x, ∃ z, y < z ∧ z < x

/-- A regressive function on the limit points of `ω₁` is constant on a cofinal set. -/
theorem exists_cofinal_fiber (g : OmegaOne → OmegaOne) (hg : ∀ x, IsLim x → g x < x) :
    ∃ c, ∀ b, ∃ x, IsLim x ∧ b < x ∧ g x = c := by
  by_contra hcon
  push Not at hcon
  choose b hb using hcon
  have hstep : ∀ y : OmegaOne, ∃ z, y < z ∧ ∀ c ≤ y, b c < z := by
    intro y
    obtain ⟨m, hm⟩ := bddAbove_of_countable (((countable_Iic y).image b).insert y)
    obtain ⟨z, hz⟩ := exists_gt m
    refine ⟨z, ?_, fun c hc ↦ ?_⟩
    · exact (hm (mem_insert _ _)).trans_lt hz
    · exact (hm (mem_insert_of_mem _ ⟨c, hc, rfl⟩)).trans_lt hz
  choose s hs1 hs2 using hstep
  let a : ℕ → OmegaOne := fun n ↦ s^[n] ⊥
  have ha : ∀ n, a n < a (n + 1) := fun n ↦ by
    simpa [a, Function.iterate_succ_apply'] using hs1 (a n)
  have hbdd : BddAbove (range a) := bddAbove_of_countable (countable_range a)
  set α : OmegaOne := ⨆ n, a n with hα
  have hle : ∀ n, a n ≤ α := fun n ↦ le_ciSup hbdd n
  have hlt : ∀ y, y < α → ∃ n, y < a n := fun y hy ↦ (lt_ciSup_iff hbdd).mp hy
  have hlim : IsLim α := by
    refine ⟨?_, fun y hy ↦ ?_⟩
    · have h0 : a 0 < a 1 := ha 0
      exact lt_of_le_of_lt bot_le (h0.trans_le (hle 1))
    · obtain ⟨n, hn⟩ := hlt y hy
      exact ⟨a n, hn, (ha n).trans_le (hle (n + 1))⟩
  have hgα := hg α hlim
  obtain ⟨n, hn⟩ := hlt _ hgα
  have hbn : b (g α) < a (n + 1) := by
    have := hs2 (a n) (g α) hn.le
    simpa [a, Function.iterate_succ_apply'] using this
  exact hb (g α) α hlim (hbn.trans_le (hle (n + 1))) rfl

/-- Every open cover of `ω₁` has a closed shrinking. -/
theorem exists_closed_shrinking (U : Set (Set OmegaOne)) (hUo : ∀ u ∈ U, IsOpen u)
    (hU : ⋃₀ U = univ) :
    ∃ F : Set OmegaOne → Set OmegaOne, (∀ u ∈ U, IsClosed (F u) ∧ F u ⊆ u) ∧
      ∀ x, ∃ u ∈ U, x ∈ F u := by
  classical
  have hcov : ∀ x : OmegaOne, ∃ u ∈ U, x ∈ u := fun x ↦
    mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hU]; trivial)
  choose f hfU hxf using hcov
  have hg : ∀ x : OmegaOne, IsLim x → ∃ l, l < x ∧ Ioc l x ⊆ f x := fun x hx ↦
    exists_Ioc_subset_of_mem_nhds (((hUo _ (hfU x)).mem_nhds (hxf x))) ⟨⊥, hx.1⟩
  choose! g hgl hgs using hg
  obtain ⟨c, hc⟩ := exists_cofinal_fiber g fun x hx ↦ hgl x hx
  let S : Set OmegaOne := {x | IsLim x ∧ g x = c}
  have hSub : ∀ x ∈ S, Ioc c x ⊆ f x := fun x hx ↦ hx.2 ▸ hgs x hx.1
  have hSun : ∀ b, ∃ x ∈ S, b < x := fun b ↦ by
    obtain ⟨x, hx, hbx, hgx⟩ := hc b
    exact ⟨x, ⟨hx, hgx⟩, hbx⟩
  have hIic : IsClosed (Iic c) := isClosed_Iic
  have hIoi : IsClosed (Ioi c) := by
    have : Ioi c = (Iic c)ᶜ := by ext; simp
    rw [this]
    exact (isOpen_Iic c).isClosed_compl
  -- the compact initial segment
  obtain ⟨t, ht⟩ := (isCompact_Iic c).elim_finite_subcover (fun u : U ↦ (u : Set OmegaOne))
    (fun u ↦ hUo u u.property) (fun x _ ↦ by
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hU]; trivial)
      exact mem_iUnion.mpr ⟨⟨u, hu⟩, hxu⟩)
  obtain ⟨v, hKv, hvc, hvu⟩ := exists_subset_iUnion_closed_subset
    (ι := {i // i ∈ t}) (u := fun i : {i // i ∈ t} ↦ ((i.val : U) : Set OmegaOne)) hIic
    (fun i ↦ hUo _ i.val.property) (fun x _ ↦ Set.toFinite _) (fun x hx ↦ by
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hx)
      exact mem_iUnion.mpr ⟨⟨i, hi⟩, hxi⟩)
  let G : Set OmegaOne → Set OmegaOne := fun u ↦
    ⋃ i ∈ {i : {i // i ∈ t} | ((i.val : U) : Set OmegaOne) = u}, v i
  have hGc : ∀ u, IsClosed (G u) := fun u ↦
    (Set.toFinite _).isClosed_biUnion fun i _ ↦ hvc i
  have hGu : ∀ u, G u ⊆ u := fun u x hx ↦ by
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact hi ▸ hvu i hxi
  -- the part above `c`
  obtain ⟨H, hH, hHcov⟩ : ∃ H : Set OmegaOne → Set OmegaOne,
      (∀ u ∈ U, IsClosed (H u) ∧ H u ⊆ u) ∧ ∀ x, c < x → ∃ u ∈ U, x ∈ H u := by
    by_cases hb : ∃ u₀ ∈ U, ∀ b, ∃ x ∈ S, b < x ∧ f x = u₀
    · -- one member contains everything above `c`
      obtain ⟨u₀, hu₀, hcof⟩ := hb
      have hsub : Ioi c ⊆ u₀ := fun x hx ↦ by
        obtain ⟨y, hyS, hxy, hfy⟩ := hcof x
        exact hfy ▸ hSub y hyS ⟨hx, hxy.le⟩
      refine ⟨fun u ↦ {x | u = u₀ ∧ c < x}, fun u hu ↦ ?_, fun x hx ↦ ⟨u₀, hu₀, rfl, hx⟩⟩
      by_cases hu₀' : u = u₀
      · subst hu₀'
        have heq : (fun u_1 ↦ {x : OmegaOne | u_1 = u ∧ c < x}) u = Ioi c := by ext; simp
        exact ⟨by rw [heq]; exact hIoi, fun x hx ↦ hsub hx.2⟩
      · simp [hu₀']
    · -- the least limit assigned to each member
      push Not at hb
      choose! bb hbb using hb
      let A : Set OmegaOne := {α | α ∈ S ∧ ∀ β ∈ S, β < α → f β ≠ f α}
      have hAun : ∀ b, ∃ α ∈ A, b < α := by
        by_contra hcon
        push Not at hcon
        obtain ⟨b₀, hb₀⟩ := hcon
        obtain ⟨b', hb'⟩ := bddAbove_of_countable
          (((countable_Iic b₀).image f).image bb)
        obtain ⟨x, hxS, hx⟩ := hSun (max b₀ b')
        obtain ⟨α₀, hα₀, hmin⟩ := (wellFounded_lt (α := OmegaOne)).has_min
          {β | β ∈ S ∧ f β = f x} ⟨x, hxS, rfl⟩
        have hα₀A : α₀ ∈ A := ⟨hα₀.1, fun β hβ hβα ↦ fun hfβ ↦
          hmin β ⟨hβ, hfβ.trans hα₀.2⟩ hβα⟩
        have hα₀le : α₀ ≤ b₀ := hb₀ α₀ hα₀A
        have hmem : bb (f x) ∈ bb '' (f '' Iic b₀) := ⟨f x, ⟨α₀, hα₀le, hα₀.2⟩, rfl⟩
        have := hb' hmem
        exact hbb (f x) (hfU x) x hxS ((this.trans_lt (lt_of_le_of_lt (le_max_right _ _) hx))) rfl
      refine ⟨fun u ↦ ⋃ α ∈ {α | α ∈ A ∧ f α = u}, Ioc c α, fun u hu ↦ ⟨?_, ?_⟩, ?_⟩
      · have hsub : {α | α ∈ A ∧ f α = u}.Subsingleton := by
          intro α hα α' hα'
          by_contra hne
          rcases lt_or_gt_of_ne hne with h | h
          · exact hα'.1.2 α hα.1.1 h (hα.2.trans hα'.2.symm)
          · exact hα.1.2 α' hα'.1.1 h (hα'.2.trans hα.2.symm)
        refine hsub.finite.isClosed_biUnion fun α _ ↦ ?_
        have : Ioc c α = Ioi c ∩ Iic α := rfl
        rw [this]
        exact hIoi.inter isClosed_Iic
      · intro x hx
        obtain ⟨α, hα, hxα⟩ := mem_iUnion₂.mp hx
        exact hα.2 ▸ hSub α hα.1.1 hxα
      · intro x hx
        obtain ⟨α, hαA, hxα⟩ := hAun x
        exact ⟨f α, hfU α, mem_iUnion₂.mpr ⟨α, ⟨hαA, rfl⟩, hx, hxα.le⟩⟩
  refine ⟨fun u ↦ G u ∪ H u, fun u hu ↦ ⟨(hGc u).union (hH u hu).1,
    union_subset (hGu u) (hH u hu).2⟩, fun x ↦ ?_⟩
  rcases le_or_gt x c with hx | hx
  · obtain ⟨i, hxi⟩ := mem_iUnion.mp (hKv hx)
    exact ⟨_, i.val.property, Or.inl (mem_iUnion₂.mpr ⟨i, rfl, hxi⟩)⟩
  · obtain ⟨u, hu, hxu⟩ := hHcov x hx
    exact ⟨u, hu, Or.inr hxu⟩

/-- **`ω₁` is shrinking.** -/
theorem shrinkingSpace_omegaOne : ShrinkingSpace OmegaOne :=
  shrinkingSpace_of_closed exists_closed_shrinking

end TopologyByExample.SatV2

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.OrderedDimension
section _Consolidated_003

/-!
# A two-colouring of a linear order

When a point has a nearest earlier neighbour to its left, assign it the
opposite colour to that neighbour. On each colour class this provides
clopen cuts between any two distinct points of a generalized ordered space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GeneralizedOrderedSpace

variable {X : Type*}

section Colouring

variable [LinearOrder X]

/-- A two-colouring in which a monochromatic half-open interval has a last point. -/
theorem two_colours (X : Type*) [LinearOrder X] :
    ∃ f : X → Prop, ∀ x y : X, x < y →
      (∀ z ∈ Ico x y, f z = f x) → ∃ b ∈ Ico x y, Ioo b y = ∅ := by
  classical
  let wf := (WellOrderingRel.isWellOrder (α := X)).wf
  let f := wf.fix (C := fun _ ↦ Prop)
    (fun x recu ↦ ∀ p, ∀ h : WellOrderingRel p x, p < x →
      (∀ z ∈ Ioo p x, ¬WellOrderingRel z x) → ¬recu p h)
  have he (x : X) : f x ↔ ∀ p, WellOrderingRel p x → p < x →
      (∀ z ∈ Ioo p x, ¬WellOrderingRel z x) → ¬f p := by
    unfold f
    rw [WellFounded.fix_eq]
  refine ⟨f, fun x y hxy hm ↦ ?_⟩
  obtain ⟨b, hb, hfirst⟩ := SatV2.exists_wleast (nonempty_Ico.mpr hxy)
  refine ⟨b, hb, ?_⟩
  by_contra hne
  obtain ⟨c, hc, hc'⟩ := wf.has_min _ (ne_empty_iff_nonempty.mp hne)
  have hb' := hfirst c ⟨hb.1.trans hc.1.le, hc.2⟩ hc.1.ne'
  have heq : f c = f b := (hm c ⟨hb.1.trans hc.1.le, hc.2⟩).trans (hm b hb).symm
  have hbc : ¬f b := fun h ↦ (he c).mp (heq.symm ▸ h) b hb' hc.1
    (fun z hz ↦ hc' z ⟨hz.1, hz.2.trans hc.2⟩) h
  apply hbc
  rw [← heq, he]
  intro p hp hpc hl
  rcases lt_trichotomy p b with h | rfl | h
  · exact (hl b ⟨h, hc.1⟩ hb').elim
  · exact hbc
  exact (hc' p ⟨h, hpc.trans hc.2⟩ hp).elim

end Colouring

variable [TopologicalSpace X]

private def Cuts (X : Type*) [TopologicalSpace X] [LinearOrder X] : Prop :=
  ∀ x y : X, x < y → ∃ U : Set X, IsClopen U ∧ Iic x ⊆ U ∧ Ici y ⊆ Uᶜ

private theorem Cuts.dual [LinearOrder X] (h : Cuts X) : Cuts Xᵒᵈ := by
  intro x y hxy
  obtain ⟨U, hc, hs, ht⟩ := h y x hxy
  exact ⟨Uᶜ, hc.compl, ht, fun _ hx hn ↦ hn (hs hx)⟩

private theorem last_cuts [LinearOrder X] (hl : ∀ x : X, IsOpen (Iio x))
    (hr : ∀ x : X, IsOpen (Ioi x)) {S : Set X}
    (h : ∀ x ∈ S, ∀ y ∈ S, x < y → Ico x y ⊆ S → ∃ b ∈ Ico x y, Ioo b y = ∅) :
    Cuts S := by
  intro x y hxy
  have aux {b c : X} (hx : x.val < c) (hy : b < y.val)
      (he : ∀ z : S, ¬z.val < c ↔ b < z.val) : ∃ U : Set S, IsClopen U ∧
        Iic x ⊆ U ∧ Ici y ⊆ Uᶜ := by
    let U := (Subtype.val : S → X) ⁻¹' Iio c
    have hc : Uᶜ = Subtype.val ⁻¹' Ioi b := Set.ext he
    refine ⟨U, ⟨isOpen_compl_iff.mp (hc.symm ▸ (hr _).preimage continuous_subtypeVal),
      (hl _).preimage continuous_subtypeVal⟩, fun _ hz ↦ lt_of_le_of_lt hz hx,
      fun z hz ↦ (he z).mpr (hy.trans_le hz)⟩
  by_cases hs : Ico x.val y.val ⊆ S
  · obtain ⟨b, hb, he⟩ := h _ x.property _ y.property hxy hs
    refine aux (show x.val < y.val from hxy) hb.2 fun z ↦ ⟨fun hz ↦ hb.2.trans_le (le_of_not_gt hz),
      fun hz h' ↦ ?_⟩
    exact (show z.val ∈ (∅ : Set X) from he ▸ (show z.val ∈ Ioo b y.val from ⟨hz, h'⟩)).elim
  obtain ⟨c, hc, hs'⟩ := not_subset.mp hs
  have hx := hc.1.lt_of_ne (fun h ↦ hs' (h ▸ x.property))
  refine aux hx hc.2 fun z ↦ ⟨fun hz ↦ (le_of_not_gt hz).lt_of_ne ?_, fun hz ↦ hz.not_gt⟩
  exact fun h ↦ hs' (h.symm ▸ z.property)

private theorem lower [LinearOrder X] (h : Cuts X) (hl : ∀ x : X, IsOpen (Iio x))
    (hr : ∀ x : X, IsOpen (Ioi x)) {x : X} {V : Set X} (hv : V ∈ 𝓝 x) (hc : OrdConnected V) :
    ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ ∀ y ∈ U, y ≤ x → y ∈ V := by
  by_cases he : ∃ z ∈ V, z < x
  · obtain ⟨z, hz, hzx⟩ := he
    obtain ⟨U, hu, hs, ht⟩ := h z x hzx
    exact ⟨Uᶜ, hu.compl, ht le_rfl, fun y hy hyx ↦
      hc.out hz (mem_of_mem_nhds hv) ⟨(not_le.mp fun h ↦ hy (hs h)).le, hyx⟩⟩
  have ho : IsOpen (Ici x) := by
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    rcases (show x ≤ y from hy).eq_or_lt with rfl | hy'
    · exact mem_of_superset hv fun z hz ↦ le_of_not_gt (fun h ↦ he ⟨z, hz, h⟩)
    exact mem_of_superset ((hr x).mem_nhds hy') Ioi_subset_Ici_self
  exact ⟨Ici x, ⟨isOpen_compl_iff.mp (by rw [compl_Ici]; exact hl _), ho⟩, le_rfl,
    fun _ hy hyx ↦ (le_antisymm hyx hy).symm ▸ mem_of_mem_nhds hv⟩

private theorem zero_of_cuts [LinearOrder X] (h : Cuts X)
    (hv : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U)
    (hl : ∀ x : X, IsOpen (Iio x)) (hr : ∀ x : X, IsOpen (Ioi x)) : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ho ↦ ho.isOpen) fun x U hx ho ↦ ?_
  obtain ⟨V, hV, hc, hs⟩ := hv x U (ho.mem_nhds hx)
  obtain ⟨A, ha, hxa, hA⟩ := lower h hl hr hV hc
  have hd : OrdConnected (show Set Xᵒᵈ from V) :=
    ⟨fun _ hu _ hw _ hy ↦ hc.out hw hu ⟨hy.2, hy.1⟩⟩
  obtain ⟨B, hb, hxb, hB⟩ := lower h.dual hr hl (x := OrderDual.toDual x) hV hd
  refine ⟨A ∩ B, ha.inter hb, ⟨hxa, hxb⟩, fun y hy ↦ hs ?_⟩
  exact (le_total y x).elim (hA y hy.1) (hB y hy.2)

/-- A generalized ordered space splits into two zero-dimensional subspaces. -/
theorem two_zero_dimensional [h : GeneralizedOrderedSpace X] :
    ∃ S : Set X, ZeroDimensionalSpace S ∧ ZeroDimensionalSpace (Sᶜ : Set X) := by
  obtain ⟨o, ho⟩ := h.out
  obtain ⟨f, hf⟩ := two_colours X
  have aux (S : Set X) (hs : ∀ x ∈ S, ∀ y ∈ S, f x = f y) : ZeroDimensionalSpace S := by
    have hl := SatV1.isOpen_Iio_of_convex_nhds ho
    have hr := SatV1.isOpen_Ioi_of_convex_nhds ho
    apply zero_of_cuts (last_cuts hl hr (fun x hx y _ hxy ht ↦
      hf x y hxy (fun z hz ↦ hs z (ht hz) _ hx))) _
      (fun x ↦ (hl x.val).preimage continuous_subtypeVal)
      (fun x ↦ (hr x.val).preimage continuous_subtypeVal)
    intro x U hu
    rw [IsInducing.subtypeVal.nhds_eq_comap] at hu
    obtain ⟨A, ha, ht⟩ := mem_comap.mp hu
    obtain ⟨V, hv, hc, hV⟩ := ho x.val _ ha
    exact ⟨_, continuous_subtypeVal.continuousAt.preimage_mem_nhds hv,
      ⟨fun _ hm _ hn _ hy ↦ hc.out hm hn hy⟩, (preimage_mono hV).trans ht⟩
  exact ⟨{x | f x}, aux _ fun _ hx _ hy ↦ propext (iff_of_true hx hy),
    aux ({x | f x}ᶜ : Set X) fun _ hx _ hy ↦ propext (iff_of_false hx hy)⟩

/-- In particular all generalized ordered spaces are countable-dimensional. -/
theorem countableDimensional [GeneralizedOrderedSpace X] : CountableDimensionalSpace X := by
  obtain ⟨S, hs, ht⟩ := two_zero_dimensional (X := X)
  refine ⟨fun n ↦ if n = 0 then S else Sᶜ, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · by_cases hx : x ∈ S
    · exact mem_iUnion.mpr ⟨0, by simp [hx]⟩
    exact mem_iUnion.mpr ⟨1, by simp [hx]⟩
  change ZeroDimensionalSpace ↥(if n = 0 then S else Sᶜ)
  by_cases hn : n = 0
  · rw [ite_eq_left hn]
    exact hs
  rw [ite_eq_right hn]
  exact ht

end TopologyByExample.GeneralizedOrderedSpace

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.OrderedBound
section _Consolidated_004

/-!
# Covering dimension of generalized ordered spaces

For either colour of a suitable two-colouring, any two disjoint closed sets
have disjoint open neighbourhoods covering that colour. Use this to build
partitions with empty intersection and shrink finite open covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GeneralizedOrderedSpace

variable {X : Type*} [TopologicalSpace X]

/-- Every disjoint closed pair has disjoint open neighbourhoods covering the given set. -/
def CanAvoid (S : Set X) : Prop :=
  ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V ∧ S ⊆ U ∪ V

section Order

variable [LinearOrder X]

private def BetweenCuts (S : Set X) : Prop :=
  ∀ x y : X, x < y → ∃ P Q : Set X, IsOpen P ∧ IsOpen Q ∧ Disjoint P Q ∧
    S ⊆ P ∪ Q ∧ Iic x ⊆ P ∧ Ici y ⊆ Q

private theorem between_of_colour {S : Set X} (hl : ∀ x : X, IsOpen (Iio x))
    (hr : ∀ x : X, IsOpen (Ioi x))
    (h : ∀ x y : X, x < y → Ico x y ⊆ S → ∃ b ∈ Ico x y, Ioo b y = ∅) :
    BetweenCuts S := by
  intro x y hxy
  by_cases hs : Ioo x y ⊆ S
  · obtain ⟨b, hb, he⟩ : ∃ b ∈ Ico x y, Ioo b y = ∅ := by
      rcases (Ioo x y).eq_empty_or_nonempty with he | ⟨t, ht⟩
      · exact ⟨x, ⟨le_rfl, hxy⟩, he⟩
      obtain ⟨b, hb, he⟩ := h t y ht.2 fun _ hz ↦ hs ⟨ht.1.trans_le hz.1, hz.2⟩
      exact ⟨b, ⟨ht.1.le.trans hb.1, hb.2⟩, he⟩
    refine ⟨Iio y, Ioi b, hl y, hr b, disjoint_left.mpr fun z hz hz' ↦ ?_,
      fun z _ ↦ (lt_or_ge z y).imp_right (fun hy ↦ hb.2.trans_le hy),
      fun _ hz ↦ lt_of_le_of_lt hz hxy, fun _ hz ↦ lt_of_lt_of_le hb.2 hz⟩
    exact (show z ∈ (∅ : Set X) from he ▸ (show z ∈ Ioo b y from ⟨hz', hz⟩)).elim
  obtain ⟨t, ht, hn⟩ := not_subset.mp hs
  refine ⟨Iio t, Ioi t, hl t, hr t, disjoint_left.mpr fun _ h h' ↦ (not_lt.mpr h.le) h',
    fun z hz ↦ lt_or_gt_of_ne (fun he ↦ hn (he ▸ hz)), fun _ hz ↦ lt_of_le_of_lt hz ht.1,
    fun _ hz ↦ lt_of_lt_of_le ht.2 hz⟩

private theorem BetweenCuts.split {S : Set X} (h : BetweenCuts S) (C : Set X) :
    ∃ P Q : Set X, IsOpen P ∧ IsOpen Q ∧ Disjoint P Q ∧ S ⊆ P ∪ Q ∧
      (C.Nonempty → ∃ u ∈ C, ∀ z ∈ C, z < u → z ∈ P) ∧
      (C.Nonempty → ∃ v ∈ C, ∀ z ∈ C, v < z → z ∈ Q) := by
  by_cases hn : ∃ x ∈ C, ∃ y ∈ C, x < y
  · obtain ⟨x, hx, y, hy, hxy⟩ := hn
    obtain ⟨P, Q, hp, hq, hd, hs, ha, hb⟩ := h _ _ hxy
    exact ⟨P, Q, hp, hq, hd, hs, fun _ ↦ ⟨x, hx, fun _ _ hz ↦ ha hz.le⟩,
      fun _ ↦ ⟨y, hy, fun _ _ hz ↦ hb hz.le⟩⟩
  refine ⟨univ, ∅, isOpen_univ, isOpen_empty, disjoint_empty _, fun _ _ ↦ .inl trivial, ?_, ?_⟩
  · rintro ⟨x, hx⟩
    exact ⟨x, hx, fun _ _ _ ↦ trivial⟩
  rintro ⟨x, hx⟩
  exact ⟨x, hx, fun z hz hzx ↦ (hn ⟨x, hx, z, hz, hzx⟩).elim⟩

private def leftRed (A B : Set X) (x : X) : Prop :=
  ∃ a ∈ A, a ≤ x ∧ Icc a x ⊆ Bᶜ

omit [TopologicalSpace X] in
private theorem leftRed_gap {A B : Set X} {x y : X}
    (h : Set.uIcc x y ⊆ (A ∪ B)ᶜ) (hr : leftRed A B x) : leftRed A B y := by
  obtain ⟨a, ha, hax, hb⟩ := hr
  have hle : a ≤ y := le_of_not_gt fun hy ↦
    h (mem_uIcc_of_ge hy.le hax) (.inl ha)
  refine ⟨a, ha, hle, fun z hz ↦ ?_⟩
  rcases le_total z x with hzx | hzx
  · exact hb ⟨hz.1, hzx⟩
  exact fun h' ↦ h (mem_uIcc_of_le hzx hz.2) (.inr h')

omit [TopologicalSpace X] in
private theorem leftRed_near {A B V : Set X} {d : Prop}
    (hc : OrdConnected V) (hs : ∀ z ∈ V, z ∈ A ∪ B → (z ∈ A) = d)
    {a x : X} (ha : a ∈ A ∪ B) (hav : a ∈ V) (hx : x ∈ V) (hax : a ≤ x)
    (hd : Disjoint A B) : leftRed A B x = d := by
  apply propext
  constructor
  · rintro ⟨b, hb, hbx, h⟩
    rcases le_total a b with hab | hab
    · exact hs b (hc.out hav hx ⟨hab, hbx⟩) (.inl hb) ▸ hb
    exact hs a hav ha ▸ ha.resolve_right (h ⟨hab, hax⟩)
  intro he
  refine ⟨a, by rwa [hs a hav ha], hax, fun z hz h ↦ ?_⟩
  exact disjoint_left.mp hd (by rwa [hs z (hc.out hav hx hz) (.inr h)]) h

-- All exceptions on one side lie in a single gap, so one bound excludes all of them.
private theorem right_bound {a : X} {O W V : Set X} (hc : OrdConnected V)
    (ha : a ∉ O) (hl : ∀ x : X, IsOpen (Iio x))
    (P : Set X → Set X)
    (hp : ∀ C : Set X, C.Nonempty → ∃ u ∈ C, ∀ z ∈ C, z < u → z ∈ P C)
    (hb : ∀ x ∈ V, a ≤ x → x ∉ W →
      x ∈ O ∧ x ∉ P (ordConnectedComponent O x) ∧ ∀ y ∈ V, x ≤ y → y ∈ O) :
    ∀ᶠ x in 𝓝 a, x ∈ V → a ≤ x → x ∈ W := by
  by_cases he : ∃ x ∈ V, a ≤ x ∧ x ∉ W
  · obtain ⟨x, hx, hax, hw⟩ := he
    obtain ⟨ho, -, h⟩ := hb x hx hax hw
    obtain ⟨u, hu, hub⟩ := hp _ (nonempty_ordConnectedComponent.mpr ho)
    have hau : a < u := lt_of_not_ge fun hua ↦ ha (hu (mem_uIcc_of_ge hua hax))
    filter_upwards [(hl u).mem_nhds hau] with z hz hzv haz
    by_contra hn
    obtain ⟨-, hpz, h'⟩ := hb z hzv haz hn
    have hm : Set.uIcc x z ⊆ O := by
      intro t ht
      have htv := hc.uIcc_subset hx hzv ht
      exact (mem_uIcc.mp ht).elim (fun hm ↦ h t htv hm.1) (fun hm ↦ h' t htv hm.1)
    exact hpz (ordConnectedComponent_eq hm ▸ hub z hm hz)
  exact Eventually.of_forall fun x hx hax ↦ Classical.byContradiction fun h ↦ he ⟨x, hx, hax, h⟩

private theorem BetweenCuts.avoid {S : Set X} (h : BetweenCuts S)
    (hconv : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U)
    (hl : ∀ x : X, IsOpen (Iio x)) (hr : ∀ x : X, IsOpen (Ioi x)) : CanAvoid S := by
  classical
  intro A B ha hb hd
  let O := (A ∪ B)ᶜ
  let C := ordConnectedComponent O
  let L := leftRed A B
  let R := leftRed (X := Xᵒᵈ) A B
  choose P Q hp hq hpq hs hu hv using h.split
  let W (d : Prop) := {x : X | (x ∈ A ∪ B ∧ (x ∈ A) = d) ∨
    (x ∈ O ∧ (x ∈ P (C x) ∨ R x = d) ∧ (x ∈ Q (C x) ∨ L x = d))}
  have near (d : Prop) (a : X) (ha' : a ∈ A ∪ B) (he : (a ∈ A) = d) : a ∈ interior (W d) := by
    obtain ⟨V, hV, hc, hs'⟩ : ∃ V ∈ 𝓝 a, OrdConnected V ∧
        ∀ z ∈ V, z ∈ A ∪ B → (z ∈ A) = d := by
      by_cases hn : a ∈ A
      · obtain ⟨V, hV, hc, ht⟩ := hconv a _ (hb.isOpen_compl.mem_nhds
          (show a ∈ Bᶜ from disjoint_left.mp hd hn))
        exact ⟨V, hV, hc, fun _ hz hz' ↦
          (propext (iff_of_true (hz'.resolve_right (ht hz)) hn)).trans he⟩
      obtain ⟨V, hV, hc, ht⟩ := hconv a _ (ha.isOpen_compl.mem_nhds hn)
      exact ⟨V, hV, hc, fun _ hz _ ↦ (propext (iff_of_false (ht hz) hn)).trans he⟩
    have hav := mem_of_mem_nhds hV
    have hc' : OrdConnected (show Set Xᵒᵈ from V) :=
      ⟨fun _ hz _ hy _ hx ↦ hc.out hy hz ⟨hx.2, hx.1⟩⟩
    have hL (x y : X) (hx : x ∈ V) (hy : y ∈ V) (hf : y ∈ A ∪ B) (hyx : y ≤ x) :
        L x = d := leftRed_near hc hs' hf hy hx hyx hd
    have hR (x y : X) (hx : x ∈ V) (hy : y ∈ V) (hf : y ∈ A ∪ B) (hxy : x ≤ y) :
        R x = d := leftRed_near hc' hs' hf hy hx hxy hd
    have hb' (x : X) (hx : x ∈ V) (hn : x ∉ W d) : x ∈ O :=
      fun hm ↦ hn (.inl ⟨hm, hs' x hx hm⟩)
    have hi : ∀ᶠ x in 𝓝 a, x ∈ V → a ≤ x → x ∈ W d := by
      apply right_bound (O := O) hc (fun h ↦ h ha') hl P hu
      intro x hx hax hn
      have hlx := hL x a hx hav ha' hax
      exact ⟨hb' x hx hn, fun hm ↦ hn (.inr ⟨hb' x hx hn, .inl hm, .inr hlx⟩),
        fun y hy hxy hf ↦ hn (.inr ⟨hb' x hx hn, .inr (hR x y hx hy hf hxy), .inr hlx⟩)⟩
    have hj : ∀ᶠ x in 𝓝 a, x ∈ V → x ≤ a → x ∈ W d := by
      apply right_bound (X := Xᵒᵈ) (O := O) hc' (fun h ↦ h ha') hr Q hv
      intro x hx hxa hn
      have hrx := hR x a hx hav ha' hxa
      refine ⟨hb' x hx hn, fun hm ↦ hn (.inr ⟨hb' x hx hn, .inr hrx, .inl ?_⟩),
        fun y hy hyx hf ↦ hn (.inr ⟨hb' x hx hn, .inr hrx, .inr (hL x y hx hy hf hyx)⟩)⟩
      have e : ordConnectedComponent (α := Xᵒᵈ) O x = C x :=
        dual_ordConnectedComponent (s := O) (x := (show X from x))
      exact (congrArg (fun T : Set X ↦ (show X from x) ∈ Q T) e).mp hm
    apply mem_interior_iff_mem_nhds.mpr
    filter_upwards [hV, hi, hj] with x hx hx' hx''
    exact (le_total a x).elim (hx' hx) (hx'' hx)
  have gap (x : X) (hx : x ∈ O) (d : Prop)
      (hl' : x ∈ P (C x) ∨ R x = d) (hr' : x ∈ Q (C x) ∨ L x = d) :
      x ∈ interior (W d) := by
    obtain ⟨V, hV, hc, ht⟩ := hconv x _ ((ha.union hb).isOpen_compl.mem_nhds hx)
    have hP : ∀ᶠ y in 𝓝 x, y ∈ P (C x) ∨ R x = d :=
      hl'.elim (fun h ↦ Eventually.mono ((hp _).mem_nhds h) fun _ hy ↦ .inl hy)
        (fun h ↦ Eventually.of_forall fun _ ↦ .inr h)
    have hQ : ∀ᶠ y in 𝓝 x, y ∈ Q (C x) ∨ L x = d :=
      hr'.elim (fun h ↦ Eventually.mono ((hq _).mem_nhds h) fun _ hy ↦ .inl hy)
        (fun h ↦ Eventually.of_forall fun _ ↦ .inr h)
    apply mem_interior_iff_mem_nhds.mpr
    filter_upwards [hV, hP, hQ] with y hy hpy hqy
    have hm : Set.uIcc x y ⊆ O := (hc.uIcc_subset (mem_of_mem_nhds hV) hy).trans ht
    have he : C x = C y := ordConnectedComponent_eq hm
    have hl' : L x = L y := propext ⟨leftRed_gap hm, leftRed_gap (by rwa [uIcc_comm])⟩
    have hm' : Set.uIcc (OrderDual.toDual x) (OrderDual.toDual y) ⊆ O := by
      intro t ht
      rcases mem_uIcc.mp ht with h | h
      · exact hm (mem_uIcc_of_ge h.2 h.1)
      · exact hm (mem_uIcc_of_le h.2 h.1)
    have hm'' : Set.uIcc (OrderDual.toDual y) (OrderDual.toDual x) ⊆ O :=
      by rwa [uIcc_comm]
    have hr' : R x = R y :=
      propext ⟨leftRed_gap (X := Xᵒᵈ) hm', leftRed_gap (X := Xᵒᵈ) hm''⟩
    rw [he, hr'] at hpy
    rw [he, hl'] at hqy
    exact .inr ⟨ht hy, hpy, hqy⟩
  have hA : A ⊆ interior (W True) :=
    fun x hx ↦ near _ x (.inl hx) (propext (iff_true_intro hx))
  have hB : B ⊆ interior (W False) :=
    fun x hx ↦ near _ x (.inr hx) (propext (iff_false_intro (disjoint_left.mp hd.symm hx)))
  refine ⟨_, _, isOpen_interior, isOpen_interior, hA, hB,
    Disjoint.mono interior_subset interior_subset (disjoint_left.mpr ?_), ?_⟩
  · rintro x (⟨hx, he⟩ | ⟨hx, hlx, hrx⟩) (⟨hy, hf⟩ | ⟨hy, hly, hry⟩)
    · exact (he.symm.trans hf).mp trivial
    · exact hy hx
    · exact hx hy
    have hpx : x ∈ P (C x) := hlx.elim id fun he ↦
      hly.resolve_right fun hf ↦ (he.symm.trans hf).mp trivial
    exact disjoint_left.mp (hpq _) hpx (hrx.elim id fun he ↦
      hry.resolve_right fun hf ↦ (he.symm.trans hf).mp trivial)
  intro x hx
  by_cases ho : x ∈ A ∪ B
  · exact ho.imp (fun ha ↦ hA ha) (fun hb ↦ hB hb)
  obtain ⟨d, hw⟩ : ∃ d : Prop, x ∈ interior (W d) := by
    rcases hs (C x) hx with h | h
    · exact ⟨L x, gap _ ho _ (.inl h) (.inr rfl)⟩
    exact ⟨R x, gap _ ho _ (.inr rfl) (.inl h)⟩
  by_cases hd : d
  · exact .inl (eq_true hd ▸ hw)
  exact .inr (eq_false hd ▸ hw)

end Order

/-- Two colour classes, each avoidable by a partition between any disjoint closed sets. -/
theorem two_avoidable [h : GeneralizedOrderedSpace X] :
    ∃ S : Set X, CanAvoid S ∧ CanAvoid Sᶜ := by
  obtain ⟨o, ho⟩ := h.out
  obtain ⟨f, hf⟩ := two_colours X
  have aux (S : Set X) (hs : ∀ x ∈ S, ∀ y ∈ S, f x = f y) : CanAvoid S := by
    have hl := SatV1.isOpen_Iio_of_convex_nhds ho
    have hr := SatV1.isOpen_Ioi_of_convex_nhds ho
    exact (between_of_colour hl hr (fun x y hxy ht ↦ hf x y hxy
      (fun z hz ↦ hs z (ht hz) _ (ht ⟨le_rfl, hxy⟩)))).avoid ho hl hr
  exact ⟨{x | f x}, aux _ fun _ hx _ hy ↦ propext (iff_of_true hx hy),
    aux ({x | f x}ᶜ : Set X) fun _ hx _ hy ↦ propext (iff_of_false hx hy)⟩

private theorem CanAvoid.disjoint_cover {m : ℕ} {S : Set X} (h : CanAvoid S)
    {U : Fin m → Set X} (hu : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ V : Fin m → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      S ⊆ (⋃ i, V i) ∧ ∀ x : X, {i : Fin m | x ∈ V i}.ncard ≤ 1 := by
  have : NormalSpace X := ⟨fun A B ha hb hd ↦ by
    obtain ⟨P, Q, hp, hq, ha', hb', hd', -⟩ := h A B ha hb hd
    exact ⟨P, Q, hp, hq, ha', hb', hd'⟩⟩
  obtain ⟨F, hf, hf', hs⟩ := exists_iUnion_eq_closed_subset hu (fun _ ↦ toFinite _) hc
  choose P Q hp hq ha hb hd hcov using fun i ↦ h (F i) (U i)ᶜ (hf' i) (hu i).isClosed_compl
    (disjoint_compl_right.mono_left (hs i))
  let V (i : Fin m) := P i ∩ ⋂ j ∈ Iio i, Q j
  have hh {x : X} {i j : Fin m} (hi : x ∈ V i) (hj : x ∈ V j) : ¬i < j :=
    fun hij ↦ disjoint_left.mp (hd i) hi.1 (mem_iInter₂.mp hj.2 i hij)
  refine ⟨V, fun i ↦ (hp i).inter ((toFinite (Iio i)).isOpen_biInter ?_),
    fun i _ hx ↦ Classical.byContradiction ?_, fun x hx ↦ ?_, fun x ↦ ?_⟩
  · exact fun _ hi ↦ hq _
  · exact fun hn ↦ disjoint_left.mp (hd i) hx.1 (hb i hn)
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (show x ∈ ⋃ i, F i by rw [hf]; trivial)
    obtain ⟨i, hi, hmin⟩ := wellFounded_lt.has_min {i : Fin m | x ∈ P i} ⟨j, ha j hj⟩
    exact mem_iUnion.mpr ⟨i, hi, mem_iInter₂.mpr fun k hk ↦
      (hcov k hx).resolve_left fun h' ↦ hmin _ h' hk⟩
  exact ncard_le_one_iff_subsingleton.mpr fun _ hi _ hj ↦ le_antisymm
    (le_of_not_gt (hh hj hi)) (le_of_not_gt (hh hi hj))

/-- Every finite open cover of a generalized ordered space shrinks to multiplicity at most two. -/
theorem dimAtMostOne [GeneralizedOrderedSpace X] : DimAtMostOneSpace X := by
  obtain ⟨S, hs, ht⟩ := two_avoidable (X := X)
  constructor
  intro m U hu hc
  obtain ⟨V, hv, hv', hS, h₁⟩ := hs.disjoint_cover hu hc
  obtain ⟨W, hw, hw', hT, h₂⟩ := ht.disjoint_cover hu hc
  refine ⟨fun i ↦ V i ∪ W i, fun i ↦ (hv i).union (hw i), fun i ↦ union_subset (hv' i) (hw' i),
    eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · by_cases hx : x ∈ S
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hS hx)
      exact mem_iUnion.mpr ⟨i, .inl hi⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hT hx)
    exact mem_iUnion.mpr ⟨i, .inr hi⟩
  exact (ncard_union_le {i | x ∈ V i} {i | x ∈ W i}).trans (Nat.add_le_add (h₁ x) (h₂ x))

/-- Generalized ordered spaces are weakly infinite-dimensional. -/
theorem weaklyInfiniteDimensional [GeneralizedOrderedSpace X] :
    WeaklyInfiniteDimensionalSpace X := by
  obtain ⟨S, hs, ht⟩ := two_avoidable (X := X)
  constructor
  intro A B h
  let T (n : ℕ) := if n = 0 then S else Sᶜ
  have ha (n : ℕ) : CanAvoid (T n) := by
    unfold T
    split <;> assumption
  choose U V hu hv hf hg hd hc using fun n ↦
    ha n (A n) (B n) (h n).1 (h n).2.1 (h n).2.2
  refine ⟨fun n ↦ (U n ∪ V n)ᶜ, fun n ↦ ⟨((hu n).union (hv n)).isClosed_compl, U n, V n,
    hu n, hv n, hd n, hf n, hg n, (compl_compl _).symm⟩, eq_empty_iff_forall_notMem.mpr ?_⟩
  intro x hx
  exact mem_iInter.mp hx 1 (hc 1 fun hx' ↦ mem_iInter.mp hx 0 (hc 0 hx'))

end TopologyByExample.GeneralizedOrderedSpace

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.OrdinalExamples
section _Consolidated_005

/-!
# Well orders with their order topologies

Initial segments are compact and open. The intervals ending at a point
give a decreasing well-ordered basis. Successors also relate the cardinality
of the space to the size of any dense subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

namespace OrdinalTopologySpace

section Linear

variable [LinearOrder X] [WellFoundedLT X] [OrderTopology X]

private theorem compact_initial (x : X) : IsCompact (Iic x) := by
  have : Nonempty X := ⟨x⟩
  let : OrderBot X := WellFoundedLT.toOrderBot X
  let : ConditionallyCompleteLinearOrderBot X :=
    WellFoundedLT.conditionallyCompleteLinearOrderBot X
  exact Icc_bot (a := x) ▸ isCompact_Icc

private theorem open_initial (x : X) : IsOpen (Iic x) := by
  let : SuccOrder X := SuccOrder.ofLinearWellFoundedLT X
  exact SuccOrder.isOpen_Iic

omit [TopologicalSpace X] [WellFoundedLT X] [OrderTopology X] in
private theorem minimum_singleton {x : X} (h : ¬ ∃ a, a < x) : Iic x = {x} := by
  ext y
  exact ⟨fun hy ↦ le_antisymm hy (le_of_not_gt fun he ↦ h ⟨y, he⟩),
    fun hy ↦ (show y = x from hy).le⟩

private theorem compact_interval (a x : X) : IsCompact (Ioc a x) := by
  have he : Ioc a x = Iic x ∩ (Iic a)ᶜ := by ext; simp [and_comm]
  rw [he]
  exact (compact_initial x).inter_right (open_initial a).isClosed_compl

private theorem left_interval {U : Set X} {x : X} (hu : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, V ⊆ Iic x ∧ ∀ z ∈ V, Icc z x ⊆ U := by
  by_cases hx : ∃ a, a < x
  · obtain ⟨a, ha, hs⟩ := exists_Ioc_subset_of_mem_nhds hu hx
    exact ⟨Ioc a x, (isOpen_Ioi.inter (open_initial x)).mem_nhds ⟨ha, le_rfl⟩,
      Ioc_subset_Iic_self, fun _ hz _ hy ↦ hs ⟨hz.1.trans_le hy.1, hy.2⟩⟩
  · have ho := open_initial x
    rw [minimum_singleton hx] at ho
    refine ⟨{x}, ho.mem_nhds rfl, singleton_subset_iff.mpr le_rfl, ?_⟩
    rintro _ rfl
    simpa using (mem_of_mem_nhds hu)

end Linear

/-- Pull back the order of a subset of the naturals. -/
theorem of_countable_discrete [Countable X] [DiscreteTopology X] : OrdinalTopologySpace X := by
  obtain ⟨f, hi⟩ := Countable.exists_injective_nat X
  let o : LinearOrder X := LinearOrder.lift' f hi
  have hw : WellFoundedLT X := InvImage.wf f wellFounded_lt
  have hd : @DiscreteTopology X (Preorder.topology X) := by
    let : TopologicalSpace X := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro x
    have hf : (Iio x).Finite := (finite_Iio (f x)).preimage hi.injOn
    rw [← show Iic x \ Iio x = {x} by
      ext y
      simp [le_antisymm_iff, and_comm]]
    exact (open_initial x).sdiff hf.isClosed
  exact ⟨o, hw, ⟨DiscreteTopology.eq_bot.trans hd.eq_bot.symm⟩⟩

/-- Left half-open intervals ending at each point are compact open neighbourhoods. -/
theorem compactOpenBasis [h : OrdinalTopologySpace X] : PrespectralSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  let : SuccOrder X := SuccOrder.ofLinearWellFoundedLT X
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ hU ↦ hU.1) fun x U hx ho ↦ ?_⟩
  by_cases hp : ∃ a, a < x
  · obtain ⟨a, ha, hs⟩ := exists_Ioc_subset_of_mem_nhds (ho.mem_nhds hx) hp
    exact ⟨Ioc a x, ⟨SuccOrder.isOpen_Ioc, compact_interval a x⟩, ⟨ha, le_rfl⟩, hs⟩
  · exact ⟨Iic x, ⟨open_initial x, compact_initial x⟩, le_rfl,
      by rwa [minimum_singleton hp, singleton_subset_iff]⟩

/-- Predecessors index a decreasing well-ordered neighbourhood basis. -/
theorem wellBased_of_ordinal [h : OrdinalTopologySpace X] : RadialMore.WellBased X := by
  obtain ⟨o, hw, ht⟩ := h.out
  let : SuccOrder X := SuccOrder.ofLinearWellFoundedLT X
  refine ⟨fun x ↦ ?_⟩
  by_cases hp : ∃ a, a < x
  · have : Nonempty (Iio x) := ⟨⟨hp.choose, hp.choose_spec⟩⟩
    apply RadialMore.based (B := fun a : Iio x ↦ Ioc a.val x)
    refine ⟨hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩, ?_⟩
    · obtain ⟨a, ha, hs⟩ := exists_Ioc_subset_of_mem_nhds hu hp
      exact ⟨⟨a, ha⟩, trivial, hs⟩
    · rintro ⟨a, _, hs⟩
      exact mem_of_superset (SuccOrder.isOpen_Ioc.mem_nhds ⟨a.property, le_rfl⟩) hs
    · exact fun _ _ hab ↦ Ioc_subset_Ioc_left hab
  · have ho := open_initial x
    rw [minimum_singleton hp] at ho
    rw [(isOpen_singleton_iff_nhds_eq_pure _).mp ho]
    exact RadialMore.based_countable _

/-- Every bounded initial segment of a closed discrete subspace is finite. -/
theorem countableExtent [h : OrdinalTopologySpace X] :
    ∀ D : Set X, ¬ D.Countable → ∃ x, AccPt x (𝓟 D) := by
  obtain ⟨o, hw, ht⟩ := h.out
  apply countableExtent_iff.mpr
  intro D hc hd
  let f (x : D) := (D ∩ Iic x.val).ncard
  have hf : StrictMono f := by
    intro x y hxy
    have hfin := ((compact_initial y.val).inter_left hc).finite
      (hd.mono (inter_subset_left (t := Iic y.val)))
    apply ncard_lt_ncard _ hfin
    exact ⟨inter_subset_inter_right D (Iic_subset_Iic.mpr hxy.le),
      fun h ↦ hxy.not_ge (h ⟨y.property, le_rfl⟩).2⟩
  exact hf.injective.countable

/-- Extend a closed set to the left up to the first obstruction from the other set. -/
theorem ultranormal [h : OrdinalTopologySpace X] : UltranormalSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  let U := {x | ∃ a ∈ A, x ≤ a ∧ Icc x a ⊆ Bᶜ}
  have hA : A ⊆ U := fun x hx ↦ ⟨x, hx, le_rfl, by
    rw [Icc_self, singleton_subset_iff]
    exact hd.le_compl_right hx⟩
  have hB : B ⊆ Uᶜ := by
    rintro x hx ⟨a, _, hxa, hs⟩
    exact hs ⟨le_rfl, hxa⟩ hx
  refine ⟨U, ⟨isOpen_compl_iff.mp ?_, ?_⟩, hA, hB⟩
  · apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨V, hv, hle, hs⟩ := left_interval
      (ha.isOpen_compl.mem_nhds (show x ∈ Aᶜ from fun ha' ↦ hx (hA ha')))
    apply mem_of_superset hv
    rintro z hz ⟨a, ha', hza, hsub⟩
    have hxa : x ≤ a := le_of_not_gt fun hax ↦ hs z hz ⟨hza, hax.le⟩ ha'
    exact hx ⟨a, ha', hxa, (Icc_subset_Icc_left (hle hz)).trans hsub⟩
  · apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨a, ha', hxa, hsub⟩
    obtain ⟨V, hv, hle, hs⟩ := left_interval
      (hb.isOpen_compl.mem_nhds (hsub ⟨le_rfl, hxa⟩))
    refine mem_of_superset hv fun z hz ↦ ⟨a, ha', (hle hz).trans hxa, ?_⟩
    intro y hy
    rcases le_total y x with h | h
    · exact hs z hz ⟨hy.1, h⟩
    · exact hsub ⟨h, hy.2⟩

open Cardinals in
/-- All points other than a possible last point have distinct isolated successors. -/
theorem cardinality_of_density [h : OrdinalTopologySpace X] (hD : density X ≤ 𝔠) : #X ≤ 𝔠 := by
  classical
  obtain ⟨o, hw, ht⟩ := h.out
  let : SuccOrder X := SuccOrder.ofLinearWellFoundedLT X
  obtain ⟨D, hd, hn⟩ := (density_le_iff aleph0_le_continuum).mp hD
  have hs (x : X) (hx : ¬ IsMax x) : Order.succ x ∈ D := by
    apply hd.mem_of_isOpen_singleton
    rw [← (Order.covBy_succ_of_not_isMax hx).Ioc_eq]
    exact SuccOrder.isOpen_Ioc
  let f (x : X) : Option D := if hx : IsMax x then none else some ⟨Order.succ x, hs x hx⟩
  have hne (x y : X) (hxy : x < y) : f x ≠ f y := by
    have hx : ¬ IsMax x := not_isMax_iff.mpr ⟨y, hxy⟩
    by_cases hy : IsMax y
    · simp [f, hx, hy]
    intro he
    have heq : Order.succ x = Order.succ y := by simpa [f, hx, hy] using he
    exact (Order.lt_succ_iff_not_isMax.mpr hy).not_ge (heq ▸ Order.succ_le_of_lt hxy)
  have hi : Function.Injective f := by
    intro x y he
    exact le_antisymm (le_of_not_gt fun h' ↦ hne y x h' he.symm)
      (le_of_not_gt fun h' ↦ hne x y h' he)
  apply (mk_le_of_injective hi).trans
  rw [mk_option]
  exact (add_le_add hn (one_le_aleph0.trans aleph0_le_continuum)).trans_eq
    (add_eq_self aleph0_le_continuum)

/-- Countable local bases force every closed initial segment to be countable. -/
theorem locallyCountable [h : OrdinalTopologySpace X] [FirstCountableTopology X] :
    LocallyCountableSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  refine ⟨fun x ↦ ⟨Iic x, (open_initial x).mem_nhds le_rfl, ?_⟩⟩
  refine wellFounded_lt.induction (C := fun x : X ↦ (Iic x).Countable) x fun x ih ↦ ?_
  by_cases hp : ∃ a, a < x
  · obtain ⟨U, ho, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
    choose a ha hs using fun n ↦ exists_Ioc_subset_of_mem_nhds
      ((ho n).2.mem_nhds (ho n).1) hp
    apply ((countable_iUnion fun n ↦ ih (a n) (ha n)).insert x).mono
    intro y hy
    rcases eq_or_ne y x with h | h
    · exact Or.inl h
    obtain ⟨n, _, hn⟩ := hb.toHasBasis.mem_iff.mp
      (isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ ({y} : Set X)ᶜ from Ne.symm h))
    exact Or.inr (mem_iUnion.mpr ⟨n, le_of_not_gt fun he ↦ hn (hs n ⟨he, hy⟩) rfl⟩)
  · rw [minimum_singleton hp]
    exact countable_singleton _

section Tails

variable [LinearOrder X] [WellFoundedLT X] [OrderTopology X]

private theorem bounded (hn : ¬ LindelofSpace X) (f : ℕ → X) : BddAbove (range f) := by
  by_contra h
  apply hn
  have he : ⋃ n, Iic (f n) = Set.univ := by
    apply eq_univ_of_forall
    intro x
    by_contra hx
    apply h
    refine ⟨x, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact le_of_not_ge fun hg ↦ hx (mem_iUnion.mpr ⟨n, hg⟩)
  exact ⟨he ▸ isLindelof_iUnion fun n ↦ (compact_initial (f n)).isLindelof⟩

/-- Every open cover admits a tail whose bounded initial intervals lie in cover members. -/
theorem tail (hn : ¬ LindelofSpace X) (U : Set (Set X)) (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = Set.univ) : ∃ c, ∀ y, ∃ u ∈ U, Ioc c y ⊆ u := by
  have : Nonempty X := by
    by_contra! h
    exact hn inferInstance
  let : OrderBot X := WellFoundedLT.toOrderBot X
  let : ConditionallyCompleteLinearOrderBot X :=
    WellFoundedLT.conditionallyCompleteLinearOrderBot X
  by_contra! h
  choose g hg using h
  let x (n : ℕ) := g^[n] ⊥
  have ste (n : ℕ) : x (n+1) = g (x n) := Function.iterate_succ_apply' _ _ _
  have hu : ∀ y, ∃ u ∈ U, y ∈ u := fun y ↦ mem_sUnion.mp (hc.symm ▸ mem_univ y)
  have lt (n : ℕ) : x n < x (n+1) := by
    rw [ste]
    obtain ⟨u, hU, _⟩ := hu (x n)
    by_contra! he
    exact hg (x n) u hU ((Ioc_eq_empty_of_le he).symm ▸ empty_subset u)
  let s := ⨆ n, x n
  have hx (n : ℕ) : x n ≤ s := le_ciSup (bounded hn x) n
  obtain ⟨u, hU, hsu⟩ := hu s
  obtain ⟨a, ha, hs⟩ := exists_Ioc_subset_of_mem_nhds ((ho u hU).mem_nhds hsu)
    ⟨x 0, (lt 0).trans_le (hx 1)⟩
  obtain ⟨n, hna⟩ := exists_lt_of_lt_ciSup ha
  exact hg (x n) u hU ((Ioc_subset_Ioc hna.le (ste n ▸ hx (n+1))).trans hs)

private theorem subcover (c : X) (U : Set (Set X)) (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = Set.univ) : ∃ F : Set (Set X), F.Finite ∧ Iic c ⊆ ⋃₀ F ∧
      ∀ v ∈ F, IsClopen v ∧ ∃ u ∈ U, v ⊆ u := by
  have : OrdinalTopologySpace X := ⟨inferInstance, inferInstance, inferInstance⟩
  have h (x : X) : ∃ V, IsClopen V ∧ x ∈ V ∧ ∃ u ∈ U, V ⊆ u := by
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hc]; trivial)
    obtain ⟨V, hv, hxv, hs⟩ := compactOpenBasis.isTopologicalBasis
      |>.exists_subset_of_mem_open hx (ho u hu)
    exact ⟨V, ⟨hv.2.isClosed, hv.1⟩, hxv, u, hu, hs⟩
  choose V hv hx hs using h
  obtain ⟨t, -, ht⟩ := (compact_initial c).elim_nhds_subcover V fun x _ ↦
    (hv x).isOpen.mem_nhds (hx x)
  refine ⟨V '' t, t.finite_toSet.image _, ?_, ?_⟩
  · intro x hxc
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hxc)
    exact mem_sUnion.mpr ⟨V i, ⟨i, hi, rfl⟩, hxi⟩
  · rintro _ ⟨i, _, rfl⟩
    exact ⟨hv i, hs i⟩

private theorem tail_clopen (c : X) : IsClopen (Ioi c) :=
  ⟨by simpa using (open_initial c).isClosed_compl, isOpen_Ioi⟩

private theorem strong (hn : ¬ LindelofSpace X) : StronglyCollectionwiseNormalSpace X := by
  constructor
  intro R hr
  choose U ho hx hu using hr
  have hc : ⋃₀ range U = Set.univ := by
    rw [sUnion_range]
    exact iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hx x⟩
  obtain ⟨c, htail⟩ := tail hn (range U) (forall_mem_range.mpr ho) hc
  obtain ⟨F, hf, hsub, hF⟩ := subcover c (range U) (forall_mem_range.mpr ho) hc
  let G := insert (Ioi c) F
  have hG (v : Set X) (hv : v ∈ G) : IsClopen v ∧ ∀ y ∈ v, ∀ z ∈ v, R y z := by
    rcases hv with rfl | hv
    · refine ⟨tail_clopen c, fun y hy z hz ↦ ?_⟩
      obtain ⟨_, ⟨i, rfl⟩, hs⟩ := htail (max y z)
      exact hu i y (hs ⟨hy, le_max_left _ _⟩) z (hs ⟨hz, le_max_right _ _⟩)
    · obtain ⟨hcl, _, ⟨i, rfl⟩, hs⟩ := hF v hv
      exact ⟨hcl, fun y hy z hz ↦ hu i y (hs hy) z (hs hz)⟩
  refine ⟨fun x y ↦ ∀ v ∈ G, x ∈ v ↔ y ∈ v, fun x ↦ ?_, fun x y z hxy hyz ↦ ?_⟩
  · let W := fun v : Set X ↦ {y | x ∈ v ↔ y ∈ v}
    have hw (v : Set X) (hv : v ∈ G) : IsOpen (W v) := by
      by_cases h : x ∈ v
      · simpa [W, h] using (hG v hv).1.isOpen
      · simp only [W, h, false_iff]
        exact (hG v hv).1.isClosed.isOpen_compl
    exact ⟨⋂ v ∈ G, W v, (hf.insert _).isOpen_biInter hw,
      mem_iInter₂.mpr fun _ _ ↦ Iff.rfl, fun _ hy _ hz v hv ↦
        (show x ∈ v ↔ _ from mem_iInter₂.mp hy v hv).symm.trans (mem_iInter₂.mp hz v hv)⟩
  · have hex : ∃ v ∈ G, x ∈ v := by
      rcases le_or_gt x c with h | h
      · obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hsub h)
        exact ⟨v, Or.inr hv, hxv⟩
      · exact ⟨Ioi c, Or.inl rfl, h⟩
    obtain ⟨v, hv, hxv⟩ := hex
    exact (hG v hv).2 x hxv z ((hyz v hv).mp ((hxy v hv).mp hxv))

private theorem shrink_tail (U : Set (Set X)) (c : X)
    (ht : ∀ y, ∃ u ∈ U, Ioc c y ⊆ u) :
    ∃ W : Set X → Set X, (∀ u ∈ U, IsClopen (W u) ∧ W u ⊆ u) ∧
      ∀ x > c, ∃ u ∈ U, x ∈ W u := by
  classical
  by_cases h : ∃ u ∈ U, Ioi c ⊆ u
  · obtain ⟨u, hu, hs⟩ := h
    refine ⟨fun v ↦ if v = u then Ioi c else ∅, fun v _ ↦ ?_, fun x hx ↦ ⟨u, hu, ?_⟩⟩
    · dsimp only
      split
      · subst v
        exact ⟨tail_clopen c, hs⟩
      · exact ⟨isClopen_empty, empty_subset _⟩
    · simpa using hx
  have hmiss (u : U) : (Ioi c \ u.val).Nonempty :=
    not_subset.mp fun he ↦ h ⟨u.val, u.property, he⟩
  choose m hm hmin using fun u ↦ wellFounded_lt.has_min _ (hmiss u)
  have hub (y : X) : ∃ u : U, y < m u := by
    obtain ⟨u, hu, hs⟩ := ht y
    exact ⟨⟨u, hu⟩, lt_of_not_ge fun hle ↦ (hm ⟨u, hu⟩).2 (hs ⟨(hm ⟨u, hu⟩).1, hle⟩)⟩
  have next (b : X) : ∃ u : U, b < m u ∧ ∀ v : U, b < m v → m u ≤ m v := by
    obtain ⟨v, hv⟩ := hub b
    obtain ⟨_, ⟨⟨u, rfl⟩, hbu⟩, hs⟩ := wellFounded_lt.has_min (range m ∩ Ioi b)
      ⟨m v, ⟨v, rfl⟩, hv⟩
    exact ⟨u, hbu, fun w hw ↦ le_of_not_gt (hs _ ⟨⟨w, rfl⟩, hw⟩)⟩
  choose g hg hleast using next
  let a (b : range m) := (g b.val).val
  have hlt (b d : range m) (hbd : b < d) : a b ≠ a d := by
    intro he
    have hle : m (g b.val) ≤ d.val := by
      obtain ⟨v, hv⟩ := d.property
      exact hv ▸ hleast b.val v (hv.symm ▸ hbd)
    rw [show g b.val = g d.val from Subtype.ext he] at hle
    exact (hg d.val).not_ge hle
  have hi : Function.Injective a := fun b d he ↦ le_antisymm
    (le_of_not_gt fun h' ↦ hlt d b h' he.symm) (le_of_not_gt fun h' ↦ hlt b d h' he)
  let W (u : Set X) := if h : u ∈ range a then Ioc c h.choose.val else ∅
  have hw (b : range m) : W (a b) = Ioc c b.val := by
    unfold W
    rw [dite_eq_left (mem_range_self _)]
    exact congrArg (fun d : range m ↦ Ioc c d.val) (hi (mem_range_self b).choose_spec)
  refine ⟨W, fun u _ ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hu : u ∈ range a
    · obtain ⟨b, rfl⟩ := hu
      rw [hw]
      refine ⟨(tail_clopen c).inter ⟨isClosed_Iic, open_initial _⟩, fun y hy ↦ ?_⟩
      exact by_contra fun he ↦ hmin (g b.val) y ⟨hy.1, he⟩ (hy.2.trans_lt (hg b.val))
    · unfold W
      rw [dite_eq_right hu]
      exact ⟨isClopen_empty, empty_subset _⟩
  · obtain ⟨u, hu⟩ := hub x
    let b : range m := ⟨m u, mem_range_self _⟩
    exact ⟨a b, (g b.val).property, by rw [hw]; exact ⟨hx, hu.le⟩⟩

private theorem shrink (hn : ¬ LindelofSpace X) : ShrinkingSpace X := by
  constructor
  intro U ho hc
  obtain ⟨c, ht⟩ := tail hn U ho hc
  obtain ⟨F, hf, hsub, hF⟩ := subcover c U ho hc
  obtain ⟨W, hw, hcov⟩ := shrink_tail U c ht
  let V (u : Set X) := ⋃ v ∈ {v ∈ F | v ⊆ u}, v
  have hv (u : Set X) : IsClopen (V u) :=
    ⟨(hf.sep _).isClosed_biUnion fun v hv ↦ (hF v hv.1).1.isClosed,
      isOpen_biUnion fun v hv ↦ (hF v hv.1).1.isOpen⟩
  refine ⟨fun u ↦ V u ∪ W u, fun u hu ↦ ?_, fun x ↦ ?_⟩
  · have he := (hv u).union (hw u hu).1
    rw [he.isClosed.closure_eq]
    exact ⟨he.isOpen, union_subset (iUnion₂_subset fun v hv ↦ hv.2) (hw u hu).2⟩
  · rcases le_or_gt x c with h | h
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hsub h)
      obtain ⟨u, hu, hs⟩ := (hF v hv).2
      exact ⟨u, hu, Or.inl (mem_iUnion₂.mpr ⟨v, ⟨hv, hs⟩, hxv⟩)⟩
    · obtain ⟨u, hu, hxu⟩ := hcov x h
      exact ⟨u, hu, Or.inr hxu⟩

end Tails

/-- Assign clopen intervals to selected members on the tail. -/
theorem shrinking [h : OrdinalTopologySpace X] : ShrinkingSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  by_cases hn : LindelofSpace X
  · exact shrinking_of_normal_paracompact
  exact shrink hn

/-- A diagonal neighbourhood covers the square of a tail in the non-Lindelöf case. -/
theorem stronglyCollectionwise [h : OrdinalTopologySpace X] :
    StronglyCollectionwiseNormalSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  by_cases hn : LindelofSpace X
  · have : FullyT4Space X := fullyT4Space_of_normalSpace_of_paracompactSpace
    exact strongCollectionwise_of_fullyT4
  exact strong hn

section Cozero

private def Covers (U S : Set X) : Prop :=
  ∃ V, IsCozero V ∧ Disjoint U V ∧ S ⊆ closure (U ∪ V)

private theorem enlarge {U S T : Set X} (h : Covers U S) (ht : IsClopen T)
    (hd : Disjoint U T) : Covers U (S ∪ T) := by
  obtain ⟨V, hv, hdv, hs⟩ := h
  have hc : IsCozero (V ∪ T) := by
    rw [← sUnion_pair]
    exact isCozero_sUnion ((countable_singleton T).insert V) (by
      rintro A (rfl | h)
      · exact hv
      · obtain rfl : A = T := h
        exact clopen_zero ht.compl)
  exact ⟨V ∪ T, hc, disjoint_union_right.mpr ⟨hdv, hd⟩, union_subset
    (hs.trans (closure_mono (union_subset_union_right _ subset_union_left)))
    (subset_union_right.trans (subset_union_right.trans subset_closure))⟩

private theorem combine {ι : Type*} [Countable ι] {U S : Set X} (A : ι → Set X)
    (h : ∀ i, Covers U (A i)) (hs : ∀ x ∈ S, x ∈ closure U ∨ ∃ i, x ∈ A i) : Covers U S := by
  choose V hv hd hsub using h
  refine ⟨⋃ i, V i, ?_, disjoint_iUnion_right.mpr hd, fun x hx ↦ ?_⟩
  · rw [← sUnion_range]
    exact isCozero_sUnion (countable_range V) (forall_mem_range.mpr hv)
  rcases hs x hx with hu | ⟨i, hi⟩
  · exact closure_mono subset_union_left hu
  · exact closure_mono (union_subset_union_right _ (subset_iUnion V i)) (hsub i hi)

variable [LinearOrder X] [WellFoundedLT X] [OrderTopology X]
variable {U : Set X} {G : ℕ → Set X}

private theorem cover_initial (ho : IsOpen U) (hG : ∀ n, IsOpen (G n))
    (he : Uᶜ = ⋂ n, G n) (x : X) : Covers U (Iic x) := by
  let : SuccOrder X := SuccOrder.ofLinearWellFoundedLT X
  refine wellFounded_lt.induction (C := fun x : X ↦ Covers U (Iic x)) x fun x ih ↦ ?_
  have h0 : Covers U ∅ :=
    ⟨∅, clopen_zero isClopen_empty.compl, disjoint_empty _, empty_subset _⟩
  by_cases hp : ∃ a, a < x
  · have step (a : X) (ha : a < x) : Iic x = Iic a ∪ Ioc a x := by
      ext y
      exact ⟨fun h ↦ (le_or_gt y a).imp_right fun h' ↦ ⟨h', h⟩,
        fun h ↦ h.elim (fun h' ↦ le_trans h' ha.le) (·.2)⟩
    by_cases hx : x ∈ U
    · obtain ⟨a, ha, hs⟩ := exists_Ioc_subset_of_mem_nhds (ho.mem_nhds hx) hp
      rw [step a ha]
      obtain ⟨V, hv, hd, hs'⟩ := ih a ha
      exact ⟨V, hv, hd, union_subset hs' (hs.trans (subset_union_left.trans subset_closure))⟩
    by_cases hc : x ∈ closure U
    · have hxG : ∀ n, x ∈ G n := mem_iInter.mp (he ▸ (show x ∈ Uᶜ from hx))
      choose a ha hs using fun n ↦ exists_Ioc_subset_of_mem_nhds
        ((hG n).mem_nhds (hxG n)) hp
      apply combine (fun n ↦ Iic (a n)) (fun n ↦ ih _ (ha n))
      intro y hy
      rcases lt_or_eq_of_le hy with h | rfl
      · obtain ⟨u, hu, hu'⟩ := mem_closure_iff.mp hc (Ioc y x)
          SuccOrder.isOpen_Ioc ⟨h, le_rfl⟩
        right
        by_contra! hle
        have huG : u ∈ ⋂ n, G n :=
          mem_iInter.mpr fun n ↦ hs n ⟨(lt_of_not_ge (hle n)).trans hu.1, hu.2⟩
        exact (show u ∈ Uᶜ from he.symm ▸ huG) hu'
      · exact Or.inl hc
    · obtain ⟨a, ha, hs⟩ := exists_Ioc_subset_of_mem_nhds
        (isClosed_closure.isOpen_compl.mem_nhds hc) hp
      rw [step a ha]
      exact enlarge (ih _ ha) ((tail_clopen a).inter ⟨isClosed_Iic, open_initial x⟩)
        (disjoint_compl_right.mono subset_closure hs)
  · rw [minimum_singleton hp]
    by_cases hx : x ∈ U
    · obtain ⟨V, hv, hd, -⟩ := h0
      exact ⟨V, hv, hd, singleton_subset_iff.mpr (subset_closure (Or.inl hx))⟩
    have ho' := open_initial x
    rw [minimum_singleton hp] at ho'
    simpa using enlarge h0 ⟨isClosed_singleton, ho'⟩ (disjoint_singleton_right.mpr hx)

private theorem cover_all (ho : IsOpen U) (hG : ∀ n, IsOpen (G n)) (he : Uᶜ = ⋂ n, G n) :
    Covers U Set.univ := by
  have h := cover_initial ho hG he
  by_cases hn : LindelofSpace X
  · obtain ⟨r, hr, hcover⟩ := (isLindelof_univ (X := X)).elim_countable_subcover
      Iic open_initial
      (fun x _ ↦ mem_iUnion.mpr ⟨x, le_rfl⟩)
    have : Countable r := hr
    apply combine (fun i : r ↦ Iic i.val) (fun i ↦ h i.val)
    intro x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hcover hx)
    exact Or.inr ⟨⟨i, hi⟩, hxi⟩
  by_cases hu : ∃ c, Ioi c ⊆ U
  · obtain ⟨c, hc⟩ := hu
    obtain ⟨V, hv, hd, hs⟩ := h c
    exact ⟨V, hv, hd, fun x _ ↦ (le_or_gt x c).elim (fun hx ↦ hs hx)
      (fun hx ↦ subset_closure (Or.inl (hc hx)))⟩
  have all (n : ℕ) : ∃ c, Ioi c ⊆ G n := by
    have hc : ⋃₀ ({U, G n} : Set (Set X)) = Set.univ := by
      rw [sUnion_pair]
      exact eq_univ_of_forall fun x ↦ (em (x ∈ U)).imp_right fun hx ↦
        mem_iInter.mp (he ▸ (show x ∈ Uᶜ from hx)) n
    obtain ⟨c, ht⟩ := tail hn _ (by simp [ho, hG]) hc
    obtain ⟨d, hd, hd'⟩ := not_subset.mp (show ¬ Ioi c ⊆ U from fun hs ↦ hu ⟨c, hs⟩)
    refine ⟨c, fun y hy ↦ ?_⟩
    obtain ⟨v, hv, hs⟩ := ht (max y d)
    rcases hv with rfl | hv
    · exact (hd' (hs ⟨hd, le_max_right _ _⟩)).elim
    · obtain rfl : v = G n := hv
      exact hs ⟨hy, le_max_left _ _⟩
  choose c hc using all
  obtain ⟨b, hb⟩ := bounded hn c
  have hs : Ioi b ⊆ Uᶜ := by
    rw [he]
    exact subset_iInter fun n ↦ (Ioi_subset_Ioi (hb (mem_range_self n))).trans (hc n)
  simpa using enlarge (h b) (tail_clopen b) (disjoint_compl_right.mono_right hs)

end Cozero

/-- The exterior of a cozero set admits a relatively dense cozero subset. -/
theorem cozeroComplemented_of_ordinal [h : OrdinalTopologySpace X] : CozeroComplementedSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  constructor
  intro U hu
  have ho := hu.isOpen
  obtain ⟨f, hf, he⟩ := hu
  obtain ⟨G, hG, he'⟩ := (show IsGδ Uᶜ from
    he ▸ IsGδ.preimage hf (isClosed_singleton.isGδ)).eq_iInter_nat
  obtain ⟨V, hv, hd, hs⟩ := cover_all ho hG he'
  exact ⟨V, hv, hd, fun x ↦ hs (mem_univ x)⟩

end OrdinalTopologySpace

/-- Clopen separators give a disjoint refinement of every finite open cover. -/
theorem dimAtMostOne_of_ultranormal [h : UltranormalSpace X] : DimAtMostOneSpace X := by
  have : NormalSpace X := normal_of_ultranormal
  refine ⟨(PolishSpaces.coveringDimLe_zero_of_clopen_separators ?_).mono (Nat.zero_le 1)⟩
  intro f
  obtain ⟨V, hv, h₀, h₁⟩ := h.out (f ⁻¹' {0}) (f ⁻¹' {1})
    (isClosed_singleton.preimage f.continuous) (isClosed_singleton.preimage f.continuous)
    (Disjoint.preimage f (disjoint_singleton.mpr zero_ne_one))
  exact ⟨V, hv, fun _ hx ↦ h₀ hx, fun _ hx ↦ h₁ hx⟩


/-- On a countable trace a well-ordered local basis always reduces to a countable one. -/
theorem alpha_one_of_wellBased [h : RadialMore.WellBased X] : Alpha.Space .one X := by
  classical
  apply Alpha.of_countably_generated
  intro x s hs
  by_cases hn : (𝓝 x).IsCountablyGenerated
  · infer_instance
  have chooseU (y : s) : ∃ U ∈ 𝓝 x, ∀ V ∈ 𝓝 x, y.val ∈ U → y.val ∈ V := by
    by_cases hy : ∀ V ∈ 𝓝 x, y.val ∈ V
    · exact ⟨univ, univ_mem, fun V hv _ ↦ hy V hv⟩
    push Not at hy
    obtain ⟨V, hv, hy⟩ := hy
    exact ⟨V, hv, fun _ _ he ↦ (hy he).elim⟩
  choose U hu hv using chooseU
  have : Countable s := hs
  have hb : (𝓝[s] x).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ (⋂ y, U y) ∩ s) := by
    apply hasBasis_iff.mpr
    intro V
    rw [mem_nhdsWithin_iff_exists_mem_nhds_inter]
    refine ⟨?_, fun ⟨_, _, hs'⟩ ↦ ⟨_, RadialMore.inter (h.out x) hn hu, hs'⟩⟩
    rintro ⟨W, hw, hs'⟩
    exact ⟨(), trivial, fun y hy ↦ hs' ⟨hv ⟨y, hy.2⟩ W hw (mem_iInter.mp hy.1 _), hy.2⟩⟩
  exact hb.isCountablyGenerated

/-- The existing closed ordinal at the successor of the continuum is well ordered. -/
theorem ClosedOrdinalCPlus.ordinal : OrdinalTopologySpace ClosedOrdinalCPlus.Space :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- The initial ordinal of a cardinal, with its order topology. -/
def InitialOrdinal (κ : Cardinal.{0}) : Type := κ.ord.ToType

namespace InitialOrdinal

instance (κ : Cardinal.{0}) : LinearOrder (InitialOrdinal κ) :=
  inferInstanceAs (LinearOrder κ.ord.ToType)

instance (κ : Cardinal.{0}) : WellFoundedLT (InitialOrdinal κ) :=
  inferInstanceAs (WellFoundedLT κ.ord.ToType)

instance (κ : Cardinal.{0}) : TopologicalSpace (InitialOrdinal κ) :=
  Preorder.topology (InitialOrdinal κ)

instance (κ : Cardinal.{0}) : OrderTopology (InitialOrdinal κ) := ⟨rfl⟩

/-- The canonical order witnesses the ordinal space property. -/
theorem ordinal {κ : Cardinal.{0}} : OrdinalTopologySpace (InitialOrdinal κ) :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- The initial ordinal of a cardinal has exactly that cardinality. -/
theorem cardinality {κ : Cardinal.{0}} : #(InitialOrdinal κ) = κ := mk_ord_toType κ

/-- The successor of the power-set cardinal strictly exceeds it. -/
theorem above : ¬ #(InitialOrdinal (Order.succ (2 ^ 𝔠))) ≤ 2 ^ 𝔠 := by
  rw [cardinality]
  exact (Order.lt_succ _).not_ge

/-- The initial ordinal of the power-set cardinal is inhabited. -/
theorem power_nonempty : Nonempty (InitialOrdinal (2 ^ 𝔠)) := by
  change Nonempty (2 ^ Cardinal.continuum.{0} : Cardinal).ord.ToType
  rw [Ordinal.nonempty_toType_iff, ne_eq, ord_eq_zero]
  exact (continuum_pos.trans (cantor 𝔠)).ne'

/-- Its cardinal successor is inhabited as well. -/
theorem successor_nonempty : Nonempty (InitialOrdinal (Order.succ (2 ^ 𝔠))) := by
  change Nonempty (Order.succ (2 ^ Cardinal.continuum.{0} : Cardinal)).ord.ToType
  rw [Ordinal.nonempty_toType_iff, ne_eq, ord_eq_zero]
  exact ((continuum_pos.trans (cantor 𝔠)).trans (Order.lt_succ _)).ne'

end InitialOrdinal

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.UltraOrder
section _Consolidated_006

/-!
# Ordering an ultrametrizable space

Refine a nested ball partition while preserving two marked endpoints of
each piece. Discrete orders on the children allow cuts at the endpoints
of neighbouring pieces, making every piece open in the lexicographic
order even if the original metric is incomplete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

universe u

namespace TopologyByExample.UltraOrder

private def Near (A : Type*) [LinearOrder A] :=
  (∀ a b : A, a < b → ∃ p, p < b ∧ ∀ x, x < b → x ≤ p) ∧
  (∀ a b : A, a < b → ∃ p, a < p ∧ ∀ x, a < x → p ≤ x)

private theorem near_discrete (A : Type*) [LinearOrder A] [PredOrder A] [SuccOrder A] : Near A :=
  ⟨fun _ b h ↦ ⟨Order.pred b, Order.pred_lt_of_not_isMin h.not_isMin,
    fun _ ↦ Order.le_pred_of_lt⟩, fun a _ h ↦ ⟨Order.succ a,
    Order.lt_succ_of_not_isMax h.not_isMax, fun _ ↦ Order.succ_le_of_lt⟩⟩

open Sum Sum.Lex in
private theorem near_sum {A B : Type*} [LinearOrder A] [LinearOrder B]
    [NoMaxOrder A] [NoMinOrder B] (ha : Near A) (hb : Near B) : Near (A ⊕ₗ B) := by
  constructor
  · rintro a (b | b) h
    · obtain ⟨c, hc⟩ : ∃ c, c < b := by
        rcases a with a | a
        · exact ⟨a, inl_lt_inl_iff.mp h⟩
        exact (not_inr_lt_inl h).elim
      obtain ⟨p, hp, he⟩ := ha.1 _ _ hc
      refine ⟨toLex (inl p), inl_lt_inl_iff.mpr hp, ?_⟩
      rintro (x | x) hx
      · exact inl_le_inl_iff.mpr (he x (inl_lt_inl_iff.mp hx))
      exact (not_inr_lt_inl hx).elim
    obtain ⟨_, hc⟩ := exists_lt b
    obtain ⟨p, hp, he⟩ := hb.1 _ _ hc
    refine ⟨toLex (inr p), inr_lt_inr_iff.mpr hp, ?_⟩
    rintro (x | x) hx
    · exact inl_le_inr _ _
    exact inr_le_inr_iff.mpr (he x (inr_lt_inr_iff.mp hx))
  rintro (a | a) b h
  · obtain ⟨_, hc⟩ := exists_gt a
    obtain ⟨p, hp, he⟩ := ha.2 _ _ hc
    refine ⟨toLex (inl p), inl_lt_inl_iff.mpr hp, ?_⟩
    rintro (x | x) hx
    · exact inl_le_inl_iff.mpr (he x (inl_lt_inl_iff.mp hx))
    exact inl_le_inr _ _
  obtain ⟨c, hc⟩ : ∃ c, a < c := by
    rcases b with b | b
    · exact (not_inr_lt_inl h).elim
    exact ⟨b, inr_lt_inr_iff.mp h⟩
  obtain ⟨p, hp, he⟩ := hb.2 _ _ hc
  refine ⟨toLex (inr p), inr_lt_inr_iff.mpr hp, ?_⟩
  rintro (x | x) hx
  · exact (not_inr_lt_inl hx).elim
  exact inr_le_inr_iff.mpr (he x (inr_lt_inr_iff.mp hx))

private theorem near_int (A : Type*) [LinearOrder A] : Near (A ×ₗ ℤ) := by
  constructor
  · intro _ b _
    refine ⟨toLex ((ofLex b).1, (ofLex b).2 - 1),
      Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, sub_one_lt _⟩), fun x h ↦ ?_⟩
    rcases Prod.Lex.lt_iff.mp h with hl | ⟨he, hl⟩
    · exact Prod.Lex.le_iff.mpr (Or.inl hl)
    exact Prod.Lex.le_iff.mpr (Or.inr ⟨he, Int.le_sub_one_of_lt hl⟩)
  intro a _ _
  refine ⟨toLex ((ofLex a).1, (ofLex a).2 + 1),
    Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, lt_add_one _⟩), fun x h ↦ ?_⟩
  rcases Prod.Lex.lt_iff.mp h with hl | ⟨he, hl⟩
  · exact Prod.Lex.le_iff.mpr (Or.inl hl)
  exact Prod.Lex.le_iff.mpr (Or.inr ⟨he, Int.add_one_le_of_lt hl⟩)

private def Arranged {A : Type*} (l r : A) : Prop :=
  ∃ _ : LinearOrder A, Near A ∧ (∀ x, l ≤ x) ∧ (∀ x, x ≤ r)

private theorem transport {A B : Type*} [LinearOrder B] [BoundedOrder B] (e : A ≃ B)
    (hn : Near B) (l r : A) (h : l = r → Subsingleton A) : Arranged l r := by
  classical
  let f := e.trans (Equiv.swap (e l) ⊥)
  have fl : f l = ⊥ := Equiv.swap_apply_left _ _
  let g := f.trans (Equiv.swap (f r) ⊤)
  have gr : g r = ⊤ := Equiv.swap_apply_left _ _
  have gl : g l = ⊥ := by
    by_cases he : l = r
    · have := h he
      exact f.symm.injective.subsingleton.elim _ _
    have hn : f l ≠ f r := fun htt ↦ he (f.injective htt)
    change Equiv.swap (f r) ⊤ (f l) = ⊥
    rw [Equiv.swap_apply_of_ne_of_ne hn (fun ht ↦ hn (le_antisymm
      (fl.trans_le bot_le) (le_top.trans_eq ht.symm))), fl]
  let o := LinearOrder.lift' g g.injective
  refine ⟨o, ⟨?_, ?_⟩, fun x ↦ gl.trans_le bot_le,
    fun x ↦ show g x ≤ g r from le_top.trans_eq gr.symm⟩
  · intro a b h
    obtain ⟨p, hp, hs⟩ := hn.1 (g a) (g b) h
    obtain ⟨c, rfl⟩ := g.surjective p
    exact ⟨c, hp, fun x ↦ hs (g x)⟩
  intro a b h
  obtain ⟨p, hp, hs⟩ := hn.2 (g a) (g b) h
  obtain ⟨c, rfl⟩ := g.surjective p
  exact ⟨c, hp, fun x ↦ hs (g x)⟩

open Cardinal in
private theorem arrange {A : Type*} (l r : A) (h : l = r → Subsingleton A) : Arranged l r := by
  classical
  cases finite_or_infinite A with
  | inl hf =>
    let := Fintype.ofFinite A
    have : Nonempty A := ⟨l⟩
    have : NeZero (Fintype.card A) := ⟨Fintype.card_ne_zero⟩
    exact transport (Fintype.equivFin A) (near_discrete _) l r h
  | inr hi =>
    let : LinearOrder A := linearOrderOfSTO WellOrderingRel
    let B := ℕ ⊕ₗ ((A ×ₗ ℤ) ⊕ₗ ℕᵒᵈ)
    have he : #B = #A := by
      change #(ℕ ⊕ ((A × ℤ) ⊕ ℕ)) = #A
      have ha := aleph0_le_mk A
      simp only [mk_sum, mk_prod, mk_nat, mk_int, lift_aleph0, lift_uzero,
        mul_eq_left ha ha aleph0_ne_zero, add_eq_left ha ha, add_eq_right ha ha]
    obtain ⟨e⟩ := Cardinal.eq.mp he.symm
    exact transport e (near_sum (near_discrete ℕ)
      (near_sum (near_int A) (near_discrete ℕᵒᵈ))) l r h

variable {X : Type u}

/-- Prescribed endpoints and immediate neighbours on an arbitrary set.
The endpoints may coincide only in the singleton case. -/
theorem prescribed {A : Type*} (l r : A) (h : l = r → Subsingleton A) :
    ∃ _ : LinearOrder A, (∀ x, l ≤ x) ∧ (∀ x, x ≤ r) ∧
      (∀ a b : A, a < b → ∃ p, p < b ∧ ∀ x, x < b → x ≤ p) ∧
      (∀ a b : A, a < b → ∃ p, a < p ∧ ∀ x, a < x → p ≤ x) := by
  obtain ⟨o, hn, hl, hr⟩ := arrange l r h
  exact ⟨o, hl, hr, hn⟩

private structure Cell (X : Type u) where
  region : Set X
  lo : X
  hi : X
  left : lo ∈ region
  right : hi ∈ region
  sep : lo = hi → region.Subsingleton

private theorem mark (S : Set X) (hs : S.Nonempty) (a b : X)
    (he : a ∈ S → b ∈ S → S.Subsingleton) :
    ∃ C : Cell X, C.region = S ∧ (a ∈ S → C.lo = a) ∧ (b ∈ S → C.hi = b) := by
  obtain ⟨x, hx⟩ := hs
  rcases S.subsingleton_or_nontrivial with h | h
  · exact ⟨⟨S, x, x, hx, hx, fun _ ↦ h⟩, rfl, fun ha ↦ h hx ha, fun hb ↦ h hx hb⟩
  by_cases ha : a ∈ S
  · obtain ⟨y, hy, hn⟩ := h.exists_ne a
    exact ⟨⟨S, a, y, ha, hy, fun e ↦ (hn e.symm).elim⟩, rfl, fun _ ↦ rfl,
      fun hb ↦ (h.not_subsingleton (he ha hb)).elim⟩
  by_cases hb : b ∈ S
  · obtain ⟨y, hy, hn⟩ := h.exists_ne b
    exact ⟨⟨S, y, b, hy, hb, fun e ↦ (hn e).elim⟩, rfl, fun h ↦ (ha h).elim, fun _ ↦ rfl⟩
  obtain ⟨y, hy, hn⟩ := h.exists_ne x
  exact ⟨⟨S, y, x, hy, hx, fun e ↦ (hn e).elim⟩, rfl, fun h ↦ (ha h).elim,
    fun h ↦ (hb h).elim⟩

private structure Split (P : Cell X) where
  I : Type u
  [ord : LinearOrder I]
  idx : X → I
  part : I → Cell X
  inside : ∀ i x, x ∈ (part i).region ↔ x ∈ P.region ∧ idx x = i
  low : ∀ i, idx P.lo ≤ i
  high : ∀ i, i ≤ idx P.hi
  left : (part (idx P.lo)).lo = P.lo
  right : (part (idx P.hi)).hi = P.hi
  near : Near I

attribute [local instance] Split.ord

private structure Basis (X : Type u) [TopologicalSpace X] where
  B : X → ℕ → Set X
  base : ∀ x, (𝓝 x).HasBasis (fun _ ↦ True) (B x)
  mono : ∀ x, Antitone (B x)
  eq : ∀ x y n, y ∈ B x n → B x n = B y n
  op : ∀ x n, IsOpen (B x n)

variable [TopologicalSpace X]

private theorem Basis.self (D : Basis X) (x n) : x ∈ D.B x n :=
  mem_of_mem_nhds ((D.base x).mem_of_mem trivial)

private theorem Basis.refine [T1Space X] (D : Basis X) (n : ℕ) (P : Cell X) :
    ∃ s : Split P, (IsOpen P.region → ∀ i, IsOpen (s.part i).region) ∧
      ∀ i x, x ∈ (s.part i).region → (s.part i).region ⊆ D.B x n := by
  classical
  obtain ⟨k, hkn, hsep⟩ : ∃ k ≥ n, D.B P.lo k = D.B P.hi k → P.region.Subsingleton := by
    by_cases h : P.lo = P.hi
    · exact ⟨n, le_rfl, fun _ ↦ P.sep h⟩
    obtain ⟨j, _, hj⟩ := (D.base P.lo).mem_iff.mp (isOpen_compl_singleton.mem_nhds h)
    exact ⟨max n j, le_max_left _ _, fun he ↦
      (hj (D.mono P.lo (le_max_right _ _) (he.symm ▸ D.self P.hi _)) rfl).elim⟩
  let F := (fun x ↦ D.B x k) '' P.region
  let idx (x) : F := if h : x ∈ P.region then ⟨_, x, h, rfl⟩ else ⟨_, P.lo, P.left, rfl⟩
  have idx_eq (x) (hx : x ∈ P.region) : (idx x).val = D.B x k := by simp [idx, hx]
  let S (i : F) := P.region ∩ i.val
  have he (i : F) (x) : x ∈ S i ↔ x ∈ P.region ∧ idx x = i := by
    constructor
    · rintro ⟨hx, hx'⟩
      refine ⟨hx, Subtype.ext ((idx_eq _ hx).trans ?_)⟩
      obtain ⟨y, _, hy⟩ := i.property
      change D.B y k = i.val at hy
      exact (D.eq y x k (by rw [hy]; exact hx')).symm.trans hy
    rintro ⟨hx, rfl⟩
    exact ⟨hx, (idx_eq x hx).symm ▸ D.self x _⟩
  have hn (i : F) : (S i).Nonempty := by
    obtain ⟨x, hx, hh⟩ := i.property
    exact ⟨x, hx, hh ▸ D.self x k⟩
  have hsub (h : idx P.lo = idx P.hi) : P.region.Subsingleton :=
    hsep ((idx_eq _ P.left).symm.trans ((congrArg Subtype.val h).trans (idx_eq _ P.right)))
  have hs (i) (hl : P.lo ∈ S i) (hr : P.hi ∈ S i) : (S i).Subsingleton :=
    fun _ hx _ hy ↦ hsub (((he i _).mp hl).2.trans ((he i _).mp hr).2.symm) hx.1 hy.1
  choose C hc hl hr using fun i ↦ mark _ (hn i) P.lo P.hi (hs i)
  obtain ⟨o, hlow, hhigh, hnear⟩ := prescribed (idx P.lo) (idx P.hi) fun h ↦ by
    constructor
    intro i j
    obtain ⟨x, hx⟩ := hn i
    obtain ⟨y, hy⟩ := hn j
    exact ((he i x).mp hx).2.symm.trans
      ((congrArg idx (hsub h hx.1 hy.1)).trans ((he j y).mp hy).2)
  let s : Split P := {
    I := F
    ord := o
    idx := idx
    part := C
    inside := fun i x ↦ by rw [hc, he]
    low := hlow
    high := hhigh
    left := hl _ ((he _ _).mpr ⟨P.left, rfl⟩)
    right := hr _ ((he _ _).mpr ⟨P.right, rfl⟩)
    near := hnear }
  refine ⟨s, ?_, ?_⟩
  · intro hp i
    change IsOpen (C i).region
    rw [hc]
    obtain ⟨x, _, hx⟩ := i.property
    exact hp.inter (hx ▸ D.op x k)
  intro i x hx
  change x ∈ (C i).region at hx
  change (C i).region ⊆ _
  rw [hc] at hx ⊢
  obtain ⟨y, _, hy⟩ := i.property
  change D.B y k = i.val at hy
  have hxy : x ∈ D.B y k := by rw [hy]; exact hx.2
  exact inter_subset_right.trans (by rw [← hy, D.eq y x k hxy]; exact D.mono x hkn)

private structure BallTree (D : Basis X) where
  root : Cell X
  full : root.region = univ
  step : ∀ _ : ℕ, ∀ P : Cell X, Split P
  op : ∀ n P, IsOpen P.region → ∀ i, IsOpen ((step n P).part i).region
  small : ∀ n P i x, x ∈ ((step n P).part i).region → ((step n P).part i).region ⊆ D.B x n

namespace BallTree


private def cell {D : Basis X} (T : BallTree D) : ℕ → X → Cell X
  | 0, _ => T.root
  | n+1, x => (T.step n (cell T n x)).part ((T.step n (cell T n x)).idx x)

private theorem mem {D : Basis X} (T : BallTree D) (n : ℕ) (x : X) : x ∈ (cell T n x).region := by
  induction n with
  | zero => simp [cell, T.full]
  | succ n ih => exact ((T.step _ _).inside _ _).mpr ⟨ih, rfl⟩

private theorem nesting {D : Basis X} (T : BallTree D) (x : X) :
    Antitone fun n ↦ (cell T n x).region := by
  apply antitone_nat_of_succ_le
  intro n y hy
  exact (((T.step n (cell T n x)).inside _ y).mp hy).1

private theorem same {D : Basis X} (T : BallTree D) (n : ℕ) (x y : X)
    (h : y ∈ (cell T n x).region) :
    cell T n y = cell T n x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨hy, he⟩ :=
      ((T.step n (cell T n x)).inside ((T.step n (cell T n x)).idx x) y).mp h
    rw [cell, cell, ih hy, he]

private theorem earlier {D : Basis X} (T : BallTree D) {n m : ℕ} {x y}
    (hle : n ≤ m) (he : cell T m x = cell T m y) :
    cell T n x = cell T n y :=
  same T n y x (nesting T y hle (show x ∈ (cell T m y).region from he ▸ mem T m x))

private theorem index_eq {D : Basis X} (T : BallTree D) {n : ℕ} {P : Cell X} {x y : X}
    (hx : cell T n x = P) (h : cell T (n + 1) x = cell T (n + 1) y) :
    (T.step n P).idx x = (T.step n P).idx y := by
  have hy : y ∈ (cell T (n + 1) x).region := h.symm ▸ mem T _ y
  rw [cell, hx] at hy
  exact (((T.step _ _).inside _ _).mp hy).2.symm

private def Before {D : Basis X} (T : BallTree D) (x y : X) : Prop :=
  ∃ n P, cell T n x = P ∧ cell T n y = P ∧ (T.step n P).idx x < (T.step n P).idx y

private theorem trich {D : Basis X} (T : BallTree D) [T1Space X] (x y : X)
    (h : ¬ Before T x y) (k : ¬ Before T y x) : x = y := by
  have e (n) : cell T n x = cell T n y := by
    induction n with
    | zero => rfl
    | succ n ih =>
      have he : (T.step n (cell T n y)).idx x = (T.step n (cell T n y)).idx y :=
        le_antisymm (le_of_not_gt fun he ↦ k ⟨n, _, rfl, ih, he⟩)
          (le_of_not_gt fun he ↦ h ⟨n, _, ih, rfl, he⟩)
      rw [cell, cell, ih, he]
  by_contra hn
  obtain ⟨n, _, hs⟩ := (D.base x).mem_iff.mp (isOpen_compl_singleton.mem_nhds hn)
  have hs' : (cell T (n + 1) x).region ⊆ D.B x n :=
    T.small n _ _ x (mem T (n + 1) x)
  exact hs (hs' ((e _).symm ▸ mem T _ y)) rfl

private theorem transitive {D : Basis X} (T : BallTree D) (x y z : X)
    (h : Before T x y) (k : Before T y z) : Before T x z := by
  obtain ⟨n, P, hx, hy, h⟩ := h
  obtain ⟨m, Q, hy', hz, k⟩ := k
  rcases lt_trichotomy n m with hnm | rfl | hmn
  · have e := earlier T (Nat.succ_le_of_lt hnm) (hy'.trans hz.symm)
    exact ⟨n, P, hx, (earlier T n.le_succ e).symm.trans hy, h.trans_eq (index_eq T hy e)⟩
  · rw [← hy, hy'] at h
    exact ⟨n, Q, (hx.trans hy.symm).trans hy', hz, h.trans k⟩
  have e := earlier T (Nat.succ_le_of_lt hmn) (hx.trans hy.symm)
  have he := (earlier T m.le_succ e).trans hy'
  exact ⟨m, Q, he, hz, (index_eq T he e).trans_lt k⟩

private theorem mark_stays {D : Basis X} (T : BallTree D)
    {n : ℕ} {P : Cell X} {x : X} (hx : cell T n x = P) (m : ℕ) (hm : n ≤ m) :
    (cell T m P.lo).lo = P.lo ∧ (cell T m P.hi).hi = P.hi := by
  subst P
  induction m, hm using Nat.le_induction with
  | base =>
    rw [same T n x _ (cell T n x).left, same T n x _ (cell T n x).right]
    exact ⟨rfl, rfl⟩
  | succ m hm ih =>
    constructor
    · rw [cell]
      exact (congrArg (fun a ↦ ((T.step m (cell T m (cell T n x).lo)).part
        ((T.step m (cell T m (cell T n x).lo)).idx a)).lo) ih.1.symm).trans
          ((T.step _ _).left.trans ih.1)
    rw [cell]
    exact (congrArg (fun a ↦ ((T.step m (cell T m (cell T n x).hi)).part
      ((T.step m (cell T m (cell T n x).hi)).idx a)).hi) ih.2.symm).trans
        ((T.step _ _).right.trans ih.2)

private theorem bounds {D : Basis X} (T : BallTree D) [LinearOrder X]
    (hlt : ∀ a b, a < b ↔ Before T a b)
    {n : ℕ} {P : Cell X} {x : X} (hx : cell T n x = P) : P.lo ≤ x ∧ x ≤ P.hi := by
  constructor
  · apply le_of_not_gt
    intro h
    obtain ⟨m, Q, he, he', hm⟩ := (hlt _ _).mp h
    rcases lt_or_ge m n with hmn | hmn
    · have heq : cell T n P.lo = P := by
        subst P
        exact same T _ _ _ (cell T n x).left
      exact hm.ne (index_eq T he (earlier T (Nat.succ_le_of_lt hmn) (hx.trans heq.symm)))
    have hh := (mark_stays T hx m hmn).1
    rw [he'] at hh
    exact hm.not_ge ((congrArg (T.step m Q).idx hh.symm).trans_le ((T.step m Q).low _))
  apply le_of_not_gt
  intro h
  obtain ⟨m, Q, he, he', hm⟩ := (hlt _ _).mp h
  rcases lt_or_ge m n with hmn | hmn
  · have heq : cell T n P.hi = P := by
      subst P
      exact same T _ _ _ (cell T n x).right
    exact hm.ne (index_eq T he (earlier T (Nat.succ_le_of_lt hmn) (heq.trans hx.symm)))
  have hh := (mark_stays T hx m hmn).2
  rw [he] at hh
  exact hm.not_ge (((T.step m Q).high _).trans_eq (congrArg (T.step m Q).idx hh))

private theorem cell_open {D : Basis X} (T : BallTree D) (n : ℕ) (x : X) :
    IsOpen (cell T n x).region := by
  induction n with
  | zero => simp [cell, T.full]
  | succ n ih => exact T.op _ _ ih _

private theorem rays {D : Basis X} (T : BallTree D) [LinearOrder X]
    (hlt : ∀ a b, a < b ↔ Before T a b) :
    ‹TopologicalSpace X› ≤ Preorder.topology X := by
  apply le_generateFrom_iff_subset_isOpen.mpr
  rintro _ ⟨x, rfl | rfl⟩
  · apply isOpen_iff_forall_mem_open.mpr
    intro y hy
    obtain ⟨n, P, hx, hy, he⟩ := (hlt x y).mp hy
    refine ⟨_, ?_, cell_open T (n + 1) y, mem T _ _⟩
    intro z hz
    have h := (same T _ _ _ hz).symm
    exact (hlt x z).mpr ⟨n, P, hx, (earlier T n.le_succ h).symm.trans hy,
      he.trans_eq (index_eq T hy h)⟩
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  obtain ⟨n, P, hy, hx, he⟩ := (hlt y x).mp hy
  refine ⟨_, ?_, cell_open T (n + 1) y, mem T _ _⟩
  intro z hz
  have h := same T _ _ _ hz
  have hz' := (earlier T n.le_succ h).trans hy
  exact (hlt z x).mpr ⟨n, P, hz', hx, (index_eq T hz' h).trans_lt he⟩

private theorem cuts {D : Basis X} (T : BallTree D) [LinearOrder X]
    (hlt : ∀ a b, a < b ↔ Before T a b)
    {n : ℕ} {P : Cell X} {x : X} (hx : cell T n x = P)
    (i : (T.step n P).I) (y : X) (hy : cell T n y = P) :
    (((T.step n P).part i).hi < y ↔ i < (T.step n P).idx y) ∧
    (y < ((T.step n P).part i).lo ↔ (T.step n P).idx y < i) := by
  let s := T.step n P
  let C := s.part i
  have sub {z} (hz : z ∈ C.region) : cell T n z = P ∧ s.idx z = i := by
    obtain ⟨hz, he⟩ := (s.inside i z).mp hz
    exact ⟨(same T n x z (hx.symm ▸ hz)).trans hx, he⟩
  obtain ⟨ha, hai⟩ := sub C.left
  obtain ⟨hb, hbi⟩ := sub C.right
  have same_bounds (h : s.idx y = i) : C.lo ≤ y ∧ y ≤ C.hi :=
    bounds T hlt (n := n+1) (by rw [cell, hy]; exact congrArg s.part h)
  change (C.hi < y ↔ i < s.idx y) ∧ (y < C.lo ↔ s.idx y < i)
  constructor
  · constructor
    · intro h
      rcases lt_trichotomy i (s.idx y) with he | he | he
      · exact he
      · exact (h.not_ge (same_bounds he.symm).2).elim
      exact (h.not_gt ((hlt _ _).mpr ⟨n, P, hy, hb, he.trans_eq hbi.symm⟩)).elim
    exact fun h ↦ (hlt _ _).mpr ⟨n, P, hb, hy, hbi.trans_lt h⟩
  constructor
  · intro h
    rcases lt_trichotomy (s.idx y) i with he | he | he
    · exact he
    · exact (h.not_ge (same_bounds he).1).elim
    exact (h.not_gt ((hlt _ _).mpr ⟨n, P, ha, hy, hai.trans_lt he⟩)).elim
  exact fun h ↦ (hlt _ _).mpr ⟨n, P, hy, ha, h.trans_eq hai.symm⟩

private theorem order_open {D : Basis X} (T : BallTree D) [LinearOrder X]
    (hlt : ∀ a b, a < b ↔ Before T a b) (n : ℕ) (x : X) :
    IsOpen[Preorder.topology X] (cell T n x).region := by
  induction n with
  | zero =>
    rw [cell, T.full]
    exact @isOpen_univ X (Preorder.topology X)
  | succ n ih =>
    let P := cell T n x
    let s := T.step n P
    let i := s.idx x
    have hx : cell T n x = P := rfl
    obtain ⟨U, hu, hl⟩ : ∃ U : Set X, IsOpen[Preorder.topology X] U ∧
        ∀ y, cell T n y = P → (y ∈ U ↔ i ≤ s.idx y) := by
      by_cases h : ∃ j, j < i
      · obtain ⟨j, hj⟩ := h
        obtain ⟨k, hk, hp⟩ := s.near.1 j i hj
        refine ⟨Ioi (s.part k).hi, isOpen_generateFrom_of_mem ⟨_, Or.inl rfl⟩, fun y hy ↦ ?_⟩
        exact ((cuts T hlt hx k y hy).1).trans
          ⟨fun h ↦ le_of_not_gt fun e ↦ h.not_ge (hp _ e), fun h ↦ hk.trans_le h⟩
      exact ⟨univ, @isOpen_univ X (Preorder.topology X), fun y _ ↦
        iff_of_true trivial (le_of_not_gt fun he ↦ h ⟨_, he⟩)⟩
    obtain ⟨V, hv, hr⟩ : ∃ V : Set X, IsOpen[Preorder.topology X] V ∧
        ∀ y, cell T n y = P → (y ∈ V ↔ s.idx y ≤ i) := by
      by_cases h : ∃ j, i < j
      · obtain ⟨j, hj⟩ := h
        obtain ⟨k, hk, hp⟩ := s.near.2 i j hj
        refine ⟨Iio (s.part k).lo, isOpen_generateFrom_of_mem ⟨_, Or.inr rfl⟩, fun y hy ↦ ?_⟩
        exact ((cuts T hlt hx k y hy).2).trans
          ⟨fun h ↦ le_of_not_gt fun e ↦ h.not_ge (hp _ e), fun h ↦ h.trans_lt hk⟩
      exact ⟨univ, @isOpen_univ X (Preorder.topology X), fun y _ ↦
        iff_of_true trivial (le_of_not_gt fun he ↦ h ⟨_, he⟩)⟩
    have he : (cell T (n + 1) x).region = P.region ∩ (U ∩ V) := by
      ext y
      change y ∈ (s.part i).region ↔ y ∈ P.region ∧ y ∈ U ∧ y ∈ V
      rw [s.inside]
      refine and_congr_right fun hy ↦ ?_
      have hy' : cell T n y = P := same T n x y hy
      rw [hl y hy', hr y hy']
      exact ⟨fun h ↦ ⟨h.ge, h.le⟩, fun h ↦ le_antisymm h.2 h.1⟩
    rw [he]
    exact (Preorder.topology X).isOpen_inter _ _ ih
      ((Preorder.topology X).isOpen_inter _ _ hu hv)

private theorem order [T1Space X] {D : Basis X} (T : BallTree D) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  classical
  have : IsStrictTotalOrder X (Before T) := {
    irrefl := by
      rintro _ ⟨_, _, _, _, h⟩
      exact lt_irrefl _ h
    trans := transitive T
    trichotomous := trich T }
  let ord := linearOrderOfSTO (Before T)
  have hlt : ∀ a b, a < b ↔ Before T a b := fun _ _ ↦ Iff.rfl
  refine ⟨ord, ⟨le_antisymm (rays T hlt) ?_⟩⟩
  intro W hw
  rw [@isOpen_iff_forall_mem_open X (Preorder.topology X)]
  intro x hx
  obtain ⟨n, _, hs⟩ := (D.base x).mem_iff.mp (hw.mem_nhds hx)
  exact ⟨_, (T.small n _ _ x (mem T (n + 1) x)).trans hs,
    order_open T hlt (n + 1) x, mem T (n + 1) x⟩

end BallTree

/-- Every ultrametrizable space admits a linear order inducing the given topology. -/
theorem linearlyOrderable [UltrametrizableSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    let o : LinearOrder X := linearOrderOfSTO WellOrderingRel
    exact ⟨o, ⟨Subsingleton.elim _ _⟩⟩
  | inr hn =>
    have : MetrizableSpace X := metrizable_of_ultrametrizable
    obtain ⟨B, hb, hm, he, ho⟩ := UltrametrizableSpace.ballBasis (X := X)
    let D : Basis X := ⟨B, hb, hm, he, ho⟩
    obtain ⟨x⟩ := hn
    obtain ⟨P, hp⟩ : ∃ P : Cell X, P.region = univ := by
      rcases (univ : Set X).subsingleton_or_nontrivial with h | ⟨a, ha, b, hb, h⟩
      · exact ⟨⟨univ, x, x, trivial, trivial, fun _ ↦ h⟩, rfl⟩
      exact ⟨⟨univ, a, b, ha, hb, fun e ↦ (h e).elim⟩, rfl⟩
    choose step op small using D.refine
    exact BallTree.order (D := D) ⟨P, hp, step, op, small⟩

end TopologyByExample.UltraOrder

end

end _Consolidated_006
