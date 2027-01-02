/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.UniversalCodes

/-!
# Discrete sequence spaces as tests for universal Baireness

A map into Baire space is coded by successive refinements of nonempty open
sets in its domain. One more refinement decides one more coordinate. For
any countable collection of dense open requirements on codes, the original
map lifts continuously on a residual set to codes meeting all requirements.
This gives the discrete sequence tests of Elekes and Pálfy, Claim 4.4.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace PiNat

namespace TopologyByExample.OpenProblems.CondensedTopology

namespace DiscreteTests

variable {Y ι : Type} [TopologicalSpace Y] [TopologicalSpace ι] [DiscreteTopology ι]

/-- A branch and the number of its entries specified so far. -/
private abbrev Word (ι : Type) := (ℕ → ι) × ℕ

private def pieces (Y : Type) [TopologicalSpace Y] :=
  {U : Set Y | IsOpen U ∧ U.Nonempty}

/-- Choose a basic cylinder contained in a given open neighbourhood. -/
private theorem exists_cylinder {a : ℕ → ι} {V : Set (ℕ → ι)} (hv : IsOpen V) (ha : a ∈ V) :
    ∃ n, cylinder a n ⊆ V := by
  obtain ⟨_, ⟨b, n, rfl⟩, hb, h⟩ :=
    (isTopologicalBasis_cylinders (fun _ ↦ ι)).exists_subset_of_mem_open ha hv
  exact ⟨n, (mem_cylinder_iff_eq.mp hb).symm ▸ h⟩

