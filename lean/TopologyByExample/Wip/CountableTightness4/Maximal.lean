/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.CountableTightness4.Sequence
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Wip.GoodnessModels3.Maximal

/-!
# A maximal safe subfamily

A finite set `v` of indices is safe if for each promise on `v` all late points of the product belong
to uncountably many boxes of the promise. We show that a family of spaces with closed sequences has
a maximal subfamily all of whose finite sets of indices are safe. So a countably tight family of
spaces satisfies all conditions of `Relevant` after it is replaced by such a subfamily.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit PartitionTight
open GoodnessModels (fins mem_fins fins_mem fins_eq exists_maximal_finite)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X Y U A : ZFSet.{u}}
variable {I a b f i s t v x y z β γ : ZFSet.{u}}

/-- The finite set `v` of indices is safe. -/
def SafeOn (V : Set ZFSet.{u}) [TransitiveModel V] (X U A v : ZFSet.{u}) : Prop :=
  ∀ f ∈ proms V X U A, BoxesOn V X U A v f →
    ∃ a ∈ aleph1In V, ∀ t ∈ boxes V X, Chooses V A v a t → Often V X (Within V X U t ∅) f

/-- Closed subsets of finite products have countable local pi-bases. -/
def LocalPibase (V : Set ZFSet.{u}) [TransitiveModel V] (X U : ZFSet.{u}) : Prop :=
  ∀ v ∈ b3FinSubsetsIn V X, ∀ L ∈ V, L ⊆ tuples V X v →
    (∀ t ∈ tuples V X v, t ∉ L → ∃ o ∈ tuples V X v, Within V X U t ∅ o ∧
      ∀ s ∈ L, ¬ Within V X U s ∅ o) →
    ∀ t ∈ L, ∃ P ∈ V, P ⊆ tuples V X v ∧ IsCountableIn V P ∧
      (∀ p ∈ P, ∃ s ∈ L, Within V X U s ∅ p) ∧
      ∀ o ∈ tuples V X v, Within V X U t ∅ o → ∃ p ∈ P, ∀ s ∈ L, Within V X U s ∅ p →
        Within V X U s ∅ o

/-! ### Independence of the family -/

