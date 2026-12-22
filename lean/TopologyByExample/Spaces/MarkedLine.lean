/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle012
import all TopologyByExample.Spaces.LeafBundle012
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.ForcingBaseTwin092
public import TopologyByExample.Theorems.ClosedRetracts
import Mathlib.Analysis.Normed.Group.Uniform

/-!
# A dense marked line at the evaluation double

The line meets every neighbourhood of every point of the evaluation double.
An unbounded interval of fixed points forces a prescribed countable set of
labels to be fixed. Their exact finite coordinate patterns then determine
the retraction on the entire double.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.MarkedLine

open EvaluationGlue

/-- The space at the end of the marked sequences. -/
abbrev Y := EvaluationGlue.Space

/-- Coordinate values for the evaluation power. -/
abbrev V := OnePoint ℚ

/-- Coordinates of the evaluation power. -/
abbrev J := ℕ → V

/-- The identified points of the two copies. -/
abbrev E : Set Ambient := range (ev (V := V))

private theorem codes : ∃ e : J → ℕ → Bool, Injective e := by
  classical
  obtain ⟨a,ha⟩ := Countable.exists_injective_nat V
  let b (g : J) (k : ℕ) := decide (a (g k.unpair.1) = k.unpair.2)
  refine ⟨b, fun g h he ↦ ?_⟩
  funext n
  have hh := congrFun he (Nat.pair n (a (g n)))
  simpa [b,ha.eq_iff,eq_comm] using hh

/-- A countable set of labels realizing every prescribed finite coordinate pattern. -/
theorem exists_labels : ∃ l : ℕ → Y, ∀ (i : Bool) (x : Ambient) (s : Finset J),
    ∃ n y, l n = copy E i y ∧ ∀ j ∈ s, y j = x j := by
  classical
  obtain ⟨e,he⟩ := codes
  let Q := Bool × (Σ n : ℕ, (Fin n → Bool) → V)
  let P (q : Q) := copy E q.1 (fun j ↦ q.2.2 fun k ↦ e j k)
  obtain ⟨a,ha⟩ := exists_surjective_nat Q
  refine ⟨P ∘ a, fun i x s ↦ ?_⟩
  obtain ⟨n,hn⟩ := OpenProblems.Solutions.CompactAbelian.exists_prefix_length (s.image e)
  let pref (j : J) := fun k : Fin n ↦ e j k
  have hi : InjOn pref s := by
    intro j hj k hk h
    exact he (hn _ (Finset.mem_image_of_mem e hj) _ (Finset.mem_image_of_mem e hk)
      (fun m hm ↦ congrFun h ⟨m,hm⟩))
  let g (w : Fin n → Bool) := if h : ∃ j ∈ s, pref j = w then x h.choose else x (fun _ ↦ default)
  obtain ⟨m,hm⟩ := ha (i,⟨n,g⟩)
  refine ⟨m,g ∘ pref,by rw [comp_apply,hm]; rfl,?_⟩
  intro j hj
  have hex : ∃ k ∈ s, pref k = pref j := ⟨j,hj,rfl⟩
  rw [comp_apply,show g (pref j) = x hex.choose from dite_eq_left hex]
  exact congrArg x (hi hex.choose_spec.1 hj hex.choose_spec.2)

/-- Labels of the converging sequences on the line. -/
def label : ℕ → Y := exists_labels.choose

private theorem repr_copy (y : Y) : copy E y.side y.base = y := by
  refine Double.ext rfl ?_
  by_cases hx : y.base ∈ E
  · simpa only [copy,hx,↓reduceIte] using (y.common hx).symm
  simp only [copy,hx,↓reduceIte]

