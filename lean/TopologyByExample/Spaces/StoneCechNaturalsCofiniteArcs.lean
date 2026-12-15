/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Sym.Sym2
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Stone–Čech compactification of `ℕ` with cofinite arcs between all pairs

We construct the space `TopologyByExample.BetaNCofiniteArcs`, obtained from `βℕ` (`Ultrafilter ℕ`)
by attaching a pairwise disjoint copy of `(0, 1)` carrying the cofinite topology between each
unordered pair of distinct points `{x, y}` of `βℕ`, with every neighbourhood of `x` or `y` required
to contain the whole attached arc.

We prove `CompactSpace`, `ConnectedSpace`, `PrespectralSpace`, `InjectivelyPathConnectedSpace`,
`LocallyInjectivelyPathConnectedSpace`, `ContainsBetaNat`, `FSpace`, `T0Space`, and `¬ T1Space`.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample

namespace BetaNCofiniteArcs

/-- An unordered pair of distinct points of `βℕ`. -/
abbrev Edge : Type := {e : Sym2 (Ultrafilter ℕ) // ¬ e.IsDiag}

/-- Construct an edge from two distinct points of `βℕ`. -/
def mkEdge {x y : Ultrafilter ℕ} (h : x ≠ y) : Edge :=
  ⟨s(x, y), Sym2.mk_isDiag_iff.not.2 h⟩

/-- The underlying set of `βℕ` with a cofinite arc of size continuum attached between every pair
of distinct points. -/
inductive Space : Type
  | base (x : Ultrafilter ℕ)
  | arc (e : Edge) (t : Ioo (0 : ℝ) 1)

end BetaNCofiniteArcs

/-- `βℕ` with a cofinite arc of size continuum attached between every pair of distinct points. -/
abbrev BetaNCofiniteArcs : Type := BetaNCofiniteArcs.Space

namespace BetaNCofiniteArcs

/-- The open arc fibre attached to an edge `e`. -/
def edgeSet (e : Edge) : Set Space :=
  range fun t : Ioo (0 : ℝ) 1 ↦ Space.arc e t

theorem mem_edgeSet_iff {e : Edge} {z : Space} :
    z ∈ edgeSet e ↔ ∃ t : Ioo (0 : ℝ) 1, z = Space.arc e t :=
  ⟨fun ⟨t, ht⟩ ↦ ⟨t, ht.symm⟩, fun ⟨t, ht⟩ ↦ ⟨t, ht.symm⟩⟩

theorem base_notMem_edgeSet (x : Ultrafilter ℕ) (e : Edge) :
    Space.base x ∉ edgeSet e := by
  rintro ⟨_, h⟩
  cases h

theorem arc_mem_edgeSet_iff (e₁ e₂ : Edge) (t : Ioo (0 : ℝ) 1) :
    Space.arc e₁ t ∈ edgeSet e₂ ↔ e₁ = e₂ := by
  constructor
  · rintro ⟨_, h⟩
    cases h
    rfl
  · rintro rfl
    exact ⟨t, rfl⟩

instance : Nonempty Space := ⟨Space.base (pure 0)⟩

instance : Nontrivial Space :=
  ⟨⟨Space.base (pure 0), Space.base (pure 1), fun h ↦ by
    have h01 : (pure 0 : Ultrafilter ℕ) = pure 1 := Space.base.inj h
    have := Ultrafilter.pure_injective h01
    omega⟩⟩

instance : TopologicalSpace Space where
  IsOpen U :=
    IsOpen (Space.base ⁻¹' U) ∧
    (∀ e : Edge, (U ∩ edgeSet e).Nonempty → (edgeSet e \ U).Finite) ∧
    (∀ x : Ultrafilter ℕ, Space.base x ∈ U → ∀ e : Edge, x ∈ e.val → edgeSet e ⊆ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ by simp, fun _ _ _ _ ↦ subset_univ _⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun e ⟨z, ⟨hzs, hzt⟩, hze⟩ ↦ ?_, fun x ⟨hxs, hxt⟩ e hxe ↦ ?_⟩
    · have h1 := hs.2.1 e ⟨z, hzs, hze⟩
      have h2 := ht.2.1 e ⟨z, hzt, hze⟩
      refine (h1.union h2).subset fun w ⟨hwe, hwn⟩ ↦ ?_
      by_cases hws : w ∈ s
      · exact Or.inr ⟨hwe, fun hwt ↦ hwn ⟨hws, hwt⟩⟩
      · exact Or.inl ⟨hwe, hws⟩
    · exact subset_inter (hs.2.2 x hxs e hxe) (ht.2.2 x hxt e hxe)
  isOpen_sUnion S hS := by
    refine ⟨?_, fun e ⟨z, ⟨U, hUS, hzU⟩, hze⟩ ↦ ?_, fun x ⟨U, hUS, hxU⟩ e hxe ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · exact ((hS U hUS).2.1 e ⟨z, hzU, hze⟩).subset fun w ⟨hwe, hwn⟩ ↦
        ⟨hwe, fun hwU ↦ hwn ⟨U, hUS, hwU⟩⟩
    · exact ((hS U hUS).2.2 x hxU e hxe).trans (subset_sUnion_of_mem hUS)

/-! ### Basic open sets, compactness, prespectrality, and `ContainsBetaNat` -/

/-- For `V ⊆ βℕ`, the set consisting of `V` together with all attached arcs incident to `V`. -/
def basicOpen (V : Set (Ultrafilter ℕ)) : Set Space :=
  {z | match z with
    | Space.base x => x ∈ V
    | Space.arc e _ => ∃ x ∈ V, x ∈ e.val}

theorem edgeSet_subset_basicOpen {V : Set (Ultrafilter ℕ)} {e : Edge} {x : Ultrafilter ℕ}
    (hxV : x ∈ V) (hxe : x ∈ e.val) : edgeSet e ⊆ basicOpen V := by
  rintro _ ⟨t, rfl⟩
  exact ⟨x, hxV, hxe⟩

theorem isOpen_basicOpen {V : Set (Ultrafilter ℕ)} (hV : IsOpen V) : IsOpen (basicOpen V) := by
  refine ⟨hV, ?_, ?_⟩
  · intro e ⟨z, hzV, hze⟩
    obtain ⟨t, rfl⟩ := mem_edgeSet_iff.1 hze
    obtain ⟨x, hxV, hxe⟩ := hzV
    rw [sdiff_eq_empty.2 (edgeSet_subset_basicOpen hxV hxe)]
    exact finite_empty
  · intro x hxV e hxe
    exact edgeSet_subset_basicOpen hxV hxe

theorem isCompact_basicOpen {V : Set (Ultrafilter ℕ)} (hV : IsCompact V) :
    IsCompact (basicOpen V) := by
  rw [isCompact_iff_finite_subcover]
  intro ι O hO hcov
  have hVcov : V ⊆ ⋃ i, Space.base ⁻¹' O i := fun x hx ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (show Space.base x ∈ basicOpen V from hx))
    exact mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨t, ht⟩ := hV.elim_finite_subcover (fun i ↦ Space.base ⁻¹' O i) (fun i ↦ (hO i).1) hVcov
  refine ⟨t, fun z hz ↦ ?_⟩
  rcases z with x | ⟨e, s⟩
  · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht hz)
    exact mem_iUnion₂.2 ⟨i, hit, hi⟩
  · obtain ⟨x, hxV, hxe⟩ := hz
    obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht hxV)
    exact mem_iUnion₂.2 ⟨i, hit, (hO i).2.2 x hi e hxe ⟨s, rfl⟩⟩

theorem basicOpen_univ : basicOpen (univ : Set (Ultrafilter ℕ)) = univ := by
  ext z
  simp only [basicOpen, mem_ofPred_eq, mem_univ, iff_true]
  rcases z with x | ⟨e, s⟩
  · trivial
  · obtain ⟨x, hxe⟩ : ∃ x : Ultrafilter ℕ, x ∈ e.val :=
      Sym2.ind (fun x _ ↦ ⟨x, Sym2.mem_mk_left x _⟩) e.val
    exact ⟨x, trivial, hxe⟩

instance compactSpace : CompactSpace Space :=
  ⟨basicOpen_univ ▸ isCompact_basicOpen isCompact_univ⟩

private theorem isOpen_cofinite_edge {e : Edge} {U : Set Space} (hU : U ⊆ edgeSet e)
    (hfin : (edgeSet e \ U).Finite) : IsOpen U := by
  refine ⟨?_, ?_, ?_⟩
  · have hemp : Space.base ⁻¹' U = ∅ := by
      ext x
      simp only [mem_empty_iff_false, iff_false]
      intro hx
      exact base_notMem_edgeSet x e (hU hx)
    rw [hemp]
    exact isOpen_empty
  · intro e' ⟨z, hzU, hze'⟩
    obtain ⟨t, rfl⟩ := mem_edgeSet_iff.1 hze'
    have heq : e' = e := (arc_mem_edgeSet_iff e' e t).1 (hU hzU)
    subst heq
    exact hfin
  · intro x hxU
    exact (base_notMem_edgeSet x e (hU hxU)).elim

private theorem isCompact_cofinite_edge {e : Edge} {U : Set Space} (hU : U ⊆ edgeSet e) :
    IsCompact U := by
  rw [isCompact_iff_finite_subcover]
  intro ι O hO hcov
  rcases U.eq_empty_or_nonempty with rfl | ⟨u₀, hu₀⟩
  · exact ⟨∅, by simp⟩
  · obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov hu₀)
    have hrem : (U \ O i₀).Finite :=
      ((hO i₀).2.1 e ⟨u₀, hi₀, hU hu₀⟩).subset fun z hz ↦ ⟨hU hz.1, hz.2⟩
    have hchoose : ∀ z ∈ U \ O i₀, ∃ i, z ∈ O i := fun z hz ↦ mem_iUnion.1 (hcov hz.1)
    choose f hf using hchoose
    classical
    refine ⟨insert i₀ (hrem.toFinset.attach.image fun z ↦ f z.val (hrem.mem_toFinset.1 z.prop)), ?_⟩
    intro z hz
    by_cases h0 : z ∈ O i₀
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, h0⟩
    · have hzm : z ∈ U \ O i₀ := ⟨hz, h0⟩
      refine mem_iUnion₂.2 ⟨f z hzm, Finset.mem_insert_of_mem ?_, hf z hzm⟩
      exact Finset.mem_image.2 ⟨⟨z, hrem.mem_toFinset.2 hzm⟩, Finset.mem_attach _ _, rfl⟩

