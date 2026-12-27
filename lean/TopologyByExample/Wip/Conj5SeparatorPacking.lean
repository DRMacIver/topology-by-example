/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5SeparatorObstruction
public import TopologyByExample.Theorems.ConnectedCuts.Conj5RestorationBasic
public import Mathlib.Topology.Compactness.LocallyFinite

/-!
# Countable families of sets supporting separators

Suppose a nontrivial Polish biconnected space has no dispersion point.
Mark countably many sets in it. We find a countable closed separator S such
that whenever a marked set contains a separator lying inside S, the marked set
supports infinitely many separators with pairwise intersections contained in
at most one point. If required, this point belongs to every countable closed
separator in the marked set. The separators lie in one closed countable
subset of that set and form a locally finite family off the possible
common point. Thus if a compact set hits all countable closed separators,
some point in it hits them all.

Apply the ordered cuts theorem to the prescribed supports. After deleting
the finite common remainder, one of the two outer closures is totally
disconnected by biconnectedness. We split this closure repeatedly, as in
the two-core notes on disjoint separators, choosing the next branch
to avoid the next enumerated point outside the exceptional set.
If we cannot get disjoint separators, the closure of every nonempty open
piece with countable boundary in the marked set must contain a nontrivial
connected subset.
This forces the exceptional point into every separator under consideration.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5OrderedCuts

variable {X : Type*} [TopologicalSpace X] [T1Space X] [Nontrivial X] [BiconnectedSpace X]

/-- An open set whose boundary is controlled by `T`, and whose closure is
totally disconnected away from an exceptional set `F`. -/
structure Piece (T F H : Set X) : Prop where
  op : IsOpen H
  ne : H.Nonempty
  away : Disjoint H F
  bd : closure H \ H ⊆ T
  td : IsTotallyDisconnected (closure H \ F)

variable {T F H : Set X}