theorem prod_mono {B C D : ZFSet.{u}} (h : A ⊆ C) (h' : B ⊆ D) :
    ZFSet.prod A B ⊆ ZFSet.prod C D := fun x hx ↦ by
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
  exact ZFSet.pair_mem_prod.mpr ⟨h ha, h' hb⟩

section Independent

variable (hX : X ∈ V) (hY : Y ∈ V) (h : Y ⊆ X)

include hX hY h

theorem fin_mono (hv : v ∈ b3FinSubsetsIn V Y) : v ∈ b3FinSubsetsIn V X :=
  let ⟨h1, h2⟩ := (mem_finSubsetsIn_iff hY).mp hv
  (mem_finSubsetsIn_iff hX).mpr ⟨fun _ hx ↦ h (h1 hx), h2⟩

theorem boxes_mono (hb : b ∈ boxes V Y) : b ∈ boxes V X :=
  let ⟨h1, h2⟩ := (mem_boxes hY).mp hb
  (mem_boxes hX).mpr ⟨fun _ hx ↦ prod_mono h (fun _ h ↦ h) (h1 hx), h2⟩

omit h in
/-- A function on a finite set of indices of the subfamily is a box of the subfamily. -/
theorem box_restrict (hv : v ⊆ Y) (hb : b ∈ boxes V X) (hbv : ZFSet.IsFunc v (aleph1In V) b) :
    b ∈ boxes V Y :=
  (mem_boxes hY).mpr ⟨fun _ hx ↦ prod_mono hv (fun _ h ↦ h) (hbv.1 hx),
    ((mem_boxes hX).mp hb).2⟩

theorem tuples_restrict (hv : v ⊆ Y) : tuples V Y v = tuples V X v := by
  ext b
  rw [mem_tuples, mem_tuples]
  exact ⟨fun ⟨h1, h2⟩ ↦ ⟨boxes_mono hX hY h h1, h2⟩,
    fun ⟨h1, h2⟩ ↦ ⟨box_restrict hX hY hv h1 h2, h2⟩⟩

omit hX hY in
theorem within_restrict (hv : v ⊆ Y) (hb : ZFSet.IsFunc v (aleph1In V) b) :
    Within V Y U s t b ↔ Within V X U s t b :=
  ⟨fun h' i _ x hx h1 h2 γ hγ hγb ↦
    h' i (hv (ZFSet.pair_mem_prod.mp (hb.1 hγb)).1) x hx h1 h2 γ hγ hγb,
    fun h' i hi ↦ h' i (h hi)⟩

omit hX hY in
theorem meets_restrict (hv : v ⊆ Y) (hb : ZFSet.IsFunc v (aleph1In V) b) :
    Meets V Y U A z b ↔ Meets V X U A z b :=
  ⟨fun h' i _ γ hγ hγb ↦ h' i (hv (ZFSet.pair_mem_prod.mp (hb.1 hγb)).1) γ hγ hγb,
    fun h' i hi ↦ h' i (h hi)⟩

/-- A finite set of indices which is safe in the family is safe in the subfamily. -/
theorem SafeOn.restrict (hv : v ∈ b3FinSubsetsIn V Y) (hS : SafeOn V X U A v) :
    SafeOn V Y U A v := by
  intro f hf hfv
  have hvY := ((mem_finSubsetsIn_iff hY).mp hv).1
  obtain ⟨hfV, hfs, -, hfo⟩ := (mem_proms hY).mp hf
  have hb {z b} (hzb : ZFSet.pair z b ∈ f) : b ∈ boxes V Y :=
    (ZFSet.pair_mem_prod.mp (hfs hzb)).2
  have hfv' : BoxesOn V X U A v f := fun z hz b _ hzb ↦
    let ⟨h1, h2⟩ := hfv z hz b (hb hzb) hzb
    ⟨h1, (meets_restrict h hvY h1).mp h2⟩
  obtain ⟨a, ha, h'⟩ := hS f ((mem_proms hX).mpr ⟨hfV, fun _ hx ↦
    prod_mono (fun _ h ↦ h) (fun _ ↦ boxes_mono hX hY h) (hfs hx),
      ⟨v, fin_mono hX hY h hv, hfv'⟩, fun γ hγ ↦
        let ⟨z, hz, b, hb, h1⟩ := hfo γ hγ
        ⟨z, hz, b, boxes_mono hX hY h hb, h1⟩⟩) hfv'
  refine ⟨a, ha, fun t ht htv γ hγ ↦ ?_⟩
  obtain ⟨z, hz, b, -, h1, h2, h3⟩ := h' t (boxes_mono hX hY h ht) htv γ hγ
  exact ⟨z, hz, b, hb h1, h1, (within_restrict h hvY (hfv z hz b (hb h1) h1).1).mpr h2, h3⟩

theorem LocalPibase.mono (hS : LocalPibase V X U) : LocalPibase V Y U := by
  intro v hv L hL hLv hLc t ht
  have hvY := ((mem_finSubsetsIn_iff hY).mp hv).1
  have hw {s o} (ho : o ∈ tuples V X v) : Within V Y U s ∅ o ↔ Within V X U s ∅ o :=
    within_restrict h hvY (mem_tuples.mp ho).2
  rw [tuples_restrict hX hY h hvY] at hLv hLc ⊢
  obtain ⟨P, hP, h1, h2, h3, h4⟩ := hS v (fin_mono hX hY h hv) L hL hLv (fun t ht hn ↦ by
    obtain ⟨o, ho, h1, h2⟩ := hLc t ht hn
    exact ⟨o, ho, (hw ho).mp h1, fun s hs h3 ↦ h2 s hs ((hw ho).mpr h3)⟩) t ht
  refine ⟨P, hP, h1, h2, fun p hp ↦ ?_, fun o ho hto ↦ ?_⟩
  · obtain ⟨s, hs, h⟩ := h3 p hp
    exact ⟨s, hs, (hw (h1 hp)).mpr h⟩
  · obtain ⟨p, hp, h⟩ := h4 o ho ((hw ho).mp hto)
    exact ⟨p, hp, fun s hs h5 ↦ (hw ho).mpr (h s hs ((hw (h1 hp)).mp h5))⟩