instance prespectralSpace : PrespectralSpace Space := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  intro z U hzU hU
  rcases z with x | ⟨e, s⟩
  · have hx : x ∈ Space.base ⁻¹' U := hzU
    obtain ⟨V, ⟨A, rfl⟩, hxV, hVU⟩ :=
      ultrafilterBasis_is_basis.mem_nhds_iff.1 (hU.1.mem_nhds hx)
    have hVopen : IsOpen {u : Ultrafilter ℕ | A ∈ u} := ultrafilter_isOpen_basic A
    have hVcomp : IsCompact {u : Ultrafilter ℕ | A ∈ u} := (ultrafilter_isClosed_basic A).isCompact
    refine ⟨basicOpen {u : Ultrafilter ℕ | A ∈ u},
      ⟨isOpen_basicOpen hVopen, isCompact_basicOpen hVcomp⟩, hxV, ?_⟩
    intro w hw
    rcases w with y | ⟨e, t⟩
    · exact hVU hw
    · obtain ⟨y, hyV, hye⟩ := hw
      exact hU.2.2 y (hVU hyV) e hye ⟨t, rfl⟩
  · have hfin : (edgeSet e \ (U ∩ edgeSet e)).Finite :=
      (hU.2.1 e ⟨Space.arc e s, hzU, ⟨s, rfl⟩⟩).subset fun w hw ↦
        ⟨hw.1, fun hwU ↦ hw.2 ⟨hwU, hw.1⟩⟩
    refine ⟨U ∩ edgeSet e,
      ⟨isOpen_cofinite_edge inter_subset_right hfin, isCompact_cofinite_edge inter_subset_right⟩,
      ⟨hzU, ⟨s, rfl⟩⟩, inter_subset_left⟩

instance containsBetaNat : ContainsBetaNat Space := by
  refine ⟨⟨Space.base, ?_⟩⟩
  refine ⟨⟨?_⟩, fun _ _ h ↦ Space.base.inj h⟩
  ext V
  constructor
  · intro hV
    exact ⟨basicOpen V, isOpen_basicOpen hV, rfl⟩
  · rintro ⟨U, hU, rfl⟩
    exact hU.1

/-! ### Separation axioms: T₀ and not T₁ -/

instance t0Space : T0Space Space := by
  rw [t0Space_iff_inseparable]
  intro z₁ z₂ h
  by_contra hne
  rcases z₁ with x₁ | ⟨e₁, s₁⟩ <;> rcases z₂ with x₂ | ⟨e₂, s₂⟩
  · have hxne : x₁ ≠ x₂ := fun hx ↦ hne (congrArg Space.base hx)
    obtain ⟨V, W, hVopen, _, hx₁V, hx₂W, hVW⟩ := t2_separation hxne
    have hopen : IsOpen (basicOpen V) := isOpen_basicOpen hVopen
    exact Set.disjoint_left.1 hVW ((h.mem_open_iff hopen).1 hx₁V) hx₂W
  · have hopen : IsOpen (edgeSet e₂) := isOpen_cofinite_edge Subset.rfl (by simp)
    exact base_notMem_edgeSet x₁ e₂ ((h.mem_open_iff hopen).2 ⟨s₂, rfl⟩)
  · have hopen : IsOpen (edgeSet e₁) := isOpen_cofinite_edge Subset.rfl (by simp)
    exact base_notMem_edgeSet x₂ e₁ ((h.mem_open_iff hopen).1 ⟨s₁, rfl⟩)
  · have hfin : (edgeSet e₁ \ (edgeSet e₁ \ {Space.arc e₂ s₂})).Finite :=
      (finite_singleton _).subset fun w hw ↦ by
        simp only [Set.mem_sdiff, not_and, not_not] at hw
        exact hw.2 hw.1
    have hopen : IsOpen (edgeSet e₁ \ {Space.arc e₂ s₂}) :=
      isOpen_cofinite_edge Set.sdiff_subset hfin
    have hmem : Space.arc e₁ s₁ ∈ edgeSet e₁ \ {Space.arc e₂ s₂} := ⟨⟨s₁, rfl⟩, hne⟩
    exact ((h.mem_open_iff hopen).1 hmem).2 rfl

