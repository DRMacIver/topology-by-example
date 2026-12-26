/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContactBase
import Mathlib.Order.Zorn

/-!
# Recognising a group action by its isolated ultrafilters

In the thin refinement every member of any convergent free ultrafilter belongs
to a selected ultrafilter. Hence a homeomorphism takes an isolated selected
ultrafilter to another one, provided the selected ultrafilters all converge.

The fixed-ultrafilter theorem then gives agreement with a group element on a
set in the distinguished ultrafilter. Agreement is closed even in the original
topology. Thus agreement with some group element has nonempty interior, and the
large intersections of closures force uniqueness.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.Spaces

namespace TopologyByExample.OpenProblems.Resolved.ContactRigid

variable {X G : Type} [Group G] [MulAction G X]

/-- The permutation case of the fixed-ultrafilter lemma on an arbitrary set.
A maximal set disjoint from its image, together with its forward and backward
images, covers every nonfixed point. -/
private theorem fixed {p : Ultrafilter X} {f : X → X} (hf : Function.Injective f)
    (h : p.map f = p) : {x | f x = x} ∈ p := by
  let A := {S : Set X | ∀ x ∈ S, f x ∉ S}
  obtain ⟨S, hs, hmax⟩ := zorn_subset A fun c hc hz ↦ by
    refine ⟨⋃₀ c, ?_, fun _ h ↦ subset_sUnion_of_mem h⟩
    intro x hx he
    obtain ⟨a, ha, hax⟩ := mem_sUnion.mp hx
    obtain ⟨b, hb, hbx⟩ := mem_sUnion.mp he
    obtain ⟨m, hm, h1, h2⟩ := hz.directedOn a ha b hb
    exact hc hm x (h1 hax) (h2 hbx)
  have small : S ∉ p := by
    intro hw
    have he : S ∈ p.map f := h.symm ▸ hw
    obtain ⟨x, hx, he'⟩ := Ultrafilter.nonempty_of_mem (inter_mem hw (Ultrafilter.mem_map.mp he))
    exact hs x hx he'
  have pre : f ⁻¹' S ∉ p := fun he ↦ small (h ▸ Ultrafilter.mem_map.mpr he)
  have post : f '' S ∉ p := by
    intro he
    have hw : f '' S ∈ p.map f := h.symm ▸ he
    exact small (by simpa only [Set.preimage_image_eq _ hf] using Ultrafilter.mem_map.mp hw)
  refine mem_of_superset (inter_mem (Ultrafilter.compl_mem_iff_notMem.mpr small)
    (inter_mem (Ultrafilter.compl_mem_iff_notMem.mpr pre)
      (Ultrafilter.compl_mem_iff_notMem.mpr post))) ?_
  rintro x ⟨hx, h1, h2⟩
  by_contra hn
  have hi : insert x S ∈ A := by
    intro z hz hz'
    rcases hz with rfl | hz
    · exact hz'.elim hn h1
    exact hz'.elim (fun e ↦ h2 ⟨_, hz, e⟩) (hs z hz)
  exact hx (hmax hi (subset_insert x S) (mem_insert x S))

variable [TopologicalSpace X] {F : Set (Ultrafilter X)}

