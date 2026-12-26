/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.Compactness.Paracompact
public import TopologyByExample.Theorems.SparseTwin062
import TopologyByExample.Theorems.Paracompactness

/-!
# Locally constant choices of members of open covers

A space has locally constant refinements if for every open cover there is a locally constant map
that sends each point to a member of the cover containing it. This property passes to closed
subspaces, and it implies paracompactness and subparacompactness.

The second part gives an example. Let `F a` be filters on a set `D`. A set `V` of finite subsets of
`D × A` is open if for each `g ∈ V` and each `a` we have `insert (d, a) g ∈ V` for `F a`-almost all
`d`. This space has locally constant refinements: we remove superfluous pairs from a finite set as
long as possible, and the result does not depend on the order.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.LocallyConstantRefinement

/-- Each open cover has a locally constant choice of members that contain the given point. -/
def HasLCRefinements (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ r : X → Set X, IsLocallyConstant r ∧ ∀ x, r x ∈ 𝒰 ∧ x ∈ r x

namespace HasLCRefinements

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

theorem of_isClosedEmbedding (h : HasLCRefinements X) {i : Y → X} (hi : IsClosedEmbedding i) :
    HasLCRefinements Y := by
  intro 𝒰 hU hc
  obtain ⟨r, hr, hr'⟩ := h {V | IsOpen V ∧ (i ⁻¹' V ∈ 𝒰 ∨ Disjoint V (range i))} (fun V hV ↦ hV.1)
    (eq_univ_of_forall fun x ↦ by
      by_cases hx : x ∈ range i
      · obtain ⟨y, rfl⟩ := hx
        obtain ⟨U, hUU, hyU⟩ := mem_sUnion.1 (hc.symm ▸ mem_univ y)
        obtain ⟨V, hV, rfl⟩ := hi.isOpen_iff.1 (hU U hUU)
        exact ⟨V, ⟨hV, Or.inl hUU⟩, hyU⟩
      · exact ⟨(range i)ᶜ, ⟨hi.isClosed_range.isOpen_compl, Or.inr disjoint_compl_left⟩, hx⟩)
  refine ⟨fun y ↦ i ⁻¹' r (i y), (hr.comp_continuous hi.continuous).comp (i ⁻¹' ·), fun y ↦
    ⟨?_, (hr' (i y)).2⟩⟩
  rcases (hr' (i y)).1.2 with h1 | h1
  · exact h1
  · exact (disjoint_left.1 h1 (hr' (i y)).2 ⟨y, rfl⟩).elim

theorem paracompactSpace (h : HasLCRefinements X) : ParacompactSpace X := by
  refine paracompactSpace_iff_sets.2 fun 𝒰 hU hc ↦ ?_
  obtain ⟨r, hr, hr'⟩ := h 𝒰 hU hc
  refine ⟨range fun x ↦ r ⁻¹' {r x}, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact hr.isOpen_fiber _
  · exact eq_univ_of_forall fun x ↦ ⟨_, ⟨x, rfl⟩, rfl⟩
  · intro x
    refine ⟨r ⁻¹' {r x}, (hr.isOpen_fiber _).mem_nhds rfl, (finite_singleton
      (⟨r ⁻¹' {r x}, x, rfl⟩ : range fun x ↦ r ⁻¹' {r x})).subset ?_⟩
    rintro ⟨_, y, rfl⟩ ⟨z, hz, hz'⟩
    refine Subtype.ext ?_
    change r ⁻¹' {r y} = r ⁻¹' {r x}
    rw [← show r z = r y from hz, show r z = r x from hz']
  · rintro _ ⟨x, rfl⟩
    refine ⟨r x, (hr' x).1, fun y hy ↦ ?_⟩
    rw [← show r y = r x from hy]
    exact (hr' y).2

theorem sigmaDiscreteClosedRefinable (h : HasLCRefinements X) :
    SigmaDiscreteClosedRefinable X := by
  intro 𝒰 hU hc
  obtain ⟨r, hr, hr'⟩ := h 𝒰 hU hc
  let q : X → X := fun x ↦ rangeSplitting r ⟨r x, x, rfl⟩
  have hq (x : X) : r (q x) = r x := apply_rangeSplitting r _
  have hq' {x y : X} (h : r x = r y) : q x = q y := congrArg (rangeSplitting r) (Subtype.ext h)
  refine ⟨fun _ ↦ X, fun _ x ↦ q ⁻¹' {x}, fun _ ↦ ⟨fun x ↦ ⟨r ⁻¹' {r x}, hr.isOpen_fiber _, rfl,
    ?_⟩, fun x ↦ ⟨?_, r x, (hr' x).1, fun y hy ↦ ?_⟩⟩, ?_⟩
  · rintro i j ⟨y, hy, hyi⟩ ⟨z, hz, hzj⟩
    rw [← show q y = i from hyi, ← show q z = j from hzj]
    exact hq' ((show r y = r x from hy).trans (show r z = r x from hz).symm)
  · have : IsLocallyConstant q := (IsLocallyConstant.iff_eventually_eq q).2 fun x ↦ by
      filter_upwards [(hr.isOpen_fiber (r x)).mem_nhds rfl] with y hy using hq' hy
    exact this.isClosed_fiber x
  · rw [← show q y = x from hy, hq]
    exact (hr' y).2
  · exact eq_univ_of_forall fun x ↦ mem_iUnion₂.2 ⟨0, q x, rfl⟩

end HasLCRefinements

/-- Subparacompactness passes to closed subspaces. -/
theorem sigmaDiscreteClosedRefinable_of_isClosedEmbedding {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] (h : SigmaDiscreteClosedRefinable X) {i : Y → X}
    (hi : IsClosedEmbedding i) : SigmaDiscreteClosedRefinable Y := by
  intro 𝒰 hU hc
  obtain ⟨ι, F, hF, hF'⟩ := h {V | IsOpen V ∧ (i ⁻¹' V ∈ 𝒰 ∨ Disjoint V (range i))}
    (fun V hV ↦ hV.1) (eq_univ_of_forall fun x ↦ by
      by_cases hx : x ∈ range i
      · obtain ⟨y, rfl⟩ := hx
        obtain ⟨U, hUU, hyU⟩ := mem_sUnion.1 (hc.symm ▸ mem_univ y)
        obtain ⟨V, hV, rfl⟩ := hi.isOpen_iff.1 (hU U hUU)
        exact ⟨V, ⟨hV, Or.inl hUU⟩, hyU⟩
      · exact ⟨(range i)ᶜ, ⟨hi.isClosed_range.isOpen_compl, Or.inr disjoint_compl_left⟩, hx⟩)
  refine ⟨fun n ↦ {j : ι n // (i ⁻¹' F n j).Nonempty}, fun n j ↦ i ⁻¹' F n j.val,
    fun n ↦ ⟨fun y ↦ ?_, fun ⟨j, y, hy⟩ ↦ ⟨((hF n).2 j).1.preimage hi.continuous, ?_⟩⟩,
    eq_univ_of_forall fun y ↦ ?_⟩
  · obtain ⟨W, hW, hyW, h1⟩ := (hF n).1 (i y)
    refine ⟨i ⁻¹' W, hW.preimage hi.continuous, hyW, ?_⟩
    rintro j k ⟨a, ha, ha'⟩ ⟨b, hb, hb'⟩
    exact Subtype.ext (h1 _ _ ⟨_, ha, ha'⟩ ⟨_, hb, hb'⟩)
  · obtain ⟨V, ⟨-, hV⟩, hj⟩ := ((hF n).2 j).2
    refine ⟨i ⁻¹' V, hV.resolve_right fun h ↦ disjoint_left.1 h (hj hy) ⟨y, rfl⟩,
      preimage_mono hj⟩
  · obtain ⟨n, j, hj⟩ := mem_iUnion₂.1 (hF'.symm ▸ mem_univ (i y))
    exact mem_iUnion₂.2 ⟨n, ⟨j, y, hj⟩, hj⟩

section FinsetSpace

variable {D A : Type*} (F : A → Filter D)

/-- The finite subsets of `D × A`, with a topology that is given by the filters `F a`. -/
def FinsetSpace (_F : A → Filter D) : Type _ := Finset (D × A)

/-- The underlying finite set. -/
def FinsetSpace.out {F : A → Filter D} (g : FinsetSpace F) : Finset (D × A) := g

/-- A set is open if it contains almost all one-point extensions of its members. -/
instance : TopologicalSpace (FinsetSpace F) where
  IsOpen V := ∀ g : Finset (D × A), g ∈ (V : Set (Finset (D × A))) → ∀ a, ∀ᶠ d in F a,
    ∀ h : Finset (D × A), (∀ p, p ∈ h ↔ p = (d, a) ∨ p ∈ g) → h ∈ (V : Set (Finset (D × A)))
  isOpen_univ _ _ _ := Eventually.of_forall fun _ _ _ ↦ mem_univ _
  isOpen_inter U V hU hV g hg a := by
    filter_upwards [hU g hg.1 a, hV g hg.2 a] with d h1 h2 h hh
    exact ⟨h1 h hh, h2 h hh⟩
  isOpen_sUnion S hS g := by
    rintro ⟨U, hU, hg⟩ a
    filter_upwards [hS U hU g hg a] with d h1 h hh
    exact ⟨U, hU, h1 h hh⟩

variable {F}

theorem isOpen_iff [DecidableEq (D × A)] {V : Set (FinsetSpace F)} : IsOpen V ↔
    ∀ g : Finset (D × A), g ∈ (V : Set (Finset (D × A))) → ∀ a, ∀ᶠ d in F a,
      insert (d, a) g ∈ (V : Set (Finset (D × A))) := by
  refine forall₃_congr fun g hg a ↦ eventually_congr (Eventually.of_forall fun d ↦
    ⟨fun h ↦ h _ fun p ↦ Finset.mem_insert, fun h h' hh ↦ ?_⟩)
  rwa [show h' = insert (d, a) g from Finset.ext fun p ↦ (hh p).trans Finset.mem_insert.symm]

theorem t2Space (hF : ∀ a d, ∀ᶠ d' in F a, d' ≠ d) : T2Space (FinsetSpace F) := by
  classical
  have hcl (p : D × A) : IsClopen {g : FinsetSpace F | p ∈ g.out} := by
    refine ⟨⟨isOpen_iff.2 fun g hg a ↦ ?_⟩, isOpen_iff.2 fun g hg a ↦
      Eventually.of_forall fun d ↦ Finset.mem_insert_of_mem hg⟩
    filter_upwards [hF a p.1] with d hd h
    rcases Finset.mem_insert.1 (show p ∈ insert (d, a) g from h) with h | h
    · exact hd (congrArg Prod.fst h).symm
    · exact hg h
  refine ⟨fun g h hgh ↦ ?_⟩
  obtain ⟨p, hp⟩ : ∃ p, ¬ (p ∈ g.out ↔ p ∈ h.out) := by
    by_contra! hcon
    exact hgh (Finset.ext hcon)
  by_cases hg : p ∈ g.out
  · exact ⟨_, _, (hcl p).isOpen, (hcl p).compl.isOpen, hg, fun h' ↦ hp ⟨fun _ ↦ h', fun _ ↦ hg⟩,
      disjoint_compl_right⟩
  · refine ⟨_, _, (hcl p).compl.isOpen, (hcl p).isOpen, hg, ?_, disjoint_compl_left⟩
    by_contra h'
    exact hp ⟨fun h ↦ (hg h).elim, fun h ↦ (h' h).elim⟩

variable [DecidableEq (D × A)]

/-- The pairs that may be removed. -/
private def Good (U : Finset (D × A) → Set (Finset (D × A))) (h : Finset (D × A)) (y : D × A) :
    Prop :=
  ∀ e ⊆ h, ∀ g ⊆ e, e ∈ U g → insert y e ∈ U g

private theorem Good.mono {U : Finset (D × A) → Set (Finset (D × A))} {h k : Finset (D × A)}
    {y : D × A} (hy : Good U h y) (hk : k ⊆ h) : Good U k y := fun e he ↦ hy e (he.trans hk)

open Classical in
/-- Removal of superfluous pairs. -/
private noncomputable def red (U : Finset (D × A) → Set (Finset (D × A))) (f : Finset (D × A)) :
    Finset (D × A) :=
  if h : ∃ y ∈ f, Good U (f.erase y) y then red U (f.erase h.choose) else f
termination_by f.card
decreasing_by exact Finset.card_erase_lt_of_mem h.choose_spec.1

private theorem red_insert (U : Finset (D × A) → Set (Finset (D × A))) (n : ℕ) :
    ∀ (f : Finset (D × A)) (y : D × A), f.card = n → y ∉ f → Good U f y →
      red U (insert y f) = red U f := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro f y hf hy hg
    have hex : ∃ z ∈ insert y f, Good U ((insert y f).erase z) z :=
      ⟨y, Finset.mem_insert_self _ _, by rwa [Finset.erase_insert hy]⟩
    rw [red, dite_eq_left hex]
    obtain ⟨h1, h2⟩ := hex.choose_spec
    generalize hex.choose = z at h1 h2
    by_cases hzy : z = y
    · rw [hzy, Finset.erase_insert hy]
    · have hzf : z ∈ f := (Finset.mem_insert.1 h1).resolve_left hzy
      have he : (insert y f).erase z = insert y (f.erase z) :=
        Finset.erase_insert_of_ne (Ne.symm hzy)
      rw [he] at h2 ⊢
      have hc : (f.erase z).card < n := hf ▸ Finset.card_erase_lt_of_mem hzf
      rw [ih _ hc (f.erase z) y rfl (fun h ↦ hy (Finset.mem_of_mem_erase h))
        (hg.mono (Finset.erase_subset _ _)),
        ← ih _ hc (f.erase z) z rfl (Finset.notMem_erase _ _)
        (h2.mono (Finset.subset_insert _ _)), Finset.insert_erase hzf]

private theorem red_spec (U : Finset (D × A) → Set (Finset (D × A))) (hU : ∀ g, g ∈ U g) (n : ℕ) :
    ∀ f : Finset (D × A), f.card = n → red U f ⊆ f ∧ f ∈ U (red U f) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro f hf
    rw [red]
    split_ifs with h
    · obtain ⟨h1, h2⟩ := h.choose_spec
      generalize h.choose = z at h1 h2
      obtain ⟨h3, h4⟩ := ih _ (hf ▸ Finset.card_erase_lt_of_mem h1) (f.erase z) rfl
      refine ⟨h3.trans (Finset.erase_subset _ _), ?_⟩
      have := h2 _ Subset.rfl _ h3 h4
      rwa [Finset.insert_erase h1] at this
    · exact ⟨Subset.rfl, hU f⟩

omit [DecidableEq (D × A)] in
theorem hasLCRefinements (hF : ∀ a d, ∀ᶠ d' in F a, d' ≠ d) :
    HasLCRefinements (FinsetSpace F) := by
  classical
  intro 𝒰 hU hc
  have h1 (g : FinsetSpace F) : ∃ U ∈ 𝒰, g ∈ U := mem_sUnion.1 (hc.symm ▸ mem_univ g)
  choose U hUU hgU using h1
  let U' : Finset (D × A) → Set (Finset (D × A)) := U
  refine ⟨fun f ↦ U (red U' f), ?_, fun f ↦ ⟨hUU _, (red_spec U' hgU _ f rfl).2⟩⟩
  have hr : IsLocallyConstant (fun f : FinsetSpace F ↦ (red U' f : Finset (D × A))) := by
    refine fun s ↦ isOpen_iff.2 fun f hf a ↦ ?_
    have h2 : ∀ᶠ d in F a, Good U' f (d, a) := by
      have : ∀ᶠ d in F a, ∀ e ∈ f.powerset, ∀ g ∈ e.powerset, e ∈ U' g →
          insert (d, a) e ∈ U' g := by
        refine (Filter.eventually_all_finset _).2 fun e _ ↦
          (Filter.eventually_all_finset _).2 fun g _ ↦ ?_
        by_cases he : e ∈ U' g
        · filter_upwards [isOpen_iff.1 (hU _ (hUU g)) e he a] with d hd _ using hd
        · exact Eventually.of_forall fun _ h ↦ (he h).elim
      filter_upwards [this] with d hd e he g hg
      exact hd e (Finset.mem_powerset.2 he) g (Finset.mem_powerset.2 hg)
    have h3 : ∀ᶠ d in F a, (d, a) ∉ f := by
      have := (Filter.eventually_all_finset f).2 fun p (_ : p ∈ f) ↦ hF a p.1
      filter_upwards [this] with d hd h
      exact hd _ h rfl
    filter_upwards [h2, h3] with d h4 h5
    change red U' (insert (d, a) f) ∈ s
    rw [red_insert U' _ f _ rfl h5 h4]
    exact hf
  exact hr.comp U

end FinsetSpace

end TopologyByExample.OpenProblems.Resolved.LocallyConstantRefinement