theorem not_t1Space : ¬ T1Space Space := by
  intro ht1
  let x : Ultrafilter ℕ := pure 0
  let y : Ultrafilter ℕ := pure 1
  have hxy : x ≠ y := fun h ↦ by
    have := Ultrafilter.pure_injective h
    omega
  let e : Edge := mkEdge hxy
  let z : Space := Space.arc e ⟨1 / 2, by norm_num, by norm_num⟩
  have hopen : IsOpen ({z}ᶜ : Set Space) := isClosed_singleton.isOpen_compl
  have hxmem : Space.base x ∈ ({z}ᶜ : Set Space) := fun h ↦ by simp [z] at h
  have hsub := hopen.2.2 x hxmem e (Sym2.mem_mk_left x y)
  exact hsub ⟨⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩ rfl

/-! ### F-space (every continuous real-valued function is constant) -/

theorem continuous_real_const (f : C(Space, ℝ)) (z₁ z₂ : Space) : f z₁ = f z₂ := by
  have hedge_const : ∀ (e : Edge) (x : Ultrafilter ℕ) (_hxe : x ∈ e.val) (s : Ioo (0 : ℝ) 1),
      f (Space.arc e s) = f (Space.base x) := by
    intro e x hxe s
    by_contra hne
    obtain ⟨U, V, hU, hV, h1, h2, hdisj⟩ := t2_separation hne
    have hVopen : IsOpen (f ⁻¹' V) := hV.preimage f.continuous
    have hVsub : edgeSet e ⊆ f ⁻¹' V := hVopen.2.2 x h2 e hxe
    exact Set.disjoint_left.1 hdisj h1 (hVsub ⟨s, rfl⟩)
  have hbase_eq : ∀ x y : Ultrafilter ℕ, f (Space.base x) = f (Space.base y) := by
    intro x y
    by_cases hxy : x = y
    · rw [hxy]
    · let e : Edge := mkEdge hxy
      let s : Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
      exact (hedge_const e x (Sym2.mem_mk_left x y) s).symm.trans
        (hedge_const e y (Sym2.mem_mk_right x y) s)
  have hval : ∀ z : Space, f z = f (Space.base (pure 0)) := by
    rintro (x | ⟨e, s⟩)
    · exact hbase_eq x (pure 0)
    · obtain ⟨x, hxe⟩ : ∃ x : Ultrafilter ℕ, x ∈ e.val :=
        Sym2.ind (fun x _ ↦ ⟨x, Sym2.mem_mk_left x _⟩) e.val
      exact (hedge_const e x hxe s).trans (hbase_eq x (pure 0))
  exact (hval z₁).trans (hval z₂).symm

instance fSpace : FSpace Space := by
  refine ⟨fun f g hdisj ↦ ?_⟩
  by_cases hf : ∃ x : Space, f x ≠ 0
  · obtain ⟨x₀, hx₀⟩ := hf
    have hgf : ∀ y : Space, g y = 0 := by
      intro y
      by_contra hgy
      have hfx : f y ≠ 0 := by rw [continuous_real_const f y x₀]; exact hx₀
      exact Set.disjoint_left.1 hdisj hfx hgy
    have hemp : {y : Space | g y ≠ 0} = ∅ := by
      ext y; simp [hgf y]
    rw [hemp, closure_empty]
    exact disjoint_empty _
  · push Not at hf
    have hemp : {y : Space | f y ≠ 0} = ∅ := by
      ext y; simp [hf y]
    rw [hemp, closure_empty]
    exact empty_disjoint _

/-! ### Arc connectedness and local arc connectedness -/

/-- Any open interval in `ℝ` minus a finite set contains a nonempty open subinterval. -/
private theorem exists_Ioo_subset_Ioo_diff_finite {a b : ℝ} (hab : a < b) {F : Set ℝ}
    (hF : F.Finite) : ∃ c d : ℝ, c < d ∧ Ioo c d ⊆ Ioo a b \ F := by
  induction F, hF using Set.Finite.induction_on generalizing a b with
  | empty => exact ⟨a, b, hab, by simp⟩
  | @insert r s _ _ ih =>
    by_cases hr : r ∈ Ioo a b
    · obtain ⟨c, d, hcd, hsub⟩ := ih hr.1
      refine ⟨c, d, hcd, fun z hz ↦ ?_⟩
      have hz' := hsub hz
      refine ⟨⟨hz'.1.1, hz'.1.2.trans hr.2⟩, ?_⟩
      rintro (rfl | hzs)
      · exact hz'.1.2.ne rfl
      · exact hz'.2 hzs
    · obtain ⟨c, d, hcd, hsub⟩ := ih hab
      refine ⟨c, d, hcd, fun z hz ↦ ?_⟩
      have hz' := hsub hz
      refine ⟨hz'.1, ?_⟩
      rintro (rfl | hzs)
      · exact hr hz'.1
      · exact hz'.2 hzs

/-- Concatenation of two injective paths meeting only at their shared endpoint is injective. -/
private theorem path_trans_injective {X : Type*} [TopologicalSpace X] {a b c : X}
    {p₁ : Path a b} {p₂ : Path b c} (hp₁ : Function.Injective p₁) (hp₂ : Function.Injective p₂)
    (hmeet : ∀ s t : I, p₁ s = p₂ t → s = 1 ∧ t = 0) :
    Function.Injective (p₁.trans p₂) := by
  intro s t hst
  have h1 : ∀ (u : I) (hu : u.val ≤ 1 / 2), (p₁.trans p₂) u = p₁ ⟨2 * u.val,
      ⟨by linarith [u.prop.1], by linarith⟩⟩ := fun u hu ↦ by
    have hu' : u.val ≤ 2⁻¹ := by linarith
    simp [Path.trans_apply, hu']
  have h2 : ∀ (u : I) (hu : ¬ u.val ≤ 1 / 2), (p₁.trans p₂) u = p₂ ⟨2 * u.val - 1,
      ⟨by linarith, by linarith [u.prop.2]⟩⟩ := fun u hu ↦ by
    have hu' : ¬ u.val ≤ 2⁻¹ := by linarith
    simp [Path.trans_apply, hu']
  by_cases hs : s.val ≤ 1 / 2 <;> by_cases ht : t.val ≤ 1 / 2
  · rw [h1 s hs, h1 t ht] at hst
    have := congrArg Subtype.val (hp₁ hst)
    exact Subtype.ext (by linarith)
  · rw [h1 s hs, h2 t ht] at hst
    obtain ⟨hs1, ht0⟩ := hmeet _ _ hst
    have hs' : 2 * s.val = 1 := congrArg Subtype.val hs1
    have ht' : 2 * t.val - 1 = 0 := congrArg Subtype.val ht0
    exact Subtype.ext (by linarith)
  · rw [h2 s hs, h1 t ht] at hst
    obtain ⟨ht1, hs0⟩ := hmeet _ _ hst.symm
    have ht' : 2 * t.val = 1 := congrArg Subtype.val ht1
    have hs' : 2 * s.val - 1 = 0 := congrArg Subtype.val hs0
    exact Subtype.ext (by linarith)
  · rw [h2 s hs, h2 t ht] at hst
    have := congrArg Subtype.val (hp₂ hst)
    exact Subtype.ext (by linarith)

private theorem path_symm_injective {X : Type*} [TopologicalSpace X] {a b : X}
    {p : Path a b} (hp : Function.Injective p) : Function.Injective p.symm := by
  intro s t hst
  have hv := congrArg Subtype.val (hp hst)
  simp only [unitInterval.symm] at hv
  exact Subtype.ext (by linarith)

/-- Underlying function of `edgePath`. -/
private noncomputable def edgePathFun {x y : Ultrafilter ℕ} (hxy : x ≠ y) (t : I) : Space :=
  if ht0 : t = 0 then Space.base x
  else if ht1 : t = 1 then Space.base y
  else Space.arc (mkEdge hxy) ⟨t.val,
    lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm)),
    lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))⟩

