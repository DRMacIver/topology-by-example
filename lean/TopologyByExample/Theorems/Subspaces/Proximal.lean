/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.SparseTwin059
import Mathlib.SetTheory.Cardinal.Regular

/-!
# Separating a point from a closed set inside a proximal space

For a closed subset of the subspace, assign an open expansion to each finite
list of points. Whenever a set accumulates outside the closed set, a list from
that set suffices to separate the accumulation point from the expansion.

The proximal game is played in the ambient space. On alternate moves we
substitute nearby points of the closed set for the supplied moves. The other
moves force any ambient limit to be inseparable from the intended point.

For a decreasing sequence of closed sets with empty intersection this gives
countable paracompactness under the additional hypothesis of countable extent.
At a regular uncountable cardinal we also rule out the configuration in
which all the closed sets are large but any two large closed sets meet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace UniformSpace
open scoped Uniformity SetRel

namespace TopologyByExample.Subspaces

variable {X Y : Type*}

-- Compute the history after substitutions from just the supplied prefix.
private def replay (g : (n : ℕ) → (Fin n → Y) → Y → Y)
    (n : ℕ) (t : Fin n → Y) (i : Fin n) : Y :=
  g i (replay g i (fun j ↦ t ⟨j, j.isLt.trans i.isLt⟩)) (t i)
termination_by n

private theorem replay_past (g : (n : ℕ) → (Fin n → Y) → Y → Y) (s : ℕ → Y) (n : ℕ) :
    replay g n (past s n) = past (fun i ↦ g i (replay g i (past s i)) (s i)) n := by
  funext i
  rw [replay]
  rfl

variable [TopologicalSpace Y]

-- Keep the replacement close to the target even when only the closure of
-- the expansion contains the target.
private theorem replace_near [UniformSpace X] {f : Y → X} (hf : Continuous f)
    (F : Set Y) {D : Set (X × X)} (hd : D ∈ 𝓤 X) :
    ∃ (V : Set Y) (g : Y → Y), IsOpen V ∧ F ⊆ V ∧
      ∀ y ∈ closure V, ∀ᶠ a in 𝓝 y, g a ∈ F ∧ (f (g a), f y) ∈ D := by
  classical
  obtain ⟨B, hb, hbs, hbb⟩ := comp_symm_mem_uniformity_sets hd
  obtain ⟨C, hc, -, hcc⟩ := comp_comp_symm_mem_uniformity_sets hb
  have sub : C ⊆ B := fun p hp ↦
    hcc ⟨p.2, ⟨p.2, hp, refl_mem_uniformity hc⟩, refl_mem_uniformity hc⟩
  have ex (a : Y) : ∃ b : Y, (∃ w ∈ F, (f a, f w) ∈ B) → b ∈ F ∧ (f b, f a) ∈ B := by
    by_cases h : ∃ w ∈ F, (f a, f w) ∈ B
    · obtain ⟨w, hw, hw'⟩ := h
      exact ⟨w, fun _ ↦ ⟨hw, SetRel.symm _ hw'⟩⟩
    · exact ⟨a, fun h' ↦ (h h').elim⟩
  choose g hg using ex
  let V := interior {a | ∃ w ∈ F, (f a, f w) ∈ C}
  refine ⟨V, g, isOpen_interior, fun y hy ↦ mem_interior_iff_mem_nhds.mpr ?_, fun y hy ↦ ?_⟩
  · exact mem_of_superset (hf.continuousAt.preimage_mem_nhds (mem_nhds_right (f y) hc))
      fun _ ha ↦ ⟨y, hy, ha⟩
  · obtain ⟨z, hz, hV⟩ := mem_closure_iff_nhds.mp hy _
      (hf.continuousAt.preimage_mem_nhds (mem_nhds_left (f y) hc))
    obtain ⟨w, hw, hw'⟩ := interior_subset hV
    filter_upwards [hf.continuousAt.preimage_mem_nhds (mem_nhds_right (f y) hc)] with a ha
    have h := hg a ⟨w, hw, hcc ⟨f z, ⟨f y, ha, hz⟩, hw'⟩⟩
    exact ⟨h.1, hbb ⟨f a, h.2, sub ha⟩⟩

