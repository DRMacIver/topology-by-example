/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import all TopologyByExample.OpenProblems.Resolved.TransfiniteGapBorst
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import all TopologyByExample.OpenProblems.Resolved.JoinDim
public import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
public import TopologyByExample.OpenProblems.Resolved.ClosedUnions
import TopologyByExample.OpenProblems.Resolved.SuspensionWeak
import TopologyByExample.OpenProblems.Resolved.EfdClass
import TopologyByExample.OpenProblems.Resolved.JoinSplit
import TopologyByExample.OpenProblems.Resolved.PolyhedronExtensor
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.OpenProblems.Resolved.PolyhedronFibre
import TopologyByExample.OpenProblems.Resolved.ProjectiveComplex
import TopologyByExample.OpenProblems.Resolved.CocycleObstruction
import TopologyByExample.OpenProblems.Resolved.Modification
import TopologyByExample.OpenProblems.Resolved.CocycleDescent

/-!
# The extension preorder does not reverse transfinite dimension

The circle lies below every path-connected compact polyhedron in the extension
preorder. We construct a compact metrizable space with transfinite dimension at
most ω modulo the circle and greater than ω modulo the projective plane.

The rank of the family of essential finite sets is at most the first
infinite ordinal precisely when each partial map belongs only to essential
sets of bounded size. The bound may depend on the map. A compactification of
countably many finite-dimensional spaces over a fixed cube reduces the upper and
lower bounds to simultaneous solutions of finite lists of circle extension
problems preserving a single projective-plane obstruction.

Solve these problems by taking their joint graph, with a free circle coordinate
outside each open domain. An extension to the graph of the mod-two cocycle of
the projective plane would have a locally constant winding on each free set.
Subtract integral winding cochains with these weights and correct the resulting
defect on the cube. The resulting cocycle splits on every fibre, hence on the
graph. This contradicts the nontrivial class on the projective plane, since
every integral cocycle there splits. Relative Alexander–Spanier cochains and
the prism identity propagate the obstruction to arbitrarily long finite sets.

The path-connectedness and integral cocycle calculations adapt arguments from
PolyhedronFibre and ProjectiveComplex, written by Claude Opus 5.6 (Anthropic's
AI model) under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace
open scoped Ordinal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4605

open QagtPartQ1

private theorem rank_iff {I : Type} (M : Set (Set I)) :
    BorstOrdLe M ω ↔ ∀ a : I, ∃ n : ℕ, ∀ s ∈ M, s.Finite → a ∈ s → s.ncard ≤ n := by
  classical
  constructor
  · rintro ⟨r, h₀, hp, hd⟩ a
    by_cases he : Gap.Extends M {a}
    · have hr : r {a} < ω := by
        simpa using (hd ∅ a finite_empty (notMem_empty _)
          (by simpa [Gap.Extends] using he)).trans_le h₀
      obtain ⟨n, hn⟩ := Ordinal.lt_omega0.1 hr
      refine ⟨n + 1, fun s hM hs ha ↦ ?_⟩
      have hm : {a} ∪ (s \ {a}) ∈ M := by rwa [union_sdiff_self, union_eq_self_of_subset_left
        (singleton_subset_iff.2 ha)]
      have hl := Gap.rank_card hp hd (finite_singleton a) hs.sdiff disjoint_sdiff_self_right hm
      have ht : (s \ {a}).ncard ≤ n := by exact_mod_cast hl.trans hn.le
      rwa [← ncard_sdiff_singleton_add_one ha hs, Nat.add_le_add_iff_right]
    · refine ⟨1, fun s hM hs ha ↦ ?_⟩
      have hs' : s ⊆ {a} := by
        intro x hx
        by_contra h'
        exact he ⟨s \ {a}, hs.sdiff, ⟨x, hx, h'⟩, disjoint_sdiff_self_right, by
          rwa [union_sdiff_self, union_eq_self_of_subset_left (singleton_subset_iff.2 ha)]⟩
      simpa using ncard_le_ncard hs' (finite_singleton a)
  · intro h
    let sizes (s : Set I) : Set ℕ := {m | ∃ t ∈ M, t.Finite ∧ s ⊆ t ∧ t.ncard = m}
    have hb : ∀ s : Set I, s.Nonempty → BddAbove (sizes s) := by
      rintro s ⟨a, ha⟩
      obtain ⟨n, hn⟩ := h a
      refine ⟨n, ?_⟩
      rintro _ ⟨t, hm, ht, hst, rfl⟩
      exact hn t hm ht (hst ha)
    have grow : ∀ s : Set I, s.Finite → s.Nonempty → Gap.Extends M s →
        s.ncard < sSup (sizes s) := by
      rintro s hs hn ⟨t, ht, htn, hd, hm⟩
      refine lt_of_lt_of_le ?_ (le_csSup (hb s hn)
        (show (s ∪ t).ncard ∈ sizes s from ⟨_, hm, hs.union ht, subset_union_left, rfl⟩))
      rw [ncard_union_eq hd hs ht]
      exact Nat.lt_add_of_pos_right ((ncard_pos ht).2 htn)
    let r (s : Set I) : Ordinal.{0} := if s = ∅ then ω else ↑(sSup (sizes s) - s.ncard)
    refine ⟨r, by simp [r], fun s hs he ↦ ?_, fun s a hs ha he ↦ ?_⟩
    · rcases s.eq_empty_or_nonempty with rfl | hn
      · simp [r]
      simp only [r, ite_eq_right hn.ne_empty]
      exact_mod_cast Nat.sub_pos_of_lt (grow s hs hn he)
    · simp only [r, ite_eq_right (insert_nonempty a s).ne_empty]
      rcases s.eq_empty_or_nonempty with rfl | hn
      · rw [ite_eq_left rfl]
        apply Ordinal.natCast_lt_omega0
      rw [ite_eq_right hn.ne_empty]
      have hl : sSup (sizes (insert a s)) ≤ sSup (sizes s) := by
        obtain ⟨t, ht, _, _, hm⟩ := he
        have ht' : (sizes (insert a s)).Nonempty :=
          ⟨_, _, hm, (hs.insert a).union ht, subset_union_left, rfl⟩
        refine csSup_le ht' ?_
        rintro _ ⟨u, hu, huf, hsub, rfl⟩
        exact le_csSup (hb s hn) ⟨u, hu, huf, (subset_insert _ _).trans hsub, rfl⟩
      have hpos := grow _ (hs.insert a) (insert_nonempty a s) he
      rw [ncard_insert_of_notMem ha hs] at hpos ⊢
      exact_mod_cast (show sSup (sizes (insert a s)) - (s.ncard + 1) <
        sSup (sizes s) - s.ncard by omega)

variable {X L : Type} [TopologicalSpace X] [tL : TopologicalSpace L]

/-- A criterion for transfinite dimension at most ω in terms of each partial map. -/
public theorem omega_iff : TrLDimLe ω L X ↔
    ∀ a : PartialContMap X L, ∃ n : ℕ, ∀ s : Set (PartialContMap X L),
      s.Finite → a ∈ s → n < s.ncard →
      ∃ (k : ℕ) (e : Fin k ≃ s), IsInessentialPCSeq (fun _ ↦ L) (fun _ ↦ tL)
        (fun j ↦ (e j).val.val.fst) (fun j ↦ (e j).val.val.snd) := by
  rw [TrLDimLe, rank_iff]
  constructor
  · intro h a
    obtain ⟨n, hn⟩ := h a
    refine ⟨n, fun s hs ha hl ↦ ?_⟩
    by_contra he
    exact hl.not_ge (hn s ⟨hs, ⟨a, ha⟩, fun k e hke ↦ he ⟨k, e, hke⟩⟩ hs ha)
  · intro h a
    obtain ⟨n, hn⟩ := h a
    refine ⟨n, fun s hs hsf ha ↦ le_of_not_gt fun hl ↦ ?_⟩
    obtain ⟨k, e, he⟩ := hn s hsf ha hl
    exact hs.2.2 k e he

open ClosedUnions NbhdExtensor OrdinaryPolyhedra

private noncomputable def val [Nonempty L] (a : PartialContMap X L) (x : X) : L :=
  open Classical in if hx : x ∈ a.val.1 then a.val.2 ⟨x, hx⟩ else Classical.arbitrary L

private theorem val_eq [Nonempty L] (a : PartialContMap X L) {x : X} (hx : x ∈ a.val.1) :
    val a x = a.val.2 ⟨x, hx⟩ := by simp [val, hx]

private theorem val_cont [Nonempty L] (a : PartialContMap X L) :
    ContinuousOn (val a) a.val.1 := by
  rw [continuousOn_iff_continuous_domRestrict]
  exact a.property.2.congr fun x ↦ (val_eq a x.property).symm

private def Works [Nonempty L] (a : PartialContMap X L) (U : Set X) (u : X → L) : Prop :=
  IsOpen U ∧ a.val.1 ⊆ U ∧ ContinuousOn u U ∧ EqOn u (val a) a.val.1

private theorem cover [CompactSpace X] [MetrizableSpace X] [Nonempty L] (hL : NbhdExt L)
    (s : Set (PartialContMap X L)) (hs : s.Finite)
    {D : Set X} (hD : IsClosed D) {d : ℕ} (hd : Cut d D) (hsd : d ≤ s.ncard) :
    ∃ (U : s → Set X) (u : s → X → L), (∀ i, Works i.val (U i) (u i)) ∧ D ⊆ ⋃ i, U i := by
  classical
  suffices ∃ (U : PartialContMap X L → Set X) (u : PartialContMap X L → X → L),
      (∀ i, Works i (U i) (u i)) ∧ D ⊆ ⋃ i ∈ s, U i by
    obtain ⟨U, u, hw, hc⟩ := this
    refine ⟨fun i ↦ U i.val, fun i ↦ u i.val, fun i ↦ hw _, fun x hx ↦ ?_⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hc hx)
    exact mem_iUnion.2 ⟨⟨i, hi⟩, hxi⟩
  induction d generalizing D s with
  | zero =>
    choose U u hu hsu hc he using fun i : PartialContMap X L ↦
      hL X i.val.1 (val i) i.property.1 (val_cont i)
    exact ⟨U, u, fun i ↦ ⟨hu i, hsu i, hc i, he i⟩, (hd : D = ∅).subset.trans (empty_subset _)⟩
  | succ d ih =>
    obtain ⟨a, ha⟩ := (ncard_pos hs).1 (Nat.zero_lt_of_lt hsd)
    obtain ⟨W, b, ho, hsW, hb, he⟩ := hL X a.val.1 (val a) a.property.1 (val_cont a)
    obtain ⟨P, Q, hP, hQ, hc, hp, hq, hcut⟩ :=
      GeneralPosition.exists_partition (ι := Unit) (Z := fun _ ↦ D) (n := fun _ ↦ d)
        (fun _ ↦ hD) (fun _ ↦ hd) a.property.1 ho.isClosed_compl
        (disjoint_left.2 fun _ h h' ↦ h' (hsW h))
    obtain ⟨U, u, hw, hcov⟩ := ih (s \ {a}) hs.sdiff (hD.inter (hP.inter hQ))
      (hcut ()) (by rw [ncard_sdiff_singleton_of_mem ha]; omega)
    let V := Qᶜ ∪ Pᶜ
    let v := fun x ↦ if x ∈ Q then Classical.arbitrary L else b x
    have hpq : ∀ x : X, x ∈ P ∨ x ∈ Q := fun x ↦ hc.symm.subset (mem_univ x)
    have hv : Works a V v := by
      refine ⟨hQ.isOpen_compl.union hP.isOpen_compl, fun x hx ↦
        Or.inl (disjoint_right.1 hq hx), ?_,
        fun x hx ↦ (ite_eq_right (disjoint_right.1 hq hx)).trans (he hx)⟩
      apply ContinuousOn.union_of_isOpen _ _ hQ.isOpen_compl hP.isOpen_compl
      · exact (hb.mono fun x hx ↦ not_not.1
          (disjoint_left.1 hp ((hpq x).resolve_right hx))).congr fun _ hx ↦ ite_eq_right hx
      · exact (continuousOn_const (c := Classical.arbitrary L)).congr fun x hx ↦
          ite_eq_left ((hpq x).resolve_left hx)
    refine ⟨Function.update U a V, Function.update u a v, fun i ↦ ?_, fun x hx ↦ ?_⟩
    · by_cases h : i = a
      · simpa [h] using hv
      · simpa [h] using hw i
    · by_cases h : x ∈ V
      · exact mem_iUnion₂.2 ⟨a, ha, by simpa using h⟩
      have hx' : x ∈ P ∩ Q :=
        ⟨by_contra fun h' ↦ h (Or.inr h'), by_contra fun h' ↦ h (Or.inl h')⟩
      obtain ⟨i, hi, hx''⟩ := mem_iUnion₂.1 (hcov ⟨hx, hx'⟩)
      exact mem_iUnion₂.2 ⟨i, hi.1, by simpa [show i ≠ a from hi.2] using hx''⟩

private theorem push [Nonempty L] (a : PartialContMap X L) {U : Set X} {u : X → L}
    (h : Works a U u) {V : Set X} (hv : IsClopen V)
    {v : X → L} (hc : ContinuousOn v V) (he : EqOn v (val a) (a.val.1 ∩ V)) :
    ∃ w, Works a (V ∪ U) w := by
  classical
  let w := fun x ↦ if x ∈ V then v x else u x
  refine ⟨w, hv.2.union h.1, h.2.1.trans subset_union_right, ?_, fun x hx ↦ ?_⟩
  · have heq : V ∪ U = V ∪ (U \ V) := by grind
    rw [heq]
    exact (hc.congr (fun x hx ↦ ite_eq_left hx)).union_of_isOpen
      ((h.2.2.1.mono sdiff_subset).congr (fun x hx ↦ ite_eq_right hx.2))
      hv.2 (h.1.sdiff hv.1)
  · by_cases hh : x ∈ V
    · exact (ite_eq_left hh).trans (he ⟨hx, hh⟩)
    · exact (ite_eq_right hh).trans (h.2.2.2 hx)

private theorem push_all [Nonempty L] [CompactSpace X] (a : PartialContMap X L)
    {D U : Set X} {u : X → L} (h : Works a U u)
    {C : Set X} (hc : IsClosed C) (hd : Disjoint C D)
    (ho : ∀ x ∉ D, ∃ V : Set X, IsClopen V ∧ x ∈ V ∧
      ∃ v : X → L, ContinuousOn v V ∧ EqOn v (val a) (a.val.1 ∩ V)) :
    ∃ V v, Works a V v ∧ U ∪ C ⊆ V := by
  choose W hw hw' w hcw he using fun x : C ↦ ho x (disjoint_left.1 hd x.property)
  obtain ⟨s, hs⟩ := hc.isCompact.elim_finite_subcover W (fun x ↦ (hw x).2)
    fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hw' _⟩
  suffices ∃ V v, Works a V v ∧ U ∪ (⋃ i ∈ s, W i) ⊆ V by
    obtain ⟨V, v, hV, hss⟩ := this
    exact ⟨V, v, hV, (union_subset_union Subset.rfl hs).trans hss⟩
  clear hs
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨U, u, h, by simp⟩
  | @insert i t _ ih =>
    obtain ⟨V, v, hV, hss⟩ := ih
    obtain ⟨b, hb⟩ := push a hV (hw i) (hcw i) (he i)
    refine ⟨_, b, hb, ?_⟩
    simp only [Finset.set_biUnion_insert]
    grind

/-- If each partial map extends on clopen neighbourhoods away from
a finite-dimensional compact set depending on the map, the rank is at most ω. -/
public theorem omega_of_local [CompactSpace X] [MetrizableSpace X] [Nonempty L] (hL : NbhdExt L)
    (h : ∀ a : PartialContMap X L, ∃ (D : Set X) (d : ℕ), IsClosed D ∧ Cut d D ∧
      ∀ x ∉ D, ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ ∃ v : X → L, ContinuousOn v V ∧
        ∀ (y : X) (hy : y ∈ a.val.1), y ∈ V → v y = a.val.2 ⟨y, hy⟩) :
    TrLDimLe ω L X := by
  classical
  refine omega_iff.2 fun a ↦ ?_
  obtain ⟨D, d, hD, hd, hloc⟩ := h a
  refine ⟨d, fun s hs ha hn ↦ ?_⟩
  obtain ⟨U, u, hu, hc⟩ := cover hL s hs hD hd hn.le
  let i : s := ⟨a, ha⟩
  obtain ⟨V, v, hv, hsub⟩ := push_all a (hu i) (isOpen_iUnion (fun j ↦ (hu j).1)).isClosed_compl
    (disjoint_left.2 fun _ hx hy ↦ hx (hc hy)) (by
      intro x hx
      obtain ⟨W, hw, he, w, hW, heq⟩ := hloc x hx
      exact ⟨W, hw, he, w, hW, fun y hy ↦ (heq y hy.1 hy.2).trans (val_eq a hy.1).symm⟩)
  let A := Function.update U i V
  let b := Function.update u i v
  have hb : ∀ j : s, Works j.val (A j) (b j) := by
    intro j
    by_cases hji : j = i
    · subst j
      simpa [A, b] using (show Works i.val V v from hv)
    · simpa [A, b, hji] using hu j
  let := hs.fintype
  let e := (Fintype.equivFin s).symm
  refine ⟨_, e, (JoinDim.isInessential_iff fun j ↦ (e j).val).2 ⟨A ∘ e, fun j ↦ ?_,
    eq_univ_of_forall fun x ↦ ?_⟩⟩
  · exact ⟨(hb _).1, (hb _).2.1, _, (hb _).2.2.1.domRestrict,
      fun x hx _ ↦ ((hb _).2.2.2 hx).trans (val_eq _ hx)⟩
  · suffices ∃ j, x ∈ A j by
      obtain ⟨j, hj⟩ := this
      exact mem_iUnion.2 ⟨e.symm j, by simpa using hj⟩
    by_cases hx : x ∈ ⋃ j, U j
    · obtain ⟨j, hj⟩ := mem_iUnion.1 hx
      by_cases hji : j = i
      · subst j
        exact ⟨i, by simpa [A] using hsub (Or.inl hj)⟩
      exact ⟨j, by simpa [A, hji] using hj⟩
    exact ⟨i, by simpa [A] using hsub (Or.inr hx)⟩

variable {B : Type} [TopologicalSpace B] {Y : ℕ → Type} [∀ n, TopologicalSpace (Y n)]

private structure Bundle (X B : Type) [TopologicalSpace X] [TopologicalSpace B]
    (Y : ℕ → Type) [∀ n, TopologicalSpace (Y n)] (q : ∀ n, C(Y n, B)) where
  π : C(X, B)
  j : C(B, X)
  i : ∀ n, C(Y n, X)
  pj : ∀ b, π (j b) = b
  pi : ∀ n y, π (i n y) = q n y
  inj : ∀ n, Function.Injective (i n)
  op : ∀ n, IsOpen (range (i n))
  cover : ∀ x, x ∈ range j ∨ ∃ n, x ∈ range (i n)
  sep : ∀ n, Disjoint (range j) (range (i n))
  apart : ∀ n m, n ≠ m → Disjoint (range (i n)) (range (i m))

variable [CompactSpace B] [MetrizableSpace B]
  [∀ n, CompactSpace (Y n)] [∀ n, MetrizableSpace (Y n)]

private theorem build (q : ∀ n, C(Y n, B)) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), CompactSpace Z ∧ MetrizableSpace Z ∧
      Nonempty (Bundle Z B Y q) := by
  let T := Σ n, Y n
  have := EfdClass.metrizableSpace_onePoint (Y := Y)
  let f : T → B := fun t ↦ q t.1 t.2
  have hf : Continuous f := continuous_sigma_iff.2 fun n ↦ (q n).continuous
  let e := fun z : B × T ↦ (z.1, (z.2 : OnePoint T))
  have he : IsOpenEmbedding e := IsOpenEmbedding.id.prodMap OnePoint.isOpenEmbedding_coe
  let S : Set (B × OnePoint T) := (e '' {z | z.1 ≠ f z.2})ᶜ
  have hS : IsClosed S := (he.isOpenMap _
    (isOpen_ne_fun continuous_fst (hf.comp continuous_snd))).isClosed_compl
  have h₀ : ∀ b : B, (b, OnePoint.infty) ∈ S := by
    rintro _ ⟨z, -, hz⟩
    exact OnePoint.coe_ne_infty _ (congrArg Prod.snd hz)
  have h₁ : ∀ y : T, (f y, (y : OnePoint T)) ∈ S := by
    rintro y ⟨z, hz, heq⟩
    have hz' : z = (f y, y) := he.injective heq
    subst z
    exact hz rfl
  let j : C(B, S) := ⟨fun b ↦ ⟨_, h₀ b⟩, (continuous_id.prodMk continuous_const).subtype_mk _⟩
  let i : ∀ n, C(Y n, S) := fun n ↦ ⟨fun y ↦ ⟨_, h₁ ⟨n, y⟩⟩,
    (((q n).continuous).prodMk (OnePoint.continuous_coe.comp continuous_sigmaMk)).subtype_mk _⟩
  have hi : ∀ n (x : S), x ∈ range (i n) ↔
      x.val.2 ∈ range (fun y : Y n ↦ ((⟨n, y⟩ : T) : OnePoint T)) := by
    intro n x
    constructor
    · rintro ⟨y, rfl⟩
      exact ⟨y, rfl⟩
    · rintro ⟨y, hy⟩
      refine ⟨y, Subtype.ext (Prod.ext ?_ hy)⟩
      exact Eq.symm (by_contra fun h ↦ x.property ⟨(x.val.1, ⟨n, y⟩), h, Prod.ext rfl hy⟩)
  refine ⟨S, inferInstance, isCompact_iff_compactSpace.1 hS.isCompact, inferInstance,
    ⟨⟨⟨fun x ↦ x.val.1, continuous_subtypeVal.fst⟩, j, i, fun _ ↦ rfl, fun _ _ ↦ rfl,
      fun n x y h ↦ ?_, fun n ↦ ?_, ?_, ?_, ?_⟩⟩⟩
  · exact sigma_mk_injective (OnePoint.coe_injective (congrArg (fun z : S ↦ z.val.2) h))
  · rw [show range (i n) = (fun x : S ↦ x.val.2) ⁻¹'
        range (fun y : Y n ↦ ((⟨n, y⟩ : T) : OnePoint T)) from Set.ext (hi n)]
    exact (OnePoint.isOpenEmbedding_coe.comp IsOpenEmbedding.sigmaMk).isOpen_range.preimage
      continuous_subtypeVal.snd
  · rintro ⟨⟨b, z⟩, hz⟩
    induction z using OnePoint.rec with
    | infty => exact Or.inl ⟨b, rfl⟩
    | coe t => exact Or.inr ⟨t.1, (hi t.1 _).2 ⟨t.2, rfl⟩⟩
  · intro n
    rw [disjoint_left]
    rintro _ ⟨b, rfl⟩ ⟨y, hy⟩
    exact OnePoint.coe_ne_infty _ (congrArg (fun z : S ↦ z.val.2) hy)
  · intro n m hnm
    rw [disjoint_left]
    rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
    have heq : (⟨m, y⟩ : T) = ⟨n, x⟩ := OnePoint.coe_injective
      (congrArg (fun z : S ↦ z.val.2) hy)
    exact hnm (congrArg Sigma.fst heq.symm)