private theorem edgePathFun_zero {x y : Ultrafilter ℕ} (hxy : x ≠ y) :
    edgePathFun hxy 0 = Space.base x := by simp [edgePathFun]

private theorem edgePathFun_one {x y : Ultrafilter ℕ} (hxy : x ≠ y) :
    edgePathFun hxy 1 = Space.base y := by simp [edgePathFun, one_ne_zero]

private theorem edgePathFun_interior {x y : Ultrafilter ℕ} (hxy : x ≠ y) {t : I}
    (ht0 : t ≠ 0) (ht1 : t ≠ 1) :
    edgePathFun hxy t = Space.arc (mkEdge hxy) ⟨t.val,
      lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm)),
      lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))⟩ := by
  simp [edgePathFun, ht0, ht1]

/-- An injective path in `Space` from `Space.base x` to `Space.base y` through
`edgeSet (mkEdge hxy)`. -/
private noncomputable def edgePath {x y : Ultrafilter ℕ} (hxy : x ≠ y) :
    Path (Space.base x) (Space.base y) where
  toFun := edgePathFun hxy
  continuous_toFun := by
    rw [continuous_def]
    intro U hU
    let e : Edge := mkEdge hxy
    by_cases hx : Space.base x ∈ U
    · have hedge : edgeSet e ⊆ U := hU.2.2 x hx e (Sym2.mem_mk_left x y)
      by_cases hy : Space.base y ∈ U
      · convert isOpen_univ
        ext t
        simp only [mem_preimage, mem_univ, iff_true]
        by_cases ht0 : t = 0
        · rw [ht0, edgePathFun_zero]; exact hx
        · by_cases ht1 : t = 1
          · rw [ht1, edgePathFun_one]; exact hy
          · rw [edgePathFun_interior hxy ht0 ht1]; exact hedge ⟨_, rfl⟩
      · convert (isClosed_singleton (x := (1 : I))).isOpen_compl
        ext t
        simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
        by_cases ht0 : t = 0
        · rw [ht0, edgePathFun_zero]; simp [hx, zero_ne_one]
        · by_cases ht1 : t = 1
          · rw [ht1, edgePathFun_one]; simp [hy]
          · rw [edgePathFun_interior hxy ht0 ht1]; exact iff_of_true (hedge ⟨_, rfl⟩) ht1
    · by_cases hy : Space.base y ∈ U
      · have hedge : edgeSet e ⊆ U := hU.2.2 y hy e (Sym2.mem_mk_right x y)
        convert (isClosed_singleton (x := (0 : I))).isOpen_compl
        ext t
        simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
        by_cases ht0 : t = 0
        · rw [ht0, edgePathFun_zero]; simp [hx]
        · by_cases ht1 : t = 1
          · rw [ht1, edgePathFun_one]; simp [hy, one_ne_zero]
          · rw [edgePathFun_interior hxy ht0 ht1]; exact iff_of_true (hedge ⟨_, rfl⟩) ht0
      · rcases (U ∩ edgeSet e).eq_empty_or_nonempty with hemp | hne
        · convert isOpen_empty
          ext t
          simp only [mem_preimage, mem_empty_iff_false, iff_false]
          by_cases ht0 : t = 0
          · rw [ht0, edgePathFun_zero]; exact hx
          · by_cases ht1 : t = 1
            · rw [ht1, edgePathFun_one]; exact hy
            · rw [edgePathFun_interior hxy ht0 ht1]
              intro hmem
              have : Space.arc e _ ∈ U ∩ edgeSet e := ⟨hmem, ⟨_, rfl⟩⟩
              rw [hemp] at this
              exact this
        · have hfin : (edgeSet e \ U).Finite := hU.2.1 e hne
          let F : Set I := {0, 1} ∪ edgePathFun hxy ⁻¹' (edgeSet e \ U)
          have hFfin : F.Finite := by
            refine ((finite_singleton _).union (finite_singleton _)).union (hfin.preimage ?_)
            intro a ha b hb hab
            have ha0 : a ≠ 0 := by
              intro h; subst h; rw [mem_preimage, edgePathFun_zero] at ha
              exact base_notMem_edgeSet x e ha.1
            have ha1 : a ≠ 1 := by
              intro h; subst h; rw [mem_preimage, edgePathFun_one] at ha
              exact base_notMem_edgeSet y e ha.1
            have hb0 : b ≠ 0 := by
              intro h; subst h; rw [mem_preimage, edgePathFun_zero] at hb
              exact base_notMem_edgeSet x e hb.1
            have hb1 : b ≠ 1 := by
              intro h; subst h; rw [mem_preimage, edgePathFun_one] at hb
              exact base_notMem_edgeSet y e hb.1
            rw [edgePathFun_interior hxy ha0 ha1, edgePathFun_interior hxy hb0 hb1] at hab
            exact Subtype.ext (congrArg (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) (Space.arc.inj hab).2)
          convert hFfin.isClosed.isOpen_compl
          ext t
          simp only [mem_preimage, mem_compl_iff, F, mem_union, mem_insert_iff,
            mem_singleton_iff, Set.mem_sdiff, not_or, not_and, not_not]
          by_cases ht0 : t = 0
          · rw [ht0, edgePathFun_zero]; simp [hx]
          · by_cases ht1 : t = 1
            · rw [ht1, edgePathFun_one]; simp [hy]
            · rw [edgePathFun_interior hxy ht0 ht1]
              have hmem : ∀ u : Ioo (0 : ℝ) 1, Space.arc (mkEdge hxy) u ∈ edgeSet e :=
                fun u ↦ ⟨u, rfl⟩
              simp [ht0, ht1, hmem]
  source' := edgePathFun_zero hxy
  target' := edgePathFun_one hxy

