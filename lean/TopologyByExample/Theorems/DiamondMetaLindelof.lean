/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.CountablyParacompactCwh
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SpecialAronszajnCountablyParacompact

/-!
# Point-countable refinements from `♢`

Assume CH, `2 ^ ℵ₁ = ℵ₂`, and `♢_S` for every stationary `S ⊆ ω₁`. Then a countably paracompact,
submetacompact space of density at most the continuum and countable π-character is meta-Lindelöf.
No separation axiom is used. The three set-theoretic hypotheses follow from the generalized
continuum hypothesis and `♢` for stationary systems, so they hold in the constructible universe.

The proof. Fix a dense family `d` indexed by `ω₁`.

* In a countably paracompact space a discrete family of closed sets, coloured by natural numbers,
  has a locally finite open expansion `(U k)` by colours. The traces of `U` on the dense family form
  a sequence of subsets of `ω₁`, and there are `ℵ₂` such sequences. Colouring against all of them
  shows that a discrete family of nonempty closed sets has at most `ℵ₁` members.
* For a discrete family `C α`, `α < ω₁`, the stages `δ` at which the closure of `d '' Iio δ` meets
  some `C α` with `δ ≤ α` are not stationary: otherwise colour against the guesses of `♢`. Removing
  from the neighbourhood of `C α` the closure of `d '' Iio δ`, where `δ` is the last point up to `α`
  of a club of other stages, gives a point-countable open expansion.
* In a refinement of a cover, the points lying in exactly `k + 1` members and not yet covered fall
  into a discrete family of closed sets. Expand it, and use induction on `k`.

This file was written by Claude (Anthropic's AI model) and extended by Codex (OpenAI's AI
model), working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Topology Order

universe u

namespace TopologyByExample.DiamondMetaLindelof

open SpecialAronszajn OrdinalCombinatorics

variable {X : Type u} [TopologicalSpace X]

/-- Every point has an open neighbourhood meeting at most one member of the family. -/
@[expose] def IsDiscreteFamily {I : Type*} (C : I → Set X) : Prop :=
  ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {i | (C i ∩ W).Nonempty}.Subsingleton

/-- The index order has cardinality `ℵ₁`. -/
theorem stages : #Stage = ℵ₁ := by
  rw [mk_toType, card_ord]

/-- A dense family and the traces of a locally finite open family: every point of `U k` lying in the
closure of `d '' A` lies in the closure of the part of the family in `A` and `U k`. -/
private theorem mem_closure_trace {d : Stage → X} {A : Set Stage} {U : Set X} (hU : IsOpen U)
    {x : X} (hx : x ∈ U) (hA : x ∈ closure (d '' A)) : x ∈ closure (d '' {β ∈ A | d β ∈ U}) := by
  refine closure_mono ?_ (hU.inter_closure ⟨hx, hA⟩)
  rintro _ ⟨hu, β, hβ, rfl⟩
  exact ⟨β, ⟨hβ, hu⟩, rfl⟩

/-- A colour `k` for which `x` is not in the closure of `T k`, if there is one. -/
private noncomputable def colour (x : X) (T : ℕ → Set X) : ℕ :=
  open scoped Classical in if h : ∃ k, x ∉ closure (T k) then h.choose else 0

