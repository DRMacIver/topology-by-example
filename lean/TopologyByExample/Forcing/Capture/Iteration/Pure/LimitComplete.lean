/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.LimitOrder
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Regions
public import TopologyByExample.Forcing.Boolean.Quotient.Reduction

/-!
# Completeness of the glued embedding

Fix a target condition and choose a generic pattern through its suffix.
At each proper cut take the open set of reductions of its restriction.
A matching continuation whose prefix is compatible with this open has
image compatible with the target at the next cut, so can be strengthened
to another reduction.

Fuse these requirements along a sequence of proper cuts covering the
support of the target. Every refinement of the fusion has compatible
prefixes along this sequence. Some cut passes all guide clashes, making
the full images compatible. Thus the fusion itself is a reduction. The
sequence need only cover one countable support, at any cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LimitMap

open TransitiveModel CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k δ f g p q s : ZFSet.{u}} {K : C.Iter f δ} {L : C.Iter g δ} (D : LimitMap K L i)

/-- The reduction predicate expressed by the internal table. -/
def reducesAt (q j p : ZFSet.{u}) : Prop :=
  p ∈ C.pool j ∧ ∀ r ∈ C.pool j, ZFSet.pair r p ∈ C.rel f j →
    ∃ u ∈ C.pool j, ZFSet.pair u (apply (apply D.book j) r) ∈ C.rel g j ∧
      ZFSet.pair u (restrict q j) ∈ C.rel g j

theorem reducesAt_iff (hj : j ∈ δ) (hij : i ⊆ j) :
    D.reducesAt q j p ↔ (D.stage j hj hij).Reduces p (restrict q j) := by
  rw [CompleteEmbedding.Reduces, D.graph j hj hij]
  rfl

/-- The reductions of the successive restrictions of a target condition,
uniformly in the cut. -/
def reductions (hq : q ∈ L.poset.P) : CutRegions K i where
  holds := D.reducesAt q
  definable := by
    have hq' := (L.mem_iff.mp hq).mem
    have hf := K.book
    have hg := L.book
    have hm := D.mem
    unfold reducesAt
    zfdef [C.pool_def, C.pool_internal, C.rel_def, C.rel_internal,
      apply_def (V := M.carrier), apply_internal (V := M.carrier)]
  down := by
    intro j hj hij p r hl h
    exact (D.reducesAt_iff hj hij).mpr (((D.reducesAt_iff hj hij).mp h).mono hl)

theorem holds_reductions (hq : q ∈ L.poset.P) (hj : j ∈ δ) (hij : i ⊆ j) :
    (D.reductions hq).holds j p ↔ (D.stage j hj hij).Reduces p (restrict q j) :=
  D.reducesAt_iff hj hij

private theorem stage_matches (hk : k ∈ δ) (hij : i ⊆ j) (hjk : j ⊆ k)
    (hp : p ∈ C.pool k) (hm : Matches j k s p C.indices) :
    Matches j k s (apply (D.stage k hk (fun _ h ↦ hjk (hij h))).fn p) C.indices := by
  have hik : i ⊆ k := fun _ h ↦ hjk (hij h)
  rw [D.graph k hk hik]
  intro z hz
  obtain ⟨hz, a, ha, n, rfl⟩ := mem_restrict.mp hz
  obtain ⟨hak, haj⟩ := ZFSet.mem_sdiff.mp ha
  exact hm.entry hak haj ((D.letter k hk hik _ hp a (fun h ↦ haj (hij h)) n).mp hz)