private theorem edgePath_injective {x y : Ultrafilter ℕ} (hxy : x ≠ y) :
    Function.Injective (edgePath hxy) := by
  intro s t hst
  change edgePathFun hxy s = edgePathFun hxy t at hst
  by_cases hs0 : s = 0 <;> by_cases ht0 : t = 0
  · exact hs0.trans ht0.symm
  · exfalso
    rw [hs0, edgePathFun_zero] at hst
    by_cases ht1 : t = 1
    · rw [ht1, edgePathFun_one] at hst; exact hxy (Space.base.inj hst)
    · rw [edgePathFun_interior hxy ht0 ht1] at hst; cases hst
  · exfalso
    rw [ht0, edgePathFun_zero] at hst
    by_cases hs1 : s = 1
    · rw [hs1, edgePathFun_one] at hst; exact hxy (Space.base.inj hst.symm)
    · rw [edgePathFun_interior hxy hs0 hs1] at hst; cases hst
  · by_cases hs1 : s = 1 <;> by_cases ht1 : t = 1
    · exact hs1.trans ht1.symm
    · exfalso
      rw [hs1, edgePathFun_one, edgePathFun_interior hxy ht0 ht1] at hst; cases hst
    · exfalso
      rw [ht1, edgePathFun_one, edgePathFun_interior hxy hs0 hs1] at hst; cases hst
    · rw [edgePathFun_interior hxy hs0 hs1, edgePathFun_interior hxy ht0 ht1] at hst
      exact Subtype.ext (congrArg (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) (Space.arc.inj hst).2)

/-- Underlying function of `halfEdgePath`. -/
private noncomputable def halfEdgePathFun (x : Ultrafilter ℕ) (e : Edge) (s : Ioo (0 : ℝ) 1)
    (t : I) : Space :=
  if ht0 : t = 0 then Space.base x
  else Space.arc e ⟨s.val * t.val, by
    have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
    exact ⟨mul_pos s.prop.1 ht0', by nlinarith [s.prop.1, s.prop.2, t.prop.2]⟩⟩

private theorem halfEdgePathFun_zero (x : Ultrafilter ℕ) (e : Edge) (s : Ioo (0 : ℝ) 1) :
    halfEdgePathFun x e s 0 = Space.base x := by simp [halfEdgePathFun]

private theorem halfEdgePathFun_one (x : Ultrafilter ℕ) (e : Edge) (s : Ioo (0 : ℝ) 1) :
    halfEdgePathFun x e s 1 = Space.arc e s := by
  simp only [halfEdgePathFun, one_ne_zero, ↓reduceDIte]
  congr 1; ext; simp

private theorem halfEdgePathFun_pos (x : Ultrafilter ℕ) (e : Edge) (s : Ioo (0 : ℝ) 1) {t : I}
    (ht0 : t ≠ 0) :
    halfEdgePathFun x e s t = Space.arc e ⟨s.val * t.val, by
      have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
      exact ⟨mul_pos s.prop.1 ht0', by nlinarith [s.prop.1, s.prop.2, t.prop.2]⟩⟩ := by
  simp [halfEdgePathFun, ht0]

