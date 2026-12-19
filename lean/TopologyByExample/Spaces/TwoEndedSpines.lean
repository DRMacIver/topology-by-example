/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# Two-ended cofinite spines

Adapt the cofinite spines to integer levels and give each spine its own
negative endpoint. All points except these endpoints have uncountably
many indistinguishable copies. Closed discrete sets and countable closed
sets must therefore consist of private endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.TwoEndedSpines

/-- Private negative endpoints, copies of a common positive end and
copies of each point of the cofinite layers. -/
inductive Space
  /-- A copy of the common limit. -/
  | tip (t : ℝ)
  /-- A private endpoint. -/
  | foot (x : ℝ)
  /-- The copy t of the point k of level n on spine x. -/
  | node (x : ℝ) (n : ℤ) (k : ℕ) (t : ℝ)

open Space

instance : Nonempty Space := ⟨tip 0⟩
instance : Nontrivial Space := ⟨tip 0, foot 0, by simp⟩

/-- Change the copy while keeping the position. -/
def copy : Space → ℝ → Space
  | tip _, t => tip t
  | foot x, _ => foot x
  | node x n k _, t => node x n k t

/-- Each point requires a cofinite part of its own layer, and at
coordinate zero it also requires a cofinite part of the next layer. -/
def Follows (n : ℤ) (k : ℕ) (m : ℤ) := m = n ∨ k = 0 ∧ m = n + 1

instance : TopologicalSpace Space where
  IsOpen U :=
    (∀ p ∈ U, ∀ t, copy p t ∈ U) ∧
    (∀ t, tip t ∈ U → ∀ x, ∀ᶠ n in atTop, ∀ k r, node x n k r ∈ U) ∧
    (∀ x, foot x ∈ U → ∀ᶠ n in atBot, ∀ k r, node x n k r ∈ U) ∧
    ∀ x n k t, node x n k t ∈ U → ∀ m, Follows n k m → ∀ᶠ j in atTop, node x m j 0 ∈ U
  isOpen_univ := ⟨fun _ _ _ ↦ trivial, fun _ _ _ ↦ .of_forall fun _ _ _ ↦ trivial,
    fun _ _ ↦ .of_forall fun _ _ _ ↦ trivial, fun _ _ _ _ _ _ _ ↦ .of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ h g := by
    refine ⟨fun p a t ↦ ⟨h.1 p a.1 t, g.1 p a.2 t⟩, fun t a x ↦ ?_, fun x a ↦ ?_,
      fun x n k t a m b ↦ (h.2.2.2 x n k t a.1 m b).and (g.2.2.2 x n k t a.2 m b)⟩
    · exact ((h.2.1 t a.1 x).and (g.2.1 t a.2 x)).mono fun _ h k r ↦ ⟨h.1 k r, h.2 k r⟩
    exact ((h.2.2.1 x a.1).and (g.2.2.1 x a.2)).mono fun _ h k r ↦ ⟨h.1 k r, h.2 k r⟩
  isOpen_sUnion S h := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · rintro p ⟨U, hu, hp⟩ t
      exact mem_sUnion_of_mem ((h U hu).1 p hp t) hu
    · rintro t ⟨U, hu, hp⟩ x
      exact ((h U hu).2.1 t hp x).mono fun _ hn k r ↦ mem_sUnion_of_mem (hn k r) hu
    · rintro x ⟨U, hu, hp⟩
      exact ((h U hu).2.2.1 x hp).mono fun _ hn k r ↦ mem_sUnion_of_mem (hn k r) hu
    rintro x n k t ⟨U, hu, hp⟩ m hm
    exact ((h U hu).2.2.2 _ _ _ _ hp _ hm).mono fun _ hj ↦ mem_sUnion_of_mem hj hu

private theorem to_node (x : ℝ) (n : ℤ) (k : ℕ) (t : ℝ) (m : ℤ) (h : Follows n k m) :
    Tendsto (fun j ↦ node x m j 0) atTop (𝓝 (node x n k t)) :=
  tendsto_nhds.mpr fun _ ho ha ↦ ho.2.2.2 _ _ _ _ ha _ h

private theorem to_tip (x t : ℝ) : Tendsto (fun n ↦ node x n 0 0) atTop (𝓝 (tip t)) :=
  tendsto_nhds.mpr fun _ ho ha ↦ (ho.2.1 t ha x).mono fun _ h ↦ h 0 0