variable [CompactSpace X] [MetrizableSpace X] {q : ∀ n, C(Y n, B)}

omit [MetrizableSpace B] [∀ (n : ℕ), MetrizableSpace (Y n)] in
private theorem tail (b : Bundle X B Y q)
    (hB : ∃ d, TopologyByExample.CoveringDimLe B d)
    (hY : ∀ n, ∃ d, TopologyByExample.CoveringDimLe (Y n) d)
    (a : PartialContMap X L) {N : ℕ}
    (h : ∀ n ≥ N, ∃ g : Y n → L, Continuous g ∧
      ∀ (y : Y n) (hy : b.i n y ∈ a.val.1), g y = a.val.2 ⟨_, hy⟩)
    [Nonempty L] :
    ∃ (D : Set X) (d : ℕ), IsClosed D ∧ Cut d D ∧
      ∀ x ∉ D, ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ ∃ v : X → L, ContinuousOn v V ∧
        ∀ (y : X) (hy : y ∈ a.val.1), y ∈ V → v y = a.val.2 ⟨y, hy⟩ := by
  have pre : ∀ m : ℕ, ∃ (D : Set X) (d : ℕ), IsClosed D ∧ Cut (d + 1) D ∧
      range b.j ⊆ D ∧ ∀ n < m, range (b.i n) ⊆ D := by
    intro m
    induction m with
    | zero =>
      obtain ⟨d, hd⟩ := hB
      have hc := (isCompact_range b.j.continuous).isClosed
      have hi : Function.Injective b.j := Function.LeftInverse.injective (g := b.π) b.pj
      exact ⟨range b.j, d, hc, (GeneralPosition.cut_iff_covering hc).2
        (TopologyByExample.Homeomorph.coveringDimLe_of_homeomorph
          (b.j.continuous.isClosedEmbedding hi).isEmbedding.toHomeomorph hd),
        Subset.rfl, fun n hn ↦ (Nat.not_lt_zero _ hn).elim⟩
    | succ m ih =>
      obtain ⟨D, d, hc, hd, hj, hi⟩ := ih
      obtain ⟨l, hl⟩ := hY m
      have hR := (isCompact_range (b.i m).continuous).isClosed
      have he := ((b.i m).continuous.isClosedEmbedding (b.inj m)).isEmbedding
      have hr := (GeneralPosition.cut_iff_covering hR).2
        (TopologyByExample.Homeomorph.coveringDimLe_of_homeomorph he.toHomeomorph hl)
      refine ⟨_, max d l, hc.union hR, GeneralPosition.cut_union hc hR
        (GeneralPosition.cut_le (by omega) hd) (GeneralPosition.cut_le (by omega) hr),
        hj.trans subset_union_left, fun n hn ↦ ?_⟩
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hn) with hl | rfl
      · exact (hi n hl).trans subset_union_left
      exact subset_union_right
  obtain ⟨D, d, hc, hd, hj, hi⟩ := pre N
  refine ⟨D, d + 1, hc, hd, fun x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := (b.cover x).resolve_left fun h ↦ hx (hj h)
  obtain ⟨g, hg, hge⟩ := h n (le_of_not_gt fun h ↦ hx (hi n h hn))
  let v := Function.extend (b.i n) g (fun _ ↦ Classical.arbitrary L)
  refine ⟨range (b.i n), ⟨(isCompact_range (b.i n).continuous).isClosed, b.op n⟩, hn,
    v, ?_, ?_⟩
  · rw [← image_univ, ((b.i n).continuous.isClosedEmbedding (b.inj n)).isEmbedding.isInducing
      |>.continuousOn_image_iff, continuousOn_univ]
    exact hg.congr fun y ↦ ((b.inj n).extend_apply g (fun _ ↦ Classical.arbitrary L) y).symm
  · rintro _ hy ⟨y, rfl⟩
    exact ((b.inj n).extend_apply _ _ _).trans (hge y hy)

omit [CompactSpace B] [MetrizableSpace B] [∀ (n : ℕ), CompactSpace (Y n)]
    [∀ (n : ℕ), MetrizableSpace (Y n)] [MetrizableSpace X] in
private theorem eventually_in (b : Bundle X B Y q) {F O : Set X} (hf : IsClosed F)
    (ho : IsOpen O) (hs : F ∩ range b.j ⊆ O) :
    ∃ k : ℕ, ∀ n ≥ k, ∀ y, b.i n y ∈ F → b.i n y ∈ O := by
  obtain ⟨t, ht⟩ := (hf.sdiff ho).isCompact.elim_finite_subcover
    (fun n ↦ range (b.i n)) b.op (fun x hx ↦ mem_iUnion.2
      ((b.cover x).resolve_left fun h ↦ hx.2 (hs ⟨hx.1, h⟩)))
  refine ⟨t.sup id + 1, fun n hn y hy ↦ ?_⟩
  by_contra h
  obtain ⟨m, hm, he⟩ := mem_iUnion₂.1 (ht ⟨hy, h⟩)
  have hl : m ≤ t.sup id := Finset.le_sup (f := id) hm
  exact disjoint_left.1 (b.apart n m (by omega)) (mem_range_self y) he