/-- An injective path in `Space` from `Space.base x` to `Space.arc e s`. -/
private noncomputable def halfEdgePath {x : Ultrafilter ℕ} {e : Edge} (hxe : x ∈ e.val)
    (s : Ioo (0 : ℝ) 1) : Path (Space.base x) (Space.arc e s) where
  toFun := halfEdgePathFun x e s
  continuous_toFun := by
    rw [continuous_def]
    intro U hU
    by_cases hx : Space.base x ∈ U
    · have hedge : edgeSet e ⊆ U := hU.2.2 x hx e hxe
      convert isOpen_univ
      ext t
      simp only [mem_preimage, mem_univ, iff_true]
      by_cases ht0 : t = 0
      · rw [ht0, halfEdgePathFun_zero]; exact hx
      · rw [halfEdgePathFun_pos x e s ht0]; exact hedge ⟨_, rfl⟩
    · rcases (U ∩ edgeSet e).eq_empty_or_nonempty with hemp | hne
      · convert isOpen_empty
        ext t
        simp only [mem_preimage, mem_empty_iff_false, iff_false]
        by_cases ht0 : t = 0
        · rw [ht0, halfEdgePathFun_zero]; exact hx
        · rw [halfEdgePathFun_pos x e s ht0]
          intro hmem
          have : Space.arc e _ ∈ U ∩ edgeSet e := ⟨hmem, ⟨_, rfl⟩⟩
          rw [hemp] at this
          exact this
      · have hfin : (edgeSet e \ U).Finite := hU.2.1 e hne
        let F : Set I := {0} ∪ halfEdgePathFun x e s ⁻¹' (edgeSet e \ U)
        have hFfin : F.Finite := by
          refine (finite_singleton _).union (hfin.preimage ?_)
          intro a ha b hb hab
          have ha0 : a ≠ 0 := by
            intro h; subst h; rw [mem_preimage, halfEdgePathFun_zero] at ha
            exact base_notMem_edgeSet x e ha.1
          have hb0 : b ≠ 0 := by
            intro h; subst h; rw [mem_preimage, halfEdgePathFun_zero] at hb
            exact base_notMem_edgeSet x e hb.1
          rw [halfEdgePathFun_pos x e s ha0, halfEdgePathFun_pos x e s hb0] at hab
          have h1 := congrArg Subtype.val (Space.arc.inj hab).2
          exact Subtype.ext (mul_left_cancel₀ s.prop.1.ne' h1)
        convert hFfin.isClosed.isOpen_compl
        ext t
        simp only [mem_preimage, mem_compl_iff, F, mem_union, mem_singleton_iff, Set.mem_sdiff,
          not_or, not_and, not_not]
        by_cases ht0 : t = 0
        · rw [ht0, halfEdgePathFun_zero]; simp [hx]
        · rw [halfEdgePathFun_pos x e s ht0]
          have hmem : ∀ u : Ioo (0 : ℝ) 1, Space.arc e u ∈ edgeSet e := fun u ↦ ⟨u, rfl⟩
          simp [ht0, hmem]
  source' := halfEdgePathFun_zero x e s
  target' := halfEdgePathFun_one x e s

private theorem halfEdgePath_injective {x : Ultrafilter ℕ} {e : Edge} (hxe : x ∈ e.val)
    (s : Ioo (0 : ℝ) 1) : Function.Injective (halfEdgePath hxe s) := by
  intro t₁ t₂ h
  change halfEdgePathFun x e s t₁ = halfEdgePathFun x e s t₂ at h
  by_cases h1 : t₁ = 0 <;> by_cases h2 : t₂ = 0
  · exact h1.trans h2.symm
  · rw [h1, halfEdgePathFun_zero, halfEdgePathFun_pos x e s h2] at h; cases h
  · rw [h2, halfEdgePathFun_zero, halfEdgePathFun_pos x e s h1] at h; cases h
  · rw [halfEdgePathFun_pos x e s h1, halfEdgePathFun_pos x e s h2] at h
    have hv := congrArg Subtype.val (Space.arc.inj h).2
    exact Subtype.ext (mul_left_cancel₀ s.prop.1.ne' hv)

private theorem injectivelyPathConnectedSpace_cofinite_edge {e : Edge} {U : Set Space}
    (hU : U ⊆ edgeSet e)
    (hfin : (edgeSet e \ U).Finite) : InjectivelyPathConnectedSpace U := by
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨sp, hsp⟩ := mem_edgeSet_iff.1 (hU p.prop)
  obtain ⟨sq, hsq⟩ := mem_edgeSet_iff.1 (hU q.prop)
  let F : Set ℝ := (fun z : Space ↦ match z with
    | Space.base _ => (0 : ℝ)
    | Space.arc _ t => t.val) '' (edgeSet e \ U) ∪ {sp.val, sq.val}
  have hF : F.Finite := (hfin.image _).union ((finite_singleton _).union (finite_singleton _))
  obtain ⟨c, d, hcd, hcd_sub⟩ := exists_Ioo_subset_Ioo_diff_finite (zero_lt_one (α := ℝ)) hF
  classical
  let g : I → U := fun t ↦
    if ht0 : t = 0 then p
    else if ht1 : t = 1 then q
    else
      ⟨Space.arc e ⟨c + (d - c) * t.val, by
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        exact (hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)).1⟩,
        by
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        by_contra hnu
        exact hmem.2 (Or.inl ⟨Space.arc e ⟨c + (d - c) * t.val, hmem.1⟩, ⟨⟨_, rfl⟩, hnu⟩, rfl⟩)⟩
  have hginj : Function.Injective g := by
    intro s t hst
    by_cases hs0 : s = 0 <;> by_cases ht0 : t = 0
    · exact hs0.trans ht0.symm
    · exfalso
      by_cases ht1 : t = 1
      · simp only [g, hs0, ht1, one_ne_zero, ↓reduceDIte] at hst; exact hpq hst
      · simp only [g, hs0, ht0, ht1, ↓reduceDIte] at hst
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have hval := congrArg Subtype.val hst
        rw [hsp] at hval
        have heq := congrArg Subtype.val (Space.arc.inj hval).2
        exact hmem.2 (Or.inr (Or.inl heq.symm))
    · exfalso
      by_cases hs1 : s = 1
      · simp only [g, hs1, ht0, one_ne_zero, ↓reduceDIte] at hst; exact hpq hst.symm
      · simp only [g, hs0, hs1, ht0, ↓reduceDIte] at hst
        have hs0' : 0 < s.val := lt_of_le_of_ne s.prop.1 (fun h ↦ hs0 (Subtype.ext h.symm))
        have hs1' : s.val < 1 := lt_of_le_of_ne s.prop.2 (fun h ↦ hs1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * s.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have hval := congrArg Subtype.val hst
        rw [hsp] at hval
        have heq := congrArg Subtype.val (Space.arc.inj hval).2
        exact hmem.2 (Or.inr (Or.inl heq))
    · by_cases hs1 : s = 1 <;> by_cases ht1 : t = 1
      · exact hs1.trans ht1.symm
      · exfalso
        simp only [g, hs1, ht0, ht1, one_ne_zero, ↓reduceDIte] at hst
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have hval := congrArg Subtype.val hst
        rw [hsq] at hval
        have heq := congrArg Subtype.val (Space.arc.inj hval).2
        exact hmem.2 (Or.inr (Or.inr heq.symm))
      · exfalso
        simp only [g, hs0, hs1, ht1, one_ne_zero, ↓reduceDIte] at hst
        have hs0' : 0 < s.val := lt_of_le_of_ne s.prop.1 (fun h ↦ hs0 (Subtype.ext h.symm))
        have hs1' : s.val < 1 := lt_of_le_of_ne s.prop.2 (fun h ↦ hs1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * s.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have hval := congrArg Subtype.val hst
        rw [hsq] at hval
        have heq := congrArg Subtype.val (Space.arc.inj hval).2
        exact hmem.2 (Or.inr (Or.inr heq))
      · simp only [g, hs0, hs1, ht0, ht1, ↓reduceDIte] at hst
        have hval := congrArg Subtype.val hst
        have heq := congrArg Subtype.val (Space.arc.inj hval).2
        have hne : d - c ≠ 0 := (sub_pos.2 hcd).ne'
        exact Subtype.ext (mul_left_cancel₀ hne (by linarith))
  have hgcont : Continuous g := by
    rw [continuous_def]
    intro W hW
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hW
    rcases (g ⁻¹' (Subtype.val ⁻¹' O)).eq_empty_or_nonempty with hemp | ⟨t₀, ht₀⟩
    · rw [hemp]; exact isOpen_empty
    · have hfinO : (edgeSet e \ O).Finite := hO.2.1 e ⟨(g t₀).val, ht₀, hU (g t₀).prop⟩
      have hcompl : (g ⁻¹' (Subtype.val ⁻¹' O))ᶜ.Finite := by
        have hsub : (g ⁻¹' (Subtype.val ⁻¹' O))ᶜ ⊆ g ⁻¹' (Subtype.val ⁻¹' (edgeSet e \ O)) :=
          fun s hs ↦ ⟨hU (g s).prop, hs⟩
        exact (hfinO.preimage (Subtype.val_injective.comp hginj).injOn).subset hsub
      exact by simpa using hcompl.isClosed.isOpen_compl
  refine ⟨⟨⟨g, hgcont⟩, ?_, ?_⟩, hginj⟩
  · simp [g]
  · simp [g, one_ne_zero]

private theorem edgePath_mem_basicOpen {V : Set (Ultrafilter ℕ)} {x y : Ultrafilter ℕ}
    (hxy : x ≠ y) (hx : x ∈ V) (hy : y ∈ V) (t : I) : edgePath hxy t ∈ basicOpen V := by
  change edgePathFun hxy t ∈ basicOpen V
  by_cases ht0 : t = 0
  · rw [ht0, edgePathFun_zero]; exact hx
  · by_cases ht1 : t = 1
    · rw [ht1, edgePathFun_one]; exact hy
    · rw [edgePathFun_interior hxy ht0 ht1]; exact ⟨x, hx, Sym2.mem_mk_left x y⟩

private theorem halfEdgePath_mem_basicOpen {V : Set (Ultrafilter ℕ)} {x : Ultrafilter ℕ}
    {e : Edge} (hxe : x ∈ e.val) (s : Ioo (0 : ℝ) 1) (hx : x ∈ V) (t : I) :
    halfEdgePath hxe s t ∈ basicOpen V := by
  change halfEdgePathFun x e s t ∈ basicOpen V
  by_cases ht0 : t = 0
  · rw [ht0, halfEdgePathFun_zero]; exact hx
  · rw [halfEdgePathFun_pos x e s ht0]; exact ⟨x, hx, hxe⟩