private theorem to_foot (x : ℝ) : Tendsto (fun n ↦ node x n 0 0) atBot (𝓝 (foot x)) :=
  tendsto_nhds.mpr fun _ ho ha ↦ (ho.2.2.1 _ ha).mono fun _ h ↦ h 0 0

/-- The convergences identify all real function values. -/
theorem constant (f : Space → ℝ) (hf : Continuous f) (p : Space) : f p = f (tip 0) := by
  have eq (x : ℝ) (n m : ℤ) (k : ℕ) (t : ℝ) (h : Follows n k m) :
      f (node x n k t) = f (node x m 0 0) :=
    tendsto_nhds_unique ((hf.tendsto _).comp (to_node x n k t m h))
      ((hf.tendsto _).comp (to_node x m 0 0 m (.inl rfl)))
  have main (x : ℝ) (n : ℤ) : f (node x n 0 0) = f (tip 0) := by
    have e (m : ℕ) : f (node x (n + m) 0 0) = f (node x n 0 0) := by
      induction m with
      | zero => simp
      | succ m ih =>
        rw [Nat.cast_succ, ← add_assoc]
        exact (eq _ _ _ _ _ (.inr ⟨rfl, rfl⟩)).symm.trans ih
    have ht : Tendsto (fun m : ℤ ↦ f (node x m 0 0)) atTop (𝓝 (f (node x n 0 0))) := by
      apply tendsto_const_nhds.congr'
      filter_upwards [eventually_ge_atTop n] with m hm
      have e' := (e (m - n).toNat).symm
      rw [show n + ((m - n).toNat : ℤ) = m by omega] at e'
      exact e'
    exact tendsto_nhds_unique ht ((hf.tendsto _).comp (to_tip x 0))
  cases p with
  | node x n k t => exact (eq x n n k t (.inl rfl)).trans (main x n)
  | tip t =>
    exact tendsto_nhds_unique ((hf.tendsto _).comp (to_tip 0 t))
      ((hf.tendsto _).comp (to_tip 0 0))
  | foot x =>
    have ht : Tendsto (fun n ↦ f (node x n 0 0)) atBot (𝓝 (f (tip 0))) :=
      tendsto_const_nhds.congr (fun n ↦ (main x n).symm)
    exact tendsto_nhds_unique ((hf.tendsto _).comp (to_foot x)) ht

/-- A constant image is bounded on both sides. -/
theorem pseudocompact : PseudocompactSpace Space := by
  constructor
  intro f
  have hs : range f ⊆ {f (tip 0)} := by
    rintro _ ⟨p, rfl⟩
    exact constant f f.continuous p
  exact ⟨bddAbove_singleton.mono hs, bddBelow_singleton.mono hs⟩

private def loc : Space → Option ℝ
  | tip _ => none
  | foot x | node x .. => some x

private def arm (x : ℝ) : Set Space := {p | loc p = some x}

private theorem arm_open (x : ℝ) : IsOpen (arm x) := by
  refine ⟨fun p h t ↦ ?_, fun _ h ↦ (by cases h), fun _ h ↦ ?_, fun _ _ _ _ h _ _ ↦ ?_⟩
  · cases p <;> exact h
  · exact .of_forall fun _ _ _ ↦ h
  exact .of_forall fun _ ↦ h

private theorem arm_eq {x y : ℝ} {p : Space} (h : p ∈ arm x) (g : p ∈ arm y) : x = y :=
  Option.some.inj (Eq.trans (Eq.symm h) g)

private abbrev Label := Option (Option (ℤ × ℕ))

private def label : Space → Label
  | tip _ => none
  | foot _ => some none
  | node _ n k _ => some (some (n, k))

private def layer (l : Label) := {p | label p = l}

