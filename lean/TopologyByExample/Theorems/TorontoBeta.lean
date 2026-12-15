/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoTraces
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.NovakDisjointSupports

/-!
# Closure traces over small subsets of Toronto spaces

Under GCH there are few closure traces over every small subset. Choosing
successive pairs of points with the same trace on all their predecessors
gives a full subspace where no closed copy of the Stone–Čech compactification
of the natural numbers can occur.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Cardinal Function TopologicalSpace

universe u

namespace TopologyByExample.TorontoBeta

variable {X : Type u} [TopologicalSpace X]

/-- Label a point by all subsets of a test set whose closure contains it. -/
def label (D : Set X) (x : X) : Set (Set D) :=
  {A | x ∈ closure (Subtype.val '' A)}

private theorem read_label (D : Set X) {f : X → X} (hf : IsEmbedding f) (p : D → X)
    (hp : ∀ d, f (p d) = d.val) (x : X) :
    label D (f x) = {A | x ∈ closure (p '' A)} := by
  ext A
  change f x ∈ closure (Subtype.val '' A) ↔ x ∈ closure (p '' A)
  rw [hf.closure_eq_preimage_closure_image (p '' A), image_image]
  simp only [hp,mem_preimage]

variable [TorontoSpace X] [Infinite X]

private theorem count (D : Set X) (hd : #D < #X) (hc : #(D → X) ≤ #X) :
    #(range (label D)) < #X := by
  classical
  apply mk_range_le.lt_of_ne
  intro he
  let R := range (label D) \ (label D '' D)
  have hR : #R = #X := by
    have hi : (range (label D)).Infinite :=
      aleph0_le_mk_set.mp (by rw [he]; exact aleph0_le_mk _)
    exact (mk_sdiff_eq_left hi (mk_image_le.trans_lt (hd.trans_eq he.symm))).trans he
  obtain ⟨e⟩ : Nonempty ((X × X) ≃ R) := Cardinal.eq.mp (by
    rw [mk_prod,lift_id,mul_eq_self (aleph0_le_mk X),hR])
  obtain ⟨a,b,hab⟩ := exists_pair_ne X
  let A (s : Set X) := {x | x ∈ D ∨ ∃ z : X, label D x = (e (a,z)).val ∨
    (z ∈ s ∧ label D x = (e (b,z)).val)}
  have hcard (s) : #(A s) = #X := by
    have hex (z : X) : ∃ x : X, label D x = (e (a,z)).val :=
      (e (a,z)).property.1
    choose p hp using hex
    let f (z : X) : A s := ⟨p z, Or.inr ⟨z,Or.inl (hp z)⟩⟩
    apply le_antisymm (mk_set_le _)
    apply mk_le_of_injective (f := f)
    intro z w h
    have hh : p z = p w := congrArg Subtype.val h
    exact congrArg Prod.snd (e.injective (Subtype.ext
      ((hp z).symm.trans ((congrArg (label D) hh).trans (hp w)))))
  have hex (s : Set X) :
      ∃ (f : X → X) (p : D → X), IsEmbedding f ∧ range f = A s ∧
        ∀ d, f (p d) = d.val := by
    obtain ⟨u⟩ := TorontoSpace.out _ (Cardinal.eq.mp (hcard s).symm)
    refine ⟨Subtype.val ∘ u, fun d ↦ u.symm ⟨d,Or.inl d.property⟩,
      IsEmbedding.subtypeVal.comp u.isEmbedding, ?_, ?_⟩
    · rw [range_comp,u.surjective.range_eq,image_univ,Subtype.range_coe]
    intro d
    simp
  choose f p hf hr hp using hex
  have mark (s : Set X) (z : X) :
      z ∈ s ↔ ∃ x, label D (f s x) = (e (b,z)).val := by
    constructor
    · intro hz
      obtain ⟨y,hy⟩ := (e (b,z)).property.1
      have h : y ∈ range (f s) := by
        rw [hr]
        exact Or.inr ⟨z,Or.inr ⟨hz,hy⟩⟩
      obtain ⟨x,rfl⟩ := h
      exact ⟨x,hy⟩
    rintro ⟨x,he⟩
    have h : f s x ∈ A s := (hr s) ▸ mem_range_self x
    rcases h with h | ⟨w, hw | ⟨hw, he'⟩⟩
    · exact ((e (b,z)).property.2 ⟨_,h,he⟩).elim
    · exact (hab (congrArg Prod.fst (e.injective (Subtype.ext (hw.symm.trans he))))).elim
    exact (show w = z from congrArg Prod.snd
      (e.injective (Subtype.ext (he'.symm.trans he)))) ▸ hw
  have hi : Injective p := by
    intro s t he
    ext z
    rw [mark s,mark t]
    simp_rw [read_label D (hf s) _ (hp s),read_label D (hf t) _ (hp t),he]
  have h := (mk_le_of_injective hi).trans hc
  rw [mk_set] at h
  exact (Cardinal.cantor _).not_ge h

/-- Under GCH there are fewer labels over a small set than points. -/
theorem few (h : Cardinals.GCH.{u}) {D : Set X} (hd : #D < #X) :
    #(range (label D)) < #X := by
  by_cases hb : 2 ^ ((2 : Cardinal.{u}) ^ #D) < #X
  · exact (mk_set_le _).trans_lt (by rw [mk_set,mk_set]; exact hb)
  have hi : ℵ₀ ≤ #D := by
    by_contra! hl
    have : Finite D := mk_lt_aleph0_iff.mp hl
    have hm : #(Set (Set D)) < #X :=
      (mk_lt_aleph0_iff.mpr inferInstance).trans_le (aleph0_le_mk _)
    rw [mk_set,mk_set] at hm
    exact hb hm
  have ht : 2 ^ #D ≤ #X := by rw [h _ hi]; exact Order.succ_le_of_lt hd
  apply count D hd
  rw [mk_arrow,lift_id,lift_id]
  rcases ht.eq_or_lt with he|he
  · rw [← he,← Cardinal.power_mul,Cardinal.mul_eq_self hi]
  have he' : 2 ^ ((2 : Cardinal.{u}) ^ #D) = #X := by
    apply le_antisymm _ (le_of_not_gt hb)
    rw [h _ (hi.trans (Cardinal.cantor _).le)]
    exact Order.succ_le_of_lt he
  have hh := mul_eq_left (hi.trans (Cardinal.cantor #D).le) (Cardinal.cantor #D).le
    (aleph0_pos.trans_le hi).ne'
  rw [← he',← Cardinal.power_mul,hh]

/-- A space of stages for choosing successive pairs. -/
abbrev Stage (X : Type u) := (#X).ord.ToType

/-- The points occurring before a given pair. -/
def past (f : Stage X → X × X) (a : Stage X) : Set X :=
  {x | ∃ (b : Stage X) (_ : b < a), x = (f b).1 ∨ x = (f b).2}

/-- One can choose a full sequence of disjoint pairs, each pair having
identical labels over its predecessors. -/
theorem pairs (h : Cardinals.GCH.{u}) : ∃ f : Stage X → X × X, ∀ a,
    (f a).1 ≠ (f a).2 ∧ (f a).1 ∉ past f a ∧ (f a).2 ∉ past f a ∧
    label (past f a) (f a).1 = label (past f a) (f a).2 := by
  classical
  have fresh (a : Stage X) (g : ∀ b, b < a → X × X) :
      ∃ p : X × X, let D := {x | ∃ (b : Stage X) (hb : b < a),
        x = (g b hb).1 ∨ x = (g b hb).2}
        p.1 ≠ p.2 ∧ p.1 ∉ D ∧ p.2 ∉ D ∧ label D p.1 = label D p.2 := by
    let D := {x | ∃ (b : Stage X) (hb : b < a), x = (g b hb).1 ∨ x = (g b hb).2}
    have ha : #(Iio a) < #X := by
      have he := mk_Iio_lt a (by simp [Stage])
      simpa [Stage] using he
    let u (b : Iio a) := g b b.property
    have hd : #D < #X := by
      have hs : D ⊆ range (Prod.fst ∘ u) ∪ range (Prod.snd ∘ u) := by
        rintro x ⟨b,hb,h|h⟩
        · exact Or.inl ⟨⟨b,hb⟩,h.symm⟩
        exact Or.inr ⟨⟨b,hb⟩,h.symm⟩
      exact (mk_le_mk_of_subset hs).trans_lt ((mk_union_le _ _).trans_lt
        (add_lt_of_lt (aleph0_le_mk _) (mk_range_le.trans_lt ha) (mk_range_le.trans_lt ha)))
    let t (x : (Dᶜ : Set X)) := rangeFactorization (label D) x
    have ht : ¬ Injective t := by
      intro he
      have hc := (mk_le_of_injective he).trans_lt (few h hd)
      rw [mk_compl_of_infinite D hd] at hc
      exact lt_irrefl _ hc
    obtain ⟨x,y,he,hne⟩ := not_injective_iff.mp ht
    exact ⟨(x.val,y.val),fun h ↦ hne (Subtype.ext h),x.property,y.property,
      congrArg Subtype.val he⟩
  let f : Stage X → X × X := wellFounded_lt.fix fun a g ↦ (fresh a g).choose
  refine ⟨f,fun a ↦ ?_⟩
  have he : f a = (fresh a (fun b _ ↦ f b)).choose := WellFounded.fix_eq _ _ _
  rw [he]
  exact (fresh a (fun b _ ↦ f b)).choose_spec

omit [TopologicalSpace X] [TorontoSpace X] [Infinite X] in
private theorem first {T : Set (Stage X)} (hT : T.Infinite) :
    ∃ S : Set (Stage X), S ⊆ T ∧ S.Countable ∧ S.Infinite ∧
      ∀ a ∈ T, a ∉ S → ∀ b ∈ S, b < a := by
  let S := {a ∈ T | (T ∩ Iio a).Finite}
  have hlt (a : Stage X) (ha : a ∈ S) (b : Stage X) (hb : b ∈ S) (h : a < b) :
      (T ∩ Iio a).ncard < (T ∩ Iio b).ncard := by
    apply ncard_lt_ncard _ hb.2
    exact ⟨inter_subset_inter_right _ (Iio_subset_Iio h.le),fun he ↦
      lt_irrefl a (he ⟨ha.1,h⟩).2⟩
  have hs : S.Countable := by
    let m (a : S) := (T ∩ Iio a.val).ncard
    have hi : Injective m := by
      intro a b h
      apply Subtype.ext
      exact le_antisymm (le_of_not_gt fun hh ↦
        (hlt _ b.property _ a.property hh).ne h.symm) (le_of_not_gt fun hh ↦
        (hlt _ a.property _ b.property hh).ne h)
    exact countable_coe_iff.mp hi.countable
  refine ⟨S,fun _ h ↦ h.1,hs,?_,?_⟩
  · intro h
    have hne : (T \ S).Nonempty := not_subset.mp (fun hh ↦ hT (h.subset hh))
    obtain ⟨a,ha,hmin⟩ := wellFounded_lt.has_min _ hne
    apply ha.2
    refine ⟨ha.1,h.subset fun b hb ↦ ?_⟩
    exact by_contra fun hn ↦ hmin b ⟨hb.1,hn⟩ hb.2
  intro a ha hn b hb
  exact lt_of_not_ge fun he ↦ hn ⟨ha,hb.2.subset (inter_subset_inter_right _
    (Iio_subset_Iio he))⟩

omit [TopologicalSpace X] [TorontoSpace X] [Infinite X] in
private theorem initial {Y : Type*} [Infinite Y] (r : Y → Stage X)
    (hr : ∀ a, (r ⁻¹' {a}).Finite) :
    ∃ S : Set Y, S.Countable ∧ S.Infinite ∧
      ∀ x ∉ S, ∀ y ∈ S, r y < r x := by
  have hi : (range r).Infinite := by
    intro hf
    exact (Set.infinite_univ (α := Y)) ((hf.biUnion fun a _ ↦ hr a).subset fun y _ ↦
      mem_iUnion₂.mpr ⟨r y,mem_range_self _,rfl⟩)
  obtain ⟨T,hT,hc,ht,hh⟩ := first hi
  refine ⟨r ⁻¹' T,?_,?_,fun x hx y hy ↦ hh _ (mem_range_self x) hx _ hy⟩
  · exact (hc.biUnion fun a _ ↦ (hr a).countable).mono fun y hy ↦
      mem_iUnion₂.mpr ⟨r y,hy,rfl⟩
  intro he
  exact ht (image_preimage_eq_of_subset hT ▸ he.image r)

omit [TorontoSpace X] [Infinite X] in
private theorem same {D : Set X} {x y : X} (h : label D x = label D y)
    {S : Set X} (hs : S ⊆ D) (hx : x ∈ closure S) : y ∈ closure S := by
  have he : Subtype.val '' ((Subtype.val : D → X) ⁻¹' S) = S :=
    image_preimage_eq_of_subset (by rw [Subtype.range_coe]; exact hs)
  have ht : (Subtype.val : D → X) ⁻¹' S ∈ label D x := by
    change x ∈ closure _
    rwa [he]
  rw [h] at ht
  change y ∈ closure _ at ht
  rwa [he] at ht

omit [TorontoSpace X] [Infinite X] in
private theorem double_hit {D : Set X} {x y : X} (h : label D x = label D y)
    {Y : Type*} [TopologicalSpace Y] [T2Space Y] {g : Y → X} (hg : IsEmbedding g)
    {A : Set Y} (ha : g '' A ⊆ D) {z : Y} (hz : z ∈ closure A) (he : g z = x)
    (hy : y ∈ range g) : x = y := by
  obtain ⟨w,rfl⟩ := hy
  subst x
  by_contra hn
  obtain ⟨U,V,hu,hv,hz',hw,hd⟩ := t2_separation (fun h ↦ hn (congrArg g h))
  have hc : z ∈ closure (U ∩ A) := by
    apply mem_closure_iff.mpr
    intro W ho he
    obtain ⟨t,⟨ht,ht'⟩,hA⟩ := mem_closure_iff.mp hz _ (ho.inter hu) ⟨he,hz'⟩
    exact ⟨t,ht,ht',hA⟩
  rw [hg.closure_eq_preimage_closure_image] at hc
  have hw' : w ∈ closure (U ∩ A) := by
    rw [hg.closure_eq_preimage_closure_image]
    exact same h ((image_mono inter_subset_right).trans ha) hc
  obtain ⟨_,ht,ht',_⟩ := mem_closure_iff.mp hw' _ hv hw
  exact disjoint_left.mp hd ht' ht

/-- Under GCH a Toronto space has no closed copy of the Stone–Čech
compactification of the natural numbers. -/
theorem no_closed (h : Cardinals.GCH.{u}) {f : Ultrafilter ℕ → X}
    (hf : IsClosedEmbedding f) : False := by
  classical
  obtain ⟨p,hp⟩ := pairs (X := X) h
  let A := {x : X | ∃ a, x = (p a).1 ∨ x = (p a).2}
  have hA : #A = #X := by
    let i (a : Stage X) : A := ⟨(p a).1, a, Or.inl rfl⟩
    have hi : Injective i := by
      intro a b he
      have hh : (p a).1 = (p b).1 := congrArg Subtype.val he
      rcases lt_trichotomy a b with h | h | h
      · exact ((hp b).2.1 ⟨a,h,Or.inl hh.symm⟩).elim
      · exact h
      exact ((hp a).2.1 ⟨b,h,Or.inl hh⟩).elim
    exact le_antisymm (mk_set_le _) (by simpa [Stage] using mk_le_of_injective hi)
  obtain ⟨e⟩ := TorontoSpace.out A (Cardinal.eq.mp hA.symm)
  let g := Subtype.val ∘ e ∘ f
  have hg : IsEmbedding g :=
    IsEmbedding.subtypeVal.comp (e.isEmbedding.comp hf.isEmbedding)
  have closed : ∀ y ∈ A, y ∈ closure (range g) → y ∈ range g := by
    intro y hy hh
    have hc := e.isClosedEmbedding.comp hf
    have hn : (⟨y,hy⟩ : A) ∈ closure (range (e ∘ f)) := by
      rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
      exact hh
    rw [hc.isClosed_range.closure_eq] at hn
    obtain ⟨z,hz⟩ := hn
    exact ⟨z,congrArg Subtype.val hz⟩
  choose r hr using fun z ↦ (e (f z)).property
  have hm (a : Stage X) : (r ⁻¹' {a}).Finite := by
    have hh : r ⁻¹' {a} ⊆ g ⁻¹' {(p a).1,(p a).2} := by
      intro z hz
      obtain rfl : r z = a := hz
      exact hr z
    exact ((Set.toFinite _).preimage hg.injective.injOn).subset hh
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective pure Ultrafilter.pure_injective
  obtain ⟨S,hS,hs,he⟩ := initial r hm
  have hc : IsClosed S := by
    apply closure_eq_iff_isClosed.mp
    apply Subset.antisymm _ subset_closure
    intro z hz
    by_contra hn
    let a := r z
    have hsub : g '' S ⊆ past p a := by
      rintro _ ⟨w,hw,rfl⟩
      exact ⟨r w,he z hn w hw,hr w⟩
    obtain ⟨y,hy,hy',hh⟩ :
        ∃ y ∈ A, g z ≠ y ∧ label (past p a) (g z) = label (past p a) y := by
      have he : g z = (p a).1 ∨ g z = (p a).2 := hr z
      rcases he with h|h
      · exact ⟨(p a).2,⟨a,Or.inr rfl⟩, h ▸ (hp a).1, by rw [h]; exact (hp a).2.2.2⟩
      exact ⟨(p a).1,⟨a,Or.inl rfl⟩, h ▸ (hp a).1.symm, by rw [h]; exact (hp a).2.2.2.symm⟩
    have hit : y ∈ range g := by
      apply closed _ hy
      apply closure_mono (image_subset_range g S)
      apply same hh hsub
      exact (hg.closure_eq_preimage_closure_image S ▸ hz :
        z ∈ g ⁻¹' closure (g '' S))
    exact hy' (double_hit hh hg hsub hz rfl hit)
  have hm := NovakDisjointSupports.cardinal_infinite_closed hc hs
  exact (aleph0_le_continuum.trans_lt (Cardinal.cantor _)).not_ge
    (hm ▸ mk_le_aleph0_iff.mpr hS.to_subtype)

/-- An infinite Toronto space with an isolated point is scattered. -/
theorem scattered [HasIsolatedPoint X] : ScatteredSpace X := by
  let B := {x : X | ∃ A, Preperfect A ∧ x ∈ A}
  have hb : #B < #X := by
    apply (mk_set_le _).lt_of_ne
    intro he
    obtain ⟨e⟩ := TorontoSpace.out B (Cardinal.eq.mp he.symm)
    obtain ⟨x,hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
    let f : X → X := Subtype.val ∘ e
    have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp e.isEmbedding
    obtain ⟨U,hu,he⟩ := hf.isInducing.isOpen_iff.mp hx
    obtain ⟨A,hA,ha⟩ := (e x).property
    have ha' := hA _ ha
    rw [accPt_iff_nhds] at ha'
    have hm : f x ∈ U := show x ∈ f ⁻¹' U by rw [he]; exact rfl
    obtain ⟨y,⟨hy,hya⟩,hne⟩ := ha' U (hu.mem_nhds hm)
    obtain ⟨z,hz⟩ := e.surjective ⟨y,A,hA,hya⟩
    have hzy : f z = y := congrArg Subtype.val hz
    have hz' : z = x := show z ∈ ({x} : Set X) by
      rw [← he]
      exact show f z ∈ U by rwa [hzy]
    exact hne (hzy.symm.trans (congrArg f hz'))
  obtain ⟨e⟩ := TorontoSpace.out Bᶜ (Cardinal.eq.mp (mk_compl_of_infinite B hb).symm)
  let f : X → X := Subtype.val ∘ e
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp e.isEmbedding
  constructor
  intro A hA
  have hp : Preperfect (f '' A) := by
    rintro _ ⟨x,hx,rfl⟩
    have hh := hA x hx
    rw [accPt_iff_nhds] at hh ⊢
    intro U hu
    obtain ⟨z,⟨hz,hza⟩,hne⟩ := hh (f ⁻¹' U) (hf.continuous.continuousAt.preimage_mem_nhds hu)
    exact ⟨f z,⟨hz,mem_image_of_mem f hza⟩,fun h ↦ hne (hf.injective h)⟩
  exact Set.eq_empty_of_forall_notMem fun x hx ↦
    (e x).property ⟨_,hp,mem_image_of_mem f hx⟩

omit [Infinite X] in
/-- In a Toronto space without isolated points all proper closed
subsets have strictly smaller cardinality. -/
theorem small_closed (hi : ¬ HasIsolatedPoint X) {A : Set X}
    (hc : IsClosed A) (hn : A ≠ Set.univ) : #A < #X := by
  apply (mk_set_le _).lt_of_ne
  intro he
  obtain ⟨x,hx⟩ := not_forall.mp (fun h ↦ hn (Set.eq_univ_of_forall h))
  have ha : #(insert x A : Set X) = #X :=
    le_antisymm (mk_set_le _) (he ▸ mk_le_mk_of_subset (subset_insert x A))
  obtain ⟨e⟩ := TorontoSpace.out _ (Cardinal.eq.mp ha.symm)
  let f : X → X := Subtype.val ∘ e
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp e.isEmbedding
  obtain ⟨z,hz⟩ := e.surjective ⟨x,mem_insert _ _⟩
  have he' : f z = x := congrArg Subtype.val hz
  have hs : f ⁻¹' Aᶜ = {z} := by
    ext y
    constructor
    · intro h
      exact hf.injective (((e y).property.resolve_right h).trans he'.symm)
    intro h
    change y = z at h
    rw [h]
    exact show f z ∉ A by rwa [he']
  exact hi ⟨z, by rw [← hs]; exact hc.isOpen_compl.preimage hf.continuous⟩

/-- Any copy of the Stone–Čech compactification of the naturals in
a Toronto space yields a closed copy. -/
theorem closed_copy [ContainsBetaNat X] :
    ∃ g : Ultrafilter ℕ → X, IsClosedEmbedding g := by
  have hi : ¬ HasIsolatedPoint X := fun _ ↦
    SizeTwoGapResolutions.not_scatteredSpace_of_containsBetaNat (X := X) scattered
  obtain ⟨f,hf⟩ := ContainsBetaNat.out (X := X)
  let K := (range (pure : ℕ → Ultrafilter ℕ))ᶜ
  have hk : K.Infinite := infinite_coe_iff.mp (inferInstance : Infinite StoneCechRemainder)
  have hc : IsClosed K := StoneCechRemainder.isOpen_range_pure.isClosed_compl
  obtain ⟨g,hg⟩ := StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed hk hc
  have hn : closure (f '' K) ≠ Set.univ := by
    intro he
    have h : (pure 0 : Ultrafilter ℕ) ∈ closure K := by
      rw [hf.closure_eq_preimage_closure_image,he]
      trivial
    rw [hc.closure_eq] at h
    exact h (mem_range_self 0)
  let Y := f '' K ∪ (closure (f '' K))ᶜ
  have hy : #Y = #X := le_antisymm (mk_set_le _) (le_trans
    (mk_compl_of_infinite _ (small_closed hi isClosed_closure hn)).ge
    (mk_le_mk_of_subset subset_union_right))
  obtain ⟨e⟩ := TorontoSpace.out _ (Cardinal.eq.mp hy.symm)
  let u : K → Y := fun x ↦ ⟨f x, Or.inl (mem_image_of_mem _ x.property)⟩
  have hu : IsClosedEmbedding u := by
    have hh : (Subtype.val : Y → X) ∘ u = f ∘ (Subtype.val : K → Ultrafilter ℕ) := rfl
    refine ⟨IsEmbedding.subtypeVal.of_comp_iff.mp ?_,?_⟩
    · rw [hh]
      exact hf.comp IsEmbedding.subtypeVal
    have he : range u = Subtype.val ⁻¹' closure (f '' K) := by
      ext x
      constructor
      · rintro ⟨y,rfl⟩
        exact subset_closure (mem_image_of_mem _ y.property)
      intro hx
      obtain ⟨y,hy,he⟩ := x.property.resolve_right (not_not.mpr hx)
      exact ⟨⟨y,hy⟩,Subtype.ext he⟩
    rw [he]
    exact isClosed_closure.preimage continuous_subtypeVal
  exact ⟨_,e.symm.isClosedEmbedding.comp (hu.comp hg)⟩

omit [Infinite X] in
/-- Under GCH no Toronto space contains a copy of the Stone–Čech
compactification of the naturals. -/
theorem no_beta (h : Cardinals.GCH.{u}) : ¬ ContainsBetaNat X := by
  intro hc
  obtain ⟨f,hf⟩ := hc.out
  have : Infinite X := Infinite.of_injective (f ∘ (pure : ℕ → Ultrafilter ℕ))
    (hf.injective.comp Ultrafilter.pure_injective)
  obtain ⟨_,he⟩ := closed_copy (X := X)
  exact no_closed h he

end TopologyByExample.TorontoBeta