private theorem Piece.split (h : Piece T F H) :
    ∃ U V, Piece T F U ∧ Piece T F V ∧ U ⊆ H ∧ V ⊆ H ∧ closure U ∩ closure V ⊆ F := by
  have hsub : H ⊆ closure H \ F :=
    fun _ hx ↦ ⟨subset_closure hx, disjoint_left.mp h.away hx⟩
  have hn : ¬IsPreconnected (closure H \ F) := by
    intro hp
    have hs := (h.td _ Subset.rfl hp).anti hsub
    have he := (show IsClopen H from ⟨hs.isClosed, h.op⟩).eq_univ h.ne
    exact nontrivial_univ.not_subsingleton (he ▸ hs)
  unfold IsPreconnected at hn
  push Not at hn
  obtain ⟨A, B, ha, hb, hab, ⟨x, hx, hxa⟩, ⟨y, hy, hyb⟩, hd⟩ := hn
  rw [← not_nonempty_iff_eq_empty] at hd
  have hda : Disjoint (A ∩ H) B := by
    apply disjoint_left.mpr
    rintro z ⟨ha', hz⟩ hb'
    exact hd ⟨z, hsub hz, ha', hb'⟩
  have hdb : Disjoint (B ∩ H) A := by
    apply disjoint_left.mpr
    rintro z ⟨hb', hz⟩ ha'
    exact hd ⟨z, hsub hz, ha', hb'⟩
  have part {C D : Set X} (hc : IsOpen C) (hne : (C ∩ H).Nonempty)
      (hcover : closure H \ F ⊆ C ∪ D) (hdis : Disjoint (closure (C ∩ H)) D) :
      Piece T F (C ∩ H) := by
    have hm : closure (C ∩ H) ⊆ closure H := closure_mono inter_subset_right
    refine ⟨hc.inter h.op, hne, h.away.mono_left inter_subset_right, ?_,
      fun s hs ↦ h.td s (fun z hz ↦ ⟨hm (hs hz).1, (hs hz).2⟩)⟩
    rintro z ⟨hz, hnz⟩
    apply h.bd
    exact ⟨hm hz, fun hzh ↦ hnz ⟨(hcover (hsub hzh)).resolve_right
      (disjoint_left.mp hdis hz), hzh⟩⟩
  have hca := hda.closure_left hb
  have hcb := hdb.closure_left ha
  refine ⟨A ∩ H, B ∩ H, part ha (mem_closure_iff.mp hx.1 A ha hxa) hab hca,
    part hb (mem_closure_iff.mp hy.1 B hb hyb) (union_comm A B ▸ hab) hcb,
    inter_subset_right, inter_subset_right, ?_⟩
  rintro z ⟨hz, hz'⟩
  by_contra hf
  exact (hab ⟨closure_mono inter_subset_right hz, hf⟩).elim
    (disjoint_left.mp hcb hz') (disjoint_left.mp hca hz)

/-- Split an open piece repeatedly. The closures meet pairwise only on the exceptional
set. Their traces on the closed countable set are locally finite off that set of exceptions. -/
theorem Piece.sequence (h : Piece T F H) (htclosed : IsClosed T) (ht : T.Countable) :
    ∃ U : ℕ → Set X, (∀ n, Piece T F (U n)) ∧
      (∀ i j, i < j → closure (U i) ∩ closure (U j) ⊆ F) ∧
      ∀ x ∉ F, ∃ A ∈ 𝓝 x, {n | ((closure (U n) ∩ T) ∩ A).Nonempty}.Finite := by
  obtain ⟨x₀, _⟩ := h.ne
  obtain ⟨e, he⟩ := (ht.insert x₀).exists_eq_range (insert_nonempty _ _)
  let Y := {H : Set X // Piece T F H}
  have step (n : ℕ) (a : Y) : ∃ u v : Y, u.val ⊆ a.val ∧ v.val ⊆ a.val ∧
      closure u.val ∩ closure v.val ⊆ F ∧ (e n ∈ closure v.val → e n ∈ F) := by
    obtain ⟨U, V, hu, hv, hus, hvs, hd⟩ := a.property.split
    by_cases hm : e n ∈ closure U
    · exact ⟨⟨U, hu⟩, ⟨V, hv⟩, hus, hvs, hd, fun hv ↦ hd ⟨hm, hv⟩⟩
    · exact ⟨⟨V, hv⟩, ⟨U, hu⟩, hvs, hus, inter_comm _ _ ▸ hd, fun hu ↦ (hm hu).elim⟩
  choose u v hs hv hd avoid using step
  let a : ℕ → Y := Nat.rec ⟨H, h⟩ v
  have hm : Antitone (fun n ↦ (a n).val) := antitone_nat_of_succ_le fun n ↦ hv n (a n)
  have hsub {i j : ℕ} (hij : i < j) : (u j (a j)).val ⊆ (v i (a i)).val :=
    (hs _ _).trans (hm (show i + 1 ≤ j from hij))
  refine ⟨fun n ↦ (u n (a n)).val, fun n ↦ (u n (a n)).property,
    fun i j hij _ hx ↦ hd i (a i) ⟨hx.1, closure_mono (hsub hij) hx.2⟩, ?_⟩
  intro x hxf
  by_cases hx : x ∈ T
  · have hx' : x ∈ range e := he ▸ (show x ∈ insert x₀ T from .inr hx)
    obtain ⟨i, rfl⟩ := hx'
    have ho : e i ∈ (closure (v i (a i)).val)ᶜ := fun h ↦ hxf (avoid i (a i) h)
    refine ⟨_, isClosed_closure.isOpen_compl.mem_nhds ho, (finite_Iic i).subset ?_⟩
    rintro j ⟨y, ⟨hy, _⟩, hn⟩
    exact le_of_not_gt fun hij ↦ hn (closure_mono (hsub hij) hy)
  · refine ⟨Tᶜ, ?_, finite_empty.subset ?_⟩
    · exact htclosed.isOpen_compl.mem_nhds hx
    · rintro j ⟨y, ⟨_, hy⟩, hn⟩
      exact (hn hy).elim

/-- A sequence of countably infinite closed separators inside a closed countable
part of `D`, pairwise disjoint and locally finite away from `F`. -/
def Spread (D F : Set X) : Prop :=
  ∃ T : Set X, IsClosed T ∧ T.Countable ∧ T ⊆ D ∧ F ⊆ T ∧
    ∃ S : ℕ → Set X, (∀ n, ClosedSeparator (S n) ∧ (S n).Infinite ∧ S n ⊆ T) ∧
      (∀ i j, i < j → S i ∩ S j ⊆ F) ∧
      ∀ x ∉ F, ∃ A ∈ 𝓝 x, {n | (S n ∩ A).Nonempty}.Finite

private theorem Piece.boundaries (h : Piece T F H) (hT : IsClosed T) (ht : T.Countable) :
    ∃ S : ℕ → Set X, (∀ n, ClosedSeparator (S n) ∧ S n ⊆ T) ∧
      (∀ i j, i < j → S i ∩ S j ⊆ F) ∧
      ∀ x ∉ F, ∃ A ∈ 𝓝 x, {n | (S n ∩ A).Nonempty}.Finite := by
  obtain ⟨U, hu, hd, hloc⟩ := h.sequence hT ht
  let S (n : ℕ) := closure (U n) \ U n
  have hn (n : ℕ) : (closure (U n))ᶜ.Nonempty := by
    obtain ⟨x, hx⟩ := (hu (n + 1)).ne
    exact ⟨x, fun hc ↦ disjoint_left.mp (hu (n + 1)).away hx
      (hd n (n + 1) (Nat.lt_succ_self _) ⟨hc, subset_closure hx⟩)⟩
  have he (n : ℕ) : U n ∪ (closure (U n))ᶜ = (S n)ᶜ := by
    ext x
    simp only [S, mem_union, mem_compl_iff, mem_sdiff]
    tauto
  have hlf (x : X) (hx : x ∉ F) : ∃ A ∈ 𝓝 x, {n | (S n ∩ A).Nonempty}.Finite := by
    obtain ⟨A, ha, hfin⟩ := hloc x hx
    refine ⟨A, ha, hfin.subset ?_⟩
    rintro n ⟨y, hy, hya⟩
    exact ⟨y, ⟨hy.1, (hu n).bd hy⟩, hya⟩
  refine ⟨S, fun n ↦ ?_, fun i j hij _ hx ↦
    hd i j hij ⟨hx.1.1, hx.2.1⟩, hlf⟩
  have ho := (hu n).op
  have hdis : Disjoint (U n) (closure (U n))ᶜ :=
    disjoint_compl_right.mono_left subset_closure
  exact ⟨⟨isClosed_closure.inter ho.isClosed_compl, U n, _, ho, isClosed_closure.isOpen_compl,
    hdis, (hu n).ne, hn n, he n⟩, (hu n).bd⟩

private theorem spread_of_piece (hnd : ¬HasDispersionPoint X)
    {D : Set X} (hT : IsClosed T) (ht : T.Countable) (htd : T ⊆ D)
    (hf : F ⊆ T) (h : Piece T F H) : Spread D F := by
  obtain ⟨S, hs, hd, hloc⟩ := h.boundaries hT ht
  refine ⟨T, hT, ht, htd, hf, S, fun n ↦ ⟨(hs n).1, ?_, (hs n).2⟩, hd, hloc⟩
  obtain ⟨_, U, V, hu, hv, hdis, ⟨x, hx⟩, ⟨y, hy⟩, he⟩ := (hs n).1
  intro hsmall
  have hp := isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hnd hsmall
  rw [← he] at hp
  rcases hp.subset_or_subset hu hv hdis Subset.rfl with h | h
  · exact disjoint_left.mp hdis (h (.inr hy)) hy
  · exact disjoint_left.mp hdis hx (h (.inl hx))

/-- A packing whose possible common point belongs to *every* countable closed
separator contained in the given set. -/
def HasPacking (D : Set X) : Prop :=
  ∃ F : Set X, F.Subsingleton ∧
    (∀ R ⊆ D, ClosedSeparator R → R.Countable → F ⊆ R) ∧ Spread D F

private theorem rich (hnd : ¬HasDispersionPoint X) {D : Set X} (hno : ¬Spread D ∅)
    (hT : IsClosed T) (ht : T.Countable) (htd : T ⊆ D)
    (ho : IsOpen H) (hne : H.Nonempty) (hbd : closure H \ H ⊆ T) :
    ¬IsTotallyDisconnected (closure H) := by
  intro h
  exact hno (spread_of_piece hnd hT ht htd (empty_subset _)
    ⟨ho, hne, disjoint_empty _, hbd, fun s hs ↦ h s (hs.trans sdiff_subset)⟩)

omit [T1Space X] [Nontrivial X] [BiconnectedSpace X] in
private theorem side_boundary {U V R : Set X} (hv : IsOpen V)
    (hd : Disjoint U V) (he : U ∪ V = Rᶜ) : closure U \ U ⊆ R := by
  rintro x ⟨hx, hxu⟩
  by_contra hxr
  have h : x ∈ U ∪ V := he.symm ▸ (show x ∈ Rᶜ from hxr)
  exact disjoint_left.mp (hd.closure_left hv) hx (h.resolve_left hxu)

/-- If a countable closed separator fails to disperse the space, it already
contains infinitely many disjoint closed separators. -/
theorem spread_of_not_dispersion (hnd : ¬HasDispersionPoint X)
    {R : Set X} (hR : ClosedSeparator R) (hr : R.Countable)
    (h : ¬IsTotallyDisconnected Rᶜ) : Spread R ∅ := by
  obtain ⟨hc, U, V, hu, hv, hd, hnu, hnv, he⟩ := hR
  unfold IsTotallyDisconnected at h
  push Not at h
  obtain ⟨C, hC, hcc, hn⟩ := h
  rw [← he] at hC
  by_contra hno
  have aux {A B : Set X} (ha : IsOpen A) (hb : IsOpen B) (hne : A.Nonempty)
      (hdis : Disjoint A B) (hab : A ∪ B = Rᶜ) (hs : C ⊆ B) : False := by
    apply rich hnd hno hc hr Subset.rfl ha hne (side_boundary hb hdis hab)
    exact fun s hsub hp ↦ (BiconnectedSpace.subsingleton_or_subsingleton hp hcc
      ((hdis.closure_left hb).mono hsub hs)).resolve_right hn.not_subsingleton
  exact (hcc.subset_or_subset hu hv hd hC).elim
    (aux hv hu hnv hd.symm (by rw [union_comm, he])) (aux hu hv hnu hd he)

omit [T1Space X] [Nontrivial X] [BiconnectedSpace X] in
private theorem connected_insert (h : Piece T F H) {p : X}
    (hforce : ∀ A ⊆ H, IsOpen A → A.Nonempty → closure A \ A ⊆ T → p ∈ closure A) :
    IsPreconnected (insert p H) := by
  have aux {A B : Set X} (ha : IsOpen A) (hb : IsOpen B) (hp : p ∈ B)
      (hcov : insert p H ⊆ A ∪ B) (hne : (insert p H ∩ A).Nonempty)
      (hd : ¬(insert p H ∩ (A ∩ B)).Nonempty) : False := by
    have hdis : Disjoint (closure (A ∩ H)) B := by
      apply Disjoint.closure_left _ hb
      exact disjoint_left.mpr fun z hz hzb ↦ hd ⟨z, .inr hz.2, hz.1, hzb⟩
    obtain ⟨x, hx, hxa⟩ := hne
    have hxh : x ∈ H := hx.resolve_left fun e ↦ hd ⟨x, hx, hxa, e.symm ▸ hp⟩
    apply disjoint_left.mp hdis _ hp
    apply hforce _ inter_subset_right (ha.inter h.op) ⟨x, hxa, hxh⟩
    rintro z ⟨hz, hnz⟩
    exact h.bd ⟨closure_mono inter_subset_right hz, fun hzh ↦ hnz
      ⟨(hcov (.inr hzh)).resolve_right (disjoint_left.mp hdis hz), hzh⟩⟩
  intro A B ha hb hcov hA hB
  by_contra hd
  rcases hcov (mem_insert p H) with hpa | hpb
  · exact aux hb ha hpa (union_comm A B ▸ hcov) hB (inter_comm A B ▸ hd)
  · exact aux ha hb hpb hcov hA hd

private theorem packing_of_piece (hnd : ¬HasDispersionPoint X)
    {D : Set X} (hT : IsClosed T) (ht : T.Countable) (htd : T ⊆ D)
    (hf : F ⊆ T) (hfin : F.Finite) (h : Piece T F H) : HasPacking D := by
  by_cases hzero : Spread D ∅
  · exact ⟨∅, subsingleton_empty, fun _ _ _ _ ↦ empty_subset _, hzero⟩
  obtain ⟨E, he, htd'⟩ := Conj5Restoration.small_iff_subsingleton_dispersion.mp
    (show Conj5Restoration.Small (closure H) from ⟨F, hfin, h.td⟩)
  have force {p : X} (hp : p ∈ E) {K : Set X} (hK : IsClosed K)
      (hk : K.Countable) (hkd : K ⊆ D) (A : Set X) (ha : A ⊆ H) (ho : IsOpen A)
      (hne : A.Nonempty) (hbd : closure A \ A ⊆ K) : p ∈ closure A := by
    by_contra hm
    apply rich hnd hzero hK hk hkd ho hne hbd
    intro s hs
    apply htd'
    exact fun z hz ↦ ⟨closure_mono ha (hs hz), fun hz' ↦
      hm (he hz' hp ▸ (show z ∈ closure A from hs hz))⟩
  have hef : E ⊆ F := by
    obtain ⟨U, V, hu, hv, hus, hvs, hd⟩ := h.split
    exact fun _ hp ↦ hd ⟨force hp hT ht htd U hus hu.op hu.ne hu.bd,
      force hp hT ht htd V hvs hv.op hv.ne hv.bd⟩
  refine ⟨E, he, ?_, spread_of_piece hnd hT ht htd (hef.trans hf)
    { h with away := h.away.mono_right hef, td := htd' }⟩
  rintro R hrd ⟨hR, U, V, hu, hv, hd, hnu, hnv, heq⟩ hr p hp
  by_contra hm
  have hc := connected_insert h (force hp hT ht htd)
  have hns : ¬(insert p H).Subsingleton := by
    obtain ⟨x, hx⟩ := h.ne
    exact fun hs ↦ disjoint_left.mp h.away hx
      (hs (mem_insert p H) (mem_insert_of_mem p hx) ▸ hef hp)
  have aux {A B : Set X} (ha : IsOpen A) (hb : IsOpen B) (hne : A.Nonempty)
      (hdis : Disjoint A B) (hab : A ∪ B = Rᶜ) (hpb : p ∈ B) : False := by
    have hpa := disjoint_right.mp (hdis.closure_left hb) hpb
    have hbd := side_boundary hb hdis hab
    have hmiss : Disjoint A H := by
      rw [disjoint_iff_inter_eq_empty, ← not_nonempty_iff_eq_empty]
      intro hn
      apply hpa
      apply closure_mono (show A ∩ H ⊆ A from inter_subset_left)
      apply force hp (hT.union hR) (ht.union hr) (union_subset htd hrd) _
        inter_subset_right (ha.inter h.op) hn
      rintro x ⟨hx, hnx⟩
      by_cases hx' : x ∈ H
      · exact .inr (hbd ⟨closure_mono inter_subset_left hx, fun hxa ↦ hnx ⟨hxa, hx'⟩⟩)
      · exact .inl (h.bd ⟨closure_mono inter_subset_right hx, hx'⟩)
    have hsep : Disjoint (closure A) (insert p H) := by
      apply disjoint_right.mpr
      rintro x (rfl | hx)
      · exact hpa
      · exact disjoint_right.mp (hmiss.closure_left h.op) hx
    apply rich hnd hzero hR hr hrd ha hne hbd
    exact fun s hs hsc ↦ (BiconnectedSpace.subsingleton_or_subsingleton hsc hc
      (hsep.mono_left hs)).resolve_right hns
  have hmem : p ∈ U ∪ V := heq.symm ▸ (show p ∈ Rᶜ from hm)
  exact hmem.elim (aux hv hu hnv hd.symm (by rw [union_comm, heq])) (aux hu hv hnu hd heq)

/-- Ordered cuts supported in `D` give a countable family of separators in `D`
which are disjoint except possibly at one point common to all such separators. -/
theorem packing_of_ordered (hnd : ¬HasDispersionPoint X)
    {D P Q : Set X} (hp : P.Nonempty) (hq : Q.Nonempty)
    (h : HasOrderedCuts {S | S ⊆ D} P Q) : HasPacking D := by
  obtain ⟨x, hx⟩ := hp
  obtain ⟨y, hy⟩ := hq
  obtain ⟨U, V, W, Z, huv, hwz, hxu, hup, hqv, hyz, hzq, hpw, hfin,
    T, hT, ht, hs, ha⟩ :=
    h {x} {y} isCompact_singleton (singleton_subset_iff.mpr hx)
      isCompact_singleton (singleton_subset_iff.mpr hy)
  have htd : T ⊆ D := by
    intro z hz
    obtain ⟨S, hsd, hzs, _⟩ := ha z hz
    exact hsd hzs
  let F := (U ∪ V)ᶜ ∩ (W ∪ Z)ᶜ
  have hf : F ⊆ T := fun _ hz ↦ hs (Or.inl hz.1)
  have hc : closure U ∩ closure Z ⊆ F := by
    rintro z ⟨hu, hz⟩
    have h₁ := disjoint_left.mp (huv.disj.closure_left huv.right) hu
    have h₂ := disjoint_left.mp (hwz.disj.symm.closure_left hwz.left) hz
    exact ⟨fun h ↦ h.elim (fun u ↦ h₂ (hpw (hup u))) h₁,
      fun h ↦ h.elim h₂ (fun v ↦ h₁ (hqv (hzq v)))⟩
  have hd : Disjoint (closure U \ F) (closure Z \ F) :=
    disjoint_left.mpr fun _ hu hz ↦ hu.2 (hc ⟨hu.1, hz.1⟩)
  by_cases hu : IsTotallyDisconnected (closure U \ F)
  · apply packing_of_piece hnd hT ht htd hf hfin (H := U)
    refine ⟨huv.left, ⟨x, hxu (mem_singleton _)⟩,
      disjoint_left.mpr fun _ hx hf ↦ hf.1 (.inl hx), ?_, hu⟩
    rintro z ⟨hz, hzu⟩
    exact hs (.inl fun h ↦ h.elim hzu (disjoint_left.mp (huv.disj.closure_left huv.right) hz))
  · unfold IsTotallyDisconnected at hu
    push Not at hu
    obtain ⟨C, hcu, hcc, hcn⟩ := hu
    apply packing_of_piece hnd hT ht htd hf hfin (H := Z)
    refine ⟨hwz.right, ⟨y, hyz (mem_singleton _)⟩,
      disjoint_left.mpr fun _ hy hf ↦ hf.2 (.inr hy), ?_, ?_⟩
    · rintro z ⟨hz, hzz⟩
      exact hs (.inr fun h ↦ h.elim (disjoint_left.mp (hwz.disj.symm.closure_left hwz.left) hz)
        hzz)
    intro E he hep
    exact (BiconnectedSpace.subsingleton_or_subsingleton hcc hep
      (hd.mono hcu he)).resolve_left hcn.not_subsingleton

omit [T1Space X] in
/-- For any countable list of sets there is one countable closed separator
such that every listed set containing a separator inside it has a packing.
In particular the sets need not be closed, disjoint or countable. -/
theorem exists_separator_with_packings [PolishSpace X] (hnd : ¬HasDispersionPoint X)
    {ι : Type*} [Countable ι] (D : ι → Set X) :
    ∃ S : Set X, ClosedSeparator S ∧ S.Countable ∧
      ∀ i, (∃ R ⊆ S ∩ D i, ClosedSeparator R) → HasPacking (D i) := by
  obtain ⟨S, hs, hsc, h⟩ := exists_simultaneous (fun i ↦ {R | R ⊆ D i})
  refine ⟨S, hs, hsc, ?_⟩
  rintro i ⟨R, hr, _, P, Q, hp, hq, hd, hpn, hqn, he⟩
  have heq : (P ∪ Q)ᶜ = R := by rw [he, compl_compl]
  have hr₁ := heq.subset.trans (hr.trans inter_subset_left)
  have hr₂ := heq.subset.trans (hr.trans inter_subset_right)
  exact packing_of_ordered hnd hpn hqn (h i P Q ⟨hp, hq, hd, hsc.mono hr₁⟩ hr₁ hr₂)

omit [T1Space X] in
/-- In a candidate for Lipham's question, no countable list of sets without
packings can account for a subseparator of each countable closed separator. -/
theorem no_countable_cover [PolishSpace X] (hnd : ¬HasDispersionPoint X)
    {ι : Type*} [Countable ι] (D : ι → Set X)
    (hcover : ∀ S : Set X, ClosedSeparator S → S.Countable →
      ∃ i, ∃ R ⊆ S ∩ D i, ClosedSeparator R) :
    ∃ i, HasPacking (D i) := by
  obtain ⟨S, hs, hsc, h⟩ := exists_separator_with_packings hnd D
  obtain ⟨i, hi⟩ := hcover S hs hsc
  exact ⟨i, h i hi⟩

omit [T1Space X] in
/-- Infinitely many separators in one closed countable set, pairwise disjoint
except possibly at a point common to all countable closed separators. -/
theorem hasPacking_univ [PolishSpace X] (hnd : ¬HasDispersionPoint X) :
    HasPacking (univ : Set X) := by
  obtain ⟨_, h⟩ := no_countable_cover hnd (fun _ : Unit ↦ (univ : Set X))
    (fun S hs _ ↦ ⟨(), S, subset_inter Subset.rfl (subset_univ _), hs⟩)
  exact h

omit [T1Space X] in
/-- Either there are infinitely many disjoint countable closed separators in
a single closed countable set, or one point lies in every countable closed
separator and each such separator disperses the space. -/
theorem disjoint_or_common_point [PolishSpace X] (hnd : ¬HasDispersionPoint X) :
    Spread (univ : Set X) ∅ ∨
      ∃ p : X, ∀ R : Set X, ClosedSeparator R → R.Countable →
        p ∈ R ∧ IsTotallyDisconnected Rᶜ := by
  obtain ⟨F, _, hf, h⟩ := hasPacking_univ hnd
  rcases F.eq_empty_or_nonempty with rfl | ⟨p, hp⟩
  · exact .inl h
  right
  refine ⟨p, fun R hR hr ↦ ⟨hf R (subset_univ _) hR hr hp, ?_⟩⟩
  by_contra hn
  obtain ⟨T, _, ht, _, _, S, hs, hd, _⟩ := spread_of_not_dispersion hnd hR hr hn
  have hps (n : ℕ) : p ∈ S n :=
    hf (S n) (subset_univ _) (hs n).1 (ht.mono (hs n).2.2) hp
  exact hd 0 1 Nat.zero_lt_one ⟨hps 0, hps 1⟩

omit [T1Space X] [Nontrivial X] [BiconnectedSpace X] in
/-- Compact sets meeting all the countable closed separators supported in
a set with a packing must meet their common intersection. -/
theorem HasPacking.compact_iff {D K : Set X} (h : HasPacking D) (hk : IsCompact K) :
    (∀ R ⊆ D, ClosedSeparator R → R.Countable → (R ∩ K).Nonempty) ↔
      ∃ p ∈ K, ∀ R ⊆ D, ClosedSeparator R → R.Countable → p ∈ R := by
  refine ⟨?_, fun ⟨p, hp, h⟩ R hr hs hc ↦ ⟨p, h R hr hs hc, hp⟩⟩
  intro hhit
  obtain ⟨F, _, hf, T, _, ht, htd, _, S, hs, _, hloc⟩ := h
  by_contra hn
  have hmiss (x : X) (hx : x ∈ K) : x ∉ F :=
    fun hxf ↦ hn ⟨x, hx, fun R hr hs hc ↦ hf R hr hs hc hxf⟩
  choose! U hu hfin using hloc
  obtain ⟨t, htk, hcov⟩ := hk.elim_nhds_subcover U (fun x hx ↦ hu x (hmiss x hx))
  obtain ⟨n, hn⟩ := (t.finite_toSet.biUnion
    (fun x hx ↦ hfin x (hmiss x (htk x hx)))).exists_notMem
  obtain ⟨x, hx, hxk⟩ := hhit (S n) ((hs n).2.2.trans htd) (hs n).1 (ht.mono (hs n).2.2)
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov hxk)
  exact hn (mem_biUnion hy ⟨x, hx, hxy⟩)

omit [T1Space X] in
/-- A compact set meets every countable closed separator in a candidate
if and only if one of its points does. -/
theorem compact_transversal_iff [PolishSpace X] (hnd : ¬HasDispersionPoint X)
    {K : Set X} (hk : IsCompact K) :
    (∀ R : Set X, ClosedSeparator R → R.Countable → (R ∩ K).Nonempty) ↔
      ∃ p ∈ K, ∀ R : Set X, ClosedSeparator R → R.Countable → p ∈ R := by
  simpa only [subset_univ, forall_true_left] using (hasPacking_univ hnd).compact_iff hk

omit [T1Space X] in
/-- Even in the presence of a dispersion point, a compact set meeting every
countable closed separator contains a point that meets them all. -/
theorem compact_transversal [PolishSpace X] {K : Set X} (hk : IsCompact K)
    (hhit : ∀ R : Set X, ClosedSeparator R → R.Countable → (R ∩ K).Nonempty) :
    ∃ p ∈ K, ∀ R : Set X, ClosedSeparator R → R.Countable → p ∈ R := by
  by_cases hnd : HasDispersionPoint X
  swap
  · exact (compact_transversal_iff hnd hk).mp hhit
  obtain ⟨p, hp⟩ := hnd
  have hpK : p ∈ K := by
    by_contra h
    have hc : IsPreconnected ({p}ᶜ : Set X) := by
      apply isPreconnected_of_forall_closedSeparator_inter_nonempty
      intro R hR
      by_contra hmiss
      have hs : R ⊆ {p} := fun z hz ↦ by_contra fun hn ↦ hmiss ⟨z, hn, hz⟩
      obtain ⟨x, hx, hxk⟩ := hhit R hR ((countable_singleton p).mono hs)
      exact h (mem_singleton_iff.mp (hs hx) ▸ hxk)
    have hs := hp _ Subset.rfl hc
    have : Infinite X := infinite_of_t1_nontrivial_preconnected
    exact (infinite_univ.sdiff (finite_singleton p))
      (by simpa only [compl_eq_univ_sdiff] using hs.finite)
  refine ⟨p, hpK, ?_⟩
  rintro R ⟨hR, U, V, hu, hv, hd, hnu, hnv, he⟩ hr
  by_contra hm
  have aux {A B : Set X} (ha : IsOpen A) (hb : IsOpen B) (hne : A.Nonempty)
      (hdis : Disjoint A B) (hab : A ∪ B = Rᶜ) (hpb : p ∈ B) : False := by
    have hm : p ∉ closure A := disjoint_right.mp (hdis.closure_left hb) hpb
    have h : Piece R ∅ A := by
      refine ⟨ha, hne, disjoint_empty _, side_boundary hb hdis hab, ?_⟩
      exact fun s hs ↦ hp s (fun z hz heq ↦ hm (mem_singleton_iff.mp heq ▸ (hs hz).1))
    obtain ⟨S, hs, _, hloc⟩ := h.boundaries hR hr
    have hf : LocallyFinite S := fun x ↦ hloc x (notMem_empty _)
    obtain ⟨n, hn⟩ := (hf.finite_nonempty_inter_compact hk).exists_notMem
    exact hn (hhit _ (hs n).1 (hr.mono (hs n).2))
  have hmem : p ∈ U ∪ V := he.symm ▸ (show p ∈ Rᶜ from hm)
  exact hmem.elim (aux hv hu hnv hd.symm (by rw [union_comm, he])) (aux hu hv hnu hd he)

omit [T1Space X] [Nontrivial X] [BiconnectedSpace X] in
private theorem separator_restrict {R : Set X} (h : ClosedSeparator R) (hf : F ⊆ R) :
    ClosedSeparator ((Subtype.val : (Fᶜ : Set X) → X) ⁻¹' R) := by
  obtain ⟨hc, U, V, hu, hv, hd, ⟨x, hx⟩, ⟨y, hy⟩, he⟩ := h
  have hsub : U ∪ V ⊆ Fᶜ := he.subset.trans (compl_subset_compl.mpr hf)
  refine ⟨hc.preimage continuous_subtypeVal, Subtype.val ⁻¹' U, Subtype.val ⁻¹' V,
    hu.preimage continuous_subtypeVal, hv.preimage continuous_subtypeVal, hd.preimage _,
    ⟨⟨x, hsub (.inl hx)⟩, hx⟩, ⟨⟨y, hsub (.inr hy)⟩, hy⟩, ?_⟩
  rw [← preimage_union, he, preimage_compl]

omit [T1Space X] in
/-- Deleting at most one point gives another candidate with a locally finite
sequence of disjoint infinite closed separators in a single closed countable set.
Any point deleted must belong to every original countable closed separator. -/
theorem exists_puncture_with_disjoint_separators [PolishSpace X] (hnd : ¬HasDispersionPoint X) :
    ∃ F : Set X, F.Subsingleton ∧ Conj5Restoration.Good Fᶜ ∧
      (∀ R : Set X, ClosedSeparator R → R.Countable → F ⊆ R) ∧
      Spread (univ : Set (Fᶜ : Set X)) ∅ := by
  obtain ⟨F, hf, hhit, T, hc, ht, _, _, S, hs, hd, hloc⟩ := hasPacking_univ hnd
  have hg : Conj5Restoration.Good (univ : Set X) := by
    refine ⟨IsGδ.univ, isPreconnected_univ, ?_⟩
    rintro ⟨E, he, h⟩
    exact not_isTotallyDisconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
      hnd he (by simpa only [← compl_eq_univ_sdiff] using h)
  let f : (Fᶜ : Set X) → X := Subtype.val
  have hcont : Continuous f := continuous_subtypeVal
  have hi : Function.Injective f := Subtype.val_injective
  refine ⟨F, hf, by simpa only [compl_eq_univ_sdiff] using hg.diff_finite hf.finite,
    fun R hR hr ↦ hhit R (subset_univ _) hR hr,
    f ⁻¹' T, hc.preimage hcont, ht.preimage hi, subset_univ _, empty_subset _,
    fun n ↦ f ⁻¹' S n, fun n ↦ ?_, ?_, ?_⟩
  · obtain ⟨hsep, hinf, hsub⟩ := hs n
    refine ⟨separator_restrict hsep (hhit _ (subset_univ _) hsep (ht.mono hsub)),
      ?_, preimage_mono hsub⟩
    intro hfin
    apply hinf.sdiff hf.finite
    exact (hfin.image f).subset fun x hx ↦ ⟨⟨x, hx.2⟩, hx.1, rfl⟩
  · exact fun i j hij x hx ↦ (x.property (hd i j hij hx)).elim
  · intro x _
    obtain ⟨A, ha, hfin⟩ := hloc (f x) x.property
    refine ⟨f ⁻¹' A, (hcont.continuousAt ha), hfin.subset ?_⟩
    rintro n ⟨y, hy, hya⟩
    exact ⟨f y, hy, hya⟩

end TopologyByExample.Conj5OrderedCuts
