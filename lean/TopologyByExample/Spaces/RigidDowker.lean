/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BranchCard
public import TopologyByExample.Spaces.RigidTreeProperties

/-!
# A rigid Dowker space

Make the points of Balogh's space roots of trees. Use the distinct cardinal
labels of the rigid cardinal tree, requiring only that an open set containing a
node contain all but a small set of its immediate children. This lets a separator
propagate down the tree until meeting one of the prescribed closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RigidDowker

open Cardinal Topology TopologicalSpace Set Spaces.BranchCard

/-- A point of Balogh's space and a finite word in the large alphabet. -/
structure Space where
  /-- The foot of the tree. -/
  foot : Balogh.Space
  /-- The path, starting at the most recent step. -/
  word : List I

/-- The alphabet is large enough to distinguish the roots. -/
theorem size : #Balogh.Space ≤ #I := by
  have h : Function.Injective (fun x : Balogh.Space ↦ (x.index, x.height)) := by
    rintro ⟨a, n⟩ ⟨b, m⟩ he
    simpa using he
  refine (mk_le_of_injective h).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_nat, show #Balogh.Index = 𝔠 from mk_set_nat]
  exact (mul_lt_of_lt ((aleph0_le_continuum.trans (cantor _).le).trans huge.le)
    ((cantor _).trans huge) (aleph0_le_continuum.trans_lt ((cantor _).trans huge))).le

/-- An injection of the base into the alphabet. -/
def code : Balogh.Space ↪ I := Classical.choice size

/-- The bound on omissions at a vertex. -/
def label (x : Space) : Cardinal := k (code x.foot :: x.word)

private theorem large' (x : Space) : ℵ₀ < label x := large _

private theorem unique : Function.Injective label := by
  rintro ⟨a, v⟩ ⟨b, w⟩ h
  simpa using inj h

/-- Include a point as a root. -/
def root (d : Balogh.Space) : Space := ⟨d, []⟩

/-- Prepend one letter to the path. -/
def child (x : Space) (i : I) : Space := ⟨x.foot, i :: x.word⟩