omit [MetrizableSpace B] in
private theorem up [Nonempty L] [CompactSpace L] [MetrizableSpace L]
    (hL : NbhdExt L) (b : Bundle X B Y q)
    (hB : ∃ d, TopologyByExample.CoveringDimLe B d)
    (hY : ∀ n, ∃ d, TopologyByExample.CoveringDimLe (Y n) d)
    (h : ∀ (F : Set B) (f : B → L), IsClosed F → ContinuousOn f F →
      ∃ k, ∀ n ≥ k, ∃ g : Y n → L, Continuous g ∧ EqOn g (f ∘ q n) (q n ⁻¹' F)) :
    TrLDimLe ω L X := by
  let _ : MetricSpace L := metrizableSpaceMetric L
  obtain ⟨δ, hδ, hc⟩ := exists_extension_of_close hL
  refine omega_of_local hL fun a ↦ ?_
  obtain ⟨U, g, hU, hFU, hg, he⟩ := hL _ _ _ a.property.1 (val_cont a)
  obtain ⟨V, hV, hFV, hVU⟩ := normal_exists_closure_subset a.property.1 hU hFU
  obtain ⟨k, hk⟩ := h (b.j ⁻¹' closure V) (g ∘ b.j) (isClosed_closure.preimage b.j.continuous)
    (hg.comp b.j.continuous.continuousOn fun _ hx ↦ hVU hx)
  let P := b.j ∘ b.π
  have hp : Continuous P := b.j.continuous.comp b.π.continuous
  let W := U ∩ P ⁻¹' V
  have hw : IsOpen W := hU.inter (hV.preimage hp)
  have hdist : ContinuousOn (fun x ↦ dist (g x) (g (P x))) W :=
    continuous_dist.comp_continuousOn ((hg.mono inter_subset_left).prodMk
      (hg.comp hp.continuousOn (fun _ hx ↦ hVU (subset_closure hx.2))))
  obtain ⟨m, hm⟩ := eventually_in b a.property.1 (hdist.isOpen_inter_preimage hw
    (isOpen_Iio (a := δ))) (by
      rintro _ ⟨hx, y, rfl⟩
      have hP : P (b.j y) = b.j y := congrArg b.j (b.pj y)
      exact ⟨⟨hFU hx, show P (b.j y) ∈ V by rw [hP]; exact hFV hx⟩, by
        change dist (g (b.j y)) (g (P (b.j y))) < δ
        rwa [hP, dist_self]⟩)
  refine tail b hB hY a (N := max k m) fun n hn ↦ ?_
  obtain ⟨u, hu, hue⟩ := hk n ((le_max_left _ _).trans hn)
  obtain ⟨v, hv, hvu⟩ := hc (Y n) (b.i n ⁻¹' a.val.1) (val a ∘ b.i n) u
    (a.property.1.preimage (b.i n).continuous)
    ((val_cont a).comp (b.i n).continuous.continuousOn fun _ hx ↦ hx) hu (by
      intro y hy
      obtain ⟨⟨-, hy'⟩, he'⟩ := hm n ((le_max_right _ _).trans hn) y hy
      have hp' : P (b.i n y) = b.j (q n y) := congrArg b.j (b.pi n y)
      have hy'' : b.j (q n y) ∈ closure V := subset_closure (hp' ▸
        (show P (b.i n y) ∈ V from hy'))
      rw [Function.comp_apply, ← he hy, hue (show y ∈ q n ⁻¹' (b.j ⁻¹' closure V) from hy''),
        Function.comp_apply, Function.comp_apply, ← hp']
      exact he')
  exact ⟨v, hv, fun y hy ↦ (hvu hy).trans (val_eq _ hy)⟩

variable {M : Type} [tM : TopologicalSpace M]

omit [CompactSpace B] [MetrizableSpace B] in
/-- A marked partial map still belongs to an essential family of size n+1
after composition with q. The other domains are required to be distinct. -/
public def Obstruction {Z : Type} [TopologicalSpace Z] (q : C(Z, B)) (F : Set B)
    (f : B → M) (n : ℕ) : Prop :=
  ∃ (D : Fin (n + 1) → Set Z) (u : Fin (n + 1) → Z → M),
    Function.Injective D ∧ D 0 = q ⁻¹' F ∧ u 0 = f ∘ q ∧
    (∀ i, IsClosed (D i) ∧ ContinuousOn (u i) (D i)) ∧
      ¬ IsInessentialPCSeq (fun _ ↦ M) (fun _ ↦ tM) D (fun i ↦ (D i).domRestrict (u i))

omit [CompactSpace B] [MetrizableSpace B] [∀ (n : ℕ), MetrizableSpace (Y n)]
    [CompactSpace X] in
private theorem low (b : Bundle X B Y q) [Nonempty M]
    {F : Set B} {f : B → M} (hF : IsClosed F) (hf : ContinuousOn f F)
    (h : ∀ n, Obstruction (q n) F f n) : ¬ TrLDimLe ω M X := by
  classical
  let a : PartialContMap X M := ⟨⟨b.π ⁻¹' F, (b.π ⁻¹' F).domRestrict (f ∘ b.π)⟩,
    hF.preimage b.π.continuous,
    (hf.comp b.π.continuous.continuousOn (s := b.π ⁻¹' F) (fun _ hx ↦ hx)).domRestrict⟩
  intro ht
  obtain ⟨n, hn⟩ := omega_iff.1 ht a
  obtain ⟨D, u, hD, hD0, hu0, hu, hbad⟩ := h n
  let v := b.i n
  have hv := v.continuous.isClosedEmbedding (b.inj n)
  have lift : ∀ j, ∃ p : PartialContMap X M, (j = 0 → p = a) ∧
      v ⁻¹' p.val.1 = D j ∧ ∀ (y : Y n) (hy : v y ∈ p.val.1), p.val.2 ⟨_, hy⟩ = u j y := by
    intro j
    by_cases h0 : j = 0
    · subst j
      refine ⟨a, fun _ ↦ rfl, ?_, fun y _ ↦ ?_⟩
      · ext y
        rw [hD0]
        change b.π (b.i n y) ∈ F ↔ q n y ∈ F
        rw [b.pi]
      · change f (b.π (b.i n y)) = _
        rw [b.pi, hu0]
        rfl
    let w := Function.extend v (u j) (fun _ ↦ Classical.arbitrary M)
    have hw : ∀ y, w (v y) = u j y := (b.inj n).extend_apply _ _
    have hc : ContinuousOn w (v '' D j) :=
      hv.isEmbedding.isInducing.continuousOn_image_iff.2
        ((hu j).2.congr fun y _ ↦ hw y)
    exact ⟨⟨⟨v '' D j, (v '' D j).domRestrict w⟩, hv.isClosedMap _ (hu j).1, hc.domRestrict⟩,
      fun h ↦ (h0 h).elim, preimage_image_eq _ hv.injective, fun y _ ↦ hw y⟩
  choose p hp hpre he using lift
  have hi : Function.Injective p := fun i j h ↦ hD (by rw [← hpre, ← hpre, h])
  obtain ⟨k, e, hgood⟩ := hn (range p) (finite_range p) ⟨0, hp _ rfl⟩ (by
    rw [ncard_range_of_injective hi, Nat.card_fin]
    omega)
  let c := Equiv.ofInjective p hi
  let l := c.trans e.symm
  have hval : ∀ j, (e (l j)).val = p j := fun j ↦ congrArg Subtype.val (e.apply_symm_apply (c j))
  obtain ⟨U, hU, hcov⟩ := (JoinDim.isInessential_iff fun j ↦ (e j).val).1 hgood
  have hU' : ∀ j, JoinDim.Ext (p j) (U (l j)) := by
    intro j
    rw [← hval j]
    exact hU _
  apply hbad
  refine ⟨fun j ↦ v ⁻¹' U (l j),
    fun j ↦ ⟨(hU' j).1.preimage v.continuous, ?_⟩, eq_univ_of_forall fun y ↦ ?_, fun j ↦ ?_⟩
  · rw [← hpre]
    exact preimage_mono (hU' j).2.1
  · obtain ⟨i, hi'⟩ := mem_iUnion.1 (hcov.symm.subset (mem_univ (v y)))
    exact mem_iUnion.2 ⟨l.symm i, by simpa using hi'⟩
  · obtain ⟨g, hg, hge⟩ := (hU' j).2.2
    refine ⟨fun y ↦ g ⟨v y.val, y.property⟩, hg.comp
      ((v.continuous.comp continuous_subtypeVal).subtype_mk _), fun y hy hy' ↦ ?_⟩
    have hy'' : v y ∈ (p j).val.1 := (hpre j).symm.subset hy
    exact (hge _ hy'' hy').trans (he j y hy'')

/-- A finite-test obstruction to the proposed rank inequality.

It suffices to find one partial map on a finite-dimensional compactum such
that every finite list of problems for the smaller target can be solved by
pullback, keeping the marked map in arbitrarily large essential families
for the larger target. Then the inequality fails at the first infinite ordinal. -/
public theorem counterexample_of_finite_tests
    (hL : IsCompactPolyhedron L) (hM : IsCompactPolyhedron M)
    (hB : ∃ d, TopologyByExample.CoveringDimLe B d)
    {F : Set B} {f : B → M} (hF : IsClosed F) (hf : ContinuousOn f F)
    (h : ∀ (n : ℕ) (D : Fin n → Set B) (u : Fin n → B → L),
      (∀ i, IsClosed (D i) ∧ ContinuousOn (u i) (D i)) →
      ∃ (Z : Type) (_ : TopologicalSpace Z) (q : C(Z, B)), CompactSpace Z ∧
        MetrizableSpace Z ∧ (∃ d, TopologyByExample.CoveringDimLe Z d) ∧
        (∀ i, ∃ g : Z → L, Continuous g ∧ EqOn g (u i ∘ q) (q ⁻¹' D i)) ∧
        Obstruction q F f n) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), CompactSpace Z ∧ MetrizableSpace Z ∧
      TrLDimLe ω L Z ∧ ¬ TrLDimLe ω M Z := by
  have hl := isANRCompact_of_isCompactPolyhedron hL
  have hm := isANRCompact_of_isCompactPolyhedron hM
  have := hm.1
  have := hl.1
  have := hl.2.1
  have := hl.2.2.1
  let _ : MetricSpace L := metrizableSpaceMetric L
  have he := nbhdExt_of_isANRCompact hl
  obtain ⟨δ, hδ, hc⟩ := exists_extension_of_close he
  obtain ⟨D, V, u, hD, _, hDV, hu, ht⟩ := exists_countable_family he B
  choose Z t q hZ hZm hd hsol hb using fun n ↦
    h n (fun i ↦ D i.val) (fun i ↦ u i.val)
      fun i ↦ ⟨hD _, (hu _).mono (hDV _)⟩
  obtain ⟨W, _, hW, hWm, ⟨b⟩⟩ := build q
  refine ⟨W, inferInstance, hW, hWm, up he b hB hd ?_, low b hF hf hb⟩
  intro A a hA ha
  obtain ⟨i, hi, hid⟩ := ht A a hA ha δ hδ
  refine ⟨i + 1, fun n hn ↦ ?_⟩
  obtain ⟨g, hg, hge⟩ := hsol n ⟨i, hn⟩
  exact hc (Z n) (q n ⁻¹' A) (a ∘ q n) g (hA.preimage (q n).continuous)
    (ha.comp (q n).continuous.continuousOn (fun _ hx ↦ hx)) hg fun y hy ↦ by
      rw [hge (show y ∈ q n ⁻¹' D i from hi hy)]
      exact hid _ hy

omit [CompactSpace X] [MetrizableSpace X] in
private theorem split [NormalSpace X] {A D : Set X} (ha : IsClosed A) (hd : IsClosed D)
    (had : Disjoint A D) :
    ∃ (U : Set X) (p : X → Bool), IsOpen U ∧ A ∪ D ⊆ U ∧ ContinuousOn p U ∧
      (∀ x ∈ A, p x = true) ∧ (∀ x ∈ D, p x = false) := by
  classical
  obtain ⟨V, W, hv, hw, hav, hdw, hvw⟩ := normal_separation ha hd had
  let p := fun x ↦ decide (x ∈ V)
  have h₀ : EqOn p (fun _ ↦ true) V := fun _ hx ↦ decide_eq_true hx
  have h₁ : EqOn p (fun _ ↦ false) W := fun _ hx ↦ decide_eq_false (disjoint_right.1 hvw hx)
  exact ⟨V ∪ W, p, hv.union hw, union_subset_union hav hdw,
    (continuousOn_const.congr h₀).union_of_isOpen (continuousOn_const.congr h₁) hv hw,
    fun _ hx ↦ h₀ (hav hx), fun _ hx ↦ h₁ (hdw hx)⟩

omit [CompactSpace X] [MetrizableSpace X] in
private theorem partition [NormalSpace X] {E : Set X}
    (hE : IsAbsExtensor E Bool) (hc : IsClosed E) :
    Cut 1 E := by
  classical
  intro A D ha hd had
  obtain ⟨U, p, _, hs, hp, h₀, h₁⟩ := split ha hd had
  obtain ⟨g, hg, he⟩ := hE (Subtype.val ⁻¹' (A ∪ D))
    ((ha.union hd).preimage continuous_subtypeVal) _
    ((hp.mono hs).comp continuous_subtypeVal.continuousOn
      (s := Subtype.val ⁻¹' (A ∪ D)) (fun _ hx ↦ hx)).domRestrict
  let P := Subtype.val '' (g ⁻¹' {true})
  let Q := Subtype.val '' (g ⁻¹' {false})
  refine ⟨P, Q, hc.isClosedEmbedding_subtypeVal.isClosedMap _
    (isClosed_singleton.preimage hg), hc.isClosedEmbedding_subtypeVal.isClosedMap _
    (isClosed_singleton.preimage hg), fun x hx ↦ ?_, disjoint_left.2 ?_, disjoint_left.2 ?_,
    eq_empty_of_forall_notMem ?_⟩
  · cases h : g ⟨x, hx⟩
    · exact Or.inr ⟨⟨x, hx⟩, h, rfl⟩
    · exact Or.inl ⟨⟨x, hx⟩, h, rfl⟩
  · rintro _ ⟨x, hx, rfl⟩ hxd
    exact (Ne.symm Bool.false_ne_true) ((show g x = true from hx).symm.trans
      ((he ⟨x, Or.inr hxd⟩).trans (h₁ _ hxd)))
  · rintro _ ⟨x, hx, rfl⟩ hxa
    exact Bool.false_ne_true ((show g x = false from hx).symm.trans
      ((he ⟨x, Or.inl hxa⟩).trans (h₀ _ hxa)))
  · rintro _ ⟨_, ⟨x, hx, rfl⟩, y, hy, heq⟩
    have : y = x := Subtype.ext heq
    subst y
    exact (Ne.symm Bool.false_ne_true) ((show g x = true from hx).symm.trans hy)

open JoinCoord

/-- The circle lies below every path-connected compact polyhedron
in the extension preorder. -/
public theorem circle_le [PathConnectedSpace M] (hm : IsCompactPolyhedron M) :
    ExtLe (TopJoin Bool Bool) M := by
  intro Z _ hc hz h
  have hcut : Cut 2 (univ : Set Z) := by
    intro A D ha hd had
    obtain ⟨U, p, ho, hs, hp, h₀, h₁⟩ := split ha hd had
    obtain ⟨E, g, he, hdis, hg, heq, hae⟩ := JoinSplit.exists_split
      EfdClass.nice_bool.nbhdExt h (ha.union hd) ho hs hp
    let V := Eᶜ ∩ g ⁻¹' {true}
    let W := Eᶜ ∩ g ⁻¹' {false}
    have hv : IsOpen V := hg.isOpen_inter_preimage he.isOpen_compl (isOpen_discrete _)
    have hw : IsOpen W := hg.isOpen_inter_preimage he.isOpen_compl (isOpen_discrete _)
    refine ⟨Wᶜ, Vᶜ, hw.isClosed_compl, hv.isClosed_compl, fun x _ ↦ ?_, disjoint_left.2
      (fun x hx hy ↦ hx ⟨disjoint_left.1 hdis (Or.inr hy), (heq (Or.inr hy)).trans (h₁ x hy)⟩),
      disjoint_left.2 (fun x hx hy ↦ hx ⟨disjoint_left.1 hdis (Or.inl hy),
        (heq (Or.inl hy)).trans (h₀ x hy)⟩), (partition hae he).mono ?_⟩
    · cases h : g x
      · exact Or.inr fun hx ↦ Bool.false_ne_true (h.symm.trans hx.2)
      exact Or.inl fun hx ↦ (Ne.symm Bool.false_ne_true) (h.symm.trans hx.2)
    · rintro x ⟨_, hw', hv'⟩
      by_contra hx
      cases h : g x
      · exact hw' ⟨hx, h⟩
      exact hv' ⟨hx, h⟩
  obtain ⟨m, K, hk, ⟨e⟩⟩ := hm
  have hd := (GeneralPosition.cut_iff_covering isClosed_univ).1 hcut
  have hd' := TopologyByExample.Homeomorph.coveringDimLe_of_homeomorph
    (_root_.Homeomorph.Set.univ Z) hd
  have := e.pathConnectedSpace
  intro F hF f hf
  obtain ⟨g, hg, he⟩ := Polyhedron.isAbsExtensor_of_joined hk
    (fun _ _ ↦ PathConnectedSpace.joined _ _) hd' F hF (e ∘ f) (e.continuous.comp hf)
  exact ⟨e.symm ∘ g, e.symm.continuous.comp hg, fun x ↦ by simp [he]⟩

/-! ## Relative cochains and products with a contractible factor -/

namespace AS

open Cocycle

private abbrev Bit := ZMod 2

private theorem twice (x : Bit) : x + x = 0 := by
  revert x
  decide

private theorem cancel (x y : Bit) : x + (x + y) = y := by rw [← add_assoc, twice, zero_add]

section Algebra
variable {T R : Type}

private abbrev Co (T : Type) := List T → Bit

private def δ (c : Co T) : Co T
  | [] => 0
  | x :: s => c s + δ (fun l ↦ c (x :: l)) s

private def prism (f g : T → R) (c : Co R) : Co T
  | [] => 0
  | x :: s => c (f x :: g x :: s.map g) + prism f g (fun l ↦ c (f x :: l)) s

private def mult (a : T → T → Bit) (c : Co T) : Co T
  | x :: y :: s => a x y * c (y :: s)
  | _ => 0

private def one (a : T → T → Bit) : Co T
  | [x, y] => a x y
  | _ => 0

private theorem δ_add (c d : Co T) : δ (c + d) = δ c + δ d := by
  ext s
  induction s generalizing c d with
  | nil => simp [δ]
  | cons x s ih =>
    rw [Pi.add_apply, δ, δ, δ, Pi.add_apply]
    have h := ih (fun l ↦ c (x :: l)) (fun l ↦ d (x :: l))
    simp only [Pi.add_apply] at *
    rw [show (fun l ↦ c (x :: l) + d (x :: l)) =
      ((fun l ↦ c (x :: l)) + (fun l ↦ d (x :: l)) : Co T) from rfl, h]
    abel

private theorem δδ (c : Co T) (s : List T) : δ (δ c) s = 0 := by
  induction s generalizing c with
  | nil => rfl
  | cons x s ih =>
    rw [δ, show (fun l ↦ δ c (x :: l)) = c + δ (fun l ↦ c (x :: l)) from funext fun _ ↦
      by rw [δ]; rfl, δ_add, Pi.add_apply, ih, add_zero, twice]

private theorem identity (f g : T → R) (c : Co R) (s : List T) :
    δ (prism f g c) s + prism f g (δ c) s = c (s.map f) + c (s.map g) := by
  induction s generalizing c with
  | nil => simp [δ, prism, twice]
  | cons x s ih =>
    have hp : (fun l ↦ prism f g c (x :: l)) =
        ((fun l ↦ c (f x :: g x :: l.map g)) + prism f g (fun l ↦ c (f x :: l)) : Co T) :=
      funext fun _ ↦ by rw [prism]; rfl
    have hd : (fun l ↦ δ c (f x :: l)) = c + δ (fun l ↦ c (f x :: l)) :=
      funext fun _ ↦ by rw [δ]; rfl
    have hm : ∀ d : Co R, δ (fun l ↦ d (l.map g)) s = δ d (s.map g) := by
      clear ih
      intro d
      induction s generalizing d with
      | nil => rfl
      | cons y s ih' =>
        simp only [δ, List.map_cons]
        exact congrArg (d (s.map g) + ·) (ih' (fun l ↦ d (g y :: l)))
    have hpr : ∀ u v : Co R, prism f g (u + v) s = prism f g u s + prism f g v s := by
      intro u v
      clear ih hm
      induction s generalizing u v with
      | nil => simp [prism]
      | cons y s ih' =>
        simp only [prism, Pi.add_apply]
        rw [show (fun l ↦ u (f y :: l) + v (f y :: l)) =
          ((fun l ↦ u (f y :: l)) + (fun l ↦ v (f y :: l)) : Co R) from rfl, ih']
        abel
    rw [δ, hp, δ_add, Pi.add_apply, prism, hd, hpr, δ, δ, List.map_cons, List.map_cons]
    have hh := hm fun l ↦ c (f x :: g x :: l)
    rw [hh]
    have hi := ih fun l ↦ c (f x :: l)
    generalize prism f g c s = u
    generalize δ (fun l ↦ c (f x :: g x :: l)) (List.map g s) = v
    linear_combination (norm := abel) hi + twice u + twice v + twice (c (f x :: s.map g))

private theorem δ_map (f : T → R) (c : Co R) (s : List T) :
    δ (fun l ↦ c (l.map f)) s = δ c (s.map f) := by
  induction s generalizing c with
  | nil => rfl
  | cons x s ih =>
    simp only [δ, List.map_cons]
    exact congrArg (c (s.map f) + ·) (ih (fun l ↦ c (f x :: l)))

private theorem δ_mul (a : Bit) (c : Co T) (s : List T) :
    δ (fun l ↦ a * c l) s = a * δ c s := by
  induction s generalizing c with
  | nil => simp [δ]
  | cons x s ih =>
    rw [δ, δ, mul_add]
    exact congrArg (a * c s + ·) (ih (fun l ↦ c (x :: l)))

private theorem δ_mult (a : T → T → Bit) (c : Co T) (x y z : T) (s : List T) :
    δ (mult a c) (x :: y :: z :: s) =
      (a x y + a y z + a x z) * c (z :: s) + a x y * δ c (y :: z :: s) := by
  rw [δ, δ, mult, mult]
  have he : (fun l ↦ mult a c (x :: y :: l)) = (fun l ↦ a x y * c (y :: l)) := by
    funext l
    rw [mult]
  rw [he, δ_mul]
  conv_rhs => rw [δ]
  linear_combination (norm := ring) -(twice (a x y * c (z :: s)))

private theorem prism_small (f g : T → R) (c : Co R) {s : List T} {U : Set R}
    (h : ∀ x ∈ s, f x ∈ U ∧ g x ∈ U) (hz : ∀ l : List R, (∀ x ∈ l, x ∈ U) → c l = 0) :
    prism f g c s = 0 := by
  induction s generalizing c with
  | nil => rfl
  | cons x s ih =>
    simp only [List.forall_mem_cons] at h
    rw [prism, hz _ (by
      simp only [List.forall_mem_cons, List.forall_mem_map]
      exact ⟨h.1.1, h.1.2, fun _ hy ↦ (h.2 _ hy).2⟩), zero_add]
    exact ih _ h.2 fun l hl ↦ hz _ (List.forall_mem_cons.mpr ⟨h.1.1, hl⟩)

private theorem δ_small (c : Co T) {s : List T} {U : Set T} (h : ∀ x ∈ s, x ∈ U)
    (hz : ∀ l : List T, (∀ x ∈ l, x ∈ U) → c l = 0) : δ c s = 0 := by
  induction s generalizing c with
  | nil => rfl
  | cons x s ih =>
    rw [List.forall_mem_cons] at h
    rw [δ, hz _ h.2, zero_add]
    exact ih _ h.2 fun l hl ↦ hz _ (List.forall_mem_cons.mpr ⟨h.1, hl⟩)

end Algebra

section Local

variable {T R : Type} [MetricSpace T] [MetricSpace R]

private def Tiny (r : ℝ) (U : Set T) := ∀ x ∈ U, ∀ y ∈ U, dist x y < r

private def Van (U : Set T) (c : Co T) := ∀ l : List T, (∀ x ∈ l, x ∈ U) → c l = 0

private def Rel (A : Set (Set T)) (r : ℝ) (c : Co T) :=
  ∀ F ∈ A, ∀ U ⊆ F, Tiny r U → Van U c

private def Exact (A : Set (Set T)) (r : ℝ) (c : Co T) :=
  ∃ b : Co T, Rel A r b ∧ ∀ U : Set T, Tiny r U → Van U (c + δ b)

variable {r : ℝ} {A : Set (Set T)} {a b c : Co T}

private theorem Rel.add (ha : Rel A r a) (hb : Rel A r b) : Rel A r (a + b) :=
  fun F hf U hu ht l hl ↦ by
    rw [Pi.add_apply, ha F hf U hu ht l hl, hb F hf U hu ht l hl, add_zero]

private theorem Exact.zero (A : Set (Set T)) (r : ℝ) : Exact A r 0 := by
  refine ⟨0, fun _ _ _ _ _ _ _ ↦ rfl, fun U hu l hl ↦ ?_⟩
  rw [zero_add]
  exact δ_small _ hl (fun _ _ ↦ rfl)

private theorem Exact.add (ha : Exact A r a) (hb : Exact A r b) : Exact A r (a + b) := by
  obtain ⟨u, hu, hu'⟩ := ha
  obtain ⟨v, hv, hv'⟩ := hb
  refine ⟨u + v, hu.add hv, fun U hU l hl ↦ ?_⟩
  rw [δ_add, add_add_add_comm, Pi.add_apply, hu' U hU l hl, hv' U hU l hl, add_zero]

private theorem Exact.trans (ha : Exact A r (a + b)) (hb : Exact A r (b + c)) :
    Exact A r (a + c) := by
  have h : a + b + (b + c) = a + c := by
    ext l
    simp only [Pi.add_apply, add_assoc, cancel]
  rw [← h]
  exact ha.add hb

private theorem slide {S : Set (Set R)} {d : Co R} {f g : T → R}
    (hd : ∀ U, Tiny r U → Van U (δ d)) (hs : Rel S r d)
    {ε : ℝ} (ht : ∀ U, Tiny ε U → Tiny r (f '' U ∪ g '' U))
    (hA : ∀ F ∈ A, ∃ G ∈ S, f '' F ∪ g '' F ⊆ G) :
    Exact A ε ((fun l ↦ d (l.map f)) + (fun l ↦ d (l.map g))) := by
  refine ⟨prism f g d, fun F hf U hu ht' l hl ↦ ?_, fun U hu l hl ↦ ?_⟩
  · obtain ⟨G, hG, h⟩ := hA F hf
    exact prism_small _ _ _ (fun x hx ↦ ⟨Or.inl (mem_image_of_mem _ (hl x hx)),
      Or.inr (mem_image_of_mem _ (hl x hx))⟩) (hs _ hG _
        ((union_subset_union (image_mono hu) (image_mono hu)).trans h) (ht U ht'))
  · have hz := prism_small f g (δ d) (s := l)
      (fun x hx ↦ ⟨Or.inl (mem_image_of_mem _ (hl x hx)),
        Or.inr (mem_image_of_mem _ (hl x hx))⟩) (hd _ (ht U hu))
    have h := identity f g d l
    rw [hz, add_zero] at h
    simp only [Pi.add_apply, h, twice]

private def old (A : Set (Set T)) (R : Type) : Set (Set (T × R)) :=
  (fun F ↦ Prod.fst ⁻¹' F) '' A

private theorem contraction [CompactSpace T] [CompactSpace R]
    {p : R} {H : unitInterval × R → R} (hh : Continuous H)
    (h₀ : ∀ y, H (0, y) = p) (h₁ : ∀ y, H (1, y) = y)
    {d : Co (T × R)} (hr : 0 < r) (hd : ∀ U, Tiny r U → Van U (δ d))
    (ha : Rel (old A R) r d) (hp : Rel {Prod.snd ⁻¹' {p}} r d) :
    ∃ ε : ℝ, 0 < ε ∧ Exact (old A R) ε d := by
  let h : unitInterval × (T × R) → T × R := fun x ↦ (x.2.1, H (x.1, x.2.2))
  have hc : Continuous h := continuous_snd.fst.prodMk
    (hh.comp (continuous_fst.prodMk continuous_snd.snd))
  obtain ⟨ε, he, hh'⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hc) r hr
  let f := fun t z ↦ h (t, z)
  let a := fun t (l : List (T × R)) ↦ d (l.map (f t))
  have along : ∀ t u, dist t u < ε → Exact (old A R) ε (a t + a u) := by
    intro t u htu
    refine slide (f := f t) (g := f u) hd ha ?_ ?_
    · intro U hu
      rintro _ (⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩) _ (⟨y, hy, rfl⟩ | ⟨y, hy, rfl⟩)
      all_goals
        refine hh' ?_
        rw [Prod.dist_eq]
        exact max_lt (by first | exact htu | rw [dist_comm]; exact htu | rwa [dist_self])
          (hu x hx y hy)
    · rintro _ ⟨F, hF, rfl⟩
      exact ⟨_, mem_image_of_mem _ hF, union_subset
        (image_subset_iff.2 fun _ hx ↦ hx) (image_subset_iff.2 fun _ hx ↦ hx)⟩
  have hzero : Exact (old A R) ε (a 0) := by
    refine ⟨0, fun _ _ _ _ _ _ _ ↦ rfl, fun U hu l hl ↦ ?_⟩
    have ht : Tiny r (f 0 '' U) := by
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      exact hh' (by rw [Prod.dist_eq]; exact max_lt (by rwa [dist_self]) (hu _ hx _ hy))
    have hh₀ : f 0 '' U ⊆ Prod.snd ⁻¹' {p} := by
      rintro _ ⟨x, _, rfl⟩
      exact h₀ _
    rw [Pi.add_apply, δ_small (0 : Co (T × R)) hl (fun _ _ ↦ rfl), add_zero]
    exact hp _ rfl _ hh₀ ht _ (by
      simp only [List.forall_mem_map]
      exact fun x hx ↦ mem_image_of_mem _ (hl x hx))
  have hone : a 1 = d := by
    have he' : f 1 = id := funext fun _ ↦ Prod.ext rfl (h₁ _)
    funext l
    simp [a, he']
  let W := {t | Exact (old A R) ε (a t)}
  have hW : IsClopen W := by
    have h' : ∀ t u, dist t u < ε → t ∈ W → u ∈ W := by
      intro t u ht hu
      have hh : Exact (old A R) ε (0 + a t) := by rw [zero_add]; exact hu
      simpa [W] using hh.trans (along _ _ ht)
    constructor
    · rw [← isOpen_compl_iff, Metric.isOpen_iff]
      exact fun t ht ↦ ⟨ε, he, fun u hu hu' ↦ ht (h' u t hu hu')⟩
    · rw [Metric.isOpen_iff]
      exact fun t ht ↦ ⟨ε, he, fun u hu ↦ h' t u (by rwa [dist_comm]) ht⟩
  have hmem : 0 ∈ W := hzero
  have hfin : Exact (old A R) ε (a 1) := (hW.eq_univ ⟨0, hmem⟩).symm.subset (mem_univ 1)
  exact ⟨ε, he, hone ▸ hfin⟩

private theorem Exact.symm (ha : Exact A r (a + b)) : Exact A r (b + a) := by
  rw [add_comm]
  exact ha

private def Strong (A : Set (Set T)) (c : Co T) := ∀ r > 0, ¬ Exact A r c

private theorem edge_not_split {K : Type} [TopologicalSpace K] [PreconnectedSpace K]
    [Nonempty K] (h : Strong A c) (hr : 0 < r)
    {χ : K → K → Bit} (hl : LocalCocycle χ) (hn : ¬ ∃ b, ∀ x, BoundsAt b χ x)
    (u : K → Co T)
    (hu : ∀ x, ∀ᶠ y in 𝓝 x, Exact A r (u x + u y + χ x y • c)) :
    False := by
  classical
  let x₀ := Classical.arbitrary K
  let P (x : K) (z : Bit) := Exact A r (u x₀ + u x + z • c)
  have hstep : ∀ x y, Exact A r (u x + u y + χ x y • c) →
      ∀ z, P x z → P y (z + χ x y) := by
    intro x y he z hz
    have key : u x₀ + u x + z • c + (u x + u y + χ x y • c) =
        u x₀ + u y + (z + χ x y) • c := by
      rw [add_smul]
      have : u x + u x = 0 := funext fun l ↦ twice _
      linear_combination (norm := abel) this
    unfold P
    rw [← key]
    exact Exact.add hz he
  let S : Set K := {x | ∃ z, P x z}
  have hs : IsClopen S := by
    constructor
    · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro x hx
      filter_upwards [hu x] with y hy
      rintro ⟨z, hz⟩
      apply hx
      refine ⟨z + χ x y, ?_⟩
      have key : u x₀ + u y + z • c + (u x + u y + χ x y • c) =
          u x₀ + u x + (z + χ x y) • c := by
        rw [add_smul]
        have : u y + u y = 0 := funext fun l ↦ twice _
        linear_combination (norm := abel) this
      unfold P
      rw [← key]
      exact Exact.add hz hy
    · rw [isOpen_iff_mem_nhds]
      rintro x ⟨z, hz⟩
      filter_upwards [hu x] with y hy using ⟨_, hstep _ _ hy z hz⟩
  have h0 : x₀ ∈ S := by
    refine ⟨0, ?_⟩
    unfold P
    rw [zero_smul, add_zero, show u x₀ + u x₀ = 0 from funext fun l ↦ twice _]
    exact Exact.zero _ _
  choose b hb using fun x ↦ (show ∃ z, P x z from
    (hs.eq_univ ⟨_, h0⟩).symm.subset (mem_univ x))
  refine hn ⟨b, fun x ↦ hl.boundsAt ?_⟩
  filter_upwards [hu x] with y hy
  have hh := Exact.add (hb y) (hstep x y hy _ (hb x))
  have he : u x₀ + u y + b y • c + (u x₀ + u y + (b x + χ x y) • c) =
      (b y + (b x + χ x y)) • c := by
    rw [add_smul (b y)]
    have : (u x₀ + u y) + (u x₀ + u y) = 0 := funext fun _ ↦ twice _
    linear_combination (norm := abel) this
  rw [he] at hh
  by_contra h'
  have heq : b y + (b x + χ x y) = 1 := by
    suffices ∀ a b d : Bit, d ≠ b - a → b + (a + d) = 1 from this _ _ _ h'
    decide
  rw [heq, one_smul] at hh
  exact h r hr hh

private theorem Rel.mono {s : ℝ} (h : Rel A r c) (hs : s ≤ r) :
    Rel A s c := fun F hf U hu ht ↦ h F hf U hu fun _ hx _ hy ↦ (ht _ hx _ hy).trans_le hs

private theorem Exact.mono {s : ℝ} (h : Exact A r c) (hs : s ≤ r) :
    Exact A s c := by
  obtain ⟨b, hb, hb'⟩ := h
  exact ⟨b, hb.mono hs, fun U hu ↦ hb' U fun _ hx _ hy ↦ (hu _ hx _ hy).trans_le hs⟩

private theorem Rel.der (h : Rel A r c) : Rel A r (δ c) :=
  fun F hf U hu ht _ hl ↦ δ_small _ hl (h F hf U hu ht)

private theorem Tiny.fst {U : Set (T × R)} (hu : Tiny r U) : Tiny r (Prod.fst '' U) := by
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  exact (le_max_left _ _).trans_lt (show max _ _ < r from hu x hx y hy)

private def times (w : T × R → T × R → Bit) (c : Co T) :=
  mult w (fun l ↦ c (l.map Prod.fst))

private theorem old_rel {w : T × R → T × R → Bit} (h : Rel A r c) :
    Rel (old A R) r (times w c) := by
  rintro _ ⟨F, hF, rfl⟩ U hU ht (_ | ⟨x, _ | ⟨y, s⟩⟩) hl
  · rfl
  · rfl
  rw [times, mult]
  have hv := h F hF _ (image_subset_iff.2 hU) ht.fst
  rw [hv _ (by
    rw [List.forall_mem_map]
    exact fun z hz ↦ mem_image_of_mem _ (hl z (List.mem_cons_of_mem _ hz))), mul_zero]

omit [MetricSpace T] [MetricSpace R] in
private theorem prism_times {w : T × R → T × R → Bit} {x y : R} {z : Bit}
    (hx : ∀ a b, w (a, x) (b, x) = 0) (hy : ∀ a, w (a, x) (a, y) = z)
    (h0 : c [] = 0) :
    prism (fun a ↦ (a, x)) (fun a ↦ (a, y)) (times w c) = z • c := by
  have h : ∀ (a : T) (s : List T), prism (fun a ↦ (a, x)) (fun a ↦ (a, y))
      (fun l ↦ times w c ((a, x) :: l)) s = 0 := by
    rintro a (_ | ⟨b, s⟩)
    · rfl
    rw [prism, times, mult, hx, zero_mul, zero_add]
    apply prism_small _ _ _ (U := univ) (fun _ _ ↦ ⟨mem_univ _, mem_univ _⟩)
    intro l _
    rw [mult, hx, zero_mul]
  ext s
  cases s with
  | nil => simp [prism, h0]
  | cons a s =>
    rw [prism, h, add_zero, times, mult, hy]
    simp [show (Prod.fst ∘ fun a : T ↦ (a, y)) = id from rfl]

private theorem two_layers {x y : R} (hxy : dist x y < r) {U : Set T} (ht : Tiny r U) :
    Tiny r ((fun a ↦ (a, x)) '' U ∪ (fun a ↦ (a, y)) '' U) := by
  rintro _ (⟨a, ha, rfl⟩ | ⟨a, ha, rfl⟩) _ (⟨b, hb, rfl⟩ | ⟨b, hb, rfl⟩)
  all_goals
    rw [Prod.dist_eq]
    refine max_lt (ht a ha b hb) ?_
    first
    | exact hxy
    | rw [dist_comm]; exact hxy
    | rw [dist_self]; exact lt_of_le_of_lt dist_nonneg hxy

variable {K : Type} [TopologicalSpace K] [PreconnectedSpace K] [Nonempty K]

private theorem strong_times [CompactSpace T] [CompactSpace R]
    {e : K → R} (he : Continuous e)
    {χ : K → K → Bit} (hl : LocalCocycle χ) (hn : ¬ ∃ b, ∀ x, BoundsAt b χ x)
    {p : K} {H : unitInterval × R → R} (hh : Continuous H)
    (h₀ : ∀ y, H (0, y) = e p) (h₁ : ∀ y, H (1, y) = y)
    {w : T × R → T × R → Bit} (hw : ∀ a b x y, w (a, e x) (b, e y) = χ x y)
    (h : Strong A c) (h0 : c [] = 0) (hr : 0 < r) (hc : Rel A r c) :
    Strong (insert (Prod.snd ⁻¹' range e) (old A R)) (δ (times w c)) := by
  intro s hs heq
  let t := min s r
  have ht : 0 < t := lt_min hs hr
  obtain ⟨b, hb, hb'⟩ := heq.mono (min_le_left s r)
  let d := times w c + b
  have hd : ∀ U, Tiny t U → Van U (δ d) := fun U hu l hl' ↦ by
    rw [show δ d = _ from δ_add _ _]
    exact hb' U hu l hl'
  have hrel : Rel (old A R) t d :=
    (old_rel (hc.mono (min_le_right s r))).add
      (fun _ hF ↦ hb _ (Or.inr hF))
  have hp : Rel {Prod.snd ⁻¹' {e p}} t d := by
    rintro _ (rfl : _ = Prod.snd ⁻¹' {e p}) U hU hu l hl'
    rw [show d l = _ from Pi.add_apply _ _ l,
      hb _ (mem_insert _ _) U (hU.trans (preimage_mono (singleton_subset_iff.2
        (mem_range_self p)))) hu l hl', add_zero]
    rcases l with _ | ⟨⟨a, x⟩, _ | ⟨⟨v, y⟩, s⟩⟩
    · rfl
    · rfl
    have hx : x = e p := hU (hl' (a, x) (by simp))
    have hy : y = e p := hU (hl' (v, y) (by simp))
    rw [times, mult, hx, hy, hw, hl.self, zero_mul]
  obtain ⟨ε, hε, g, hg, hg'⟩ := contraction hh h₀ h₁ ht hd hrel hp
  let j := fun x (a : T) ↦ (a, e x)
  refine edge_not_split h (lt_min hε ht) hl hn (fun x l ↦ g (l.map (j x))) fun x ↦ ?_
  filter_upwards [(he.continuousAt (x := x)).preimage_mem_nhds
    (Metric.ball_mem_nhds (e x) (lt_min hε ht))] with y hy
  have hxy : dist (e x) (e y) < min ε t := by rw [dist_comm]; exact hy
  have pp := prism_times (w := w) (x := e x) (y := e y)
    (fun a b ↦ (hw a b x x).trans (hl.self x)) (fun a ↦ hw a a x y) h0
  refine ⟨prism (j x) (j y) g, fun F hF U hu ht' l h' ↦ ?_, fun U hu l h' ↦ ?_⟩
  · have hu' : Tiny ε (j x '' U ∪ j y '' U) :=
      two_layers (lt_min_iff.1 hxy).1 fun a ha b hb ↦ (lt_min_iff.1 (ht' a ha b hb)).1
    refine prism_small _ _ _ (fun a ha ↦ ⟨Or.inl (mem_image_of_mem _ (h' a ha)),
      Or.inr (mem_image_of_mem _ (h' a ha))⟩) (hg _ (mem_image_of_mem _ hF) _ ?_ hu')
    exact union_subset (image_subset_iff.2 fun _ hx ↦ hu hx)
      (image_subset_iff.2 fun _ hx ↦ hu hx)
  · have hu' : Tiny ε (j x '' U ∪ j y '' U) :=
      two_layers (lt_min_iff.1 hxy).1 fun a ha b hb ↦ (lt_min_iff.1 (hu a ha b hb)).1
    have hut : Tiny t (j x '' U ∪ j y '' U) :=
      two_layers (lt_min_iff.1 hxy).2 fun a ha b hb ↦ (lt_min_iff.1 (hu a ha b hb)).2
    have hz := prism_small (j x) (j y) (δ g + times w c) (s := l)
      (fun a ha ↦ ⟨Or.inl (mem_image_of_mem _ (h' a ha)), Or.inr (mem_image_of_mem _ (h' a ha))⟩)
      (U := j x '' U ∪ j y '' U) (by
        intro m hm
        have hb'' := hb _ (mem_insert _ _) _ (union_subset
          (image_subset_iff.2 fun _ _ ↦ mem_range_self x)
          (image_subset_iff.2 fun _ _ ↦ mem_range_self y)) hut m hm
        have hg'' := hg' _ hu' m hm
        simp only [d, Pi.add_apply, hb'', add_zero] at hg''
        rwa [add_comm])
    have addp : ∀ u v : Co (T × R), prism (j x) (j y) (u + v) l =
        prism (j x) (j y) u l + prism (j x) (j y) v l := by
      intro u v
      clear hz h'
      induction l generalizing u v with
      | nil => simp [prism]
      | cons z l ih =>
        simp only [prism, Pi.add_apply]
        rw [show (fun s ↦ u (j x z :: s) + v (j x z :: s)) =
          ((fun s ↦ u (j x z :: s)) + (fun s ↦ v (j x z :: s)) : Co (T × R)) from rfl, ih]
        abel
    rw [addp, show prism (j x) (j y) (times w c) = χ x y • c from pp] at hz
    simp only [Pi.add_apply, ← identity]
    linear_combination (norm := abel) hz + twice (δ (prism (j x) (j y) g) l)

omit [MetricSpace T] [MetricSpace R] in
private theorem mult_van {w : T × R → T × R → Bit} {U : Set (T × R)}
    (hw : ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, w x y + w y z = w x z)
    (hd : ∀ s, δ c s = 0) : Van U (δ (times w c)) := by
  rintro (_ | ⟨x, _ | ⟨y, _ | ⟨z, s⟩⟩⟩) h
  · rfl
  · simp [δ, times, mult]
  · simp [δ, times, mult]
  · simp only [List.forall_mem_cons] at h
    rw [times, δ_mult, δ_map, hd, hw _ h.1 _ h.2.1 _ h.2.2.1, twice, zero_mul, mul_zero,
      add_zero]

private theorem vanish_small [CompactSpace T] {K : Type} [TopologicalSpace K]
    {χ : K → K → Bit} (hl : LocalCocycle χ)
    {D : Set T} {g : T → K} (hD : IsClosed D) (hg : ContinuousOn g D) :
    ∃ r > 0, ∀ U ⊆ D, Tiny r U →
      ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, χ (g x) (g y) + χ (g y) (g z) = χ (g x) (g z) := by
  choose V hv hv' using hl
  obtain ⟨r, hr, hb⟩ := lebesgue_number_lemma_of_metric hD.isCompact
    (c := fun k ↦ interior (g ⁻¹' V k ∪ Dᶜ)) (fun _ ↦ isOpen_interior) (by
      intro x hx
      refine mem_iUnion.2 ⟨g x, mem_interior_iff_mem_nhds.2 ?_⟩
      have hh : g ⁻¹' V (g x) ∈ 𝓝[D] x := hg x hx (hv (g x))
      rw [mem_nhdsWithin_iff_exists_mem_nhds_inter] at hh
      obtain ⟨s, hs, hss⟩ := hh
      exact Filter.mem_of_superset hs fun y hy ↦ or_iff_not_imp_right.2
        fun hn ↦ hss ⟨hy, not_not.1 hn⟩)
  refine ⟨r, hr, fun U hu ht x hx y hy z hz ↦ ?_⟩
  obtain ⟨k, hk⟩ := hb x (hu hx)
  have H : ∀ w ∈ U, g w ∈ V k := fun w hw ↦ (interior_subset
    (hk (Metric.mem_ball.2 (ht w hw x hx)))).resolve_right (not_not.2 (hu hw))
  exact hv' k _ (H _ hx) _ (H _ hy) _ (H _ hz)

omit [MetricSpace T] in
private theorem van_eq {U : Set T} (w : T → T → Bit) (c : Co T)
    (hw : ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, w x y + w y z = w x z)
    (hc : c [] = 0) :
    Van U (δ (mult w c) + mult w (δ c)) := by
  rintro (_ | ⟨x, _ | ⟨y, _ | ⟨z, s⟩⟩⟩) h
  · rfl
  · simp [δ, mult]
  · simp [δ, mult, hc]
  · simp only [List.forall_mem_cons] at h
    rw [Pi.add_apply, δ_mult, hw _ h.1 _ h.2.1 _ h.2.2.1, twice, zero_mul, zero_add, mult,
      twice]

omit [MetricSpace T] in
private theorem van_mult {U : Set T} {w : T → T → Bit} (hc : Van U c) :
    Van U (mult w c) := by
  rintro (_ | ⟨x, _ | ⟨y, s⟩⟩) h
  · rfl
  · rfl
  rw [mult, hc _ (List.forall_mem_cons.mp h).2, mul_zero]

omit [MetricSpace T] in
private theorem van_closed {U : Set T} {w : T → T → Bit} (hc : ∀ l, δ c l = 0)
    (hw : ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, w x y + w y z = w x z)
    (h0 : c [] = 0) : Van U (δ (mult w c)) := by
  intro l hl
  have h := van_eq w c hw h0 l hl
  rwa [Pi.add_apply, van_mult (c := δ c) (fun l _ ↦ hc l) _ hl, add_zero] at h

omit [MetricSpace T] in
private theorem van_one {U : Set T} {w : T → T → Bit}
    (hw : ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, w x y + w y z = w x z) :
    Van U (δ (one w)) := by
  rintro (_ | ⟨x, _ | ⟨y, _ | ⟨z, _ | ⟨v, s⟩⟩⟩⟩) h
  · rfl
  · simp [δ, one]
  · simp [δ, one]
  · simp only [List.forall_mem_cons] at h
    simp only [δ, one, add_zero]
    rw [add_comm (w x z), ← add_assoc, add_comm (w y z), hw _ h.1 _ h.2.1 _ h.2.2.1, twice]
  · simp only [δ, one, zero_add]
    exact δ_small _ (U := univ) (fun _ _ ↦ mem_univ _) (fun _ _ ↦ rfl)

private def Runs {m : ℕ} (D : Fin m → Set T) (u : Fin m → T → K) (c : Co T) : Prop :=
  Strong (range D) c ∧ c [] = 0 ∧ (∀ l, δ c l = 0) ∧ (∃ r > 0, Rel (range D) r c) ∧
    ∀ (Z : Type) [MetricSpace Z] [CompactSpace Z] (q : C(Z, T))
      (U : Fin m → Set Z) (g : Fin m → Z → K),
      (∀ i, IsOpen (U i) ∧ q ⁻¹' D i ⊆ U i ∧ ContinuousOn (g i) (U i) ∧
        EqOn (g i) (u i ∘ q) (q ⁻¹' D i)) →
      ∃ (d b : Co Z) (r : ℝ), 0 < r ∧ b [] = 0 ∧ d [] = 0 ∧ (∀ l, δ d l = 0) ∧
        (∀ l, d l + c (l.map q) = δ b l) ∧
        Rel (range fun i ↦ q ⁻¹' D i) r d ∧ Rel (range fun i ↦ q ⁻¹' D i) r b ∧
        ∀ i, ∀ x ∈ U i, ∃ V ∈ 𝓝 x, Van V d

omit [PreconnectedSpace K] [Nonempty K] in
private theorem Runs.bad [CompactSpace T] {m : ℕ} {D : Fin m → Set T} {u : Fin m → T → K}
    (h : Runs D u c) :
    ¬ IsInessentialPCSeq (fun _ ↦ K) (fun _ ↦ inferInstance) D
      (fun i ↦ (D i).domRestrict (u i)) := by
  classical
  rintro ⟨U, ho, hcov, hg⟩
  choose g hg he using hg
  let f := fun i x ↦ if hx : x ∈ U i then g i ⟨x, hx⟩ else u i x
  obtain ⟨d, b, r, hr, _, h0, _, heq, _, hb, hv⟩ := h.2.2.2.2 T ⟨id, continuous_id⟩ U f (by
    intro i
    refine ⟨(ho i).1, (ho i).2, ?_, fun x hx ↦
      (dite_eq_left ((ho i).2 hx)).trans (he i x hx _)⟩
    rw [continuousOn_iff_continuous_domRestrict]
    exact (hg i).congr fun x ↦ by simp [f])
  choose V hV hV' using fun x : T ↦ show ∃ W ∈ 𝓝 x, Van W d from by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov.symm.subset (mem_univ x))
    exact hv i x hi
  obtain ⟨ε, hε, hs⟩ := lebesgue_number_lemma_of_metric (isCompact_univ (X := T))
    (c := fun x ↦ interior (V x)) (fun _ ↦ isOpen_interior) fun x _ ↦
      mem_iUnion.2 ⟨x, mem_interior_iff_mem_nhds.2 (hV x)⟩
  refine h.1 _ (lt_min hε hr) ⟨b, hb.mono (min_le_right _ _), fun W hw l hl' ↦ ?_⟩
  have hy := heq l
  simp only [ContinuousMap.coe_mk, List.map_id] at hy
  rw [Pi.add_apply, ← hy, add_comm (d l), cancel]
  rcases l with _ | ⟨x, s⟩
  · exact h0
  obtain ⟨y, hy⟩ := hs x (mem_univ _)
  exact hV' y _ fun z hz ↦ interior_subset (hy (Metric.mem_ball.2
    (lt_min_iff.1 (hw z (hl' _ hz) x (hl' _ (List.mem_cons_self ..)))).1))

private def Fails (D : Set T) (u : T → K) (χ : K → K → Bit) : Prop :=
  ¬ ∃ a : T → T → Bit, LocalCocycle a ∧
    ∀ x ∈ D, ∀ᶠ y in 𝓝[D] x, a x y = χ (u x) (u y)

omit [Nonempty K] [PreconnectedSpace K] in
private theorem start [CompactSpace T] {D : Set T} {u : T → K} {χ : K → K → Bit}
    (hD : IsClosed D) (hu : ContinuousOn u D) (hl : LocalCocycle χ) (hf : Fails D u χ) :
    ∃ c, Runs (fun _ : Fin 1 ↦ D) (fun _ ↦ u) c := by
  let a := fun x y ↦ χ (u x) (u y)
  refine ⟨δ (one a), ?_, rfl, δδ _, ?_, ?_⟩
  · intro r hr
    rintro ⟨b, hb, he⟩
    refine hf ⟨fun x y ↦ a x y + b [x, y], fun x ↦ ?_, fun x hx ↦ ?_⟩
    · let V := Metric.ball x (r / 2)
      have hV : Tiny r V := fun y hy z hz ↦ by
        have := dist_triangle_right y z x
        rw [show V = _ from rfl, Metric.mem_ball] at hy hz
        linarith
      refine ⟨V, Metric.ball_mem_nhds _ (by positivity), fun y hy z hz w hw ↦ ?_⟩
      have h := he V hV [y, z, w] (by simp [hy, hz, hw])
      simp only [Pi.add_apply, δ, one, add_zero] at h
      beta_reduce
      linear_combination (norm := abel) h - twice (a y w) - twice (b [y, w])
    · filter_upwards [mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds x hr),
        self_mem_nhdsWithin] with y hy hyD
      have h : Tiny r {x, y} := by
        rw [Metric.mem_ball] at hy
        rintro _ (rfl | rfl) _ (rfl | rfl) <;>
          first | exact hy | exact (dist_comm _ _).trans_lt hy | simpa using hr
      rw [hb D ⟨0, rfl⟩ {x, y} (insert_subset hx (singleton_subset_iff.2 hyD))
        h [x, y] (by simp), add_zero]
  · obtain ⟨r, hr, hv⟩ := vanish_small hl hD hu
    refine ⟨r, hr, ?_⟩
    rintro _ ⟨i, rfl⟩ U hu ht
    exact van_one (hv U hu ht)
  intro Z _ _ q U g hg
  let w := fun x y ↦ χ (g 0 x) (g 0 y)
  let A := fun s ↦ one a (List.map q s)
  obtain ⟨r, hr, hv⟩ := vanish_small hl (hD.preimage q.continuous)
    ((hg 0).2.2.1.mono (hg 0).2.1)
  refine ⟨δ (one w), one w + A, r, hr, by simp [A, one], rfl, δδ _, ?_, ?_, ?_, ?_⟩
  · intro l
    rw [δ_add, Pi.add_apply, ← δ_map]
  · rintro _ ⟨i, rfl⟩ V hV ht
    exact van_one (hv V hV ht)
  · rintro _ ⟨i, rfl⟩ V hV ht (_ | ⟨x, _ | ⟨y, _ | ⟨z, l⟩⟩⟩) h
    all_goals simp only [Pi.add_apply, A, one, List.map_cons, List.map_nil, add_zero]
    simp only [List.forall_mem_cons] at h
    rw [show w x y = a (q x) (q y) from congrArg₂ χ ((hg 0).2.2.2 (hV h.1))
      ((hg 0).2.2.2 (hV h.2.1)), twice]
  intro i x hx
  have : i = 0 := Subsingleton.elim _ _
  subst i
  obtain ⟨V, hV, hw⟩ := hl (g 0 x)
  exact ⟨g 0 ⁻¹' V, ((hg 0).2.2.1.continuousAt ((hg 0).1.mem_nhds hx)) hV,
    van_one (fun _ hy _ hz _ hw' ↦ hw _ hy _ hz _ hw')⟩

omit [MetricSpace T] in
private theorem van_diff {U : Set T} {w v : T → T → Bit}
    (hw : ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, w x y + w y z = w x z)
    (hv : ∀ x ∈ U, ∀ y ∈ U, v x y = w x y)
    (he : ∀ l, a l + c l = δ b l) (h0 : b [] = 0) :
    Van U (mult v a + mult w c + δ (mult w b)) := by
  intro l hl
  have h : (mult v a + mult w c) l = mult w (δ b) l := by
    rcases l with _ | ⟨x, _ | ⟨y, s⟩⟩
    · simp [mult]
    · simp [mult]
    simp only [List.forall_mem_cons] at hl
    rw [Pi.add_apply, mult, mult, mult, ← he, hv _ hl.1 _ hl.2.1, mul_add]
  rw [Pi.add_apply, h, add_comm]
  exact van_eq w b hw h0 l hl

private theorem Rel.mult {w : T → T → Bit} (h : Rel A r c) :
    Rel A r (mult w c) := fun F hf U hu ht ↦ van_mult (h F hf U hu ht)

private theorem Rel.insert {F : Set T} (h : Rel A r c)
    (hF : ∀ U ⊆ F, Tiny r U → Van U c) :
    Rel (insert F A) r c := by
  rintro _ (rfl | hg)
  · exact hF
  exact h _ hg

private theorem snoc_range {m : ℕ} {α : Type} (v : Fin m → α) (w : α) :
    range (Fin.snoc v w : Fin (m+1) → α) = insert w (range v) := by
  ext a
  simp only [mem_range, Fin.exists_fin_succ', Fin.snoc_castSucc, Fin.snoc_last, mem_insert_iff,
    eq_comm, or_comm]

private theorem Runs.step [CompactSpace T] [CompactSpace R] [CompactSpace K]
    {m : ℕ} {D : Fin m → Set T} {u : Fin m → T → K}
    (h : Runs D u c)
    {e : K → R} (he : Continuous e) {f : R → K} (hf : Function.LeftInverse f e)
    (hfc : ContinuousOn f (range e))
    {χ : K → K → Bit} (hl : LocalCocycle χ) (hn : ¬ ∃ b, ∀ x, BoundsAt b χ x)
    {p : K} {H : unitInterval × R → R} (hh : Continuous H)
    (h₀ : ∀ y, H (0, y) = e p) (h₁ : ∀ y, H (1, y) = y) :
    ∃ d, Runs (Fin.snoc (fun i ↦ Prod.fst ⁻¹' D i) (Prod.snd ⁻¹' range e))
      (Fin.snoc (fun i ↦ u i ∘ Prod.fst) (f ∘ Prod.snd)) d := by
  let F := (Prod.snd : T × R → R) ⁻¹' range e
  have hc : IsClosed F := (isCompact_range he).isClosed.preimage continuous_snd
  have hf' : ContinuousOn (f ∘ Prod.snd) F :=
    hfc.comp continuous_snd.continuousOn fun _ hx ↦ hx
  let w := fun x y : T × R ↦ χ (f x.2) (f y.2)
  obtain ⟨r, hr, hc'⟩ := h.2.2.2.1
  have hrange : range (fun i ↦ (Prod.fst : T × R → T) ⁻¹' D i) = old (range D) R :=
    Set.range_comp (fun s ↦ (Prod.fst : T × R → T) ⁻¹' s) D
  refine ⟨δ (times w c), ?_, rfl, δδ _, ?_, ?_⟩
  · rw [snoc_range, hrange]
    exact strong_times he hl hn hh h₀ h₁ (fun _ _ x y ↦ congrArg₂ χ (hf x) (hf y))
      h.1 h.2.1 hr hc'
  · rw [snoc_range, hrange]
    obtain ⟨s, hs, hv⟩ := vanish_small hl hc hf'
    refine ⟨min r s, lt_min hr hs, ((old_rel hc').der.mono (min_le_left _ _)).insert ?_⟩
    exact fun U hu ht ↦ mult_van (hv U hu fun a ha b hb ↦ (lt_min_iff.1
      (ht a ha b hb)).2) h.2.2.1
  intro Z _ _ q U g hg
  let q₀ : C(Z, T) := ⟨Prod.fst ∘ q, continuous_fst.comp q.continuous⟩
  obtain ⟨a, b, r', hr', hb0, ha0, ha, heq, hra, hrb, hU⟩ :=
    h.2.2.2.2 Z q₀ (fun i ↦ U i.castSucc) (fun i ↦ g i.castSucc)
      (fun i ↦ by simpa using! (hg i.castSucc))
  let j := Fin.last m
  have hj : IsOpen (U j) ∧ q ⁻¹' F ⊆ U j ∧ ContinuousOn (g j) (U j) ∧
      EqOn (g j) (f ∘ Prod.snd ∘ q) (q ⁻¹' F) := by
    simpa only [j, Fin.snoc_last] using! hg (Fin.last m)
  let v := fun x y ↦ χ (g j x) (g j y)
  let w' := fun x y ↦ w (q x) (q y)
  let c' := fun l ↦ c (List.map q₀ l)
  obtain ⟨s, hs, hv⟩ := vanish_small hl (hc.preimage q.continuous)
    (hf'.comp q.continuous.continuousOn fun _ hx ↦ hx)
  have hrange' : range (fun i ↦
      q ⁻¹' (Fin.snoc (fun i ↦ Prod.fst ⁻¹' D i) F : Fin (m+1) → Set (T × R)) i) =
      insert (q ⁻¹' F) (range fun i ↦ q₀ ⁻¹' D i) := by
    rw [← snoc_range]
    apply congrArg range
    funext i
    cases i using Fin.lastCases <;> simp [q₀, preimage_preimage]
    rfl
  have hrc : Rel (range fun i ↦ q₀ ⁻¹' D i) r' c' := by
    intro F hF U hu ht l hl'
    have h1 := heq l
    rw [hra _ hF _ hu ht l hl', zero_add, hrb.der _ hF _ hu ht l hl'] at h1
    exact h1
  have hrel : Rel (insert (q ⁻¹' F) (range fun i ↦ q₀ ⁻¹' D i)) (min r' s)
      (mult v a + mult w' c' + δ (mult w' b)) := by
    refine (((hra.mult.add hrc.mult).add hrb.mult.der).mono
      (min_le_left _ _)).insert fun V hu ht ↦ ?_
    exact van_diff (hv V hu fun x hx y hy ↦ (lt_min_iff.1 (ht x hx y hy)).2)
      (fun _ hx _ hy ↦ congrArg₂ χ (hj.2.2.2 (hu hx)) (hj.2.2.2 (hu hy))) heq hb0
  refine ⟨δ (mult v a), mult v a + mult w' c' + δ (mult w' b), min r' s,
    lt_min hr' hs, by simp [δ, mult], rfl, δδ _, ?_, ?_, ?_, ?_⟩
  · intro l
    have h : (fun s ↦ times w c (List.map q s)) = mult w' c' := by
      funext s
      rcases s with _ | ⟨x, _ | ⟨y, s⟩⟩
      · rfl
      · rfl
      simp [times, mult, c', w', q₀]
    rw [δ_add, δ_add, Pi.add_apply, Pi.add_apply, δδ, add_zero, ← δ_map, h]
  · rw [hrange']
    refine (hra.mult.der.mono (min_le_left _ _)).insert fun V hu ht ↦ ?_
    exact van_closed ha (fun x hx y hy z hz ↦ by
      unfold v
      rw [hj.2.2.2 (hu hx), hj.2.2.2 (hu hy), hj.2.2.2 (hu hz)]
      exact hv V hu (fun x hx y hy ↦ (lt_min_iff.1 (ht x hx y hy)).2) x hx y hy z hz) ha0
  · rw [hrange']
    exact hrel
  intro i x hx
  cases i using Fin.lastCases with
  | cast i =>
    obtain ⟨V, hV, hV'⟩ := hU i x hx
    exact ⟨V, hV, fun _ hl' ↦ δ_small _ hl' (van_mult hV')⟩
  | last =>
    obtain ⟨V, hV, hw⟩ := hl (g j x)
    exact ⟨g j ⁻¹' V, (hj.2.2.1.continuousAt (hj.1.mem_nhds hx)) hV,
      van_closed ha (fun _ hy _ hz _ hw' ↦ hw _ hy _ hz _ hw') ha0⟩

private abbrev FD (Z : Type) [TopologicalSpace Z] :=
  ∃ d, TopologyByExample.CoveringDimLe Z d

private theorem many [CompactSpace T] [CompactSpace R] [CompactSpace K]
    [Nonempty T] (ht : FD T) (hr : FD R) {D : Set T} {u : T → K}
    (hD : IsClosed D) (hu : ContinuousOn u D)
    {e : K → R} (he : Continuous e) {f : R → K} (hf : Function.LeftInverse f e)
    (hfc : ContinuousOn f (range e)) {z : R} (hz : z ∉ range e)
    {χ : K → K → Bit} (hl : LocalCocycle χ) (hn : ¬ ∃ b, ∀ x, BoundsAt b χ x)
    {p : K} {H : unitInterval × R → R} (hh : Continuous H)
    (h₀ : ∀ y, H (0, y) = e p) (h₁ : ∀ y, H (1, y) = y)
    (h : Fails D u χ) (n : ℕ) :
    ∃ (Z : Type) (_ : MetricSpace Z) (q : C(Z, T)), CompactSpace Z ∧ FD Z ∧
      Obstruction q D u n := by
  suffices ∃ (Z : Type) (_ : MetricSpace Z) (_ : CompactSpace Z) (_ : Nonempty Z)
      (q : C(Z, T)) (E : Fin (n + 1) → Set Z) (v : Fin (n + 1) → Z → K) (c : Co Z),
      FD Z ∧ Function.Injective E ∧ E 0 = q ⁻¹' D ∧ v 0 = u ∘ q ∧
      (∀ i, IsClosed (E i) ∧ ContinuousOn (v i) (E i)) ∧ Runs E v c by
    obtain ⟨Z, t, ht, _, q, E, v, c, hd, hi, he, hv, hc, hr⟩ := this
    exact ⟨Z, t, q, ht, hd, E, v, hi, he, hv, hc, hr.bad⟩
  induction n with
  | zero =>
    obtain ⟨c, hc⟩ := start hD hu hl h
    exact ⟨T, inferInstance, inferInstance, inferInstance, ⟨id, continuous_id⟩, _, _, c, ht,
      fun _ _ _ ↦ by omega, rfl, rfl, fun _ ↦ ⟨hD, hu⟩, hc⟩
  | succ n ih =>
    obtain ⟨Z, t, hZ, ⟨z₀⟩, q, E, v, c, ⟨d, hd⟩, hi, hE, hv, hc, ha⟩ := ih
    obtain ⟨b, hb⟩ := ha.step he hf hfc hl hn hh h₀ h₁
    obtain ⟨j, hj⟩ := hr
    refine ⟨Z × R, inferInstance, inferInstance, ⟨(z₀, z)⟩,
      ⟨q ∘ Prod.fst, q.continuous.comp continuous_fst⟩, _, _, b,
      ⟨_, CWComplexes.coveringDimLe_prod_compact hd hj⟩, ?_, ?_, ?_, ?_, hb⟩
    · have hne (i) : (Prod.fst : Z × R → Z) ⁻¹' E i ≠ Prod.snd ⁻¹' range e := by
        intro heq
        have h : (z₀, e p) ∈ (Prod.fst : Z × R → Z) ⁻¹' E i :=
          heq.symm ▸ (show (z₀, e p) ∈ (Prod.snd : Z × R → R) ⁻¹' range e from mem_range_self p)
        have h' : (z₀, z) ∈ (Prod.fst : Z × R → Z) ⁻¹' E i := h
        rw [heq] at h'
        exact hz h'
      intro i k hik
      cases i using Fin.lastCases <;> cases k using Fin.lastCases <;>
        simp only [Fin.snoc_last, Fin.snoc_castSucc] at hik
      · rfl
      · exact ((hne _) hik.symm).elim
      · exact ((hne _) hik).elim
      exact congrArg Fin.castSucc (hi (Set.preimage_injective.mpr
        (fun x ↦ ⟨(x, z), rfl⟩) hik))
    · rw [← Fin.castSucc_zero, Fin.snoc_castSucc, hE]
      rfl
    · rw [← Fin.castSucc_zero, Fin.snoc_castSucc, hv]
      rfl
    intro i
    cases i using Fin.lastCases with
    | last =>
      rw [Fin.snoc_last, Fin.snoc_last]
      exact ⟨(isCompact_range he).isClosed.preimage continuous_snd,
        hfc.comp continuous_snd.continuousOn fun _ hx ↦ hx⟩
    | cast i =>
      rw [Fin.snoc_castSucc, Fin.snoc_castSucc]
      exact ⟨(hc i).1.preimage continuous_fst,
        (hc i).2.comp continuous_fst.continuousOn fun _ hx ↦ hx⟩

end Local
/-! ## Winding of local cocycles on the circle and transport in families -/

section Circle

open Filter

private abbrev S := TopJoin Bool Bool

private def Split {Z : Type} [TopologicalSpace Z] (a : Z → Z → Bit) :=
  ∃ b, ∀ x, BoundsAt b a x

private def jump (i j : Bool) : ℤ := if i && j then 1 else 0

private noncomputable def valAt (j : Bool) (x : S) : ℤ := by
  classical
  exact if par x = 1 then 0 else -jump (left false x) j

private noncomputable def wind (x y : S) : ℤ :=
  valAt (right false x) y - valAt (right false x) x

private theorem wind_local : LocalCocycle wind := by
  intro x
  by_cases hx : par x = 1
  · have h₀ : par x ≠ 0 := hx ▸ one_ne_zero
    have h : ContinuousAt (right false) x :=
      (continuousOn_right false).continuousAt ((isOpen_ne.preimage continuous_par).mem_nhds h₀)
    refine ⟨right false ⁻¹' {right false x}, h ((isOpen_discrete _).mem_nhds (mem_singleton _)),
      fun y hy z hz w _ ↦ ?_⟩
    change right false y = _ at hy
    change right false z = _ at hz
    unfold wind
    rw [hy, hz]
    abel
  have h : {z : S | par z ≠ 1} ∈ 𝓝 x :=
    (isOpen_ne.preimage continuous_par).mem_nhds hx
  have hl : ContinuousAt (left false) x := (continuousOn_left false).continuousAt h
  let V := {z : S | par z ≠ 1} ∩ left false ⁻¹' {left false x}
  have hv : ∀ y ∈ V, ∀ z ∈ V, wind y z = 0 := fun y hy z hz ↦ by
    simp [wind, valAt, show par y ≠ 1 from hy.1, show par z ≠ 1 from hz.1,
      show left false y = _ from hy.2, show left false z = _ from hz.2]
  refine ⟨V, inter_mem h (hl ((isOpen_discrete _).mem_nhds (mem_singleton _))),
    fun y hy z hz w hw ↦ ?_⟩
  rw [hv _ hy _ hz, hv _ hz _ hw, hv _ hy _ hw, add_zero]

private theorem wind_edge (i j : Bool) (t : unitInterval) :
    BoundsAt (fun u ↦ if u = 1 then jump i j else 0)
      (fun u v ↦ wind (mk i j u) (mk i j v)) t := by
  classical
  by_cases h : t = 0
  · refine ⟨{u | u ≠ 1}, isOpen_ne.mem_nhds (h ▸ zero_ne_one), fun u hu v hv ↦ ?_⟩
    change u ≠ 1 at hu
    change v ≠ 1 at hv
    simp [wind, valAt, hu, hv, left_mk _ _ _ hu, left_mk _ _ _ hv]
  refine ⟨{u | u ≠ 0}, isOpen_ne.mem_nhds h, fun u hu v _ ↦ ?_⟩
  beta_reduce
  rw [wind, right_mk false i j hu]
  simp only [valAt, par_mk]
  by_cases hv : v = 1 <;> by_cases hu' : u = 1 <;>
    simp [hu', hv] <;> simp_all [left_mk]

private theorem from_edges {c : S → S → Bit} (hc : LocalCocycle c)
    (b : Bool → Bool → unitInterval → Bit)
    (hb : ∀ i j t, BoundsAt (b i j) (fun u v ↦ c (mk i j u) (mk i j v)) t)
    (h₀ : ∀ i j, b i j 0 = 0)
    (h₁ : b true true 1 - b true false 1 = b false true 1 - b false false 1) :
    Split c := by
  let B : S → Bit := Quot.lift (fun p ↦ b p.1 p.2.1 p.2.2 - b p.1 false 1) (by
    rintro ⟨i, j, t⟩ ⟨k, l, s⟩ (⟨h, h', h''⟩ | ⟨h, h', h''⟩)
    · simp only at h h' h''
      subst h h' h''
      simp [h₀]
    · simp only at h h' h''
      subst h h' h''
      cases i <;> cases k <;> cases j <;> simp [h₁])
  let π := fun p : Bool × Bool × unitInterval ↦ mk p.1 p.2.1 p.2.2
  have : MetrizableSpace S := JoinCoord.metrizableSpace
  have hπ : Continuous π := continuous_mk
  refine ⟨B, fun x ↦ hc.boundsAt ?_⟩
  let V := {y | c x y = B y - B x}
  obtain ⟨U, hU, hU'⟩ := exists_nhds_preimage_subset hπ.isClosedMap
    (x := x) (isOpen_interior (s := π ⁻¹' V)) (by
      rintro ⟨i, j, t⟩ (rfl : π _ = x)
      rw [mem_interior_iff_mem_nhds]
      have h : {u | c (mk i j t) (mk i j u) = b i j u - b i j t} ∈ 𝓝 t :=
        (hb i j t).eventually
      filter_upwards [continuous_fst.continuousAt
        ((isOpen_discrete _).mem_nhds (mem_singleton i)),
        (continuous_fst.comp continuous_snd).continuousAt
          ((isOpen_discrete _).mem_nhds (mem_singleton j)),
        (continuous_snd.comp continuous_snd).continuousAt h] with ⟨k, l, u⟩ hk hl hu
      change k = i at hk
      change l = j at hl
      subst k l
      change c (mk i j t) (mk i j u) = (b i j u - b i false 1) - (b i j t - b i false 1)
      rw [sub_sub_sub_cancel_right]
      exact hu)
  refine mem_of_superset hU fun y hy ↦ ?_
  obtain ⟨i, j, t, rfl⟩ := exists_mk y
  exact (show (i, j, t) ∈ π ⁻¹' V from interior_subset (hU' (show (i, j, t) ∈ π ⁻¹' U from hy)))

private theorem sub_local {Z : Type} [TopologicalSpace Z] {c d : Z → Z → Bit}
    (hc : LocalCocycle c) (hd : LocalCocycle d) : LocalCocycle (fun x y ↦ c x y - d x y) := by
  intro x
  obtain ⟨U, hU, hu⟩ := hc x
  obtain ⟨V, hV, hv⟩ := hd x
  refine ⟨U ∩ V, inter_mem hU hV, fun y hy z hz w hw ↦ ?_⟩
  beta_reduce
  linear_combination (norm := abel) hu _ hy.1 _ hz.1 _ hw.1 - hv _ hy.2 _ hz.2 _ hw.2

private theorem mod_wind : LocalCocycle (fun x y ↦ (wind x y : Bit)) := by
  intro x
  obtain ⟨U, hU, hu⟩ := wind_local x
  exact ⟨U, hU, fun y hy z hz w hw ↦ by beta_reduce; rw [← Int.cast_add, hu _ hy _ hz _ hw]⟩

private theorem correct_circle {c : S → S → Bit} (hc : LocalCocycle c) (hn : ¬Split c) :
    Split (fun x y ↦ c x y - (wind x y : Bit)) := by
  have he (i j : Bool) : Continuous (mk i j) :=
    continuous_mk.comp (f := fun t ↦ (i, j, t)) (by fun_prop)
  choose b hb using fun i j ↦ acyclic_of_convex (A := Bit) isCompact_Icc
    (convex_Icc (0 : ℝ) 1) _ (hc.comp (he i j))
  let a := fun i j t ↦ b i j t - b i j 0
  have ha (i j t) : BoundsAt (a i j) (fun u v ↦ c (mk i j u) (mk i j v)) t :=
    (hc.comp (he i j)).boundsAt (by
      filter_upwards [(hb i j t).eventually] with u hu
      simpa [a] using hu)
  have h₀ (i j) : a i j 0 = 0 := by simp [a]
  have h₁ : a true true 1 - a true false 1 ≠ a false true 1 - a false false 1 :=
    fun h ↦ hn (from_edges hc a ha h₀ h)
  have h : LocalCocycle (fun x y ↦ c x y - (wind x y : Bit)) := sub_local hc mod_wind
  refine from_edges h (fun i j t ↦ a i j t - ((if t = 1 then jump i j else 0 : ℤ) : Bit))
    (fun i j t ↦ (h.comp (he i j)).boundsAt ?_) (by simp [h₀]) ?_
  · filter_upwards [(ha i j t).eventually, (wind_edge i j t).eventually] with u hu hw
    beta_reduce at *
    rw [hu, hw, Int.cast_sub]
    abel
  simp only [ite_true, jump, Bool.true_and, Bool.false_and, Bool.false_eq_true, ite_false,
    Int.cast_one, Int.cast_zero, sub_zero]
  suffices ∀ a b c d : Bit, a - b ≠ c - d → a - 1 - b = c - d from this _ _ _ _ h₁
  decide

section Family

variable {Z W : Type} [MetricSpace Z] [CompactSpace Z] [TopologicalSpace W]
    {a : W → W → Bit}

private theorem near_product (ha : LocalCocycle a) {f : Z × S → W} (hf : Continuous f) :
    ∀ x, ∀ᶠ y in 𝓝 x, ∀ s, ∀ᶠ t in 𝓝 s,
      a (f (x, s)) (f (x, t)) + a (f (x, t)) (f (y, t)) =
      a (f (x, s)) (f (y, s)) + a (f (y, s)) (f (y, t)) := by
  let _ : MetrizableSpace S := JoinCoord.metrizableSpace
  let _ : MetricSpace S := metrizableSpaceMetric S
  obtain ⟨r, hr, hv⟩ := vanish_small ha isClosed_univ hf.continuousOn
  intro x
  filter_upwards [Metric.ball_mem_nhds x hr] with y hy
  intro s
  filter_upwards [Metric.ball_mem_nhds s hr] with t ht
  let V := ({x, y} : Set Z) ×ˢ ({s, t} : Set S)
  have hpair {T : Type} [MetricSpace T] (u v : T) (h : v ∈ Metric.ball u r) :
      Tiny r {u, v} := by
    rw [Metric.mem_ball] at h
    rintro _ (rfl | rfl) _ (rfl | rfl) <;>
      first | exact h | exact (dist_comm _ _).trans_lt h | simpa using hr
  have hV : Tiny r V := fun u hu v hv ↦ by
    rw [Prod.dist_eq]
    exact max_lt (hpair x y hy _ hu.1 _ hv.1) (hpair s t ht _ hu.2 _ hv.2)
  have h := hv V (subset_univ _) hV
  exact (h (x,s) (by simp [V]) (x,t) (by simp [V]) (y,t) (by simp [V])).trans
    (h (x,s) (by simp [V]) (y,s) (by simp [V]) (y,t) (by simp [V])).symm

private theorem local_split (ha : LocalCocycle a) {f : Z × S → W} (hf : Continuous f) :
    ∀ x, ∀ᶠ y in 𝓝 x, Split (fun s t ↦ a (f (x, s)) (f (x, t))) ↔
      Split (fun s t ↦ a (f (y, s)) (f (y, t))) := by
  have h (x : Z) : LocalCocycle (fun s t ↦ a (f (x, s)) (f (x, t))) :=
    ha.comp (hf.comp (continuous_const.prodMk continuous_id))
  intro x
  filter_upwards [near_product ha hf x] with y hy
  constructor
  · rintro ⟨b, hb⟩
    refine ⟨fun t ↦ b t + a (f (x, t)) (f (y, t)), fun s ↦ (h y).boundsAt ?_⟩
    filter_upwards [hy s, (hb s).eventually] with t h1 h2
    beta_reduce at *
    linear_combination (norm := abel) h2 - h1
  rintro ⟨b, hb⟩
  refine ⟨fun t ↦ b t - a (f (x, t)) (f (y, t)), fun s ↦ (h x).boundsAt ?_⟩
  filter_upwards [hy s, (hb s).eventually] with t h1 h2
  beta_reduce at *
  linear_combination (norm := abel) h2 + h1

private theorem vary (ha : LocalCocycle a) {f : Z × S → W} (hf : Continuous f)
    (h : ∀ x, Split (fun s t ↦ a (f (x, s)) (f (x, t))))
    {u : Z → S} (hu : Continuous u) (s₀ : S) :
    ∃ b : Z → Bit, ∀ x, ∀ᶠ y in 𝓝 x,
      a (f (x, s₀)) (f (y, s₀)) - a (f (x, u x)) (f (y, u y)) = b y - b x := by
  choose B hB using h
  refine ⟨fun x ↦ B x s₀ - B x (u x), fun x ↦ ?_⟩
  obtain ⟨V, hV, hv⟩ := ha (f (x, u x))
  have ht : Continuous (fun y ↦ f (y, u y)) := hf.comp (continuous_id.prodMk hu)
  have hs : Continuous (fun y ↦ f (x, u y)) := hf.comp (continuous_const.prodMk hu)
  filter_upwards [near_product ha hf x, ht.continuousAt hV, hs.continuousAt hV,
    hu.continuousAt (hB x (u x)).eventually] with y hy hy' hy'' hb
  let g := fun t ↦ B y t - B x t - a (f (x, t)) (f (y, t))
  have he : g s₀ = g (u y) := by
    refine eq_of_locally isPreconnected_univ (f := g) (fun s _ ↦ ?_) (mem_univ _) (mem_univ _)
    refine Filter.Eventually.filter_mono nhdsWithin_le_nhds ?_
    filter_upwards [hy s, (hB x s).eventually, (hB y s).eventually] with t ht h₁ h₂
    unfold g
    beta_reduce at *
    linear_combination (norm := abel) h₁ - h₂ - ht
  have hm := hv _ (mem_of_mem_nhds hV) _ hy'' _ hy'
  unfold g at he
  change a (f (x, u x)) (f (x, u y)) = B x (u y) - B x (u x) at hb
  linear_combination (norm := abel) hm - hb - he

end Family

end Circle

/-! ## Vanishing of integral two-dimensional cohomology on a contractible compactum -/

section Integer

open Filter

variable {R : Type} [MetricSpace R] [CompactSpace R]

private def Two (k : R → R → R → ℤ) : Prop :=
  ∀ x, ∃ V ∈ 𝓝 x, ∀ a ∈ V, ∀ b ∈ V, ∀ c ∈ V, ∀ d ∈ V,
    k b c d - k a c d + k a b d - k a b c = 0

private theorem two_exact {p : R} {H : unitInterval × R → R} (hh : Continuous H)
    (h₀ : ∀ y, H (0, y) = p) (h₁ : ∀ y, H (1, y) = y)
    {k : R → R → R → ℤ} (hk : Two k) (h0 : k p p p = 0) :
    ∃ b : R → R → ℤ, ∀ x, ∃ V ∈ 𝓝 x, ∀ a ∈ V, ∀ c ∈ V, ∀ d ∈ V,
      b a c + b c d - b a d = k a c d := by
  choose V hV hv using hk
  obtain ⟨r, hr, hb⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (c := fun x ↦ interior (V x)) (fun _ ↦ isOpen_interior)
    fun x _ ↦ mem_iUnion.2 ⟨x, mem_interior_iff_mem_nhds.2 (hV x)⟩
  obtain ⟨ε, he, he'⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hh) r hr
  let f := fun t x ↦ H (t, x)
  let W := {t | ∃ b : R → R → ℤ, ∀ x y z, dist x y < ε → dist x z < ε →
    b x y + b y z - b x z = k (f t x) (f t y) (f t z)}
  have hs (t u) (htu : dist t u < ε) (hw : t ∈ W) : u ∈ W := by
    obtain ⟨b, hb'⟩ := hw
    refine ⟨fun x y ↦ b x y + (k (f t x) (f u x) (f u y) - k (f t x) (f t y) (f u y)),
      fun x y z hy hz ↦ ?_⟩
    obtain ⟨i, hi⟩ := hb (f t x) (mem_univ _)
    have hm (v w) (h : dist t v < ε) (h' : dist x w < ε) : f v w ∈ V i := by
      refine interior_subset (hi (Metric.mem_ball.2 ?_))
      rw [dist_comm]
      exact he' (by rw [Prod.dist_eq]; exact max_lt h h')
    have h₁ := hm t x (by rwa [dist_self]) (by rwa [dist_self])
    have h₂ := hm t y (by rwa [dist_self]) hy
    have h₃ := hm t z (by rwa [dist_self]) hz
    have h₄ := hm u x htu (by rwa [dist_self])
    have h₅ := hm u y htu hy
    have h₆ := hm u z htu hz
    beta_reduce
    linear_combination (norm := abel) hb' _ _ _ hy hz - hv i _ h₁ _ h₄ _ h₅ _ h₆ +
      hv i _ h₁ _ h₂ _ h₅ _ h₆ - hv i _ h₁ _ h₂ _ h₃ _ h₆
  have hW : IsClopen W := by
    constructor
    · rw [← isOpen_compl_iff, Metric.isOpen_iff]
      exact fun t ht ↦ ⟨ε, he, fun u hu hu' ↦ ht (hs u t hu hu')⟩
    rw [Metric.isOpen_iff]
    exact fun t ht ↦ ⟨ε, he, fun u hu ↦ hs t u (by rwa [dist_comm]) ht⟩
  have hzero : 0 ∈ W := ⟨fun _ _ ↦ 0, by simp [f, h₀, h0]⟩
  obtain ⟨b, h⟩ := (show 1 ∈ W from (hW.eq_univ ⟨0, hzero⟩).symm.subset (mem_univ _))
  refine ⟨b, fun x ↦ ⟨Metric.ball x (ε / 2), Metric.ball_mem_nhds _ (by positivity),
    fun a ha c hc d hd ↦ ?_⟩⟩
  have hdist (z) (hz : z ∈ Metric.ball x (ε / 2)) : dist a z < ε := by
    rw [Metric.mem_ball] at ha hz
    linarith [dist_triangle_right a z x]
  simpa only [f, h₁] using h a c d (hdist _ hc) (hdist _ hd)

end Integer

/-! ## Simultaneous solutions of the circle problems -/

section Graph

open Filter

private local instance : MetrizableSpace S := JoinCoord.metrizableSpace
private noncomputable local instance : MetricSpace S := metrizableSpaceMetric S
private local instance : Nonempty S := ⟨mk true true 0⟩

variable {n : ℕ} {R : Type} [MetricSpace R]
  {O : Fin n → Set R} {u : Fin n → R → S}

private abbrev Graph (O : Fin n → Set R) (u : Fin n → R → S) :=
  {w : R × (Fin n → S) // ∀ i, w.1 ∈ O i → w.2 i = u i w.1}

private def proj (w : Graph O u) := w.val.1

private def axis (i : Fin n) (w : Graph O u) := w.val.2 i

private theorem proj_cont : Continuous (proj : Graph O u → R) :=
  continuous_fst.comp continuous_subtypeVal

private theorem axis_cont (i) : Continuous (axis i : Graph O u → S) :=
  (continuous_apply _).comp (continuous_snd.comp continuous_subtypeVal)

private theorem graph_compact [CompactSpace R]
    (ho : ∀ i, IsOpen (O i)) (hu : ∀ i, ContinuousOn (u i) (O i)) :
    CompactSpace (Graph O u) := by
  change CompactSpace ({w : R × (Fin n → S) | ∀ i, w.1 ∈ O i → w.2 i = u i w.1} : Set _)
  apply isCompact_iff_compactSpace.1
  apply IsClosed.isCompact
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro p hp
  change ¬ ∀ i, p.1 ∈ O i → p.2 i = u i p.1 at hp
  push Not at hp
  obtain ⟨i, hi, hn⟩ := hp
  have hc : ContinuousAt (fun x : R × (Fin n → S) ↦ u i x.1) p :=
    ((hu i).continuousAt ((ho i).mem_nhds hi)).comp continuous_fst.continuousAt
  have hc' : ContinuousAt (fun x : R × (Fin n → S) ↦ x.2 i) p :=
    ((continuous_apply i).comp continuous_snd).continuousAt
  have hm : ∀ᶠ z : R × (Fin n → S) in 𝓝 p, z.2 i ≠ u i z.1 :=
    (hc'.prodMk_nhds hc) (isOpen_ne_fun continuous_fst continuous_snd |>.mem_nhds hn)
  filter_upwards [hm, continuous_fst.continuousAt
    ((ho i).mem_nhds hi)] with z hz hz' using fun h ↦ hz (h i hz')

private def sec (O : Fin n → Set R) (u : Fin n → R → S) (x : R) : Graph O u :=
  ⟨(x, fun i ↦ u i x), fun _ _ ↦ rfl⟩

private noncomputable def fill (O : Fin n → Set R) (u : Fin n → R → S) (x : R)
    (t : Fin n → S) : Graph O u := by
  classical
  exact ⟨(x, fun i ↦ if x ∈ O i then u i x else t i), fun i h ↦ ite_eq_left h⟩

private theorem fill_cont (x : R) : Continuous (fill O u x) := by
  classical
  apply Continuous.subtype_mk
  refine continuous_const.prodMk (continuous_pi fun i ↦ ?_)
  by_cases h : x ∈ O i
  · simp only [h, ite_true]
    exact continuous_const
  simp only [h, ite_false]
  exact continuous_apply _

omit [MetricSpace R] in
private theorem fill_eq {x : R} {w : Graph O u} (hw : proj w = x) :
    fill O u x w.val.2 = w := by
  classical
  subst x
  refine Subtype.ext (Prod.ext rfl (funext fun i ↦ ?_))
  exact ite_eq_right_iff.2 fun h ↦ (w.property i h).symm

omit [MetricSpace R] in
private theorem fill_range (x : R) : range (fill O u x) = proj ⁻¹' {x} := by
  ext w
  exact ⟨by rintro ⟨t, rfl⟩; rfl, fun h ↦ ⟨_, fill_eq h⟩⟩

private theorem connected_fib (x : R) :
    IsPreconnected ((proj : Graph O u → R) ⁻¹' {x}) := by
  rw [← fill_range]
  exact isPreconnected_range (fill_cont _)

private abbrev Free (O : Fin n → Set R) (u : Fin n → R → S) (i : Fin n) :=
  {w : Graph O u // proj w ∉ O i}

private def changeAt (i : Fin n) (p : Free O u i × S) : Graph O u :=
  ⟨(proj p.1.val, Function.update p.1.val.val.2 i p.2), fun j h ↦ by
    have hji : j ≠ i := by rintro rfl; exact p.1.property h
    simp only [Function.update_of_ne hji]
    exact p.1.val.property j h⟩

private theorem change_cont (i : Fin n) : Continuous (changeAt (O := O) (u := u) i) := by
  apply Continuous.subtype_mk
  refine (proj_cont.comp (continuous_subtypeVal.comp continuous_fst)).prodMk
    (continuous_pi fun j ↦ ?_)
  by_cases h : j = i
  · subst j
    simp only [Function.update_self]
    exact continuous_snd
  simp only [Function.update_of_ne h]
  exact (axis_cont j).comp (continuous_subtypeVal.comp continuous_fst)

variable [CompactSpace R] [CompactSpace (Graph O u)]

private def track (i : Fin n) (a : Graph O u → Graph O u → Bit) (y : Free O u i) :=
  fun s t ↦ a (changeAt i (y, s)) (changeAt i (y, t))

omit [CompactSpace R] in
private theorem weights (i : Fin n) (ho : IsOpen (O i))
    {P : Set R} (hP : IsClosed P) {a : Graph O u → Graph O u → Bit} (ha : LocalCocycle a)
    (he : ∀ x ∈ P, ∀ y : Graph O u, proj y = x →
      ∀ᶠ z in 𝓝[proj ⁻¹' P] y, proj z = x → a y z = 0) :
    ∃ w : R → ℤ, EqOn w (fun _ ↦ 0) P ∧
      (∀ x ∉ O i, ∀ᶠ y in 𝓝 x, w y = w x) ∧
      ∀ y : Free O u i, Split (fun s t ↦ track i a y s t - ↑(w (proj y.val) * wind s t)) := by
  classical
  have hcl : IsClosed {y : Graph O u | proj y ∉ O i} := ho.isClosed_compl.preimage proj_cont
  have : CompactSpace (Free O u i) := isCompact_iff_compactSpace.1 hcl.isCompact
  let A := {y : Free O u i | Split (track i a y)}
  have hA : IsClopen A := by
    have h : ∀ y, ∀ᶠ z in 𝓝 y, y ∈ A ↔ z ∈ A := local_split ha (change_cont i)
    constructor
    · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro y hy
      filter_upwards [h y] with z hz using fun h ↦ hy (hz.2 h)
    rw [isOpen_iff_mem_nhds]
    intro y hy
    filter_upwards [h y] with z hz using hz.1 hy
  let π := fun y : Free O u i ↦ proj y.val
  have hp : Continuous π := proj_cont.comp continuous_subtypeVal
  have hun (x : R) (hx : x ∉ O i) : IsPreconnected (π ⁻¹' {x}) := by
    let φ : (Fin n → S) → Free O u i := fun t ↦ ⟨fill O u x t, hx⟩
    have hφ : Continuous φ := (fill_cont x).subtype_mk _
    have h : π ⁻¹' {x} = range φ := by
      ext y
      exact ⟨fun h ↦ ⟨_, Subtype.ext (fill_eq (w := y.val) h)⟩, by rintro ⟨t, rfl⟩; rfl⟩
    rw [h]
    exact isPreconnected_range hφ
  have hd : Disjoint (π '' Aᶜ) (P ∪ π '' A) := by
    rw [disjoint_left]
    rintro _ ⟨y, hy, rfl⟩ (hx | ⟨z, hz, hz'⟩)
    · refine hy ⟨fun _ ↦ 0, fun s ↦ (ha.comp ((change_cont i).comp
        (f := fun t ↦ (y, t)) (by fun_prop))).boundsAt ?_⟩
      have hc : Continuous (fun t ↦ changeAt i (y, t)) :=
        (change_cont i).comp (continuous_const.prodMk continuous_id)
      have hm : MapsTo (fun t ↦ changeAt i (y, t)) univ (proj ⁻¹' P) := fun _ _ ↦ hx
      have ht := (hc.continuousWithinAt.tendsto_nhdsWithin hm (x := s))
      rw [nhdsWithin_univ] at ht
      filter_upwards [ht.eventually (he _ hx _ rfl)] with t ht
      exact (ht rfl).trans (sub_self _).symm
    have h : y ∈ A ↔ z ∈ A := Iff.of_eq (eq_of_locally (hun _ y.property)
      (f := fun w ↦ w ∈ A) (fun w _ ↦ ((local_split ha (change_cont i) w).mono
        fun _ h ↦ propext h.symm).filter_mono nhdsWithin_le_nhds) (show π y = _ from rfl) hz')
    exact hy (h.2 hz)
  obtain ⟨V, W, hv, hw, hV, hW, hdis⟩ := normal_separation
    (hp.isClosedMap _ hA.isOpen.isClosed_compl)
    (hP.union (hp.isClosedMap _ hA.isClosed)) hd
  let w := fun x ↦ if x ∈ V then (1 : ℤ) else 0
  have hw0 : ∀ x ∈ W, w x = 0 := fun x hx ↦ ite_eq_right (disjoint_right.1 hdis hx)
  refine ⟨w, fun x hx ↦ hw0 x (hW (Or.inl hx)), fun x hx ↦ ?_, fun y ↦ ?_⟩
  · let y : Free O u i := ⟨sec O u x, hx⟩
    by_cases hy : y ∈ A
    · have h : x ∈ W := hW (Or.inr ⟨y, hy, rfl⟩)
      filter_upwards [hw.mem_nhds h] with z hz using (hw0 _ hz).trans (hw0 _ h).symm
    have h : x ∈ V := hV ⟨y, hy, rfl⟩
    filter_upwards [hv.mem_nhds h] with z hz using (ite_eq_left hz).trans (ite_eq_left h).symm
  by_cases hy : y ∈ A
  · have h : w (proj y.val) = 0 := hw0 _ (hW (Or.inr ⟨y, hy, rfl⟩))
    simpa only [h, zero_mul, Int.cast_zero, sub_zero] using! (show Split (track i a y) from hy)
  have h : w (proj y.val) = 1 := ite_eq_left (hV ⟨y, hy, rfl⟩)
  simp only [h, one_mul]
  exact correct_circle (ha.comp ((change_cont i).comp (f := fun t ↦ (y, t)) (by fun_prop))) hy

private noncomputable def defect (u : Fin n → R → S) (w : Fin n → R → ℤ) (x y z : R) :=
  ∑ i, (w i y - w i x) * wind (u i y) (u i z)

private noncomputable def rough (w : Fin n → R → ℤ) (x y : Graph O u) :=
  ∑ i, w i (proj x) * wind (axis i x) (axis i y)

omit [CompactSpace R] [CompactSpace (Graph O u)] in
private theorem defect_local (ho : ∀ i, IsOpen (O i)) (hu : ∀ i, ContinuousOn (u i) (O i))
    {w : Fin n → R → ℤ} (hw : ∀ i x, x ∉ O i → ∀ᶠ y in 𝓝 x, w i y = w i x) :
    Two (defect u w) := by
  intro x
  have h (i) : ∃ U ∈ 𝓝 x, ∀ a ∈ U, ∀ b ∈ U, ∀ c ∈ U, ∀ d ∈ U,
      (w i c - w i b) * wind (u i c) (u i d) - (w i c - w i a) * wind (u i c) (u i d) +
      (w i b - w i a) * wind (u i b) (u i d) - (w i b - w i a) * wind (u i b) (u i c) = 0 := by
    by_cases hx : x ∈ O i
    · obtain ⟨V, hV, hv⟩ := wind_local (u i x)
      refine ⟨u i ⁻¹' V, ((hu i).continuousAt ((ho i).mem_nhds hx)) hV,
        fun a _ b hb c hc d hd ↦ ?_⟩
      rw [← hv _ hb _ hc _ hd]
      ring
    refine ⟨{z | w i z = w i x}, hw i x hx, fun a ha b hb c hc d _ ↦ ?_⟩
    simp [show w i a = _ from ha, show w i b = _ from hb, show w i c = _ from hc]
  choose U hU h using h
  refine ⟨⋂ i, U i, iInter_mem.2 hU, fun a ha b hb c hc d hd ↦ ?_⟩
  simp only [defect, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  exact Finset.sum_eq_zero fun i _ ↦ h i _ (mem_iInter.1 ha i) _ (mem_iInter.1 hb i)
    _ (mem_iInter.1 hc i) _ (mem_iInter.1 hd i)

omit [CompactSpace R] [CompactSpace (Graph O u)] in
private theorem rough_local (ho : ∀ i, IsOpen (O i))
    {w : Fin n → R → ℤ} (hw : ∀ i x, x ∉ O i → ∀ᶠ y in 𝓝 x, w i y = w i x)
    (p : Graph O u) :
    ∃ U ∈ 𝓝 p, ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U,
      rough w x y + rough w y z - rough w x z = defect u w (proj x) (proj y) (proj z) := by
  have h (i) : ∃ U ∈ 𝓝 p, ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U,
      w i (proj x) * wind (axis i x) (axis i y) + w i (proj y) * wind (axis i y) (axis i z) -
      w i (proj x) * wind (axis i x) (axis i z) =
      (w i (proj y) - w i (proj x)) * wind (u i (proj y)) (u i (proj z)) := by
    obtain ⟨V, hV, hv⟩ := (wind_local.comp (axis_cont i)) p
    by_cases hi : proj p ∈ O i
    · refine ⟨V ∩ proj ⁻¹' O i, inter_mem hV (proj_cont.continuousAt ((ho i).mem_nhds hi)),
        fun x hx y hy z hz ↦ ?_⟩
      have h := hv _ hx.1 _ hy.1 _ hz.1
      beta_reduce at h
      rw [← h, show axis i y = u i (proj y) from y.property i hy.2,
        show axis i z = u i (proj z) from z.property i hz.2]
      ring
    refine ⟨V ∩ proj ⁻¹' {t | w i t = w i (proj p)},
      inter_mem hV (proj_cont.continuousAt (hw i _ hi)), fun x hx y hy z hz ↦ ?_⟩
    have h := hv _ hx.1 _ hy.1 _ hz.1
    beta_reduce at h
    rw [← h, show w i (proj x) = _ from hx.2, show w i (proj y) = _ from hy.2]
    ring
  choose U hU h using h
  refine ⟨⋂ i, U i, iInter_mem.2 hU, fun x hx y hy z hz ↦ ?_⟩
  simp only [rough, defect, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ ↦ h i _ (mem_iInter.1 hx i) _ (mem_iInter.1 hy i)
    _ (mem_iInter.1 hz i)

omit [CompactSpace R] [CompactSpace (Graph O u)] in
private theorem split_fiber {a : Graph O u → Graph O u → Bit}
    (ha : LocalCocycle a) (h : ∀ i (y : Free O u i), Split (track i a y)) (x : R) :
    Split (fun s t ↦ a (fill O u x s) (fill O u x t)) := by
  classical
  let d := mk true true 0
  let L := Fin n → S
  let mask := fun (J : Finset (Fin n)) (s : L) (i : Fin n) ↦ if i ∈ J then s i else d
  have hc (J) : Continuous (mask J) := by
    refine continuous_pi fun i ↦ ?_
    by_cases hi : i ∈ J
    · simpa [mask, hi] using (continuous_apply i : Continuous (fun s : L ↦ s i))
    simp [mask, hi, continuous_const]
  let Q := fun J s ↦ fill O u x (mask J s)
  have hs (J) : Split (fun s t ↦ a (Q J s) (Q J t)) := by
    induction J using Finset.induction_on with
    | empty =>
      refine ⟨fun _ ↦ 0, fun s ↦ ⟨univ, univ_mem, fun y _ z _ ↦ ?_⟩⟩
      simp [Q, mask, ha.self]
    | @insert i J hi ih =>
      let f := fun p : L × S ↦ fill O u x (Function.update (mask J p.1) i p.2)
      have hf : Continuous f := by
        refine (fill_cont x).comp (continuous_pi fun j ↦ ?_)
        by_cases hj : j = i
        · subst j
          simp only [Function.update_self]
          exact continuous_snd
        simp only [Function.update_of_ne hj]
        exact (continuous_apply j).comp ((hc J).comp continuous_fst)
      have hf₀ (s) : f (s, d) = Q J s := by
        unfold f Q
        congr 1
        exact Function.update_eq_self_iff.2 (by simp [mask, hi])
      have hf₁ (s) : f (s, s i) = Q (insert i J) s := by
        unfold f Q
        congr 1
        funext j
        by_cases hj : j = i
        · simp [hj, mask]
        simp [mask, hj]
      have hS (s) : Split (fun v w ↦ a (f (s, v)) (f (s, w))) := by
        by_cases hx : x ∈ O i
        · have he (t) : f (s, t) = Q J s := by
            refine Subtype.ext (Prod.ext rfl (funext fun j ↦ ?_))
            by_cases hj : j = i
            · simp [f, Q, fill, hx, hj]
            simp [f, Q, fill, hj]
          refine ⟨fun _ ↦ 0, fun v ↦ ⟨univ, univ_mem, fun y _ z _ ↦ ?_⟩⟩
          simp [he, ha.self]
        let y : Free O u i := ⟨Q J s, hx⟩
        have he (t) : f (s, t) = changeAt i (y, t) := by
          refine Subtype.ext (Prod.ext rfl (funext fun j ↦ ?_))
          by_cases hj : j = i
          · simp [f, fill, hx, hj, changeAt]
          simp [f, Q, fill, hj, changeAt, y]
        simpa only [he, track] using! h i y
      obtain ⟨b, hb⟩ := vary ha hf hS (continuous_apply i) d
      obtain ⟨g, hg⟩ := ih
      refine ⟨fun s ↦ g s - b s, fun s ↦
        (ha.comp ((fill_cont x).comp (hc (insert i J)))).boundsAt ?_⟩
      filter_upwards [hb s, (hg s).eventually] with t ht ht'
      change a (Q (insert i J) s) (Q (insert i J) t) = g t - b t - (g s - b s)
      simp only [hf₀, hf₁] at ht
      linear_combination (norm := abel) ht' - ht
  simpa [Q, mask] using hs Finset.univ

omit [CompactSpace R] in
private theorem split_near {a : Graph O u → Graph O u → Bit} (ha : LocalCocycle a)
    (h : ∀ i (y : Free O u i), Split (track i a y)) (x : R) :
    ∃ V ∈ 𝓝 x, ∃ b, ∀ y ∈ proj ⁻¹' V, BoundsAt b a y := by
  obtain ⟨b, hb⟩ := split_fiber ha h x
  let r := fun y : Graph O u ↦ fill O u x y.val.2
  have hr : Continuous r := (fill_cont x).comp (continuous_snd.comp continuous_subtypeVal)
  let B := fun y : Graph O u ↦ b y.val.2 + a (r y) y
  obtain ⟨V, hV, hv⟩ := exists_nhds_preimage_subset proj_cont.isClosedMap
    (x := x) (Modification.isOpen_boundsAt B a) (by
      intro y hy
      have he : r y = y := fill_eq hy
      obtain ⟨U, hU, hu⟩ := ha y
      have h' : r ⁻¹' U ∈ 𝓝 y := hr.continuousAt (by rwa [he])
      refine ha.boundsAt ?_
      filter_upwards [hU, h', (continuous_snd.comp continuous_subtypeVal).continuousAt
        (hb y.val.2).eventually] with z hz hz' hz''
      change a (r y) (r z) = b z.val.2 - b y.val.2 at hz''
      rw [he] at hz''
      unfold B
      rw [he, ha.self, add_zero, ← hu y (mem_of_mem_nhds hU) _ hz' _ hz, hz'']
      abel)
  exact ⟨V, hV, B, fun _ hy ↦ hv hy⟩

private theorem corrected (ho : ∀ i, IsOpen (O i))
    {a : Graph O u → Graph O u → Bit} (ha : LocalCocycle a)
    {w : Fin n → R → ℤ} (hw : ∀ i x, x ∉ O i → ∀ᶠ y in 𝓝 x, w i y = w i x)
    (hS : ∀ i (y : Free O u i),
      Split (fun s t ↦ track i a y s t - ↑(w i (proj y.val) * wind s t)))
    {b : R → R → ℤ} (hb : ∀ x, ∃ V ∈ 𝓝 x, ∀ a ∈ V, ∀ c ∈ V, ∀ d ∈ V,
      b a c + b c d - b a d = defect u w a c d)
    (hR : Acyclic Bit R) :
    Split (fun x y ↦ a x y - ↑(rough w x y - b (proj x) (proj y))) := by
  let c := fun x y : Graph O u ↦ a x y - (↑(rough w x y - b (proj x) (proj y)) : Bit)
  have hc : LocalCocycle c := by
    refine sub_local ha fun p ↦ ?_
    obtain ⟨U, hU, hu⟩ := rough_local ho hw p
    obtain ⟨V, hV, hv⟩ := hb (proj p)
    refine ⟨U ∩ proj ⁻¹' V, inter_mem hU (proj_cont.continuousAt hV),
      fun x hx y hy z hz ↦ ?_⟩
    rw [← Int.cast_add]
    apply congrArg (Int.cast : ℤ → Bit)
    linear_combination (norm := abel) hu _ hx.1 _ hy.1 _ hz.1 - hv _ hx.2 _ hy.2 _ hz.2
  refine exists_boundsAt_of_descent proj_cont proj_cont.isClosedMap (fun x ↦ ⟨sec O u x, rfl⟩)
    connected_fib hR (c := c) (split_near hc ?_)
  intro i y
  suffices track i c y = (fun s t ↦ track i a y s t - ↑(w i (proj y.val) * wind s t)) by
    rw [this]
    exact hS i y
  funext s t
  have h0 (x) : b x x = 0 := by
    obtain ⟨V, hV, hv⟩ := hb x
    have hx := mem_of_mem_nhds hV
    simpa [defect] using hv x hx x hx x hx
  have he : rough w (changeAt i (y, s)) (changeAt i (y, t)) = w i (proj y.val) * wind s t := by
    unfold rough
    rw [Finset.sum_eq_single i]
    · simp [changeAt, axis, proj]
    · intro j _ hj
      simp [changeAt, axis, hj, wind_local.self]
    simp
  simp only [track, c, he, show ∀ z, proj (changeAt i (y, z)) = proj y.val from fun _ ↦ rfl,
    h0, sub_zero]

private theorem graph_fails {K : Type} [TopologicalSpace K] [CompactSpace K]
    (ho : ∀ i, IsOpen (O i)) (hu : ∀ i, ContinuousOn (u i) (O i))
    (hR : Acyclic Bit R) (hK : Acyclic ℤ K)
    {e : K → R} (he : Continuous e) {f : R → K} (hf : Function.LeftInverse f e)
    {χ : K → K → Bit} (hl : LocalCocycle χ) (hn : ¬ ∃ b, ∀ x, BoundsAt b χ x)
    {p : K} {H : unitInterval × R → R} (hh : Continuous H)
    (h₀ : ∀ y, H (0, y) = e p) (h₁ : ∀ y, H (1, y) = y) :
    Fails ((proj : Graph O u → R) ⁻¹' range e) (f ∘ proj) χ := by
  classical
  rintro ⟨a, ha, heq⟩
  have hp := (isCompact_range he).isClosed
  choose w hwp hw hS using fun i ↦ weights (u := u) i (ho i) hp ha (by
    intro x hx y hy
    filter_upwards [heq y (show proj y ∈ range e from hy.symm ▸ hx)] with z hz hz'
    simpa only [Function.comp_apply, hy, hz', hl.self] using hz)
  obtain ⟨b, hb⟩ := two_exact hh h₀ h₁ (defect_local ho hu hw) (by simp [defect])
  obtain ⟨B, hB⟩ := corrected ho ha hw hS hb hR
  obtain ⟨d, hd⟩ := hK (fun x y ↦ b (e x) (e y)) (by
    intro x
    obtain ⟨V, hV, hv⟩ := hb (e x)
    refine ⟨e ⁻¹' V, he.continuousAt hV, fun y hy z hz t ht ↦ ?_⟩
    exact sub_eq_zero.1 ((hv _ hy _ hz _ ht).trans (by
      simp [defect, fun i x ↦ show w i (e x) = 0 from hwp i (mem_range_self x)])))
  let P : Set (Graph O u) := proj ⁻¹' range e
  let g := fun y : Graph O u ↦ B y - (d (f (proj y)) : Bit)
  have hg (y : Graph O u) (hy : y ∈ P) :
      ∀ᶠ z in 𝓝[P] y, χ (f (proj y)) (f (proj z)) = g z - g y := by
    have hr : ∀ z, rough w y z = 0 := fun z ↦ by
      simp [rough, fun i ↦ show w i (proj y) = 0 from hwp i hy]
    have hc : ContinuousOn f (range e) := by
      rw [continuousOn_iff_continuous_domRestrict]
      have h' : IsQuotientMap (Set.rangeFactorization e) :=
        he.rangeFactorization.isClosedMap.isQuotientMap he.rangeFactorization
          Set.rangeFactorization_surjective
      exact h'.continuous_iff.2 (continuous_id.congr fun x ↦ (hf x).symm)
    have ht : ContinuousOn (f ∘ proj) P :=
      hc.comp proj_cont.continuousOn (fun _ hz ↦ hz)
    filter_upwards [self_mem_nhdsWithin, heq y hy,
      (hB y).eventually.filter_mono nhdsWithin_le_nhds,
      (ht y hy).eventually (hd (f (proj y))).eventually] with z hz hz₁ hz₂ hz₃
    have hel (x : Graph O u) (hx : x ∈ P) : e (f (proj x)) = proj x := by
      obtain ⟨v, hv⟩ := (show proj x ∈ range e from hx)
      rw [← hv, hf v]
    change b (e (f (proj y))) (e (f (proj z))) = d (f (proj z)) - d (f (proj y)) at hz₃
    rw [hel y hy, hel z hz] at hz₃
    simp only [hz₁, Function.comp_apply, hr, hz₃, Int.cast_sub, Int.cast_zero] at hz₂
    unfold g
    linear_combination (norm := abel) hz₂
  let G := fun x ↦ g (sec O u (e x))
  have hG (x) (y : Graph O u) (hy : proj y = e x) : g y = G x := by
    refine eq_of_locally (connected_fib (e x)) (fun z hz ↦ ?_) hy
      (show proj (sec O u (e x)) = e x from rfl)
    have hs : (proj : Graph O u → R) ⁻¹' {e x} ⊆ P :=
      preimage_mono (singleton_subset_iff.2 (mem_range_self x))
    filter_upwards [(hg z (hs hz)).filter_mono (nhdsWithin_mono _ hs),
      self_mem_nhdsWithin] with w hw hw'
    rw [show proj w = e x from hw', show proj z = e x from hz, hl.self] at hw
    exact sub_eq_zero.1 hw.symm
  refine hn ⟨G, fun x ↦ hl.boundsAt ?_⟩
  let V := {y : Graph O u | y ∈ P → χ x (f (proj y)) = g y - G x}
  obtain ⟨U, hU, hu'⟩ := exists_nhds_preimage_subset proj_cont.isClosedMap
    (x := e x) (isOpen_interior (s := V)) (by
      intro y hy
      rw [mem_interior_iff_mem_nhds]
      have hy' : proj y = e x := hy
      have h := hg y (show proj y ∈ range e from ⟨x, hy'.symm⟩)
      rw [Filter.eventually_iff, mem_nhdsWithin_iff_exists_mem_nhds_inter] at h
      obtain ⟨T, hT, ht⟩ := h
      refine mem_of_superset hT fun z hz hz' ↦ ?_
      have h' := ht ⟨hz, hz'⟩
      simpa only [mem_ofPred_eq, hy', hf x, hG x y hy'] using h')
  filter_upwards [he.continuousAt hU] with z hz
  have hz' : sec O u (e z) ∈ V :=
    interior_subset (hu' (show proj (sec O u (e z)) ∈ U from hz))
  have h := hz' (mem_range_self z)
  change χ x (f (e z)) = G z - G x at h
  rwa [hf z] at h

private theorem realization_bounded {m : ℕ} {K : Set (Finset (Fin m))}
    (x : GeomRealization K) : x.val ∈ Icc (0 : Fin m → ℝ) 1 := by
  refine ⟨x.property.1, fun i ↦ ?_⟩
  change x.val i ≤ 1
  rw [← x.property.2.1]
  exact Finset.single_le_sum (fun j _ ↦ x.property.1 j) (Finset.mem_univ i)

private theorem fd_of_coordinates {Z : Type} [TopologicalSpace Z] [CompactSpace Z]
    {m : ℕ} {f : Z → Fin m → ℝ} (hf : Continuous f) (hi : Function.Injective f)
    (hb : ∀ x, f x ∈ Icc (0 : Fin m → ℝ) 1) : FD Z := by
  let g : Z → Fin m → unitInterval := fun x i ↦ ⟨f x i, (hb x).1 i, (hb x).2 i⟩
  have hg : Continuous g := continuous_pi fun i ↦ ((continuous_apply _).comp hf).subtype_mk _
  have hinj : Function.Injective g := fun _ _ h ↦ hi (funext fun i ↦
    congrArg Subtype.val (congrFun h i))
  obtain ⟨d, hd⟩ := (CWComplexes.finiteDimensional_fin_unitInterval m).out
  exact ⟨d, PolishSpaces.coveringDimLe_of_isClosedEmbedding (hg.isClosedEmbedding hinj) hd⟩

private theorem fd_circle : FD S := by
  obtain ⟨m, K, _, ⟨e⟩⟩ := EfdClass.isCompactPolyhedron_join
  exact fd_of_coordinates (continuous_subtypeVal.comp e.continuous)
    (Subtype.val_injective.comp e.injective) fun x ↦ realization_bounded (e x)

private theorem fd_torus (k : ℕ) : FD (Fin k → S) := by
  induction k with
  | zero => exact (PolishSpaces.finiteDimensional_of_subsingleton (X := Fin 0 → S)).out
  | succ k ih =>
    obtain ⟨d, hd⟩ := ih
    obtain ⟨e, he⟩ := fd_circle
    let g := fun x : Fin (k + 1) → S ↦ (x 0, fun i : Fin k ↦ x i.succ)
    have hg : Continuous g := (continuous_apply _).prodMk (continuous_pi fun _ ↦ continuous_apply _)
    have hi : Function.Injective g := by
      intro x y h
      exact funext fun i ↦ Fin.cases (congrArg Prod.fst h) (fun j ↦ congrFun
        (congrArg Prod.snd h) j) i
    exact ⟨_, PolishSpaces.coveringDimLe_of_isClosedEmbedding (hg.isClosedEmbedding hi)
      (CWComplexes.coveringDimLe_prod_compact he hd)⟩

private theorem finish {K : Type} [TopologicalSpace K] [CompactSpace K] [PathConnectedSpace K]
    (hk : IsCompactPolyhedron K) (hr : FD R) (hR : Acyclic Bit R) (hK : Acyclic ℤ K)
    {e : K → R} (he : Continuous e) (hi : Function.Injective e) {z : R} (hz : z ∉ range e)
    {χ : K → K → Bit} (hl : LocalCocycle χ) (hn : ¬ ∃ b, ∀ x, BoundsAt b χ x)
    {p : K} {H : unitInterval × R → R} (hh : Continuous H)
    (h₀ : ∀ y, H (0, y) = e p) (h₁ : ∀ y, H (1, y) = y) :
    ¬ FedorchukExtPreorderReversesTrLDim := by
  let f := Function.invFun e
  have hf : Function.LeftInverse f e := Function.leftInverse_invFun hi
  have hfc : ContinuousOn f (range e) := by
    rw [continuousOn_iff_continuous_domRestrict]
    have h' : IsQuotientMap (Set.rangeFactorization e) :=
      he.rangeFactorization.isClosedMap.isQuotientMap he.rangeFactorization
        Set.rangeFactorization_surjective
    exact h'.continuous_iff.2 (continuous_id.congr fun x ↦ (hf x).symm)
  have hs := EfdClass.isCompactPolyhedron_join
  intro h
  suffices ∃ (Z : Type) (_ : TopologicalSpace Z), CompactSpace Z ∧ MetrizableSpace Z ∧
      TrLDimLe ω S Z ∧ ¬ TrLDimLe ω K Z by
    obtain ⟨Z, _, hc, hm, hu, hn'⟩ := this
    exact hn' (h S K Z ω hs hk (circle_le hk) hc hm hu)
  refine counterexample_of_finite_tests hs hk hr (isCompact_range he).isClosed hfc ?_
  intro k D v hv
  have hext := nbhdExt_of_isANRCompact (isANRCompact_of_isCompactPolyhedron hs)
  choose O u ho hD hu heq using fun i ↦ hext R (D i) (v i) (hv i).1 (hv i).2
  have : CompactSpace (Graph O u) := graph_compact ho hu
  have : Nonempty (Graph O u) := ⟨sec O u z⟩
  have hfd : FD (Graph O u) := by
    obtain ⟨d, hd⟩ := hr
    obtain ⟨j, hj⟩ := fd_torus k
    exact ⟨_, PolishSpaces.coveringDimLe_of_isClosedEmbedding
      ((continuous_subtypeVal (p := fun w : R × (Fin k → S) ↦
        ∀ i, w.1 ∈ O i → w.2 i = u i w.1)).isClosedEmbedding Subtype.val_injective)
      (CWComplexes.coveringDimLe_prod_compact hd hj)⟩
  have hfail := graph_fails ho hu hR hK he hf hl hn hh h₀ h₁
  obtain ⟨Z, _, q, hc, hd, hb⟩ := many hfd hr
    ((isCompact_range he).isClosed.preimage proj_cont)
    (hfc.comp proj_cont.continuousOn fun _ hx ↦ hx) he hf hfc hz hl hn hh h₀ h₁ hfail k
  refine ⟨Z, inferInstance, ⟨proj ∘ q, proj_cont.comp q.continuous⟩, hc, inferInstance,
    hd, fun i ↦ ⟨axis i ∘ q, (axis_cont i).comp q.continuous, fun y hy ↦ ?_⟩, hb⟩
  exact ((q y).property i (hD i hy)).trans (heq i hy)

end Graph

/-! ## The six-vertex projective complex in the six-cube -/

section Projective

open Polyhedron

private abbrev Plane := GeomRealization projective

-- Adapted from the connectedness argument in PolyhedronFibre.
private theorem paths : PathConnectedSpace Plane := by
  have hK := isSimplicialComplex_projective
  have h (x : Plane) (u) (hu : u ∈ supp x.val) : Joined x (vert hK u) := by
    have h2 := (convex_face (supp x.val)).isPathConnected ⟨x.val, mem_face_iff.2 Subset.rfl⟩
    have h3 := h2.joinedIn _ (mem_face_iff.2 Subset.rfl) _ (vert_mem_face hK hu)
    refine ⟨⟨⟨fun t ↦ ⟨h3.somePath t, face_subset (supp_mem hK x) (h3.somePath_mem t)⟩, ?_⟩,
      ?_, ?_⟩⟩
    · exact h3.somePath.continuous.subtype_mk _
    · exact Subtype.ext h3.somePath.source
    · exact Subtype.ext h3.somePath.target
  refine ⟨⟨vert hK 0⟩, fun x y ↦ ?_⟩
  obtain ⟨u, hu⟩ := supp_nonempty x
  obtain ⟨v, hv⟩ := supp_nonempty y
  exact ((h x u hu).trans (edgeConnected_projective.joined hK u v)).trans (h y v hv).symm

-- Integral analogue of the calculation in ProjectiveComplex.
private theorem acyclic_plane : Acyclic ℤ Plane := by
  refine acyclic_geomRealization isSimplicialComplex_projective ?_
  intro g hg
  have h : ∀ u v w, {u, v, w} ∈ projectiveFaces → g u v + g v w = g u w :=
    fun u v w h ↦ hg u v w ⟨_, h, Finset.Subset.rfl⟩
  have h0 := h 0 1 2 (by decide)
  have h1 := h 0 2 3 (by decide)
  have h2 := h 0 3 4 (by decide)
  have h3 := h 0 4 5 (by decide)
  have h4 := h 0 1 5 (by decide)
  have h5 := h 1 2 4 (by decide)
  have h6 := h 2 3 5 (by decide)
  have h7 := h 1 3 4 (by decide)
  have h8 := h 2 4 5 (by decide)
  have h9 := h 1 3 5 (by decide)
  have e12 : g 1 2 = g 0 2 - g 0 1 := by omega
  have e13 : g 1 3 = g 0 3 - g 0 1 := by omega
  have e14 : g 1 4 = g 0 4 - g 0 1 := by omega
  have e15 : g 1 5 = g 0 5 - g 0 1 := by omega
  have e23 : g 2 3 = g 0 3 - g 0 2 := by omega
  have e24 : g 2 4 = g 0 4 - g 0 2 := by omega
  have e25 : g 2 5 = g 0 5 - g 0 2 := by omega
  have e34 : g 3 4 = g 0 4 - g 0 3 := by omega
  have e35 : g 3 5 = g 0 5 - g 0 3 := by omega
  have e45 : g 4 5 = g 0 5 - g 0 4 := by omega
  refine edgeCoboundary_complexOf isSimplicialComplex_projective hg 0 (fun u v hu huv _ ↦ ?_)
  fin_cases u <;> fin_cases v <;> first
    | exact absurd huv (by decide)
    | exact absurd hu (by decide)
    | assumption

private theorem class_plane : ∃ χ : Plane → Plane → Bit, LocalCocycle χ ∧ ¬Split χ := by
  have h := isSimplicialComplex_projective
  refine ⟨_, localCocycle_top h edgeCocycle_projective, ?_⟩
  rintro ⟨b, hb⟩
  have hp (x : Fin 6 → ℝ) : Cocycle.push id x = x := by
    funext j
    simp [Cocycle.push]
  obtain ⟨a, ha⟩ := edgeCoboundary_of_boundsAt h h (θ := id) (by simp)
    edgeCocycle_projective (b := b) (by simpa only [hp] using hb)
  obtain ⟨h1, h2, h3, hn⟩ := projective_loop
  apply hn
  simp only [id_eq] at ha
  rw [ha _ _ h1, ha _ _ h2, ha _ _ h3]
  abel

private theorem failure : ¬ FedorchukExtPreorderReversesTrLDim := by
  let D := Icc (0 : Fin 6 → ℝ) 1
  have hd : Convex ℝ D := convex_Icc _ _
  have : CompactSpace D := isCompact_iff_compactSpace.1 isCompact_Icc
  have : PathConnectedSpace Plane := paths
  let e := fun x : Plane ↦ (⟨x.val, realization_bounded x⟩ : D)
  have he : Continuous e := continuous_subtypeVal.subtype_mk _
  have hi : Function.Injective e := fun _ _ h ↦ Subtype.ext (congrArg (fun x : D ↦ x.val) h)
  let z : D := ⟨0, le_rfl, fun _ ↦ zero_le_one⟩
  have hz : z ∉ range e := by
    rintro ⟨x, hx⟩
    have h : x.val = 0 := congrArg Subtype.val hx
    have hs := x.property.2.1
    simp [h] at hs
  let p := vert isSimplicialComplex_projective 0
  let H := fun t : unitInterval × D ↦
    (⟨(1 - (t.1 : ℝ)) • (e p).val + (t.1 : ℝ) • t.2.val,
      hd (e p).property t.2.property (sub_nonneg.2 t.1.property.2) t.1.property.1
        (by ring)⟩ : D)
  have hh : Continuous H := by unfold H; fun_prop
  obtain ⟨χ, hl, hn⟩ := class_plane
  have hk : IsCompactPolyhedron Plane := ⟨6, projective, isSimplicialComplex_projective,
    ⟨Homeomorph.refl _⟩⟩
  exact finish hk (fd_of_coordinates continuous_subtypeVal Subtype.val_injective
    (fun x : D ↦ x.property)) (acyclic_of_convex isCompact_Icc hd) acyclic_plane he hi hz hl hn
    hh (p := p) (fun y ↦ Subtype.ext (by simp [H])) (fun y ↦ Subtype.ext (by simp [H]))

end Projective

end AS

/-- The extension preorder does not reverse transfinite dimension on compacta. -/
public theorem disproved : ¬ FedorchukExtPreorderReversesTrLDim := AS.failure

end TopologyByExample.OpenProblems.Resolved.TbeOp4605