/-- Labels matching finitely many coordinates can be found in every neighbourhood. -/
theorem approx (y : Y) {U : Set Y} (ho : IsOpen U) (hy : y ∈ U) (s : Finset J) :
    ∃ n, label n ∈ U ∧ label n ∈ copy E y.side '' {x | ∀ j ∈ s, x j = y.base j} := by
  classical
  obtain ⟨t,u,hu,ht⟩ := isOpen_pi_iff.mp (ho y.side) y.base
    (show copy E y.side y.base ∈ U by rw [repr_copy]; exact hy)
  obtain ⟨n,x,he,hx⟩ := exists_labels.choose_spec y.side y.base (t ∪ s)
  refine ⟨n,?_,x,fun j hj ↦ hx j (Finset.mem_union_right _ hj),he.symm⟩
  change label n = copy E y.side x at he
  rw [he]
  apply ht
  intro j hj
  rw [hx j (Finset.mem_union_left _ hj)]
  exact (hu j hj).2

/-- Distinct points are distinguished by closed sets containing nearby labels. -/
theorem distinguish {y z : Y} (hne : y ≠ z) :
    ∃ C : Set Y, IsClosed C ∧ z ∉ C ∧
      ∀ U : Set Y, IsOpen U → y ∈ U → ∃ n, label n ∈ U ∧ label n ∈ C := by
  classical
  let j : J := fun n ↦ ((n : ℚ) : V)
  have hj : Injective j := fun _ _ h ↦ Nat.cast_injective (OnePoint.coe_injective h)
  obtain ⟨k,hk⟩ : ∃ k : J, (y.base = z.base ∨ y.base k ≠ z.base k) := by
    by_cases h : y.base = z.base
    · exact ⟨j,Or.inl h⟩
    exact ⟨_,Or.inr (ne_iff.mp h).choose_spec⟩
  let s : Finset J := {j,k}
  let A := {x : Ambient | ∀ i ∈ s, x i = y.base i}
  let C := copy E y.side '' A
  refine ⟨C,?_,?_,fun _ ho hy ↦ approx y ho hy s⟩
  · apply (EvaluationGlue.closed_iff E).mpr
    intro i
    by_cases hi : i = y.side
    · rw [hi]
      have hi' : Injective (copy E y.side) := fun _ _ he ↦ congrArg Double.base he
      unfold C
      rw [hi'.preimage_image]
      simp only [A, ofPred_forall]
      exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
        (isClosed_singleton (x := y.base k)).preimage
          (show Continuous (fun x : Ambient ↦ x k) from continuous_apply k)
    have hs : (copy E i ⁻¹' C).Subsingleton := by
      have hm (x) (hx : x ∈ copy E i ⁻¹' C) : x ∈ E ∧ x ∈ A := by
        obtain ⟨a,ha,he⟩ := hx
        have : a = x := congrArg Double.base he
        subst a
        exact ⟨((copied E _ _).mp ⟨x,he⟩).resolve_left hi,ha⟩
      intro x hx w hw
      obtain ⟨⟨n,rfl⟩,hn⟩ := hm x hx
      obtain ⟨⟨m,rfl⟩,hm⟩ := hm w hw
      have hj' : j ∈ s := by simp [s]
      exact congrArg ev (hj ((hn j hj').trans (hm j hj').symm))
    exact hs.finite.isClosed
  rintro ⟨x,hx,he⟩
  have h : x = z.base := congrArg Double.base he
  rcases hk with hk|hk
  · exact hne ((repr_copy y).symm.trans ((congrArg (copy E y.side) (hk.trans h.symm)).trans he))
  exact hk ((hx k (by simp [s])).symm.trans (congrFun h k))

/-- Every continuous map from the real line into the double is constant. -/
theorem constant_double {g : ℝ → Y} (hg : Continuous g) (x : ℝ) :
    g x = g 0 := by
  have hb : ∀ x, (g x).base = (g 0).base := by
    intro x
    funext j
    have hc := (continuous_apply j).comp ((base_cont E).comp hg)
    exact ((PathConnectedSpace.joined x 0).map hc).eq_of_countable
  have ht : WeakHausdorffSpace Y := EvaluationGlue.weak
  let := t1_of_weakHausdorff (X := Y)
  let F (i : Bool) := copy E i (g 0).base
  have hs : MapsTo g univ (range F) := by
    intro p _
    exact ⟨(g p).side,by dsimp [F]; rw [← hb p]; exact repr_copy _⟩
  exact isPreconnected_univ.constant_of_mapsTo (finite_range F).isDiscrete hg.continuousOn hs
    (mem_univ x) (mem_univ 0)

/-- For each label there is a sequence on each end of the line. -/
def mark (i : ℕ) (s : Bool) (n : ℕ) : ℝ :=
  if s then Nat.pair i n else -(Nat.pair i n : ℝ)

private theorem abs_mark (i s n) : |mark i s n| = Nat.pair i n := by
  cases s <;> simp [mark]

private theorem mark_far (i s) (b : ℝ) : ∀ᶠ n in atTop, b < |mark i s n| := by
  have h : ∀ᶠ n : ℕ in atTop, b < n :=
    tendsto_natCast_atTop_atTop.eventually (eventually_gt_atTop b)
  filter_upwards [h] with n hn
  rw [abs_mark]
  exact hn.trans_le (Nat.cast_le.mpr (Nat.right_le_pair _ _))


/-- Data ensuring that attaching a marked line preserves weak Hausdorffness
and makes every retract closed. -/
structure Pattern where
  /-- The attached space. -/
  Y : Type
  /-- The topology on the attached space. -/
  [topology : TopologicalSpace Y]
  /-- Images of compact Hausdorff spaces are closed. -/
  weak : WeakHausdorffSpace Y
  /-- The labels of the marked sequences. -/
  label : ℕ → Y
  /-- Every real path is constant. -/
  constant : ∀ {g : ℝ → Y}, Continuous g → ∀ x, g x = g 0
  /-- The labels are dense. -/
  hits : ∀ {U : Set Y}, IsOpen U → ∀ y ∈ U, ∃ i, label i ∈ U
  /-- Closed sets of labels can detect distinct points. -/
  separates : ∀ {y z : Y}, y ≠ z →
    ∃ C : Set Y, IsClosed C ∧ z ∉ C ∧
      ∀ U : Set Y, IsOpen U → y ∈ U → ∃ n, label n ∈ U ∧ label n ∈ C

attribute [instance] Pattern.topology

namespace Pattern

/-- The real line with a copy of the attached space. -/
inductive Carrier (D : Pattern)
  /-- A point on the line. -/
  | line (x : ℝ)
  /-- A point in the attached space. -/
  | tip (y : D.Y)

open Carrier

variable (D : Pattern)

local notation "X" => Carrier D
local notation "lnPt" => @Carrier.line D
local notation "tpPt" => @Carrier.tip D

instance : Nontrivial X := ⟨lnPt 0,lnPt 1,fun h ↦ zero_ne_one (line.inj h)⟩

instance : TopologicalSpace X where
  IsOpen U := IsOpen (lnPt ⁻¹' U) ∧ IsOpen (tpPt ⁻¹' U) ∧
    ∀ i s, tpPt (D.label i) ∈ U → ∀ᶠ n in atTop, lnPt (mark i s n) ∈ U
  isOpen_univ := ⟨isOpen_univ,isOpen_univ,fun _ _ _ ↦ Eventually.of_forall fun _ ↦ mem_univ _⟩
  isOpen_inter _ _ h g := ⟨h.1.inter g.1, h.2.1.inter g.2.1,
    fun i s hx ↦ (h.2.2 i s hx.1).and (g.2.2 i s hx.2)⟩
  isOpen_sUnion _ h := by
    refine ⟨?_,?_,?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).2.1
    rintro i s ⟨U,hU,hx⟩
    exact ((h U hU).2.2 i s hx).mono fun _ hn ↦ mem_sUnion_of_mem hn hU

private theorem closed_test {A : Set X} : IsClosed A ↔
    IsClosed (lnPt ⁻¹' A) ∧ IsClosed (tpPt ⁻¹' A) ∧
    ∀ i s, tpPt (D.label i) ∉ A → ∀ᶠ n in atTop, lnPt (mark i s n) ∉ A := by
  simp only [← isOpen_compl_iff]
  rfl

private theorem line_inj : Injective lnPt := fun _ _ h ↦ line.inj h

private theorem tip_inj : Injective tpPt := fun _ _ h ↦ tip.inj h

/-- The ordinary line is open in the resulting space. -/
theorem embed : IsOpenEmbedding lnPt := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) (line_inj D) ?_
  intro S hS
  refine ⟨by rwa [(line_inj D).preimage_image], ?_, ?_⟩
  · simp [preimage]
  simp

/-- The attached space is closed. -/
theorem attach : IsClosedEmbedding tpPt := by
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ h ↦ h.2.1) (tip_inj D) ?_
  intro S hS
  refine (closed_test D).mpr ⟨?_,by rwa [(tip_inj D).preimage_image],?_⟩
  · simp [preimage]
  simp