/-- The letters of the missing children. -/
def omitted (x : Space) (U : Set Space) := {i | child x i ∉ U}

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (root ⁻¹' U) ∧ ∀ x ∈ U, #(omitted x U) < label x
  isOpen_univ := by
    refine ⟨by simp, fun x _ ↦ ?_⟩
    simpa [omitted] using (aleph0_pos.trans (large' x))
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun x hx ↦ ?_⟩
    have he : omitted x (U ∩ V) ⊆ omitted x U ∪ omitted x V := by
      intro i hi
      exact or_iff_not_imp_left.mpr fun h hv ↦ hi ⟨not_not.mp h, hv⟩
    exact (mk_le_mk_of_subset he).trans_lt ((mk_union_le _ _).trans_lt
      (add_lt_of_lt (large' x).le (hu.2 x hx.1) (hv.2 x hx.2)))
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro x ⟨U, hu, hx⟩
      exact (mk_le_mk_of_subset (show omitted x (⋃₀ S) ⊆ omitted x U from
        fun _ hi hm ↦ hi (subset_sUnion_of_mem hu hm))).trans_lt ((hs U hu).2 x hx)

private theorem no_omissions (x : Space) {U : Set Space} (h : ∀ i, child x i ∈ U) :
    #(omitted x U) < label x := by
  have he : omitted x U = ∅ := eq_empty_of_forall_notMem fun i hi ↦ hi (h i)
  simpa [he] using (aleph0_pos.trans (large' x))

private theorem closed_root : IsClosedEmbedding root := by
  have hr : Continuous root := continuous_def.mpr fun _ h ↦ h.1
  have hf : Continuous Space.foot := by
    apply continuous_def.mpr
    intro U hu
    exact ⟨hu, fun x hx ↦ no_omissions x fun _ ↦ hx⟩
  refine ⟨IsEmbedding.of_leftInverse (f := Space.foot) (fun _ ↦ rfl) hf hr, ?_⟩
  apply isOpen_compl_iff.mp
  exact ⟨by simp, fun x _ ↦ no_omissions x fun _ ↦ by simp [child, root]⟩

/-- The closed copy of Balogh's space obstructs countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Space :=
  fun _ ↦ Balogh.not_countablyMetacompactSpace closed_root.countablyMetacompactSpace

instance : T1Space Space where
  t1 y := by
    apply isOpen_compl_iff.mp
    constructor
    · rw [preimage_compl]
      have hs : (root ⁻¹' {y}).Subsingleton :=
        subsingleton_singleton.preimage closed_root.injective
      exact hs.isClosed.isOpen_compl
    · intro x _
      refine (mk_le_one_iff_set_subsingleton.mpr ?_).trans_lt
        (one_lt_aleph0.trans (large' x))
      intro i hi j hj
      have hei : child x i = y := not_not.mp hi
      have hej : child x j = y := not_not.mp hj
      simpa [child] using hei.trans hej.symm

private def extend (A B : Set Space) (U : Set Balogh.Space) (d : Balogh.Space) : List I → Prop
  | [] => d ∈ U
  | i :: l => (⟨d, i :: l⟩ ∈ A ∨ extend A B U d l) ∧ ⟨d, i :: l⟩ ∉ B

private def side (A B : Set Space) (U : Set Balogh.Space) : Set Space :=
  {x | extend A B U x.foot x.word}

private theorem contains {A B : Set Space} {U : Set Balogh.Space} (hd : Disjoint A B)
    (ha : root ⁻¹' A ⊆ U) : A ⊆ side A B U := by
  rintro ⟨d, _ | ⟨i, l⟩⟩ h
  · exact ha (a := d) h
  · exact ⟨Or.inl h, disjoint_left.mp hd h⟩

private theorem open_side {A B : Set Space} {U : Set Balogh.Space}
    (hb : IsClosed B) (hu : IsOpen U) (hd : Disjoint U (root ⁻¹' B)) :
    IsOpen (side A B U) := by
  refine ⟨hu, fun x hx ↦ ?_⟩
  have hxb : x ∈ Bᶜ := by
    rcases x with ⟨d, _ | ⟨i, l⟩⟩
    · exact disjoint_left.mp hd (show d ∈ U from hx)
    · exact (show (_ ∨ _) ∧ _ from hx).2
  refine (mk_le_mk_of_subset ?_).trans_lt (hb.isOpen_compl.2 x hxb)
  exact fun i hi h ↦ hi ⟨Or.inr hx, h⟩

instance : NormalSpace Space where
  normal A B ha hb hd := by
    obtain ⟨U, V, hu, hv, hU, hV, h⟩ := normal_separation
      (ha.preimage closed_root.continuous) (hb.preimage closed_root.continuous) (hd.preimage root)
    refine ⟨side A B U, side B A V, open_side hb hu (h.mono_right hV),
      open_side ha hv (h.symm.mono_right hU), contains hd hU, contains hd.symm hV, ?_⟩
    apply disjoint_left.mpr
    rintro ⟨d, l⟩
    change extend A B U d l → extend B A V d l → False
    induction l with
    | nil => exact fun hx hy ↦ disjoint_left.mp h (show d ∈ U from hx) hy
    | cons i l ih =>
      rw [extend, extend]
      exact fun hx hy ↦ ih (hx.1.resolve_left hy.2) (hy.1.resolve_left hx.2)

private theorem accumulate (x : Space) :
    ∃ S : Set Space, #S ≤ label x ∧ x ∉ S ∧ x ∈ closure S := by
  obtain ⟨T, ht⟩ := le_mk_iff_exists_set.mp (show label x ≤ #I from bound _)
  refine ⟨child x '' T, mk_image_le.trans ht.le, ?_, ?_⟩
  · rintro ⟨i, _, he⟩
    have h := congrArg (fun z ↦ z.word.length) he
    simp [child] at h
  · rw [mem_closure_iff]
    intro U hu hx
    by_contra h
    have hs : T ⊆ omitted x U := fun i hi hc ↦ h ⟨_, hc, mem_image_of_mem _ hi⟩
    exact (hu.2 x hx).not_ge (ht.symm.le.trans (mk_le_mk_of_subset hs))

private def crown := (range root)ᶜ

private theorem lower {x : Space} (hx : x ∈ crown) {S : Set Space}
    (hs : x ∉ S) (hc : x ∈ closure S) : label x ≤ #S := by
  classical
  by_contra! h
  let f : S × ℕ → I := fun p ↦ p.1.val.word[p.2]?.getD (Classical.arbitrary I)
  let B := range f
  have hb : #B < label x := by
    apply mk_range_le.trans_lt
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_lt_of_lt (large' x).le h (large' x)
  let U := {z : Space | z = x ∨ ∃ i ∈ z.word, i ∉ B}
  have hu : IsOpen U := by
    constructor
    · have he : root ⁻¹' U = ∅ := by
        apply eq_empty_of_forall_notMem
        rintro d (he | ⟨i, hi, _⟩)
        · exact hx ⟨d, he⟩
        · exact List.not_mem_nil hi
      rw [he]
      exact isOpen_empty
    · rintro y (rfl | ⟨i, hi, hn⟩)
      · refine (mk_le_mk_of_subset ?_).trans_lt hb
        exact fun i he ↦ Classical.byContradiction fun hn ↦ he (Or.inr ⟨i, List.mem_cons_self, hn⟩)
      · exact no_omissions y fun j ↦ Or.inr ⟨i, List.mem_cons_of_mem j hi, hn⟩
  obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp hc U hu (Or.inl rfl)
  obtain rfl | ⟨i, hi, hn⟩ := hy
  · exact hs hys
  obtain ⟨n, he⟩ := List.mem_iff_getElem?.mp hi
  exact hn ⟨(⟨y, hys⟩, n), by simp [f, he]⟩

private theorem label_le (e : Space ≃ₜ Space) (x : Space) (h : e x ∈ crown) :
    label (e x) ≤ label x := by
  obtain ⟨S, hs, hn, hc⟩ := accumulate x
  refine (lower (S := e '' S) h ?_ ?_).trans (mk_image_le.trans hs)
  · simpa using hn
  · rw [← e.image_closure]
    exact mem_image_of_mem e hc

private theorem dense_crown : Dense crown := by
  intro x
  rw [mem_closure_iff]
  intro U hu hx
  by_contra h
  have he : omitted x U = Set.univ := eq_univ_of_forall fun i hi ↦
    h ⟨child x i, hi, by simp [crown, child, root]⟩
  have ha := hu.2 x hx
  rw [he, mk_univ] at ha
  exact ha.not_ge (bound _)

instance : RigidSpace Space where
  out e := by
    have ho : IsOpen crown := closed_root.isClosed_range.isOpen_compl
    suffices he : (e : Space → Space) = id from Homeomorph.ext fun x ↦ congrFun he x
    apply Continuous.ext_on
      (dense_crown.inter_of_isOpen_left (dense_crown.preimage e.isOpenMap) ho)
      e.continuous continuous_id
    intro x hx
    apply unique
    exact le_antisymm (label_le e x hx.2) (by
      simpa using label_le e.symm (e x) (by simpa using hx.1))

end RigidDowker
end TopologyByExample
