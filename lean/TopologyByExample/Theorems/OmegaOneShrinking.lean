/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ShrinkingLemma
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Refinements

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
