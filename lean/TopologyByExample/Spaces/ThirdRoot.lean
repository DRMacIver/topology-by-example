/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.SecondRoot
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Compactness.Lindelof

/-!
# A rigid totally disconnected space with a sequence having two limits

The second root is the limit of two disjoint sequences of children. Adjoin
a third root as a second limit of the first sequence. The second sequence
still converges to the second root alone. This distinguishes the added roots,
because every injective sequence converging to the third root also converges
to the second.

Collapsing the two new roots gives a continuous map back to the original
two-root space. A connected subset lies in a single fibre, which is finite
and discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Spaces.ThirdRoot

open SecondRoot (child child_injective child_tendsto separate_children)

local notation "Y" => SecondRoot.X
local notation "p" => SecondRoot.X.added

/-- The two-root space with a third root. -/
inductive X where
  /-- Points of the two-root space. -/
  | old : Y → X
  /-- The new root. -/
  | added : X

open X

/-- Indices of children converging to both added roots. -/
def even (n : ℕ) := Infinite.natEmbedding BranchCard.I (2 * n)

/-- Indices of children converging only to the second root. -/
def odd (n : ℕ) := Infinite.natEmbedding BranchCard.I (2 * n + 1)

private theorem even_inj : Function.Injective even := by
  intro m n h
  have := (Infinite.natEmbedding BranchCard.I).injective h
  omega

private theorem odd_inj : Function.Injective odd := by
  intro m n h
  have := (Infinite.natEmbedding BranchCard.I).injective h
  omega

/-- Each open set containing the third root must contain a tail of the even sequence. -/
instance : TopologicalSpace X where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (added ∈ U → ∀ᶠ n in atTop, old (child (even n)) ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1, fun h ↦ (hu.2 h.1).and (hv.2 h.2)⟩
  isOpen_sUnion F hf := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hf U hu).1
    rintro ⟨U, hu, hp⟩
    exact ((hf U hu).2 hp).mono fun _ h ↦ mem_sUnion.mpr ⟨U, hu, h⟩

private theorem open_iff {U : Set X} : IsOpen U ↔ IsOpen (old ⁻¹' U) ∧
    (added ∈ U → ∀ᶠ n in atTop, old (child (even n)) ∈ U) := Iff.rfl

private theorem old_inj : Function.Injective old := fun _ _ h ↦ old.inj h

private theorem old_open : IsOpenEmbedding old := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ (open_iff.mp h).1) old_inj ?_
  intro U hu
  rw [open_iff, preimage_image_eq _ old_inj]
  exact ⟨hu, by rintro ⟨_, _, h⟩; cases h⟩

private theorem avoids {u : ℕ → X} (hu : Function.Injective u) (x : X) :
    ∀ᶠ n in atTop, u n ≠ x := by
  rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
  simp only [not_not]
  exact (finite_singleton x).preimage hu.injOn

instance : T1Space X where
  t1 x := by
    rw [← isOpen_compl_iff, open_iff]
    cases x with
    | added =>
      have he : old ⁻¹' ({added} : Set X)ᶜ = univ := by ext; simp
      exact ⟨he.symm ▸ isOpen_univ, fun h ↦ (h rfl).elim⟩
    | old x =>
      have he : old ⁻¹' ({old x} : Set X)ᶜ = {x}ᶜ := by ext; simp
      exact ⟨he.symm ▸ isClosed_singleton.isOpen_compl, fun _ ↦
        avoids (old_inj.comp (child_injective.comp even_inj)) (old x)⟩

/-- Identify the third root with the second one. -/
def collapse : X → Y
  | old x => x
  | added => p

private theorem collapse_continuous : Continuous collapse := by
  rw [continuous_def]
  intro U hu
  exact open_iff.mpr ⟨hu, fun h ↦ (child_tendsto even_inj).eventually (hu.eventually_mem h)⟩