private theorem meets {q : Ultrafilter X} (hq : (q : Filter X) ≤ cofinite)
    {x : X} (hl : (q : Filter X) ≤ @nhds X (ThinTopology.topology F) x)
    {B : Set X} (hb : B ∈ q) : ∃ r ∈ F, B ∈ r := by
  by_contra! hn
  let U := insert x Bᶜ
  have hu : ThinTopology.Large F U := fun r hr ↦
    mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr (hn r hr)) (subset_insert _ _)
  have ho : @IsOpen X (ThinTopology.topology F) U :=
    (ThinTopology.isOpen_iff F).mpr fun y hy ↦
      ⟨univ, U, isOpen_univ, mem_univ y, hu, hy, inter_subset_right⟩
  have hm : U ∈ q := hl (by
    let := ThinTopology.topology F
    exact ho.mem_nhds (mem_insert _ _))
  have hn' : ({x} : Set X)ᶜ ∈ q := hq (finite_singleton x).compl_mem_cofinite
  obtain ⟨z, hz, hnz, hzm⟩ := Ultrafilter.nonempty_of_mem
    (inter_mem hb (inter_mem hn' hm))
  exact hzm.elim (fun e ↦ hnz e) (fun h ↦ h hz)

private theorem isolated_image (free : ThinTopology.Free F)
    (lim : ∀ q ∈ F, ∃ x, (q : Filter X) ≤ 𝓝 x)
    {p : Ultrafilter X} (hp : p ∈ F) {A : Set X}
    (ha : A ∈ p) (iso : ∀ q ∈ F, A ∈ q → q = p)
    (e : @Homeomorph X X (ThinTopology.topology F) (ThinTopology.topology F)) :
    p.map e ∈ F ∧ ∀ q ∈ F, e '' A ∈ q → q = p.map e := by
  let j := @Homeomorph.toEquiv X X (ThinTopology.topology F) (ThinTopology.topology F) e
  have hc : @Continuous X X (ThinTopology.topology F) (ThinTopology.topology F) e :=
    @Homeomorph.continuous_toFun X X (ThinTopology.topology F) (ThinTopology.topology F) e
  have hc' : @Continuous X X (ThinTopology.topology F) (ThinTopology.topology F) j.symm :=
    @Homeomorph.continuous_invFun X X (ThinTopology.topology F) (ThinTopology.topology F) e
  have key (q : Ultrafilter X) (hq : q ∈ F) (hb : e '' A ∈ q) : q = p.map e := by
    have hf : (q.map j.symm : Filter X) ≤ cofinite :=
      j.symm.injective.tendsto_cofinite.mono_left (free _ hq)
    obtain ⟨y, hy⟩ := lim _ hq
    have hl : (q.map j.symm : Filter X) ≤
        @nhds X (ThinTopology.topology F) (j.symm y) :=
      Tendsto.mono_left
        (@Continuous.tendsto X X (ThinTopology.topology F) (ThinTopology.topology F) _ hc' y)
        (ThinTopology.le_nhds F hq hy)
    have ha' : A ∈ q.map j.symm := by
      apply Ultrafilter.mem_map.mpr
      refine mem_of_superset hb ?_
      rintro _ ⟨a, ha, rfl⟩
      exact (show j.symm (j a) ∈ A by simpa)
    have he : q.map j.symm = p := by
      apply Eq.symm
      apply Ultrafilter.eq_of_le
      intro S hs
      obtain ⟨r, hr, har⟩ := meets hf hl (inter_mem ha' hs)
      have h := iso r hr (mem_of_superset har inter_subset_left)
      rw [← h]
      exact mem_of_superset har inter_subset_right
    rw [← he, Ultrafilter.map_map]
    change q = q.map (j ∘ j.symm)
    simp [Function.comp_def]
  obtain ⟨x, hx⟩ := lim _ hp
  have hf : (p.map e : Filter X) ≤ cofinite :=
    j.injective.tendsto_cofinite.mono_left (free _ hp)
  have hl : (p.map e : Filter X) ≤ @nhds X (ThinTopology.topology F) (e x) :=
    (@Continuous.tendsto X X (ThinTopology.topology F) (ThinTopology.topology F) _ hc x).mono_left
        (ThinTopology.le_nhds F hp hx)
  have hb : e '' A ∈ p.map e := Ultrafilter.mem_map.mpr
    (mem_of_superset ha (subset_preimage_image e A))
  obtain ⟨r, hr, hrb⟩ := meets hf hl hb
  exact ⟨key r hr hrb ▸ hr, key⟩

/-- Distinct classes admit disjoint neighbourhoods. Within a class we only
require separation by regular opens. -/
@[expose] public def Separation (R : X → X → Prop) : Prop :=
  (∀ x y : X, ¬ R x y → ∃ U V : Set X,
    IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V) ∧
  ∀ x y : X, x ≠ y → ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ y ∉ interior (closure U)

public theorem separation_eq [T2Space X] : Separation (Eq : X → X → Prop) := by
  refine ⟨fun _ _ h ↦ t2_separation h, fun x y h ↦ ?_⟩
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation h
  refine ⟨U, hu, hx, fun he ↦ ?_⟩
  obtain ⟨z, hz, hw⟩ := mem_closure_iff.mp (interior_subset he) V hv hy
  exact Set.disjoint_left.mp hd hw hz

private theorem agreement_closure (hits : ThinTopology.Hits F)
    {f g : X → X}
    (hc : @Continuous X X (ThinTopology.topology F) (ThinTopology.topology F) f)
    (hg : Continuous g) {x : X} {U : Set X} (hu : IsOpen U) (hx : f x ∈ U) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      ∀ y ∈ W ∩ closure {z | f z = g z}, g y ∈ closure U := by
  have ho := continuous_def.mp hc U (ThinTopology.isOpen F hu)
  obtain ⟨W, S, hw, hxw, hs, _, hsub⟩ := (ThinTopology.isOpen_iff F).mp ho x hx
  refine ⟨W, hw, hxw, ?_⟩
  rintro y ⟨hy, hy'⟩
  rw [mem_closure_iff]
  intro V hv hyv
  obtain ⟨t, ⟨ht, htv⟩, (he : f t = g t)⟩ :=
    mem_closure_iff.mp hy' _ (hw.inter (hv.preimage hg)) ⟨hy, hyv⟩
  have hcl : t ∈ @closure X (ThinTopology.topology F) (W ∩ S) := by
    rw [ThinTopology.closure_eq F hits hw hs]
    exact subset_closure ht
  have hft : f t ∈ V := he.symm ▸ (show g t ∈ V from htv)
  obtain ⟨z, hz, hzs⟩ := (@mem_closure_iff X (ThinTopology.topology F) _ _).mp
    hcl _ (continuous_def.mp hc V (ThinTopology.isOpen F hv)) hft
  exact ⟨f z, hz, hsub hzs⟩

/-- The double closures still meet D after the refinement. -/
public theorem contact_refinement {D : Set X} (h : Contact X D) (hits : ThinTopology.Hits F) :
    @Contact X (ThinTopology.topology F) D := by
  rintro U V hu hv ⟨x, hx⟩ ⟨y, hy⟩
  obtain ⟨A, S, ha, hxa, hs, _, hi⟩ := (ThinTopology.isOpen_iff F).mp hu x hx
  obtain ⟨B, T, hb, hyb, ht, _, hj⟩ := (ThinTopology.isOpen_iff F).mp hv y hy
  have hmeet := h A B ha hb ⟨x, hxa⟩ ⟨y, hyb⟩
  rw [← ThinTopology.closure_eq F hits ha hs, ← ThinTopology.closure_eq F hits hb ht] at hmeet
  let := ThinTopology.topology F
  exact hmeet.mono (inter_subset_inter Subset.rfl
    (inter_subset_inter (closure_mono hi) (closure_mono hj)))

public theorem connected_refinement {D : Set X} (h : Contact X D) (hits : ThinTopology.Hits F) :
    @PreconnectedSpace X (ThinTopology.topology F) := by
  rw [@preconnectedSpace_iff_univ X (ThinTopology.topology F)]
  rintro U V hu hv hc ⟨x, _, hx⟩ ⟨y, _, hy⟩
  obtain ⟨z, _, hz, hw⟩ :=
    (contact_refinement h hits U V hu hv ⟨x, hx⟩ ⟨y, hy⟩).nonempty
  let := ThinTopology.topology F
  rcases hc (mem_univ z) with hzu | hzv
  · obtain ⟨a, ha⟩ := mem_closure_iff.mp hw U hu hzu
    exact ⟨a, mem_univ _, ha⟩
  · obtain ⟨a, h1, h2⟩ := mem_closure_iff.mp hz V hv hzv
    exact ⟨a, mem_univ _, h2, h1⟩


private def shiftHomeo (a : G)
    (hc : ∀ g : G, Continuous (fun x : X ↦ g • x)) : X ≃ₜ X where
  toFun x := a • x
  invFun x := a⁻¹ • x
  left_inv := inv_smul_smul a
  right_inv := smul_inv_smul a
  continuous_toFun := hc a
  continuous_invFun := hc a⁻¹

/-- Each homeomorphism of the thin refinement comes from the action. An isolated
selected ultrafilter is recognisable from the topology, and agreement on an open
piece determines the group element. -/
public theorem rigidity_moved
    {R : X → X → Prop} (eqv : Equivalence R)
    (inv : ∀ (g : G) (x y : X), R x y → R (g • x) (g • y))
    (sep : Separation R)
    (moved : ∀ g : G, g ≠ 1 → Contact X {x | ¬ R (g • x) x})
    (hc : ∀ g : G, Continuous (fun x : X ↦ g • x))
    (free : ThinTopology.Free F) (hits : ThinTopology.Hits F)
    (lim : ∀ q ∈ F, ∃ x, (q : Filter X) ≤ 𝓝 x)
    (stable : ∀ g : G, ∀ q ∈ F, q.map (fun x ↦ g • x) ∈ F)
    {x₀ : X} (reach : ∀ x : X, ∃ a : G, a • x₀ = x)
    {p : Ultrafilter X} (hp : p ∈ F) (conv : (p : Filter X) ≤ 𝓝 x₀)
    (cat : ∀ S ∈ p, IsClosed S → (interior S).Nonempty)
    {A : Set X} (ha : A ∈ p) (iso : ∀ q ∈ F, A ∈ q → q = p)
    (orbit : ∀ q ∈ F, ∀ B ∈ q, (∀ r ∈ F, B ∈ r → r = q) →
      (∃ f : X → X, q = p.map f) →
      ∃ g : G, q = p.map (fun x ↦ g • x))
    (e : @Homeomorph X X (ThinTopology.topology F) (ThinTopology.topology F)) :
    ∃ g : G, ∀ x, e x = g • x := by
  let E (g : G) := closure {x : X | e x = g • x}
  have closed (g : G) : IsClosed (E g) := isClosed_closure
  have ce := @Homeomorph.continuous_toFun X X
    (ThinTopology.topology F) (ThinTopology.topology F) e
  have rel (g : G) (x : X) (hx : x ∈ E g) : R (e x) (g • x) := by
    by_contra hn
    obtain ⟨U, V, hu, hv, hxu, hxv, hd⟩ := sep.1 _ _ hn
    obtain ⟨W, _, hw, h⟩ := agreement_closure hits ce (hc g) hu hxu
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (h x ⟨hw, hx⟩) V hv hxv
    exact Set.disjoint_left.mp hd hy' hy
  have local_agree (x : X) : ∃ g : G, x ∈ E g ∧ (interior (E g)).Nonempty := by
    obtain ⟨a, rfl⟩ := reach x
    let d := @shiftHomeo X G _ _ (ThinTopology.topology F) a
      (fun g ↦ ThinTopology.continuous F (hc g) (stable g))
    let k := @Homeomorph.trans X X X (ThinTopology.topology F)
      (ThinTopology.topology F) (ThinTopology.topology F) d e
    obtain ⟨hk, hi⟩ := isolated_image free lim hp ha iso k
    obtain ⟨b, hb⟩ := orbit _ hk (k '' A)
      (Ultrafilter.mem_map.mpr (mem_of_superset ha (subset_preimage_image k A))) hi ⟨k, rfl⟩
    let g := b * a⁻¹
    let W := (fun y : X ↦ a • y) ⁻¹' E g
    have hw : IsClosed W := (closed g).preimage (hc a)
    have fixp : p.map (fun y : X ↦ b⁻¹ • k y) = p := by
      change p.map ((fun z ↦ b⁻¹ • z) ∘ k) = p
      rw [← Ultrafilter.map_map, hb, Ultrafilter.map_map]
      simp [Function.comp_def]
    have hpw : W ∈ p := by
      have hi : Function.Injective (fun y ↦ b⁻¹ • k y) := by
        let := ThinTopology.topology F
        exact (MulAction.injective b⁻¹).comp k.injective
      refine mem_of_superset (fixed hi fixp) fun y hy ↦ ?_
      apply subset_closure (s := {v : X | e v = g • v})
      change e (a • y) = (b * a⁻¹) • a • y
      rw [mul_smul, inv_smul_smul]
      have h := congrArg (fun z : X ↦ b • z) (show b⁻¹ • k y = y from hy)
      change k y = b • y
      simpa only [smul_inv_smul] using h
    have hx : x₀ ∈ W := by
      by_contra h
      exact Filter.compl_notMem hpw (conv (hw.compl_mem_nhds h))
    obtain ⟨y, hy⟩ := cat W hpw hw
    refine ⟨g, hx, a • y, mem_interior_iff_mem_nhds.mpr ?_⟩
    have h : a⁻¹ • a • y ∈ interior W := by simpa
    refine mem_of_superset ((hc a⁻¹).continuousAt (isOpen_interior.mem_nhds h)) ?_
    intro z hz
    have hz' : a⁻¹ • z ∈ W := interior_subset (show a⁻¹ • z ∈ interior W from hz)
    change a • a⁻¹ • z ∈ E g at hz'
    simpa using hz'
  obtain ⟨g, _, hg⟩ := local_agree x₀
  have all (x : X) : x ∈ E g := by
    obtain ⟨b, hx, hb⟩ := local_agree x
    have hbg : b = g := by
      by_contra h
      have hf := moved (g⁻¹ * b) (fun he ↦ h (inv_mul_eq_one.mp he).symm)
      obtain ⟨y, hyD, hy, hz⟩ :=
        (hf _ _ isOpen_interior isOpen_interior hb hg).nonempty
      apply hyD
      have h1 := rel b y (closure_minimal interior_subset (closed b) hy)
      have h2 := rel g y (closure_minimal interior_subset (closed g) hz)
      simpa [mul_smul] using inv g⁻¹ _ _ (eqv.trans (eqv.symm h1) h2)
    exact hbg ▸ hx
  refine ⟨g, fun x ↦ ?_⟩
  by_contra hn
  obtain ⟨U, hu, hx, hy⟩ := sep.2 _ _ hn
  obtain ⟨W, hw, hxw, h⟩ := agreement_closure hits ce (hc g) hu hx
  apply hy
  rw [mem_interior_iff_mem_nhds]
  have hm : g⁻¹ • g • x ∈ W := by simpa
  refine mem_of_superset ((hc g⁻¹).continuousAt (hw.mem_nhds hm)) ?_
  intro y hyy
  have hv : g • g⁻¹ • y ∈ closure U := h _ ⟨hyy, all _⟩
  simpa using hv

/-- The finite fixed set criterion for rigidity. -/
public theorem rigidity
    {R : X → X → Prop} (eqv : Equivalence R)
    (inv : ∀ (g : G) (x y : X), R x y → R (g • x) (g • y))
    (sep : Separation R)
    {D : Set X} (contact : Contact X D)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | R (g • x) x}.Finite)
    (hc : ∀ g : G, Continuous (fun x : X ↦ g • x))
    (free : ThinTopology.Free F) (hits : ThinTopology.Hits F)
    (lim : ∀ q ∈ F, ∃ x, (q : Filter X) ≤ 𝓝 x)
    (stable : ∀ g : G, ∀ q ∈ F, q.map (fun x ↦ g • x) ∈ F)
    {x₀ : X} (reach : ∀ x : X, ∃ a : G, a • x₀ = x)
    {p : Ultrafilter X} (hp : p ∈ F) (conv : (p : Filter X) ≤ 𝓝 x₀)
    (cat : ∀ S ∈ p, IsClosed S → (interior S).Nonempty)
    {A : Set X} (ha : A ∈ p) (iso : ∀ q ∈ F, A ∈ q → q = p)
    (orbit : ∀ q ∈ F, ∀ B ∈ q, (∀ r ∈ F, B ∈ r → r = q) →
      (∃ f : X → X, q = p.map f) →
      ∃ g : G, q = p.map (fun x ↦ g • x))
    (e : @Homeomorph X X (ThinTopology.topology F) (ThinTopology.topology F)) :
    ∃ g : G, ∀ x, e x = g • x := by
  refine rigidity_moved eqv inv sep ?_ hc free hits lim stable reach hp conv cat ha iso orbit e
  intro g hg U V hu hv hU hV hfin
  apply contact _ _ hu hv hU hV
  apply ((fin g hg).union hfin).subset
  rintro x ⟨hx, hw⟩
  by_cases h : R (g • x) x
  · exact .inl ⟨hx, h⟩
  · exact .inr ⟨h, hw⟩

end TopologyByExample.OpenProblems.Resolved.ContactRigid