private theorem colour_spec {x : X} {T U : ℕ → Set X} (hU : LocallyFinite U)
    (h : ∀ k, T k ⊆ U k) : x ∉ closure (T (colour x T)) := by
  have h' : ∃ k, x ∉ closure (T k) := by
    obtain ⟨k, hk⟩ := (hU.closure.point_finite x).exists_notMem
    exact ⟨k, fun hx ↦ hk (closure_mono (h k) hx)⟩
  rw [colour, dite_eq_left h']
  exact h'.choose_spec

/-- If there are at most `ℵ₂` sequences of subsets of `ω₁`, then in a countably paracompact space
with a dense family indexed by `ω₁` a discrete family of nonempty closed sets has at most `ℵ₁`
members. -/
theorem nonempty_embedding_stage [CountablyParacompactSpace X]
    (h2 : (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) ≤ succ ℵ₁) {d : Stage → X} (hd : DenseRange d)
    {I : Type u} {C : I → Set X} (hc : ∀ i, IsClosed (C i)) (hn : ∀ i, (C i).Nonempty)
    (hC : IsDiscreteFamily C) : Nonempty (I ↪ Stage) := by
  classical
  by_contra hI
  have hbig : succ (ℵ₁ : Cardinal.{u}) ≤ #I := by
    refine succ_le_of_lt (lt_of_not_ge fun h ↦ hI ?_)
    rw [← lift_mk_le', stages]
    simpa using h
  have hseq : #(ℕ → Set Stage) ≤ succ ℵ₁ := by
    rw [mk_pi, prod_const, mk_set, stages, mk_nat, lift_id, lift_id, ← power_mul,
      mul_aleph0_eq aleph0_lt_aleph_one.le]
    exact h2
  have hemb : Nonempty ((ℕ → Set Stage) ↪ I) := by
    rw [← lift_mk_le']
    have h := lift_le.{u}.2 hseq
    rw [lift_succ, lift_aleph] at h
    simpa using h.trans (by simpa using hbig)
  obtain ⟨e⟩ := hemb
  choose x hx using hn
  let p (i : I) : ℕ := colour (x i) fun k ↦ d '' Function.invFun e i k
  obtain ⟨U, ho, hs, hf⟩ :=
    CountablyParacompactCwh.exists_locallyFinite_open_cover_fibres hc hC p
  let T (k : ℕ) : Set Stage := {β ∈ Set.univ | d β ∈ U k}
  have hi : Function.invFun e (e T) = T := Function.leftInverse_invFun e.injective T
  have hp : p (e T) = colour (x (e T)) fun k ↦ d '' T k := by simp only [p, hi]
  refine colour_spec (x := x (e T)) (T := fun k ↦ d '' T k) hf ?_ ?_
  · rintro k _ ⟨β, hβ, rfl⟩
    exact hβ.2
  · rw [← hp]
    refine mem_closure_trace (ho _) (hs _ (hx _)) ?_
    rw [image_univ, hd.closure_range]
    trivial

/-- Under CH and `♢_S` for stationary `S`, the stages at which the closure of the earlier part of a
family of points meets a later member of a discrete family of closed sets are not stationary. -/
theorem not_isStationary_meeting [CountablyParacompactSpace X]
    (hch : (𝔠 : Cardinal.{0}) ≤ ℵ₁)
    (hdiam : ∀ S : Set Stage, IsStationary S → DiamondOn S)
    (d : Stage → X) {C : Stage → Set X} (hc : ∀ i, IsClosed (C i)) (hC : IsDiscreteFamily C) :
    ¬ IsStationary {δ : Stage | ∃ α, δ ≤ α ∧ (C α ∩ closure (d '' Iio δ)).Nonempty} := by
  classical
  intro hS
  set S : Set Stage := {δ | ∃ α, δ ≤ α ∧ (C α ∩ closure (d '' Iio δ)).Nonempty}
  obtain ⟨γ, hγ⟩ := hdiam S hS
  obtain ⟨enc⟩ : Nonempty (Set ℕ ↪ Stage) := by
    rw [← Cardinal.le_def, mk_set_nat, stages]
    exact hch
  have hdec : ∀ s, Function.invFun enc (enc s) = s := Function.leftInverse_invFun enc.injective
  -- the guessed traces, a later index and a point witnessing that `δ` is in `S`
  let G (δ : Stage) (k : ℕ) : Set Stage :=
    {β | ∃ h : β < δ, k ∈ Function.invFun enc (γ δ ⟨β, h⟩)}
  have hex : ∀ δ : Stage, ∃ (α : Stage) (x : X), δ ∈ S →
      δ ≤ α ∧ x ∈ C α ∧ x ∈ closure (d '' Iio δ) := fun δ ↦ by
    by_cases h : δ ∈ S
    · obtain ⟨α, hα, x, hx⟩ := h
      exact ⟨α, x, fun _ ↦ ⟨hα, hx⟩⟩
    · obtain ⟨δ', α, -, x, -⟩ := hS.nonempty
      exact ⟨α, x, fun h' ↦ (h h').elim⟩
  choose a x hax using hex
  let E : Set Stage := {δ | ∀ β < δ, δ ∈ Ioi (a β)}
  have hE : IsClub E :=
    IsClub.diag (by rw [cof_stage]; exact aleph0_lt_aleph_one.ne') fun β ↦ isClub_Ioi (a β)
  have hinj : ∀ δ ∈ E ∩ S, ∀ δ' ∈ E ∩ S, a δ = a δ' → δ = δ' := by
    have key : ∀ δ ∈ E ∩ S, ∀ δ' ∈ E ∩ S, δ < δ' → a δ ≠ a δ' := fun δ _ δ' h' hlt ↦
      (lt_of_lt_of_le (h'.1 δ hlt) (hax δ' h'.2).1).ne
    intro δ h δ' h' heq
    rcases lt_trichotomy δ δ' with hlt | rfl | hlt
    · exact (key δ h δ' h' hlt heq).elim
    · rfl
    · exact (key δ' h' δ h hlt heq.symm).elim
  let q (δ : Stage) : ℕ := colour (x δ) fun k ↦ d '' G δ k
  let p (α : Stage) : ℕ := if h : ∃ δ ∈ E ∩ S, a δ = α then q h.choose else 0
  have hp : ∀ δ ∈ E ∩ S, p (a δ) = q δ := fun δ h ↦ by
    have h' : ∃ δ' ∈ E ∩ S, a δ' = a δ := ⟨δ, h, rfl⟩
    simp only [p, dite_eq_left h']
    rw [hinj _ h'.choose_spec.1 δ h h'.choose_spec.2]
  obtain ⟨U, ho, hs, hf⟩ :=
    CountablyParacompactCwh.exists_locallyFinite_open_cover_fibres hc hC p
  obtain ⟨δ, ⟨hδS, hδ⟩, hδE⟩ := hγ (fun β ↦ enc {k | d β ∈ U k}) hE
  have hG : ∀ k, G δ k = {β ∈ Iio δ | d β ∈ U k} := fun k ↦ by
    ext β
    constructor
    · rintro ⟨h, hk⟩
      rw [← hδ ⟨β, h⟩, hdec] at hk
      exact ⟨h, hk⟩
    · rintro ⟨h, hk⟩
      refine ⟨h, ?_⟩
      rw [← hδ ⟨β, h⟩, hdec]
      exact hk
  obtain ⟨-, hxC, hxd⟩ := hax δ hδS
  refine colour_spec (x := x δ) (T := fun k ↦ d '' G δ k) hf ?_ ?_
  · rintro k _ ⟨β, hβ, rfl⟩
    rw [hG] at hβ
    exact hβ.2
  · change x δ ∈ closure (d '' G δ (q δ))
    rw [hG, ← hp δ ⟨hδE, hδS⟩]
    exact mem_closure_trace (ho _) (hs _ hxC) hxd

/-- Initial segments of the stages are countable. -/
theorem countable_Iio (α : Stage) : (Iio α).Countable := by
  rw [← le_aleph0_iff_set_countable, ← lt_aleph_one_iff]
  exact CompactHausdorff.mk_Iio_ord_lt_wf α

/-- It suffices to test point-countability of open families on the chosen sequence. -/
theorem expansion_of_test [CountablyParacompactSpace X]
    (hch : (𝔠 : Cardinal.{0}) ≤ ℵ₁)
    (hdiam : ∀ S : Set Stage, IsStationary S → DiamondOn S)
    {d : Stage → X} (test : ∀ W : Stage → Set X, (∀ i, IsOpen (W i)) →
      (∀ β, {i | d β ∈ W i}.Countable) → ∀ x, {i | x ∈ W i}.Countable)
    {C G : Stage → Set X} (hc : ∀ i, IsClosed (C i))
    (hC : IsDiscreteFamily C) (ho : ∀ i, IsOpen (G i)) (hG : ∀ i, C i ⊆ G i) :
    ∃ W : Stage → Set X, (∀ i, IsOpen (W i) ∧ C i ⊆ W i ∧ W i ⊆ G i) ∧
      ∀ x, {i | x ∈ W i}.Countable := by
  obtain ⟨E, hE, hES⟩ :=
    not_isStationary_iff.1 (not_isStationary_meeting hch hdiam d hc hC)
  let L (α : Stage) : Set Stage := {β | ∃ e ∈ E, β < e ∧ e ≤ α}
  have hdis : ∀ α, Disjoint (C α) (closure (d '' L α)) := fun α ↦ by
    by_cases hne : (E ∩ Iic α).Nonempty
    · obtain ⟨δ, hδ⟩ : ∃ δ, IsLUB (E ∩ Iic α) δ := by
        have hb : (upperBounds (E ∩ Iic α)).Nonempty := ⟨α, fun _ h ↦ h.2⟩
        exact ⟨wellFounded_lt.min _ hb, wellFounded_lt.min_mem _ hb,
          fun y hy ↦ le_of_not_gt (wellFounded_lt.not_lt_min _ hy)⟩
      have hδE : δ ∈ E := hE.isLUB_mem inter_subset_left hne hδ
      have hδα : δ ≤ α := hδ.2 fun _ h ↦ h.2
      have hL : L α ⊆ Iio δ := by
        rintro β ⟨e, he, hβ, hα⟩
        exact hβ.trans_le (hδ.1 ⟨he, hα⟩)
      rw [disjoint_iff_inter_eq_empty, ← not_nonempty_iff_eq_empty]
      exact fun h ↦ disjoint_left.1 hES
        ⟨α, hδα, h.mono (inter_subset_inter_right _ (closure_mono (image_mono hL)))⟩ hδE
    · have hL : L α = ∅ := eq_empty_of_forall_notMem fun β ⟨e, he, _, hα⟩ ↦ hne ⟨e, he, hα⟩
      simp [hL]
  refine ⟨fun α ↦ G α \ closure (d '' L α), fun α ↦ ⟨(ho α).sdiff isClosed_closure,
    fun y hy ↦ ⟨hG α hy, disjoint_left.1 (hdis α) hy⟩, sdiff_subset⟩, ?_⟩
  have hpt : ∀ β, {α | d β ∈ G α \ closure (d '' L α)}.Countable := fun β ↦ by
    obtain ⟨b, hb⟩ := exists_gt β
    obtain ⟨e, he, hbe⟩ := hE.isCofinal b
    refine (countable_Iio e).mono fun α hα ↦ ?_
    by_contra h
    exact hα.2 (subset_closure ⟨β, ⟨e, he, hb.trans_le hbe, not_lt.1 h⟩, rfl⟩)
  exact test _ (fun α ↦ (ho α).sdiff isClosed_closure) hpt

/-- Under CH and `♢_S` for stationary `S`, a discrete family of closed sets indexed by `ω₁`, in a
countably paracompact space with a dense family indexed by `ω₁` and countable π-character, has a
point-countable open expansion inside any given one. -/
theorem exists_pointCountable_expansion_stage [CountablyParacompactSpace X]
    [hpi : CountablePiCharacter X] (hch : (𝔠 : Cardinal.{0}) ≤ ℵ₁)
    (hdiam : ∀ S : Set Stage, IsStationary S → DiamondOn S)
    {d : Stage → X} (hd : DenseRange d) {C G : Stage → Set X} (hc : ∀ i, IsClosed (C i))
    (hC : IsDiscreteFamily C) (ho : ∀ i, IsOpen (G i)) (hG : ∀ i, C i ⊆ G i) :
    ∃ W : Stage → Set X, (∀ i, IsOpen (W i) ∧ C i ⊆ W i ∧ W i ⊆ G i) ∧
      ∀ x, {i | x ∈ W i}.Countable := by
  refine expansion_of_test hch hdiam (d := d) ?_ hc hC ho hG
  intro W hW hpt x
  obtain ⟨B, hB, hBc⟩ := hpi.out x
  have hcov : {α | x ∈ W α} ⊆
      ⋃ b ∈ B, {α | b ⊆ W α} := fun α hα ↦ by
    obtain ⟨b, hb, hsub⟩ := hB.2 _ (hW α) hα
    exact mem_iUnion₂.2 ⟨b, hb, hsub⟩
  refine (hBc.biUnion fun b hb ↦ ?_).mono hcov
  obtain ⟨β, hβ⟩ := hd.exists_mem_open (hB.1 b hb).1 (hB.1 b hb).2
  exact (hpt β).mono fun α hα ↦ hα hβ

/-- Transport an expansion along an injection of the index set. -/
theorem expansion_of_embedding
    (expand : ∀ {C G : Stage → Set X}, (∀ i, IsClosed (C i)) → IsDiscreteFamily C →
      (∀ i, IsOpen (G i)) → (∀ i, C i ⊆ G i) →
      ∃ W : Stage → Set X, (∀ i, IsOpen (W i) ∧ C i ⊆ W i ∧ W i ⊆ G i) ∧
        ∀ x, {i | x ∈ W i}.Countable)
    {I : Type u} (e : I ↪ Stage) {C G : I → Set X} (hc : ∀ i, IsClosed (C i))
    (hC : IsDiscreteFamily C) (ho : ∀ i, IsOpen (G i))
    (hG : ∀ i, C i ⊆ G i) :
    ∃ W : I → Set X, (∀ i, IsOpen (W i) ∧ C i ⊆ W i ∧ W i ⊆ G i) ∧
      ∀ x, {i | x ∈ W i}.Countable := by
  let C' (α : Stage) : Set X := ⋃ i : {i // e i = α}, C i
  let G' (α : Stage) : Set X := ⋃ i : {i // e i = α}, G i
  have hsub : ∀ α, Subsingleton {i // e i = α} := fun α ↦
    ⟨fun i j ↦ Subtype.ext (e.injective (i.property.trans j.property.symm))⟩
  have hfin : ∀ α, Finite {i // e i = α} := fun α ↦ have := hsub α; inferInstance
  have hC' : IsDiscreteFamily C' := fun x ↦ by
    obtain ⟨W, hW, hx, hs⟩ := hC x
    refine ⟨W, hW, hx, ?_⟩
    rintro α ⟨y, hy, hyW⟩ β ⟨z, hz, hzW⟩
    obtain ⟨⟨i, rfl⟩, hi⟩ := mem_iUnion.1 hy
    obtain ⟨⟨j, rfl⟩, hj⟩ := mem_iUnion.1 hz
    exact congrArg e (hs ⟨y, hi, hyW⟩ ⟨z, hj, hzW⟩)
  obtain ⟨W, hW, hWc⟩ := expand (C := C') (G := G')
    (fun α ↦ have := hfin α; isClosed_iUnion_of_finite fun i ↦ hc i) hC'
    (fun α ↦ isOpen_iUnion fun i ↦ ho i) (fun α ↦ iUnion_mono fun i ↦ hG i)
  refine ⟨fun i ↦ W (e i), fun i ↦ ⟨(hW _).1, ?_, ?_⟩, fun x ↦ ?_⟩
  · exact (subset_iUnion (fun j : {j // e j = e i} ↦ C j) ⟨i, rfl⟩).trans (hW _).2.1
  · refine (hW _).2.2.trans (iUnion_subset fun j ↦ ?_)
    rw [e.injective j.property]
  · exact (hWc x).preimage e.injective

/-- The expansion for discrete families with an arbitrary index type, using `2 ^ ℵ₁ = ℵ₂`. -/
theorem exists_pointCountable_expansion [CountablyParacompactSpace X]
    [CountablePiCharacter X] (hch : (𝔠 : Cardinal.{0}) ≤ ℵ₁)
    (h2 : (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) ≤ succ ℵ₁)
    (hdiam : ∀ S : Set Stage, IsStationary S → DiamondOn S)
    {d : Stage → X} (hd : DenseRange d) {I : Type u} {C G : I → Set X} (hc : ∀ i, IsClosed (C i))
    (hn : ∀ i, (C i).Nonempty) (hC : IsDiscreteFamily C) (ho : ∀ i, IsOpen (G i))
    (hG : ∀ i, C i ⊆ G i) :
    ∃ W : I → Set X, (∀ i, IsOpen (W i) ∧ C i ⊆ W i ∧ W i ⊆ G i) ∧
      ∀ x, {i | x ∈ W i}.Countable := by
  obtain ⟨e⟩ := nonempty_embedding_stage h2 hd hc hn hC
  exact expansion_of_embedding
    (fun hc hC ho hG ↦ exists_pointCountable_expansion_stage hch hdiam hd hc hC ho hG)
    e hc hC ho hG

/-- The members of a family containing a point. -/
private def star (V : Set (Set X)) (x : X) : Set (Set X) := {v ∈ V | x ∈ v}

private theorem isOpen_sInter_star {V : Set (Set X)} (hV : ∀ v ∈ V, IsOpen v) {s : Set (Set X)}
    (hs : s ⊆ V) (hf : s.Finite) : IsOpen (⋂₀ s) :=
  hf.isOpen_sInter fun v hv ↦ hV v (hs hv)

/-- The points in at most `k` members of an open family form a closed set. -/
private theorem isClosed_order {V : Set (Set X)} (hV : ∀ v ∈ V, IsOpen v) (k : ℕ) :
    IsClosed {x | (star V x).encard ≤ k} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  have hx' : ((k + 1 : ℕ) : ℕ∞) ≤ (star V x).encard := by
    have := not_le.1 (show ¬ (star V x).encard ≤ k from hx)
    exact_mod_cast Order.add_one_le_of_lt this
  obtain ⟨s, hs, hcard⟩ := exists_subset_encard_eq hx'
  have hf : s.Finite := finite_of_encard_eq_coe hcard
  refine ⟨⋂₀ s, fun y hy hle ↦ ?_, isOpen_sInter_star hV (fun v hv ↦ (hs hv).1) hf,
    fun v hv ↦ (hs hv).2⟩
  have hsub : s ⊆ star V y := fun v hv ↦ ⟨(hs hv).1, hy v hv⟩
  have h := (encard_le_encard hsub).trans hle
  rw [hcard] at h
  have : k + 1 ≤ k := by exact_mod_cast h
  omega

/-- Induction on the order: the points in at most `k` members of an open refinement are covered by a
family of open sets subordinate to the original cover satisfying a union-stable bound. -/
private theorem exists_family_of_order {A V : Set (Set X)} (hV : OpenRefinement A V)
    {P : Set (Set X) → Prop} (h0 : P ∅)
    (hU : ∀ {B D}, P B → P D → P (B ∪ D))
    (hexp : ∀ {I : Type u} {C G : I → Set X}, (∀ i, IsClosed (C i)) → (∀ i, (C i).Nonempty) →
      IsDiscreteFamily C → (∀ i, IsOpen (G i)) → (∀ i, C i ⊆ G i) →
      ∃ W : I → Set X, (∀ i, IsOpen (W i) ∧ C i ⊆ W i ∧ W i ⊆ G i) ∧ P (range W)) (k : ℕ) :
    ∃ B : Set (Set X), (∀ b ∈ B, IsOpen b ∧ ∃ a ∈ A, b ⊆ a) ∧
      P B ∧ {x | (star V x).encard ≤ k} ⊆ ⋃₀ B := by
  induction k with
  | zero =>
    refine ⟨∅, by simp, h0, fun x hx ↦ ?_⟩
    obtain ⟨v, hv, hxv⟩ := Refinements.member hV.cover x
    have h : star V x = ∅ := by simpa using hx
    exact (h ▸ (⟨hv, hxv⟩ : v ∈ star V x) : v ∈ (∅ : Set (Set X))).elim
  | succ k ih =>
    obtain ⟨B, hB, hBc, hcov⟩ := ih
    let Z : Set X := {x | (star V x).encard ≤ (k + 1 : ℕ)} \ ⋃₀ B
    have hZ : IsClosed Z :=
      (isClosed_order hV.isOpen _).sdiff (isOpen_sUnion fun b hb ↦ (hB b hb).1)
    have hZcard : ∀ x ∈ Z, (star V x).encard = (k + 1 : ℕ) := fun x hx ↦ by
      refine le_antisymm hx.1 ?_
      have := not_le.1 fun h : (star V x).encard ≤ k ↦ hx.2 (hcov h)
      exact_mod_cast Order.add_one_le_of_lt this
    have hstar : ∀ x ∈ Z, ∀ s : Set (Set X), s ⊆ star V x → s.encard = (k + 1 : ℕ) →
        s = star V x := fun x hx s hs hcard ↦
      (finite_of_encard_eq_coe hcard).eq_of_subset_of_encard_le hs
        (by rw [hcard, hZcard x hx])
    let I := {s : Set (Set X) // s ⊆ V ∧ s.encard = (k + 1 : ℕ) ∧ (Z ∩ ⋂₀ s).Nonempty}
    have hmem : ∀ (i : I) (y : X), y ∈ Z ∩ ⋂₀ i.val → i.val = star V y := fun i y hy ↦
      hstar y hy.1 i.val (fun v hv ↦ ⟨i.property.1 hv, hy.2 v hv⟩) i.property.2.1
    have hnear : ∀ x ∈ Z, ∀ i : I, ((Z ∩ ⋂₀ i.val) ∩ ⋂₀ star V x).Nonempty → i.val = star V x := by
      rintro x hx i ⟨y, hy, hyx⟩
      rw [hmem i y hy]
      exact (hstar y hy.1 (star V x) (fun v hv ↦ ⟨hv.1, hyx v hv⟩) (hZcard x hx)).symm
    have hopen : ∀ x ∈ Z, IsOpen (⋂₀ star V x) := fun x hx ↦
      isOpen_sInter_star hV.isOpen (fun v hv ↦ hv.1) (finite_of_encard_eq_coe (hZcard x hx))
    obtain ⟨W, hW, hWc⟩ := hexp (I := I) (C := fun i ↦ Z ∩ ⋂₀ i.val) (G := fun i ↦ ⋂₀ i.val)
      (fun i ↦ by
        rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
        intro x hx
        by_cases hxZ : x ∈ Z
        · refine ⟨⋂₀ star V x, fun y hyx hy ↦ hx ⟨hxZ, ?_⟩, hopen x hxZ, fun v hv ↦ hv.2⟩
          rw [hnear x hxZ i ⟨y, hy, hyx⟩]
          exact fun v hv ↦ hv.2
        · exact ⟨Zᶜ, fun y hy h ↦ hy h.1, hZ.isOpen_compl, hxZ⟩)
      (fun i ↦ i.property.2.2)
      (fun x ↦ by
        by_cases hxZ : x ∈ Z
        · exact ⟨⋂₀ star V x, hopen x hxZ, fun v hv ↦ hv.2, fun i hi j hj ↦
            Subtype.ext ((hnear x hxZ i hi).trans (hnear x hxZ j hj).symm)⟩
        · refine ⟨Zᶜ, hZ.isOpen_compl, hxZ, ?_⟩
          rintro i ⟨y, hy, hy'⟩
          exact (hy' hy.1).elim)
      (fun i ↦ isOpen_sInter_star hV.isOpen i.property.1 (finite_of_encard_eq_coe i.property.2.1))
      (fun i ↦ inter_subset_right)
    refine ⟨B ∪ range W, ?_, hU hBc hWc, fun x hx ↦ ?_⟩
    · rintro b (hb | ⟨i, rfl⟩)
      · exact hB b hb
      · obtain ⟨v, hv⟩ : i.val.Nonempty := by
          rw [← encard_ne_zero, i.property.2.1]
          exact_mod_cast k.succ_ne_zero
        obtain ⟨a, ha, hva⟩ := hV.refines v (i.property.1 hv)
        exact ⟨(hW i).1, a, ha, ((hW i).2.2.trans (sInter_subset_of_mem hv)).trans hva⟩
    · by_cases hxB : x ∈ ⋃₀ B
      · exact sUnion_subset_sUnion subset_union_left hxB
      · have hxZ : x ∈ Z := ⟨hx, hxB⟩
        have hxs : x ∈ Z ∩ ⋂₀ star V x := ⟨hxZ, fun v hv ↦ hv.2⟩
        let i : I := ⟨star V x, fun v hv ↦ hv.1, hZcard x hxZ, x, hxs⟩
        exact ⟨W i, Or.inr ⟨i, rfl⟩, (hW i).2.1 hxs⟩

/-- Pass a bound on expansions of discrete closed families to open refinements
in a submetacompact space. The bound must be stable under countable unions. -/
theorem refinement_of_expansions [h : SubmetacompactSpace X]
    {P : Set (Set X) → Prop} (h0 : P ∅)
    (hU : ∀ {B D}, P B → P D → P (B ∪ D))
    (hω : ∀ B : ℕ → Set (Set X), (∀ n, P (B n)) → P (⋃ n, B n))
    (hexp : ∀ {I : Type u} {C G : I → Set X}, (∀ i, IsClosed (C i)) → (∀ i, (C i).Nonempty) →
      IsDiscreteFamily C → (∀ i, IsOpen (G i)) → (∀ i, C i ⊆ G i) →
      ∃ W : I → Set X, (∀ i, IsOpen (W i) ∧ C i ⊆ W i ∧ W i ⊆ G i) ∧ P (range W))
    {A : Set (Set X)} (hA : ∀ a ∈ A, IsOpen a) (hcov : ⋃₀ A = Set.univ) :
    ∃ B, OpenRefinement A B ∧ P B := by
  obtain ⟨V, hV, hfin⟩ := h.refineCover A hA hcov
  choose B hB hBc hBcov using fun n ↦ exists_family_of_order (hV n) h0 hU @hexp
  refine ⟨⋃ n, ⋃ k, B n k, ⟨?_, ?_, ?_⟩, hω _ fun n ↦ hω _ (hBc n)⟩
  · intro b hb
    obtain ⟨n, k, hb⟩ := mem_iUnion₂.1 hb
    exact (hB n k b hb).1
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn⟩ := hfin x
    obtain ⟨b, hb, hxb⟩ := hBcov n (star (V n) x).ncard
      (show (star (V n) x).encard ≤ _ from (Finite.cast_ncard_eq hn).ge)
    exact ⟨b, mem_iUnion₂.2 ⟨n, _, hb⟩, hxb⟩
  · intro b hb
    obtain ⟨n, k, hb⟩ := mem_iUnion₂.1 hb
    exact (hB n k b hb).2

/-- Point-countable expansions of discrete families give point-countable refinements
in a submetacompact space. The expansion hypothesis uses a dense sequence indexed by ω₁. -/
theorem metaLindelof_of_expansions [h : SubmetacompactSpace X]
    (hch : (𝔠 : Cardinal.{0}) ≤ ℵ₁)
    (expand : ∀ {d : Stage → X}, DenseRange d →
      ∀ {I : Type u} {C G : I → Set X}, (∀ i, IsClosed (C i)) → (∀ i, (C i).Nonempty) →
      IsDiscreteFamily C → (∀ i, IsOpen (G i)) → (∀ i, C i ⊆ G i) →
      ∃ W : I → Set X, (∀ i, IsOpen (W i) ∧ C i ⊆ W i ∧ W i ⊆ G i) ∧
        ∀ x, {i | x ∈ W i}.Countable)
    (hs : Cardinals.density X ≤ 𝔠) : MetaLindelofSpace X := by
  constructor
  intro A hA hcov
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨fun _ ↦ A, fun _ ↦ ⟨hA, hcov, fun b hb ↦ ⟨b, hb, Subset.rfl⟩⟩, fun x ↦ hX.elim x⟩
  obtain ⟨d, hd⟩ : ∃ d : Stage → X, DenseRange d := by
    obtain ⟨D, hD, hDs⟩ := Cardinals.exists_dense_mk_le_density X
    have hch' : (𝔠 : Cardinal.{u}) ≤ ℵ₁ := by simpa using lift_le_aleph_one.{0, u}.mpr hch
    have : Nonempty D := hD.nonempty.to_subtype
    obtain ⟨e⟩ : Nonempty (D ↪ Stage) := by
      rw [← lift_mk_le', stages]
      simpa using hDs.trans (hs.trans hch')
    refine ⟨fun α ↦ (Function.invFun e α : D), hD.mono fun x hx ↦ ⟨e ⟨x, hx⟩, ?_⟩⟩
    simp only [Function.leftInverse_invFun e.injective _]
  let P (B : Set (Set X)) := ∀ x, {b ∈ B | x ∈ b}.Countable
  suffices ∃ B, OpenRefinement A B ∧ P B by
    obtain ⟨B, hb, hp⟩ := this
    exact ⟨fun _ ↦ B, fun _ ↦ hb, hp⟩
  refine refinement_of_expansions (P := P) (by simp [P]) ?_ ?_ ?_ hA hcov
  · intro B D hB hD x
    exact ((hB x).union (hD x)).mono fun b hb ↦
      hb.1.imp (fun h ↦ ⟨h, hb.2⟩) (fun h ↦ ⟨h, hb.2⟩)
  · intro B hB x
    refine (countable_iUnion fun n ↦ hB n x).mono ?_
    rintro b ⟨hb, hx⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb
    exact mem_iUnion.mpr ⟨n, hn, hx⟩
  · intro I C G hc hn hC ho hG
    obtain ⟨W, hW, hWc⟩ := expand hd hc hn hC ho hG
    refine ⟨W, hW, fun x ↦ ((hWc x).image W).mono ?_⟩
    rintro b ⟨⟨i, rfl⟩, hx⟩
    exact ⟨i, hx, rfl⟩

/-- Assume CH, `2 ^ ℵ₁ = ℵ₂` and `♢_S` for every stationary `S ⊆ ω₁`. A countably paracompact,
submetacompact space of density at most the continuum and countable π-character is
meta-Lindelöf. -/
theorem metaLindelofSpace_of_diamondOn [CountablyParacompactSpace X] [h : SubmetacompactSpace X]
    [CountablePiCharacter X] (hch : (𝔠 : Cardinal.{0}) ≤ ℵ₁)
    (h2 : (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) ≤ succ ℵ₁)
    (hdiam : ∀ S : Set Stage, IsStationary S → DiamondOn S)
    (hs : Cardinals.density X ≤ 𝔠) : MetaLindelofSpace X :=
  metaLindelof_of_expansions hch
    (fun hd ↦ fun hc hn hC ho hG ↦
      exists_pointCountable_expansion hch h2 hdiam hd hc hn hC ho hG) hs

/-- Assume the generalized continuum hypothesis and `♢` for stationary systems. A countably
paracompact, submetacompact space of density at most the continuum and countable π-character is
meta-Lindelöf. -/
theorem metaLindelofSpace (hgch : Cardinals.GCH.{u}) (hdiam : DiamondForStationarySystems)
    [CountablyParacompactSpace X] [SubmetacompactSpace X] [CountablePiCharacter X]
    (hs : Cardinals.density X ≤ 𝔠) : MetaLindelofSpace X := by
  refine metaLindelofSpace_of_diamondOn ?_ ?_
    (diamondOn_of_diamondStat (hdiam _ aleph0_lt_aleph_one isRegular_aleph_one)) hs
  · rw [← lift_le.{u}, ← two_power_aleph0]
    simpa using (hgch _ le_rfl).le
  · rw [← lift_le.{u}, lift_succ]
    simpa using (hgch _ aleph0_lt_aleph_one.le).le

end TopologyByExample.DiamondMetaLindelof
