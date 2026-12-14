/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.RigidBranch
public import TopologyByExample.Spaces.RigidCellLabels
public import TopologyByExample.Theorems.GridProperties

/-!
# Embedding spaces in rigid spaces without adding convergent sequences

Give every point of the original space a separate continuum of markers
in a tree. A neighbourhood of that point must contain all but countably
many of its markers. The original points are exactly the points where a
set of size at most continuum can accumulate. Each tree point has its
own larger minimum size for such a set. Homeomorphisms therefore fix
the entire tree, and the markers then determine the original points.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Filter Function

namespace TopologyByExample.Spaces.RigidEnvelope

open RigidCellLabels

local instance : Infinite CellIndex := Cardinal.infinite_iff.mpr
  (aleph0_le_continuum.trans ((cantor _).trans large_index).le)

/-- An index for each finite word. -/
def wordCode : List CellIndex ≃ CellIndex :=
  Classical.choice (Cardinal.eq.mp (mk_list_eq_mk CellIndex))

/-- Each vertex has its own cardinal bound for pruning branches. -/
def k (x : List CellIndex) := label (0, wordCode x)

theorem large (x : List CellIndex) : 𝔠 < k x := (cantor _).trans (large_label _)

instance : Fact (∀ x, ℵ₀ < k x) := ⟨fun x ↦ aleph0_lt_continuum.trans (large x)⟩

theorem upper (x : List CellIndex) : k x ≤ #CellIndex := by
  let f : (k x).out → CellIndex := fun i ↦ (fiberEquiv 0).symm ⟨wordCode x, i⟩
  have hi : Injective f := fun _ _ h ↦
    eq_of_heq (Sigma.mk.inj ((fiberEquiv 0).symm.injective h)).2
  exact (mk_out _).symm.le.trans (mk_le_of_injective hi)

/-- The open part of the envelope. -/
abbrev Tree := Branch.X k

variable (Z : Type)

/-- The old points and the tree vertices are disjoint. -/
inductive Space
  /-- A point of the closed copy of the original space. -/
  | base (z : Z)
  /-- A vertex of the open tree. -/
  | node (x : Tree)

open Space

