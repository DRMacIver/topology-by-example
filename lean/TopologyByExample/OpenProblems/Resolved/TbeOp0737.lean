/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.Spaces.Circle
import TopologyByExample.Cardinals.StandardDominatingOne
import TopologyByExample.Theorems.RegularDiagonalSubmetric
import Mathlib.Analysis.Convex.PartitionOfUnity
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Data.Finset.DenselyOrdered

/-!
# A pseudocompact Moore surface under CH

For the existence result see Tree and Watson, *Two Moore manifolds*.
Here the open core is a cylinder. Each added line approaches its two ends
along the graph of a continuous real function in a dense open strip.
We construct the functions by continuous selection at countable stages.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0737

open Set Filter Topology TopologicalSpace Cardinal

private abbrev Curve := C(ℝ, ℝ)
private abbrev Plane := ℝ × ℝ

private def Apart (f g : Curve) : Prop := Tendsto (fun t ↦ |f t - g t|) atTop atTop

private theorem Apart.symm {f g : Curve} (h : Apart f g) : Apart g f := by
  simpa only [Apart, abs_sub_comm (g _) (f _)] using h

private def Catches (f : Curve) (p : ℕ → Plane) : Prop :=
  ∃ M : ℝ, ∃ᶠ i in atTop, |(p i).1 - f (|(p i).2|)| ≤ M

private def Fits (A : Set Curve) (L : Curve → Prop) (n : ℕ) (t y : ℝ) : Prop :=
  ∀ f ∈ A, (L f → f t + n < y) ∧ (¬ L f → y < f t - n)

