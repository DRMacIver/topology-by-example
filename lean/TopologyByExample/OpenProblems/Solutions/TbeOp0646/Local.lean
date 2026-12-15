/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpIntervalSquare.PivotalCoordinates
public import TopologyByExample.OpenProblems.Solutions.TbeOp3216.Linear
public import TopologyByExample.Theorems.OnePointWithTop

/-!
# Off-diagonal matches for two copies of a pointwise function space

In a linear homeomorphism between the function spaces of a compact metric space and
its double, the two output readings at each point must use some input coordinate away
from that point whose inverse reading in turn uses at least one of those two outputs.
The countable labels for finite controls then give an injection of a nonempty open set
into its complement by Baire category.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function TopologicalSpace
open TopologyByExample.OpenProblems.TkachukCpVol4
open TopologyByExample.OpenProblems.Solutions.CpIntervalSquare
open TopologyByExample.OpenProblems.Solutions.TbeOp3216 TopologyByExample.CpLinear

namespace TopologyByExample.OpenProblems.Op0646

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem labelled_control [T35Space X] [SeparableSpace C(X, ℝ)]
    {H : CpSpace X → CpSpace Y} (hH : Continuous H) (hl : IsLinearCp H) (y : Y) :
    ∃ S : Finset X, (∀ f : CpSpace X, (∀ t ∈ S, f.val t = 0) → (H f).val y = 0) ∧
      ∀ t ∈ S, ∃ c, pivot H c (y, t) := by
  obtain ⟨k, S, hc, hp⟩ := forward H hH linZero (by rw [hl.map_zero]; exact fun _ ↦ rfl) y
  refine ⟨S, fun f hf ↦ ?_, hp⟩
  by_contra h
  have hb := hc (linSmul (2 / (H f).val y) f) fun t ht ↦ by
    simp only [linSmul, linZero, hf t ht, mul_zero, dist_self]
    positivity
  rw [hl.2 (2 / (H f).val y) f, div_mul_cancel₀ _ h] at hb
  norm_num at hb