private theorem line_closed {S : Set ℝ} (hs : IsClosed S)
    (hm : ∀ i s, ∀ᶠ n in atTop, mark i s n ∉ S) : IsClosed (lnPt '' S) := by
  refine (closed_test D).mpr ⟨by rwa [(line_inj D).preimage_image], ?_, ?_⟩
  · simp [preimage]
  exact fun i s _ ↦ (hm i s).mono fun _ hn he ↦ hn ((line_inj D).mem_set_image.mp he)

/-- Every bounded closed interval in the line remains closed. -/
theorem line_interval (a b : ℝ) : IsClosed (lnPt '' Icc a b) := by
  apply (line_closed D) isClosed_Icc
  intro i s
  filter_upwards [mark_far i s (max (-a) b)] with n hn
  intro hx
  exact hn.not_ge (abs_le.mpr ⟨by linarith [hx.1, le_max_left (-a) b],
    hx.2.trans (le_max_right _ _)⟩)

private theorem mark_grid (i s n) : mark i s n ∈ range ((↑) : ℤ → ℝ) := by
  cases s
  · exact ⟨-(Nat.pair i n : ℤ),by simp [mark]⟩
  · exact ⟨Nat.pair i n,by simp [mark]⟩

private theorem mark_closed (i : ℕ) (s : Bool) :
    IsClosed (insert (tpPt (D.label i)) (lnPt '' range (mark i s))) := by
  let h : WeakHausdorffSpace D.Y := D.weak
  let _ : T1Space D.Y := t1_of_weakHausdorff
  refine (closed_test D).mpr ⟨?_,?_,?_⟩
  · have hs : IsClosed (range (mark i s)) := by
      have h' := range_subset_iff.mpr (mark_grid i s)
      rw [← image_preimage_eq_of_subset h']
      exact Real.isClosedEmbedding_intCast.isClosedMap _ (isClosed_discrete _)
    simpa [preimage] using! hs
  · simp [preimage]
  intro j t hj
  refine Eventually.of_forall fun n hn ↦ ?_
  rcases hn with h|⟨x,⟨m,rfl⟩,he⟩
  · cases h
  have ha := congrArg abs (line.inj he)
  rw [abs_mark,abs_mark] at ha
  obtain ⟨rfl,_⟩ := Nat.pair_eq_pair.mp (Nat.cast_injective ha)
  exact hj (Or.inl rfl)

private theorem compact_line {K : Set X} (hk : IsCompact K) (hs : K ⊆ range lnPt) :
    IsCompact (lnPt ⁻¹' K) :=
  (embed D).isEmbedding.isInducing.isCompact_preimage' hk hs

private theorem line_trace {K : Set X} (hk : IsCompact K) : IsClosed (lnPt ⁻¹' K) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  have hi := hk.inter_right ((line_interval D) (x - 1) (x + 1))
  have hc := ((compact_line D) hi (inter_subset_right.trans (image_subset_range _ _))).isClosed
  have hm := hc.isOpen_compl.mem_nhds (x := x) (fun h ↦ hx h.1)
  exact mem_of_superset (inter_mem hm (Icc_mem_nhds (show x-1 < x by linarith)
    (show x < x+1 by linarith))) (fun _ h hy ↦ h.1 ⟨hy,mem_image_of_mem _ h.2⟩)

private theorem miss_marks {K : Set X} (hk : IsCompact K) (i : ℕ) (s : Bool)
    (hy : tpPt (D.label i) ∉ K) : ∀ᶠ n in atTop, lnPt (mark i s n) ∉ K := by
  have hi := hk.inter_right ((mark_closed D) i s)
  have hc := (compact_line D) hi (by
    rintro x ⟨h,hx⟩
    exact (image_subset_range _ _) (hx.resolve_left (fun he ↦ hy (he ▸ h))))
  obtain ⟨b,hb⟩ := (hc.image continuous_abs).bddAbove
  filter_upwards [mark_far i s b] with n hn
  exact fun h ↦ hn.not_ge (hb ⟨mark i s n,⟨h,Or.inr (mem_image_of_mem _ (mem_range_self n))⟩,rfl⟩)

/-- Traces of compact Hausdorff images are closed on the line and on the attached space.
The marker tests follow from compactness. -/
theorem weak_space : WeakHausdorffSpace X := by
  constructor
  intro K _ _ _ f hf
  let h : WeakHausdorffSpace D.Y := D.weak
  have hc := isCompact_range hf
  refine (closed_test D).mpr ⟨(line_trace D) hc,?_,(miss_marks D) hc⟩
  let A := f ⁻¹' range tpPt
  have ha : IsClosed A := (attach D).isClosed_range.preimage hf
  let := isCompact_iff_compactSpace.mp ha.isCompact
  choose g hg using fun x : A ↦ show ∃ y, tpPt y = f x from x.property
  have he : tpPt ⁻¹' range f = range g := by
    ext y
    constructor
    · rintro ⟨x,hx⟩
      exact ⟨⟨x,y,hx.symm⟩,tip.inj ((hg _).trans hx)⟩
    rintro ⟨x,rfl⟩
    exact ⟨x,(hg x).symm⟩
  rw [he]
  refine WeakHausdorffSpace.isClosed_range ((attach D).isInducing.continuous_iff.mpr ?_)
  rw [show tpPt ∘ g = f ∘ Subtype.val from funext hg]
  exact hf.comp continuous_subtypeVal

private theorem mark_limit (i s) :
    Tendsto (lnPt ∘ mark i s) atTop (𝓝 (tpPt (D.label i))) :=
  tendsto_nhds.mpr fun _ ho hx ↦ ho.2.2 i s hx

private theorem dense_line : DenseRange lnPt := by
  rintro (x | y)
  · exact subset_closure (mem_range_self x)
  rw [mem_closure_iff]
  intro U ho hy
  obtain ⟨i,hi⟩ := D.hits ho.2.1 y hy
  obtain ⟨n,hn⟩ := (ho.2.2 i true hi).exists
  exact ⟨_,hn,mem_range_self _⟩

private theorem barrier :
    IsClosed (lnPt '' {x : ℝ | x + 1 / 2 ∈ range ((↑) : ℤ → ℝ)}) := by
  apply (line_closed D) (Real.isClosed_range_intCast.preimage
    (continuous_id.add (continuous_const (y := (1 / 2 : ℝ)))))
  intro i s
  refine Eventually.of_forall fun n he ↦ ?_
  obtain ⟨k,hk⟩ := he
  obtain ⟨m,hm⟩ := mark_grid i s n
  change (k : ℝ) = mark i s n + 1/2 at hk
  have h : (2 : ℝ) * k = 2 * m + 1 := by linarith
  have h' : (2 : ℤ) * k = 2 * m + 1 := by exact_mod_cast h
  omega

private theorem path_test {f : ℝ → X} (hf : Continuous f) :
    IsOpen (f ⁻¹' range tpPt) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro p ⟨y,hy⟩
  obtain ⟨a,b,hp,hm,hi⟩ := exists_Icc_mem_subset_of_mem_nhds
    (((barrier D).isOpen_compl.preimage hf).mem_nhds (x := p) (by simp [← hy]))
  apply mem_of_superset hm
  intro t ht
  cases he : f t with
  | tip z => exact ⟨z,he.symm⟩
  | line x =>
    let k := ⌊x + 1 / 2⌋
    let u := (k : ℝ) - 1 / 2
    let v := (k : ℝ) + 1 / 2
    let A := lnPt '' Ioo u v
    let B := (lnPt '' Icc u v)ᶜ
    have sub : f '' Icc a b ⊆ A ∪ B := by
      rintro _ ⟨s,hs,rfl⟩
      by_cases h : f s ∈ lnPt '' Icc u v
      · left
        obtain ⟨z,hz,h'⟩ := h
        refine ⟨z,⟨lt_of_le_of_ne hz.1 ?_,lt_of_le_of_ne hz.2 ?_⟩,h'⟩
        · rintro rfl
          exact hi hs ⟨u,⟨k,by dsimp [u]; ring⟩,h'⟩
        intro h
        exact hi hs ⟨z,⟨k+1,by rw [h]; dsimp [v]; push_cast; ring⟩,h'⟩
      exact Or.inr h
    have hx : x ∈ Icc u v := by
      dsimp [u,v,k]
      constructor
      · linarith [Int.floor_le (x+1/2)]
      · linarith [Int.lt_floor_add_one (x+1/2)]
    have hn : (f '' Icc a b ∩ A).Nonempty :=
      ⟨f t,mem_image_of_mem _ ht,(sub (mem_image_of_mem _ ht)).resolve_right
        (fun h ↦ h ⟨x,hx,he.symm⟩)⟩
    have hn' : (f '' Icc a b ∩ B).Nonempty :=
      ⟨f p,mem_image_of_mem _ hp,by simp [B,← hy]⟩
    obtain ⟨_,_,hw,hc⟩ := (isPreconnected_Icc.image f hf.continuousOn) A B
      ((embed D).isOpenMap _ isOpen_Ioo) ((line_interval D) u v).isOpen_compl sub hn hn'
    exact (hc ((image_mono Ioo_subset_Icc_self) hw)).elim

private theorem line_or_point {f : ℝ → X} (hf : Continuous f) :
    (∃ g : ℝ → ℝ, Continuous g ∧ f = lnPt ∘ g) ∨ ∃ y, ∀ x, f x = tpPt y := by
  have hc : IsClopen (f ⁻¹' range tpPt) :=
    ⟨((attach D).isClosed_range.preimage hf), (path_test D) hf⟩
  rcases isClopen_iff.mp hc with he|he
  · left
    have h (x : ℝ) : ∃ t, lnPt t = f x := by
      cases hy : f x with
      | line t => exact ⟨t,rfl⟩
      | tip y =>
        have hx : x ∈ f ⁻¹' range tpPt := ⟨y,hy.symm⟩
        exact (Set.notMem_empty x (he ▸ hx)).elim
    choose g hg using h
    have hh : lnPt ∘ g = f := funext hg
    exact ⟨g,(embed D).isInducing.continuous_iff.mpr (hh.symm ▸ hf),hh.symm⟩
  right
  choose g hg using fun x ↦ show ∃ y, tpPt y = f x from
    (show x ∈ f ⁻¹' range tpPt by rw [he]; trivial)
  have hh : tpPt ∘ g = f := funext hg
  have h := (attach D).isInducing.continuous_iff.mpr (show Continuous (tpPt ∘ g) from hh.symm ▸ hf)
  exact ⟨g 0,fun x ↦ (hg x).symm.trans (congrArg tpPt (D.constant h x))⟩

private theorem fixed_labels {r : X → X} (hr : Continuous r)
    (h : ∀ i, r (tpPt (D.label i)) = tpPt (D.label i)) (y : D.Y) : r (tpPt y) = tpPt y := by
  cases he : r (tpPt y) with
  | line x =>
    obtain ⟨n,hn⟩ := D.hits
      ((embed D).isOpen_range.preimage (hr.comp (attach D).continuous)) y ⟨x,he.symm⟩
    obtain ⟨t,ht⟩ := hn
    change lnPt t = r (tpPt (D.label n)) at ht
    rw [h] at ht
    contradiction
  | tip z =>
    by_contra hne
    obtain ⟨C,hc,hz,hw⟩ := D.separates (show y ≠ z from fun h ↦ hne (congrArg tpPt h.symm))
    have ho := ((attach D).isClosedMap C hc).isOpen_compl.preimage (hr.comp (attach D).continuous)
    have hy : y ∈ (r ∘ tpPt) ⁻¹' (tpPt '' C)ᶜ := by
      rw [mem_preimage,comp_apply,he,mem_compl_iff,(tip_inj D).mem_set_image]
      exact hz
    obtain ⟨n,hn,hc⟩ := hw _ ho hy
    apply hn
    rw [comp_apply,h]
    exact mem_image_of_mem _ hc

private theorem reach {g : ℝ → ℝ} (hg : Continuous g)
    (hu : ¬ (BddBelow (range g) ∧ BddAbove (range g))) (i : ℕ) :
    ∃ s, ∀ᶠ n in atTop, mark i s n ∈ range g := by
  have hc := (isPreconnected_range hg).ordConnected
  by_cases hb : BddAbove (range g)
  · refine ⟨false,?_⟩
    filter_upwards [mark_far i false (-g 0)] with n hn
    obtain ⟨b,hb',hlt⟩ := not_bddBelow_iff.mp (fun h ↦ hu ⟨h,hb⟩) (mark i false n)
    apply hc.out hb' (mem_range_self 0)
    refine ⟨hlt.le,?_⟩
    rw [abs_mark] at hn
    change -(Nat.pair i n : ℝ) ≤ g 0
    linarith
  refine ⟨true,?_⟩
  filter_upwards [mark_far i true (g 0)] with n hn
  obtain ⟨b,hb',hlt⟩ := not_bddAbove_iff.mp hb (mark i true n)
  apply hc.out (mem_range_self 0) hb'
  rw [abs_mark] at hn
  exact ⟨hn.le,hlt.le⟩

/-- A retraction with bounded image on the dense line has closed range. If
unbounded, it fixes all labels and therefore the entire attached space. -/
theorem closed_retracts : ClosedRetracts X := by
  have h : WeakHausdorffSpace X := (weak_space D)
  have h₁ : T1Space X := t1_of_weakHausdorff
  have h₂ : CompactTests.KTwoHausdorff X := EvaluationGlue.k_two
  have hus : UniqueSequentialLimitsSpace X := CompactTests.k2h_us
  constructor
  intro A r hr ha he
  have fixed (p) : p ∈ A ↔ r p = p := ⟨fun hp ↦ he hp, fun hp ↦ hp ▸ ha p⟩
  have dense {C : Set X} (hc : IsClosed C) (h : ∀ x, r (lnPt x) ∈ C) : A ⊆ C := by
    intro x hx
    rw [← (fixed _).mp hx]
    have hs : range lnPt ⊆ r ⁻¹' C := range_subset_iff.mpr h
    exact closure_minimal hs (hc.preimage hr) ((dense_line D) x)
  rcases (line_or_point D) (hr.comp (embed D).continuous) with ⟨g,hg,hgr⟩|⟨y,hy⟩
  · have hgl (x) : r (lnPt x) = lnPt (g x) := congrFun hgr x
    have mem (x) : lnPt x ∈ A ↔ x ∈ range g := by
      rw [fixed,hgl,line.injEq]
      refine ⟨fun hx ↦ ⟨x,hx⟩,?_⟩
      rintro ⟨t,rfl⟩
      exact line.inj ((hgl _).symm.trans ((fixed _).mp (hgl t ▸ ha (lnPt t))))
    have hc : IsClosed (range g) := by
      rw [show range g = {x | g x = x} from by
        ext x
        rw [← mem,fixed,hgl,line.injEq]
        rfl]
      exact isClosed_eq hg continuous_id
    by_cases hb : BddBelow (range g) ∧ BddAbove (range g)
    · obtain ⟨⟨a,hlo⟩,b,hhi⟩ := hb
      have hs : IsClosed (lnPt '' range g) := by
        apply (line_closed D) hc
        intro i s
        filter_upwards [mark_far i s (max (-a) b)] with n hn
        intro h'
        exact hn.not_ge (abs_le.mpr ⟨by linarith [hlo h', le_max_left (-a) b],
          (hhi h').trans (le_max_right _ _)⟩)
      have eq : A = lnPt '' range g := by
        refine Subset.antisymm (dense hs fun x ↦ ?_) ?_
        · rw [hgl]
          exact mem_image_of_mem _ (mem_range_self _)
        rintro _ ⟨x,hx,rfl⟩
        exact (mem x).mpr hx
      rwa [eq]
    have hf (i) : r (tpPt (D.label i)) = tpPt (D.label i) := by
      obtain ⟨s,hs⟩ := reach hg hb i
      have ht := (hr.tendsto _).comp ((mark_limit D) i s)
      apply hus.eq_of_tendsto ht
      apply ((mark_limit D) i s).congr'
      exact hs.mono fun n hn ↦ ((fixed _).mp ((mem _).mpr hn)).symm
    have all (y : D.Y) : tpPt y ∈ A := (fixed _).mpr ((fixed_labels D) hr hf y)
    apply (closed_test D).mpr
    rw [show lnPt ⁻¹' A = range g from Set.ext mem, Set.eq_univ_of_forall
      (show ∀ y, y ∈ tpPt ⁻¹' A from all)]
    exact ⟨hc,isClosed_univ,fun i _ h' ↦ (h' (all (D.label i))).elim⟩
  have hs := dense (isClosed_singleton (x := tpPt y)) hy
  exact (finite_singleton _).subset hs |>.isClosed

/-- A pair of compact sets witnessing failure of coherence survives the attachment. -/
theorem not_coherent (hy : ¬ CoherentSpace D.Y) : ¬ CoherentSpace X := by
  intro h
  have hw : WeakHausdorffSpace X := (weak_space D)
  have h₁ : T1Space X := t1_of_weakHausdorff
  have sat : ∀ A : Set X, IsSaturated A := fun _ ↦
    isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
      have : a = b := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
          IsClosed.closure_eq, mem_singleton_iff] using hab
      exact this ▸ ha
  apply hy
  constructor
  intro K H hk _ hh _
  rw [(attach D).isEmbedding.isCompact_iff, image_inter (tip_inj D)]
  exact h.isCompact_inter _ _ (hk.image (attach D).continuous) (sat _)
    (hh.image (attach D).continuous) (sat _)

end Pattern

/-- The pattern on the evaluation double. -/
def doublePattern : Pattern where
  Y := Y
  weak := EvaluationGlue.weak
  label := label
  constant := constant_double
  hits := fun ho y hy ↦ (approx y ho hy ∅).imp fun _ h ↦ h.1
  separates := distinguish

/-- A marked line at the double of the evaluation power. -/
abbrev Space := Pattern.Carrier doublePattern

/-- The marked line at the double is weak Hausdorff. -/
theorem weak_space : WeakHausdorffSpace Space := doublePattern.weak_space

/-- All retracts are closed. -/
theorem closed_retracts : ClosedRetracts Space := doublePattern.closed_retracts

/-- The two compact copies have noncompact intersection. -/
theorem not_coherent : ¬ CoherentSpace Space := doublePattern.not_coherent EvaluationGlue.fails

end TopologyByExample.MarkedLine
