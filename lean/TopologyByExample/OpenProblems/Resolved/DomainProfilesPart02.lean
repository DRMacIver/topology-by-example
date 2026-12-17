/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.Spaces.ChenDcpo
import TopologyByExample.Spaces.DiscreteReals
import TopologyByExample.Spaces.DomainTheorySpaces
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.SparseTwin047
import TopologyByExample.Spaces.ChenScott

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.DomainProfilesPart02`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: LabelledProfiles.lean
section _Consolidated_001

/-!
# A coherent core-compact Scott space without local compactness

Use the second-countable version of Yuxu Chen's dcpo (arXiv:2610.22033)
in `Spaces/ChenDcpo.lean`.
Take the lower Vietoris space of finitely generated closed sets. To ensure
that every existing directed supremum is the closure of the union, add two
labels and allow arbitrary closed sets whenever a label is present. The
two one-label extensions of any closed set have exactly that set in common.
Union is continuous and gives coherence.

To rule out local compactness, cut compact neighbourhoods back to high
points and apply the countable rank and fusion arguments of He and Zhang
(arXiv:2610.17759, Theorem 4.13) already formalized in this project.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LabelledChen

abbrev X := ChenDcpo

@[ext] structure Point where
  carrier : Set X
  marks : Set Bool
  closed : IsClosed carrier
  generated : marks = ∅ → ∃ F : Set X, F.Finite ∧ carrier = closure F

def hit (U : Set X) : Set Point := {p | ∃ x ∈ p.carrier, x ∈ U}

def tagged (d : Set Bool) : Set Point := {p | d ⊆ p.marks}

instance : TopologicalSpace Point where
  IsOpen S := ∀ p ∈ S, ∃ s : Set (Set X), s.Finite ∧
    (∀ U ∈ s, IsOpen U ∧ p ∈ hit U) ∧
    ∀ q : Point, p.marks ⊆ q.marks → (∀ U ∈ s, q ∈ hit U) → q ∈ S
  isOpen_univ _ _ := ⟨∅, finite_empty, by simp, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ ha hb p hp := by
    obtain ⟨s, hs, hu, h⟩ := ha p hp.1
    obtain ⟨t, ht, hv, k⟩ := hb p hp.2
    exact ⟨s ∪ t, hs.union ht, forall_mem_union.mpr ⟨hu, hv⟩, fun q hq h' ↦
      ⟨h q hq (forall_mem_union.mp h').1, k q hq (forall_mem_union.mp h').2⟩⟩
  isOpen_sUnion _ h p hp := by
    obtain ⟨S, hs, hp⟩ := mem_sUnion.mp hp
    obtain ⟨s, ht, hu, k⟩ := h S hs p hp
    exact ⟨s, ht, hu, fun q hq h' ↦ subset_sUnion_of_mem hs (k q hq h')⟩

theorem open_hit {U : Set X} (ho : IsOpen U) : IsOpen (hit U) :=
  fun _ hp ↦ ⟨{U}, finite_singleton _, by simpa using And.intro ho hp,
    fun _ _ h ↦ h _ rfl⟩

theorem open_tagged (d : Set Bool) : IsOpen (tagged d) :=
  fun _ hp ↦ ⟨∅, finite_empty, by simp, fun _ h _ ↦ Subset.trans hp h⟩

theorem continuous_of_hits {Y : Type} [TopologicalSpace Y] {f : Y → Point}
    (hm : ∀ d, IsOpen (f ⁻¹' tagged d))
    (hh : ∀ U : Set X, IsOpen U → IsOpen (f ⁻¹' hit U)) : Continuous f := by
  apply continuous_def.mpr
  intro S h
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  obtain ⟨s, hs, hu, k⟩ := h _ hy
  refine ⟨f ⁻¹' tagged (f y).marks ∩ ⋂ U ∈ s, f ⁻¹' hit U,
    fun z hz ↦ k _ hz.1 (fun U hU ↦ mem_iInter₂.mp hz.2 U hU),
    (hm _).inter (hs.isOpen_biInter fun U hU ↦ hh U (hu U hU).1),
    Set.Subset.rfl, mem_iInter₂.mpr fun U hU ↦ (hu U hU).2⟩

theorem spec {p q : Point} :
    SpecLE p q ↔ p.carrier ⊆ q.carrier ∧ p.marks ⊆ q.marks := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    refine ⟨fun x hx ↦ ?_, h _ (open_tagged p.marks) Set.Subset.rfl⟩
    by_contra hn
    obtain ⟨_, hy, hy'⟩ := h _ (open_hit q.closed.isOpen_compl) ⟨x, hx, hn⟩
    exact hy' hy
  · rintro ⟨hc, hm⟩ S hs hp
    obtain ⟨s, -, hu, h⟩ := hs _ hp
    apply h q hm
    intro U hU
    obtain ⟨x, hx, hxu⟩ := (hu U hU).2
    exact ⟨x, hc hx, hxu⟩

instance : T0Space Point := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro x y hne
  by_contra! h
  obtain ⟨hx, hy⟩ := h
  exact hne <| Point.ext (Subset.antisymm (spec.mp hx).1 (spec.mp hy).1)
    (Subset.antisymm (spec.mp hx).2 (spec.mp hy).2)

instance : SecondCountableTopology Point := by
  classical
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis X
  have : Countable B := hc
  let A (b : Set Bool × Finset B) := tagged b.1 ∩ ⋂ V ∈ b.2, hit V.val
  refine IsTopologicalBasis.secondCountableTopology ?_ (countable_range A)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨b, rfl⟩
    exact (open_tagged _).inter (isOpen_biInter_finset fun V _ ↦ open_hit (hb.isOpen V.property))
  · intro p S hp ho
    obtain ⟨s, hs, hu, h⟩ := ho p hp
    have : Finite s := hs
    have pick (u : s) : ∃ V : B, p ∈ hit V.val ∧ V.val ⊆ u.val := by
      obtain ⟨x, hx, hxu⟩ := (hu _ u.property).2
      obtain ⟨V, hv, hxv, hvu⟩ := hb.exists_subset_of_mem_open hxu (hu _ u.property).1
      exact ⟨⟨V, hv⟩, ⟨x, hx, hxv⟩, hvu⟩
    choose g hg hs' using pick
    let t := (finite_range g).toFinset
    refine ⟨A (p.marks, t), mem_range_self _, ⟨Set.Subset.rfl, mem_iInter₂.mpr ?_⟩, ?_⟩
    · intro V hV
      obtain ⟨u, rfl⟩ := (finite_range g).mem_toFinset.mp hV
      exact hg u
    · intro q hq
      refine h _ hq.1 fun U hU ↦ ?_
      let u : s := ⟨U, hU⟩
      obtain ⟨x, hx, hv⟩ := mem_iInter₂.mp hq.2 (g u)
        ((finite_range g).mem_toFinset.mpr (mem_range_self u))
      exact ⟨x, hx, hs' u hv⟩

def gen (d : Set Bool) {F : Set X} (h : F.Finite) : Point :=
  ⟨closure F, d, isClosed_closure, fun _ ↦ ⟨F, h, rfl⟩⟩

def atom (x : X) : Point := gen ∅ (finite_singleton x)

theorem atom_le {x : X} {p : Point} : SpecLE (atom x) p ↔ x ∈ p.carrier := by
  rw [spec]
  exact ⟨fun h ↦ h.1 (subset_closure (mem_singleton x)),
    fun h ↦ ⟨closure_minimal (singleton_subset_iff.mpr h) p.closed, empty_subset _⟩⟩

theorem atom_hit {U : Set X} (hu : IsOpen U) : atom ⁻¹' hit U = U := by
  ext x
  exact ⟨fun ⟨y, hy, hy'⟩ ↦ specLE_iff_forall_isOpen.mp
    (show SpecLE y x from hy) U hu hy', fun hx ↦ ⟨x, subset_closure (mem_singleton x), hx⟩⟩

theorem continuous_atom : Continuous atom := by
  apply continuous_of_hits
  · intro d
    change IsOpen {x : X | d ⊆ (∅ : Set Bool)}
    exact isOpen_const
  · intro U ho
    rw [atom_hit ho]
    exact ho

def join (p q : Point) : Point :=
  ⟨p.carrier ∪ q.carrier, p.marks ∪ q.marks, p.closed.union q.closed, by
    intro h
    have h₁ := eq_empty_of_subset_empty (show p.marks ⊆ ∅ from h ▸ subset_union_left)
    have h₂ := eq_empty_of_subset_empty (show q.marks ⊆ ∅ from h ▸ subset_union_right)
    obtain ⟨s, hs, he⟩ := p.generated h₁
    obtain ⟨t, ht, hf⟩ := q.generated h₂
    exact ⟨s ∪ t, hs.union ht, by rw [he, hf, closure_union]⟩⟩

theorem join_le {p q r : Point} :
    SpecLE (join p q) r ↔ SpecLE p r ∧ SpecLE q r := by
  simp only [spec, join, union_subset_iff]
  exact and_and_and_comm

theorem continuous_join : Continuous (fun y : Point × Point ↦ join y.1 y.2) := by
  apply continuous_of_hits
  · intro d
    apply isOpen_iff_forall_mem_open.mpr
    intro y hy
    refine ⟨tagged y.1.marks ×ˢ tagged y.2.marks, fun z hz ↦ ?_,
      (open_tagged _).prod (open_tagged _), Set.Subset.rfl, Set.Subset.rfl⟩
    exact Subset.trans hy (union_subset_union hz.1 hz.2)
  · intro U hu
    have he : (fun y : Point × Point ↦ join y.1 y.2) ⁻¹' hit U =
        Prod.fst ⁻¹' hit U ∪ Prod.snd ⁻¹' hit U := by
      ext y
      simp only [mem_preimage, hit, join, mem_ofPred, mem_union, or_and_right, exists_or]
    rw [he]
    exact ((open_hit hu).preimage continuous_fst).union ((open_hit hu).preimage continuous_snd)

instance : CoherentSpace Point where
  isCompact_inter K L hk hks hl hls := by
    have he : K ∩ L = (fun y : Point × Point ↦ join y.1 y.2) '' (K ×ˢ L) := by
      ext p
      constructor
      · intro hp
        exact ⟨(p, p), hp, by simp [join]⟩
      · rintro ⟨⟨x, y⟩, h, rfl⟩
        obtain ⟨hx, hy⟩ := join_le.mp (specLE_refl (join x y))
        exact ⟨isSaturated_iff_forall_specLE.mp hks _ h.1 _ hx,
          isSaturated_iff_forall_specLE.mp hls _ h.2 _ hy⟩
    rw [he]
    exact (hk.prod hl).image continuous_join

/-- The extra labels make the two coordinates of any existing supremum independent. -/
theorem sup_sub {D : Set Point} {p : Point} (h : IsSpecLUB D p) :
    p.carrier ⊆ closure (⋃ q ∈ D, q.carrier) ∧ p.marks ⊆ ⋃ q ∈ D, q.marks := by
  let test (b : Bool) : Point :=
    ⟨closure (⋃ q ∈ D, q.carrier), insert b (⋃ q ∈ D, q.marks), isClosed_closure,
      fun hh ↦ (by simp at hh)⟩
  have ht (b) : SpecLE p (test b) := h.2 _ fun q hq ↦ spec.mpr
    ⟨Subset.trans (subset_biUnion_of_mem hq) subset_closure,
      Subset.trans (subset_biUnion_of_mem hq) (subset_insert _ _)⟩
  refine ⟨(spec.mp (ht true)).1, fun b hb ↦ ?_⟩
  have hm := (spec.mp (ht (!b))).2 hb
  exact (mem_insert_iff.mp hm).resolve_left (by cases b <;> decide)

theorem open_scott {S : Set Point} (ho : IsOpen S) : IsScottOpenSpec S := by
  refine ⟨IsOpen.isSaturated ho, fun D hn hd p hs hp ↦ ?_⟩
  obtain ⟨s, hf, hu, k⟩ := ho p hp
  have combine {I : Type} {a : Set I} (ha : a.Finite) (R : I → Point → Prop)
      (hr : ∀ i q r, R i q → SpecLE q r → R i r)
      (he : ∀ i ∈ a, ∃ q ∈ D, R i q) :
      ∃ q ∈ D, ∀ i ∈ a, R i q := by
    induction a, ha using Set.Finite.induction_on with
    | empty => exact ⟨_, hn.choose_spec, by simp⟩
    | @insert i a h _ ih =>
      obtain ⟨y, hy, hiy⟩ := he i (mem_insert _ _)
      obtain ⟨x, hx, hx'⟩ := ih fun j hj ↦ he j (mem_insert_of_mem _ hj)
      obtain ⟨z, hz, hxz, hyz⟩ := hd _ hx _ hy
      refine ⟨z, hz, forall_mem_insert.mpr ⟨hr i _ _ hiy hyz,
        fun j hj ↦ hr j _ _ (hx' j hj) hxz⟩⟩
  obtain ⟨q, hq, hqm⟩ := combine p.marks.toFinite (fun b q ↦ b ∈ q.marks)
    (fun _ _ _ hb h ↦ (spec.mp h).2 hb) fun b hb ↦ by
      obtain ⟨q, hq, hbq⟩ := mem_iUnion₂.mp ((sup_sub hs).2 hb)
      exact ⟨q, hq, hbq⟩
  have meet (U : Set X) (hU : U ∈ s) : ∃ r ∈ D, r ∈ hit U := by
    obtain ⟨x, hx, hxu⟩ := (hu U hU).2
    obtain ⟨y, hy, hc⟩ := mem_closure_iff.mp ((sup_sub hs).1 hx) U (hu U hU).1 hxu
    obtain ⟨r, hr, hyr⟩ := mem_iUnion₂.mp hc
    exact ⟨r, hr, y, hyr, hy⟩
  obtain ⟨r, hr, hr'⟩ := combine hf (fun U r ↦ r ∈ hit U) (by
    rintro _ _ _ ⟨x, hx, hu⟩ h
    exact ⟨x, (spec.mp h).1 hx, hu⟩) meet
  obtain ⟨z, hz, hqz, hrz⟩ := hd _ hq _ hr
  exact ⟨z, hz, k z (Subset.trans (fun {_} hb ↦ hqm _ hb) (spec.mp hqz).2)
    (fun U hU ↦ specLE_iff_forall_isOpen.mp hrz _ (open_hit (hu U hU).1) (hr' U hU))⟩

/-- A finite set of generators suffices for a Scott-open test. -/
theorem finite_test {S : Set Point} (ho : IsScottOpenSpec S) {p : Point} (hp : p ∈ S) :
    ∃ q ∈ S, SpecLE q p ∧ ∃ F : Set X, F.Finite ∧ q.carrier = closure F := by
  let D := {q : Point | SpecLE q p ∧ ∃ F : Set X, F.Finite ∧ q.carrier = closure F}
  have small {F : Set X} (hf : F.Finite) (hs : F ⊆ p.carrier) :
      gen p.marks hf ∈ D :=
    ⟨spec.mpr ⟨closure_minimal hs p.closed, Set.Subset.rfl⟩, F, hf, rfl⟩
  have hn : D.Nonempty := ⟨_, small finite_empty (empty_subset _)⟩
  have hd : DirectedOn SpecLE D := by
    rintro x ⟨hx, F, hf, hx'⟩ y ⟨hy, G, hg, hy'⟩
    refine ⟨join x y, ⟨join_le.mpr ⟨hx, hy⟩, F ∪ G, hf.union hg,
      by simp only [join, hx', hy', closure_union]⟩, join_le.mp (specLE_refl _)⟩
  have hl : IsSpecLUB D p := by
    refine ⟨fun _ h ↦ h.1, fun r h ↦ spec.mpr ⟨fun x hx ↦ ?_, ?_⟩⟩
    · exact (spec.mp (h _ (small (finite_singleton x) (singleton_subset_iff.mpr hx)))).1
        (subset_closure (mem_singleton _))
    · exact (spec.mp (h _ (small finite_empty (empty_subset _)))).2
  obtain ⟨q, hq, hq'⟩ := ho.2 D hn hd p hl hp
  exact ⟨q, hq', hq⟩

/-- A finite list of generators is parametrised by a finite product. Every
neighbourhood in the product has an image whose saturation is a neighbourhood. -/
theorem product_witness (d : Set Bool) {F : Set X} (hf : F.Finite) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CoreCompactSpace Y ∧ ScottTopologySpace Y ∧
      ∃ f : Y → Point, Continuous f ∧ ∃ y : Y, f y = gen d hf ∧
        ∀ V : Set Y, IsOpen V → y ∈ V → ∃ W : Set Point, IsOpen W ∧ f y ∈ W ∧
          ∀ q ∈ W, ∃ z ∈ V, SpecLE (f z) q := by
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    let x := ChenDcpo.ground (fun _ ↦ ∅)
    refine ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦ gen d finite_empty,
      continuous_const, x, rfl, fun V _ hv ↦ ⟨_, open_tagged d, Set.Subset.rfl,
        fun q hq ↦ ⟨x, hv, spec.mpr ⟨?_, hq⟩⟩⟩⟩
    simp [gen]
  | @insert x F hx hf ih =>
    obtain ⟨Y, t, hc, hs, f, hf', y, he, h⟩ := ih
    let g (z : X × Y) := join (atom z.1) (f z.2)
    refine ⟨X × Y, inferInstance, inferInstance, scott_prod_of_coreCompact_left, g,
      continuous_join.comp ((continuous_atom.comp continuous_fst).prodMk
        (hf'.comp continuous_snd)), (x, y), ?_, ?_⟩
    · apply Point.ext
      · simp only [g, join, he, atom, gen, ← closure_union, singleton_union]
      · simp [g, join, he, atom, gen]
    intro V ho hv
    obtain ⟨A, B, ha, hb, hxa, hyb, hsub⟩ := isOpen_prod_iff.mp ho x y hv
    obtain ⟨W, hw, hyw, hw'⟩ := h B hb hyb
    have hj := join_le.mp (specLE_refl (g (x, y)))
    refine ⟨hit A ∩ W, (open_hit ha).inter hw,
      ⟨⟨x, atom_le.mp hj.1, hxa⟩, specLE_iff_forall_isOpen.mp hj.2 _ hw hyw⟩, ?_⟩
    rintro q ⟨⟨a, haq, ha'⟩, hq⟩
    obtain ⟨b, hb', hbq⟩ := hw' q hq
    exact ⟨(a, b), hsub ⟨ha', hb'⟩, join_le.mpr ⟨atom_le.mpr haq, hbq⟩⟩

theorem pullback {Y : Type} [TopologicalSpace Y] [ScottTopologySpace Y]
    {S : Set Point} (ho : IsScottOpenSpec S) {f : Y → Point} (hf : Continuous f) :
    IsOpen (f ⁻¹' S) := by
  apply (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
  refine ⟨isSaturated_iff_forall_specLE.mpr fun _ hx _ hxy ↦
    isSaturated_iff_forall_specLE.mp ho.1 _ hx _ (hxy.map hf), ?_⟩
  intro D hn hd y hs hy
  have hl : IsSpecLUB (f '' D) (f y) := by
    refine ⟨by rintro _ ⟨d, hd', rfl⟩; exact (hs.1 _ hd').map hf, ?_⟩
    intro p hp
    apply specLE_iff_forall_isOpen.mpr
    intro U hu hy'
    obtain ⟨d, hd', hdu⟩ := ((ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mp
      (hu.preimage hf)).2 D hn hd y hs hy'
    exact specLE_iff_forall_isOpen.mp (hp _ ⟨d, hd', rfl⟩) U hu hdu
  obtain ⟨_, ⟨d, hd', rfl⟩, hdu⟩ := ho.2 _ (hn.image f) (directed_image_spec hf hd) _ hl hy
  exact ⟨d, hd', hdu⟩

/-- The product witnesses simultaneously identify the Scott topology and
provide the smaller open sets required for core compactness. -/
theorem shrink {S : Set Point} (ho : IsScottOpenSpec S) {p : Point} (hp : p ∈ S) :
    ∃ W : Set Point, IsOpen W ∧ p ∈ W ∧ WayBelowOpen W S := by
  obtain ⟨q, hq, hqp, F, hf, he⟩ := finite_test ho hp
  obtain ⟨Y, t, hc, hs, f, hf', y, hy, h⟩ := product_witness q.marks hf
  have hyq : f y = q := hy.trans (Point.ext he.symm rfl)
  obtain ⟨V, hv, hyv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ (pullback ho hf') y
    (show f y ∈ S from hyq.symm ▸ hq)
  obtain ⟨W, hW, hyw, hW'⟩ := h V hv hyv
  refine ⟨W, hW, specLE_iff_forall_isOpen.mp hqp W hW (hyq ▸ hyw), ?_, ?_⟩
  · intro r hr
    obtain ⟨z, hz, hzr⟩ := hW' r hr
    exact isSaturated_iff_forall_specLE.mp ho.1 _ (hw.1 hz) _ hzr
  intro C hc hcov
  have hsub : f ⁻¹' S ⊆ ⋃₀ (preimage f '' C) := by
    intro z hz
    obtain ⟨U, hu, hzu⟩ := mem_sUnion.mp (hcov hz)
    exact mem_sUnion.mpr ⟨_, ⟨U, hu, rfl⟩, hzu⟩
  obtain ⟨D, hd, hfin, ht⟩ := hw.2 _ (by
    rintro _ ⟨U, hu, rfl⟩
    exact (hc U hu).preimage hf') hsub
  obtain ⟨A, ha, hfa, rfl⟩ := hfin.exists_subset_finite_image_eq hd
  refine ⟨A, ha, hfa, fun r hr ↦ ?_⟩
  obtain ⟨z, hz, hzr⟩ := hW' r hr
  obtain ⟨_, ⟨U, hu, rfl⟩, hzu⟩ := mem_sUnion.mp (ht hz)
  exact mem_sUnion.mpr ⟨U, hu, specLE_iff_forall_isOpen.mp hzr U (hc U (ha hu)) hzu⟩

instance : ScottTopologySpace Point where
  isOpen_iff_isScottOpenSpec _ := ⟨open_scott, fun h ↦
    isOpen_iff_forall_mem_open.mpr fun _ hp ↦ by
      obtain ⟨W, hw, hp', hs⟩ := shrink h hp
      exact ⟨W, hs.1, hw, hp'⟩⟩

instance : CoreCompactSpace Point where
  exists_wayBelowOpen _ h _ hp := shrink (open_scott h) hp

theorem inter_cut {U F : Set X} (hu : IsOpen U) :
    closure F ∩ U ⊆ closure (F ∩ U) := by
  intro x hx
  apply mem_closure_iff.mpr
  intro V hv hxv
  obtain ⟨y, ⟨hyv, hyu⟩, hy⟩ := mem_closure_iff.mp hx.1 _ (hv.inter hu) ⟨hxv, hx.2⟩
  exact ⟨y, hyv, hy, hyu⟩

/-- Retain only generators in an open set. -/
def cut (U : Set X) (hu : IsOpen U) (p : Point) : Point :=
  ⟨closure (p.carrier ∩ U), p.marks, isClosed_closure, by
    intro hm
    obtain ⟨F, hf, he⟩ := p.generated hm
    refine ⟨F ∩ U, hf.inter_of_left _, ?_⟩
    rw [he]
    exact Subset.antisymm
      (closure_minimal ((inter_cut hu)) isClosed_closure)
      (closure_mono (inter_subset_inter subset_closure subset_rfl))⟩

theorem continuous_cut {U : Set X} (hu : IsOpen U) : Continuous (cut U hu) := by
  apply continuous_of_hits
  · exact open_tagged
  intro V hv
  have he : cut U hu ⁻¹' hit V = hit (U ∩ V) := by
    ext p
    constructor
    · rintro ⟨x, hx, hxv⟩
      obtain ⟨y, hyv, hy, hyu⟩ := mem_closure_iff.mp hx V hv hxv
      exact ⟨y, hy, hyu, hyv⟩
    · rintro ⟨x, hx, hxu, hxv⟩
      exact ⟨x, subset_closure ⟨hx, hxu⟩, hxv⟩
  rw [he]
  exact open_hit (hu.inter hv)

theorem cut_atom {U : Set X} (hu : IsOpen U) {x : X} (hx : x ∈ U) :
    cut U hu (atom x) = atom x := by
  refine Point.ext (Subset.antisymm (closure_minimal inter_subset_left (atom x).closed) ?_) rfl
  exact closure_mono (singleton_subset_iff.mpr ⟨subset_closure (mem_singleton _), hx⟩)

theorem above_cut {U : Set X} (hu : IsOpen U) {p : Point} (hm : p.marks = ∅)
    {x : X} (hx : x ∈ (cut U hu p).carrier) :
    ∃ y ∈ (cut U hu p).carrier, y ∈ U ∧ SpecLE x y := by
  obtain ⟨F, hf, he⟩ := p.generated hm
  change x ∈ closure (p.carrier ∩ U) at hx
  rw [he] at hx
  have h : x ∈ closure (F ∩ U) :=
    closure_minimal (inter_cut hu) isClosed_closure hx
  have hf' : (F ∩ U).Finite := hf.inter_of_left _
  have hc : IsClosed (⋃ y ∈ F ∩ U, closure {y}) :=
    hf'.isClosed_biUnion fun _ _ ↦ isClosed_closure
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp
    (closure_minimal (fun z hz ↦ mem_iUnion₂.mpr ⟨z, hz, subset_closure (mem_singleton z)⟩) hc h)
  exact ⟨y, subset_closure ⟨he.symm ▸ subset_closure hy.1, hy.2⟩, hy.2, hxy⟩

abbrev Region := {U : Set X // IsOpen U ∧ U.Nonempty}

def neat (U : Set X) (p : Point) : Prop :=
  p ∈ hit U ∧ ∀ x ∈ p.carrier, ∃ y ∈ p.carrier, y ∈ U ∧ SpecLE x y

/-- Cut a compact neighbourhood of a singleton back to an open set. -/
theorem local_layer (_hc : LocallyCompactSpace Point) (U : Region) :
    ∃ (V : Region) (K : Set Point), V.val ⊆ U.val ∧ atom '' V.val ⊆ K ∧
      IsCompact K ∧ ∀ p ∈ K, neat U.val p := by
  obtain ⟨x, hx⟩ := U.property.2
  have ho := U.property.1
  obtain ⟨K, hk, hsub, hc⟩ := LocallyCompactSpace.local_compact_nhds (atom x) _
    ((open_hit ho).mem_nhds (show atom x ∈ hit U.val by
      exact ⟨x, subset_closure (mem_singleton _), hx⟩))
  let E := {p : Point | p.marks = ∅}
  have he : IsClosed E := by
    have eq : E = (tagged {true} ∪ tagged {false})ᶜ := by
      ext p
      simp only [E, mem_ofPred, mem_compl_iff, mem_union, tagged, singleton_subset_iff]
      exact ⟨fun h ↦ by simp [h], fun h ↦ eq_empty_iff_forall_notMem.mpr
        (by
          rintro (_ | _) hb
          · exact h (Or.inr hb)
          · exact h (Or.inl hb))⟩
    rw [eq]
    exact ((open_tagged _).union (open_tagged _)).isClosed_compl
  let V := U.val ∩ atom ⁻¹' interior K
  refine ⟨⟨V, ho.inter (isOpen_interior.preimage continuous_atom),
      x, hx, mem_interior_iff_mem_nhds.mpr hk⟩,
    cut _ ho '' (K ∩ E), inter_subset_left, ?_, (hc.inter_right he).image (continuous_cut ho), ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    exact ⟨atom y, ⟨interior_subset hy.2, rfl⟩, cut_atom ho hy.1⟩
  · rintro _ ⟨p, hp, rfl⟩
    obtain ⟨y, hy, hy'⟩ := hsub hp.1
    exact ⟨⟨y, subset_closure ⟨hy, hy'⟩, hy'⟩, fun _ h ↦ above_cut ho hp.2 h⟩

open SecondScott

/-- The compact layers need not themselves be saturated. Apply the survival
criterion to their saturations, then fuse inside the original compact sets. -/
theorem chain (U V : ℕ → Region) (K : ℕ → Set Point)
    (hV : ∀ n, (V n).val ⊆ (U n).val)
    (hU : ∀ n, (U (n + 1)).val ⊆ (V n).val)
    (ha : ∀ n, atom '' (V n).val ⊆ K n)
    (hk : ∀ n, IsCompact (K n)) (ht : ∀ n, K n ⊆ hit (U n).val) :
    ∃ z : ℕ → Point, (∀ i, ∃ j ≥ i, z i ∈ K j) ∧ ∀ i, SpecLE (z i) (z (i + 1)) := by
  let M := fun i ↦ {x ∈ K i | ∀ y ∈ K i, SpecLE y x → y = x}
  have hm (i) (x) (hx : x ∈ hit (V i).val) : ∃ y ∈ M i, SpecLE y x := by
    obtain ⟨a, ha', hav⟩ := hx
    obtain ⟨y, hy, he, hmin⟩ := exists_minimal_below (hk i) (ha i (mem_image_of_mem _ hav))
    exact ⟨y, ⟨hy, hmin⟩, he.trans (atom_le.mpr ha')⟩
  have hne (i) : (M i).Nonempty := by
    obtain ⟨a, ha⟩ := (V i).property.2
    obtain ⟨y, hy, -⟩ := hm i (atom a) ⟨a, subset_closure (mem_singleton _), ha⟩
    exact ⟨y, hy⟩
  have hanti : Antitone fun n ↦ (U n).val :=
    antitone_nat_of_succ_le fun n ↦ (hU n).trans (hV n)
  have late (n i : ℕ) (hn : i + 1 ≤ n) : K n ⊆ hit (V i).val := by
    intro x hx
    obtain ⟨a, ha, hau⟩ := ht n hx
    exact ⟨a, ha, hU i (hanti hn hau)⟩
  have h0 (a) : (M 0 ∩ survivors M a).Nonempty := by
    apply survivors_nonempty M (fun n ↦ saturation (K n)) (fun n ↦ IsCompact.saturation (hk n))
      hne univ isClosed_univ (fun _ ↦ subset_univ _) _ a 0
    intro i
    refine ⟨_, open_hit (V i).property.1, fun x hx ↦ hm i x hx.1, i + 1, ?_, ?_⟩
    · intro q hq
      obtain ⟨y, hy, hyq⟩ := mem_saturation_iff.mp hq
      exact specLE_iff_forall_isOpen.mp hyq _ (open_hit (V i).property.1)
        (late _ i le_rfl hy)
    filter_upwards [eventually_ge_atTop (i + 1+1)] with n hn
    intro q hq
    obtain ⟨y, hy, hyq⟩ := hm (i + 1) q (late _ _ hn hq.1)
    exact mem_saturation_iff.mpr ⟨y, hy.1, hyq⟩
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis Point
  obtain ⟨x, -⟩ := hne 0
  obtain ⟨A, ha, -⟩ := hb.exists_subset_of_mem_open (mem_univ x) isOpen_univ
  obtain ⟨b, rfl⟩ := hc.exists_eq_range ⟨A, ha⟩
  exact compact_chain K M b hb hk (fun _ _ h ↦ h)
    (survivors M) (survivors_antitone M) h0 (fun i _ _ _ h β hβ ↦ extend M h β hβ (i + 1))

/-- Follow one generator up a chain of cut layers. -/
theorem follow (z : ℕ → Point) (R : ℕ → Set X)
    (hz : ∀ i, neat (R i) (z i)) (hs : ∀ i, SpecLE (z i) (z (i + 1))) :
    ∃ p : X, ∀ i, IsOpen (R i) → p ∈ R i := by
  let G (i : ℕ) := {x : X // x ∈ (z i).carrier ∧ x ∈ R i}
  have step (i : ℕ) (x : G i) : ∃ y : G (i + 1), SpecLE x.val y.val := by
    obtain ⟨y, hy, hr, hxy⟩ := (hz (i + 1)).2 _ ((spec.mp (hs i)).1 x.property.1)
    exact ⟨⟨y, hy, hr⟩, hxy⟩
  obtain ⟨a, ha, ha'⟩ := (hz 0).1
  choose advance hn using step
  let f : ∀ i, G i := Nat.rec (motive := G) ⟨a, ha, ha'⟩ advance
  let g := fun i ↦ (f i).val
  have hm (i j : ℕ) (h : i ≤ j) : SpecLE (g i) (g j) := by
    induction h with
    | refl => exact specLE_refl _
    | @step j h ih => exact ih.trans (hn j (f j))
  have hd : DirectedOn SpecLE (range g) := directedOn_range.mpr fun i j ↦
    ⟨max i j, hm i _ (le_max_left i j), hm j _ (le_max_right i j)⟩
  obtain ⟨p, hp, -⟩ := DSpace.exists_lub_and_mem_closure _ (range_nonempty g) hd
  exact ⟨p, fun i ho ↦ specLE_iff_forall_isOpen.mp (hp.1 _ (mem_range_self i))
    _ ho (f i).property.2⟩

theorem not_locallyCompact : ¬LocallyCompactSpace Point := by
  intro hc
  apply ChenDcpo.not_baireSpace
  constructor
  intro A ho hd
  apply dense_iff_inter_open.mpr
  intro O hO hO'
  choose V K hV ha hk ht using local_layer hc
  let U : ℕ → Region := Nat.rec (motive := fun _ ↦ Region) ⟨O, hO, hO'⟩ fun n W ↦
    ⟨(V W).val ∩ A n, (V W).property.1.inter (ho n),
      (hd n).inter_open_nonempty _ (V W).property.1 (V W).property.2⟩
  have hU (n) : (U (n + 1)).val ⊆ (V (U n)).val := inter_subset_left
  have hanti : Antitone fun n ↦ (U n).val :=
    antitone_nat_of_succ_le fun n ↦ (hU n).trans (hV _)
  obtain ⟨z, hz, hs⟩ := chain U (V ∘ U) (K ∘ U) (fun _ ↦ hV _) hU
    (fun _ ↦ ha _) (fun _ ↦ hk _) (fun _ _ h ↦ (ht _ _ h).1)
  choose j hj hmem using hz
  obtain ⟨p, hp⟩ := follow z (fun i ↦ (U (j i)).val)
    (fun i ↦ ht _ _ (hmem i)) hs
  have hp' (i) : p ∈ (U i).val := hanti (hj i) (hp i (U _).property.1)
  exact ⟨p, hp' 0, mem_iInter.mpr fun i ↦ (show p ∈ (V (U i)).val ∩ A i from hp' (i + 1)).2⟩

theorem baire_of_top {Y : Type} [TopologicalSpace Y] (p : Y) (h : ∀ y, SpecLE y p) :
    BaireSpace Y where
  baire_property f ho hd := by
    apply dense_iff_inter_open.mpr
    rintro U hu ⟨x, hx⟩
    refine ⟨p, specLE_iff_forall_isOpen.mp (h x) _ hu hx, mem_iInter.mpr fun n ↦ ?_⟩
    have : Nonempty Y := ⟨p⟩
    obtain ⟨y, hy⟩ := (hd n).nonempty
    exact specLE_iff_forall_isOpen.mp (h y) _ (ho n) hy

instance : BaireSpace Point :=
  baire_of_top ⟨univ, univ, isClosed_univ, fun h ↦ by simp at h⟩ fun _ ↦
    spec.mpr ⟨subset_univ _, subset_univ _⟩

theorem not_d : ¬DSpace Point := by
  classical
  intro h
  let D := {p : Point | p.marks = ∅}
  have hn : D.Nonempty := ⟨gen ∅ finite_empty, rfl⟩
  have hd : DirectedOn SpecLE D := by
    intro p hp q hq
    change p.marks = ∅ at hp
    change q.marks = ∅ at hq
    exact ⟨join p q, show p.marks ∪ q.marks = ∅ by simp [hp, hq], join_le.mp (specLE_refl _)⟩
  obtain ⟨p, hl, hp⟩ := h.exists_lub_and_mem_closure _ hn hd
  have hm : p.marks = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro b hb
    obtain ⟨q, hq, hq'⟩ := mem_closure_iff.mp hp _ (open_tagged {b})
      (singleton_subset_iff.mpr hb)
    have : b ∈ q.marks := singleton_subset_iff.mp hq
    rw [show q.marks = ∅ from hq'] at this
    exact this
  obtain ⟨F, hf, he⟩ := p.generated hm
  have hall : univ ⊆ closure F := by
    rw [← he]
    exact fun x _ ↦ atom_le.mp (hl.1 (atom x) rfl)
  let C := (fun x : X ↦ closure {x}) '' F
  have hfin : C.Finite := hf.image _
  have hu : IsIrreducible (univ : Set X) := ⟨univ_nonempty,
    PreirreducibleSpace.isPreirreducible_univ⟩
  have hcl : ∀ Z ∈ C, IsClosed Z := by rintro _ ⟨_, _, rfl⟩; exact isClosed_closure
  have hc : univ ⊆ ⋃₀ C := by
    apply hall.trans
    apply closure_minimal _ (hfin.isClosed_sUnion hcl)
    exact fun x hx ↦ mem_sUnion.mpr ⟨_, ⟨x, hx, rfl⟩, subset_closure (mem_singleton _)⟩
  obtain ⟨Z, hZ, hZ'⟩ := isIrreducible_iff_sUnion_isClosed.mp hu hfin.toFinset
    (fun _ hz ↦ hcl _ (hfin.mem_toFinset.mp hz)) (by simpa using hc)
  obtain ⟨x, _, rfl⟩ := hfin.mem_toFinset.mp hZ
  exact ChenDcpo.not_baireSpace (baire_of_top x fun _ ↦ hZ' trivial)

theorem not_countable : ¬Countable Point :=
  fun _ ↦ not_locallyCompact CountableScott.locallyCompactSpace_of_firstCountable

theorem not_td : ¬TDSpace Point := by
  intro _
  have : AlexandrovDiscrete Point := alexandrovDiscrete_of_tdSpace_of_scott
  have : BSpace Point := bSpace_of_alexandrovDiscrete
  have : CSpace Point := cSpace_of_bSpace
  exact not_locallyCompact locallyCompactSpace_of_cSpace

end TopologyByExample.LabelledChen

namespace TopologyByExample.OpenProblems.Solutions.LabelledProfiles

open DomainProfiles LabelledChen

private structure Obstructions (Y : Type) [TopologicalSpace Y] : Prop where
  not_d : ¬DSpace Y
  not_lc : ¬LocallyCompactSpace Y
  not_td : ¬TDSpace Y
  uncountable : ¬Countable Y

private theorem start : Obstructions Point :=
  ⟨not_d, not_locallyCompact, not_td, not_countable⟩

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]

private theorem Obstructions.add (h : Obstructions Y) (Z : Type) [TopologicalSpace Z] :
    Obstructions (Y ⊕ Z) :=
  ⟨fun hd ↦ h.not_d (dSpace_sum_iff.mp hd).1,
    fun hl ↦ h.not_lc (locallyCompactSpace_sum_iff.mp hl).1,
    fun ht ↦ h.not_td (tdSpace_sum_iff.mp ht).1,
    fun hn ↦ h.uncountable (countable_sum_iff.mp hn).1⟩

private theorem Obstructions.bottom (h : Obstructions Y) : Obstructions (OpenExtension Y) :=
  ⟨fun hd ↦ h.not_d (OpenExtension.dSpace_iff.mp hd),
    fun hl ↦ h.not_lc (OpenExtension.locallyCompactSpace_iff.mp hl),
    fun ht ↦ h.not_td (OpenExtension.tdSpace_iff.mp ht),
    fun hn ↦ h.uncountable (OpenExtension.countable_iff.mp hn)⟩

local instance discreteScott [DiscreteTopology Y] : ScottTopologySpace Y := by
  have : BSpace Y := bSpace_of_alexandrovDiscrete
  have : CSpace Y := cSpace_of_bSpace
  have : DSpace Y := dSpace_of_t1Space
  exact scottTopologySpace_of_cSpace_of_dSpace

local instance discreteCore [DiscreteTopology Y] : CoreCompactSpace Y :=
  coreCompactSpace_of_locallyCompactSpace

local instance discreteCoherent [DiscreteTopology Y] : CoherentSpace Y := by
  have : KCSpace Y := ⟨fun K _ ↦ isClosed_discrete K⟩
  exact coherentSpace_of_kcSpace

private abbrev Small := Point ⊕ ℕ
private abbrev Wide := Small ⊕ WithDiscreteTopology ℝ
private abbrev Tall := Small ⊕ OmegaOneSuccScottSpace

private theorem small : Obstructions Small := start.add ℕ
private theorem wide : Obstructions Wide := small.add _
private theorem tall : Obstructions Tall := small.add _

private theorem small_nc : ¬CompactSpace Small :=
  fun h ↦ by
    have := (compactSpace_sum_iff.mp h).2
    have : Finite ℕ := finite_of_compact_of_discrete
    exact _root_.not_finite ℕ

private theorem wide_ns : ¬SecondCountableTopology Wide := by
  intro h
  have := (secondCountableTopology_sum_iff.mp h).2
  have : Countable (WithDiscreteTopology ℝ) := separableSpace_iff_countable.mp inferInstance
  exact DiscreteReals.not_countable this

private theorem tall_nf : ¬FirstCountableTopology Tall :=
  fun h ↦ OmegaOneSuccScottSpace.not_firstCountableTopology
    (firstCountableTopology_sum_iff.mp h).2

local instance smallBaire : BaireSpace Small :=
  baireSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩

local instance wideBaire : BaireSpace Wide :=
  baireSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩

local instance tallBaire : BaireSpace Tall :=
  baireSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩

local instance bottomBaire [BaireSpace Y] : BaireSpace (OpenExtension Y) :=
  OpenExtension.baireSpace_iff.mpr inferInstance

private theorem tall_nc : ¬CompactSpace Tall :=
  fun h ↦ small_nc (compactSpace_sum_iff.mp h).1

private theorem wide_nc : ¬CompactSpace Wide :=
  fun h ↦ small_nc (compactSpace_sum_iff.mp h).1

private theorem up_nc (h : ¬CompactSpace Y) : ¬CompactSpace (Y ⊕ NatUpperSpace) :=
  fun hc ↦ h (compactSpace_sum_iff.mp hc).1

private theorem up_nb (Y : Type) [TopologicalSpace Y] : ¬BaireSpace (Y ⊕ NatUpperSpace) :=
  fun h ↦ NatUpperSpace.not_baireSpace (baireSpace_sum_iff.mp h).2

private theorem up_nf (h : ¬FirstCountableTopology Y) :
    ¬FirstCountableTopology (Y ⊕ NatUpperSpace) :=
  fun he ↦ h (firstCountableTopology_sum_iff.mp he).1

private theorem up_ns (h : ¬SecondCountableTopology Y) :
    ¬SecondCountableTopology (Y ⊕ NatUpperSpace) :=
  fun he ↦ h (secondCountableTopology_sum_iff.mp he).1

/-- TBE-OP-6094. Noncompact, non-Baire, not first countable. -/
public theorem op6094 : DomainProfile00000000100100010000000 := by
  have h := (tall.add NatUpperSpace)
  have hf : ¬FirstCountableTopology (Tall ⊕ NatUpperSpace) := up_nf tall_nf
  exact ⟨(Tall ⊕ NatUpperSpace), inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, up_nc tall_nc, h.not_lc, inferInstance, hf, up_nb Tall,
    h.not_td, h.uncountable, fun _ ↦ hf inferInstance⟩

/-- TBE-OP-6095. Noncompact, Baire, not first countable. -/
public theorem op6095 : DomainProfile00000000100100010000001 := by
  have h := tall
  have hf : ¬FirstCountableTopology Tall := tall_nf
  exact ⟨Tall, inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, tall_nc, h.not_lc, inferInstance, hf, inferInstance, h.not_td,
    h.uncountable, fun _ ↦ hf inferInstance⟩

/-- TBE-OP-6096. Noncompact, non-Baire, first countable with no countable base. -/
public theorem op6096 : DomainProfile00000000100100010000100 := by
  have h := (wide.add NatUpperSpace)
  exact ⟨(Wide ⊕ NatUpperSpace), inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, up_nc wide_nc, h.not_lc, inferInstance, inferInstance,
    up_ns wide_ns, up_nb Wide, h.not_td, h.uncountable⟩

/-- TBE-OP-6097. Noncompact, Baire, first countable with no countable base. -/
public theorem op6097 : DomainProfile00000000100100010000101 := by
  have h := wide
  exact ⟨Wide, inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, wide_nc, h.not_lc, inferInstance, inferInstance, wide_ns,
    inferInstance, h.not_td, h.uncountable⟩

/-- TBE-OP-6098. Noncompact, non-Baire, second countable. -/
public theorem op6098 : DomainProfile00000000100100010000110 := by
  have h := (small.add NatUpperSpace)
  exact ⟨(Small ⊕ NatUpperSpace), inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, up_nc small_nc, h.not_lc, inferInstance, inferInstance,
    up_nb Small, h.not_td, h.uncountable, inferInstance⟩

/-- TBE-OP-6099. Noncompact, Baire, second countable. -/
public theorem op6099 : DomainProfile00000000100100010000111 := by
  have h := small
  exact ⟨Small, inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, small_nc, h.not_lc, inferInstance, inferInstance,
    inferInstance, h.not_td, h.uncountable, inferInstance⟩

/-- TBE-OP-6100. Compact, non-Baire, not first countable. -/
public theorem op6100 : DomainProfile00000000100110010000000 := by
  have h := (tall.add NatUpperSpace).bottom
  have hf : ¬FirstCountableTopology (OpenExtension (Tall ⊕ NatUpperSpace)) :=
    fun he ↦ up_nf tall_nf (OpenExtension.firstCountableTopology_iff.mp he)
  exact ⟨OpenExtension (Tall ⊕ NatUpperSpace), inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, inferInstance, h.not_lc, inferInstance, hf,
    fun hb ↦ (up_nb Tall) (OpenExtension.baireSpace_iff.mp hb), h.not_td, h.uncountable,
    fun _ ↦ hf inferInstance⟩

/-- TBE-OP-6101. Compact, Baire, not first countable. -/
public theorem op6101 : DomainProfile00000000100110010000001 := by
  have h := tall.bottom
  have hf : ¬FirstCountableTopology (OpenExtension Tall) :=
    fun he ↦ tall_nf (OpenExtension.firstCountableTopology_iff.mp he)
  exact ⟨OpenExtension Tall, inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, inferInstance, h.not_lc, inferInstance, hf, inferInstance,
    h.not_td, h.uncountable, fun _ ↦ hf inferInstance⟩

/-- TBE-OP-6102. Compact, non-Baire, first countable with no countable base. -/
public theorem op6102 : DomainProfile00000000100110010000100 := by
  have h := (wide.add NatUpperSpace).bottom
  exact ⟨OpenExtension (Wide ⊕ NatUpperSpace), inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, inferInstance, h.not_lc, inferInstance, inferInstance,
    fun he ↦ (up_ns wide_ns) (OpenExtension.secondCountableTopology_iff.mp he),
    fun hb ↦ (up_nb Wide) (OpenExtension.baireSpace_iff.mp hb), h.not_td, h.uncountable⟩

/-- TBE-OP-6103. Compact, Baire, first countable with no countable base. -/
public theorem op6103 : DomainProfile00000000100110010000101 := by
  have h := wide.bottom
  exact ⟨OpenExtension Wide, inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, inferInstance, h.not_lc, inferInstance, inferInstance,
    fun he ↦ (wide_ns) (OpenExtension.secondCountableTopology_iff.mp he), inferInstance,
    h.not_td, h.uncountable⟩

/-- TBE-OP-6104. Compact, non-Baire, second countable. -/
public theorem op6104 : DomainProfile00000000100110010000110 := by
  have h := (small.add NatUpperSpace).bottom
  exact ⟨OpenExtension (Small ⊕ NatUpperSpace), inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, inferInstance, h.not_lc, inferInstance, inferInstance,
    fun hb ↦ (up_nb Small) (OpenExtension.baireSpace_iff.mp hb), h.not_td, h.uncountable,
    inferInstance⟩

/-- TBE-OP-6105. Compact, Baire, second countable. -/
public theorem op6105 : DomainProfile00000000100110010000111 := by
  have h := small.bottom
  exact ⟨OpenExtension Small, inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, inferInstance, h.not_lc, inferInstance, inferInstance,
    inferInstance, h.not_td, h.uncountable, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.LabelledProfiles

end
end _Consolidated_001