variable [Fact (#Z ≤ 2 ^ 𝔠)]

theorem enough : #((Z × ℝ) ⊕ ℝ) ≤ #CellIndex := by
  have h := aleph0_le_continuum.trans (cantor 𝔠).le
  rw [mk_sum, lift_id, lift_id, mk_real]
  refine (add_le_add ?_ (cantor 𝔠).le).trans ((Cardinal.add_eq_self h).le.trans large_index.le)
  rw [mk_prod, lift_id, lift_id, mk_real]
  exact (mul_le_mul' (Fact.out : #Z ≤ 2 ^ 𝔠) (cantor 𝔠).le).trans_eq (mul_eq_self h)

/-- Allocate a different letter to every marker. -/
def assign : ((Z × ℝ) ⊕ ℝ) ↪ CellIndex := Classical.choice (le_def _ _ |>.mp (enough Z))

variable {Z}

/-- Distinct points use disjoint sets of markers. -/
def mark (z : Z) (r : ℝ) : Tree := Branch.pt k [assign Z (.inl (z, r))]

theorem mark_inj {z w : Z} {r s : ℝ} (h : mark z r = mark w s) : z = w ∧ r = s := by
  have he := Sum.inl.inj ((assign Z).injective (List.cons.inj h).1)
  exact ⟨congrArg Prod.fst he, congrArg Prod.snd he⟩

variable [TopologicalSpace Z]

instance : TopologicalSpace (Space Z) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ IsOpen (node ⁻¹' U) ∧
    ∀ z, base z ∈ U → {r | node (mark z r) ∉ U}.Countable
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, hU.2.1.inter hV.2.1, fun z hz ↦ ?_⟩
    exact ((hU.2.2 z hz.1).union (hV.2.2 z hz.2)).mono fun _ h ↦ not_and_or.mp h
  isOpen_sUnion F hF := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U h ↦ (hF U h).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U h ↦ (hF U h).2.1
    · rintro z ⟨U, hU, hz⟩
      exact ((hF U hU).2.2 z hz).mono fun _ h ↦ fun hr ↦ h ⟨U, hU, hr⟩

theorem treeEmbedding : IsOpenEmbedding (node : Tree → Space Z) := by
  have hi : Injective (node : Tree → Space Z) := fun _ _ h ↦ node.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.2.1) hi ?_
  intro U ho
  refine ⟨?_, by rwa [preimage_image_eq _ hi], ?_⟩
  · have e : (base : Z → Space Z) ⁻¹' (node '' U) = ∅ := by ext; simp
    rw [e]
    exact isOpen_empty
  · rintro z ⟨x, _, h⟩
    cases h

theorem baseEmbedding : IsClosedEmbedding (base : Z → Space Z) := by
  have hi : Injective (base : Z → Space Z) := fun _ _ h ↦ base.inj h
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro U hc
  rw [← isOpen_compl_iff]
  refine ⟨by rw [preimage_compl, preimage_image_eq _ hi]; exact hc.isOpen_compl, ?_, ?_⟩
  · have e : (node : Tree → Space Z) ⁻¹' (base '' U)ᶜ = Set.univ := by ext; simp
    rw [e]
    exact isOpen_univ
  · simp

theorem treeLower (x : Tree) {A : Set (Space Z)}
    (hx : node x ∉ A) (hc : node x ∈ closure A) : k x ≤ #A := by
  have he := (treeEmbedding (Z := Z))
  have ht : x ∈ closure (node ⁻¹' A) :=
    he.isOpenMap.preimage_closure_subset_closure_preimage hc
  refine (Branch.lower k x (A := node ⁻¹' A) hx ht).trans ?_
  exact mk_le_of_injective (f := fun a : node ⁻¹' A ↦ (⟨node a.val, a.property⟩ : A))
    (fun _ _ h ↦ Subtype.ext (he.injective (congrArg Subtype.val h)))

theorem marked (z : Z) : base z ∈ closure (range (node ∘ mark z)) := by
  rw [mem_closure_iff]
  intro U ho hz
  by_contra h
  apply (not_countable_univ (α := ℝ))
  refine (ho.2.2 z hz).mono ?_
  intro r _ hr
  exact h ⟨_, hr, r, rfl⟩

theorem smallClosed (A : Set Tree) (ha : #A ≤ 𝔠) : IsClosed A := by
  refine isClosed_of_closure_subset fun x hx ↦ by_contra fun hn ↦ ?_
  exact (large x).not_ge ((Branch.lower k x hn hx).trans ha)

private theorem markerClosed (z : Z) [T1Space Z] :
    IsClosed (insert (base z) (range (node ∘ mark z))) := by
  rw [← isOpen_compl_iff]
  have hb : base ⁻¹' (insert (base z) (range (node ∘ mark z)))ᶜ = ({z} : Set Z)ᶜ := by
    ext; simp
  have ht : node ⁻¹' (insert (base z) (range (node ∘ mark z)))ᶜ = (range (mark z))ᶜ := by
    ext; simp [eq_comm]
  refine ⟨by rw [hb]; exact isClosed_singleton.isOpen_compl, ?_, ?_⟩
  · rw [ht]
    exact (smallClosed _ (mk_range_le.trans mk_real.le)).isOpen_compl
  · intro w hw
    refine countable_empty.mono ?_
    rintro r hr
    have hp := not_not.mp (show ¬ node (mark w r) ∉ insert (base z)
      (range (node ∘ mark z)) from hr)
    rcases hp with h | ⟨s, he⟩
    · cases h
    exact (hw (Or.inl (congrArg base (mark_inj (node.inj he)).1.symm))).elim

private theorem noSwap (e : Space Z ≃ₜ Space Z) (z : Z) (x : Tree) (he : e (base z) = node x) :
    False := by
  let A : Set (Space Z) := range (node ∘ mark z)
  have hn : node x ∉ e '' A := by
    rintro ⟨_, ⟨r, rfl⟩, h⟩
    cases e.injective (h.trans he.symm)
  have hc : node x ∈ closure (e '' A) := he ▸
    image_closure_subset_closure_image e.continuous (mem_image_of_mem _ (marked z))
  exact (large x).not_ge ((treeLower x hn hc).trans
    (mk_image_le.trans (mk_range_le.trans mk_real.le)))

private theorem transfer (e : Space Z ≃ₜ Space Z) (x y : Tree) (he : e (node x) = node y) :
    k y ≤ k x := by
  obtain ⟨A, hn, hc, ha⟩ := Branch.witness k upper x
  have hy : node y ∉ (e ∘ node) '' A := by
    rintro ⟨z, hz, he'⟩
    exact hn (node.inj (e.injective (he'.trans he.symm)) ▸ hz)
  refine (treeLower y hy ?_).trans (mk_image_le.trans ha)
  rw [← he]
  exact image_closure_subset_closure_image (e.continuous.comp treeEmbedding.continuous)
    (mem_image_of_mem _ hc)

theorem fixedNode (e : Space Z ≃ₜ Space Z) (x : Tree) : e (node x) = node x := by
  cases he : e (node x) with
  | base z => exact (noSwap e.symm z x (e.symm_apply_eq.mpr he.symm)).elim
  | node y =>
    have h := le_antisymm (transfer e x y he) (transfer e.symm y x (e.symm_apply_eq.mpr he.symm))
    exact congrArg node (wordCode.injective (congrArg Prod.snd (label_injective h)))

instance [T1Space Z] : RigidSpace (Space Z) where
  out e := by
    apply Homeomorph.ext
    rintro (z | x)
    · change e (base z) = base z
      have hc := image_closure_subset_closure_image e.continuous
        (mem_image_of_mem _ (marked z))
      have hs : e '' range (node ∘ mark z) ⊆ insert (base z) (range (node ∘ mark z)) := by
        rintro _ ⟨_, ⟨r, rfl⟩, rfl⟩
        exact Or.inr ⟨r, (fixedNode e _).symm⟩
      rcases closure_minimal hs (markerClosed z) hc with h | ⟨r, he⟩
      · exact h
      exact (noSwap e z _ he.symm).elim
    · exact fixedNode e x

/-- The topology at a base point permits the omission of any countable
set of tree vertices. -/
theorem closedNodes (A : Set Tree) (ha : A.Countable) :
    IsClosed ((node : Tree → Space Z) '' A) := by
  rw [← isOpen_compl_iff]
  have hi := (treeEmbedding (Z := Z)).injective
  have he : (base : Z → Space Z) ⁻¹' (node '' A)ᶜ = Set.univ := by ext; simp
  refine ⟨by rw [he]; exact isOpen_univ, ?_, fun z _ ↦ ?_⟩
  · rw [preimage_compl, preimage_image_eq _ hi]
    exact (Branch.closed_countable k A ha).isOpen_compl
  · have hm : Injective (mark z) := fun _ _ h ↦ (mark_inj h).2
    refine (ha.preimage hm).mono ?_
    intro r h
    have hr : node (mark z r) ∈ (node : Tree → Space Z) '' A := not_not.mp h
    obtain ⟨x, hx, heq⟩ := hr
    change mark z r ∈ A
    rwa [← hi heq]

instance [T1Space Z] : T1Space (Space Z) where
  t1 := by
    rintro (z | x)
    · simpa using (baseEmbedding (Z := Z)).isClosedMap _ (isClosed_singleton (x := z))
    · simpa using (closedNodes (Z := Z) _ (countable_singleton x))

instance [SequentiallyDiscreteSpace Z] : SequentiallyDiscreteSpace (Space Z) where
  eventually_eq_of_tendsto u p hu := by
    have hi := (treeEmbedding (Z := Z)).injective
    let A := (node : Tree → Space Z) ⁻¹' (range u \ {p})
    have hA : A.Countable := ((countable_range u).mono sdiff_subset).preimage hi
    have hn : p ∉ node '' A := by
      rintro ⟨x, hx, rfl⟩
      exact hx.2 rfl
    have hev := hu.eventually ((closedNodes A hA).isOpen_compl.eventually_mem hn)
    cases p with
    | node x =>
      filter_upwards [hev, hu.eventually (treeEmbedding.isOpen_range.eventually_mem
        (mem_range_self x))] with n h ⟨y, hy⟩
      exact by_contra fun hne ↦ h ⟨y, ⟨⟨n, hy.symm⟩, fun he ↦ hne (hy.symm.trans he)⟩, hy⟩
    | base z =>
      have : Nonempty Z := ⟨z⟩
      let v := invFun (base : Z → Space Z) ∘ u
      have he : u =ᶠ[atTop] (base ∘ v) := by
        filter_upwards [hev] with n h
        refine (invFun_eq ?_).symm
        cases he : u n with
        | base w => exact mem_range_self w
        | node y =>
          exact (h ⟨y, ⟨⟨n, he⟩, by simp⟩, he.symm⟩).elim
      have ht : Tendsto v atTop (𝓝 z) :=
        baseEmbedding.isInducing.tendsto_nhds_iff.mpr (hu.congr' he)
      filter_upwards [he, SequentiallyDiscreteSpace.eventually_eq_of_tendsto v z ht]
        with n hn hv
      exact hn.trans (congrArg base hv)

end TopologyByExample.Spaces.RigidEnvelope