private theorem selection {A : Set Curve} (K : A.FiniteExhaustion) (L : Curve → Prop)
    (b x : ℕ → ℝ) (hb : StrictMono b) (hb' : ∀ n : ℕ, (n : ℝ) < b n)
    (hx : ∀ n, Fits (K n) L n (b n) (x n))
    (hr : ∀ n, ∀ t ≥ b n, ∀ f ∈ K n, ∀ g ∈ K n, L f → ¬ L g → f t + n < g t - n) :
    ∃ h : Curve, (∀ n, h (b n) = x n) ∧ ∀ g ∈ A, Apart h g := by
  let T (t : ℝ) : Set ℝ :=
    {y | ∀ n, b n ≤ t → (b n = t → y = x n) ∧ Fits (K n) L n t y}
  have hc : ∀ t, Convex ℝ (T t) := by
    intro t
    refine convex_iff_ordConnected.mpr ⟨fun a ha c hcc y hy n hn ↦ ?_⟩
    refine ⟨fun e ↦ le_antisymm (hy.2.trans_eq ((hcc n hn).1 e))
      (((ha n hn).1 e).symm.trans_le hy.1), fun f hf ↦ ?_⟩
    exact ⟨fun l ↦ (((ha n hn).2 f hf).1 l).trans_le hy.1,
      fun l ↦ hy.2.trans_lt (((hcc n hn).2 f hf).2 l)⟩
  have ne : ∀ t, (T t).Nonempty := by
    intro t
    let S := {n | b n ≤ t}
    by_cases hn : S.Nonempty
    · obtain ⟨N, hN⟩ := exists_nat_gt t
      have hs : S.Finite := (finite_lt_nat N).subset fun n hn ↦ by
        exact_mod_cast ((hb' n).trans_le hn).trans hN
      obtain ⟨m, hm, hmax⟩ := hs.exists_maximalFor id S hn
      have ht : b m ≤ t := hm
      obtain ⟨y, hy, hy'⟩ : ∃ y, (b m = t → y = x m) ∧ Fits (K m) L m t y := by
        by_cases e : b m = t
        · exact ⟨x m, fun _ ↦ rfl, e ▸ hx m⟩
        let D := {f ∈ K m | L f}
        let E := {f ∈ K m | ¬ L f}
        have hd : D.Finite := (K.finite m).sep L
        have he : E.Finite := (K.finite m).sep _
        obtain ⟨y, h₁, h₂⟩ := (hd.image (fun f ↦ f t + (m : ℝ))).exists_between'
          (he.image (fun f ↦ f t - (m : ℝ))) (by
            rintro _ ⟨f, ⟨hf, hl⟩, rfl⟩ _ ⟨g, ⟨hg, hu⟩, rfl⟩
            exact hr m t ht f hf g hg hl hu)
        exact ⟨y, fun h ↦ (e h).elim, fun f hf ↦
          ⟨fun l ↦ h₁ _ ⟨f, ⟨hf, l⟩, rfl⟩, fun u ↦ h₂ _ ⟨f, ⟨hf, u⟩, rfl⟩⟩⟩
      refine ⟨y, fun n h ↦ ?_⟩
      have hnm : n ≤ m := le_of_not_gt fun h' ↦ h'.not_ge (hmax h h'.le)
      refine ⟨fun e ↦ ?_, fun f hf ↦ ?_⟩
      · have eq := hb.injective (le_antisymm (hb.monotone hnm) (ht.trans_eq e.symm))
        exact by subst n; exact hy e
      have lt := hy' f (K.mono hnm hf)
      have : (n : ℝ) ≤ m := by exact_mod_cast hnm
      exact ⟨fun l ↦ (add_le_add_right this _).trans_lt (lt.1 l),
        fun u ↦ (lt.2 u).trans_le (sub_le_sub_left this _)⟩
    · exact ⟨0, fun n h ↦ (hn ⟨n, h⟩).elim⟩
  have localSol : ∀ t, ∃ y, ∀ᶠ s in 𝓝 t, y ∈ T s := by
    intro t
    obtain ⟨y, hy⟩ := ne t
    obtain ⟨N, hN⟩ := exists_nat_gt t
    have h : ∀ᶠ s in 𝓝 t, ∀ n ∈ Iio N, b n ≤ s →
        (b n = s → y = x n) ∧ Fits (K n) L n s y := by
      refine (eventually_all_finite (finite_Iio N)).mpr fun n _ ↦ ?_
      rcases lt_or_ge t (b n) with lt | le
      · exact (gt_mem_nhds lt : ∀ᶠ s in 𝓝 t, s < b n).mono fun _ hs hn ↦ (hs.not_ge hn).elim
      have eq : ∀ᶠ s in 𝓝 t, b n = s → y = x n := by
        rcases le.eq_or_lt with e | lt
        · exact Eventually.of_forall fun _ _ ↦ (hy n le).1 e
        exact (lt_mem_nhds lt : ∀ᶠ s in 𝓝 t, b n < s).mono fun _ hs e ↦ (hs.ne e).elim
      have fit : ∀ᶠ s in 𝓝 t, Fits (K n) L n s y := by
        refine (eventually_all_finite (K.finite n)).mpr fun f hf ↦ ?_
        by_cases l : L f
        · have h := (hy n le).2 f hf |>.1 l
          exact ((f.continuous.add continuous_const).continuousAt.eventually
            (gt_mem_nhds h)).mono fun _ hs ↦ ⟨fun _ ↦ hs, fun u ↦ (u l).elim⟩
        have h := (hy n le).2 f hf |>.2 l
        exact ((f.continuous.sub continuous_const).continuousAt.eventually
          (lt_mem_nhds h)).mono fun _ hs ↦ ⟨fun u ↦ (l u).elim, fun _ ↦ hs⟩
      exact (eq.and fit).mono fun _ hs _ ↦ hs
    refine ⟨y, ?_⟩
    filter_upwards [h, gt_mem_nhds hN] with s hs hlt n hn
    exact hs n (by exact_mod_cast ((hb' n).trans_le hn).trans hlt) hn
  obtain ⟨f, hf⟩ := exists_continuous_forall_mem_convex_of_local_const hc localSol
  refine ⟨f, fun n ↦ (hf _ n le_rfl).1 rfl, fun g hg ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (K.iUnion_eq.symm ▸ hg : g ∈ ⋃ n, K n)
  refine tendsto_atTop.2 fun M ↦ ?_
  obtain ⟨j, hj⟩ := exists_nat_gt M
  let n := max i j
  have hm : M < n := hj.trans_le (by exact_mod_cast le_max_right i j)
  filter_upwards [eventually_ge_atTop (b n)] with t ht
  have h := (hf t n ht).2 g (K.mono (le_max_left _ _) hi)
  by_cases l : L g
  · linarith [h.1 l, le_abs_self (f t - g t)]
  linarith [h.2 l, neg_le_abs (f t - g t)]

private def Escapes (p : ℕ → Plane) : Prop :=
  Tendsto (fun i ↦ |(p i).2|) atTop atTop

private theorem addCurve {A : Set Curve} (ha : A.Countable) (hp : A.Pairwise Apart)
    (p : ℕ → Plane) (he : Escapes p) (hn : ∀ f ∈ A, ¬ Catches f p) :
    ∃ f : Curve, Catches f p ∧ ∀ g ∈ A, Apart f g := by
  let K := ha.finiteExhaustion
  let r (i : ℕ) := |(p i).2|
  let x (i : ℕ) := (p i).1
  let u := hyperfilter ℕ
  have hu : u.toFilter ≤ atTop := Nat.hyperfilter_le_atTop
  have ht : Tendsto r u.toFilter atTop := Tendsto.mono_left he hu
  let L (f : Curve) := ∀ᶠ i in u, f (r i) ≤ x i
  have side (f) (hf : f ∈ A) (n : ℕ) :
      ∀ᶠ i in u, (L f → f (r i) + n < x i) ∧ (¬ L f → x i < f (r i) - n) := by
    have gap : ∀ᶠ i in u, (n : ℝ) < |x i - f (r i)| := by
      have h : ¬ ∃ᶠ i in atTop, |x i - f (r i)| ≤ n := fun h ↦ hn f hf ⟨n, h⟩
      exact ((not_frequently.mp h).filter_mono hu).mono fun _ h ↦ lt_of_not_ge h
    by_cases l : L f
    · filter_upwards [gap, show ∀ᶠ i in u, f (r i) ≤ x i from l] with i hg hi
      rw [abs_of_nonneg (sub_nonneg.mpr hi)] at hg
      exact ⟨fun _ ↦ by linarith, fun h ↦ (h l).elim⟩
    have hl : ∀ᶠ i in u, ¬ f (r i) ≤ x i := Ultrafilter.eventually_not.mpr l
    filter_upwards [gap, hl] with i hg hi
    rw [abs_of_neg (sub_neg.mpr (lt_of_not_ge hi))] at hg
    exact ⟨fun h ↦ (l h).elim, fun _ ↦ by linarith⟩
  have sub (n) : K n ⊆ A := fun f hf ↦ K.iUnion_eq ▸ (mem_iUnion.mpr ⟨n, hf⟩ : f ∈ ⋃ i, K i)
  let Room (n : ℕ) (t : ℝ) :=
    ∀ f ∈ K n, ∀ g ∈ K n, L f → ¬ L g → f t + n < g t - n
  have room (n) : ∀ᶠ t in atTop, Room n t := by
    refine (eventually_all_finite (K.finite n)).mpr fun f hf ↦
      (eventually_all_finite (K.finite n)).mpr fun g hg ↦ ?_
    by_cases hl : L f ∧ ¬ L g
    · have dist := hp (sub n hf) (sub n hg) (show f ≠ g from fun e ↦ hl.2 (e ▸ hl.1))
      obtain ⟨T, hT⟩ := eventually_atTop.1 (dist.eventually (eventually_gt_atTop (2 * (n : ℝ))))
      obtain ⟨i, hi, h₁, h₂⟩ := ((ht.eventually (eventually_ge_atTop T)).and
        ((side f (sub n hf) n).and (side g (sub n hg) n))).exists
      filter_upwards [eventually_ge_atTop T] with t h _ _
      by_contra! bad
      obtain ⟨s, hs, eq⟩ := isPreconnected_Ici.intermediate_value₂
        (show r i ∈ Ici T from hi) h
        (f.continuous.add (continuous_const (y := (n : ℝ)))).continuousOn
        (g.continuous.sub (continuous_const (y := (n : ℝ)))).continuousOn
        ((h₁.1 hl.1).trans (h₂.2 hl.2)).le bad
      have hgap : 2 * (n : ℝ) < |f s - g s| := hT s hs
      change f s + n = g s - n at eq
      rcases lt_abs.mp hgap with h' | h' <;> linarith
    exact Eventually.of_forall fun _ l u ↦ (hl ⟨l, u⟩).elim
  have step (n : ℕ) (B : ℝ) : ∃ i, n ≤ i ∧ (n : ℝ) < r i ∧ B < r i ∧
      Fits (K n) L n (r i) (x i) ∧ ∀ t ≥ r i, Room n t := by
    obtain ⟨T, hT⟩ := eventually_atTop.1 (room n)
    have fit : ∀ᶠ i in u, Fits (K n) L n (r i) (x i) :=
      (eventually_all_finite (K.finite n)).mpr fun f hf ↦ side f (sub n hf) n
    apply Eventually.exists (f := u.toFilter)
    filter_upwards [(eventually_ge_atTop n).filter_mono hu,
      ht.eventually (eventually_gt_atTop (n : ℝ)), ht.eventually (eventually_gt_atTop B),
      ht.eventually (eventually_ge_atTop T), fit] with i hi h₁ h₂ h₃ h₄
    exact ⟨hi, h₁, h₂, h₄, fun t h ↦ hT t (h₃.trans h)⟩
  choose next hnext using step
  let i : ℕ → ℕ := Nat.rec (next 0 0) fun n k ↦ next (n + 1) (r k)
  have prop (n : ℕ) : n ≤ i n ∧ (n : ℝ) < r (i n) ∧
      Fits (K n) L n (r (i n)) (x (i n)) ∧ ∀ t ≥ r (i n), Room n t := by
    have hi (B) := (hnext n B).imp_right fun h ↦ And.intro h.1 h.2.2
    cases n with
    | zero => exact hi 0
    | succ n => exact hi (r (i n))
  obtain ⟨f, h, hf⟩ := selection K L (r ∘ i) (x ∘ i)
    (strictMono_nat_of_lt_succ fun n ↦ (hnext (n + 1) (r (i n))).2.2.1)
    (fun n ↦ (prop n).2.1) (fun n ↦ (prop n).2.2.1) (fun n ↦ (prop n).2.2.2)
  refine ⟨f, ⟨0, frequently_atTop.mpr fun n ↦ ⟨i n, (prop n).1, ?_⟩⟩, hf⟩
  change |x (i n) - f ((r ∘ i) n)| ≤ 0
  rw [h n, Function.comp_apply, sub_self, abs_zero]


private def Complete (A : Set Curve) : Prop :=
  ∀ p, Escapes p → ∃ f ∈ A, Catches f p

private theorem family (hCH : continuum.{0} = aleph 1) :
    ∃ A : Set Curve, A.Nonempty ∧ A.Pairwise Apart ∧ Complete A := by
  have card : #OmegaOne = #(ℕ → Plane) := by
    simp only [Cardinals.Standard.mk_omegaOne, Plane, mk_arrow, mk_prod, lift_id,
      mk_real, mk_nat, continuum_mul_self, continuum_power_aleph0]
    exact hCH.symm
  obtain ⟨p⟩ := Cardinal.eq.mp card
  let Good (a : OmegaOne) (A : Set Curve) (f : Curve) :=
    (∀ g ∈ A, g ≠ f → Apart g f) ∧ (Escapes (p a) → Catches f (p a))
  have step (a : OmegaOne) (A : Set Curve) :
      ∃ f, A.Countable → A.Pairwise Apart → Good a A f := by
    by_cases h : A.Countable ∧ A.Pairwise Apart
    · by_cases he : Escapes (p a) ∧ ∀ g ∈ A, ¬ Catches g (p a)
      · obtain ⟨f, hf, hg⟩ := addCurve h.1 h.2 (p a) he.1 he.2
        exact ⟨f, fun _ _ ↦ ⟨fun g gm _ ↦ (hg g gm).symm, fun _ ↦ hf⟩⟩
      by_cases ht : Escapes (p a)
      · have hit : ∃ g ∈ A, Catches g (p a) := by
          by_contra! bad
          exact he ⟨ht, bad⟩
        obtain ⟨g, hg, hg'⟩ := hit
        exact ⟨g, fun _ _ ↦ ⟨fun _ hf ↦ h.2 hf hg, fun _ ↦ hg'⟩⟩
      by_cases hn : A.Nonempty
      · obtain ⟨g, hg⟩ := hn
        exact ⟨g, fun _ _ ↦ ⟨fun _ hf ↦ h.2 hf hg, fun e ↦ (ht e).elim⟩⟩
      exact ⟨0, fun _ _ ↦ ⟨fun g hg ↦ (hn ⟨g, hg⟩).elim, fun e ↦ (ht e).elim⟩⟩
    exact ⟨0, fun c d ↦ (h ⟨c, d⟩).elim⟩
  choose pick h using step
  let F (a : OmegaOne) (q : ∀ i, i < a → Curve) := pick a (range fun i : Iio a ↦ q i i.property)
  let f := (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).fix
    (C := fun _ ↦ Curve) F
  let prev (a : OmegaOne) := range fun i : Iio a ↦ f i
  have pair (B : Set OmegaOne) (hB : ∀ a ∈ B, Good a (prev a) (f a)) :
      (f '' B).Pairwise Apart := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ ne
    rcases lt_or_gt_of_ne (show a ≠ b from fun e ↦ ne (congrArg f e)) with lt | lt
    · exact (hB b hb).1 _ ⟨⟨a, lt⟩, rfl⟩ ne
    exact ((hB a ha).1 _ ⟨⟨b, lt⟩, rfl⟩ ne.symm).symm
  have ok (a : OmegaOne) : Good a (prev a) (f a) := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      have eq : f a = pick a (prev a) := WellFounded.fix_eq wellFounded_lt F a
      have hprev : prev a = f '' Iio a := by ext; simp [prev]
      rw [eq]
      exact h a _ (hprev ▸ (OmegaOne.countable_Iio a).image f)
        (hprev ▸ pair (Iio a) (fun i hi ↦ ih i hi))
  refine ⟨range f, range_nonempty f, by simpa using pair univ (fun a _ ↦ ok a), ?_⟩
  intro q hq
  obtain ⟨a, rfl⟩ := p.surjective q
  exact ⟨f a, mem_range_self a, (ok a).2 hq⟩


private abbrev Cylinder := Circle × ℝ

private def e := Classical.choice Circle.nonempty_onePoint_real_homeomorph

private def strip : Plane → Cylinder := Prod.map (fun x : ℝ ↦ e x) id

private theorem strip_open : IsOpenEmbedding strip :=
  (e.isOpenEmbedding.comp OnePoint.isOpenEmbedding_coe).prodMap IsOpenEmbedding.id

private theorem strip_dense : DenseRange strip :=
  (e.surjective.denseRange.comp OnePoint.denseRange_coe e.continuous).prodMap
    Function.surjective_id.denseRange

private inductive Surface (A : Set Curve) where
  | core (p : Cylinder)
  | edge (f : A) (x : ℝ)

open Surface

variable {A : Set Curve}

private def slide (f : Curve) (p : Plane) : Plane :=
  (p.1 + f |p.2⁻¹|, p.2⁻¹)

private def back (f : Curve) (p : Plane) : Plane :=
  (p.1 - f |p.2|, p.2⁻¹)

private theorem back_slide (f : Curve) (p : Plane) : back f (slide f p) = p := by
  simp [back, slide]

private theorem slide_back (f : Curve) (p : Plane) : slide f (back f p) = p := by
  simp [back, slide]

private def chart (f : A) (p : Plane) : Surface A :=
  if p.2 = 0 then edge f p.1 else core (strip (slide f.val p))

private theorem chart_inj (f : A) : Function.Injective (chart f) := by
  rintro ⟨a,b⟩ ⟨c,d⟩
  by_cases hb : b = 0 <;> by_cases hd : d = 0 <;> try solve | simp [chart, hb, hd]
  simp only [chart, hb, hd, ↓reduceIte, core.injEq, Prod.mk.injEq]
  intro h
  simpa only [back_slide, Prod.mk.injEq] using congrArg (back f.val) (strip_open.injective h)

private instance surfaceTopology : TopologicalSpace (Surface A) where
  IsOpen U := IsOpen (core ⁻¹' U) ∧ ∀ f, IsOpen (chart f ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, fun f ↦ (h.2 f).inter (k.2 f)⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).1
    intro f
    rw [preimage_sUnion]
    exact isOpen_biUnion fun s hs ↦ (h s hs).2 f

private theorem to_core (f : A) {U : Set Cylinder} (hU : IsOpen U) :
    IsOpen (chart f ⁻¹' (core '' U)) := by
  have eq : chart f ⁻¹' (core '' U) =
      {p : Plane | p.2 ≠ 0 ∧ strip (slide f.val p) ∈ U} := by
    ext p
    by_cases hp : p.2 = 0 <;> simp [chart, hp]
  rw [eq]
  refine isOpen_iff_mem_nhds.2 fun p hp ↦ ?_
  have hi := continuous_snd.continuousAt.inv₀ hp.1
  have hc : ContinuousAt (slide f.val) p :=
    (continuous_fst.continuousAt.add (f.val.continuous.continuousAt.comp hi.abs)).prodMk_nhds hi
  exact inter_mem (continuous_snd.continuousAt.eventually_ne hp.1)
    ((strip_open.continuous.continuousAt.comp hc) (hU.mem_nhds hp.2))

private theorem core_open : IsOpenEmbedding (core : Cylinder → Surface A) := by
  have inj : Function.Injective (core : Cylinder → Surface A) := fun _ _ ↦ core.inj
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ h.1) inj fun U h ↦ ⟨?_, fun f ↦ to_core f h⟩
  rwa [preimage_image_eq _ inj]

private theorem from_core (f : A) {U : Set Plane} (hU : IsOpen U) :
    IsOpen (core ⁻¹' (chart f '' U)) := by
  have eq : core ⁻¹' (chart f '' U) = strip '' {p : Plane | p.2 ≠ 0 ∧ back f.val p ∈ U} := by
    ext z
    constructor
    · rintro ⟨p, hp, e⟩
      by_cases h : p.2 = 0
      · simp [chart, h] at e
      rw [chart, ite_eq_right h] at e
      exact ⟨slide f.val p, ⟨inv_ne_zero h, by rwa [back_slide]⟩, core.inj e⟩
    rintro ⟨p, ⟨h, hp⟩, rfl⟩
    refine ⟨back f.val p, hp, ?_⟩
    rw [chart, ite_eq_right (show (back f.val p).2 ≠ 0 from inv_ne_zero h), slide_back]
  rw [eq]
  refine strip_open.isOpenMap _ (isOpen_iff_mem_nhds.2 fun p hp ↦ ?_)
  have hc : ContinuousAt (back f.val) p :=
    (continuous_fst.sub (f.val.continuous.comp continuous_snd.abs)).continuousAt.prodMk_nhds
      (continuous_snd.continuousAt.inv₀ hp.1)
  exact inter_mem (continuous_snd.continuousAt.eventually_ne hp.1) (hc (hU.mem_nhds hp.2))

private theorem chart_open (f : A) : IsOpenEmbedding (chart f) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ h.2 f) (chart_inj f) fun U h ↦
      ⟨from_core f h, fun g ↦ ?_⟩
  by_cases fg : f = g
  · subst g
    rwa [preimage_image_eq _ (chart_inj f)]
  have eq : chart g ⁻¹' (chart f '' U) =
      chart g ⁻¹' (core '' (core ⁻¹' (chart f '' U))) := by
    refine Subset.antisymm ?_ (preimage_mono (image_preimage_subset _ _))
    rintro p ⟨q, hq, e⟩
    by_cases hp : p.2 = 0
    · by_cases ht : q.2 = 0 <;> simp [chart, hp, ht, fg] at e
    exact ⟨strip (slide g.val p), ⟨q, hq, e.trans (ite_eq_right hp)⟩, (ite_eq_right hp).symm⟩
  rw [eq]
  exact to_core g (from_core f h)


private theorem same_chart {X : Type} [TopologicalSpace X] [T2Space X] {j : X → Surface A}
    (h : IsOpenEmbedding j) {x y : X} (ne : j x ≠ j y) :
    Disjoint (𝓝 (j x)) (𝓝 (j y)) := by
  rw [← h.map_nhds_eq, ← h.map_nhds_eq, Filter.disjoint_map h.injective]
  exact disjoint_nhds_nhds.2 fun e ↦ ne (congrArg _ e)

private def box (x T : ℝ) : Set Plane :=
  {p | |p.1| < |x| + 1 ∧ |p.2| < (|T| + 1)⁻¹}

private theorem box_nhds (f : A) (x T : ℝ) : chart f '' box x T ∈ 𝓝 (edge f x) := by
  have ho : IsOpen (box x T) :=
    (isOpen_lt continuous_fst.abs continuous_const).inter
      (isOpen_lt continuous_snd.abs continuous_const)
  have h : box x T ∈ 𝓝 (x, (0 : ℝ)) :=
    ho.mem_nhds ⟨lt_add_one _, by simp only [abs_zero, inv_pos]; positivity⟩
  simpa [chart] using (chart_open f).isOpenMap.image_mem_nhds h

private theorem high {x T : ℝ} {p : Plane} (h : p ∈ box x T) (hp : p.2 ≠ 0) :
    T < |p.2⁻¹| := by
  rw [abs_inv]
  exact ((le_abs_self T).trans_lt (lt_add_one _)).trans
    ((lt_inv_comm₀ (by positivity) (abs_pos.mpr hp)).2 h.2)

private theorem core_edge (p : Cylinder) (f : A) (x : ℝ) :
    Disjoint (𝓝 (core p)) (𝓝 (edge f x)) := by
  let T := |p.2| + 1
  have h : {q : Cylinder | |q.2| < T} ∈ 𝓝 p :=
    continuous_snd.abs.continuousAt (gt_mem_nhds (lt_add_one _))
  refine Filter.disjoint_iff.mpr ⟨_, core_open.isOpenMap.image_mem_nhds h, _,
    box_nhds f x T, Set.disjoint_left.mpr ?_⟩
  rintro _ ⟨q, hq, rfl⟩ ⟨r, hr, eq⟩
  by_cases hz : r.2 = 0
  · simp [chart, hz] at eq
  rw [chart, ite_eq_right hz] at eq
  have e : |r.2⁻¹| = |q.2| := congrArg (fun v : Cylinder ↦ |v.2|) (core.inj eq)
  exact (high hr hz).not_ge (e.trans_le (show |q.2| < T from hq).le)

private theorem edge_edge (h : A.Pairwise Apart) {f g : A} (ne : f ≠ g) (x y : ℝ) :
    Disjoint (𝓝 (edge f x)) (𝓝 (edge g y)) := by
  have hd := h f.property g.property (fun e ↦ ne (Subtype.ext e))
  obtain ⟨T, ht⟩ := eventually_atTop.mp (hd.eventually (eventually_gt_atTop (|x| + |y| + 2)))
  refine Filter.disjoint_iff.mpr ⟨_, box_nhds f x T, _, box_nhds g y T, Set.disjoint_left.mpr ?_⟩
  rintro _ ⟨p, hp, rfl⟩ ⟨q, hq, eq⟩
  by_cases hz : p.2 = 0
  · by_cases hw : q.2 = 0 <;> simp [chart, hz, hw, ne.symm] at eq
  by_cases hw : q.2 = 0
  · simp [chart, hz, hw] at eq
  rw [chart, chart, ite_eq_right hw, ite_eq_right hz] at eq
  have e := strip_open.injective (core.inj eq)
  have e₁ : q.1 + g.val |q.2⁻¹| = p.1 + f.val |p.2⁻¹| := congrArg Prod.fst e
  rw [show q.2⁻¹ = p.2⁻¹ from congrArg Prod.snd e] at e₁
  have gap : |x| + |y| + 2 < |f.val |p.2⁻¹| - g.val (|p.2⁻¹|)| := ht _ (high hp hz).le
  have h₁ := abs_lt.mp hp.1
  have h₂ := abs_lt.mp hq.1
  rcases lt_abs.mp gap with h' | h' <;> linarith

private theorem hausdorff (h : A.Pairwise Apart) : T2Space (Surface A) := by
  apply t2Space_iff_disjoint_nhds.mpr
  rintro (p | ⟨f,x⟩) (q | ⟨g,y⟩) ne
  · exact same_chart core_open ne
  · exact core_edge p g y
  · exact (core_edge q f x).symm
  by_cases he : f = g
  · subst g
    have eq (z : ℝ) : edge f z = chart f (z, 0) := by simp [chart]
    rw [eq x, eq y] at ne ⊢
    exact same_chart (chart_open f) ne
  exact edge_edge h he x y


private theorem dense_core : DenseRange (core : Cylinder → Surface A) := by
  rintro (p | ⟨f,x⟩)
  · exact subset_closure (mem_range_self p)
  let j := fun t : ℝ ↦ chart f (x,t)
  have hc : Continuous j := (chart_open f).continuous.comp (continuous_const.prodMk continuous_id)
  have sub : j '' {0}ᶜ ⊆ range core := by
    rintro _ ⟨t, ht, rfl⟩
    exact ⟨_, (show j t = core (strip (slide f.val (x,t))) from ite_eq_right ht).symm⟩
  have h := closure_mono sub (mem_closure_image hc.continuousAt (dense_compl_singleton 0 0))
  simpa [j, chart] using h

private theorem conn : ConnectedSpace (Surface A) where
  toPreconnectedSpace := dense_core.preconnectedSpace core_open.continuous
  toNonempty := ⟨core (1,0)⟩

private theorem not_cc (hA : A.Nonempty) : ¬ CountablyCompactSpace (Surface A) := by
  intro h
  let f : A := hA.to_subtype.some
  have closed : IsClosed (range (edge f)) := by
    refine isOpen_compl_iff.mp ⟨?_, fun g ↦ ?_⟩
    · have eq : core ⁻¹' (range (edge f))ᶜ = Set.univ := by ext; simp
      rw [eq]
      exact isOpen_univ
    by_cases fg : f = g
    · subst g
      have eq : chart f ⁻¹' (range (edge f))ᶜ = {p | p.2 ≠ 0} := by
        ext p
        by_cases hp : p.2 = 0 <;> simp [chart, hp]
      rw [eq]
      exact isOpen_ne_fun continuous_snd continuous_const
    have eq : chart g ⁻¹' (range (edge f))ᶜ = Set.univ := by
      ext p
      by_cases hp : p.2 = 0 <;> simp [chart, hp, fg]
    rw [eq]
    exact isOpen_univ
  have emb : IsEmbedding (edge f) := by
    have eq : edge f = chart f ∘ (fun x ↦ (x, (0 : ℝ))) := by ext; simp [chart]
    rw [eq]
    exact (chart_open f).isEmbedding.comp (isEmbedding_prodMkLeft _)
  have hc : IsCountablyCompact (univ : Set ℝ) :=
    emb.isCountablyCompact_iff.mpr (by rw [image_univ]; exact closed.isCountablyCompact)
  exact noncompact_univ ℝ hc.isCompact

private theorem planes (z : Surface A) :
    ∃ j : Plane → Surface A, IsOpenEmbedding j ∧ z ∈ range j := by
  rcases z with p | ⟨f,x⟩
  · let rot := Homeomorph.mulLeft (p.1 / e (0 : ℝ))
    let j := rot.prodCongr (Homeomorph.refl ℝ)
    refine ⟨core ∘ j ∘ strip, core_open.comp (j.isOpenEmbedding.comp strip_open), (0,p.2), ?_⟩
    simp [j, rot, strip]
  exact ⟨chart f, chart_open f, (x,0), by simp [chart]⟩

private theorem manifold (z : Surface A) :
    ∃ U : Set (Surface A), IsOpen U ∧ z ∈ U ∧ Nonempty (U ≃ₜ (Fin 2 → ℝ)) := by
  obtain ⟨j, hj, hz⟩ := planes z
  exact ⟨range j, hj.isOpen_range, hz,
    ⟨hj.isEmbedding.toHomeomorph.symm.trans Homeomorph.finTwoArrow.symm⟩⟩

private theorem compact_local : LocallyCompactSpace (Surface A) := by
  constructor
  intro z
  obtain ⟨j, hj, p, rfl⟩ := planes z
  intro U hU
  obtain ⟨V, hv, sub, hc⟩ :=
    LocallyCompactSpace.local_compact_nhds p _ (hj.continuous.continuousAt.preimage_mem_nhds hU)
  exact ⟨_, hj.isOpenMap.image_mem_nhds hv, image_subset_iff.mpr sub, hc.image hj.continuous⟩

private theorem connected_local : LocallyConnectedSpace (Surface A) := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro z
  obtain ⟨j, hj, p, rfl⟩ := planes z
  intro U hU
  obtain ⟨V, sub, hv, hp, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    inferInstance p _ (hj.continuous.continuousAt.preimage_mem_nhds hU)
  exact ⟨_, image_subset_iff.mpr sub, hj.isOpenMap _ hv, mem_image_of_mem j hp,
    hc.image _ hj.continuous.continuousOn⟩


private theorem bounded (hA : Complete A) (g : C(Surface A, ℝ)) : BddAbove (range g) := by
  by_contra hn
  let j : Plane → Surface A := core ∘ strip
  have hd : DenseRange j := dense_core.comp strip_dense core_open.continuous
  have big (M : ℝ) : ∃ p, M < g (j p) := by
    have ex : ∃ z, M < g z := by
      by_contra! bad
      exact hn ⟨M, by rintro _ ⟨z, rfl⟩; exact bad z⟩
    exact hd.exists_mem_open (isOpen_lt continuous_const g.continuous) ex
  have ex (i : ℕ) : ∃ p : Plane, (i : ℝ) < g (j p) ∧ (i : ℝ) < |p.2| := by
    have hc := (isCompact_univ (X := Circle)).prod (isCompact_Icc (a := -(i : ℝ)) (b := (i : ℝ)))
    obtain ⟨B, hb⟩ := hc.bddAbove_image (g.continuous.comp core_open.continuous).continuousOn
    obtain ⟨p, hp⟩ := big (max B i)
    refine ⟨p, (le_max_right _ _).trans_lt hp, lt_of_not_ge fun h ↦ ?_⟩
    exact ((le_max_left _ _).trans_lt hp).not_ge
      (hb ⟨strip p, ⟨mem_univ _, abs_le.mp h⟩, rfl⟩)
  choose p hp using ex
  have he : Escapes p :=
    tendsto_atTop_mono (fun i ↦ (hp i).2.le) tendsto_natCast_atTop_atTop
  obtain ⟨f, hf, M, hm⟩ := hA p he
  let F : A := ⟨f, hf⟩
  have hc := (isCompact_Icc (a := -M) (b := M)).prod (isCompact_Icc (a := (-1 : ℝ)) (b := 1))
  obtain ⟨B, hb⟩ := hc.bddAbove_image (g.continuous.comp (chart_open F).continuous).continuousOn
  obtain ⟨i, hi, hi₁, hi₂⟩ := (hm.and_eventually
    ((tendsto_natCast_atTop_atTop.eventually (eventually_gt_atTop B)).and
      (show ∀ᶠ i in atTop, 1 ≤ |(p i).2| from he.eventually (eventually_ge_atTop 1)))).exists
  have ne : (p i).2 ≠ 0 := abs_pos.mp (zero_lt_one.trans_le hi₂)
  have eq : chart F (back f (p i)) = j (p i) := by
    rw [chart, ite_eq_right (show (back f (p i)).2 ≠ 0 from inv_ne_zero ne)]
    change core (strip (slide f (back f (p i)))) = _
    rw [slide_back]
    rfl
  have hinv : |(p i).2⁻¹| ≤ 1 := by rw [abs_inv]; exact inv_le_one_of_one_le₀ hi₂
  exact (hi₁.trans (hp i).1).not_ge
    (hb ⟨back f (p i), ⟨abs_le.mp hi, abs_le.mp hinv⟩, congrArg g eq⟩)

private theorem pseudo (hA : Complete A) : PseudocompactSpace (Surface A) := by
  refine ⟨fun g ↦ ⟨bounded hA g, ?_⟩⟩
  obtain ⟨B, hb⟩ := bounded hA (-g)
  refine ⟨-B, ?_⟩
  rintro _ ⟨z, rfl⟩
  exact neg_le.mp (hb (mem_range_self z))


open Metric

private def radius (n : ℕ) := 1 / ((n : ℝ) + 1)

private def cover (n : ℕ) : Set (Set (Surface A)) :=
  {V | (∃ p, V = core '' ball p (radius n)) ∨
    ∃ f : A, ∃ x : ℝ, V = chart f '' ball (x, 0) (radius n)}

private theorem ball_sub {X : Type} [MetricSpace X] {j : X → Surface A}
    (hj : IsOpenEmbedding j) {U : Set (Surface A)} (hu : IsOpen U) {p : X} (hp : j p ∈ U) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ n, radius n < ε → ∀ q,
      j p ∈ j '' ball q (radius n) → j '' ball q (radius n) ⊆ U := by
  obtain ⟨δ, hd, sub⟩ := Metric.isOpen_iff.mp (hu.preimage hj.continuous) p hp
  refine ⟨δ / 2, half_pos hd, ?_⟩
  rintro n hn q ⟨a, ha, eq⟩ _ ⟨b, hb, rfl⟩
  have := hj.injective eq
  subst a
  refine sub (show b ∈ ball p δ from ?_)
  rw [mem_ball] at ha hb ⊢
  linarith [dist_triangle b q p, dist_comm p q]

private theorem star_sub (z : Surface A) (U : Set (Surface A)) (hu : IsOpen U) (hz : z ∈ U) :
    ∃ n, starPoint z (cover n) ⊆ U := by
  rcases z with p | ⟨f,x⟩
  · obtain ⟨ε, he, sub⟩ := ball_sub core_open hu hz
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min he (show 0 < (|p.2| + 1)⁻¹ by positivity))
    refine ⟨n, sUnion_subset fun V hv ↦ ?_⟩
    obtain ⟨(⟨q, rfl⟩ | ⟨g, y, rfl⟩), h⟩ := hv
    · exact sub n (lt_min_iff.mp hn).1 q h
    obtain ⟨q, hq, eq⟩ := h
    by_cases hq' : q.2 = 0
    · simp [chart, hq'] at eq
    rw [chart, ite_eq_right hq'] at eq
    have e : q.2⁻¹ = p.2 := congrArg Prod.snd (core.inj eq)
    rw [mem_ball, Prod.dist_eq] at hq
    have ht : |q.2| < (|p.2| + 1)⁻¹ := by
      simpa only [Real.dist_eq, sub_zero] using
        ((max_lt_iff.mp hq).2.trans (lt_min_iff.mp hn).2)
    have hbig := (lt_inv_comm₀ (show 0 < |p.2| + 1 by positivity) (abs_pos.mpr hq')).mpr ht
    rw [← abs_inv, e] at hbig
    exact (not_lt_of_ge (lt_add_one _).le hbig).elim
  have hx : chart f (x, 0) = edge f x := by simp [chart]
  obtain ⟨ε, he, sub⟩ := ball_sub (chart_open f) hu (show chart f (x, 0) ∈ U by rwa [hx])
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
  refine ⟨n, sUnion_subset fun V hv ↦ ?_⟩
  obtain ⟨(⟨q, rfl⟩ | ⟨g, y, rfl⟩), h⟩ := hv
  · obtain ⟨_, _, eq⟩ := h
    cases eq
  have eq : g = f := by
    obtain ⟨q, _, e⟩ := h
    by_cases hq : q.2 = 0
    · rw [chart, ite_eq_left hq] at e
      exact (edge.inj e).1
    simp [chart, hq] at e
  subst g
  exact sub n hn (y,0) (by rwa [hx])

private theorem moore [T2Space (Surface A)] [LocallyCompactSpace (Surface A)] :
    IsMooreSpace (Surface A) := by
  refine ⟨inferInstance, inferInstance, cover, fun n ↦ ⟨?_, ?_⟩, star_sub⟩
  · rintro _ (⟨p, rfl⟩ | ⟨f, x, rfl⟩)
    · exact core_open.isOpenMap _ isOpen_ball
    exact (chart_open f).isOpenMap _ isOpen_ball
  have hn : 0 < radius n := by unfold radius; positivity
  apply eq_univ_of_forall
  rintro (p | ⟨f,x⟩)
  · exact mem_sUnion.mpr ⟨_, Or.inl ⟨p, rfl⟩, p, mem_ball_self hn, rfl⟩
  exact mem_sUnion.mpr ⟨_, Or.inr ⟨f, x, rfl⟩, (x,0), mem_ball_self hn, by simp [chart]⟩

/-- Under CH a connected Hausdorff pseudocompact surface can fail countable compactness. -/
public theorem proved0737 (hCH : continuum.{0} = aleph 1) :
    Opit1SetTheoretic.NyikosZfcPseudocompactNonCountablyCompactManifold := by
  obtain ⟨A, ha, hd, hc⟩ := family hCH
  exact ⟨2, Surface A, inferInstance, hausdorff hd, conn, pseudo hc, not_cc ha, manifold⟩

/-- Under CH Reed's locally compact, locally connected Moore space need not be metrizable. -/
public theorem disproved1296 (hCH : continuum.{0} = aleph 1) :
    ¬ SetTheoreticFlagship.ReedLocallyCompactLocallyConnectedPseudocompactMoore := by
  intro h
  obtain ⟨A, ha, hd, hc⟩ := family hCH
  have := hausdorff hd
  have : LocallyCompactSpace (Surface A) := compact_local
  have := pseudo hc
  have := h (Surface A) moore compact_local connected_local (pseudo hc)
  have : CompactSpace (Surface A) := RegularDiagonals.compact_of_submetrizable
  exact not_cc ha inferInstance

end TopologyByExample.OpenProblems.Resolved.TbeOp0737