end Independent

/-! ### The maximal subfamily -/

theorem Spaces.mono (S : Spaces V X U A) (hY : Y ∈ V) (h : Y ⊆ X) : Spaces V Y U A where
  index_mem := hY
  open_mem := S.open_mem
  closed_mem := S.closed_mem
  cover i hi := S.cover i (h hi)
  inter i hi := S.inter i (h hi)
  separate i hi := S.separate i (h hi)
  anti i hi := S.anti i (h hi)
  closed i hi := S.closed i (h hi)
  nonempty i hi := S.nonempty i (h hi)
  avoid i hi := S.avoid i (h hi)

theorem safeOn_empty (hX : X ∈ V) : SafeOn V X U A ∅ := by
  intro f hf hfv
  refine ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun t _ _ ↦ ?_⟩
  refine ((mem_proms hX).mp hf).2.2.2.mono fun z b h _ ↦ ⟨h, fun i _ x _ _ _ γ _ hγ ↦ ?_⟩
  have := ZFSet.pair_mem_prod.mp (((mem_proms hX).mp hf).2.1 h)
  exact (ZFSet.notMem_empty _ (ZFSet.pair_mem_prod.mp ((hfv z this.1 b this.2 h).1.1 hγ)).1).elim

theorem Spaces.definable_safeOn (S : Spaces V X U A) : Definable1 V (SafeOn V X U A) := by
  have h1 := aleph1In_mem (M := V)
  have hX := S.index_mem
  have hA := S.closed_mem
  have hB := boxes_mem (V := V) hX
  have hP := S.proms_mem
  have h0 := empty_mem V
  unfold SafeOn BoxesOn Chooses At Often
  zfdef [S.definable_within, S.definable_meets]

/-- **A maximal safe subfamily.** If the index `i` does not belong to it, then for some finite set
`v` of its indices the set `v ∪ {i}` is not safe. -/
theorem Spaces.exists_maximal_safe (S : Spaces V X U A) : ∃ Y ∈ V, Y ⊆ X ∧ Safe V Y U A ∧
    ∀ i ∈ X, i ∉ Y → ∃ v ∈ b3FinSubsetsIn V Y, ∃ w ∈ b3FinSubsetsIn V X, ¬ SafeOn V X U A w ∧
      i ∈ w ∧ (∀ j ∈ v, j ∈ w) ∧ ∀ j ∈ w, j ∈ v ∨ j = i := by
  have hX := S.index_mem
  have hF : ZFSet.sep (SafeOn V X U A) (fins X) ∈ V :=
    sep_mem_of_definable S.definable_safeOn (fins_mem hX)
  obtain ⟨Y, hY, hYX, -, h1, h2⟩ := exists_maximal_finite hX hF (empty_mem V)
    (ZFSet.empty_subset _) fun k hk hk0 ↦ ZFSet.mem_sep.mpr ⟨hk, by
      rw [ZFSet.eq_empty k |>.mpr fun _ h ↦ ZFSet.notMem_empty _ (hk0 h)]
      exact safeOn_empty hX⟩
  refine ⟨Y, hY, hYX, fun v hv ↦ ?_, fun i hi hiY ↦ ?_⟩
  · obtain ⟨h3, h4⟩ := (mem_finSubsetsIn_iff hY).mp hv
    exact SafeOn.restrict hX hY hYX hv
      (ZFSet.mem_sep.mp (h1 v (mem_fins.mpr ⟨fun _ h ↦ hYX (h3 h), h4⟩) h3)).2
  · obtain ⟨w, hw, hwF, hwY⟩ := h2 i hi hiY
    obtain ⟨h3, h4⟩ := mem_fins.mp hw
    have hv : ZFSet.sep (· ∈ Y) w ∈ fins Y := mem_fins.mpr
      ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).2, h4.subset fun _ h ↦ (ZFSet.mem_sep.mp h).1⟩
    exact ⟨_, fins_eq hY ▸ hv, w, fins_eq hX ▸ hw, fun h ↦ hwF (ZFSet.mem_sep.mpr ⟨hw, h⟩),
      by_contra fun hiw ↦ hwF (h1 w hw fun j hj ↦ (hwY j hj).resolve_right fun h ↦ hiw (h ▸ hj)),
      fun j hj ↦ (ZFSet.mem_sep.mp hj).1, fun j hj ↦
        (hwY j hj).imp_left fun h ↦ ZFSet.mem_sep.mpr ⟨hj, h⟩⟩

