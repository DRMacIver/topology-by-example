/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
import TopologyByExample.OpenProblems.Resolved.GenericCharacters
import TopologyByExample.Theorems.Consolidated.TbeOp0932
import TopologyByExample.Theorems.BaireSouslin
import TopologyByExample.Theorems.IrreducibleBetween
import TopologyByExample.Theorems.BoundaryBumping
import Mathlib.Tactic

/-!
# Homeomorphisms of uniquely δ-connected continua

Call the compact connected hereditarily decomposable subsets, including singletons,
pieces. The family of pieces is closed under nonempty intersections and connected
finite unions. The intersection graph has no induced cycles of length four. For a
piece meeting its image under a homeomorphism, these facts force the times at which
it meets its iterates to form an initial segment.

If there are arbitrarily late returns, finite intersection gives a backward invariant
piece. A minimal such piece must be a singleton, giving a fixed point. Otherwise,
grouping pieces through a common pair of consecutive orbit points by a bound on
their return times gives a cover by sets disjoint from their sufficiently late
iterates. Each is a union of ℵ₁ analytic sets by the coanalytic rank construction.
On a minimal subsystem these analytic sets are meagre, contradicting
Martin's axiom at ℵ₁.

The countable-branch construction and cylinder argument adapt parts of
`TopologyByExample.Theorems.BaireSouslin`. The minimality arguments use the
method of `TopologyByExample.Theorems.IrreducibleBetween`. Both were written by
Codex (OpenAI's AI model) working under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Function
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2034

variable {X : Type} [TopologicalSpace X]

private def Split (S : Set X) : Prop :=
  ∃ A B : Set X, IsCompact A ∧ IsConnected A ∧ A ≠ S ∧
    IsCompact B ∧ IsConnected B ∧ B ≠ S ∧ A ∪ B = S

private structure Piece (S : Set X) : Prop where
  compact : IsCompact S
  conn : IsConnected S
  split : ∀ Z : Set X, Z ⊆ S → IsCompact Z → IsConnected Z → Z.Nontrivial → Split Z

variable {S A B : Set X}

private theorem Split.image {Y : Type} [TopologicalSpace Y] {f : X → Y}
    (hs : Split S) (hf : Continuous f) (hi : Injective f) : Split (f '' S) := by
  obtain ⟨A,B,ha,ha',ha'',hb,hb',hb'',rfl⟩ := hs
  exact ⟨_,_,ha.image hf, ha'.image _ hf.continuousOn, (image_injective.mpr hi).ne ha'',
    hb.image hf, hb'.image _ hf.continuousOn, (image_injective.mpr hi).ne hb'',
    (image_union ..).symm⟩

private theorem Piece.sub (hs : Piece S) (hu : A ⊆ S)
    (ha : IsCompact A) (hc : IsConnected A) : Piece A :=
  ⟨ha,hc,fun _ hZ ↦ hs.split _ (hZ.trans hu)⟩

private theorem Piece.image (hs : Piece S) (h : X ≃ₜ X) : Piece (h '' S) := by
  refine ⟨hs.compact.image h.continuous,hs.conn.image _ h.continuous.continuousOn,
    fun Z hZ hz hc hn ↦ ?_⟩
  have he := hs.split (h.symm '' Z) (by
    rintro _ ⟨x,hx,rfl⟩
    obtain ⟨y,hy,rfl⟩ := hZ hx
    simpa using hy) (hz.image h.symm.continuous) (hc.image _ h.symm.continuous.continuousOn)
      (hn.image h.symm.injective)
  simpa [image_image] using he.image h.continuous h.injective

omit [TopologicalSpace X] in
private theorem sub_pre {Z : Set X} (hz : Z ⊆ S) :
    Subtype.val '' ((Subtype.val : S → X) ⁻¹' Z) = Z := by
  exact image_preimage_eq_of_subset (by simpa using hz)

variable [T2Space X]

omit [T2Space X] in
private theorem connected_of_image {T : Set S} (hc : IsConnected (Subtype.val '' T)) :
    IsConnected T := ⟨Set.image_nonempty.mp hc.1,
  IsInducing.subtypeVal.isPreconnected_image.mp hc.2⟩

private theorem continuum (hs : IsCompact S) (hc : IsConnected S) (hn : S.Nontrivial) :
    IsContinuum S :=
  ⟨hn.coe_sort, isCompact_iff_compactSpace.mp hs, isConnected_iff_connectedSpace.mp hc,
    inferInstance⟩

private theorem piece_of_hd (hs : IsCompact S) (hc : IsConnected S)
    (hd : IsHereditarilyDecomposable S) : Piece S := by
  refine ⟨hs,hc,fun Z hZ hz hzc hn ↦ ?_⟩
  let U := (Subtype.val : S → X) ⁻¹' Z
  have hu : Subtype.val '' U = Z := sub_pre hZ
  have : CompactSpace S := isCompact_iff_compactSpace.mp hs
  have huc : IsConnected U := connected_of_image (hu.symm ▸ hzc)
  have hun : U.Nontrivial := by
    obtain ⟨x,hx,y,hy,hne⟩ := hn
    exact ⟨⟨x,hZ hx⟩,hx,⟨y,hZ hy⟩,hy,fun h ↦ hne (congrArg Subtype.val h)⟩
  have hd' : Split (univ : Set U) := (hd.2 U
    (hz.isClosed.preimage continuous_subtypeVal).isCompact huc hun).2
  have h1 := (hd'.image continuous_subtypeVal Subtype.val_injective).image
    continuous_subtypeVal Subtype.val_injective
  rwa [image_univ, Subtype.range_coe, hu] at h1

private theorem split_subtype (hs : Split S) (hc : IsCompact S) (hc' : IsConnected S)
    (hn : S.Nontrivial) : IsDecomposableContinuum S := by
  have : CompactSpace S := isCompact_iff_compactSpace.mp hc
  obtain ⟨A,B,ha,ha',ha'',hb,hb',hb'',rfl⟩ := hs
  let i := (Subtype.val : (A ∪ B : Set X) → X)
  have h1 : i '' (i ⁻¹' A) = A := sub_pre subset_union_left
  have h2 : i '' (i ⁻¹' B) = B := sub_pre subset_union_right
  refine ⟨continuum hc hc' hn, i ⁻¹' A, i ⁻¹' B,
    (ha.isClosed.preimage continuous_subtypeVal).isCompact,
    connected_of_image (by rwa [h1]), ?_,
    (hb.isClosed.preimage continuous_subtypeVal).isCompact,
    connected_of_image (by rwa [h2]), ?_, ?_⟩
  · intro he
    rw [he,image_univ] at h1
    exact ha'' (h1.symm.trans Subtype.range_coe)
  · intro he
    rw [he,image_univ] at h2
    exact hb'' (h2.symm.trans Subtype.range_coe)
  · exact eq_univ_of_forall fun x ↦ x.property

private theorem Piece.hd (hs : Piece S) (hn : S.Nontrivial) : IsHereditarilyDecomposable S := by
  have : CompactSpace S := isCompact_iff_compactSpace.mp hs.compact
  refine ⟨continuum hs.compact hs.conn hn, fun Z hz hzc hzn ↦ split_subtype ?_ hz hzc hzn⟩
  obtain ⟨A,B,ha,ha',ha'',hb,hb',hb'',he⟩ := hs.split _
    (Subtype.coe_image_subset _ Z) (hz.image continuous_subtypeVal)
    (hzc.image _ continuous_subtypeVal.continuousOn) (hzn.image Subtype.val_injective)
  let i := (Subtype.val : S → X)
  have h1 : i '' (i ⁻¹' A) = A :=
    sub_pre (subset_union_left.trans (he.subset.trans (Subtype.coe_image_subset _ _)))
  have h2 : i '' (i ⁻¹' B) = B :=
    sub_pre (subset_union_right.trans (he.subset.trans (Subtype.coe_image_subset _ _)))
  refine ⟨i ⁻¹' A,i ⁻¹' B,(ha.isClosed.preimage continuous_subtypeVal).isCompact,
    connected_of_image (by rwa [h1]), ?_,
    (hb.isClosed.preimage continuous_subtypeVal).isCompact,
    connected_of_image (by rwa [h2]), ?_, ?_⟩
  · intro h; exact ha'' (h1.symm.trans (congrArg (Set.image i) h))
  · intro h; exact hb'' (h2.symm.trans (congrArg (Set.image i) h))
  · rw [← preimage_union, he]
    exact preimage_image_eq _ Subtype.val_injective

variable [CompactSpace X]

private theorem directed_piece {ι : Type} [Nonempty ι] (f : ι → Set X)
    (hf : ∀ i, Piece (f i)) (hd : Directed (· ⊇ ·) f) : Piece (⋂ i, f i) := by
  have hc i := (hf i).compact.isClosed
  have hn := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed f hd
    (fun i ↦ (hf i).conn.nonempty) (fun i ↦ (hf i).compact) hc
  obtain ⟨i⟩ := ‹Nonempty ι›
  exact (hf i).sub (iInter_subset f i) (isClosed_iInter hc).isCompact
    ⟨hn, isPreconnected_iInter_of_directed hc (fun j ↦ (hf j).conn.2) hd⟩

private theorem minimal_piece (P : Set X → Prop)
    (hP : ∀ (ι : Type) [Nonempty ι] (f : ι → Set X),
      (∀ i, P (f i)) → P (⋂ i, f i)) (hs : Piece S) (hp : P S) :
    ∃ A, A ⊆ S ∧ Piece A ∧ P A ∧ ∀ B, B ⊆ A → Piece B → P B → A ⊆ B := by
  let s : Set (Set X) := {A | Piece A ∧ P A}
  obtain ⟨A,ha,⟨ha',hpa⟩,hm⟩ := zorn_superset_nonempty s (fun c hc ht hn ↦ by
    have : Nonempty c := hn.to_subtype
    let f : c → Set X := Subtype.val
    have hd : Directed (· ⊇ ·) f := by
      intro i j
      rcases ht.total i.property j.property with h | h
      · exact ⟨i,Subset.rfl,h⟩
      · exact ⟨j,h,Subset.rfl⟩
    exact ⟨_,⟨directed_piece f (fun i ↦ (hc i.property).1) hd,
      hP c f (fun i ↦ (hc i.property).2)⟩, fun U hu ↦ iInter_subset f ⟨U,hu⟩⟩)
      S ⟨hs,hp⟩
  exact ⟨A,ha,ha',hpa,fun B hb hb' hpb ↦ hm ⟨hb',hpb⟩ hb⟩

private def Link (p q : X) (A : Set X) : Prop :=
  IsCompact A ∧ IsConnected A ∧ IsHereditarilyDecomposable A ∧
    ∃ (hp : p ∈ A) (hq : q ∈ A), IsIrreducibleBetween (⟨p,hp⟩ : A) ⟨q,hq⟩

private theorem Piece.link (hs : Piece S) {p q : X} (hp : p ∈ S) (hq : q ∈ S) (hne : p ≠ q) :
    ∃ A ⊆ S, Link p q A := by
  obtain ⟨A,hA,ha,⟨hpa,hqa⟩,hm⟩ := minimal_piece (fun A ↦ p ∈ A ∧ q ∈ A)
    (fun _ _ f h ↦ ⟨mem_iInter.mpr fun i ↦ (h i).1,mem_iInter.mpr fun i ↦ (h i).2⟩)
    hs ⟨hp,hq⟩
  have hd := ha.hd ⟨p,hpa,q,hqa,hne⟩
  refine ⟨A,hA,ha.compact,ha.conn,hd,hpa,hqa,hd.1,fun Z hz hzc hzp ↦ ?_⟩
  have hsub := Subtype.coe_image_subset A Z
  have hg := hm _ hsub (ha.sub hsub (hz.image continuous_subtypeVal)
    (hzc.image _ continuous_subtypeVal.continuousOn))
    ⟨mem_image_of_mem _ (hzp (Or.inl rfl)),mem_image_of_mem _ (hzp (Or.inr rfl))⟩
  apply eq_univ_of_forall
  intro z
  obtain ⟨x,hx,he⟩ := hg z.property
  exact Subtype.ext he ▸ hx

private theorem pieces_inter (hX : IsUniquelyDeltaConnected X)
    (ha : Piece A) (hb : Piece B) : IsPreconnected (A ∩ B) := by
  rcases (A ∩ B).eq_empty_or_nonempty with h | ⟨p,hp⟩
  · rw [h]; exact isPreconnected_empty
  apply isPreconnected_of_forall p
  intro q hq
  by_cases he : p = q
  · subst q
    exact ⟨{p},singleton_subset_iff.mpr hp,rfl,rfl,isPreconnected_singleton⟩
  obtain ⟨U,hU,hu⟩ := ha.link hp.1 hq.1 he
  obtain ⟨V,hV,hv⟩ := hb.link hp.2 hq.2 he
  obtain rfl := hX.2 p q he U V hu hv
  obtain ⟨_,hc,_,hp,hq,_⟩ := hu
  exact ⟨U,subset_inter hU hV,hp,hq,hc.2⟩

/-- A continuum covered by two pieces has connected or empty intersection with each. -/
private theorem cut (hX : IsUniquelyDeltaConnected X)
    (ha : Piece A) (hb : Piece B) (hs : IsCompact S) (hc : IsConnected S)
    (hsub : S ⊆ A ∪ B) : IsPreconnected (S ∩ A) := by
  have hsa := hs.isClosed.inter ha.compact.isClosed
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed hsa]
  intro U V hu hv huv hd
  let Z := S ∩ B
  have hz : IsClosed Z := hs.isClosed.inter hb.compact.isClosed
  have : CompactSpace Z := isCompact_iff_compactSpace.mp hz.isCompact
  let i : Z → X := Subtype.val
  have hi : Continuous i := continuous_subtypeVal
  obtain ⟨W,hw,hu',hv'⟩ := exists_isClopen_of_disjoint_connectedComponents
    ((ha.compact.isClosed.inter hu).preimage hi)
    ((ha.compact.isClosed.inter hv).preimage hi) (by
      intro x hx y hy hy'
      let C := i '' connectedComponent x
      have hb' : Piece C :=
        hb.sub (by rintro _ ⟨z,_,rfl⟩; exact z.property.2)
          (isClosed_connectedComponent.isCompact.image hi)
          (isConnected_connectedComponent.image _ hi.continuousOn)
      have hn := pieces_inter hX hb' ha
      obtain ⟨z,_,hz'⟩ := isPreconnected_closed_iff.mp hn U V hu hv
        (fun _ ⟨⟨w,_,he⟩,ha⟩ ↦ huv ⟨he ▸ w.property.1,ha⟩)
        ⟨_,⟨⟨x,mem_connectedComponent,rfl⟩,hx.1⟩,hx.2⟩ ⟨_,⟨⟨y,hy',rfl⟩,hy.1⟩,hy.2⟩
      exact disjoint_left.mp hd hz'.1 hz'.2)
  have hd' : Disjoint ((A ∩ U) ∪ i '' W) ((A ∩ V) ∪ i '' Wᶜ) := by
    apply disjoint_left.mpr
    rintro z (hz | ⟨x,hx,rfl⟩) (hz' | ⟨y,hy,he⟩)
    · exact disjoint_left.mp hd hz.2 hz'.2
    · subst z; exact hy (hu' hz)
    · exact disjoint_left.mp hv' hx hz'
    · exact hy ((Subtype.ext he : y = x).symm ▸ hx)
  have hc' : S ⊆ ((A ∩ U) ∪ i '' W) ∪ ((A ∩ V) ∪ i '' Wᶜ) := by
    intro x hx
    rcases hsub hx with h | h
    · rcases huv ⟨hx,h⟩ with h' | h'
      · exact Or.inl (Or.inl ⟨h,h'⟩)
      · exact Or.inr (Or.inl ⟨h,h'⟩)
    · by_cases hw : (⟨x,hx,h⟩ : Z) ∈ W
      · exact Or.inl (Or.inr ⟨_,hw,rfl⟩)
      · exact Or.inr (Or.inr ⟨⟨x,hx,h⟩,hw,rfl⟩)
  rcases (isPreconnected_iff_subset_of_fully_disjoint_closed hs.isClosed).mp hc.2 _ _
    ((ha.compact.isClosed.inter hu).union (hw.isClosed.isCompact.image hi).isClosed)
    ((ha.compact.isClosed.inter hv).union (hw.compl.isClosed.isCompact.image hi).isClosed)
    hc' hd' with h | h
  · exact Or.inl (fun _ hx ↦ (huv hx).resolve_right fun hv ↦
      disjoint_left.mp hd' (h hx.1) (Or.inl ⟨hx.2,hv⟩))
  · exact Or.inr (fun _ hx ↦ (huv hx).resolve_left fun hu ↦
      disjoint_left.mp hd' (Or.inl ⟨hx.2,hu⟩) (h hx.1))

private theorem join (hX : IsUniquelyDeltaConnected X)
    (ha : Piece A) (hb : Piece B) (hn : (A ∩ B).Nonempty) : Piece (A ∪ B) := by
  refine ⟨ha.compact.union hb.compact,ha.conn.union hn hb.conn, fun Z hZ hz hc hnt ↦ ?_⟩
  by_cases h : Z ⊆ A
  · exact ha.split Z h hz hc hnt
  by_cases h' : Z ⊆ B
  · exact hb.split Z h' hz hc hnt
  obtain ⟨x,hx,hx'⟩ := not_subset.mp h
  obtain ⟨y,hy,hy'⟩ := not_subset.mp h'
  exact ⟨_,_,hz.inter_right ha.compact.isClosed, ⟨⟨y,hy,(hZ hy).resolve_right hy'⟩,
      cut hX ha hb hz hc hZ⟩, fun he ↦ h (he.symm.subset.trans inter_subset_right),
    hz.inter_right hb.compact.isClosed, ⟨⟨x,hx,(hZ hx).resolve_left hx'⟩,
      cut hX hb ha hz hc (hZ.trans_eq (union_comm ..))⟩,
    fun he ↦ h' (he.symm.subset.trans inter_subset_right),
    by rw [← inter_union_distrib_left,inter_eq_self_of_subset_left hZ]⟩

private def Meets (A B : Set X) := (A ∩ B).Nonempty

omit [CompactSpace X] [T2Space X] [TopologicalSpace X] in
private theorem Meets.symm (h : Meets A B) : Meets B A := by
  obtain ⟨p,hp,hq⟩ := h
  exact ⟨p,hq,hp⟩

variable {C D : Set X}

private theorem triple (hX : IsUniquelyDeltaConnected X) (ha : Piece A) (hb : Piece B)
    (hc : Piece C) (hab : Meets A B) (hac : Meets A C) (hbc : Meets B C) :
    Meets (A ∩ B) C := by
  obtain ⟨x,hx,hx'⟩ := hac
  obtain ⟨y,hy,hy'⟩ := hbc
  obtain ⟨z,⟨hz,_⟩,h1,h2⟩ := isPreconnected_closed_iff.mp
    (pieces_inter hX hc (join hX ha hb hab)) A B ha.compact.isClosed hb.compact.isClosed
    inter_subset_right ⟨x,⟨hx',Or.inl hx⟩,hx⟩ ⟨y,⟨hy',Or.inr hy⟩,hy⟩
  exact ⟨z,⟨h1,h2⟩,hz⟩

private theorem chord (hX : IsUniquelyDeltaConnected X)
    (ha : Piece A) (hb : Piece B) (hc : Piece C) (hd : Piece D)
    (hab : Meets A B) (hbc : Meets B C) (hcd : Meets C D) (hda : Meets D A) :
    Meets A C ∨ Meets B D := by
  obtain ⟨x,hx,hx'⟩ := hbc
  obtain ⟨y,hy,hy'⟩ := hda
  obtain ⟨z,⟨hz,hz'⟩,hz''⟩ := triple hX hc hd (join hX ha hb hab) hcd
    ⟨x,hx',Or.inr hx⟩ ⟨y,hy,Or.inl hy'⟩
  exact hz''.elim (fun h ↦ Or.inl ⟨z,h,hz⟩) (fun h ↦ Or.inr ⟨z,h,hz'⟩)

private def mov (h : X ≃ₜ X) (n : ℕ) (A : Set X) := (h : X → X)^[n] '' A

variable {h : X ≃ₜ X} {i j n : ℕ}

omit [CompactSpace X] [T2Space X] in
private theorem mov_zero (h : X ≃ₜ X) (A : Set X) : mov h 0 A = A := image_id _

omit [CompactSpace X] [T2Space X] in
private theorem mov_succ (h : X ≃ₜ X) (n : ℕ) (A : Set X) :
    mov h (n+1) A = h '' mov h n A := by
  rw [mov,mov,iterate_succ',image_comp]

omit [CompactSpace X] [T2Space X] in
private theorem mov_piece (h : X ≃ₜ X) (ha : Piece A) (n : ℕ) : Piece (mov h n A) := by
  induction n with
  | zero => rwa [mov_zero]
  | succ n ih => rw [mov_succ]; exact ih.image h

omit [CompactSpace X] [T2Space X] in
private theorem mov_meets (h : X ≃ₜ X) (hij : i ≤ j) :
    Meets (mov h i A) (mov h j B) ↔ Meets A (mov h (j-i) B) := by
  have he : mov h j B = mov h i (mov h (j-i) B) := by
    unfold mov
    rw [← image_comp,← iterate_add,Nat.add_sub_of_le hij]
  rw [he,Meets,Meets,mov,mov,← image_inter (h.injective.iterate i),image_nonempty]

omit [CompactSpace X] [T2Space X] in
private theorem next_meet (hh : Meets A (h '' A)) (n : ℕ) :
    Meets (mov h n A) (mov h (n+1) A) := by
  rw [mov_meets h (by omega), Nat.add_sub_cancel_left,mov_succ,mov_zero]
  exact hh

private theorem segment (hX : IsUniquelyDeltaConnected X) (ha : Piece A)
    (hh : Meets A (h '' A)) (hin : i ≤ n) : Piece (⋃ j ∈ Icc i n, mov h j A) := by
  induction n, hin using Nat.le_induction with
  | base => simpa using mov_piece h ha i
  | succ n hin ih =>
    have he : Icc i (n+1) = insert (n+1) (Icc i n) := by ext; simp; omega
    rw [he,biUnion_insert]
    obtain ⟨x,hx,hx'⟩ := next_meet hh n
    exact join hX (mov_piece h ha _) ih ⟨x,hx',mem_iUnion₂.mpr ⟨n,⟨hin,le_rfl⟩,hx⟩⟩

/-- An intersection after the first missed iterate would give an induced four-cycle. -/
private theorem gap (hX : IsUniquelyDeltaConnected X) (ha : Piece A)
    (hh : Meets A (h '' A)) {r : ℕ} (hr : 1 ≤ r)
    (hs : ∀ i ≤ r, Meets A (mov h i A))
    (hg : ¬ Meets A (mov h (r+1) A)) :
    ∀ m, r < m → ¬ Meets A (mov h m A) := by
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro hm hm'
    by_cases he : m = r+1
    · exact hg (he ▸ hm')
    let U := ⋃ i ∈ Icc 1 (m-1), mov h i A
    have hu : Piece U := segment hX ha hh (by omega)
    have hu1 : Meets A U := by
      obtain ⟨x,hx,hx'⟩ := hs 1 hr
      exact ⟨x,hx,mem_iUnion₂.mpr ⟨1,⟨le_rfl,by omega⟩,hx'⟩⟩
    have hu2 : Meets (mov h m A) U := by
      obtain ⟨x,hx,hx'⟩ := next_meet hh (m-1)
      rw [Nat.sub_add_cancel (by omega)] at hx'
      exact ⟨x,hx',mem_iUnion₂.mpr ⟨m-1,⟨by omega,le_rfl⟩,hx⟩⟩
    obtain ⟨x,⟨hx,hx'⟩,hx''⟩ := triple hX ha (mov_piece h ha m) hu hm' hu1 hu2
    obtain ⟨j,⟨hj,hj'⟩,hxj⟩ := mem_iUnion₂.mp hx''
    have hj1 : j ≤ r := le_of_not_gt fun h ↦ ih j (by omega) h ⟨x,hx,hxj⟩
    have hj2 : m-j ≤ r := le_of_not_gt fun h' ↦ ih _ (by omega) h'
      ((mov_meets h (show j ≤ m by omega)).mp ⟨x,hxj,hx'⟩)
    rcases chord hX ha (mov_piece h ha 1) (mov_piece h ha (r+1)) (mov_piece h ha m)
      (hs _ hr) ((mov_meets h (by omega)).mpr (hs _ (by omega)))
      ((mov_meets h (by omega)).mpr (hs _ (by omega))) hm'.symm with h1 | h1
    · exact hg h1
    exact ih (m-1) (by omega) (by omega) ((mov_meets h (by omega)).mp h1)

private theorem all_returns (hX : IsUniquelyDeltaConnected X) (ha : Piece A)
    (hh : Meets A (h '' A)) (hu : ∀ n, ∃ k ≥ n, Meets A (mov h k A)) (n : ℕ) :
    Meets A (mov h n A) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    match n with
    | 0 => rw [mov_zero,Meets,inter_self]; exact ha.conn.nonempty
    | 1 => exact hh
    | n + 2 =>
      by_contra hg
      obtain ⟨k,hk,hk'⟩ := hu (n+2)
      exact gap hX ha hh (r := n+1) (by omega) (fun i hi ↦ ih _ (by omega)) hg k hk hk'

private theorem inter_piece (hX : IsUniquelyDeltaConnected X)
    (ha : Piece A) (hb : Piece B) (hn : Meets A B) : Piece (A ∩ B) :=
  ha.sub inter_subset_left (ha.compact.inter_right hb.compact.isClosed)
    ⟨hn,pieces_inter hX ha hb⟩

/-- If every two forward images meet, they have a common piece. -/
private theorem invariant_part (hX : IsUniquelyDeltaConnected X)
    (ha : Piece A) (hh : Meets A (h '' A)) (hu : ∀ n, ∃ k ≥ n, Meets A (mov h k A)) :
    ∃ B ⊆ A, Piece B ∧ h ⁻¹' B ⊆ B := by
  let K := fun n ↦ mov h n A
  have hK : ∀ n, Piece (K n) := mov_piece h ha
  have hm : ∀ i j, i ≤ j → Meets (K i) (K j) := fun i j hij ↦
    (mov_meets h hij).mpr (all_returns hX ha hh hu _)
  let F : ℕ → Set X := fun n ↦ {x | ∀ i ≤ n, x ∈ K i}
  have hp (n) : Piece (F n) ∧ ∀ j ≥ n, Meets (F n) (K j) := by
    induction n with
    | zero =>
      have he : F 0 = K 0 := by ext; simp [F]
      rw [he]
      exact ⟨hK 0,hm 0⟩
    | succ n ih =>
      have he : F (n+1) = F n ∩ K (n+1) := by
        ext x
        exact ⟨fun hx ↦ ⟨fun i hi ↦ hx _ (by omega),hx _ le_rfl⟩,
          fun hx i hi ↦ (Nat.eq_or_lt_of_le hi).elim (fun h ↦ h.symm ▸ hx.2)
            (fun h ↦ hx.1 _ (by omega))⟩
      rw [he]
      exact ⟨inter_piece hX ih.1 (hK _) (ih.2 _ (by omega)),fun j hj ↦
        triple hX ih.1 (hK _) (hK _) (ih.2 _ (by omega)) (ih.2 _ (by omega)) (hm _ _ hj)⟩
  have hd : Directed (· ⊇ ·) F := fun i j ↦
    ⟨max i j,fun _ hx k hk ↦ hx k (hk.trans (le_max_left _ _)),
      fun _ hx k hk ↦ hx k (hk.trans (le_max_right _ _))⟩
  let B := ⋂ i, F i
  have hb : Piece B := directed_piece F (fun i ↦ (hp i).1) hd
  have hb' (n) : B ⊆ K n := fun _ hx ↦ mem_iInter.mp hx n n le_rfl
  have hs : B ⊆ A := by simpa [K,mov_zero] using hb' 0
  refine ⟨B,hs,hb,?_⟩
  intro x hx
  apply mem_iInter.mpr
  intro n i _
  have hm : h x ∈ mov h (i+1) A := hb' (i+1) hx
  rw [mov_succ] at hm
  obtain ⟨y,hy,he⟩ := hm
  exact h.injective he ▸ hy

omit [CompactSpace X] in
private theorem overlap
    (ha : Piece A) (hb : Piece B) (hc : IsConnected (A ∪ B))
    (hh : h '' (A ∪ B) ⊆ A ∪ B) :
    Meets A (h '' A) ∨ Meets B (h '' B) := by
  by_contra! hn
  obtain ⟨x,hx⟩ := ha.conn.nonempty
  obtain ⟨y,hy⟩ := hb.conn.nonempty
  obtain ⟨z,_,hz,hz'⟩ := isPreconnected_closed_iff.mp hc.2 A B
    ha.compact.isClosed hb.compact.isClosed Subset.rfl
    ⟨x,Or.inl hx,hx⟩ ⟨y,Or.inr hy,hy⟩
  have hh' := hh (mem_image_of_mem h (show z ∈ A ∪ B from Or.inl hz))
  rcases hh' with h' | h'
  · exact hn.1 ⟨_,h',mem_image_of_mem _ hz⟩
  · exact hn.2 ⟨_,h',mem_image_of_mem _ hz'⟩

/-- A minimal backward invariant piece cannot split into two proper subcontinua. -/
private theorem no_invariant (hX : IsUniquelyDeltaConnected X)
    (hf : ∀ x, h x ≠ x) (hs : Piece S) (hi : h ⁻¹' S ⊆ S) : False := by
  obtain ⟨E,_,he,he',hm⟩ := minimal_piece (fun A ↦ h ⁻¹' A ⊆ A)
    (fun _ _ f h' x hx ↦ mem_iInter.mpr fun i ↦ h' i (mem_iInter.mp hx i)) hs hi
  have him : h '' E ⊆ E := by
    have hp : Piece (h ⁻¹' E) := by
      rw [show h ⁻¹' E = h.symm '' E by
        ext x
        exact ⟨fun hx ↦ ⟨_,hx,h.symm_apply_apply x⟩,
          by rintro ⟨z,hz,rfl⟩; simpa using hz⟩]
      exact he.image _
    exact image_subset_iff.mpr (hm _ he' hp (preimage_mono he'))
  have hnt : E.Nontrivial := by
    obtain ⟨x,hx⟩ := he.conn.nonempty
    exact ⟨_,him (mem_image_of_mem _ hx),x,hx,hf x⟩
  have bound (U : Set X) (hu : Piece U) (hus : U ⊆ E) (hu' : U ≠ E)
      (hh : Meets U (h '' U)) : ∃ n, ∀ k ≥ n, ¬ Meets U (mov h k U) := by
    by_contra! hn
    obtain ⟨B,hb,hb',hi⟩ := invariant_part hX hu hh hn
    exact hu' (Subset.antisymm hus ((hm B (hb.trans hus) hb' hi).trans hb))
  have bad (A B) (ha : Piece A) (hb : Piece B) (ha' : A ≠ E) (hb' : B ≠ E)
      (heq : A ∪ B = E) (hh : Meets A (h '' A)) : False := by
    have haE : A ⊆ E := subset_union_left.trans heq.subset
    have hbE : B ⊆ E := subset_union_right.trans heq.subset
    obtain ⟨n,hn⟩ := bound A ha haE ha' hh
    have hsub (k) : mov h k A ⊆ E := by
      induction k with
      | zero => rwa [mov_zero]
      | succ k ih => rw [mov_succ]; exact (image_mono ih).trans him
    have hB (k) (hk : n ≤ k) : mov h k A ⊆ B := fun x hx ↦
      (heq.symm.subset (hsub k hx)).resolve_left (fun hy ↦ hn _ hk ⟨x,hy,hx⟩)
    have hr (m : ℕ) : Meets B (mov h m B) := by
      obtain ⟨x,hx⟩ := (mov_piece h ha (m+n)).conn.nonempty
      refine ⟨_,hB (m+n) (by omega) hx,?_⟩
      have hmn : mov h (m+n) A = mov h m (mov h n A) := by
        rw [mov,mov,mov,iterate_add,image_comp]
      exact image_mono (hB _ le_rfl) (hmn.subset hx)
    obtain ⟨m,hm⟩ := bound B hb hbE hb' (hr 1)
    exact hm m le_rfl (hr m)
  obtain ⟨A,B,ha,ha',ha'',hb,hb',hb'',heq⟩ := he.split E Subset.rfl he.compact he.conn hnt
  have hA := he.sub (subset_union_left.trans heq.subset) ha ha'
  have hB := he.sub (subset_union_right.trans heq.subset) hb hb'
  rcases overlap (h := h) hA hB (heq.symm ▸ he.conn) (by rwa [heq]) with hh | hh
  · exact bad _ _ hA hB ha'' hb'' heq hh
  · exact bad _ _ hB hA hb'' ha'' ((union_comm ..).trans heq) hh

private def Family (h : X ≃ₜ X) (T : Set X) (n : ℕ) : Set (Set X) :=
  {A | Piece A ∧ T ⊆ A ∧ ∀ k ≥ n, ¬ Meets A (mov h k A)}

private theorem cover_family (hX : IsUniquelyDeltaConnected X)
    (hf : ∀ x, h x ≠ x) (ht : Piece S) (hh : Meets S (h '' S)) (y : X) :
    ∃ n A, A ∈ Family h S n ∧ y ∈ A := by
  have extend (A : Set X) (ha : Piece A) (hs : S ⊆ A) (hy : y ∈ A) :
      ∃ n A, A ∈ Family h S n ∧ y ∈ A := by
    obtain ⟨x,hx,hx'⟩ := hh
    have hu : ∃ n, ∀ k ≥ n, ¬ Meets A (mov h k A) := by
      by_contra! hn
      have ho : Meets A (h '' A) := ⟨x,hs hx,image_mono hs hx'⟩
      obtain ⟨B,_,hb,hi⟩ := invariant_part hX ha ho hn
      exact no_invariant hX hf hb hi
    obtain ⟨n,hn⟩ := hu
    exact ⟨n,A,⟨ha,hs,hn⟩,hy⟩
  obtain ⟨x,hx⟩ := ht.conn.nonempty
  by_cases he : x = y
  · exact extend S ht Subset.rfl (he ▸ hx)
  obtain ⟨A,ha,hc,hd,hx',hy,_⟩ := hX.1.2 x y he
  exact extend _ (join hX ht (piece_of_hd ha hc hd) ⟨x,hx,hx'⟩) subset_union_left (Or.inr hy)

/-- Two pieces through the specified pair with the same bound on returns
are disjoint after shifting one by twice that bound or more. -/
private theorem wandering (hX : IsUniquelyDeltaConnected X)
    (ht : Piece S) (hh : Meets S (h '' S))
    (ha : A ∈ Family h S n) (hb : B ∈ Family h S n)
    {k : ℕ} (hk : 2 * n ≤ k) : ¬ Meets A (mov h k B) := by
  intro hm
  let U := ⋃ i ∈ Icc 0 k, mov h i S
  have hu : Piece U := segment hX ht hh (Nat.zero_le _)
  obtain ⟨x,hx⟩ := ht.conn.nonempty
  have hu1 : Meets A U := ⟨x,ha.2.1 hx,mem_iUnion₂.mpr
    ⟨0,⟨le_rfl,Nat.zero_le _⟩,by rwa [mov_zero]⟩⟩
  have hu2 : Meets (mov h k B) U :=
    ⟨_,mem_image_of_mem _ (hb.2.1 hx),mem_iUnion₂.mpr
      ⟨k,⟨Nat.zero_le _,le_rfl⟩,mem_image_of_mem _ hx⟩⟩
  obtain ⟨y,⟨hy,hy'⟩,hy''⟩ := triple hX ha.1 (mov_piece h hb.1 k) hu hm hu1 hu2
  obtain ⟨i,⟨_,hi⟩,hiy⟩ := mem_iUnion₂.mp hy''
  rcases le_or_gt n i with hni | hni
  · exact ha.2.2 i hni ⟨_,hy,image_mono ha.2.1 hiy⟩
  exact hb.2.2 (k-i) (by omega) ((mov_meets h hi).mp ⟨_,image_mono hb.2.1 hiy,hy'⟩)

end TopologyByExample.OpenProblems.Resolved.TbeOp2034

open MeasureTheory TopologyByExample
namespace TopologyByExample.OpenProblems.Resolved.TbeOp2034

section Rank

variable {Y : Type} [TopologicalSpace Y] [T2Space Y] [MeasurableSpace Y] [BorelSpace Y]

private noncomputable def removed (F : List ℕ → Set Y) : OmegaOne → List ℕ → Set Y :=
  wellFounded_lt.fix (C := fun _ : OmegaOne ↦ List ℕ → Set Y) fun α prev s ↦
    (F s)ᶜ ∪ ⋂ n : ℕ, ⋃ β : Iio α, prev β.val β.property (n :: s)

omit [TopologicalSpace Y] [T2Space Y] [MeasurableSpace Y] [BorelSpace Y] in
private theorem removed_eq (F : List ℕ → Set Y) (α : OmegaOne) (s : List ℕ) :
    removed F α s = (F s)ᶜ ∪ ⋂ n : ℕ, ⋃ β : Iio α, removed F β.val (n :: s) := by
  unfold removed
  rw [WellFounded.fix_eq]

omit [T2Space Y] in
private theorem measurable_removed {F : List ℕ → Set Y} (hc : ∀ s, IsClosed (F s))
    (α : OmegaOne) (s : List ℕ) : MeasurableSet (removed F α s) := by
  induction α using WellFoundedLT.induction generalizing s with
  | ind α ih =>
    have : Countable (Iio α) := OmegaOne.countable_Iio α
    rw [removed_eq]
    exact (hc s).measurableSet.compl.union
      (MeasurableSet.iInter fun n ↦ MeasurableSet.iUnion fun β ↦ ih _ β.property _)

omit [TopologicalSpace Y] [T2Space Y] [MeasurableSpace Y] [BorelSpace Y] in
private theorem not_removed {F : List ℕ → Set Y} {y : Y} {z : ℕ → ℕ}
    (hz : ∀ n, y ∈ F (PiNat.res z n)) (α : OmegaOne) (n : ℕ) :
    y ∉ removed F α (PiNat.res z n) := by
  induction α using WellFoundedLT.induction generalizing n with
  | ind α ih =>
    rw [removed_eq]
    rintro (h | h)
    · exact h (hz _)
    obtain ⟨β,hβ⟩ := mem_iUnion.mp (mem_iInter.mp h (z n))
    exact ih β β.property (n+1) (by rwa [PiNat.res_succ])

omit [TopologicalSpace Y] [T2Space Y] [MeasurableSpace Y] [BorelSpace Y] in
private theorem branch {F : List ℕ → Set Y} {y : Y}
    (hy : ∀ α, y ∉ removed F α []) :
    ∃ z : ℕ → ℕ, ∀ n, y ∈ F (PiNat.res z n) := by
  let G (s : List ℕ) := ∀ α, y ∉ removed F α s
  have more (s) (hs : G s) : ∃ k, G (k :: s) := by
    by_contra h
    unfold G at h
    push Not at h
    choose a ha using h
    obtain ⟨β,hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
    obtain ⟨γ,hγ⟩ := exists_gt β
    apply hs γ
    rw [removed_eq]
    exact Or.inr (mem_iInter.mpr fun n ↦ mem_iUnion.mpr
      ⟨⟨a n,lt_of_le_of_lt (hβ (mem_range_self n)) hγ⟩,ha n⟩)
  choose! next hn using more
  let q : ℕ → List ℕ := Nat.rec [] (fun _ s ↦ next s :: s)
  let z := fun n ↦ next (q n)
  have hq (n : ℕ) : PiNat.res z n = q n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [PiNat.res_succ,ih]
  refine ⟨z,fun n ↦ ?_⟩
  rw [hq]
  have hn' : G (q n) := by
    induction n with
    | zero => exact hy
    | succ n ih => exact hn _ ih
  by_contra h
  exact hn' ⊥ (by rw [removed_eq]; exact Or.inl h)

/-- A coanalytic subset of a Polish space is a union of ℵ₁ Borel sets. -/
private theorem coanalytic_cover {S : Set Y} (hs : AnalyticSet Sᶜ) :
    ∃ U : OmegaOne → Set Y, (∀ α, MeasurableSet (U α)) ∧ (⋃ α, U α) = S := by
  obtain ⟨P,_,_,g,hg,he⟩ := analyticSet_iff_exists_polishSpace_range.mp hs
  rcases isEmpty_or_nonempty P with hp | hp
  · rw [range_eq_empty] at he
    have he' : S = univ := by rw [← compl_compl S,← he,compl_empty]
    exact ⟨fun _ ↦ univ,fun _ ↦ MeasurableSet.univ,by rw [iUnion_const,he']⟩
  obtain ⟨p,hp',hp''⟩ := PolishSpace.exists_nat_nat_continuous_surjective P
  let f := g ∘ p
  have hf : Continuous f := hg.comp hp'
  have hf' : range f = Sᶜ := (hp''.range_comp g).trans he
  let F (s : List ℕ) := closure (f '' {u | PiNat.res u s.length = s})
  refine ⟨fun α ↦ removed F α [], fun α ↦ measurable_removed (fun _ ↦ isClosed_closure) α [], ?_⟩
  ext y
  rw [mem_iUnion]
  constructor
  · rintro ⟨α,hα⟩
    by_contra h
    obtain ⟨z,rfl⟩ := hf'.symm.subset h
    apply not_removed (F := F) (z := z) _ α 0 hα
    exact fun n ↦ subset_closure ⟨z,congrArg (PiNat.res z) (PiNat.res_length z n),rfl⟩
  intro hy
  by_contra! h
  obtain ⟨z,hz⟩ := branch h
  have hne : y ≠ f z := by
    rintro rfl
    exact hf'.subset (mem_range_self z) hy
  obtain ⟨U,V,hu,hv,hyu,hzv,hd⟩ := t2_separation hne
  obtain ⟨_,⟨w,n,rfl⟩,hzw,hsub⟩ :=
    (PiNat.isTopologicalBasis_cylinders fun _ ↦ ℕ).exists_subset_of_mem_open
      (show z ∈ f ⁻¹' V from hzv) (hv.preimage hf)
  have hnn := hz n
  unfold F at hnn
  rw [PiNat.res_length] at hnn
  rw [← PiNat.mem_cylinder_iff_eq.mp hzw,PiNat.cylinder_eq_res] at hsub
  obtain ⟨x,hx,hx'⟩ := mem_closure_iff.mp hnn U hu hyu
  exact disjoint_left.mp hd hx (image_subset_iff.mpr hsub hx')

end Rank

section Hyperspace

open TopologyByExample.OpenProblems.Solutions.TbeOp0932
variable {X : Type} [MetricSpace X] [CompactSpace X]
private abbrev K (X : Type) [TopologicalSpace X] := NonemptyCompacts X

private theorem measurable_split [MeasurableSpace (K X)] [BorelSpace (K X)] :
    MeasurableSet {A : K X | Split (A : Set X)} := by
  let D (n : ℕ) := {p : K X × K X | (1 : ℝ) / (n+1) ≤ dist p.1 (p.1 ⊔ p.2)} ∩
    {p : K X × K X | (1 : ℝ) / (n+1) ≤ dist p.2 (p.1 ⊔ p.2)} ∩
    {p : K X × K X | IsConnected (p.1 : Set X)} ∩
    {p : K X × K X | IsConnected (p.2 : Set X)}
  let f : K X × K X → K X := fun p ↦ p.1 ⊔ p.2
  have hf : Continuous f := continuous_fst.sup continuous_snd
  have hc (n) : IsClosed (D n) :=
    (((isClosed_le continuous_const (continuous_fst.dist hf)).inter
      (isClosed_le continuous_const (continuous_snd.dist hf))).inter
      (isClosed_connected_compacts.preimage continuous_fst)).inter
      (isClosed_connected_compacts.preimage continuous_snd)
  have he : {A : K X | Split (A : Set X)} = ⋃ n, f '' D n := by
    ext A
    rw [mem_iUnion]
    constructor
    · rintro ⟨B,C,hb,hb',hb'',hc,hc',hc'',he⟩
      let b : K X := ⟨⟨B,hb⟩,hb'.nonempty⟩
      let c : K X := ⟨⟨C,hc⟩,hc'.nonempty⟩
      have h1 : b ≠ A := fun h ↦ hb'' (congrArg (fun x : K X ↦ (x : Set X)) h)
      have h2 : c ≠ A := fun h ↦ hc'' (congrArg (fun x : K X ↦ (x : Set X)) h)
      have h3 : b ⊔ c = A := NonemptyCompacts.ext he
      obtain ⟨n,hn⟩ := exists_nat_one_div_lt (lt_min (dist_pos.mpr h1) (dist_pos.mpr h2))
      refine ⟨n,(b,c),⟨⟨⟨?_,?_⟩,hb'⟩,hc'⟩,h3⟩
      · simpa only [mem_ofPred_eq,h3] using (lt_min_iff.mp hn).1.le
      · simpa only [mem_ofPred_eq,h3] using (lt_min_iff.mp hn).2.le
    · rintro ⟨n,⟨b,c⟩,⟨⟨⟨hb,hc⟩,hb'⟩,hc'⟩,rfl⟩
      have h0 : (0 : ℝ) < 1 / ((n : ℝ)+1) := by positivity
      exact ⟨_,_,b.isCompact,hb',fun h ↦ (dist_pos.mp (h0.trans_le hb)) (NonemptyCompacts.ext h),
        c.isCompact,hc',fun h ↦ (dist_pos.mp (h0.trans_le hc)) (NonemptyCompacts.ext h),rfl⟩
  rw [he]
  exact MeasurableSet.iUnion fun n ↦ ((hc n).isCompact.image hf).isClosed.measurableSet

omit [CompactSpace X] in
private theorem measurable_nt [MeasurableSpace (K X)] [BorelSpace (K X)] :
    MeasurableSet {A : K X | (A : Set X).Nontrivial} := by
  have he : {A : K X | (A : Set X).Nontrivial} =
      (range (fun x : X ↦ ({x} : K X)))ᶜ := by
    ext A
    constructor
    · rintro ⟨x,hx,y,hy,hne⟩ ⟨z,rfl⟩
      exact hne ((show x = z from hx).trans (show y = z from hy).symm)
    · intro h
      obtain ⟨x,hx⟩ := A.nonempty
      by_contra hn
      apply h
      exact ⟨x, NonemptyCompacts.ext (Subset.antisymm (singleton_subset_iff.mpr hx)
        (fun y hy ↦ Classical.byContradiction fun h ↦ hn ⟨y,hy,x,hx,h⟩))⟩
  rw [he]
  exact NonemptyCompacts.isClosedEmbedding_singleton.isClosed_range.measurableSet.compl

private def Good (A : K X) := ∀ B : K X, B ≤ A → IsConnected (B : Set X) →
    (B : Set X).Nontrivial → Split (B : Set X)

private theorem good_coanalytic : AnalyticSet {A : K X | Good A}ᶜ := by
  let : MeasurableSpace (K X) := borel _
  have : BorelSpace (K X) := ⟨rfl⟩
  let D := {p : K X × K X | p.2 ≤ p.1} ∩
    {p : K X × K X | IsConnected (p.2 : Set X)} ∩
    {p : K X × K X | (p.2 : Set X).Nontrivial} ∩
    {p : K X × K X | ¬ Split (p.2 : Set X)}
  have hm : MeasurableSet D :=
    (((isClosed_le continuous_snd continuous_fst).measurableSet.inter
      (isClosed_connected_compacts.preimage continuous_snd).measurableSet).inter
      (measurable_nt.preimage measurable_snd)).inter
      (measurable_split.compl.preimage measurable_snd)
  have he : {A : K X | Good A}ᶜ = Prod.fst '' D := by
    ext A
    simp only [Good,mem_compl_iff,mem_ofPred_eq,not_forall,exists_prop]
    constructor
    · rintro ⟨B,hb,hc,hn,hs⟩; exact ⟨(A,B),⟨⟨⟨hb,hc⟩,hn⟩,hs⟩,rfl⟩
    · rintro ⟨⟨A,B⟩,⟨⟨⟨hb,hc⟩,hn⟩,hs⟩,rfl⟩; exact ⟨B,hb,hc,hn,hs⟩
  rw [he]
  exact hm.analyticSet.image_of_continuousOn continuous_fst.continuousOn

omit [CompactSpace X] in
private theorem measurable_extra [MeasurableSpace (K X)] [BorelSpace (K X)]
    (h : X ≃ₜ X) (S : Set X) (n : ℕ) :
    MeasurableSet {A : K X | IsConnected (A : Set X) ∧ S ⊆ A ∧
      ∀ k ≥ n, ¬ Meets (A : Set X) (mov h k A)} := by
  have he (k : ℕ) : IsOpen {A : K X | ¬ Meets (A : Set X) (mov h k A)} := by
    simp only [Meets, ← not_disjoint_iff_nonempty_inter, not_not]
    exact NonemptyCompacts.isOpen_setOfPred_disjoint_coe.preimage
      (continuous_id.prodMk (h.continuous.iterate k).nonemptyCompacts_map)
  simp only [ofPred_and]
  refine isClosed_connected_compacts.measurableSet.inter
    ((NonemptyCompacts.isClosed_supersets S).measurableSet.inter ?_)
  simp only [ofPred_forall]
  exact MeasurableSet.iInter fun k ↦ MeasurableSet.iInter fun _ ↦ (he k).measurableSet

private theorem analytic_cover (hX : IsUniquelyDeltaConnected X)
    (h : X ≃ₜ X) (hf : ∀ x, h x ≠ x) :
    ∃ U : ℕ × OmegaOne → Set X, (∀ i, AnalyticSet (U i)) ∧ (⋃ i, U i) = univ ∧
      ∀ i k, 2 * i.1 ≤ k → Disjoint (U i) ((h : X → X)^[k] '' U i) := by
  let _ : MeasurableSpace X := borel _
  have : BorelSpace X := ⟨rfl⟩
  let _ : MeasurableSpace (K X) := borel _
  have : BorelSpace (K X) := ⟨rfl⟩
  obtain ⟨x⟩ := hX.1.1.1.1.to_nonempty
  obtain ⟨S,hs,hc,hd,h1,h2,_⟩ := hX.1.2 x (h x) (hf x).symm
  have ht := piece_of_hd hs hc hd
  have hh : Meets S (h '' S) := ⟨_,h2,mem_image_of_mem _ h1⟩
  obtain ⟨V,hV,hV'⟩ := coanalytic_cover (good_coanalytic (X := X))
  let W (i : ℕ × OmegaOne) := V i.2 ∩ {A : K X | IsConnected (A : Set X) ∧ S ⊆ A ∧
      ∀ k ≥ i.1, ¬ Meets (A : Set X) (mov h k A)}
  have hw i : MeasurableSet (W i) := (hV _).inter (measurable_extra h S _)
  let D (i) := {p : X × K X | p.1 ∈ p.2} ∩ Prod.snd ⁻¹' W i
  let U (i) := Prod.fst '' D i
  have hu (i) : AnalyticSet (U i) :=
    (NonemptyCompacts.isClosed_setOfPred_mem.measurableSet.inter
      ((hw i).preimage measurable_snd)).analyticSet
      |>.image_of_continuousOn continuous_fst.continuousOn
  have hsub (i) (y) (hy : y ∈ U i) : ∃ A ∈ Family h S i.1, y ∈ A := by
    obtain ⟨⟨y,A⟩,⟨hy,hv,hc,hs',hn⟩,rfl⟩ := hy
    have hg : Good A := hV'.subset (mem_iUnion.mpr ⟨i.2,hv⟩)
    exact ⟨A,⟨⟨A.isCompact,hc,fun Z hz hZ hZ' hnt ↦
      hg ⟨⟨Z,hZ⟩,hZ'.nonempty⟩ hz hZ' hnt⟩,hs',hn⟩,hy⟩
  refine ⟨U,hu,eq_univ_of_forall fun y ↦ ?_,?_⟩
  · obtain ⟨n,A,⟨ha,ha',hn⟩,hy⟩ := cover_family hX hf ht hh y
    let a : K X := ⟨⟨A,ha.compact⟩,ha.conn.nonempty⟩
    have hg : Good a := fun B hb hB hnt ↦ ha.split B hb B.isCompact hB hnt
    obtain ⟨α,hα⟩ := mem_iUnion.mp (hV'.symm.subset hg)
    exact mem_iUnion.mpr ⟨(n,α), (y,a), ⟨hy,hα,ha.conn,ha',hn⟩,rfl⟩
  · intro i k hk
    apply disjoint_left.mpr
    rintro _ hx ⟨y,hy,rfl⟩
    obtain ⟨A,ha,hx'⟩ := hsub i _ hx
    obtain ⟨B,hb,hy'⟩ := hsub i _ hy
    exact wandering hX ht hh ha hb hk ⟨_,hx',mem_image_of_mem _ hy'⟩

end Hyperspace

open Filter

section Dynamics

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [Nonempty Y]

omit [T2Space Y] in
private theorem minimal_set (h : Y ≃ₜ Y) :
    ∃ E : Set Y, E.Nonempty ∧ IsClosed E ∧ (∀ x, x ∈ E ↔ h x ∈ E) ∧
      ∀ F ⊆ E, F.Nonempty → IsClosed F → h '' F ⊆ F → E ⊆ F := by
  let P : Set (Set Y) := {E | E.Nonempty ∧ IsClosed E ∧ h '' E ⊆ E}
  obtain ⟨E,_,⟨hne,hc,hsub⟩,hm⟩ := zorn_superset_nonempty P (fun c hc ht hn ↦ by
    have : Nonempty c := hn.to_subtype
    let f : c → Set Y := Subtype.val
    have hd : Directed (· ⊇ ·) f := by
      intro i j
      rcases ht.total i.property j.property with h | h
      · exact ⟨i,Subset.rfl,h⟩
      · exact ⟨j,h,Subset.rfl⟩
    have hcl (i : c) : IsClosed (f i) := (hc i.property).2.1
    have hn' := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed f hd
      (fun i ↦ (hc i.property).1) (fun i ↦ (hcl i).isCompact) hcl
    exact ⟨_,⟨hn', isClosed_iInter hcl, by
      rintro _ ⟨x,hx,rfl⟩
      exact mem_iInter.mpr fun i ↦
        (hc i.property).2.2 (mem_image_of_mem h (mem_iInter.mp hx i))⟩,
      fun U hu ↦ iInter_subset f ⟨U,hu⟩⟩)
    univ ⟨univ_nonempty,isClosed_univ,subset_univ _⟩
  have he : E ⊆ h '' E := hm ⟨hne.image h,h.isClosedMap _ hc,image_mono hsub⟩ hsub
  refine ⟨E,hne,hc,fun x ↦ ⟨fun hx ↦ hsub (mem_image_of_mem h hx),?_⟩,
    fun _ hs hn hc hi ↦ hm ⟨hn,hc,hi⟩ hs⟩
  intro hx
  obtain ⟨y,hy,he⟩ := he hx
  exact h.injective he ▸ hy

omit [CompactSpace Y] [T2Space Y] [Nonempty Y] in
private theorem recur (g : Y ≃ₜ Y)
    (hm : ∀ F : Set Y, F.Nonempty → IsClosed F → g '' F ⊆ F → F = univ)
    {U : Set Y} (hu : IsOpen U) (hn : U.Nonempty) (n : ℕ) :
    ∃ k ≥ n, (U ∩ (g : Y → Y)^[k] ⁻¹' U).Nonempty := by
  obtain ⟨x,hx⟩ := hn
  let F := ⋂ k : ℕ, (g : Y → Y)^[k] ⁻¹' Uᶜ
  have hc : IsClosed F := isClosed_iInter fun k ↦
    hu.isClosed_compl.preimage (g.continuous.iterate k)
  have hsub : g '' F ⊆ F := by
    rintro _ ⟨z,hz,rfl⟩
    exact mem_iInter.mpr fun i ↦ mem_iInter.mp hz (i+1)
  by_contra! h
  have hne : F.Nonempty := by
    refine ⟨(g : Y → Y)^[n] x,mem_iInter.mpr fun i ↦ ?_⟩
    intro hi
    have h' : (g : Y → Y)^[i+n] x ∈ U := by rw [iterate_add_apply]; exact hi
    have hp : (U ∩ (g : Y → Y)^[i+n] ⁻¹' U).Nonempty := ⟨x,hx,h'⟩
    exact hp.ne_empty (h _ (by omega))
  have hx' : x ∈ F := (hm F hne hc hsub).symm.subset (mem_univ _)
  exact mem_iInter.mp hx' 0 hx

omit [Nonempty Y] in
private theorem meagre_wandering (g : Y ≃ₜ Y)
    (hm : ∀ F : Set Y, F.Nonempty → IsClosed F → g '' F ⊆ F → F = univ)
    {A : Set Y} (ha : BaireMeasurableSet A) (n : ℕ)
    (hw : ∀ k ≥ n, Disjoint A ((g : Y → Y)^[k] '' A)) : IsMeagre A := by
  obtain ⟨U,hu,he⟩ := ha.residualEq_isOpen
  by_cases h : U.Nonempty
  · obtain ⟨k,hk,hn⟩ := recur g hm hu h n
    have ht : Tendsto (g : Y → Y)^[k] (residual Y) (residual Y) := by
      clear hk hn
      induction k with
      | zero => exact tendsto_id
      | succ k ih =>
        exact ih.comp (tendsto_residual_of_isOpenMap g.continuous g.isOpenMap)
    exfalso
    apply not_isMeagre_of_isOpen (hu.inter (hu.preimage (g.continuous.iterate k))) hn
    rw [IsMeagre]
    filter_upwards [eventuallyEqSet_iff.mp he,ht.eventually (eventuallyEqSet_iff.mp he)]
      with x hx hx'
    exact fun hy ↦ disjoint_left.mp (hw k hk) (hx'.mpr hy.2) (mem_image_of_mem _ (hx.mpr hy.1))
  · rw [IsMeagre]
    filter_upwards [eventuallyEqSet_iff.mp he] with x hx
    exact fun hy ↦ h ⟨_,hx.mp hy⟩

open Cardinal in
private theorem ma_cover [SeparableSpace Y] (hma : SetTheory.MartinsAxiomKappa (ℵ_ 1))
    (U : ℕ × OmegaOne → Set Y) (hm : ∀ i, IsMeagre (U i)) (hu : (⋃ i, U i) = Set.univ) :
    False := by
  choose S hs hd hc hsub using fun i ↦ mem_residual_iff.mp (hm i)
  have hcard : #(⋃ i, S i) ≤ ℵ_ 1 := by
    apply (mk_iUnion_le S).trans
    have h1 : #(ℕ × OmegaOne) ≤ ℵ_ 1 := by
      rw [mk_prod, lift_id, lift_id, mk_nat, OrdinalCardinalities.omegaOne]
      exact (mul_le_mul' (aleph0_le_aleph 1) le_rfl).trans_eq (mul_eq_self (aleph0_le_aleph 1))
    have h2 : (⨆ i, #(S i)) ≤ ℵ_ 1 := ciSup_le fun i ↦
      (le_aleph0_iff_set_countable.mpr (hc i)).trans (aleph0_le_aleph _)
    exact (mul_le_mul' h1 h2).trans_eq (mul_eq_self (aleph0_le_aleph 1))
  obtain ⟨x,hx⟩ := GenericCharacters.exists_mem_of_ma hma (fun _ hn hp ↦
    hp.countable_of_isOpen (fun _ hi ↦ (hn _ hi).1) (fun _ hi ↦ (hn _ hi).2))
    (by
      intro O ho
      obtain ⟨i,hi⟩ := mem_iUnion.mp ho
      exact ⟨hs i O hi,hd i O hi⟩) hcard
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hu.symm.subset (mem_univ x))
  exact hsub i (mem_sInter.mpr fun O ho ↦ hx O (mem_iUnion.mpr ⟨i,ho⟩)) hi

end Dynamics

/-- Under Martin's axiom at ℵ₁ every homeomorphism of a uniquely δ-connected
metric continuum has a fixed point. -/
public theorem proved (hma : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    LelekUniquelyDeltaConnectedHomeoFpp := by
  intro X _ hX h
  by_contra! hf
  have : CompactSpace X := hX.1.1.1.2.1
  have : MetrizableSpace X := hX.1.1.2
  let _ := metrizableSpaceMetric X
  have : Nonempty X := hX.1.1.1.1.to_nonempty
  obtain ⟨U,hu,hcover,hw⟩ := analytic_cover hX h hf
  obtain ⟨E,he,hc,heq,hm⟩ := minimal_set h
  have : CompactSpace E := isCompact_iff_compactSpace.mp hc.isCompact
  have : Nonempty E := he.to_subtype
  let g : E ≃ₜ E := h.subtype heq
  let p : E → X := Subtype.val
  have hpg : Semiconj p g h := fun _ ↦ rfl
  have hmin (F : Set E) (hne : F.Nonempty) (hf : IsClosed F) (hs : g '' F ⊆ F) :
      F = univ := by
    have hi : h '' (p '' F) ⊆ p '' F := by
      rintro _ ⟨_,⟨x,hx,rfl⟩,rfl⟩
      exact ⟨g x,hs (mem_image_of_mem _ hx),rfl⟩
    have hsub := hm _ (Subtype.coe_image_subset E F) (hne.image p)
      (hc.isClosedMap_subtypeVal _ hf) hi
    apply eq_univ_of_forall
    intro x
    obtain ⟨y,hy,hxy⟩ := hsub x.property
    exact (Subtype.ext hxy : y = x) ▸ hy
  apply ma_cover hma (fun i ↦ p ⁻¹' U i)
  · intro i
    apply meagre_wandering g hmin (baireMeasurableSet_preimage_analytic
      continuous_subtypeVal (hu i)) (2 * i.1)
    intro k hk
    apply disjoint_left.mpr
    rintro _ hx ⟨y,hy,rfl⟩
    exact disjoint_left.mp (hw i k hk) hx ⟨p y,hy,(hpg.iterate_right k y).symm⟩
  · rw [← preimage_iUnion,hcover,preimage_univ]

/-- Martin's axiom at ℵ₁ holds in a countable transitive model of ZFC. -/
@[expose] public noncomputable def hypothesisConsistent :
    Forcing.ConsistentWithZFC (SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :=
  Forcing.martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Resolved.TbeOp2034