private theorem layer_closed (l : Label) : IsClosed (layer l) := by
  apply isOpen_compl_iff.mp
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro p hp t
    cases p <;> exact hp
  · intro t _ x
    rcases l with _ | (_ | ⟨m, j⟩)
    · exact .of_forall fun _ _ _ ↦ by simp [layer, label]
    · exact .of_forall fun _ _ _ ↦ by simp [layer, label]
    exact (eventually_gt_atTop m).mono fun n hn k r ↦ by simp [layer, label, hn.ne']
  · intro x _
    rcases l with _ | (_ | ⟨m, j⟩)
    · exact .of_forall fun _ _ _ ↦ by simp [layer, label]
    · exact .of_forall fun _ _ _ ↦ by simp [layer, label]
    exact (eventually_lt_atBot m).mono fun n hn k r ↦ by simp [layer, label, hn.ne]
  intro x n k t _ m _
  rcases l with _ | (_ | ⟨r, i⟩)
  · exact .of_forall fun _ ↦ by simp [layer, label]
  · exact .of_forall fun _ ↦ by simp [layer, label]
  exact (eventually_gt_atTop i).mono fun j hj ↦ by simp [layer, label, hj.ne']

/-- The private ends form a closed discrete subspace of size continuum. -/
theorem closed_discrete_continuum :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨range foot, ?_, ?_, ?_⟩
  · rw [show range foot = layer (some none) by
      ext p
      cases p <;> simp [layer, label, mem_range]]
    exact layer_closed _
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨x, rfl⟩
    refine ⟨arm x, arm_open x, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨rfl, mem_range_self x⟩)⟩
    rintro _ ⟨h, y, rfl⟩
    exact congrArg foot (arm_eq (x := y) rfl h)
  rw [← mk_real]
  exact mk_le_of_injective (f := fun x ↦ (⟨foot x, mem_range_self _⟩ : range foot))
    (fun _ _ h ↦ foot.inj (congrArg Subtype.val h))

private theorem closed_copy {s : Set Space} (hs : IsClosed s) {p : Space} (hp : p ∈ s)
    (r : ℝ) : copy p r ∈ s := by
  by_contra h
  have h' := hs.isOpen_compl.1 _ h
  cases p with
  | foot x => exact h hp
  | tip t | node _ _ _ t => exact h' t hp

private theorem copies {p : Space} (hp : p ∉ range foot) : Function.Injective (copy p) := by
  cases p with
  | foot x => exact (hp (mem_range_self x)).elim
  | tip _ | node _ _ _ _ => intro _ _ h; simpa [copy] using h

/-- Closed discrete sets contain only private ends, separable by their spines. -/
theorem collectionwise_hausdorff : CollectionwiseHausdorffSpace Space := by
  constructor
  intro D hc hd
  have h (p : D) : p.val ∈ range foot := by
    by_contra hp
    obtain ⟨U, ho, hu⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd p p.property
    have hm : p.val ∈ U := (show p.val ∈ U ∩ D by rw [hu]; exact rfl).1
    have e (t : ℝ) : copy p.val t = p.val := by
      have : copy p.val t ∈ U ∩ D := ⟨ho.1 _ hm t, closed_copy hc p.property t⟩
      rwa [hu, mem_singleton_iff] at this
    exact zero_ne_one (copies hp ((e 0).trans (e 1).symm))
  choose x hx using h
  refine ⟨fun p ↦ arm (x p), fun _ ↦ arm_open _, fun p ↦ ?_, fun p q hpq ↦ ?_⟩
  · change loc p.val = some (x p)
    rw [← hx p]
    exact rfl
  exact disjoint_left.mpr fun _ hp hq ↦ hpq <| Subtype.ext
    ((hx p).symm.trans ((congrArg foot (arm_eq hp hq)).trans (hx q)))

private def patch (x : ℝ) (N : ℤ) : Set Space := {p | match p with
  | tip _ => False
  | foot y => y = x
  | node y n k _ => y = x ∧ (n < N ∨ n = N ∧ k ≠ 0)}

private theorem patch_open (x : ℝ) (N : ℤ) : IsOpen (patch x N) := by
  refine ⟨fun p a t ↦ ?_, fun _ a ↦ False.elim a, fun y a ↦ ?_, ?_⟩
  · cases p <;> exact a
  · exact (eventually_lt_atBot N).mono fun _ hn _ _ ↦ ⟨a, .inl hn⟩
  rintro y n k t ⟨a, h⟩ m hm
  refine (eventually_gt_atTop 0).mono fun j hj ↦ ⟨a, ?_⟩
  unfold Follows at hm
  omega

private theorem patch_sub (x : ℝ) (N : ℤ) : patch x N ⊆ arm x := by
  rintro (t | y | ⟨y, n, k, r⟩) h
  · exact False.elim h
  · exact congrArg some h
  exact congrArg some h.1

private def upper (A : Set ℝ) (N : ℝ → ℤ) : Set Space := {p | match p with
  | tip _ => True
  | foot y => y ∉ A
  | node y n _ _ => y ∈ A → N y < n}

private theorem upper_open (A : Set ℝ) (N : ℝ → ℤ) : IsOpen (upper A N) := by
  refine ⟨fun p a t ↦ ?_, fun _ _ x ↦ ?_, fun y a ↦ ?_, ?_⟩
  · cases p <;> exact a
  · exact (eventually_gt_atTop (N x)).mono fun _ hn _ _ _ ↦ hn
  · exact .of_forall fun _ _ _ h ↦ False.elim (a h)
  intro x n k t h m hm
  refine .of_forall fun _ hx ↦ lt_of_lt_of_le (h hx) ?_
  unfold Follows at hm
  omega

private theorem patch_disjoint {A : Set ℝ} (N : ℝ → ℤ) {x : ℝ} (hx : x ∈ A) :
    Disjoint (patch x (N x)) (upper A N) := by
  apply disjoint_left.mpr
  rintro (t | y | ⟨y, n, k, r⟩) h g
  · exact h
  · exact g ((show y = x from h).symm ▸ hx)
  obtain ⟨rfl, h⟩ := h
  have := g hx
  omega

/-- Short open tails of the appropriate spines separate any countable
closed set from a disjoint closed set. -/
theorem pseudonormal : PseudonormalSpace Space := by
  constructor
  intro s t hcount hs ht hd
  have hsub : s ⊆ range foot := by
    intro p hp
    by_contra h
    have hu : (univ : Set ℝ).Countable :=
      (hcount.preimage (copies h)).mono fun r _ ↦ closed_copy hs hp r
    exact not_countable_univ hu
  let A := foot ⁻¹' s
  choose! N hN using fun x (hx : x ∈ A) ↦
    eventually_atBot.mp (ht.isOpen_compl.2.2.1 x (disjoint_left.mp hd hx))
  refine ⟨⋃ x ∈ A, patch x (N x), upper A N, isOpen_biUnion fun _ _ ↦ patch_open _ _,
    upper_open _ _, ?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨x, rfl⟩ := hsub hp
    exact mem_iUnion₂.mpr ⟨x, hp, rfl⟩
  · rintro (r | x | ⟨x, n, k, r⟩) hp
    · exact True.intro
    · exact fun hx ↦ disjoint_left.mp hd hx hp
    exact fun hx ↦ lt_of_not_ge fun h ↦ hN x hx n h k r hp
  apply disjoint_left.mpr
  intro p hp
  obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp hp
  exact disjoint_left.mp (patch_disjoint N hx) h

private theorem finite_layers (x : ℝ) (M N : ℤ) :
    IsCompact (⋃ n ∈ Icc M N, range (fun k ↦ node x n k 0)) := by
  refine (finite_Icc M N).isCompact_biUnion fun n _ ↦ ?_
  simpa only [insert_eq_of_mem (mem_range_self (f := fun k ↦ node x n k 0) 0)] using
    (to_node x n 0 0 n (.inl rfl)).isCompact_insert_range

/-- Each spine has an open lower portion covered by finitely many members.
Its upper tail is handled by a single member common to all spines. -/
theorem paracompact : ParacompactSpace Space := by
  classical
  apply Morita.paracompactSpace_of_locallyFinite_finiteCover
  intro ι U ho hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show tip 0 ∈ ⋃ i, U i by rw [hcov]; trivial)
  choose N hN using fun x ↦ eventually_atTop.1 ((ho i).2.1 0 hi x)
  let O : Option ℝ → Set Space
    | none => U i
    | some x => patch x (N x)
  refine ⟨Option ℝ, O, ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro (_|x)
    · exact ho i
    exact patch_open _ _
  · rintro (t | x | ⟨x, n, k, r⟩)
    · exact mem_iUnion.mpr ⟨none, (ho i).1 _ hi t⟩
    · exact mem_iUnion.mpr ⟨some x, rfl⟩
    rcases lt_or_ge n (N x) with h | h
    · exact mem_iUnion.mpr ⟨some x, rfl, .inl h⟩
    exact mem_iUnion.mpr ⟨none, hN x n h k r⟩
  · have aux (x : ℝ) : {j | (O j ∩ arm x).Nonempty}.Finite := by
      refine ((finite_singleton (some x)).insert none).subset ?_
      rintro (_|y) ⟨p, hp, h⟩
      · exact .inl rfl
      exact .inr (congrArg some (arm_eq (patch_sub y (N y) hp) h))
    rintro (t | x | ⟨x, n, k, r⟩)
    · refine ⟨upper univ N, (upper_open univ N).mem_nhds True.intro,
        (finite_singleton none).subset ?_⟩
      rintro (_|x) ⟨p, hp, h⟩
      · exact rfl
      exact False.elim (disjoint_left.mp (patch_disjoint N (mem_univ x)) hp h)
    · exact ⟨arm x, (arm_open x).mem_nhds rfl, aux x⟩
    exact ⟨arm x, (arm_open x).mem_nhds rfl, aux x⟩
  rintro (_|x)
  · exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr ⟨i, by simp, h⟩⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (show foot x ∈ ⋃ i, U i by rw [hcov]; trivial)
  obtain ⟨M, hM⟩ := eventually_atBot.mp ((ho j).2.2.1 x hj)
  obtain ⟨s, hs⟩ := (finite_layers x M (N x)).elim_finite_subcover U ho
    (by rw [hcov]; exact subset_univ _)
  refine ⟨insert j s, ?_⟩
  rintro (r | y | ⟨y, n, k, r⟩) h
  · exact False.elim h
  · change y = x at h
    subst y
    exact mem_iUnion₂.mpr ⟨j, by simp, hj⟩
  change y = x ∧ (n < N x ∨ n = N x ∧ k ≠ 0) at h
  obtain ⟨rfl, hn⟩ := h
  rcases le_total n M with h | h
  · exact mem_iUnion₂.mpr ⟨j, by simp, hM n h k r⟩
  obtain ⟨z, hz, h⟩ := mem_iUnion₂.mp <| hs <| mem_iUnion₂.mpr
    ⟨n, ⟨h, by omega⟩, mem_range_self k⟩
  exact mem_iUnion₂.mpr ⟨z, Finset.mem_insert_of_mem hz, (ho z).1 _ h r⟩