/-- A tree on the alphabet of subsets of the original domain, with the
discrete topology. A branch determines a sequence of output values. -/
private theorem exists_tree [Nonempty Y] [TopologicalSpace (Set Y)] [DiscreteTopology (Set Y)]
    {f : Y → ℕ → ℕ} (hf : Continuous f) :
    ∃ (T : Word (Set Y) → Set Y) (g : (ℕ → Set Y) → ℕ → ℕ), Continuous g ∧
      (∀ a, T (a, 0) = univ) ∧ (∀ q, IsOpen (T q)) ∧
      (∀ (q : Word (Set Y)) y, y ∈ T q → f y ∈ cylinder (g q.1) q.2) ∧
      ∀ (q : Word (Set Y)) (V : Set Y), IsOpen V → V.Nonempty → V ⊆ T q →
        ∀ G : Set (ℕ → Set Y), IsOpen G → Dense G → ∀ k : ℕ,
          ∃ r : Word (Set Y), (T r).Nonempty ∧ T r ⊆ V ∧
            cylinder r.1 r.2 ⊆ G ∩ cylinder q.1 q.2 ∧ k < r.2 := by
  classical
  have step (n : ℕ) (W : pieces Y) (V : Set Y) :
      ∃ (S : pieces Y) (i : ℕ), S.val ⊆ W.val ∧
        (IsOpen V → V.Nonempty → V ⊆ W.val → S.val ⊆ V) ∧ ∀ y ∈ S.val, f y n = i := by
    obtain ⟨U, hu, ⟨x, hx⟩, hs, hV⟩ : ∃ U : Set Y, IsOpen U ∧ U.Nonempty ∧ U ⊆ W.val ∧
        (IsOpen V → V.Nonempty → V ⊆ W.val → U ⊆ V) := by
      by_cases h : IsOpen V ∧ V.Nonempty ∧ V ⊆ W.val
      · exact ⟨V, h.1, h.2.1, h.2.2, fun _ _ _ ↦ subset_rfl⟩
      exact ⟨W.val, W.property.1, W.property.2, subset_rfl, fun h₁ h₂ h₃ ↦ (h ⟨h₁, h₂, h₃⟩).elim⟩
    have ho : IsOpen {y | f y n = f x n} :=
      (isOpen_discrete {f x n}).preimage ((continuous_apply n).comp hf)
    exact ⟨⟨U ∩ {y | f y n = f x n}, hu.inter ho, x, hx, rfl⟩, f x n,
      inter_subset_left.trans hs, fun h₁ h₂ h₃ ↦ inter_subset_left.trans (hV h₁ h₂ h₃),
      fun _ hy ↦ hy.2⟩
  choose child digit hchild hsub hdigit using step
  let P (a : ℕ → Set Y) : ℕ → pieces Y :=
    Nat.rec ⟨univ, isOpen_univ, univ_nonempty⟩ fun n W ↦ child n W (a n)
  let g (a : ℕ → Set Y) (n : ℕ) := digit n (P a n) (a n)
  have hP (a : ℕ → Set Y) : Antitone fun n ↦ (P a n).val :=
    antitone_nat_of_succ_le fun n ↦ hchild n _ _
  have hprefix (a b : ℕ → Set Y) (n : ℕ) (h : b ∈ cylinder a n) : P b n = P a n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      change child n (P b n) (b n) = child n (P a n) (a n)
      rw [ih (cylinder_anti a n.le_succ h), h n n.lt_succ_self]
  have hg : Continuous g := by
    refine continuous_pi fun n ↦ continuous_iff_continuousAt.mpr fun a ↦ ?_
    apply (continuousAt_const (y := g a n)).congr
    filter_upwards [(isOpen_cylinder _ a (n + 1)).mem_nhds (self_mem_cylinder _ _)] with b hb
    unfold g
    rw [hprefix a b n (cylinder_anti _ n.le_succ hb), hb n n.lt_succ_self]
  refine ⟨fun q ↦ (P q.1 q.2).val, g, hg, fun _ ↦ rfl, fun q ↦ (P q.1 q.2).property.1, ?_, ?_⟩
  · rintro ⟨a, n⟩ y hy i hi
    exact hdigit i (P a i) (a i) y (hP a hi hy)
  rintro ⟨a, n⟩ V hv hn hs G ho hd k
  let b := Function.update a n V
  have hb : b ∈ cylinder a n := update_mem_cylinder _ _ _
  obtain ⟨c, hc, hcG⟩ := hd.inter_open_nonempty _ (isOpen_cylinder _ b (n + 1))
    ⟨b, self_mem_cylinder _ _⟩
  obtain ⟨m, hm⟩ := exists_cylinder ho hcG
  let l := max (max m (n + 1)) (k + 1)
  have hl : n + 1 ≤ l := (le_max_right _ _).trans (le_max_left _ _)
  have hl' : m ≤ l := (le_max_left _ _).trans (le_max_left _ _)
  refine ⟨(c, l), (P c l).property.2, (hP c hl).trans ?_, ?_,
    Nat.lt_of_succ_le (le_max_right (max m (n + 1)) (k + 1))⟩
  · change (P c (n + 1)).val ⊆ V
    rw [hprefix _ _ _ hc]
    change (child n (P b n) (b n)).val ⊆ V
    rw [hprefix _ _ _ hb, show b n = V from Function.update_self ..]
    exact hsub _ _ _ hv hn hs
  · refine subset_inter ((cylinder_anti c hl').trans hm) ?_
    have hca : c ∈ cylinder a n := by
      rw [← mem_cylinder_iff_eq.mp hb]
      exact cylinder_anti b n.le_succ hc
    exact (cylinder_anti c (n.le_succ.trans hl)).trans (mem_cylinder_iff_eq.mp hca).subset

/-- A residual set contains a countable intersection of dense open sets. -/
theorem residual_sequence {E : Set Y} (hE : E ∈ residual Y) :
    ∃ G : ℕ → Set Y, (∀ n, IsOpen (G n)) ∧ (∀ n, Dense (G n)) ∧ ⋂ n, G n ⊆ E := by
  obtain ⟨S, ho, hd, hc, hs⟩ := mem_residual_iff.mp hE
  obtain ⟨G, hG⟩ := (hc.insert univ).exists_eq_range (insert_nonempty _ _)
  have h (n : ℕ) : G n ∈ insert univ S := hG.symm ▸ mem_range_self n
  refine ⟨G, fun n ↦ ?_, fun n ↦ ?_, ?_⟩
  · rcases h n with e | e
    · rw [e]
      exact isOpen_univ
    exact ho _ e
  · rcases h n with e | e
    · rw [e]
      exact dense_univ
    exact hd _ e
  rw [← sInter_range, ← hG, sInter_insert]
  exact inter_subset_right.trans hs

omit [DiscreteTopology ι] in
/-- Provided every open piece admits the requisite refinements, choose one
longer word at a time, enforcing each dense open condition in turn. -/
private theorem select_words [Nonempty ι] (T : Word ι → Set Y)
    (h0 : ∀ a, T (a, 0) = univ) (ho : ∀ q, IsOpen (T q))
    (h : ∀ (q : Word ι) (V : Set Y), IsOpen V → V.Nonempty → V ⊆ T q →
      ∀ G : Set (ℕ → ι), IsOpen G → Dense G → ∀ k : ℕ,
        ∃ r : Word ι, (T r).Nonempty ∧ T r ⊆ V ∧
          cylinder r.1 r.2 ⊆ G ∩ cylinder q.1 q.2 ∧ k < r.2)
    (G : ℕ → Set (ℕ → ι)) (hop : ∀ n, IsOpen (G n)) (hd : ∀ n, Dense (G n)) :
    ∃ q : ℕ → Y → Word ι, ∀ᵇ y, ∀ n,
      y ∈ T (q n y) ∧ (∀ᶠ z in 𝓝 y, q n z = q n y) ∧ n < (q n y).2 ∧
      cylinder (q n y).1 (q n y).2 ⊆ G n ∧
      cylinder (q (n + 1) y).1 (q (n + 1) y).2 ⊆ cylinder (q n y).1 (q n y).2 := by
  let Good (p : Y → Word ι) := Dense {y | y ∈ T (p y) ∧ ∀ᶠ z in 𝓝 y, p z = p y}
  let Next (n : ℕ) (p : Y → Word ι) (y : Y) (r : Word ι) :=
    y ∈ T r ∧ n < r.2 ∧ cylinder r.1 r.2 ⊆ G n ∩ cylinder (p y).1 (p y).2
  have step (n : ℕ) (p : {p // Good p}) : ∃ r : {p // Good p},
      ∀ᵇ y, Next n p.val y (r.val y) ∧ ∀ᶠ z in 𝓝 y, r.val z = r.val y := by
    have aux (V : Set Y) (hv : IsOpen V) (hn : V.Nonempty) :
        ∃ W : Set Y, IsOpen W ∧ W.Nonempty ∧ W ⊆ V ∧ ∃ i, ∀ y ∈ W, Next n p.val y i := by
      obtain ⟨x, hx, ht, he⟩ := p.property.inter_open_nonempty V hv hn
      obtain ⟨U, hu, hU, hxU⟩ := mem_nhds_iff.mp
        (inter_mem (hv.mem_nhds hx) (inter_mem ((ho _).mem_nhds ht) he))
      obtain ⟨r, hr, hrs, hrc, hrk⟩ := h (p.val x) U hU ⟨x, hxU⟩
        (fun y hy ↦ (hu hy).2.1) (G n) (hop n) (hd n) n
      refine ⟨T r, ho _, hr, fun y hy ↦ (hu (hrs hy)).1, r, fun y hy ↦ ⟨hy, hrk, ?_⟩⟩
      have heq : p.val y = p.val x := (hu (hrs hy)).2.2
      rw [heq]
      exact hrc
    obtain ⟨r, hr⟩ := exists_dense_choice (Next n p.val) aux
    refine ⟨⟨r, hr.mono ?_⟩,
      mem_of_superset (residual_of_dense_open isOpen_interior hr) interior_subset⟩
    exact interior_subset.trans fun _ hy ↦ ⟨hy.1.1, hy.2⟩
  choose nextW hnext using step
  let a : ℕ → ι := Classical.arbitrary _
  have hroot : Good (fun _ ↦ (a, 0)) := by
    apply dense_univ.mono
    intro y _
    exact ⟨by rw [h0]; exact mem_univ _, Eventually.of_forall fun _ ↦ rfl⟩
  let p : ℕ → {p // Good p} := Nat.rec ⟨_, hroot⟩ nextW
  have hall := eventually_countable_forall.mpr (fun n ↦ hnext n (p n))
  refine ⟨fun n ↦ (p (n + 1)).val, hall.mono fun y hy n ↦ ?_⟩
  have hh := (hy n).1
  exact ⟨hh.1, (hy n).2, hh.2.1, hh.2.2.trans inter_subset_left,
    (hy (n + 1)).1.2.2.trans inter_subset_right⟩

/-- A single sequence-space test suffices for a given map, with the alphabet
of all subsets of its domain made discrete. The lift can be required to land
in any specified residual set of sequences. -/
theorem exists_test [Nonempty Y] [TopologicalSpace (Set Y)] [DiscreteTopology (Set Y)]
    {f : Y → ℕ → ℕ} (hf : Continuous f) :
    ∃ g : (ℕ → Set Y) → ℕ → ℕ, Continuous g ∧
      ∀ E ∈ residual (ℕ → Set Y), ∃ D ∈ residual Y, ∃ e : D → ℕ → Set Y,
        Continuous e ∧ ∀ y : D, e y ∈ E ∧ g (e y) = f y := by
  obtain ⟨T, g, hg, h0, ho, hT, h⟩ := exists_tree hf
  refine ⟨g, hg, fun E hE ↦ ?_⟩
  obtain ⟨G, hop, hd, hs⟩ := residual_sequence hE
  obtain ⟨q, hq⟩ := select_words T h0 ho h G hop hd
  let D := {y | ∀ n, y ∈ T (q n y) ∧ (∀ᶠ z in 𝓝 y, q n z = q n y) ∧ n < (q n y).2 ∧
      cylinder (q n y).1 (q n y).2 ⊆ G n ∧
      cylinder (q (n + 1) y).1 (q (n + 1) y).2 ⊆ cylinder (q n y).1 (q n y).2}
  let e (y : D) (n : ℕ) := (q n y).1 n
  have he : Continuous e := by
    refine continuous_pi fun n ↦ continuous_iff_continuousAt.mpr fun y ↦ ?_
    apply (continuousAt_const (y := e y n)).congr
    exact ((continuous_subtypeVal.continuousAt (x := y)).eventually (y.property n).2.1).mono
      fun _ heq ↦ congrArg (fun r ↦ r.1 n) heq.symm
  refine ⟨D, hq, e, he, fun y ↦ ?_⟩
  let C (n : ℕ) := cylinder (q n y).1 (q n y).2
  have hC : Antitone C := antitone_nat_of_succ_le fun n ↦ (y.property n).2.2.2.2
  have hm (n : ℕ) : e y ∈ C n := by
    intro i hi
    rcases le_total n i with hni | hin
    · exact hC hni (self_mem_cylinder _ _) i hi
    exact (hC hin (self_mem_cylinder _ _) i (y.property i).2.2.1).symm
  refine ⟨hs (mem_iInter.mpr fun n ↦ (y.property n).2.2.2.1 (hm n)), ?_⟩
  ext n
  have hfn (m : ℕ) (hnm : n ≤ m) : f y n = g (q m y).1 n :=
    hT _ _ (y.property m).1 n (hnm.trans_lt (y.property m).2.2.1)
  have hne : IsOpen {a | g a n = g (e y) n} :=
    (isOpen_discrete {g (e y) n}).preimage ((continuous_apply n).comp hg)
  obtain ⟨k, hk⟩ := exists_cylinder hne (show e y ∈ _ from rfl)
  let m := max n k
  have hmk : k ≤ (q m y).2 := (le_max_right _ _).trans (y.property m).2.2.1.le
  have hb : (q m y).1 ∈ cylinder (e y) k :=
    cylinder_anti _ hmk ((mem_cylinder_comm _ _ _).mp (hm m))
  exact (hk hb).symm.trans (hfn m (le_max_left _ _)).symm

end DiscreteTests

/-- For subsets of Baire space the universal tests can be restricted to countable
products of an arbitrary discrete space. -/
theorem topologicallyUniversallyBaire_iff_discrete {A : Set (ℕ → ℕ)} :
    IsTopologicallyUniversallyBaire A ↔
      ∀ (ι : Type) [TopologicalSpace ι] [DiscreteTopology ι], BairePreimagesFrom (ℕ → ι) A := by
  refine ⟨fun h _ _ _ ↦ h _, ?_⟩
  intro h Y _ f hf
  rcases isEmpty_or_nonempty Y with hempty | hY
  · rw [eq_empty_of_isEmpty (f ⁻¹' A)]
    exact isOpen_empty.baireMeasurableSet
  let : TopologicalSpace (Set Y) := ⊥
  have : DiscreteTopology (Set Y) := ⟨rfl⟩
  obtain ⟨g, hg, hl⟩ := DiscreteTests.exists_test hf
  obtain ⟨U, hu, he⟩ := (h (Set Y) g hg).residualEq_isOpen
  obtain ⟨D, hd, e, hc, hm⟩ := hl _ (eventuallyEqSet_iff.mp he)
  apply baireMeasurableSet_of_residual_trace hd
  have heq : (Subtype.val : D → Y) ⁻¹' (f ⁻¹' A) = e ⁻¹' U := by
    ext y
    change f y ∈ A ↔ e y ∈ U
    rw [← (hm y).2]
    exact (hm y).1
  rw [heq]
  exact (hu.preimage hc).baireMeasurableSet

end TopologyByExample.OpenProblems.CondensedTopology