private theorem indicator [T35Space Y] {A : Set Y} (hA : A.Finite) (y : Y) :
    ∃ f : CpSpace Y, f.val y = 1 ∧ ∀ z ∈ A, z ≠ y → f.val z = 0 := by
  obtain ⟨v, hv, h0, h1⟩ := CompletelyRegularSpace.completely_regular_isOpen y (A \ {y})ᶜ
    (hA.sdiff.isClosed.isOpen_compl) (by simp)
  refine ⟨⟨fun z ↦ 1 - (v z).val, continuous_const.sub (continuous_subtypeVal.comp hv)⟩,
    by simp [h0], fun z hz hzy ↦ ?_⟩
  have hz' : v z = 1 := h1 (by rw [compl_compl]; exact ⟨hz, hzy⟩)
  simp [hz']

/-- Two independent readings cannot both factor through one real number. -/
private theorem two_readings {e : CpSpace X ≃ₜ CpSpace Y} (hl : IsLinearCp e)
    (x : X) {a b : Y} {u v : CpSpace X}
    (hua : (e u).val a = 1) (hub : (e u).val b = 0) (hvb : (e v).val b = 1)
    (S : Finset X) (hu : ∀ t ∈ S, t ≠ x → u.val t = 0)
    (hv : ∀ t ∈ S, t ≠ x → v.val t = 0)
    (h : ∀ f : CpSpace X, (∀ t ∈ S, f.val t = 0) → (e f).val a = 0 ∧ (e f).val b = 0) :
    False := by
  classical
  have hux : u.val x ≠ 0 := by
    intro hx
    exact one_ne_zero (hua.symm.trans (h u fun t ht ↦
      if htx : t = x then htx.symm ▸ hx else hu t ht htx).1)
  have h0 := (h (linSub v (linSmul (v.val x / u.val x) u)) fun t ht ↦ by
    by_cases heq : t = x
    · subst t
      simp [linSub, linSmul, div_mul_cancel₀ _ hux]
    · simp [linSub, linSmul, hv t ht heq, hu t ht heq]).2
  rw [hl.map_sub v (linSmul (v.val x / u.val x) u), hl.2 (v.val x / u.val x) u, hub, hvb,
    mul_zero, sub_zero] at h0
  exact one_ne_zero h0

private theorem off_diagonal [T35Space X] [T35Space Y]
    [SeparableSpace C(X, ℝ)] [SeparableSpace C(Y, ℝ)]
    {e : CpSpace X ≃ₜ CpSpace Y} (hl : IsLinearCp e)
    (x : X) (y : Bool → Y) (hne : y false ≠ y true) :
    ∃ (i j : Bool) (t : X) (c d : Code), x ≠ t ∧
      pivot e c (y i, t) ∧ pivot e.symm d (t, y j) := by
  classical
  have hl' : IsLinearCp e.symm := IsLinearCp.symm (e := e.toEquiv) hl
  choose F hF pF using fun i ↦ labelled_control e.continuous hl (y i)
  choose B hB pB using labelled_control e.symm.continuous hl'
  let S := F false ∪ F true
  let A := ⋃ t ∈ (S : Set X), (B t : Set Y)
  have hA : A.Finite := S.finite_toSet.biUnion fun t _ ↦ (B t).finite_toSet
  obtain ⟨f, hf, hf'⟩ := indicator (hA.insert (y true)) (y false)
  obtain ⟨g, hg, hg'⟩ := indicator hA (y true)
  by_contra! hbad
  have miss (t : X) (ht : t ∈ S) (htx : t ≠ x) (j : Bool) : y j ∉ B t := by
    intro hy
    obtain ⟨d, hd⟩ := pB t (y j) hy
    have hi : ∃ i, t ∈ F i := by
      rcases Finset.mem_union.mp ht with h | h
      · exact ⟨false, h⟩
      · exact ⟨true, h⟩
    obtain ⟨i, hi⟩ := hi
    obtain ⟨c, hc⟩ := pF i t hi
    exact hbad i j t c d htx.symm hc hd
  apply two_readings hl x (u := e.symm f) (v := e.symm g) (a := y false) (b := y true)
    (by rwa [e.apply_symm_apply]) (by rw [e.apply_symm_apply]; exact hf' _ (mem_insert ..) hne.symm)
    (by rwa [e.apply_symm_apply]) S
  · intro t ht htx
    apply hB
    intro z hz
    exact hf' z (mem_insert_of_mem _ (mem_biUnion ht hz))
      (fun he ↦ miss t ht htx false (he ▸ hz))
  · intro t ht htx
    apply hB
    intro z hz
    exact hg' z (mem_biUnion ht hz) (fun he ↦ miss t ht htx true (he ▸ hz))
  · intro w hw
    exact ⟨hF false w fun t ht ↦ hw t (Finset.mem_union_left _ ht),
      hF true w fun t ht ↦ hw t (Finset.mem_union_right _ ht)⟩

private theorem move_open [T2Space X] {U : Set X} (hU : IsOpen U)
    (f : U → X) (hc : Continuous f) (hi : Injective f) (p : U) (hp : p.val ≠ f p) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧
      ∃ g : V → X, Continuous g ∧ Injective g ∧ ∀ x, g x ∉ V := by
  obtain ⟨A, B, ho, ho', ha, hb, hd⟩ := t2_separation hp
  let V := A ∩ Subtype.val '' (f ⁻¹' B)
  have hs : V ⊆ U := fun x hx ↦ by
    obtain ⟨t, _, ht⟩ := hx.2
    exact ht ▸ t.property
  refine ⟨V, ho.inter (hU.isOpenMap_subtypeVal _ (ho'.preimage hc)),
    ⟨p, ha, p, hb, rfl⟩, f ∘ Set.inclusion hs, hc.comp (continuous_inclusion hs),
    hi.comp (Set.inclusion_injective hs), fun x hx ↦ ?_⟩
  obtain ⟨u, hu, he⟩ := x.property.2
  have hux : u = Set.inclusion hs x := Subtype.ext he
  subst u
  exact Set.disjoint_left.mp hd hx.1 hu

private theorem open_injection [CompactSpace X] [T2Space X] [Nonempty X]
    {ι : Type} [Countable ι] (R : ι → Set (X × X)) (hc : ∀ i, IsClosed (R i))
    (hf : ∀ i, InjOn Prod.fst (R i)) (hs : ∀ i, InjOn Prod.snd (R i))
    (hne : ∀ i, ∀ p ∈ R i, p.1 ≠ p.2)
    (hcov : ∀ x : X, ∃ i t, (x, t) ∈ R i) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧
      ∃ g : V → X, Continuous g ∧ Injective g ∧ ∀ x, g x ∉ V := by
  have hclosed (i : ι) : IsClosed (Prod.fst '' R i) :=
    ((hc i).isCompact.image continuous_fst).isClosed
  have hcover : ⋃ i, Prod.fst '' R i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, t, ht⟩ := hcov x
    exact mem_iUnion.mpr ⟨i, (x, t), ht, rfl⟩
  obtain ⟨i, x, hx⟩ := nonempty_interior_of_iUnion_of_closed hclosed hcover
  let U := interior (Prod.fst '' R i)
  let π (p : R i) := p.val.1
  have hcπ : Continuous π := continuous_fst.comp continuous_subtypeVal
  have hiπ : Injective π := fun p q h ↦ Subtype.ext (hf i p.property q.property h)
  have : CompactSpace (R i) := isCompact_iff_compactSpace.mp (hc i).isCompact
  have hex (z : U) : ∃ p : R i, π p = z.val := by
    obtain ⟨p, hp, he⟩ := interior_subset z.property
    exact ⟨⟨p, hp⟩, he⟩
  choose g hg using hex
  have hcg : Continuous g := by
    apply (hcπ.isClosedEmbedding hiπ).isEmbedding.continuous_iff.mpr
    rw [show π ∘ g = Subtype.val from funext hg]
    exact continuous_subtypeVal
  refine move_open (U := U) isOpen_interior (fun z ↦ (g z).val.2)
    (continuous_snd.comp (continuous_subtypeVal.comp hcg)) ?_ ⟨x, hx⟩ ?_
  · intro z w h
    have hgw : g z = g w := Subtype.ext (hs i (g z).property (g w).property h)
    exact Subtype.ext ((hg z).symm.trans ((congrArg π hgw).trans (hg w)))
  · let z : U := ⟨x, hx⟩
    exact fun h ↦ hne i _ (g z).property ((hg z).trans h)

/-- Two pointwise distinct continuous injections into a linearly equivalent space
force an open set to admit a continuous injection into its own complement. -/
theorem injection_of_equiv [CompactSpace X] [MetrizableSpace X] [Nonempty X]
    [T35Space Y] [SeparableSpace C(Y, ℝ)]
    (s : Bool → X → Y) (hc : ∀ i, Continuous (s i)) (hi : ∀ i, Injective (s i))
    (hd : ∀ x, s false x ≠ s true x) (he : AreLEquivalent X Y) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧
      ∃ g : V → X, Continuous g ∧ Injective g ∧ ∀ x, g x ∉ V := by
  obtain ⟨e, hl⟩ := he
  let := metrizableSpaceMetric X
  let R (j : Bool × Bool × Code × Code × ℕ) : Set (X × X) :=
    {p | pivot e j.2.2.1 (s j.1 p.1, p.2)} ∩
    {p | pivot e.symm j.2.2.2.1 (p.2, s j.2.1 p.1)} ∩
    {p | 1 / ((j.2.2.2.2 : ℝ) + 1) ≤ dist p.1 p.2}
  apply open_injection R
  · intro j
    exact (((closed_pivot e j.2.2.1).preimage
      (((hc j.1).comp continuous_fst).prodMk continuous_snd)).inter
      ((closed_pivot e.symm j.2.2.2.1).preimage (continuous_snd.prodMk
        ((hc j.2.1).comp continuous_fst)))).inter
      (isClosed_le continuous_const (continuous_fst.dist continuous_snd))
  · rintro j ⟨x, t⟩ hx ⟨y, u⟩ hy (h : x = y)
    subst y
    exact Prod.ext rfl (unique e j.2.2.1 hx.1.1 hy.1.1)
  · rintro j ⟨x, t⟩ hx ⟨y, u⟩ hy (h : t = u)
    subst u
    exact Prod.ext (hi j.2.1 (unique e.symm j.2.2.2.1 hx.1.2 hy.1.2)) rfl
  · intro j p hp
    exact dist_pos.mp (lt_of_lt_of_le (by positivity) hp.2)
  · intro x
    obtain ⟨i, j, t, c, d, hne, h, h'⟩ := off_diagonal (e := e) hl x (fun i ↦ s i x) (hd x)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hne)
    exact ⟨(i, j, c, d, n), t, ⟨h, h'⟩, hn.le⟩

private theorem embedded_univ (X : Type) [TopologicalSpace X] : IsLEmbedded (univ : Set X) := by
  let i : X → ↥(univ : Set X) := fun x ↦ ⟨x, mem_univ x⟩
  have hc : Continuous i := continuous_id.subtype_mk _
  refine ⟨isClosed_univ, fun f ↦ ⟨f.val ∘ i, f.prop.comp hc⟩, ?_,
    ⟨fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩, fun _ _ ↦ rfl⟩
  have he (x : X) : Continuous (fun f : CpSpace ↥(univ : Set X) ↦ f.val (i x)) :=
    (continuous_apply (i x)).comp continuous_subtypeVal
  exact (continuous_pi he).subtype_mk _

/-- Linear stability forces some nonempty open subspace to inject continuously into
its complement. Only the instance of stability for the whole space is needed. -/
theorem injection_of_lStable [CompactSpace X] [MetrizableSpace X] [Nonempty X]
    (h : IsLStable X) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧
      ∃ g : V → X, Continuous g ∧ Injective g ∧ ∀ x, g x ∉ V := by
  have : CompactSpace ↥(univ : Set X) := isCompact_iff_compactSpace.mp isCompact_univ
  let s : Bool → X → X ⊕ ↥(univ : Set X)
    | false => Sum.inl
    | true => fun x ↦ Sum.inr ⟨x, mem_univ x⟩
  apply injection_of_equiv s _ _ (by intro x; simp [s]) (h univ (embedded_univ X))
  · rintro (_ | _)
    · exact continuous_inl
    · exact continuous_inr.comp (continuous_id.subtype_mk _)
  · rintro (_ | _)
    · exact Sum.inl_injective
    · exact fun _ _ h ↦ congrArg Subtype.val (Sum.inr.inj h)

open scoped OnePoint in
/-- Two slices of the product with the convergent sequence give the same obstruction. -/
theorem injection_of_sStable [CompactSpace X] [MetrizableSpace X] [Nonempty X]
    (h : IsSStable X) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧
      ∃ g : V → X, Continuous g ∧ Injective g ∧ ∀ x, g x ∉ V := by
  have : SecondCountableTopology (OnePoint ℕ) :=
    (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
  let b : Bool → OnePoint ℕ
    | false => ↑(0 : ℕ)
    | true => ∞
  exact injection_of_equiv (fun i x ↦ (x, b i))
    (fun _ ↦ continuous_id.prodMk continuous_const)
    (fun _ _ _ h ↦ congrArg Prod.fst h)
    (fun _ h ↦ OnePoint.coe_ne_infty 0 (congrArg Prod.snd h)) h

end TopologyByExample.OpenProblems.Op0646
