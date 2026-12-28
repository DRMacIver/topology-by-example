/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
import TopologyByExample.Theorems.ClosedEquivalence

/-!
# An irreducible map from a chain of clopen sets

Suppose the differences of a chain of clopen sets form a π-base in a compact
Hausdorff space without isolated points. Identify two points unless two different
cuts separate them. Density of the order makes this an equivalence relation.

A clopen partition of the quotient would have a finite family of pairs of cuts
separating opposite sides. Take two points on opposite sides separated by as few
of these pairs as possible. A point between two separating cuts lets us replace
one endpoint and decrease the number, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.ClopenChainQuotient

variable {X : Type} [TopologicalSpace X] {C : Set (Set X)}

/-- A linearly ordered family of clopens whose differences form a π-base. -/
public structure Basis (C : Set (Set X)) : Prop where
  /-- Every member is clopen. -/
  clopen : ∀ U ∈ C, IsClopen U
  /-- Any two members are comparable. -/
  chain : ∀ U ∈ C, ∀ V ∈ C, U ⊆ V ∨ V ⊆ U
  /-- Each nonempty open set contains an interval of the chain. -/
  refine : ∀ U : Set X, IsOpen U → U.Nonempty →
    ∃ A ∈ C, ∃ B ∈ C, A ⊂ B ∧ B \ A ⊆ U