private def representative : Label → Option ℝ → Space
  | some (some (n, k)), some x => node x n k 0
  | some none, some x => foot x
  | _, _ => tip 0

private def region : Label → Option ℝ → Set Space
  | none, none => univ
  | some _, none => ∅
  | _, some x => arm x

private theorem region_open (l : Label) (i : Option ℝ) : IsOpen (region l i) := by
  cases i with
  | none =>
    cases l
    · exact isOpen_univ
    exact isOpen_empty
  | some x => cases l <;> exact arm_open x

private theorem loc_of_region {p : Space} {i : Option ℝ}
    (h : p ∈ region (label p) i) : loc p = i := by
  cases p <;> cases i <;> first | rfl | exact h | exact False.elim h

/-- Protect one closed layer at a time by keeping a single open set per
spine there, or a single set in total for the common end. -/
theorem subparacompact : SubparacompactSpace Space := by
  constructor
  intro U ho hc
  choose W hw hm using Refinements.member hc
  let V (l : Label) (i : Option ℝ) := W (representative l i) ∩ region l i
  let F (l : Label) := range (V l) ∪ (fun u ↦ u \ layer l) '' U
  have hv (p : Space) : p ∈ V (label p) (loc p) := by
    constructor
    · cases p with
      | tip t => exact (ho _ (hw (tip 0))).1 _ (hm _) t
      | foot x => exact hm (foot x)
      | node x n k t => exact (ho _ (hw (node x n k 0))).1 _ (hm _) t
    cases p <;> simp [region, arm, label, loc]
  have hF (l : Label) : OpenRefinement U (F l) := by
    constructor
    · rintro _ (⟨i, rfl⟩ | ⟨u, hu, rfl⟩)
      · exact (ho _ (hw _)).inter (region_open l i)
      exact (ho _ hu).sdiff (layer_closed l)
    · apply eq_univ_of_forall
      intro p
      by_cases h : label p = l
      · subst l
        exact mem_sUnion.mpr ⟨_, .inl (mem_range_self _), hv p⟩
      exact mem_sUnion.mpr ⟨_, .inr ⟨_, hw p, rfl⟩, hm p, h⟩
    rintro _ (⟨i, rfl⟩ | ⟨u, hu, rfl⟩)
    · exact ⟨_, hw _, inter_subset_left⟩
    exact ⟨u, hu, sdiff_subset⟩
  obtain ⟨e, he⟩ := exists_surjective_nat Label
  refine ⟨fun n ↦ F (e n), fun n ↦ hF _, fun p ↦ ?_⟩
  obtain ⟨n, hn⟩ := he (label p)
  refine ⟨n, ?_⟩
  simp only [hn]
  have eq {u : Set Space} (hu : u ∈ F (label p)) (hp : p ∈ u) : u = V (label p) (loc p) := by
    rcases hu with ⟨i, rfl⟩ | ⟨v, _, rfl⟩
    · rw [loc_of_region hp.2]
    exact (hp.2 rfl).elim
  exact fun _ hu _ hv ↦ (eq hu.1 hu.2).trans (eq hv.1 hv.2).symm

end TopologyByExample.TwoEndedSpines