private theorem trans_mem_basicOpen {V : Set (Ultrafilter ℕ)} {a b c : Space}
    {p₁ : Path a b} {p₂ : Path b c} (h₁ : ∀ t, p₁ t ∈ basicOpen V)
    (h₂ : ∀ t, p₂ t ∈ basicOpen V) (t : I) : (p₁.trans p₂) t ∈ basicOpen V := by
  rw [Path.trans_apply]; split_ifs <;> [exact h₁ _; exact h₂ _]

private theorem exists_path_base_arc {V : Set (Ultrafilter ℕ)} {x : Ultrafilter ℕ} {e : Edge}
    (s : Ioo (0 : ℝ) 1) (hx : x ∈ V) (he : ∃ y ∈ V, y ∈ e.val) :
    ∃ γ : Path (Space.base x) (Space.arc e s),
      Function.Injective γ ∧ ∀ t : I, γ t ∈ basicOpen V := by
  obtain ⟨y, hy, hye⟩ := he
  by_cases hxe : x ∈ e.val
  · exact ⟨halfEdgePath hxe s, halfEdgePath_injective hxe s,
      halfEdgePath_mem_basicOpen hxe s hx⟩
  · have hxy : x ≠ y := fun h ↦ hxe (h ▸ hye)
    have hene : mkEdge hxy ≠ e := fun h ↦ hxe (h ▸ Sym2.mem_mk_left x y)
    refine ⟨(edgePath hxy).trans (halfEdgePath hye s), ?_,
      trans_mem_basicOpen (edgePath_mem_basicOpen hxy hx hy)
        (halfEdgePath_mem_basicOpen hye s hy)⟩
    refine path_trans_injective (edgePath_injective hxy) (halfEdgePath_injective hye s) ?_
    intro t₁ t₂ heq
    by_cases ht₂ : t₂ = 0
    · subst ht₂
      have h2 : halfEdgePath hye s 0 = Space.base y := (halfEdgePath hye s).source
      rw [h2] at heq
      exact ⟨edgePath_injective hxy (heq.trans (edgePath hxy).target.symm), rfl⟩
    · exfalso
      change edgePathFun hxy t₁ = halfEdgePathFun y e s t₂ at heq
      rw [halfEdgePathFun_pos y e s ht₂] at heq
      by_cases ht₁0 : t₁ = 0
      · rw [ht₁0, edgePathFun_zero] at heq; cases heq
      · by_cases ht₁1 : t₁ = 1
        · rw [ht₁1, edgePathFun_one] at heq; cases heq
        · rw [edgePathFun_interior hxy ht₁0 ht₁1] at heq
          exact hene (Space.arc.inj heq).1

private theorem exists_path_shared_vertex {V : Set (Ultrafilter ℕ)} {x : Ultrafilter ℕ}
    {e₁ e₂ : Edge} (hne : e₁ ≠ e₂) (hx : x ∈ V) (hxe₁ : x ∈ e₁.val) (hxe₂ : x ∈ e₂.val)
    (s₁ s₂ : Ioo (0 : ℝ) 1) :
    ∃ γ : Path (Space.arc e₁ s₁) (Space.arc e₂ s₂),
      Function.Injective γ ∧ ∀ t : I, γ t ∈ basicOpen V := by
  refine ⟨(halfEdgePath hxe₁ s₁).symm.trans (halfEdgePath hxe₂ s₂), ?_,
    trans_mem_basicOpen (fun _ ↦ halfEdgePath_mem_basicOpen hxe₁ s₁ hx _)
      (halfEdgePath_mem_basicOpen hxe₂ s₂ hx)⟩
  refine path_trans_injective (path_symm_injective (halfEdgePath_injective hxe₁ s₁))
    (halfEdgePath_injective hxe₂ s₂) ?_
  intro t₁ t₂ hmeet
  by_cases ht₁ : t₁ = 1
  · subst ht₁
    have h1 : (halfEdgePath hxe₁ s₁).symm 1 = Space.base x := (halfEdgePath hxe₁ s₁).symm.target
    rw [h1] at hmeet
    exact ⟨rfl, halfEdgePath_injective hxe₂ s₂
      (hmeet.symm.trans (halfEdgePath hxe₂ s₂).source.symm)⟩
  · exfalso
    have hsym : unitInterval.symm t₁ ≠ 0 := fun h ↦ ht₁ (by
      have := congrArg unitInterval.symm h
      simpa using this)
    change halfEdgePathFun x e₁ s₁ (unitInterval.symm t₁) = halfEdgePathFun x e₂ s₂ t₂ at hmeet
    rw [halfEdgePathFun_pos x e₁ s₁ hsym] at hmeet
    by_cases ht₂ : t₂ = 0
    · rw [ht₂, halfEdgePathFun_zero] at hmeet; cases hmeet
    · rw [halfEdgePathFun_pos x e₂ s₂ ht₂] at hmeet
      exact hne (Space.arc.inj hmeet).1