instance : TotallyDisconnectedSpace X where
  isTotallyDisconnected_univ := by
    intro A _ ha
    rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha'⟩
    · exact subsingleton_empty
    have hi := (ha.image collapse collapse_continuous.continuousOn).subsingleton
    have hf : A.Finite := by
      refine ((finite_singleton (old (collapse a))).insert added).subset ?_
      rintro (x | _) hx
      · exact Or.inr (congrArg old (hi (mem_image_of_mem _ hx) (mem_image_of_mem _ ha')))
      exact Or.inl rfl
    exact ha.isDiscrete_iff_subsingleton.mp hf.isDiscrete

private theorem even_first : Tendsto (old ∘ child ∘ even) atTop (𝓝 (old p)) :=
  (old_open.continuous.tendsto p).comp (child_tendsto even_inj)

private theorem even_second : Tendsto (old ∘ child ∘ even) atTop (𝓝 added) :=
  tendsto_nhds.mpr fun _ hu h ↦ (open_iff.mp hu).2 h

/-- The even sequence converges to two distinct roots. -/
theorem notUS : ¬ UniqueSequentialLimitsSpace X := by
  intro hu
  cases hu.eq_of_tendsto even_first even_second

private theorem same_collapse {u : ℕ → X} {a b : X} (ha : Tendsto u atTop (𝓝 a))
    (hb : Tendsto u atTop (𝓝 b)) : collapse a = collapse b :=
  UniqueSequentialLimitsSpace.eq_of_tendsto ((collapse_continuous.tendsto a).comp ha)
    ((collapse_continuous.tendsto b).comp hb)

private theorem second_limit {u : ℕ → X} (hu : Function.Injective u)
    (h : Tendsto u atTop (𝓝 added)) : Tendsto u atTop (𝓝 (old p)) := by
  have ht := (old_open.continuous.tendsto p).comp ((collapse_continuous.tendsto added).comp h)
  apply ht.congr'
  filter_upwards [avoids hu added] with n hn
  change old (collapse (u n)) = u n
  cases he : u n with
  | added => exact (hn he).elim
  | old y => rfl

private theorem odd_first : Tendsto (old ∘ child ∘ odd) atTop (𝓝 (old p)) :=
  (old_open.continuous.tendsto p).comp (child_tendsto odd_inj)

private theorem odd_unique {z : X} (h : Tendsto (old ∘ child ∘ odd) atTop (𝓝 z)) :
    z = old p := by
  cases z with
  | old y => exact congrArg old (same_collapse h odd_first)
  | added =>
    obtain ⟨U, hu, hU, havoid⟩ := separate_children (f := even) (g := odd) (by
      intro n m he
      have hn : 2 * n = 2 * m + 1 := (Infinite.natEmbedding BranchCard.I).injective he
      omega)
    let V := insert added (old '' U)
    have he : old ⁻¹' V = U := by ext; simp [V]
    have ho : IsOpen V := by
      rw [open_iff, he]
      exact ⟨hu, fun _ ↦ Eventually.of_forall fun n ↦ Or.inr ⟨_, hU n, rfl⟩⟩
    obtain ⟨n, hn⟩ := (h.eventually (ho.eventually_mem (mem_insert _ _))).exists
    exact (havoid n (he ▸ (show child (odd n) ∈ old ⁻¹' V from hn))).elim

private theorem fixed_added (e : X ≃ₜ X) : e added = added := by
  have hp : e (old p) ≠ added := by
    intro he
    have h := (e.continuous.tendsto _).comp odd_first
    rw [he] at h
    have ht := second_limit (e.injective.comp (old_inj.comp (child_injective.comp odd_inj))) h
    have he' : e.symm (old p) = old p := odd_unique (by
      simpa [Function.comp_def] using (e.symm.continuous.tendsto _).comp ht)
    have : old p = added := (e.symm_apply_eq.mp he').trans he
    cases this
  have hc := same_collapse ((e.continuous.tendsto added).comp even_second)
    ((e.continuous.tendsto (old p)).comp even_first)
  cases ha : e added with
  | added => rfl
  | old y =>
    cases hb : e (old p) with
    | added => exact (hp hb).elim
    | old z =>
      rw [ha, hb] at hc
      have he := e.injective (ha.trans ((congrArg old (show y = z from hc)).trans hb.symm))
      cases he

instance : RigidSpace X where
  out e := by
    have he : e '' range old = range old := by
      have h : range old = ({added} : Set X)ᶜ := by
        ext y
        cases y <;> simp
      rw [h, e.image_compl, image_singleton, fixed_added]
    let a := old_open.toIsEmbedding.toHomeomorph
    let b := (e.image (range old)).trans (Homeomorph.setCongr he)
    let g := a.trans (b.trans a.symm)
    have hg : g = Homeomorph.refl _ :=
      RigidSpace.out g
    apply Homeomorph.ext
    rintro (x | _)
    · have hx : a.symm (b (a x)) = x := DFunLike.congr_fun hg x
      exact congrArg Subtype.val (a.symm_apply_eq.mp hx)
    exact fixed_added e

instance : Uncountable X := old_inj.uncountable

instance : HasNontrivialConvergentSequence X where
  out := ⟨_, _, old_inj.comp (child_injective.comp even_inj), even_first⟩

/-- The first sequence together with the second root is infinite and compact. -/
theorem notAnticompact : ¬ AnticompactSpace X := by
  intro h
  exact (infinite_range_of_injective (old_inj.comp (child_injective.comp even_inj)))
    ((h.finite_of_isCompact _ even_first.isCompact_insert_range).subset (subset_insert _ _))

private theorem even_discrete : IsDiscrete (range (old ∘ child ∘ even)) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  let g (m : ℕ) := if m = n then even (n + 1) else even m
  obtain ⟨U, ho, hU, havoid⟩ := separate_children (f := fun _ ↦ even n) (g := g) (by
    intro _ m
    by_cases h : m = n <;> simp [g, h, even_inj.eq_iff, Ne.symm])
  refine ⟨old '' U, old_open.isOpenMap _ ho, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨⟨_, hU 0, rfl⟩, mem_range_self n⟩)⟩
  rintro _ ⟨⟨y, hy, he⟩, m, rfl⟩
  have hmy : y = child (even m) := old_inj he
  subst y
  have hmn : m = n := by
    by_contra hne
    exact havoid m (by simpa [g, hne] using hy)
  subst m
  exact rfl

/-- Adjoining either limit to the even sequence gives a compact set.
Their intersection is an infinite discrete subspace. -/
theorem notCoherent : ¬ CoherentSpace X := by
  intro h
  have hs (A : Set X) : IsSaturated A :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have he : a = b := by simpa [SpecLE] using hab
      exact he ▸ ha
  have hc := h.isCompact_inter _ _ even_first.isCompact_insert_range (hs _)
    even_second.isCompact_insert_range (hs _)
  have he (A : Set X) : insert (old p) A ∩ insert added A = A := by
    ext z
    simp only [mem_inter_iff, mem_insert_iff]
    grind
  rw [he] at hc
  exact (infinite_range_of_injective (old_inj.comp (child_injective.comp even_inj)))
    (hc.finite even_discrete)

open BranchCard Cardinal

local instance : Fact (∀ x, ℵ₀ < k x) := ⟨large⟩

/-- The original vertices inside the three-root space. -/
def oldTree : Branch.X k → X := old ∘ SecondRoot.X.old

/-- Adding the roots does not change the original topology. -/
theorem emb : IsOpenEmbedding oldTree := old_open.comp SecondRoot.old_open

/-- Each added root is a limit of original vertices. -/
theorem dense : DenseRange oldTree := by
  have h : ∀ᶠ n in atTop, (old ∘ child ∘ even) n ∈ range oldTree := by
    filter_upwards [avoids (old_inj.comp (child_injective.comp even_inj)) (old p)] with n hn
    change old (child (even n)) ∈ range oldTree
    cases he : child (even n) with
    | old x => exact ⟨x, rfl⟩
    | added => exact (hn (congrArg old he)).elim
  rintro ((x | _) | _)
  · exact subset_closure (mem_range_self x)
  · exact mem_closure_of_tendsto even_first h
  exact mem_closure_of_tendsto even_second h

private theorem subtree_closed (x : Branch.X k) (hx : Branch.val k x ≠ []) :
    IsClosed (oldTree '' Branch.basic k x ∅) := by
  have he : oldTree '' Branch.basic k x ∅ =
      collapse ⁻¹' (SecondRoot.X.old '' Branch.basic k x ∅) := by
    ext z
    cases z <;> simp [oldTree, collapse]
  exact he ▸ (SecondRoot.subtree_clopen x hx).isClosed.preimage collapse_continuous

-- Take a non-root vertex whose label is larger than some other label.
private theorem large_vertex : ∃ x y : List I, x ≠ [] ∧ k y < k x := by
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  rcases lt_or_gt_of_ne (BranchCard.inj.ne (show [i] ≠ [i,i] by simp)) with h | h
  · exact ⟨[i,i], [i], by simp, h⟩
  exact ⟨[i], [i,i], by simp, h⟩

-- Any neighbourhood of that vertex contains an uncountable closed discrete
-- family of children. Separate all these children by a single open cover of X.
private theorem wide_cover {x y : List I} (hx : x ≠ []) (hxy : k y < k x)
    {V : Set X} (ho : IsOpen V) (hv : oldTree (Branch.pt k x) ∈ V) :
    ∃ W : X → Set X, (∀ z, IsOpen (W z)) ∧ (∀ z, z ∈ W z) ∧
      ∀ A : Set X, A.Countable → ¬ V ⊆ ⋃ z ∈ A, W z := by
  obtain ⟨T, ht, hsub⟩ := (Branch.nhds k (Branch.pt k x) _).mp
    ((ho.preimage emb.continuous).mem_nhds hv)
  have hsize : k y ≤ #(Tᶜ : Set I) := by
    rw [mk_compl_of_infinite T (ht.trans_le (BranchCard.bound x))]
    exact BranchCard.bound y
  obtain ⟨B, hb⟩ := le_mk_iff_exists_set.mp hsize
  let S : Set I := Subtype.val '' B
  have hs : #S = k y := (mk_image_eq Subtype.val_injective).trans hb
  let f (j : I) := oldTree (Branch.pt k (j :: x))
  let D := f '' S
  have hi : Function.Injective f := fun _ _ h ↦ (List.cons.inj (emb.injective h)).1
  have hu : ¬ D.Countable := by
    intro hc
    have hm : #D ≤ ℵ₀ := mk_le_aleph0_iff.mpr hc.to_subtype
    rw [show #D = #S from mk_image_eq hi, hs] at hm
    exact (large y).not_ge hm
  have hd : D ⊆ V := by
    rintro _ ⟨_, ⟨j, _, rfl⟩, rfl⟩
    exact hsub (Or.inr ⟨j.val, j.property, List.suffix_refl _⟩)
  have isolate (z : X) : ∃ U : Set X, IsOpen U ∧ z ∈ U ∧ U ∩ D ⊆ {z} := by
    by_cases hz : z = oldTree (Branch.pt k x)
    · subst z
      refine ⟨oldTree '' Branch.basic k (Branch.pt k x) S, emb.isOpenMap _
        (Branch.basic_open k _ _ (hs.trans_lt hxy)), ⟨_, Branch.mem_basic _ _ _, rfl⟩, ?_⟩
      rintro _ ⟨⟨w, hw, he⟩, j, hj, rfl⟩
      have he' : w = Branch.pt k (j :: x) := emb.injective he
      subst w
      rcases hw with h | ⟨b, hbs, hbj⟩
      · exact congrArg oldTree h
      have he : b :: x = j :: x := hbj.eq_of_length rfl
      exact (hbs ((List.cons.inj he).1.symm ▸ hj)).elim
    by_cases hz' : z ∈ oldTree '' Branch.basic k (Branch.pt k x) ∅
    · obtain ⟨w, hw, rfl⟩ := hz'
      obtain ⟨j, _, hj⟩ := Or.resolve_left hw (fun h ↦ hz (congrArg oldTree h))
      refine ⟨oldTree '' Branch.basic k w ∅, emb.isOpenMap _
        (Branch.basic_open k _ _ (Branch.empty_lt _ _)), ⟨_, Branch.mem_basic _ _ _, rfl⟩, ?_⟩
      rintro _ ⟨⟨a, ha, he⟩, b, _, rfl⟩
      have he' : a = Branch.pt k (b :: x) := emb.injective he
      subst a
      have he : Branch.val k w = b :: x :=
        (Branch.basic_suffix k ha).eq_of_length_le hj.length_le
      exact congrArg oldTree (show Branch.pt k (b :: x) = w from he.symm)
    refine ⟨_, (subtree_closed (Branch.pt k x) hx).isOpen_compl, hz', ?_⟩
    rintro _ ⟨h, j, _, rfl⟩
    exact (h ⟨_, Or.inr ⟨j, notMem_empty j, List.suffix_refl _⟩, rfl⟩).elim
  choose W hW hm hi using isolate
  refine ⟨W, hW, hm, fun A ha hc ↦ hu (ha.mono ?_)⟩
  intro z hz
  obtain ⟨w, hw, hwz⟩ := mem_iUnion₂.mp (hc (hd hz))
  exact (show z = w from hi w ⟨hwz, hz⟩).symm ▸ hw

/-- No countable subcover suffices for the neighbourhood found above. -/
theorem notLindelof : ¬ LindelofSpace X := by
  intro h
  obtain ⟨_, _, hx, hxy⟩ := large_vertex
  obtain ⟨W, ho, hm, hn⟩ := wide_cover hx hxy isOpen_univ (mem_univ _)
  obtain ⟨A, ha, hc⟩ := isLindelof_univ.elim_countable_subcover W ho
    (fun z _ ↦ mem_iUnion.mpr ⟨z, hm z⟩)
  exact hn A ha hc

/-- At the chosen vertex, no neighbourhood is way below the entire space. -/
theorem notCoreCompact : ¬ CoreCompactSpace X := by
  intro h
  obtain ⟨x, _, hx, hxy⟩ := large_vertex
  obtain ⟨V, hv, hm, hw⟩ := h.exists_wayBelowOpen univ isOpen_univ
    (oldTree (Branch.pt k x)) (mem_univ _)
  obtain ⟨W, ho, hz, hn⟩ := wide_cover hx hxy hv hm
  have hc := hw.2 (W '' univ) (by rintro _ ⟨z, _, rfl⟩; exact ho z)
    (fun z _ ↦ ⟨_, ⟨z, mem_univ _, rfl⟩, hz z⟩)
  obtain ⟨A, _, ha, hcov⟩ :=
    (exists_subset_image_finite_and («p» := fun t ↦ V ⊆ ⋃₀ t)).mp hc
  exact hn A ha.countable (by simpa using hcov)

end TopologyByExample.Spaces.ThirdRoot