private abbrev Pair (C : Set (Set X)) :=
  {p : Set X × Set X // p.1 ∈ C ∧ p.2 ∈ C ∧ p.1 ⊂ p.2}

private def gap (p : Pair C) (x y : X) : Prop := x ∈ p.val.1 ∧ y ∉ p.val.2

private def window (p : Pair C) : Set (X × X) :=
  {z | gap p z.1 z.2 ∨ gap p z.2 z.1}

private theorem window_open (h : Basis C) (p : Pair C) : IsOpen (window p) :=
  let u := (h.clopen _ p.property.1).isOpen
  let v := (h.clopen _ p.property.2.1).isClosed.isOpen_compl
  (u.prod v).union ((u.prod v).preimage continuous_swap)

private def Near (C : Set (Set X)) (x y : X) : Prop := ∀ p : Pair C, ¬gap p x y

private def DenseOrder (C : Set (Set X)) : Prop :=
  ∀ A ∈ C, ∀ B ∈ C, A ⊂ B → ∃ D ∈ C, A ⊂ D ∧ D ⊂ B

omit [TopologicalSpace X] in
private theorem trans (dense : DenseOrder C) {x y z : X}
    (h : Near C x y) (k : Near C y z) : Near C x z := by
  rintro p ⟨hx, hz⟩
  obtain ⟨B, hb, hl, hr⟩ := dense _ p.property.1 _ p.property.2.1 p.property.2.2
  by_cases hy : y ∈ B
  · exact k ⟨(B, p.val.2), hb, p.property.2.1, hr⟩ ⟨hy, hz⟩
  · exact h ⟨(p.val.1, B), p.property.1, hb, hl⟩ ⟨hx, hy⟩

private def glue (d : DenseOrder C) : Setoid X where
  r x y := Near C x y ∧ Near C y x
  iseqv := by
    have r (x : X) : Near C x x := fun p h ↦ h.2 (p.property.2.2.1 h.1)
    exact ⟨fun x ↦ ⟨r x, r x⟩, fun h ↦ h.symm,
      fun h k ↦ ⟨trans d h.1 k.1, trans d k.2 h.2⟩⟩

private theorem between (h : Basis C) (p : Pair C) {x y z : X}
    (xy : (x, y) ∈ window p) (hz : z ∈ p.val.2 \ p.val.1) (U : Set X) (hu : U ∈ C)
    (e : x ∈ U ↔ y ∈ U) : x ∈ U ↔ z ∈ U := by
  have hx : x ∈ p.val.1 ∨ y ∈ p.val.1 := xy.imp And.left And.left
  have hy : y ∉ p.val.2 ∨ x ∉ p.val.2 := xy.imp And.right And.right
  constructor
  · intro hxu
    exact (h.chain _ p.property.2.1 _ hu).elim (fun hs ↦ hs hz.1)
      fun hs ↦ (hy.elim (fun hn ↦ hn (hs (e.mp hxu))) (fun hn ↦ hn (hs hxu))).elim
  · intro hzu
    have hs := (h.chain _ p.property.1 _ hu).resolve_right fun s ↦ hz.2 (s hzu)
    exact hx.elim (fun ha ↦ hs ha) fun ha ↦ e.mpr (hs ha)

private theorem no_cross [CompactSpace X] (h : Basis C) (S : Set X) (hs : IsClopen S)
    (ne : S.Nonempty) (co : Sᶜ.Nonempty)
    (cover : ∀ x ∈ S, ∀ y ∉ S, ∃ p : Pair C, (x, y) ∈ window p) : False := by
  classical
  let T := S ×ˢ Sᶜ
  have ct : IsCompact T := hs.isClosed.isCompact.prod hs.isOpen.isClosed_compl.isCompact
  obtain ⟨s, sub⟩ := ct.elim_finite_subcover window (window_open h)
    fun z hz ↦ mem_iUnion.mpr (cover z.1 hz.1 z.2 hz.2)
  let L (z : X × X) := s.filter fun i ↦ z ∈ window i
  obtain ⟨⟨x, y⟩, ⟨hx, hy⟩, least⟩ := exists_minimalFor_of_wellFoundedLT
    (· ∈ T) (fun z ↦ (L z).card) (ne.prod co)
  obtain ⟨p, hp, gapxy⟩ := mem_iUnion₂.mp (sub (show (x, y) ∈ T from ⟨hx, hy⟩))
  obtain ⟨z, hz⟩ := nonempty_of_ssubset p.property.2.2
  have avoid (t : X) : (z, t) ∉ window p ∧ (t, z) ∉ window p := by
    have a : ¬gap p z t := fun h ↦ hz.2 h.1
    have b : ¬gap p t z := fun h ↦ h.2 hz.1
    exact ⟨fun w ↦ w.elim a b, fun w ↦ w.elim b a⟩
  have smaller (w : X × X) (hw : w ∈ T) (out : w ∉ window p)
      (sub' : ∀ i : Pair C, w ∈ window i → (x, y) ∈ window i) : False := by
    have lt : L w ⊂ L (x, y) := by
      constructor
      · intro i hi
        obtain ⟨hi, hi'⟩ := Finset.mem_filter.mp hi
        exact Finset.mem_filter.mpr ⟨hi, sub' i hi'⟩
      · exact fun a ↦ out (Finset.mem_filter.mp (a (Finset.mem_filter.mpr ⟨hp, gapxy⟩))).2
    have k := Finset.card_lt_card lt
    exact k.not_ge (least hw k.le)
  have shorten {a b : X} (ab : (a, b) ∈ window p) (i : Pair C)
      (az : (a, z) ∈ window i) : (a, b) ∈ window i := by
    have m := between h p ab hz
    rcases az with ⟨ha, nz⟩ | ⟨ha, na⟩
    · exact Or.inl ⟨ha, fun hb ↦
        nz ((m _ i.property.2.1 (iff_of_true (i.property.2.2.1 ha) hb)).mp
          (i.property.2.2.1 ha))⟩
    · refine Or.inr ⟨?_, na⟩
      by_contra hn
      have no : a ∉ i.val.1 := fun he ↦ na (i.property.2.2.1 he)
      exact no ((m _ i.property.1 (iff_of_false no hn)).mpr ha)
  by_cases hzS : z ∈ S
  · refine smaller (z, y) ⟨hzS, hy⟩ (avoid y).1 fun i hi ↦ ?_
    exact (shorten (a := y) (b := x) (Or.symm gapxy) i (Or.symm hi)).symm
  · exact smaller (x, z) ⟨hx, hzS⟩ (avoid x).2 (shorten gapxy)

private theorem dense_order [T1Space X] (h : Basis C)
    (crowd : ∀ x : X, ¬ IsOpen ({x} : Set X)) : DenseOrder C := by
  intro A ha B hb ab
  have ho : IsOpen (B \ A) := (h.clopen B hb).isOpen.sdiff (h.clopen A ha).isClosed
  obtain ⟨x, hx⟩ := nonempty_of_ssubset ab
  have hn : ((B \ A) \ {x}).Nonempty := by
    by_contra he
    have eq : B \ A = {x} := Subset.antisymm (fun y hy ↦
      Classical.byContradiction fun hne ↦ he ⟨y, hy, hne⟩) (singleton_subset_iff.mpr hx)
    exact crowd x (eq ▸ ho)
  obtain ⟨U, hu, V, hv, uv, hs⟩ := h.refine _ (ho.sdiff isClosed_singleton) hn
  obtain ⟨z, hz⟩ := nonempty_of_ssubset uv
  have ax := (hs hz).1
  have av : A ⊆ V := (h.chain _ ha _ hv).resolve_right fun s ↦ ax.2 (s hz.1)
  have ub : U ⊆ B := (h.chain _ hu _ hb).resolve_right fun s ↦ hz.2 (s ax.1)
  by_cases xx : x ∈ U
  · refine ⟨U, hu, ⟨(h.chain _ ha _ hu).resolve_right fun s ↦ hx.2 (s xx),
      fun s ↦ hx.2 (s xx)⟩, ub, fun s ↦ hz.2 (s ax.1)⟩
  · have out : x ∉ V := fun he ↦ (hs ⟨he, xx⟩).2 rfl
    exact ⟨V, hv, ⟨av, fun s ↦ ax.2 (s hz.1)⟩,
      (h.chain _ hv _ hb).resolve_right fun s ↦ out (s hx.1), fun s ↦ out (s hx.1)⟩

private theorem fibre (h : Basis C) (d : DenseOrder C)
    {U : Set X} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ x : X, ∀ y, (glue d) x y → y ∈ U := by
  obtain ⟨A, ha, B, hb, ab, hs⟩ := h.refine U ho hne
  obtain ⟨V, hv, av, vb⟩ := d A ha B hb ab
  obtain ⟨W, hw, aw, wv⟩ := d A ha V hv av
  obtain ⟨x, hx, nx⟩ := exists_of_ssubset wv
  refine ⟨x, fun y r ↦ hs ⟨?_, ?_⟩⟩
  · exact Classical.byContradiction fun ny ↦ r.1 ⟨(V, B), hv, hb, vb⟩ ⟨hx, ny⟩
  · exact fun hy ↦ r.2 ⟨(A, W), ha, hw, aw⟩ ⟨hy, nx⟩

/-- A chain of clopens with a π-base of differences gives an irreducible map
onto a continuum, provided the compact Hausdorff domain has no isolated points. -/
public theorem image [CompactSpace X] [T2Space X] [Nonempty X] (h : Basis C)
    (crowd : ∀ x : X, ¬ IsOpen ({x} : Set X)) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y), IsContinuum Y ∧ IsIrreducibleMap f := by
  classical
  have d := dense_order h crowd
  let s := glue d
  let q : X → Quotient s := Quotient.mk s
  have cont : Continuous q := continuous_quot_mk
  have surj : Function.Surjective q := Quotient.mk_surjective
  have ir : IsIrreducibleMap q := by
    refine ⟨cont, surj, fun F hf hF ↦ ?_⟩
    by_contra ne
    obtain ⟨x, hx⟩ := fibre h d hf.isOpen_compl
      (nonempty_compl.mpr ne)
    obtain ⟨y, hy, hyx⟩ := hF.superset (mem_univ (q x))
    exact hx y (Quotient.exact hyx.symm) hy
  have ht : T2Space (Quotient s) := by
    apply t2Space_of_closed_relation
    rw [← isOpen_compl_iff]
    have eq : {t : X × X | s t.1 t.2}ᶜ = ⋃ p : Pair C, window p := by
      ext z
      change ¬(Near C z.1 z.2 ∧ Near C z.2 z.1) ↔ _
      simp only [Near, mem_iUnion, window, mem_ofPred_eq, not_and_or, not_forall, not_not,
        exists_or]
    rw [eq]
    exact isOpen_iUnion (window_open h)
  have nt : Nontrivial (Quotient s) := by
    by_contra! hs
    let x := Classical.arbitrary X
    have full : q '' {x} = univ := eq_univ_of_forall fun y ↦
      ⟨x, rfl, Subsingleton.elim _ _⟩
    exact crowd x (by rw [ir.2.2 _ isClosed_singleton full]; exact isOpen_univ)
  have pc : PreconnectedSpace (Quotient s) := by
    rw [preconnectedSpace_iff_clopen]
    intro S hs
    by_cases he : S = ∅
    · exact Or.inl he
    right
    by_contra ne
    have a := (ne_empty_iff_nonempty.mp he).preimage surj
    have b := (nonempty_compl.mpr ne).preimage surj
    apply no_cross h (q ⁻¹' S) (hs.preimage cont) a b
    intro x hx y hy
    by_contra! missing
    have eq : q x = q y := Quotient.sound
      ⟨fun p hg ↦ missing p (Or.inl hg), fun p hg ↦ missing p (Or.inr hg)⟩
    exact hy (show q y ∈ S from eq ▸ (show q x ∈ S from hx))
  exact ⟨_, _, q, ⟨nt, inferInstance, ⟨inferInstance⟩, ht⟩, ir⟩

end TopologyByExample.OpenProblems.Resolved.ClopenChainQuotient