/-- **A family which satisfies all conditions.** Assume the continuum hypothesis, and let the closed
subsets of the finite products of the given spaces have countable local pi-bases. Then there are
closed sequences and a maximal safe subfamily which satisfies the conditions of `Relevant`. -/
theorem Raw.exists_relevant_subset (R : Raw V X U I) (hCH : CHIn V) (hL : LocalPibase V X U) :
    ∃ A Y, A ⊆ ZFSet.prod X (ZFSet.prod (aleph1In V) (aleph1In V)) ∧ Spaces V X U A ∧
      Captures V X U A ∧ Y ⊆ X ∧ Relevant V Y U A I ∧
      ∀ i ∈ X, i ∉ Y → ∃ v ∈ b3FinSubsetsIn V Y, ∃ w ∈ b3FinSubsetsIn V X, ¬ SafeOn V X U A w ∧
        i ∈ w ∧ (∀ j ∈ v, j ∈ w) ∧ ∀ j ∈ w, j ∈ v ∨ j = i := by
  obtain ⟨A, hA, S, h0, hc, hC⟩ := R.exists_closed_subset hCH
  obtain ⟨Y, hY, hYX, hS, hm⟩ := S.exists_maximal_safe
  have R' := R.mono hY hYX
  refine ⟨A, Y, hA, S, hC, hYX, { S.mono hY hYX, R'.toConverge with
    zero := fun i hi ↦ h0 i (hYX hi)
    ext := fun i hi j hj h ↦ R'.ext i hi j hj fun γ hγ x hx ↦ (h γ hγ x hx).1
    regular := fun i hi x hx γ hγ h ↦ ?_
    continuous := fun i hi ↦ hc i (hYX hi)
    separable := R'.separable
    bounded := R'.bounded
    local_pibase := hL.mono R.index_mem hY hYX
    safe := hS }, hm⟩
  obtain ⟨β, hβ, h1, h2⟩ := R'.regular i hi x hx γ hγ h
  exact ⟨β, hβ, h1, fun y hy _ hn ↦ h2 y hy hn⟩

/-- There are closed sequences and a maximal safe family which satisfies the conditions of
`Relevant`. -/
theorem Raw.exists_relevant (R : Raw V X U I) (hCH : CHIn V) (hL : LocalPibase V X U) :
    ∃ A Y, Spaces V X U A ∧ Captures V X U A ∧ Y ⊆ X ∧ Relevant V Y U A I ∧
      ∀ i ∈ X, i ∉ Y → ∃ v ∈ b3FinSubsetsIn V Y, ∃ w ∈ b3FinSubsetsIn V X, ¬ SafeOn V X U A w ∧
        i ∈ w ∧ (∀ j ∈ v, j ∈ w) ∧ ∀ j ∈ w, j ∈ v ∨ j = i :=
  let ⟨A, Y, _, h⟩ := R.exists_relevant_subset hCH hL
  ⟨A, Y, h⟩

end TopologyByExample.Forcing.SpacePromise