/-- Given a closed set in a subspace of a proximal space, choose open expansions
indexed by finite lists. A point of the closure of a set `A` outside the closed
set misses the closure of some expansion indexed by a list from `A`. -/
theorem expansions_of_proximal [TopologicalSpace X] [hp : ProximalSpace X]
    {f : Y → X} (hf : IsInducing f) {F : Set Y} (hF : IsClosed F) :
    ∃ V : (n : ℕ) → (Fin n → Y) → Set Y,
      (∀ n t, IsOpen (V n t)) ∧ (∀ n t, F ⊆ V n t) ∧
      ∀ (A : Set Y) (y : Y), y ∈ closure A → y ∉ F →
        ∃ n, ∃ t : Fin n → A, y ∉ closure (V n (Subtype.val ∘ t)) := by
  classical
  have hwY := WSpace.of_inducing (h := ProximalSpace.wSpace (X := X)) hf
  obtain ⟨u, he, D, hd, hw⟩ := hp.out
  subst_vars
  let I := Σ n, Fin n → Y
  let prev (n : ℕ) (t : Fin n → Y) : I :=
    match n with
    | 0 => ⟨0, Fin.elim0⟩
    | n + 1 => ⟨n, t ∘ Fin.castSucc⟩
  choose E hE hs hcomp using fun i : I ↦
    comp_symm_mem_uniformity_sets (hd i.1 (f ∘ i.2))
  let R (n : ℕ) (t : Fin n → Y) := E ⟨n, t⟩ ∩ E (prev n t)
  have hr (n t) : R n t ∈ 𝓤 X := inter_mem (hE _) (hE _)
  choose V b hv hsub hb using fun n t ↦ replace_near hf.continuous F (hr n t)
  let g (n : ℕ) (t : Fin n → Y) (a : Y) := if n % 2 = 0 then a else b n t a
  refine ⟨fun n t ↦ V n (replay g n t), fun _ _ ↦ hv _ _, fun _ _ ↦ hsub _ _,
    fun A y hy hyF ↦ ?_⟩
  by_contra! hn
  obtain ⟨U, hu, hw'⟩ := hwY.out y
  have step (n : ℕ) (t : Fin n → A) :
      {a : A | a.val ∈ U n (Subtype.val ∘ t) ∧
        (f (g n (replay g n (Subtype.val ∘ t)) a.val), f y) ∈
          R n (replay g n (Subtype.val ∘ t)) ∧
        (n % 2 ≠ 0 → g n (replay g n (Subtype.val ∘ t)) a.val ∈ F)}.Nonempty := by
    let r := replay g n (Subtype.val ∘ t)
    obtain ⟨a, ⟨ha, ha', ha''⟩, haA⟩ := mem_closure_iff_nhds.mp hy _
      (inter_mem (hu n (Subtype.val ∘ t)) (inter_mem
        (hf.continuous.continuousAt.preimage_mem_nhds (mem_nhds_right (f y) (hr n r)))
        (hb n r y (hn n t))))
    refine ⟨⟨a, haA⟩, ha, ?_, fun h ↦ ?_⟩
    · unfold g
      split
      · exact ha'
      · exact ha''.2
    · rw [show g n r a = b n r a from ite_eq_right h]
      exact ha''.1
  obtain ⟨s, hs'⟩ := WSpace.play _ step
  let a : ℕ → Y := Subtype.val ∘ s
  let v (n : ℕ) := g n (replay g n (past a n)) (a n)
  have hv' (n) : (f (v n), f y) ∈ R n (past v n) := by
    rw [show past v n = replay g n (past a n) from (replay_past g a n).symm]
    exact (hs' n).2.1
  have legal (n) : (f (v n), f (v (n + 1))) ∈ D n (past (f ∘ v) n) := by
    have := hs ⟨n, past v n⟩
    exact hcomp ⟨n, past v n⟩ ⟨f y, (hv' n).1, SetRel.symm _ (hv' (n + 1)).2⟩
  obtain ⟨z, hz⟩ := hw (f ∘ v) legal (f y) fun n ↦
    hcomp ⟨n, past v n⟩ ⟨f y, (hv' n).1, refl_mem_uniformity (hE _)⟩
  have ha := hf.continuous.continuousAt.tendsto.comp (hw' a fun n ↦ (hs' n).1)
  have even : StrictMono (fun n : ℕ ↦ 2 * n) := fun i j h ↦ by dsimp only; omega
  have hy' : Tendsto ((f ∘ v) ∘ (fun n ↦ 2 * n)) atTop (𝓝 (f y)) := by
    refine (ha.comp even.tendsto_atTop).congr fun n ↦ ?_
    exact congrArg f (show a (2 * n) = v (2 * n) from (ite_eq_left (Nat.mul_mod_right 2 n)).symm)
  have eq := tendsto_nhds_unique_inseparable (hz.comp even.tendsto_atTop) hy'
  have odd : StrictMono (fun n : ℕ ↦ 2 * n + 1) := fun i j h ↦ by dsimp only; omega
  have ht : Tendsto v atTop (𝓝 y) := hf.tendsto_nhds_iff.mpr (hz.mono_right eq.le)
  exact hyF (hF.mem_of_tendsto (ht.comp odd.tendsto_atTop)
    (Eventually.of_forall fun n ↦ (hs' (2 * n + 1)).2.2 (by omega)))

-- If no small set generates enough opens, recursively pick a point
-- outside those generated by its predecessors. This creates a closed
-- discrete set of the full size of the indexing well-order.
private theorem small_histories [T1Space Y] (S : Set Y) {I : Type*}
    [LinearOrder I] [WellFoundedLT I] (small : Set Y → Prop)
    (hi : ∀ (a : I) (g : Iio a → Y), small (range g))
    (he : ∀ x : I → Y, Function.Injective x → range x ⊆ S → ∃ y, AccPt y (𝓟 (range x)))
    (O : (n : ℕ) → (Fin n → Y) → Set Y) (ho : ∀ n t, IsOpen (O n t))
    (hc : ∀ A : Set Y, ∀ y ∈ closure A, ∃ n, ∃ t : Fin n → A, y ∈ O n (Subtype.val ∘ t)) :
    ∃ A : Set Y, small A ∧ ∀ y ∈ S, ∃ n, ∃ t : Fin n → A, y ∈ O n (Subtype.val ∘ t) := by
  classical
  by_contra! hn
  choose pick hS hp using hn
  let x : I → Y := (wellFounded_lt (α := I)).fix fun a rec ↦
    pick (range fun b : Iio a ↦ rec b b.property) (hi a _)
  have hsmall (a : I) : small (x '' Iio a) := by
    rw [image_eq_range]
    exact hi a _
  have eq (a : I) : x a = pick (x '' Iio a) (hsmall a) := by
    have h : x a = pick (range fun b : Iio a ↦ x b) (hi a _) :=
      WellFounded.fix_eq _ _ _
    simpa only [image_eq_range] using h
  have avoid (a : I) (n) (t : Fin n → Y) (ht : ∀ i, t i ∈ x '' Iio a) :
      x a ∉ O n t := by
    have h := hp _ (hsmall a) n (fun i ↦ ⟨t i, ht i⟩)
    rw [← eq a] at h
    exact h
  have ne (a b : I) (hab : a < b) : x a ≠ x b := by
    intro hx
    obtain ⟨n, t, ht⟩ := hc (x '' Iio b) (x b)
      (subset_closure ⟨a, hab, hx⟩)
    exact avoid b n _ (fun i ↦ (t i).property) ht
  have hinj : Function.Injective x := by
    intro a b h
    exact le_antisymm (le_of_not_gt fun h' ↦ ne b a h' h.symm)
      (le_of_not_gt fun h' ↦ ne a b h' h)
  obtain ⟨y, hy⟩ := he x hinj (range_subset_iff.mpr fun a ↦ by rw [eq a]; exact hS _ _)
  -- Any accumulation point already occurs strictly before some term of
  -- the given subsequence, so we can decrease the ordinal bound.
  have earlier (J : Set I) (hJ : AccPt y (𝓟 (x '' J))) :
      ∃ b ∈ J, AccPt y (𝓟 (x '' Iio b)) := by
    have hcl : y ∈ closure (x '' J) := mem_closure_iff_nhds.mpr fun W hw ↦ by
      obtain ⟨z, hz, -⟩ := accPt_iff_nhds.mp hJ W hw
      exact ⟨z, hz⟩
    obtain ⟨n, t, ht⟩ := hc _ _ hcl
    choose i hi hi' using fun k ↦ (t k).property
    obtain ⟨_, ⟨_, a, ha, _⟩, _⟩ := accPt_iff_nhds.mp hJ univ univ_mem
    obtain ⟨b, hb, hb'⟩ := ((finite_range i).insert a).exists_maximal
      ⟨a, mem_insert _ _⟩
    have hbJ : b ∈ J := insert_subset ha (range_subset_iff.mpr hi) hb
    refine ⟨b, hbJ, accPt_iff_nhds.mpr fun W hw ↦ ?_⟩
    have hclosed : IsClosed ({x b} \ ({y} : Set Y)) :=
      (finite_singleton (x b)).sdiff.isClosed
    have hmiss : ({x b} \ ({y} : Set Y))ᶜ ∈ 𝓝 y :=
      hclosed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl
    obtain ⟨z, ⟨⟨hz, hz', hz''⟩, c, _, rfl⟩, hzy⟩ := accPt_iff_nhds.mp hJ _
      (inter_mem hw (inter_mem ((ho _ _).mem_nhds ht) hmiss))
    refine ⟨x c, ⟨hz, c, ?_, rfl⟩, hzy⟩
    rcases lt_trichotomy c b with h | rfl | h
    · exact h
    · exact (hz'' ⟨rfl, hzy⟩).elim
    · refine (avoid c n _ (fun k ↦ ⟨i k, lt_of_le_of_lt ?_ h, hi' k⟩) hz').elim
      exact le_of_not_gt fun h' ↦ h'.not_ge
        (hb' (mem_insert_of_mem _ (mem_range_self k)) h'.le)
  obtain ⟨b, -, hb⟩ := earlier univ (by rwa [image_univ])
  clear hy
  induction b using WellFounded.induction (wellFounded_lt (α := I)) with
  | h b ih =>
    obtain ⟨c, hc, hc'⟩ := earlier (Iio b) hb
    exact ih c hc hc'

variable [TopologicalSpace X] [ProximalSpace X] [T1Space Y] {f : Y → X}

private theorem small_expansions (hf : IsEmbedding f) {S : Set Y}
    {I : Type*} [LinearOrder I] [WellFoundedLT I] (small : Set Y → Prop)
    (hi : ∀ (a : I) (g : Iio a → Y), small (range g))
    (he : ∀ x : I → Y, Function.Injective x → range x ⊆ S → ∃ y, AccPt y (𝓟 (range x)))
    {F : ℕ → Set Y} (hc : ∀ m, IsClosed (F m)) (hF : ⋂ m, F m = ∅) :
    ∃ (A : Set Y) (V : ℕ → (n : ℕ) → (Fin n → A) → Set Y), small A ∧
      (∀ m n t, IsOpen (V m n t)) ∧ (∀ m n t, F m ⊆ V m n t) ∧
      ∀ y ∈ S, ∃ n, ∃ t : Fin n → A, ∃ m, y ∉ closure (V m n t) := by
  choose V hv hsub hsep using fun m ↦ expansions_of_proximal hf.isInducing (hc m)
  let O (n : ℕ) (t : Fin n → Y) := ⋃ m, (closure (V m n t))ᶜ
  have ho (n t) : IsOpen (O n t) := isOpen_iUnion fun _ ↦ isClosed_closure.isOpen_compl
  have hcov (A : Set Y) (y) (hy : y ∈ closure A) :
      ∃ n, ∃ t : Fin n → A, y ∈ O n (Subtype.val ∘ t) := by
    obtain ⟨m, hm⟩ := not_forall.mp fun h ↦
      notMem_empty y (hF.subset (mem_iInter.mpr h))
    obtain ⟨n, t, ht⟩ := hsep m A y hy hm
    exact ⟨n, t, mem_iUnion.mpr ⟨m, ht⟩⟩
  obtain ⟨A, hA, hgen⟩ := small_histories S small hi he O ho hcov
  refine ⟨A, fun m n t ↦ V m n (Subtype.val ∘ t), hA, fun _ _ _ ↦ hv _ _ _,
    fun _ _ _ ↦ hsub _ _ _, fun y hy ↦ ?_⟩
  obtain ⟨n, t, ht⟩ := hgen y hy
  exact ⟨n, t, mem_iUnion.mp ht⟩

/-- In a subspace of a proximal space, the expansions in Ishikawa's criterion
can be made to avoid any part of the subspace containing no uncountable set
closed and discrete in the whole subspace. -/
theorem expansions_avoiding_of_proximal (hf : IsEmbedding f) {S : Set Y}
    (he : ∀ A ⊆ S, ¬A.Countable → ∃ y, AccPt y (𝓟 A))
    {F : ℕ → Set Y} (hc : ∀ m, IsClosed (F m)) (ha : Antitone F)
    (hF : ⋂ m, F m = ∅) :
    ∃ G : ℕ → Set Y, (∀ m, IsOpen (G m)) ∧ (∀ m, F m ⊆ G m) ∧
      ∀ y ∈ S, ∃ m, y ∉ closure (G m) := by
  classical
  obtain ⟨A, V, hA, hv, hsub, hgen⟩ := small_expansions hf (S := S) (I := OmegaOne) Set.Countable
    (fun a g ↦ by have := (OmegaOne.countable_Iio a).to_subtype; exact countable_range _)
    (fun x hx hs ↦ he _ hs fun h ↦ not_countable_univ (α := OmegaOne)
      (by simpa only [preimage_range] using h.preimage hx)) hc hF
  have := hA.to_subtype
  let I := ℕ × (Σ n, Fin n → A)
  have : Nonempty I := ⟨0, 0, Fin.elim0⟩
  obtain ⟨e, hs⟩ := exists_surjective_nat I
  let W (p : I) := V p.1 p.2.1 p.2.2
  let G (k : ℕ) := ⋂ i ∈ {j | j ≤ k ∧ (e j).1 ≤ k}, W (e i)
  refine ⟨G, fun k ↦ Set.Finite.isOpen_biInter
    ((finite_Iic k).subset fun _ h ↦ h.1)
    (fun _ _ ↦ hv _ _ _), fun k ↦ subset_iInter₂ fun i hi ↦
      (ha hi.2).trans (hsub _ _ _), fun y hy ↦ ?_⟩
  obtain ⟨n, t, m, hm⟩ := hgen y hy
  obtain ⟨i, hi⟩ := hs (m, ⟨n, t⟩)
  have hle : G (max i m) ⊆ W (e i) := iInter₂_subset i
    ⟨le_max_left _ _, by rw [hi]; exact le_max_right _ _⟩
  rw [hi] at hle
  exact ⟨max i m, fun h ↦ hm (closure_mono hle h)⟩

/-- Every T₁ subspace of countable extent in a proximal space is countably
paracompact. Normality of the subspace is unnecessary. -/
theorem countablyParacompact_of_proximal_countableExtent (hf : IsEmbedding f)
    (he : ∀ A : Set Y, ¬A.Countable → ∃ y, AccPt y (𝓟 A)) :
    CountablyParacompactSpace Y := by
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hc ha hF
  obtain ⟨G, ho, hs, hg⟩ := expansions_avoiding_of_proximal hf
    (S := univ) (fun A _ ↦ he A) hc ha hF
  refine ⟨G, ho, hs, eq_empty_of_forall_notMem fun y hy ↦ ?_⟩
  obtain ⟨m, hm⟩ := hg y (mem_univ y)
  exact hm (mem_iInter.mp hy m)

open Cardinal

universe u

section

variable {Z : Type u} [TopologicalSpace Z] [T1Space Z] {g : Z → X} {κ : Cardinal.{u}}

-- A closed discrete set of size κ splits into two disjoint large closed sets.
omit [T1Space Z] in
private theorem large_range_accPt (hu : ℵ₀ ≤ κ)
    (hd : ∀ A B : Set Z, IsClosed A → IsClosed B → Disjoint A B → κ ≤ #A → #B < κ)
    (x : κ.ord.ToType → Z) (hi : Function.Injective x) : ∃ y, AccPt y (𝓟 (range x)) := by
  by_contra! hn
  let I := κ.ord.ToType
  have hI : #I = κ := mk_ord_toType _
  obtain ⟨e⟩ : Nonempty ((I ⊕ I) ≃ I) :=
    Cardinal.eq.mp (by rw [mk_sum, hI, lift_id, add_eq_self hu])
  let a (i : I) := x (e (.inl i))
  let b (i : I) := x (e (.inr i))
  have hclosed (S) (hs : S ⊆ range x) : IsClosed S := isClosed_iff_accPt.mpr
    fun y hy ↦ (hn y (hy.mono (principal_mono.mpr hs))).elim
  have disj : Disjoint (range a) (range b) := by
    apply disjoint_left.mpr
    rintro _ ⟨i, rfl⟩ ⟨j, h⟩
    exact Sum.inl_ne_inr (e.injective (hi h.symm))
  have hm (p : I → I ⊕ I) (hp : Function.Injective p) :
      #(range fun i ↦ x (e (p i))) = κ :=
    (mk_range_eq _ (hi.comp (e.injective.comp hp))).trans hI
  have hlt := hd (range a) (range b)
    (hclosed _ (range_subset_iff.mpr fun i ↦ mem_range_self _))
    (hclosed _ (range_subset_iff.mpr fun i ↦ mem_range_self _)) disj
    (hm _ Sum.inl_injective).ge
  exact (hm _ Sum.inr_injective).ge.not_gt hlt

/-- In a T₁ subspace of a proximal space, fix a regular uncountable cardinal
`κ`. If any two closed sets of size at least `κ` meet, then every countable
family of such closed sets has nonempty intersection. -/
theorem large_closed_inter_of_proximal (hg : IsEmbedding g) (hr : κ.IsRegular) (hu : ℵ₀ < κ)
    (hd : ∀ A B : Set Z, IsClosed A → IsClosed B → Disjoint A B → κ ≤ #A → #B < κ)
    {F : ℕ → Set Z} (hc : ∀ m, IsClosed (F m)) (hl : ∀ m, κ ≤ #(F m)) :
    (⋂ m, F m).Nonempty := by
  classical
  by_contra h
  have hsmall (i : κ.ord.ToType) (f : Iio i → Z) : #(range f) < κ := by
    exact mk_range_le.trans_lt (by simpa using mk_Iio_lt i (by simp))
  obtain ⟨A, V, hA, hv, hs, hcov⟩ := small_expansions hg (S := univ) (fun A ↦ #A < κ)
    hsmall (fun x hx _ ↦ large_range_accPt hu.le hd x hx) hc (not_nonempty_iff_eq_empty.mp h)
  let I := ℕ × (Σ n, Fin n → A)
  have hfin : #(Σ n, Fin n → A) = #(List A) := by rw [mk_list_eq_sum_pow]; simp
  have hI : #I < κ := by
    unfold I
    rw [mk_prod, hfin, mk_nat, lift_aleph0, lift_uzero]
    exact mul_lt_of_lt hu.le hu ((mk_list_le_max _).trans_lt (max_lt hu hA))
  let W (p : I) := (V p.1 p.2.1 p.2.2)ᶜ
  have hw : #(⋃ p, W p) < κ := by
    refine (card_iUnion_lt_iff_forall_of_isRegular hr hI).mpr fun p ↦ ?_
    exact hd _ _ (hc p.1) (hv _ _ _).isClosed_compl
      (disjoint_compl_right.mono_left (hs p.1 p.2.1 p.2.2)) (hl p.1)
  apply hw.not_ge
  refine (hl 0).trans (mk_le_mk_of_subset fun z _ ↦ ?_)
  obtain ⟨n, t, m, hz⟩ := hcov z trivial
  exact mem_iUnion.mpr ⟨(m, ⟨n, t⟩), fun hz' ↦ hz (subset_closure hz')⟩

end

end TopologyByExample.Subspaces