private theorem exists_injective_path_in_basicOpen {V : Set (Ultrafilter ℕ)}
    {p q : Space} (hp : p ∈ basicOpen V) (hq : q ∈ basicOpen V) (hpq : p ≠ q) :
    ∃ γ : Path p q, Function.Injective γ ∧ ∀ t : I, γ t ∈ basicOpen V := by
  rcases p with x | ⟨e₁, s₁⟩ <;> rcases q with y | ⟨e₂, s₂⟩
  · have hxy : x ≠ y := fun h ↦ hpq (congrArg Space.base h)
    exact ⟨edgePath hxy, edgePath_injective hxy, edgePath_mem_basicOpen hxy hp hq⟩
  · exact exists_path_base_arc s₂ hp hq
  · obtain ⟨γ, hγinj, hγin⟩ := exists_path_base_arc s₁ hq hp
    exact ⟨γ.symm, path_symm_injective hγinj, fun _ ↦ hγin _⟩
  · by_cases heq : e₁ = e₂
    · subst heq
      have hsub : edgeSet e₁ ⊆ basicOpen V := by
        obtain ⟨x, hx, hxe⟩ := hp
        exact edgeSet_subset_basicOpen hx hxe
      have : InjectivelyPathConnectedSpace (edgeSet e₁) :=
        injectivelyPathConnectedSpace_cofinite_edge Subset.rfl (by simp)
      obtain ⟨γ, hγinj⟩ := InjectivelyPathConnectedSpace.exists_injective_path
        (⟨Space.arc e₁ s₁, ⟨s₁, rfl⟩⟩ : edgeSet e₁)
        (⟨Space.arc e₁ s₂, ⟨s₂, rfl⟩⟩ : edgeSet e₁)
        (fun h ↦ hpq (congrArg Subtype.val h))
      exact ⟨γ.map continuous_subtypeVal, Subtype.val_injective.comp hγinj,
        fun t ↦ hsub (γ t).prop⟩
    · obtain ⟨x, hx, hxe₁⟩ := hp
      obtain ⟨y, hy, hye₂⟩ := hq
      by_cases hxe₂ : x ∈ e₂.val
      · exact exists_path_shared_vertex heq hx hxe₁ hxe₂ s₁ s₂
      · by_cases hye₁ : y ∈ e₁.val
        · exact exists_path_shared_vertex heq hy hye₁ hye₂ s₁ s₂
        · have hxy : x ≠ y := fun h ↦ hxe₂ (h ▸ hye₂)
          have he₁_ne : e₁ ≠ mkEdge hxy := fun h ↦ hye₁ (h ▸ Sym2.mem_mk_right x y)
          have he₂_ne : mkEdge hxy ≠ e₂ := fun h ↦ hxe₂ (h ▸ Sym2.mem_mk_left x y)
          let p₁₂ := (halfEdgePath hxe₁ s₁).symm.trans (edgePath hxy)
          have hp₁₂_inj : Function.Injective p₁₂ := by
            refine path_trans_injective (path_symm_injective (halfEdgePath_injective hxe₁ s₁))
              (edgePath_injective hxy) ?_
            intro t₁ t₂ hmeet
            by_cases ht₁ : t₁ = 1
            · subst ht₁
              have h1 : (halfEdgePath hxe₁ s₁).symm 1 = Space.base x :=
                (halfEdgePath hxe₁ s₁).symm.target
              rw [h1] at hmeet
              exact ⟨rfl, edgePath_injective hxy (hmeet.symm.trans (edgePath hxy).source.symm)⟩
            · exfalso
              have hsym : unitInterval.symm t₁ ≠ 0 := fun h ↦ ht₁ (by
                have := congrArg unitInterval.symm h
                simpa using this)
              change halfEdgePathFun x e₁ s₁ (unitInterval.symm t₁) = edgePathFun hxy t₂ at hmeet
              rw [halfEdgePathFun_pos x e₁ s₁ hsym] at hmeet
              by_cases ht₂0 : t₂ = 0
              · rw [ht₂0, edgePathFun_zero] at hmeet; cases hmeet
              · by_cases ht₂1 : t₂ = 1
                · rw [ht₂1, edgePathFun_one] at hmeet; cases hmeet
                · rw [edgePathFun_interior hxy ht₂0 ht₂1] at hmeet
                  exact he₁_ne (Space.arc.inj hmeet).1
          refine ⟨p₁₂.trans (halfEdgePath hye₂ s₂), ?_,
            trans_mem_basicOpen
              (trans_mem_basicOpen (fun _ ↦ halfEdgePath_mem_basicOpen hxe₁ s₁ hx _)
                (edgePath_mem_basicOpen hxy hx hy))
              (halfEdgePath_mem_basicOpen hye₂ s₂ hy)⟩
          refine path_trans_injective hp₁₂_inj (halfEdgePath_injective hye₂ s₂) ?_
          intro t₁ t₂ hmeet
          by_cases ht₂ : t₂ = 0
          · subst ht₂
            have h2 : halfEdgePath hye₂ s₂ 0 = Space.base y := (halfEdgePath hye₂ s₂).source
            rw [h2] at hmeet
            exact ⟨hp₁₂_inj (hmeet.trans p₁₂.target.symm), rfl⟩
          · exfalso
            have h2 : halfEdgePath hye₂ s₂ t₂ = halfEdgePathFun y e₂ s₂ t₂ := rfl
            rw [h2, halfEdgePathFun_pos y e₂ s₂ ht₂] at hmeet
            rw [Path.trans_apply] at hmeet
            split_ifs at hmeet with ht₁h
            · let u : I := ⟨2 * t₁.val, ⟨by linarith [t₁.prop.1], by linarith⟩⟩
              change halfEdgePathFun x e₁ s₁ (unitInterval.symm u) = Space.arc e₂ _ at hmeet
              by_cases hz : unitInterval.symm u = 0
              · rw [hz, halfEdgePathFun_zero] at hmeet; cases hmeet
              · rw [halfEdgePathFun_pos x e₁ s₁ hz] at hmeet
                exact heq (Space.arc.inj hmeet).1
            · let u : I := ⟨2 * t₁.val - 1, ⟨by linarith, by linarith [t₁.prop.2]⟩⟩
              change edgePathFun hxy u = Space.arc e₂ _ at hmeet
              by_cases hz0 : u = 0
              · rw [hz0, edgePathFun_zero] at hmeet; cases hmeet
              · by_cases hz1 : u = 1
                · rw [hz1, edgePathFun_one] at hmeet; cases hmeet
                · rw [edgePathFun_interior hxy hz0 hz1] at hmeet
                  exact he₂_ne (Space.arc.inj hmeet).1

private theorem injectivelyPathConnectedSpace_basicOpen (V : Set (Ultrafilter ℕ)) :
    InjectivelyPathConnectedSpace (basicOpen V) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨γ, hγinj, hγin⟩ := exists_injective_path_in_basicOpen p.prop q.prop
    (fun h ↦ hpq (Subtype.ext h))
  let γ' : Path p q :=
    { toFun := fun t ↦ ⟨γ t, hγin t⟩
      continuous_toFun := γ.continuous.subtype_mk hγin
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  exact ⟨γ', fun s t h ↦ hγinj (congrArg Subtype.val h)⟩

instance injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace Space := by
  refine ⟨fun p q hpq ↦ ?_⟩
  have hp : p ∈ basicOpen univ := by rw [basicOpen_univ]; trivial
  have hq : q ∈ basicOpen univ := by rw [basicOpen_univ]; trivial
  obtain ⟨γ, hγinj, _⟩ := exists_injective_path_in_basicOpen hp hq hpq
  exact ⟨γ, hγinj⟩

instance connectedSpace : ConnectedSpace Space := by
  have : PathPreconnectedSpace Space := inferInstance
  have : PathConnectedSpace Space := PathPreconnectedSpace.pathConnectedSpace
  exact inferInstance

instance locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Space := by
  refine ⟨fun z U hU hzU ↦ ?_⟩
  rcases z with x | ⟨e, s⟩
  · have hx : x ∈ Space.base ⁻¹' U := hzU
    obtain ⟨V, ⟨A, rfl⟩, hxV, hVU⟩ :=
      ultrafilterBasis_is_basis.mem_nhds_iff.1 (hU.1.mem_nhds hx)
    refine ⟨basicOpen {u : Ultrafilter ℕ | A ∈ u},
      isOpen_basicOpen (ultrafilter_isOpen_basic A), hxV, ?_,
      injectivelyPathConnectedSpace_basicOpen _⟩
    intro w hw
    rcases w with y | ⟨e, t⟩
    · exact hVU hw
    · obtain ⟨y, hyV, hye⟩ := hw
      exact hU.2.2 y (hVU hyV) e hye ⟨t, rfl⟩
  · have hfin : (edgeSet e \ (U ∩ edgeSet e)).Finite :=
      (hU.2.1 e ⟨Space.arc e s, hzU, ⟨s, rfl⟩⟩).subset fun w hw ↦
        ⟨hw.1, fun hwU ↦ hw.2 ⟨hwU, hw.1⟩⟩
    refine ⟨U ∩ edgeSet e, isOpen_cofinite_edge inter_subset_right hfin,
      ⟨hzU, ⟨s, rfl⟩⟩, inter_subset_left,
      injectivelyPathConnectedSpace_cofinite_edge inter_subset_right hfin⟩

end BetaNCofiniteArcs

end TopologyByExample