/-- A continuation with matching guide can be refined to a new reduction. -/
theorem progresses (hq : q ∈ L.poset.P) (hs : IsFunction s) (hm : Matches i δ s q C.indices) :
    (D.reductions hq).Progresses s := by
  intro j hj k hk hij hjk p _ hr a ha hma hcomp
  have hik : i ⊆ k := fun _ h ↦ hjk (hij h)
  let e := D.stage j hj hij
  let e' := D.stage k hk hik
  let J := L.stage j hj
  let T := L.stage k hk
  have hq' := (L.mem_iff.mp hq).cut T.mem
  have hc : T.poset.Compat (apply e'.fn a) (restrict q k) := by
    refine T.compat_of_prefix J hjk (T.mem_iff.mp (e'.apply_mem_P ha)) hq' ?_
      ((D.stage_matches hk hij hjk ha hma).agree
        ((hm.tail hij).cut (L.ord.isTransitive _ hk)) hs)
    obtain ⟨u, hu, hup, hua⟩ := hcomp
    obtain ⟨v, hv, hvu, hvq⟩ := ((D.holds_reductions hq hj hij).mp hr).2 u hu hup
    have he : restrict (apply e'.fn a) j = apply e.fn (restrict a j) := by
      rw [D.graph k hk hik, D.graph j hj hij, D.cut j hj k hk hij hjk _ ha]
    rw [he, restrict_twice hjk]
    exact ⟨v, hv, hvu.trans (e.mono _ hu _ hua.mem_right hua), hvq⟩
  obtain ⟨r, -, hl, h⟩ := e'.exists_reduction_of_compat ha hc
  exact ⟨r, hl, (D.holds_reductions hq hk hik).mpr h⟩

variable (B : Mixing K) (hc : C.Sound f δ) (ha : AnswersBelow K i)

include B hc ha in
/-- A direct reduction at any limit, using only decisions at proper cuts. -/
theorem reduction (hq : q ∈ L.poset.P) :
    ∃ r ∈ K.poset.P, ∀ v ∈ K.poset.P, K.poset.Le v r → L.poset.Compat (D.map v) q := by
  let I := K.stage i D.first
  let e := D.stage i D.first (fun _ h ↦ h)
  have hq' := L.mem_iff.mp hq
  have ht := System.mono (sdiff_mem C.sys.coords I.mem)
    (interval_sub (fun _ h ↦ h : i ⊆ i) K.sub) (hq'.suffix K.mem I.mem)
  obtain ⟨H, hH, hh⟩ := exists_generic M (C.sys.tail I.mem) ht
  have hs := pattern_of_generic (C := C) hH
  have hm : Matches i δ (System.total hH) q C.indices := System.sub_total hH hh
  obtain ⟨x, X, hx⟩ := exists_cuts K.mem K.ord D.limit D.first
    (dom_mem hq'.mem) hq'.bound hq'.countable
  obtain ⟨p, hp, hr⟩ := e.reduction _ (mem_pool.mpr (hq'.cut I.mem))
  have hp' := (D.holds_reductions hq D.first (fun _ h ↦ h)).mpr ⟨hp, hr⟩
  obtain ⟨r, hR, -, -, along⟩ := (D.reductions hq).follow B hc ha D.first X hs
    (D.progresses hq hs.fn hm) hp hp'
  refine ⟨r, hR, fun v hv hl ↦ ?_⟩
  have hv' := K.mem_iff.mp hv
  obtain ⟨n, hn, hagree⟩ := X.agree_later (D.valid hv') hq' hx
  have hj := X.inside n hn
  have hij := X.lower hn
  have hjδ := K.ord.isTransitive _ hj
  let J := K.stage _ hj
  let J' := L.stage _ hj
  obtain ⟨G, hG, hvg⟩ := exists_generic M K.poset hv
  obtain ⟨u, hu, hred⟩ := along G hG (hG.upward hvg hR hl) n hn
  have h := (D.holds_reductions hq hj hij).mp hred
  refine L.compat_of_prefix J' hjδ (D.valid hv') hq' ?_ hagree
  rw [D.cut_image hj hij hv']
  exact ((D.stage _ hj hij).exists_reduction_iff (K.project_generic J hjδ hG)
    (J'.mem_iff.mpr (hq'.cut J'.mem))).mp ⟨u, hu, h⟩ _ (K.cut_mem_project J hjδ hG hvg)

include B hc ha in
/-- The coherent union is represented by an internal complete embedding. -/
theorem exists_embedding :
    ∃ e : CompleteEmbedding K.poset L.poset, ∀ p ∈ K.poset.P, apply e.fn p = D.map p := by
  obtain ⟨a, hm, hf, he⟩ := exists_selector_of_definable K.poset.P_mem L.poset.P_mem D.map_def
    (fun _ hp ↦ ⟨_, L.mem_iff.mpr (D.valid (K.mem_iff.mp hp)), rfl⟩)
  refine ⟨⟨a, hm, hf, (he _ K.poset.one_mem_P).trans D.map_one, ?_, ?_, ?_⟩, he⟩
  · intro p hp q hq hl
    rw [he _ hp, he _ hq]
    exact D.mono hl
  · intro p hp q hq h
    rw [he _ hp, he _ hq]
    exact fun h' ↦ h (D.compat hp hq h')
  intro q hq
  obtain ⟨r, hr, h⟩ := D.reduction B hc ha hq
  exact ⟨r, hr, fun v hv hl ↦ by rw [he _ hv]; exact h _ hv hl⟩

/-- The complete embedding obtained by gluing the table of prefix embeddings. -/
def embedding : CompleteEmbedding K.poset L.poset := (D.exists_embedding B hc ha).choose

theorem embedding_apply (hp : p ∈ K.poset.P) :
    apply (D.embedding B hc ha).fn p = D.map p :=
  (D.exists_embedding B hc ha).choose_spec p hp

/-- The limit embedding commutes with projection to every earlier cut. -/
theorem embedding_cut (hj : j ∈ δ) (hij : i ⊆ j) (hp : p ∈ K.poset.P) :
    restrict (apply (D.embedding B hc ha).fn p) j =
      apply (D.stage j hj hij).fn (restrict p j) := by
  rw [D.embedding_apply B hc ha hp, D.cut_image hj hij (K.mem_iff.mp hp)]

/-- The limit embedding extends every earlier embedding. -/
theorem embedding_stage (hj : j ∈ δ) (hij : i ⊆ j) (hp : p ∈ (K.stage j hj).poset.P) :
    apply (D.embedding B hc ha).fn p = apply (D.stage j hj hij).fn p := by
  have hp' := K.mem_iff.mpr (((K.stage j hj).mem_iff.mp hp).mono (K.ord.isTransitive _ hj))
  rw [D.embedding_apply B hc ha hp', D.map_stage hj hij hp]

/-- The embedding preserves every letter on the interval outside the starting cut. -/
theorem embedding_letter {n : ZFSet.{u}} (hp : p ∈ K.poset.P) (hk : k ∈ δ) (hki : k ∉ i) :
    ZFSet.pair k n ∈ guide (apply (D.embedding B hc ha).fn p) C.indices ↔
      ZFSet.pair k n ∈ guide p C.indices := by
  rw [D.embedding_apply B hc ha hp, D.map_letter (K.mem_iff.mp hp) hk hki]

/-- Restriction of filters commutes with pullback along the limit embedding. -/
theorem project_preimage (hj : j ∈ δ) (hij : i ⊆ j) (G : Set ZFSet.{u}) :
    C.project j ((D.embedding B hc ha).preimage G) =
      (D.stage j hj hij).preimage (C.project j G) := by
  ext p
  constructor
  · rintro ⟨hp, _, h⟩
    rw [D.embedding_stage B hc ha hj hij hp] at h
    exact ⟨hp, (D.stage j hj hij).apply_mem_P hp, h⟩
  rintro ⟨hp, _, h⟩
  refine ⟨hp, mem_pool.mpr ((mem_pool.mp hp).mono (K.ord.isTransitive _ hj)), ?_⟩
  rwa [D.embedding_stage B hc ha hj hij hp]

end TopologyByExample.Forcing.CaptureIteration.Plan.LimitMap
